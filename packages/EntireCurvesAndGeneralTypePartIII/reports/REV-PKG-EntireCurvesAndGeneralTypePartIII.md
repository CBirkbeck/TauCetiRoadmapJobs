<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38840#issuecomment-7849986950 -->
Review (claude) of dcb241a

Verdict: accepted

**Source independence:** 31 passages compared with 2 sources, none shared (the AAC26 files are Lean code without prose; the three DemaillyCADG passages share no run of more than four words with the README); largest share AAC26, 41 of 44 locators; contents compared with AAC26 (its step list and folders): independent — Layers 13–16 take steps 4–29 in an order the dependency lines above force, with (6) before (5), and Layer 12 joins steps 54–58 to definitions of its own.

**Research link:** the layers supply the pluripotential and L² analysis of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026), using Hörmander's weighted L² estimates and the Bochner–Kodaira–Nakano inequality as in Demailly (2012). Rests on the README's Summary and on AAC26 and DemaillyCADG as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and importance tests: all headlines, (4), (58), (19), (21), (29), and the central notions are carried by the unrefereed Alpöge–Anonymous–Claude development (repository read). Field: mathematics (several complex variables). DemaillyCADG, an author's manuscript, is cited for classical forms only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every sampled statement, every step number and every proof-file locator was read in the source and agrees with the README; the two locators the author marked as unread were read and hold; every Check and worked example I recomputed is true; `Suggested.lean` elaborates with `sorry` as its only warning and none of its five theorems closes with one tactic. There are three small corrections and two format notes, none blocking. One matter of process is left to the human reviewers: the base roadmap of the family, which this package cites throughout, exists so far only as a board design.

## C01 — The README and the manifest say that two proof files of the development cannot be read, and both can

A reader of (14) and (26) is told that the proofs they point to were never opened, and the sentence names a tool of the project rather than a place in the source. The route of (14) ends "a file of the development the sources service does not read; the statement is read in Space.lean" (line 416), the locator of (26) says the same of NormIdentityKey.lean (line 635), and the `version_note` of AAC26 in `sources.toml` repeats it for both. Both files are readable from the repository's page for the file at the cited commit: PlurisubharmonicWeights/DifferentiableOnConstHM.lean proves the implication that gives step 14 (its last theorem, `differentiableOnConstHM`, of the type that the step list gives to step 14), and PlurisubharmonicWeights/NormIdentityKey.lean proves the one that gives step 26 (`normIdentityKey`); neither contains `sorry`. So both locators are right.

The smallest change: delete the clause in both places, leaving "(AAC26, Space.lean, step 14; proof in AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean.)" and "(AAC26, EqnRoot.lean, step 26; proof in AH/PlurisubharmonicWeights/NormIdentityKey.lean.)", and drop the matching sentence from the manifest's note.

## C02 — The Examples of Layer 16 say that the double cover shows the role of e in (26), and for the double cover e = 0 works

The last bullet of the Examples of Layer 16 (line 707) offers "the double cover P = t² − ξ with Δ = 4ξ and the crossing cover P = t(t − ξ) with Δ = ξ², which show the role of e in (26)". Only the second does. For P = t² − ξ let h be holomorphic on Z with polynomial growth, and put A(ξ) = (h(ξ, t) + h(ξ, −t))/2 and B(ξ) = (h(ξ, t) − h(ξ, −t))/(2t) for t² = ξ ≠ 0. Both are well defined and holomorphic on ℂ ∖ {0}; A is bounded near 0, and |B| ≤ C·|ξ|^(−1/2) near 0, so ξ·B → 0 and the singularity is removable. Both are entire of polynomial growth, hence polynomials, and h = A + B·t on Z.pts: no power of Δ is needed. In the layer the double cover is used in the Checks of 16.1, for a function holomorphic on Z that is not a function of ξ alone.

A wording that is true: "The double cover P = t² − ξ with Δ = 4ξ, on which t is holomorphic on Z and not a function of ξ (16.1) and on which (26) holds with e = 0; and the crossing cover P = t(t − ξ) with Δ = ξ², on which e = 0 fails (16.3)."

