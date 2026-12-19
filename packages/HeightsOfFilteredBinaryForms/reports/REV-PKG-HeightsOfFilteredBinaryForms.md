<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39350#issuecomment-7864059563 -->
Review (claude) of 2672457

Verdict: accepted

**Source independence:** 21 passages compared with 1 source (the 15 sampled source lines and six further passages: the definitions of 2.1, 2.6, 4.1, 5.1 and 7.2 and the docstrings of `PointData.sections` and `frobeniusApprox`), none shared in wording: the cited files are Lean code without docstrings; largest share AAC26, 42 of 42 source lines; contents compared with AAC26: independent (its folders hold machine-named files in alphabetical order, with no chapter order to follow; the eight layers are ordered by their needs lines). Several definitions of `Suggested.lean` follow definitions of the source closely; this is reported under C05 and to the human reviewers.

**Research link:** the targets state the binary-form filtration layer of the Alpöge–Anonymous–Claude Lean development (project 11-abc-roth-subspace-class-groups, 2026, readable edition by Sutherland), which the planned HeightsOfFilteredBinaryFormsPartII and the later roadmaps of the family use; this rests on the README's Sources and Downstream consumers and on the cited files. No refereed publication is named.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by AAC26 (github.com/AndrewVSutherland/alpoge-anon-claude, unrefereed; 24 of its files opened). Field: mathematics (number theory). Lowest rung: Tau Ceti's binary forms and Hermite interpolation.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unowned statement, and no overclaim that I could refute with an instance. All 42 sections were recomputed on their own Checks and on degenerate instances, the 15 sampled source lines were opened in the cited files, `Suggested.lean` elaborates with `sorry` as its only warning, and none of its 14 theorems closes with one tactic. There are five small corrections (two imprecise sentences of the Summary, a missing item on one needs line, two source lines that name a neighbouring file, and three sentences of the manifest's note) and two format notes, none blocking.

Source independence: 21 passages compared with 1 source (the 15 sampled source lines and six further passages: the definitions of 2.1, 2.6, 4.1, 5.1 and 7.2 and the docstrings of `PointData.sections` and `frobeniusApprox`), none shared in wording: the cited files are Lean code without docstrings; largest share AAC26, 42 of 42 source lines; contents compared with AAC26: independent (its folders hold machine-named files in alphabetical order, with no chapter order to follow; the eight layers are ordered by their needs lines). Several definitions of `Suggested.lean` follow definitions of the source closely; this is reported under C05 and to the human reviewers.

Research link: the targets state the binary-form filtration layer of the Alpöge–Anonymous–Claude Lean development (project 11-abc-roth-subspace-class-groups, 2026, readable edition by Sutherland), which the planned HeightsOfFilteredBinaryFormsPartII and the later roadmaps of the family use; this rests on the README's Sources and Downstream consumers and on the cited files. No refereed publication is named.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by AAC26 (github.com/AndrewVSutherland/alpoge-anon-claude, unrefereed; 24 of its files opened). Field: mathematics (number theory). Lowest rung: Tau Ceti's binary forms and Hermite interpolation.

There is no finding.

## C01 — The Summary says that the error term alone bounds the image defects, where 8.2(b) bounds them by the error plus the filtration heights

A reader of the Summary (last headline, line 10) takes away `Σ_P δ_P(e)·log P ≤ 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR)`. The layer proves less: 8.2(b) reads `Σ_(P∈s) δ_P(e)·log P ≤ Σ_v D(z_v) + 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR)`, and its route obtains this from the master inequality with `deg(S(e)) ≤ 0` and `−deg(co_e·W^e + Λ_E) ≥ 0`, so the term `Σ_v D(z_v) ≥ 0` cannot be dropped by that argument. I have no instance in which the shorter bound fails, since the geometry is abstract, so this is a correction and not a finding.

The smallest change: "Together with Σ_v D(z_v), the same error bounds Σ_P δ_P(e)·log P over every finite set of primes, and the δ_P(e) control the rank jumps of the sections under reduction."

## C02 — The Summary introduces the saturated filtration h_E under the standing hypothesis "K a field", while Layer 5 builds it only over an infinite field

The first paragraph of the Summary (line 3) says that the least saturated families containing the sections assemble into h_E, with K any field. Layer 5 opens with "K is an infinite field": the saturation of the hull families (5.1(a)) rests on the kernel lemma 4.5(c), and minimality (5.2) on a point off the points, and both use that K is infinite. Over a finite field the README defines and proves nothing about h_E. The three headlines that use h_E do say "Let K be infinite", so no stated result is affected; on the one small instance I tried (all three points of P¹(F_2) with trivial filtrations and radii 1, where the least saturated family containing S(4) = K·XY(X + Y) is const W, as over an infinite field) the sentence still holds, so I do not claim it false.

The smallest change: "Over an infinite field, the least saturated families containing the sections assemble into …".

## C03 — The route of 6.1(d) rescales a CAT(0) space, which the needs line of 6.1 does not list

In the route of 6.1(d) (line 780) the map z ↦ Π_q z multiplies distances by √q, and the preservation of geodesic points is taken from ContinuousRankLatticesAndFiltrationsPartII §1.1 "after rescaling the target metric by 1/√q". §1.1(d) there is stated for a 1-Lipschitz map between CAT(0) spaces that attains the distance; that the rescaled space is again CAT(0) with the same geodesic points is §6.1(b) of that roadmap ("the rescaled space of X by c … is CAT(0), with the same geodesic points"). The needs line of 6.1 (line 782) and the Dependencies paragraph of Layer 6 (line 993) list §§1.1, 4.2 and 7.2 of that roadmap, not §6.1, so an implementer scheduled from the needs line does not see the step.

The smallest change: add ContinuousRankLatticesAndFiltrationsPartII §6.1 to the needs line of 6.1 and to the Dependencies paragraph, and cite §6.1(b) in the route.

## C04 — Two source lines name a file next to the one that holds the statement

A reader who opens the cited file does not find the statement there. In 2.6 (line 366) parts (a)–(c) are located in SF/SaturatedFiltration.lean; that file holds the definition, the monotone-image lemma of (a) and the two filtrations of (b) (AAC26, SaturatedFiltration.lean lines 37–61), while the nonnegativity of the integrated degree in (c) is in SF/PullEqMul.lean (AAC26, PullEqMul.lean line 31), which the same source line cites only "for the rank measures". In 6.2 (line 833) part (f) is located in SF/LimUnderLeMatrix.lean and SF/SqrtBound.lean; the equality case of (f), under exactly the hypothesis "z_a = W and z_b = 0 for b > a + 1", is in SF/PullEqMul.lean (AAC26, PullEqMul.lean line 62), and LimUnderLeMatrix.lean line 60 is the upper bound for a saturated filtration, which is 6.4(b).

The smallest change: in 2.6, "SF/SaturatedFiltration.lean for the definition, (a) and (b), SF/PullEqMul.lean for the rank measures and (c)"; in 6.2, "SF/PullEqMul.lean for (b)–(e) and the equality case of (f)".

## C05 — Three sentences of the manifest's note on AAC26 do not describe the files it cites

The note of the entry AAC26 in `sources.toml` (its `version_note`, line 11) is what a later reader uses to judge reuse, and three of its sentences are out of step with the files.

It says that no identifier or line of the source is reused. Three declaration names of `Suggested.lean` are the source's, in another namespace: `PointData.sections`, `PointData.generatedSections` (AAC26, Data.lean lines 32 and 34) and `PointData.saturatedFiltration` (AAC26, SaturatedHull.lean line 356). No whole line coincides, but four bodies follow the source's term for term on the roadmap's own carriers: `stdMatrix` (Frobenius.lean line 43), `PointData.generatedSections` (Data.lean line 34), `PointData.hull` (Data.lean lines 36–37) and the level index inside `PointData.saturatedFiltration` (Data.lean line 39). The mathematics forces these formulas, and the README's own sentence, that none of the source's machine-made identifiers is used, is true.

It also presents "pullbacks for every additive exponent" and "the jet pairing at every filtration" as what the roadmap states beyond the source. The source has both: the additivity condition and the saturation of pullbacks under it are in LC/ExpandCondition.lean (lines 141–144), which 2.5 itself cites for (b), and the convergence of the jet pairing at every filtration is in SF/PullEqMul.lean (lines 33–36).

The smallest change, in the note only: "Three declaration names (`sections`, `generatedSections`, `saturatedFiltration`) and the bodies of four definitions coincide with the source's; no line is copied", and drop the two items from the list of what the roadmap states beyond the source.

## N01 — The second Check of 5.2 reads literally only in one degree

"For e > ΣR, S(e) contains ∏_v λ_v^(R_v)·w" (line 630) is a form of degree ΣR, so it lies in S(e) only for e = ΣR + 1; for larger e the element is its product with e − 1 − ΣR linear forms. Saying "times a product of linear forms" makes the sentence literal; the conclusion H_e = const W is unaffected.

## N02 — A Check that could be added to 6.1(c)

For q = 2 in the field system, x = (const_1, const_0) and y = (const_0, const_1): at level 1 the right side is the join of W × 0 (from b = 1) and 0 × W (from b = 0), which is W², and equals the left side const_1; no single b gives W². It shows that the convolution of products uses joins and not unions.

## Verified sound

**Elaboration.** `lake env lean` on `packages/HeightsOfFilteredBinaryForms/Suggested.lean`, run from the content repository: 14 warnings, all "declaration uses `sorry`", no error and no other warning. The file has no `variable`, `include`, `set_option`, `lemma`, `#eval`, `#print` or `True` placeholder, no line over 100 characters, and no `sorry` in a definition (15 occurrences of the word: 14 theorem bodies and the docstring). `#check @frobeniusApprox`, `#check @PointData.hull` and `#check @IntegralData.jetDefect` on a copy show every binder of the declarations; the file has no section variables, so none can be lost.

**One-tactic probe.** On a copy, each of the 14 `sorry` bodies replaced by `first | rfl | (simp; done) | infer_instance | (constructor <;> simp; done) | (intros; trivial) | sorry`: all 14 still report `sorry`. No theorem restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems.** From the Summary: interpolation and the rank of sections (1.4, 4.3(b)); the slope inequality with its equality case (6.7(a), (c)), the distance bound (6.8(a)) and two points (6.8(c)); existence of Frobenius limits (7.3(1)), the Lipschitz bound (7.3(4)), superadditivity (7.4(5)), one and two points (7.4(8)); the lower bound for sections (8.2(c)), the defect bound (second clause of 8.3(B)) and the rank jump (8.4). Each is stated in the Lean file. The forms of 8.2 and 8.3(A) for a nontrivial change of integral structure are named in the module docstring as not statable; I checked the reason at the suppliers' heads: the companion file of ArakelovDegreesOnArithmeticGaussianGeometriesPartII declares `changedFiltrationHeight` (D_ν of a filtration) but no changed degree of a subspace of W^ι, and no supplier file declares the local height of LatticeSystemsWithRealScalingAndPlaces §13.1, so the docstring is right.

**Names.** All 47 declarations of the roadmap's own in `Suggested.lean` are named in the README, and every backticked name the README gives as its own is declared there. Library names opened at the pins: Mathlib `Polynomial.homogenize` (Algebra/Polynomial/Homogenize.lean), `MvPolynomial.IsHomogeneous`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Infinite.exists_notMem_finset`, `Filter.cofinite`, `OnePoint`, `add_pow_char_pow` (Algebra/CharP/Lemmas.lean), `PerfectRing`, `frobeniusEquiv`, `Polynomial.expand`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.log`, `ZMod`; Tau Ceti `MvPolynomial.linearSubst` (X_i ↦ Σ_j M_ij·X_j, RingTheory/MvPolynomial/LinearSubst.lean), `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix` (`p.homogSubst n (M * N) = (p.homogSubst n M).homogSubst n N`, a right action), `TauCeti.SpecialLinear.frobeniusBinaryForms`, `TauCeti.SpecialLinear.binaryForms`, `Polynomial.hasseJet_surjective`, `Polynomial.ker_hasseJet_of_pairwise_isUnit_sub`, `Polynomial.hermiteJetEquiv`, `Submodule.saturation`. All exist with the stated content.

**Restated supplier definitions.** The 71 supplier definitions of the Lean file and its one instance were compared, whitespace-normalised, with the companion files of the suppliers at their open heads: each has the body of the declaration of the same name there (65 in ArakelovDegreesOnArithmeticGaussianGeometries, 6 in its Part II, `filtrationPairing` in ContinuousRankLatticesAndFiltrationsPartII).

**Convention of `formSubst`.** `Polynomial.homogSubst` homogenises with X₀^i·X₁^(n−i), applies `linearSubst` and sets (X₀, X₁) = (x, 1); so column j of `formSubst γ e` holds the coefficients of (γ₀₀x + γ₀₁)^j·(γ₁₀x + γ₁₁)^(e−1−j), which is the README's f ↦ f∘γ with f_i the coefficient of X^i·Y^(e−1−i). `PointData.sections`, `jetMatrix` and `IntegralData.jetMap` use it at g⁻¹ and at the adjugate, as 1.2 and 8.1(b) say.

**Adversarial table** (sampled targets, headlines, and the targets of the remarks; values computed by me).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, forms | e = 2, γ = [[1,1],[0,1]] | X·(f₀,f₁) = (0,f₀,f₁); f∘γ = (f₀+f₁, f₁); ev_p(f∘γ) = (f₀+f₁)p₂ + f₁p₁ = ev_(γp)(f) | holds | none |
| Conventions, integer steps | 1_S, const_0, const_(1/2) | m(1_S) = mass + rank S − mass = rank S; const_(1/2) at 1/2 is W, at 1 is 0 | holds | none |
| 1.1 (sampled) | f = X, γ, δ = [[1,0],[1,1]] | (f∘γ)∘δ = 2X + Y = f∘(γδ), γδ = [[2,1],[1,1]]; f∘(δγ) = X + Y | right action, as stated | none |
| 1.2(c), (d) | X₀ = K, X_j = 0, g′ = [[1,0],[1,1]]; l = λ_g | K·Y against K·(X+Y); λ_g·1 ∈ LC(2), 1 ∉ LC(1) | both hypotheses needed | none |
| 1.3(a) | a = (1,1)ᵀ, J = (1 −1), b = (1 0), s = (0,−1)ᵀ | ba = 1, Js = 1, Ja = 0, ab + sJ = [[1,0],[1,0]] + [[0,0],[−1,1]] = 1 | holds | none |
| 1.4 (headline) | k = 0; k = 1; points 0, ∞ with q = (1,1); g₀ = g₁ | k = 0: range and kernel both everything; J(f) = (f₀, (−1)^(e+1)·f_(e+1)), kernel XY·Form_e; equal points: J = (f₀,f₀), kernel rank (e+1)·mass ≠ e·mass | holds; distinctness needed | none |
| 2.1 | l_p·Form_(e−1); (X²+Y²)·Form over ℝ, ℂ | 1·l_p ∈ 𝔞(2), 1 ∉ 𝔞(1) = 0; over ℂ, (X+iY)(X−iY) ∈ 𝔟(3), X−iY ∉ 𝔟(2) = 0 | holds | none |
| 2.2 (sampled) | tautological line in mass 2; family over ℝ; mass 1 | ranks e−1, increments 0,1,1,…, rank 1, degree e−(e−1) = 1, fibre K·p; over ℝ rank max(e−2,0), degree 2, fibre ℝ; mass 1: e − rank ≤ d − 1 | holds | none |
| 2.3(a), (d) | tautological line, g = 1, q = 2, m = 1 | jets₂ = {((0,u₀),(u₀,u₁))}, rank 2 = 2·1; first coordinate 0 gives 0 × K·(0,1) = 0 × jets₁ | holds | none |
| 2.4 | tautological line ∨ const(K·(1,0)) | sum = {(h¹,h²) : Y divides h²}; Y·(0,X^(e−1)) in it, (0,X^(e−1)) not; saturation const W; meet 0 | holds | none |
| 2.5 | q = 2, char 2, tautological line | rank pull(4) = 1+1 = 2, pull(5) = 2+1 = 3, e − rank = 2 = 2·degree; s_r = e−1−r−q(e_r−1) ∈ [0,q) | holds | none |
| 2.6 (sampled) | const(1_S); a ↦ const W (a<0), const 0 (a≥0) | fibre 1_S at every p, ∫degree = 0; second is not left-constant at 0 | holds | none |
| 3.1 (sampled) | T = {s}; F₂, h = XY(X+Y), 𝔞(e) = Form_e × h·Form_(e−3) | one point: equality; rank 𝔞(e) = 2e−3 > e for e ≥ 4 with ev-ranks ≤ 1; (a) at e = 1, three points: 5 ≤ 3 + 2 | (b) needs K infinite; (a) holds over F₂ | none |
| 3.2 | tautological line and const(K·(1,0)) | (a): 2 + 0 = 1 + 1; (b): 0 + 0 + [∞∈T] ≤ 1 | holds | none |
| 4.1 | z_v = 0; one point; const_c | conditions c_j = 0 for j < R_v, rank max(e−ΣR,0)·mass; vanishing order R−c | holds | none |
| 4.3 (sampled, headline) | one point; trivial filtrations; k = 0 | Σ_(j<e+2R) rank z_(R−j) = m(z) + R·mass + e·mass; (e+ΣR)·mass; k = 0: e·mass on both sides (Lean: empty infimum is ⊤) | holds | none |
| 4.4 | one point at 0; trivial; single jumps | ev_p(S(e)) = z_(R−e+1), spec_p = z; ev_P(S(e)) = z_R; spec = const_0; const_(Σc_v) | holds | none |
| 4.5(d) | one point, z = 1_S, R = 1 | S(1) = S, S(2) = S×W, G(1,2) = S×S, rank 2·rank S = rank S(1) + ρ₁ | holds | none |
| 4.6 (sampled) | (g,0,0) against (g,const_1,1); shift by q<0 | levels (const_1)_(1−j) = W; levels z′_(R′−j) = z_(R−j) for every q, E′ being data by hypothesis | holds | none |
| 5.2 (sampled) | one point; trivial filtrations; three points of P¹(F₂) | H_e = const z_(R−e+1); const 0 for e ≤ ΣR, const W after; over F₂ least family above S(4) is const W | holds | N01 |
| 5.4(d) | general integer steps; two lines in mass 2 | ‖y‖² = N²·mass + Σ(2i−1)r_i and Σ_e rank S(e) = Σ(N+i)r_i give the identity; ranks 0,2,4,6: 24 = ‖h‖² + 10 + 12, ‖h‖² = 2 = ‖const_1‖² | holds | none |
| 5.5 | raise one radius | S′(e+1) = λ_v·S(e), H′_(e+1) = H_e, n′ = n + 1 or both 0 | holds | none |
| 5.7(c) | lax map to the graded system of V ⊇ ℓ ⊇ 0 | new ranks 1,2,4,6: 26 − 10 − 12 = 4 = ‖2·1_U‖² > 2 | holds | none |
| 6.1 | Π_q 0; const_0, const_1; q = 2 mixed constants | measure mass·Σδ_i, m = mass·q(q−1)/2; d² = q·mass; convolution at level 1 is W² on both sides | holds | C03, N02 |
| 6.2 (sampled) | const S; const_c; tautological line with 1_L and 2·1_L; window of length 1 with two values | j = Σ rank(S∩z_i) − R·rank S = ⟨1_S,z⟩; (R+c)·rank 𝔟 − R·rank 𝔟 = c·rank 𝔟; j = 1 or 0; J₄ ∩ (L×L×W×W) has rank 3, J = 1 < 2; average ½rank(F∩S₁) + ½rank(F∩S₂) = ⟨1_F,z⟩; raising R keeps j | holds | C04 |
| 6.2(e) | const_c; unshifted rounding | ∫₀¹⌊c+θ⌋dθ = c; disc_(1,θ)(0) = const_(θ−1), average −rank 𝔟/2 ≠ 0 | holds | none |
| 6.3 (sampled) | const(x), const(y); tautological filtration against 1_L | gp = ⟨x,y⟩; ⟨c(s),1_L⟩ = 1 at one point, 0 elsewhere, gp = 0 = rank(𝔟 ∧ const L) | holds | none |
| 6.4(d) | Reshetnyak with x₁ = w, x₂ = w′, x₃ = x′, x₄ = x | d(w,x′)² + d(w′,x)² ≤ d(w′,x′)² + d(x,w)² + 2d(w,w′)d(x,x′) is the stated bound on the four pairings | holds | none |
| 6.5(b) | tautological line, one point, z = 1_L | rank(𝔟(e)∩S(e)) = e−2 or e−1; Φ = −1 or 0 = j − 1 | holds | none |
| 6.6 (sampled) | H_e for one point; e > 2ΣR; e = 0 | Σ_(k>i) rank z_k + i·rank z_i on both sides (i = R−e+1); Σ m(z_v) on both sides; 0 = 0 | holds | none |
| 6.7 (sampled, headline) | one point; tautological filtration, z = 1_L | T(h_E) = ‖z‖²; T = δ − 1 ≤ rank(K·p ∩ L) and ≤ gp = 0, equality iff L = K·(0,1) | holds | none |
| 6.8 (sampled, headline) | two lines, y = 1_(ℓ₃); y = const_(−1); k = 0 | 0 + 0 < 1; 1 + 0 ≤ 1; −Σm(z_v) = −m(h) (equality); (1_(ℓ₁) ∗ 1_(ℓ₂))_1 = W and 0 just above 1, so const_1 | holds | none |
| 7.1 (sampled) | levels; index; non-closed family in char 2; one point | (q·z)_(qR−j) = z_(R−⌊j/q⌋); q⌈a/q⌉ − ⌈a⌉ ≤ q − 1 gives n′(a) ≤ q·n(a/q); {w(XY+Y²)} against {w·XY}; closed family: {h₁∈A₀, h₂∈A₁, h₀+h₂∈A₀} on both sides; (−a)^q = −a^q for q a power of the characteristic | holds | none |
| 7.2(b), (c) | step e; two levels f, f′ | first rows at φ^(−f)N are q^e-th powers of those at φ^(−f−e)N; both sides compared at level f + f′ with factor q^(f+f′) cancelling | holds | none |
| 7.3 | z = const_(1/2); N empty; f = 0 | Fr_f = const_(p^(−f)⌊p^f/2⌋) → const_(1/2); 0; Fr₀ has radius 0 and value 0 | holds | none |
| 7.4 (sampled, headline) | (10) against 5.7(a); two lines | data (g_vγ) sit at γ⁻¹N with fibre h_E(γp), which is (10) for γ⁻¹; ‖const_1‖² = 2 ≤ 4; 0 + 0 ≤ 1 | holds | none |
| 7.5 (sampled) | one point; N = {0,∞} | p^e·z_a on both sides; p^e·z₀ ⊞ p^e·z_∞ = p^e·(z₀ ⊞ z_∞) | holds | none |
| 8.1(b) | point 1, e = 3 | rows (1,1,1), (0,1,2), (0,0,1), largest entry 2 ≤ 4; minor of the points 0 and P is −P | holds | none |
| 8.2 (headline) | full levels; e = 1, ΣR = 1; k = 0 in the Summary | error card κ·log N + 3λ(card ι + 2card κ) = 2ΣR(e−1)log(2H) + 3λ(e+4ΣR); 3λ(5) = 15·log 10; k = 0: both sides 0 up to −3λ(e) | holds | C01 |
| 8.3 (headline) | μ = 1, e = 3; ΣR = 0; μ = 2 | 4·log 2 + 21·log 14 ≈ 58.19 < 90·log 2 ≈ 62.38; log 14 ≈ 2.64 ≤ 4·log 2 ≈ 2.77; log 28 ≈ 3.33 ≤ 8·log 4; 6·log 2H + 84·log 2μ ≤ 90·log 2Hμ; ΣR = 0: 0 ≥ −90e²·log(2He) | holds | none |
| 8.4 (headline) | one point; trivial filtrations | products of levels of equal rank, jump 0; multiples of ∏λ_v^(R_v), jump 0 | holds | none |

**Sources.** All 34 files the README cites are in the cache; I opened the 24 that the sampled sections, the two Layer 8 routes and the remarks cite. The 15 sampled sections against their files (AAC26, line numbers of the named file): 1.1 Frobenius.lean lines 33–36 (the three matrices), TendstoCofinite.lean lines 21 and 29; 2.2 SaturatedFamily.lean lines 55–58, SatTendstoAtTopCiSup.lean lines 22–104, PullEqFam.lean lines 54–71; 2.6 SaturatedFiltration.lean lines 37–62, PullEqMul.lean lines 29–31; 3.1 TendstoCofinite.lean lines 113–125; 4.3 ExistsIdealMvPolynomial.lean lines 151 and 158; 4.6 SubSat.lean lines 23–47, ValueEqZero.lean line 25, SaturatedHull.lean line 338; 5.2 SaturatedHull.lean line 325, OtherEqOfForallGeIff.lean lines 68–71; 6.2 SaturatedFiltration.lean lines 25–28, PullEqMul.lean lines 33–74, SqrtBound.lean line 68; 6.3 SaturatedFiltration.lean lines 63–64, LimUnderLeMatrix.lean lines 27–44, SqrtBound.lean line 72; 6.6 ValueEqZero.lean lines 83–114, StepBound.lean lines 53–65; 6.7 ValueEqZero.lean lines 151–159; 6.8 ValueEqZero.lean lines 164–202, SqEqSqValueNonnegLe.lean lines 20–28; 7.1 PowIdentity.lean lines 39–98, ExpandCondition.lean lines 141–195, ValuationBound.lean lines 33–38; 7.4 and 7.5 AppRangeCondition.lean lines 47–114. Hypotheses agree (the source's hypothesis for 7.4(10) is rank preservation on one-coordinate subspaces, weaker than the README's rank-preserving morphism). Two attributions name a neighbouring file (C04). No locator was flagged by the author as unverified. The terms the README calls the source's (saturated family, saturated filtration, data, sections, Frobenius limit) occur in the files as `SaturatedFamily`, `SaturatedFiltration`, `Data`, `sections` and `frobeniusLimit`.

**Duplication and ownership.** By object, in the roadmaps on main and at the open heads: no roadmap states saturated families of forms, jet pairings, hull families, stacked jet maps or Frobenius limits of placed filtrations (the hits for "Frobenius limit" and "saturated" are the perfectoid and Hodge-theoretic notions the Conventions set apart). Product filtrations (6.1) are stated in no roadmap; the record of the plan's one supplier gap places them in this roadmap as 6.1, which says where they belong. Hermite interpolation over a field is ArithmeticInterpolationDeterminants §§1.1 and 1.2 and Tau Ceti's Hasse jets; 1.4 is kept as the variant with the point ∞ and coefficients in W, and says so. Of the planned roadmaps the README names, HeightsOfFilteredBinaryFormsPartII and PrimePowerFiltrationSystems are on the board; the others are named as planned and own nothing here. The sections HeightsOfFilteredBinaryFormsPartII cites from this roadmap in its accepted design all exist. Ownership against the open pull requests was checked through their heads.

Overlap check: read ArakelovDegreesOnArithmeticGaussianGeometriesPartII, ArithmeticGaussianGeometriesPartII, ArakelovDegreesOnArithmeticGaussianGeometries, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModelsPartII; nothing shared (each hands heights of filtered binary forms to this roadmap; integer steps, fsg filtrations, λ and filtration heights are owned by ArakelovDegreesOnArithmeticGaussianGeometriesPartII and cited here).

**Supplier order.** The dependency check printed `depcheck: 49 roadmaps, 176 edges, 0 problem(s)`: no UPWARD and no CYCLE line. Every supplier is on main (CATZeroSpaces, ArithmeticInterpolationDeterminants, SymmetricPolynomialsAndBinaryForms) or earlier in the merge order. The 41 distinct cited pairs of roadmap and section all exist as headings at the suppliers' heads, and I read each cited statement. The citations of the needs lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 1.2 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products and powers are distinguished |
| 1.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 1.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 1.4 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products and powers are distinguished |
| 1.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products and powers are distinguished |
| 2.1 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms commute with images and preimages |
| 2.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, val = sup; (d) meets distribute over directed joins |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 2.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) is a continuous rank lattice; images commute with joins |
| 2.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with joins and meets |
| 2.3 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, val = sup; (d) meets distribute over directed joins |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 2.3 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) is a continuous rank lattice; images commute with joins |
| 2.3 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with joins and meets |
| 2.4 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, val = sup; (d) meets distribute over directed joins |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 2.4 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) is a continuous rank lattice; images commute with joins |
| 2.5 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products and powers are distinguished |
| 2.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 2.6 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6) |
| 2.6 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 2.6 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint rank measure and rank measure |
| 3.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, val = sup; (d) meets distribute over directed joins |
| 3.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 3.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 4.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6) |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | submodule systems |
| 4.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | marginals, first and mixed moments |
| 4.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 4.4 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6) |
| 4.4 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 4.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 4.6 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 4.6 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | images under monotone rank-preserving maps with f(⊤) = ⊤ |
| 4.6 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms commute with images and preimages |
| 4.6 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families, closed under the four operations |
| 4.6 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with joins and meets |
| 4.6 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a) lax morphisms: monotone, rank-preserving, lax for images and preimages, exact on ⊕ |
| 5.4 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint rank measure and rank measure |
| 5.4 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | marginals, first and mixed moments |
| 5.4 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = ∫(s − t)² dν, M(x, x) = ∫a² dμ |
| 5.5 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 5.7 | ContinuousRankLatticesAndFiltrations §3.4 | yes | yes | images under monotone rank-preserving maps with f(⊤) = ⊤ |
| 5.7 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated families, closed under the four operations |
| 5.7 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with joins and meets |
| 5.7 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a) lax morphisms: monotone, rank-preserving, lax for images and preimages, exact on ⊕ |
| 6.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, val = sup; (d) meets distribute over directed joins |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.1 | yes | yes | L² filtrations, conditions (1)–(6) |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.2 | yes | yes | const_c, 1_S, shift_c, finite-step filtrations |
| 6.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition; (b) shift, dilation, truncation, discretisation |
| 6.1 | ContinuousRankLatticesAndFiltrations §4.2 | yes | yes | joint rank measure and rank measure |
| 6.1 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | marginals, first and mixed moments |
| 6.1 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = ∫(s − t)² dν, M(x, x) = ∫a² dμ |
| 6.1 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c(x); (b) m(x ∗ y) = m(x) + m(y) |
| 6.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products and powers are distinguished |
| 6.1 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §1.1 | yes | yes | (d) 1-Lipschitz maps attaining the distance preserve geodesic points |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §4.2 | yes | yes | (a) norms of ⊞; (b) superadditivity; (d) laws; (f) criterion |
| 6.1 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | Hadamard space, ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed joins, val = sup; (d) meets distribute over directed joins |
| 6.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition; (b) shift, dilation, truncation, discretisation |
| 6.2 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | pairing; (d) ⟨z, ·⟩ is ‖z‖-Lipschitz and geodesically concave |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | Hadamard space, ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (a) pairing of reparametrisations; (d) discretisation; (e) truncation |
| 6.2 | ContinuousRankLatticesAndFiltrationsPartII §8.2 | yes | yes | (c), (d) rank-preserving morphisms preserve joint rank measures |
| 6.3 | ContinuousRankLatticesAndFiltrations §4.3 | yes | yes | marginals, first and mixed moments |
| 6.3 | ContinuousRankLatticesAndFiltrations §5.1 | yes | yes | d² = ∫(s − t)² dν, M(x, x) = ∫a² dμ |
| 6.3 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 6.4 | CATZeroSpaces §1.3 | yes | yes | Reshetnyak quadruple inequality (on main) |
| 6.4 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c(x); (b) m(x ∗ y) = m(x) + m(y) |
| 6.4 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | pairing; (d) ⟨z, ·⟩ is ‖z‖-Lipschitz and geodesically concave |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §4.2 | yes | yes | (a) norms of ⊞; (b) superadditivity; (d) laws; (f) criterion |
| 6.4 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | Hadamard space, ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 6.5 | ContinuousRankLatticesAndFiltrations §1.2 | yes | yes | (c) joint Lipschitz inequality for rd |
| 6.5 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | products and powers are distinguished |
| 6.5 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 6.6 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 6.6 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity, additivity on products, strict monotonicity, matrices do not increase rd |
| 6.7 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 6.8 | ContinuousRankLatticesAndFiltrations §7.1 | yes | yes | the formula of the sup-convolution |
| 6.8 | ContinuousRankLatticesAndFiltrations §7.2 | yes | yes | (a) x ∗ const_c = shift_c(x); (b) m(x ∗ y) = m(x) + m(y) |
| 6.8 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 7.1 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition; (b) shift, dilation, truncation, discretisation |
| 7.1 | ContinuousRankLatticesAndFiltrations §8.1 | yes | yes | (b) layer-cake identities; (d) monotonicity, and x ≤ y with m(y) ≤ m(x) gives x = y |
| 7.2 | ContinuousRankLatticesAndFiltrations §3.3 | yes | yes | (a) composition; (b) shift, dilation, truncation, discretisation |
| 7.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) is a continuous rank lattice; images commute with joins |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §7.2 | yes | yes | Hadamard space, ⊞ = ∗, ⟨x, y⟩ = M(x, y) |
| 7.2 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (a) pairing of reparametrisations; (d) discretisation; (e) truncation |
| 7.3 | ContinuousRankLatticesAndFiltrations §6.2 | yes | yes | completeness of the L² filtrations |
| 7.3 | ContinuousRankLatticesAndFiltrationsPartII §8.1 | yes | yes | (a) pairing of reparametrisations; (d) discretisation; (e) truncation |
| 7.4 | ContinuousRankLatticesAndFiltrations §5.2 | yes | yes | levelwise L¹ bound |
| 7.4 | ContinuousRankLatticesAndFiltrations §6.3 | yes | yes | (a) the levelwise order is closed |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms commute with joins and meets |
| 7.4 | ContinuousRankLatticesAndFiltrationsPartII §4.1 | yes | yes | pairing; (d) ⟨z, ·⟩ is ‖z‖-Lipschitz and geodesically concave |
| 8.1 | ArithmeticGaussianGeometriesPartII §4.1 | yes | yes | (N1)–(N5); (a) red(W^ι) = W^ι; (b) products; (c) preimages; (e) reduced filtrations |
| 8.1 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | arithmetic Gaussian geometries, ldef_ℓ, residue data over F̄_P |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | Arakelov degrees, (D1)–(D8) |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 | yes | yes | D(y); (a) D ≥ 0; (f) integer-step formula |
| 8.1 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes | yes | deg_ν, D_ν; (b) products, deg_ν(W^ι) = 0; (c) trivial change; (d) |
| 8.1 | EntropyProfilesAndGaussianModels §1.1 | yes | yes | coordinate alphabets |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometries §2.1 | yes | yes | Arakelov degrees, (D1)–(D8) |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes | yes | deg_ν, D_ν; (b) products, deg_ν(W^ι) = 0; (c) trivial change; (d) |
| 8.2 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1 | yes | yes | degree of a preimage, s disjoint from supp ν, N ≥ 1 |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1 | yes | yes | D(y); (a) D ≥ 0; (f) integer-step formula |
| 8.3 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.3 | yes | yes | deg_ν, D_ν; (b) products, deg_ν(W^ι) = 0; (c) trivial change; (d) |
| 8.4 | ArithmeticGaussianGeometriesPartII §4.1 | yes | yes | (N1)–(N5); (a) red(W^ι) = W^ι; (b) products; (c) preimages; (e) reduced filtrations |
| 8.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | arithmetic Gaussian geometries, ldef_ℓ, residue data over F̄_P |
| 8.4 | ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.2 | yes | yes | rank jump of a preimage under reduction |

