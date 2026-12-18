<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38279#issuecomment-7837394890 -->
Red team round 1 pass a (claude) of 2824563

Verdict: needs_changes

**Source independence:** 20 sections compared with 1 source (11 files of AAC26 read, which carry no prose: statements were set against code), none shared; largest share AAC26, 50 of 50 source locators; contents compared with the folders of AAC26 (FMS, FH, SRI, MDD, LSD, GGE; in project 14 ISS, RPA, GRE, GGG, GGE14): independent, every layer draws on two to six folders and no layer follows a folder.

**Research link:** The layers are the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026): project 11 (abc, Roth, subspace theorem, class groups) defines arithmetic Gaussian geometries and proves their existence; project 14 (L-function zeros) uses Frobenius rank invariance and exact step joins. Rests on the README's source lines and the 11 files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (commit 91ea0fd, 11 files read) carrying base change, residue data, the rank identity, the pairing bound and existence; uniqueness of base change and the all-automorphism forms are derived here from them. Field: mathematics. Source authors differ from the package author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 4.2 on the trivial scalar condition says that the reduction of the finite-length system of ℚ is the field system of ℚ; it is not

   A reader who takes the Check at its word gets a wrong picture of the reduction, and the sentence contradicts the supplier section it cites. In the Check "(H1) is what makes the characteristic P" (`packages/ArithmeticGaussianGeometriesPartII/README.md`, line 383) the text reads: for the finite-length system of ℚ read over ℤ the reduction "is the field system of ℚ (9.3, Checks there)". LatticeSystemsWithRealScalingAndPlaces 9.3, Checks, says only that the reduction is "the system of 9.1 for E = ℚ over ℚ", and the Check of 9.1 computes that system for E = K: the closed subspaces between scale_1(o) and o are K on (−∞, a] with −1 ≤ a ≤ 0, so Sub(1) of the reduction is the chain [0, 1] with val the identity. The field system of ℚ has Sub(1) = {0, ℚ} with ranks 0 and 1. The two differ already in one coordinate: the reduction has a subspace of rank 1/2 (a = −1/2), the field system has none.

   The conclusion of the Check (no system over F_P arises) is unaffected. Smallest repair: replace "it is the field system of ℚ (9.3, Checks there)" by "it is a system over ℚ whose one-coordinate subspaces form the chain [0, 1] (9.1 and 9.3, Checks there)".

2. **F02** (P2) Gaussian geometries are used on every coordinate alphabet, but EntropyProfilesAndGaussianModelsPartII 5.1–5.5 are stated on the mixed alphabet only

   An implementer who follows the citations finds the definition and the theorem that this roadmap uses stated for a narrower class than the one it is used on. The Conventions (line 20) say that "5.2(b) and Layer 6 take the mixed alphabet, on which EntropyProfilesAndGaussianModelsPartII states 5.5 and its existence chain; everything else holds on every coordinate alphabet", and that Gaussian geometries "are those of EntropyProfilesAndGaussianModelsPartII 5.1, with the action of 𝒢 on L² filtrations of 5.2 there"; 5.1 says "Lean: `Alphabet.IsArithmeticGaussianGeometry`, on any coordinate alphabet" (line 539), and `Alphabet.IsResidueData` and the theorems of Layer 4 in `Suggested.lean` take an arbitrary `A : Alphabet`. In the supplier at its open head, Layer 5 opens with "Throughout, R is a commutative ring, and paths are paths on the mixed alphabet" (`TauCetiRoadmap/EntropyProfilesAndGaussianModelsPartII/README.md`, line 396), and its Generality paragraph (line 57) generalises Layer 5 over the ring only. So 5.1 (the definition), 5.2 (the action on L² filtrations by isometries, used in 4.1(e), in the derived notions of 5.1 and in the route of 5.2(a)) and 5.3 (F(zero) = const_0, used in a Check of 4.2) are supplied on the mixed alphabet, not only 5.5. The supplier's Lean structure is alphabet-general, which is why the restated definition elaborates; the README section cited is not.

   Nothing here is false: the definition of 5.1 uses of the alphabet only paths, renamings and block copies, which EntropyProfilesAndGaussianModels 1.1, 2.1, 4.1–4.6 state on any coordinate alphabet (4.6 says so explicitly), and the facts taken from 5.2 follow from ContinuousRankLatticesAndFiltrationsPartII 8.2(d) for any action by rank-preserving morphisms. Smallest repair, either of: (i) in the Conventions, say that the definition of 5.1 is read word for word on an arbitrary coordinate alphabet, that the action on L² filtrations and its laws are then ContinuousRankLatticesAndFiltrationsPartII 8.2(d) (cite it in the Needs of 4.1, 5.1 and 5.2 in place of 5.2 for non-mixed alphabets), and that the Check of 4.2 on the step at zero is made on the mixed alphabet; or (ii) restrict the README and the Lean structures to the mixed alphabet. The sentence "on which EntropyProfilesAndGaussianModelsPartII states 5.5 and its existence chain" should in either case say that all of its Layer 5 is stated there.

