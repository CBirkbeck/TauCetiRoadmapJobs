<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7930439148 -->
Review (claude) of 3c21810

Verdict: needs_changes

**Source independence:** 16 passages compared by eye with 16 sources, and the whole README searched against 17 cached texts for shared runs of 8 words: only standard names, notation and the forced definitions of §10.1 recur, no passage shared; largest share KMOS07, 31 of 217 source-key mentions before the References; contents compared with KMOS07 (§§4.1–4.8): independent. Layers 8–9 place the blow-up after the functional, KMOS07 §4.1 before it, and the order functional → critical points → trajectories → complexes → homology is forced by the Needs lines of §§9.1–9.4.

**Research link:** MSi25 §1.2 and Theorem A use ellipsoid embedding functions, staircases and full fillings (Layer 3); CG24 §§1 and 4 use disk surgery, compressing systems and merodromies on Lagrangian fillings (Layer 6); KMOS07 §4 and Man03 §6 construct the groups and homotopy type of Layers 9–10. This rests on those texts, opened at these places.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), verified from the running heads of the cached text; KMOS07 (Ann. of Math. 165, 2007), EHK16 (J. Eur. Math. Soc. 18, 2016), CG24 (Invent. Math. 237, 2024) and MSi25 (Invent. Math. 242, 2025) as the README and filed DOIs give them, not opened at the publisher.

1. **F01** (P1) The compressing systems of §6.2 have pairwise disjoint boundary curves, so no filling of positive genus has one and the exchange matrix of §6.3 is always zero

   A compressing system is what carries disk surgery to cluster seeds: §6.3 takes the intersection matrix of its curves as an exchange matrix and the merodromies along the dual cycles as the cluster `A`-coordinates. As defined, the notion excludes the fillings the theory is about. In §6.2 (lines 876–880) an `L`-compressing disk satisfies `D ∩ L = ∂D`, so its boundary curve `γ` lies on `L`, and a compressing system is "a family of pairwise disjoint" such disks whose boundary curves form a basis of `H₁(L; ℤ)`. Disjoint disks have disjoint boundaries, so `γ_i · γ_j = 0` for all `i, j`. If `L` has a component of genus `g ≥ 1`, the intersection form on `H₁(L; ℤ)` has rank at least `2g > 0` and cannot vanish on a basis, so there is no compressing system. Where one exists, every component of `L` is planar and the matrix of the last Check of §6.3 (lines 1014–1017) is `0`. For the right-handed trefoil with `tb = 1`, an embedded exact filling has genus `1` (`tb = 2g − 1`): `L` is a once-punctured torus, the form on `H₁ = ℤ²` is `[[0, 1], [−1, 0]]` in a suitable basis, and any two curves forming a basis meet. CG24 §1 says that its fillings are typically of higher genus.

   The disagreement with CG24 Definition 4.1 comes from where the disks end. There a disk `D_i` lies outside a neighbourhood `Op(L)` and ends on the Legendrian lift of `γ_i` in `∂Op(L)`; the conormal cone of `γ_i` completes it to a disk with boundary on `L`. Two curves that cross transversely have disjoint lifts, so those truncated disks can be disjoint while the curves meet (CG24 lines 1425–1432; CG24 Definition 2.2 builds the quiver from the crossings). The README uses the completed disks and kept the word "disjoint". PT20 Definition 4.7, for disks with boundary on `L`, asks only that the open disks be disjoint from each other and from `L` (PT20 lines 1010–1039).

   The smallest change is in the definition: "An **`L`-compressing system** is a finite family of `L`-compressing disks `D_i` with oriented boundary curves `γ_i` that meet pairwise transversely in `L`, such that `D_i ∩ D_j = γ_i ∩ γ_j` for `i ≠ j` and the classes `[γ_i]` form a basis of `H₁(L; ℤ)` (CG24 Definition 4.1, whose disks end on the conormal lifts of the `γ_i` outside a neighbourhood of `L`; PT20 Definition 4.7)." On the once-punctured torus two curves meeting in one point are then admitted, the disks meeting only at that point (near it they are tangent to the conormal directions of two transverse curves, which meet only in `0`), and the matrix of §6.3 is `±[[0, 1], [−1, 0]]`, the exchange matrix of type `A₂`. That matrix would make a useful Check, since it fails under the present wording. The orientation is needed for the sign of `γ_i · γ_j`. The surgery along a single disk is not affected.

