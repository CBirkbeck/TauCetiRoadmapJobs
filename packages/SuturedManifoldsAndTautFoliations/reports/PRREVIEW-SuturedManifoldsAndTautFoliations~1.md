# Review of SuturedManifoldsAndTautFoliations (pull request #7152 at b8b2a40)
**Verdict:** needs changes

**Summary.** Changes are needed. The Yazdi headline gets the hyperbolicity of its manifolds from two roadmaps that exist nowhere; GeometricTopology §8.6 on main already states what is needed. Two statements are false as written: one clause of §2.4 (product-disc decompositions do change χ₋ of R(γ)), and §4.2's Reeb stability once it is extended to boundary tangent to the foliation, where the roadmap's own product foliation of D² × [0, 1] refutes it. Four more statements lack a hypothesis or a provider: closed rational homology spheres in §3.1 and §5.2, tautness of the cutting surface in §2.3, wild solid-torus neighbourhoods in §7.5's proof of the pinned zero-surgery theorem, and a §5.3 Check that calls a redundant hypothesis necessary. There are also twelve small corrections and three format notes. Nothing about scope is left to a human; one observation about how GeometricTopology assigns ownership is listed for the maintainers.

## R01 (P1) — The hyperbolicity of Yazdi's manifolds rests on two roadmaps that exist nowhere

The pinned `TauCeti.YazdiEulerClassOneTheorem` requires `IsHyperbolic M`. As written, no existing roadmap, layer or pinned declaration supplies that step, so the headline cannot be proved from what the roadmap cites. The third bullet of §9.6 (lines 861–869), its *Needs:* line (lines 895–899), the Dependencies (lines 903–905) and the contracts under "From planned roadmaps of this family" (lines 1032–1041) take Thurston's hyperbolization, and the passage to `TauCeti.IsHyperbolic`, from HyperbolizationOfHakenManifolds and GeometrizationAndItsConsequences. Neither roadmap is on main, among the open roadmap pull requests, or on the board. GeometricTopology §8.6 on main states geometrization as the pinned `TauCeti.GeometrizationConjecture`: a closed orientable irreducible `M` has a geometric torus decomposition whose pieces are Seifert fibred or `TauCeti.IsFiniteVolumeHyperbolic`. The same section compares hyperbolic geometric structures with `TauCeti.IsHyperbolic`. GeometricTopologyPartII Layer 9.1 obtains the hyperbolicity of its atoroidal pieces from that statement in this way.

Smallest change: cite GeometricTopology §8.6 (with §7.3) for this step. The argument is that `M` is atoroidal (Yazdi, Lemma 5.2), so its decomposition is empty; `b₁(M) = 2` rules out a Seifert fibration (SeifertFiberedSpaces §3.2); so `M` is hyperbolic. Then remove the two planned roadmaps from the *Needs:* line, the Dependencies and the supplier contracts. If Thurston's own route is still wanted, Scope and ownership would say that it lies outside this roadmap.

## R02 (P1) — The claim in §2.4 that a product-disc decomposition "does not change `χ₋` of `R(γ)`" is false

This clause is a stated target (lines 258–261), and it fails for the simplest product. Take `F` a pair of pants, `(F × [0, 1], ∂F × [0, 1])`, and `α` an essential arc joining two components of `∂F`. Then `D = α × [0, 1]` meets `s(γ)` in two points, so it is a product disc. Decomposing along `D` gives `(A × [0, 1], ∂A × [0, 1])` with `A` an annulus, and `χ₋(R(γ))` drops from `2` to `0`. In general each of `R₊`, `R₋` is cut along one arc of `∂D`, so `χ(R(γ))` rises by two. Juhász (§9, proof of Theorem 9.7) cites Gabai's Lemma 3.12 only for tautness in both directions.

Smallest change: delete the clause, or replace it with what holds: `R±(γ')` is `R±(γ)` cut along the arc `∂D ∩ R±(γ)`.

## R03 (P2) — §3.1 and §5.2 drop the hypothesis that excludes closed rational homology spheres

