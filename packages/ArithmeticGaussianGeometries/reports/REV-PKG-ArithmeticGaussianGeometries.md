<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38079#issuecomment-7831571446 -->
Review (claude) of 8350c19

Verdict: needs_changes

**Source independence:** 23 sections compared with 1 source (21 cached files of AAC26 read, which carry no prose: statements were set against code), none shared; a line-by-line comparison of `Suggested.lean` with every cached file of the source finds no common declaration name and three common lines, all inside definitions restated from suppliers; largest share AAC26, 41 of 41 locators; contents compared with the folders of AAC26 (FH, LSD, CG, SRI, CLM): independent, no layer follows a folder.

**Research link:** the layers are the local theory at a prime of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups): its closed submodule systems, local systems of power-invariant Gaussian models and the prime defect bound of SRI/MatrixLeENNReal.lean; rests on the README's source lines and the files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (commit 91ea0fd, read in the cache) carrying all four headlines. Field: mathematics (modular lattices, submodule systems). Source authors differ from the package author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The headline "it commutes with the renaming group" (5.1(b)) is statable at the pins and is absent from `Suggested.lean`, whose docstring says every headline is stated

   A reader of the Lean file who wants to use the local data equivariantly (the Part II's Frobenius invariance is planned on 5.1) finds no formal statement of the one property that ties the action `a` to the realisation `r`: the structure `Alphabet.IsLocalData` records `a_g(U x) = U(g·x)` and `r((F x)_b) = A_b(x)`, and nothing relates `a_g ∘ r` to `r ∘ φ_g`. The Summary lists this among the headline theorems ("exactly one saturated realisation of M sends each step (F x)_b to A_b(x); it commutes with the renaming group and is additive on two step subspaces"), and README 5.1(b) states it: `a_g(r(S)) = r(φ_g(S))` for every `g ∈ 𝒢` and `S ∈ Sub_M(ι)`. The module docstring of `packages/ArithmeticGaussianGeometries/Suggested.lean` (lines 23–36) says "Every headline theorem of the README is statable at the pins and is stated here" and lists, for local data, 3.2, 4.2, 5.1(a) and 5.3 only.

   I checked that the clause is statable. On a copy of the file I added the two definitions the action of 𝒢 on M needs, with the bodies of the companion file of EntropyProfilesAndGaussianModelsPartII (`IsSystemHom` and `IsRankPreservingAction`, 22 lines together), and this statement, which elaborates with `sorry` as its only warning:

   ```lean
   theorem Alphabet.IsLocalData.act_apply_eq … -- binders of `Alphabet.IsLocalData.apply_sup_step` up to `hloc`
       {φ : Equiv.Perm Alphabet.mixed.Space → (ι : Type) → Submodule ℚ (ι → V) → Submodule ℚ (ι → V)}
       (hφ : IsRankPreservingAction Alphabet.mixed.IsFiniteRenaming DM relM φ)
       (hstep : ∀ g x b, Alphabet.mixed.IsFiniteRenaming g → Alphabet.mixed.IsFinitelySupported x →
         φ g Unit (coordPower (e (F x b) : Submodule ℚ V) Unit) =
           coordPower (e (F (Alphabet.mixed.pathTransport g x) b) : Submodule ℚ V) Unit)
       {g : Equiv.Perm Alphabet.mixed.Space} (hg : Alphabet.mixed.IsFiniteRenaming g) (ι : Type)
       [Finite ι] {S : Submodule ℚ (ι → V)} (hS : S ∈ DM ι) :
       act g ι (r ι S) = r ι (φ g ι S) := by
     sorry
   ```

   The attempt showed one thing the prose hides: the action φ of EntropyProfilesAndGaussianModelsPartII 8.5 is given there by an existence statement, so the formal statement quantifies over every rank-preserving action of the finite renamings that moves the steps as `φ_g((F x)_b) = (F(g·x))_b`; README 5.1(b) is true in that form by its own route (2.3 needs only the values on the steps). The smallest change is to add this statement, with the two restated definitions, under Layer 5, to name it at the `Lean:` line of 5.1, and to add it to the docstring's list.

**Summary.** The package needs one change before it is accepted: the Summary's third headline says that the saturated realisation of the local data commutes with the renaming group, and `Suggested.lean` neither states that clause nor names it, although it elaborates at the pins with two restated supplier definitions. Everything else held: all 23 sections were recomputed and found sound, every supplier citation resolves, the sampled source locators carry the statements, the file elaborates with `sorry` as its only warning and none of its seven theorems is padding. There are three small corrections and one format note, none blocking.

## C01 — Seven definitions said to be restated "with the same bodies as in those roadmaps' companion files" have no companion definition

The docstring of `Suggested.lean` (lines 40–55) and the Conventions bullet "Lean" of the README say that the supplier definitions are restated with the bodies of the suppliers' companion files, "the last four from the companion files of EntropyProfilesAndGaussianModelsPartII and RealisationOfMatrixRankFunctionalsPartII". A reader who goes to compare finds nothing: RealisationOfMatrixRankFunctionalsPartII has no companion file (it is an accepted design), and no companion file of the other six suppliers, at their open heads, declares `LatticeWord`, `LatticeWord.wordValue`, `IsDenselyGenerating`, `oneCoordScale`, `IsClosedSystemHom`, `IsClosedSystemIso` or `Alphabet.IsColumnRealisation` (a body-by-body comparison of the file's named declarations against the suppliers' six companion files: 72 coincide, and these 7 and the roadmap's own 13 are new; the only word type in a supplier file is `SubspaceWord` of EntropyProfilesAndGaussianModelsPartII, a different object). I compared the seven with the suppliers' prose and they are faithful: lattice words and dense generation with RealisationOfMatrixRankFunctionals 2.1 and 3.4, morphisms and isomorphisms with RealisationOfMatrixRankFunctionalsPartII 3.1, closed realisations with the four clauses of EntropyProfilesAndGaussianModelsPartII 6.4. So only the sentence is wrong. Say, as EntropyProfilesAndGaussianModelsPartII does for its own such definitions, that these seven formalise notions the suppliers state in prose, and so have no companion definition to agree with.

