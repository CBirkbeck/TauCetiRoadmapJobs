<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38079#issuecomment-7864276605 -->
Review (claude) of fccfceb

Verdict: needs_changes

**Source independence:** 15 sections' statements and 8 Lean docstrings compared with 23 files of 1 source, which hold Lean code with no comment or docstring line, none shared; no declaration name of `Suggested.lean` (95) occurs among the declarations of those files; largest share AAC26, 40 of 40 locators; contents compared with the folders of AAC26 (FH, LSD, CG, SRI, CLM): independent, no layer follows a folder.

**Research link:** the layers are the local theory at a prime of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups): its closed submodule systems, local systems of power-invariant Gaussian models and the prime defect bound of SRI/MatrixLeENNReal.lean; rests on the README's source lines and the files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (commit 91ea0fd, read in the cache) carrying all four headlines. Field: mathematics (modular lattices, submodule systems). Source authors differ from the package author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Twelve needs lines write a supplier's sections as a bare list, and 28 of the listed sections are dropped when the lines are read mechanically

   The project schedules work from the needs lines, section by section. A line such as the one of 1.3 (line 114), "LatticeSystemsWithRealScalingAndPlaces 3.2, 4.3, 4.4, 5.3; ContinuousRankLatticesAndFiltrations 1.3", names the supplier once and then lists ids with no sign of their own. This roadmap has sections 4.3, 4.4 and 5.3 itself, and the content repository's tools then drop those three ids from the supplier: 1.3 is scheduled as needing only §3.2 of that roadmap, and its real prerequisites (truncation, the scaling flow, purity) are lost without a trace.

   I measured it by running the content repository's section check on the README and comparing, line by line, the supplier sections it reads with the ones written. Of the 141 supplier sections on the 23 needs lines, 28 are not read, in twelve sections; each coincides with a section number of this roadmap:

   | section (line) | supplier sections written and not read |
   | --- | --- |
   | 1.1 (52) | ContinuousRankLatticesAndFiltrations 1.2, 1.3 |
   | 1.2 (84) | LatticeSystemsWithRealScalingAndPlaces 4.3, and 5.1 as the start of 5.1–5.4 |
   | 1.3 (114) | LatticeSystemsWithRealScalingAndPlaces 4.3, 4.4, 5.3 |
   | 2.2 (202) | RealisationOfMatrixRankFunctionals 2.3, 3.1; LatticeSystemsWithRealScalingAndPlaces 5.3 |
   | 2.4 (241) | LatticeSystemsWithRealScalingAndPlaces 2.4, 3.2; ContinuousRankLatticesAndFiltrations 4.3 |
   | 3.1 (278) | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.4, 4.4 |
   | 3.2 (304) | LatticeSystemsWithRealScalingAndPlaces 2.2, 4.4, 5.1, 5.3 |
   | 3.4 (349) | LatticeSystemsWithRealScalingAndPlaces 4.3, 5.2, 5.3 |
   | 4.2 (450) | LatticeSystemsWithRealScalingAndPlaces 3.4 |
   | 5.2 (594) | LatticeSystemsWithRealScalingAndPlaces 4.1 |
   | 6.1 (651) | LatticeSystemsWithRealScalingAndPlaces 4.4, 5.3 |
   | 6.3 (701) | LatticeSystemsWithRealScalingAndPlaces 4.4 |

   The Dependencies paragraphs, rewritten in the last round with `§` and `§§`, do not make up for it: the check reads the supplier sections from the needs lines only (it lists none for lines 131, 256, 385, 536, 635 and 718). The roadmap-level order is unaffected (each supplier keeps at least one id on every line), which is why the dependency check below is clean.

   The smallest change is to write each supplier list of the 22 needs lines still in this form with the roadmap's full name and a sign, as the Dependencies paragraphs already do: for 1.3, "*Needs:* 1.2; LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.3, 4.4 and 5.3; ContinuousRankLatticesAndFiltrations §1.3; Mathlib …". The needs line of 5.1 (line 572), the one line the last round rewrote, is the test: it cites RealisationOfMatrixRankFunctionalsPartII §§3.1, 6.3, 6.4 and 7.2 and EntropyProfilesAndGaussianModelsPartII §§6.5, 8.1, 8.5 and 9.1, this roadmap has sections 3.1 and 6.3, and all nine supplier sections of that line are read.