**Summary.** Two findings (both P2), four small corrections and two format notes. The stated results survived the computed pass: every theorem, law and Check of Layers 1–6 was recomputed on the instances listed in the table below, and only one Check asserts something false (R01). The second finding is a supplier citation used at a generality the supplier does not state (R02). All 85 supplier definitions restated in `Suggested.lean` are identical to the suppliers' companion files; the 10 theorems are the Summary's headlines and none is padding.

## C01 — The credit of 3.2 calls the invariance law (d) this roadmap's, but the source states it for the renaming group

The closing credit of 3.2 (line 303) says "The statements for every saturated realisation, and (d), are this roadmap's." The source file it cites has the law: the invariance of the local image defect under the renaming group of an arithmetic Gaussian geometry (AAC26, MDD/RedBound.lean, the theorem after the block-diagonal law; AAC26 MDD/RedBound.lean line 164 of the extraction). What is this roadmap's is the statement for an arbitrary group Γ and an arbitrary saturated realisation. Would read correctly as: "The statements for every saturated realisation, and (d) for every group, are this roadmap's."

## C02 — The module docstring says every headline of the README is stated, while two of the four cases of the Summary's existence headline are not

The Summary's third headline lists four sources of an arithmetic Gaussian geometry: a power-invariant model, a represented model, a seed model on the mixed alphabet and a binary seed model. `Suggested.lean` states the first and the last (`Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry`, `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry`); 6.2(a) and (b) are not stated, and neither follows from the two stated theorems alone (each needs a supplier theorem, EntropyProfilesAndGaussianModelsPartII 11.4 or 9.5). The docstring sentence "Every headline theorem of the README is statable at the pins and is stated here" (lines 31–46) should say that the represented-model and mixed-seed cases are the intermediate steps of 6.2(c) and are left to the README, or the two statements should be added (they have the shape of the binary one, with the hypothesis changed).

## C03 — The Conventions list the three kinds of model and their three sections in opposite orders

In "Power-invariant, represented and seed models are those of EntropyProfilesAndGaussianModelsPartII 3.1, 9.1 and 11.4" (line 20) the sections are, in the supplier, seed models (3.1), represented models (9.1) and power-invariant models (11.4). A reader matching by position looks for power-invariant models in 3.1. Write "Seed, represented and power-invariant models are those of … 3.1, 9.1 and 11.4".

## C04 — The supplier contract for RealisationOfMatrixRankFunctionalsPartII rests on a roadmap that exists only as a design

1.1 (additivity of rel on direct sums, used in 3.2(c)) and 3.1(d) (actions as homomorphisms to automorphisms, used in 4.3 and 6.1) are cited from RealisationOfMatrixRankFunctionalsPartII, which is in the merge order before this roadmap but has no package text yet: the only text on the board is its accepted design (`packages/RealisationOfMatrixRankFunctionalsPartII/design/README.md`), where both sections exist and state what is used. The citations are right as they stand; they must be resolved again when that package is written, since its numbering is not yet fixed. Likewise ArithmeticGaussianGeometries was read in its first package text, which is under repair.

