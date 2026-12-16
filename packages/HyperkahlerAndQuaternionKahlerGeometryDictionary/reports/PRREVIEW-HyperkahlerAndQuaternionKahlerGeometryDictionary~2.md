# Review of HyperkahlerAndQuaternionKahlerGeometryDictionary (pull request #6774 at 4c4ca03)

**Verdict:** accepted

**Summary.** Accepted: a second full pass over every section, the four Lean theorems and the added RealSemisimpleLieGroups §5.8 found no false, vacuous or unowned statement and no overclaim. The head is the one the previous review read, so its two small corrections and its format note are unrepaired; one correction is kept, one is narrowed to a format note, the format note is withdrawn, and one new small correction concerns the description's merge-order block. In total: two small corrections and one format note, none blocking. Ten problems in the cited sources are recorded; one question (five works cited without their text) is left to the human reviewers.

## C01 — §1.1 cites Hit92 §2.1 for the definition of a hyperkähler structure, which Hitchin states in §1.1

A reader who opens Hit92 §2.1 finds the structures I_u and the twistor space, with the definition only recalled in passing; the displayed definition (three covariant constant orthogonal automorphisms with the quaternion identities) stands in §1.1 of the introduction, before §1.2 (Hit92 line 43). The citation of §2.1 in §1.3, for I_u, is right. In §1.1 of the README (line 249) and in the docstring of `IsHyperkahler` in `Suggested.lean`, write "Hit92 §1.1". This was C01 of the previous review; the text is unchanged.

## C02 — The merge-order block of the description names three pull requests as prerequisites for roadmaps that are already on main

The block `<!-- merge-order -->` says this pull request follows #5317 (YangMillsConnectionsAndCaloricGauge) and "depends on other authors' pull requests that add roadmaps it cites", #4352 for SmoothBundlesConnections and for SymplecticGeometry. All three roadmaps are on main, and every section the README cites from them is there as cited: YangMillsConnectionsAndCaloricGauge Conventions, §1.1, §1.3; SmoothBundlesConnections B1.4, B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5; SymplecticGeometry/HamiltonianReduction Conventions 1–2, §R1.3, §R3.0. Those pull requests revise roadmaps on main, and a revision is not a dependency. The only open pull request this roadmap needs is #6314 (LengthSpacesAndPointedLimitsDictionary, §3.1 and §3.5). The block would read: "#6314 (LengthSpacesAndPointedLimitsDictionary) → this pull request (#6774)".

## N01 — RealSemisimpleLieGroups does not name this roadmap among its consumers

The addition of §5.8 may add one sentence to `## Downstream consumers` of RealSemisimpleLieGroups, for instance "HyperkahlerAndQuaternionKahlerGeometryDictionary (§5.6 and §5.8, for the quaternion-Kähler structure of quaternionic hyperbolic space and its quotients)". The previous review also asked for changes to that roadmap's Scope and Ordering paragraphs; an addition leaves existing lines as they are, so that part is not asked for again.

## Verified sound

