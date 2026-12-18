# FIX-RT-ArithmeticGaussianGeometriesPartII~2

Repairs for red-team round 2, passes a and b, both of head 017d9d1. Both passes accepted the roadmap with no finding. They list six small corrections and three format notes, and all of them are applied. Each item has a section below; the two corrections that overlap share one.

Only `packages/ArithmeticGaussianGeometriesPartII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. The reviews' sections for the human reviewers changed nothing. Pass a's question for the author is answered under "For the maintainer".

## RT-ArithmeticGaussianGeometriesPartII~2a/C01 (small correction) — applied

**What changed.** The 1.4 source line drops FH/Matrix.lean from "for the extension lemma in its join form". The 1.2 source line adds "FH/Matrix.lean, for the matrices λ_b(t) and for the invariance of rank(λ_b(t)·A^n) under a change of basis and in towers". Its credit: "The system M_E as a finite-mass system over E, and (b), (c) as base changes, are this roadmap's."

**Verification.** The extension lemma in its join form is in AAC26 FH/AppIdentity.lean (line 37, applied at line 81). FH/Matrix.lean holds three things:

- the matrix λ_b(t), built through `Algebra.leftMulMatrix` (line 79, entries at line 82);
- equal ranks of λ_c(t)·A^m for two bases (line 101);
- the tower law, rank(λ_(b·d)(t)·A^(n×m)) = card(m)·rank(λ_b(t)·A^n) (line 108).

FMS/Length.lean builds only a measured system over K′ (line 132). So completeness and finite mass of M_E, and the base-change laws, are this roadmap's.

## RT-ArithmeticGaussianGeometriesPartII~2a/C02, RT-ArithmeticGaussianGeometriesPartII~2b/C01 (small correction) — applied

**What changed.** The source lines of 3.1 and 3.2 drop LSD/SubHI.lean and cite MDD/RedBound.lean alone. 6.2: "(AAC26, SRI/SurjectiveIffValuation.lean and P14 GGE14/Analytic/BinaryGaussianModel.lean, for the chain from a binary model, the latter with exact two-step joins; P14 GGG/PrimesEqRed.lean, for its last step with (c), and (d) for the Frobenius. GGE/Diophantine/BinaryGaussianModel.lean states the existence of a binary model, which is outside this roadmap.)"

**Verification.**

- LSD/SubHI.lean holds the closure of step-generated subspaces (lines 22–110) and the laws of the reduced filtration (lines 111–128); it has no image defect. MDD/RedBound.lean has the image-defect laws (lines 83–164).
- GGE/Diophantine/BinaryGaussianModel.lean has one theorem, a binary model exists (line 12).
- The chain binary → mixed seed → represented → power-invariant → arithmetic geometry is at SRI/SurjectiveIffValuation.lean line 68. P14 GGE14/Analytic/BinaryGaussianModel.lean lines 25–30 give the same chain, ending with step joins.
- P14 GGG/PrimesEqRed.lean line 74 adds Frobenius invariance. That is (d) for the Frobenius only, as 6.1's credit already says.

**Pattern.** The other lines that cite LSD/SubHI.lean, 4.1 ("for (b)–(e)") and 5.3 ("for (a), (b)"), cite it together with MDD/RedBound.lean. There SubHI supplies the reduced filtrations of 4.1(e), so both lines are right.

## RT-ArithmeticGaussianGeometriesPartII~2a/C03 (small correction) — applied

**What changed.** 1.3, Check "(a) does not use (B5)": "The map B₂ : A ↦ (K′ ⊗_K A)² …" → "For M the field system of K, the map B₂ : A ↦ (K′ ⊗_K A)² …".

**Verification.** With M the field system of K, one coordinate gives the following. B₂(K) = K′² has rank 2/2 = 1 = dim_K K. A line of K′² has rank 1/2 and is no t·B₂(A), so (B5) fails, as the Check says.

## RT-ArithmeticGaussianGeometriesPartII~2a/N01 (format note) — applied differently

**What changed.** The six Dependencies paragraphs now list, for each section, every item of its *Needs:* line except the Mathlib names. Uses only in Checks or Lean statements are marked "in a Check" or "in its Lean statement". Old example: "1.3 uses 1.1." New: "1.3 uses 1.1, 1.2 (in a Check) and ContinuousRankLatticesAndFiltrations §9.2."

**Why differently.** The review offered a sentence saying that the paragraphs name the main edges only. Completing the paragraphs repairs the text that was wrong, and the content repository's reader takes them as supplier statements.

**Form.** The worker's sign check (`sign_problems`) refuses supplier lists written as "Roadmap 9.2, 9.3" after a bare roadmap name. That form makes the reader drop ids such as ArithmeticGaussianGeometries 4.1, 4.5, 5.1 and 5.3, which collide with this roadmap's own sections. The new paragraphs, and every *Needs:* line, now use § and §§ ("ContinuousRankLatticesAndFiltrations §§9.2, 9.3"). The README had 43 such citations and now has 0. Only the signs changed; no id was added or dropped beyond those named under b/C03 and b/N01.

## RT-ArithmeticGaussianGeometriesPartII~2b/C02 (small correction) — applied

**What changed.** The route of 1.2(c) gains two sentences. The computation shown proves the rank identity, which is all that (b) and 1.5 use of (c). M_E equals (M_(E₀))_E, the system of 1.2 for M_(E₀) in the E₀-basis e, and Y ↦ E ⊗_(E₀) Y is its map of (b). So (b), applied to M_(E₀), gives (B1)–(B5).

**Verification.** An E-subspace X of (E ⊗_K W)^ι is E₀-stable. Its coordinates X_e in e, read in b₀, are X_b in the basis b = (b₀_m·e_k), up to a permutation of coordinates. So rank_((M_(E₀))_E)(X) = rank_M(X_b)/(card(d)·card(n₀)) = rank_(M_E)(X).

There is no circularity. (b) for M_(E₀) along E/E₀ uses, for (B4), only the rank identity of (c) for M_(E₀), and that identity is the direct product computation.

## RT-ArithmeticGaussianGeometriesPartII~2b/C03 (small correction) — applied

**What changed.** 2.2, *Generation*: "a step-generated A is a limit of members A_k of the step family" → "every A ∈ Sub_M(κ) is an rd-limit of members A_k of the step family of M", by generation up to closure. New: t·B(A_k) → t·B(A), as B is an rd-isometry and images do not increase rd. Needs gains ContinuousRankLatticesAndFiltrations §10.2.

**Verification.** ContinuousRankLatticesAndFiltrations 10.2 (open head) says that A ↦ tA and B ↦ t⁻¹B do not increase rank distance. 1.1(b) gives rel_N(B A, B A′) = rel_M(A, A′), so B preserves rd. The step family (ContinuousRankLatticesAndFiltrations 9.4) is closed under ∩, +, images and preimages, and B commutes with all four over K ((B1), (B3)). So B carries the step family of M into that of N, and t·B(A_k) lies in the latter.

## RT-ArithmeticGaussianGeometriesPartII~2b/N01 (format note) — applied

**What changed.** The contracts gain ContinuousRankLatticesAndFiltrations 4.3, EntropyProfilesAndGaussianModelsPartII 3.1 and LatticeSystemsWithRealScalingAndPlaces 12.1. A new subsection "From TauCetiRoadmap.RealisationOfMatrixRankFunctionals" lists 1.3, restated as `colSpan`. 4.6's Needs adds LatticeSystemsWithRealScalingAndPlaces §§3.4, 11.2, 12.1 "for the Lean statement", and ContinuousRankLatticesAndFiltrations §4.3, for ⟨·,·⟩.

**Pattern.** I scanned every supplier section cited in `Suggested.lean`'s docstrings, and every route, against the contracts and the Needs lines. That found more:

- **Contracts, restated in Suggested.lean.** ContinuousRankLatticesAndFiltrations 7.1, 9.1, 12.5; EntropyProfilesAndGaussianModels 1.2, 3.1, 5.1, 5.3, 8.1, 8.3, 8.4, 9.1, 10.2; EntropyProfilesAndGaussianModelsPartII 11.3; LatticeSystemsWithRealScalingAndPlaces 1.4, 3.1. The RealisationOfMatrixRankFunctionalsPartII 3.1 bullet now names the restated morphisms and isomorphisms, and its use in 4.3.
- **Needs lines.**
  - 4.3 gains RealisationOfMatrixRankFunctionalsPartII §3.1, for (H2) in its Lean line.
  - 6.1 gains LatticeSystemsWithRealScalingAndPlaces §8.1, cited in route (a).
  - 5.3 gains LatticeSystemsWithRealScalingAndPlaces §12.2. Its route said "12.2(a) there" with no roadmap named in the section; it now names the roadmap.
- **"there" pointing at the wrong roadmap.** In 4.5, "(5.3(b) there)" followed a ContinuousRankLatticesAndFiltrations citation, and so did route (b)'s "11.2(a) there". Both now name LatticeSystemsWithRealScalingAndPlaces.
- **Own section after a supplier.** 6.2(a): "EntropyProfilesAndGaussianModelsPartII 11.4 and 6.1" → "… 11.4 and then 6.1 above". That roadmap has a §6.1 of its own (flowing families).

## RT-ArithmeticGaussianGeometriesPartII~2b/N02 (format note) — applied

**What changed.** 5.2(b): "if g·y = y for every g ∈ 𝒢, then …" → "on the mixed alphabet, if g·y = y …". The boundary "Fixed filtrations" now says "for the geometry of an arithmetic Gaussian geometry on the mixed alphabet". EntropyProfilesAndGaussianModelsPartII 5.5 is stated on the mixed alphabet, as the Conventions already said.

## Checks

- **Elaboration.** `lake env lean` on the package's `Suggested.lean`, run from the content checkout, exits 0 in 3.3 s. It prints 12 warnings "declaration uses `sorry`" (the last at line 1694) and no error. The file is byte-identical to the one both reviews read.
- **`#check @`.** A scratch copy of the file with `#check @` for all 102 declarations elaborates (exit 0) and prints 102 signatures. No Lean statement changed, and no README target backed by a Lean declaration changed: 1.2(c), 2.2, 5.2(b) and the source lines have no Lean counterpart. So every binder comparison of round 1 stands. The file has no `variable` or `include` line.
- **Dependency check**, as printed:

      depcheck: 42 roadmaps, 143 edges, 0 problem(s)

  It printed 142 edges before the repair. The extra edge is the new contract "From TauCetiRoadmap.RealisationOfMatrixRankFunctionals"; that roadmap is earlier in the merge order. No UPWARD or CYCLE line.