**Summary.** The finding of the round-5 review is repaired: regular moduli spaces and admissible perturbations are now defined in §9.2, and the repaired passages hold up against KMOS07 and LM18 and under recomputation. One new finding blocks. The compressing systems of §6.2 are required to have pairwise disjoint disks whose boundaries lie on `L`, so their boundary curves never meet; no surface of positive genus then has such a system, and the exchange matrix of §6.3 is always zero. There are two small corrections and one format note, none blocking.

Source independence: 16 passages compared by eye with 16 sources, and the whole README searched against 17 cached texts for shared runs of 8 words: only standard names, notation and the forced definitions of §10.1 recur, no passage shared; largest share KMOS07, 31 of 217 source-key mentions before the References; contents compared with KMOS07 (§§4.1–4.8): independent. Layers 8–9 place the blow-up after the functional, KMOS07 §4.1 before it, and the order functional → critical points → trajectories → complexes → homology is forced by the Needs lines of §§9.1–9.4.

Research link: MSi25 §1.2 and Theorem A use ellipsoid embedding functions, staircases and full fillings (Layer 3); CG24 §§1 and 4 use disk surgery, compressing systems and merodromies on Lagrangian fillings (Layer 6); KMOS07 §4 and Man03 §6 construct the groups and homotopy type of Layers 9–10. This rests on those texts, opened at these places.

Scope: mainstream mathematics — symplectic and low-dimensional topology. Man03, Geometry & Topology 7 (2003), verified from the running heads of the cached text; KMOS07 (Ann. of Math. 165, 2007), EHK16 (J. Eur. Math. Soc. 18, 2016), CG24 (Invent. Math. 237, 2024) and MSi25 (Invent. Math. 242, 2025) as the README and filed DOIs give them, not opened at the publisher.

## C01 — Three Needs lines omit a section of this roadmap that the text uses

The needs lines are what the work is scheduled from, and an implementer who follows them reaches an undefined notion.

- §6.3 uses the compressing systems of §6.2 in its last Check; its Needs line has §6.1 only. Adding §6.2 creates no cycle.
- §8.4 defines the lift of the functional to the space of §8.5; its Needs line has §§8.1–8.3. Adding §8.5, which needs only §8.3, creates no cycle.
- §2.2 states and derives `c_EHZ(K) = c₁(K)`, with `c₁` and its monotonicity from §2.5, which needs §2.2. Here the clause on `c₁` (and the Gutt–Hutchings sentence that rests on it) would sit in §2.5; or §2.2 could say that this comparison is made once §2.5 is available.

## C02 — §6.3 lists lattice local systems, which it does not use

The local systems of §6.3 are rank-one local systems of `k`-vector spaces. AlgebraicTopology §2.6 (local coefficient systems) and SmoothBundlesConnections §B5.2 (holonomy), both cited, supply them. SmoothBundlesConnections §B6.6, also on the Needs line and in the supplier contracts, is about integral rank-`n` lattices and their affine torus bundles, so it only makes §6.3 wait for an unrelated section. Drop it from the Needs line, the Layer 6 Dependencies, Scope and ownership and the contracts.

## N01 — Two references are less complete than the filed list: HKO26 has only its arXiv number (Ann. of Math. 203 (2026), no. 2), and KPT26 lacks its year (Invent. Math. 243 (2026)).

## Questions for the author

- The filed text and the plan name no roadmap or theorem that this dictionary ultimately serves (`consumers` is empty). Is there one that the Summary should name?

