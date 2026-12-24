<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44761#issuecomment-8041820729 -->
Red team round 2 pass a (claude) of a8ba9f8

Verdict: accepted

**Source independence:** 16 passages compared with 9 sources (DeLellisSpadaro2011 Proposition 2.5, Theorem 1.7, Lemma 1.8, Definition 3.13, Theorem 3.15 and the definition of Dir-minimizing; MinterWickramasekera2024 Definitions 1.1–1.4 and Remark (2); DeFilippisMingione2025 (1.11), Definitions 1–3 and the gap functional; Guaraco2018 Section 3.1; MarquesNeves2017 Sections 2.1, 3.1, Definitions 2.3–2.6, 2.9–2.10, 4.1, 4.3; Zhou2020 Section 1 and Definition 5.1; ChanFernandezRealFigalliSerra2026 Definition 3.1; HirschSpolaor2026 (1.2); Bishop2025 Section 1), none shared beyond formulas and lists of hypotheses (longest common run five words); largest share DeLellisSpadaro2011, 24 of 128 citations by key; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent.

**Research link:** Layers 1–2 are the vocabulary of De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024) and Hirsch–Spolaor (2026); Layers 3–4 that of Marques–Neves (2017), Zhou (2020) and Li–Wang (2025); Layer 5 of De Filippis–Mingione (2025); Layer 6 of Chan–Fernández-Real–Figalli–Serra (2026); Layer 7 of Bishop (2025). Rests on the README's consumers list and the cached texts.

**Scope:** mainstream mathematics — headline notions are stated in Mem. Amer. Math. Soc. 211 (2011), J. Amer. Math. Soc. 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues from the README's references and the filed DOIs; publishers' pages not opened.

**Summary.** No finding (P1 or P2). Accepted; one small correction and two format notes, none
blocking. Every remark of the two first-round passes is repaired at this head, or answered with a
reason that holds, and no repair introduced an error. The whole of `packages/GeometricCalculusOfVariationsDictionary/README.md`, of
`Suggested.lean` and of the two units under `additions/` was read again and recomputed, with fresh
attention to what the first round did not test: whether the section check really reads the
supplier citations that stand across a line break or under a folder-style name (it does, tested on
a scratch copy), the `n`-independence of the extension constant against the source's own proof,
the local form of Dir-minimality against the source's global one, and the statements about the
literature that the repair added to 3.4.

Source independence: 16 passages compared with 9 sources (DeLellisSpadaro2011 Proposition 2.5, Theorem 1.7, Lemma 1.8, Definition 3.13, Theorem 3.15 and the definition of Dir-minimizing; MinterWickramasekera2024 Definitions 1.1–1.4 and Remark (2); DeFilippisMingione2025 (1.11), Definitions 1–3 and the gap functional; Guaraco2018 Section 3.1; MarquesNeves2017 Sections 2.1, 3.1, Definitions 2.3–2.6, 2.9–2.10, 4.1, 4.3; Zhou2020 Section 1 and Definition 5.1; ChanFernandezRealFigalliSerra2026 Definition 3.1; HirschSpolaor2026 (1.2); Bishop2025 Section 1), none shared beyond formulas and lists of hypotheses (longest common run five words); largest share DeLellisSpadaro2011, 24 of 128 citations by key; contents compared with DeLellisSpadaro2011 (Chapters 1–5): independent.

Research link: Layers 1–2 are the vocabulary of De Lellis–Hirsch–Marchese–Spolaor–Stuvard (2026), Minter–Wickramasekera (2024) and Hirsch–Spolaor (2026); Layers 3–4 that of Marques–Neves (2017), Zhou (2020) and Li–Wang (2025); Layer 5 of De Filippis–Mingione (2025); Layer 6 of Chan–Fernández-Real–Figalli–Serra (2026); Layer 7 of Bishop (2025). Rests on the README's consumers list and the cached texts.

Scope: mainstream mathematics — headline notions are stated in Mem. Amer. Math. Soc. 211 (2011), J. Amer. Math. Soc. 37 (2024), Invent. Math. 209 (2017), Ann. of Math. 192 (2020), Duke Math. J. 174 (2025); venues from the README's references and the filed DOIs; publishers' pages not opened.

## The first round, remark by remark

Neither first-round pass had a finding; their small corrections and notes are checked here at
this head.

