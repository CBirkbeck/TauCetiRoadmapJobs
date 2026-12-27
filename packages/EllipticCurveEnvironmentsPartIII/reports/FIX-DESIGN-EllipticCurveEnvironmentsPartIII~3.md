# FIX-DESIGN-EllipticCurveEnvironmentsPartIII~3

This round repairs the design (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`) against the
review REV-DESIGN-EllipticCurveEnvironmentsPartIII~2 (codex, head f15e55f). The review has two findings,
F01 and F02, both P2. It has no small corrections and no format notes. I verified both findings and
applied them. No numbered theorem changed. Four sentences of the README changed: the Summary sentence,
two supplier-contract bullets, and one Check in 1.1a where the same slip occurs. `design/plan.json` and
`sources.toml` are unchanged.

## F01 (P2) — applied

Change (Summary, first headline): "The same holds … over any field with a nonarchimedean absolute value for which |a|, |b| ≤ 1." → "The same parameter and scaling laws hold …; there nonzero points of finite order have ρ(P)⁴ ≥ |p| for every prime p with |p| < 1, which is 1/p at the places of ℂ over p …"

Evidence. The finding is right. In the old sentence, "the same" includes the bound ρ(P)⁴ ≥ 1/p, and
over a general nonarchimedean field that bound is false. The README's own Check in 1.1a ("Order 2 in
characteristic 2") is a counterexample. Take K = 𝔽₂((u)) with abs(u) = 1/2, the curve y² = x³, and
P = (u⁻², u⁻³). Then y² = u⁻⁶ = x³. P is nonsingular in Mathlib's sense
(`WeierstrassCurve.Affine.nonsingular_iff'`): −3x² = u⁻⁴ ≠ 0 in characteristic 2. Mathlib's negative
is (x, −y) = (x, y), so 2P = 0 and P ≠ 0. But ρ(P) = 4^(−1/2) = 1/2, and ρ(P)⁴ = 1/16 < 1/2.

What 1.1a states is clause (f): |p| ≤ ρ(P)⁴ for every nonzero P of finite order and every prime p with
|p| < 1. The new sentence says exactly that. It also keeps the two laws that do hold in general:
|x/y| = ρ when ρ < 1, by 1.1a(a), and ρ(nP) = |n|ρ(P) when ρ⁴ < |n|, by 1.1a(d). At the
counterexample it reads 0 ≤ 1/16, and at a place of ℂ over p it gives 1/p.

I wrote the review's suggested sentence in the README's notation. The suggestion itself is correct.
At most one prime has |p| < 1: if two distinct primes p and q did, then 1 = |αp + βq| ≤ max(|p|, |q|) < 1,
a contradiction. So "every prime p with |p| < 1" picks out the residue characteristic when it is
positive, and no prime otherwise.

Pattern search. I looked for the bound 1/p used with an absolute value that is not the normalised one at
a place over p ("1/p", "ρ(P)⁴", "nonarchimedean absolute value" in the README and `plan.json`). There is
one more occurrence: the Check "Characteristic p" in 1.1a said "over ℚ_p, |p| = 1/p". In 1.1a, K carries
an arbitrary nonarchimedean absolute value, and for a power |·|_p^c of the p-adic one, |p| = p^(−c). The
Check now reads "over ℚ_p with the p-adic absolute value, |p| = 1/p". The other hits are already
correct, because they are at places of ℂ over p, where |p|_w = 1/p (LocalDifferentsThroughEmbeddings
§4.10): 1.1(f), the route of 1.1, the comparison item 3 after Layer 4, and the 1.1 statement and tests
in `plan.json`. The plan's `summary` field makes no torsion claim.

## F02 (P2) — applied

Change (Exact supplier contracts, EllipticCurveEnvironmentsPartII): §2.7 "the identities ρ²max(1, |x|) = 1 and ρ³max(1, |y|) = 1" → "… ρ(P)²max(1, |x(P)|) = 1 and ρ(P)³max(1, |y(P)|) = 1 for P ≠ 0"; §2.7a "the same identities and" → "the same identities, for P ≠ 0, and".

Evidence. The finding is right. The README's conventions set ρ(0) = 0 and x(0) = y(0) = 0 (Conventions,
"Points, places and the metric", and 1.1a). So at P = 0 both left sides are 0·1 = 0, not 1. The only
use of these identities is the route of 1.1a, which already says "for P ≠ 0". The supplier as filed
also has the guard: EllipticCurveEnvironmentsPartII's filed §7(b) says "for P ≠ 0". So does its design
on the board (head 60afa59), in 2.7(b) and 2.7a(ii). The corrected contract therefore asks for what the
supplier plans to state. The ultrametric laws stay quantified over all points: at P = Q = 0 they read
0 ≤ 0, and at n = 0, ρ(0) = 0 ≤ ρ(P).

