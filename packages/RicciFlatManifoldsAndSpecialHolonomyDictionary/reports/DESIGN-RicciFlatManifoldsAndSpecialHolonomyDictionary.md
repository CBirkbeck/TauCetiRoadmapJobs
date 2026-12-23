# Design report: DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary

## What the design covers

`packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md` is a dictionary roadmap in
nine layers and 30 sections (one target each in `design/plan.json`, 89 Checks, 5 gap records). The layers
are worked back from the 22 filed definitions:

| Layer | Sections | Why it is there |
| --- | --- | --- |
| 1 Linear G₂-structures | 1.1 G₂-forms, metric, orientation; 1.2 the compact G₂, dimension 14, open orbit, uniform openness; 1.3 the ℝ⊕ℂ³ and ℝ³⊕ℝ⁴ splittings and the positivity of definite triples | every G₂ notion of Layers 5–8 is pointwise one of these |
| 2 Calabi–Yau manifolds and cones | 2.1 Calabi–Yau manifolds (Kähler + CalibratedGeometry §5.3 normalised Ω); 2.2 Riemannian and Kähler cones; 2.3 Calabi–Yau cones (filed) | used by the AC, ACyl, torsion-free and TCS sections |
| 3 Asymptotically conical metrics | 3.1 AC Riemannian (added); 3.2 AC Kähler (filed); 3.3 AC Calabi–Yau (filed); 3.4 Candelas–de la Ossa (filed) | filed Layer 1 |
| 4 Asymptotically cylindrical metrics | 4.1 ACyl Riemannian (HHN15, added); 4.2 Calabi–Yau cylinders and ACyl Calabi–Yau threefolds (filed) | TCS inputs |
| 5 G₂-structures | 5.1 G₂-structures; 5.2 torsion-free; 5.3 homotopy (all filed) | |
| 6 Holonomy and moduli | 6.1 G₂-holonomy metrics; 6.2 moduli spaces (filed) | |
| 7 Hypersymplectic | 7.1 hypersymplectic; 7.2 torsion-free hypersymplectic (filed) | |
| 8 Twisted connected sums | 8.1 building blocks (added); 8.2 polarising lattices (filed) and configurations; 8.3 ϑ-hyperkähler rotations (added, homonym kept apart); 8.4 twisted and extra-twisted connected sums (filed) | |
| 9 Compact IHS manifolds | 9.1 holomorphic symplectic and IHS; 9.2 BBF form; 9.3 deformation equivalence and K3^[n]-type; 9.4 Fujiki constant; 9.5 RR polynomial; 9.6 ℓ-adic transport; 9.7 Lagrangian fibrations | filed Layer 3; independent of Layers 1–8 |