With empty sutures, `(S³, ∅)` is a taut sutured manifold: `S³` is irreducible and `R(γ) = ∅`. Yet §5.2 (lines 437–438) concludes that "every taut sutured manifold" carries a finite-depth taut foliation, and `S³` carries no taut foliation at all (GeometricTopology §10.2, Check "S³"). The existence form of §3.1 (lines 297–302) asks every `S_i` to meet `∂M_{i−1}`, which is impossible when `M` is closed. §2.1's clause that a simply connected taut sutured manifold is a taut sutured ball (lines 212–213) also fails for `(S³, ∅)`.

Juhász's restatement of Gabai I, Theorem 4.2 (Theorem 8.2), which §3.1 cites, assumes that `M` is not a rational homology sphere containing no essential tori. It also asks `S_i` to meet `∂M_{i−1}` only when `∂M_{i−1} ≠ ∅`. For §5.2 the hypothesis is needed in a stronger form. In a taut transversely oriented foliation of a closed `M`, a closed transversal through a compact leaf `L` crosses it only positively, so `[L] ≠ 0` and `b₁(M) ≥ 1`.

Smallest change: add Juhász's hypothesis, and the clause "when `∂M_{i−1} ≠ ∅`", to §3.1. In §5.2, write "every taut sutured manifold with `∂M ≠ ∅` or `H₂(M) ≠ 0`". In §2.1, require `∂M ≠ ∅`.

## R04 (P2) — The second direction of §2.3 omits that the decomposing surface is taut

As stated (lines 248–250), the second direction assumes only that `S` is conditioned, has no sphere components and no disc components with boundary in `R(γ)`, and minimizes `x_s`. It is false under those hypotheses. Take the taut sutured ball `(D² × [0, 1], ∂D² × [0, 1])` and let `S` be the boundary torus of a small solid torus `V` in its interior. `S` is closed, so it is conditioned. It has no sphere or disc components. Its class is `0` and `χ_s₋(S) = 0 = x_s(0)`, so it minimizes `x_s`. Decomposing along `S` leaves `V` with `R(γ') = ∂V`, which compresses in `V`, so `(M', γ')` is not taut. §1.4's tautness, which is Agol's Definition 3.3, excludes this surface: it requires incompressibility and no null-homologous union of components.

Smallest change: add "and `S` is incompressible with no null-homologous union of components" to the second direction, and check the exact hypothesis against Gabai I, §3, which I could not read.

## R05 (P1) — §4.2 extends Reeb stability to boundary tangent to the foliation, where the roadmap's own example refutes it

§4.2 (lines 364–366) states Reeb stability for "compact manifolds, closed or with boundary transverse or tangent to the foliation": a sphere or disc leaf forces `S² × S¹` or `D² × S¹`. The Check of §4.1 (lines 357–358) gives a taut foliation of `F × [0, 1]` by the surfaces `F × {t}`. With `F` a disc, this is the foliation of the taut sutured ball that Gabai's construction starts from (§5.1), its leaves are discs, and the manifold is not `D² × S¹`. Yazdi's Theorem 2.5, which §4.2 cites, assumes that the foliation is transverse to `∂M`.

Smallest change: state Reeb stability for foliations transverse to `∂M`, as Yazdi's Theorem 2.5 does. Keep the tangent case only for the other items of §4.2 that hold there.

## R06 (P2) — §7.5 proves the pinned zero-surgery theorem through a comparison GeometricTopology §5.2 does not make

`TauCeti.GabaiZeroSurgeryGenusTheorem` quantifies over every `Φ` with `IsSolidTorusNeighborhood K Φ`. That structure asks for an embedding, an open image of the open solid torus and the core `K`, and nothing about local flatness. §7.5 (lines 614–616) says that every `Y` carrying a `DehnFilling` structure is "identified with the smooth zero-surgery up to homeomorphism by GeometricTopology §5.2". GeometricTopology §5.2 makes that identification only for "the neighbourhood chosen inside a tube of Layer 1.5". GeometricTopology's `property_R` adds `hΦ : IsLocallyFlat …` because, in its docstring's words, a topological neighbourhood "may have a wild boundary torus, whose exterior is not a manifold". So the pinned statement's case of a wild boundary torus has no provider.

Smallest change: state the comparison as a target in §7.5. One route: take a smooth tubular neighbourhood `N` of `K` inside `Φ(int V)`. The torus `Φ⁻¹(∂N)` is locally flat in `int V`, so `Φ(V) ∖ int N` is a collar `T² × [0, 1]` of the boundary torus (GeometricTopology §2.3, the annulus theorem). The filling along the preferred longitude is then homeomorphic to the smooth zero-surgery. Alternatively, cite a section that states this comparison.

