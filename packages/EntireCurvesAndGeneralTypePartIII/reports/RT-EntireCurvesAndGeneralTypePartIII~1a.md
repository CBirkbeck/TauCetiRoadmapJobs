<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/38840#issuecomment-7850977763 -->
Red team round 1 pass a (claude) of dcb241a

Verdict: accepted

**Source independence:** 33 passages compared with 2 sources (27 step statements against the code of AAC26, whose cited files carry no prose or docstrings, and 6 passages against DemaillyCADG), none shared; largest share AAC26, 41 of 44 locators; contents compared with AAC26 (a list of step statements, no table of contents): the layers are named by their mathematics, Layer 12 (steps 54–58) stands before Layers 13–16 (steps 4–29), and the order inside each layer is forced by the needs lines ((7) needs (6), (9) needs (5), (14) needs (11)–(13), (21) needs (4)–(10), (19), (20), (27) needs (21), (22), (25), (29) needs (26)–(28)): independent.

**Research link:** The headlines are the pluripotential and L² steps of the Alpöge–Anonymous–Claude Lean proof (AAC26, 2026) that a projective variety whose punctured cone has no entire curve is of general type; they use Hörmander's L² estimates as in Demailly (2012). Rests on the README and on AAC26 Space.lean, Brody.lean, EqnRoot.lean.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (unrefereed, GitHub commit 91ea0fd), which carries all five headlines and the central notions. Field: several complex variables. No source author is the pull request's author. Lowest rung: Tau Ceti's Levi form and Weyl's lemma.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; four small corrections and three format notes, none blocking. Every one of the 42 targets, the 61 Checks and the worked examples of Layers 12–16 was recomputed; the five Lean theorems and 31 definitions were compared with their README statements and with the elaborated signatures; every pinned declaration was opened at the pin; every cited section of a roadmap on main, of EntireCurvesAndGeneralTypePartII (board package) and of EntireCurvesAndGeneralType (board design) was opened; 27 step statements and proof files of AAC26 and the six Demailly locators were opened. One matter is outside what a pass can settle and is recorded for the human reviewers: the base roadmap EntireCurvesAndGeneralType is readable only as a design on the board.

Source independence: 33 passages compared with 2 sources (27 step statements against the code of AAC26, whose cited files carry no prose or docstrings, and 6 passages against DemaillyCADG), none shared; largest share AAC26, 41 of 44 locators; contents compared with AAC26 (a list of step statements, no table of contents): the layers are named by their mathematics, Layer 12 (steps 54–58) stands before Layers 13–16 (steps 4–29), and the order inside each layer is forced by the needs lines ((7) needs (6), (9) needs (5), (14) needs (11)–(13), (21) needs (4)–(10), (19), (20), (27) needs (21), (22), (25), (29) needs (26)–(28)): independent.

Research link: The headlines are the pluripotential and L² steps of the Alpöge–Anonymous–Claude Lean proof (AAC26, 2026) that a projective variety whose punctured cone has no entire curve is of general type; they use Hörmander's L² estimates as in Demailly (2012). Rests on the README and on AAC26 Space.lean, Brody.lean, EqnRoot.lean.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (unrefereed, GitHub commit 91ea0fd), which carries all five headlines and the central notions. Field: several complex variables. No source author is the pull request's author. Lowest rung: Tau Ceti's Levi form and Weyl's lemma.

## C01 — The Summary lists four headline theorems, the Conventions and the Lean file five

The Summary (lines 5–10) lists the equivalence (4), the envelope bound (58), the bump property (21) and the polynomials (29). The "Formal statements" convention (line 25) and the module docstring of `Suggested.lean` say the file states "the five headline theorems (4), (58), (19), (21) and (29)". A reader who matches the Summary to the Lean file finds `exists_peak_function` with no headline behind it. Either add the peak functions (19) to the Summary's list, or say in line 25 that (19) is stated as the main step toward (21).