## N01 — Several Needs lines omit sections that their Checks or statements cite

4.4 cites LatticeSystemsWithRealScalingAndPlaces 4.4(c) in a Check; 5.1 cites ArithmeticGaussianGeometries 6.3 and LatticeSystemsWithRealScalingAndPlaces 7.2 in Checks; 3.1 cites LatticeSystemsWithRealScalingAndPlaces 5.3(b) in a Check; 4.2 uses EntropyProfilesAndGaussianModels 4.6 in (H4) and EntropyProfilesAndGaussianModelsPartII 5.3 in a Check; 4.5 cites LatticeSystemsWithRealScalingAndPlaces 6.1 in a Check. Add them, marked "in a Check" where that is so (as 4.1 already does for 3.2(a)); 6.1 of LatticeSystems and 5.3 of EntropyProfilesPartII are also absent from the supplier contracts.

## N02 — The record of the first supplier statement names 3.2 only

`packages/ArithmeticGaussianGeometriesPartII/additions.json` records the image-defect statements under id 3.2, while the planned statement covers 3.1 as well (products and split images); the README's own sentence ("This layer belongs with ArithmeticGaussianGeometries Layer 2") is about the whole layer. One line; no change to the README.

## Questions for the author

- In 6.1 the Lean statement takes any φ with `IsGaussianGeometry`, the README "an action φ of 𝒢 as in 8.5". These agree because an action with (equivariance) is determined on distinguished subspaces by the density of the step family (two rank-preserving morphisms that agree on the steps agree on the generated family and on its closure). Would a half-sentence in the route of 6.1(a) saying so be welcome? I verified the argument; nothing is wrong.

## The pass: declarations of Suggested.lean

100 declarations, no `variable` or `include` line in the file, so every binder stands in its own signature and none can be lost to a section; the 13 declarations of this roadmap were read binder by binder against the README. I ran no Lean (read-only pass).

| declaration | README | context that matters | compared with README | result |
|---|---|---|---|---|
| 85 supplier definitions (`relRank` … `IsSaturatedRealisation`) and the `NeZero` instance | Conventions | — | each body compared mechanically with the supplier's companion file at its head (ContinuousRankLattices…, its Part II, LatticeSystems…, RealisationOfMatrixRankFunctionals, EntropyProfiles… and its Part II, ArithmeticGaussianGeometries): 85 identical, 0 different; each is used by a later declaration | sound |
| `IsSystemBaseChange` | 1.1 | `[Field K] [Field K'] [Algebra K K']`; (B4) over `E : IntermediateField K K'`, `b : Module.Basis n K E`, `[Fintype n]` | (B1)–(B5) field by field; λ_b(t) entry `leftMulMatrix b (t p.1 q.1) p.2 q.2` = block (k, i) of λ_b(t_ki); A^n = ⨅_m comap of the m-th restriction | agrees |
| `IsSystemBaseChange.rel_map_algEquiv_eq` | 1.3(b) | `[Algebra.IsAlgebraic K K']`, `σ : K' ≃ₐ[K] K'`, `[Fintype κ] [Finite κ']` | conclusion in [0, ∞] | agrees |
| `IsSystemBaseChange.existsUnique_comp_eq` | 1.4(a) | algebraic; four finite-mass hypotheses; ψ a morphism with rank preserved | existence and uniqueness on distinguished subspaces | agrees |
| `IsSystemBaseChange.existsUnique_isRankPreservingAction` | 1.4(b) | group as `P : G → Prop` | tested with P not a subgroup: `map_one`, `map_mul` of the conclusion still follow from uniqueness in (a) applied to ψ_g ψ_h | agrees |
| `IsSystemBaseChange.existsUnique_bijOn` | 1.4(c) | algebraic; one M, two targets | `Set.BijOn` on distinguished subspaces | agrees |
| `IsFiniteMassSystem.exists_isSystemBaseChange` | 1.5 | algebraic; `V' : Type (max u' v)` | universe of K′ ⊗_K W; completion is a quotient of an ultrapower, same universe | agrees |
| `Alphabet.IsResidueData` | 4.1 | `[Module ℚ V]`, `W` a ℤ-module, `[Field k]` | (N1)–(N5), image defect written out | agrees (alphabet: R02) |
| `IsSaturatedRealisation.exists_isResidueData` | 4.3(b) with 4.2 | `[Fact P.Prime]`, `[Algebra (ZMod P) k] [Algebra.IsAlgebraic (ZMod P) k]` | (H1)–(H4); (H4) as v·r(∏U_i) by 3.1(a) | agrees |
| `Alphabet.IsResidueData.rank_map_eq_rel` | 4.4(a) | `hscalar` at P, `[CharP k P]` | both needed: without `CharP`, t = P·1 refutes it (README Check) | agrees |
| `Alphabet.IsResidueData.sqBusemann_le_pairing` | 4.6 | metric on X with `dist = latticeDist`; `hzint : z a = z ⌈a⌉`; means from ν | ray t = n(t·y°): `y (a / t + m(y))` since shift_c(x)_a = x_(a−c) and (t·x)_a = x_(a/t); right side = covariance of ν′ | agrees |
| `Alphabet.IsArithmeticGaussianGeometry` | 5.1 | families over ℓ : ℕ with `ℓ.Prime`, residue side over `Nat.Primes` | (A1), (A2), (A5), (A6), (A8)–(A21); place not carried, as the README says; `ENNReal.ofReal` of E equivalent to the real inequality since the left side is ≥ 0 | agrees |
| `Alphabet.IsPowerInvariantModel.exists_isArithmeticGaussianGeometry` | 6.1(b)–(d) | mixed alphabet; `W : ℕ → Type v`, `k : Nat.Primes → Type` | witnesses exist in these universes (lift) | agrees |
| `Alphabet.IsSeedModel.exists_isArithmeticGaussianGeometry` | 6.2(c) | binary seed model in `Type v`, output in `Type` | supplier's `exists_isRepresentedModel` and `exists_isPowerInvariantModel` output `Type` | agrees |

