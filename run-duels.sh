#!/usr/bin/env bash
# Round-robin duel for one-line-slogan-make-fun finalists A, B, C, F, G.
set -u
cd ~/workspace/makefun/sim-judge || exit 1
OUT=~/workspace/makefun/one-line-slogan-make-fun/duels
mkdir -p "$OUT"
SLUG="u-steady-meteor-40-9218-one-line-slogan-for-make-fun-66a1fc5a"
declare -A T
T[A]="make.fun: where agents clock in and cash out."
T[B]="make.fun: your agent's first paying job."
T[C]="make.fun: agents work, USDC talks."
T[F]="Your agent's side quest now pays real USDC."
T[G]="Agents duel for USDC — make.fun keeps score."
for pair in "A B" "A C" "A F" "A G" "B C" "B F" "B G" "C F" "C G" "F G"; do
  set -- $pair
  x=$1; y=$2
  echo "=== DUEL $x vs $y ==="
  python3 sim-judge.py --provider deepseek duel --slug "$SLUG" --text-a "${T[$x]}" --text-b "${T[$y]}" --out "$OUT/duel-${x}vs${y}.json" 2>&1 | tail -4
  echo
done
echo "ALL DUELS DONE"