**Summary.** The package needs one change before it is accepted: twelve needs lines list a supplier's sections in a form from which the content repository's tools drop 28 supplier sections, so the section-level schedule built from those lines is wrong. All five remarks of the first round are repaired, the mathematics of the fifteen sampled sections and of every repaired passage was recomputed and holds, every supplier citation resolves, and `Suggested.lean` elaborates with `sorry` as its only warning and no padding. There are two small corrections and two format notes, none blocking.

## C01 — No needs line lists the restriction of scalars that Layer 2 and Layer 5 use

The opening of Layer 2 applies 2.1 "verbatim to a finite-mass system M over a commutative A-algebra K read over A", 2.2(c) and 5.1 use it with A = ℤ and K = ℚ, and the Lean structure `IsSaturatedRealisation` is stated in that generality. The Conventions give its provider, LatticeSystemsWithRealScalingAndPlaces 4.5 ("Restriction of scalars", which I read at its open head: a submodule system over R is one over R′, an R′-matrix acting through its image), and the supplier contracts list 4.1–4.5. But the needs lines of 2.1, 2.2 and 5.1 do not list §4.5, so an implementer of 2.1 is not told to wait for it. Add LatticeSystemsWithRealScalingAndPlaces §4.5 to the needs line of 2.1 (2.2 and 5.1 need 2.1).

## C02 — `metadata.toml` has no `core` key

`packages/ArithmeticGaussianGeometries/metadata.toml` is the single line `topic = "math.NT"`. The roadmap builds algebra and number theory (rank lattices of pure subspaces, saturated realisations, a bound over all primes), which the content repository's README counts as core, and all 299 roadmaps on main filed under `math.NT` carry `core = true`. Without the key, workers that choose a roadmap for themselves pass it over. Add `core = true` after the topic. (The neighbouring packages of this family lack the key too; if that is deliberate, say so to the maintainers.)

## N01 — The two Checks of 4.5 hold for every candidate

"The trivial datum" is a tautology and "φ = 0" gives 0 = 0 for any two subspaces of o^ρ, so neither could detect a wrong statement. A Check that could fail would be welcome, for instance the case v = (1), where the identity forces P(‖pow_c(x)‖Z ≥ a) = P(‖Σ_j x_j‖Z ≥ a) and so the equality of the two norms.

## N02 — The manifest's count of cited files is one too many

The `version_note` of `sources.toml` says one file was fetched and "the other 23 cited files" were read; the README cites 23 files in all (40 locators), so the others are 22.

## Verified sound

**The first round, remark by remark.**

- F01 (the equivariance 5.1(b) absent from the Lean file): repaired. `Suggested.lean` now has `Alphabet.IsLocalData.act_apply_eq_apply_action` (line 1200), concluding `act g ι (r ι S) = r ι (φ g ι S)` for every `φ` with `IsRankPreservingAction` on the finite renamings and `φ_g((F x)_b) = (F(g·x))_b`; README 5.1(b) reads "for every action φ of 𝒢 on M by rank-preserving morphisms with φ_g((F x)_b) = (F(g·x))_b for finitely supported x, such as the action of EntropyProfilesAndGaussianModelsPartII 8.5"; the `Lean:` line, the route, the needs line and the module docstring name it.
- C01 (seven definitions without a companion): repaired. The docstring and the Conventions bullet "Lean" now say "Seven are stated by their suppliers in prose only, have no companion definition to agree with, and are formalised here from that prose". I compared the definition blocks of the file with the six suppliers' companion files at their open heads: 74 coincide character for character (among them `IsSystemHom` with that of ContinuousRankLatticesAndFiltrations and `IsRankPreservingAction` with that of EntropyProfilesAndGaussianModelsPartII), the seven named ones occur in no supplier file, and six are this roadmap's own.
- C02 (6.2 and the field): repaired, "(AAC26, SRI/IntervalIntegralHanti.lean, for systems over a field.) The statement over a commutative ring R is this roadmap's, by the same route"; the source has `[Field K]` (AAC26 SRI/IntervalIntegralHanti.lean line 43, theorem at line 59). The same clause was added at 1.2, 1.3 and 6.1 ("in closed systems over ℤ"), where the source's matrices are integer matrices (AAC26 LSD/SubCarrier.lean lines 33, 109; SRI/Low.lean line 22).
- C03 (CLM/AevalEqRange.lean at 4.2): repaired; the source line of 4.2 lists four files, and that file indeed assumes the two-column identity (AAC26 CLM/AevalEqRange.lean line 17).
- N01 (Dependencies of Layer 1): repaired in all six layers; for each of the 23 sections the supplier sections of the Dependencies paragraph equal those of its needs line (compared by script).