## C02 — The Remark after (11) calls it a case of SingularHermitianMetricsAndL2Methods §3.2 with η ≡ 1, which carries a factor 1 + λ

The Remark of 14.2 (line 365) says (11) is "the flat, trivial-bundle case, read on (0,1)-forms, of the twisted Bochner–Kodaira–Nakano inequality of SingularHermitianMetricsAndL2Methods §3.2 with η ≡ 1". That section's inequality is ‖(η + λ)^(1/2)∂̄*u‖² + ‖η^(1/2)∂̄u‖² ≥ ⟨⟨[η·iΘ − i∂∂̄η − iλ⁻¹∂η∧∂̄η, Λ]u, u⟩⟩ with a smooth λ > 0 (TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods/README.md, §3.2). With η ≡ 1 it reads (1 + λ)‖∂̄*u‖² + ‖∂̄u‖² ≥ …, for every constant λ > 0; (11) is its limit as λ → 0, not an instance. The Remark is used in no statement. Write "with η ≡ 1, in the limit λ → 0".

## C03 — Two source lines say a proof file is one "the sources service does not read"; both files are readable and prove the steps named

The source lines of (14) (line 416) and (26) (line 635) say the proof files AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean and AH/PlurisubharmonicWeights/NormIdentityKey.lean are files "of the development the sources service does not read; the statement is read in Space.lean" (resp. EqnRoot.lean). Both are readable at the commit the README cites: the first ends with the theorem proving step 14 (AAC26 DifferentiableOnConstHM.lean line 986) and the second with the theorem proving step 26 (AAC26 NormIdentityKey.lean line 1426). The sentence describes an earlier state of the worker's tools, not the source, and tells a reader the locator was not checked. Delete the clause in both places, keeping "proof in AH/PlurisubharmonicWeights/…"; the same sentence in the `version_note` of `sources.toml` goes with it.

## C04 — The instance `measureSpaceOfInnerProductSpace` is not in the file the Mathlib contract names

Under "From Mathlib", Measure and integration (line 756), the volume of `EuclideanSpace ℂ (Fin n)` is cited as "`measureSpaceOfInnerProductSpace`, `OrthonormalBasis.volume_parallelepiped`, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`". The second declaration is in that file; the instance is in `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean` at the pin. Name both files.

## N01 — The Check of (19) uses EntireCurvesAndGeneralType §3.2(c), which the needs line of (19) does not list

The second Check of 15.2 (line 508) uses the normal-families clause §3.2(c)(iii) of the base; the needs line of (19) (line 503) lists §3.3(d) only. The layer's Dependencies paragraph has it. Add "EntireCurvesAndGeneralType §3.2(c) (Check only)" to the needs line.

## N02 — A list of another roadmap's sections without section signs in the boundary paragraph

In "Boundaries with neighbours", first item (line 741): "in its sections 0.1, 0.3(a), 0.3a, 1.2, 3.1 with 3.8, 3.2 and 9.1". It is prose, not a needs line, and all eight sections exist; written as "SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2 and 9.1" it reads like the other citations.

## N03 — The Summary names one goal theorem, later paragraphs "the family's two theorems"

Line 3 says the family's goal "is one theorem" and omits the variant (hyperbolic modulo the zero set of a form) that the Summaries of the first two parts name; lines 12, 715, 716 and 748 speak of "the family's two theorems". One phrase added to line 3, as in the other parts, removes the mismatch.

## Verified sound