## C02 — The source line of 6.2 does not say that the source works over a field

README 6.2 is stated for a mass-one system over a commutative ring R, and its source line reads "(AAC26, SRI/IntervalIntegralHanti.lean.)". The file proves the statement for systems over a field (`variable {K : Type} [Field K]`, AAC26 SRI/IntervalIntegralHanti.lean line 43; the theorem at line 59). The statement over R is true by the README's own route, which uses only the monotonicity of the column filtration and an integral inequality, so nothing changes in the mathematics; the supplier it "belongs with" says the same of its Layer 9 ("the statements over a commutative ring are this roadmap's"). Add that clause to the source line of 6.2.

## C03 — CLM/AevalEqRange.lean is cited for 4.2 and holds nothing on two-column tests

The source line of 4.2 lists five files. Four carry the argument (AAC26 CLM/DetGtFromBlocks.lean lines 146, 173, 221, 248 for J, the cube configuration and the integral comparison; CLM/InrBoundEqStep.lean line 23 for the equality; CLM/LimConstAddLe.lean lines 40, 53; CG/DistLePow.lean line 30 for the cube inequality). CLM/AevalEqRange.lean has no statement on two-column tests: it takes the conclusion of 4.2 as a standing hypothesis (line 17) and proves what 4.3 and 4.4 cite it for (lines 30 and 128). Drop it from the line of 4.2.

## N01 — The Dependencies line of Layer 1 gives 1.3 fewer suppliers than its needs line

The needs line of 1.3 lists LatticeSystemsWithRealScalingAndPlaces 5.3 and ContinuousRankLatticesAndFiltrations 1.3, which the layer's Dependencies line omits.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ArithmeticGaussianGeometries/Suggested.lean` from the content repository: seven warnings "declaration uses `sorry`" (lines 925, 977, 1027, 1078, 1130, 1157, 1193), nothing else. No `set_option`, no `lemma`, no sorried data, no machine path, no pull-request number. I read the seven elaborated statements against their README sections (1.2(a), 2.2(a), 3.2(a)–(b), 4.2, 5.1(a), 5.3, 6.3(a)–(b)): the generality agrees in each (2.2 for K = A as the Summary states it; Layers 4–6 on the mixed alphabet as the layer says); the file has no `variable` block, so no binder can be lost.