Three filed entries are owned by HyperkahlerAndQuaternionKahlerGeometryDictionary (open, #6774 in
the board's order, earlier than this roadmap) and are cited, not restated: definite triples (§0.2),
hyperkähler manifolds (§§1.1–1.2), hyperkähler rotations (§1.3). The design follows the triage
(`target.md`) except where noted under "Beyond the filed text".

Every research theorem the filed text names as a theorem (Fernández–Gray, Ricci-flatness of
torsion-free G₂, holonomy G₂ iff π₁ finite, Joyce's moduli theorem, Kovalev's theorem, Matsushita's
theorems, Fujiki's relation, the spinor correspondences, the Hodge numbers of IHS manifolds) is a
"Cited fact, not a target" in the style of WrappedFukayaCategoriesDictionary. Facts with elementary
routes are targets: the metric of a G₂-form, dimension 14 and the open orbit, the holonomy criterion
(via the planned RiemannianGeometry holonomy section), Ricci-flatness of Calabi–Yau manifolds, the
homogeneity of Ω₀, the ∗φ_ω formula, the matching conditions of both gluings, and
Riemann–Roch through IndexTheory §7.3.

No `Suggested.lean` is written at the design stage, and the README carries no backticked name of its
own; the proposed Lean names are in `plan.json`.

## Adversarial pass

Every row was computed in this job; "OK" means the statement survived on the instances listed.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 metric of a G₂-form | φ₀ at e₁ | `ι_(e₁)φ₀ = e²³+e⁴⁵+e⁶⁷`; square `2(e²³⁴⁵+e²³⁶⁷+e⁴⁵⁶⁷)`; wedge with e¹⁶⁷, e¹⁴⁵, e¹²³ each `+e¹…⁷` (sign of moving e¹: +; 67|45→45|67: +; 4-form past 3-form: +) → `6e¹…⁷` | OK, B(e₁,e₁) = e¹…⁷, standard orientation | Conventions witness |
| 1.1 uniqueness of (g, vol) | `g⊗vol = g′⊗vol′` | `vol′ = c vol`, unit volume of g/c is `|c|^(−7/2)` vol ⇒ `|c| = 1`, positivity ⇒ c = 1 | OK | route written |
| 1.1 scaling | 8φ₀, −φ₀, c = −1 | `B_(cφ) = c³B`: g scales `c^(2/3)` (8 → 4), vol `c^(7/3)` (8 → 128 = 2⁷); −φ₀: same g, orientation −e¹…⁷ | OK | Check |
| 1.1 non-example | e¹²³ | `ι_u e¹²³ ∈ Λ²⟨e¹,e²,e³⟩`, square = 0 ⇒ B ≡ 0 | not a G₂-form | Check |
| 1.2 dimension | dim count; Bryant split | 49 − 35 = 14; `𝔰𝔬(7) = 𝔤₂ ⊕ [ℝ⁷]`, 21 − 7 = 14; scalars act on φ₀ by 3c ≠ 0 | OK | route |
| 1.2 −Id | (−Id)*φ₀, (−Id)*ψ₀ | degree 3: −φ₀; degree 4: ψ₀ | −Id ∉ G₂, fixes ψ₀ (CHNP15 Remark 2.7) | Check |
| 1.2 SU(3) ⊂ G₂ | `diag(e^(iα_j))` | Σα = 0 fixes ω₀, Ω₀; α = (π,0,0): z₁ ↦ −z₁, e²⁴⁶ ↦ −e²⁴⁶ | OK / non-member | Check |
| 1.3(a) ℝ⊕ℂ³ | Re Ω₀; iΩ₀ | `Re(dz₁dz₂dz₃) = dx²⁴⁶ − dx²⁵⁷ − dx³⁴⁷ − dx³⁵⁶` (two i's give −); `z ↦ e^(−iπ/6)z` multiplies Ω₀ by −i, so `i·(−i) = 1` | OK | Check corrected from e^(+iπ/6) during the pass |
| 1.3(b) β and positivity | θ = (ω_I,ω_J,ω_K); (ω_I,ω_J,−ω_K) | `ι_(∂₀)θ = (dx¹,dx²,dx³)`; Σε ι ι θ = 2(e¹²∧θ₃ + e²³∧θ₁ + e³¹∧θ₂) = 6e⁰¹²³ ⇒ β = e⁰¹²³; negated third form: each term −2 ⇒ β = −e⁰¹²³ | positive / not positive | definition of positivity added |
| 1.3(b) φ_θ a G₂-form | θ standard | `φ_θ = A*φ₀`, A = diag(−1,−1,1,…) on (t, x): `dt¹²³ ↦ dt¹²³`, `−dtᵃω_a ↦ +dtᵃω_a` for a = 1, 2; det A = 1; `B(∂_(t¹)) = (3ω₁²∧dt¹²³)/6 = dt¹²³dx⁰¹²³`, `B(∂_(x⁰)) = (2+2+2)/6 · dt¹²³dx⁰¹²³` | OK | Conventions witness |
| 1.3(b) general positive ω | ω = Aθ, det A > 0 | `s = Aᵀt`, `ds¹²³ = det A dt¹²³`; rescaling s, θ by `det(A)^(1/3)` reduces to φ_θ; `Q = AAᵀ det(A)^(−2/3)`, det Q = 1 | OK (FY17 Lemmas 2.2, 2.5) | stated for positive ω only |
| 1.3(b) negative ω | (ω_I,ω_J,−ω_K) | `B(∂_(t¹)) = +dt¹²³dx⁰¹²³`; `ι_(∂₀)φ = dt¹e¹ + dt²e² − dt³e³`, the three terms of `(ι φ)²∧φ` each −2 ⇒ `B(∂_(x⁰)) = −dt¹²³dx⁰¹²³` | B indefinite: not a G₂-form | see Doubts 1 |
| 1.3 Check ω = 2θ | | ω_aω_b = 8δ vol ⇒ Q = Id, μ = 4vol, g_ω = 2g (vol scales c² in dim 4); `(Id⊕√2)*θ_a = 2θ_a` | OK | Check rewritten |
| Normalisation constant | n = 1, 2, 3 | `(−1)^(n(n−1)/2) iⁿ`: i, (−1)(−1) = 1, (−1)(−i) = i, equal to `i^(n²)`; factor `(n!/2ⁿ)^(1/2)` = 2^(−1/2), 2^(−1/2), (3/4)^(1/2); n = 2: ω_I²/2 = vol = ¼(ω_J²+ω_K²); n = 3: `Ω₀∧Ω̄₀ = −8i vol` | OK | Conventions witnesses |
| Cone potential | flat ℂ | `(i/2)∂∂̄|z|² = (i/2)dz∧dz̄ = dx∧dy`; CKG d^c = i(∂̄−∂): dd^c = 2i∂∂̄ ⇒ ¼dd^c; filed ½dd^c needs d^c = (i/2)(∂̄−∂) | OK with the convention fixed | Conventions |
| 2.1 Ricci-flat | flat ℂⁿ; `e^(z₁)dz₁∧dz₂` | flat: Ric = 0; `|e^(z₁)|` non-constant on unitary frames | non-example of normalisation | Check |
| 2.2 cone Ricci criterion | S^(m−1); S²(2) in dim 3 | warped f = r: `Ric(V,W) = Ric_L − (k−1)g_L`; S^(m−1): (m−2)g; S²(2): `Ric_L = g_L/4 ≠ g_L` | OK / not Ricci-flat | Check |
| 2.3 homogeneity | general | `L_(r∂_r)Ω₀ = ∇_(r∂_r)Ω₀ + Σ Ω₀(…, ∇_(X_i)(r∂_r), …) = nΩ₀` from ∇(r∂_r) = Id | follows from the other conditions | added as Prove |
| 2.3 ℂ⁴/±, ℂ³/± | det(−Id) | +1 / −1; parallel forms on flat ℂ³∖0 are constant multiples of Ω₀, none invariant | CY cone / not | Check |
| 2.3 conifold | Σz² = 0 | residue form degree 4 − 2 = 2 in z; `|z| ∝ r^(3/2)` ⇒ degree 3 in r | OK | Check |
| 3.1 ends | doubled cone on ℝ×L | Φ(r,x) = (ψ(r),x), Φ*g − g₀ = 0 for r ≥ R+2; `Ric(∂_t,∂_t) = −(m−1)f″/f < 0` where f″ > 0 | AC with K = ∅, two ends | Check (no hypothesis added: filed form kept) |
| 3.1 AE vs AC | `h = |x|^(−λ−2) sin|x|` | `∂^αh = O(|x|^(−λ−2))` all α: AE for |α| ≤ 2; fails `O(|x|^(−λ′−j))` once j > λ − λ′ + 2 | AE, AC of no rate | Check |
| 3.2 Eguchi–Hanson rate | n = 2 Calabi metric | potential `r² + c r^(−2) + …`; `|i∂∂̄ r^(−2)|_(g₀) ~ r^(−4)` | rate 4 | Check, source CH13 §4.1 |
| 3.2 scaling | c²g | `c²(dr² + r²g_L) = d(cr)² + (cr)²g_L` | OK | Check |
| 3.3 phase datum | e^(iθ)Ω, Ω₀ fixed | `Φ*(e^(iθ)Ω) − Ω₀ → (e^(iθ)−1)Ω₀`, length `|e^(iθ)−1| |Ω₀|` | not AC unless θ ∈ 2πℤ | Check |
| 3.4 coordinates | x = z₁+iz₂, y = z₁−iz₂, z = −(z₃+iz₄), w = z₃−iz₄ | `xy − zw = z₁²+z₂² + z₃²+z₄²` | OK | stated |
| 3.4 dilation | λ > 0 | r ∝ `|z|^(2/3)` ⇒ `δ_λ*g₀ = λ^(4/3)g₀`; δ_λ fixes E pointwise ⇒ area of `λ^(−4/3)δ_λ*g` is `λ^(−4/3)a` | OK | Prove + Check |
| 3.4 SU(2)² action | point of Y | `[[as, at],[bs, bt]] = (a,b)ᵀ(s,t)`, det 0; h acts on [s:t] transitively | OK | Check |
| 4.1 exp vs polynomial | `(1+e^(−t))h`, `(1+t⁻¹)h`; ℝ×X | k = 0: e^(−t) vs t⁻¹; ℝ×X with X⊔X, U = (−1,1)×X | OK / not ACyl / ACyl | Checks |
| 4.2 normalisation | model cylinder | `ω³ = 3 dt du ω_I² = 6 dt du vol`; `(du−idt)∧(du+idt) = −2i dt∧du`; `σσ̄ = ω_J²+ω_K² = 4vol` ⇒ `(i/8)(−8i) = 1` | OK | Check |
| 4.2 type | du − i dt | `= −i d(t+iu)`: (1,0); dt − i du: (0,1) | OK | Check |
| Cylinder G₂ witness | standard triple | `(e¹,e²,e³) = (dθ, du, −dt)`: `e¹²³ = dθdtdu`, `−e³ω_K = dtω_K`, det +1 | orientation dθ∧dt∧du∧vol | Conventions |
| 5.1 x₁φ₀ | ℝ⁷ | zero on x₁ = 0; `x₁φ₀ = |x₁|(−φ₀)` for x₁ < 0 | not a G₂-structure on ℝ⁷; orientation flips | Check |
| 5.2 CY product | unitary frame | dθ∧ω₀ + Re Ω₀ = φ₀ term by term (with x¹ = θ) | OK | Check |
| 5.2 λ³φ | | `(λ³)^(2/3) = λ²` | OK | Check |
| 5.3 ±φ₀ | ℝ⁷ | orientations ±e¹…⁷; `−φ₀ = (−Id)*φ₀` | not homotopic; homotopic up to diffeomorphism | Check |
| 6.1 criterion | T⁷; S¹×V | Hol(T⁷) = {1}; Hol(S¹×V) fixes ∂_θ ⇒ ⊆ SU(3) ≠ G₂ | contained, not equal | Checks |
| 6.2 variants | T⁷ | holonomy {1} ≠ G₂ | only in the "contained" variant | Check |
| 7.1 filed φ₀ identity | e⁴…⁷ = dx⁰…³ | `e¹⁴⁵+e¹⁶⁷ = dt¹(dx⁰¹+dx²³)`, `e²⁴⁶−e²⁵⁷ = dt²(dx⁰²−dx¹³)`, `−e³⁴⁷−e³⁵⁶ = −dt³(dx⁰³+dx¹²)` | OK | Check |
| 7.2 ∗φ_ω | θ, then ω = Aθ | `∗(dσ¹∧θ′₁) = dσ²³∧θ′₁` (norm² 2 checks); φ∧∗φ = 7vol; cofactor identity checked on diag(a₁,a₂,a₃); coefficient `½·c⁻¹·c³·c⁻²·… = ½` ⇒ `∗φ = μ − Σ_cyclic dtᵇᶜ∧(Q⁻¹ω)_a` | OK; coclosed ⟺ d(Q⁻¹ω) = 0 (Q⁻¹, as filed, not Q) | Prove |
| 7.2 non-torsion-free | (ω_I, ω_J, (1+½sin x⁰)dx⁰³+dx¹²) | closed; q = diag(1,1,1+½sin x⁰); `d((1+½ sin x⁰)^(1/3)ω_I) = (1/6)(1+½ sin x⁰)^(−2/3) cos x⁰ dx⁰²³` | hypersymplectic, positive, not torsion-free | Check |
| 8.1 ℙ³ block | blow-up along a quartic pencil base curve | `−K_Z = 4H − E` primitive; fibre class 4H − E; `N = ℤH|_S`, `H|_S² = 4` | building block; N = ⟨4⟩ | Checks |
| 8.3 A_ϑ | general ϑ; π/2 | `A_ϑ = [[c,s,0],[s,−c,0],[0,0,−1]]`, det = 1, A² = Id; `e^(iπ/2)(ω^I − iω^J) = ω^J + iω^I` | isometry, SO(3), CHNP15 Def. 3.9 | Prove |
| 8.3 flat example | ℝ⁴/ℤ⁴, x¹↔x², x³↦−x³ | `L*ω_I = dx⁰² − dx¹³ = ω_J`, `L*ω_J = ω_I`, `L*ω_K = −ω_K` | π/2-rotation | Check |
| 8.4 rectangular matching | F = (u, −t, θ, r) | `F*φ₋ = dθdtdu + du r*ω^I₋ + dθ r*ω^J₋ − dt r*ω^K₋` | equal to φ₊ iff r*ω^I₋ = ω^J₊, r*ω^J₋ = ω^I₊, r*ω^K₋ = −ω^K₊ | Check |
| 8.4 extra-twisted matching | t(z) = e^(iϑ)z̄ | `dz₋∧dz̄₋ = −dz₊∧dz̄₊`; dt-part ⇒ r*ω^K₋ = −ω^K₊; `Re(dz∧A)` determines A ⇒ `e^(−iϑ) r*(ω^I₋ + iω^J₋) = ω^I₊ − iω^J₊` (Nor23 (1.7)); ϑ = π/2: v₋ = u₊, u₋ = v₊ | OK | Prove + Check |
| 9.1 ∫(σσ̄)ⁿ > 0 | Darboux | sign `(−1)^(n(2n−1))(−2i)^(2n) = 4ⁿ > 0`; n = 1: σσ̄ = 4 vol | OK | Check |
| 9.2 phase / normalisation | e^(iθ)σ; 2σ | factors e^(−iθ), e^(iθ); 2σ: 4^(n−1) and 4^(2n−1); n = 1 unchanged | OK; first draft claimed failure for n ≥ 1 | Check corrected to n ≥ 2 |
| 9.3 non-example | K3 vs 2-torus | b₂ = 22 vs 6 | not deformation equivalent | Check (replaced an unsourced twistor claim) |
| 9.4 Fujiki | K3; K3^[n]; rescaling | c = 1; `(2n)!/(n!2ⁿ)`: 1, 3; c ↦ λ^(−n)c; polarisation: coefficient of tⁿ, `C(2n,n)∫αⁿβⁿ = 2ⁿ c q(α,β)ⁿ` | OK | Prove (no cited input beyond Fujiki's relation) |
| 9.5 RR polynomial | K3; K3^[2] | t/2 + 2; `(t+6)(t+4)/8 = (t²+10t+24)/8`: a₂ = 1/8 = 3/4!, a₀ = 3, a₁ = 5/4 ⇔ `∫c₂α² = 30 q(α)` with td₂ = c₂/12 | OK | Checks |
| 9.6 lifting datum | k = ℂ, R = ℂ[[s]] | no embedding ℂ((s)) → ℂ restricts to the identity of ℂ (ι(s) would be a root of s − ι(s)) | a draft Check about the constant family was wrong | replaced by the n = 1 Check |
| 9.7 Lagrangian | elliptic K3; S^[n] → ℙⁿ; S₁×S₂ → S₁ | 2-forms vanish on curves; fibre over distinct points = Π E_(b_i); σ restricts to σ₂ ≠ 0 | OK / OK / not Lagrangian | Checks |

Context and generality: every Riemannian statement is for smooth Hausdorff second-countable
manifolds without boundary (Conventions); 6.1 assumes M connected; 6.2 closed M; the ACyl Riemannian
definition keeps HHN15's closed domain `[0, ∞) × X`, the filed AC and ACyl Calabi–Yau definitions keep
their open domains, and a Check in §3.1 shows the open domain does not count ends.
Imported lemmas: every Prove route uses targets, named supplier sections or pinned declarations;
routes that would need a cited theorem are stated as consequences "with the cited theorem" (the filed
equivalence of §7.2 through Fernández–Gray) or avoided (the TCS torsion is measured by `d∗φ_T`).

## Notions moved down from later roadmaps

None. The positivity of definite triples (§1.3) belongs with
HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2, an earlier roadmap that is still a pull
request; it is planned here in a section of its own that says so (gap record
`positive-definite-triples`, supplier this roadmap).

## Planned supplier additions (gaps)

| Slug | Supplier, where | What the package adds | Needed by |
| --- | --- | --- | --- |
| riemannian-holonomy | RiemannianGeometry, end of Layer 1 | Hol_x(g) ⊂ O(T_xM) as SmoothBundlesConnections §B5.2 for the Levi-Civita connection on the orthonormal frame bundle (§B3.3); conjugation; Hol(f*g), Hol(c²g); holonomy principle for tensors | 6.1, 6.2 |
| spin-diffeomorphism | SpinGeometry, end of Layer 4 | diffeomorphisms with a lift to a fixed spin structure; subgroup containing the identity component; two lifts each | 5.3, 6.2 |
| deformation-equivalence | ComplexKahlerGeometry, end of Layer 1 | chains of proper holomorphic submersions over connected bases; equivalence relation; diffeomorphic fibres (SmoothBundlesConnections §B1.5) | 9.3 |
| normal-complex-space | ComplexComparisonPartII, end of Layer C-1 | analytic spaces with integrally closed domain local rings (Mathlib `IsIntegrallyClosed`); complex manifolds are normal | 9.7 |
| positive-definite-triples | this roadmap, §1.3 | the sign β_ω, β_(Aθ) = det(A)β_θ, φ_ω of positive triples | 7.1, 7.2 |

Each of the four supplier sections was searched for by object first: RiemannianGeometry and
SmoothBundlesConnections have holonomy of principal connections and parallel transport but no
Riemannian holonomy group (RiemannianGeometry uses holonomy only inside the proof of Synge's
theorem); SpinGeometry §§4.2–4.4 have lifts and the torsor of lifts but no diffeomorphism action;
ComplexCurveModuli Layer 2 has only restricted families of nodal curves and K3Surfaces §3.1 only K3
families; ComplexComparisonPartII uses "normal analytic space" (§C4.5, citing SGA 1) without a
section defining it. The Needs lines cite the additions in layer form (`RiemannianGeometry Layer 1`
and so on), which the section check resolves.

## Proposed Part IIs

None. The theorems this dictionary cites (Fernández–Gray, Joyce's moduli theorem, Kovalev's gluing,
Beauville's and Fujiki's theorems, Matsushita's theorems) are material for later roadmaps on the
papers listed under Downstream consumers, not extensions of a supplier.

## Ownership and duplication

Searched by object with `roadmaps grep` over main and the 450 open heads (patterns for G₂-structure,
positive 3-form, Spin(7), holonomy G, twisted connected, hypersymplectic, Calabi–Yau cone,
asymptotically conical/cylindrical, conifold, Candelas, Fujiki, Beauville–Bogomolov, K3^[, Lagrangian
fibration, irreducible symplectic, Riemann–Roch polynomial, deformation equivalen, normal complex
space, Riemannian holonomy) and grepped the pinned libraries. Findings:

- HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774) owns definite triples, hyperkähler
  structures and rotations (cited); it puts compact IHS manifolds and higher-dimensional AC
  Calabi–Yau metrics outside its scope (its Scope, last item).
- MinimalModelProgramDictionary §6.2 owns the resolved conifold (cited).
- MeanCurvatureFlowDictionary has AC *hypersurfaces*; DonaldsonThomasTheoryDictionary algebraic
  Calabi–Yau threefolds; ExceptionalThetaCorrespondencesForG2 §0.1 and LocalLanglandsCorrespondenceForG2
  the split G₂ and Spin(7) over local fields: different objects.
- MotivesAndAlgebraicCycles (on main) uses "K3^[n]-type" in a Check of §7.4 without defining it; it is
  earlier in the order and cannot cite this roadmap.
- Pinned Tau Ceti has the split octonions with their automorphism group and `TauCeti.Octonion.g₂EquivDerivationLieAlgebra`
  (split, over fields), the real division octonions `TauCeti.DivisionOctonionReal`, the K3 lattice
  `TauCeti.IntegralLattice.k3Lattice` and `TauCeti.IntegralLattice.IsPrimitiveEmbedding`; no compact G₂,
  no G₂-forms, no parallel transport along curves for Levi-Civita, no holonomy group of a metric.
- No declaration of the plan has the fully qualified name of a declaration of a roadmap I could read.

Board packages under review: the index lists none.

## Overlaps with open pull requests

`roadmaps overlaps RicciFlatManifoldsAndSpecialHolonomyDictionary` reports that no roadmap of this
name exists yet (expected at design). For each supplier I listed the open pull requests that revise
it and read the cited ids at their heads:

- SmoothBundlesConnections at #6771: §§B2.5, B3.3, B5.0, B5.2 present.
- SchemeAndStackFoundations at #4629 ("divide the remaining large layers into sections") and #7685:
  §§4.14, 5.8 present.
- ComplexKahlerGeometry and ComplexComparisonPartII at #3027: §§2.5, 4.1, 5.3, 5.5, 6.1 and §§C-1.1,
  C5.4, C6.6 present. CharacteristicClasses at #2772: §§3.2, 6.1 present.
- GeometricTopology at #1791, #3784, #6794, #7219, #7229, #7237, #7657, #7658, #7660: §§1.3, 3.1 present.
- CalibratedGeometry, RiemannianGeometry, SpinGeometry, K3Surfaces, IndexTheory, PositiveMass and the
  three open dictionaries: no other open pull request changes them.

No cited id is dropped, and no citation needs an open revision's numbering.

## Sources

All 22 manifest sources were read from the worker's cache (arXiv, certified), except CdlO90
(uncertified, cited by pages 246–268, settled). Locators were checked in the extractions; witnesses:
CHNP15 lines 456 (eq. (2.2)), 459–465 (eq. (2.3)), 498–503 (Remark 2.7, Lemma 2.8), 520–530
(Definitions 2.11–2.12), 560–579 (eqs. (2.16)–(2.18)), 697–743 (Definitions 2.29–2.32, Proposition
2.33, Theorem 2.35), 822–840 (Definitions 3.1, 3.3), 856–882 (Theorem 3.4, Definition 3.5, Lemma 3.6),
936–948 (Definition 3.9, eqs. (3.10)–(3.11)); Bry05 lines 79–92, 104–135, 355–365, 530–571; CGN25 lines
17–32, 137–142, 355–446, 452–466; Nor23 lines 132–151, 314–350, 362–372; CH24 lines 74–135, 205–212;
CH13 lines 101–153, 601–608, 653–663; LZ26 lines 187–192; HHN15 lines 63–93; FY17 lines 55–90,
198–251; Liu24 lines 159–171, 210–232, 260–271, 1403–1411; SZ24 lines 344–354; CVZ24 lines 19–27;
KR24 line 1165; Huy99 lines 123–132, 262–316, 346–367; DHMV24 lines 141–158, 212–257, 287–293; Cha16
lines 189–207; MSYZ25 lines 61–69; Mat99 lines 19–55, 66–70; Mat01 lines 12–17; Mat00 lines 19–29.

Numbering: CHNP15 is cited in arXiv v3 numbering, where the hyperkähler rotation is Definition 3.9;
CGN25 and Nor23 cite it as Definition 3.10, presumably the published numbering, which I could not
read. The manifest's version note says so.

Works the classical-literature rule sent me to, with no copy found (fetched without
`--missing-out`, manifest unchanged):

- Joyce, *Compact Manifolds with Special Holonomy* (2000), for "holonomy G₂ iff π₁ finite" (CHNP15
  cites it at p. 245): OUP returned 403. The fact keeps the citation CHNP15, Proposition 2.33.
- Fujiki, *On the de Rham cohomology group of a compact Kähler symplectic manifold* (1987), for
  Fujiki's relation (Mat99, Theorem 3 cites Theorem 4.7, Lemma 4.11, Remark 4.12): the Project Euclid
  page has no PDF. The fact keeps the citations Huy99, 1.11 and DHMV24, Section 2.1.
- Both attempts also hit an arXiv rate limit (HTTP 429), so the service reported "network trouble".

Other quoted theorems keep the citation of the opened text: Fernández–Gray (CHNP15 Theorem 2.35 and
Bry05 Proposition 2, which proves it), Schouten (Bry05 Section 2.1), Beauville's theorem that S^[n] is
IHS (Mat99, Example; Cha16 Theorem 2.4 (ii)), Ricci-flatness of torsion-free G₂ (CHNP15 after
Definition 2.32, citing Salamon). Joyce's moduli theorem is carried in the filed wording without a
locator, as a statement of what the definition excludes; no manifest source states it.

No text is requested; no `needs-references.toml` was written.

## Dependency check output

```
$ tauceti-roadmap … gate --candidate packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md --only RicciFlatManifoldsAndSpecialHolonomyDictionary --order merge-order/ORDER.txt --content <content>
candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)
depcheck: 88 roadmaps, 363 edges, 0 problem(s)

$ tauceti-roadmap … gate --sections packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md --name RicciFlatManifoldsAndSpecialHolonomyDictionary --content <content>
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 2d8a86a41b4b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. `roadmaps resolve` on the README:
"Cross-roadmap citations found nowhere: None. Lean names found nowhere: None", with the note that it
could not see the pinned Lake packages; I checked all 25 backticked library names at the pins by hand
(file and namespace for each; e.g. `ContinuousAlternatingMap.wedge` in
`TauCeti/Analysis/Normed/Module/Alternating/Wedge/Specializations.lean`, `Matrix.specialOrthogonalGroup`
in `Mathlib/LinearAlgebra/UnitaryGroup.lean`, `TauCeti.IntegralLattice.k3Lattice` in
`TauCeti/LinearAlgebra/IntegralLattice/K3Lattice.lean`). `validate_plan` returns no problem;
`design_summary`: 9 layers, 30 targets, 89 tests, 5 gaps (5 for suppliers). `sources check`: 0
problems.

## End goal

The filed "Why it matters" opens with census figures, not an end goal, and no consumer roadmap
names one; the Summary names no end goal.

## Filed text

| Filed entry (filed layer) | Where in the design | Status |
| --- | --- | --- |
| Calabi–Yau cone (1) | §2.3 (with §§2.1–2.2) | reworded: normalisation of §2.1, `ω₀ = (i/2)∂∂̄r²` stated with the d^c convention under which the filed `(1/2)dd^c r²` holds; Checks 1–3 same |
| Asymptotically conical Kähler metric (1) | §3.2 (with §3.1) | same; the PositiveMass §0.1 comparison is §§3.1–3.2; Checks same |
| Asymptotically conical Calabi–Yau manifold (1) | §3.3 | same; Checks same |
| Candelas–de la Ossa metric (1) | §3.4 | reworded: defined by its properties, "size" fixed as the area of E; the explicit potential, existence and uniqueness carried as cited facts (CdlO90 uncertified); Checks same, Check 1 through the cited uniqueness |
| Asymptotically cylindrical Calabi–Yau manifold (1) | §4.2 | same; Checks same |
| Definite triple of 2-forms (2) | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2, recalled in the Layer 7 opening | same normalisation `2Q`; the filed Checks are §0.2's Checks (standard triple Q = Id; dependent and anti-self-dual triples; μ-independence and `Q ↦ AQAᵀ`) |
| G₂-structure (2) | §5.1, with §§1.1–1.2 | moved: the linear algebra and Checks 1 and 3 to §1.1, Check 2 to §1.2; the open orbit and stabiliser are targets of §1.2; the spinor correspondence is a cited fact |
| Hypersymplectic structure (2) | §7.1 | same; Checks same |
| G₂-holonomy metric (2) | §6.1 | same: "contained in G₂ iff torsion-free G₂" a target; parallel spinor and π₁ statements cited facts ("a theorem" as filed); Checks same |
| Moduli space of G₂-holonomy metrics (2) | §6.2 | same; Joyce's theorem carried as not part of the definition; Checks same |
| Polarising lattice (2) | §8.2 (with §8.1) | same; the "usual hypotheses" sentence a cited fact; Checks same |
| Torsion-free G₂-structure (2) | §5.2 | same; Fernández–Gray and Ric = 0 cited facts ("theorems, not part of the definition" as filed); Hol ⊆ G₂ in §6.1; Checks same |
| Torsion-free hypersymplectic structure (2) | §7.2 | same, including "equivalently (a lemma)" as filed; see Doubts 1 |
| Twisted connected sum (2) | §8.4 (rotation in §8.3) | same; Kovalev's theorem a cited fact; Checks same |
| Homotopy of G₂-structures (2) | §5.3 | same; the spinor equivalence a cited fact; Checks same |
| Beauville–Bogomolov–Fujiki form (3) | §9.2 (real and integral form), §9.6 (ℓ-adic transport) | moved: the ℓ-adic part has its own section after §9.4, whose Fujiki constant it uses; Checks same |
| Fujiki constant (3) | §9.4 | same; existence "an input" as filed |
| Hyper-Kähler manifold of K3^[n]-type (3) | §9.3 | same, with the general deformation equivalence beside it |
| Riemann–Roch polynomial (3) | §9.5 | same; the HRR identity a target through IndexTheory §7.3, χ(O_X) = n + 1 through cited Hodge numbers; Checks same |
| Lagrangian fibration (3) | §9.7 | same; "smooth fibres are complex tori" and Matsushita's theorem cited facts; Checks same |
| Hyperkähler manifold (3) | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §§1.1 and 1.2, recalled in the Layer 9 opening | §1.1 is the filed definition (parallel orthogonal I, J, K with IJ = K); §1.2 asks the four-dimensional triple to be oriented, where the filed text and CVZ24 allow `ω₃ ↦ −ω₃`; the filed Checks are there (§§0.2, 1.1, 1.3, 4.1) |
| Hyperkähler rotation (3) | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3 | same (SO(3) rotation of the triple, fixed metric); its Checks are §1.3's; the TCS homonym is §8.3 |

Citations as filed: the filed names "HyperkahlerAndQuaternionKahlerGeometry", "MinimalModelProgram"
and "LengthSpacesAndPointedLimits" (all "proposed") follow to
HyperkahlerAndQuaternionKahlerGeometryDictionary, MinimalModelProgramDictionary and
LengthSpacesAndPointedLimitsDictionary. "CanonicalKahlerMetrics (proposed)" exists nowhere (main,
open heads, board, merge order); the noncompact Calabi–Yau metrics it was meant for are §§2.1 and 3.3
here. "ComplexCurveModuli Layer 2 (analytic families)" is carried as a comparison in the supplier
contracts (nodal curves only). "RepresentationTheory/SpinRepresentations" is carried in the supplier
contracts (its Layer 4). "Completed/IntegralLattices" and "Completed/HopfRinow" are carried under
"From completed roadmaps". All other filed citations (CalibratedGeometry 1, 4.3, 5.3;
ComplexKahlerGeometry; RiemannianGeometry; PositiveMass 0.1; K3Surfaces §§2.1, 3.1, 5.2;
SmoothBundlesConnections B2.5, B5.2; SpinGeometry Layers 4–5; GeometricTopology §§1.3, 3.1;
DifferentialGeometry Layers 0–1; AlgebraicTopology; EtaleCohomologyFoundations §F.2.2 and Layer EC.6
(through §§F.2.1, F.2.2, F.4.2); SchemeAndStackFoundations §§4.14, 5.8; ComplexComparisonPartII;
ComplexTori; FourManifolds through the cited §0.2) appear on Needs lines or in the contracts.

## Beyond the filed text

- Sections added as prerequisites: §§1.1–1.3 (linear G₂ algebra, the positivity of definite
  triples), §2.1 (Calabi–Yau manifolds), §2.2 (cones), §3.1 (AC Riemannian), §4.1 (ACyl Riemannian),
  §8.1 (building blocks), the configuration part of §8.2, §8.3 (ϑ-hyperkähler rotations), §9.1
  (holomorphic symplectic and IHS manifolds), the general deformation equivalence of §9.3 and the
  general lifting datum of §9.6.
- Targets added: uniqueness of the metric of a G₂-form; dimension 14, the open orbit and uniform
  openness; the homogeneity of Ω₀ as a consequence; Ricci-flatness of Calabi–Yau manifolds; the ∗φ_ω
  formula; the positive-triple G₂ lemma; the closed G₂-structure of the twisted connected sum with
  exponentially small `d∗φ_T`; the extra-twisted matching criterion; Riemann–Roch from IndexTheory.
- Checks added (beyond the filed ones): the 8φ₀ scaling; −Id and ψ₀; the SU(3) element; the 1.3
  splittings; `e^(z₁)dz₁∧dz₂`; S²(2) cone; the doubled cone; the AE-not-AC metric; the phase datum of
  §3.3; the incomplete cone; the ACyl exponential test; the (0, 1) phase; `x₁φ₀`; T⁷ translations;
  S¹ × V holonomy; the non-torsion-free hypersymplectic triple; the identity is no ϑ-rotation; the flat
  π/2-rotation; ϑ = 0; the IHS non-examples; 2σ; K3 vs torus; Cha16's constant; the 9.6 Checks.
- Comparisons added: φ₀ of comass 1 (CalibratedGeometry §1.1, CHNP15 (2.9c)); the octonions and the
  split G₂; the configuration of a rotation; HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3 for
  §8.3.
- Conventions with witnesses: the wedge normalisation, B_φ, the two Ω normalisations, the cone
  potential, decay-rate signs, the hypersymplectic 3-form, the cylinder G₂-form.

## Doubts about the filed text

1. **Torsion-free hypersymplectic, "equivalently (a lemma)".** For a definite triple that is not
   positive in the sense of §1.3 the 3-form `dt¹²³ − Σ ω_a ∧ dtᵃ` is not a G₂-form. Instance: the
   constant triple `(ω_I, ω_J, −ω_K)` on ℝ⁴ is closed with q = Id, so it is torsion-free by
   `d(Q⁻¹ω) = 0`; but for φ built from it `B(∂_(t¹), ∂_(t¹)) = dt¹²³∧dx⁰¹²³` while
   `B(∂_(x⁰), ∂_(x⁰)) = −dt¹²³∧dx⁰¹²³`, so B is indefinite and φ is not a G₂-form for either
   orientation. The equivalence holds for positive triples, which §§1.3 and 7.1–7.2 state and prove.
   FY17, Lemma 2.2 (as stated, "maximal definite subspace") and Liu24's remark after Definition 2.1
   omit the same orientation condition. The filed statement is carried as filed in §7.2; the README
   states nothing that contradicts it.
2. The filed "Fujiki constant" Needs line attributes the Beauville–Bogomolov–Fujiki form to
   HyperkahlerAndQuaternionKahlerGeometry; that roadmap puts compact IHS manifolds outside its scope,
   and the form is §9.2 here.
3. The filed "Why it matters" says no roadmap states the 22 definitions; three are owned by
   HyperkahlerAndQuaternionKahlerGeometryDictionary (§§0.2, 1.1–1.3).
4. The filed `ω₀ = (1/2) dd^c r²` holds with `d^c = (i/2)(∂̄ − ∂)`; with ComplexKahlerGeometry's
   `d^c = i(∂̄ − ∂)` the factor is 1/4. The design fixes `ω₀ = (i/2)∂∂̄r²` and states both (a choice of
   convention, not a change of statement).
5. The filed Candelas–de la Ossa entry says the metric is "given by an explicit Kähler potential" and
   has "size a"; CdlO90 could not be read (paywalled), so the potential is cited and the size is fixed
   as the area of the exceptional curve.

## Suspicious text

None. Nothing in the filed text, the triage, the open pull requests or the sources asked for an action
outside the job.

## Files written

- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/plan.json`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml` (locators, `cited_for` and the
  CHNP15 version note updated; no entry added or removed)
- this report
