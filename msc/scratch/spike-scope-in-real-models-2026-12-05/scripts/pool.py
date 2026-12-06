#!/usr/bin/env python3
"""Run Drv2 requests over a pool of JVM workers with a per-request timeout.

usage: pool.py REQUESTS.tsv OUT.jsonl [--workers N] [--timeout SEC] [--solver glucose]

Each request line is passed to a worker as-is. All JSON lines the worker prints
are appended to OUT.jsonl. A request that exceeds the timeout gets a
{"timeout":..., "req":...} line (after whatever partial lines it printed) and
its worker is killed and restarted. Finished requests are logged in
OUT.jsonl.done so that a rerun skips them.
"""
import sys, os, subprocess, threading, queue, json, time, selectors, argparse

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JAVA = '/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home/bin/java'
JAR = '/opt/homebrew/Cellar/alloy-analyzer/6.2.0/libexec/org.alloytools.alloy.dist-6.2.0.jar'

ap = argparse.ArgumentParser()
ap.add_argument('req'); ap.add_argument('out')
ap.add_argument('--workers', type=int, default=12)
ap.add_argument('--timeout', type=float, default=120)
ap.add_argument('--solver', default='glucose')
args = ap.parse_args()

done = set()
if os.path.exists(args.out + '.done'):
    done = set(l.rstrip('\n') for l in open(args.out + '.done'))
reqs = [l.rstrip('\n') for l in open(args.req) if l.strip()]
todo = [r for r in reqs if r not in done]
print(f'{len(reqs)} requests, {len(done)} done, {len(todo)} to do', flush=True)
q = queue.Queue()
for r in todo:
    q.put(r)
lock = threading.Lock()
fout = open(args.out, 'a')
fdone = open(args.out + '.done', 'a')
count = [0, 0]
t_start = time.time()


def spawn():
    return subprocess.Popen([JAVA, '--enable-native-access=ALL-UNNAMED', '-Xss8m', '-Xmx2g', '-XX:+UseSerialGC', '-XX:ActiveProcessorCount=2', '-cp',
                             os.path.join(BASE, 'scripts', 'classes') + ':' + JAR, 'Drv2', args.solver],
                            stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, bufsize=0)


def worker():
    p = spawn()
    buf = b''
    while True:
        try:
            r = q.get_nowait()
        except queue.Empty:
            break
        try:
            p.stdin.write((r + '\n').encode()); p.stdin.flush()
        except Exception:
            p = spawn(); buf = b''
            p.stdin.write((r + '\n').encode()); p.stdin.flush()
        lines = []
        deadline = time.time() + args.timeout
        ended = False; dead = False
        sel = selectors.DefaultSelector(); sel.register(p.stdout, selectors.EVENT_READ)
        while not ended:
            left = deadline - time.time()
            if left <= 0:
                break
            if not sel.select(left):
                break
            chunk = os.read(p.stdout.fileno(), 65536)
            if not chunk:
                dead = True; break
            buf += chunk
            while b'\n' in buf:
                ln, buf = buf.split(b'\n', 1)
                s = ln.decode('utf-8', 'replace')
                # The native solver prints its own lines on stdout, and a flush of its buffer can end mid-line,
                # so a protocol line may arrive glued to the tail of solver chatter. Look for our text anywhere in the line.
                if s.endswith('#END'):
                    ended = True; break
                j = s.find('{"file"')
                if j >= 0:
                    lines.append(s[j:])
        sel.close()
        if not ended:
            lines.append(json.dumps({'timeout' if not dead else 'died': args.timeout, 'req': r}))
            try:
                p.kill(); p.wait()
            except Exception:
                pass
            p = spawn(); buf = b''
        with lock:
            for s in lines:
                fout.write(s + '\n')
            fout.flush()
            fdone.write(r + '\n'); fdone.flush()
            count[0] += 1
            if not ended:
                count[1] += 1
            if count[0] % 500 == 0:
                el = time.time() - t_start
                print(f'{count[0]}/{len(todo)} done, {count[1]} timeouts/deaths, {el:.0f}s', flush=True)
    try:
        p.stdin.close(); p.wait(timeout=5)
    except Exception:
        p.kill()


ths = [threading.Thread(target=worker) for _ in range(args.workers)]
for t in ths: t.start()
for t in ths: t.join()
print(f'finished {count[0]} requests, {count[1]} timeouts/deaths, {time.time()-t_start:.0f}s', flush=True)