**Padding.** One-tactic probe on every sorried theorem (a copy with `first | rfl | (simp; done) | infer_instance | (exact?) | sorry`): all seven still use `sorry`. None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems** (Summary): pure subspaces (stated, `IsClosedSystem.exists_orderIso_pureSubspace`); saturated realisations (stated, `existsUnique_isSaturatedRealisation`); local data (stated in four declarations, except the clause of R01); prime defect bound (stated, `Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy`). Every backticked name the README gives as its own (13) is declared; every Mathlib and Tau Ceti name of the README and of the contracts was opened at the pin (the 25 names of the supplier contracts, among them `uniformly_extend_spec` and `uniformly_extend_unique` in `Mathlib/Topology/UniformSpace/UniformEmbedding.lean`, `IsCompact.tendsto_subseq` in `Mathlib/Topology/Sequences.lean`, `ENNReal.tsum_eq_iSup_sum`, `Real.negMulLog_nonneg`, `padicValInt.mul`, `Matrix.permanent`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` in `TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, `TauCeti.IsCATZeroSpace` in `TauCeti/Topology/MetricSpace/CATZero.lean`).

**Adversarial table.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) and its Check | subspaces of 𝔽₂², f(0) = ℓ₁, identity elsewhere | every inequality for b ≤ a holds (worst: val K² − val ℓ₁ = 1 ≤ 2); rd(ℓ₁, ℓ₂) = 2 > rd(0, ℓ₂) = 1; f not monotone | Check true, monotonicity needed | none |
| 1.1(c) | [0, 1], R = {(q, min(2q, 1))}; R fixing 0, K², ℓ₁, ℓ₃ with ℓ₂ ↦ ℓ₁; R = {(0, 0)} | rd(f 0, f ¼) = ½ > ¼; f(ℓ₁ ⊓ ℓ₂) = 0 ≠ ℓ₁ with all distances ≤ (0 ≤ 2, 2 ≤ 2, 1 ≤ 1); identity and zero both extend | the three hypotheses are each needed; ⊔ from val f(a ⊔ b) = val a + val b − val(a ⊓ b) | none |
| 1.1(d) | dual lattice with −val | modularity symmetric; a <ᵒᵖ b gives −val a < −val b; rd unchanged | sound | none |
| 1.2(a) | finite-length system, E = K², lines ℓ ≠ ℓ′ | join o with lr 1, meet 0: 1 + 0 = ½ + ½; in general lr sat(S + S′) + lr(S ∩ S′) = rate S + rate S′ | modular, strict by supplier 5.3(e) | none |
| 1.2(c), (d) | S = 0 ⊆ o; E = K, t = (1 1), char 2 included; scalar condition at ℓ | rel(o, scale_φ o) = φ; 2 = 1 + 1; N_(ℓ·o)(φ) = max(φ − 1, 0), sat = o, lr(o ∩ ker ℓ) = 0 | sound | none |
| 1.2 Check (join is not the sum) | S = o ⊕ 0, S′ = (1, ℓ)·o | S ∩ S′ = 0; N_(S+S′)(φ) = φ + max(φ − 1, 0), lr 1; join o² with lr 2: 2 + 0 = 1 + 1 | Check true | none |
| 1.3(a), (b) | step family o^ι up to c; constant family | N_a(c) = scale_(−c)(o^ι): a·card ι + (c − a)·card ι = c·card ι; ∫ = c·card ι for c ≥ 0 and c < 0; constant family: rel(shift_β o^ι, o^ι) = β·card ι unbounded | sound; squeeze (y − x)·lr(Y_y) ≤ Δind ≤ (y − x)·lr(Y_x) recomputed | none |
| 2.1 (R1)–(R4), (a)–(e) | finite-length realisation; lines ↦ [ℓ₀]; mass 2 | lr sat(t·r S) = rank S − rank(S ∩ ker t) = rank tS; r(ℓ₁ ∩ ℓ₂) = 0 ≠ [ℓ₀]; lr r(W) = 2 > 1 = lr o | definition excludes the non-exact model; (e) sound | none |
| 2.2(a) | A = ℤ, M = ℚ, one generator; second index with V_b = 0 | lr sat(v·o^κ) = dim v·ℚ^κ; lr(0) = 0 ≠ 1 = rank W | (g3) needed; rank of p(X ∩ ker k) = rank [k; p]X − rank kX recomputed over any commutative ring on both sides | none |
| 2.2(c) | d clearing denominators | ker(dk) = ker k, (dp)Y = pY for K-subspaces | sound | none |
| 2.4(a)–(c) and Check | y, y′ = shift_(−½)(1_ℓ₁), (1_ℓ₂) at the non-exact realisation | m(y) = 0, m(y ⊔ y′) = ½ ≠ 0 = ind(n(y) + n(y′)); r(y₀ ⊔ y′₀) = o ⊄ K² on (−∞, −½], ℓ₀ on (−½, 0]; under the hypothesis both indices equal m(y ⊓ 0) + m(y′ ⊓ 0) − m(y ⊓ y′ ⊓ 0) | sound for every realisation | none |
| 3.1(a)–(d) | x′ = zero; pair | ind U(x) = f(Id(x, 0)) = 0; integrands f(T(x, zero, r)) − r ≤ G(‖x‖, r); 4∫₀^∞ G(d, ϑ)dϑ = d² | sound | none |
| 3.2(a), (b) | ‖x‖ = 1, β = 0, t = 0, φ = 1; x = zero | G(1, −1) − G(1, 0) = 1.0833 − 0.3989 = 0.6844 > ½; e^t(G(d, β − e^(−t)φ) − G(d, β)) → φ·P(dZ ≥ β); zero: 1_(β≤0) | sound; inclusion o ∩ scale_(ξβ)U(D_ξ x) ⊆ scale_(ηβ)U(D_η x) recomputed from the geodesic point at τ = η/ξ, s = ξβ | none |
| 3.4(a), (b) | s = Id((zero), (β)); grid of mesh φ | bounds β − φ ≤ β ≤ β; −(K + 1)φ·card ρ + Σ_(abs k ≤ K) N = Σ_k (N − φ·card ρ·1_(k<0)) − φ·card ρ | sound | none |
| 3.5 | c = 1; x′ = D_c x under scale; labels zero | tautology; N_S(cφ) = c·N_S(φ), so N_S linear; cβ = c·β at zero | sound | none |
| 4.1(c), (f), Check | (1 ℓ^k), zero labels, shifts (0, k) | J = max(k, 0) = k, Δ_ℓ = 0, defect k ∈ bound log(1 + ℓ^k)/log ℓ ∈ (k, k + 1]; log 2/log 3 = 0.631; G(d, −ϑ) − G(d, ϑ) = ϑ | sound | none |
| 4.2 (headline) | x = x′; x′ = zero; cube with q = k² | max(ϑ, 0); G(1, 0) = 0.399; 2^q·2(k²∫₀^ξ c_J − 2Bkξ) ≤ 2^q·q·2∫c_f gives ∫₀^ξ c_J − 2Bξ/k ≤ ∫c_f; q = 1 is 2d² = 2d² | sound; uses (normal), add, prod, the defect bound of (1 1) only | none |
| 4.3(a) | Id((x), (β)); one row | E(‖x‖Z) + β = β; E max(s, t + ϑ) = ϑ + G(d, ϑ) | sound | none |
| 4.4 | v = (1), (0), (1 1); f = Δ₂, v = (2) | P(‖x‖Z ≥ b) both sides; 0; lr(2·A_b(x)) = rel(A, o) = 0 against rank P(‖x‖Z ≥ b), saturation restores it | sound; left limits agree because both jumps ≤ Σ_i (P(≥ b_i − ε) − P(≥ b_i)) → 0 | none |
| 5.1 (headline), 5.2 | step at zero; Δ_ℓ on (1 ℓ^k) | r(W) = o = A_b(zero) for b ≤ 0; U[s] = o + ℓ^k·scale_(−k)(o) = o, B_s = shift_k(o), rel = k = J − Δ_ℓ | sound; (g1)–(g3) of 2.2 are EntropyProfilesAndGaussianModelsPartII 9.1 with 2.2(c), 3.2(b), 4.4 | none |
| 5.1(b) | — | statable form elaborated (R01) | absent from the Lean file | R01 |
| 5.3 (headline) | comparable steps; x = x′ | both sides r of the larger step; f(s) = J(s) for the one-row system by 4.2 and raise, so 2.4(c) applies for every t | sound | none |
| 6.1 | n = 1; ℚ system, P₀ = P₁ = 0, P₂ = o, B = scale_(2ϑ)(o) | both sides rel(P₁, trunc_ϑ(P₀ + V₀)); left 0 + ϑ, L = scale_(3ϑ)(o), rel(B, L) = ϑ | sound | none |
| 6.2 | v = (1), y = const₀, g = 1_(a≤β) | sh = 1 = g(β − δ); ∫_c^T (g(a − δ) − g(a)) = ∫_(c−δ)^c g − ∫_(T−δ)^T g ≤ δ·g(c − δ) | sound without integrability of g | none |
| 6.3 (headline) | one row, v = (q); n = 0; ρ empty; v = [[2, 1], [1, 3]] | left (1 − u)·log abs q, right η(u) + (1 − u)·log abs q + η(1 − u); 0 = 0; 0 = 0; (6/7)log 6 + 0.820 = 2.356 ≥ log 7 = 1.946 ≥ log 5 | sound; shares recomputed (δ ≤ ϑ on the columns of v, c = −nϑ on the identity columns); E ≥ 0 so `ENNReal.ofReal` loses nothing | none |

