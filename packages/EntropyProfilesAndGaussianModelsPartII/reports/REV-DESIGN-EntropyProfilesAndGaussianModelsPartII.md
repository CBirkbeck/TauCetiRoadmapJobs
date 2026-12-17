<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37371#issuecomment-7811539832 -->
Review (claude) of 036b145

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. The field is mathematics (probability on partition filtrations, rank functions of modules). Every headline target and central notion (seed, represented and power-invariant models, Gaussian geometries, the representation theorem) is stated only in AAC26, an unrefereed, machine-written Lean repository on GitHub (2026), as its manifest entry and the files themselves show; no refereed source found in the README. Textbook results enter only through suppliers (Lindeberg–Feller, Fano), whose venues I did not verify.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 10 passages compared with 1 source (the definitions of 2.1, 3.1, 5.1, 9.1 and 11.4 and the statements of 3.4, 6.1, 8.3, 8.4 and 11.1), none shared in wording; largest share AAC26, 42 of 42 source lines (92 file locators); contents compared with AAC26's folders: independent. Two cited files could not be read (below).

**Research link:** none found

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The rigidity headline of the Summary is false as written: it drops the pair axiom on J and the normalisation F_i(zero) = const_0.

   A reader who takes the Summary's second bullet (`design/README.md` line 8) as the statement gets a false theorem, and the Summary is where a later roadmap will quote it from. The bullet assumes only that (M, F) represents J and that the integrated column ranks of maps F_i converge to J on admissible systems. Section 8.3 assumes more: the layer's standing hypotheses CA(Q, J) and pair, mass-one systems over ℚ, and F_i(zero) = const_0.

   Two instances show that both omissions matter. (1) Without pair: let Q be the finitely supported filtrations, M the field system ℚ with normalised rank, F ≡ const_0 and J = icr_F, so that (M, F) represents J. Put F_i(zero) = const_0 and F_i(x) = const_(−1/i) for x ≠ zero. By base 9.4, abs(icr_(F_i)(s) − J(s)) ≤ κ/i → 0 for a system with κ columns, since d(const_c, const_c′) = abs(c − c′). The word (x, 0) with x ≠ zero has rank 0 at every F_i (the step of const_(−1/i) at level 0 is 0) and rank 1 at F (the step of const_0 at level 0 is W). (2) With CA and pair but without the normalisation: take any representing (M, F), and F_i = F except F_i(zero) = const_(−1/i). The integrated column ranks converge by the same bound, and the word (zero, 0) has rank 0 against 1. In 8.3 the first instance is excluded by pair (8.1(b): no atoms), the second by F_i(zero) = const_0.

   The smallest change is in the bullet: "Let J satisfy the column axioms and pair for Q, let (M, F) represent J, and let F_i map paths to L² filtrations of mass-one systems over ℚ, with F_i(zero) = const_0 and integrated column ranks converging to J on all admissible systems. Then …". Both instances above then fail a hypothesis. The same sentence in the `summary` field of `design/plan.json` needs the same change if it repeats the bullet.

2. **F02** (P2) The second Check of 5.1 says that independence of two step families forces mass 1; the supplier statement it cites allows W = 0.

   The Check (line 450) reads "Mass 1 is forced as soon as two step families are independent (ContinuousRankLatticesAndFiltrations 13.3(a)), so W ≠ 0." That section says: if two families are independent, then W = 0 or the mass is 1. For W = 0 every rank is 0, every product formula 0 = 0·0 holds, and the mass is 0, not 1. The base states the fact correctly in its 7.1(c). As written the Check also tests nothing about the definition, which already asks for mass 1.

   Smallest change: "Independence of two step families forces W = 0 or mass 1 (ContinuousRankLatticesAndFiltrations 13.3(a)); the definition asks for mass 1, so W ≠ 0 and (prod), where it is assumed (5.5), is not vacuous."

**Summary.** Possibly out of scope: the headline targets are stated only in an unrefereed, machine-written Lean repository (AAC26), not in refereed literature. Changes are needed, though they are small: the body of the design (42 targets in 11 layers) recomputed sound, but the Summary states the rigidity theorem without the hypotheses that make it true, and one Check of 5.1 misquotes its supplier. There are two findings, four small corrections and two format notes.

## C01 — The first Check of 4.3 has a hypothesis that no injection satisfies.