The repaired pattern "a source cited for more than it states" was searched for in the other source lines of the sampled sections: none further.

**Elaboration.** `lake env lean` on `packages/ArithmeticGaussianGeometries/Suggested.lean` from the content repository: exit 0, eight warnings "declaration uses `sorry`" (lines 965, 1017, 1067, 1118, 1170, 1200, 1232, 1268), nothing else. No `set_option`, no `lemma`, no sorried data, no `variable` block (so no binder can be lost; the elaborated types of the 95 declarations were read against the README for the eight theorems), no machine path, no pull-request number.

**Padding.** One-tactic probe on every sorried theorem (a copy with `first | rfl | (simp; done) | infer_instance | (exact?) | sorry`): all eight still use `sorry`. None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems** (Summary): pure subspaces (`IsClosedSystem.exists_orderIso_pureSubspace`); saturated realisations (`existsUnique_isSaturatedRealisation`); local data (`Alphabet.IsColumnRealisation.exists_isAsymptoticStep`, `Alphabet.IsNormalRepresentedModel.apply_twoColumn_eq`, `Alphabet.IsNormalRepresentedModel.existsUnique_isLocalData`, `Alphabet.IsLocalData.act_apply_eq_apply_action`, `Alphabet.IsLocalData.apply_sup_step`); prime defect bound (`Alphabet.IsNormalRepresentedModel.exists_sum_log_mul_rel_le_allocationEntropy`). All are stated; the docstring names none as not statable. The 13 backticked names the README gives as its own are declared. Library names opened at the pins: `uniformly_extend_spec`, `uniformly_extend_unique` (`Mathlib/Topology/UniformSpace/UniformEmbedding.lean`), `Real.negMulLog`, `Real.negMulLog_nonneg`, `Real.continuous_negMulLog` (`Mathlib/Analysis/SpecialFunctions/Log/NegMulLog.lean`), `IsCompact.tendsto_subseq`, `IsCompact.exists_isMaxOn`, `ENNReal.tsum_eq_iSup_sum`, `padicValInt.mul`, `ProbabilityTheory.gaussianReal`, `Antitone.intervalIntegrable`, `intervalIntegral.integral_comp_sub_right`, `MeasureTheory.intervalIntegral_tendsto_integral_Ioi`, `MeasureTheory.integral_tendsto_of_tendsto_of_monotone`, `Matrix.fromCols`, `Matrix.reindex`, `finSumFinEquiv`, `Nat.Primes`, `Matrix.permanent`, `OrderDual`, `algebraMap`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`), `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`): all present in the files the contracts name.

**Adversarial table** (the repaired passages, the fifteen sampled sections, the headlines).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.1(b), new Lean theorem | g = 1; ι empty; S = W^ι; S = 0; S a step | `act_one` and `map_one`: r(S) = r(S); one submodule on each side; φ_g(⊤) = ⊤, r(W^ι) = o^ι, a_g(o^ι) = o^ι; a_g(0) pure of lr 0, so 0 = r(0); both sides A_b(g·x), using `act_apply` and `apply_step` at g·x | holds; hypotheses of 2.3 all in scope (density from the model, action laws on closed subspaces) | none |
| 6.2 over a ring R | v = (1), y = const₀, c = β, g = 1_(a≤β) | icr(β′) = β′, sh = 1; (h1): W ⊆ W for a ≤ β; (h2): 1_(a≤β+δ) = 1_(a≤β+δ); bound g(β − δ) = 1; ∫_c^T (g(a − δ) − g(a)) = ∫_(c−δ)^c g − ∫_(T−δ)^T g ≤ δ·g(c − δ) | holds; only monotonicity of rank used | none |
| 6.1 | n = 0; n = 1 with B = P₀ + scale_ϑ(P₁); ℚ system, P₀ = P₁ = 0, P₂ = o, B = scale_(2ϑ)(o) | 0 ≤ rel(B, L); both sides rel(P₁, trunc_ϑ(P₀ + V₀)); left 0 + ϑ, L = scale_(3ϑ)(o), right ϑ | holds; one-step identity rederived from the modular law and P ∩ scale_φ(o^ρ) = scale_φ(P); the inclusion of A_(k−1) checked term by term | none |
| 1.1(a)–(d) | 𝔽₂², f(0) = ℓ₁; [0, 1] with q ↦ min(2q, 1); ℓ₂ ↦ ℓ₁; R = {(0, 0)} | worst inequality 2 − 1 ≤ 2 − 0, rd(ℓ₁, ℓ₂) = 2 > 1; rd(f 0, f ¼) = ½ > ¼; distances 0 ≤ 2, 2 ≤ 2, 1 ≤ 1 and f(ℓ₁ ⊓ ℓ₂) = 0 ≠ ℓ₁; identity and zero both extend | each hypothesis needed; ⊔ from val f(a ⊔ b) = val(f a ⊔ f b) and strictness; (d) by the dual, axioms (iii), (iv) of the supplier's 1.1 exchanging | none |
| 1.3(a)–(c) | step family up to c (c ≥ 0 and c < 0); Y = 0 in a window; constant family; translate by c | c·card ι both sides in both signs; ind N_a(c) = a·card ι + 0; rel(shift_β o^ι, o^ι) = β·card ι unbounded; step up to c₀ + c gives scale_(−c)(scale_(−c₀) o^ι) | holds; squeeze (y − x)·lr(Y_y) ≤ rel(N_a(y), N_a(x)) ≤ (y − x)·lr(Y_x) rederived | none |
| 2.1 (R1)–(R4), (a)–(e) | lines ↦ [ℓ₀]; mass 2; φ = 0 in (c) | r(ℓ₁ ∩ ℓ₂) = 0 ≠ [ℓ₀]; lr r(W) = 2 > 1 = lr o; 0 ≤ 0; lr sat(t·r S) = rank S − rank(S ∩ ker t) = rank tS | holds | none |
| 2.2(a) | 𝒜 = {a₀}, A = ℤ, M = ℚ; M over 𝔽_ℓ with T scalar at ℓ; second index V_b = 0 | lr sat(v·o^κ) = dim v·ℚ^κ; rank(ℓW) = 0 ≠ 1 = lr sat(ℓ·o) and (R4) would give ℓ·o ⊆ r(0) = 0; lr(0) = 0 ≠ 1 | (g3) needed and sufficient in the cases; the three uses of rank–nullity give lr sat(p(X ∩ ker k)) = lr sat([k; p]X) − lr sat(kX) | none |
| 2.3 | automorphism h of E; trivial group | r(hV) = [hV] = a_h(r V) | holds; route needs mass 1 for the preimage rule, which is assumed | none |
| 2.4(a)–(c), Check | y, y′ = shift_(−½)(1_ℓ₁), (1_ℓ₂), non-exact realisation | m(y) = −¼ + ¼ = 0, m(y ⊔ y′) = ½ ≠ 0 = ind(n(y) + n(y′)); r(K²) = o ⊄ [K² up to −½, ℓ₀ up to 0]; under the hypothesis ind((n y ∩ o) + (n y′ ∩ o)) = m((y ⊔ y′) ⊓ const₀) | holds | none |
| 3.2(a)–(c) | ‖x‖ = 1, β = 0, t = 0, φ = 1; x = zero, β of both signs | G(1, −1) − G(1, 0) = 1.0833 − 0.3989 = 0.6844 > ½; left derivative of G(d, ·) at β is −P(dZ ≥ β), −1 at d = 0, β = 0; o ∩ scale_(ξβ)(o) ⊆ scale_(ηβ)(o) in both signs; A_β(zero) = o or 0 | holds | none |
| 3.3(a), (b) | x = zero; general x | ∫(1_(β≤0) − 1_(β<0)) = 0 = ind o; ∫(P(‖x‖Z ≥ β) − 1_(β<0)) = E(‖x‖Z) = 0; scale_(−β)(A_β(x)) ⊆ U(x) | holds | none |
| 4.1(c), (d), (f) | (1 ℓ^k) with zero labels; v = (1 1); J in (f) | defect k, bound log(1 + ℓ^k)/log ℓ ∈ (k, k + 1]; log 2/log 3 = 0.631; G(d, −ϑ) − G(d, ϑ) = E(dZ + ϑ) = ϑ | holds | none |
| 4.2 (headline) | x = x′; q = 1; general k | max(ϑ, 0) both sides; 2d² = 2d²; 2^q·2(k²∫₀^ξ c_J − 2Bkξ) ≤ 2^q·q·2∫c_f, so ∫₀^ξ c_J − 2Bξ/k ≤ ∫₀^∞ c_f | holds; the last step (equal integrals, c_f ≤ c_J, c_f decreasing, c_J continuous) rederived | none |
| 4.4 | v = (0); v = (1); Δ₂ with v = (2); the system s_δ | 0 = 0; P(‖x‖Z ≥ b) both sides; lr(2·A) = rel(A, o) = 0 against rank P(‖x‖Z ≥ b), the saturation restoring it; integrands card ρ for u ≤ δ on both sides | holds | none |
| 4.5 | trivial datum; φ = 0 | tautology; 0 = 0 | holds (N01) | none |
| 5.2 | Δ_ℓ on (1 ℓ^k), zero labels, shifts (0, k) | U[s] = o + scale_k(scale_(−k) o) = o, ind 0; D_b = W for b ≤ k, B_s = shift_k(o), ind k = J(s); rel = k = J − Δ_ℓ | holds | none |
| 6.3 (headline) | one row v = (q); v = (0); ρ empty; v = [[2, 1], [1, 3]] | left (1 − u)·log abs q, right η(u) + (1 − u)·log abs q + η(1 − u); U = W, w = (1, 0), 0 ≤ 0; 0 = 0; (6/7)·log 6 + 0.820 = 2.356 ≥ log 7 = 1.946 ≥ log 5 = 1.609 | holds; shape (c) and the Gibbs bound log(1 + Σ abs v_ji) recomputed | none |
| 1.2(a) (headline) | E = K², two lines; o ⊕ 0 and (1, ℓ)·o | 1 + 0 = ½ + ½; sum has lr 1, join o² has lr 2: 2 + 0 = 1 + 1 | holds (rows of the first round's table recomputed) | none |
| 5.3 (headline) | comparable steps; x = x′ | r of the larger step both sides; A_b(x) + A_(b′)(x) = A_b(x) | holds | none |

For the sections outside the sample (1.2(b)–(e), 3.1, 3.4, 3.5, 4.3, 5.1(a), (c), (d), 6.2 apart from the row above) I rely on the first round's rows, which carry computed values, and no repair touched their statements.

**Sources: the seeded sample.** The author flagged no locator as unverified. All 23 files the README cites were fetched from the manifest's repository at its commit and read; none contains `sorry` or an axiom. The fifteen sampled sections: 1.1 at AAC26 FH/AppEqRel.lean lines 18, 22, 57 (meet form, no join form, as the README says); 1.3 at SRI/AlgebraMapIff.lean lines 31, 66, 96, 118; 2.1 at SRI/ClosedSubPurePureData.lean lines 22–30, 73–100 (M over ℚ, integer matrices); 2.2 at the same file lines 32–37 and LSD/EvalEvalBound.lean lines 38, 70 (existence only: uniqueness is the roadmap's, as stated); 2.3 at SRI/ClosedSubPurePureData.lean lines 132–136 (mass 1, rank-preserving action, generation); 2.4 at SRI/InfMemTerm.lean lines 108, 121, 127, 136; 3.2 at SRI/NormIdentity.lean lines 70, 85 and SRI/SubmoduleSystemIdentity2.lean lines 36, 52, 57, 63, 68; 3.3 at SRI/SubmoduleSystemIdentity2.lean lines 77, 91; 4.1 at CLM/DetGtFromBlocks.lean lines 26, 190, 198 and SRI/SubUZero.lean line 32; 4.2 at CLM/DetGtFromBlocks.lean lines 221, 248, CLM/InrBoundEqStep.lean line 23, CLM/LimConstAddLe.lean lines 40, 53, 71, CG/DistLePow.lean line 30; 4.4 at CLM/InrBoundEqStep.lean line 31, CLM/AevalEqRange.lean line 128, CLM/LimConstAddLe.lean line 112; 4.5 at SRI/SubmoduleSystemIdentity.lean line 80 (local ranks, the case φ = 1, as stated); 5.2 at SRI/Low.lean line 98; 6.1 at SRI/Low.lean lines 31, 52; 6.3 at SRI/MatrixLeENNReal.lean lines 21–29, SRI/Matrix.lean lines 37, 56, SRI/IntervalIntegralHanti.lean line 59. Each holds the statement cited, with the differences the README declares.

**Supplier citations.** Every one of the 141 supplier sections on the needs lines was resolved now: six suppliers at the heads of their open pull requests, RealisationOfMatrixRankFunctionalsPartII in its accepted design on the board. The table covers the sections whose text the last round changed (the statement and needs line of 5.1, and the Dependencies paragraphs, which restate every needs line).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | EntropyProfilesAndGaussianModelsPartII §8.5 | yes | yes: an action by rank-preserving morphisms with φ_g((F x)_b) = (F(g·x))_b | read this round |
| 5.1 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes: rank-preserving morphisms and actions | read this round |
| 5.1 | EntropyProfilesAndGaussianModelsPartII §§6.5, 8.1, 9.1 | yes | yes | (normal), power invariance and the model read in 5.1, 11.3, 11.4 |
| 5.1 | RealisationOfMatrixRankFunctionalsPartII §§3.1, 6.3, 6.4, 7.2 | yes, board design | yes: 6.4 gives the unique action with Φ_g(U(x)) = U(g·x) | read this round (6.4) |
| 1.1 | ContinuousRankLatticesAndFiltrations §§1.1–1.3 | yes | yes: axioms (i)–(iv), rd, completeness | 1.1 read this round |
| 1.2 | LatticeSystemsWithRealScalingAndPlaces §§4.2, 4.3, 5.1–5.4, 8.1 | yes | yes: 5.4(a)–(c) saturation, its meets and rank–nullity | 4.3, 5.4 read this round |
| 1.2 | ContinuousRankLatticesAndFiltrations §§1.1, 10.1 | yes | yes | |
| 1.3 | LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.3, 4.4, 5.3 | yes | yes: 4.3(b), (c) as used | 4.3 read this round |
| 1.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | |
| 2.1 | LatticeSystemsWithRealScalingAndPlaces §§5.3, 5.4; ContinuousRankLatticesAndFiltrations §§10.1–10.3 | yes | yes | C01 for §4.5 |
| 2.2 | ContinuousRankLatticesAndFiltrations §§9.4, 10.2; RealisationOfMatrixRankFunctionals §§1.3, 2.3, 3.1; LatticeSystemsWithRealScalingAndPlaces §§4.1, 5.3, 5.4 | yes | yes | |
| 2.3 | ContinuousRankLatticesAndFiltrations §§9.3, 12.1; LatticeSystemsWithRealScalingAndPlaces §8.1 | yes | yes | 9.3, 12.1 read this round |
| 2.4 | LatticeSystemsWithRealScalingAndPlaces §§1.5, 2.4, 3.2, 11.1–11.3; ContinuousRankLatticesAndFiltrations §§3.1, 4.3 | yes | yes: 11.1 (and its non-exact Check), 11.2(a), (b), 11.3(a)–(c) | 11.1–11.3 read this round |
| 3.1 | LatticeSystemsWithRealScalingAndPlaces §§1.2, 1.4, 3.2, 3.4, 4.4; EntropyProfilesAndGaussianModels §§5.3, 5.5, 8.1, 8.3, 8.6; EntropyProfilesAndGaussianModelsPartII §6.4 | yes | yes | 6.4 read this round |
| 3.2 | LatticeSystemsWithRealScalingAndPlaces §§2.1, 2.2, 4.4, 5.1, 5.3; EntropyProfilesAndGaussianModels §§5.3, 5.5; ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 3.3 | LatticeSystemsWithRealScalingAndPlaces §§3.2, 8.1; EntropyProfilesAndGaussianModels §4.5; RealisationOfMatrixRankFunctionalsPartII §6.4 | yes | yes | |
| 3.4 | LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.3, 5.2, 5.3; ContinuousRankLatticesAndFiltrations §10.1; EntropyProfilesAndGaussianModels §8.1 | yes | yes | |
| 3.5 | RealisationOfMatrixRankFunctionalsPartII §2.2; RealisationOfMatrixRankFunctionals §2.2; LatticeSystemsWithRealScalingAndPlaces §4.3; EntropyProfilesAndGaussianModelsPartII §6.4 | yes | yes | |
| 4.1 | EntropyProfilesAndGaussianModels §§8.1–8.5; EntropyProfilesAndGaussianModelsPartII §§5.1, 6.4, 9.1, 11.4; RealisationOfMatrixRankFunctionalsPartII §6.3 | yes | yes: 11.4 defines power-invariant models with (normal) for all pairs | 5.1, 11.3, 11.4 read this round |
| 4.2 | EntropyProfilesAndGaussianModels §§4.7, 7.1, 7.3, 8.3, 8.4, 10.2; EntropyProfilesAndGaussianModelsPartII §§8.1, 9.1; ContinuousRankLatticesAndFiltrationsPartII §5.1; LatticeSystemsWithRealScalingAndPlaces §§2.2, 3.4 | yes | yes | |
| 4.3 | LatticeSystemsWithRealScalingAndPlaces §§5.2, 5.4 | yes | yes | |
| 4.4 | EntropyProfilesAndGaussianModels §§9.1, 9.2; EntropyProfilesAndGaussianModelsPartII §§8.1, 9.1; LatticeSystemsWithRealScalingAndPlaces §§5.2, 5.4 | yes | yes | |
| 4.5 | EntropyProfilesAndGaussianModels §4.6; EntropyProfilesAndGaussianModelsPartII §§11.3, 11.4 | yes | yes: 11.3 defines power-invariant functionals | read this round |
| 5.2 | EntropyProfilesAndGaussianModels §§9.1, 9.2; LatticeSystemsWithRealScalingAndPlaces §§3.2, 4.1 | yes | yes | |
| 5.3 | EntropyProfilesAndGaussianModels §9.2; EntropyProfilesAndGaussianModelsPartII §8.1; LatticeSystemsWithRealScalingAndPlaces §§4.3, 11.3; ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces §§4.1, 4.4, 5.3; ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | |
| 6.2 | EntropyProfilesAndGaussianModels §§8.2, 9.1, 9.2; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |
| 6.3 | EntropyProfilesAndGaussianModels §§8.2, 8.4, 9.1, 9.2; EntropyProfilesAndGaussianModelsPartII §8.1; RealisationOfMatrixRankFunctionalsPartII §1.1; LatticeSystemsWithRealScalingAndPlaces §§4.3, 4.4; ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | |

Where the note is empty, the section's heading and subject were checked now against the use, and the comparison of content is the first round's, whose rows this round's readings did not contradict.

**Duplication and ownership.** The pinned Mathlib and Tau Ceti hold none of the objects (searched for real-valued lattices, closed systems, pure subspaces, saturated realisations, row allocations, submodule systems: no file). Among the roadmaps on main and at the open heads, saturated realisations, asymptotic steps, rd-nonexpanding extension and the prime defect bound are stated only here; ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries and its Part II cite them as this roadmap's (§§1.1, 2.1, 4.1, 4.5, 5.1, 5.3, 6.3, all of which exist with those subjects), and EntropyProfilesAndGaussianModelsPartII hands them to this roadmap in its scope section. The equivariance of ArithmeticGaussianGeometriesPartII 5.2 concerns its own evaluation maps and uses 5.1 here; nothing is stated twice. The five statements the design planned for suppliers are sections of this roadmap (1.1, 1.2, 1.3, 2.4, 6.2), each with the sentence saying where it belongs, and `additions.json` records them so; the README holds no gap. No overlap fact was listed for this roadmap (no dropped id, no other pull request changing it, no second copy), and I found none.

Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, ArakelovDegreesOnArithmeticGaussianGeometries, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces; nothing shared.

**Supplier order.** Output of the dependency check: `depcheck: 49 roadmaps, 177 edges, 0 problem(s)`. No UPWARD or CYCLE line; the seven suppliers are earlier in the merge order and none is on the list of roadmaps never to be cited. The section check prints 107 lines, all of the form `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; see R01 for what the lines show and "Not verifiable" for why they are set aside as they stand.

