# DESIGN-HeightsOfFilteredBinaryForms

## What the design covers

The design is `packages/HeightsOfFilteredBinaryForms/design/README.md` with `design/plan.json`. It has 8 layers, 42 targets and 90 tests, and one gap, which is planned as a section of this roadmap. The validator returns no problems: "design of HeightsOfFilteredBinaryForms: 8 layers, 42 targets, 90 tests, 1 gap (1 for suppliers)".

Every statement of the filed T1–T5 (board issue #37138) is planned. The layers come from the dependencies, worked back from the final targets:

- **Layer 1: binary forms with coefficients in a submodule system.** The K-matrices of forms (1.1), local coefficients and jets (1.2), division and the exactness lemma (1.3), and interpolation at distinct points (1.4).
- **Layer 2: saturated families.** Definitions and operations (2.1), fibres, rank and degree (2.2), jets (2.3), saturation and the saturated join (2.4), Frobenius pullbacks (2.5), and saturated filtrations of forms (2.6).
- **Layer 3: meets and saturated joins over an infinite field.** This is filed T1(j), separated because only 6.3 and 6.6 use it, and it needs K infinite.
- **Layer 4: data, sections, generated sections and specialisations.** Filed T2(a)–(f), the sections part of (l), (n) and (o).
- **Layer 5: hull families and h_E.** Filed T2(g)–(o).
- **Layer 6: product filtrations, jet pairings, the generic pairing, the defect and the slope inequality.** Filed T3, with G2.
- **Layer 7: Frobenius pullback of data and Frobenius limits.** Filed T4.
- **Layer 8: over an arithmetic Gaussian geometry.** Filed T5, with G3.

The order agrees with the filed §§1–5 only where the dependencies force it. Two departures follow the dependency lines:

- the evaluation of sections off the points (4.4) comes before the generated sections (4.5), because 4.5's rank formula uses 4.4(a);
- interpolation is a statement about forms (1.4), for every family of multiplicities, because both 4.3 and the asymptotic independence 6.5(a) use it.

## Filed numbering and design sections

Part II and four planned consumers cite the filed numbers. This table is also in `plan.json`, in the consumers' "what" fields.

| Filed | Design |
|---|---|
| Notation (forms, local coefficients) | Conventions; 1.1, 1.2 |
| Notation (integer-step within R) | Conventions, "integer steps within R" (as ArakelovDegreesOnArithmeticGaussianGeometriesPartII names it) |
| T1(0) exactness | 1.3(a) |
| §1 definitions (graded, closed, saturated, operations) | 2.1; saturation and ∨ in 2.4; pullbacks in 2.5; fibre, rank, degree in 2.2; jets in 2.3; saturated filtrations in 2.6 |
| §1(a) | 2.1(b); 2.4(a); 2.5(b) |
| §1(b)–(h) | 2.2(a)–(g) |
| §1(i) | 2.3(a)–(c) |
| §1(j) | 3.2(a)–(c), with 3.1 |
| §1(k) | 2.2(h); 2.5(c), (d) |
| §2 definitions | 4.1 (data, sections, co_e, Λ_E, ρ), 4.4 (n(a), spec_p), 4.5 (G), 5.1 (H_e), 5.4 (h_E) |
| §2(a) | 1.2(c) |
| §2(b) | 4.2 |
| §2(c) | 4.3(a), from 1.4 |
| §2(d) | 4.3(b) |
| §2(e) | 4.4(a)–(d) |
| §2(f) | 4.5(a), (b), (d); the kernel lemma 4.5(c) |
| §2(g) | 5.1(a), (b) |
| §2(h) | 5.2 |
| §2(i) | 5.3(a)–(c) |
| §2(j) | 5.4(a) |
| §2(k) | 5.4(b)–(d) |
| §2(l) | 4.6(a) (sections); 5.5 (radii, shifts) |
| §2(m) | 5.6 |
| §2(n) | 4.6(c); 5.7(d) |
| §2(o) | 4.6(b) (sections); 5.7(a)–(c) |
| §2 Checks | Checks of 4.1, 4.4, 5.2, 5.4 |
| §3 definitions | 6.2 (j_g, J_g for families), 6.3 (gp, gd), 6.4 (J_g for saturated filtrations), 6.5 (Φ_E, T_E) |
| §3(a) | 6.5(b), from 6.5(a) (filed route step 1) |
| §3(b), (c) | 6.6(a), (b) |
| §3(d) | 6.7 |
| §3(e) | 6.3 (gp), 6.2(c) (constants), 6.4(b)–(f) (G2 bounds) |
| §3(f), (g), (h) | 6.8(a), (b), (c) |
| §4 definitions (Fib, Fr_f, FL) | 7.2, 7.3 |
| §4 input F | 7.1 |
| §4(1), (2), (4) | 7.3 |
| §4(3), (5), (6), (7), (8), (10) | 7.4 |
| §4(9) | 7.5 |
| the setting of §5 (integral and reduced data, co_e) | 8.1 |
| §5(M) | 8.2 |
| §5(A); §5(B) first two claims | 8.3 |
| §5(B) rank bound; §5(C) | 8.4 |

## Decisions

- **Generality (G1).** The definitions of Layers 1, 2 and 4 hold over every field. Layers 3, 5 and 6 need K infinite, except 6.1, 6.2 and 6.5(a). The Frobenius limits of 7.3–7.5 are for K infinite and perfect of characteristic p.
  - Pullbacks (2.5) and input F (7.1) are stated for every q with (αX + βY)^q = α^qX^q + β^qY^q on K, which the source calls the expand condition. A Frobenius datum is needed only where φ⁻¹ is used (7.2). This is wider than the filed "Frobenius datum", and it is the generality of the source (LC/ExpandCondition.lean `pullIsSaturated`, LC/PowIdentity.lean).
  - The fibre formula 2.5(c) holds for every q ≥ 1, without additivity. The route says so.
- **G2.** The jet pairing is defined at every filtration z: for families in 6.2 and for saturated filtrations in 6.4. All six G2 bounds are stated in 6.4(b)–(f), plus geodesic concavity. The integer-step forms are 6.2(b) and 6.4(a).
  - The definition was checked at the source: J for families is the q-limit of (⟨Π_q z, 1_(jets_q)⟩ − ⟨Π_q 0, 1_(jets_q)⟩)/q (SF/SaturatedFiltration.lean lines 27–28 of the extraction). Π_q z is the product of the shifts shift_i(z), i < q (line 20).
  - The source proves the bounds for every z (SF/LimUnderLeMatrix.lean: upper bound line 60, Lipschitz bounds lines 70 and 79, concavity line 84, superadditivity line 52). It proves the agreement with the integer-step integral in SF/PullEqMul.lean line 40.
- **G3.** 8.2 is ArakelovDegreesOnArithmeticGaussianGeometriesPartII §4.1, which was re-read at the package head of that roadmap. Its error card κ·log N + 3λ(card ι + 2·card κ), at ι of size e, κ of size 2ΣR and N = (2H)^(e−1), is 2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR). The constant 90 is a consequence (8.3). Its arithmetic was recomputed, including the step log(14μ) ≤ 4μ·log(2μ) at μ = 1.
- **G4 (placed data).** Fib, Fr_f and FL are stated on placed data (N ⊆ P¹(K) = `OnePoint K`, z on P¹(K)) with the standard matrices of determinant 1. Data with matrices are the presentation, and 7.2(a) proves independence of the matrices.
- **G5 (names).** Conventions, "Names". Proposed Lean names (plan.json) are in the namespace FilteredBinaryForm and avoid AAC26's identifiers. For example, the saturated filtration of data is hullFiltration (the source uses saturatedFiltration), and the Frobenius limit is placedFrobeniusLimit (the source uses frobeniusLimit).
- **G6.** The tautological line is a Check of 2.2 and 2.3, and it is used again in 2.4, 2.5, 3.2, 6.2, 6.3, 6.5–6.7. The vector-bundle reading is stated once and not used.
- **G7.** The off-point lower bound (LC/ValuationBound.lean, lines 21–28 of the file) stays outside the roadmap, stated in Scope.
- **Routes completed here that the filing marked as the development's (T2).** Each route below is written in full in the README:
  - saturation, 2.4. The join is directed, preimages commute with directed joins, and minimality follows.
  - pullbacks, 2.5(b)–(d). Additivity gives l^q = l^(q)(X^q, Y^q), components multiply by l^(q), and ranks are additive on the residue decomposition.
  - T1(j), 3.1–3.2. The filed outline is complete given 3.1(b).
  - interpolation, 1.4. It is an induction on the points through the one-point division 1.2(d), with no unique factorisation; this is this roadmap's route.
  - the kernel lemma 4.5(c), which carries the rank formula 4.5(d) and the saturation of hulls 5.1(a). It is an induction on e′, decomposing monomials into l·(…) + l_p·(…) and applying 1.3(c).
  - asymptotic independence, 6.5(a). It uses the stacked jet map on 𝔟(e + Q), with kernel V_q·𝔟(e) by saturation, and the convergence of the image ranks to rank T. This is the development's argument (SF/ConstSubSub.lean lines 56–87), written out.
  - existence of the generic pairing, 6.3. Use the layer cake over the finitely many values together with the cofinite limit 3.2(c), including the case 𝔟′ = const z_b for gp(z; c).
  - existence of the jet pairing at every z, 6.2(b). The steps are the integer-step computation, an exact averaging identity t_q(z) = ∫_0^1 t_q(disc_(1,θ) z) dθ for every q, shift equivariance, uniform Lipschitz bounds and density of truncations. The averaging identity at the limit is the source's (SF/PullEqMul.lean line 42); this route is this roadmap's.
  - input F(ii), 7.1(b), given 7.1(a). It uses minimality, the fibre inclusion of pullbacks and equality of first moments.
