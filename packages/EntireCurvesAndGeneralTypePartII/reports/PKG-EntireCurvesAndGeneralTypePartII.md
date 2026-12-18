# PKG-EntireCurvesAndGeneralTypePartII: package report

The accepted design (`packages/EntireCurvesAndGeneralTypePartII/design/README.md`, `design/plan.json`, review REV-DESIGN, accepted with no finding) is written out as `README.md` (648 lines), `Suggested.lean` (286 lines, 6 headline theorems), `metadata.toml` (`topic = "math.CV"`), `additions.json` with one supplier addition under `additions/`, and an unchanged `sources.toml`. `design/plan.json` is unchanged. Every target, Check and worked example of the design stays, with the review's corrections. The layers keep the design's numbering: 7–11, the family's §§7–11.

## Headline theorems

| headline | README | status at the pins |
|---|---|---|
| Small energy controls the logarithmic derivative, in any complex normed space, with c depending on L only | (33), 7.2 | stated: `exists_sq_mul_norm_deriv_sq_div_le` |
| Bezout identity in the disc algebra | (35)(i), 7.3 | stated: `exists_sum_mul_eq_one` (on Tau Ceti `TauCeti.discAlgebra 0 1`) |
| Splitting f = a + conj(b) of a function real-analytic on the circle, unique up to a constant | (40), 7.5 | stated: `exists_add_conj_eq_on_sphere` (existence and uniqueness) |
| Factorisation H = U*U on the circle, U holomorphic near and invertible on the closed disc, unique up to a constant unitary left factor | (41), 7.5 | stated: `exists_conjTranspose_mul_self_eq_on_sphere` (existence and uniqueness) |
| Extremal discs at a point with a derivative bound and the envelope condition | (38), 9.2 | stated: `Cone.exists_isMaximiser` |
| The supersolution bound φ(x) ≥ −D | (53), 11.2 | stated: `Cone.supersolution_bound` |

Every headline is statable at the pins, so the docstring lists none as not statable. (38) and (53) need the base's cones, frames, FS, Gram determinants, Lev, curvature fields, scale-invariant functions, ω, Φ, E and I. A roadmap's Lean file cannot import another roadmap's module, so these are restated with real bodies in a section "Cones, frames and the forms of the base roadmap". The restatement follows the base's §§4.1–4.5 (its repaired design text) and the source definitions (AAC26, HyperbolicCones/Cone.lean, extraction lines 18–39, 55–76, 100–119). After them come this roadmap's definitions that the two statements use: `Cone.IsSupersolutionAt`, `Cone.IsSupersolution`, `Cone.HasDerivativeBound`, `Cone.EnvelopeCondition`, `Cone.IsAdmissible`, `functionalJ` and `Cone.IsMaximiser`. Every definition is a one-line predicate or formula on Mathlib or Tau Ceti carriers, with no `sorry`. The Conventions bullet "Formal statements" names each restated carrier with its Lean name.

One normalisation was checked against the source: Lev. The source's Levi form is (D²f(y)(v, v) + D²f(y)(iv, iv))/4 for any f (AAC26, HolomorphicPeakFunctions/Space.lean, extraction lines 19–20). `lev f y v` is the real part of `TauCeti.leviForm f y v v`, and Tau Ceti's `TauCeti.re_leviForm_apply` gives exactly that value, also with no smoothness hypothesis. So ω, the curvature-field identity and the supersolution condition agree with the source everywhere, not only on C² functions.

## What the README could not support

Nothing.

**The base is not on main and not in the merge order.** EntireCurvesAndGeneralType, the base, is a design on the board. Its first design was submitted, and its repair FIX-DESIGN round 2 is parked on a references request. All citations of it were resolved against that repair's text, which keeps the submitted clause labels: §§3.1(b), 3.2(c)(iii), 4.1, 4.2(a), 4.3(b)(i)–(iv), 4.4, 4.5 with (d)(i)–(iv), and 4.6(e). Consequences:

