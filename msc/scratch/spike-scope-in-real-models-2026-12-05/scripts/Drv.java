// Batch driver: reads .als paths on stdin, runs every command (or those whose
// label matches args[1] regex), prints one JSON line per command.
// args[0] = solver id (glucose, sat4j, minisat...). Lines starting '#' are
// protocol markers for the orchestrator (BEGIN/END per file).
import edu.mit.csail.sdg.alloy4.A4Reporter;
import edu.mit.csail.sdg.ast.Command;
import edu.mit.csail.sdg.ast.Sig;
import edu.mit.csail.sdg.parser.CompModule;
import edu.mit.csail.sdg.parser.CompUtil;
import edu.mit.csail.sdg.translator.A4Options;
import edu.mit.csail.sdg.translator.A4Solution;
import edu.mit.csail.sdg.translator.TranslateAlloyToKodkod;
import kodkod.engine.satlab.SATFactory;
import java.io.*;
import java.util.regex.Pattern;

public class Drv {
    static String esc(String s) {
        StringBuilder b = new StringBuilder();
        for (char c : s.toCharArray()) {
            if (c == '"' || c == '\\') b.append('\\').append(c);
            else if (c == '\n') b.append("\\n");
            else if (c < 32) b.append(' ');
            else b.append(c);
        }
        return b.toString();
    }
    public static void main(String[] args) throws Exception {
        String solver = args.length > 0 ? args[0] : "sat4j";
        Pattern pat = args.length > 1 ? Pattern.compile(args[1]) : null;
        boolean wantSizes = args.length > 2 && args[2].equals("sizes");
        PrintStream out = new PrintStream(new FileOutputStream(FileDescriptor.out), true, "UTF-8");
        System.setOut(new PrintStream(OutputStream.nullOutputStream()));
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in, "UTF-8"));
        A4Reporter rep = new A4Reporter();
        String path;
        while ((path = in.readLine()) != null) {
            path = path.trim();
            if (path.isEmpty()) continue;
            out.println("#BEGIN " + path);
            try {
                CompModule world = CompUtil.parseEverything_fromFile(rep, null, path);
                int idx = -1;
                for (Command cmd : world.getAllCommands()) {
                    idx++;
                    if (pat != null && !pat.matcher(cmd.label).find()) continue;
                    A4Options opt = new A4Options();
                    opt.solver = SATFactory.get(solver);
                    opt.skolemDepth = 1;
                    long t0 = System.currentTimeMillis();
                    out.println("#CMD " + idx + " " + cmd.label);
                    try {
                        A4Solution sol = TranslateAlloyToKodkod.execute_command(rep, world.getAllReachableSigs(), cmd, opt);
                        long dt = System.currentTimeMillis() - t0;
                        StringBuilder sb = new StringBuilder();
                        sb.append("{\"file\":\"").append(esc(path)).append("\",\"i\":").append(idx)
                          .append(",\"label\":\"").append(esc(cmd.label)).append("\",\"check\":").append(cmd.check)
                          .append(",\"cmd\":\"").append(esc(cmd.toString())).append("\",\"sat\":").append(sol.satisfiable())
                          .append(",\"ms\":").append(dt);
                        if (sol.satisfiable() && wantSizes) {
                            sb.append(",\"len\":").append(sol.getTraceLength()).append(",\"loop\":").append(sol.getLoopState());
                            sb.append(",\"sizes\":{");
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
                    } catch (Throwable e) {
                        out.println("{\"file\":\"" + esc(path) + "\",\"i\":" + idx + ",\"label\":\"" + esc(cmd.label)
                            + "\",\"cmd\":\"" + esc(cmd.toString()) + "\",\"error\":\"" + esc(String.valueOf(e)).substring(0, Math.min(300, esc(String.valueOf(e)).length())) + "\"}");
                    }
                }
            } catch (Throwable e) {
                String m = esc(String.valueOf(e));
                out.println("{\"file\":\"" + esc(path) + "\",\"parse_error\":\"" + m.substring(0, Math.min(400, m.length())) + "\"}");
            }
            out.println("#END " + path);
        }
    }
}