**Sources: the seeded sample.** All fifteen sampled targets read at their locators in the cached files of AAC26 (the author flagged no locator as unverified): 1.1 at FH/AppEqRel.lean lines 18, 22, 57; 1.2 at LSD/SubCarrier.lean lines 51, 66, 88–105, 115, 120; 2.1 and 2.2 at SRI/ClosedSubPurePureData.lean lines 22–37 and LSD/EvalEvalBound.lean lines 38, 70; 2.4 at SRI/InfMemTerm.lean lines 108, 121, 127, 136; 3.1 at SRI/CoordLeWithZero.lean lines 40, 62 and SRI/NormIdentity.lean line 30; 3.4 at SRI/IdealBound.lean lines 29–35; 3.5 at SRI/SubmoduleSystemIdentity2.lean lines 110–117; 4.1 at CLM/DetGtFromBlocks.lean lines 26, 190, 198 and SRI/SubUZero.lean line 32; 4.2 as in C03; 4.3 at CLM/AevalEqRange.lean line 30; 4.4 at CLM/AevalEqRange.lean line 128, CLM/InrBoundEqStep.lean line 31, CLM/LimConstAddLe.lean line 112; 5.2 at SRI/Low.lean line 98; 5.3 at SRI/SubmoduleSystemIdentity.lean line 70; 6.2 at SRI/IntervalIntegralHanti.lean line 59. Each file holds the statement cited, with the differences the README declares (ℤ and ℚ against A and K, power-invariant models against normal represented models) and the one of C02. Beyond the sample I also opened 1.3 (SRI/AlgebraMapIff.lean lines 66, 118), 5.1 (SRI/Local.lean lines 24–29) and 6.3 (SRI/MatrixLeENNReal.lean lines 21–29).

