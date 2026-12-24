<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44761#issuecomment-8039092561 -->
Red team round 1 pass a (claude) of c791452

Verdict: accepted

**Source independence:** 12 passages compared with 6 sources, none shared beyond formulas and lists of hypotheses; largest share DeLellisSpadaro2011, 24 of 128 citations by key; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent.

**Research link:** Layers 1–2 are the vocabulary of De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026) and Minter–Wickramasekera (2024); Layers 3–4 that of Marques–Neves (2017), Zhou (2020) and Li–Wang (2025); Layer 5 of De Filippis–Mingione (2025); Layer 6 of Chan–Fernández-Real–Figalli–Serra (2026); Layer 7 of Bishop (2025). Rests on the README's consumers list and the cached texts.

**Scope:** mainstream mathematics — headline notions are stated in Mem. Amer. Math. Soc. 211 (2011), Comm. Pure Appl. Math. 75 (2022), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025), J. Amer. Math. Soc. 39 (2026); venues from the manifest's DOI records and the DOIs filed on board issue 41463, texts read in the cache, publishers' pages not opened.

**Summary.** No finding (P1 or P2). Accepted; three small corrections and two format notes, none
blocking, and one question for the author. Every statement of `Suggested.lean` and every section of
the README was recomputed on its degenerate cases (tables below); every supplier citation was
opened; the two supplier additions were read as statements; the filed text was compared section by
section.

Source independence: 12 passages compared with 6 sources, none shared beyond formulas and lists of hypotheses; largest share DeLellisSpadaro2011, 24 of 128 citations by key; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent.

Research link: Layers 1–2 are the vocabulary of De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026) and Minter–Wickramasekera (2024); Layers 3–4 that of Marques–Neves (2017), Zhou (2020) and Li–Wang (2025); Layer 5 of De Filippis–Mingione (2025); Layer 6 of Chan–Fernández-Real–Figalli–Serra (2026); Layer 7 of Bishop (2025). Rests on the README's consumers list and the cached texts.

Scope: mainstream mathematics — headline notions are stated in Mem. Amer. Math. Soc. 211 (2011), Comm. Pure Appl. Math. 75 (2022), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025), J. Amer. Math. Soc. 39 (2026); venues from the manifest's DOI records and the DOIs filed on board issue 41463, texts read in the cache, publishers' pages not opened.

## C01 — The needs line of 3.3 still cites the two new supplier sections by layer and description

The body of 3.3 and the Dependencies paragraph of Layer 3 cite GeometricCurrents §G4l and §G4m,
but the `*Needs:*` line of 3.3 (line 821) reads "GeometricCurrents Layer G4 (the sections on
constancy modulo p and on small fillings modulo p at the end of that layer)". That wording is the
one a plan uses before the units have ids; the package's own units carry the ids G4l and G4m
(`additions.json`), so a reader of the needs line cannot tell which sections are meant once the
layer has other sections after G4k, and the edge is recorded against a whole layer. Write the line
as `GeometricCurrents §§G4e, G4f, G4h, G4l and G4m; CharacteristicClasses §1.5; Mathlib
IsCoveringMap`, as the Dependencies paragraph already does, once the two units stand in the
supplier (before that the section check cannot resolve the two ids on a needs line; the port is
the natural place for the change).

## C02 — In the third Check of 3.5 the formula given for "the equator" is the mass of the slice at height t

The sentence "whose largest slice is the equator, of mass |Sⁿ|(1 − t²)^(n/2) ≤ |Sⁿ|" (line 874)
attaches to the equator a mass that depends on t. The slice ∂[[{x₁ < t}]] is a round n-sphere of
radius (1 − t²)^(1/2), of mass |Sⁿ|(1 − t²)^(n/2); the equator is t = 0, of mass |Sⁿ|. The
conclusion ω₁(S^(n+1)) ≤ |Sⁿ| is right. Say "each slice has mass |Sⁿ|(1 − t²)^(n/2), largest at
the equator t = 0, where it is |Sⁿ|".