## Previous findings

| round-5 item | status | repaired passage and what I recomputed |
|---|---|---|
| F01 (P2), "regular" undefined and defined too early | repaired | §9.2: "A moduli space `M(𝔞, 𝔟)` is **regular** if at each of its points `Q_γ` is surjective when `M(𝔞, 𝔟)` is not boundary-obstructed, and has cokernel of dimension one when it is", and "A perturbation of §9.1 is **admissible** if …" after it. This is LM18 Definition 4.5.7 (LM18 lines 1886–1889) and KMOS07 Definition 4.6 (KMOS07 lines 971–980), with KMOS07's third condition. §9.1 no longer uses §9.2's spaces, and §9.3 finds "admissible" defined. |
| C01, four locators | repaired | CHLS07 §3.2, HK19 Definition 2.1 (HK19 line 272, the `W^{1,2}` form), KPT26 §§4.1, 5.2 (KPT26 line 719), EN18 Theorem 3.10 in §3.2 (EN18 line 632). |
| C02, augmentation variety | repaired | "When every `\|t_i\| = 0`" now precedes the identification. |
| C03, "the" Banach space | repaired | "a chosen large Banach space of tame perturbations", LM18 Definition 4.3.3 (LM18 lines 1728–1741). |
| N01, N02 | repaired | `{s ≤ T}` in §6.1; §§4.2 and 6.1 reworded, no shared run of 8 words with Hut14 or EHK16. |

The repaired pattern (a notion used before or without its definition) was looked for in the rest of the README; what it gave is C01.

## Verified sound