## R07 (P2) — §5.3's first Check calls necessary a hypothesis that the other hypotheses already imply

In §5.3 every component has negative Euler characteristic. Suppose a nonempty union `U` of components were null-homologous. Then `U` is not the whole surface, because the class is nonzero, and the remaining components represent the same class with `χ₋` smaller by `χ₋(U) > 0`. That contradicts norm-minimality. So the Check's closing phrase, "which is why the hypothesis is needed" (lines 457–460), is false. Its example, two opposite fibres of `Σ₂ × S¹`, already violates `c ≠ 0` and norm-minimality, since it has `χ₋ = 4 > 0 = x(0)`. Correspondingly, `hsub` in `exists_taut_foliation_of_norm_minimizing` (Suggested.lean, lines 148–150) follows from `hR`, `hneg` and `hc`.

Smallest change: say in §5.3 that the clause is implied there; it matters in §5.2, where torus components are allowed. Either drop `hsub`, or keep it with a docstring sentence saying that it is redundant.

## C01 — The Check "Parallel copies of opposite sign" in §1.4 needs fibres of negative Euler characteristic

For a torus fibre (`T³`), the two copies have `χ₋ = 0 = x(0)`, so norm-minimality does not exclude them; only the null-homologous clause does (lines 184–186). Add "of negative Euler characteristic".

## C02 — The irreducibility Check of §5.3 uses a manifold where no surface meets the other hypotheses

On `S² × S¹ # S² × S¹` every class has norm `0` (lines 461–462), so no representative has components of negative Euler characteristic and realizes the norm. `(Σ₂ × S¹) # (S² × S¹)` with the class of `Σ₂` would show what the Check intends: there the other hypotheses hold, and Novikov–Rosenberg (§4.2) forbids a taut foliation.

## C03 — In §9.6 the integral class `b` exists because of the dual loops, not because `[F]` and `[S]` are independent

Independence gives a rational class only (lines 874–876). The vertical loop meets `S` once and misses `F`, so `(1 − g)` times its Poincaré dual is the integral class `b` with the stated values.

## C04 — In §9.6, Yazdi's Lemma 5.5 belongs to the main-theorem step, not to the uniqueness of `S`

Yazdi's Lemma 5.4 uses Theorem 5.3 and Lemmas 2.21–2.22. Lemma 5.5, the general position of the annuli `A'_i`, is used in §7, Step 2, to make the foliation of `N'` taut. The README cites Lemma 5.5 in the fourth bullet (lines 870–871), and the last bullet (lines 877–882) asserts that this foliation is taut without the step. Move the citation to the last bullet.

## C05 — In §9.6, `F` names both the genus-two surface and the foliation

`F` is the genus-two surface at line 848 and a foliation in "if `a = e(F)`", while `0 = ⟨a, [F]⟩ = Ind(F|N', D')` (line 882) uses both meanings in one formula. Rename the foliation, for example `𝓕` as Yazdi does.

## C06 — The relative form of Thurston's inequality in §6.3 uses a relative Euler class the README does not define for boundary leaves

The class `e(TF) ∈ H²(M, ∂M)` needs a section over `∂M`. None exists along a boundary leaf of negative Euler characteristic (Yazdi, §3 opening and Remark 3.6), and §6.1 defines the relative class only for toral boundary (lines 507–510). State it relative to the transverse boundary, as Yazdi §3.2 does, or restrict it to toral boundary.

## C07 — §9.4 uses Perron–Frobenius without citing the pinned Tau Ceti theorem

Its *Needs:* line (line 800) cites only Mathlib `Matrix`. Tau Ceti has `Matrix.IsPrimitive` and `Matrix.IsIrreducible.exists_mulVec_eq_smul` (`LinearAlgebra/Matrix/PerronFrobenius/`). Cite them there and in the supplier contracts.

## C08 — SeifertFiberedSpaces is cited without a section

§9.6 (lines 862–864, 897) and the supplier contracts (lines 1039–1041) cite SeifertFiberedSpaces by a description only. At its open head, the statement used is in §3.2 (vertical incompressible tori exist exactly outside the bases `S²` with at most three cone points and `P²` with at most one). Cite §3.2.

## C09 — Two roadmaps named as consumer and owner do not exist