| first-round remark | state at this head | witness |
|---|---|---|
| pass a C01 and pass b N01: the needs line of 3.3 names the two new GeometricCurrents sections by layer and description | repaired (applied differently, and rightly) | line 824 now reads "GeometricCurrents Layer G4 (its sections G4l on constancy modulo p and G4m on small fillings modulo p, at the end of that layer)". The id form cannot pass the section check while the units are not in the supplier on main; the ids are in the line, in the Dependencies paragraph (line 899) and in the supplier contracts (line 1531). |
| pass a C02: the formula attached to "the equator" in 3.5 | repaired | line 884: "the slice at height t has mass \|Sⁿ\|(1 − t²)^(n/2), largest at the equator t = 0, where it is \|Sⁿ\|". Recomputed: radius (1 − t²)^(1/2), value \|Sⁿ\| at t = 0. |
| pass a C03: the Lipschitz approximation of 2.1 and its locator | repaired | lines 557–561 now cite Proposition 2.5 for Lip(u_λ) ≤ λ and the bound with \|Du\|^p + \|u\|^p; DeLellisSpadaro2011 line 1065 states exactly that, with C = C(Q, m, Ω), and line 2843 (Proposition 4.4) the form with Cλ. The passage from one to the other (λ ↦ λ/C) is correct. |
| pass a N01: B_n(M; ℤ/2) against the sources' Z_n(M; ℤ/2) | repaired | lines 842–849. The two statements about the literature are true: MarquesNeves2017 line 193 and Zhou2020 line 207 define Z_k as the chains with ∂T = 0. Checked on T²: the circle S¹ × {0} is a cycle and no boundary, so Z₁ ≠ B₁ there, while Z₁ = B₁ on S². |
| pass a N02: what the edge to MinimalSurfaces §2.1 is for | repaired | lines 1341–1345. Recomputed: with W = √(1 + \|∇u\|²), ∂_jW = Σ_i ∂_iu ∂_(ij)u / W, so Σ_i ∂_i(W δ_(ji) − ∂_ju ∂_iu / W) = −∂_ju · div(∇u/W). The passage from "where ∇u ≠ 0" to "everywhere" is sound for u ∈ C². |
| pass b C01: openness of Ω is unused in the first inner variation | repaired | docstring at lines 233–235 of `Suggested.lean` and the bullet at README lines 1314–1316 say so; the signature is unchanged. Ψ_t fixes the complement of `tsupport ξ` and is a bijection for small \|t\|, hence maps D onto D. |
| pass b C02: the half-space theorem as a worked example | not changed, with a reason that holds | the theorem is the second half of the Summary's statement 4 and tests stationarity on an integrand with a jump, which the C¹ theorem does not cover; it is not a one-line consequence of the library. Recomputed below. |
| pass b N02: 1.7 formed a varifold on a set not said to be open | repaired | line 380: "When Ω is open and Γ_u is countably m-rectifiable …". |
| pass b N03: the case F_M^p(T) = 0 in the route of G4m | repaired | the route of `additions/mod-p-small-fillings.md` opens with that case (T = 0, S = 0). |
| pass a's question on the deformation theorem in G4m | answered in the text | the route now says the deformation theorem for flat chains modulo p, with M^p in place of M, is proved as a step of that section. |

No repair introduced an error: each changed sentence is in the tables below with its values.

## C01 — The Dir-minimality of 2.3 is the local form, and the source it cites defines the global one

A reader who matches a theorem of De Lellis–Spadaro to 2.3 finds two different definitions and no
sentence relating them. The README (lines 641–646) calls u Dir-minimizing when
Dir(u, Ω′) ≤ Dir(v, Ω′) for every bounded Lipschitz Ω′ ⋐ Ω and every v with the trace of u on ∂Ω′,
and cites "the definition after Definition 0.7". That definition (DeLellisSpadaro2011 line 203,
printed page 4) is for a bounded Lipschitz Ω and asks Dir(f, Ω) ≤ Dir(g, Ω) for every g with the
trace of f on ∂Ω itself. The filed text has the local form, so nothing is to be changed in the
definition, and nothing stated is false. The two are related as follows, by the gluing the README
already proves in the same section: a minimizer in the source's sense on Ω is one in the README's
sense, and u is Dir-minimizing in the README's sense exactly when its restriction to every bounded
Lipschitz Ω′ ⋐ Ω is one in the source's sense on Ω′. One sentence saying this after the citation
would let the source's interior theorems (Theorem 3.15, used in 2.4) be applied as they stand.

