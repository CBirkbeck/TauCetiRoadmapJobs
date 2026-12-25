# Review of RicciFlatManifoldsAndSpecialHolonomyDictionary (pull request #9035 at 4113bca)
**Verdict:** accepted

**Summary.** Accepted: no findings. Every convention and headline was recomputed and holds: φ₀ with its metric, orientation and dual ψ₀, the holomorphic-volume normalisation, the hypersymplectic 3-form with its metric and coclosedness condition, the matching condition of the twisted connected sum, and the Riemann–Roch coefficients. The Lean statements are true and elaborate with `sorry` as the only warning. There are three small corrections, all non-blocking: a section id that another open pull request also adds to ComplexComparisonPartII, a Summary that does not name the results it serves, and "spin diffeomorphisms" used where SpinGeometry §4.5 means the diffeomorphisms preserving P. There are no format notes and nothing for a human to decide.

## C01 — ComplexComparisonPartII §C-1.6 is also added, with another subject, by #8696

This pull request adds §C-1.6 "Normal complex spaces" at the end of Layer C-1 of ComplexComparisonPartII (README line 462 there). The open pull request #8696 adds a different §C-1.6, "Holomorphic vector fields and holomorphic submersions of complex spaces", at the same place. The second of the two to merge renumbers its addition and its citations. Here those citations are in §9.7 (its text and *Needs:* line), Layer 9's Dependencies and the supplier contract for ComplexComparisonPartII.

## C02 — The Summary does not name the results the dictionary serves

The first two sentences of the Summary (line 3) say the roadmap states the objects in which "recent work on Ricci-flat manifolds with special holonomy" states its theorems, but they name none of that work. The Downstream consumers section (line 1438) and the pull request's summary block do name it: Crowley–Goette–Nordström's ν̄-invariant and disconnected G₂ moduli, Conlon–Hein's classification of AC Calabi–Yau manifolds, Li–Zhou, Liu's compactness theorem, Debarre–Huybrechts–Macrì–Voisin, Maulik–Shen–Yin–Zhang and Charles. A clause in the Summary's opening that names these results would let a reader who stops there see what the dictionary is for.

## C03 — §§5.3 and 6.2 call the diffeomorphisms preserving P "the spin diffeomorphisms of SpinGeometry §4.5"