VirtualFibering (lines 53–54, 909, 964) and RightAngledArtinGroupsAndSpecialCubeComplexes (line 965) are not on main, not among the open roadmap pull requests and not on the board; the open roadmap is called RightAngledArtinGroups. Say that VirtualFibering is a planned consumer, and name the roadmap that exists for the RFRS property, or say that it is planned.

## C10 — TrainTracks is not prior art for Penner's construction

At its open head, TrainTracks treats train-track maps of graphs for free-group automorphisms and does not mention Penner (lines 972–973). Remove the sentence or describe that roadmap correctly.

## C11 — The module docstring of `Suggested.lean` does not say which Summary headlines are left unstated, or why

It names the carriers that only the README specifies. It does not name these headlines: Gabai's realization of dual-ball vertices, the cover formula, `x = ‖·‖₁ / 2`, the irreducibility of `S³₀(K)`, and the fibredness criterion. For the last two I wrote a scratch statement against `TauCeti.DehnFilling` along `h.preferredFramedBoundaryTorus … .longitude`, `TauCeti.IsSphereBoundsBall` and `TauCeti.FibersOverCircle`. It exceeds the default heartbeat limit at `whnf`, so they may well not be statable here. Name each unstated headline and its obstacle.

## C12 — The pull request's description lists suppliers and consumers incompletely

"VirtualFibering consumes its sutured decompositions…" describes a roadmap that does not exist (C09). The sentence listing what the roadmap consumes omits SeifertFiberedSpaces, AlgebraicTopology and CharacteristicClasses, all of which the README cites. Suggested wording: "…and SeifertFiberedSpaces §3.2, AlgebraicTopology §§6.3–6.4 and CharacteristicClasses §§2.1–2.3. A planned VirtualFibering roadmap would consume…".

## N01 — Pull-request numbers appear in the roadmap text

They appear in the README (lines 51, 961–962, 972, and the heading at line 1013) and in the `Suggested.lean` docstrings (lines 23 and 115–116). Name the roadmaps only.

## N02 — Four declarations of `Suggested.lean` are not named in the README

`EmbeddedRepresentative`, `SingularRepresentative`, their `chiMinus`, and `thurstonNorm` do not appear in the README. §5.3 or §7.1 could name them.

## N03 — The unknot Check of §7.5 names a Lean declaration

It names `TauCeti.GabaiZeroSurgeryGenusTheorem.minimalGenus_circle_prod_sphere` (line 634); Checks are written in prose.

## Questions for the author

