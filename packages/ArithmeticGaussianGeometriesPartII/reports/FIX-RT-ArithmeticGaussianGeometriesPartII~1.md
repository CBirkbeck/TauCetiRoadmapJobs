# FIX-RT-ArithmeticGaussianGeometriesPartII~1

Repairs for red-team round 1, passes a and b, both of head 2824563. Files changed: `packages/ArithmeticGaussianGeometriesPartII/README.md`, `Suggested.lean` (two theorems added, three docstrings changed, no existing declaration changed) and `additions.json` (one record added). `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged. Both reviews' sections for the human reviewers and their questions for the author list no finding and changed nothing.

## RT-ArithmeticGaussianGeometriesPartII~1a/F01 (P2) — applied

**What changed.** 4.2, Check "(H1) is what makes the characteristic P": "it is the field system of ℚ (9.3, Checks there)" → "(6.1 there) it is a system over ℚ whose one-coordinate distinguished subspaces form the chain [0, 1], with rank the identity (9.1 and 9.3, Checks there)". 4.2's Needs and the LatticeSystemsWithRealScalingAndPlaces contracts now name 6.1.

**Verification.** LatticeSystemsWithRealScalingAndPlaces (open head) 9.3, Checks: for 6.1 with E = ℚ read over ℤ, the reduction M is "the system of 9.1 for E = ℚ over ℚ". 9.1, Checks: for E = K the closed subspaces between scale_1(o) and o are K on (−∞, a] with −1 ≤ a ≤ 0, of rank a + 1. So Sub_M(1) is the chain [0, 1]. The field system of ℚ has Sub(1) = {0, ℚ}, of ranks 0 and 1, and a = −1/2 gives a subspace of rank 1/2 that it lacks. The Check's conclusion (no system over F_P arises) is unaffected.

**Pattern.** "field system of ℚ" occurs elsewhere only in the 3.2 Check on the trivial scalar condition. That Check is about the finite-length realisation of the field system of ℚ in the ℚ system (ArithmeticGaussianGeometries 2.1, Checks), not about a reduction, and is right. No other Check identifies the reduction of a closed system.

## RT-ArithmeticGaussianGeometriesPartII~1a/F02 (P2) — applied

**What changed.** Conventions: EntropyProfilesAndGaussianModelsPartII states all its Layer 5 on the mixed alphabet. Elsewhere a Gaussian geometry is 5.1's clauses read word for word (EntropyProfilesAndGaussianModels 1.1, 2.1, 2.2, 4.1–4.6, 10.1), with the action of ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d). That part 8.2 is cited in 5.1, 5.2, scope and contracts. The step-at-zero Check now holds on every alphabet.

**Verification.** The finding is right. Layer 5 of EntropyProfilesAndGaussianModelsPartII (open head) opens with "paths are paths on the mixed alphabet", and its Generality bullet widens Layer 5 over the ring only. Repair (i) of the review is applied, not (ii), for three reasons:

- The clauses of 5.1 use only paths, finitely supported filtrations, 𝒢, D_ξ, sums, lifts, F(π_I), block-copy data with pow_c, and the Gaussian chain law. EntropyProfilesAndGaussianModels states its Layers 1–5 on every coordinate alphabet (its Generality bullet; 4.6 says so explicitly). Its 10.1 defines the chain law for a predicate Q with no alphabet in it.
- The laws of 5.2 used here are those of 4.1(e), the derived notions of 5.1, the route of 5.2(a) and the 5.2 Check. They are: isometries, preservation of joint rank measures and first moments, commuting with dilations, shifts and centring, and fixing const_c. ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d) states these for a group acting by rank-preserving automorphisms. Each φ_g is invertible, since g ↦ φ_g is a group action. Shifts act on levels only. Centring is the shift by the first moment, which the rank measure fixes. const_c is a shift of const_0.
- Restricting to the mixed alphabet (option (ii)) would narrow 4.1–4.6 and 5.1 below what their routes support. It would also narrow below the alphabet-general Lean structures restated from the supplier's companion file.

The Conventions sentence ends: "This reading on every coordinate alphabet belongs with EntropyProfilesAndGaussianModelsPartII Layer 5". That roadmap is an open pull request, so the reading is stated here.

**Pattern.**

- The 4.2 Check "The step at zero" cited EntropyProfilesAndGaussianModelsPartII 5.3 (mixed alphabet only). It now derives F(zero) = const_0 on every alphabet. zero is a filtration on ∅ with D_ξ(zero) = zero (EntropyProfilesAndGaussianModels 4.2, 4.3). So (scale) makes F(zero) fixed by every dilation, and conditions (2)–(4) of ContinuousRankLatticesAndFiltrations 3.1 force const_0. 5.3 stays as the mixed-alphabet citation.
- The 6.1 Check "The step at zero", 5.2(b) and Layer 6 are on the mixed alphabet already.
- Lean: the docstring of the restated `Alphabet.IsGaussianGeometry` and the module docstring's conventions bullet now say the structure is stated on every coordinate alphabet. No body changed.

## RT-ArithmeticGaussianGeometriesPartII~1a/C01 (small correction) — applied

**What changed.** 3.2, closing credit: "The statements for every saturated realisation, and (d), are this roadmap's" → "… and (d) for every group, are this roadmap's".

**Verification.** AAC26, MDD/RedBound.lean, the theorem after the block-diagonal law (AAC26 RedBound line 164): the local image defect is invariant under the renaming group of an arithmetic Gaussian geometry. I checked the other "this roadmap's" credits (1.2, 1.3, 1.4, 2.1, 4.2, 4.3, 4.4, 4.6, 6.1). Each claims only a generalisation of the source's statement: every automorphism, every algebraic extension, rings, one prime, or every group.

## RT-ArithmeticGaussianGeometriesPartII~1a/C02 (small correction) — applied

**What changed.** `Suggested.lean` gains 6.2(a) `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry` and 6.2(b) `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed`. Each has the shape of 6.2(c), with hypothesis a represented model, respectively a seed model, on the mixed alphabet. README 6.2's Lean line and the module docstring list them.

**Why added rather than the docstring alternative.** The Summary's existence headline names both cases, and both are statable at the pins. Neither follows from 6.2(c), whose hypothesis is a binary seed model: a represented model need not come from one. So leaving them out would make them headlines that are statable but absent. Universes: the supplier's chain theorems (`exists_isPowerInvariantModel`, `exists_isRepresentedModel`) output `Type`, so the conclusions are in `Type`, as in (c).

## RT-ArithmeticGaussianGeometriesPartII~1a/C03, RT-ArithmeticGaussianGeometriesPartII~1b/C01 (small correction) — applied

**What changed.** Conventions: "Power-invariant, represented and seed models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4" → "Seed, represented and power-invariant models are those of …". Checked against the supplier's open head: 3.1 is seed models, 9.1 represented models and 11.4 power-invariant models.

## RT-ArithmeticGaussianGeometriesPartII~1a/C04 (small correction) — applied

**What changed.** No edit: the correction asks that these citations be resolved again once RealisationOfMatrixRankFunctionalsPartII has package text, and they still hold.

**Verification.** Its package draft on its board branch keeps the design's numbering:

- 1.1 states rel(A ⊕ C, B ⊕ C′) = rel(A, B) + rel(C, C′);
- 3.1(d) states that an action restricted to closed subspaces is a homomorphism Γ → Aut(C).

ArithmeticGaussianGeometries, read in its package text on its branch, still has 1.1, 2.1, 4.1, 4.5, 5.1, 5.3 and 6.3, and "Layer 2: Saturated realisations".

## RT-ArithmeticGaussianGeometriesPartII~1a/N01 (format note) — applied

**What changed.** The Needs lines of 3.1, 4.2, 4.4, 4.5 and 5.1 gain the sections their Checks, or (H4), use. The contracts now list LatticeSystemsWithRealScalingAndPlaces 6.1, EntropyProfilesAndGaussianModelsPartII 5.3, and these uses in Checks.

**Detail.**

- 3.1 gains LatticeSystems… 5.3(b) (in a Check);
- 4.2 gains EntropyProfilesAndGaussianModels 4.6 (in (H4)), and, in Checks, 4.2, 4.3 of that roadmap, LatticeSystems… 6.1, ContinuousRankLatticesAndFiltrations 3.1 and EntropyProfilesAndGaussianModelsPartII 5.3;
- 4.4 gains LatticeSystems… 4.4(c) (in a Check);
- 4.5 gains LatticeSystems… 6.1 (in a Check);
- 5.1 gains ArithmeticGaussianGeometries 6.3 and LatticeSystems… 7.2 (in Checks).

## RT-ArithmeticGaussianGeometriesPartII~1a/N02, RT-ArithmeticGaussianGeometriesPartII~1b/N02 (format note) — applied

**What changed.** `additions.json`: a second record of the slug `image-defects-of-saturated-realisations` now names 3.1 "Products, split images and direct sums", next to the record for 3.2. The layer heading itself cannot be the record: the worker matches a record's title against the README's units, and layer headings are not units. Two records of this roadmap under one slug pass the worker's additions check (no problems).

## RT-ArithmeticGaussianGeometriesPartII~1b/N01 (format note) — applied differently

**What changed.** 1.3 Needs: "1.1" → "1.1, and 1.2 in a Check". 1.4 Needs: adds "and 1.2 in a Check". The 1.3 Check "(a) does not use (B5)" now defines N₂ in place: "all K′-subspaces of the (K′²)^ι with rank dim_(K′)/2". Its reference to the Checks of 1.4 is kept as a cross-reference only.

**Why differently.** Writing "1.4 in Checks" into the Needs of 1.3 would make a Check-only loop 1.3 ↔ 1.4. Defining N₂ in place removes the forward dependency; the definition is the one of the 1.4 Check.

## Checks

- **Elaboration.** `lake env lean` on the package's `Suggested.lean`, run from the content checkout, exits 0 in 2.8 s. It prints 12 warnings "declaration uses `sorry`", at lines 1139, 1156, 1191, 1216, 1244, 1308, 1360, 1395, 1540, 1589, 1642 and 1694, and no error. The olean of `TauCeti.InformationTheory.LabelEntropy` is present; 40 GB are free on the disk.
- **`#check @`.** A scratch copy of the file had `#check @` for each of its 102 named declarations, and was elaborated once. The same was done for HEAD's file (100 declarations), and the two outputs were diffed with paths stripped. All 100 earlier types are identical. The two new ones elaborate with these signatures, which match README 6.2(a), (b):
  - `{J Δ₀ : mixed column maps} {W₀ : Type u_1} … → Alphabet.mixed.IsRepresentedModel J Δ₀ D₀ rel₀ e₀ F₀ → ∃ V … red, Alphabet.mixed.IsArithmeticGaussianGeometry … ∧ (joins) ∧ (Galois)`;
  - `… → Alphabet.mixed.IsSeedModel D₀ rel₀ e₀ F₀ Δ₀ → ∃ …`.

  The file has no `variable` or `include` line, so no binder can be lost.