Counts: 36 declarations read (5 theorems, 2 structures, 29 definitions; no `lemma`, `set_option`, `#eval`, `example`, sorry'd data or `True` placeholder; nothing found to be padding by reading each definition against the pinned library); 42 targets read; 33 source locators verified (27 in AAC26, 6 in DemaillyCADG); 61 Checks recomputed; 33 needs lines and 5 Dependencies paragraphs read; 31 supplier citations checked (table below); 68 library names resolved at the pins. The pull request changes only the package folder; `additions.json` is empty and the README has no gap. No Lean was run in this pass; each declaration was compared with its elaborated type, and none has lost a section binder: every theorem carries its binders in its own signature.

Dependency check (output): `depcheck: 44 roadmaps, 151 edges, 0 problem(s)` — no UPWARD or CYCLE line.

Headline theorems and their Lean statements: (4) `isPshViscosity_iff_isPshDisc`, (58) `Cone.envelope_viscosity_bound`, (19) `exists_peak_function`, (21) `hasBumpProperty_of_detGeViscosity`, (29) `BranchedCoverData.exists_linearIndependent_growth`. All five are stated; none is forced through a stand-in; the module docstring says every headline is statable. Each agrees with its README statement in binders, quantifier order (C before R and v in (19); τ, E after C and before m in (29)) and generality.

Restated carriers: the bodies of `Cone`, `Cone.IsTangent`, `Cone.IsFrame`, `fsLength`, `gramDet`, `lev`, `hermForm`, `Cone.IsCurvatureField`, `IsScaleInvariant`, `omega`, `potential`, `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` are identical, after whitespace normalisation, to those of the companion file of EntireCurvesAndGeneralTypePartII at its package head; `Cone.phiMin`, `frameOf` and the branched-cover carriers have no counterpart there (the base has no Lean file yet) and match the prose of PartII §8.2(b) and of the base §§4.1, 6.1. No fully qualified name is shared with another roadmap.

Ownership by object: searched the roadmaps on main and the open heads for viscosity plurisubharmonicity (no match), and the pinned Tau Ceti for plurisubharmonic, Hörmander and peak-function declarations (only `IsStrictlyPlurisubharmonicAt` for C² functions, and Calderón–Zygmund lemmas). The boundary claims about ComplexHessianEquations (scope paragraph), HamiltonJacobiAndConservationLaws (scope list), OptimalTransport (`TauCeti.IsMongeAmpereViscositySolution`), PDE (viscosity solutions outside), PseudoholomorphicCurveAnalysis §3.2, ComplexKahlerGeometry §3.5, SingularHermitianMetricsAndL2Methods §§3.8a, 9.1 and its scope line on Monge–Ampère operators, and `TauCeti.SubharmonicOn` (continuous functions, ball averages for arbitrarily small radii) were each read and hold.

Supplier citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 12.1(c), 13.1(b), (6) | FiniteDifferenceStabilityAndMethodOfLines §8.1 | main | yes | subsolution: F ≤ 0 at local maxima relative to K, F nonincreasing in the Hessian |
| 12.2(d) | EntireCurvesAndGeneralTypePartII §8.2(e) | board package | yes | comparison only; same three cases in its route |
| (e) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | board package | yes | invariance of the infimum; (43)(i) gives < +∞ for n ≥ 1 |
| (54) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), (iv), (v), (vi), 4.5 | board design | yes | compact slice, scaling, charts through frames, local surjectivity |
| (55) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.3 | board package | yes | (43)(iii) both parts, (43)(iv) with S compact in pts |
| (55) | EntireCurvesAndGeneralType §§4.3(b)(i), (ii), (iii), 4.5(d)(ii) | board design | yes | fields σ_i spanning T_y; bounds by b·FS |
| (56) | EntireCurvesAndGeneralTypePartII §§8.2(b), 8.3 | board package | yes | |
| (56) | EntireCurvesAndGeneralType §§4.3(b)(i), (iii), 4.5(d)(ii) | board design | yes | |
| (58) | EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) | board package | yes | |
| (58) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii), 4.6(f) | board design | yes | 4.6(f) needs only F_χ(t_0) independent; Gram(MB) is a pinned declaration |
| 13.1(d) | SingularHermitianMetricsAndL2Methods §0.1 | main | yes | discs from a neighbourhood of the closed disc; line criterion in a chart |
| 13.1(d), (6) | PDE §3.2a | main | yes | sphere means over every closed ball in Ω |
| 13.1(e), (4), (9) | EntireCurvesAndGeneralType §3.1(b) | board design | yes | (i): m(u) − u(0) = ∫ G·Lev for C² near the closed disc |
| 13.3 | PDE §3.2a | main | yes | the Needs line of (6): subharmonic means u(x) at most the sphere mean over every closed ball in Ω, for upper semicontinuous u with values in [−∞, ∞); a real w bounded below is covered |
| 14.1 | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | the Needs line of (10): α(n, A) and C for plurisubharmonic u ≤ 0 on B(0, 2) with ∫(−u) ≤ A; used with A = 1 |
| (10) | SingularHermitianMetricsAndL2Methods §1.2 | main | yes | the uniform statement, n ≥ 1, Euclidean balls |
| (11) Remark | SingularHermitianMetricsAndL2Methods §3.2 | main | partly | C02 |
| (15) | EntireCurvesAndGeneralType §3.3(d) | board design | yes | smooth exhaustion with nonnegative Levi form |
| (15) | SingularHermitianMetricsAndL2Methods §§0.1, 3.1, 3.8 | main | yes | the norm of §3.8 is sup over ξ of abs(v(ξ))²/Lev(φ; ξ), as 14.4(a) reads it |
| (16) | EntireCurvesAndGeneralType §3.3(d) | board design | yes | |
| (16) | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1, 3.8 | main | yes | §0.3(a) asks u not identically −∞; real-valued here |
| 14.5 | SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1, 3.8 | main | yes | the Needs lines of (15) and (16): §3.8 asks Ω pseudoconvex, φ plurisubharmonic of class C², datum with L²_loc coefficients and finite right side, and needs no lower bound on the Levi form; §0.3 used in (16) only |
| 15.2 | SingularHermitianMetricsAndL2Methods §§3.7, 3.8 | main | yes | the Needs line of (19): §3.7(a) on Euclidean balls with A ≥ 0 and A·abs(z − a)² − φ plurisubharmonic; §3.8 on the polydisc with the weight Ψ_ε of class C² |
| (19) | EntireCurvesAndGeneralType §3.3(d) | board design | yes | polydisc exhaustion is a Check there |
| (19) | SingularHermitianMetricsAndL2Methods §§3.7, 3.8 | main | yes | §3.7(a) with A ≥ 0 and A·abs(z − a)² − φ plurisubharmonic |
| (19) Check | EntireCurvesAndGeneralType §3.2(c) | board design | yes | N01 |
| (25) | EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a), 6.2(b) | board design | yes | Ω pseudoconvex with root r, abs(s − r) ≤ 1, discs of radius² ρ_a |
| (26) | EntireCurvesAndGeneralType §§6.1, 6.2(a) | board design | yes | simple roots; bound on roots in (a)(iii) |
| (27) | EntireCurvesAndGeneralType §6.2(a) | board design | yes | (i) a point, (iii) a branch through it |
| (28) | EntireCurvesAndGeneralType §§3.2(c), 6.1, 6.2(a) | board design | yes | "for all large a" allows a″ ≥ a |
| Layer 12 Dependencies | EntireCurvesAndGeneralType §4.4 | board design | yes | curvature fields |
| Scope | ComplexKahlerGeometry §3.5 | main | yes | comparison only |
| Scope | PseudoholomorphicCurveAnalysis §3.2 | main | yes | comparison only |
| Scope | SingularHermitianMetricsAndL2Methods §§0.3a, 3.8a, 9.1 | main | yes | comparison only |
| Downstream | EntireCurvesAndGeneralTypePartIV | board target, no design accepted | n/a | named as planned, not as a supplier |