The design has ten layers and 39 targets. Elaboration: not available (this lane does not elaborate); there is no `Suggested.lean` at this stage, so the one-tactic probe and the headline check belong to the package. The three facts of the Summary (ellipsoid actions, gauge change of the functional, trajectories at boundary-stable and boundary-unstable points) are true and are the statements the package should try first. No machine path, supplier gap or process wording was found in the README or the manifest.

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 sequence and volume | `N_k(1, 2)`; ball; `E(1, x)` | `{1,2,3,…} ∪ {2,4,6,…}` sorts to `1,2,2,3,4,4,5,6,6`; `n` equal entries give `⌈k/n⌉πr²`; `1·x/2!` | holds | none |
| 2.1 action | `∂Ē(a)`; `P̄(π, π)`; translation by `v` | `½∫Σ(2π/a_j)\|z_j\|² = T`, closing iff `T/a_j ∈ ℤ` on the support; `(e^{2πit}, z₂)`: `½·2π = π`; added term `½⟨−J∫γ̇, v⟩ = 0` | headline holds | none |
| 3.3 model staircase | slopes `1, 0, 1, …` on `[2 − 2^{−k}, 2 − 2^{−k−1}]` | rise `Σ_{k even} 2^{−k−1} = ½/(1 − ¼) = 2/3`; limit `5/3` | holds | none |
| 4.1 relative Euler number | disc, `s = z^d`, `z̄` | `d` zeros of index `+1`; one of index `−1`; twisting `1` by `z^d` adds `d` | holds | none |
| 4.2 relative classes | unknot; `S¹ × {p}`; representatives | `H₂(S³) = 0`: one class; `[α] = 1 ≠ 0`: none; `∂S` pushes to `Σm_iα_i − Σn_jβ_j` | holds | none |
| 4.3 change of trivialization | degrees `m_i` over `α_i`, `−n_j` over `β_j`; unit circle in `ℂ` | change `Σm_id_i − Σn_je_j`; unit disc `0 → 1` for the twist by `z` | holds | none |
| 5.3–5.4 unknot and ideals | front `±(1 − x²)^{3/2}`; `\|t\|` even, odd; odd chord | chord of degree `1 − 0 + 1 − 1 = 1`, `∂a = 1 + t^{−1}`; even: `∂[t, x] = [t, ∂x]`, odd: `−2t∂a`; `[a, a] = 2a²` | holds | none |
| 6.1 cylinder, concatenation | `ℝ × Λ`; two pieces with primitives constant on each end | `e^sα₀` restricts to `0`; one additive constant matches the primitives | holds | none |
| 6.2 local model | `X = (−ix, iy)`; `x = ae^{iφ₁}, y = ae^{iφ₂}` | `ι_Xω₀(v) = Re(x̄v₁ − ȳv₂) = dµ(v)`; `λ₀ = ½a²d(φ₁ + φ₂) = ½\|w\|d arg w`; `(\|x\|² + \|y\|²)² = 4µ² + 4\|π\|²` | holds | none |
| 6.2 balance | `ℓ₊ = t + ih`, `ℓ₋ = t + i(sg − h)` | winding `−1` on `Ω₁`, `+1` on `Ω₂(s)`; `∫_{Ω₂(s)}\|w\|^{−1} = ∫ arsinh(sg/t) dt` runs from `0` to `∞`; change of primitive `−½∫wind_C\|w\|^{−1}` | holds, one `s` | none |
| 6.2 compressing system | annulus; once-punctured torus; genus `g` | annulus: one curve, matrix `(0)`; punctured torus: disjoint curves give `0`, a basis needs `±1` | empty for `g ≥ 1` | R01 |
| 6.3 merodromy | disc with two arcs; `H₁(L, P) → H₁(L, ∂L)` | `v₁/v₂`; cokernel in `H₀(∂L, P) = 0`, so onto | holds; the exchange matrix is always `0` | R01 |
| 7.1 examples | `T*M`; `T*ℝ`; symplectization; open disc | zero section fixed, so compact in finite type; no domain boundary crosses it; `−∂_s` would preserve a compact domain; `re^{t/2}` leaves the disc | holds | none |
| 7.2 energy | exact `L_i`, corners `x_j` | `Σ_i (f_i(x_{i+1}) − f_i(x_i)) = Σ_j (f_{j−1} − f_j)(x_j)`; `dim R_{k+1} = k − 2` | holds | none |
| 8.1 consequences | `L(p, q)`, `S¹ × S²` | `H² ≅ H₁ = ℤ/p`, `Hom(ℤ/p, ℤ) = 0`; `b₁ = 1` excluded | holds | none |
| 8.4 gauge change | `h = 2πiη`, `F = −2πiϕ` | `½∫h ∧ F = ½·4π²∫η ∧ ϕ = 2π²([u] ∪ c₁(s))[Y]` | headline holds | none |
| 8.5 freeness | connected `Y`; `S³ ⊔ S³` | `u` constant and `uψ = ψ ≠ 0`: `u = 1`; `(1, e^{iθ})` fixes a one-radius triple, not the product | holds | none |
| 9.1 nondegeneracy | simple `λ ≠ 0`; double `λ`; `λ = 0` | fibre `λ′ − λ ≠ 0` and normal `λ ≠ 0`; kernel contains `Tℂℙ¹`; normal direction in the kernel | matches LM18 Proposition 4.5.2 | none |
| 9.2 regular, obstructed | `λ₁ = 1`, `λ₂ = −1`, `Λ = −tanh 2t` | kernel `cosh(2t)^{1/2}` not in `L²`; cokernel `cosh(2t)^{−1/2}` in `L²`; `dim M = ind Q_γ + 1` | holds | none |
| 9.2 regular, not obstructed | `λ₁ = 2`, `λ₂ = 1` | `exp(−∫Λ)` grows at `−∞`, `exp(∫Λ)` at `+∞`: invertible | surjectivity is right | none |
| 9.2 headline | boundary-stable `𝔞` | `r(t) = r(0)exp(−∫₀ᵗΛ) → ∞` as `t → −∞` unless `r ≡ 0` | holds | none |
| 9.3 matrices | sources and targets of each entry | `∂^u_o∂̄^s_u : C^s → C^o`, `∂̄^s_u∂^o_s : C^o → C^u`, `∂^u_s∂̄^s_u : C^s → C^s` | agree with KMOS07 Definition 4.12; signs with LM18 (54) | none |
| 10.1–10.2 | `e^{−tA}`; `E` trivial | `D(V⁻)×D(V⁺)/S(V⁻)×D(V⁺) ≃ (V⁻)⁺`; `(E⁺ ∧ X, 2 dim E) ≅ (X, dim E)` | holds | none |
| 10.3 sign and level | `l = −1` on `ℝ`; `λ′ < λ` | flow `e^tx`, index `S¹`, desuspended `S⁰`; both `I` and `V^0` gain `V^λ_{λ′}` | holds | none |