- §5.2 and the Summary give one foliation that is both of finite depth and smooth away from toral components. As I recall, Gabai I, Theorem 5.5 gives two foliations: one of finite depth, and one `C^∞` away from tori. Which does the theorem assert? I could not read Gabai I legally.
- §1.2 isotopes incompressible `S`, `T` so that no arc of `S ∩ T` cobounds a disc with `∂S` or `∂T`. The outermost-arc argument needs ∂-incompressibility, and §1.4's taut annuli are ∂-compressible. How are such arcs removed? I found no counterexample.
- Which standing hypotheses on `M` do Tollefson–Wang's Theorems 3.3 and 3.7 use (irreducible? ∂-irreducible?), given that §§8.1–8.3 state none? The paper is paywalled, and Agol §4 does not repeat them.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.3 relative norm (sample) | `F × I`, `F` pants; trefoil exterior | `K = ∂F × I`: `x_K([F]) = 1`; `K = ∂M`: `x ≡ 0` (vertical discs, annuli); trefoil `x = 2·1 − 1 = 1` | Checks true; Agol Def. 3.2 matches | none |
| 2.2 sutured norm (sample) | Yazdi's `N`, Ex. 2.16 | six arcs, `χ_s(D) = 1 − 3 = −2`, balls `[−1/2, 1/2]`, `[−2, 2]`; Ex. 2.16 `χ_s = −1`; `k` even, so `χ_s ∈ ℤ` | matches Defs. 2.11–2.14, §1.1 | none |
| 2.4 product discs (sample) | pants `× I`, `α × I`; `D² × I`, disc meeting suture 4× | `χ₋(R(γ))`: 2 → 0; orientations give two 1-suture balls / two 2-suture balls | tautness and Check true; `χ₋` clause false | R02 |
| 2.3 second direction | taut ball, torus `∂V` | `χ_s₋ = 0 = x_s(0)`; piece `V` has compressible `R(γ')` | false without tautness of `S` | R04 |
| 2.5 fibres (sample) | three fibres, one reversed | class `[F]`, `χ₋ = 3x([F])`; Kitayama Ex. 2.4 is for connected surfaces | consistent | none |
| 3.1 hierarchies (sample) | `(S³, ∅)` | taut; `H₂ = 0`; `∂M₀ = ∅`; Juhász Thm. 8.2 excludes it | hypothesis missing | R03 |
| 3.2 alternating (sample) | trefoil, figure-eight | `Δ = t² − t + 1`, `t² − 3t + 1`, span 2, genus 1; two Hopf bands give trefoil / figure-eight | true | none |
| 4.1 sutured foliations (sample) | `F × I` product | arc `{p} × I` meets every leaf; Yazdi Def. 2.9 (1)–(3), Rem. 2.10 | matches | none |
| 4.2 Reeb stability | `D² × I` product foliation | disc leaves, `M ≠ D² × S¹`; Yazdi Thm. 2.5 needs `F` transverse to `∂M` | false with tangent boundary | R05 |
| 6.2 general position (sample) | Yazdi §3.4 | taut, incompressible, ∂-incompressible; boundary cases i)–iii) | matches | none |
| 6.3/6.4 Thurston, realization (headline) | `Σ_g × S¹`; `b₁ = 1` | `⟨e, [Σ_g]⟩ = 2 − 2g`, vertex of `[−(2g−2), 2g−2]`; `b₁ = 1`: endpoints ±v | consistent with Gabai–Yazdi Thm. 1.4 | C06 |
| 5.2/5.3 Gabai's theorem (headline) | `Σ₂ × S¹`, `[Σ₂]`; `(Σ₂×S¹)#(S²×S¹)`; `S²×S¹#S²×S¹` | hypotheses hold / all but irreducible, no taut foliation / `x ≡ 0`, hypotheses unmeetable | statement sound; `hsub` implied | R07, C02, Q1 |
| 7.1 singular, Gromov (sample, headline) | `Σ_g`; `N`-triangle cycle | `‖[Σ_g]‖₁ = 4g − 4 = 2χ₋`; glued surface `χ₋ ≤ N/2`; Kitayama Thm. 2.22 | consistent | none |
| 7.2 covers (headline) | Yazdi Thm. 2.19, Prop. 2.20 | `x(p^! z) = d·x(z)` for compact oriented `M`; dual norm preserved | consistent | none |
| 7.3 Dehn's lemma (sample) | Kitayama Cors. 2.23–2.24 | hypotheses: connected `∂S`, `f|∂S` embedding, `f⁻¹f(∂S) = ∂S` | match | none |
| 7.4 Dehn filling (sample) | knot exterior; Whitehead link | one cusp: `S` closed, `[S] = 0` in `H₂(X, ∂X)`, vacuous; two cusps: applies | not verifiable at source | none |
| 7.5 zero-surgery (headline) | unknot; trefoil; wild `Φ` | `S¹ × S²`, genus 0; torus bundle, `x = 0`, genus 1 via `π₂ = 0`; GT §5.2 covers tubes only | step missing | R06 |
| 8.2 lw-taut (sample) | Agol §4 | `nF` lw-taut; `C_F` lw-taut [TW 3.3]; `C_f` from `F₁+⋯+F_n` [TW 3.7]; preimage lw-taut [Tollefson 3.2] | as cited by Agol | Q3 |
| 8.3 branched surfaces (sample) | Agol §4, proof of Thm. 5.1 | `B_F` from `B^F` by splitting; Reebless incompressible oriented; isotopy when irreducible; `π₁`-injective guts [27] | as cited by Agol | none |
| 8.4 guts (headline) | fibred class | guts empty, product, `c = 0`; Agol Lemma 4.1 hypotheses match | consistent | none |
| 9.1 fully marked (sample) | Gabai–Yazdi §1 | definitions match; `x ≤ χ₋ = |χ| = |⟨e, S⟩| ≤ x` | true | none |
| 9.4 Penner (sample) | growth argument | `λ^r i(μ,c) = i(μ,c)`, `λ > 1` ⇒ `i = 0` ⇒ `c` in a disc | route sound | C07 |
| 9.5 monodromy | Yazdi's `W` | `det W = 1`, `det(W − I) = −4 = −(g+1)`, `det(W + I) = 204`; `W` not symplectic for standard `J` on `(r₁,s₁,…)` (basis not symplectic) | stated values true | none |
| 9.6 Yazdi (headline) | `g = 3, 6, 7` | `x(u[S]+v[F]) = (2g−2)|u| + 2|v|`; dual square `(±2, ±(2g−2))`; `a = (0, 2−2g)` edge midpoint; invariant `2g−2 = 4, 10, 12` | consistent; hyperbolicity unowned | R01, C03–C05 |
| 1.4 Check | `T³` torus fibre | two opposite copies: `χ₋ = 0 = x(0)` | qualifier missing | C01 |