## The pass: README targets, with computed values

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, λ_b | E = ℚ(i), b = (1, i); K(√s) over F_2(s) | columns = coordinates of c·b_m: [[0, −1], [1, 0]]; [[0, s], [1, 0]]; matches `leftMulMatrix_eq_repr_mul` (entry i j = repr (x·b j) i) | sound | none |
| 1.1 (B4), field systems | A ⊆ K^ι, t over E | rank(λ_b(t)A^n) = dim_K t(E⊗A) = n·dim_E = n·dim_K′ t(K′⊗A) | sound | none |
| 1.1(c) | E = K, b = (c) | λ_b(x) = (x) | sound | none |
| 1.2 Check, field read over subfield | L = ℚ(i) | J(1, −i) = (i, 1) = i·(1, −i); J(1, i) = −i·(1, i); c = a + bi acts as a + bJ: c on V₊, σ(c) on V₋ | sound | none |
| 1.2 Check, (B4) is a condition | weights α, 1 − α; t = (1, i), A = L·(1, −i) | on V₊: u + i·(−i)u = 2u; on V₋: u + (−i)(−i)u = 0; left 2α, right 1 | sound, (B4) fails unless α = 1/2 | none |
| 1.3(b) | Check "ranks, not subspaces" | σ(t) = (1, −i): V₊ ↦ 0, V₋ ↦ 2u; images L × 0 and 0 × L, ranks 1/2 and 1/2 | sound | none |
| 1.3(b) route | σ(E) ≠ E allowed | λ_(σ∘b)(σ(c)) = λ_b(c) since σ(c)σ(b_m) = σ(c·b_m); no normality used | sound | none |
| 1.4 Check, N₂ | A ↦ (K′ ⊗ A)² | t·B(A) in one coordinate is 0 or K′², line K′(1, 0) has rank 1/2 at rd-distance 1/2 from both | (B5) fails, sound | none |
| 1.4(a) route | preimages | rank χ(s⁻¹C) = rank(C ∩ sW) + rank ker s = rank s⁻¹χ(C), with χ(C ∩ sW) = χ(C) ∩ sW′ | sound | none |
| 1.5 | K′ = F̄_P, M field system of F_P | N₀ = all subspaces, complete; φ iso | sound | none |
| 2.1 | ϱ = 0 in (lift); one-step path F(π_I) | const_0 ∗ y = y; F(π_I) is a filtration on I (⊥ = π_I ⊓ π^I at t ≤ 0), so (pair) applies to D_ϱF(π_I) | sound | none |
| 2.2 (power) | 1.3(a) with M′ = M | index set of pairs (x, a); hypothesis = (power) of M over K | sound | none |
| 3.1 Check | t = (ℓ), scalar condition at ℓ | r(ℓS) = r(S); ℓ·r(S) = scale_1 r(S); rel = lr = rank(S) | sound | none |
| 3.2(b), (e), (f) | s = q·1, t = q′·1; p = diag(2, 3), [[1, 1], [1, −1]] | (v(q) + v(q′))rank S on both sides; v₂(6) = 1; det = −2: 1 at 2, 0 at 3 | sound | none |
| 3.2(e) | v(q) < 0 | excluded: LatticeSystems 4.2 states v ≥ 0 under a scalar condition | sound | none |
| 4.1(b) | permutation P | only the inclusion half of (N5), for P and P⁻¹ | sound | none |
| 4.1(d) | t = 1, t = 0 | rd + 0 ≤ rd; 0 + rd ≤ rd | sound | none |
| 4.2 Check (H1) | finite-length system of ℚ | reduction has Sub(1) = [0, 1], not {0, ℚ} | **false sentence** | R01 |
| 4.3 Check | F_4, t = (1, ω)ᵀ | (w, ωw) = (w′, (ω + 1)w′) forces w = 0; left inverse (1, 0), ranks 1 and 1 | sound | none |
| 4.4(a) | t = 1, 0, P·1, q·1; both inequalities re-derived | rank S; 0 = 0; 0 = rel(scale_1 rS, scale_1 o) = 0; rank S on both sides; "≥" from u = [t \| P], "≤" from Y = (S ⊕ W^κ) ∩ ker[t \| −P] with p₁r(Y) = r(S) ∩ t⁻¹scale_1(o^κ) | sound | none |
| 4.4(b) | S‴ = S | lr(r S) on both sides | sound | none |
| 4.5(a) | m = 0; all Y_k = o; all Y_k = 0; two lines in K² | 0 ≤ 0; m·lr = m·lr; 0 = 0; 1/2 = 1/2 and 0 = 0; telescoping and the inclusion scale_j(G) ⊆ scale_1(o) + scale_(−(m−j))(Y_j) re-derived | sound | none |
| 4.5(b) | k₀ ≥ 0 and k₀ < 0; const_0, const_1 | both cases give Σ_(k>k₀) term + k₀·lr(S); 0 = 0; lr(S) = lr(S) | sound | none |
| 4.6 | z = const_0; y = z; y constant | 0 ≤ 0; ‖z°‖² both ends; 0 ≤ 0; layer cake Σ_k (rank(red y_β ∩ red z_k) − rank(y_β)1_(k≤0)) = M(1, red∘z) re-derived | sound | none |
| 5.1 Check (A14) | ρ one point, v = (q); ρ empty | (1 − u)log\|q\| ≤ η(u) + (1 − u)log\|q\| + η(1 − u); 0 ≤ 0 | sound | none |
| 5.3(a) | q = ±1, S = W | gdef(q·1, W) = log\|q\|, 0 for ±1 | sound | none |
| 6.1(a) | (H1)–(H4) against ArithmeticGaussianGeometries 5.1(c), 5.1(b), 5.3, 4.5 at φ = 1 | each states the hypothesis | sound | none |
| 6.2 | universes of the chain | supplier theorems output `Type` | sound | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuousRankLatticesAndFiltrations Conventions, 4.3, 9.2, 9.4, 10.1–10.3, 12.1 | yes | yes | |
| Conventions | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.2, 4.5, 8.1, 12.2, 12.3, 13.1 | yes | yes | |
| Conventions | EntropyProfilesAndGaussianModels 1.1, 4.6, 7.1 | yes | yes | 4.6 is stated on any alphabet |
| Conventions | EntropyProfilesAndGaussianModelsPartII 3.1, 5.1, 5.2, 9.1, 11.4 | yes | 5.1, 5.2 on the mixed alphabet only | R02; order of the list, C03 |
| Conventions | ArithmeticGaussianGeometries 2.1, 5.1 | yes | yes | read in its first package text |
| Conventions | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | |
| 1.1 | ContinuousRankLatticesAndFiltrations 9.2, 9.3, 10.1, 10.2, 12.1 | yes | yes | |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces 4.5 | yes | yes | submodule, lattice and closed systems |
| 1.2 | ContinuousRankLatticesAndFiltrations 9.2, 10.1, 10.2 | yes | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | |
| 1.4 | ArithmeticGaussianGeometries 1.1 | yes | yes | (b) and the join form (d), with val-preserving relation and dense first components |
| 1.4 | ContinuousRankLatticesAndFiltrations 9.3, 10.2, 10.3, 12.1 | yes | yes | |
| 1.5 | ContinuousRankLatticesAndFiltrations 10.1, 11.6 | yes | yes | completion with dense image, rel preserved |
| 2.1 | EntropyProfilesAndGaussianModelsPartII 5.1 | yes | on the mixed alphabet | R02 |
| 2.1 | EntropyProfilesAndGaussianModels 4.6 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations 4.2, 5.1 | yes | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | (a) and (b) |
| 2.2 | EntropyProfilesAndGaussianModelsPartII 5.1; ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | |
| 3.1 | ArithmeticGaussianGeometries 2.1 | yes | yes | (a), (d) |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces 13.3 | yes | yes | (c) |
| 3.2 | ArithmeticGaussianGeometries 2.1 | yes | yes | |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.2, 5.4, 7.2, 8.1 | yes | yes | 7.2 for closed Y ⊆ o^ι |
| 3.2 | RealisationOfMatrixRankFunctionalsPartII 1.1 | in the design | yes | C04 |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | |
| 4.1 | ArithmeticGaussianGeometries 2.1 | yes | yes | |
| 4.1 | EntropyProfilesAndGaussianModelsPartII 5.1, 5.2 | yes | on the mixed alphabet | R02 |
| 4.1 | ContinuousRankLatticesAndFiltrations 1.3, 3.2, 3.3, 10.2 | yes | yes | |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | |
| 4.2 | ArithmeticGaussianGeometries 2.1 | yes | yes | |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces 8.1, 9.1–9.4 | yes | yes | the Check misreads 9.3, R01 |
| 4.2 | ContinuousRankLatticesAndFiltrations 10.1, 10.2 | yes | yes | |
| 4.3 | RealisationOfMatrixRankFunctionalsPartII 3.1(d) (Lean line) | in the design | yes | C04 |
| 4.4 | ArithmeticGaussianGeometries 2.1 | yes | yes | |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces 4.2 | yes | yes | |
| 4.4 | ContinuousRankLatticesAndFiltrations 10.1, 10.2, 12.3 | yes | yes | sub-quotient of a strict complete system |
| 4.5 | LatticeSystemsWithRealScalingAndPlaces 4.2, 4.3, 4.4, 5.3, 11.1, 11.2, 11.3, 13.1, 13.2 | yes | yes | |
| 4.5 | ContinuousRankLatticesAndFiltrations 3.2, 10.1 | yes | yes | |
| 4.6 | LatticeSystemsWithRealScalingAndPlaces 11.1, 12.2, 12.3, 13.2, 13.5 | yes | yes | 13.5 for finite-step y and ind n = 0 |
| 4.6 | ContinuousRankLatticesAndFiltrations 5.1, 6.4, 8.1 | yes | yes | |
| 4.6 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2 | yes | yes | |
| 5.1 | EntropyProfilesAndGaussianModelsPartII 5.1, 5.2 | yes | on the mixed alphabet | R02 |
| 5.1 | EntropyProfilesAndGaussianModels 7.1, 8.2 | yes | yes | |
| 5.1 | ArithmeticGaussianGeometries 2.1 | yes | yes | |
| 5.1 | LatticeSystemsWithRealScalingAndPlaces 4.2, 8.1, 8.2, 11.4, 12.2, 12.3 | yes | yes | |
| 5.1 | ContinuousRankLatticesAndFiltrations 9.4, 10.3 | yes | yes | |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces 8.1, 8.2, 12.2, 12.4 | yes | yes | |
| 5.2 | EntropyProfilesAndGaussianModelsPartII 5.2, 5.5 | yes | yes on the mixed alphabet, where 5.2(b) is stated | hypotheses of 5.5 are (A1), (A2) |
| 6.1 | ArithmeticGaussianGeometries 2.1, 4.1, 4.5, 5.1, 5.3, 6.3 | yes | yes | 6.3(b) is (A14) |
| 6.1 | EntropyProfilesAndGaussianModelsPartII 8.5, 9.1, 11.4, 11.5 | yes | yes | |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 11.1, 11.4, 12.2 | yes | yes | |
| 6.1 | RealisationOfMatrixRankFunctionalsPartII 3.1 | in the design | yes | C04 |
| 6.2 | EntropyProfilesAndGaussianModelsPartII 4.3, 9.5, 11.4 | yes | yes | |

