// WCount: a syntactic count of the atoms that "the check fails" names, per top-level signature.
// stdin: one request per line, "<path>\t<cmdIndex>". stdout: "<path>\t<cmdIndex>\thi\tlo\tflags\thivec\tlovec" or "...\tERR msg".
// The rules are in ../30-witness-count-against-measured-scopes.md. In brief: T(f) = atoms f needs in order to be true,
// F(f) = atoms it needs in order to be false; a quantified variable that must exist costs one atom of its signature;
// a join between two things neither of which is a variable hides one atom; where there is a choice (an `or` that must
// be true, an `and` that must be false, the two ways an `iff` can fail) "hi" takes the larger need per signature and
// "lo" takes the branch whose largest need is smaller. Flags: FE = something must exist for every value of a for-all
// (no finite count); CL = a transitive closure is asserted (path of unknown length); CARD = integers or cardinality;
// TEMP = temporal operator; MULT = an arrow with a multiplicity used as a bound.
import edu.mit.csail.sdg.alloy4.A4Reporter;
import edu.mit.csail.sdg.ast.*;
import edu.mit.csail.sdg.parser.CompModule;
import edu.mit.csail.sdg.parser.CompUtil;
import java.io.*;
import java.util.*;

public class WCount {
    static List<Sig> tops = new ArrayList<>();
    static int n;
    static final int FE = 1, CL = 2, CARD = 4, TEMP = 8, MULT = 16;
    static int depth = 0;

    static final class V {
        int[] hi, lo; int fl;
        V() { hi = new int[n]; lo = new int[n]; }
        V add(V o) { V r = new V(); for (int i = 0; i < n; i++) { r.hi[i] = hi[i] + o.hi[i]; r.lo[i] = lo[i] + o.lo[i]; } r.fl = fl | o.fl; return r; }
        V twice() { return add(this); }
        V flag(int f) { V r = add(new V()); r.fl |= f; return r; }
        static int mx(int[] a) { int m = 0; for (int x : a) m = Math.max(m, x); return m; }
        V sel(V o) { V r = new V(); for (int i = 0; i < n; i++) r.hi[i] = Math.max(hi[i], o.hi[i]);
            r.lo = (mx(lo) <= mx(o.lo) ? lo : o.lo).clone(); r.fl = fl | o.fl; return r; }
    }
    static V zero() { return new V(); }

    static int topIndex(Sig s) {
        if (!(s instanceof Sig.PrimSig)) return -1;
        Sig.PrimSig p = (Sig.PrimSig) s;
        if (p.builtin) return -1;
        while (p.parent != null && !p.parent.builtin) p = p.parent;
        return tops.indexOf(p);
    }
    static V one(Sig s) { V r = new V(); int i = topIndex(s); if (i >= 0) { r.hi[i] = 1; r.lo[i] = 1; } return r; }
    static V cols(Expr e) {   // one new atom per column of e, by the column's signature
        V r = new V();
        for (edu.mit.csail.sdg.ast.Type.ProductType pt : e.type()) {
            for (int i = 0; i < pt.arity(); i++) r = r.add(one(pt.get(i)));
            break;
        }
        return r;
    }
    static Sig lastCol(Expr e) { for (edu.mit.csail.sdg.ast.Type.ProductType pt : e.type()) return pt.get(pt.arity() - 1); return null; }
    static Expr strip(Expr e) { while (e instanceof ExprUnary && ((ExprUnary) e).op == ExprUnary.Op.NOOP) e = ((ExprUnary) e).sub; return e; }
    static boolean varish(Expr e) {   // stands for atoms already counted: a variable, a `one sig`, a tuple of those
        e = strip(e);
        if (e instanceof ExprVar) return true;
        if (e instanceof Sig) return ((Sig) e).isOne != null;
        if (e instanceof ExprBinary && ((ExprBinary) e).op.isArrow) return varish(((ExprBinary) e).left) && varish(((ExprBinary) e).right);
        return false;
    }
    static boolean multArrow(Expr e) {   // an arrow with a multiplicity (A some -> lone B): a bound that makes or limits tuples
        e = strip(e);
        if (e instanceof ExprBinary) { ExprBinary x = (ExprBinary) e;
            return (x.op.isArrow && x.op != ExprBinary.Op.ARROW) || multArrow(x.left) || multArrow(x.right); }
        return false;
    }
    static boolean isInt(Expr e) { return e.type().is_int() || e.type().is_small_int(); }