- Source locators checked against the text: Yazdi 35 (Defs. 2.8–2.14, 3.2, 3.9–3.10, 6.1, 6.3; Thms. 1.2, 2.2–2.6, 2.18–2.19, 3.1; Lemmas 2.3, 4.1, 5.1–5.5; Props. 2.20, 3.12, 6.7; Cor. 6.8; Exs. 2.16, 3.13–3.14; Rems. 4.2, 6.9; §§1.1, 3.4, 4, 7); Gabai–Yazdi 6; Agol 11; Kitayama 10; Juhász 3; Li 1.
- Library declarations opened at the pin: `TauCeti.GabaiZeroSurgeryGenusTheorem` (`LowDimTopology/DehnSurgery/ZeroSurgeryGenus.lean`); `EulerClassBounded`, `EulerClassNormOne`, `ThurstonEulerClassInequality`, `EulerClassOneConjecture`, `YazdiEulerClassOneTheorem` (`Geometry/Manifold/Foliation/EulerClass.lean`); `IsSolidTorusNeighborhood` (`LowDimTopology/SolidTorusNeighborhood/Basic.lean`); `IsSphereBoundsBall` (`Geometry/Manifold/Irreducible.lean`); `FibersOverCircle` (`Topology/MappingTorus/Basic.lean`); `secondHomology`, `minimalGenus` (`AlgebraicTopology/Singular/MinimalGenus.lean`); `seifertGenus` (`KnotTheory/SeifertSurface/Basic.lean`); `SSet.homologyL1Seminorm` (`AlgebraicTopology/SimplicialSet/Homology/L1Norm.lean`); `Matrix.IsPrimitive` (`LinearAlgebra/Matrix/PerronFrobenius/Primitive.lean`).
- Cross-roadmap citations resolved: GeometricTopology on main, §§1.1, 1.5, 1.7.2, 4.3, 4.3.2, 5.1–5.3, 5.4.1, 7.2, 7.3, 8.1–8.4, 8.6, 9.3, 10.1–10.3, 11.2, all present. GeometricTopologyPartII at its open head, §§11.1–11.3, present and stating what is used. AlgebraicTopology §§6.3–6.4 and CharacteristicClasses §§2.1–2.3, present. SeifertFiberedSpaces at its open head, §3.2. HyperbolizationOfHakenManifolds, GeometrizationAndItsConsequences, VirtualFibering and RightAngledArtinGroupsAndSpecialCubeComplexes: found nowhere.
- Automatic checks: all passed; one note about form concerns `import Mathlib`. Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings only. `#check @name` on all nine declarations shows every binder present (`TauCeti.Orientable (𝓡 3) M` is in both closed-case theorems). The one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `trivial`) fails on all four theorems, so there is no padding.
- Downstream use: `exists_taut_foliation_of_norm_minimizing`, 7 clauses: closed orientable smooth `M` → Mathlib/`TauCeti.Orientable`; irreducible → `TauCeti.IsSphereBoundsBall`; `c ≠ 0` → `TauCeti.secondHomology`; smooth embedded representative → `EmbeddedRepresentative` + `Manifold.IsSmoothEmbedding`; norm-minimal → `thurstonNorm` (GeometricTopologyPartII §11.1 owns the norm); `χ < 0`, no null subfamily → `TauCeti.eulerChar`, `mapFundamentalClass`; smooth taut foliation with leaves → `TauCeti.Foliation`, `.Taut`, `.leaf`, via §5.2 and §4.1.
- Downstream use: `TauCeti.GabaiZeroSurgeryGenusTheorem`, 6 clauses: `K` → `SmoothCircleEmbedding`; every `Φ` → no provider for a wild boundary torus (R06); `Y` → `TauCeti.DehnFilling` along the preferred longitude; generator → `Submodule.span`; `minimalGenus` → §7.1, §7.5, GeometricTopology §8.1; `seifertGenus` → `TauCeti.seifertGenus` (smooth surfaces).
- Downstream use: `TauCeti.YazdiEulerClassOneTheorem`, 6 clauses: closed orientable smooth metric `M` → §9.6 with GeometricTopology §§1.3, 5.2; `IsHyperbolic M` → no existing provider (R01; GeometricTopology §8.6 would provide it); `e` even → `a = 2b` (§9.6); `EulerClassNormOne e` → §7.1, Yazdi Lemma 5.1; no smooth taut `F` with `IsEulerClass e` → §§4.1, 6.1, 6.2, 9.2, 9.3, with negation handled by reversing the transverse orientation.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §1.1, §1.5 | yes, main | yes: collars, tubular neighbourhoods | |
| 1.1, 2.1, 2.3, 3.1, 4.1 | GeometricTopology §5.4.1 | yes, main | yes: sutured manifolds, conditioned surfaces, integral surface minimum, finite hierarchy | closed `M` with `γ = ∅` not excluded (R03) |
| 1.1, 8.1 | GeometricTopology §11.2 | yes | yes: triangulations | |
| 1.1 | AlgebraicTopology §6.3, §6.4 | yes, main | yes: fundamental classes, Poincaré–Lefschetz duality | |
| 1.2, 1.4, 2.1, 7.5, 8.3 | GeometricTopology §8.1 | yes | yes: Dehn's lemma, loop and sphere theorems | |
| 1.2, 1.4, 8.1 | GeometricTopology §8.3 | yes | yes: incompressible surfaces, normalization | |
| 1.3, 2.2, 6.4, 8.2, 8.4 | GeometricTopologyPartII §11.1 | yes, open head | yes: norm on `H₂(M, ∂M; ℝ)`, dual norm, integral dual vertices | |
| 6.1, 9.2 | GeometricTopologyPartII §11.2 | yes | yes: Euler class of smooth foliations, parity | |
| 6.2, 6.3, 7.1 | GeometricTopologyPartII §11.3 | yes | yes: Thurston's inequality, equality for leaves | |
| 3.2, 7.3, 7.5 | GeometricTopology §4.3, §4.3.2 | yes | yes: Seifert surfaces, genus, canonical surfaces | |
| 4.1, 4.2 | GeometricTopology §10.1, §10.2 | yes | yes: foliations, Reeb stability, Novikov–Rosenberg (closed) | |
| 6.1 | CharacteristicClasses §2.1–§2.3 | yes (C2.1–C2.3) | yes: Thom and Euler classes, local indices | |
| 7.1 | GeometricTopology §7.2, §8.2 | yes | yes: `ℓ¹` seminorm; prime decomposition | |
| 7.4, 7.5, 9.6 | GeometricTopology §5.1, §5.2 | yes | §5.2 only for neighbourhoods inside a tube | R06 |
| 7.5, 9.6 | GeometricTopology §5.3, §10.3 | yes | yes: `property_R`, `yazdi_infinite_family` | |
| 9.2 | GeometricTopology §7.3 | yes | yes: finite-volume hyperbolic is irreducible, atoroidal | |
| 9.4, 9.5 | GeometricTopology §1.7.2, §9.3 | yes | yes: Dehn twists and sign; bigon criterion | |
| 9.6 | GeometricTopology §8.4 | yes | yes: Seifert fibred spaces, vertical surfaces | |
| 9.6 | SeifertFiberedSpaces (no section) | yes, open head §3.2 | yes in substance | C08 |
| 9.6 | HyperbolizationOfHakenManifolds | no | — | R01 |
| 9.6 | GeometrizationAndItsConsequences | no | — | R01 |