## C03 — The Lipschitz approximation of 2.1 is attributed to a proposition that states other constants

The bullet (lines 556–558) gives Lip(u_λ) ≤ λ and an exceptional set of measure at most
C λ^(−p) ∫ (|Du|^p + |u|^p), "(DeLellisSpadaro2011 Proposition 4.4)". The proposition
(DeLellisSpadaro2011 line 2843) has Lip(f_λ) ≤ Cλ and the bound C λ^(−p) ‖|Df|‖_p^p, without the
|u|^p term. The README's form follows from it (replace λ by λ/C; the added term only weakens the
bound), so nothing stated is false, but a reader who opens the locator finds another statement.
Either state the source's form, or add "in the form obtained by replacing λ by λ/C".

## N01 — 3.4 does not say how B_n(M; ℤ/2) relates to the cycle space the sources write

The filed text and Marques–Neves write Z_n(M; ℤ/2) (the filed text its component of 0); the README
uses GeometricCurrents §G4h's B_n(M; ℤ/2) throughout. One sentence in 3.4 saying that B_n is the
image of the path-connected 𝐈_(n+1)(M; ℤ/2), hence the set the sources' sweepouts take values in,
would let a consumer match a statement of Zhou2020 or MarquesNeves2017 to this section.

## N02 — The needs line of 6.2 lists RiemannianGeometry/MinimalSurfaces §2.1, which no sentence of 6.2 names

The third Check of 6.2 treats the area integrand in every codimension through
GeometricMeasureTheory §2.2. If the codimension-one case is meant, a clause "for N = 1 this is the
minimal-surface equation of RiemannianGeometry/MinimalSurfaces §2.1 where ∇u ≠ 0" in that Check
would show what the edge is for.

## Questions for the author

- The route of the new GeometricCurrents §G4m proves the isoperimetric inequality modulo p "by
  running G4a's deformation theorem with the masses modulo p". A cycle modulo p has a rectifiable
  representative whose boundary is p times a flat chain, which need not have finite mass, while
  G4a's deformation theorem is planned for integral and normal currents. Is the intended statement
  the deformation theorem for flat chains modulo p (with M^p in place of M), as a step of this
  unit? I could not settle it: G4a does not fix its hypotheses, and no text of the modulo-p
  deformation theorem is among the sources I could read. The statement of G4m itself I checked
  (k = 0 by hand, and the S¹ Check).

## Verified sound

Counts: 18 declarations read (10 definitions, 8 theorems); 32 README sections read with every
Check and bullet; 2 supplier additions read; about 110 source locators located in 15 cached texts,
the statements at about 45 of them read against the README; every supplier citation of a needs
line opened (table below); 23 pinned library names opened; 25 filed sections compared.

**Lean declarations** (section context: `noncomputable section`, no `variable`; every binder is in
the declaration's own signature, so none can lose one; I ran no Lean and read the signatures in the
file).