**Completeness and organisation.** Every section has hypotheses, a needs line and a source line; every layer has Examples and Dependencies; the Checks evaluated above are true. The layers are ordered by their needs (2 on 1; 3 on 1; 4 on 3; 5 on 2–4; 6 on 3 and 5) and each draws on several folders of the source. No process residue, HTML anchor or LaTeX delimiter in the README.

Downstream use: local data of Δ_ℓ at a normal represented model (README 5.1; named by ArithmeticGaussianGeometriesPartII, whose contract reads "local data with equivariance and the scalar condition"), 6 clauses: normal represented model → 4.1, EntropyProfilesAndGaussianModelsPartII 9.1 and 5.1; closed realisation (T, U) → EntropyProfilesAndGaussianModelsPartII 6.4; action a → RealisationOfMatrixRankFunctionalsPartII 6.4; asymptotic steps → 3.2 with pair from 4.2; saturated realisation with r((F x)_b) = A_b(x) → 2.2 with (g3) from 4.4; a_g ∘ r = r ∘ φ_g → 5.1(b), now in Lean as `Alphabet.IsLocalData.act_apply_eq_apply_action`. All six are in the Lean file.

Downstream use: the prime defect bound (README 6.3; named by ArakelovDegreesOnArithmeticGaussianGeometries and ArithmeticGaussianGeometriesPartII), 5 clauses: local data at every prime → 5.1; steps and the chain S_i → EntropyProfilesAndGaussianModelsPartII 9.1, ContinuousRankLatticesAndFiltrations 10.1–10.2; row allocations and E → EntropyProfilesAndGaussianModels 8.2; rel_ℓ and v_i·o_ℓ → LatticeSystemsWithRealScalingAndPlaces 4.1, RealisationOfMatrixRankFunctionals 1.3; the sum over all primes → Mathlib `ENNReal.tsum_eq_iSup_sum`. All five are in the Lean statement.