| target | test | computed | verdict |
|---|---|---|---|
| Conventions, 0.1 | left multiplications on ℍ | ω_I = e01+e23, ω_J = e02−e13, ω_K = e03+e12; σ(Iu,v) = iσ(u,v); (ω_K♭)⁻¹ω_J♭ = −KJ = I | agrees |
| 0.1 | right multiplications (control) | R_iR_j = −R_k; J(1,i) = (j,−k), not in (1,i)ℍ | agrees |
| 0.2 | (ω_I, ω_J, ω_J+ω_K); Aω; cω | det Q = 2−1 = 1, Q ≠ Id; volume ×\|det A\|^(2/3), metric ×\|det A\|^(1/3); g_(cω) = \|c\|g_ω | agrees |
| 0.2 | SZ24 Definitions 2.9, 2.10 at lines 344, 353 | Q positive definite; normalised det(Q)^(−1/3)Q = Id; source has no orientation clause, README adds it | supported |
| 1.1 closed triples (Lean) | f·standard triple on S⁴ minus a point; (I, J, −K) | d(fω_I) = df∧ω_I ≠ 0, Ric = 3g; IJ = K ≠ −K; Hit92 Theorem 2 (line 246) | agrees |
| 1.1 Ricci-flat (Lean) | unit S² | Σ⟨R(e₁,Ie₁)e_l, Ie_l⟩ = −2, ρ = 1, factor −½; J⁻¹IJ = −I kills tr(IA) | agrees |
| 1.2 | SZ24 §2.4 (line 341), CVZ24 Definition 1.1 and remark after (1.1) (lines 19–27) | closed definite triples; IJ = K; sign change of ω₃ allowed by CVZ24 | supported |
| 1.3 | Hit92 §2.1 (line 154); A = diag(1,1,−1) | I_u covariant constant; (I,J,−K) fails IJ = K | supported |
| 2.1 | circle on ℍ at q = 1, v = j; adjoint action | dμ(v) = k = (0,0,1); μ₁ sign gives ω_I(ξ_X,v); μ_ℂ = [α,β]; dμ_ℂ(Iv) = i dμ_ℂ(v) | agrees |
| 2.2 | circle on ℍ² at ζ = 0; closed ball at ζ = −½i | level {(q,qju)}, quotient ℍ/{±1}, slice horizontal, metric 2\|dq\|²; ball: Z = S³, dim 3 ≠ 5 | agrees |
| 2.2 | Hit92 Theorem 3 (line 270), §3.8 (line 338) | source assumes a regular value only; README adds free and proper; n = 2 is Eguchi–Hanson | supported |
| 3.1 (Lean) | y = ½qiq̄ at q = 1; F = −∗dV | dy = (dx0, dx3, −dx2), θ = dx1, triple (ω_I,ω_J,ω_K); dω_i = dx_i∧(∗dV − F); control gives 2dx_i∧∗dV | agrees |
| 3.1 (Lean) | dimension, ℓ = 0, wedge normalisation | orientation over `Fin 3` forces finrank 3; ℓ = 0 reduces to dV = 0 both sides; Gram-determinant wedge fits unit volume | consistent |
| 3.2 | extension at a centre; completeness | P₀((1+2rh)⁻¹ − (1+2rh)) = −⟨qi,dq⟩²(2h+\|q\|²h²)/(1+2rh); V ≥ N/(4\|x\|); flux −2π | agrees |
| 3.2 | SZ24 Remark 6.10 (line 2024), Hit92 §2.4 (line 217); N = 2 | multi-Taub–NUT; twistor Taub–NUT; V' = 4V, x' = x/2 gives 1/\|x'\| | supported |
| 4.1 | SZ24 §1 (line 80), CVZ24 Definition 1.2 (line 28); scaling | SZ24 allows flat, CVZ24 adds non-flat; energy ×c^(n−4), 1 at n = 4 | supported |
| 4.2 | CC21 Definition 2.1 (187), SZ24 §6.4 (2011), CVZ24 (1.2)–(1.3), 1.8 (81, 146), Hei12 1.4(ii) (181) | rates r^(−k−ε), s^(−k−n), e^(−δt); composition constant c^(δ+k); test metric order 1, not 2 | supported |
| 4.3 | CC21 §2 model 1 (line 167); L_i | Γ ⊂ SU(2) free on S³; L_iL_jL_i⁻¹ = −L_j; volume (π²/2)(ρ⁴−R⁴)/\|Γ\| | supported |
| 4.4 | SZ24 Definition 6.8 (2017), CC21 models 2–3 (169–177); R_j | V = (k+1)/(2r)+c; D_k from A_(2k−5); (qj)i(qj)‾ = −qiq̄, R_j*θ₀ = −θ₀; group order 2n = 4\|e\| | supported |
| 4.5 | q = U + Vj; CVZ24 Definition 2.3, Table 2.1 (315–345) | triple (ω_I,ω_J,ω_K); dU∧dV invariant; eight β, seven below 1; volume πβ(ρ²−R²)·Area | supported |
| 4.6 | CVZ24 (2.1)–(2.10) (243–278); SZ24 Definition 6.12 (2056) | ισ₂ι⁻¹ = σ₃^νσ₂⁻¹, ι² = σ₁, dΘ = ∗dV, Chern 2ν; rotation by π negates two forms; κ₀ = −(ν/π)log 2π | supported |
| 4.7 | SZ24 Definition 6.15 (2094), Hei12 1.4(ii), CC21 models 5–6 | triple standard under (t,x); V ≡ 1 check holds with (y₁,y₂,y₃) = (−x₂, x₁, φ) | supported |
| 4.8 | HSVZ22 (2.19) (601), SZ24 Definition 6.16 (2099) | flux 2πb; distance (2/3)(2πb/A)^(1/2)z^(3/2); volume 2π²bρ²; A' = L⁴A; invariant 4π²A | supported |
| 4.9 | growth exponents; ALF scaling | 4, 3, 2, 2, 1, 4/3; c' = c/L² | agrees |
| 5.1 | Fre99 Definition 1.1, (1.3)–(1.7), Remarks 1.17–1.20, 1.35 (90–212, 342); SZ24 3.8, 3.12 | F = z³/6: curvature 1/(2y³); y + x² not harmonic; (x, x+y) gives τ = −1+i | supported |
| 5.2 | Fre99 Definition 1.37, Proposition 1.38, (1.39)–(1.40) (351–415); cylinder ℂ/ℤ | P = (0,−1,1,0) gives τ = −1/τ̃; translation (1, i), real part (1,0) ≠ 0 | supported |
| 6.1 | flat ℍ², X = ½(L_i+R_i) | [X,J] = (L_k, 0) ∉ Q; ∇P_Q has five slots, negated by −id | agrees |
| 6.2 | m = 1; Ricci; Hum26 §2.3.2, (2.27) (636–647) | g = \|dx\|²/(1−\|x\|²)², curvature −4; Ric = −(12+4m−4) = −4(m+2); differential (A−yc)u(cx+d)⁻¹ | supported |
| RealSemisimpleLieGroups 5.8 | Killing form, bracket, curvature | B = 4(m+2)Re tr; Re tr(Y_v²) = 2\|v\|²; Re tr[Y_v,Y_w]² = −2−6\|v*w\|²; K = −1−3\|v*w\|² ∈ [−4,−1] | agrees |
| RealSemisimpleLieGroups 5.8 | chart, restriction to ℂ^m, m = 1 | (Ax+b)(cx+d)⁻¹; ½·g_𝔹 of §5.7; Killing metric 24g, curvature −1/6 = §5.3's SO₀(4,1) value | agrees |
| 7.1 freeness (Lean) | compression to V' = im(g−1) | tr_V'([B,B*]) = 0, ii* and j*j vanish on V'; 0 = t·dim V' | agrees |
| 7.1 | Car11 §2, §2.1 (158–208); NY03 §3.1, §3.3 (1019, 1259); KR24 (4.1) (986–994) | J² = −1; μ_ℝ sign gives ω_I; dimensions 4nr, 4n−4; level non-empty: \|b_m\|² = (n−m)t, \|c\|² = nt | supported |
| 7.2 | charge-one solution, numerically; d_A^* signs | ∗F − ∇Φ ≤ 2.2e−11 at two points; ∗F + ∇Φ = 0.99, 0.36; \|Φ\| = coth 2r − 1/(2r) | agrees |
| 7.3 | KS15 (2.42), (2.53)–(2.54), Definition 2.10 (736–853) | e^(πΦ) = −1 at infinity, −e^(πΦ) framed: period π; Φ(z−c) has v + c | supported |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 4.5, 5.1 | ComplexKahlerGeometry §1.3, §6.1, §7.6 | yes (main) | yes | Nijenhuis tensor and eigenbundles; Kähler identities; complex tori |
| Conventions | HamiltonianReduction Conventions 1–2 | yes (main) | yes | d⟨μ,ξ⟩ = ι_(ξ_M)ω; boundaryless second countable |
| 2.1 | HamiltonianReduction §R1.3, §R3.0 | yes (main) | yes | equivariant moment map for each ω_a; differential identity gives ker dμ |
| 2.2 | HamiltonianReduction §R3.0 | yes (main) | yes | generic form descent to the quotient of a regular level; §R3.0a (one moment map) not used |
| 2.2, 3.1, 3.2, 4.4, 4.6, 4.8, 5.1, 7.2, 7.3 | SmoothBundlesConnections B1.4, B2.2, B3.1, B4.1, B4.2, B5.2, B6.2, B6.3, B6.5 | yes (main) | yes | B6.2: ∫F = 2π for z ↦ [1:z]; README's frame (−e₃, −e₂) is negative, Chern −1 |
| Conventions, 1.1, 2.2, 4.3, 6.1, 6.2 | RiemannianGeometry Conventions, §1.1, §1.3, R4 item 7 | yes (main) | yes | R sign; HP^d with curvature bounds 1 and 4; free properly discontinuous isometric quotients, completeness |
| 3.1, 4.1, 7.2 | DifferentialGeometry Layers 0–2, 12.3, 12.4 | yes (main) | yes | forms, d, orientation; Laplace–Beltrami; volume |
| 7.2, 7.3 | YangMillsConnectionsAndCaloricGauge Conventions, §1.1, §1.3 | yes (main) | yes | closed G ⊂ U(N) with Ad-invariant inner product; F = dA + ½[A∧A] |
| 6.2 | RealSemisimpleLieGroups §5.6, §5.8 | yes (§5.6 main; §5.8 added here) | yes | torsion-free Λ acts freely, quotient complete; ball model, [−4,−1], Ric |
| 1.1, 1.3 | K3Surfaces §2.1, §5.2 | yes (main) | yes | Checks only |
| 4.5, 5.1 | LengthSpacesAndPointedLimitsDictionary §3.1, §3.5 | yes (open #6314) | yes | C_β over a circle of length 2πβ, flat of dimension 2 |

Downstream use: SZ24 Theorem 1.2 (a non-flat gravitational instanton is of one of six types), 4 clauses: gravitational instanton → §4.1; non-flat → Tau Ceti curvature tensor; flat asymptotic cone → LengthSpacesAndPointedLimitsDictionary §3.5; type ALE … ALH* → §4.2–§4.9.
Downstream use: CVZ24 Theorems 1.5 and 1.10 (Torelli for ALG and ALG*), 3 clauses: ALG or ALG* instanton of order n with parameters → §4.2 (with the triple, weight s), §4.5, §4.6; hyperkähler triple and its sign → §1.2; cohomology classes of the forms → DifferentialGeometry (outside this roadmap).
Downstream use: KR24 Theorems 4.5 and 6.5, 3 clauses: Nakajima metric on the centred Hilbert scheme → §2.2, §7.1; reduced space M⁰_k → §7.3; its smooth hyperkähler structure → cited from KS15 and AH88, stated as outside the roadmap.

- Source locators read at the cited place: 58, in 12 texts (SZ24, CVZ24, CC21, Hei12, HSVZ22, Hit92, Fre99, Hum26, Car11, NY03, KR24, KS15); all found; one weak (C01).
- Library declarations opened at the pin: `CovariantDerivative.leviCivitaConnection` (Mathlib, CovariantDerivative/LeviCivita.lean), `TauCeti.Manifold.Orientation`, `TauCeti.riemannianVolumeForm`, `TauCeti.SmoothForm.hodgeStar`, `TauCeti.alternatingFormInner`, `kahlerTwoForm`, `hom_eq_zero_iff_isClosed_and_nijenhuis_eq_zero`; Tau Ceti has no hyperkähler declaration.
- Cross-roadmap citations resolved: 9 roadmaps, 31 sections, all present and stating what is used.
- Elaboration: `Suggested.lean` elaborates; the only messages are four "declaration uses `sorry`". One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp_all`, `aesop`) closes none of the four theorems.
- Elaborated types of the 8 declarations compared with the README statements: same hypotheses; `T2Space` only on Ricci-flatness, as the Conventions say.
- Dependency check: `depcheck: 36 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed.
- Earlier remarks: C01 not repaired (kept as C01); C02 not repaired (narrowed to N01); N01 (no source in §5.8) withdrawn: an added section needs no source line, and its routes derive the statements from §5.3 and §5.7.

Overlap check: read HamiltonianReduction, SmoothBundlesConnections, ComplexKahlerGeometry; nothing shared. None mentions hyperkähler, special Kähler or quaternion-Kähler structures; K3Surfaces §2.1 builds only the K3 triple; SpecialFunctionsRankOneSymmetricSpaces assigns the geometry of quaternionic hyperbolic space to RealSemisimpleLieGroups, where §5.8 is added.

Source independence: 12 passages compared with 8 sources, none shared beyond formulas and lists of hypotheses; largest share SZ24, 31 of 161 source mentions; contents compared with SZ24 (seven sections, collapsing first, classification in §6): independent.

Research link: the vocabulary of Sun–Zhang's classification of gravitational instantons (SZ24, Theorem 1.2), the Chen–Viaclovsky–Zhang Torelli theorems (CVZ24, Theorems 1.5, 1.10), Kottke–Rochon's L²-cohomology of Nakajima and monopole metrics (KR24, Theorems 4.5, 6.5) and Humbert's entropy rigidity (Hum26 §2.3); rests on the README's Downstream consumers and the sources read.

## Not verifiable

- HKLR87, Sal82, Bes87, Nak99, AH88: paywalled, cited by locator only; the README says so. Each stands beside an open source that was read (Hit92 Theorem 3 and §9.2, NY03 §3.1, KS15 §2.7) or supports a result the roadmap cites and does not state.
- The docstring's reason that the hyperkähler quotient is not statable (no smooth group action on the level of a triple of moment maps at the pins) was judged by searching the library, not by an attempted statement.
- Ownership against board packages: the index of packages under review was empty.

Automatic checks set aside as false positives: the citation search listed three Lean names as found nowhere (`ADHMData.eq_one_of_unitaryAction_eq`, `ADHMData.realMoment`, `IsHyperkahler.ricciTensor_eq_zero`); they are this roadmap's own declarations in `Suggested.lean`.

## Source issues

- **Error** in SZ24 at Remark 3.10, p. 12: the source says the monodromy in special holomorphic coordinates lies in √−1ℝ² ⋊ SL(2, ℝ); it should be ℂ² ⋊ SL(2, ℝ), the real part of the translation being the affine holonomy (flat cylinder ℂ/ℤ); affects nothing.
- **Error** in SZ24 at Definition 6.12(2), p. 38: the source says the ℤ₂ of the ALG*-I*_k end covers the rotation by π on the circle factor; it should cover θ₂ ↦ −θ₂ as in CVZ24 §2.1, since the rotation negates two forms of the triple; affects nothing.
- **Error** in KS15 at the discussion after (2.42), p. 18: the source says the circle action has period 2π/m and is non-trivial for 0 < t < 2π/m; it should be period π/m, since e^((π/m)Φ) is a framed transformation times the central −1; affects nothing.
- **Error** in KS15 at Definition 2.10: the source says the centre is v/m; it should be v, since by (2.54) a translation by c replaces v by v + c whatever the mass; affects nothing.
- **Misprint** in KS15 at the sentence before (2.54): the source says it pulls back by z ↦ z + c; it should be z ↦ z − c, which gives the displayed Φ(z − c); affects nothing.
- **Gap** in HSVZ22 at §2.2, after (2.20): the source says b = 0 in (2.19) gives ℝ times a flat 3-torus, but then V = 2πbz/A vanishes; it should take a positive constant potential with a flat connection; affects nothing.
- **Gap** in Hit92 at Theorem 3: the source assumes only that ζ is a regular value; it should also assume that G acts freely and properly on the level, so that the quotient is a manifold; affects nothing.
- **Misprint** in Car11 at §2, the real moment map, p. 4: the source writes xx* − yy* with y a row vector, a matrix minus a scalar; it should be xx* − y*y; affects nothing.
- **Misprint** in Hum26 at §2.3.2: the source calls Z ⊂ Q the unit ball; it should be the unit sphere, since (2.27) uses each J ∈ Z as a complex structure; affects nothing.
- **Misprint** in Hum26 at (2.27): the source writes K_x(x, Jv); it should be K_x(v, Jv), the curvature of span(v, Jv); affects nothing.

## For the human reviewers

- Five works (HKLR87, Sal82, Bes87, Nak99, AH88) are cited by locator without their text; the README's References say so. Each supports a result the roadmap does not state or stands beside an open source giving the same statement.
