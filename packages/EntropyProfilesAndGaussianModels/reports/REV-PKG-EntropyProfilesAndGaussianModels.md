<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37472#issuecomment-7814820466 -->
Review (claude) of 594f85f

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails: the subject is probability and lattice theory (mathematics), but all four headline targets and the central notions (partition filtrations, entropy profiles, column functionals, integrated column rank, Gaussian chain law) have AAC26 as their only source, a GitHub formalisation repository that its own manifest entry calls machine-written and unrefereed; no refereed source found in the README, the manifest or the supplier roadmaps. Fit: the lowest rung uses Mathlib's `Setoid` lattice and Tau Ceti's `labelEntropy` directly.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 1 source (14 of its files; they contain Lean code and no prose, so the comparison is statement against code), none shared beyond one forced formula line (C04); largest share AAC26, 47 of 47 source lines; contents compared with AAC26's folder structure: independent (Layers 1–5 draw on one folder and a definitions file that also holds the axioms of Layer 8; Layers 6 and 9 share a folder; no run of layers maps one to one onto files or folders).

**Research link:** none found in refereed literature. The README rests on AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development titled for abc, Roth, the subspace theorem and class groups; classical mathematics enters only in Checks (quantile couplings, Sheppard's formula, Wiener integrals).

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: every headline target rests on one machine-written, unrefereed Lean repository (AAC26); no refereed source states them. The package is accepted: all 47 sections were recomputed and no stated result, Check or route step was found false; `Suggested.lean` elaborates with `sorry` as its only warning, states every headline and contains no padding. There are four small corrections (the carrier of the supplier addition's Lean statement, source lines that do not say where the source is narrower, three locators, and a sentence about reused names) and three format notes, none blocking.

## C01 — The Lean statement of the supplier addition is written on Tau Ceti's entropy, while every statement of the supplier's file is written on the supplier's own copy

A reader of EntropyAndSourceCoding would find one theorem of Layer 1 about `TauCeti.labelEntropy` and all the others (and the relabelling lemma of its 1.1 that the new unit rests on) about the `labelEntropy` its companion file defines; its contract "From Tau Ceti: Nothing is consumed" would also stop being true of that file. `additions/entropy-coarsening-equality.lean` imports `TauCeti.InformationTheory.LabelEntropy` and states `labelEntropy_comp_le_and_eq_iff` with `TauCeti.labelEntropy`; the supplier's `Suggested.lean` has `import Mathlib` only and defines `labelEntropy` in its namespace with the same body (`∑ a, Real.negMulLog (μ.real (X ⁻¹' {a}))`).

The smallest change: drop the Tau Ceti import and write the statement with `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy`, and reword the last sentence of the docstring. Tested: the supplier's file with the theorem so restated (same binders, `Ω` from its `variable` line or bound explicitly) elaborates with `sorry` as the only warning; the unit as written also elaborates, alone and appended to the supplier's file, so this is a matter of the supplier's style and not of correctness.

## C02 — Several source lines name AAC26 files for statements that the source proves in a narrower setting, without saying so

Where a source line is unqualified a reader takes the statement, as stated, to be in the cited file; 2.4, 6.2, 7.3, 8.6 and 10.4 do mark what is this roadmap's, so the unmarked ones read as the source's. Three places are wider than the files:

- *Lifts.* 4.4, 4.5 and 5.3(c), (d) are stated for every real ϱ. AAC26 has `0 ≤ ϱ` as a hypothesis: PP/BlockCopies.lean line 78 (the lift of a filtration) and line 131 (the sum law), PP/PartitionPathNorm.lean lines 32–41 and 73 (common chains and the pairing of a lift).
- *Coefficients.* Layer 9 and 10.1–10.3 are stated over every commutative ring. The files SRI/GaussianRealSub.lean, SRI/IntegralCongrAeOfForallEq.lean, SRI/AtTopGe.lean, SRI/CardIdentity.lean and GM/BinaryGaussianModel.lean work over a field (`variable {K : Type} [Field K]`, lines 20–24 of each), and the column-functional statements of 9.6 over ℚ (SRI/IntegralCongrAeOfForallEq.lean line 132).
- *Block copies.* 4.6 already says "on any coordinate alphabet"; the source's are on the mixed alphabet (PP/BlockCopies.lean line 254).

The statements themselves are sound in the wider form: I recomputed the negative lifts (the Checks of 4.4 and 4.5, and `q_(L_ϱ x) = q_x + ϱ`), and the routes of 9.2–9.6 use only modularity, rank–nullity and strict monotonicity of the supplier's 10.2, with no division except in the unit clause. Add to those source lines a clause such as "there for ϱ ≥ 0; the extension to every real ϱ is this roadmap's" and "there over a field; the form over a commutative ring is this roadmap's".

## C03 — Three source lines point at files that do not contain the statement

- 1.3: neither PP/PartitionPathsAndColumnAxioms.lean (definitions only, 206 lines, no theorem) nor PP/BlockCopies.lean states the join identities (a)–(c); the source uses them through helper modules that BlockCopies.lean imports and the README does not name. The same holds for the lattice relations and the correspondence of 1.2, cited to the definitions file alone. Say that the definitions are in the file and the identities are this roadmap's statements, as 2.4 does for its part (b).
- 9.3: SRI/CardIdentity.lean has one theorem, the equality case of the box inequality (9.5), and nothing of 9.3. The two integral formulas are in SRI/IntegralCongrAeOfForallEq.lean (lines 67 and 90). The bound by `d(y, y′)` at ϑ = 0 appears in the source only for a represented model, in SRI/SubEqApp.lean line 89; cite that, or mark the bound as this roadmap's.

## C04 — The sentence saying that no name of the source is reused is not quite true

The Conventions (Sources) say that none of the source's identifiers is used and that no declaration or field name of the companion file is one of the source's. Comparing the file with all cached AAC26 files: no declaration name coincides, but the field names `strict` and `val_bot` (in the definitions restated from ContinuousRankLatticesAndFiltrations, whose README says "a few field names … coincide") do; the labels of the axioms in 8.3 and 8.4 (add, diag, mono, triangular, move, context, raise, prime, le, star, unit, scale, convex, pair) are the field names of the source's three axiom structures (PP/PartitionPathsAndColumnAxioms.lean lines 156–200), which the list of "the source's words" omits; and one line of `Suggested.lean`, the body of `pathSum`, equals line 85 of that file, while the manifest's note says no line is reused (the formula can hardly be written otherwise). Reword the sentence to what holds: no declaration name is reused, two inherited field names coincide, and the axiom labels are the source's.

## N01 — In `Suggested.lean` the section comments are not in README order

The block "Layer 8" stands before "Layer 6"; `IsRenamingOn` (2.1) stands under "Layer 4" and `gaussianExcess` (8.4) under "Layer 10".

## N02 — The route of 3.3(c) cites 2.2(d) for "Y is supported on I ∪ J"

That is the first clause of the fourth API bullet of 1.2 (support passes to larger sets); 2.2(d) is what makes `g·Y` supported there.

## N03 — The new supplier unit describes the supplier's 1.1 slightly narrowly

It says relabelling in 1.1 is "the case where g is injective on all of A"; the API bullet of 1.1 already states it for f injective on the values of X. "the case of equality that 1.1 states" would be exact.

## Verified sound

**Elaboration.** `lake env lean` on `Suggested.lean` from the content repository: nine warnings, all "declaration uses `sorry`" (the nine theorems), no error. The addition's file elaborates alone and appended to the supplier's `Suggested.lean`. No `set_option`, no sorry'd data (every `def`, `abbrev`, `structure` and the one instance has a real body), no `lemma`, no bare `import Mathlib`. The file has no `variable` line: every theorem carries its binders in its own signature, and I compared each of the nine elaborated statements with its README section (5.6; 6.2(a), (b); 9.5 three times; 10.3 three times): generality and hypotheses agree, including mass one, the unit-column condition, `a, b ≥ 0` as `ℝ≥0`, and "x a filtration on I" in 10.3.

**One-tactic probe, all nine theorems.** Each `sorry` replaced by `first | rfl | simp | simp_all | infer_instance`: none closes. No padding; nothing restates a definition, mirrors a Check or treats a boundary case.

**Headlines.** The README's summary names four: the Gram formula (5.6), associativity along a chain with the split (6.2), the box inequality with equality and decrease (9.5), and the consequences of the Gaussian chain law (10.3). All are stated in the Lean file; the module docstring says none is unstatable, which is right.

**Names.** All 24 Mathlib and 15 Tau Ceti declarations cited in the README exist at the pins in the files the supplier contracts name (for example `TauCeti.labelEntropy_nonneg_le_log_card` in `TauCeti/InformationTheory/LabelEntropy.lean`, `MeasureTheory.Measure.upperQuantile` in `TauCeti/Probability/Quantile.lean`, `TauCeti.WassersteinSpace.isometry_quantileLp`, `MeasureTheory.Measure.countable_meas_level_set_pos`, `MeasureTheory.ext_of_generate_finite`). Every backticked name the README gives as this roadmap's own is declared in `Suggested.lean`. The 15 definitions restated from the three open supplier roadmaps have bodies identical, token for token, to those in the suppliers' companion files at their heads.

**Adversarial table** (sampled targets, headlines, and the addition).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 sample space | binary, I = {0,1}; mixed | #Ω_I = 4; s(0,b) = 2, s(1,b) = 3 | holds | none |
| 1.2 lattice relations | binary; I = ∅; tail relation | π_{0} ⊔ π_{1} = π_∅ = ⊤; π^{0} ⊓ π^{1} = ⊥; tail ≥ every π^I, ≱ any π_I | holds | none |
| 1.3 joins | (a) J = I, P = ⊤; (a) with P = ⊥ unsupported; (b) I = I′; (c) empty family | (a) gives P and π_(I∖J); π_{0} ≠ ⊥; π^{0} ≠ ⊥; ⊥ = ⊤ ⊓ π^∅ | holds; both controls separate | none |
| 2.1 transport convention | 3-cycle on one coordinate of size 3, Y = {0,1},{2} | g·Y = {1,2},{0}; comap along g gives {0,2},{1} | holds | none |
| 2.2 renaming groups | binary {0}, {0,1}; J ⊇ I and J disjoint in (d) | orders 2 and 24; π_J, π^J fixed in both cases | holds | none |
| 3.1–3.3 entropy | size 3, classes {0,1},{2}; ⊥ < π_{0}; π^{0} on {0} ⊂ {0,1}; I = I′ in (b) | (2 log(3/2) + log 3)/3; log 2 = log 2 (strictness needs support); 0 against log 2; log 2 against 2 log 2 | holds | none |
| 4.1 filtrations | the path ⊥, π_{1}, ⊤ on I = {0} | (i)–(vi) hold; at t = 0, ⊤ ⊓ π^{0} = π^{0} ≠ π_{1} | (vii) independent | none |
| 4.3 intersections | x on I and on I′ at t ≤ 0 | the relation on pairs agreeing off J does not depend on coordinates off I, nor off I′, hence not off J | holds | none |
| 4.4, 4.5 lifts, ϱ < 0 | L_(−1) zero; L_(−1) F(π_I); sum law at ϱ = −1 | N_I(⊤); zero; zero = zero + zero | holds for negative ϱ | C02 |
| 4.7 copies | ι_0 = ι_1 = id, weights 1/√2 | T_W x = D_(1/√2) x, norm ‖x‖/√2 | injectivity needed | none |
| 5.2 quantile Check | step h_x, level 1 − h/H(I) | {x : 1 − h/H < cdf(x)} = [q_x(h), ∞) | holds | none |
| 5.3 pairing, distance | I = {0}: F(π_I), N_I(⊤); F(Y), F(Y′) with Y ≤ Y′ | log 2, −log 2, d² = 4 log 2 = H·W₂² with W₂ = 2; min(H(Y), H(Y′)) = H(Y′) | holds | none |
| 5.4 independence of support | J = {0} ⊂ I = {0,1}, x = F(π_J), x′ = N_J(⊤) | q_x = (1, 0), q_x′ = (0, −1) on the two halves over I: pairing 0; over J: −log 2 | both chains needed; proof step x′^I_0 ≤ x_t checked | none |
| 5.6 Gram formula (headline) | I = {0,1}, chain π_I < π_{0} < ⊤; chain omitting π_{0}; r = 0 | ξ = (0, 1), ξ′ = (−1, −1): log 2 and −log 2, equal to 5.3(c); 0 ≠ log 2; I = ∅, both sides 0 | holds; Lean form agrees at r = 0 | none |
| 6.1, 6.2 associativity (headline) | three lines in K²; a = b = 0; a = 0 < b; z = const_c | (x∗y)∗z = shift_1(1_ℓ₃) ≠ shift_1(1_ℓ₁) at level 3/2, hypothesis fails (ℓ₃ against 0); both sides y; both sides (b·z)∗y; shift_((a+b)c) y | holds; the inequality chain N_c′(x∗y, z) ≤ N_(c′−δ)(x, y∗z) rechecked index by index | none |
| 7.2 meets with powers | S = U = line in K²; U = W; U = 0; ranks in identities 2 and 3 | 1/2 ≠ 1/4; rank S; 0; both sides (rk S + rk S′ − rk S∩S′)·rk U and (rk S − rk(S ∩ ker t))·rk U | holds | none |
| 7.3 box sums | z = z′ = const_c; (b) expanded | translate by (c, c), d unchanged; cross term 2(m(y) − m(y′))(m(z) − m(z′)) | holds | none |
| 8.2 row allocations | v = (1 1); v = (2); a zero row | E ≤ log 2 with equality at 1/2; E = log 2; no allocation | holds | none |
| 8.5 closure conditions | "filtration on {0}" under the swap; context under the conditions | F(π_{0}) ↦ F(π_{1}); Q(x + x′) from the third condition | holds | none |
| 8.6, 8.7 bounds | ρ = ∅; s = (1 1); block matrices C, C′ = pC | 0 ≤ f ≤ 0; max(β₁, β₂) ≤ f(s); second block of C′ is v − v = 0, columns of C′ are sums of columns of X with equal labels and shifts | holds | none |
| 9.3 identity and one row | y = y′ = const_0, shifts (0, ϑ); ϑ = 0, m(y′) = 0 | D_b = W for b ≤ max(0, ϑ): value max(0, ϑ); ∫ max(s, t) = ∫ t + ∫ max(s − t, 0) ≤ d | holds | C03 |
| 9.4 calculus | ξ = 0; identity matrix raised by c | 0 = 0; Σ(m + β + c) | holds | none |
| 9.5 box inequality (headline) | z = const_c; decrease with m(z) = 0 | equality, card(ρ)·c on both sides; icr at ϱ + η ≤ icr at ϱ + card(ρ)·η·0 | holds | none |
| 9.6 unit clause | W = ℤ/2 over ℤ, (1 1) against (1 2), y = const_0, y′ = const_1 | 1 against 0 | ℚ-algebra needed | none |
| 10.1 chain law | x = x′; p = 0 | p = q = ‖x‖, r = 0; pairing 0 by Cauchy–Schwarz, q free with q² + r² fixed, same law | well defined | none |
| 10.2 | p = q = r = 0; general d | δ_0; (p − q)² + r² | holds | none |
| 10.3 consequences (headline) | zero; pair with shift ϑ; dilation | rank 1 for a ≤ 0 and 0 after, so const_0; ∫ max(s, t + ϑ) dγ = 0 + ϑ + G(d, ϑ); d² = ξ²‖x‖² + ξ²‖x‖² − 2ξ²‖x‖² = 0 | holds; closure conditions present in the Summary's wording too | none |
| 10.4 orthants | δ_(−1/i, 0) → δ_0; γ = 0 | orthant mass 0 against 1 at (0, 0); ν = 0 | holds | none |
| Addition 1.4 (equality of relabelling) | fair bit, g constant; uniform on {0,1} in {0,1,2}, g merging 1, 2; uniform on three values, two merged | 0 < log 2; log 2 = log 2; log 3 − (2/3) log 2 = 0.6365 < 1.0986 | holds in both directions | C01 |
| Summary, four headline bullets | each against its section | same hypotheses (restricted levels on one chain; comparability of all values of x and y; unit columns and mass one; Q with all four closure conditions) | agree | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6, 7.3, 9.2, 9.4, 9.7 | ContinuousRankLatticesAndFiltrations 1.2, 1.3 | yes (open head) | yes: rank distance, joint Lipschitz bound, complete lattice and meet over directed joins in 1.3(d) | |
| Conventions, 6.2, 9.1, 9.2, 9.5 | ContinuousRankLatticesAndFiltrations 3.1–3.4 | yes | yes: L² filtrations, const and shift, dilation with 0·x = const_0 in 3.3(b), images of controlled rank | |
| 7.3, 9.3, 10.2, 10.3, 10.4 | ContinuousRankLatticesAndFiltrations 4.1–4.3 | yes | yes: uniqueness from quadrants, ν and μ, moments | |
| 7.3, 9.3, 9.4, 10.2, 10.3 | ContinuousRankLatticesAndFiltrations 5.1, 5.2 | yes | yes: d² = ∫(s − t)² dν, 5.1(c), the L¹ bound with factor val(⊤)^(1/2) | |
| 7.3 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes: 6.4(a), approximants with values ⊤, ⊥ or values of x | |
| 6.1, 6.2, 7.3, 9.3–9.5 | ContinuousRankLatticesAndFiltrations 7.1, 7.2 | yes | yes: the formula of ∗, the two-lines Check, 7.2(a), (b); no associativity is stated there | |
| Conventions, 6.1, 9.4, 9.5 | ContinuousRankLatticesAndFiltrations 8.1 | yes | yes: 8.1(b) layer-cake identities, 8.1(d) | |
| 7.1, 7.2 | ContinuousRankLatticesAndFiltrations 9.1, 9.2, 9.4 | yes | yes | |
| Conventions, 7.1, 7.2, 9.1, 9.2, 9.5–9.7, 10.3 | ContinuousRankLatticesAndFiltrations 10.1–10.3 | yes | yes: rank laws and rank–nullity over a commutative ring, images commute with joins | |
| 7.1, 7.4, 9.2 | ContinuousRankLatticesAndFiltrations 12.3–12.5 | yes | yes: lax morphisms 12.4(a), graded systems 12.4(b), closures | |
| 7.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes: 13.3(a) mass 0 or 1 | |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes (open head) | yes: 4.1(b) | |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII 4.2 | yes | yes: 4.2(d) | |
| Conventions, 6.2, 9.5, 10.2, 10.3 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes: 7.2(b), ⊞ = ∗, pairing M, norm | |
| Scope | ContinuousRankLatticesAndFiltrationsPartII 4.4 | yes | yes: 4.4(a), comparison only | |
| Conventions, 9.1, 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes (open head) | yes | |
| 9.7, Scope | RealisationOfMatrixRankFunctionals 3.2 | yes | yes, with its Check over ℚ | comparison only |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes (main) | yes | |
| 3.2 | EntropyAndSourceCoding §1.4 | the unit this package adds | yes | 1.4 is the next free id of Layer 1 on main; no "§1.4" occurs in that README |
| addition 1.4 | EntropyAndSourceCoding 1.1; ProbabilisticAndMetricNumberTheory §5.1a | yes (main) | yes: relabelling and nonnegativity of conditional entropy in the API of 1.1; the chain rule | |
| 10.3 (Check) | GaussianTailsAndOrthantProbabilities 2.4 | yes (main) | yes, for abs(ρ) ≤ 1, open quadrant, same probability | |
| Scope | ArithmeticDynamics 2.6–2.7 | yes (main) | yes | boundary only |

**The addition.** One unit for EntropyAndSourceCoding, a heading `### 1.4` in the form of the layer's last unit, to stand after 1.3 and before the layer's Examples. It is a statement about entropy of labels in that layer's generality, not shaped by this roadmap; neither the supplier (whose 1.1 has only "injective on the values implies equality"), nor Tau Ceti's `LabelEntropy.lean` (which has `labelEntropy_comp_of_injective` and `labelEntropy_le_labelEntropy_pair` but no equality case), nor another roadmap states it. It cites no source and its route derives it from the sections in its needs line; it carries no record line and no gap. The second planned statement, associativity of convolution, is Layer 6 of this roadmap with a sentence saying it belongs with ContinuousRankLatticesAndFiltrations 7.2, which is right since that roadmap is still an open pull request.