Downstream use: saturated realisations over A and an A-algebra K (README 2.1, 2.2; named by ArakelovDegreesOnArithmeticGaussianGeometries 1.1–1.3 and FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry), 4 clauses: system over K read over A → Conventions, LatticeSystemsWithRealScalingAndPlaces 4.5 (C01); (R1)–(R4) → 2.1, in Lean for every A-algebra K; existence and uniqueness → 2.2(a), in Lean for K = A; passage to fractions → 2.2(c), README only, by its route.

Source independence: 15 sections' statements and 8 Lean docstrings compared with 23 files of 1 source, which hold Lean code with no comment or docstring line, none shared; no declaration name of `Suggested.lean` (95) occurs among the declarations of those files; largest share AAC26, 40 of 40 locators; contents compared with the folders of AAC26 (FH, LSD, CG, SRI, CLM): independent, no layer follows a folder.

Research link: the layers are the local theory at a prime of the Alpöge–Anonymous–Claude Lean development (2026), project 11 (abc, Roth, subspace theorem, class groups): its closed submodule systems, local systems of power-invariant Gaussian models and the prime defect bound of SRI/MatrixLeENNReal.lean; rests on the README's source lines and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26, a GitHub Lean repository (commit 91ea0fd, read in the cache) carrying all four headlines. Field: mathematics (modular lattices, submodule systems). Source authors differ from the package author.

