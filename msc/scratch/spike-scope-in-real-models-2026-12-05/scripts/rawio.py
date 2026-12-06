"""Read raw worker output. The native SAT solver prints its own lines on stdout, and a flush of its buffer can
end mid-line, so one of our JSON lines may be glued to the tail of solver chatter. records() finds them anyway."""
import json
def records(path):
    for l in open(path):
        j = l.find('{"file"')
        if j < 0:
            if l.startswith('{"timeout"') or l.startswith('{"died"'): j = 0
            else: continue
        try:
            yield json.loads(l[j:])
        except json.JSONDecodeError:
            continue
