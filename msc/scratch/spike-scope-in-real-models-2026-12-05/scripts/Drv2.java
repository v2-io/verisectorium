// Drv2: batch worker. One request per stdin line, tab-separated:
//   key   <path> <cmdIndex>
//   sweep <path> <cmdIndex> <nmin> <nmax> <kspec> <vec>
// kspec: "-" keeps the command's own step bounds; "a..b" sweeps maxprefix a..b.
// vec: 1 = after the uniform sweep, greedily lower each top-level sig's scope
//      from the minimal uniform scope to get a locally minimal scope vector.
// Output: JSON lines; lines beginning '#' are protocol markers.
import edu.mit.csail.sdg.alloy4.A4Reporter;
import edu.mit.csail.sdg.alloy4.ConstList;
import edu.mit.csail.sdg.ast.*;
import edu.mit.csail.sdg.parser.CompModule;
import edu.mit.csail.sdg.parser.CompUtil;
import edu.mit.csail.sdg.translator.A4Options;
import edu.mit.csail.sdg.translator.A4Solution;
import edu.mit.csail.sdg.translator.TranslateAlloyToKodkod;
import kodkod.engine.satlab.SATFactory;
import java.io.*;
import java.security.MessageDigest;
import java.util.*;

public class Drv2 {
    static PrintStream out;
    static String solver;
    static A4Reporter rep = new A4Reporter();