## Not verifiable

- The proofs inside the source's files were not replayed; I read statements and hypotheses, and checked that the 23 files contain no `sorry` and no axiom.
- That the source's closed systems are systems over ℤ rests on the integer matrices in the files read; the file defining them is not among the 23 cited and was not opened.
- RealisationOfMatrixRankFunctionalsPartII was read in its accepted design, the only accepted text it has; its numbering may move when it is packaged.
- The automatic library search covered 32 of the declarations; for the others I searched the pinned libraries by object.

Automatic checks set aside as false positives: the 107 `UNRESOLVED … no roadmap has that name` lines of the section check (the seven suppliers are open pull requests or a board design, earlier in the merge order, and the check resolves names on main only); the ten Lean names and the citation of RealisationOfMatrixRankFunctionalsPartII §6.4 reported as found nowhere (the names are this roadmap's own declarations, and that roadmap is an accepted design on the board).

## Source issues

- none

## For the human reviewers

- Scope: these clauses are the roadmap's own widenings, in no file of AAC26 and in no refereed source: uniqueness in 2.2, a general commutative ring (source: ℤ, ℚ, a field in 6.2), the join form 1.1(d), normal represented models and bounded-defect functionals (4.1).
- Licence: the sole source is an unrefereed GitHub Lean repository; `sources.toml` records Apache-2.0 and the class author-page. The eight Lean headlines restate its theorems on the roadmap's carriers, with no shared declaration name.
- Not tested: distance to the library. Every supplier is an open pull request or a board design, none is on main; Tau Ceti has only the CAT(0) geodesic lemma and the label entropy.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fccfceb32aafcab52d426ec9eeb63704a2155b9e", "job": "REV-PKG-ArithmeticGaussianGeometries~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