### Source sample

| target | passage read | result |
|---|---|---|
| 1.1 | GH18 (1.1)–(1.4) (lines 71–131) | `N_k` is GH18's `M_k`; closed ellipsoids there |
| 2.1 | AAO14 Definition 2.6, Proposition 2.7 (lines 270–311); HK19 Definition 2.1 | as stated, the `\|A\|` included |
| 4.1–4.3 | Hut14 §§3.1–3.2, Exercise 3.2 (lines 1442–1495) | chains modulo boundaries, representatives, `c_τ`: agree |
| 5.4 | EN18 Remarks 3.3–3.4, Example 3.5, Theorems 3.8, 3.10 and errata | agree |
| 6.1 | EHK16 Definition 1.1, §1.2 (lines 55–91) | agree |
| 6.2 | CG24 Definitions 2.1–2.2 and 4.1, §4.4, Remark 4.5; PT20 Definitions 4.7 and 4.10, Lemma 4.11 | surgery agrees; compressing systems do not (R01) |
| 7.1 | GPS20 §2.2, Examples 2.2–2.3 (lines 327–379) | agree |
| 7.2 | FukayaTheory §§2.1–2.2 and WrappedFukayaCategoriesDictionary §6.2 | agree; GPS20 §3.2 not reopened |
| 8.1 | no source cited; supplier sections read | see the next table |
| 8.5 | KMOS07 §4.1 (lines 763–801) | triples with unit `L²` norm, boundary `s = 0`: agree; KMOS07 says Banach manifold |
| 9.2 | KMOS07 §§4.4–4.6 (lines 887–1053); LM18 §4.5 | agree |
| 9.3 | KMOS07 Definition 4.12 and the maps after it (lines 1157–1221); LM18 (52)–(54) | agree |
| 10.3 | Man03 §6 (lines 769–856); Man16 §3.2; KPT26 Definition 5.1 | cutoff, `V^0_λ`, `n(Y, s, g)` and its range agree |

The author flagged no locator as unverified; EH90, FR78, Che02, HZ94 and KM07 are cited by locator only.

### Suppliers and ownership