    static V hid(Expr e) {   // atoms hidden inside e that must exist for a tuple to be in e
        e = strip(e);
        if (++depth > 400) { depth--; return zero(); }
        try {
            if (e instanceof ExprUnary) { ExprUnary u = (ExprUnary) e;
                switch (u.op) {
                    case CLOSURE: case RCLOSURE: return hid(u.sub).flag(CL);
                    case CARDINALITY: case CAST2INT: case CAST2SIGINT: return zero().flag(CARD);
                    default: return hid(u.sub); } }
            if (e instanceof ExprBinary) { ExprBinary b = (ExprBinary) e;
                switch (b.op) {
                    case JOIN: { V r = hid(b.left).add(hid(b.right));
                        if (!varish(b.left) && !varish(b.right)) { Sig s = lastCol(b.left); if (s != null) r = r.add(one(s)); }
                        return r; }
                    case PLUS: case PLUSPLUS: return hid(b.left).sel(hid(b.right));
                    case MINUS: return hid(b.left);
                    default: return hid(b.left).add(hid(b.right)); } }
            if (e instanceof ExprITE) return hid(((ExprITE) e).left).sel(hid(((ExprITE) e).right));
            if (e instanceof ExprLet) return hid(((ExprLet) e).sub);
            if (e instanceof ExprCall) return hid(((ExprCall) e).fun.getBody());
            if (e instanceof ExprQt) return T(((ExprQt) e).sub);   // a comprehension: its variables are the tuple
            return zero();
        } finally { depth--; }
    }
    static V NE(Expr e) { return varish(e) ? hid(e) : cols(e).add(hid(e)); }   // e contains some tuple
    static V vars(ExprQt q) { V r = zero(); for (Decl d : q.decls) for (ExprHasName v : d.names) r = r.add(cols(d.expr)).add(hid(d.expr)); return r; }
    static V fe(V body) { return V.mx(body.hi) > 0 ? body.flag(FE) : body; }