- `roadmaps resolve` reports "EntireCurvesAndGeneralType §§4.1: no roadmap on main or in an open pull request". This is expected.
- The dependency check draws no edge to the base.
- This roadmap can be ported only after the base. When the base's design is accepted, it is inserted after its own last supplier, which is above this roadmap's line 508 in the order.

## Notions moved down from later roadmaps

None. The design keeps the infimum φ_min,δ, the derivative bound and the envelope condition here. EntireCurvesAndGeneralTypePartIII and PartIV are listed only under Downstream consumers.

## Supplier additions and own sections (plan gaps)

- **`similar-nearby-idempotents`.** Supplier BanachAlgebras, Layer 2 "Holomorphic functional calculus", new `### 2.3 Similarity of nearby idempotents`.
  - Placement: on main, Layer 2 ends with `### 2.2`. The README's only "2.3" strings are source locators ("Dales §§… 2.1–2.3", "Theorem 2.3.7"), never a bare section sign, so 2.3 is the next free id.
  - Unit form: the unit takes the layer's form, a `*Needs:*` line first and then prose and **Checks.**
  - Content (review C01): the unit cites Tau Ceti's `TauCeti.intertwiner` and `IsIdempotentElem.intertwiner_mul` for the element u and the relation up = qu. It states as new only the identity u = 1 − (p − q)(2p − 1), invertibility when ‖(p − q)(2p − 1)‖ < 1, and the conjugacy of the ends of a continuous path of idempotents by an invertible u in the subalgebra generated by the path.
  - Lean: none. The brief asks for a declaration only "when the supplier's sections carry signatures in its `Suggested.lean`". BanachAlgebras' sections do not. Its `Suggested.lean` is a headline-only acceptance test: for Layer 2 it states three theorems (normality from an isometric calculus, the finite-spectrum calculus criterion and the Ritt power bound), and §§2.1 and 2.2 carry no signature each. §2.3, the similarity of nearby idempotents, is a lemma toward 7.4, not a headline of BanachAlgebras. So the unit is README text only, and `additions/` holds `similar-nearby-idempotents.md` alone. A path version, with u in the subalgebra generated by the path, was elaborated in scratch in this package's first run (one `sorry` warning, alone or appended to BanachAlgebras' file). It is not carried, for the reason above and for the repair at the end of this report.
  - The unit states its path clause in prose: an invertible u in the subalgebra generated by the path, with p_1·u = u·p_0. Membership in that subalgebra is what 7.4 needs, because it puts U in the Dirichlet class, which is not closed.
  - This README cites it as `BanachAlgebras §2.3`, in 7.4, Layer 7 Dependencies, Scope and the supplier contracts.
- **`tangent-projection-continuity`.** Supplier: this roadmap. It is clause 8.1(f), with the sentence "This property of cones belongs with EntireCurvesAndGeneralType Layer 4, beside its §4.3 on the geometry of a cone, and is stated here in a clause of its own." It is stated here because the base is not a roadmap on main, so no addition can be made to it. Its record carries id 8.1 and the title of that section, "The quotient of a tangent space".
- The worker's `additions.package_problems` on the package against main's `TauCetiRoadmap/`: **0 problems**.

## Review notes applied

| note | what was done |
|---|---|
| C01 | 7.4 (36)(i) names u as `TauCeti.intertwiner p q` with `IsIdempotentElem.intertwiner_mul`. Both are added to "From Tau Ceti" (`TauCeti/Algebra/Ring/Idempotent/Pair.lean`) and to 7.4's needs line. The §2.3 unit and its contract keep as new only the identity, the invertibility, and the path statement with its subalgebra clause. The Scope boundary says the element is Tau Ceti's. |
| C02 | 10.1 gains the bullet "for abs(t) < ρ/2, abs(∂_tY_t − V) ≤ √N·T·(2 + 4ρ)·abs(t)", with its Cauchy-estimate route (a constant sharper than the review's 2 + 8ρ). The route of (49) cites it and takes s₀ ≤ ρ/2. |
| C03 | The vacuous Check of (43)(iv) with S = ∅ is replaced by the review's test (details in the adversarial table). The hypotheses of (iv) are met by ψ(w) = 1 − η + η·log(abs(w)²/abs(y)²), and (iv) holds there exactly for η + log(1 + η) < 1: true at η = 1/2, false at 0.6. |
| N01 | Separate needs lines for 7.6(b) and (c), the opening of 8.1 and (f), 8.2(a), (b) and (e), and 8.4(c) and (d). The bullet "φ_min,δ < +∞ by (43)(i)" moved from 8.2(b) into the route of (43)(i). The Layer 8 Dependencies gain EntireCurvesAndGeneralType §§4.1 and 4.5. |
| N02 | "a section this roadmap adds" is gone from 7.4, Summary, Scope and contracts. "is planned to use" / "are planned in" became "uses" / "are the subject of". |
| N03 | (41) drops "k ≥ 1" and says k = 0 is trivial; the Lean statement covers every k. `Units.oneSub` is listed as used in (41) only, and is gone from 7.4's needs line. |
| N04 | (33), (35)(i), (40) and (41) are stated on library carriers only. (38) and (53) are stated on the restated base carriers (above). |
| Question 1 | Part III's triage brief imports plurisubharmonic functions and L² estimates from SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 1.2 and 3.8. The consumer bullet now describes Part III by its own subject (the viscosity Monge–Ampère bound for φ_min,δ, functions on the branched cover), so it no longer reads as a claim on that roadmap's objects. |
| Question 2 | (43)(iv) stays stated for ψ of class C² near y. A supersolution at a point (8.2(a)) is defined for functions C² near the point. The source's reading of nonexistent derivatives as 0 is a junk value of its formalisation, and no statement here uses it. |

## Duplication sweep

By object, in the pinned Mathlib and Tau Ceti, on main, and at the heads of the open roadmap pull requests (`roadmaps grep`, case-insensitive, README and Lean). Searches: "Wiener.Hopf", "spectral factori", "matrix Fej", "Fej.r.Riesz", "corona", "nearby idempotent", "similar idempotent", "idempotents are similar", "supersolution at level", "envelope condition", "Dirichlet class", "Bezout identit", "small energy", "real-analytic.*unit circle"; and in the libraries "fejer", "spectral factor", "outerFunction", "wienerHopf", "intertwiner".

- **Removed from the planned supplier addition (C01).** The element u = qp + (1 − q)(1 − p) and the relation up = qu are Tau Ceti's `TauCeti.intertwiner` and `IsIdempotentElem.intertwiner_mul`. They are cited, not restated. Tau Ceti's `TauCeti.isOpen_setOf_isUnit_intertwiner` is the qualitative openness only, so the quantitative bound and the path statement stay in the addition.
- **Nothing else is removed.**
  - Spectral and Wiener–Hopf factorisation elsewhere concern trigonometric polynomials (SplinesAndMultiresolution), virtual coefficients (EndoscopicTransferAndUnitaryTraceComparison §14.5) or Lévy processes (SpectrallyPositiveLevyProcesses, LindleyRecursionAndQueueRuinDuality).
  - PositiveDefiniteSequencesAndToeplitzForms §4.1 is the scalar Fejér–Riesz theorem and excludes matrix coefficients. Tau Ceti's "Fejer" files are Fejér kernels and polynomial results.
  - No roadmap or library has the Dirichlet class, the Bezout identity of the disc algebra, the small-energy bound, supersolutions or the envelope condition. The "envelope condition" hits (VariationalAnalysisAndMetricRegularity, PadicLocalLanglandsForGL2Qp) are other notions.
  - BanachAlgebras §3.1 has the characters of the disc algebra, cited in (35); it does not state the Bezout identity.
- **Ownership against open pull requests** was checked by these object searches at all 418–419 open heads. `scratch/overlaps.md` lists no open pull request changing this roadmap and no dropped id. Its closest roadmaps (ComplexHessianEquations, SingularHermitianMetricsAndL2Methods, OrthogonalPolynomialsOnTheUnitCircle, GlobalHolomorphicFunctions) own nothing stated here; the Scope boundaries say so.
- **No declaration of `Suggested.lean` reuses a fully qualified name of another roadmap.** All live under `TauCetiRoadmap.EntireCurvesAndGeneralTypePartII`. The base has no `Suggested.lean` yet.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | BanachAlgebras §3.1 | yes, main | yes | characters of the disk algebra are evaluations on the closed disk |
| 7.4 | BanachAlgebras §2.3 | the addition of this package (next free id of Layer 2) | yes | invertibility under the norm bound; the path statement with the subalgebra clause |
| 7.6(b) | EntireCurvesAndGeneralType §§4.1, 4.3(b)(iii), 4.3(b)(iv) | yes, base design | yes | frames, scaling of T_y, every frame spans T_y |
| 7.6(c) | EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.5(d)(ii) | yes, base design | yes | FS(y; V) ≤ ‖V‖²/‖y‖²; ω bounded by b·FS |
| 8.1 | EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(ii) | yes, base design | yes | invariance of FS and ω under adding multiples of y |
| 8.1(f) | EntireCurvesAndGeneralType §§4.3(b)(ii), 4.3(b)(iv) | yes, base design | yes | polynomial fields spanning T_y; dim T_y = n + 1 |
| 8.2(a) | EntireCurvesAndGeneralType §§4.1, 4.5 | yes, base design | yes | frames; the formula of ω |
| 8.4(c) | EntireCurvesAndGeneralType §4.2(a) | yes, base design | yes | FS(cy; cV) = FS(y; V) |
| 8.4(d) | EntireCurvesAndGeneralType §§4.4, 4.5(d)(iv) | yes, base design | yes | K ≥ 0; the Jensen identity |
| 10.1 | EntireCurvesAndGeneralType §4.1 | yes, base design | yes | tangent vectors |
| Scope | StableHomotopyKTheory §4.29; ToeplitzOperators §2.3; PositiveDefiniteSequencesAndToeplitzForms §4.1 | yes, main (`### 4.29 Finite projective modules …`, `### 2.3 Finite block symbols`, `### 4.1 Factorization of nonnegative trigonometric polynomials`) | yes | boundaries only |

The content repository's reader (`gen_umbrella.Tree.refs`) was run on a scratch tree holding this README, the base's repaired design and BanachAlgebras with the unit inserted. Every cross-roadmap citation resolves: 11 to BanachAlgebras, 132 to EntireCurvesAndGeneralType sections and layers. Every own reference points to an earlier section or layer; there is no forward, self or unresolved edge.

## Adversarial pass

Abs is written abs(·) inside cells.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (33) `exists_sq_mul_norm_deriv_sq_div_le` | X = (1, z) on 𝔻; X_R = (1, Rz); L < 0; 𝕍 trivial | E = π·log 2, left side 1; left R² against E = π·log(1 + R²), ratio unbounded; for L < 0 the hypothesis E ≤ L fails (E ≥ 0); X ≠ 0 impossible in a trivial 𝕍 | holds; the constant depends on L only; Lean quantifies over every real L, the README's L ≥ 0 being the non-vacuous range | none |
| (35)(i) `exists_sum_mul_eq_one` | f = (z, 1 − z); m = 0; f = (1 − z) | c = (1, 1); for m = 0 the hypothesis fails at every point of the nonempty closed disc; 1 − z vanishes at 1, hypothesis fails | holds | none |
| (40) `exists_add_conj_eq_on_sphere` | f = Re z; (a + 1, b − 1); f = 1/(z − 1/2) | a = b = z/2; κ = 1 gives b − conj(1) = b − 1; a = 0, b = 2w/(2 − w) | holds with uniqueness on the closed ball | none |
| (41) `exists_conjTranspose_mul_self_eq_on_sphere` | k = 0; k = 1, H = abs(1 + z/2)²; U = z + 1/2; k = 2 with U = [[1, 0], [z, 1]]; right factor UQ | empty matrices, det 1; U = 1 + z/2, zero at −2; z + 1/2 vanishes at −1/2, excluded by det ≠ 0; U*U = [[2, conj z], [z, 1]] on the circle; Q = swap gives (UQ)*(UQ) = [[1, z], [conj z, 2]] ≠ H, so the unitary acts on the left; the uniqueness needs det U′ ≠ 0 (U′ = zU has the same modulus on the circle) | holds | Summary now says "on the left" |
| `Cone`, `Cone.pts`, `Cone.IsTangent`, `Cone.IsFrame` | c = 0; G = y_1·y_2 in ℂ² (n = 0); G = y_1² ; conic y_1y_3 − y_2² | c = 0: span of no equations is 0, so h·G_j = 0 forces G_j = 0 when pts is nonempty; (a, 0): gradient (0, a), h = 1; y_1²: gradient (2y_1, 0) = 0 at (0, b), not a cone; conic gradient (y_3, −2y_2, y_1) ≠ 0 off 0 | agrees with the base's §4.1 and its Checks | none |
| `fsLength` | y = 2e_1, V = e_2; V = y; y = 0 | (4·1 − 0)/16 = 1/4; (1 − 1)/1 = 0; junk 0/0 = 0, never used | agrees (no factor 1/π) | none |
| `gramDet` | k = 0; (2e_1, e_2) | det of the empty matrix 1; det [[4, 0], [0, 1]] = 4 = 16·(1/4) | agrees | none |
| `lev` | u = abs(z)² on ℂ at v = 1; the wrong model Δu | (2 + 2)/4 = 1 by `TauCeti.re_leviForm_apply`; Δu = 4 is excluded by the factor 1/4 | agrees with the base's witness and with the source's Levi form for every f | none |
| `hermForm` | H = diag(1, 0), V = (i, 1); bilinear wrong model | conj(i)·i = 1; V·HV = i·i = −1 is excluded by the `star` | agrees with H(V) = ⟪V, HV⟫ | none |
| `Cone.IsCurvatureField` | ℂ² with K = 0; conic with K = 0; K(y) = I/abs(y)²; scaling at (2, 0, 0) | log abs(det B)² has Levi form 0; along (1, t, t²) Gram = 1 + 4abs(t)² + abs(t)⁴, Levi form 4 ≠ 0; K(y)y = y ≠ 0; K(2y)(e_2) = 4/4 = 1, matching Gram(2B) = 16·Gram(B) along 2χ | the definition determines K on tangent vectors | none |
| `IsScaleInvariant` | abs(y_1)²/abs(y)² on ℂ²; abs(y)² | smooth off 0 and invariant; abs(cy)² = abs(c)²·abs(y)² is not invariant | agrees | none |
| `omega`, `potential` | ℂ², K = 0, δ = φ = 0, n = 1; X = (1, z), B = (X, X′) | ω = −2·FS; Gram(B) = (1 + abs(z)²) − abs(z)² = 1, Φ = −2·log(1 + abs(z)²) | agrees with the base's Checks | none |
| `energy`, `greenIntegral` | X = (1, z) | E = 2π·∫ r/(1 + r²) dr = π·log 2; I = −8·∫ r·log(1/r)/(1 + r²)² dr = −8·(log 2)/4 = −2·log 2, by parts after s = r² | agrees with the base's Jensen Check | none |
| `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` | n = 0; ℂ², K = 0, constant γ | sum over Fin 0 is 0 and 0 < 0 fails; with Gram = abs(y)⁴·FS, a witness exists iff δ < 2 or (δ − 2)·e^(−γ) < 1, that is δ < 2 + e^γ | agrees with 8.2, Checks | none |
| `Cone.HasDerivativeBound` | constant disc; ℂ², X = x + Rz·v | FS(x; 0) = 0, so D ≥ 0; FS = R²·abs(v)²/abs(x)² unbounded | agrees with 8.4(c) and its Check | none |
| `Cone.EnvelopeCondition` | ℂ², K = 0, levels 2 and 0 | level 2: Φ_(2,0) = 3·log abs(det B)², harmonic, mean = centre value, A = 0; level 0, X = (1, Rz), B = (X, (0, R)): m(Φ) − Φ(0) = −2·log(1 + R²) → −∞ | agrees with 8.4, Checks | none |
| `Cone.IsAdmissible`, `functionalJ`, `Cone.IsMaximiser` | (1, 1/(1 − z)); X_R = (1, Rz) | density 1/(abs(1 − z)²·(1 + abs(1 − z)²)) not integrable; J_ε = R² + (2 − επ)·log(1 + R²) → ∞, so no maximiser on ℂ² | agrees with 7.6 and 9.1 Checks | none |
| (38) `Cone.exists_isMaximiser` | ℂ²; conic cone | no point has a derivative bound (discs (1, Rz), resp. (1, Rz, R²z²)), so the statement is vacuous there; hypotheses match the source (smooth invariant φ, x ∈ pts, derivative bound, envelope condition; AAC26 Regular.lean lines 74–76) | holds; not vacuous on cones over hyperbolic varieties | none |
| (53) `Cone.supersolution_bound` | n = 0; ℂ², δ = 0; local model of 11.2 at λ = 4 | n = 0: no supersolution on a cone with a point; ℂ²: every constant is a supersolution but no point has a derivative bound; local model φ(0) = log(1/2) = −0.693 ≥ −4 = −D | holds; hypotheses match the source (AAC26 Regular.lean lines 145–146) | none |
| 10.1, new bullet (C02) | Y_t = (1, tz) with V = (0, z), W = 0; Y_t = X + tV + t²W; g(t) = t³R constant R | ∂_tY_t − V = 0; = 2tW, of norm ≤ 2√N·T·abs(t); g′ = 3t²R, 3 ≤ 8 | holds for abs(t) < ρ/2 | added |
| (49), last step | the data of 10.3, Checks | v(t, z) = ω_(0,0)((1, tz); (0, z)) → −2·abs(z)² = ω(X; V) as t → 0 | holds | cites the bound of 10.1 |
| 8.3, new Check (C03) | η = 1/2, 0.557, 0.6 | 0.5 + log 1.5 = 0.905 < 1; 0.557 + log 1.557 = 0.9998 < 1; 0.6 + log 1.6 = 1.070 > 1; Lev(ψ; y; ·) = η·FS(y; ·) by the base's §4.2(a) | (iv) holds with η = 1/2 and fails for η ≥ 0.6 | replaces the vacuous Check |
| 8.3, φ_min,δ < +∞ | n ≥ 1 | the constant γ of (43)(i) is a supersolution, so φ_min,δ ≤ γ | holds | moved from 8.2(b) |
| BanachAlgebras §2.3, identity | p = diag(1, 0), q = [[1, z], [0, 0]] | (p − q)(2p − 1) = [[0, z], [0, 0]]; 1 − that = [[1, −z], [0, 1]] = u; qu = up = [[1, 0], [0, 0]] | holds | none |
| BanachAlgebras §2.3, strictness | p = diag(1, 0), q = 1 | (p − q)(2p − 1) = diag(0, 1), norm 1; u = p singular; traces 1 ≠ 2 | `< 1` cannot become `≤ 1` | none |
| BanachAlgebras §2.3, sufficiency only | q = [[1, z], [0, 0]], abs(z) ≥ 1 | norm abs(z) ≥ 1 but det u = 1 | the bound is sufficient, not necessary (Check added) | Check added |
| BanachAlgebras §2.3, path statement | constant path; path in M_m(ℂ) through ranks 1 and 2 | u = intertwiner(p, p) = 1 (Tau Ceti `IsIdempotentElem.intertwiner_self`); trace = rank is continuous and integer-valued, so no such path | holds; the subalgebra clause is what 7.4 uses | none |

## Elaboration

- `Suggested.lean`, run as `lake env lean <file>` from the content checkout, took 1.1 s: **6 warnings `declaration uses sorry`, at lines 57, 69, 77, 89, 262 and 276; no other message.**
- `TauCeti.Analysis.Complex.HolomorphicFunctions.DiscAlgebra` had no object file. It was built first with `lake build TauCeti.Analysis.Complex.HolomorphicFunctions.DiscAlgebra` ("Build completed successfully"). The Tau Ceti checkout is clean at f98bd9c (the manifest pin), and 39.8×10⁹ B were free at the end, above the worker's 20×10⁹ B threshold.
- Header: started from `import Mathlib`. `#min_imports` suggested 7 modules, one of them `Mathlib.Analysis.CStarAlgebra.Module.Constructions`. The final header is nine explicit modules: MvPolynomial derivatives and homogeneity, the Gram matrix, `PiL2`, `PosDef`, the unitary group, circle averages, and the two Tau Ceti modules. A scratch file ran `#check @` and `#print` on all 27 declarations with `pp.explicit`, under `import Mathlib` and under the final header:
  - `import Mathlib` against the 7-module suggestion: identical apart from `sorry` positions;
  - against the final header: they differ only in the definitionally equal instance path `CommCStarAlgebra.toNormedCommRing` against `NormedField.toNormedCommRing` for ℂ.
- Signature check: each elaborated type was compared with its README statement. No section `variable` is involved, since every theorem carries its binders. Nothing changed after the check.
- The supplier addition carries no Lean declaration (see the plan-gaps section above), so it leaves BanachAlgebras' `Suggested.lean` unchanged. Applied with the worker's `additions.apply_package` to main's `TauCetiRoadmap/`, the supplier's `Suggested.lean` is byte-identical to main's, and the supplier file is not elaborated again (`lanes.package.addition_elaboration_problems` skips a supplier whose Lean is unchanged).

## Checks run

- **Dependency check** (the brief's command), output: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml):
  - output: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0`;
  - `git=1` is "not a git repository", an artefact of the scratch copy.
- **`roadmaps resolve` on the README**: one lead, the base ("EntireCurvesAndGeneralType §§4.1: no roadmap … on main or in an open pull request"), expected as above. Lean names found nowhere: none. This host checks no Lean names outside TauCetiRoadmap ("no pinned Lake packages on this host"), so every Tau Ceti and Mathlib name in the README and the contracts was checked by hand at the pins. That includes `TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul` and `TauCeti.re_leviForm_apply`, which are new here.
- **Worker checks**:
  - `additions.package_problems`: 0;
  - `board.file_problems` on every deliverable: 0;
  - `design/plan.json` is byte-identical to the accepted one.
- **Lean names**: every declaration of `Suggested.lean` appears backticked in the README, and every backticked own name of the README is declared.
- **Summary**: no Lean identifiers and no section locators; 548 words, of which the four headline bullets are mostly formulae.

## Sources

Nothing new is cited. AAC26 (certified, Apache-2.0, commit 91ea0fd) remains the only source. `sources.toml` is unchanged: its `cited_for` already lists 7.1–11.2. The BanachAlgebras unit cites no source and derives its statements from the sections its needs line cites. Locators in the README are files and step numbers of AAC26; no line number of an extraction appears outside this report. No text was requested, and `needs-references.toml` was not written.

## Untrusted text

Nothing read in issues, pull requests, other roadmaps or sources asked for an action. No passage is quoted as suspicious.

## Repair: deprecation warnings in the BanachAlgebras supplier file

The worker's check elaborated BanachAlgebras' `Suggested.lean` with this package's addition appended and reported two warnings: `continuous_subtype_val` is deprecated, at 153:30 and 162:27.

**Where they come from.** Neither line belongs to the addition. Both are lines of `TauCetiRoadmap/BanachAlgebras/Suggested.lean` as it stands on main:

- line 153 is in `normal_of_isometric_calculus`, and line 162 in `finite_spectrum_calculus_iff`;
- each writes `⟨fun z => z.val, continuous_subtype_val⟩`;
- at the pinned Mathlib, `Mathlib/Topology/Constructions.lean` line 388 reads `@[deprecated (since := "2026-11-10")] alias continuous_subtype_val := continuous_subtypeVal`;
- main's file, copied to scratch unchanged and elaborated with `lake env lean <file>` from the content checkout, gives the same two warnings.

An addition cannot remove them. It appends whole declarations and changes no existing line, and it may not add a `set_option`, an `attribute` or any other command.

**Repair: the addition no longer changes BanachAlgebras' `Suggested.lean`.** The worker re-elaborates a supplier's file only when an addition changes it (`lanes.package.addition_elaboration_problems` skips the supplier when the applied Lean equals main's). The Lean unit `additions/similar-nearby-idempotents.lean` is withdrawn, so main's existing warnings are no longer attributed to this package. Withdrawing it is also what the brief asks:

- the brief asks for a supplier declaration only "when the supplier's sections carry signatures in its `Suggested.lean`";
- BanachAlgebras' `Suggested.lean` is a headline-only acceptance test: Layer 2 has three headline theorems there, and its §§2.1 and 2.2 carry no signature each;
- the new §2.3, the similarity of nearby idempotents, is a lemma on the way to this roadmap's 7.4, not a headline of BanachAlgebras.

**What changed in the files:**

- `additions/similar-nearby-idempotents.lean` is deleted.
- In `additions/similar-nearby-idempotents.md`, the path clause no longer names the withdrawn declaration. It reads "prove that there is an invertible u in the subalgebra generated by the `p_t` with `p_1·u = u·p_0`". The mathematics, the needs line, the route and the three Checks are unchanged.
- In this report, the plan-gaps section, the adversarial-pass row of the path statement and the Elaboration section are rewritten.
- `README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged. The README never named the declaration; it cites `BanachAlgebras §2.3` by section.

**Checks rerun after the repair:**

- The worker's `additions.package_problems` against main's `TauCetiRoadmap/`: 0 problems.
- `additions.apply_package`: no problem. BanachAlgebras' README gains exactly the unit `### 2.3 Similarity of nearby idempotents` after line 670, the end of `### 2.2` and before Layer 2's `### Examples`. Its `Suggested.lean` is byte-identical to main's.
- The full gate on a scratch copy of BanachAlgebras with the addition applied gives the same counts as on main's folder copied unchanged. Both runs show `statement-hygiene=1` and `git=1`, and every other count is 0. `statement-hygiene=1` is main's own line 90 (P3: "def `nearestScalar` chooses its datum (`Classical.choose`)"), which the addition does not touch. `git=1` is the scratch artefact. `readme-ids-missing=0` and `layer-ids=0` hold with the unit in place.
- This roadmap's `Suggested.lean` (`lake env lean`): 6 `declaration uses sorry` warnings at lines 57, 69, 77, 89, 262 and 276, and no other message. The pins are unchanged: Mathlib 9a422c5, Tau Ceti f98bd9c.
- The full gate on a scratch copy of this package: unchanged, only `git=1` (scratch artefact).
- The dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`.
- `board.file_problems` on every deliverable: 0.

The fix for main's two warnings (`continuous_subtype_val` → `continuous_subtypeVal`) belongs in a revision of BanachAlgebras itself.