**Supplier citations.** Six suppliers are open roadmaps and were read at their heads; RealisationOfMatrixRankFunctionalsPartII is an accepted design on the board and was read there. For every row below I opened the cited sections and compared what the section here uses with what they state.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ContinuousRankLatticesAndFiltrations 1.1, 1.2, 1.3 | yes, open head | yes | |
| 1.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 4.3, 5.1–5.4, 8.1 | yes, open head | yes | |
| 1.2 | ContinuousRankLatticesAndFiltrations 1.1, 10.1 | yes, open head | yes | |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.3, 4.4, 5.3 | yes, open head | yes | |
| 1.3 | ContinuousRankLatticesAndFiltrations 1.3 | yes, open head | yes | |
| 2.1 | LatticeSystemsWithRealScalingAndPlaces 5.3, 5.4 | yes, open head | yes | |
| 2.1 | ContinuousRankLatticesAndFiltrations 10.1–10.3 | yes, open head | yes | |
| 2.2 | ContinuousRankLatticesAndFiltrations 9.4, 10.2 | yes, open head | yes | |
| 2.2 | RealisationOfMatrixRankFunctionals 1.3, 2.3, 3.1 | yes, open head | yes | |
| 2.2 | LatticeSystemsWithRealScalingAndPlaces 4.1, 5.3, 5.4 | yes, open head | yes | |
| 2.3 | ContinuousRankLatticesAndFiltrations 9.3, 12.1 | yes, open head | yes | |
| 2.3 | LatticeSystemsWithRealScalingAndPlaces 8.1 | yes, open head | yes | |
| 2.4 | LatticeSystemsWithRealScalingAndPlaces 1.5, 2.4, 3.2, 11.1–11.3 | yes, open head | yes | |
| 2.4 | ContinuousRankLatticesAndFiltrations 3.1, 4.3 | yes, open head | yes | |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces 1.2, 1.4, 3.2, 3.4, 4.4 | yes, open head | yes | |
| 3.1 | EntropyProfilesAndGaussianModels 5.3, 5.5, 8.1, 8.3, 8.6 | yes, open head | yes | |
| 3.1 | EntropyProfilesAndGaussianModelsPartII 6.4 | yes, open head | yes | |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces 2.1, 2.2, 4.4, 5.1, 5.3 | yes, open head | yes | |
| 3.2 | EntropyProfilesAndGaussianModels 5.3, 5.5 | yes, open head | yes | |
| 3.2 | ContinuousRankLatticesAndFiltrations 10.1 | yes, open head | yes | |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 8.1 | yes, open head | yes | |
| 3.3 | EntropyProfilesAndGaussianModels 4.5 | yes, open head | yes | |
| 3.3 | RealisationOfMatrixRankFunctionalsPartII 6.4 | yes, board design | yes | |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3, 5.2, 5.3 | yes, open head | yes | |
| 3.4 | ContinuousRankLatticesAndFiltrations 10.1 | yes, open head | yes | |
| 3.4 | EntropyProfilesAndGaussianModels 8.1 | yes, open head | yes | |
| 3.5 | RealisationOfMatrixRankFunctionalsPartII 2.2 | yes, board design | yes | |
| 3.5 | RealisationOfMatrixRankFunctionals 2.2 | yes, open head | yes | |
| 3.5 | LatticeSystemsWithRealScalingAndPlaces 4.3 | yes, open head | yes | |
| 3.5 | EntropyProfilesAndGaussianModelsPartII 6.4 | yes, open head | yes | |
| 4.1 | EntropyProfilesAndGaussianModels 8.1–8.5 | yes, open head | yes | |
| 4.1 | EntropyProfilesAndGaussianModelsPartII 5.1, 6.4, 9.1, 11.4 | yes, open head | yes | |
| 4.1 | RealisationOfMatrixRankFunctionalsPartII 6.3 | yes, board design | yes | |
| 4.2 | EntropyProfilesAndGaussianModels 4.7, 7.1, 7.3, 8.3, 8.4, 10.2 | yes, open head | yes | |
| 4.2 | EntropyProfilesAndGaussianModelsPartII 8.1, 9.1 | yes, open head | yes | |
| 4.2 | ContinuousRankLatticesAndFiltrationsPartII 5.1 | yes, open head | yes | |
| 4.2 | LatticeSystemsWithRealScalingAndPlaces 2.2, 3.4 | yes, open head | yes | |
| 4.3 | LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4 | yes, open head | yes | |
| 4.4 | EntropyProfilesAndGaussianModels 9.1, 9.2 | yes, open head | yes | |
| 4.4 | EntropyProfilesAndGaussianModelsPartII 8.1, 9.1 | yes, open head | yes | |
| 4.4 | LatticeSystemsWithRealScalingAndPlaces 5.2, 5.4 | yes, open head | yes | |
| 4.5 | EntropyProfilesAndGaussianModels 4.6 | yes, open head | yes | |
| 4.5 | EntropyProfilesAndGaussianModelsPartII 11.3, 11.4 | yes, open head | yes | |
| 5.1 | EntropyProfilesAndGaussianModelsPartII 6.5, 8.1, 8.5, 9.1 | yes, open head | yes | |
| 5.1 | RealisationOfMatrixRankFunctionalsPartII 3.1, 6.3, 6.4, 7.2 | yes, board design | yes | |
| 5.2 | EntropyProfilesAndGaussianModels 9.1, 9.2 | yes, open head | yes | |
| 5.2 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1 | yes, open head | yes | |
| 5.3 | EntropyProfilesAndGaussianModels 9.2 | yes, open head | yes | |
| 5.3 | EntropyProfilesAndGaussianModelsPartII 8.1 | yes, open head | yes | |
| 5.3 | LatticeSystemsWithRealScalingAndPlaces 4.3, 11.3 | yes, open head | yes | |
| 5.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes, open head | yes | |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.4, 5.3 | yes, open head | yes | |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes, open head | yes | |
| 6.2 | EntropyProfilesAndGaussianModels 8.2, 9.1, 9.2 | yes, open head | yes | |
| 6.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes, open head | yes | |
| 6.3 | EntropyProfilesAndGaussianModels 8.2, 8.4, 9.1, 9.2 | yes, open head | yes | |
| 6.3 | EntropyProfilesAndGaussianModelsPartII 8.1 | yes, open head | yes | |
| 6.3 | RealisationOfMatrixRankFunctionalsPartII 1.1 | yes, board design | yes | |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 4.3, 4.4 | yes, open head | yes | |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes, open head | yes | |