The adversarial pass (values computed on each side):

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 12.1(a) class P | restriction; composition with continuous g; compact K in open Ω | usc gives max, finite cover gives min | holds | none |
| 12.1(b) det ≥ c at y | n = 0; c ≤ 0; n = 1 | n = 0: no M with c·1 > 1 unless c > 1, then 0 ≥ 0; c ≤ 0 vacuous; n = 1: Lev ≥ c | holds | none |
| 12.1(c) Checks | w = abs(z), c > 0 | Lev = 1/(4abs(z)) ≥ c iff abs(z) ≤ 1/(4c); no test function from above at 0; ψ = 0 from below has Lev 0 < c | holds | none |
| 12.1(c) C² bullet | ψ = Taylor₂ + ε·abs(z − y)² | Σ Lev(ψ; M_j) = Σ Lev(w; M_j) + εΣabs(M_j)² | holds | none |
| 12.2(d)(i) | W = diag(2, 1/4), c = 1; W = I; c = 0; W singular, n = 1 | det M² = 0.4·3.2 = 1.28 > 1, trace 0.8 + 0.8 = 1.6 < 2; AM–GM gives trace > n when det(M*WM) > 1; W = 0, n = 1: trace 0 < 1 | holds | none |
| 12.2(d)(ii) | rows versus columns | Σ_j ⟪M_j, HM_j⟫ = tr(N*HN), N = Mᵀ, abs(det N) = abs(det M) | holds; `DetGeAt` uses rows | none |
| (e) | pts empty; C = ℂ², K = 0, δ = 0 | infimum −∞ in both, usc; < +∞ by (43)(i) | holds | none |
| (54) | C = ℂ², f = abs(y₁)²/abs(y)²; n = 0, G = y₁y₂ | critical values {0, 1}; c ∉ {0, −1}; n = 0: c ∉ {−a₁, −a₂}; Sard hypothesis at the pin: order ≥ dim E − dim F + 1 with natural subtraction, 1 for n = 0 | holds | none |
| (55) | φ = 2, ψ = 1 on ℂ², δ = 3; three regions of λ | χ = 1 − w·log(1 + e^(−1/w)) ∈ (1 − w log 2, 1); λ ≤ ε: χ ≥ φ − w log 2, Lev ≤ Lev φ + 2εB·FS; λ ≥ 1 − ε: y ∈ K since ψ − φ ≤ η/4; middle: Σω ≤ BF₀ − εm₀/(2w) < 0 with λ(1 − λ) ≥ 3ε/4 | holds | none |
| (56) | y = e₁ in ℂ²; ψ = γ > 0, δ = 3; K empty | d = abs(z₂)²/abs(z)²; ψ′(y) = ψ(y) − 4ε, φ(y) ≤ ψ(y) − 3ε; ring: ψ′ ≥ ψ + 4ε > χ₀ + ε | holds | none |
| (58) | n = 1, χ(t) = (1, t), g = 1; frame (y, V) = diag(1, M)·F_χ | Gram(F_χ) = (1 + abs(t)²) − abs(t)² = 1; Gram(y, V) = abs(det M)²·Gram(F_χ) > e^D·abs(y)^(2(n+1)); Φ(χ, F_χ) = ψ′ + (1 + δ)log abs(g)² | holds; Lean (i)–(iii) match | none |
| 13.1(d) | log abs(z₁) (not class P); max(log abs(z₁), −k) | excluded by class P; truncation in both forms | holds | none |
| 13.1(e) | w = abs(z₁)² − ½abs(z₂)² | Laplacian 4 − 2 = 2, Lev(e₂) = −½, circle mean w(y) − ½ | holds | none |
| (4) | n = 0; v = 0; ψ_K for y = 0, v = e₁, p = 0; abs(z₁); max(Re z₁, 0) | both sides true for n = 0; Lev(ψ_K; e₁) = −ε with Laplacian 4(K − ε); boundary maximum gives w(y) − Re p(0) ≤ ε | holds; Lean matches | none |
| (6) | E = ℝ: abs(x), −abs(x); abs(x)² on ℝ^d; dim 0 | 0 ≤ 1/2; ψ = −Kx² touches −abs(x) with Δψ = −2K; 0 ≤ d/(d + 2) | holds | none |
| 13.4(c), (5) | w = abs(z)²; mollifier with first moment a ≠ 0 at y = −a | w_s = abs(y)² + s²m₂; w_s − w = −2s·abs(a)² + s²m₂ < 0 for small s | holds | none |
| (7) | w = c^(1/n)abs(z)²; n = 0, c ≤ 0 | Levi matrix c^(1/n)·I, det c; ball-mean expansion t²ΔU(0)/(4n + 4); ΔQ = 4n | holds | none |
| (8) | H = diag(t, 1/t), c = 1; n = 1 | λ₁ = 1/t ≥ t/(t² + 1); exponent 0 would need 1/t ≥ 1 | holds | none |
| (9) | w = abs(z)²; w = abs(z) at 0; n = 0 | Λ = 1 works at every y; w_s(0) − w(0) = s·m₁ > Λs²; constants nπ^n‖ρ‖_∞Λ₀ and (121π)^n‖ρ‖_∞Λ₀ | holds | none |
| (10) | k = κ(abs(z)²/16 − 1); k_κ = max(log(abs(z)²/16), −κ); n = 0 | ≤ πe^κ; 16π(1 + κ − 2 log 4); κ = α/(36π)^n from 4^n(9π)^nκ ≤ α | holds | none |
| (11) | φ = 0, n = 1; φ = a·abs(z)², α = e^((a−c)abs(z)²) | left aπ/(2c − a), right c²π/(2c − a)², a(2c − a) ≤ c²; identity a(2c − a) + (a − c)² = c²; wrong sign gives (2a − c)² = 0 at c = 2a | holds | none |
| (13) | u = conj(z₂) on ℂ²; real against complex test functions | ∂̄₂u = 1; equivalent by linearity; Δφ = 4Σ∂̄_j∂_jφ | holds | none |
| 14.4(a), (14) | g = conj(z), φ = abs(z)²; three weights | F = 1 admissible, 1/2 not; T*f = −e^(−ψ)(Σδ_jf_j + Σ∂_jψ·f_j); h = 0 gives π ≤ 2π | holds | none |
| (15), (16) | Ω = ℂ, φ = abs(z)², g = conj(z); right side infinite | minimum π = ∫F·e^(−φ); h = 0 | holds; constant 1 sharp | none |
| (17) | v = abs(z)²; v = (Re z)² | P = abs(y)², ∂̄P(u) = y·conj(u); P = y·Re y, Λ = 1/2, abs(∂̄P(u)) = abs(y)abs(u)/2 | holds | none |
| (19) | v = l·abs(z)², n = 1; l > Λ; ‖y‖_∞ < 1 and ≥ 1 | c² = l/(π(1 − e^(−l))); vacuous; Lev Ψ₀ ≤ Λ + 16n/9 ≤ Λ + 2n on B_e(y, 1/4); decay e^(−(l/2)abs(y)²)abs(y)^(2n) ≤ C·e^(−(l/8)‖y‖_∞²) | holds; Lean matches AAC26 step 19 | none |
| (20) | G closed unit disc; G a point; n = 0 | k·s² ≈ π/36; k·s² → 0; θ·λ(B_e(x, 6√n·s)) < (εs/2)^(2n) < (πε²s²)^n | holds | none |
| 15.4(a) | w = 0, n = 1, C = 1; U ⊆ U′ | ∫abs(∂̄g)² = ¼∫abs(∇g)² ≥ (j²/4)τm∫abs(g)², so C < 4/j² ≈ 0.69 | holds; Lean matches | none |
| (21) | w = abs(z) + abs(z)²; w = abs(z)², σ = 1/2 | Lev(w_s; 0; 1) = 1 + (1/(4s))∫ρ/abs(ζ); rescaled Levi form σ² against 1/σ² = 4; support τm(Rs/2)² ≤ τσ²R²/4 ≤ 1/4; count c₀m^n/(σR)^(2n) ≥ (C + 1)τm^n | holds | none |
| (22) | ψ = Re(az); ψ constant | ∂ψ(h) = ah/2, zero remainder; ratio grows by at most e^(nK) | holds | none |
| 16.1 | P = t, Δ = 1; P = t² − ξ, Δ = 4ξ; multiple m·w | ρ_a = (2 + abs(ξ)²)^(−a²); 4ξ = −4P + 2t·∂_tP; c becomes m^n·c with M′ = √m·M | holds | none |
| (25) | Lev(ℓ) at ξ = (1, 0), v = e₁, e₂ | 1/4 = abs(v)²/(1 + abs(ξ)²)², and 1/2; C = c₁/ρ_min from fibre area ≤ π | holds | none |
| (26) | P = t(t − ξ), Δ = ξ², h = t/ξ; trivial cover | (2t − ξ)² = 4P + ξ²; e = 0 needs s₁ = 1/ξ; Δ·h = ξ·t; Δ^d = ±N(b)·D₀ | holds | none |
| (27) | C′ = max(C, 4C₂₅) = 0 | division by C′ needs C′ > 0; harmless (take max with 1) | holds | none |
| (28) | trivial cover, h = ξ^q, w = j·ℓ | L² iff j > q + 1; 1 + abs(ξ)² ≤ (2n + 2)(1 + abs(ξ₀)²) on B(ξ₀, 1) | holds | none |
| (29) | trivial cover, w = a·ℓ; a = 0, b = 0 | det Lev(aℓ) = a^n(1 + abs(ξ)²)^(−(n+1)); binom(D + n, n) ≥ (ma)^n/n!; bounded plurisubharmonic on ℂ^n is constant, det 0 | holds; Lean matches | none |
| Conventions | v = (1, i); conj(z); ∫e^(−abs(z)²); ∫_𝔻 G | 2 and 1; ∂̄g(v) = conj(v); π; 4∫₀¹ r·log(1/r) dr = 1 | holds | none |