| declaration | README | instances tried | values | result |
|---|---|---|---|---|
| `qPoint` | 1.1 | Q = 0; v = (0, 1) and (1, 0) | empty multiset; equal elements of `Sym ℝ 2` | intended object |
| `qDist` | 1.1 | Q = 0; [[0]]+[[2]] vs 2[[1]]; 2[[0]]+[[1]] vs [[0]]+2[[1]] | 0; √2; 1 | both index types nonempty, infimum of a set bounded below; a minimum |
| `sortedValues` | 1.1 | [[1]]+[[0]] | (0, 1) | index proof uses `Multiset.length_sort`, `Sym.card_coe` |
| `qDist_eq_dist_sortedValues` | 1.1 | Q = 2: a ≤ b, c ≤ d | crossed minus monotone = 2(b−a)(d−c) ≥ 0 | true (rearrangement); not one tactic |
| `exists_qLipschitz_extension` | 1.3 | B = ∅; Q = 0; m = 0; n = 0; M = 0; Q = 1 | constant g, bound vacuous; one-point target; g = f; f ≡ Q[[P]] forces g ≡ Q[[P]], consistent with (1.8) | true; C before n, B, f, K as in the README; `B.Nonempty` needed (two P at M = 0) |
| `IsQStronglyDifferentiableAt` | 1.6 | [[x]]+[[−x]] at 0; Q = 1 | G² = 2x²(1+L²), not o(x²): fails; Fréchet | excludes the weaker notion, as the Conventions say |
| `ae_isQStronglyDifferentiableAt` | 1.6 | m = 0 (point mass, h = 0); u arbitrary off Ω | 0 = o(0) holds; statement at x ∈ Ω open uses germs only | true |
| `IsQSobolevBound`, `MemQW1p` | 2.1 | Q = 0; U of infinite measure, u ≡ Q[[0]], T = Q[[e]] | member; G(u,T) = √Q ∉ Lᵖ, not a member | as README (class empty for infinite measure, p < ∞, Q ≥ 1) |
| `qDirichletEnergy` | 2.1 | u ∉ W^(1,2); [[x]]+[[−x]] on (−1,1) | ∞ (empty infimum); 4 | least bound exists (DS Prop. 4.2), infimum attained |
| `memQW1p_two_iff_sortedValues` | 2.1 | unbounded U, u ≡ Q[[0]]; Q = 0 | right side true, left false: `hU` needed; both true | true: ⇐ by the isometry, ⇒ since the cone a₁ ≤ ⋯ ≤ a_Q spans ℝ^Q and ⟨a, v⟩ is a limit of distances to points of the cone |
| `qDirichletEnergy_eq_sum_of_sortedValues` | 2.1 | [[x]]+[[−x]]; coincidence set {a_i = a_(i+1)} | 4; ∇a_i = ∇a_(i+1) a.e. there, so sup_T |∂_j G(u,T)| = |∂_j a| | true |
| `integralFunctional` | 5.1 | F = ½|z|², w = (2x₁) | positive part read through `ofReal` | as README (N = 1, F(x, z)) |
| `relaxedFunctional` | 5.5 | no admissible sequence; p = q, F = |z|^p | ∞; ℱ | as README |
| `integralFunctional_le_relaxedFunctional` | 5.6 | F = 2z⁴ − 2z² + 1 (not convex), w = 0 on (0,1) | ℱ̄ ≤ 1/2 < 1 = ℱ: convexity needed; p = ∞ and p = 1 covered by Mazur in the normed space | true |
| `hasDerivAt_integral_comp_innerVariation` | 6.2 | n = 1, F(z) = z²; n = 0; u junk off Ω | ∫ (2u′²ξ′ − u′²ξ′) = ∫ u′²ξ′, the Conventions' witness; both sides 0; Ψ_t(D) = D for small t | true; `fderiv` is measurable for every map, integrand bounded on D |
| `altCaffarelliEnergy` | 6.1 | v = λx_n⁺ | junk gradient 0 on the null set {x_n = 0} | as README |
| `altCaffarelli_halfSpace_stationary_iff` | 6.2 | λ = Q; λ ≠ Q with ∫ ξ_n ≠ 0; n = 0 (ℝ¹) | derivative (Q² − λ²)∫_(x_n=0) ξ_n: 0; nonzero; (Q² − λ²)ξ(0) | true; kept as the one test of inner variations on a discontinuous integrand, not covered by the general theorem (F ∈ C¹), so not padding |

Headline theorems of the README's Summary: (1) extension, Rademacher, the isometry on the line, the
W^(1,2) characterisation and energy: stated; (2) the double cover and the volume spectrum: not
statable, named in the module docstring with the missing carriers (checked at the pin: integral
currents exist only on open subsets of a finite-dimensional inner product space; no flat chains
modulo p; `Distribution.lipschitzPushforward` is 0 outside normal currents with compact support);
(3) relaxation: stated; (4) inner variations: stated. No statable headline absent; no stand-in; no
`set_option`, no sorry'd data, `theorem` throughout, every Lean name in the README and conversely.