The Check (line 407) takes the binary alphabet N = ℕ with "bin(n, j) = n for j = 0". If bin(n, 0) = n for every n, then bin(·, 0) is onto ℕ, so bin(0, 1) = bin(m, 0) for m = bin(0, 1), and bin : N × ℕ → ℕ is not injective. So the Check holds vacuously and cannot tell F∞ from anything. A version that tests something: fix a finite I and an injection bin with bin(n, 0) = n for n ∈ I only (for instance bin(n, 0) = n on I, and the other pairs sent injectively into the coordinates off I). Then approx_k is the identity on the coordinates of I for k ≥ 1 (4.1, size 2), pull_k x = x for nonnegative filtrations x on I, and F∞(x) = F(x) for those x.

## C02 — Four of the fifteen sampled source lines name a file that holds only the definitions, or another statement; the theorem is in a neighbouring file.

A reader who opens the cited file does not find the statement. What I read in the worker's copy of AAC26:

- 3.2 and 3.3 cite SRI/RepresentsColumnFunctional.lean (lines 285, 304 of the README). That file holds the three structures (seed model, binary model as seed model, representing pair) and no theorem. The lift identity, "(M, F) represents icr_F" and GF for icr_F are in SRI/TendstoFstNormal.lean (AAC26 lines 49, 56 and 84 of that file), which 3.4 already cites.
- 8.4 cites SRI/CoordLeWithZero.lean (line 836). The statement (equal functionals give equal ranks of column spans for rational matrices, with the zero conditions) is in SRI/SubEqApp.lean (AAC26 line 141 of that file); CoordLeWithZero.lean holds the closed-realisation facts of Layer 6 and the relabelling bound, which is the first half of 8.2.
- 10.3 cites CLM/PowerInvariantGaussianModel.lean and CLM/LimValid.lean (line 1050). The first holds definitions, the second the passage of the axioms to the ultralimit (10.2). The Gaussian law for all pairs, prod, add, lift and dist lift of the ultralimit model are in CLM/DoubleModel.lean (AAC26 lines 128–172 of that file).
- 4.2 cites SRI/IsHomogeneousSubalgebraCondition.lean (line 382), which holds the verification of the limit model (4.3(c)). Its two inputs are where the README says (the continuity of conditional entropies in PP/ExistsContContinuous.lean, the input lemma in SRI/IoiIicInterIoi.lean); the combined statement, which SRI/TendstoGtDist.lean uses, is in none of the files I could read; that file imports SRI/SetoidComap.lean, which I could not read.

Please correct these four and reread the other 27 source lines against the files in the same way; the continuity statement behind 2.2 is in PP/ExistsContContinuous.lean, which 2.2 does not cite.

## C03 — The source lines do not say where the design states more than the source proves.

The Conventions give the design's generality, but a reader cannot tell which statements are the source's and which are the design's extensions, and so which routes are machine-checked. In the files I read: the Gaussian geometries of GM/GaussianGeometry.lean are over a field K (5.1–5.5 are over a commutative ring R); dyadic approximation and the limit seed model are for the mixed alphabet only (4.1–4.3 are for every N with an injection bin); 6.4, 7.2 and all of Layer 8 assume the full axioms GF(Q, J, Δ) in the source (the design assumes CA and pair, with scale and unit in 7.2). I recomputed the routes at the wider generality and found them sound (the adversarial table gives the hypotheses each step uses). A clause at each source line would do, as the suppliers write it: "the source states this over a field", "for the mixed alphabet", "under GF; the route uses only …".

One sentence should change with it: 4.1(d) is worded "on the mixed alphabet, bin … is injective, and each letter c < s(n) is taken by between ⌊2^k/s(n)⌋ and ⌈2^k/s(n)⌉ values", while 4.3(c) uses the count for every N. The count holds for every alphabet; only the injectivity of that particular bin is about the mixed alphabet.

## C04 — Several sentences give ownership to, or report the use by, roadmaps that exist nowhere yet.

"Not in this roadmap" (lines 1210–1214) says that the existence of a binary model "belongs to GaussianModelsFromPlanarPricesPartII", and similarly for ArithmeticGaussianGeometries, ArakelovDegreesOnArithmeticGaussianGeometries, PrimePowerFiltrationSystems and RealisationOfMatrixRankFunctionalsPartII; "Downstream consumers" (lines 1181–1189) says in the present tense which sections these roadmaps use. None of them is on main, an open roadmap, or a package on the board with a readable text, so a reader who looks for the owner finds nothing. The base roadmap words the same facts as "planned" ("is planned to use", "are planned for later roadmaps of the family"). Please do the same here, and say for the binary model what stays unowned until that roadmap exists: the existence chain of the Summary starts from a binary seed model that no existing roadmap constructs.

## N01 — Process words and a concordance to a text readers cannot open.

