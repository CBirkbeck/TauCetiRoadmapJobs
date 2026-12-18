# FIX-RT-GaussianModelsFromPlanarPricesPartII~1

This round repairs the package after red-team round 1, passes a and b, both of 9435b88.

- Pass a raised no finding, four small corrections (C01–C04) and one format note (N01).
- Pass b raised one finding (F01, P2; its adversarial table calls it R01) and one small correction (C01).

Every item is right and every item is applied; none is disputed.

What changed:
- `packages/GaussianModelsFromPlanarPricesPartII/README.md`: 11 lines. These are the Conventions (Paths, Formal statements), the sentence after 1.2(d), the locator of 1.1, step 1 of the route of 3.2, step 1 and the route detail of 4.1, the needs line and step 1 of 4.3, the Dependencies paragraph of Layer 4, and the route of 9.2(a).
- `Suggested.lean`: one bullet of the module docstring (the pattern of N01). No declaration, binder or body changed.
- `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-GaussianModelsFromPlanarPricesPartII~1b/F01 (P2) — applied

Old → new (4.1, step 1). Old: equality of (block) from base 8.4(a) and 8.5(c), triangular inequality from the sum bound 8.5(a). New: lower half exactly by the block bound at the index legs (G = s); upper half by the sum bound at G = s + 4ρ, factor 2^(4ρ/s); triangular inequality exactly by a degree-1 local degeneration (base 8.1).

**Evidence.** The finding is right on all three counts.
- The sum bound (base 8.5(a)) bounds the value of a sum from above. The triangular inequality of RealisationOfMatrixRankFunctionals 7.1 (block) bounds the value at [[t, w], [0, t′]] from below, so the sum bound cannot give it.
- The block bound (base 8.5(c)) cannot apply to the triangular contraction: on the support of w the two index legs read different blocks.
- On the diagonal contraction, both index legs read the block on the support, and they lie at (0, 0) and (0, s). So W(y|_S) = s (base 3.4, a segment), and G = s satisfies 0 < G ≤ W(y|_S). That gives the lower half exactly.
- The upper half comes from the sum bound. The diagonal tensor is the sum of the two block tensors, and every position lies within ρ of (0, 0) or (0, s). So W(y) ≤ s + πρ < s + 4ρ = G. Passing from e_G to e_s raises to the power p = G/s (base 7.4(c)). Then (a^(1/p) + b^(1/p))^p ≤ 2^(p−1)·(a + b) by convexity of x^p, so the factor is 2^(4ρ/s), which tends to 1.
- The triangular inequality comes from a local degeneration. Multiply the row-index letters of t and the column-index letters of t′ by X. Then t and t′ have degree 1, w has degree 2 and the zero block has degree 0. So the coefficient of X is the diagonal tensor and the constant coefficient is 0. Base 8.1 gives e_G(diag) ≤ e_G(triangular), with equal weights and constants, at every stage.
- The source has exactly this split (AAC26, PT/ScalarColumnImage2.lean, extraction lines 162–178):
  - the lower half from a Boolean block bound and two restrictions (lines 112–119, 162–168);
  - the upper half from the subadditivity lemma, the only one that uses the leg-norm hypothesis (lines 103–110, 169–176);
  - the triangular inequality from the grading lemma (lines 121–124) with degrees (1, 0) on the rows, (0, 1) on the columns and e = 1 (lines 177–178).

The review's repair cited base 8.5(c) and 8.1 and is applied in substance. I rewrote it in my own words, gave the factor 2^(4ρ/s) explicitly, and dropped base 8.4(a), which none of the three parts uses.

**Check of the repair.** Take C and D points, the rank functional of RealisationOfMatrixRankFunctionals 7.1 (Checks), and t = t′ = w = (1). Then:
- lower half: 1 + 1 ≤ rank(I₂) = 2;
- upper half: 2 ≤ 1 + 1;
- triangular: rank [[1, 1], [0, 1]] = 2 ≥ 2;
- degeneration: [[X, X²], [0, X]] has coefficient I₂ at X and 0 at X⁰.

With κ′ = ι′ = ∅, diag(t, t′) = t and the lower half reads e(t) + 0 ≤ e(t), since N vanishes on empty index sets (RealisationOfMatrixRankFunctionals 7.1, API).

**Pattern.** (block) is derived only in 4.1. The other uses of the base's Layer 8 bounds are the copying bound in 4.1 (col)/(row), 4.3 and 4.4 step 3, which were checked and are correct. The needs line of 4.1 (GaussianModelsFromPlanarPrices §§3.4, 7.4 and 8.1–8.6) already covers 8.1, 8.5 and 7.4(c), so no citation changed.

## RT-GaussianModelsFromPlanarPricesPartII~1a/C01 (small correction) — applied

Old → new (1.2, after (d)). "Euclidean Gaussian functionals on every Euclidean space ℝ^q exist" → "Over every field K that carries a flat, ℚ among them (base 3.5, 6.5), Euclidean Gaussian functionals over K on every ℝ^q with q ≥ 1 exist", plus ℝ^0 by the pull-back (b), and none over the zero ring.

**Evidence.**
- 4.2 sits in Layer 4, whose standing hypothesis is a flat F over a field K, with tag functionals over K.
- Base 3.5 makes a flat over K from a geometric price over K, and its second Check gives such a price over every number field. Base 6.5 gives a certificate, whose flat is over ℚ.
- Over the zero ring, (1) = 0. So (zero) of RealisationOfMatrixRankFunctionals 7.1 gives N(((ζ, 0)), ((ξ, 0)), (1)) = 0, which contradicts (iii), exp(‖ξ − ζ‖²/2) ≥ 1.
- The map ℝ^0 → ℝ^1 is affine and preserves distances, and (iii) on ℝ^0 asks for the value exp(0) = 1.

**Pattern.** No other sentence claims existence. The Summary, 1.3, 1.4 and the Lean theorems all take N as a hypothesis.

## RT-GaussianModelsFromPlanarPricesPartII~1a/C02 (small correction) — applied

Old → new (1.1 locator). Old: "AAC26, GM/Step.lean (the step of a ray, its two bounds and its relative size at ξ = 0); …". New: "AAC26, TF/TagPreorder.lean (the step of a ray, as a greatest lower bound); GM/Step.lean (its two bounds and its relative size at ξ = 0); …".

**Evidence.**
- AAC26 TF/TagPreorder.lean, extraction lines 166–168, defines the step as the greatest lower bound of the U(γ(y), c − y·b) ⊔ K(k₀) over y ≥ 0, with ⊤ when there is none.
- GM/Step.lean has the two bounds at extraction lines 41–48 and the tail at σ = 0 at line 51.

The review also asked for the file to be added to the list of files in the manifest's note. `sources.toml` has no such list: its `locator` names folders, TaggedFunctionalRealization among them, and its `version_note` says every file the README names was read through the service at the same commit. So the manifest needed no change.

## RT-GaussianModelsFromPlanarPricesPartII~1a/C03 (small correction) — applied

Old → new. Conventions (Paths): d_I(x, x′) added. Needs line of 4.3 and the Layer 4 Dependencies: "EntropyProfilesAndGaussianModels §4.3" → "§§4.1, 4.3, 5.3 and 5.6". Step 1 of 4.3: "the hull comparison of step 3 of 4.4, which uses only base 7.4(a), 8.1 and 8.5(b)" → "the comparison of steps 2 and 3 of 4.4", with the inputs named.

**Evidence.**
- EntropyProfilesAndGaussianModels §5.3 (open head) defines d_I and states (b), d_I² = ⟨x, x⟩ + ⟨x′, x′⟩ − 2⟨x, x′⟩.
- §5.6 gives the strict chain, the times ξ_i and the Gram formula. §4.1 defines common chains.
- Step 2 of 4.4 uses §5.6 and base 9.1, 9.3. Step 3 uses base 7.4(a), 8.1 and 8.5(b). Neither cites 4.3.
- With base 9.4, the pair value tends to Σ_r (ξ_r − ξ′_r)²·e_r/2 = d_I(x, x′)²/2.

4.4 is not added to the needs line of 4.3: 4.4 needs 4.3, and the inputs are listed item by item instead. The reader check below shows no own cycle.

**Pattern.** d_I is used in 4.3 and in the second Check of 4.4. The needs line of 4.4 already cites §§5.3–5.6.

## RT-GaussianModelsFromPlanarPricesPartII~1a/C04 (small correction) — applied

Old → new (9.2, route of (a)). "smoothed_ℓ(T) ≤ reg_ℓ(T) by Z = 1, of value 0 (base 2.1, (const))" → "… (base 2.1, API)".

**Evidence.** In the base's accepted design, (const) of 2.1 covers only the case where all labels are equal. The first API item of 2.1 gives val(1; y) = 0 for every y, since 1 ≈ 1 ⊗ 1 and (mul) applies.

**Pattern.** The only other citation of (const) is the first Check of 10.2, where y is constant, and it is correct there.

## RT-GaussianModelsFromPlanarPricesPartII~1a/N01 (format note) — applied

Old → new (Conventions, Formal statements). `IsSquareIntegrableFiltration` and `supConv` move from the list "of EntropyProfilesAndGaussianModels" to the list "of ContinuousRankLatticesAndFiltrations and RealisationOfMatrixRankFunctionals".

**Evidence.** Both are ContinuousRankLatticesAndFiltrations 3.1 and 7.1, as their docstrings say. Their bodies are identical to those of that roadmap's companion file (checked by diff at its open head).

**Pattern.** The module docstring of `Suggested.lean` had the same grouping: "L² filtrations, convolution, … restate the companion file of EntropyProfilesAndGaussianModels". It now says that L² filtrations and convolution restate ContinuousRankLatticesAndFiltrations (3.1, 7.1) as well.

## RT-GaussianModelsFromPlanarPricesPartII~1b/C01 (small correction) — applied

Old → new (3.2, step 1). "the set of (x, t) ∈ B with q_ℓ(x) ≤ t/Σ_ℓ w_ℓ", with the terms t/Σ_ℓ w_ℓ → "the set of (x, r) ∈ M × ℝ with (x, (Σ_ℓ w_ℓ)·r) ∈ B and q_ℓ(x) ≤ r", with the terms r; a sentence for L empty added.

**Evidence.**
- AAC26 UL/AddSubmonoid.lean, extraction lines 70–75, defines X this way.
- For Σ_ℓ w_ℓ > 0, the map (x, t) ↦ (x, t/Σ_ℓ w_ℓ) is a bijection between the old and the new X, so nothing else in the route changes.
- For L empty, Σ_ℓ w_ℓ = 0 and the new X is {(x, r) : (x, 0) ∈ B}. The conclusion of the theorem is then (H1).
- The statement and the Lean signature, which writes (H2) as `(d, (∑ ℓ, w ℓ) * r) ∈ B`, were already division-free.

**Pattern.** No other step divides by Σ_ℓ w_ℓ.

## Checks

- **Elaboration.** `lake env lean packages/GaussianModelsFromPlanarPricesPartII/Suggested.lean`, run from the content checkout, gives four warnings "declaration uses `sorry`" (lines 619, 638, 672 and 739), no error, in 1.4 s.
- **Signatures.** I ran `#check @` on all 60 declarations, appended to the old file and to the new one. The outputs are identical; only the line numbers of the `sorry` warnings move, by one, because the docstring bullet gained a line. No binder was lost and none changed.
- **Dependency check.** The command of the brief prints `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Full gate** on a scratch copy of the three files:
  `gate GaussianModelsFromPlanarPricesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL`.
  The only failure, `git=1` ("not a git repository"), is an artefact of the scratch copy.
- **Reader of needs lines.** I ran the content repository's reader (`gen_umbrella`, `Tree.refs`) on a scratch tree: this README, the base's accepted design and the five suppliers.
  - On all 24 needs lines, the own ids read are exactly the ids written before the first semicolon.
  - No reference is unresolved, and there is no forward or self edge.
  - The new references are EntropyProfilesAndGaussianModels §§4.1, 5.3 and 5.6 (needs line and Dependencies of 4.3, and the route) and RealisationOfMatrixRankFunctionals §7.1 (prose of 1.2), all resolved there.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1 (block), lower half | C, D points, rank, t = t′ = (1); κ′ = ι′ = ∅ | 1 + 1 ≤ rank(I₂) = 2; e(t) + 0 ≤ e(t); W of two index legs at distance s = s, so G = s is allowed | holds | F01 |
| 4.1 (block), upper half | same; ρ = 0.01, s = 1 | 2 ≤ 1 + 1; W ≤ s + πρ = 1.0314 ≤ s + 4ρ = 1.04; factor 2^(4ρ/s) = 2^0.04 ≈ 1.028 → 1 as ρ → 0 | holds | F01 |
| 4.1 (block), triangular | t = t′ = w = (1) | rank [[1, 1], [0, 1]] = 2 ≥ 2; degeneration [[X, X²], [0, X]] has coefficient I₂ at X¹ and 0 at X⁰ | holds | F01 |
| 4.1, the sum bound as the source of the triangular inequality (old text) | base 8.5 Check, two points at distance 1, G = 1 | e₁(e₀⊗e₀ + e₁⊗e₁) = 2 = 1 + 1: an upper bound on a sum, never a lower bound on the triangular matrix | old route wrong | F01 |
| 1.2 existence sentence | zero ring; ℝ^0; ℚ with q = 1, ξ − ζ = 1 | (1) = 0 gives pair value 0 < exp(‖ξ − ζ‖²/2); ℝ^0: value exp(0) = 1 by pull-back; 4.2 gives e^(1/2) ≈ 1.6487 | holds; none exist over the zero ring | C01 |
| 3.2 step 1 | L = ∅; ℕ² with max, B = {((a₁, a₂), (a₁ + a₂)/2)}; two ℓ of weight 1 | X = {(x, r) : (x, 0) ∈ B}, conclusion = (H1); X = {((n, n), n)}, q(x) = r = n, q̃ = max = q; old and new X related by (x, t) ↦ (x, t/2) | holds for every L | ~1b/C01 |
| 4.3 step 1 | x = x′; x = F(π_({0})), x′ = zero on I = {0} | d_I = 0, e_1 → 1 (base 9.4 gives 0); ξ₀ = 1, ξ′₀ = 0, e₀ = log 2, d_I² = log 2, e_1 → 2^(1/2) ≈ 1.414, as in the 4.4 Check | holds | C03 |
| 9.2(a), value of Z = 1 | two legs with distinct labels | (const) does not apply; val(1) = 2·val(1) by (mul), so val(1; y) = 0 | holds | C04 |
| N01 lists | both companion files | bodies of `IsSquareIntegrableFiltration`, `supConv` identical to ContinuousRankLatticesAndFiltrations' file; lists 8 + 2 and 22 − 2 names; every Lean name still in the README (gate readme-ids-missing=0) | consistent | N01 |

## Supplier citations of the changed sections

Each citation was checked at the open head of the supplier's pull request. GaussianModelsFromPlanarPrices was checked in its accepted design on the board, which is its only text.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealisationOfMatrixRankFunctionals §8.3 | yes | yes | needs line unchanged; locator only changed |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.3, 10.1, 10.3 and 12.3 | yes | yes | unchanged |
| 1.2 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.6 and 8.3 | yes | yes | 7.1 (zero): N(b, a, 0) = 0, used for the zero ring |
| 1.2 (prose) | GaussianModelsFromPlanarPrices §§3.5 and 6.5 | yes (design) | yes | flat over K from a geometric price; certificate over ℚ |
| 4.1 | GaussianModelsFromPlanarPrices §§3.4, 7.4 and 8.1–8.6 | yes (design) | yes | 8.1 local degeneration of degree e with the coefficient condition of 1.1; 8.5(a) needs W(y) ≤ G; 8.5(c) needs 0 < G ≤ W of the positions of S; 7.4(c) |
| 4.1 | RealisationOfMatrixRankFunctionals §§7.1, 7.2, 7.4 and 7.6 | yes | yes | (block) as equality and inequality |
| 4.3 | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.5(b) and 9.1–9.4 | yes (design) | yes | 9.3 needs Y_0 ≤ π_I, met by Y_0 = π_I; 9.4 exact value |
| 4.3 | RealisationOfMatrixRankFunctionals §7.4 | yes | yes | unchanged |
| 4.3 | EntropyProfilesAndGaussianModels §§4.1, 4.3, 5.3 and 5.6 | yes | yes | common chains (4.1); d_I and 5.3(b); strict chain, times, Gram formula (5.6) |
| 9.2 | GaussianModelsFromPlanarPrices §§1.1 and 2.1 | yes (design) | yes | 2.1 API: val(1; y) = 0 |

3.2 cites only 3.1 and Mathlib; its needs line is unchanged.

## Ownership against open pull requests

The repair adds no construction and no target. It names one more source file at an existing locator and cites existing supplier sections, so no ownership question arises. `additions.json` stays empty and no gap is declared.

## For the maintainer

- **No name changed.** No Lean name and no section id changed, so nothing that another roadmap cites moves.
- **Question in pass b.** Pass b asks which log-convexity, (i) or (ii) of 1.2, places St_a(ξ) ∩ St_b(η) inside a step along ξ + η in step 5 of 1.3. That question is not a finding. Step 5 is marked in the route detail as the source's and outlined (TF/MeasureIdentity.lean, TF/GaussianRealReal.lean, TF/TagMatrixIccData.lean). I left it unchanged, and I did not settle the question in this round.
- **Human-reviewer sections.** Both passes have a section for the human reviewers: the licence, and the double statement of binary models with EntropyProfilesAndGaussianModelsPartII 3.1. Neither section changes any file here.
- **Base citations.** The citations of GaussianModelsFromPlanarPrices were checked against its accepted design. Its package README does not exist yet; when it does, they need resolving again.
