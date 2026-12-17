<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37472#issuecomment-7815730902 -->
Red team round 1 pass b (claude) of 594f85f

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published-mathematics test fails. Field: probability and lattice theory (mathematics). Every headline (Gram formula, box inequality, Gaussian chain law) and every central notion (partition filtrations, column systems, integrated column rank) is carried only by AAC26, a machine-written, unrefereed GitHub repository (2026, Apache-2.0), read at its commit; no refereed source found in the README or the manifest. Classical neighbours (Sheppard's formula, quantile couplings) are cited for Checks only.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 12 passages compared with 1 source (20 files of AAC26); no prose shared, the source has no prose; nine short Lean bodies coincide (C05); largest share AAC26, 86 of 86 locators, of which PP/PartitionPathsAndColumnAxioms.lean 21; contents compared with AAC26's files: independent (ten layers against twenty files in five folders, many to many; the order of Layers 1–5 is forced by the *Needs* lines 1.2 → 2.1 → 3.3 → 4.4 → 5.1).

**Research link:** none found — the README names no published result that states or uses its targets; its only source is the Lean development AAC26 (project "11-abc-roth-subspace-class-groups"), and its consumers are planned roadmaps. Rests on the README.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The limit step of 7.3(a) rests on two facts that none of the sections it cites states

   An implementer of 7.3(a) who follows the route reaches "General filtrations follow by density (6.4(a) there) … with the passage to the limit in ν (4.2–4.3 there)" (route of 7.3, item (a), line 753) and finds nothing to apply. ContinuousRankLatticesAndFiltrations 4.2 defines ν_(x,y) and 4.3 lists its total mass, marginals, symmetry, the mixed quadrants, upper sets and slice measures; neither says anything about a d-convergent sequence. The step needs two facts. First, that y_n → y and z_n → z in d give y_n ∗ z_n → y ∗ z: this is ContinuousRankLatticesAndFiltrationsPartII 4.2(e), d(x ⊞ y, x′ ⊞ y′) ≤ d(x, x′) + d(y, y′), read with ⊞ = ∗ by 7.2(b) there. Second, that the quadrant values val((u_n)_a ⊓ (u′_n)_b) converge to val(u_a ⊓ u′_b) at almost every (a, b) along a subsequence: this is ContinuousRankLatticesAndFiltrations 6.1 (levelwise rd-convergence almost everywhere) with the joint Lipschitz inequality 1.2(c). With these, the product-measure side converges weakly and the identification of the limit is the orthant argument that this roadmap states as 10.4. None of PartII 4.2, base 6.1, base 1.2 or 10.4 is in the *Needs* line of 7.3 (line 757; the "6.1" there is this roadmap's own 6.1). The Conventions list 7.3(a) among the three outlined routes, which is honest about the difficulty but does not supply the inputs. The smallest change: in the last sentences of item (a) replace "(4.2–4.3 there)" by the two citations above and "the identification of the limit as in 10.4 (a later section, used by this route only for its argument; it uses nothing of Layers 7–9)", and add ContinuousRankLatticesAndFiltrations 1.2, 6.1 and ContinuousRankLatticesAndFiltrationsPartII 4.2, 7.2 to the *Needs* line and to the Dependencies paragraph of Layer 7. I checked the repaired chain on the Check of 7.3 (z = z′ = const_c): the approximants of const_c are const_c itself, y_n ∗ const_c = shift_c(y_n) → shift_c(y), and the quadrant values of ν_(shift_c y_n, shift_c y′_n) are those of ν_(y_n, y′_n) translated by (c, c), as (a) predicts.

**Summary.** Possibly out of scope: every target rests on one unrefereed, machine-written Lean repository; no refereed source states the headline theorems or the central notions. One finding (P2): the route of 7.3(a) passes to a limit with inputs that no cited section provides. Five small corrections and three format notes, none blocking. Every statement, Check and route was recomputed (tables below); no false statement was found in the README, in `Suggested.lean` or in the supplier addition.

## C01 — The declaration added to EntropyAndSourceCoding is stated on a different constant from the rest of that file, and makes two sentences of the supplier untrue

The unit `additions/entropy-coarsening-equality.md` reads as part of the supplier: its H is the supplier's `labelEntropy` and it rests on the relabelling of the supplier's 1.1. Its Lean form (`additions/entropy-coarsening-equality.lean`) is stated on `TauCeti.labelEntropy` and adds `import TauCeti.InformationTheory.LabelEntropy`. `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean` on main defines its own `labelEntropy` (same body, `∑ a, Real.negMulLog (μ.real (X ⁻¹' {a}))`) and states 1.1–1.3 on it; its module docstring says the file is stated "against the pinned Mathlib", and its README says under "From Tau Ceti": "Nothing is consumed." After the port the new declaration, named `labelEntropy_comp_le_and_eq_iff` in the supplier's namespace, would be the only one not about that namespace's `labelEntropy`, and both old sentences would be false; old lines of a supplier cannot be edited. The two constants have the same body, so nothing is lost by stating the addition on the supplier's own `labelEntropy` (inside its namespace, no extra import), as its neighbours are; 3.2 here already passes between ProbabilisticAndMetricNumberTheory §5.1a and `TauCeti.labelEntropy` in the same way. I checked the statement itself on both carriers' common body: fair bit and constant g (0 < log 2), X uniform on {0, 1} ⊂ {0, 1, 2} with g merging 1 and 2 (log 2 = log 2, g injective on the positive-mass values), X uniform on three values with two merged (log 3 − (2/3) log 2 ≈ 0.6365 < 1.0986).

## C02 — The added unit describes the relabelling of 1.1 as the case "g injective on all of A", which is not what 1.1 says

In `additions/entropy-coarsening-equality.md` the sentence "Relabelling by an injective map (1.1) is the case where `g` is injective on all of `A`" and the *Needs* parenthesis "relabelling by an injective map" attribute to 1.1 a narrower statement than it makes: the supplier's 1.1 states relabelling for `f` injective on the values of `X` (README of EntropyAndSourceCoding, API of 1.1). A reader would think the new "if" direction adds more than it does. The same wording is in this README's supplier contract (line 1347). Say "Relabelling (1.1) is the case where `g` is injective on the values of `X`; here injectivity is needed only on the values of positive probability."

## C03 — The second and third identities of 7.2 are located in a file that does not contain them

7.2 closes with "(AAC26, GM/Closed.lean.)" (line 741). That file has the rank identity rank(S ∩ U^ι) = rank(S)·rank(U) and the column-span identity (the fourth), but not (S + S′) ∩ U^ι = (S ∩ U^ι) + (S′ ∩ U^ι) nor tS ∩ U^κ = t(S ∩ U^ι); these two are in GM/HSInf.lean (AAC26, GM/HSInf.lean lines 42 and 50 of its text, two theorems stated for S, S′ in one class and U in the other). Add GM/HSInf.lean to the locator of 7.2.

## C04 — `IsGaussianOnChains.pair` carries the closure conditions on Q, which neither its statement nor the route of 10.3 uses

The three conclusions of `Alphabet.IsGaussianOnChains.pair` (the mixed moment, the distance, the two-column test) follow from the chain law at the one pair (x, x′) with 10.2 and 9.3: the marginals of γ_(p,q,r) already give m(F x′) = 0. The hypothesis `hQ : A.IsStablePathPredicate Q` is used only by `apply_zeroPath` (for Q(zero)) and by the dilation clause of `single`. The README states the three items under one hypothesis, so this is a matter of the docstring: either drop `hQ` from `pair`, or say in the README at 10.3 that the pair clause does not use the closure conditions. No instance was sought to separate it.

## C05 — The manifest's sentence that no line of the source is reused does not describe the Lean file

`sources.toml` (version note) says "no identifier or line of it is reused", and the README says no declaration or field name is the source's. The names do differ. The bodies of nine declarations of `Suggested.lean` coincide with the source's up to renaming (AAC26, PP/PartitionPathsAndColumnAxioms.lean lines 37, 39, 41, 53, 67–74, 83, 85, 94, 188, 203–204: the `NeZero` instance, `agreeOn`, `agreeOff`, `zeroExtend`, the seven fields of `IsPartitionFiltration`, `pathDilation`, `pathSum`, `profileQuantile`, `gaussianExcess`, and the set in `IsGaussianOnChains`). Most are forced by the mathematics (a kernel of a restriction, a supremum of a set), and the source is Apache-2.0, so this is for the human reviewers below; the sentence in the manifest should say what is true: "its identifiers are not reused; several short definition bodies coincide where the mathematics leaves one way to write them."

## N01 — 9.5 uses rank(U^ρ) = card(ρ)·rank(U) for m(z^ρ) = card(ρ)·m(z), which is ContinuousRankLatticesAndFiltrations 10.2; its *Needs* line (1067) lists 10.3 but not 10.2.

## N02 — 9.7 names "the three-slope inequality" without a declaration; Mathlib has it as `ConvexOn.slope_mono_adjacent`. The route would be easier to follow with the name.

## N03 — 4.4, Check "N_I(Y) is not nonnegative when Y ⊓ π^I ≠ ⊥, as for Y = ⊤" (line 404) needs I ≠ ∅ for the example: N_∅(⊤) = zero.

## Questions for the author

- 9.7 is an outline whose last step (recovering every column-span rank from the one-sided derivatives by induction on the rows) I could not complete in the time of a review; the derivative formula itself is right on the two instances I computed (table, 9.7). Is the induction written anywhere beyond AAC26, SRI/IntegralCongrAeOfForallEq.lean and SRI/AtTopGe.lean, which I read only at the level of statements?

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes (main) | yes | finite-label entropy; Lean form `TauCeti.labelEntropy` has the same body |
| 3.2 | EntropyAndSourceCoding §1.4 | not on main; it is this package's addition, id 1.4 free, layer ends at 1.3 | yes | C01, C02 |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.3, 7.1, 7.2, 8.1 | yes (open head) | yes | 7.2(b) additivity of m, 8.1(d) equality from equal moments |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3, 3.3 | yes | yes | 1.3(d) directed distributivity; 3.3(b) values of a·z |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2, 7.2 | yes (open head) | yes | 4.2(d) and 7.2(b) ⊞ = ∗ |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 9.4, 10.2, 12.5, 13.3 | yes | yes | 13.3(a) gives mass 0 or 1 |
| 7.2 | ContinuousRankLatticesAndFiltrations 9.2, 10.2 | yes | yes | rank–nullity, strict monotonicity |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3, 4.1–4.3, 5.1, 6.4, 7.1, 7.2 | yes | no, for the limit step of (a) | R01 |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.3, 12.4 | yes | yes | 12.4(b) is the lax morphism gr |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3 | yes (open head) | yes | column span, same body as `colSpan` |
| 9.1 | ContinuousRankLatticesAndFiltrations 3.1, 10.2, 10.3 | yes | yes | |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.1, 3.4, 4.3, 10.2, 10.3, 12.4 | yes | yes | 3.4 first case covers a lax φ_1 |
| 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | monotonicity in U |
| 9.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.2, 7.2 | yes | yes | |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.2, 1.3, 3.3, 5.2, 7.1, 7.2, 8.1 | yes | yes | |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.3 | yes | yes, but 10.2 is used and not listed | N01 |
| 9.5 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | |
| 9.6 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | |
| 9.7 | ContinuousRankLatticesAndFiltrations 1.2, 4.2, 10.2 | yes | yes | |
| 9.7 (Check) | RealisationOfMatrixRankFunctionals 3.2 | yes | yes | labels by ∗ there are the columns labelled W here |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.1, 4.2, 5.1 | yes | yes | |
| 10.2 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | |
| 10.3 | ContinuousRankLatticesAndFiltrations 4.3, 5.1, 10.2 | yes | yes | |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2 | yes | yes | 4.1(b) bilinearity of the pairing |
| 10.3 (Check) | GaussianTailsAndOrthantProbabilities 2.4 | yes (main) | yes | open quadrant there, closed here; equal for positive norms |
| 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | uniqueness by quadrants |
| addition 1.4 | EntropyAndSourceCoding 1.1; ProbabilisticAndMetricNumberTheory §5.1a | yes (main) | yes | C02 |

Dependency check, run on the README at this head: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. The three open suppliers are earlier in the merge order (RealisationOfMatrixRankFunctionals, ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, the last directly before this roadmap); the other three are on main.

## The adversarial pass: README targets

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2 lattice relations | binary, I = {0}, I′ = {1}; tail relation | π_0 ⊔ π_1 = π_∅ = ⊤; π^0 ⊓ π^1 = π^∅ = ⊥; tail ≥ every π^I, no π_I below it | holds | none |
| 1.3(a) | P = ⊤; I = J; P = ⊥ with J = I = {0} | π^J ⊔ π_I = π_(I∖J); (P ⊓ π^J) ⊔ π_J = P; without support π_0 ≠ ⊥ | holds; Check correct | none |
| 1.3(b), (c) | I = I′ = {0}, P = π_0, P′ = ⊤; empty family | π^0 ≠ ⊥ (disjointness needed); ⊥ = ⊤ ⊓ π^∅ = ⊥ | holds | none |
| 2.1 transport | 3-cycle on size 3, Y = {0,1},{2} | g·Y = {1,2},{0}; comap along g = {0,2},{1} | Check correct, left action | none |
| 2.2 | binary {0}, {0,1}; inverse of a renaming | orders 2 and 24; σ(a) = g(ext a)|_I injective on finite Ω_I, so bijective | holds | none |
| 2.3 | f = ω_0, f′ = ω_1; f ≡ 0 against an indicator | swap works; counts #Ω_I, 0 against #Ω_I − 1, 1, no g | holds | none |
| 2.4 | r_σ r_τ; σ on I ∪ ι(I) | ω∘τ⁻¹∘σ⁻¹ = ω∘(στ)⁻¹; domain I ⊔ (ι(I)∖I) and image ι(I) ⊔ (I∖ι(I)) both I ∪ ι(I) | holds | none |
| 3.1 | size 3, trace {0,1},{2}; π^0 on I = {0} | (2/3)log(3/2) + (1/3)log 3; 0 | Checks correct | none |
| 3.2 | ⊥ < π_0 on I = {0}; π_01 < π_0 on {0,1} | log 2 = log 2 (support needed); 2 log 2 > log 2 | holds | none |
| 3.3 | I = I′ = {0}; π^0 on {0} ⊂ {0,1}; (d) through I ∪ S | log 2 ≠ 2 log 2; 0 ≠ log 2; σ(I) ⊆ I ∪ S so (a) applies twice | holds | none |
| 4.1 | the path ⊥, π_1, ⊤ on I = {0} | (i)–(vi) hold; at t = 0: (π_1 ⊔ π_0) ⊓ π^0 = π^0 ≠ π_1 | Check correct | none |
| 4.2, 4.4 | N_0(⊤); L_(−1) zero; L_(−1) F(π_I); sums on disjoint sets at s ≤ 0 < t | ⊥, π^0, ⊤; = N_I(⊤); = zero; x_j(s) ≤ π^(A_j) ≤ π_(A_k) ≤ x_k(t) | holds | N03 |
| 4.3 | intersections; ∅ | relation on J-parts only, x^J_t = P by 1.3(a); (x_t ⊔ ⊤) ⊓ ⊥ = ⊥ | holds | none |
| 4.5 | D_ξ L_ϱ; F(π_0) + F(π_1); ϱ = −1 | x^I_(t/ξ−ϱ) on both sides; = F(π_01); zero = zero + zero | holds | none |
| 4.6, 4.7 | q_j = 1; ι_0 = ι_1 = id; t ≤ 0 in (a); g′ in (d) | pow_c = Σ x_j; T_W x = D_(1/√2) x; "agree on ι(N∖I) and off ι(N)" = "agree off ι(I)"; r g r⁻¹ fixes coordinates off ι(I) | holds | none |
| 5.1, 5.2 | F(π_I), N_I(⊤) on {0}; upper quantile | q = 1, q = −1; sup{t : F(t−) ≤ p} = inf{t : F(t) > p}, the pinned `upperQuantile` | holds | none |
| 5.3 | F(π_I) against N_I(⊤); F(Y), F(Y′) | d² = 4 log 2 = log 2·W₂(δ_1, δ_(−1))²; min(H(Y), H(Y′)) = H(Y′) | holds | none |
| 5.4 | J = {0}, I = {0,1}, x = F(π_J), x′ = N_J(⊤); the mixed region | −log 2 over J, 0 over I, levels π_0 and π_1 incomparable; under a common chain a_x ≤ b_(x′), no h with q_x > 0 > q_(x′) | holds | none |
| 5.5 | disjoint sums; one block q = 2 | tails add, so ∫t² adds; 2·(1/2)·‖x‖² | holds | none |
| 5.6 Gram | chain π_I < π_0 < ⊤ on {0,1}; chain π_I < ⊤; r = 0 | ξ = (0, 1), ξ′ = (−1, −1): log 2 and −log 2 = −∫ t dμ_x; 0 ≠ log 2 when a level is omitted; I = ∅, 0 = 0 | holds | none |
| 6.1 | three lines in K²; ℓ₁, ℓ₁, ℓ₃ | (x∗y)∗z = ℓ₃ on (1, 2], x∗(y∗z) = ℓ₁ on (1, 2]; hypothesis fails (ℓ₃ against 0); comparable case: both ⊤ to 1, ℓ₁ on (1, 2], moment 3/2 | holds | none |
| 6.2 | z = const_c; a = b = 0 | shift_((a+b)c) y on both sides; y = const_0 ∗ (const_0 ∗ y) | holds | none |
| 7.1 | S = T = W | mass = mass² | holds | none |
| 7.2 | ℓ in K²; second and third identities by ranks | 1/2 ≠ 1/4 without independence; both sides (rS + rS′ − r(S∩S′))·rU; both sides rU·r(tS) | holds | C03 |
| 7.3(b), (c) | z = z′ = const_c; expansion of the square | cross term 2(m(y) − m(y′))(m(z) − m(z′)) = 0; d unchanged | holds | R01 for (a) |
| 7.4 | n = 1; sums and meets of graded images at ι = 1 | gr = id; both sides r(T∩T′)(r_j − r_(j+1)) + r_(j+1) | holds as far as computed (outline) | none |
| 8.2 | v = (1 1); v = (2) | negMulLog λ + negMulLog(1 − λ) ≤ log 2, equality at 1/2; log 2 | holds | none |
| 8.3, 8.4 | icr with F ≡ const_0; pair at d = 0; v = (0) | max(0, ϑ) on both sides; ϑ + G(0, ϑ) = max(ϑ, 0); no row allocation | consistent with 9.3 | none |
| 8.6 | ρ = ∅; (1 1) | 0 ≤ f ≤ 0; max(β₁, β₂) ≤ f | holds | none |
| 8.7 | C′ = pC; C′ = X·q column by column; x′ = x | (e_i; v_i), (e_i; 0), (0; e_j); labels and shifts agree; 0 ≤ Σ G(0, 0) = 0 | holds | none |
| 9.2, 9.3 | v = (0); const_0 pair; lax φ | integrand −1 on (−∞, 0); max(0, ϑ); v_i·φ(U_i) ⊆ φ(v_i·U_i) | holds | none |
| 9.4 convexity | the level a = λ(u + β_i) | (b − a)/(1 − λ) − β′_i = u | holds | none |
| 9.5 | z = const_c; equality route | card(ρ)·c on both sides; z_b^ρ ∩ D_c ⊆ E_(b+c) and left limits | holds | N01 |
| 9.6 | ℤ/2 over ℤ, columns (1 1) and (1 2) | 1 against 0 | Check correct | none |
| 9.7 | v = (1) labelled const_0; v = (1 1) with one identity column | derivative 1 = 1 + 0 − 0; 1 − rank(y_β) = 1 + 0 − rank(y_β) | formula holds on both | question above |
| 10.1–10.3 | x = x′; p = q = r = 0; dilation | diagonal law; δ_0 and const_0; d² = ξ²‖x‖²(1 + 1 − 2) = 0; icr of the test = E max(X, X′ + ϑ) = ϑ + G(d, ϑ) | holds | C04 |
| 10.4 | μ_i = δ_(−1/i, 0); γ = 0 | 0 against 1 at Q(0, 0); ν = 0 | holds | none |
| addition 1.4 | three Checks of the unit | 0 < log 2; log 2 = log 2; 0.6365 < 1.0986 | holds | C01, C02 |

## The adversarial pass: declarations of `Suggested.lean`

All declarations are in `namespace TauCetiRoadmap.EntropyProfilesAndGaussianModels` with `universe u v` and no `variable` line, so every binder is in each signature; I compared each elaborated type with its README statement and found no lost hypothesis.

| declarations | context | computed | result |
| --- | --- | --- | --- |
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | restated supplier definitions | bodies compared token by token with the companion file of ContinuousRankLatticesAndFiltrations at its open head: identical | as the README says |
| `constFiltration`, `filtrationDilation`; `colSpan` | restated | identical to the companion files of ContinuousRankLatticesAndFiltrationsPartII and RealisationOfMatrixRankFunctionals | as the README says |
| `Alphabet`, the `NeZero` instance, `Space`, `Block`, `zeroExtend`, `agreeOn`, `agreeOff`, `fullEntropy`, `traceEntropy` | Layers 1, 3 | binary I = {0}: `fullEntropy` = log 2; trace of π^0 is ⊤, entropy 0 | needed by 5.6 |
| `IsPartitionFiltration`, `IsOnCommonChain`, `zeroPath`, `pathDilation`, `pathSum`, `IsRenamingOn`, `IsStablePathPredicate` | Layers 2, 4, 8 | zero satisfies all seven fields for every I; the path of the Check of 4.1 fails the last | needed by 5.6 and 10.3 |
| `profileQuantile`, `profilePairing`, `profileDist` | Layer 5 | F(π_I) on {0}: quantile 1 on (0, log 2], pairing log 2 | real bodies |
| `profilePairing_eq_sum` | hx, hx′, strict chain from π_I to ⊤ containing all restricted levels | r = 0 forces I = ∅ and 0 = 0; the two-step chain gives log 2 and −log 2 | true as typed, README generality |
| `supConv_assoc_of_comparable`, `supConv_filtrationDilation_add` | `[CompleteLattice L]`, hL, L² hypotheses | ℓ₁, ℓ₁, ℓ₃ in K²: both sides equal; a = b = 0: y = y | true as typed |
| `DistOneCoord`, `oneCoordRank`, `rectangleProduct`, `IsClosedClass`, `AreIndependentClasses`, `HasUnitColumns`, `colRankIntegral`, `gaussianExcess` | Layers 7–10 | v = (0): no unit column, integral junk 0; `gaussianExcess 1 0` = 1/√(2π) | real bodies |
| `colRankIntegral_supConv_le`, `colRankIntegral_supConv_eq_of_independent`, `antitone_colRankIntegral_supConv_filtrationDilation` | hM, mass 1, `e : L ≃o DistOneCoord D`, unit columns | ρ = ∅: 0 ≤ 0; z = const_c: equality with card(ρ)·c | true as typed |
| `Alphabet.IsGaussianOnChains`, `.apply_zeroPath`, `.single`, `.pair` | hQ, hM, mass 1, hF, hG | zero is a filtration on ∅ with pairing 0, ranks 1 for a ≤ 0 and 0 after; pair gives ϑ + G(d, ϑ) | true as typed; C04 |

Headline theorems of the README: the Gram formula (5.6), associativity along a chain (6.2(a), (b)), the box inequality with its equality case and the decrease (9.5), the consequences of the chain law (10.3). All are stated; none is forced through a stand-in. No declaration follows in one tactic from the library or restates a definition; every definition is used by a headline. No `set_option`, no `lemma`, no sorry'd data. Padding: none found.

## Verified sound

- 51 declarations of `Suggested.lean` read and compared with the README; 15 restated supplier definitions compared with their owners' companion files (all identical).
- 47 numbered targets of the README read; every Check evaluated (79 Check bullets; none false, none vacuous: each negative control fails for the stated reason).
- 27 rows of supplier citations opened at main or at the open heads; one does not provide what is used (R01).
- Pinned names opened: `TauCeti.labelEntropy`, `condLabelEntropy`, `labelEntropy_nonneg`, `labelEntropy_nonneg_le_log_card`, `labelEntropy_comp_of_injective`, `labelEntropy_pair_eq_add`, `labelEntropy_pair_of_indepFun`, `condLabelEntropy_nonneg` (`TauCeti/InformationTheory/LabelEntropy.lean`); `TauCeti.sum_mul_log_div_le_of_nonneg`, `sum_mul_log_div_eq_iff`; `TauCeti.countablePartitionEntropy`; `MeasureTheory.Measure.quantile`, `upperQuantile`, `map_quantile_volume_Ioo`; `TauCeti.WassersteinSpace.isometry_quantileLp`; and the Mathlib names of the supplier contracts, each in the file named there. The pinned Tau Ceti has no statement of the equality case of relabelling (only `labelEntropy_comp_of_injective`), so the addition duplicates nothing.
- Ownership by object: no roadmap on main or at an open head states coordinate alphabets, renaming groups, entropy profiles, column systems, row allocations, the integrated column rank or the Gaussian chain law. RealisationOfMatrixRankFunctionals 6.1 and 9.1 (labelled functionals on preorders) are different objects and its README hands column functionals on paths to this roadmap. Layer 6 is correctly kept here: its natural owner is an open pull request.
- The addition: EntropyAndSourceCoding is on main, its Layer 1 ends with 1.3, the id 1.4 occurs nowhere in its README, the unit has the heading level of 1.3, carries Checks and a *Needs* line in the supplier's order, no record line and no gap; its statement follows from 1.1 and the chain rule as its route says.
- Source locators: all 20 files of AAC26 named in the README were read at the cited commit; the statement located in each is there (86 locators; one incomplete, C03). The README's generalisations beyond the source (every alphabet, real shifts and negative times, commutative rings, the cross term of 7.3(b), 2.4(b), the no-row clause of 8.6, orthants on ℝⁿ) are each marked as this roadmap's and were checked by the computations above.
- Policy: no pull-request number, process word, machine path, `gap:` token or "must provide" line in the README, the Lean file or the addition. The pull request changes only the package folder.

## Not verifiable

- The induction of 9.7 and the piecewise rank computation of 7.4: outlined routes, checked on instances only.
- Whether `Suggested.lean` and the addition elaborate: no Lean was run in this pass; I relied on the elaborated signatures supplied with the package.
- The seven planned consumers named under Downstream consumers exist neither on main, nor as open pull requests, nor on the board; the README says "planned" each time, so nothing rests on them.

## Source issues

- none

Source independence: 12 passages compared with 1 source (20 files of AAC26); no prose shared, the source has no prose; nine short Lean bodies coincide (C05); largest share AAC26, 86 of 86 locators, of which PP/PartitionPathsAndColumnAxioms.lean 21; contents compared with AAC26's files: independent (ten layers against twenty files in five folders, many to many; the order of Layers 1–5 is forced by the *Needs* lines 1.2 → 2.1 → 3.3 → 4.4 → 5.1).

Research link: none found — the README names no published result that states or uses its targets; its only source is the Lean development AAC26 (project "11-abc-roth-subspace-class-groups"), and its consumers are planned roadmaps. Rests on the README.

Scope: POSSIBLY OUT OF SCOPE — published-mathematics test fails. Field: probability and lattice theory (mathematics). Every headline (Gram formula, box inequality, Gaussian chain law) and every central notion (partition filtrations, column systems, integrated column rank) is carried only by AAC26, a machine-written, unrefereed GitHub repository (2026, Apache-2.0), read at its commit; no refereed source found in the README or the manifest. Classical neighbours (Sheppard's formula, quantile couplings) are cited for Checks only.

## For the human reviewers

- **Scope.** All 47 targets cite only AAC26 (GitHub, AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd), described in `sources.toml` as machine-written and unrefereed. No journal article or monograph states the headline theorems.
- **Scope.** Personal mathematics: the source's named authors are L. Alpöge and A. V. Sutherland; the sibling pull requests of this family are opened by CBirkbeck; no name matches.
- **Scope.** Importance and fit: the README names no existing theory that uses the targets; all seven consumers are planned roadmaps that do not exist yet. The lowest rung is close to the library (Mathlib `Setoid`, Tau Ceti `labelEntropy`).
- **Licence.** Nine definition bodies of `Suggested.lean` coincide up to renaming with AAC26, PP/PartitionPathsAndColumnAxioms.lean (Apache-2.0); see C05 for the list.
- **Licence.** `sources.toml` classes the GitHub raw URL as an author page (the readable edition's author owns the repository); the original release's authorship is given there as Alpöge, Anonymous and Claude.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "594f85f0f0d969c48ce51b11b74d27ecc637c40b", "job": "RT-EntropyProfilesAndGaussianModels~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