"Filed numbering" and "filed §§1(b), 3, 4, 5, 8(a) and 8(c)" (the table after the Conventions, the opening of Layer 6, Scope and ownership) refer to a numbering of a statement that is not published with the roadmap, and "That roadmap has no design" describes the state of the planning, not mathematics. Suggested: describe the left column as the base does ("the numbering cited by the planned consumers"), and say of Layer 6 only that it belongs with a planned second part of RealisationOfMatrixRankFunctionals.

## N02 — A negative control for 8.3 would pin the role of pair.

The first instance of R01 would make a good Check of 8.3: with F ≡ const_0 (so J fails pair) and F_i(x) = const_(−1/i), the integrated column ranks converge and the rank of the word (x, 0) does not.

## Questions for the author

- 7.2, step 3: is the asymptotic step S_β(x) the least closed upper bound, over ξ > 0, of the subspaces o ∩ scale_(ξβ)(U(D_ξ x)), and is that family increasing in ξ (so that LatticeSystemsWithRealScalingAndPlaces 5.1(b) applies with the upper bound o)? The outline does not say, and steps 4 and 5 use S_β(x). I did not check the source's construction (SRI/SubUZero.lean) against a statement, since the README gives none.
- 9.4: what does "an analytic lemma" state? From SRI/CardBound2.lean it appears to be that the rank lost in the graded system is at most a sum, over the chain, of card(κ) times the mass that the rank measure of F_m(F(π_K)) gives to intervals of length 2ξ/ϱ, which tends to 0 as ϱ → ∞ because that measure has no atom. If so, one sentence saying it would name the input.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, rigidity bullet | F ≡ const_0, F_i = const_(−1/i) off zero; F_i(zero) = const_(−1/i) | icr differ by ≤ κ/i → 0; rank of (x, 0): 0 against 1; rank of (zero, 0): 0 against 1 | false as written | R01 |
| 1.2, 1.3 weighted CLT (headline) | Rademacher, w = (1/√2, 1/√2); Lindeberg sum; S = [[1,1],[1,1]] | μ_w = (δ_(−√2) + 2δ_0 + δ_(√2))/4, variance 1; Σ w_c² ∫_(‖ξ‖>ε/w_c) ‖ξ‖² ≤ ∫_(‖ξ‖>ε/max w) ‖ξ‖² → 0; p = q = 1, r = 0 | holds; pinned theorem is for sequences along `atTop`, as used | none |
| 2.2 (input of 4.2) | I = {0}, J = {0,1}, A′ of the Check | joint law (0,0) 1/2, (1,1) 1/4, (1,0) 1/4; H(L,L′) = 1.0397, H(L′) = 0.5623; H(L∣L′) = 0.4774, H(L′∣L) = 0.3466 ≤ h(1/4) = 0.5623 | holds | none |
| 3.3 GF for icr_F | pair at x = x′; move at v = (0); context with z = F x′ | max(ϑ, 0) = ϑ + G(0, ϑ); rank 0 = 0; base 9.5 equality adds card(ρ)·m(F x′) = 0 | holds | locator, C02 |
| 3.4 (used by 9.2, 10.2) | v = (1 1); v with a zero row; trivial filter | E = h(λ), 0 at λ = 0, log 2 at 1/2; no allocation, hypothesis fails for every i; needs NeBot, as stated | holds | none |
| 4.1 dyadic approximation | s = 3, k = 2, k′ = 3; s = 2; k = 0 | letters 0,0,1,2 and 0,0,0,1,1,1,2,2; only d_3 = 3 differs from its parent, 1/8 ≤ 3/4; counts 3,3,2 between ⌊8/3⌋ and ⌈8/3⌉; leading digit; all letters 0, pull_0 x = zero | holds | C03 (wording of (d)) |
| 4.2 seed values under approximation | x = F(Y), x′ = F(Y′), Y ≤ Y′, T = 1; dilation by ξ; T = 0 | d = (H(Y) − H(Y′))^(1/2) = e_I, equality in d ≤ T·ε; both sides scale by ξ; x = zero gives x∘A = zero = x∘A′ | input lemma consistent; route outlined | locator, C02 |
| 4.3 limit seed model (headline) | Check 1 | bin(n, 0) = n for all n contradicts injectivity (bin(0,1) = bin(m,0)) | statement holds; Check vacuous | C01 |
| 5.1 Check 2 | W = 0 | ranks 0, product formula 0 = 0·0, mass 0 | Check sentence false | R02 |
| 5.3 norms, pairings, opposite pair | I = {(0,0)}; disjoint supports; (d) for x on I | log 2 + log 2 − 2 log 2 = 0; ‖x + x′‖² = ‖x‖² + ‖x′‖² forces pairing 0; ⟨x, F(π_I)⟩_I + ⟨x, N_I(⊤)⟩_I = 0 by base 5.3(c) | holds | none |
| 6.1 flowing families | A = {a₀}, σ = id; constant family V in a lattice word; (L3) for tA + B and s⁻¹A | rel(o, o) = 0 ≠ s; e(V, …, V) = V^ι; tA + B = [t 1](A ⊕ B), s⁻¹A = tA ∩ s⁻¹A are values of lattice words | holds | none |
| 6.2 lattice system of a functional | a₀ = (o, 0), σ_s; (f5); (f6); κ empty | G(σ_s a₀) = O_(−s), rel(O_(−s), O_0) = s; rel(U(x), O_(−φ)) = r_(−φ)((1), (x)) → 0 by (r8); log index −card(ρ)·φ | holds; (f2) as outlined | none |
| 6.3 closed-system realisation | T = ℝ, v = (1), φ = 0; (3) through (C3); (5) | both sides max(0, x): 0 at x = −1, 2 at x = 2; trunc_φ(scale_(−ϑ)U(x)) = e(G(sh_ϑ x, φ)); rel(v[U∘l], scale_φ(o)^ρ) = (r_φ − card(ρ)φ) + card(ρ)φ | holds | none |
| 6.4 (input of 7.2) | (r1), (r2), (r3), (r6) at p = 0 and general p, (r8) | 0; f(s_φ) + card(ρ)φ′; raise; triangular on [[1, v, 0], [0, pv, 1]] after a row operation gives f([pv 1]) + card(ρ′)φ ≤ f(s_φ) + card(ρ)φ; 0 ≤ r ≤ G(‖x‖, −φ − β) → 0 | holds from CA(Q, f), f ≤ J, pair | C03 |
| 7.2 representation (headline) | Q = {zero}, J = icr with const_0 | pair: max(ϑ, 0) = ϑ + G(0, ϑ); field system ℚ represents J; source uses CA, pair (purity), scale (step 5), unit (scalar law) only | holds; steps 3, 5 outlined | question |
| 8.3 rigidity | constant filter; word (x, a) ∩ (x′, b); instances of R01 | trivial; quadrant mass; excluded by pair and by F_i(zero) = const_0 | holds in the section | N02 |
| 8.4 equal functionals | x′ = x; x′_a = g·x_a, v = (1) | tautology; P(‖x_a‖Z ≥ b) on both sides | holds | locator, C02 |
| 8.5 action on a step-generated system | g = 1; equal values stay equal | identity; rank(w ∩ w′) = rank w = rank w′ by the rank formula and 8.4 | holds | none |
| 9.1, 9.2 lift limit | x = zero; identity systems; I ⊆ I′; move | L^I_ϱ zero = D_ϱ F(π_I), value max(ϑ, 0); Σ β_j for every ϱ; L^(I′)_ϱ x = L^I_ϱ x + L^(I′∖I)_ϱ zero, removed by context; g·L^I_ϱ x = L^I_ϱ(g·x) | holds | none |
| 9.3 (input of 9.5) | add: x′ = zero; general | ⟨F(x+x′), F x⟩ ≥ (2‖x‖² + ‖x′‖² − ‖x′‖²)/2 = ‖x‖²; criterion: ‖w‖² = ‖x‖² + ‖x′‖² ≤ sum of pairings | holds | none |
| 9.5 seed → represented (headline) | pair on common chains | ϑ + G(d_I(x, x′), ϑ), d_I invariant under lifts | holds, given 9.4 (outlined) | question |
| 10.3 ultralimit models | x′ = x; x′ = zero; distance | (p − q)² + r² = 0; ν = law of (‖x‖Z, 0); p² + q² + r² − 2pq = ‖x‖² + ‖x′‖² − 2⟨F_P x, F_P x′⟩ | holds | locator, C02 |
| 11.1 simultaneous transport | one block; common target; h·π^(A_p) | h = g_p; impossible by injectivity; h⁻¹ω, h⁻¹ω′ agree off A_p iff ω, ω′ agree off B_p | holds | none |
| 11.2–11.4 Følner weights (headline) | D_2 = {1,2,4}; {1} constant; (a/b)·D | 1/3 = 1/(v_2(4)+1); weights 1/3 + 2/6 + 4/12 = 1; ratio 2; (a/b)D ∆ D = (1/b)(aD ∆ bD) ⊆ (1/b)((aD ∆ D) ∪ (D ∆ bD)) | holds; `IsFoelner` at the pin has the four fields used | none |
| 11.3 matching | weights; unmatched mass | (#D·d·q_j)^(−1/2) on both sides; k″ = k′q_j + k < dq_j; Σ over unmatched d of d·q_j/(#D·d·q_j) = proportion ≤ δ | holds | none |
| 11.5 geometry over ℚ (headline) | zero labels; chain law | pow_c(zero family) = zero, ‖pow_c x‖ = ‖Σ x_j‖; p² = ‖x‖², pq = ⟨x, x′⟩_I from 8.1(b), (d) | holds | none |

## Supplier citations

"base" is EntropyProfilesAndGaussianModels, read as the design accepted on the board; it is not on main and not an open roadmap. LatticeSystemsWithRealScalingAndPlaces was read as its package on the board; the three other roadmaps of the family at their open heads; the last three on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | base 4.7 | yes | yes |  |
| 1.2 | MathematicalStatisticsAsymptotic 1.2 | yes | yes | `TauCeti.tendstoInDistribution_sum_of_lindeberg`, singular S allowed |
| 1.3 | base 10.1 | yes | yes |  |
| 2.1 | base 3.1–3.3 | yes | yes |  |
| 2.1 | ProbabilisticAndMetricNumberTheory 5.1a | yes | yes | chain rule of §5.1a |
| 2.2 | EntropyAndSourceCoding 1.3 | yes | yes | H(X∣Y) ≤ h(Pₑ) + Pₑ log(∣A∣ − 1) |
| 3.1 | base 4.1, 7.1, 8.1, 8.4, 9.1, 10.1 | yes | yes |  |
| 3.1 | ContinuousRankLatticesAndFiltrations 10.1, 13.3 | yes | yes |  |
| 3.1 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes |  |
| 3.2 | base 4.2, 5.3, 10.3 | yes | yes |  |
| 3.2 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes | 4.1(b), 4.2(a), 4.2(f) as used |
| 3.3 | base 8.3–8.5, 9.5, 9.6, 10.3 | yes | yes | 9.5 equality case; 9.6 unit over ℚ |
| 3.4 | base 8.2 | yes | yes |  |
| 4.1 | base 1.1, 1.2, 4.1 | yes | yes |  |
| 4.2 | base 5.3, 10.3 | yes | yes |  |
| 4.2 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes | yes |  |
| 4.3 | base 5.3, 8.7, 9.3, 10.1 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrations 4.1, 5.2, 6.2, 13.3 | yes | yes |  |
| 4.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 4.3 | RealisationOfMatrixRankFunctionals 3.3 | yes | yes |  |
| 5.1 | base 4.6, 10.1, 10.2 | yes | yes |  |
| 5.1 | ContinuousRankLatticesAndFiltrations 10.1, 12.1 | yes | yes | 13.3(a) is misquoted in the Check: R02 |
| 5.1 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 5.2 | base 4.4 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrations 9.3, 9.4, 12.1 | yes | yes |  |
| 5.2 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes | 8.2(c), (d) |
| 5.3 | base 4.5, 5.3, 5.5, 8.5, 10.3 | yes | yes |  |
| 5.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 9.1, 9.2 | yes | yes | 9.2(b), (d): E is the zero set of the two pairings, stable under ∗ |
| 5.4 | base 2.3, 3.3, 4.5, 4.7, 5.3 | yes | yes |  |
| 5.5 | base 2.4, 7.1, 7.3 | yes | yes |  |
| 5.5 | ContinuousRankLatticesAndFiltrations 5.1, 5.2, 6.4, 9.4, 13.3 | yes | yes | 6.4(b) is the replacement step of the route |
| 6.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.1 | LatticeSystemsWithRealScalingAndPlaces 3.1, 3.3 | yes | yes |  |
| 6.1 | RealisationOfMatrixRankFunctionals 2.1, 3.3, 3.4 | yes | yes |  |
| 6.2 | RealisationOfMatrixRankFunctionals 2.3, 9.1, 9.4, 9.5 | yes | yes | 9.4: complete strict measured system, never of finite mass |
| 6.2 | LatticeSystemsWithRealScalingAndPlaces 3.1–3.3 | yes | yes |  |
| 6.3 | LatticeSystemsWithRealScalingAndPlaces 3.2, 4.1, 4.3, 10.1 | yes | yes | 10.1 needs chain and tails, supplied by 6.2; route outlined there |
| 6.3 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 6.3 | RealisationOfMatrixRankFunctionals 9.5 | yes | yes |  |
| 6.4 | base 4.2, 5.3, 5.5, 8.1–8.6 | yes | yes | 8.6 diagonal bound; pair of 8.4 |
| 6.4 | LatticeSystemsWithRealScalingAndPlaces 4.1, 4.3 | yes | yes |  |
| 6.4 | RealisationOfMatrixRankFunctionals 9.1 | yes | yes |  |
| 6.5 | base 8.1, 8.4 | yes | yes |  |
| 6.5 | LatticeSystemsWithRealScalingAndPlaces 3.2, 3.3, 4.1–4.3 | yes | yes |  |
| 6.5 | RealisationOfMatrixRankFunctionals 3.4 | yes | yes |  |
| 6.5 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes |  |
| 7.1 | base 8.5, 9.1 | yes | yes |  |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4, 12.5 | yes | yes |  |
| 7.2 | base 4.2, 8.3–8.5, 9.1, 10.1 | yes | yes |  |
| 7.2 | LatticeSystemsWithRealScalingAndPlaces 4.2, 5.1, 5.3, 9.1–9.3 | yes | yes | 9.3(b): over ℚ under the trivial scalar condition |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.1, 12.5 | yes | yes |  |
| 8.1 | base 5.3, 5.5, 8.4, 9.3, 9.4 | yes | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 8.1 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes |  |
| 8.2 | base 8.7 | yes | yes |  |
| 8.3 | base 9.7 | yes | yes | 9.7: integer matrices, labels (a, level) or W; no atoms |
| 8.3 | RealisationOfMatrixRankFunctionals 1.3, 3.2 | yes | yes | 3.2 needs labels by ∗ and, over ℚ, integer matrices suffice (its Check) |
| 8.4 | base 9.7 | yes | yes |  |
| 8.5 | RealisationOfMatrixRankFunctionals 2.1, 3.1, 3.3 | yes | yes |  |
| 8.5 | ContinuousRankLatticesAndFiltrations 9.3, 10.1, 12.1, 12.5 | yes | yes |  |
| 8.5 | base 8.3 | yes | yes |  |
| 9.1 | base 8.4, 8.5 | yes | yes |  |
| 9.2 | base 4.4, 4.5, 5.3, 8.4–8.6, 9.5 | yes | yes | 9.5 decrease clause needs m(z) = 0 |
| 9.3 | base 4.5, 5.3, 5.5, 7.3, 10.3 | yes | yes |  |
| 9.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 4.2 | yes | yes |  |
| 9.4 | base 7.1, 7.4 | yes | yes |  |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.4, 13.3 | yes | yes |  |
| 9.5 | base 8.5 | yes | yes |  |
| 10.1 | base 4.7, 7.1, 7.3 | yes | yes |  |
| 10.1 | ContinuousRankLatticesAndFiltrationsPartII 8.2 | yes | yes |  |
| 10.2 | base 4.7, 5.5, 8.4–8.6 | yes | yes |  |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes |  |
| 10.3 | base 4.7, 10.2, 10.4 | yes | yes | 10.4 along a nontrivial filter |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 11.1 | base 1.2, 2.1, 2.2, 4.1 | yes | yes |  |
| 11.2 | base 4.7 | yes | yes |  |
| 11.3 | base 4.5–4.7, 5.5, 8.3 | yes | yes |  |
| 11.3 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes |  |
| 11.5 | base 4.6, 5.5, 10.1, 10.2 | yes | yes |  |

## Duplication and ownership

- By object, at the pins: Tau Ceti has the multivariate Lindeberg–Feller theorem and the two uniform-integrability statements that 1.2 combines, and I found no statement of convergence of integrals of quadratic growth for weighted copies; it has finite-label entropy with its chain rule and the Rokhlin distance, and I found no entropy distance with square roots; Mathlib has `IsFoelner`, which 11.2 uses instead of a new definition. Nothing of Layers 3–11 (seed, represented and power-invariant models, Gaussian geometries, closed realisations of column functionals) is in the pinned libraries.
- In the roadmaps on main and at the open heads, a search for the objects (seed models, Gaussian geometries, power invariance of column functionals, flowing families, closed systems realising a functional, multiplicative Følner sequences) finds them only as plans in the sibling roadmaps' lists of consumers. AmenableGroups on main owns Følner sets of groups; I found no statement there of the multiplicative sequences of 11.2.
- Layer 6. RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces both say that the closed-system realisation of shift-preorder functionals is outside them and planned for a second part of the former, which exists nowhere. So this design is the only text that states 6.1–6.5, and it says where they belong. No object has two owners. The point is recorded for the human reviewers.
- No open pull request changes this roadmap, drops an id it cites, or defines an id it cites in a revision only.

Overlap check: read RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ChannelCoding, EntropyAndSourceCoding, InformationTheoreticCryptography; nothing shared (Fano's inequality: EntropyAndSourceCoding 1.3, cited; the closed-system realisation: stated here only, planned elsewhere by name).

## Supplier order

Output of the dependency check:

    candidate: EntropyProfilesAndGaussianModelsPartII is not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartII (the intake inserts it when its design is accepted)
    depcheck: 41 roadmaps, 145 edges, 0 problem(s)

No UPWARD or CYCLE line. All 79 supplier citations of the `*Needs:*` lines resolve (table above). The base, EntropyProfilesAndGaussianModels, is an accepted design on the board and is itself not yet in the merge order; this is recorded for the human reviewers and is not a finding at the design stage. The design states no gap: the one planned statement for suppliers is Layer 6 of this roadmap.

## Completeness, headline theorems, Lean

- Every target has its hypotheses, a route, a needs line and a source line; every layer has Examples and Dependencies. The organisation is the roadmap's own: the layers run central limit theorem, entropy distance, seed models, alphabets, geometries, closed realisations, representation, consequences, lift limit, ultralimits, power invariance, and the dependency lines force 6 → 7 → 8 → 9 → 10 → 11 and 2, 3 → 4; Layers 1 and 5 are placed freely.
- Checks: 66 read. One is false as worded (R02), one is vacuous (C01); the others were recomputed where they carry a value and are true.
- Headline theorems of the Summary: representation (7.2), rigidity (8.3–8.5), the weighted central limit theorem (1.2), the existence chain (4.3, 9.5, 11.4, 11.5). Three agree with their sections; the rigidity bullet does not (R01).
- A design has no `Suggested.lean`: the padding probe and the Lean form do not apply at this stage, and this lane does not elaborate.
- Downstream use is recorded under "Verified sound".

## Copyright, licences and scope

The only source with locators is AAC26, a Lean development without prose: its files carry no docstrings, so the comparison is of statements against code. The design's proposed names are in prose and none is an identifier of the source. The definitions of 3.1, 5.1, 9.1 and 11.4 list the same clauses as the source's structures, in the same order; a definition with these axioms can hardly be listed otherwise, and the wording is the design's. The source has no table of contents: its folders hold several hundred machine-named files, and each layer here draws on files of two or three folders (Layer 6 on TFR and SRI, Layer 9 on SRI and CLM, Layer 11 on CLM and SRI), so no run of layers follows a folder.

Source independence: 10 passages compared with 1 source (the definitions of 2.1, 3.1, 5.1, 9.1 and 11.4 and the statements of 3.4, 6.1, 8.3, 8.4 and 11.1), none shared in wording; largest share AAC26, 42 of 42 source lines (92 file locators); contents compared with AAC26's folders: independent. Two cited files could not be read (below).

Research link: none found

The README rests on AAC26 alone (L. Alpöge, readable edition A. V. Sutherland, 2026), a machine-written Lean development; neither the README nor the files I read name a published result that the headline targets are stated in or used by. Layer 1 uses the Lindeberg–Feller theorem and Layer 2 Fano's inequality through suppliers.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. The field is mathematics (probability on partition filtrations, rank functions of modules). Every headline target and central notion (seed, represented and power-invariant models, Gaussian geometries, the representation theorem) is stated only in AAC26, an unrefereed, machine-written Lean repository on GitHub (2026), as its manifest entry and the files themselves show; no refereed source found in the README. Textbook results enter only through suppliers (Lindeberg–Feller, Fano), whose venues I did not verify.

## Verified sound

- Mathematics: all 42 targets read and recomputed; the table above gives the values for the 15 sampled targets, the headlines and their inputs. The design's widenings of the source's hypotheses hold: Layer 8 uses diag, move and pair only (8.1(e) gets F(D_ξ x) = ξ·F x without scale); 6.4 gets (r1)–(r8) from CA(Q, f), f ≤ J and pair; Layer 5 divides nowhere.
- Sources: 15 sampled targets checked against 30 files of AAC26 (for each target the file that holds the statement; the auxiliary files named at 4.1, 6.1, 6.2 and 9.2 were not all opened). Statements agree with the source for 3.3, 3.4, 4.1, 5.3, 6.1, 6.2, 6.3, 8.3, 8.4, 8.5, 9.1, 9.2, 9.5, 10.3 and 11.1 (4.2: its two inputs); four source lines name the wrong file (C02).
- Library at the pins (each opened): `TauCeti.tendstoInDistribution_sum_of_lindeberg` (TauCeti/Probability/CentralLimitTheorem/Multivariate.lean), `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral` and `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` (TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean), `TauCeti.labelEntropy`, `TauCeti.condLabelEntropy`, `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.labelEntropy_pair_eq_add_iff_indepFun` (TauCeti/InformationTheory/LabelEntropy.lean); Mathlib `IsFoelner` (four fields: measurability, nonzero and finite measure, the symmetric-difference ratio), `Units.posSubgroup`, `ProbabilityTheory.multivariateGaussian`, `Real.binEntropy_continuous`, `Real.continuous_negMulLog`, `IsCompact.ultrafilter_le_nhds`, `Ultrafilter.of`, `Filter.hyperfilter`, `Nat.cofinite_eq_atTop`, `Nat.pair_eq_pair`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `MeasureTheory.tendsto_integral_of_dominated_convergence`. All exist.
- Cross-roadmap citations: 79 resolved, each section opened (table above); MathematicalStatisticsAsymptotic 1.2, EntropyAndSourceCoding 1.3, ProbabilisticAndMetricNumberTheory §5.1a and ClassicalErgodicTheory 4.1 on main.
- Downstream use: the representation theorem 7.2 (Summary; the base's remark in its 8.4), 9 clauses: Q with the closure conditions → base 8.5; column functional with CA → base 8.3; pair, scale, unit → base 8.4; mass-one system over ℚ → ContinuousRankLatticesAndFiltrations 10.1; represents → 3.1 with base 9.1; generated by its steps up to closure → Conventions, 7.1, ContinuousRankLatticesAndFiltrations 12.5; closed realisation → 6.4; trivial scalar condition → 6.5(c); reduction over ℚ → LatticeSystemsWithRealScalingAndPlaces 9.1–9.3.
- Downstream use: the existence chain ending in a Gaussian geometry over ℚ (Summary; "Downstream consumers"), 5 clauses: binary seed model → 3.1 (a hypothesis; its existence has no provider in any existing roadmap, C04); seed model on a countable alphabet → 4.3; represented model → 9.5; power-invariant model → 11.4; Gaussian geometry over ℚ → 11.5 with 5.1.
- Downstream use: the definition of a Gaussian geometry over R (5.1; "Downstream consumers"), 10 clauses: finite-mass system of mass 1 → ContinuousRankLatticesAndFiltrations 10.1; F on paths → base 4.1; action by rank-preserving morphisms → ContinuousRankLatticesAndFiltrations 12.1; equivariance → base 2.1, 4.2; chain → base 10.1; normal → base 10.2; scale → base 4.2 and ContinuousRankLatticesAndFiltrationsPartII 4.1; add → base 4.2 and ContinuousRankLatticesAndFiltrationsPartII 4.2, 7.2; lift, dist lift → base 4.2; power → base 4.6 and RealisationOfMatrixRankFunctionals 1.3.

## Not verifiable

- AAC26, SRI/SetoidComap.lean and CLM/MemInjInjectiveUnpairData.lean, the two files the author flagged: the sources service again returned "an unrecognised file, not a document" for both at the pinned commit. So the source lines of 2.2 (second file) and of 11.1 and 11.3 (first file) were checked only against the other files they name; for 11.1 the statement is in CLM/MoveMulCarry.lean.
- The planned consumers (ArithmeticGaussianGeometries and the others of "Downstream consumers") have no readable text, so the sections they are said to use could not be compared with them.
- Elaboration: not available in this lane, and the design has no Lean file.

## Source issues

- none

## For the human reviewers

- Scope: every headline target rests on AAC26 only, a machine-written, unrefereed Lean repository (`sources.toml`, version note); no refereed source states seed models, Gaussian geometries or the representation theorem.
- Licence: AAC26 is recorded as Apache-2.0 from its NOTICE file, which I did not open; the design reuses no code, and four definitions list the source structures' clauses in the same order.
- Not tested: two of the 63 cited files of AAC26 could not be read by the sources service; parts 1 and 2 were not checked against them.
- Supply: the base EntropyProfilesAndGaussianModels is an accepted board design, not on main, not an open roadmap and not in the merge order; this design cannot be ported before it.
- Ownership: Layer 6 states what RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces announce for a planned RealisationOfMatrixRankFunctionalsPartII; that roadmap, when designed, would have to cite Layer 6 here.
- The existence chain starts from a binary seed model; no existing roadmap constructs one (planned: GaussianModelsFromPlanarPricesPartII).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "036b1454a0375f7fd0b0bd027474cc5aca978e0e", "job": "REV-DESIGN-EntropyProfilesAndGaussianModelsPartII", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