    static String esc(String s) {
        StringBuilder b = new StringBuilder();
        for (char c : s.toCharArray()) {
            if (c == '"' || c == '\\') b.append('\\').append(c);
            else if (c == '\n') b.append("\\n");
            else if (c == '\t') b.append("\\t");
            else if (c < 32) b.append(' ');
            else b.append(c);
        }
        return b.toString();
    }
    static String cut(String s, int n) { return s.length() > n ? s.substring(0, n) : s; }
    static String sha(String s) throws Exception {
        byte[] d = MessageDigest.getInstance("SHA-1").digest(s.getBytes("UTF-8"));
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < 8; i++) b.append(String.format("%02x", d[i]));
        return b.toString();
    }

    static String slice(String[] src, edu.mit.csail.sdg.alloy4.Pos p) {
        StringBuilder b = new StringBuilder();
        for (int y = p.y; y <= p.y2 && y <= src.length; y++) {
            String ln = src[y - 1];
            int a = (y == p.y) ? Math.min(p.x - 1, ln.length()) : 0;
            int z = (y == p.y2) ? Math.min(p.x2, ln.length()) : ln.length();
            if (a < z) b.append(ln, a, z);
            b.append('\n');
        }
        return b.toString();
    }
    static String norm(String t) {
        t = t.replaceAll("(?s)/\\*.*?\\*/", " ").replaceAll("(?m)//.*$", " ").replaceAll("(?m)--.*$", " ");
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("[A-Za-z0-9_'\"$]+|\\S").matcher(t);
        StringBuilder b = new StringBuilder();
        while (m.find()) b.append(m.group()).append(' ');
        return b.toString().trim();
    }

    // collect functions/predicates transitively called from an expression
    static void collect(Expr e, LinkedHashMap<String, Func> acc) throws Exception {
        e.accept(new VisitQuery<Object>() {
            @Override public Object visit(ExprCall x) throws edu.mit.csail.sdg.alloy4.Err {
                String k = x.fun.label + "/" + x.fun.count();
                if (!acc.containsKey(k)) {
                    acc.put(k, x.fun);
                    try { collect(x.fun.getBody(), acc); } catch (Exception ex) { throw new RuntimeException(ex); }
                }
                return super.visit(x);
            }
        });
    }

    static String sigText(CompModule world) {
        StringBuilder sb = new StringBuilder();
        for (Sig s : world.getAllReachableSigs()) {
            if (s.builtin) continue;
            sb.append("sig ").append(s.label);
            sb.append(s.isAbstract != null ? " abs" : "").append(s.isOne != null ? " one" : "")
              .append(s.isLone != null ? " lone" : "").append(s.isSome != null ? " some" : "")
              .append(s.isVariable != null ? " var" : "");
            if (s instanceof Sig.PrimSig) { Sig.PrimSig p = ((Sig.PrimSig) s).parent; sb.append(" ext ").append(p == null ? "-" : p.label); }
            else { sb.append(" in"); for (Sig p : ((Sig.SubsetSig) s).parents) sb.append(' ').append(p.label); }
            for (Sig.Field f : s.getFields()) sb.append(" | ").append(f.isVariable != null ? "var " : "").append(f.label).append(": ").append(f.decl().expr);
            for (Expr f : s.getFacts()) sb.append(" {").append(f).append("}");
            sb.append('\n');
        }
        sb.append("facts ").append(world.getAllReachableFacts()).append('\n');
        return sb.toString();
    }

    // bitwidth wide enough that a set of n atoms can be counted without wrapping (and never below the command's own or the default 4)
    static int bwFor(Command c, int n) {
        int need = 1; while ((1 << (need - 1)) - 1 < n) need++;
        return Math.max(need, c.bitwidth < 0 ? 4 : c.bitwidth);
    }
    static Command mk(Command c, int overall, int maxprefix, Iterable<CommandScope> scopes) { return mk(c, overall, maxprefix, scopes, c.bitwidth); }
    static Command mk(Command c, int overall, int maxprefix, Iterable<CommandScope> scopes, int bw) {
        int minp = c.minprefix, maxp = c.maxprefix;
        if (maxprefix > 0) { maxp = maxprefix; minp = Math.min(c.minprefix < 0 ? 1 : c.minprefix, maxprefix); if (minp < 1) minp = 1; }
        return new Command(c.pos, c.nameExpr, c.label, c.check, overall, bw, c.maxseq, minp, maxp, c.expects,
                scopes, c.additionalExactScopes, c.commandKeyword, c.formula, c.parent);
    }

    // returns 1 sat, 0 unsat, -1 error
    static int solve(CompModule world, Command c, String tag, String head) { return solve(world, c, tag, head, false); }
    static int solve(CompModule world, Command c, String tag, String head, boolean noOverflow) {
        A4Options opt = new A4Options();
        opt.noOverflow = noOverflow;
        opt.solver = SATFactory.get(solver);
        opt.skolemDepth = 1;
        long t0 = System.currentTimeMillis();
        try {
            A4Solution sol = TranslateAlloyToKodkod.execute_command(rep, world.getAllReachableSigs(), c, opt);
            long dt = System.currentTimeMillis() - t0;
            StringBuilder sb = new StringBuilder(head);
            sb.append(",\"t\":\"").append(tag).append("\",\"sat\":").append(sol.satisfiable() ? 1 : 0).append(",\"ms\":").append(dt);
            if (sol.satisfiable()) {
                sb.append(",\"len\":").append(sol.getTraceLength()).append(",\"sz\":{");
                boolean first = true;
                for (Sig s : world.getAllReachableSigs()) {
                    if (s.builtin) continue;
                    int mx = 0;
                    for (int st = 0; st < sol.getTraceLength(); st++) mx = Math.max(mx, sol.eval(s, st).size());
                    if (!first) sb.append(',');
                    first = false;
                    sb.append('"').append(esc(s.label)).append("\":").append(mx);
                }
                sb.append('}');
            }
            sb.append('}');
            out.println(sb);
            return sol.satisfiable() ? 1 : 0;
        } catch (Throwable e) {
            out.println(head + ",\"t\":\"" + tag + "\",\"error\":\"" + cut(esc(String.valueOf(e)), 300) + "\"}");
            return -1;
        }
    }

    public static void main(String[] args) throws Exception {
        solver = args.length > 0 ? args[0] : "sat4j";
        out = new PrintStream(new FileOutputStream(FileDescriptor.out), true, "UTF-8");
        System.setOut(new PrintStream(OutputStream.nullOutputStream()));
        System.setErr(new PrintStream(OutputStream.nullOutputStream()));
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in, "UTF-8"));
        String line;
        while ((line = in.readLine()) != null) {
            String[] a = line.split("\t");
            if (a.length < 3) continue;
            String mode = a[0], path = a[1];
            int ci = Integer.parseInt(a[2]);
            out.println("#BEGIN " + line);
            String head = "{\"file\":\"" + esc(path) + "\",\"i\":" + ci;
            try {
                CompModule world = CompUtil.parseEverything_fromFile(rep, null, path);
                ConstList<Command> cmds = world.getAllCommands();
                if (mode.equals("list")) {
                    boolean temporal = false, ints = false;
                    int nsig = 0;
                    for (Sig s : world.getAllReachableSigs()) { if (!s.builtin) nsig++; if (s.isVariable != null) temporal = true; for (Sig.Field f : s.getFields()) if (f.isVariable != null) temporal = true; }
                    int j = 0;
                    for (Command cc : cmds) {
                        StringBuilder sc = new StringBuilder();
                        for (CommandScope cs : cc.scope) sc.append(sc.length() > 0 ? "," : "").append("[\"").append(esc(cs.sig.label)).append("\",").append(cs.startingScope).append(',').append(cs.endingScope).append(',').append(cs.isExact).append(']');
                        out.println(head + ",\"t\":\"list\",\"j\":" + j + ",\"label\":\"" + esc(cc.label) + "\",\"check\":" + cc.check + ",\"cmd\":\"" + esc(cc.toString())
                            + "\",\"overall\":" + cc.overall + ",\"bw\":" + cc.bitwidth + ",\"maxseq\":" + cc.maxseq + ",\"minp\":" + cc.minprefix + ",\"maxp\":" + cc.maxprefix
                            + ",\"expects\":" + cc.expects + ",\"scopes\":[" + sc + "],\"var\":" + temporal + ",\"nsig\":" + nsig + ",\"ncmd\":" + cmds.size() + "}");
                        j++;
                    }
                    if (cmds.size() == 0) out.println(head + ",\"t\":\"list\",\"ncmd\":0,\"nsig\":" + nsig + "}");
                    out.println("#END"); continue;
                }
                if (ci >= cmds.size()) { out.println(head + ",\"error\":\"no such command; have " + cmds.size() + "\"}"); out.println("#END"); continue; }
                Command c = cmds.get(ci);
                head += ",\"label\":\"" + esc(c.label) + "\"";
                if (mode.equals("key")) {
                    LinkedHashMap<String, Func> fs = new LinkedHashMap<>();
                    collect(c.formula, fs);
                    StringBuilder body = new StringBuilder();
                    body.append(sigText(world));
                    body.append("cmd ").append(c.check).append(' ').append(c.formula).append('\n');
                    TreeMap<String, String> sorted = new TreeMap<>();
                    String[] src = new String(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(path)), "UTF-8").split("\n", -1);
                    for (Map.Entry<String, Func> e : fs.entrySet()) {
                        Func fn = e.getValue();
                        StringBuilder d = new StringBuilder();
                        for (Decl dd : fn.decls) { for (ExprHasName nm : dd.names) d.append(nm.label).append(','); d.append(':').append(dd.expr).append(';'); }
                        String bodyTxt;
                        edu.mit.csail.sdg.alloy4.Pos sp = fn.getBody().span();
                        if (sp.filename != null && sp.filename.equals(path)) bodyTxt = norm(slice(src, sp));
                        else bodyTxt = "@" + sp.filename.replaceAll(".*/", "") + ":" + fn.getBody();
                        sorted.put(e.getKey(), d + " := " + bodyTxt);
                    }
                    for (Map.Entry<String, String> e : sorted.entrySet()) body.append(e.getKey()).append(" := ").append(e.getValue()).append('\n');
                    boolean temporal = false;
                    for (Sig s : world.getAllReachableSigs()) { if (s.isVariable != null) temporal = true; for (Sig.Field f : s.getFields()) if (f.isVariable != null) temporal = true; }
                    out.println(head + ",\"key\":\"" + sha(body.toString()) + "\",\"check\":" + c.check + ",\"cmd\":\"" + esc(c.toString())
                        + "\",\"overall\":" + c.overall + ",\"bw\":" + c.bitwidth + ",\"minp\":" + c.minprefix + ",\"maxp\":" + c.maxprefix
                        + ",\"nscopes\":" + c.scope.size() + ",\"var\":" + temporal + ",\"nfun\":" + fs.size()
                        + (a.length > 3 && a[3].equals("dbg") ? ",\"body\":\"" + esc(body.toString()) + "\"" : "") + "}");
                } else if (mode.equals("raise")) {
                    // raise <path> <ci> <dmin> <dmax> <what>: add d to every atom scope (overall and per-sig; Int and steps untouched
                    // unless what contains 'i' (bitwidth) or 's' (steps)). d may be negative; scopes floor at 0 (bitwidth at 1, steps at 1).
                    int dmin = Integer.parseInt(a[3]), dmax = Integer.parseInt(a[4]);
                    String what = a.length > 5 ? a[5] : "a";
                    for (int d = dmin; d <= dmax; d++) {
                        int overall = c.overall, bw = c.bitwidth, minp = c.minprefix, maxp = c.maxprefix, mseq = c.maxseq;
                        List<CommandScope> sc = new ArrayList<>();
                        if (what.contains("a")) {
                            boolean anyExplicit = c.overall >= 0 || c.scope.size() > 0;
                            if (c.overall >= 0) overall = Math.max(0, c.overall + d);
                            else if (!anyExplicit) overall = Math.max(0, 3 + d);
                            for (CommandScope cs : c.scope) {
                                int st = Math.max(0, cs.startingScope + d), en = Math.max(0, cs.endingScope + d);
                                sc.add(new CommandScope(cs.pos, cs.sigPos, cs.sig, cs.isExact, st, en, cs.increment));
                            }
                        } else { for (CommandScope cs : c.scope) sc.add(cs); }
                        if (what.contains("i")) bw = Math.max(1, (c.bitwidth < 0 ? 4 : c.bitwidth) + d);
                        if (what.contains("s")) { maxp = Math.max(1, (c.maxprefix < 0 ? 10 : c.maxprefix) + d); minp = c.minprefix < 0 ? 1 : Math.min(c.minprefix, maxp); }
                        Command c2 = new Command(c.pos, c.nameExpr, c.label, c.check, overall, bw, mseq, minp, maxp, c.expects, sc, c.additionalExactScopes, c.commandKeyword, c.formula, c.parent);
                        solve(world, c2, "r", head + ",\"d\":" + d + ",\"what\":\"" + what + "\",\"cmd2\":\"" + esc(c2.toString()) + "\"");
                    }
                } else if (mode.equals("sweep")) {
                    int nmin = Integer.parseInt(a[3]), nmax = Integer.parseInt(a[4]);
                    String kspec = a[5];
                    boolean vec = a.length > 6 && a[6].equals("1");
                    int k0 = -1, k1 = -1;
                    if (!kspec.equals("-")) { String[] kk = kspec.split("\\.\\."); k0 = Integer.parseInt(kk[0]); k1 = Integer.parseInt(kk[1]); }
                    String txt = norm(new String(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(path)), "UTF-8"));
                    boolean usesInt = java.util.regex.Pattern.compile("#|\\b(Int|int|sum|plus|minus|mul|div|rem|max|min|next|prev|seq|String)\\b").matcher(txt).find();
                    if (nmin == 0) solve(world, c, "orig", head + ",\"usesInt\":" + usesInt + ",\"cmd\":\"" + esc(c.toString()) + "\"");
                    int minN = -1;
                    List<CommandScope> none = new ArrayList<>();
                    for (int n = nmin; n <= nmax; n++) {
                        if (k0 < 0) {
                            if (usesInt) {
                                int r = solve(world, mk(c, n, -1, none, bwFor(c, n)), "u", head + ",\"n\":" + n, true);
                                if (r == 1 && minN < 0) minN = n;
                                solve(world, mk(c, n, -1, none), "w", head + ",\"n\":" + n, false);
                            } else {
                                int r = solve(world, mk(c, n, -1, none), "uw", head + ",\"n\":" + n, false);
                                if (r == 1 && minN < 0) minN = n;
                            }
                        } else {
                            for (int k = k0; k <= k1; k++) {
                                if (usesInt) {
                                    int r = solve(world, mk(c, n, k, none, bwFor(c, n)), "u", head + ",\"n\":" + n + ",\"k\":" + k, true);
                                    if (r == 1 && minN < 0) minN = n;
                                    solve(world, mk(c, n, k, none), "w", head + ",\"n\":" + n + ",\"k\":" + k, false);
                                } else {
                                    int r = solve(world, mk(c, n, k, none), "uw", head + ",\"n\":" + n + ",\"k\":" + k, false);
                                    if (r == 1 && minN < 0) minN = n;
                                }
                            }
                        }
                    }
                    if (vec && minN > 0) {
                        // greedy per-sig lowering at uniform minN (own step bounds, or k1 if sweeping)
                        Command cur = mk(c, minN, k1, none, bwFor(c, minN));
                        StringBuilder v = new StringBuilder();
                        for (Sig s : world.getAllReachableSigs()) {
                            if (s.builtin || !(s instanceof Sig.PrimSig) || !s.isTopLevel() || s.isOne != null || s.isLone != null) continue;
                            if (s.isAbstract != null) continue;
                            int best = minN;
                            for (int m = minN - 1; m >= 0; m--) {
                                Command tryc;
                                try { tryc = cur.change(s, false, m); } catch (Throwable e) { break; }
                                int r = solve(world, tryc, "v", head + ",\"sig\":\"" + esc(s.label) + "\",\"m\":" + m, true);
                                if (r == 1) { best = m; cur = tryc; } else break;
                            }
                            if (v.length() > 0) v.append(',');
                            v.append('"').append(esc(s.label)).append("\":").append(best);
                        }
                        out.println(head + ",\"t\":\"vec\",\"minN\":" + minN + ",\"vec\":{" + v + "}}");
                    }
                }
            } catch (Throwable e) {
                out.println(head + ",\"parse_error\":\"" + cut(esc(String.valueOf(e)), 400) + "\"}");
            }
            out.println("#END");
        }
    }
}