    static final boolean STRIP = "1".equals(System.getenv("STRIP_WRAPPER"));
    // Alloy4Fun wraps many hidden checks as `(some ThisShouldBeRejected iff (s and not o)) and (p implies (s iff o))`.
    // The first conjunct is bookkeeping for the platform; counting it adds the two predicates' needs a second time.
    static boolean wrapper(Expr e) {
        if (!STRIP) return false;
        e = strip(e);
        if (!(e instanceof ExprBinary) || ((ExprBinary) e).op != ExprBinary.Op.IFF) return false;
        Expr l = strip(((ExprBinary) e).left);
        if (!(l instanceof ExprUnary) || ((ExprUnary) l).op != ExprUnary.Op.SOME) return false;
        String t = ((ExprUnary) l).sub.toString();
        return t.contains("ThisShouldBeRejected") || t.contains("RejectedByOracle");
    }
    static V T(Expr f) {
        f = strip(f);
        // (second fix: the remaining unflagged shortfalls were `r in A some -> B`, which the rules below read as a plain containment)
        if (f instanceof ExprBinary && (((ExprBinary) f).op == ExprBinary.Op.IN || ((ExprBinary) f).op == ExprBinary.Op.NOT_IN) && multArrow(((ExprBinary) f).right))
            return (((ExprBinary) f).op == ExprBinary.Op.IN ? zero() : cols(((ExprBinary) f).left).twice()).flag(MULT);
        if (++depth > 400) { depth--; return zero(); }
        try {
            if (f instanceof ExprUnary) { ExprUnary u = (ExprUnary) f;
                switch (u.op) {
                    case NOT: return F(u.sub);
                    case SOME: case ONE: return NE(u.sub);
                    case NO: case LONE: return zero();
                    case ALWAYS: case EVENTUALLY: case AFTER: case BEFORE: case HISTORICALLY: case ONCE: case PRIME: return T(u.sub).flag(TEMP);
                    default: return T(u.sub); } }
            if (f instanceof ExprBinary) { ExprBinary b = (ExprBinary) f;
                switch (b.op) {
                    case AND: return (wrapper(b.left) ? zero() : T(b.left)).add(wrapper(b.right) ? zero() : T(b.right));
                    case OR: return T(b.left).sel(T(b.right));
                    case IMPLIES: return F(b.left).sel(T(b.right));
                    case IFF: return T(b.left).add(T(b.right)).sel(F(b.left).add(F(b.right)));
                    // a set contained in an expression with a hidden atom: every tuple of the left needs its own hidden atom.
                    // (First version returned zero here; the first unflagged shortfalls, Courses inv1, were this.)
                    case IN: return varish(b.left) ? hid(b.right).add(hid(b.left)) : fe(hid(b.right));
                    case NOT_IN: return Fin(b.left, b.right);
                    case EQUALS: if (isInt(b.left)) return zero().flag(CARD);
                        return varish(b.left) ? hid(b.right) : varish(b.right) ? hid(b.left) : fe(hid(b.right)).add(fe(hid(b.left)));
                    case NOT_EQUALS: if (isInt(b.left)) return zero().flag(CARD); return Fin(b.left, b.right).sel(Fin(b.right, b.left));
                    case LT: case LTE: case GT: case GTE: case NOT_LT: case NOT_LTE: case NOT_GT: case NOT_GTE: return zero().flag(CARD);
                    case UNTIL: case RELEASES: case SINCE: case TRIGGERED: return T(b.left).add(T(b.right)).flag(TEMP);
                    default: return zero(); } }
            if (f instanceof ExprList) { ExprList l = (ExprList) f; V r = null;
                if (l.op == ExprList.Op.AND) { r = zero(); for (Expr a : l.args) if (!wrapper(a)) r = r.add(T(a)); return r; }
                if (l.op == ExprList.Op.OR) { for (Expr a : l.args) r = (r == null) ? T(a) : r.sel(T(a)); return r == null ? zero() : r; }
                return zero(); }
            if (f instanceof ExprQt) { ExprQt q = (ExprQt) f;
                switch (q.op) {
                    case ALL: return fe(T(q.sub));
                    case NO: return fe(F(q.sub));
                    case SOME: case ONE: return vars(q).add(T(q.sub));
                    // lone x | f is "for all x, y: not f(x) or not f(y) or x = y": the body's falsity can need atoms for every pair.
                    // (Missing until the outside audit found it: note 33's feedback-1, section 1.3; it fell to `default` and returned zero.)
                    case LONE: return fe(F(q.sub));
                    default: return zero(); } }
            if (f instanceof ExprITE) { ExprITE i = (ExprITE) f; return T(i.cond).add(T(i.left)).sel(F(i.cond).add(T(i.right))); }
            if (f instanceof ExprLet) return T(((ExprLet) f).sub);
            if (f instanceof ExprCall) return T(((ExprCall) f).fun.getBody());
            return zero();
        } finally { depth--; }
    }
    static V Fin(Expr a, Expr b) { return varish(a) ? hid(a) : cols(a).add(hid(a)); }   // some tuple of a is not in b
    static V F(Expr f) {
        f = strip(f);
        if (f instanceof ExprBinary && (((ExprBinary) f).op == ExprBinary.Op.IN || ((ExprBinary) f).op == ExprBinary.Op.NOT_IN) && multArrow(((ExprBinary) f).right))
            return (((ExprBinary) f).op == ExprBinary.Op.NOT_IN ? zero() : cols(((ExprBinary) f).left).twice()).flag(MULT);
        if (++depth > 400) { depth--; return zero(); }
        try {
            if (f instanceof ExprUnary) { ExprUnary u = (ExprUnary) f;
                switch (u.op) {
                    case NOT: return T(u.sub);
                    case SOME: return zero();
                    case NO: return NE(u.sub);
                    case ONE: return zero().sel(NE(u.sub).twice());
                    case LONE: return NE(u.sub).twice();
                    case ALWAYS: case EVENTUALLY: case AFTER: case BEFORE: case HISTORICALLY: case ONCE: case PRIME: return F(u.sub).flag(TEMP);
                    default: return F(u.sub); } }
            if (f instanceof ExprBinary) { ExprBinary b = (ExprBinary) f;
                switch (b.op) {
                    case AND: return wrapper(b.left) ? F(b.right) : wrapper(b.right) ? F(b.left) : F(b.left).sel(F(b.right));
                    case OR: return F(b.left).add(F(b.right));
                    case IMPLIES: return T(b.left).add(F(b.right));
                    case IFF: return T(b.left).add(F(b.right)).sel(F(b.left).add(T(b.right)));
                    case IN: return Fin(b.left, b.right);
                    case NOT_IN: return varish(b.left) ? hid(b.right).add(hid(b.left)) : fe(hid(b.right));
                    case EQUALS: if (isInt(b.left)) return zero().flag(CARD); return Fin(b.left, b.right).sel(Fin(b.right, b.left));
                    case NOT_EQUALS: if (isInt(b.left)) return zero().flag(CARD);
                        return varish(b.left) ? hid(b.right) : varish(b.right) ? hid(b.left) : fe(hid(b.right)).add(fe(hid(b.left)));
                    case LT: case LTE: case GT: case GTE: case NOT_LT: case NOT_LTE: case NOT_GT: case NOT_GTE: return zero().flag(CARD);
                    case UNTIL: case RELEASES: case SINCE: case TRIGGERED: return F(b.left).add(F(b.right)).flag(TEMP);
                    default: return zero(); } }
            if (f instanceof ExprList) { ExprList l = (ExprList) f; V r = null;
                if (l.op == ExprList.Op.AND) { for (Expr a : l.args) if (!wrapper(a)) r = (r == null) ? F(a) : r.sel(F(a)); return r == null ? zero() : r; }
                if (l.op == ExprList.Op.OR) { r = zero(); for (Expr a : l.args) r = r.add(F(a)); return r; }
                if (l.op == ExprList.Op.DISJOINT && l.args.size() > 0) return cols(l.args.get(0));
                return zero(); }
            if (f instanceof ExprQt) { ExprQt q = (ExprQt) f;
                switch (q.op) {
                    case ALL: return vars(q).add(F(q.sub));
                    case NO: return vars(q).add(T(q.sub));
                    case SOME: return fe(F(q.sub));
                    case ONE: return fe(F(q.sub)).sel(vars(q).twice().add(T(q.sub).twice()));
                    case LONE: return vars(q).twice().add(T(q.sub).twice());
                    default: return zero(); } }
            if (f instanceof ExprITE) { ExprITE i = (ExprITE) f; return T(i.cond).add(F(i.left)).sel(F(i.cond).add(F(i.right))); }
            if (f instanceof ExprLet) return F(((ExprLet) f).sub);
            if (f instanceof ExprCall) return F(((ExprCall) f).fun.getBody());
            return zero();
        } finally { depth--; }
    }