## N01 — 5.3 attributes its inequalities to (1.11)₃,₄ without the words "with ν = 1 and N = 1" that 5.2 has

DeFilippisMingione2025 line 137 has the lower bound with constant 1 and scalar functions; 5.2 says
so for (1.11)₂ and 5.3 would say the same in the same words.

## N02 — The docstring of `hasDerivAt_integral_comp_innerVariation` says "n × N matrices"; the README writes ℝ^(N×n)

The carrier in the signature is the space of linear maps from ℝⁿ to ℝ^N, as in the README.

## Verified sound

Counts: 18 declarations read (10 definitions, 8 theorems); 32 README sections read with every
bullet and Check (122 Checks, and the 4 of the added units); 2 supplier additions read; about 70
source locators located in 9 cached texts at this round, the statements at about 55 of them set
beside the README; every supplier citation of a needs line resolved, in 13 roadmaps (table below);
10 pinned library declarations opened; 25 filed sections compared. No Lean was run: the brief gives this pass no
Lean command, and the elaborated types recorded for the 18 declarations were read against the
README (none lost a binder; there is no `variable` in the file).

### Lean declarations

| declaration | README | instances tried | values on each side | result |
|---|---|---|---|---|
| `qPoint`, `qDist`, `sortedValues` | 1.1 | Q = 0; [[0]]+[[2]] vs 2[[1]]; 2[[0]]+[[1]] vs [[0]]+2[[1]] | one point, distance 0; √2; 1 | both index types of the infimum are nonempty and the values are ≥ 0, so the real infimum is the minimum |
| `qDist_eq_dist_sortedValues` | 1.1 | a ≤ b, c ≤ d | crossed minus monotone matching = 2(b − a)(d − c) ≥ 0 | true |
| `exists_qLipschitz_extension` | 1.3 | B = ∅; B the whole space; M = 0; Q = 1 against the source's proof | constant map, bound guarded by `B.Nonempty`; g = f forces C ≥ 1, which ∃ C allows; g ≡ Q[[P]]; cone extension \|x\|h(x/\|x\|) + (1 − \|x\|)h(x₀): Lipschitz constant Lip(h) on spheres and ≤ 2 Lip(h) on radii, no √n | true; C before n, B, f, K as in DeLellisSpadaro2011 Theorem 1.7 (line 495) |
| `IsQStronglyDifferentiableAt` | 1.6 | [[x]]+[[−x]] at 0; Q = 0; m = 0 | 2x²(1 + L²) is not o(x²); true; 0 = o(0) | the intended notion, the weaker one excluded |
| `ae_isQStronglyDifferentiableAt` | 1.6 | u arbitrary off Ω | the statement at x ∈ Ω open reads u near x only | true (DeLellisSpadaro2011 Theorem 1.13, line 780) |
| `IsQSobolevBound`, `MemQW1p`, `qDirichletEnergy` | 2.1 | Q = 0; U of infinite measure with u ≡ Q[[0]], T = Q[[e]]; u ∉ W^(1,2) | member, energy 0; G(u, T) = √Q ∉ L², not a member; ∞ | as README; `W1p.value` and `W1p.gradient` are continuous linear maps into Lᵖ at the pin |
| `memQW1p_two_iff_sortedValues` | 2.1 | unbounded U, u ≡ Q[[0]] | right side true, left false: `hU` is needed | true |
| `qDirichletEnergy_eq_sum_of_sortedValues` | 2.1 | [[x]]+[[−x]] on (−1, 1); unbounded U, u ≡ Q[[0]], f = 0; points with a_i = a_(i+1) | 4 = 2 + 2; ∞ against 0, so `hU` is needed here too; ∇a_i = ∇a_(i+1) a.e. there, so ±∂_j a lies in the closed set of admissible directions and the least bound is \|∂_j a\| | true |
| `integralFunctional`, `relaxedFunctional` | 5.1, 5.5 | no admissible sequence; constant sequence | ∞; ℱ̄ ≤ ℱ | as README |
| `integralFunctional_le_relaxedFunctional` | 5.6 | F = 2z⁴ − 2z² + 1; p = 1 and p = ∞ | ℱ̄(0) ≤ 1/2 < 1 = ℱ(0): convexity is needed; sublevel sets of g ↦ ∫F(x, g) are norm closed (Fatou) and convex, hence weakly closed in any normed space | true |
| `hasDerivAt_integral_comp_innerVariation` | 6.2 | n = 1, F(z) = z²; index check | 2u′²ξ′ − u′²ξ′ = u′²ξ′, the Conventions' witness; ∂F(Du)[Du Dξ] − F div ξ = −Σ T_(ji) ∂_i ξ_j with T = F I − Duᵀ∂F | true; `fderiv ℝ u` is 0 only on a null set of D and bounded by K elsewhere |
| `altCaffarelliEnergy`, `altCaffarelli_halfSpace_stationary_iff` | 6.1, 6.2 | λ = Q; λ ≠ Q; dimension one | derivative ∫_(y_n>0) (2λ²∂_nξ_n − (λ² + Q²) div ξ) = (Q² − λ²)∫_(y_n=0) ξ_n: 0; nonzero for ξ_n ≥ 0 not vanishing there; (Q² − λ²)ξ(0) | true |

