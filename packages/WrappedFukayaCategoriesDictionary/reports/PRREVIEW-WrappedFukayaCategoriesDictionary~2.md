# Review of WrappedFukayaCategoriesDictionary (pull request #6552 at ca0ac59)

**Verdict:** needs changes

**Summary.** The repairs of the previous round hold: stable polarizations of a contact manifold are now intrinsic, the embedding inputs of §10.2 are cited at locators I read, the largest critical part is proved in §1.5, and the Scope sentence on `U/O` is true. One sentence blocks: §10.2 says the microsheaf category is independent of the homotopy class of the polarization, where the source, and the roadmap's own Maslov data, say it depends on the polarization only through that class. There is one small correction and no format note; one earlier correction stays deferred to GeneralizedCohomology, and one point is left for the human reviewers.

## R01 (P2) — §10.2 says the microsheaf category does not depend on the homotopy class of `σ`; it depends on `σ` exactly through that class

In the cited facts of §10.2 (README line 1621) the text reads: "The construction is independent of the embedding and of the homotopy class of `σ` (NS20 §9.1, after Remark 9.3)." As written this says that every stable polarization gives the same `μsh_(V;σ)`. A reader building sheaf quantization on it would conclude that Maslov data carry no information, against the rest of the section.

At the locator (NS20 line 1837–1842) the source says that homotopic polarizations give equivalent categories, and that the category depends on the polarization through its image under a map constructed in its §10; it does not say that non-homotopic ones agree. They do not. Take `V = J¹S¹`, `Λ` the zero section, `C` the derived category of `ℤ`. Stable polarizations of the trivial contact plane field differ by maps `V → U/O`, and by the Check of §10.2 (line 1642) `Bμ_ℤ` is an isomorphism on `π₂ B(U/O) = π₁(U/O) = ℤ → π₀ Pic(C) = ℤ`. So a change of polarization of Maslov degree `1` on the circle twists `μsh_Λ` by the monodromy `[1]`. For the fibre polarization the global sections are `Loc(S¹)`, modules over `ℤ[t, t⁻¹]`, where `X = ℚ(t)` has `Hom(X, X[1]) = Ext¹(ℚ(t), ℚ(t)) = 0` (the fraction field is injective). In the twisted category every object has `X ≅ X[1]`, so `Hom(X, X[1]) ≅ End(X) ≠ 0` for `X ≠ 0`. The two categories are not equivalent.

Smallest change: "The construction is independent of the embedding, and depends on `σ` only through its homotopy class (NS20 §9.1, after Remark 9.3)."

## C01 — The supplier contract for ContactGeometry still lists §5.1 for §5.3, which no longer uses it

Exact supplier contracts, From TauCetiRoadmap.ContactGeometry (line 1955), lists "Layer 5 with §§5.1, 5.3, 5.4 and 5.6 (conformal symplectic normal bundles, …)" as used in §5.3. Since §5.3 now defines stable polarizations on `(ξ, dη|_ξ)` and takes the symplectic normal bundle of a contact submanifold from Gei03 §2.4.3, its *Needs:* line cites ContactGeometry §1.2 only, and no section cites §5.1 (isotropic submanifolds). Drop §5.1 and "conformal symplectic normal bundles" from that entry, or say which section uses them.

## Deferred findings

- D01 — stands

## Questions for the author

- §10.2 takes "a Lagrangian subbundle of the symplectic normal bundle `ν_V` (§5.3) corresponding to `σ` under NS20 Lemma 9.1". The lemma compares sections of stable Lagrangian Grassmannian bundles up to homotopy. Is the passage to an actual subbundle of `ν_V` the stable-range argument of §5.4 (`U(m)/O(m) → U/O` is `m`-connected, `N` large against `dim V`)? NS20 §9.1 defines the thickening from a section of `LGr(ν_V)` directly and does not say; a clause naming §5.4 would close it.

## Earlier findings

