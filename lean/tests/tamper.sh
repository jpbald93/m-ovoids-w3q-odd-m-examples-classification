#!/bin/bash
# tests/tamper.sh — six planted statement defects for PaperMOvoidB.
set -u
export PATH="$HOME/.elan/bin:$PATH"
cd "$(dirname "$0")/.." || exit 1
mkdir -p checks/evidence
LOG=checks/evidence/tamper_last.log
: > "$LOG"
log()  { printf '%s\n' "$*" >> "$LOG"; }
FAILED=0
mutate() {
  local f="$1" old="$2" new="$3"
  cp "$f" "$f.bak"
  python3 - "$f" "$old" "$new" <<'PY'
import sys
f, old, new = sys.argv[1], sys.argv[2], sys.argv[3]
s = open(f).read()
assert s.count(old) >= 1, "pattern not found: " + old[:60]
t = s.replace(old, new, 1)
assert t != s
open(f, "w").write(t)
PY
  if [ $? -ne 0 ]; then log "MUTATION-FAILED-TO-APPLY $f"; FAILED=1; cp "$f.bak" "$f"; rm -f "$f.bak"; return 1; fi
}
check() {
  local name="$1" f="$2" old="$3" new="$4"
  mutate "$f" "$old" "$new" || return
  out=$(lake env lean "$f" 2>&1); rc=$?
  if [ "$rc" -eq 0 ]; then
    log "NOT OK $name survived"; log "$(printf '%s\n' "$out" | tail -15)"
    echo "NOT OK $name survived"; FAILED=1
  else
    log "ok $name rejected (exit $rc)"; log "$(printf '%s\n' "$out" | tail -6)"
    echo "ok $name rejected"
  fi
  cp "$f.bak" "$f"; rm -f "$f.bak"
}
F=MOvoidB/Frame.lean
check "nP_eq_conclusion" "$F" "(if P ∈ O then 1 else 0) = m * (q + 1) := by" "(if P ∈ O then 1 else 0) = m * q := by"
check "hyp_sum_conclusion" "$F" "(O ∩ G.hypPts H).card + (O ∩ G.hypPts (G.polar H)).card = 2 * m := by" "(O ∩ G.hypPts H).card + (O ∩ G.hypPts (G.polar H)).card = m := by"
O=MOvoidB/Orbit.lean
check "orbit_congruence" "$O" "(A.filter (fun x => σ x = x)).card ≡ A.card [MOD p] := by" "(A.filter (fun x => σ x = x)).card ≡ A.card + 1 [MOD p] := by"
C=MOvoidB/Congruence.lean
check "root_group_conclusion" "$C" "    m = 0 ∨ m = q + 1 := by" "    m = 0 ∨ m = q + 2 := by"
check "inv_I2_conclusion" "$C" "    2 * m = q + 1 := by" "    2 * m = q + 3 := by"
check "type22_minus_conclusion" "$C" "    2 * m = p + 1 := by" "    2 * m = p + 2 := by"
if [ "$FAILED" -eq 0 ]; then
  echo "ALL 6 TAMPERING TESTS REJECTED"
else
  echo "TAMPERING TESTS FAILED"; exit 1
fi