Sources: step k was checked as the k-th field of the structure in AAC26 AH/AnalyticStepProofs/BirationalData.lean (steps 4–17, 19–22, 25–29, 54–56, 58), each statement read in Space.lean, EqnRoot.lean or Brody.lean and each proof file confirmed to hold the theorem proving that step (27 of 27 as cited). The README's departures from the development are all declared: constant 1 against 2 in (15) and (16), the compact-set form of (15), the added clause (i) and B(t, r) ⊆ U in (58), general balls in (6), the explicit P in (17). DemaillyCADG: Chapter VII Theorem 1.2 (printed p. 330), (2.1) (p. 332); Chapter VIII Theorem 1.2 (p. 364), (4.2) (p. 370), Theorem 4.5 (p. 371), §6 (p. 376, which names the three-weights technique and says it is not applied): all six hold.

## Not verifiable

- EntireCurvesAndGeneralType: not on main, not an open roadmap pull request, not in the merge order; read in the one design on the board (the design review there asked for changes). The 14 rows marked "board design" rest on that text; its section ids may still move.
- EntireCurvesAndGeneralTypePartII: read at its package head on the board, not on main.
- The proofs inside AAC26 were not re-derived; the routes marked T2 were checked as outlines against the statements, not line by line against the Lean proofs.
- Elaboration: no Lean was run in this pass; the elaborated types of the 36 declarations were read, not recomputed.

## Source issues

- none

## For the human reviewers

- **Scope.** Covered by the maintainers' decision 1: all five headlines and the central notions are AAC26's (unrefereed Lean development); DemaillyCADG (author's version, 2012) is cited for background to (11) and (14) only.
- **Supplier status.** EntireCurvesAndGeneralType, cited in 14 needs lines, exists only as a board design under revision and is absent from the merge order; this package cannot be ported before it.
- **Licence.** `IsClassP`, `DetGeAt`, `HasBumpProperty` and the five theorems follow AAC26's statements term by term under other names (Space.lean, EqnRoot.lean, Brody.lean; Apache-2.0 per the README); `Cone`, `pts`, `eqn`, `smooth`, `monic` are its identifiers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dcb241aa98eeae5082526fcb0a253dde0c5439c8", "job": "RT-EntireCurvesAndGeneralTypePartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