- R01 — repaired. §5.3 now reads "A **stable polarization** of a co-oriented contact manifold `V` with a positive contact form `η` is a stable polarization of the symplectic vector bundle `(ξ, dη|_ξ)`", with independence of `η` proved by the `√f` rescaling. §10.2 lists the existence and connectivity of contact embeddings (NS20 §9.1) and the neighbourhood theorem for contact submanifolds (Gei03 Theorem 2.32, compact case stated as such) as cited facts. Both locators read.
- R02 — repaired. Scope now says "No roadmap states `B(U/O)` as the infinite loop space of the cofibre of complexification `ko → ku`, nor `Pic(C)`, its deloopings or the Maslov map", and is silent on the space `U/O`. Searched main and the open heads for each object: none found.
- C01 — repaired. §1.5 proves "that a mostly Legendrian `𝔣` has a largest decomposition" by the smooth Legendrian locus; the argument is complete (table below) and matches the remark in GPS24a Definition 1.7.
- C02 — not repaired: deferred (D01)

## Verified sound

| target | instances tried | values computed on each side | result |
|---|---|---|---|
| §1.1 skeleton | `ℂⁿ`; symplectization `ℝ × Y`; HS26 §2.3 | flow `e^(t/2)z`, skeleton `{0}`; `(−5, y)` at `t = 5.5` is `(0.5, y)`; `⋂_(t>0) φ_(−t)(X₀)` equals HS26's `⋂_(t<0) f_t(U)` | holds |
| §1.3 linear at infinity | `I = y` on `ℂ`; constant `c`; GPS20 Def. 2.4, §2.3 | `Z y = ½y`, `X_y = ∂_x`, `[Z, ∂_x] = −½∂_x = (½ − 1)∂_x`; `Zc = 0 ≠ αc` | holds |
| §1.5 largest decomposition | any decomposition; `n = 1`; GPS24a Def. 1.7, Ex. 1.9 | `𝔣 ∩ (Y ∖ 𝔣^subcrit) = 𝔣^crit ⊆ 𝔣^Leg`; complement closed, inside every `𝔣^subcrit`; `n = 1` gives closed discrete sets | holds |
| §2.1 Weinstein | `ℂⁿ`; `T*S¹`; discontinuous metric | `δ = 4/17`; `ι_Z ω = p dθ − ε d(p sin θ)`, indices `0, 1`; `|Z|² = |dφ|² = 2|z|⁴`, `δ = ½` | holds |
| §3.2 inclusions | composition; GPS20 §2.4, Ex. 2.7 | `ι*ι′*λ″ = λ + d(f + f′∘ι)`, support compact by properness | holds |
| §3.3 sectorial | `T*[0, 1]`, `I = p`; `ℂ_(Re≥0)²`; GPS24a Def. 12.2, 12.14, Lemmas 12.1, 12.4 | `dI(C) = −1` at `q = 0`, `+1` at `q = 1`; `{y₁, y₂} = 0`, `dy₁(∂_(y₂)) = 0` | holds |
| §3.4 products | bump `g` on the half-plane; GPS24a Remark 12.13, Lemma 12.12 | `Z(I∘pr₁) − ½ I∘pr₁ = (Z_X g − ½g)(x₀) ≠ 0` along the end of `Y` | holds |
| §4.2 relative skeleton | `(ℂ, {e^(iθ₀)})`; GPS24a after (1.5); GPS20 Remark 2.16 | closed ray `{r e^(iθ₀)}`; source: `𝔠_X ∪ (𝔣 × ℝ)`, non-compact unless the stop is empty | holds |
| §5.1 Maslov coverings | `S²`; `N = 2`; Sei00 §2b (b), (c), Lemmas 2.2–2.3 | `2c₁ = 4`: zero mod `4`, nonzero in `ℤ`; always zero mod `2` | holds |
| §5.2 grading data | Klein bottle zero section; `S¹`; GPS24b §5.3 | `w₁(TL) + w₁(ξ|_L) = 2w₁(TQ) = 0`; torsor `H⁰(S¹; ℤ) ⊕ H¹(S¹; ℤ/2) = ℤ ⊕ ℤ/2` | holds |
| §5.3 contact stable polarization | change `η ↦ fη`; contact elements of the plane | `dη(√f v, √f w) = f dη(v, w)`; `g(θ + π) = −g(θ)` impossible for `g` of one sign | holds |
| §5.4 stable range | `U(m)/O(m) → U/O`; torus `T^(m+1)` | isomorphism on `π_i`, `i < m`, onto at `i = m`; `w_(m+1) = a₁⋯a_(m+1) ≠ 0` | holds |
| §6.4 wrapping | GPS24a Def. 2.11 (iii), Lemma-Def. 2.28; GPS20 Lemma 3.27; AS10 (3.39) | `c(L_t) ∈ HF⁰(L₁, L₀)`; maps `HF(L₀, K) → HF(L₁, K)`; `𝔣 ⊆ 𝔣′` gives `HW_(𝔣′) → HW_𝔣` | holds |
| §8.2 Fukaya–Seidel | `z³ − 3z`; GPS24a Def. 8.19, Prop. 8.20, Cors. 1.17, 1.27; Sei01 (5b), (6a) | `f(±1) = ∓2`; fibre `{0, ±√3}`; cycles `{0, √3}`, `{−√3, 0}` share one point | holds |
| §9.1 supports | `k_ℝ`, `k_((0,∞))` at `0`; Gui23 §1.1, (1.1.5) | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]` | holds |
| §9.2 microsupport | `k_([0,∞))`, `k_((0,∞))`; Gui23 Def. 1.2.1, Ex. 1.2.3 (iii) | `φ = x`: `k`; `φ = −x`: `0`, so `ξ ≥ 0`; open half-line, `φ = −x`: `k[−1]`, so `ξ ≤ 0` | holds |
| §9.4 inertia form | `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))`; equal entries | `q = ab − bc − ca`, eigenvalues `1, −½, −½`, `τ = −1`; Leray `−c²/2`; all equal: `q = 0` | holds |
| §9.5 microstalk shift | `k_([0,∞))` at `(0, ξ)`; `k_N`, codimension `c` | `½(0 + 1 − 1) = 0`; `τ = c − n`, `d_p = c`, shift `0` | holds |
| §10.2 dependence on `σ` | `J¹S¹`, zero section, `C = D(ℤ)` | untwisted: `Ext¹(ℚ(t), ℚ(t)) = 0`; twisted by `[1]`: `Hom(X, X[1]) ≅ End X ≠ 0` | fails as written (R01) |
| §10.4 perverse microsheaves | `k₀` on `ℂ`; line in `ℂ²`; CKNS Defs. 1.4, 6.12, Thms. 6.11, 6.13 | `d_p = 2`, `ω⁻¹ = k[1]`, `[−1]` gives `k`; `k[2][−2] = k` | holds |
| `IsWeinstein.skeleton_eq` | `E = 0`; empty `M`; pointwise metric | `dφ(Z) ≥ δ|Z|² > 0` off zeros for any inner products; `ω`-limit set a single zero; `Z` unique since the completion hypothesis includes nondegeneracy | holds |
| `IsWeinstein.exists_isotropic_immersion` | `n = 0`; continuous metric | `yᵀHAy ≥ δ(|Ay|² + |Hy|²) > 0`, so `HA + AᵀH ≻ 0`; `σ(v, w) = e^(−t)σ(dψ_t v, dψ_t w) → 0` | holds |
| `IsWeinstein.isClosed_subcritical` | `n = 0`; any metric | eigenvalues of `A` pair as `½ ± μ`, `dim V₊ ≥ n`, index `≤ n`; exit-point limit on a closed cocore contains no second zero | holds |
| `inertiaIndex_eq_signature_lerayForm` | `λ₂ = λ₁`; transverse triple | substitution gives `σ(x₃, x₁) + σ(a, c)`; `σ(a, c) = 2·½σ(y, Ty)`, `T = −proj`; `λ₂ = λ₁`: both `0` | holds |
| `inertiaIndex_modEq` | all equal; `λ₁ = λ₂ ⋔ λ₃`, `n = 1` | radical `≅ ⊕ λ_i ∩ λ_j`, rank `3n − Σ`; `0 ≡ 4n`; `0 ≡ 1 + 1` | holds |
| DGAInfinity §2.5 (added) | DG functor out of `A ⊗ B` | `(id ⊗ g)(f ⊗ id) = (−1)^(|f||g|)(f ⊗ id)(id ⊗ g)`; components of degree `1 − k − l` | holds |
| EnhancedDerivedSheaves E2.10 (added) | discrete `{a, b}`; HTT A.3.7.6, 5.5.3.6 | `F^sh({a, b}) = A × B`; stalk at `a` is `A`; printed pp. 911, 467 | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes | yes | headings: Hamiltonian fields, Liouville domains, cotangent bundles |
| §5.3 | ContactGeometry §1.2 | yes | yes | coorientation as an orientation of the contact line; local contact forms |
| §1.3 | ContactGeometry §2.2 | yes | yes | flows of contact vector fields, used for the contact Hamiltonian of a function linear at infinity |
| §§1.2, 1.4, 2.2, 2.3, 4.1, 6.6, 8.1 | ContactGeometry Layer 2, §§3.2, 4.1, 4.3, 5.3, 5.4, 5.6, 6.4 | yes | yes | each heading names the object cited |
| §§10.2, 10.3 | ContactGeometry Layers 4–5, §1.2 | yes | yes | contact embeddings and contact-submanifold neighbourhoods are now cited to NS20 and Gei03, not to this supplier |
| §§1.5, 5.1, 6.1, 8.1, 9.5 | CotangentLagrangian §§1.2, 2.2, 2.3 | yes | yes | |
| §6.2 | HeegaardFloer §§4.1, 5.1, 5.2 | yes | yes | almost complex structures; the cylindrical Liouville setting with no-escape confinement; the strip complex of two transverse compact exact Lagrangians |
| §§2.1, 6.1, 6.3 | HeegaardFloer §§1.0a, 5.1, 5.2 | yes | yes | §1.0a: stable and unstable manifolds at hyperbolic zeros of `C^k` fields |
| §§5.2, 6.2, 6.3, 6.5, 8.2 | FukayaTheory Conventions, FK1.1, FK2.1, FK2.1a, Layer 9 | yes | yes | `ι_(X_H)ω = −dH` there, as Conventions item 2 says |
| §6.2 | HamiltonianFloerOperations §2.2 | yes | yes | |
| §§6.5, 6.7, 6.8, 8.2 | DGAInfinity §§2.3, 2.4, 5.2, 5.5, 7.3 | yes | yes | |
| §7.1 | DGAInfinity §2.5 (added) | yes | yes | at the end of Layer 2, after §2.4 |
| §2.1 | MorseTheory §§1.2, 3.2 | yes | yes | |
| §§2.1, 2.2 | CerfTheory §§3.1, 3.2 | yes | yes | |
| §§2.2, 3.5 | GeometricTopology §1.3 | yes | yes | |
| §§5.1, 5.2, 5.4 | CharacteristicClasses §3.2; AlgebraicTopology §8.8c | yes | yes | |
| §5.4 | CalibratedGeometry §5.2 | yes | yes | states the unoriented quotient `U(n)/O(n)` and its comparison |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | stable real and complex Grassmannians and classification |
| §§5.4, 10.1, 10.2 | GeneralizedCohomology §§2.4, 2.8, 2.11, 4.0, 4.5, 5.4 | yes | yes | stable quotient `C/D` in §2.11; first-column fibration in §4.0; no `c : ko → ku` (D01) |
| §9.1 | TopologicalSheafCohomology §0.1; Hyperfunctions §0.1 | yes | yes | |
| Conventions, §§9.1, 10.1, 10.2 | EnhancedDerivedSheaves E0.5, E0.8, E1.3, E1.4, Layer E2 | yes | yes | |
| §10.1 | EnhancedDerivedSheaves E2.10 (added) | yes | yes | at the end of Layer E2, after E2.9 |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | |
| Scope | Hyperfunctions Layer 3a; SchemeAndStackFoundations §1.18; LogicAndDefinabilityInNumberTheory §6.3; RealAnalyticGeometry | yes | yes | non-ownership statements |

- Source locators read at the text this round: 76, in GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, HS26, Eli18, Sei00, Sei01, AS10, HTT and Gei03; the fifteen sampled sections and the three passages the repair added.
- Library declarations opened at the pin: `TauCeti.IsLiouvilleCompletion` and `TauCeti.IsLiouvilleDomain` (nondegeneracy is a field, so the Liouville field in `IsWeinstein` is unique and complete), `TauCeti.flowOf`, `sigPos`, `sigNeg`, `QuadraticForm.sigPos_add_sigNeg_add_radical`, `TauCeti.SymplecticForm.IsLagrangian`, `LinearMap.BilinForm.lerayForm`, `LinearMap.BilinForm.lerayForm_mk_eq_lerayGraphForm`.
- Cross-roadmap citations resolved on main: 62 sections of 21 roadmaps, plus the two added sections in this pull request.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else. Elaborated types compared with the README statements: they agree; `IsWeinstein` does not mention finite dimension and does not need it, and the three theorems carry it.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `simp` with the definitions unfolded): none of the five theorems closes.
- Dependency check: `depcheck: 34 roadmaps, 132 edges, 0 problem(s)`. Automatic checks: all passed. Changes outside the folder: the two supplier additions only.
- Pull-request text read against the head: no sentence contradicted; it adds a roadmap and names both supplier additions.

Downstream use: GPS24b Theorem 1.1 (`Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`), 8 clauses: `T*M`, `S*M` → §§1.1–1.2, DGFloer §6.3; `W(T*M, Λ)` → §6.5, §6.8 for open `M`; gradings → §5.2; `Perf` → DGAInfinity §5.5; `Sh_Λ(M)` → §9.3; compact objects → EnhancedDerivedSheaves E0.8; isotropic `Λ` → §1.5; subanalytic `Λ` → none, declared outside the roadmap in Scope. Not statable at the pins (no sheaf or sector carriers), as the module docstring says.

Downstream use: GPS24a Theorem 1.20 (stop removal), 7 clauses: sector → §3.1; stops `𝔣 ⊆ 𝔤 ⊆ (∂∞X)°` → §4.1; mostly Legendrian → §1.5; canonical `(𝔤 ∖ 𝔣)^crit` → §1.5 (largest decomposition); linking disks → §6.6; pushforward → §6.7; quotient and quasi-equivalence → DGAInfinity §7.3.

Overlap check: read ContactGeometry, CotangentLagrangian, DGFloer, FukayaTheory, EmbeddedContactHomologyDictionary, GaugeQuiltFieldTheory; nothing shared. FukayaTheory leaves wrapped categories outside its scope; EmbeddedContactHomologyDictionary leaves open books to a later roadmap; KTheoryLowDegrees §14.1's graded Picard groupoid of a scheme is a different object from `Pic(C)`.

Source independence: 12 passages compared with 7 sources (GPS20, GPS24a, GPS24b, Gui23, NS20, CKNS, Sei00) and an eight-word scan against 16 texts, none shared beyond formulas, titles and definitions of a dozen words; largest share GPS24a, 84 of 340 locators; contents compared with GPS24a: independent (its sections run results, wrapping, deformations, linking disks, stop removal, products, Künneth, descent, sectorial hypersurfaces; the ten layers do not follow them).

Research link: the vocabulary of Ganatra–Pardon–Shende (2020, 2024) on sectorial descent, stop removal and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, Nadler–Shende (2020) on sheaf quantization, Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; README Downstream consumers and the sources read.

## Not verifiable

- KS90 (Definition 5.1.2, §A.3, Theorem A.3.2, Proposition 7.5.3, Theorem 6.1.2): no certified copy; each stands beside a Gui23 or GPS24b restatement, and the parity formula of §A.3 is proved in §9.4.
- GS26 §§1, 8.3, Syl19 Definitions 2.3, 2.5, Lyu15 and GiP17: outside this round's sample, not reread.

## Source issues

- **Error** in HS26 at §2.3, printed p. 10: the source says the boundary of a Weinstein manifold is connected; it should be restricted to dimension at least 4, since `T*S¹` has two boundary circles; affects nothing.
- **Misprint** in Sei00 at Example 2.7, printed p. 7: the source says the two-fold covering consists of orientations of `Λ ⊗ ξ_x`, which for even `n` ignores `ξ`; it should be orientations of `det Λ ⊗ ξ_x`; affects a stated result.
- **Misprint** in Eli18 at §1, condition (L1): the source says the Lyapunov inequality is strict at every point; it should be non-strict, since both sides vanish at the zeros of the Liouville field; affects nothing.

## For the human reviewers

- HomotopySpheres §4B.1 also constructs the space `U/O`, in its Bott chain; §5.4 here builds it again as a colimit and Scope is now silent on it. Whether one of the two should cite the other is a project decision.