## C03 — The manifest says that only the notation pts and the name Cone are reused from the development, and the README and the Lean file reuse more

The `version_note` of AAC26 in `sources.toml` ends "Apart from the notation pts and the structure name Cone, no identifier or line of it is reused". The Conventions of the README (Sources, line 28) say, correctly, that the restated structure `Cone` also keeps the development's field names for the equations and the smoothness condition. In `Suggested.lean` the fields `eqn` and `smooth` of `Cone` carry the development's names, and the type of `smooth` is the development's expression with its gradient abbreviation unfolded (AAC26 Cone.lean lines 18–26). The two descriptions of the same fact should agree, since a reader of the manifest relies on that note for the licence.

The smallest change: make the manifest's sentence say what the README says ("Apart from the notation pts and the restated structure Cone, with its fields for the equations and the smoothness condition, …").

## N01 — Three needs lines are incomplete or absent

Section 16.1 has no needs line although its bullets use EntireCurvesAndGeneralType §6.2(a)(ii), 12.2(d), 13.1(b) and (4); 14.4(a) has none. The needs line of (21) omits 12.1(a) and 12.1(c), which its statement uses, and that of (27) omits 12.1(a), which step 1 of its route uses. The second Check of (19) uses EntireCurvesAndGeneralType §3.2(c) (normal families), which the needs line of (19) could list as used by the Check only. The layer Dependencies already carry all of these.

## N02 — The last bullet of Downstream consumers lists statements of Layers 15 and 16 under "the statements of Layers 12–14"

The bullet (line 717) opens "The statements of Layers 12–14 are general facts of pluripotential theory" and then lists (21), (20), (26) and (28). "Layers 12–16" or a split of the sentence would match the list.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EntireCurvesAndGeneralTypePartIII/Suggested.lean` from the content repository: exit 0, five warnings, each "declaration uses `sorry`" (lines 252, 283, 295, 330, 358). No `set_option`, no `lemma`, no sorried data, no `#eval`; 13 Mathlib and 2 `TauCeti.*` imports, all present at the pins.

**Signatures.** `#check @name` on the five theorems, elaborated once; each elaborated type compared with its README statement. Nothing lost: every hypothesis is an explicit binder (`1 ≤ n`, `IsOpen U`, `C.IsCurvatureField K`, `0 < l`, `0 < r`, `0 < c`, `0 ≤ a`, `X 0 = C (Δ^e)`), the quantifier order of (19) is ∃ C ∀ R ∀ v, that of (29) is ∀ C ∃ τ ∃ E ∀ᶠ m, as the README states.

**Padding probe.** Each of the five sorried theorems tried with `first | rfl | (simp; done) | infer_instance | trivial | (exact?; done)` on a copy: all five fail (`exact?` could not close the goal). None restates a definition, mirrors a Check or treats a boundary case.

**Headline theorems.** From the Summary: (4) the two forms agree; (58) the viscosity bound of the envelope; (21) the bump property; (29) polynomials with growth bounds. All four are stated in `Suggested.lean`, with (19), on which (21) rests. The module docstring says every headline is statable; that is so.

**Names.** All 97 backticked identifiers of the README resolved: 36 are declarations of `Suggested.lean` (all declared, with the names the README gives), the others are library declarations opened at the pins, among them: `TauCeti.re_leviForm_apply`, `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_re_eq_zero` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`); `TauCeti.toMatrix₂_leviForm` (`TauCeti/Analysis/Complex/Wirtinger/LeviForm.lean`); `TauCeti.addHaar_image_criticalPoints_eq_zero` (`TauCeti/Analysis/Calculus/Sard/OutermostStratum.lean`; hypothesis `finrank E − finrank F + 1 ≤ n`, as the route of (54) uses it); `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`; any finite-dimensional real inner product space, any centre and radius); `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn`; `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (finite-dimensional values); `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq`; `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`; `Matrix.det_gram_sum_smul` (`det gram(U·v) = ‖det U‖²·det gram v`); `TauCeti.SubharmonicOn` (continuous, ball averages for arbitrarily small radii, as the scope paragraph says); `TauCeti.exists_contDiffOn_delBarCoeff_eq_of_polydisc`; Mathlib `DiffContOnCl.circleAverage`, `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow`, `upperSemicontinuousOn_iInf`, `measureSpaceOfInnerProductSpace`, `Vitali.exists_disjoint_subfamily_covering_enlargement_ball`, `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`. `TauCeti.re_leviForm_apply` holds with no smoothness hypothesis, so `lev` equals the development's second-derivative expression for every function, including at points of non-differentiability.