- **The one outline left** is 7.1(a), the per-point lemma that pulls back local conditions with increasing levels (LC/ExpandCondition.lean). The README names the step that carries the difficulty: the equivariance of pull_q under substitution. Through 7.1(b) and 7.2(b), every Frobenius limit rests on it, as the triage foresaw.
- **Ownership of 6.1 (product filtrations).** Products of filtrations a ↦ ∏_i (y_i)_a in Sub(q) are a general construction on finite-mass systems. Neither ContinuousRankLatticesAndFiltrations nor its Part II states it (searched by object: CRL §10.3 has only the powers (x_a)^ι in a Check; CRL2 §8.2 treats maps f : L → L′). Both roadmaps are in pull requests, so 6.1 is planned here as a section of its own, with a gap entry (supplier this roadmap) saying where it belongs: ContinuousRankLatticesAndFiltrationsPartII Layer 8.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, substitution is a right action | e = 2, f = X, γ = [[1,1],[0,1]], δ = [[1,0],[1,1]] | (f∘γ)∘δ = 2X + Y = f∘(γδ); f∘(δγ) = X + Y | holds; left action excluded | Check in 1.1 |
| Conventions, ev_p(f∘γ) = ev_(γp)(f) | e = 2, γ as above | both (f_0 + f_1)p₂ + f_1p₁ | holds | witness in Conventions |
| Conventions, local coefficients = f∘g⁻¹ | g = [[1,−a],[0,1]], f = X², e = 3 | f(x + a) coefficients a², 2a, 1 | holds | Check in 1.2 |
| Conventions, integer steps and m(y) | 1_S within 1; 0 within 0; const_(1/2) | m(1_S) = mass + rank S − mass = rank S; const_(1/2) is W at 1/2, 0 at 1 | holds; const_(1/2) has no integer steps | witnesses |
| 1.1(a) exact division | u nonzero; W = K² | L·m_u = 1 holds coefficientwise on W^e | holds | none |
| 1.2(c) second rows | increasing vs decreasing levels, g = 1, g′ = [[1,0],[1,1]], e = 2 | decreasing X_0 = K, X_1 = 0: K·Y vs K·(X + Y) | needs increasing levels | Check added |
| 1.2(d) division at P_g | l = λ_g | λ_g·1 ∈ LC(2), 1 ∉ LC(1) | needs l(P_g) ≠ 0 | Check added |
| 1.3(a) exactness | a = (1,1)ᵀ, J = (1 −1) | a·b + s·J = [[1,0],[1,0]] + [[0,0],[−1,1]] = 1 | holds | Check |
| 1.3(b) | p = 0 | ev_0 = 0 on Form_(e+1), e ≥ 1, but l_0 = 0 | needs p ≠ 0 | Check |
| 1.4 interpolation | k = 1; points 0, ∞ with q = (1,1); coincident points | kernels X^q Form_e, XY Form_e; coincident: J = (f_0, f_0), kernel rank (e+1)·mass | needs distinct points | Checks |
| 2.1 saturation | l_p·Form; (X² + Y²)·Form over ℝ and over ℂ | 1 ∉ l_p Form_0 = 0; over ℂ, X − iY ∉ 𝔟(2) = 0 | the definition tests only K-rational l | Checks |
| 2.2(a)–(g) | tautological line in K², e = 0, 1, 2, … | rank 𝔟(e) = e − 1 (e ≥ 1), increments 0,1,1,…, degree 1, fibre K·p | holds | Check |
| 2.2 degree | (X² + Y²)·Form over ℝ | rank 𝔟(e) = max(e − 2, 0): rank 1, degree 2, fibre ℝ at every real point | holds; degree not seen by fibres | Check |
| 2.2 finite degree at mass 1 | u ∈ 𝔟(d) | rank 𝔟(e) ≥ e − d + 1, so e − rank 𝔟(e) ≤ d − 1 | every family of the field system has finite degree | Check |
| 2.3(a), (d) | tautological line at g = 1 | jets_2 = {((0,u_0),(u_0,u_1))}, rank 2; truncation kernel rank 1 | holds | Checks |
| 2.4 | l_p·Form; tautological + const(K(1,0)) | sat = const W; Y·(0, X^(e−1)) in the sum, (0, X^(e−1)) not | ∨ is not the sum | Checks |
| 2.5 pullbacks | tautological line, q = 2, char 2, e = 4, 5 | e_r = (2,2), (3,2); ranks 2, 3; e − rank = 2 = 2·degree | holds | Check |
| 2.5(a) | q = 1 | pull_1 = identity | holds | statement |
| 2.6 | left-constancy dropped | a ↦ const W (a < 0), const 0 (a ≥ 0): fibre not left-continuous at 0 | condition needed | Check |
| 3.1(a) | T = {s} | rank–nullity, an equality | holds | Check |
| 3.1(b) | F_2, h = XY(X+Y), 𝔞 = Form_e × h·Form_(e−3) | evaluation ranks ≤ 1, rank 𝔞(e) = 2e − 3 > e for e ≥ 4; (a) at e + #T = 4: 5 ≤ 3 + 2 | (b) false over F_2; K infinite needed | Check |
| 3.2 | tautological line, const(K(1,0)) | ranks 2 + 0 = 1 + 1; degrees 0 + 0 + [∞ ∈ T] ≤ 1 | holds, equality when ∞ ∈ T | Check |
| 4.1 sections | z_v = 0; k = 1; const_(c_v); k = 0 | S(e) = ∏λ_v^(R_v)·Form_(e−ΣR), rank max(e − ΣR, 0)·mass; ∏_(j<e) z_(R−j); order R_v − c_v; Form_e | holds | Checks |
| 4.2 | one point, z = 0, R = 1 | S(e) = λ·Form_(e−1): λ·1 ∈ S(2), 1 ∉ S(1) | needs l(P_v) ≠ 0 | Check |
| 4.3(b) | k = 1; z_v = 0 | m(z) + R·mass + e·mass; (e + ΣR)·mass | holds | Checks |
| 4.4 | one point, p ≠ P and p = P | ev_p S(e) = z_(R−e+1), spec_p = z; ev_P S(e) = z_R | needs p off the points | Check |
| 4.5(d) | one point, z = 1_S, R = 1 | S(1) = S, S(2) = S × W, G(1,2) = S × S; rank 2 rank S = rank S(1) + ρ_1 | holds; G ≠ S | Check |
| 4.6(a) | (g, 0, 0) vs (g, const_1, 1) | levels (const_1)_(1−j) = W: both Form_e | holds | Check |
| 5.1–5.2 hulls | k = 0; one point; z_v = 0 | H_e = const W (e ≥ 1); const z_(R−e+1); const 0 (e ≤ ΣR), const W after | holds | Checks |
| 5.3 | one point at P | fibre_P(H_e) = z_(R−e+1), ev_P S(e) = z_R | (b) needs p off the points | Check |
| 5.4(d) | z_v = 0 | 2·mass·(1 + ⋯ + ΣR) = ΣR(ΣR + 1)·mass; second-moment sum −R² + R² = 0 | holds | Check |
| 5.5 | one point shifted by q | h′(p) = shift_q(z) | holds | Check |
| 5.6(a) | k = 0; k = 2 | W ⊆ 0_0 = W; (z_0)_a ∩ (z_1)_b ⊆ h_(a+b) | holds | Checks |
| 5.7(c) lax | points 0, ∞, 1_(ℓ₁), 1_(ℓ₂) in K², lax graded map of V ⊇ ℓ ⊇ 0 | section ranks 0,2,4,6 → 2·12 − 10 − 12 = 2; after: 1,2,4,6 → 26 − 22 = 4 | norm can rise; inequality direction confirmed | Check |
| 6.1 | Π_q 0 vs 0^q; d(Π_q const_0, Π_q const_1) | m = mass·q(q−1)/2 vs 0; d² = q·mass | shifted product ≠ power | Checks |
| 6.2 j_g | tautological line at 0, z = 1_L | j = 1 if L = K(0,1), else 0 = rank(fibre ∩ L) | holds | Check |
| 6.2(f) upper bound | z = 2·1_L, L = K(0,1) | J_4 ∩ (L × L × W × W): u_0 = 0, rank 3, J = 1 < ⟨1_L, 2·1_L⟩ = 2 | strict in general | Check |
| 6.2(c) shifts | const S, const_c | ⟨1_S, const_c⟩ = c·rank S | holds | Check |
| 6.2(b) integer case | z with integer steps within R, q ≥ 2R | middle levels give j exactly; 4R boundary levels each ≤ 3R·mass | t_q = j + O(R²·mass/q) | route |
| 6.2(b) averaging | correction term [a ≤ 0]·rank J_q over θ ∈ [0,1] | contributes −rank J_q/2 to both pairings, cancels | exact for every q | route |
| 6.3 | c(p) = 1_(K·p) against const(1_L) | gp = 0 = rank(𝔟 ∧ const L), ⟨c(p), 1_L⟩ = 1 for p ∈ L | strict at special points | Check |
| 6.4(b) | c = const(z) | ‖z‖² ≤ ⟨z, z⟩ ≤ ⟨z, z⟩ | equalities | Check |
| 6.4(d) | Reshetnyak with (w′, w, x, x′) | d(w′,x)² + d(w,x′)² ≤ d(w,x)² + d(x′,w′)² + 2d(w,w′)d(x,x′), the pairing form after cancelling norms | holds | route |
| 6.5(b) | tautological line, one point, z = 1_L | rank(𝔟(e) ∩ S(e)) = e − 2 or e − 1, so Φ = −1 or 0 | agrees with j − degree | Check |
| 6.6(a) | same | 0 ≤ rank(K·p ∩ L) with equality off L; −1 < 0 | holds | Check |
| 6.6(a) equality for H_e | nested hulls | Σ_(j<n) ρ_(min(e,j+1)) = rank S(e) + (n − e)ρ_e, giving rank S(e) − (e − ΣR)ρ_e on both sides | holds | statement |
| 6.7 | one point; tautological filtration with z = 1_L | T(h_E) = ‖z‖²; T(c) = δ − 1 ≤ gp(c, h_E) = 0 | holds, equality iff L = K(0,1) | Checks |
| 6.8 | two lines; y = 1_(ℓ₃); one point | h = const_1; 0 + 0 < 1; distance bound an equality at one point | holds | Checks |
| 7.1(b) | q = 1; one point at a and a^q | h′ = h; both sides q·z | holds | Checks |
| 7.1(b) level index | n′(a) vs q·n(a/q) | q⌈a/q⌉ ≤ ⌈a⌉ + q − 1 | n′(a) ≤ q·n(a/q) | route |
| 7.2 rounding | const_(1/2) at one point | disc_(1,0)(const_(1/2)) = const_0 (floor, CRL §3.3(b)), at distance mass^(1/2)/2 | Fib rounds down | Check (first draft said const_1; corrected) |
| 7.3 | const_(1/2) at one point | lab_f = const_(p^(−f)⌊p^f/2⌋) → const_(1/2); = for p = 2 | FL recovers non-integer jumps | Check |
| 7.4 | two lines, u = 1_(ℓ₃) | ‖const_1‖² = 2 ≤ 4; 0 ≤ 1 | holds | Check |
| 7.5 | N = {0, ∞} ⊆ P¹(F_p) | p^e(z_0 ⊞ z_∞) = p^e z_0 ⊞ p^e z_∞ | holds | Check |
| 8.1(a) | points 0 and P; four points at P = 2 | minor −P; P¹(F_2) has 3 points | no reduced data | Checks |
| 8.1(b) | one point at 1, e = 3 | rows (1,1,1), (0,1,2), (0,0,1), max 2 ≤ (2H)² = 4 | holds | Check (first draft misread the rows; corrected) |
| 8.1(a) H ≥ 1 | det m_v = 1 | some entry nonzero | the filed hypothesis "H ≥ 1 if k ≥ 1" is a consequence | stated as a consequence |
| 8.2 | z_v = const_(R_v); e = 1, ΣR = 1 | Λ_E = W^κ, δ = 0: −error ≤ 0; error 3λ(5) = 15·log 10 | holds | Checks |
| 8.2 N ≥ 1 | k = 0, H = 0, e ≥ 2 | N = 0 would break ADAGG2 §4.1 | k ≥ 1 assumed in 8.2; k = 0 trivial | hypothesis k ≥ 1 kept |
| 8.3 constant | μ = 1, e = 3, ΣR = H = 1 | 4 log 2 + 21 log 14 ≈ 58.2 ≤ 90 log 2 ≈ 62.4; log 14 ≈ 2.64 ≤ 4 log 2 ≈ 2.77 | holds | Check |
| 8.3(A) | ΣR = 0 | 0 ≥ −90e²·log(2He), log 0 = 0 | holds; route corrected (first draft said both sides vanish) | route fixed |
| 8.4 | one point; z_v = 0 | equal ranks; max(e − ΣR, 0) on both sides | jump 0 | Checks |