Sections were read on main, and EmbeddedContactHomologyDictionary at its open head. No roadmap that may not be cited is cited, and no supplier addition is made: the five notions the plan lists as belonging elsewhere are stated in §§4.1, 4.2, 8.1, 10.1 and 10.2, each saying where it belongs.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.3, 1.4 | HeegaardFloer §4.6f | main | yes | nonsqueezing for `n ≥ 1`, form `Σdx_j ∧ dy_j` |
| 1.2 | HeegaardFloer §4.1 | main | yes | symplectic foundations |
| 1.5 | DGFloer §§6.0, 6.1, 6.5 | main | yes | `ι_Xω = dH`; contractible capacity; `c_HZ(D) = 4π` |
| 1.5 | HamiltonianReduction §R1a.4 | main | yes | common compact support |
| 2.1 | ConvexAnalysisAndDuality §3.7 | main | yes | normal cone |
| 2.1, 2.4 | DGFloer §§6.1, 6.4 | main | yes | action; closed characteristics |
| 2.3 | GeneralizedCohomology §5.7 | main | yes | Borel cochains; `ℤ[x]` for a point |
| 2.3, 4.1, 4.3, 8.2 | CharacteristicClasses §§2.2, 2.3, 3.0 | main | yes | primary obstruction, local indices, `c₁` by the determinant line |
| 2.3, 4.1, 4.2, 6.3, 8.1 | AlgebraicTopology §§2.1, 2.6, 6.4, 6.5 | main | yes | relative chains, local coefficients, duality, linking form |
| 4.2 | ContactGeometry §2.1 | main | yes | Reeb field |
| 4.2, 4.3 | EmbeddedContactHomologyDictionary §§1.3, 1.4, 3.1 | open head | yes | orbit sets, weighted links, torsor, `c_τ` |
| 5.1, 6.1, 7.1 | ContactGeometry §§4.1, 4.3, 5.3 | main | yes | `ω = −dλ` there, as Convention 7 says |
| 5.4 | DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5 | main | yes | degree `+1`; `A(V)` over `ℚ` |
| 6.1, 6.2 | CotangentLagrangian §§2.2, 4.7 | main | yes | exact Lagrangians; neighbourhood theorem for compact `Q` |
| 6.2 | HamiltonianReduction §§R1a.1, R1a.4 | main | yes | compact `M`; common compact support |
| 6.3 | SmoothBundlesConnections §B5.2 | main | yes | holonomy |
| 6.3 | SmoothBundlesConnections §B6.6 | main | not used | integral lattices only (C02) |
| 6.3 | ClusterAlgebras §§1.1, 1.2 | main | yes | exchange matrices, seeds |
| 7.1, 7.2 | WrappedFukayaCategoriesDictionary §§1.1, 3.1, 4.1, 6.2 | main | yes | finite type, sectors, stops, Floer data |
| 7.1 | DGFloer §6.2 | main | yes | completion |
| 7.2 | FukayaTheory §§2.1, 2.2; HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; HeegaardFloer §5.2 | main | yes | domains, perturbation one-forms, totally real embeddings, strips |
| 8.2, 8.4 | SpinGeometry §§3.1, 3.2, 3.3, 6.1 | main | yes | Clifford modules, compatible connections, Dirac operator |
| 8.2 | FourManifolds §4.1 | main | yes | Spinᶜ lifts |
| 8.2, 8.3, 8.4, 8.5, 9.2 | SeibergWittenTheory §§1.2, 1.3, 1.4, 4.1, 4.3, 10.1 | main | yes | `c₁ = [iF/2π]`; `A ↦ A − 2u⁻¹du` on the determinant line |
| 8.3 | SmoothBundlesConnections §B4.2 | main | yes | gauge action |
| 9.2, 9.3 | HeegaardFloer §§2.2, 2.4 | main | yes | determinant lines; hyperbolic Fredholm index |
| 9.2, 10.3 | SpinGeometry §6.3 | main | yes | positive scalar curvature kills the kernel |
| 10.2 | GeneralizedCohomology §§2.4, 5.1 | main | yes | stable category; finite cell spectra |

Pinned declarations opened, in the files the README names: `TauCeti.SmoothTwoForm.IsSymplecticMap` (line 96), `TauCeti.IsHZNormalized` (line 119), `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible` (line 196), `TauCeti.SmoothTwoForm.contractibleHZCapacity` (line 222), `TauCeti.contractibleHZCapacity_annulus_eq_top` (line 240), `TauCeti.IsLiouvilleCompletion` (line 246), `TauCeti.IsDGAlgebra` (line 155, degree `+1`, submodules over `R`), `TauCeti.DGAlgAugmentation` (line 58), `Flow.exitTime` (line 135), and Mathlib's `Flow` (line 85), `fourierCoeff` (line 302), `LaurentPolynomial` (line 87), `FreeAlgebra` (line 167). Neither library has a Conley index or a Fadell–Rabinowitz index.