**Sources: the sample.** For each sampled target the statement was set beside the definition of the source, and the proof file was opened to confirm that its final theorem is the implication giving the step.

| target | read at | agrees? |
| --- | --- | --- |
| 12.1(a), (b), (c) | AAC26 Space.lean lines 26–27, 48–49, 51–52 | yes |
| 12.4 (54) | Brody.lean lines 22–24; Shift.lean, final theorem | yes; step 54 is field 54 |
| 12.5 (55), (56) | Brody.lean lines 26–32; FormHeightToCone.lean, FormHeightPts.lean | yes; the hypothesis of (56) with φ_min is the source's "for every η some supersolution is below ψ + η" |
| 12.6 (58) | Brody.lean lines 38–43; AnalyticStepProofs/SpaceField.lean; Cone.lean line 108 for the infimum in ℝ | yes; (i) and B(t, r) ⊆ U are additions the README declares |
| 13.1(a), (b) | Space.lean lines 29–33 | yes |
| 13.3 (6) | Space.lean lines 96–100; VolumeBall.lean | yes for the unit ball of ℝ^d; the general ball and the sphere clause are the README's, proved in its route |
| 13.4 (c), (5) | Space.lean lines 54–57, 91–94; ExistsSpaceHball.lean | yes |
| 13.5 (7), (8) | Space.lean lines 102–107; EqZeroOrPosBBound.lean, HdetMatrix.lean | yes |
| 13.6 (9) | Space.lean lines 109–111; HconvBall.lean | yes (r/2, r/100, 10s) |
| 14.1 (10) | Space.lean lines 113–114; BallBoundToNNReal.lean | yes |
| 14.2 (11), (12) | Space.lean lines 116–128; ContDiffHasCompactSupport.lean, HbasicHsupp.lean; DemaillyCADG VII Th. 1.2 (printed p. 330), (2.1) (p. 332), VIII (4.2) (p. 370) | yes |
| 14.4 (a), (14) | Space.lean lines 134–144; DifferentiableOnConstHM.lean; DemaillyCADG VIII Th. 1.2 (p. 364, introduced there as the abstract existence theorem), Th. 4.5 and its proof (p. 371), §6 (p. 376, the three-weights technique named and attributed) | yes |
| 15.2 (19) | Space.lean lines 158–161; ExpENNReal.lean | yes |
| 15.4 (a), (21), (22) | Space.lean lines 168–179; HlengthBall.lean, BallNonnegToNNReal.lean | yes |
| 16.6 (29) | EqnRoot.lean lines 86–92; TotalDegr.lean; the implications in ConeConditionPtsConditionCondition.lean | yes |

Beyond the sample: all 27 step numbers of the README ((4)–(17), (19)–(22), (25)–(29), (54)–(56), (58)) were checked against the field order of AnalyticStepProofs/BirationalData.lean; all are right. (15) and (16) are stated with the constant 1 where the development has 2, and (17) in an explicit form; the README says so in each place and its routes prove the stronger forms.