Headline theorems of the Summary: (1) extension, Rademacher, the isometry on the line, the
W^(1,2) criterion and the energy formula: stated. (2) The double cover and the volume spectrum:
not statable, named in the module docstring with the missing carriers; checked by object at the
pin (integer-rectifiable currents on open subsets of an inner product space only; a real flat
completion and no chains modulo p; `Distribution.lipschitzPushforward` is 0 off normal currents
with compact support). (3) Relaxation: the convex inequality is stated; ℱ̄ ≤ ℱ by the constant
sequence is rightly absent. (4) Inner variations: both statements stated. No statable headline is
absent, none stands in for another; no `set_option`, no sorry'd data, `theorem` throughout.

### README sections

| section | instances and values | result |
|---|---|---|
| 1.1 | splitting on [[0]]+[[2]], 2[[1]]: 2 = 2 + 2·0; A₃ non-example: (0,0,1), (0,1,1) at distance 1 | sound |
| 1.2 | (S, ±1), S = [[a]]+[[−a]]: 2a² + 2a² + 0; ι on opposite signs: \|T⊖η\|² + \|S⊖η\|² + Q\|Δη\|² on both sides; T⁺ is 1-Lipschitz since G(T, Q[[η(S)]])² = \|T⊖η(T)\|² + Q\|Δη\|² ≤ G_s² | sound |
| 1.3 | f(k) = e₁+⋯+e_k: \|f(k) − f(j)\| = \|k − j\|^(1/2); McShane components have slope ±1 on every (k − 1, k) for every i (three cases k < i, k = i, k > i), so \|g′\| = √n; g = \|x\|(1,…,1) for x < 0. The remark that the cone extension (1.10) serves for Q = 1 without Kirszbraun is right, although the source itself (line 527) appeals to Kirszbraun there | sound |
| 1.4 | matchings 2\|a − b\|², 2\|a + b\|²; \|f\|² = 2\|a\|²; HarmonicMapsDictionary §7.1 has E/±1, the fibre distance, \|v\| and the sign cover | sound |
| 1.5 | formula with r: u(ty) = (t\|y\|/r)^α u(ry/\|y\|) = t^α u(y); α = 0 leaves u(0) free; counterexample with Q[[e]] at 0 | sound |
| 1.6 | uniqueness of the jet: two candidates differ within a block by G({L_j h}, {L′_j h}) = o(\|h\|), 1-homogeneous, hence 0; √2\|h\|^(1/2) against O(\|h\|) | sound |
| 1.7, 1.8 | graph Jacobian ≤ (1 + Lip²)^(m/2) for each sheet; crossing map: mass 2·2√2, boundary δ_(1,1) + δ_(1,−1) − δ_(−1,−1) − δ_(−1,1) | sound |
| 1.9, 1.10 | [[0]]+[[\|x\|]]: four half-lines, two transversal pairs, 0 ∈ C_f, slopes {0, 1} and {0, −1}; ±√\|x\|: the four half-curves (±t, ±t²) are tangent to one line, 0 ∉ C_f; crosswise matching Df_j⁺ = Df_(Q−j+1)⁻ gives equal multisets of slopes on the two sides, hence a jet | sound; agrees with MinterWickramasekera2024 Definitions 1.1–1.4 and Remarks (1)–(2) (lines 561–667) |
| 2.1 | infinite measure: G(u, Q[[e]]) ≥ √Q/2 on {\|u\| ≤ √Q/2}; square root: \|Du\|² = \|z\|⁻¹, Dir = 2π; λ ↦ λ/C | sound |
| 2.2 | ([[x]]+[[−x]], sign x): u⁺⊖η = [[x⁺]]+[[−x⁺]], 2 + 2 + 0 = 4 | sound |
| 2.3 | gluing; scaling ρ^(2−m), λ², 1 | sound (C01) |
| 2.4 | square root: D = 2πr, H = 4πr², I = 1/2; degree d: D = (d/r)H; scaling ρ^(2−m) and ρ^(1−m); H(r) = 0 forces u ≡ Q[[0]] on B_r, so the dichotomy is that of Theorem 3.15 (line 2249) | sound |
| 3.1 | arc of a circle of radius s in a ball of radius r: ≤ 2πs if s ≤ r, ≤ 2s·arcsin(r/s) ≤ πr otherwise | sound |
| 3.2 | Dirac masses: f(b) = −min(1, d/2), f(a) = min(1, d − min(1, d/2)): d for d ≤ 2, 2 for d > 2; the supplier's own value min(a, 2) | sound |
| 3.3 | flat norm of top-dimensional chains is the mass; two small fillings differ by a cycle of mass ≤ 2C F; continuity of T ↦ Q(T) at T: mass ≤ C(2F(T − T₀) + 2F(T − T′)) < vol(M) for T′ near T | sound |
| 3.4, 3.5 | T² and S² as above; λᵏ = λʲ ∪ λ^(k−j); masses × cⁿ, balls of radius r/c | sound |
| 4.1, 4.2 | M(Φ(s) − Φ(s′)) → 2\|Sⁿ\|; T mass minimizing; V = 0 | sound; agrees with MarquesNeves2017 Definitions 2.3–2.6 and 2.9–2.10 (lines 248–329) |
| 4.3 | weight (σ_W/2)⁻¹√(W/2)\|∇u\| = σ_W⁻¹√(2W)\|∇u\|; tanh: εu′²/2 = W/ε; Guaraco's class inside the wider one (W(γ) = 0 at a local maximum would make W vanish near γ) | sound; Guaraco2018 lines 340–368, 387–404 |
| 4.4 | mass L in the limit on compact M | sound |
| 5.2, 5.3 | discriminant of (2 − ν)t² − (2 + 2ν)t + 1 − ν is 20ν − 4; Hessian of \|z\|^p; ratio ≤ (L/ν)((\|z\|² + μ²)^((q−p)/2) + 1) | sound |
| 5.4–5.6 | Maniá: Kx < x^(1/3) on (0, K^(−3/2)); 1/3 − 2/5 + 1/7 = 8/105 | sound; DeFilippisMingione2025 lines 128–192 |
| 6.1 | convention Ψ_t⁻¹: ∫(\|∇u\|² div ξ − 2⟨∇u, Dξ∇u⟩); \|x\|^(5/2): r_t′(0) = u′(−t) = −(5/2)t^(3/2) | sound |
| 6.2 | area integrand: ∂F = F P g⁻¹, F I − Pᵀ∂F = √det g · g⁻¹; ½\|Du\|² I − DuᵀDu is HarmonicMapsDictionary §4.3's S_u for a Euclidean target, and the signs of the two first variations agree | sound |
| 7.1 | circle: 2[−½cot(θ/2) + 1/θ]₀^π = 2/π, E = 4; corner: 2st/((s² + t²)(s + t)²) | sound |