**Duplication and ownership.** Searched main, the open heads and the board for saturated realisations, asymptotic steps, rd-nonexpanding extension, the prime defect bound, rank lattices of pure subspaces and local data: no other owner. The three suppliers that come nearest hand these objects to this roadmap by name (EntropyProfilesAndGaussianModelsPartII and LatticeSystemsWithRealScalingAndPlaces in their Scope sections, RealisationOfMatrixRankFunctionalsPartII in its Downstream consumers). 1.3 is not a second copy of LatticeSystemsWithRealScalingAndPlaces 11.2: that section is in one coordinate, through a realisation of a lattice of total rank 1, and 1.3 is in ι coordinates for families given directly; the README says so. The five statements the design planned for suppliers are each a section of this roadmap with the sentence saying where it belongs (1.1, 1.2, 1.3, 2.4, 6.2), as the rule asks while those suppliers are open; `additions.json` records them so. The pinned Mathlib and Tau Ceti have none of the objects (closed systems, row allocations, column functionals); `ContinuousRankLatticesAndFiltrationsPartII` 8.2 (maps of lattices) does not state the extension lemma. No fully qualified name of the Lean file is one of another roadmap's.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrationsPartII; nothing shared (asymptotic steps appear in the route of EntropyProfilesAndGaussianModelsPartII 7.2 without a statement; owner of the statements: this roadmap).