In §5.3 (line 760) and in the second variant of §6.2 (line 851), the diffeomorphisms preserving P are called the spin diffeomorphisms of SpinGeometry §4.5. The second Check of §6.2 (line 873) says the same. The §4.5 that this pull request adds to SpinGeometry uses the two terms differently. A diffeomorphism *preserves* P when it has a lift. A *spin diffeomorphism* is a diffeomorphism together with a chosen lift, and these pairs form an extension by `H⁰(M; ℤ/2)` of the group of diffeomorphisms preserving P. No quotient changes, because a lift acts on metrics and G₂-structures only through f. The wording "the diffeomorphisms preserving P (the underlying maps of the spin diffeomorphisms of SpinGeometry §4.5)" would match the supplier's terms.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions φ₀, ψ₀ | e₁; the 7 terms of φ₀ | `ι_(e₁)φ₀ = e²³+e⁴⁵+e⁶⁷`, square ∧ φ₀ = `6e¹²³⁴⁵⁶⁷`; ∗ of each term gives ψ₀'s sign (e.g. `e²⁵⁷∧e¹³⁴⁶`: 8 inversions) | true | none |
| §1.1 `wedge_curryLeft_pullbackThreeForm_eq_iff` | general h; G, c with c² = det G | LHS = `6uᵀhᵀhv·det h`; `cG = det h·hᵀh` ⇒ `c⁹ = (det h)⁹` ⇒ c = det h, G = hᵀh; Tau Ceti wedge is determinant-normalised | true | none |
| §1.1 Checks | `2 Id`; `(λId, λ⁻¹)` | `8φ₀`: g = 4g₀ = 8^(2/3)g₀, vol = 2⁷; `λ⁻² = λ⁷` only λ = 1; `(2⁷)² = 4⁷` | true | none |
| §1.2 G₂ (sample) | −Id; `diag(e^(iα))`, α=(π,0,0); a·φ₀ = 0 | `(−Id)*φ₀ = −φ₀`; e²⁴⁶ ↦ −e²⁴⁶; `aᵀ+a+tr(a)I = 0` ⇒ tr a = 0, a skew; 49−35 = 14 | true | none |
| §1.3 (sample) | z₁ = x₂+ix₃ …; iΩ₀, z ↦ e^(−iπ/6)z | `ReΩ₀ = dx²⁴⁶−dx²⁵⁷−dx³⁴⁷−dx³⁵⁶`; `−dx¹∧ImΩ₀` = ψ₀'s four dx¹ terms; `U*(iΩ₀) = Ω₀` | true | none |
| §1.4 (sample) | θ standard; (ω_I,ω_J,−ω_K); 2θ | β(∂₀,∂₀) = ±dx⁰¹²³; for the negative triple B(∂_(x⁰),∂_(x⁰)) = −vol, B(∂_(t¹),∂_(t¹)) = +vol; 2θ: μ = 4dx⁰¹²³, g = 2g | true | none |
| §2.2 (sample) | S² of radius 2, m = 3; ℂ; circle of length 2πβ | Ric = ¼g_L ≠ g_L; `(i/2)∂∂̄|z|² = dx∧dy`; `ι_(r∂r)ω₀ = g(ξ,·) = −½d(r²)∘J₀` | true | none |
| §2.3 (sample) | ℂ⁴/±1, ℂ³/±1, conifold | det(−Id₄) = 1, det(−Id₃) = −1; r ∝ \|z\|^(2/3), residue degree 2 in z = 3 in r; `L_(r∂r)Ω₀ = nΩ₀` | true | none |
| §3.1 (sample) | two-ended ℝ×L with ψ; `h = |x|^(−λ−2) sin|x|` | Φ*g − g₀ = 0 for r ≥ R+2, ψ′ unbounded on (R,R+2); ∂^j h ≍ \|x\|^(−λ−2): not AC once j > λ−λ′+2 | true | none |
| §3.3 (sample) | Eguchi–Hanson; e^(iθ)Ω with Ω₀ fixed | CH13 Ex. 4.5 rate −2n = −4; \|Φ*Ω−Ω₀\| → \|e^(iθ)−1\| ≠ 0 unless θ ∈ 2πℤ; CH24 Def. 1.4 has R = 1 | true | none |
| §3.4 scaling | δ_λ on Y | δ_λ*g₀ = λ^(4/3)g₀ since r ∝ \|z\|^(2/3); E fixed pointwise ⇒ area λ^(−4/3)a; (a,b)ᵀ(s,t) has xy−zw = 0 | true | none |
| §4.2 model | n = 3 normalisation; non-compact Ψ | ω∞³/6 = dt∧du∧vol; Ω∞∧Ω̄∞ = −8i dt∧du∧vol, (i/8)(−8i) = 1; Ψ*Ω∞−Ω∞ = d(−i(ψ−t)σ) | true | none |
| §5.1 (sample) | x₁φ₀ | cφ₀ with c < 0 is −\|c\|φ₀: opposite orientation; vanishes on x₁ = 0 | true | none |
| §5.2 (sample) | λ³φ; S¹×V | g_(λ³φ) = λ²g_φ, same ∇; dθ∧ω+ReΩ = φ₀ in a unitary frame (§1.3) | true | none |
| §7.2 Checks | f = 1+½sin x⁰ triple | ω₃² = 2f dx⁰¹²³, cross wedges 0; (Q⁻¹ω)₁ = f^(1/3)ω_I; d = (1/6)f^(−2/3)cos x⁰ dx⁰²³ | true | none |
| §8.1 (sample) | Bl_C ℙ³, pencil of quartics | −K_Z = 4H−E = fibre class; N = ℤH\|_S ≅ ⟨4⟩; CHNP15 Def. 3.5 (i)–(iv) carried | true | none |
| §8.3 (sample) | ϑ = π/2; ℝ⁴: x¹↔x², x³ ↦ −x³ | A_ϑ det 1, A_ϑ² = Id; pullback (ω_I,ω_J,ω_K) ↦ (ω_J,ω_I,−ω_K); −ϑ symmetry = Nor23 §1.3 | true | none |
| §8.4 (sample) | F = (u, 2T+2−t, θ, r); t(z) = e^(iϑ)z̄ | F*φ₋ = dθdtdu+du∧r*ω^I₋+dθ∧r*ω^J₋−dt∧r*ω^K₋; ℓ = T−1 gives CGN25's t₊+t₋ = 2ℓ+4; Nor23 (1.3) = CHNP15 (3.11) | true | none |
| §9.1 (sample) | K3; 2-torus; S₁×S₂ | σσ̄ = 4dx₁dy₁dx₂dy₂; (σσ̄)ⁿ = 4ⁿ vol > 0; torus b₁ = 4; h^(2,0)(S₁×S₂) = 2 | true | none |
| §9.2 BBF | n = 1; 2σ; α = λσ+β+λ̄σ̄ | ½∫α² rescales to ∫α² (vs Fujiki 2 if values primitive); factors 4^(n−1), 4^(2n−1); f = (n/2)∫(σσ̄)^(n−1)β²+λλ̄ | true | none |
| §9.3 (sample) | n = 1; K3 vs 2-torus | IHS surface: b₁ = 0 ⇒ h^(0,1) = 0, K ≅ O; b₂ 22 vs 6 | true | none |
| §9.4 polarisation | tα+β, q(α) = 0 | coefficient of tⁿ: (2n choose n)∫αⁿβⁿ = 2ⁿc q(α,β)ⁿ = DHMV24 (4); n = 2: ∫l²m² = 2 | true | none |
| §9.6 cardinality | k = 𝔽̄_p; \|k\| > 2^ℵ₀ | \|W(k)\| = \|k\|^ℵ₀ = 2^ℵ₀ embeds in ℂ; \|K̄\| ≥ \|k\| > 2^ℵ₀ does not | true | none |
| §9.7 (sample) | elliptic K3; S^[n] → ℙⁿ; S₁×S₂ → S₁ | n = 1: 2-forms vanish on curves; product fibres dim 2 = n but σ\|_fibre = σ₂ ≠ 0 | true | none |
| H1 Linear G₂ (Lean) | elaboration, `#check @`, one-tactic probes | 6 `sorry` warnings only; binders explicit; `simp`/`simp_all` fail on all four sorried theorems | true, no padding | none |
| H2 hypersymplectic | ω = Aθ, D = det A > 0 | Q = AAᵀ/D^(2/3), μ_ω = D^(2/3)μ_θ; g = g_ω + dtᵀQdt; ∗φ = μ_ω − Σ dtᵇᶜ∧(Q⁻¹ω)_a | true | none |
| H3 matching condition | rectangular F; general ϑ | match ⟺ r*ω^J₋ = ω^I₊, r*ω^I₋ = ω^J₊, r*ω^K₋ = −ω^K₊; Re(dz∧Θ) determines Θ | true | none |
| H4 Riemann–Roch | K3; K3^[2] | a₁ = ½, a₀ = 2; (t+6)(t+4)/8: value 3, leading 1/8 = 3/4!; c = (2n)!/(n!2ⁿ) = 3 | true | none |
| CCP2 §C-1.6 addition | node, cusp, ℂ[ε]/ε² | cusp: (y/x)² = x, y/x ↦ t ∉ ℂ{t²,t³}; node not a domain; ε nilpotent | true | C01 |
| RG §1.4 addition | S², ℝP², flat cone 2πβ | Hol(ℝP²) = O(2), Hol⁰ = SO(2); irrational β: infinite cyclic, dense, not closed | true | none |
| SpinGeometry §4.5 addition | S¹⊔S¹ swap; R(x,y) = (−y,x) on T² | (−1,+1) ↦ (+1,−1): not central; R swaps the dx, dy twists, fixes P₀ and the dx+dy twist | true | C03 |
| CKG §1.5 addition | ℂ×ℍ/ℤ²; ℂ²∖0 → ℂ | tori of τ = i, e^(2πi/3): Aut orders 4, 6; fibres ℂ∖0 vs ℂ | true | none |
| Summary opening | first two sentences | "recent work" unnamed; Downstream consumers names CGN25, CH24, LZ26, Liu24, DHMV24, MSYZ25, Cha16 | form only | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | CalibratedGeometry §5.3 | yes | yes | unitary-frame normalisation, same formula as Conventions |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (#6774 head) | yes | Q, g_ω with volume det(Q)^(1/3)μ, oriented triples |
| 2.1 | CalibratedGeometry §§4.3, 5.3 | yes | yes | Kähler metric; Ω parallel on Kähler manifolds |
| 2.1 | ComplexKahlerGeometry §6.1; RiemannianGeometry §1.1 | yes | yes | ∇J = 0 equivalence; Bianchi identities |
| 2.2 | RiemannianGeometry §1.3; ComplexKahlerGeometry §6.1 | yes | yes | warped-product connection and Ricci |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (#6314 head) | yes | Euclidean cone metric `coneDist` |
| 2.3, 3.3, 4.2 | CalibratedGeometry §5.3 | yes | yes | normalised holomorphic volume form |
| 3.1, 3.2 | PositiveMass §0.1 | yes | yes | AE ends, \|α\| ≤ 2 |
| 3.1, 3.2 | HopfRinow Layer 3 | yes (Completed) | yes | closed bounded sets compact |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (#6482 head) | yes | map x = as, y = bt, z = at, w = bs |
| 3.4 | CalibratedGeometry §4.3; ComplexComparisonPartII §C-1.1 | yes | yes | complex submanifolds calibrated; analytification |
| 4.2 | K3Surfaces §2.1; HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes | yes | IJ = K normalisation; HK triples |
| 5.1 | SmoothBundlesConnections §B2.5; DifferentialGeometry §§0.3, 0.4 | yes | yes | reductions; rough and bundled forms |
| 5.2 | DifferentialGeometry §§0.4, 1.1 | yes | yes | d of smooth forms |
| 5.3, 6.2 | ComplexKahlerGeometry §5.3; GeometricTopology §3.1 | yes | yes | Fréchet topology; Diff(M) |
| 5.3, 6.2 | SpinGeometry §4.5 | yes (added here) | yes | see C03 for the term |
| 6.1, 6.2 | RiemannianGeometry §1.4 | yes (added here) | yes | holonomy, conjugation, scaling, holonomy principle |
| 6.1 | SmoothBundlesConnections §§B3.3, B5.2 | yes | yes | induced connections; based holonomy |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.2; K3Surfaces §2.1 | yes | yes | definite and HK triples |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | exterior derivative |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes | yes | Q normalisation |
| 8.1 | ComplexComparisonPartII §§C-1.1, C5.4; ComplexKahlerGeometry §4.1 | yes | yes | analytification; Chern normalisation; holomorphic bundles |
| 8.1 | GeometricTopology §1.5; K3Surfaces §2.1 | yes | yes | tubular neighbourhoods; K3 |
| 8.2 | K3Surfaces §2.1; Completed/IntegralLattices Layer 1; IntegralLattices Layers 0 and 5 | yes | yes | cup lattice; evenness, signature; primitive embeddings |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.3 | yes | yes | SO(3) rotation of the triple; A_ϑ ∈ SO(3) |
| 8.4 | GeometricTopology §1.3; K3Surfaces §5.2 | yes | yes | gluing along boundary; twistor sphere |
| 9.1 | ComplexKahlerGeometry §§2.5, 5.5, 6.1; CharacteristicClasses §3.2 | yes | yes | holomorphic forms, integration, Kähler, Chern classes |
| 9.1, 9.2 | AlgebraicTopology §§6.1, 6.2; K3Surfaces §§1.1, 2.1 | yes | yes | UCT, cup products; analytic K3, simple connectivity |
| 9.2 | ComplexKahlerGeometry §5.5 | yes | yes | complex de Rham cohomology with its real form and singular comparison; top-form integration, for ∫ α²(σσ̄)^(n−1) |
| 9.3 | ComplexKahlerGeometry §§1.5, 6.3, 7.3 | yes (§1.5 added here) | yes | families; b_k = Σh^(p,q); projective ⇒ Kähler |
| 9.3 | SchemeAndStackFoundations §4.14; ComplexComparisonPartII §C-1.1; K3Surfaces §§1.1, 2.1, 3.1 | yes | yes | Hilbert schemes; analytification; local families |
| 9.5 | IndexTheory §7.3; CharacteristicClasses §§3.2, 6.1 | yes | yes | HRR on compact complex n-folds; Todd genus |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2, F.6 | yes | yes | base change, separably closed invariance, cospecialisation, adic, trace |
| 9.6 | ComplexComparisonPartII §§C6.6, C-1.1 | yes | yes | integral Artin comparison |
| 9.7 | ComplexComparisonPartII §C-1.6; ComplexTori §1.1 | yes (C-1.6 added here) | yes | normal complex spaces; translation quotients |
| RG 1.4 (addition) | SmoothBundlesConnections B3.3, B5.0, B5.2 | yes | yes | smooth transport in parameters (B5.0) |
| CKG 1.5 (addition) | SmoothBundlesConnections B1.5 | yes | yes | Ehresmann for proper surjective submersions |
| CCP2 C-1.6 (addition) | ComplexKahlerGeometry §3.4 | yes | yes | convergent germ rings factorial |

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774), CalibratedGeometry, K3Surfaces, PositiveScalarCurvature, SymplecticContactAndFloerTopologyDictionary (#8127). Shared objects and their owners: definite triples, hyperkähler triples and rotations, Eguchi–Hanson → HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.2, 1.3, 2.2 (cited here). Normalised holomorphic volume forms and the Kähler calibration → CalibratedGeometry §§4.3, 5.3 (cited). Hyperkähler K3 structures and the K3 lattice → K3Surfaces §2.1 and Tau Ceti `TauCeti.IntegralLattice.k3Lattice` (cited). Nothing is shared with the other two. No other roadmap, on main or open, defines G₂-structures, hypersymplectic structures, the BBF form, IHS manifolds or twisted connected sums. The supplier objects (Riemannian holonomy group, spin diffeomorphisms, deformation equivalence, normal complex spaces) are found in no other roadmap.

Downstream use: Linear G₂ (Summary 1, Lean), 6 clauses: ℝ⁷ → Mathlib `Fin 7 → ℝ`; 3-forms → Mathlib `ContinuousAlternatingMap`; φ₀ and pullback → §1.1 `standardThreeForm`, `pullbackThreeForm`; ι and ∧ → Mathlib `curryLeft`, Tau Ceti `ContinuousAlternatingMap.wedge`; G₂ ⊂ SO(7), compact → §1.2 `g2`, Mathlib `Matrix.specialOrthogonalGroup`; dimension 14 and open orbit → §1.2 `g2LieAlgebra`, `Module.finrank`, `IsOpen`.

Downstream use: hypersymplectic headline (Summary 2), 6 clauses: oriented 4-manifold and closed forms → Mathlib `IsManifold`, Tau Ceti `TauCeti.SmoothForm.IsClosed`; definite → HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2; positive → §1.4; G₂-structure and metric g_φ → §§1.4, 5.1; coclosed (∗_φ) → §5.1 with Tau Ceti `TauCeti.SmoothForm.hodgeStar`; torsion-free condition → §7.2. Not statable at the pins: there is no g_φ, no definite triple and no hyperkähler K3 at the pin, as the docstring says.

Downstream use: Riemann–Roch (Summary 4), 6 clauses: IHS → §9.1; c₁(L) → CharacteristicClasses §3.2; χ(X, L) and HRR → IndexTheory §7.3; q_X → §9.2; td_k → CharacteristicClasses §6.1; ∫ and Fujiki constant → ComplexKahlerGeometry §5.5, §9.4. Not statable at the pins: there are no Todd classes at the pin, as the docstring says.

Downstream use: matching condition (Summary 3), 5 clauses: ACyl CY threefold → §4.2; hyperkähler K3 → §4.2 with K3Surfaces §2.1 and HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2; circle lengths and map F → §8.4; product G₂-structure → §5.2; ϑ-rotation → §8.3.

Source independence: 26 passages compared with 18 sources (CHNP15, Bry05, FY17, CH24, CH13, LZ26, HHN15, CGN25, Nor23, Kov03, Liu24, SZ24, Huy99, DHMV24, Mat99, Mat00, Mat01, Cha16, MSYZ25); nothing is shared beyond forced formulas and hypothesis lists (CHNP15 Def. 3.5, Huy99 1.1, the Beauville form). Largest share is CHNP15, with 48 of 192 locators. Contents compared with CHNP15: its §2 and §3 feed Layers 1, 4–6 and 8 only, and Layers 2–3, 7 and 9 have no CHNP15 counterpart; independent.

Research link: Layers 5, 6 and 8 are the notions in which Crowley–Goette–Nordström (Invent. Math. 2025) state the ν̄-invariant and disconnected G₂ moduli. Layers 2–3 are those of Conlon–Hein's classification (Duke 2024), Layer 7 those of Liu (Duke 2024), and Layer 9 those of Debarre–Huybrechts–Macrì–Voisin (JAMS 2024). Sources: README Downstream consumers; CGN25 §§1.1, 2.1–2.3 and CH24 §1.2, read.

Scope: mainstream mathematics — headline targets in CHNP15 (Duke Math. J. 164, 2015), Bry05 (Gökova Geometry-Topology Proc. 2005, 2006), FY17 (Duke Math. J. 167, 2018), CGN25 (Invent. Math. 239, 2025), Huy99 (Invent. Math. 135, 1999), DHMV24 (J. Amer. Math. Soc. 37, 2024); venues from filed DOIs and cached sources' bibliographies.

- Source locators checked against the text: about 130. This covers all 15 seeded targets and the Conventions, at CHNP15 lines 452–535, 560–579, 697–748, 822–968; Bry05 74–135, 301–365; FY17 22–90, 198–251; CH24 74–130, 205–212; CH13 101–153, 594–666; LZ26 187–192; CGN25 18–32, 137–142, 353–446; Nor23 132–151, 309–372; HHN15 63–93; Liu24 268–270; Huy99 123–156, 262–356, 511–533; DHMV24 149–157, 212–257, 287–293; MSYZ25 23–69; Cha16 189–207; Mat99 19–55; Mat00 14–29; Mat01 12–17. No locator is flagged unverified in the README.
- Library declarations opened at the pins: Tau Ceti `ContinuousAlternatingMap.wedge` (Wedge/Specializations.lean: Lee/determinant normalisation), `TauCeti.CayleyDickson.associativeForm`, `TauCeti.ComplexAnalyticSpace.ofManifold`, `TauCeti.Diff`, `TauCeti.Diffeotopy`, `TauCeti.SmoothForm.hodgeStar`, `TauCeti.IntegralLattice.k3Lattice`. Also found: no Todd class, definite triple or analytic K3 at the pin. Mathlib: `IsRiemannianManifold`, `Matrix.detRowAlternating`, `Matrix.specialOrthogonalGroup`, `RiemannianBundle`, leviCivitaConnection.
- Cross-roadmap citations resolved: 92 (the 87 *Needs:* citations of this README and 5 in the supplier additions), in the table above, against main and the heads of #6774 (dcb1c3c), #6314 (53b7c0e) and #6482 (392e33b).
- Supplier additions reviewed: RiemannianGeometry §1.4, SpinGeometry §4.5, ComplexKahlerGeometry §1.5 and ComplexComparisonPartII §C-1.6. Each is new, sits at the end of its layer, and adds no list lines. There are no gap tokens and no record lines. All five planned gaps are written (§1.4 of this roadmap included).
- Dependency check: "depcheck: 136 roadmaps, 667 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 211529247972", with citations of HyperkahlerAndQuaternionKahlerGeometryDictionary, LengthSpacesAndPointedLimitsDictionary and MinimalModelProgramDictionary read at their open heads.
- Elaboration: `lake env lean` gives the 6 `sorry` warnings only. `#check @` of all six theorems shows every binder explicit, none lost and the README generality. One-tactic probes (`simp`, `simp_all`) fail on `isCompact_g2`, `g2LieAlgebra_le_skew`, `isOpen_range_…` and `g2_le_specialOrthogonalGroup`. The proved `example` (−Id ∉ G₂) tests the kept definition.
- Filed text: 22 sections compared; departures: none. The corrected rows were checked against their findings: §4.2 (F01 of the second design review, the full-cylinder Check recomputed), §6.1 (C02 of the first, CHNP15 line 747), §7.2 (F02 of the first, signature (3,4) recomputed), §8.4 (F01 of the third, F is a collar isometry only for lengths ζ∓) and §9.3 (F03 of the second). The definite triple, hyperkähler manifold and hyperkähler rotation are cited to HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.1–1.3. SchemeAndStackFoundations §5.8 is kept as the projective comparison in §9.5.
- metadata.toml: `topic = "math.DG"`, `core = true` (geometry), correct. Ownership against open pull requests was checked through the search tools over all 507 open pull requests.

## Not verifiable

- CdlO90 (Nucl. Phys. B 342) is uncertified in the manifest, and its text was not opened. It is cited through CH13, Example 4.4, which was read.
- The journal venues come from the filed DOIs and the cached sources' bibliographies; publisher pages were not opened.

## Source issues

- **Error** in FY17 at Lemma 2.2, p. 5: the source says the 3-form is a G₂-structure whenever the triple spans a maximal positive-definite subspace; it should require ω = Aθ with det A > 0, since (ω_I, ω_J, −ω_K) gives B of signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10), p. 21: the source's gluing map sends t to T + 1 − t, which moves the boundary t = T + 1 to 0; it should be 2T + 2 − t (as CGN25, before eq. (15), with ℓ = T − 1); affects nothing.

## For the human reviewers

- none