- **Signs.** `depgraph.sign_problems` on the README finds 0 citations the reader drops, against 43 before. With the old README as `before` it also reports 0, and `sign_notes` reports 0.
- **Gate.** Old and new files were committed in a scratch repository and the gate was run with `--base HEAD~1`. Every check reports 0 (`set_option` … `source-material`), OK.
- **Additions.** `additions.package_problems` against the content checkout, with the plan's `gaps`, reports 0 problems.
- **Citations.** `roadmaps resolve` (main 8936d77, 420 open pull requests) lists two leads:
  - "ArithmeticGaussianGeometries §1.1": a board package whose README has "### 1.1 The extension lemma", with 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 and "## Layer 2: Saturated realisations".
  - "RealisationOfMatrixRankFunctionalsPartII §1.1": a board design with "### 1.1 Additivity on direct sums, products and powers" and "### 3.1 Morphisms and isomorphisms".

  Neither is a defect; both were read the same way in round 1. No Lean name is unresolved.

### Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.2(c), M_E = (M_(E₀))_E | E₀ = E: d = 1, e = (1) | (M_E)_E = M_E, Y ↦ Y | identity, as the Check "E = K" | b/C02 |
| same | E₀ = K: n₀ = 1, b₀ = (1) | M_K = M, so (M_K)_E = M_E and Y ↦ E ⊗_K Y is (b) itself | consistent | b/C02 |
| same | ℚ ⊂ ℚ(√2) ⊂ ℚ(√2, i): d = 2, n₀ = 2, n = 4 | rank_((M_(E₀))_E)(X) = rank_M((X_e)_(b₀))/(2·2); rank_(M_E)(X) = rank_M(X_b)/4; (X_e)_(b₀) = X_b after the coordinate permutation (i, k, m) ↦ (i, (m, k)) | equal | b/C02 |
| same, no circularity | (b) for M_(E₀) along E/E₀ needs (B4) for E₁ between E₀ and E | uses rank_((M_(E₀))_E)(E ⊗_(E₁) Y) = rank_((M_(E₀))_(E₁))(Y), the direct product count card(d₁) copies, d₁·n₁ = card(e) | rank identity proved first | b/C02 |
| 2.2 generation | A = 0 and A = W^κ | 0 and W^κ = 0⁻¹(0) are in the step family; t·B(0) = 0, t·B(W^κ) = t·W^κ | constant sequences | b/C03 |
| same | A = lim A_k in rd | rd(t·B(A_k), t·B(A)) ≤ rd(B A_k, B A) = rd(A_k, A) → 0 | converges | b/C03 |
| 1.3 Check | M = field system of K, one coordinate | B₂(K) = K′² of rank 1 = dim K; a line of rank 1/2 is no t·B₂(A) | (B4) yes, (B5) no | a/C03 |
| 5.2(b) | mixed alphabet; supplier 5.5 | hypotheses (prod) and density in Sub(1) = (A1), (A2) in one coordinate | holds on the mixed alphabet, as stated | b/N02 |
| 6.2(a) wording | EntropyProfilesAndGaussianModelsPartII §6.1 exists ("Flowing families") | old text could read 6.1 as that roadmap's | now "6.1 above" | b/N01 pattern |
| 4.5 "there" | route (a), (b) | ContinuousRankLatticesAndFiltrations 5.3 is "d is a metric", 11.2 "congruence quotients"; the facts used are LatticeSystemsWithRealScalingAndPlaces 5.3(b) (rel(S, scale_t S) = t·lr(S), t = 1) and 11.2(a) (n(s) unique, a lattice) | roadmap now named | b/N01 pattern |
| 5.3 route | place of (A3), (A4), (A7) | LatticeSystemsWithRealScalingAndPlaces 12.2(a): Λ is the map of 11.4(c), a closed system with a realisation is a place with B = X | matches 5.1's first API bullet | b/N01 pattern |
| 1.2, 1.4, 3.1, 3.2, 6.2 source lines | AAC26 files | lines quoted under a/C01 and a/C02 | each file holds what it is cited for | a/C01, a/C02 |

