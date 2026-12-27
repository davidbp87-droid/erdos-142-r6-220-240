# Submission — Erdős Problem #142 (finite partial result)

- Problem: 142 ($10,000 prize, open). This is a finite partial result;
  it does not solve #142 and is not prize-eligible.
- Name to credit: David Balsa <davidbp87@gmail.com>
- Publication consent: yes, you may publish this submission, my name,
  and the verdict.
- Repository: https://github.com/davidbp87-droid/erdos-142-r6-220-240

Claim: explicit 6-term-arithmetic-progression-free subsets giving
r_6(220) ≥ 129 and r_6(240) ≥ 141, with derived prefix bounds
r_6(205)≥117, r_6(210)≥121, r_6(215)≥125, r_6(225)≥130, r_6(230)≥134,
r_6(235)≥138. Lower bounds only; no optimality or upper bound claimed.
Context: OEIS A003005 exact table ends at r_6(147)=95; Kawane
(Dec 2026) witnesses to N=154; Iban Ameztoy (EPAD VERIFIED
2026-12-27, jh0zs1) twelve bounds to r_6(200)≥121. No r_6 witness at
N>200 was located on 2026-12-27 in EPAD Dec-2026 submissions, Zenodo/
DataCite searches, or teorth/erdosproblems issues (dated negative
search, not a priority proof; direct A003005 fetch not obtained,
declared in README). Densities are below 121/200; nothing at N≤200
is improved. Target runs 122@200 and 144@240 were UNKNOWN.

How to check: `./run.sh` — two independent stdlib verifiers
((a,d)-enumeration and (first,last)-pair enumeration) with negative
and planted-AP controls, both PASS. Search code (CP-SAT) and logs
included; the JSON witnesses are the evidence.

AI disclosure: produced with Muse (Meta), model Muse Spark 1.3,
including adversarial self-review. David Balsa authorised the work,
publication and this submission; he has not personally checked the
mathematics. Not human peer reviewed.

Signed: David Balsa <davidbp87@gmail.com>