**Adversarial pass.**

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| Conventions | λ(B(y,s)); ∫_𝔻 G; g = conj z; Lev of \|z\|² | (πs²)^n; (2/π)·2π·∫₀¹ r·log(1/r) dr = 4·¼ = 1; ∂̄g(v) = conj v, ∂g = 0; Lev = \|v\|², trace n | true |
| 12.1(b) | n = 0; c ≤ 0; n = 1 | det of the empty matrix 1, sum 0 ≥ 0; no M qualifies; inf over \|m\|² > 1/c of \|m\|²·Lev ≥ 1 ⟺ Lev ≥ c | true |
| 12.1(c), Check | w = \|z\| | Lev = 1/(4\|z\|) ≥ c ⟺ \|z\| ≤ 1/(4c); at 0, Dψ(0)(±x) ≥ \|x\| impossible; from below ψ = 0 gives Lev 0 < c | true; the Check separates the two sides of contact |
| 12.2(d)(i) | W = diag(2, ¼), c = 1; W = I; c = 0; zero eigenvalue with n = 1 | \|det M\|² = 0.4·3.2 = 1.28, trace 0.8 + 0.8 = 1.6 < 2; trace ≥ n·\|det M\|^(2/n) > n; left side vacuous; trace 0 < 1 with \|det M\|² → ∞ | true, both directions |
| (54) | C = ℂ², f = \|y₁\|²/\|y\|²; n = 0, G = y₁y₂ | critical values 0 and 1, so c ∉ {0, −1}; c ∉ {−a₁, −a₂} | true |
| (55) | φ = 2, ψ = 1, δ = 3; the three regions of step 5 | χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w·log 2, 1); λ ≤ ε: Lev χ ≤ Lev φ + 2εB·FS with 2εB ≤ ε₁; λ ≥ 1 − ε: ψ − φ ≤ η/4 so y ∈ K, χ ≥ ψ − 3ε₂/4; middle: λ(1 − λ) ≥ 3ε/4, sum < B·F₀ − (ε/2w)·m₀ < 0 | true |
| (56) | y = e₁; ψ = γ, δ = 3; steps 3–4 | d = \|z₂\|²/\|z\|²; γ/2 is below; ψ′ ≥ ψ + σr₁ − 4ε ≥ ψ + 4ε > χ₀ + 2ε on the shell, φ(y) ≤ ψ(y) − 3ε | true |
| (58) | χ(t) = (1, t); step 2 | Gram = (1 + \|t\|²) − \|t\|² = 1, c = 1/(2e^D(1 + \|t\|²)²); Gram of the witness = \|det M\|²·Gram(F_χ) > Gram/c > e^D·\|y\|^(2(n+1)) ≥ e^(−φ′(y))·\|y\|^(2(n+1)); Σω = Σ Lev(ψ; s; M_j) < n | true; hypotheses of (56) met |
| 13.1(e), Checks | w = \|z₁\|² − ½\|z₂\|² | Laplacian 4 − 2 = 2, Lev(e₂) = −½, circle mean w(y) − ½ | true; excludes the Laplacian-only variant |
| (4) | n = 0; Ω = ∅; ψ_K for n = 2; step 4 | both sides hold; both hold; Levi matrix diag(−ε, K), Laplacian 4(K − ε); on \|u\| = ρ the value is below w(y) − Re p(0) for K large, limit gives w(y) − Re p(0) ≤ ε | true |
| (6) | E = ℝ: \|x\| and −\|x\|; \|x\|² on ℝ^d; dim 0; a ball touching the sphere | 0 ≤ ½; ψ = −Kx² touches with Δψ = −2K, and 0 > −½; 0 ≤ d/(d + 2); both sides w(c); interior of B(x, t) lies in the open ball, so the hypothesis applies | true |
| (5) | w = \|z\|²; a mollifier with first moment a ≠ 0; n = 0 | w_s = \|y\|² + s²m₂; at y = −a, w_s − w = −2s\|a\|² + s²m₂ < 0 for s < 2\|a\|²/m₂; ρ = 1 on a point | true; circling is needed |
| (7) | w = c^(1/n)\|z\|²; step 2 | Levi matrix c^(1/n)·I, det c, unchanged by mollification; ball mean − value = t²ΔU(0)/(4n + 4), ΔQ = 4n | true |
| (8) | H = diag(t, 1/t), c = 1 | Λ = t + 1/t, bound t/(t² + 1) ≤ 1/t; exponent 0 would claim 1/t ≥ 1 | true |
| (9) | w = \|z\|²; w = \|z\| at 0; step 4 | w_s − w = m₂s² ≤ s², trace 1; s·m₁ > Λs² for s < m₁/Λ; bounds n·π^n·‖ρ‖_∞·Λ₀·s² and (121π)^n·‖ρ‖_∞·Λ₀ | true |
| (10) | k = κ(\|z\|²/16 − 1); k = max(log(\|z\|²/16), −κ); route constants; n = 0 | ≤ π·e^κ; 16π + 16π(κ − 2·log 4); ∫_(B_e(0,2))(−u_y) ≤ 4^n(9π)^nκ/α = 1 for κ = α/(36π)^n; e^(−k(0)) ≤ e^κ | true; κ small is needed |
| (11) | φ = 0, n = 1; φ = a\|z\|², α = e^((a−c)\|z\|²) | ∫\|∂α\|² = ∫\|∂̄α\|²; left aπ/(2c − a), right c²π/(2c − a)², i.e. (c − a)² ≥ 0; with the wrong sign the right side vanishes at c = 2a while the left is π/3 | true; sign pinned |
| 14.4(a), (14) | g = conj z, φ = \|z\|²; the three weights | F = 1 admissible, ½ not; T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ·f_j), ∫Lev(φ₀; f)e^(−φ) ≤ 2‖T*f‖² + ‖Sf‖², ‖u‖² ≤ 2∫F·e^(−(φ−2ψ)); Check: π ≤ 2π | true |
| (15), (16) | Ω = ℂ, φ = \|z\|², g = conj z | conj z ⟂ holomorphic functions, minimum ∫\|z\|²e^(−\|z\|²) = π = ∫F·e^(−φ) | true; the constant 1 is sharp |
| (17) | v = \|z\|²; v = (Re z)² | P = \|y\|², ∂̄P(u) = y·conj u; P = y·Re y, Λ = ½, \|∂̄P(u)\| = \|y\|\|u\|/2 | true |
| (19) | v = l\|z\|², n = 1; rate β > l; Λ < l | c² = l/(π(1 − e^(−l))), integral 1, decay e^(−l\|y\|²); limit entire with bound e^((l−β)\|y\|²) → 0, so 0, against ∫ ≥ 1; no v exists, statement vacuous | true |
| (20) | G the closed unit disc; G a point; route constants | k·s² ≈ π/36; k ≤ 1, k·s² → 0; θ·λ(B_e(x, 6√n·s)) < (ε²s²/4)^n < (πε²s²)^n | true; c is fixed before ε |
| 15.4(a) | w = 0 on a disc, C = 1; C = 0 | ∫\|∂̄g\|² = ¼∫\|∇g\|² ≥ (j²/4)·τm·∫\|g\|², so C < 4/j² ≈ 0.69; k = 0 allowed | true; the definition is not satisfied by every weight |
| (21) | w = \|z\| + \|z\|²; w = \|z\|²; steps 3–5 | Lev = 1 + 1/(4\|z\|) ≥ 1, Lev(w_s; 0) → ∞, 0 ∉ G; rescaled Levi form m·s² = σ²; k(a) ≥ −(1 + 64n)Λσ² ≥ −κ, support τm(Rs/2)² ≤ ¼, count c₀m^n/(σR)^(2n) ≥ (C + 1)τm^n | true |
| (22) | ψ = Re(a·z); ψ constant | remainder 0, same ratios; same g_i; in general the ratio grows by at most e^(nK) | true |
| 16.1 | P = t, Δ = 1; P = t² − ξ | 1 = 0·P + 1·∂_tP, ρ_a = (2 + \|ξ\|²)^(−a²); 4ξ = −4P + 2t·∂_tP | true |
| (25) | Lev ℓ at ξ = (1, 0) | e₁: ¼ = \|v\|²/(1 + \|ξ\|²)²; e₂: ½; C = c₁/ρ_min from fibres of area ≤ π | true |
| (26) | P = t(t − ξ); P = t² − ξ | (2t − ξ)² = 4P + ξ², h = t/ξ needs s₁ = 1/ξ, Δ·h = ξt; e = 0 suffices (C02) | theorem true; one example sentence imprecise |
| (28) | trivial cover, h = ξ^q, w = j·ℓ | L² ⟺ j > q + 1; E′ = a² + 2na″² + E·deg Δ | true |
| (29) | trivial cover, w = a·ℓ; a = b = 0; C = 0 | det of the Levi matrix a^n(1 + \|ξ\|²)^(−(n+1)); binom(D + n, n) ≥ (ma)^n/n! ≥ Cτm^n for τ ≤ a^n/(C·n!); hypothesis impossible (bounded psh on ℂ^n is constant, a constant has no determinant bound); k = 0 | true; not vacuous for a > 0 |