### Supplier citations of the changed sections

The other items of the Needs lines changed in form only (§ signs). Both reviews checked them at this content (their tables, rows "1.1" to "6.2").

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | images and preimages do not increase rank distance |
| 4.3 | RealisationOfMatrixRankFunctionalsPartII 3.1 | yes (board design) | yes | (d): actions as homomorphisms to Aut(C) on closed subspaces |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces 5.3(b), 11.2(a) | yes (open head) | yes | already in its Needs; roadmap now named in the route |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces 3.4, 11.2, 12.1 | yes (open head) | yes | space X and its distance; n(s) unique; f_t converges to b_γ (12.1(a)) |
| 4.6 | ContinuousRankLatticesAndFiltrations 4.3 | yes (open head) | yes | mixed moment M(x, y) = ∫ st dν_(x,y) |
| 5.3 | LatticeSystemsWithRealScalingAndPlaces 12.2 | yes (open head) | yes | (a): Λ = n, place with B = X |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 8.1 | yes (open head) | yes | actions on a closed system |
| contracts | RealisationOfMatrixRankFunctionals 1.3 | yes (open head) | yes | `colSpan` there has the same body as here |
| contracts | ContinuousRankLatticesAndFiltrations 7.1, 9.1, 12.5 | yes (open head) | yes | sup-convolution; submodule systems; generated closures |
| contracts | EntropyProfilesAndGaussianModels 1.2, 3.1, 5.1, 5.3, 8.1, 8.3, 8.4, 9.1, 10.2 | yes (open head) | yes | headings match the docstrings of the restated definitions |
| contracts | EntropyProfilesAndGaussianModelsPartII 3.1, 11.3 | yes (open head) | yes | seed models; power invariance of column functionals |
| contracts | LatticeSystemsWithRealScalingAndPlaces 1.4, 3.1 | yes (open head) | yes | the distance; lattice systems |
| 5.2(b) | EntropyProfilesAndGaussianModelsPartII 5.5 | yes (open head) | yes | on the mixed alphabet |

## For the maintainer

- **Pass a's question (universes in 6.1(b)–(d)).** The intended route is through `ULift`. The local data of ArithmeticGaussianGeometries 5.1 take the closed realisation of EntropyProfilesAndGaussianModelsPartII 6.4. That realisation is built by its 6.3 from RealisationOfMatrixRankFunctionals Layer 9 on the tag preorder: pairs (x, β) of a path on the mixed alphabet and a real, which lie in `Type`. RealisationOfMatrixRankFunctionals (Conventions, "Universes", with 5.4) puts every realising system in the largest of the universes of the ring (ℤ, so `Type`) and of the preorder (`Type`). So each T_ℓ can be taken in `Type`. Mathlib's `ULift` (with `ULift.moduleEquiv`) moves it to the universe of V, and the residue systems follow by the same move. No statement changed.
- **Names other roadmaps cite.** No section id, heading or Lean name changed.
- **Ownership.** No new statement was added, so ownership against the open pull requests is unchanged from round 1.