**Needs of the sections.** The section check, run against the content repository's main branch, printed 112 lines, all of one shape, and the count line `sections: 112 finding(s) against 1b5808e0be6e`. No line is `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED`. Each is `UNRESOLVED: … : <Roadmap> §<id>: no roadmap has that name`, for six roadmaps: ContinuousRankLatticesAndFiltrations (84), ContinuousRankLatticesAndFiltrationsPartII (14), ArakelovDegreesOnArithmeticGaussianGeometriesPartII (7), ArithmeticGaussianGeometriesPartII (4), ArakelovDegreesOnArithmeticGaussianGeometries (2) and EntropyProfilesAndGaussianModels (1); for example `UNRESOLVED: TauCetiRoadmap/HeightsOfFilteredBinaryForms/README.md:978: ContinuousRankLatticesAndFiltrations §7.1: no roadmap has that name`. These six are open pull requests that add new roadmaps, earlier in the merge order, and are absent from main; the dependency check, which knows them, reports no problem, and the table above resolves every one of these citations at the open heads. Every one of the 42 sections has a needs line, and no needs line cites its own or a later section, so there is no cycle.

**Completeness.** Every layer ends with Examples and Dependencies; the 42 sentences of the eight Dependencies paragraphs list the same sections and the same supplier sections as the 42 needs lines (compared mechanically; C03 concerns an item missing from both). Every section has a source line. The organisation is the roadmap's own: no layer is named after a source file, and the order is forced by the needs lines (2 needs 1; 3 needs 2.4; 4 needs 1.2 and 1.4; 5 needs 4.3 and 4.5; 6 needs 5.4; 7 needs 6.8; 8 needs 4.1 and 5.4). No LaTeX delimiter, no pull-request number, no machine path in the five files. `metadata.toml` has `topic = "math.NT"` and `core = true`, which fits a number-theory roadmap. `additions.json` has one record, the plan's gap on product filtrations, with this roadmap as supplier and 6.1 as id, and no unit file, as the rule for a section of the roadmap's own asks; 6.1 states it for every finite-mass system and says that it belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 8. The README states no gap.