**README sections** (values computed on each side).

| section | instances and values | result |
|---|---|---|
| 1.1 | splitting on [[0]]+[[2]], 2[[1]]: 2 = 2 + 2·0; A₃ non-example: (0,0,1), (0,1,1) at distance 1 | sound |
| 1.2 | (S,1), (S,−1), S = [[a]]+[[−a]]: 2a² + 2a² + 0, distance 2a; cross formula at collapsed points equals G²; ι isometry on same and opposite signs; η is Q^(−1/2)-Lipschitz, T^± 1-Lipschitz | sound; matches source (2.1)–(2.6), Def. 2.4, Prop. 2.6 |
| 1.3 | f(k) = e₁+⋯+e_k: |f(k)−f(j)| = |k−j|^(1/2), Lip 1; McShane components have slope ±1 on every (k−1, k), |g′| = √n; g = |x|(1,…,1) for x < 0 | sound |
| 1.4 | two matchings 2|a−b|², 2|a+b|²; norm |f|/√2 | sound; HarmonicMapsDictionary §7.1 states the cited objects |
| 1.5 | square root: ½; α = 0 leaves u(0) free; α > 0 forces Q[[0]]; counterexample with Q[[e]] at 0 | sound |
| 1.6 | jet uniqueness by factoring ∏(s − ⟨ζ, L_j h⟩); [[x]]+[[−x]] C¹; square root: √2|h|^(1/2) against O(|h|) | sound |
| 1.7, 1.8 | crossing map: multiplicity 2 on a null set; mass 4√2; boundary δ_(1,1)+δ_(1,−1)−δ_(−1,−1)−δ_(−1,1); 0 in the open set | sound |
| 1.9, 1.10 | [[x]]+[[−x]]: 0 ∈ C_f, crosswise slopes −1, −1; [[0]]+[[|x|]]: slopes {0,1} and {0,−1}; ±√|x|: curves (±t, ±t²) tangent | sound; matches MinterWickramasekera2024 Defs. 1.1–1.4 and Remarks |
| 2.1 | infinite measure: {|u| ≤ √Q/2} has infinite measure, G(u, Q[[e]]) ≥ √Q/2 there; square root: |Du|² = |z|⁻¹, Dir = 2π | sound |
| 2.2 | ([[x]]+[[−x]], sign x): 2 + 2 + 0 = 4; continuity at 0 through 2[[0]] | sound |
| 2.3 | gluing across ∂Ω′ with W₀ extension; scaling ρ^(2−m), λ², 1 | sound |
| 2.4 | square root: D = 2πr, H = 4πr², I = ½; degree d polynomial: d; scaling exponents 2−m, 1−m; zero map: H ≡ 0 | sound; dichotomy follows from Thm. 3.15 on balls |
| 3.1 | circle of radius s in a ball of radius r: ≤ 2πs if s ≤ r, ≤ πr otherwise | sound |
| 3.2 | Dirac masses: f(a) − f(b) = d for d ≤ 2, 2 for d > 2; 𝐅(V,0) = ‖V‖(M) | sound |
| 3.3 | flat norm on top-dimensional chains is the mass; section T ↦ U₀ + Q(T) continuous once 3C F < vol(M); two spheres: four sheets | sound |
| 3.4, 3.5 | λᵏ = λʲ ∪ λ^(k−j); masses scale by cⁿ, balls by c | sound (C02) |
| 4.1 | fineness as a maximum over adjacent vertices equals the source's; M(Φ(s) − Φ(s′)) → 2|Sⁿ| | sound |
| 4.2 | T = 0, V = 0; 𝐅 < ε < 1 bounds the mass by ‖V‖(M) + 1 | sound |
| 4.3 | AM–GM: √(2W)|∇u| ≤ ε|∇u|²/2 + W/ε; tanh: εu′²/2 = W/ε, −ε²u″ + W′(u) = 0; σ_W = 2√2/3 = twice Guaraco's constant; same varifold | sound |
| 4.4 | mass of the limit is L on compact M | sound |
| 5.2, 5.3 | s^q ≤ s^p + s^(q′); Hessian of |z|^p: ν = p, L = p(p−1); Marcellini: ratio ~ t^(q−p) | sound |
| 5.4, 5.5 | constant sequence; restriction to U′ is weakly continuous | sound |
| 5.6 | discriminant 20ν − 4 ≤ 0 iff ν ≤ 1/5; F(2^(−1/2)) = ½; Maniá at u = x: 1/3 − 2/5 + 1/7 = 8/105 | sound |
| 6.1 | |x|^(5/2): r_t′(0) = −(5/2)t^(3/2); sign of the two conventions | sound |
| 6.2 | T_(ji) contraction equals ⟨∂F, Du Dξ⟩ − F div ξ; half-space: λ²∫ξ_n − Q²∫ξ_n; area: ∂F = F P g⁻¹, T = √det g · g⁻¹ | sound |
| 7.1 | circle: 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4; corner: 2st/((s²+t²)(s+t)²), degree −2 | sound |