Overlap check: read GeometricTopologyPartII (open), GeometricTopology (main; its open revisions at §5.4.1 and Layer 10), GraphManifolds and SurfacesInFourManifolds (main), and TrainTracks (open). Shared objects and their owners: sutured manifolds and the combinatorial hierarchy belong to GeometricTopology §5.4.1, cited and extended here. The Thurston norm on `H₂(M, ∂M)`, the Euler class of smooth foliations and Thurston's inequality belong to GeometricTopologyPartII Layer 11, cited here; the closed-case `thurstonNorm` of `Suggested.lean` is a stand-in, since Part II gives the norm no Lean form. Foliations of closed manifolds belong to GeometricTopology Layer 10, cited here. Gabai's realization theorem, the singular norm and the proof of Yazdi's family are owned here; Part II hands them away. Constructive hyperbolization has no existing owner (R01). Ownership against open pull requests was checked with the repository-wide search of all open roadmap heads.

Source independence: 35 passages compared with 6 sources (Yazdi, Gabai–Yazdi, Agol, Kitayama, Juhász, Li), none shared beyond forced phrases (the curve construction of §9.5 follows Yazdi §4, Step I, item by item, as the construction forces); largest share Yazdi, about 36 of roughly 95 locators; contents compared with Yazdi (arXiv v4, §§1–8): independent (Layers 1–8 have no counterpart there; Layer 9 draws on §§2.11, 4–7 in an order its dependencies set).