Context (item 2 of the pass): every statement that needs K infinite says so at its layer head or in its hypotheses (Layer 3, Layer 5, 6.3–6.8, 7.2–7.5). Lean contexts are left to the package. Vacuity (item 6): every quantified datum is tied to the construction, for example E′ in 6.8(a) has the matrices of E, and E′ in 7.1 has the twisted first rows. Interfaces (item 11): every promised map has a target (the stacked jet map 4.1, specialisation 4.4, Fib and Fr_f 7.2, reduced data 8.1).

## Notions moved down from later roadmaps

None. Every notion is stated here or taken from a roadmap earlier in the merge order or on main.

## Proposed Part IIs

None beyond the planned HeightsOfFilteredBinaryFormsPartII (board target #37139), which continues this roadmap. The off-point jet-pairing bound (G7) would go into Layer 6 here if a later roadmap needed it.

## Gaps

- `product-filtrations`: products of filtrations of Sub(1) in Sub(q), with additive joint rank measures and compatibility with ⊞, dilations and shifts. Needed by 6.1–6.4. The supplier is this roadmap, as section 6.1. It belongs with ContinuousRankLatticesAndFiltrationsPartII Layer 8, which is still in a pull request.

## Sources

AAC26 is the only source. It is certified, and the key is the family's. No text is missing, and no `needs-references.toml` was written.

The files read for the design are all in the worker's cache at 91ea0fd:

- SF: GradedFamily, SaturatedFamily, SaturatedFiltration, Data, SaturatedHull, SubSat, FreeAlgebraLePow2, OtherEqOfForallGeIff, SatTendstoAtTopCiSup, TendstoCofinite, ValueEqZero, StepBound, LimUnderLeMatrix, SqrtBound, PullEqFam, PullEqMul, ConstSubSub and Frobenius;
- LC: ExpandCondition, PowIdentity, ValuationBound and SumIdentity;
- PLC: OneCoordSub and AppRangeCondition;
- BSF: TendstoFinsetSumOnePoint;
- FH: LogDegCondition, TruncTerm, GeneralTypeAdjoin and EHp;
- MDD: ScalarColumnImage.

Line witnesses (AAC26 extraction lines):

- the sections, the hull family and the defect: SF/Data.lean lines 32–42;
- the definition of pullbacks: SF/GradedFamily.lean line 28;
- the Frobenius datum: SF/Frobenius.lean lines 48–58;
- asymptotic independence: SF/ConstSubSub.lean line 66;
- the kernel lemma: SF/SaturatedHull.lean lines 158 and 172;
- H_e saturated: SF/SaturatedHull.lean line 204;
- input F: LC/PowIdentity.lean lines 52 and 98;
- the per-point pullback lemma: LC/ExpandCondition.lean line 195;
- the laws of FL: PLC/AppRangeCondition.lean lines 34–112;
- (A) and (B): FH/GeneralTypeAdjoin.lean lines 80 and 92;
- the entry bound (2H)^(e−1): FH/TruncTerm.lean line 88;
- the rank jump: FH/GeneralTypeAdjoin.lean line 65.

The manifest's locator is folder-level. Its version_note and cited_for (the 42 design sections) were updated, and the manifest check returns no problems.

## Ownership against open work, and overlaps

- `roadmaps grep` returned no match on main or in any open roadmap pull request for "jet pairing", "filtered vanishing", "hull famil" and "generic pairing".
  - "saturated famil" matches TaylorBoundsAndDepthsOnHeightTwoFormalGroups on main (saturated families of vectors over a valuation ring) and MinimalSurfacesInThreeManifolds (sweep-outs), which are other objects.
  - "Frobenius limit" matches the inverse Frobenius limits of AInfCohomology, AdicSpacesPartIV and ArcTopologyAndDescent on main, and HodgeTateAndCanonicalSubgroups, which are other objects.
  - "local coefficients" matches roadmaps about local systems, which are other objects.
- The board's packages hold no other package of these objects. The board-package index is empty.
- `roadmaps overlaps` on ContinuousRankLatticesAndFiltrations, its Part II, ArithmeticGaussianGeometriesPartII and EntropyProfilesAndGaussianModels finds no other open pull requests changing them, no dropped ids and no ids defined only by an open revision.

The supplier texts were read at:

- ContinuousRankLatticesAndFiltrations #6941 at 6bd1b31, ContinuousRankLatticesAndFiltrationsPartII #7002 at 17e47b7, ArithmeticGaussianGeometriesPartII #7255 at ebe5873 and EntropyProfilesAndGaussianModels #7099 at e54258b;
- ArakelovDegreesOnArithmeticGaussianGeometries at its package README on the board (round FIX-RT~1, f6d4e73) and ArakelovDegreesOnArithmeticGaussianGeometriesPartII at its package README (PKG, 04c41f3). Both are in the merge order (509 and 510);
- CATZeroSpaces on main at c73f8cf.

## Citations resolved

`roadmaps resolve` on the README lists two leads, both expected: ArakelovDegreesOnArithmeticGaussianGeometriesPartII §§3.3 and ArakelovDegreesOnArithmeticGaussianGeometries §2.1 are "no roadmap … on main or in an open pull request". These two roadmaps are board packages earlier in the merge order, and the sections exist in their package READMEs. No Lean name is unresolved.

The content repository's reader was run on a scratch tree holding the README, the seven cited roadmaps and the two board packages (gen_umbrella `Tree.refs`). It reads 523 references and leaves 0 unresolved:

| roadmap | references |
|---|---|
| this roadmap | 195 |
| ContinuousRankLatticesAndFiltrations | 232 |
| ContinuousRankLatticesAndFiltrationsPartII | 48 |
| ArakelovDegreesOnArithmeticGaussianGeometriesPartII | 23 |
| ArithmeticGaussianGeometriesPartII | 14 |
| ArakelovDegreesOnArithmeticGaussianGeometries | 5 |
| CATZeroSpaces | 3 |
| EntropyProfilesAndGaussianModels | 3 |

None of the 195 internal references points forward or to its own section. One unresolved reference ("ContinuousRankLatticesAndFiltrations §3.2, and 0 = …" read as §0) was fixed by rewording.

Mathlib and Tau Ceti names were read at the pins:

- Mathlib: `Polynomial.homogenize`, `MvPolynomial.IsHomogeneous`, `Matrix.det_fin_two`, `Matrix.adjugate_fin_two`, `Infinite.exists_notMem_finset`, `Filter.cofinite`, `OnePoint`, `add_pow_char_pow`, `PerfectRing`, `frobeniusEquiv`, `Polynomial.expand`, `MeasureTheory.integral_prod`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `Real.log` and `ZMod`;
- Tau Ceti: `MvPolynomial.linearSubst`, `Polynomial.homogSubst`, `Polynomial.homogSubst_mul_matrix`, `TauCeti.SpecialLinear.frobeniusBinaryForms` and `TauCeti.SpecialLinear.binaryForms`.

ContinuousRankLatticesAndFiltrationsPartII cites `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, which is not at this pin. The README therefore cites Reshetnyak's inequality as CATZeroSpaces §1.3, which is on main.

## Dependency check

```
candidate: HeightsOfFilteredBinaryForms is not in the merge order yet; checked as if placed after ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the intake inserts it when its design is accepted)
depcheck: 47 roadmaps, 159 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Other checks

- The full gate was run on a scratch copy, with a placeholder Suggested.lean and metadata: every check is 0 except `depcheck=1` ("NOT IN ORDER", expected at the design stage) and `git=1` (the scratch copy is not a repository).
- `design.validate_plan` returns `[]`.
- `board.file_problems` returns `[]` for the README, plan.json, sources.toml and this report.
- `gates.manifest_text_problems` returns `[]`.

## Untrusted text

Nothing in the sources, the issue text or the supplier READMEs asked for any action. No passage is quoted.
