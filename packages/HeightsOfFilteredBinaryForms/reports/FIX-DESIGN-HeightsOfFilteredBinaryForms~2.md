# FIX-DESIGN-HeightsOfFilteredBinaryForms~2

Repair of the design review `REV-DESIGN-HeightsOfFilteredBinaryForms` (one finding, five small corrections, three format notes). All nine were checked against the README, the cached AAC26 files, the supplier heads and the pinned Tau Ceti. All nine hold and are applied. Files changed: `packages/HeightsOfFilteredBinaryForms/design/README.md` and `design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Layer 7 Examples: "up to const_1" → "down to const_0". Layer 6 Examples: "one point, where the slope inequality is an equality" → "… an equality at c = h_E = const(z) and strict for the tautological filtration against z = 1_L with L ≠ K·(0, 1)". I compared every Examples paragraph with its Checks and found no other mismatch.

## F01 evidence

- Rounding: ContinuousRankLatticesAndFiltrations §3.3(b) (open head) gives disc_(δ,θ) = (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x, of value x_(θ+δ⌈(a−θ)/δ⌉). So disc_(1,0)(const_(1/2))_a = W iff ⌈a⌉ ≤ 1/2 iff a ≤ 0, which is const_0. This agrees with the Checks of 7.2 and 7.3.
- Slope inequality, one point at 0, R = 1, z = 1_L, c the tautological filtration: T_E(c) = δ − 1, gp(c, h_E) = 0. For L ≠ K·(0, 1), −1 < 0 (strict). At c = h_E, 6.7(c) gives T_E = ‖z‖² = gp.

## C01 (small correction) — applied

7.1 source line now cites LC/PowIdentity.lean for the levels, (a) and (b), and LC/ValuationBound.lean for (b) at a Frobenius datum and at p^i. Evidence: AAC26 PowIdentity.lean lines 39–40 hold the step identity; ValuationBound.lean lines 33–41 hold the Frobenius-datum and P^i forms of (b), and lines 22–32 the excluded jet bound. The plan.json locator is updated to match.

## C02 (small correction) — applied

2.2(g) now reads "ϱ·e − C ≤ rank 𝔟(e) ≤ ϱ·e + C for all large e", with the route rank 𝔟(e)/e → rank 𝔟 ((c), 𝔟(0) = 0). 5.3(a) now says its bounds are ρ_e·e′ ± C for e′ ≥ e. 3.2(a) and the mass-one Check of 2.2 also satisfy the new hypothesis. plan.json 2.2 updated.

## C03 (small correction) — applied

2.5 second Check: "In degree p·m" → "Among the forms of degree p·m, that is in Form_(pm+1), where e_0 = m + 1 and s_0 = 0". It adds "of characteristic p", since the pinned declaration assumes `CharP k p` (BinaryForm/Frobenius.lean line 38), and the Form_(pm) contrast Y^(p−1)·F_0(X^p, Y^p). Plan test updated.

## C04 (small correction) — applied

The Checks of 6.8 and 7.4 now take "a third line ℓ₃, distinct from ℓ₁ and ℓ₂". 6.8 adds that ℓ₃ = ℓ₁ gives 1 + 0 ≤ 1. The Check of 5.7 already says "a third line", which its lax map needs, and is unchanged. Both plan tests are updated to match.

## C05 (small correction) — applied

The 6.2 route now cites "ContinuousRankLatticesAndFiltrationsPartII §8.1(a) with φ = id and ψ(s) = s + a, since shift_a(x) = ψ∘x by ContinuousRankLatticesAndFiltrations §3.3(b) and m(1_S) = rank S". The §8.1 contract line now quotes (a), with the shift law as its case, and names (d) and (e). No other place attributes the shift law to §8.1.

## N01 (format note) — applied

Layer 7 opening paragraph: one sentence says that the laws carry one numbering, (1)–(10), across 7.3–7.5, and where each law lies. The numbers themselves stay, because Downstream consumers cites 7.3(4), 7.4(3), (5) and (8).

## N02 (format note) — applied

"which belong to HeightsOfFilteredBinaryFormsPartII" → "which belong to the planned roadmap HeightsOfFilteredBinaryFormsPartII" (Scope and ownership, "Outside this roadmap").

## N03 (format note) — applied

Needs lines and Dependencies: 3.1 gains 1.1 and 6.2 gains 1.2. 7.1 gains 5.1, and the routes now mark the uses, (1.1(c)) and (5.1(c)). A pattern sweep found that 6.6(a) uses 1.3(b) without listing it, so 1.3 is added to its route, Needs line and Dependencies. plan.json prerequisites are updated to match. No edge points forward.

## Checks run

- Dependency check (gate), after the edits:

      candidate: HeightsOfFilteredBinaryForms is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
      depcheck: 48 roadmaps, 166 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line. The review saw 47 roadmaps and 159 edges. The pre-repair README gated on a scratch copy also gives 48 and 166, so the drift comes from the merge order and content, not from this repair.
- `design.validate_plan` on the edited plan.json: `[]`. `design_summary`: "8 layers, 42 targets, 90 tests, 1 gap (1 for suppliers)". The gap is `product-filtrations`, owned as 6.1, as before.
- Scratch Needs/Dependencies/plan sweep (`deps.py`): every Needs line now matches the plan's `target:` prerequisites, and no route cites a later section. Two paragraphs were already like this before this repair and are left as they are: the Dependencies of 4.6 ("4.1–4.5") and of 6.7 ("6.3–6.6") give ranges wider than their Needs lines. The extra sections are implied by listed ones.
- `roadmaps resolve` on the README gives one lead, ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3. That roadmap is an accepted board design and stands earlier in ORDER.txt, so the lead is a false positive. The same lead was there before this repair, and the review set it aside too.
- A design has no `Suggested.lean`, so there was no elaboration and no `#check` comparison.
- No source fetch was needed (the AAC26 files are cached) and no `needs-references.toml` was written.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2(g), two-sided | const W; tautological line; 5.3(a) one point R = 1, z = 1_S, e = 1; ϱ = 0; ϱ < 0 | rank e·mass, C = 0 ⇒ mass; rank e − 1, ϱ = 1, C = 1 ⇒ 1; bounds e′·rank S ≤ rank H_1(e′) ≤ (e′ + 2)·rank S, C = 2·rank S ⇒ rank S = ρ_1; bounded ranks ⇒ increments 0; ϱ < 0 contradicts rank ≥ 0 (vacuous) | true; the old one-sided form does not apply to 5.3(a) | restated (C02) |
| 5.3(a) route | trivial filtrations, e ≤ ΣR | S(e) = 0, ρ_e = 0, bounds 0 ≤ rank H_e(e′) ≤ 0 ⇒ H_e = const 0, as 5.2 Checks | agrees | wording |
| 2.5 Check 2 | p = 2, m = 1 | Form_3: f_0Y² + f_2X² = F_0(X², Y²), = span{X², Y²} = `frobeniusBinaryForms k 2 1`; Form_2: f_0·Y = Y^1·F_0 with F_0 constant, not in range(expand 2) | corrected claim true, old one false | restated (C03) |
| 6.8 Check, (b) | ℓ₃ ∉ {ℓ₁, ℓ₂}; ℓ₃ = ℓ₁ | ⟨1_(ℓᵢ), 1_(ℓ₃)⟩ = rank(ℓᵢ ∩ ℓ₃) = 0, ⟨const_1, 1_(ℓ₃)⟩ = m(1_(ℓ₃)) = 1: 0 + 0 < 1; for ℓ₃ = ℓ₁: 1 + 0 ≤ 1 | strict only for distinct ℓ₃ | hypothesis added (C04) |
| 7.4 Check, (5) | same lines, FL = const_1 by (8) | 0 + 0 ≤ 1 | agrees | hypothesis added (C04) |
| 6.2 shift law via §8.1(a) | S = W, x = const_0; S = 0 | ⟨const_1, const_a⟩ = a·mass = 0 + a·rank W; ⟨const_0, ·⟩ = 0 = 0 + a·0 | agrees | citation (C05) |
| Layer 7 Examples | disc_(1,0)(const_(1/2)) | value W iff ⌈a⌉ ≤ 1/2 iff a ≤ 0: const_0; distance mass^(1/2)/2 | "down to const_0" true | F01 |
| Layer 6 Examples | one point, c = h_E; c tautological, L ≠ / = K·(0, 1) | ‖z‖² = ‖z‖²; −1 < 0; 0 = 0 | the new wording is true; the old "is an equality" is false | F01 |
| 7.1 levels (C01 locator) | z integer steps within R, q | (q·z)_(qR−j) = z_((qR−j)/q), ⌈R − j/q⌉ = R − ⌊j/q⌋ | agrees with PowIdentity.lean | locator |
| New Needs edges | 3.1→1.1, 6.2→1.2, 6.6→1.3, 7.1→5.1 | all point backward; DFS over plan `target:` prerequisites finds no cycle; validator `[]` | no cycle | N03 |

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1(a) | yes (open head) | yes | ⟨φ∘x, ψ∘y⟩ = ∫ φ(s)ψ(t) dν_(x,y) for increasing φ, ψ of linear growth; s ↦ s + a qualifies |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.3(b) | yes (open head) | yes | shift_c(x) = (s ↦ s + c)∘x; already on the 6.2 Needs line (§3.3) |
| Exact supplier contracts | ContinuousRankLatticesAndFiltrationsPartII §8.1(a), (d), (e) | yes | yes | (d) discretisation d(x, g∘x) ≤ δ·val(⊤)^(1/2); (e) truncations converge |
| 2.5, Checks | Tau Ceti `TauCeti.SpecialLinear.frobeniusBinaryForms` | yes (pin) | yes | homogeneous of degree p·m in the range of `MvPolynomial.expand p`, over k of characteristic p |

## For the maintainer

- No section id, Lean name or heading changed, so citations from other roadmaps are unaffected.
- No new object was introduced, so ownership was not re-checked against open pull requests. The review's duplication audit (product filtrations owned in 6.1) stands.
- The Dependencies ranges of 4.6 and 6.7 are wider than their Needs lines. They were already like this, are harmless, and were left alone.