Research link: Layers 2–5 are Gabai's sutured-manifold construction of taut foliations (Gabai, 1983), which Agol (2008) combines with the guts of Layer 8 for his RFRS criterion for virtual fibering; Layer 9 is Yazdi's and Gabai–Yazdi's 2020 refutation of Thurston's Euler class one conjecture. This rests on the README, and on Agol §§3–5 and Yazdi §1, which I read.

Scope: mainstream mathematics — Gabai, J. Differential Geom. 18 (1983) and 26 (1987), and Agol, J. Topol. 1 (2008), verified in the bibliographies of Kitayama and Juhász; Yazdi and Gabai–Yazdi, Acta Math. 225 (2020) as the README gives them (the publisher's page refused access; the arXiv texts were read).

## Not verifiable

- Gabai I (J. Differential Geom. 18, 1983): the Project Euclid landing page offers no PDF; Lemma 3.12, Theorem 4.2, §§3, 5, Theorem 5.5 and Corollaries 6.13, 6.18, 6.22–6.23 were checked only through Juhász, Kitayama and Agol.
- Gabai II and Gabai III (J. Differential Geom. 26, 1987): no PDF; Corollary 2.4 (§7.4) is unchecked; Gabai III was checked through Kitayama only.
- Scharlemann (J. Differential Geom. 29, 1989), §§1–4: no PDF.
- Tollefson–Wang (Topology 35) and Tollefson (Topology Appl. 50): paywalled; checked through Agol §§4–5.
- Penner (Trans. Amer. Math. Soc. 310): the publisher refused access; the host of Farb–Margalit's author page could not be resolved; Penner–Harer is a book and was not read.
- Cantwell–Conlon (Foliations 2012) and Gabai, *Problems in foliations and laminations*: the publisher refused access, or the archive search was rate-limited.
- Gabai's Murasugi-sum papers (Contemp. Math. 20, 44), *Genera of the alternating links* (Duke 53), Thurston's memoir, Floyd–Oertel and Oertel: not attempted (paywalled publishers).

Automatic checks set aside as false positives: the signature scanner took the binder `[Orientable (𝓡 3) M]` to be dropped from the two closed-case theorems; it is present in both elaborated types, printed as `Orientable` because the file opens `TauCeti`.

## Source issues

- **Misprint** in Yazdi at Remark 6.9, p. 36: the source says Example 3.13 shows Corollary 6.8 fails beyond four sutures; it should be Example 3.14, the six-suture solid torus whose foliation pairs to zero; affects nothing.
- **Misprint** in Yazdi at §7, proof of the main theorem, p. 37: the source refers to "Lemma 1" for the dual norm of `a`; it should be Lemma 5.1; affects nothing.
- **Misprint** in Gabai–Yazdi at Corollary 2.7, p. 9: the source names the manifold `N` but asks the curve to be essential in `M`; it should say `N`; affects nothing.

## For the human reviewers

- GeometricTopology on main (§10.3 and its scope) still assigns the proof of `yazdi_infinite_family`, Gabai's realization theorem and the singular norm to Part II; Part II's open text declines them, and this roadmap takes them.
- Constructive hyperbolization of closed Haken manifolds: GeometricTopology on main assigns it to Part II, Part II declines it, and no existing roadmap owns it (R01).