Downstream use: the slope inequality 6.7(a) (from the Summary and the planned Part II), 8 clauses: K infinite → Mathlib `Infinite`; finite-mass system → ContinuousRankLatticesAndFiltrations §10.1; data E → 4.1; saturated filtration c of forms → 2.6; total jet pairing → 6.2, 6.4, 6.5(c); integrated degree → 2.6; pairing → ContinuousRankLatticesAndFiltrationsPartII §7.2; fibres c(p), h_E(p) → 2.6, 5.4. In Lean: `PointData.totalJetPairing_sub_integratedDegree_le`, which elaborates with no hypothesis beyond the README's.

Downstream use: Frobenius limits with their laws 7.3(1), (4), 7.4(5), (8) (from the Summary and PrimePowerFiltrationSystems), 7 clauses: K infinite perfect of characteristic p → Mathlib `PerfectRing`, `CharP`, `Infinite`; N a finite set of points → Mathlib `OnePoint`, `Finset`; filtrations z_v → ContinuousRankLatticesAndFiltrations §3.1; approximants → 7.2 (through 5.4 and §3.3 there); convergence in d → ContinuousRankLatticesAndFiltrations §§5.1, 6.2; pairing → ContinuousRankLatticesAndFiltrationsPartII §7.2; box sum → ContinuousRankLatticesAndFiltrations §7.1. In Lean: the four declarations of Layer 7 elaborate; the limit is not named, and its laws are stated for every limit of the approximants.