**Supplier additions.** GeometricCurrents §G4l (constancy modulo p): placed after G4k with the
next id, in the layer's heading form, needs line in the supplier's style; oriented and
nonorientable cases recomputed (p odd: only 0; p = 2: 0 or [[U]]; p even: c ≡ 0 or p/2); converse
through a hypersurface Σ dual to w₁, which is orientable, with boundary ±2c[[Σ]]; Möbius Checks
recomputed (−2[[c]] for p = 2, 3; multiplicity 2 reduced for p = 4). §G4m (small fillings modulo
p): k = 0 with C = 2; S¹ Check (arcs d and 2π − d, bound fails for the long arc once
(C + 1)d < 2π). Both cite only locators the consumer's README gives. Neither is stated in
GeometricCurrents on main, in its two open revisions, or elsewhere (searched by object).

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HarmonicMapsDictionary §7.1 | yes (open head) | yes | fibre distance, norm, sign cover |
| 1.7 | Varifolds §2.2 | yes | yes | v(Γ, θ) |
| 1.7 | Varifolds §2.3 | yes | yes | v(Σ, 1) of a C¹ submanifold |
| 1.7 | Varifolds §3.1 | yes | yes | push-forward |
| 1.7 | GeometricMeasureTheory §2.2 | yes | yes | √det(I + A*A) |
| 1.8 | GeometricCurrents §G2 | yes | yes | integer-rectifiable currents, push-forward |
| 1.8 | GeometricCurrents §G6.1 | yes | yes | associated varifold |
| 1.8 | GeometricMeasureTheory §2.2 | yes | yes | |
| 2.1 | PDE §1.1 | yes | yes | `TauCeti.W1p` carriers (the heading names intervals, the text the carriers) |
| 2.1 | PDE §1.2 | yes | yes | `TauCeti.Wkp0` |
| 2.1 | PDE §1.6 | yes | yes | trace, ker T = W^(1,p)_0 |
| 2.3 | PDE §1.2 | yes | yes | zero extension |
| 2.3 | PDE §1.6 | yes | yes | |
| 2.4 | PDE §1.6 | yes | yes | |
| 3.1 | GeometricCurrents §G1 | yes | yes | mass measure |
| 3.1 | GeometricCurrents §G4e | yes | yes | mass measure modulo p |
| 3.2 | Varifolds §1.2 | yes | yes | |
| 3.2 | Varifolds §1.3 | yes | yes | |
| 3.2 | Varifolds §1.4 | yes | yes | |
| 3.2 | Varifolds §2.2 | yes | yes | |
| 3.2 | Varifolds §3.1 | yes | yes | |
| 3.2 | Varifolds §5.2 | yes | yes | |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | yes | yes | same supremum; min(a, 2) Check |
| 3.2 | GeometricCurrents §G4c | yes | yes | F_M |
| 3.2 | GeometricCurrents §G4e | yes | yes | F_M^p |
| 3.2 | GeometricCurrents §G6.1 | yes | yes | |
| 3.2 | GeometricCurrents §G6.7 | yes | yes | |
| 3.2 | GeometricMeasureTheory Layer 5 | yes | yes | finite perimeter |
| 3.2 | GeometricMeasureTheory §7.3 | yes | yes | reduced boundary on a manifold |
| 3.3 | GeometricCurrents §G4e | yes | yes | |
| 3.3 | GeometricCurrents §G4f | yes | yes | class depends on the carrier for p = 2 |
| 3.3 | GeometricCurrents §G4h | yes | yes | B_k = ∂𝐈_(k+1), ∂ continuous |
| 3.3 | GeometricCurrents Layer G4 (§G4l) | the package's addition | yes | C01 |
| 3.3 | GeometricCurrents Layer G4 (§G4m) | the package's addition | yes | C01 |
| 3.3 | CharacteristicClasses §1.5 | yes | yes | w₁ as pullback; Möbius Check |
| 3.4 | GeometricCurrents §G4e | yes | yes | |
| 3.4 | GeometricCurrents §G4h | yes | yes | |
| 3.4 | AlgebraicTopology §6.2 | yes | yes | `TopCat.singularCup` |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (open head) | yes | I(m, j) |
| 3.5 | GeometricCurrents §G1 | yes | yes | |
| 3.5 | GeometricCurrents §G4e | yes | yes | |
| 4.1 | GeometricCurrents §§G1, G4e, G4h, G6.1, G6.7 | yes | yes | five rows of one kind |
| 4.1 | Varifolds §1.4 | yes | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.1 | yes (open head) | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (open head) | yes | X(j), n(i, j) |
| 4.2 | Varifolds §§1.3, 2.2 | yes | yes | |
| 4.2 | GeometricCurrents §§G1, G4e, G4g, G4h, G6.7 | yes | yes | spt²(2[[σ]]) = ∅ is G4g's Check |
| 4.3 | GeometricCurrents §G2 | yes | yes | weighted coarea on rectifiable sets |
| 4.3 | Varifolds §§1.3, 1.4 | yes | yes | |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 4.4 | Varifolds §§1.4, 2.2, 4.3, 9.1 | yes | yes | |
| 4.4 | GeometricCurrents §§G6.1, G6.7 | yes | yes | |
| 5.1 | SobolevMapsBetweenManifolds §1.2 | yes | yes | |
| 5.1 | PDE §1.1 | yes | yes | |
| 5.2 | PDE §1.1 | yes | yes | |
| 5.3 | EllipticSystemsAndElasticity §1.1 | yes | yes | |
| 5.4 | PDE §1.2; SobolevMapsBetweenManifolds §1.2 | yes | yes | |
| 5.5 | PDE §1.1; VariationalMethods §§1.1, 1.2 | yes | yes | real-valued energies there; the route of 5.6 uses the Mathlib lemma directly for [0, ∞] |
| 5.6 | VariationalMethods §1.2 | yes | yes | as above |
| 6.1 | SobolevMapsBetweenManifolds §2.2; PDE §1.1 | yes | yes | D(u ∘ Φ) = Du(Φ) ∘ dΦ |
| 6.2 | MinimalSurfaces §2.1 | yes | yes | the roadmap in the folder RiemannianGeometry/MinimalSurfaces on main; its §2.1 has the area integrand √(1 + \|Du\|²) and the minimal-surface equation of codimension-one graphs; N02 |
| 6.2 | GeometricMeasureTheory §2.2 | yes | yes | √det(I + PᵀP) |
| 7.1 | GeometricMeasureTheory §§1.1, 1.2 | yes | yes | |
| G4l | GeometricMeasureTheory Layer 3 | yes | yes | the new GeometricCurrents unit; BV functions and their derivative measures (§§3.1, 3.2), used for the integer-valued φ |
| G4l | GeometricMeasureTheory Layer 4 | yes | yes | the scalar coarea formula and the relative isoperimetric inequality on balls for n ≥ 2 stand in the layer's opening text, in no numbered section, so the citation by layer is the exact one; the unit treats m = 1 itself |
| G4m | (no other roadmap) | n/a | n/a | the new unit needs only GeometricCurrents' own G4a, G4c, G4e, G4f, G4g, G4h |

