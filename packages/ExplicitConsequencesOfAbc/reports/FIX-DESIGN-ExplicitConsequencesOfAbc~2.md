# FIX-DESIGN-ExplicitConsequencesOfAbc~2

Repair of the review REV-DESIGN-ExplicitConsequencesOfAbc of `packages/ExplicitConsequencesOfAbc/design/README.md` and `design/plan.json`. The review has one blocking finding (F01), three small corrections (C01–C03) and two format notes (N01–N02). All six were verified and applied, F01 and N01 in a modified form. `sources.toml` needed no change: every new locator is a file inside a folder the manifest entry already lists. This is the design stage, so there is no `Suggested.lean`. No elaboration and no `#check` pass apply.

## F01 (P2) — applied

9.1, 9.2: at p ≥ 5 the upper bound is now TameSzpiro §1.2 (routes, Needs), with Tau Ceti minimality and reduction-symbol steps. The source's theorem is kept for p = 2, 3. Updated to match: the Conventions route bullet, the Layer 9 Dependencies, the Scope (line 931 restricted to residue characteristic 2, 3) and a new `From TauCetiRoadmap.TameSzpiro`.

## Evidence for F01

- TameSzpiro (#5539, a new roadmap by another author, not draft; not in ORDER.txt) §1.2 at its head fc4ccf4 says: for R a DVR with perfect residue field (its Conventions) in which 2 and 3 are units, the exponent at additive reduction is exactly two, from `d = d_s` and `d_s + 1 − m_s = 2`, with no completeness assumed. `roadmaps overlaps TameSzpiro` shows no open pull request that drops §1.2.
- The pinned Tau Ceti has no such statement. `TateAlgorithm/Terminal.lean` and `Reduction/Curve.lean` have only `two_le_algorithmicOggExponent`, and nothing gives v(Δ) = componentCount + 1 when 2 and 3 are units. So the p ≥ 5 case is imported from TameSzpiro and not planned again. That roadmap's suppliers are EllipticCurves only, so it is the earlier owner.
- The hypotheses cover the use. A terminal W is minimal (`WeierstrassCurve.IsTateTerminal.isMinimal_baseChange`, Invariance.lean:990). s is its reduction symbol (`WeierstrassCurve.reductionSymbol_eq_of_isTateTerminal`, Curve.lean:120). s ≠ I_n means additive reduction (`WeierstrassCurve.forall_reductionSymbol_ne_I_iff`, Curve.lean:149). 𝔽_p is perfect.
- Line 931, now the "Not here" bullet: it is restricted to residue characteristic 2 or 3. It also no longer says the bound "would need" the Artin conductor. It says the bound is not stated here, and why. The case where 2 and 3 are units points to TameSzpiro §1.2.
- The reviewer's test passes: `y² = x³ + 5⁵` over ℤ_(5) has II*, 9 components and ord₅ Δ = 10, so the exponent is 10 − 9 + 1 = 2 by both texts.

## C01 (small correction) — applied

4.1(b) route: "f ≤ m from `algorithmicOggExponent_le_localMinimalDiscriminantValuation` and (c)" → a direct argument, without perfectness, that m = 1 excludes additive reduction: parity, or the Δ expansion in residue characteristic 3 and 2. In Needs, §4.4 and `algorithmicOggExponent` are marked "for (c) only". The unused lemma was dropped from the contracts and the plan.

## Evidence for C01

`TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Curve.lean` line 83 has `variable [PerfectField (ResidueField R)]`, with no `section`/`end` before line 326. It therefore covers the cited lemma and the three iff lemmas. The argument was redone by hand. In residue characteristic 3, v(b₂) ≥ 1 and the terms b₂²b₈, 27b₆², 9b₂b₄b₆ have v ≥ 2, 3, 3, so v(Δ) is 0 (when v(b₄) = 0) or ≥ 2. In residue characteristic 2, v(a₁) ≥ 1 and v(b₂) ≥ 2; v(a₃) = 0 gives v(Δ) = 0; otherwise v(b₂²b₈) ≥ 4, v(8b₄³) ≥ 6, v(27b₆²) ≥ 4 and v(9b₂b₄b₆) ≥ 5. The Mathlib reduction classes (`Reduction.lean` lines 324–350) need no perfectness.

## C02 (small correction) — applied

7.1: "the identification with the covolume is not the source's" → the source states the area-integral bound and the area of a period pair; the `periodLattice` statement is ours. 7.2: "Route (ours)" → "Route", plus the source's bound for its area-based height; the Faltings-height statement is ours. The same repair was made in 6.3, 7.3 and 8.3(b).

## Evidence for C02 and the pattern

- AAC26 P5/MD/TwoCubic.lean (worker extraction): line 138–141 has curveArea W = abs(Im(ω₁·conj ω₂)) under g₂ = c₄/12, g₃ = c₆/216. Lines 96–99 have the lower bound `max^(−1/6) ≤ curveArea`. Lines 156–160 have `12·logMinDiscLog W ≤ naiveCurveHeight W + log 1729`.
- Pattern, P5/SA/CorollariesCondition.lean lines 47–66, with the constants of P5/AS/SzpiroIndex.lean lines 104–132:
  - the source states 6.3(a)'s particular form, 7(A(d, 36m + 40) + 12);
  - it states 6.3(b) with 7(A(d, 40) + 12)(1 + D_F);
  - it states 7.3's particular forms 2C(d, 3m + 7) + 15 and 2(A(d, 3m + 7) + 12), for its area-based height;
  - it states 8.3(b) with 6¹²·36⁷·max(K(36m + 40), 1)⁷ (lines 22–25, `maxSzpiroIndex`).

  Each section now says which statements are the source's. The sharper constants (+8, (4/3)C + 13, 2(A + 7)) and the Faltings-height forms stay ours. 8.3's locator gains P5/SA/CorollariesCondition.lean.
- Unchanged, because the source does not state them in the cached files: 5.3's "h_fin(j) ≤ δ(W) is ours" (no `≤ naiveCurveHeight` or `≤ logMinDisc` statement besides the 1729 bound) and 6.1's "n(W) with 8 is ours" (the source has 9: TwoCubic.lean line 177).

## C03 (small correction) — applied

"belong to EffectiveAbcInequalities / EffectiveRothRidoutAndSubspaceTheorems / ExplicitConsequencesOfAbcPartII" → "are outside this roadmap; planned under the name …". The Downstream consumers entries now read "a roadmap … planned under the name …". The plan.json consumer entries say the same.

## Evidence for C03

None of the three is on content main, among the open heads (`roadmaps list`) or in ORDER.txt. ExplicitConsequencesOfAbcPartII exists only as a triaged target package on board main (`packages/ExplicitConsequencesOfAbcPartII/target.md`, commit 70a94f3bb, no design). The other two are names only. The review's "none … among the board's packages" missed that package, but the repair is the same.

## N01 (format note) — applied differently

The table "Numbering used by the consumers" and the "filed …" paragraph were deleted, not kept without "filed". Their premise is false: the Part II target on board main cites this design's ids 1.1–3.3 directly. The one remark not stated elsewhere (period-area height = h_Fal on a globally minimal W) moved into 10.1's route.

## N02 (format note) — applied

10.3 Check: "Tau Ceti's d(n) ≤ 2√n" → "Tau Ceti `Nat.card_divisors_le_two_mul_sqrt` gives d(n) ≤ 2·⌊√n⌋" (TauCeti/NumberTheory/Divisors.lean:229, `#n.divisors ≤ 2 * n.sqrt`). A contract line was added. The unused `NumberField.prod_abs_eq_one` contract line was deleted, and with it "the product formula" in the Scope's Mathlib list. No route uses it; h(1/x) = h(x) is `Height.logHeight₁_inv`.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1(b) f ≤ m (new route) | m = 1 with v(c₄) > 0 in residue characteristic ≥ 5, 3, 2; `y² = x³ + 1` at 2 and 3; `y² = x³ + x` at 3; 11a1 at 11 | char ≥ 5: v(c₆²) = 1, odd, impossible; `y² = x³ + 1`: v₂(Δ) = v₂(−432) = 4 ≥ 4, v₃(Δ) = 3 ≥ 2; `y² = x³ + x` at 3: v₃(c₄) = v₃(−48) = 1, v₃(Δ) = v₃(−64) = 0; 11a1: v(Δ) = 5, v(c₄) = v(496) = 0, multiplicative | holds, no v(Δ) = 1 with v(c₄) > 0 | route replaced |
| 9.1 at p ≥ 5 via TameSzpiro §1.2 | `y² = x³ + 5⁵` (II*); `y² = x³ + p` (II); `y² = x³ + 25x` at 5 (I₀*); negative control `y² = x³ − 2x` at 2 | 10 = 9 + 1; Δ = −432p², 2 = 1 + 1; 6 = 5 + 1; at 2: 9 ≠ 2 + 1, so the units hypothesis of §1.2 is needed (existing Check: 3 ≤ 9 ≤ 9) | holds | route cites §1.2 |
| 9.2 at additive p ≥ 5 | `y² = x³ + 5⁵` at 5 | f₅ = 10 − 9 + 1 = 2 = 2 + ord₅ 1728 | holds | route cites §1.2 |
| Scope bullet, residue characteristic 2, 3 | v(1728) when 2, 3 units; ℤ₂ | v(1728) = 0, bound = 2; at 2: 2 + 6 = 8 = f₂(`y² = x³ − 2x`) | consistent with 9.1, 9.2 | sentence restricted |
| 7.1 / 7.2 attribution | TwoCubic.lean lines 96–99, 138–141, 156–160 | area ≥ max^(−1/6); area = abs(Im(ω₁·conj ω₂)); 12·h_area ≤ n(W) + log 1729 | source states both | wording |
| 6.3, 7.3, 8.3(b) attribution | SzpiroIndex.lean lines 104–132; CorollariesCondition.lean lines 22–25, 47–66 | 7(A(d, 36m+40) + 12); 7(A(d, 40) + 12); 2C(d, 3m+7) + 15; 2(A(d, 3m+7) + 12); 6¹²·36⁷·max(K(36m+40), 1)⁷ | equal to the README's particular forms | wording |
| 10.1 h_Fal = source's area height | 11a1 | covol ≈ 1.8515, −(1/2)·log 1.8515 ≈ −0.308 = h_Fal of the Check | holds | clause added |
| 10.3 Check (N02) | n = 720, k = 2; n = 0 | 2·⌊√720⌋ = 52 ≥ 30 = d(720), 52 ≤ 256·√720 ≈ 6869; `Nat.divisors 0 = ∅` | holds | name added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1, 9.2 | TameSzpiro §1.2 | yes, open #5539 head fc4ccf4 | yes | DVR, perfect residue field, 2 and 3 units, not complete; exponent 2 at additive reduction |
| 9.1, 9.2 | EllipticCurves §4.4 | yes, main | yes | unchanged |
| 4.1 | EllipticCurves §4.1, §4.4 | yes, main | yes | §4.4 now only for (c) |
| 7.2 | EllipticCurvePeriodsAndModularParametrizations §5.2; ArakelovGeometryAndAbelianHeights §3.1 | yes, main | yes | unchanged citations, wording only |

## Checks

- Gate: `tauceti-roadmap … gate --candidate packages/ExplicitConsequencesOfAbc/design/README.md --only ExplicitConsequencesOfAbc --order merge-order/ORDER.txt --content <content>`:

      candidate: ExplicitConsequencesOfAbc is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
      depcheck: 39 roadmaps, 129 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. TameSzpiro is not in ORDER.txt, so its citation adds no counted edge: a scratch copy with only that citation added gave the same 39/129/0.
- Plan validator (`design.validate_plan`): `[]`. Summary: 10 layers, 34 targets, 104 tests, 1 gap (1 for suppliers). plan.json is still `json.dumps(indent=1, ensure_ascii=False)` with a trailing newline.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The four new Tau Ceti names were checked by hand at the pin: Invariance.lean:990, Curve.lean:120, Curve.lean:149, Divisors.lean:229.
- Ownership: TameSzpiro (open, closest in vocabulary 0.48) was read. It now supplies 9.1 and 9.2 at p ≥ 5. Nothing else is shared; its reduction-class bound and primitive radical are other statements than 8.2–8.3. No other ownership changed.

## For the maintainer

- New dependency: TameSzpiro (#5539, open, not in ORDER.txt) is now a supplier of 9.1 and 9.2, and so of the headline on conductor exponents. The gate does not count it. When this design's pull request opens, its merge-order paragraph should name TameSzpiro.
- The review's questions are not findings, but:
  - 1.1's locator now says that P5/MD/JInvHxdef.lean bounds the finite-place sums through Mathlib's split by places. It does not state h = h_fin + h_∞: its lines 211–228 use `NumberField.logHeight₁_eq` inside proofs.
  - No second locator was added for 9.1's upper bound. Lockhart–Rosen–Silverman and Brumer–Kramer bound the Artin conductor, which reaches the algorithmic exponent only through Ogg–Saito. Papadopoulos's tables would be a genuine second locator at 2 and 3, but they were not fetched.
- Consumers: board main's ExplicitConsequencesOfAbcPartII target cites 1.1–3.3 by this design's ids. No id it cites changed.