Pattern search. I looked for "ρ²", "ρ³", "ρ(P)²", "max(1, |y" and "identit" in the README, and for
"max(1" in `plan.json`. The other occurrences are the definition of ρ in the Conventions and in 1.1a,
both with "for P ≠ 0", and the route of 1.1a, which also has it. None needed a change. The plan's
supplier entry for EllipticCurveEnvironmentsPartII describes §2.7a in words and states no identity.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, general-field torsion bound (new) | K = 𝔽₂((u)), abs(u) = 1/2, y² = x³, P = (u⁻², u⁻³) | 2P = 0, P ≠ 0; ρ⁴ = 1/16; abs(2) = 0, so the bound reads 0 ≤ 1/16 (true); the old reading 1/2 ≤ 1/16 is false | holds | F01 |
| Summary, the same at places of ℂ | place over p, abs(p) = 1/p | the bound reads 1/p ≤ ρ⁴, which is 1.1(f) | agrees with 1.1(f) | none |
| Summary, residue characteristic 0 or trivial absolute value | ℂ((u)); trivial abs | no prime has abs(p) < 1, so the clause is vacuous; by 1.1a(d), ρ < 1 and abs(n) = 1 give ρ(nP) = ρ(P), so no nonzero torsion point has ρ < 1 | consistent | none |
| Summary, rescaled absolute value | ℚ_p with abs = abs_p² | abs(p) = p⁻²; ρ is ρ_std², so ρ⁴ ≥ p⁻² is the same as ρ_std⁴ ≥ 1/p | invariant under the rescaling; the literal "1/p" would not be | none |
| Summary, parameter and scaling laws over K | the same char-2 point; n = 2, 3 | abs(t) = abs(u) = 1/2 = ρ; for n = 2, ρ⁴ = 1/16 < abs(2) = 0 is false, so nothing is claimed; for n = 3, abs(3) = 1 > 1/16 and ρ(3P) = ρ(P) = 1/2, since 3P = P | holds | none |
| At most one prime has abs(p) < 1 | primes p ≠ q with α p + β q = 1 | 1 ≤ max(abs(p), abs(q)) < 1 | contradiction, so the prime is unique | none |
| Supplier §2.7 identities | P = 0 | ρ(0)²·max(1, 0) = 0 ≠ 1 | the guard P ≠ 0 is needed | F02 |
| Supplier §2.7 identities | 2Q = (129/100, −383/1000) on y² = x³ − 2, over 2 and over 5 | over 2: ρ = 1/2, abs(x) = 4, abs(y) = 8, giving (1/4)·4 = 1 and (1/8)·8 = 1; over 5: ρ = 1/5, abs(x) = 25, abs(y) = 125, giving (1/25)·25 = 1 and (1/125)·125 = 1 | holds for P ≠ 0 | none |
| Supplier §2.7a identities | char-2 point above; (0, 0) on y² = x³ + 3x over ℚ₅ | (1/4)·4 = 1 and (1/8)·8 = 1; ρ = 1, max(1, 0) = 1, giving 1·1 = 1 twice | holds for P ≠ 0 | none |
| Supplier ultrametric laws, all points | P = Q = 0; n = 0 | 0 ≤ max(0, 0); ρ(0P) = 0 ≤ ρ(P) | holds without a guard | none |
| 1.1a Check "Characteristic p" (qualifier) | ℚ_p with abs_p; with abs_p^c | abs(p) = 1/p; abs(p) = p^(−c) | the qualifier pins the normalisation | applied |

## Checks

Dependency check (`gate --candidate … --only EllipticCurveEnvironmentsPartIII`):

```text
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 958 edges, 0 problem(s)
```

Section check (`gate --sections … --name EllipticCurveEnvironmentsPartIII`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against d65c6f54da46 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. The worker's sign check (`depgraph.sign_problems`) on the edited README returns no problem, and so do the report checks (finding coverage, the citation table, `validate_plan`, the file checks). `design_summary`: "4 layers, 18 targets, 44 tests, 0 gaps". This is a design, so there is no
`Suggested.lean` and nothing was elaborated.

Supplier citations of the changed unit 1.1a (the Check edit in 1.1a counts as a change to it):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1a | EllipticCurveEnvironments §3.9 | yes, at the head of its open pull request (#9292 at 597216f) | yes | (a) defines chord slopes and the chord sum X = m² − x − u, Y = m(x − X) − y; (b) gives xu + uX + Xx = a − 2m(y − mx) and xuX = (y − mx)² − b; (e) identifies Mathlib's slope with a chord slope; (f) extends this to a, b ∈ F. 1.1a uses these with general coefficients over K. |
| 1.1a | EllipticCurveEnvironmentsPartII §2.7a | in the board design of EllipticCurveEnvironmentsPartII (head 60afa59), not on main or in an open roadmap pull request | yes | (i): ρ(P + Q) ≤ max(ρ(P), ρ(Q)) and ρ(nP) ≤ ρ(P) over any field with a nonarchimedean absolute value and abs(a), abs(b) ≤ 1, with no discriminant condition; (ii): for P ≠ 0, ρ²·max(1, abs(x)) = 1 and ρ³·max(1, abs(y)) = 1. These are exactly what the corrected contract lists. |

## For the maintainer

- About the review's question on inspectable supplier designs: EllipticCurveEnvironmentsPartII has a
  design on the board, at the head of the branch of its FIX-DESIGN round 2 (60afa59). Its 2.7 and 2.7a
  state the disc laws this design uses, including the P ≠ 0 guard. I did not look for a design of
  LocalDifferentsThroughEmbeddings, because neither finding depends on it.
- No Lean name, section id or citation that another roadmap uses has changed.

## Beyond the filed text

Nothing new. The Summary sentence now states what 1.1a(f) already states, and 1.1a was already an
addition of the design. The qualifier in the "Characteristic p" Check only fixes the normalisation of an
existing Check.

## Doubts about the filed text

none

## Filed text

none touched