    public static void main(String[] a) throws Exception {
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in));
        PrintStream out = new PrintStream(new FileOutputStream(FileDescriptor.out), true, "UTF-8");
        String line;
        while ((line = in.readLine()) != null) {
            String[] p = line.split("\t");
            try {
                CompModule w = CompUtil.parseEverything_fromFile(A4Reporter.NOP, null, p[0]);
                Command c = w.getAllCommands().get(Integer.parseInt(p[1]));
                tops.clear();
                for (Sig s : w.getAllReachableSigs()) if (s instanceof Sig.PrimSig && !s.builtin && (((Sig.PrimSig) s).parent == null || ((Sig.PrimSig) s).parent.builtin)) tops.add(s);
                n = tops.size(); depth = 0;
                V v = T(c.formula);   // for a check, the command's formula is already "the assertion fails"
                StringBuilder fl = new StringBuilder();
                if ((v.fl & FE) != 0) fl.append("FE "); if ((v.fl & CL) != 0) fl.append("CL "); if ((v.fl & CARD) != 0) fl.append("CARD "); if ((v.fl & TEMP) != 0) fl.append("TEMP "); if ((v.fl & MULT) != 0) fl.append("MULT ");
                out.println(p[0] + "\t" + p[1] + "\t" + V.mx(v.hi) + "\t" + V.mx(v.lo) + "\t" + fl.toString().trim() + "\t" + Arrays.toString(v.hi) + "\t" + Arrays.toString(v.lo) + "\t" + (c.check ? "check" : "run"));
            } catch (Throwable t) {
                out.println(p[0] + "\t" + p[1] + "\tERR " + String.valueOf(t.getMessage()).replace('\n', ' ').replace('\t', ' '));
            }
        }
    }
}