**Dependency check.** Output: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`. No UPWARD or CYCLE line. All six supplier roadmaps are on main or earlier in the merge order; the seven roadmaps named as consumers are described as planned and own nothing here.

**Duplication.** Searched by object the roadmaps on main and at the open heads for column systems, integrated column ranks, closed classes, entropy profiles, the renaming group and coordinate alphabets: no other owner. Overlap facts: no other open pull request changes this roadmap, no cited id is dropped, no id added twice.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, RealisationOfMatrixRankFunctionals, EntropyAndSourceCoding (and the mentions of this roadmap in LatticeSystemsWithRealScalingAndPlaces); nothing shared: column spans are owned by RealisationOfMatrixRankFunctionals 1.3 and cited, associativity on flat sets by Part II 4.4(a) and distinguished from Layer 6, finite-label entropy by ProbabilisticAndMetricNumberTheory §5.1a and cited.

**Downstream use.**

- Downstream use: consequences of the chain law for pairs (10.3, what the planned Part II and the Gaussian-model roadmaps build on), 9 clauses: coordinate alphabet → 1.1; filtrations on I and common chain → 4.1; Q with closure conditions → 8.5; mass-one system → ContinuousRankLatticesAndFiltrations 10.1; F with values L² filtrations → 3.1 and 10.3 there; chain law → 10.1 with the pairing of 5.3 and Mathlib `ProbabilityTheory.gaussianReal`; d and the mixed moment → 4.3, 5.1 there; d_I → 5.3; icr of the two-column test and G → 9.1, 8.1, 8.4. Stated in Lean as `Alphabet.IsGaussianOnChains.pair`; it needed a complete lattice with an order isomorphism onto the one-coordinate distinguished subspaces, which the Conventions describe.
- Downstream use: the box inequality (9.5), 6 clauses: mass-one system → 10.1 there; unit-column condition → Conventions; L² filtrations and ∗ → 3.1, 7.1 there; icr → 9.1; m → 4.3, 8.1(b) there; independent closed classes → 7.1. Stated in Lean, three declarations.
- Downstream use: the pair axiom of a Gaussian functional (8.4), 4 clauses: column functional and two-column test → 8.1; Q and common chain → 8.5, 4.1; d_I → 5.3; G → 8.4. A README definition, not a headline.

**Sources.** Sample of 15 targets checked against the cached AAC26 files: 1.1, 1.2 (definitions, PP/PartitionPathsAndColumnAxioms.lean lines 17–53), 2.2 (PP/RenamingGroup.lean lines 25–82), 3.3 (PP/BlockCopies.lean lines 37–41, PP/RenamingGroup.lean lines 80 and 99), 4.1 (lines 61–91 of the first file, the seven conditions in the same form), 5.3 (PP/PartitionPathNorm.lean lines 26–82), 6.2 (the split inside the proof at SRI/AtTopGe.lean line 38, as the README says), 7.2 and 7.3 (GM/Closed.lean lines 125–150; the Pythagorean identity there has equal first moments as a hypothesis, as the README says), 8.5 (PP/BlockCopies.lean lines 211–225), 9.4 (SRI/IntegralCongrAeOfForallEq.lean lines 53–58, 175), 10.1 (GM/BinaryGaussianModel.lean line 47), 10.3 (SRI/TendstoFstNormal.lean lines 33–40, all three items) hold as cited; 1.3 and 9.3 are in C03, and the narrower hypotheses in C02. The author flagged no locator as unverified. Every cited work is in the manifest (one entry).

Source independence: 22 passages compared with 1 source (14 of its files; they contain Lean code and no prose, so the comparison is statement against code), none shared beyond one forced formula line (C04); largest share AAC26, 47 of 47 source lines; contents compared with AAC26's folder structure: independent (Layers 1–5 draw on one folder and a definitions file that also holds the axioms of Layer 8; Layers 6 and 9 share a folder; no run of layers maps one to one onto files or folders).

Research link: none found in refereed literature. The README rests on AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development titled for abc, Roth, the subspace theorem and class groups; classical mathematics enters only in Checks (quantile couplings, Sheppard's formula, Wiener integrals).

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails: the subject is probability and lattice theory (mathematics), but all four headline targets and the central notions (partition filtrations, entropy profiles, column functionals, integrated column rank, Gaussian chain law) have AAC26 as their only source, a GitHub formalisation repository that its own manifest entry calls machine-written and unrefereed; no refereed source found in the README, the manifest or the supplier roadmaps. Fit: the lowest rung uses Mathlib's `Setoid` lattice and Tau Ceti's `labelEntropy` directly.

## Not verifiable

- The helper modules that PP/BlockCopies.lean and PP/RenamingGroup.lean import (where the source proves the identities of 1.3 and the entropy lemmas) are not among the texts recorded for the manifest; I did not read them, and C03 says only that the cited files do not state those identities.
- 7.3(a), 7.4 and 9.7 are given as outlines, as the Conventions announce; I checked their statements on the instances in the table and their cited inputs, not a complete proof.
- The seven consumer roadmaps exist neither on main, nor as open pull requests, nor as packages on the board; the README calls them planned, so nothing was resolved against them.
- The name of the package's author is not given to me, so no comparison with the authors of AAC26 was made.

Automatic checks set aside as false positives: the citation of EntropyAndSourceCoding §1.4 reported as found nowhere (it is the unit this package adds to that roadmap); sixteen names reported as absent from the pinned libraries (they are this roadmap's own and `Suggested.lean` declares them).

## Source issues

- none

## For the human reviewers

- Scope: the only source (AAC26) is an unrefereed, machine-written Lean repository; every headline rests on it. Same situation as the three supplier roadmaps of the family.
- Licence: AAC26 is Apache-2.0 per the manifest. `IsGaussianOnChains` and `gaussianExcess` in `Suggested.lean` have the statement shape and binder names (p, q, r, a, b) of the source's `HasGaussianChainLaw` and `gaussianPositivePart` (GM/BinaryGaussianModel.lean line 47; PP/PartitionPathsAndColumnAxioms.lean line 187), under other names.
- Ownership: Layer 6 (associativity of convolution) is stated here because ContinuousRankLatticesAndFiltrations is still an open pull request; once that roadmap is on main it could move to its Layer 7.
- Personal mathematics: the package author's name was not available to compare with AAC26's authors.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "594f85f0f0d969c48ce51b11b74d27ecc637c40b", "job": "REV-PKG-EntropyProfilesAndGaussianModels", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