Within GeometricCurrents, the new §G4l needs G2, G4c, G4e, G4f and the new §G4m needs G4a, G4c,
G4e, G4f, G4g, G4h: each found on main and stating what is used. GeometricMeasureTheory is on main
and is already a supplier of GeometricCurrents, so §G4l adds no new edge between roadmaps.

**Dependency check.** `depcheck: 118 roadmaps, 530 edges, 0 problem(s)`: no UPWARD or CYCLE line.
**Section check.** `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED), with
HarmonicMapsDictionary and PolyhedralAndCubicalComplexesDictionary read at their open heads.

**Ownership.** Searched main and the open heads by object (sweepout, Almgren–Pitts, volume
spectrum, Q-valued, Möbius energy, Lavrentiev, inner variation, frequency function, almost
minimizing, Alt–Caffarelli, energy varifold, (p, q)-growth, Dir-minimizing, constancy modulo p):
no second owner. MinimalSurfacesInThreeManifolds uses Simon–Smith sweep-outs of surfaces, another
object. The sentence on AllenCahnPhaseTransitions §1.1 (C², W ≥ 0 vanishing exactly at ±1,
W″(±1) > 0, surface tension ∫√(2W)) agrees with that open roadmap's text; it is not cited as a
supplier.

**Policy.** No process words, pull-request numbers, machine paths, gap tokens, `lemma` or
`set_option` in the README, the Lean file or the two units; the change is the package folder with
its two units and the manifest.

Filed text: 25 sections compared; departures: none (filed on board issue 41463; the rows `corrected: F01`, `corrected: N01` of the third design review and `corrected: N01` of the fourth, repeated in the package's report, were checked against the mathematics: the zero map has no frequency; the constant sequence needs w ∈ W^(1,p) ∩ W^(1,q); the sign of φ follows the convention u ∘ Ψ_t).

## Not verifiable

- Almgren1962 Theorem 2.4, DePauwHardt2014 Theorem 7.6, OHara1991 and HutchinsonTonegawa2000 are
  cited without their texts; I checked only that MarquesNeves2017 Section 3.1,
  DeLellisHirschMarcheseSpolaorStuvard2026 Section 12.4, Bishop2025 Section 1 and Guaraco2018
  Section 3.4 cite them as the README says.
- Bellettini2025, HeWentworthZhang2026, LiWang2025 and GasparGuaraco2018 are cited only as
  consumers or as out of scope; their uses of the sections were not checked beyond the existence
  of GasparGuaraco2018 Theorem 6.
- The cases m = 0 of the two Sobolev statements rest on how the pinned `TauCeti.W1p` behaves on a
  zero-dimensional space, which I did not open.
- No Lean was run in this pass: that the file elaborates is not something I checked. The two new
  GeometricCurrents sections add no declaration.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Definition 0.10: the source uses the letter x both for the fixed point and for the variable ranging over the neighbourhood B in the condition on the sheets; it should use another letter for the variable; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c791452e6d1f160e0d45dbfdba013e71433c1763", "job": "RT-GeometricCalculusOfVariationsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
