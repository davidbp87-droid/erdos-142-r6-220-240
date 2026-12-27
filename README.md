# Erdős Problem #142 — 6-AP-free witnesses at N=220 and N=240 (PARTIAL)

**Outcome: finite partial result only. No complete solution, nothing
prize-eligible.** Erdős #142 ($10,000 prize, open; board of
erdosproblemaday.com, 2026-12-27) asks for an asymptotic formula for
r_k(N), the largest subset of {1,…,N} with no nontrivial k-term
arithmetic progression, for every k. This package does not address the
asymptotics and claims no prize.

## Result (lower bounds only, no optimality)

Explicit 6-term-AP-free sets (machine-written JSON, `witness_220.json`,
`witness_240.json`):

- r_6(220) ≥ 129 (129-element subset of [1,220], no 6-term AP);
- r_6(240) ≥ 141 (141-element subset of [1,240], no 6-term AP).

Derived prefix bounds (elements ≤ N in the two witnesses, best of both):
r_6(205)≥117, r_6(210)≥121, r_6(215)≥125, r_6(220)≥129,
r_6(225)≥130, r_6(230)≥134, r_6(235)≥138, r_6(240)≥141.
Densities 129/220≈0.586 and 141/240=0.5875 are below the 121/200=0.605
of the best located N=200 witness (below); these extend the located
witness table to larger N, they do not improve any bound at N≤200.
Target runs r_6(200)≥122 (120 s) and r_6(240)≥144 (180 s) returned
UNKNOWN; no upper bound is asserted.

## Novelty check (2026-12-27, before computing; dated negative search,
not a priority proof)

- OEIS A003005 (exact r_6 values, Cariboni b-file): exact table ends at
  r_6(147)=95 per the earlier package in this project; the Erdős
  Problem a Day review of 2026-12-27 likewise states the OEIS table
  stops below N=160. (Direct A003005 page fetch was not obtained in this
  session; A003002 internal page was read and cross-references A003005.
  This gap is declared, not hidden.)
- Kawane (Zenodo, 6–12 Dec 2026; EPAD PARTIAL 2026-12-07): beyond-OEIS
  witnesses r_6(151..154)≥96..98; asymptotic Behrend-tower work, no
  r_6 witness beyond N=154 located.
- Iban Ameztoy (EPAD VERIFIED 2026-12-27, submission jh0zs1): twelve
  lower bounds up to r_6(200)≥121, including r_6(180)≥111 (improving
  David Balsa's earlier 110). No r_6 witness at N>200 was located in
  EPAD submissions/claims of December 2026, Zenodo/DataCite web
  searches for Erdős #142 / r_6 (Dec 2026 deposits located are
  asymptotic/counting work: Kawane, Rosa, Donahue), or teorth/
  erdosproblems issues (search 2026-12-27: no issue on an r_6 table).
- Hence the N=205..240 bounds above were not located in those sources
  on 2026-12-27. Someone may hold better unpublished witnesses.

## Method

CP-SAT (OR-Tools 9.15.6755, `search142.py`): binary x_1..x_N, one
constraint Σ_{i=0..5} x_{a+id} ≤ 5 per 6-term AP, x_1=1 (translation
normalisation), cardinality-primary weighted objective
Σ (100000+N−i)x_i (prefix-favouring tie-break; the weight gap exceeds
any tie-break total, so cardinality is optimised first). 240 s caps,
2 workers, nice -n 10, hinted by the previous witness; both runs
FEASIBLE (not optimal), logs in `logs.txt`. Swap annealing at fixed
m=142..145 did not reach penalty 0 (best penalties 7–11) and is not
used. The witnesses, not the solver, are the evidence.

## Verification

```
./run.sh
```
`verify.py` (stdlib) enumerates every (a,d) 6-AP in [1,N] and checks
none lies in the set, plus negative controls ({1..6}, {1,3,5,7,9,11},
[1..30] all detected). `alt_verify.py` is an independent second
implementation enumerating (first,last) pairs with d=(last−first)/5,
plus planted-AP mutation control. Both PASS on both witnesses
(see `logs.txt`); clean-copy run PASS. SHA256SUMS lists all files.

## Authorship and AI disclosure

Signed: David Balsa <davidbp87@gmail.com>. Publication consent: yes.
Produced with Muse (Meta), model Muse Spark 1.3, including adversarial
self-review. David authorised the work and publication; he has not
personally checked the mathematics. Not human peer reviewed.