Duplication by object: a search of main and the open roadmaps for compressing disks and Lagrangian surgery found only the algebraic surgery of HermitianKTheoryOfPoincareCategories and compressing discs of three-manifolds, which are other objects.

Overlap check: read EmbeddedContactHomologyDictionary, WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer in the sections cited above; EmbeddedContactHomologyDictionary owns weighted links, relative classes and `c_τ` in three-manifolds (cited, the general form here); WrappedFukayaCategoriesDictionary owns finite-type Liouville manifolds, sectors, branes and Floer complexes; HeegaardFloer owns nonsqueezing; DGFloer owns the `π₁`-sensitive capacity; nothing else shared. For BauerFurutaInvariants, SymplecticGeometry, SkeinLasagnaModules and SurfacesInFourManifolds I rely on the round-5 reading. No open pull request changes this roadmap or drops an id it cites.

Dependency check:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 259 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 198f299e147b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The statements for the downstream-use check come from the definitions the filed text says research papers use.

Downstream use: cluster `A`-coordinates of a filling (CG24), 5 clauses: exact filling → §6.1; compressing system → §6.2, which admits none in positive genus (R01); exchange matrix → §6.3 with ClusterAlgebras §1.1, always zero (R01); dual relative cycles → §6.3; merodromies → §6.3.

Downstream use: relative first Chern number `c_τ(Z)`, 4 clauses: bundle and trivialization → §4.3; weighted links and `Z` → §4.2; count of zeros → §4.1; agreement in dimension three → EmbeddedContactHomologyDictionary §3.1.

Downstream use: monopole Floer complex, 6 clauses: `(Y, s)` → §8.2; blown-up space → §8.5; three types of critical points → §9.1; tame perturbation → LM18 Definitions 4.3.1 and 4.3.3, cited; admissible → §9.2; moduli counts and orientation lines → §§9.2–9.3 with HeegaardFloer §2.2.

Filed text: 25 sections compared; departures: none. The filed text is board issue 41461. The filed disk surgery concerns one disk and is carried; the filed "basis of compressing curves" in the merodromy entry sets no disjointness, so R01 is an error of the added definition of a system. The filed infinite staircase stands in §3.3 as "staircase-shaped", beside CGHMP Definition 1.2. The rows `corrected:` of the earlier repairs stand, and the filed brane and Floer-complex entries are citations of WrappedFukayaCategoriesDictionary.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are settled as uncertified; their statements were not read.
- The Lean form: there is no `Suggested.lean` at this stage.
- Sources of unsampled sections (Lin18, KLMM26, AK22, GR24, CW, MS12, CGHM18) were not reopened; those locators rest on earlier rounds.
- Venues other than Man03 were not opened at the publisher.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in CG24 at Definition 4.1 (and §1, the definition before the main theorem): the source says the compressing disks satisfy the disjointness condition for all indices `i, j`; it should be for `i ≠ j`; affects nothing.
- **Misprint** in KMOS07 at §4.5, before Definition 4.4, p. 19 of the arXiv version: the source says the moduli space from `a` to `b` is the intersection of the stable and unstable manifolds of `a`; it should be the unstable manifold of `a` with the stable manifold of `b`; affects nothing.
- **Misprint** in KMOS07 at Definition 4.6, p. 19 of the arXiv version: the source says stable manifold of `a` and unstable manifold of `b`; it should be unstable of `a` and stable of `b`; affects nothing.
- **Misprint** in EN18 at Example 3.5, p. 12 of the arXiv version: the source says the standard unknot has Thurston–Bennequin number `1`; it should be `−1`, by its own formula in §2.2; affects nothing.
- **Misprint** in EN18 at Remark 3.4, published p. 114: the source says the base-point variable has degree twice the rotation number; it should be minus twice; affects nothing; corrected in print at the errata list of the arXiv version.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c21810d595b5d86ab953b1c1be95f24e5d98962", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~6", "model": "claude-opus-5-6", "supplier_gaps": "add", "worker": "chris-x26"} -->