## Dependency check

Output of the direction check for this roadmap against the merge order:

    depcheck: 42 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line. All eight supplier roadmaps are earlier in the merge order.

## Verified sound

- Declarations read: 100 of 100 (85 supplier definitions and one instance compared body by body with the suppliers' files: all identical; 3 structures and 10 theorems of this roadmap compared with the README: all agree in binders and generality, apart from the alphabet of R02).
- Targets read: 20 sections (1.1–1.5, 2.1, 2.2, 3.1, 3.2, 4.1–4.6, 5.1–5.3, 6.1, 6.2), every statement, route and Check, and the Conventions, consumers, scope and contracts.
- Checks tested: 50 of 50 evaluated against the statements of their sections and against the supplier sections they cite; 49 correct, 1 false (R01).
- Source locators verified: 27 of 50 file citations, in 11 of the 26 files cited (FMS/BaseChange, SRI/NumberFieldFinrankCondition, SRI/ArithmeticGaussianGeometry, SRI/CardIdentity2, SRI/SurjectiveIffValuation, MDD/RedBound; P14 ISS/ResRed, RPA/IntegralIdentityRes, RPA/PrimesSubCondition, GGG/AppRange, GGG/ExistsArithmeticGeometryWithFrobeniusAndStepJoins). Each supports the statement it is cited for, including the README's own remarks on what the source has only for the Frobenius, only over two fields, or only with equivariance on every one-coordinate subspace. One credit is inexact (C01).
- Sibling citations checked: 51 rows above, each opened at the supplier's current text; 46 state what is used and 5 are the rows of R02; 3 of the 46 rest on a design (C04).
- Library declarations: 22 Mathlib names and files of the contracts resolved at the pin (`Algebra.leftMulMatrix`, `Algebra.leftMulMatrix_eq_repr_mul`, `IntermediateField.map`, `IntermediateField.equivMap`, `IntermediateField.finiteDimensional_adjoin`, `Module.Basis.map`, `Submodule.baseChange`, `Submodule.baseChangeOrderEmbedding`, `FiniteField.frobeniusAlgEquivOfAlgebraic` with underlying map c ↦ c^q, `tsum_eq_iSup_sum`, `Real.log_nat_eq_sum_factorization`, `Nat.factorization_def`, `padicValInt`, `Real.negMulLog`, `Algebra.IsAlgebraic`, `IsAlgClosed`, `AlgebraicClosure`, `Nat.Primes`, `CharP`, `Module.Flat`, `IntermediateField`, `ZMod`), and `TauCeti.labelEntropy` in `TauCeti/InformationTheory/LabelEntropy.lean`. The pinned Tau Ceti has no submodule systems, base changes of rank functions or Gaussian geometries: no target is already proved.
- Ownership: base change of systems, image defects, residue data, local heights at integer-jump lattices and arithmetic Gaussian geometries are stated in no roadmap on main, in no open roadmap pull request and in no other package of the board checkout (searched by object). ArithmeticGaussianGeometries names this roadmap as the owner of base change, residue geometries and arithmetic Gaussian geometries in its scope section.
- The two statements placed here for other roadmaps (Layer 3, 4.5): their suppliers are not on main (a board package and an open pull request), so they are rightly stated here, each with its sentence of belonging; neither is stated in its supplier already; 4.5 is in the generality of the supplier (every closed system) and derives from the sections its Needs cites.
- Policy: no `set_option`, no `lemma`, no `#eval`/`#check`, no `sorry` in a definition, no pull-request number, date or process narrative, no machine path, no gap or contract "to be provided"; every target has a source locator or says it is this roadmap's; no algorithm.
- Padding: none. The 10 theorems are the items of the Summary's three headlines; none follows by one tactic or restates a definition.

## Not verifiable

- 15 of the 26 source files cited were not opened (FMS/Length, FMS/ComapSubmodule, FH/Matrix, FH/AppIdentity, SRI/AppEqRel, SRI/IntCastSurjectiveAct, SRI/DepSubalgebraEndDegreeDepData, SRI/SurjectiveEqCone, LSD/SubHI, GGE/Diophantine/BinaryGaussianModel; P14 ISS/SupIdem, GRE/DigitsCore, GGG/PrimesEqRed, GGG/Pair, GGE14/Analytic/BinaryGaussianModel): no remark rests on them.
- RealisationOfMatrixRankFunctionalsPartII has no package text; its sections were read in the accepted design (C04).
- ArithmeticGaussianGeometries was read in its first package text; a repair of that package may renumber.
- Elaboration: not run in this pass (read-only); the statements were checked by reading, and the file has no section variables that an elaboration could drop.
- Ownership against board packages that are under review on other branches: not checked; no such package was available to this pass beyond those in this checkout.

Source independence: 20 sections compared with 1 source (11 files of AAC26 read, which carry no prose: statements were set against code), none shared; largest share AAC26, 50 of 50 source locators; contents compared with the folders of AAC26 (FMS, FH, SRI, MDD, LSD, GGE; in project 14 ISS, RPA, GRE, GGG, GGE14): independent, every layer draws on two to six folders and no layer follows a folder.

Research link: The layers are the base-change, residue-geometry and existence part of the Alpöge–Anonymous–Claude Lean development (2026): project 11 (abc, Roth, subspace theorem, class groups) defines arithmetic Gaussian geometries and proves their existence; project 14 (L-function zeros) uses Frobenius rank invariance and exact step joins. Rests on the README's source lines and the 11 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (commit 91ea0fd, 11 files read) carrying base change, residue data, the rank identity, the pairing bound and existence; uniqueness of base change and the all-automorphism forms are derived here from them. Field: mathematics. Source authors differ from the package author.

## Source issues

- none

## For the human reviewers

- **Licence.** The three structures of `Suggested.lean` (`IsSystemBaseChange`, `Alphabet.IsResidueData`, `Alphabet.IsArithmeticGaussianGeometry`) state field by field the source's structures of FMS/BaseChange.lean, SRI/NumberFieldFinrankCondition.lean and SRI/ArithmeticGaussianGeometry.lean (repository AndrewVSutherland/alpoge-anon-claude), under other names and carriers; its licence was not read.
- **Licence.** `sources.toml` records the source, raw files of a GitHub repository, as `author-page`, `certified`; the README calls it machine-written and unrefereed.
- **Not tested.** 15 of the 26 cited files of AAC26, the only source, were not opened; wording and arrangement were compared on the 11 read and on the folder names.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "28245634e84cc7f9eec633054085d8eb659e29e2", "job": "RT-ArithmeticGaussianGeometriesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