Downstream use: the master inequality 8.2(c) and the bounds 8.3 (from the Summary and the planned Part II), 9 clauses: arithmetic Gaussian geometry → ArithmeticGaussianGeometriesPartII §5.1; Arakelov degree → ArakelovDegreesOnArithmeticGaussianGeometries §2.1; integral data, H → 8.1; k ≥ 1, e ≥ 1, finite set of primes → the statement; D → ArakelovDegreesOnArithmeticGaussianGeometriesPartII §3.1; co_e, Λ_E, S(e) → 4.1; δ_P(e) → 8.2 through ldef of ArithmeticGaussianGeometriesPartII §5.1; λ → ArakelovDegreesOnArithmeticGaussianGeometriesPartII (Conventions); the inequality → §4.1 there. In Lean: `IntegralData.master_le_deg_sections` elaborates, with `[Nonempty ι]` for k ≥ 1 and `[DecidableEq ι]` for the block matrix, a detail of representation. Two further statements written against the file's definitions on a copy, superadditivity 6.8(b) and the first moment 5.4(d), elaborated without any new definition.

## Not verifiable

- The two source lines of 7.2 and 7.3 that cite BSF/TendstoFinsetSumOnePoint.lean, PLC/OneCoordSub.lean and PLC/DetNeZeroOnePoint.lean, and those of 8.1–8.4 that cite FH/TruncTerm.lean, FH/EHp.lean, FH/LogDegCondition.lean, MDD/ScalarColumnImage.lean and LDP/HpSumLeSum2.lean: the files are in the cache, but these sections were outside the sample and I did not open them; the statements of 7.2, 7.3 and Layer 8 were checked by computation and against the suppliers.
- Whether the Summary's sentence of C01 fails on some arithmetic Gaussian geometry: no concrete geometry with computable defects is at hand.
- The licence of the source: the manifest records Apache-2.0; I did not open the repository's licence file.

Automatic checks set aside as false positives: the 112 `UNRESOLVED` lines of the section check, of the single shape `<Roadmap> §<id>: no roadmap has that name`, for the six supplier roadmaps that are open pull requests and not on main; each citation resolves at the supplier's open head (table above).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` defines `PointData.sections`, `PointData.generatedSections`, `PointData.hull`, `PointData.saturatedFiltration` and `stdMatrix` with the shapes, and three with the names, of AAC26 SaturatedFamilies/Data.lean, SaturatedHull.lean and Frobenius.lean (repository AndrewVSutherland/alpoge-anon-claude; the manifest records Apache-2.0).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2672457bd159f05be6b5672f99ed06895b05ae6e", "job": "REV-PKG-HeightsOfFilteredBinaryForms", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