**Definitions determine their object.** `DetGeAt` with rows or with columns: the same condition, transposition being a bijection of matrices with the same determinant. `polydisc`: `0 ∈ polydisc 0 1` in ℂ¹ proved by `simp` on a copy; the sup norm, not the Euclidean one, as (19) and 15.4(a) need. `IsClassP`: the development's definition verbatim in content. `Cone.envelopeWeight` uses the real part of the infimum, 0 where it is infinite, as the development does; conclusion (i) of (58) makes the value irrelevant on χ(U). The restated carriers (`Cone`, `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame`, `fsLength`, `gramDet`, `lev`, `hermForm`, `Cone.IsCurvatureField`, `IsScaleInvariant`, `omega`, `potential`, `Cone.IsSupersolutionAt`, `Cone.IsSupersolution`) are token for token those of the `Suggested.lean` of EntireCurvesAndGeneralTypePartII, in another namespace: no fully qualified name is declared twice.

**Supplier citations.** SingularHermitianMetricsAndL2Methods, PDE and FiniteDifferenceStabilityAndMethodOfLines were read on main; EntireCurvesAndGeneralTypePartII in its package on the board (the latest text of its branch); EntireCurvesAndGeneralType in its design on the board (see the note to the human reviewers).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 12.1(c), 13.1(b), (6) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | yes | yes | subsolutions relative to a set K, F nonincreasing in the Hessian, F ≤ 0 at a local maximum of u − φ |
| 12.3(e) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | yes | yes | invariance of the infimum; (43)(i) gives a constant supersolution for n ≥ 1 |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), (iv), (v), (vi), 4.5 | yes | yes | compact slice, scaling, frames through points, charts, local surjectivity; scale-invariant functions smooth off 0 |
| (55) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.3; EntireCurvesAndGeneralType §§4.3(b)(i)–(iii), 4.5(d)(ii) | yes | yes | (43)(iii) both parts, (43)(iv) with the bound on T_y; the fields σ_i; the bound by FS |
| (56) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3; EntireCurvesAndGeneralType §§4.3(b)(i), (iii), 4.5(d)(ii) | yes | yes | as for (55) |
| (58) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b); EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii), 4.6(f) | yes | yes | 4.2(a) keeps the label for Gram(MB) = \|det M\|²·Gram(B); 4.6(f) asks only that F_χ(t₀) be independent |
| 13.1(d) | SingularHermitianMetricsAndL2Methods §0.1; PDE §3.2a | yes | yes | the chart form by complex lines; subharmonic by sphere means of upper semicontinuous functions |
| 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b) | yes | yes | (i), for u of class C² near the closed disc |
| 13.3, (6) | PDE §3.2a | yes | yes | the sphere-mean definition |
| 14.1, (10) | SingularHermitianMetricsAndL2Methods §1.2 | yes | yes | the uniform statement, Euclidean balls, n ≥ 1 |
| 14.5, (15), (16) | EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1, 3.8 | yes | yes | §3.8 has constant 1 and the norm sup \|Σv_kξ̄_k\|²/Σθ_jk̄ξ_jξ̄_k, the README's \|∂̄g\|² over Lev; §0.3(a) asks u ≢ −∞ |
| 15.2, (19) | EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§3.7, 3.8 | yes | yes | §3.7(a) with the constant n!/(π^n r^(2n))·e^(Ar²) |
| (25) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a), 6.2(b) | yes | yes | Ω ⊆ ℂ × ℂ^n, r, a with \|s − r\| ≤ 1 and the discs \|s − t\|² < ρ_a |
| (26), (27), (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1, 6.2(a) | yes | yes | (a)(i) a point, (a)(iii) the branch on B(ξ₀, ρ_a(ξ₀)), \|t₀\| ≤ (2 + \|ξ₀\|²)^a, \|Δ(ξ₀)\| ≤ 2\|Δ(ξ)\| |

**Supplier order.** The dependency check prints `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`: no UPWARD and no CYCLE line. The merge order lists EntireCurvesAndGeneralTypePartII directly before this roadmap. No `gap:` token, no "must provide" line; `additions.json` is empty and nothing is added to a supplier. No citation on a needs line or in a Dependencies paragraph is in a form the tools misread: every list of another roadmap's sections carries the roadmap's full name and `§§`.

**Duplication.** By object, in the pinned libraries: no plurisubharmonic function in disc or viscosity form, no viscosity condition for the complex Monge–Ampère determinant, no circled mollifier, no weighted L² estimate for ∂̄ (the pins have the Levi form, pseudoconvexity through exhaustions, the smooth ∂̄-lemma on polydiscs, continuous subharmonic functions and the real Monge–Ampère viscosity notion, each named and delimited in the scope section). In the roadmaps on main and at the open heads: searched for viscosity with plurisubharmonic or Monge–Ampère, circled mollifiers, peak functions or sections, Weyl's lemma for ∂̄, the three-weight method, uniform integrability of plurisubharmonic exponentials. The scope paragraph's statements about its neighbours were each read where they point: ComplexHessianEquations (its exclusions name viscosity solutions and Bedford–Taylor theory), HamiltonJacobiAndConservationLaws (second-order viscosity equations outside), PDE (viscosity solutions outside; §3.2a), SingularHermitianMetricsAndL2Methods (§§0.1, 0.3, 0.3a, 1.2, 3.1, 3.2, 3.7, 3.8, 3.8a, 9.1 exist with the subjects given), ComplexKahlerGeometry §3.5, PseudoholomorphicCurveAnalysis §3.2. (11), (15) and (19) are the kept variants the scope section declares, each with its one-clause difference. Nothing overlaps; none of the open pull requests changes this roadmap or drops an id it cites.

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexHessianEquations, OptimalControlAndHamiltonJacobi, HamiltonJacobiAndConservationLaws, PDE; nothing shared (plurisubharmonic functions with values in [−∞, ∞), Skoda's theorem and Hörmander's estimates: SingularHermitianMetricsAndL2Methods, cited; the disc and viscosity forms, the determinant bound in the viscosity sense and the bump property: this roadmap; first-order viscosity solutions: the two Hamilton–Jacobi roadmaps, not used).

**Completeness.** Every theorem has its hypotheses and a locator or is marked as the roadmap's own with a complete route (12.2(d), 13.1(d), 13.1(e)); every layer ends with Examples and Dependencies; the layers are named by their mathematics. The order 12 → 13 → 14 → 15 → 16 is forced: 13.1(b) and (7) need 12.1 and 12.2(d); (10) and (16) need 13.1(d); (21) needs (4), (5), (7)–(10) and (19); (25) and (27) need (16), (21) and (22). No machine path, pull-request number or date in the README or the Lean file.

Downstream use: (58) as the fourth part will apply it, 9 clauses: cone with a curvature field → EntireCurvesAndGeneralType §§4.1, 4.4 (`Cone`, `Cone.IsCurvatureField`); frame F_χ(t) through χ(t) → §4.1 (`frameOf`, `Cone.IsFrame`); χ, g holomorphic with g ≠ 0 → Mathlib; supersolutions at level δ → EntireCurvesAndGeneralTypePartII §8.2(a); their infimum → §8.2(b) (`Cone.phiMin`); the local lower bound → hypothesis; the weight → `Cone.envelopeWeight`; class P → 12.1(a); det ≥ c in the viscosity sense on a polydisc inside U → 12.1(c). A scratch statement deriving `BranchedCoverData.HasLocalDetBounds w` from (58) on every branch elaborates with the term `(Cone.envelope_viscosity_bound hn C K hK δ U hB.1 χ g hχ hg hf hg0 hb).2`: the conclusion of (58) has exactly the shape of the hypothesis of (29), with no extra instance or hypothesis.

Downstream use: (29), 8 clauses: branched-cover data → EntireCurvesAndGeneralType §6.1 (`BranchedCoverData`); X with X₀ = Δ^e and \|X/Δ^e\|² → §6.1 (`quotNormSq`); local determinant bounds along the branches → 16.1(b)(ii); the upper bound on w → hypothesis; the count C·τ·m^n → (27) through (21), (22), (25); t-degree below that of P → (26); the growth bound → (28); linear independence over ℂ → (27) and Δ ≠ 0 on Z.pts.

Downstream use: (21), 5 clauses: class P → 12.1(a); bounded → hypothesis; det ≥ c in the viscosity sense → 12.1(c); polydisc → Conventions (`polydisc`); the bump property → 15.4(a) (`HasBumpProperty`). A scratch corollary extracting the count from `hasBumpProperty_of_detGeViscosity` elaborates.

Source independence: 31 passages compared with 2 sources, none shared (the AAC26 files are Lean code without prose; the three DemaillyCADG passages share no run of more than four words with the README); largest share AAC26, 41 of 44 locators; contents compared with AAC26 (its step list and folders): independent — Layers 13–16 take steps 4–29 in an order the dependency lines above force, with (6) before (5), and Layer 12 joins steps 54–58 to definitions of its own.

Research link: the layers supply the pluripotential and L² analysis of the theorem "no entire curve on the punctured cone implies general type" as formalised by Alpöge–Anonymous–Claude (2026), using Hörmander's weighted L² estimates and the Bochner–Kodaira–Nakano inequality as in Demailly (2012). Rests on the README's Summary and on AAC26 and DemaillyCADG as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics, personal-mathematics and importance tests: all headlines, (4), (58), (19), (21), (29), and the central notions are carried by the unrefereed Alpöge–Anonymous–Claude development (repository read). Field: mathematics (several complex variables). DemaillyCADG, an author's manuscript, is cited for classical forms only.

## Not verifiable

- The proofs inside the development's files were not re-derived line by line; for each cited proof file I confirmed that its final theorem has the type of the implication giving the step and that the file contains no `sorry`.
- EntireCurvesAndGeneralType has no package text: its sections were read in its design on the board, whose review asked for changes to two sentences (a Remark of 1.2 and an example of Layer 3), neither in a section cited here.
- Ownership against the open pull requests was checked through the search of their heads, not by reading each roadmap in full.

Automatic checks set aside as false positives: the two citations reported as resolving nowhere (EntireCurvesAndGeneralType and EntireCurvesAndGeneralTypePartII are a design and a package on the board, not yet in the roadmap repository), and the ten Lean names reported as occurring nowhere in the pinned libraries (each is declared in `Suggested.lean`, as the README says).

## Source issues

- none

## For the human reviewers

- Supplier status: EntireCurvesAndGeneralType, cited in every layer, exists only as a board design under revision and is absent from the merge order (which lists Part II and Part III). Whether Part III proceeds before the base is accepted is yours to decide.
- Licence: `Suggested.lean` restates carriers and five statements whose form follows AAC26 closely (repository AndrewVSutherland/alpoge-anon-claude, HyperbolicCones/Cone.lean, EqnRoot.lean, Brody.lean, HolomorphicPeakFunctions/Space.lean); the manifest records Apache-2.0 with a NOTICE.
- Licence: DemaillyCADG is read from its author's page (manuscript of 21 June 2012, not a publisher's edition); cited by number and page only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dcb241aa98eeae5082526fcb0a253dde0c5439c8", "job": "REV-PKG-EntireCurvesAndGeneralTypePartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