**Supplier order.** Output of the dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`. No UPWARD or CYCLE line; all seven suppliers are earlier in the merge order, and none is on the list of roadmaps never to be cited.

**Completeness and organisation.** Every section has its hypotheses, a needs line and a source line; every layer has Examples and Dependencies; every Check I evaluated is true and separates the object from a wrong variant (the rows above). The layers are the roadmap's own: they are ordered by their needs lines (2 on 1; 3 on 1; 4 on 3; 5 on 2–4; 6 on 3 and 5) and each mixes files of several folders of the source.

Downstream use: local data of Δ_ℓ at a normal represented model (README 5.1, named by ArithmeticGaussianGeometriesPartII in Downstream consumers), 6 clauses: normal represented model → 4.1 with EntropyProfilesAndGaussianModelsPartII 9.1, 5.1; closed realisation (T, U) → EntropyProfilesAndGaussianModelsPartII 6.4, uniqueness RealisationOfMatrixRankFunctionalsPartII 6.3; action a → RealisationOfMatrixRankFunctionalsPartII 6.4; asymptotic steps → 3.2 with pair from 4.2; saturated realisation r with r((F x)_b) = A_b(x) → 2.2 with (g3) from 4.4; a_g ∘ r = r ∘ φ_g → 5.1(b), in the README only (R01).

Downstream use: the prime defect bound (README 6.3, named by ArakelovDegreesOnArithmeticGaussianGeometries in Downstream consumers), 5 clauses: local data at every prime → 5.1; steps U_j and the chain S_i → EntropyProfilesAndGaussianModelsPartII 9.1, ContinuousRankLatticesAndFiltrations 10.1–10.2; row allocations and E → EntropyProfilesAndGaussianModels 8.2; rel_ℓ and v_i·o_ℓ → LatticeSystemsWithRealScalingAndPlaces 4.1, RealisationOfMatrixRankFunctionals 1.3; the sum over all primes → Mathlib `ENNReal.tsum_eq_iSup_sum`. All five are in the Lean statement.

Downstream use: saturated realisations over a domain A and its fractions K (README 2.1, 2.2, named by FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry), 4 clauses: finite-mass system over K read over A → Conventions, LatticeSystemsWithRealScalingAndPlaces 4.5; (R1)–(R4) → 2.1, in Lean for every A-algebra K; existence and uniqueness → 2.2(a), in Lean for K = A; passage to K → 2.2(c), README only, by its route.

Source independence: 23 sections compared with 1 source (21 cached files of AAC26 read, which carry no prose: statements were set against code), none shared; a line-by-line comparison of `Suggested.lean` with every cached file of the source finds no common declaration name and three common lines, all inside definitions restated from suppliers; largest share AAC26, 41 of 41 locators; contents compared with the folders of AAC26 (FH, LSD, CG, SRI, CLM): independent, no layer follows a folder.

Research link: the layers are the local theory at a prime of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups): its closed submodule systems, local systems of power-invariant Gaussian models and the prime defect bound of SRI/MatrixLeENNReal.lean; rests on the README's source lines and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (commit 91ea0fd, read in the cache) carrying all four headlines. Field: mathematics (modular lattices, submodule systems). Source authors differ from the package author.

## Not verifiable

- The proofs inside the source's files were not replayed; I read statements and their hypotheses. The manifest says the files contain no `sorry` and no axiom; I did not check that claim.
- The sections of RealisationOfMatrixRankFunctionalsPartII (1.1, 2.2, 3.1, 6.3, 6.4, 7.2) were read in its accepted design, the only text it has; their numbering may still move when that roadmap is packaged.
- The automatic library search covered 23 of the 92 declarations; for the others I relied on my own search of the pinned libraries by object (closed systems, saturation, row allocations, column functionals: none present).

Automatic checks set aside as false positives: the nine Lean names reported as found nowhere in the pinned libraries are this roadmap's own declarations and are declared in `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Scope: these clauses are the roadmap's own widenings, in no file of AAC26 and in no refereed source: uniqueness in 2.2, a general commutative ring A (source: ℤ and ℚ), the join form 1.1(d), normal represented models and bounded-defect functionals (4.1; source: power-invariant models and Δ_ℓ).
- Licence: the sole source is an unrefereed GitHub Lean repository; `sources.toml` records Apache-2.0 and the class author-page. The seven Lean headlines restate its theorems on the roadmap's carriers (6.3 against SRI/MatrixLeENNReal.lean), with no shared declaration name.
- Not tested: of the 24 cited source files I read 21 (those of the sampled locators, and of 1.3, 4.5, 5.1, 6.3). Distance to the library: every supplier is an open roadmap or a board design, none is on main; Tau Ceti has only the CAT(0) geodesic lemma and the label entropy.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8350c19a7ce2ef61e2979f474b64ad9b22566179", "job": "REV-PKG-ArithmeticGaussianGeometries", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