### Supplier additions

GeometricCurrents §G4l (constancy modulo p) and §G4m (small fillings modulo p): GeometricCurrents
on main ends Layer G4 at G4k, and neither main nor an open revision of it uses G4l or G4m. G4l:
oriented and nonorientable cases recomputed (p odd: 0 only; p = 2: 0 or [[U]]; p even: c ≡ 0 or
p/2); the hypersurface Σ of the converse is orientable (its normal line is the orientation line
restricted to Σ), so 2c[[Σ]] is defined; the Möbius Checks use the notation of G4f's own Check
(F, c, γ₁, γ₂), which is on main. G4m: k = 0 with C = 2; S¹ (arcs d and 2π − d). Both are stated in
the supplier's generality, in the form of G4k, with needs lines inside the supplier and
GeometricMeasureTheory, and cite only locators the README gives.

### Supplier citations

Each section was opened at this round, on main or at the open head named.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | HarmonicMapsDictionary §7.1 | yes (open head) | yes | fibre distance, norm, sign cover |
| 1.7 | Varifolds §§2.2, 2.3, 3.1 | yes | yes | v(Γ, θ), C¹ submanifolds, push-forward |
| 1.7 | GeometricMeasureTheory §2.2 | yes | yes | graph area in every codimension |
| 1.8 | GeometricCurrents §§G2, G6.1 | yes | yes | integer-rectifiable currents, push-forward; associated varifold |
| 1.8 | GeometricMeasureTheory §2.2 | yes | yes | |
| 2.1 | PDE §§1.1, 1.2, 1.6 | yes | yes | `TauCeti.W1p`; zero-boundary spaces; trace and its kernel |
| 2.3 | PDE §§1.2, 1.6 | yes | yes | `Wkp0.extendByZeroₗᵢ` |
| 2.4 | PDE §1.6 | yes | yes | |
| 3.1 | GeometricCurrents §§G1, G4e | yes | yes | mass measure; mass measure modulo p |
| 3.2 | Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1, 5.2 | yes | yes | |
| 3.2 | MathematicalStatisticsHigherOrderAndResampling §1.2 | yes | yes | same supremum; Check min a 2 |
| 3.2 | GeometricCurrents §§G4c, G4e, G6.1, G6.7 | yes | yes | |
| 3.2 | GeometricMeasureTheory Layer 5 and §7.3 | yes | yes | |
| 3.3 | GeometricCurrents §§G4e, G4f, G4h | yes | yes | G4h: B_k = ∂𝐈_(k+1), metrics, ∂ continuous |
| 3.3 | GeometricCurrents Layer G4 (G4l, G4m) | the package's additions | yes | ids named in words on the needs line |
| 3.3 | CharacteristicClasses §1.5 | yes | yes | Möbius line |
| 3.4 | GeometricCurrents §§G4e, G4h | yes | yes | |
| 3.4 | AlgebraicTopology §6.2 | yes | yes | `TopCat.singularCup` |
| 3.4 | PolyhedralAndCubicalComplexesDictionary §4.2 | yes (open head) | yes | I(m, j) |
| 3.5 | GeometricCurrents §§G1, G4e | yes | yes | |
| 4.1 | GeometricCurrents §§G1, G4e, G4h, G6.1, G6.7 | yes | yes | |
| 4.1 | Varifolds §1.4 | yes | yes | |
| 4.1 | PolyhedralAndCubicalComplexesDictionary §§4.1, 4.2 | yes (open head) | yes | X(j), n(i, j) |
| 4.2 | Varifolds §§1.3, 2.2 | yes | yes | |
| 4.2 | GeometricCurrents §§G1, G4e, G4g, G4h, G6.7 | yes | yes | G4g's Check on 2[[σ]] |
| 4.3 | GeometricCurrents §G2 | yes | yes | weighted coarea on rectifiable sets |
| 4.3 | Varifolds §§1.3, 1.4 | yes | yes | |
| 4.3 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 4.4 | Varifolds §§1.4, 2.2, 4.3, 9.1 | yes | yes | |
| 4.4 | GeometricCurrents §§G6.1, G6.7 | yes | yes | |
| 5.1 | SobolevMapsBetweenManifolds §1.2; PDE §1.1 | yes | yes | |
| 5.2 | PDE §1.1 | yes | yes | |
| 5.3 | EllipticSystemsAndElasticity §1.1 | yes | yes | |
| 5.4 | PDE §1.2; SobolevMapsBetweenManifolds §1.2 | yes | yes | |
| 5.5 | PDE §1.1; VariationalMethods §§1.1, 1.2 | yes | yes | |
| 5.6 | VariationalMethods §1.2 | yes | yes | |
| 6.1 | SobolevMapsBetweenManifolds §2.2; PDE §1.1 | yes | yes | |
| 6.2 | MinimalSurfaces §2.1 | yes | yes | cited in the README as RiemannianGeometry/MinimalSurfaces §2.1 (the roadmap sits in the RiemannianGeometry family folder on main); the minimal-surface equation |
| 6.2 | GeometricMeasureTheory §2.2 | yes | yes | |
| 6.2 (last Check only) | HarmonicMapsDictionary §4.3 | yes (open head) | yes | S_u = ½\|du\|²g − u*h; marked in the Dependencies paragraph as used by that Check alone |
| 7.1 | GeometricMeasureTheory §§1.1, 1.2 | yes | yes | |
| G4l | GeometricMeasureTheory Layers 3 and 4 | yes | yes | BV; scalar coarea and the relative isoperimetric inequality |
| G4m | (GeometricCurrents' own G4a, G4c, G4e, G4f, G4g, G4h) | yes | yes | G4a plans the Euclidean deformation theorem and small-cycle filling on compact regions |

That the section check reads the three citations whose form could hide them was tested on a
scratch copy: with the section number of MathematicalStatisticsHigherOrderAndResampling §1.2 (which
stands on the line after the roadmap's name in the needs line of 3.2), of CharacteristicClasses
§1.5 (the same in 3.3) and of RiemannianGeometry/MinimalSurfaces §2.1 (6.2) each replaced by a
number that does not exist, the check reported all three as unresolved. The edges are read.

**Dependency check.** `depcheck: 119 roadmaps, 537 edges, 0 problem(s)`: no UPWARD or CYCLE line.

**Section check.** No finding (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line);
HarmonicMapsDictionary and PolyhedralAndCubicalComplexesDictionary were read at the heads of the
open pull requests that add them, both earlier in the merge order.

**Ownership.** Searched main and the open heads by object (Alt–Caffarelli, Möbius energy,
Q-valued and multiple-valued maps, volume spectrum and sweepouts, almost minimizing, Lavrentiev,
inner variation, frequency function): no second owner. AllenCahnPhaseTransitions, an open roadmap
that is not in the merge order, works on Euclidean domains with the wider class of potentials the
README describes, and has no energy varifold and no Morse index on a manifold; 4.3 states its own
objects and says where they belong, and the sentence about that roadmap's §1.1 is true at its
head. MinimalSurfaces §2.6 on main ("multi-valued graphs") is about graphs over the punctured
plane of minimal surface theory, another object.

**Policy.** No process words, pull-request numbers, machine paths, gap tokens, `lemma` or
`set_option` in the README, the Lean file or the two units; the change is the package folder with
its two units and the manifest.

Filed text: 25 sections compared; departures: none. The filed text is board issue 41463. The rows `corrected: F01` (2.4: the zero map has no frequency), `corrected: N01` of the third design review (5.5, first Check: the constant sequence needs w ∈ W^(1,p) ∩ W^(1,q)) and `corrected: N01` of the fourth (6.2, first Check: the sign of φ under the convention u ∘ Ψ_t) were checked against the mathematics in the tables above. The filed citation of TotalCurvatureAndFaryMilnor names a roadmap that is neither on main, nor in the merge order, nor among the open roadmaps; its content is carried by GeometricMeasureTheory §§1.1–1.2. The filed two-valued sections are carried as the citation of HarmonicMapsDictionary §7.1 with the comparison of 1.4.

## Not verifiable

- Almgren1962 Theorem 2.4, DePauwHardt2014 Theorem 7.6, OHara1991 and HutchinsonTonegawa2000 are
  cited by locator without their texts; I checked only that MarquesNeves2017 Section 3.1 (line
  429), Bishop2025 Section 1 (line 99) and Guaraco2018 Section 3.4 cite them as the README says.
  The sentence of 3.4 that B_n(M; ℤ/2) is open and closed in Z_n(M; ℤ/2) rests on Almgren's lemma
  in the form for cycles, which I could not read.
- Bishop2025 (1.1) and ChanFernandezRealFigalliSerra2026 (3.2)–(3.3): the extractions are OCR and
  the displays are partly illegible; the locators exist and the surrounding text agrees.
- LiWang2025, Bellettini2025, HeWentworthZhang2026 and GasparGuaraco2018, cited as consumers or for
  what lies outside the roadmap: not opened.
- Elaboration: no Lean was run in this pass.

## Source issues

- **Misprint** in DeLellisSpadaro2011 at Corollary 3.16, (3.41), printed page 45: the source says an α-homogeneous map on the ball of radius ϱ equals |y|^α times its value at ϱy/|y|; it should be (|y|/ϱ)^α times that value; affects nothing.
- **Error** in DeLellisSpadaro2011 at Theorem 3.15, printed page 45: the source says the frequency of a Dir-minimizer not vanishing near x is a positive function; it should be nonnegative, a nonzero constant map having frequency 0; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a8ba9f84bcf7d5ec9c92fd69de7eb25680352925", "job": "RT-GeometricCalculusOfVariationsDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