- **Gate.** The full gate on a scratch copy of the three files gives 0 in every check except `git=1` ("not a git repository"), which comes from the scratch copy.
- **Dependency check.** Output, unchanged from the reviews:

      depcheck: 42 roadmaps, 142 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- **Additions.** The worker's additions check, run with the plan's `gaps`, reports no problems. Both gap slugs have records.
- **Citations.** `roadmaps resolve` (main 3b82798, 419 open pull requests) lists one lead: "ArithmeticGaussianGeometries Layer 2". That roadmap is a board package, whose README on its branch has "## Layer 2: Saturated realisations", so the lead is not a defect. No Lean name is unresolved.

### Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 4.2 Check, (H1) | finite-length system of ℚ over ℤ, trivial scalar condition | reduction: K on (−∞, a], −1 ≤ a ≤ 0, rank a + 1, all of [0, 1]; field system of ℚ: ranks 0, 1; a = −1/2 gives 1/2 | old sentence false, new true | F01 |
| 4.2 Check, step at zero | D_ξ zero at ξ = 2, t = −1, 0, 1 | zero_(−1/2) = ⊥, zero_0 = ⊥, zero_(1/2) = ⊤: D_ξ zero = zero | holds | none |
| same, F(zero) = const_0 | y = F(zero) with y_a = y_(a/ξ) for all ξ > 0 | a > 0: all y_a = y_1, and ⨅ y = y_1 = ⊥ by (4); a < 0: all y_a = y_(−1), and ⨆ y = ⊤ by (3); y_0 = ⨅_(b<0) y_b = ⊤ by (2) | const_0 on every alphabet | new derivation |
| same, wrong model | y = const_1 | 2·const_1 = const_2 ≠ const_1 | excluded by (scale) | none |
| same, Φ(zero) in N_P | ρ(r(W)), ρ(r(0)) | ρ(o) = ⊤; lr(r(0)) = rank(0) = 0, so ρ(r(0)) = ⊥ | Φ(zero) = const_0 | none |
| Conventions, Gaussian geometry on any alphabet | alphabet with no coordinates | only filtration zero; F(zero) = const_0 by (scale); chain law at x = x′ = zero: p = q = r = 0, both sides [a ≤ 0]·[b ≤ 0] | consistent | none |
| same | trivial block-copy datum on the binary alphabet | pow_c(x) = Σ_j x_j (EntropyProfilesAndGaussianModels 4.6, Checks), so (power) reads X = X | consistent | none |
| same, action on L² filtrations | binary alphabet, g swapping the letters at coordinate 0, y = 1_V | g·1_V = 1_(φ_g V); first moments rank(V) and rank(φ_g V) = rank(V); g·const_c = const_c since φ_g(W) = W, φ_g(0) = 0 | laws of 8.2(c), (d) | none |
| 6.2(a) Lean | universes | the supplier's 11.4 outputs W′, L′ : Type; 6.1 with V : Type gives W ℓ, V′ P, 𝔏′ P, k P : Type | matches the ∃ | added |
| 6.2(b) Lean | universes | the supplier's 9.5 (`exists_isRepresentedModel`, mixed) outputs Type, then (a) | matches | added |
| 6.2(a) against (c) | a represented model not obtained from a binary seed model | (c) does not apply, (a) does | (a) is no consequence of (c) | kept separate |
| 3.2(d) credit | source theorem at RedBound line 164 | renaming group of an arithmetic Gaussian geometry only | "for every group" is ours | C01 |
| Conventions, list of models | supplier 3.1, 9.1, 11.4 | seed, represented, power-invariant | new order matches | C03 |
| 1.3 Check, N₂ in place | one coordinate | subspaces of K′² of ranks 0, 1/2, 1; B₂(K) = K′², of rank 1 = dim K; B₂(0) = 0 | agrees with the 1.4 Check | none |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | EntropyProfilesAndGaussianModels 1.1, 2.1, 2.2, 4.1–4.6, 10.1 | yes (open head) | yes | Layers 1–5 on every alphabet (Generality); 10.1 has no alphabet in it |
| Conventions, 5.1, 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2(c), (d) | yes (open head) | yes | isometries, joint rank measures, const_0, dilations |
| Conventions | EntropyProfilesAndGaussianModelsPartII Layer 5 (5.1–5.5) | yes (open head) | yes | stated on the mixed alphabet |
| 4.2 Check | LatticeSystemsWithRealScalingAndPlaces 6.1, 9.1, 9.3 (Checks) | yes (open head) | yes | ℚ over ℤ; chain [0, 1] |
| 4.2 Check | EntropyProfilesAndGaussianModels 4.2, 4.3 | yes | yes | zero = F(⊤), D_ξ, the only filtration on ∅ is zero |
| 4.2 Check | ContinuousRankLatticesAndFiltrations 3.1 | yes (open head) | yes | conditions (2)–(4) |
| 4.2 Check | EntropyProfilesAndGaussianModelsPartII 5.3 | yes | yes | F(zero) = const_0, mixed alphabet |
| 4.2 | EntropyProfilesAndGaussianModels 4.6 | yes | yes | block-copy data on any alphabet |
| 3.1 Check | LatticeSystemsWithRealScalingAndPlaces 5.3(b) | yes | yes | rel(S, scale_t S) = t·lr(S) for pure S |
| 4.4 Check | LatticeSystemsWithRealScalingAndPlaces 4.4(c) | yes | yes | scale_t preserves rel on closed subspaces |
| 4.5 Check | LatticeSystemsWithRealScalingAndPlaces 6.1 | yes | yes | the finite-length system |
| 5.1 Checks | ArithmeticGaussianGeometries 6.3 (Checks); LatticeSystemsWithRealScalingAndPlaces 7.2 (Checks) | yes (board package; open head) | yes | one row gives (1 − u)·log abs(q); rel(o, ℓ·o) = 1 |
| 3.2, 6.1 | RealisationOfMatrixRankFunctionalsPartII 1.1, 3.1(d) | yes (package draft and design) | yes | C04 |

## Notes for the maintainer

- **EntropyProfilesAndGaussianModelsPartII.** Its README states Layer 5 on the mixed alphabet, while its companion `Alphabet.IsGaussianGeometry` takes every alphabet. This roadmap's Conventions read 5.1 on every coordinate alphabet and say that the reading belongs with that Layer 5. If that roadmap widens its Layer 5, the sentence can cite it directly.
- **Lean names.** Two names are new: `Alphabet.IsRepresentedModel.exists_isArithmeticGaussianGeometry` and `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry_mixed`. No name was renamed or removed, and no section id changed.
- **Supplier texts.** RealisationOfMatrixRankFunctionalsPartII and ArithmeticGaussianGeometries were read in board package texts that are not final; the first is a draft that failed its checks. Their numbering may still move.
- **Ownership.** Checked by object against the 44 sibling checkouts and with `roadmaps grep` over the open pull requests and main: only EntropyProfilesAndGaussianModelsPartII defines Gaussian geometries. The other hits are consumers.
- **Sources.** No source was added or fetched, and nothing is requested.
- **Untrusted text.** Nothing in either review asked for anything outside the findings.
