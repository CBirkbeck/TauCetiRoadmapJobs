# Review of SkeinLasagnaModules (pull request #3777 at 0e60f14)

**Verdict:** needs changes

**Summary.** The mathematics checks out. Every sampled locator says what the README claims, and the Checks compute correctly. Three findings block acceptance, all P2. First, `Suggested.lean` states the headline `s(X; 0) ≤ 0` through an axiomatised stand-in class, whose theorem only asks for a ball embedding. Second, §1.1 redefines the relative normal Euler number, which SurfacesInFourManifolds §3.2 already owns, and the scope section claims it too. Third, a parenthetical in the §6.2 proof sketch is false as written. There are six small corrections and one format note. One fact about the sources is left for the human reviewers.

## R01 (P2) — `Suggested.lean` states the headline `s(X; 0) ≤ 0` through a stand-in class, not on the roadmap's objects

An implementer who proves `LasagnaSInvariant.toFun_zero_le` proves nothing about skein lasagna modules. `LasagnaSInvariant` is a structure of arbitrary functions `s(X; α) ∈ WithBot ℤ` with two axioms: monotone along orientation-preserving embeddings, and `0` on the closed four-ball at `α = 0`. The theorem then follows from one geometric fact: every nonempty compact oriented four-manifold receives an orientation-preserving smooth embedding of the closed four-ball. That fact belongs to GeometricTopology, not to Ren–Willis. The constant function `0` satisfies both axioms; that instance elaborates against the pinned libraries. So the class contains invariants unrelated to the Lee module, and the statement mentions no lasagna module, Lee generator or filtration. The module docstring itself says the Lee skein lasagna module and its canonical generators are not available at the pins. The headline is therefore not statable, and the rule is to name it as such and state nothing in its place.

The smallest change is to remove `LasagnaSInvariant`, `LasagnaSInvariant.toFun_zero_le` and the abbreviations `H₂` and `H₂.map`, which serve only them. Then add `s(X; 0) ≤ 0` and the monotonicity (Ren–Willis, Corollaries 4.18–4.19) to the docstring's list of headlines that are not statable. In README §7.4 the two backticked names would become prose. The deduction "for any invariant with these two properties" can stay there as a target. If the author wants a Lean target from this argument, the honest one is the ball-embedding statement it actually uses, stated as such.

## R02 (P2) — §1.1 redefines, and the scope section claims, the relative normal Euler number that SurfacesInFourManifolds §3.2 owns

With two owners for one object, implementers get two definitions of the same number to reconcile, and the single direction of supply is lost. §1.1 says "define the relative self-intersection `e(Σ) := Σ · Σ^f`, where `Σ^f` is a push-off of `Σ` transverse to it whose boundary is the framing push-off". It also asks to prove additivity and that `e(Σ) = 0` when the boundary framings extend. The scope section (line 856) lists "relative self-intersection" among the objects this roadmap owns. SurfacesInFourManifolds §3.2 defines the relative normal Euler number `e(f; φ)` for any collared neat surface in an oriented four-manifold with a boundary section `φ`. It proves that the push-off along a section extending `φ` meets `f` exactly at that section's zeros, so its `e(f; φ)` is the README's `Σ · Σ^f`. It also proves that `e(f; φ) = 0` exactly when `φ` extends. Its §6.3 proves that relative normal Euler numbers add under gluing, and its scope section claims "normal Euler numbers (absolute and relative)". On the `n`-framed unknot's disc both give `e = n`.

The smallest change is in §1.1: take `e(Σ)` to be SurfacesInFourManifolds §3.2's `e(Σ; φ)` for the framing of `L₀ ⊔ L₁`, and cite §3.2 for the vanishing criterion and §6.3 for additivity. Keep `e(Σ) = w(L₁) − w(L₀)` for surfaces in an abstract `S³ × [0, 1]` as this roadmap's target; SurfacesInFourManifolds has only the four-ball case. In the scope section, replace "relative self-intersection" by "the formula `e(Σ) = w(L₁) − w(L₀)` in `S³ × [0, 1]`".

## R03 (P2) — The §6.2 sketch of Manolescu–Neithalath, Lemma 5.1, says the braid action is by module automorphisms, hence ±1, which is false

A reader following the sketch would try to prove something false about the braid generators themselves. Line 692 reads "(the action is by `A^{⊗n}`-module automorphisms of a rank-one module, hence `±1`, and the sign is fixed by a cup)". On the two-component unlink, `σ₁ × S¹` exchanges the components, so the dot on the first component becomes the dot on the second. Hence `β(σ₁)(X ⊗ 1) = ±(1 ⊗ X)`, and `β(σ₁)` is neither `A ⊗ A`-linear nor `±id`. In the source the argument applies to `σᵢ²`: Manolescu–Neithalath, proof of Lemma 5.1, show that `β(σᵢ²)` is an `A^{⊗n}`-module isomorphism and hence `±id`. The smallest change is "(the square of each generator acts by `A^{⊗n}`-module automorphisms of a rank-one module, hence by `±1`, and the sign is fixed by a cup)".

## C01 — §1.3 cites Morrison–Walker–Wedrich, *Invariants of surfaces*, Theorem 2.2, for strict monoidality over every field, which that theorem does not state

Theorem 2.2 verifies the requirements of their Theorem 2.1. Requirement 1 is lax monoidality, and it holds because the theories are homology of complexes of free modules. Strictness over a field needs the Künneth theorem on top; Manolescu–Walker–Wedrich, *Skein lasagna modules and handle decompositions*, says so for `KhR_N` in the opening paragraph of §4. The statement in §1.3 is true. Its support would read: "strictly monoidal over every field, by the Künneth theorem for the free complexes of *Invariants of surfaces*, Theorem 2.2".

## C02 — §7.3 states Theorem 4.11 items about double classes but defines only the single-class invariant

Items (2) and (4)–(6) of Ren–Willis, Theorem 4.11, concern `s(X; L; α₊, α₋) := q(x_{α₊,α₋}) − 2α₊·α₋` (their Definition 4.10). Item (2), for example, says the value is unchanged when the two classes are exchanged. §7.3 defines only `s(X; L; α) := q(x_{α,0})`, so a reader cannot write those items down. Adding the double-class definition, with the locator, fixes it.

## C03 — The deduction in §7.4 names the wrong premise

"Deduce the last from the first and Theorem 4.11 (1)": in that sentence "the first" is the relative genus bound, while the deduction uses the monotonicity of Corollary 4.18. "From the monotonicity" is meant. Ren–Willis themselves prove Corollary 4.19 from Corollary 4.18 and Theorem 4.11(0), using the inclusion of the empty manifold. That route needs no nonemptiness hypothesis. The `Suggested.lean` docstrings describe the four-ball route as the properties "used for" `s(X; 0) ≤ 0`, which attributes the README's route to the source. That text goes away if R01 is repaired by removal.

## C04 — §5.2 uses the classes `(α, η) ∈ H₂^L(W')` and `ηᵣ` without defining them

`S₀^{𝓗,α}(W; K, L, η)` is indexed by `η` and summed over `ηᵣ`, but the README never says what these are. They come from Manolescu–Walker–Wedrich, *Skein lasagna modules and handle decompositions*, the exact sequence (8) of §3.1 and the paragraph after it. There `η ∈ H₂(W, K ∪ L)` is the second component of the class, and `ηᵣ ∈ H₂^{L ∪ K(r−α⁻, r+α⁺)}(W)` is the unique class mapping to it. One sentence with that locator would make the definition self-contained.

## C05 — `FramedLink`, `BoundaryFramedLink` and their empty links are used by no statement of `Suggested.lean`

An acceptance test carries only the definitions its headlines need, and no theorem in the file mentions these four declarations. `BoundaryFramedLink` also encodes a link in `∂W` as an embedding into `W` that lands in `I.boundary W`. SurfacesInFourManifolds §6.1 instead takes `L` as a `TauCeti.SmoothLinkEmbedding (𝓡 3) ((𝓡∂ 4).boundary W) m`, which is how README Conventions 1 and 3 describe it too. The author could remove them, with Conventions 3 describing framed links in prose. Alternatively, keep them as the future carriers and build `BoundaryFramedLink` on the boundary manifold, as the supplier does. Tau Ceti's `TauCeti.IsSolidTorusLinkNeighborhood` already bundles framing neighbourhoods, though only topological ones.

## C06 — §7.4 cites SurfacesInFourManifolds for the genus of embedded surfaces, which that roadmap assigns to GeometricTopology

The *Needs:* line of §7.4 reads "SurfacesInFourManifolds (genus and homology class of embedded surfaces)". SurfacesInFourManifolds' scope section lists "compact surfaces and their genus" as GeometricTopology's (§1.7, compact smooth surfaces). Adding GeometricTopology §1.7 for the genus fixes the citation.

## N01 — §8.4 ends with planning language

"are the subject of a future roadmap. Contributors should not attempt them from this roadmap." The scope section already lists §8.4 as out of scope with no owner. "These lie outside this roadmap" says the same thing timelessly.

## Verified sound

| Statement | Instances tried | Values computed (README / source or library) | Result | Change |
|---|---|---|---|---|
| 1.2 functorial link homology (MWW Defs 4.4–4.5, 4.8, 4.12–4.13, Prop 4.15) | MWW §4 text; v5 numbering | Same numbering in v3 and v5; v5 calls Prop 4.15 lax, matching README's non-iso `μ` | agrees | none |
| 1.2 Check: trivial theory | Ren–Willis App. B, (60) | `KhR₁ ≅ ℤ` in bidegree (0,0), all cobordism maps identity, = trivial theory | true | none |
| 1.2 Check: sweep acting by −1 | MWW Lemma 4.11 | Meridian monodromy of the flat bundle is the sweep-around map; −1 contradicts flatness | true | none |
| 1.1 Checks: framing number | Hopf link, reversed Hopf, `U_n` disc | `w = 0+2·1 = 2`; reversed `−2 = 2 − 4`; disc `e = n − 0 = n`; SIFM §3.2 also `e = n` | true | R02 (ownership) |
| 1.3 regrading `q = −j − (N−1)w` | `n`-framed unknot | `X^k`: `q = 1−N+2k−(N−1)n` = degree in `R[X]/(X^N){(1−N)(1+n)}` | agrees | none |
| 1.3 framing change | `L'`, `L` | `KhR(L')^{h,q} = KhR(L)^{h, q+(N−1)w(L',L)} = (KhR(L){(1−N)w})^{h,q}`; matches MWW-surf. Remark 2.3 | agrees | none |
| 1.3 unframed map degree | Σ from `L₀` to `L₁` | `q₁ − q₀ = (1−N)χ + (1−N)(w(L₁)−w(L₀))` = `(1−N)(χ+e)` | agrees | none |
| 1.3 Check: trefoil | right trefoil, framing 0 | `KhR₂` = Kh of left trefoil: h ∈ {0,−2,−3}; right trefoil {0,2,3} | true | none |
| 1.3 comparison with Kh (BHPW Thm 4.6; RW (9)) | `U_n`, `N = 2` | `1` at `q = −1−n` ↔ `Kh^{0, 1+n−n} = Kh^{0,1}(U) = ℤ` | agrees | none |
| 1.3 strict monoidality citation | MWW-surf. Thm 2.2 | Theorem gives lax monoidality from free complexes; strictness needs Künneth | true, mis-cited | C01 |
| 1.4 Check: Lee filtration | 0-framed unknot | `q(1) = −1`, `q(X) = q(a) = q(b) = 1`, `a+b = 1` drops to −1 | true | none |
| 1.5 Check: copairing | `U`, `KhR_N` | `c_U = Σ_{k<N} X^k ⊗ X^{N−1−k} = Δ(1)` (MN (3), m = 0) | true | none |
| 2.2 tree complements (MWW Thm 5.2 proof) | MWW text | Complement of `N(T)` in `B ∖ ⊔Bᵢ` is `ℝ³ × [0,1]`, incoming boundary connected sum along T | agrees | none |
| 2.3 lasagna algebra (MWW Thm 5.2; remark after Def 5.1) | Check: sphere, dotted sphere | sphere degree `2(1−N) ≠ 0` → 0; `ε(X^{N−1}) = 1` | true | none |
| 3.1 fillings (MN §2.3; MWW after Def 5.3) | MN text | Class via `H₂(W, L ∪ ⋃∂Bᵢ) ≅ H₂(W,L)`; degree `Σdeg vᵢ + (0,(1−N)χ)` | agrees | none |
| 3.4 disjoint union, every `𝓗` | `W₁ ⊔ W₂`, any `R` | `(M₁⊗M₂)/(K₁⊗M₂ + M₁⊗K₂) = M₁/K₁ ⊗ M₂/K₂` by right exactness | true | none |
| 3.5 space of skeins (RW Thm 2.13, Lemma 2.14) | Check: trivial theory | Colimit of constant `R` on each connected component → free on `H₂^L(W)` | true | none |
| 4.3 Check: torus, sphere in `S⁴` | ℤ, `𝔽_p` | torus `N[∅]`, zero iff `p ∣ N`; sphere bidegree `(0, 2(1−N)) ≠ (0,0)` → 0 | true | none |
| 4.4 connected sums (MN Thm 1.4, Cors 1.5, 7.3; RW Prop 2.4) | Checks: `X # S⁴`, ℤ | Tau Ceti `nonempty_diffeomorph_sphere`: `X # Sⁿ ≅ X`; trefoil ℤ/2 torsion gives `Tor` term | true | none |
| 4.5 one-handles (MWW2 Lemma 4.1, Cor 4.2, Rem. 4.3) | Check: `S¹ × U` | trace on `k[X]/(X^N)` in h = 0 is `N`, = torus value | true | none |
| 5.1 cables (MN §3.1, (7), Rem. 3.2, 3.5) | `ψ^[m]` degree | `(N−1) + (1−N+2m) = 2m`; `χ(Zᵢ) = −1` | agrees | none |
| 5.2 cabled module (MWW2 Def 3.1, Thm 3.2) | homogeneity, general `𝓗` | `Ψ_Z(w)`: `deg w + (2\|r\|+\|α\|+1)γ` = `Ψ_D(w)` | true | C04 (η undefined) |
| 5.2 Checks | `ψ^[N−1]`, trivial theory | `2(N−1)` vs shift drop `2(N−1)`; trivial: summands r, r+eᵢ identified → `R` | true | none |
| 5.3 three-handles (MWW2 Thm 3.7) | MWW2 text | Surjective, kernel `im(Ψ_{Δ+} − Ψ_{Δ−})` summed over `α ≡ α' mod [S]` | agrees | none |
| 6.2 `S² × D²` (MN Thm 1.2, MWW2 Ex 3.8, Rem 3.9) | `N = 2`, class α | `A_k`: `2(1−N)+2(N−1−k) = −2k`; monomials `A₁^k A₀^{α−k}`: rank 1 at q = −2k | true | none |
| 6.2 Lemma 5.1 sketch | `U(2)`, `σ₁` | `β(σ₁)(X⊗1) = ±(1⊗X)`: not `A⊗A`-linear, not ±1; MN apply it to `σᵢ²` | false parenthetical | R03 |
| 6.3 symmetric group (GLW Prop 9; MN Props 3.6–3.8; RW Prop 2.10, fn 10) | GLW text | `[KΣᵢ] = id + [KEᵢ] = [KΣᵢ⁻¹]`; `Ẑʳ∘Ẑ = 2 id` | agrees | none |
| 7.1 Lee generators (RW Prop 2.8, (13)) | `x_∅`, `U_n` | `x_∅ = 1`; `x_o = a` shifted `{−n−1}`; `s_gl2 = −s(mL) − w` | agrees | none |
| 7.3 s-invariants (RW Def 4.10, Thm 4.11, (17)) | `L = ∅`, `B⁴` | `s(B⁴;∅) = s_gl2(∅)+1 = −1+1 = 0`; (17) degree `−χ(S)+χ(T₀)−[S]²` | agrees | C02 |
| 7.4 genus bounds (RW Cors 4.15–4.19; Rasmussen Thm 1) | Checks: `S⁴`, `U` | `s(S⁴;0) = 0` (by (4) with `B⁴ # S⁴`); `s(B⁴;U) = 1 = −0−0+1` | true | C03, C06 |
| 8.1 local relations | gluing | `ev` compatible with operadic composition (§2.3) → ideal under gluing | true | none |
| 8.3 blob `H₀` (MW Prop 3.1.1, 3.2.1, Cor 3.2.2) | `B⁴`, field; sphere blob | Homotopy adds outer blob, needs splitting (field); `[sphere] = ∂(blob) = 0` | agrees | none |
| Lean `toFun_zero_le` | one-tactic probes; zero invariant | `simp` no progress; `le_of_eq (s.ball _)` type mismatch; constant `0` satisfies both axioms | true, stand-in | R01 |
| Headline: ball and `S⁴` | `B⁴`, `S⁴` | MWW Ex 5.6, RW Prop 2.6; `S₀(S⁴) ≅ S₀(B⁴;∅) ≅ 𝓗(∅) ≅ R` | agrees | none |
| Headline: products | strictly monoidal, field | RW Prop 2.4 covers ♮, # and ⊔ for any strictly monoidal theory | agrees | none |

- Source locators checked against the text: about 70, in 9 sources (Ren–Willis v3, Manolescu–Neithalath v2, Morrison–Walker–Wedrich v3 and v5, *Invariants of surfaces* v3, Manolescu–Walker–Wedrich v2, Morrison–Walker v3, Grigsby–Licata–Wehrli, Beliakova–Hogancamp–Putyra–Wehrli v2, Rasmussen).
- Tau Ceti declarations opened at the pin: `TauCeti.Manifold.Orientation` (Orientation/Basic.lean:32), `IsOrientationPreservingAt` (Orientation/Preserving.lean:63), `TauCeti.SmoothEmbedding` (SmoothEmbedding/Basic.lean:75), `TauCeti.SmoothLinkEmbedding` (SmoothLink/Basic.lean:61), `TauCeti.boundaryChartedSpace` (Boundary/Charts.lean:195), `TauCeti.isManifold_boundary` (Boundary/Charts.lean:321), `TauCeti.ConnectedSum` (ConnectedSum/Basic.lean:140), `TauCeti.ConnectedSum.orientation` (ConnectedSum/Orientation.lean:250), `TauCeti.OrientedConnectedSum` (ConnectedSum/Oriented.lean:143), `nonempty_diffeomorph_sphere` (Oriented.lean:295), `TauCeti.IsSolidTorusLinkNeighborhood` (SolidTorusNeighborhood/Link/Basic.lean:47).
- Mathlib declarations opened at the pin: `Manifold.IsSmoothEmbedding` (Geometry/Manifold/SmoothEmbedding.lean:70), `IsImmersionAtOfComplement` (Geometry/Manifold/Immersion.lean:174).
- Cross-roadmap citations resolved: about 45, all present at the cited place. GlNLinkHomologyFunctoriality §§0.2, 4.3, 6.2–6.3, 7.1–7.5, 8.1–8.3 and its scope; EquivariantGlNLinkHomology §§1.1, 6.1; EquivariantKhovanovHomology §§5.3–5.4, Layer 7, Conventions 4; SurfacesInFourManifolds §§1.2–1.3, 2.4, 3.2–3.4, 4.1–4.2, 5.1–5.2, 6.1–6.3, 7.2; FourManifolds §1.4; GeometricTopology §§1.1–1.5, 3.3, 4.1, 4.3; AlgebraicTopology Layers 2–3, §§6.3–6.4; DeRhamCohomologyAndDuality Layer 5; DifferentialGeometry Layer 5; KhovanovHomology §§5.4–5.5; AnnularKhovanovHomology §§7.3–7.4.
- Automatic checks: all passed. Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning. `#check @name` for all 8 declarations matches the README, and no section binder is lost. No declaration closes with one tactic.
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, KnottedSurfaceMovies, EquivariantGlNLinkHomology, SurfacesInFourManifolds (open), KhovanovHomology, GeometricTopology, Foams (main). gl(N) functor in abstract 3-spheres: GlNLinkHomologyFunctoriality (consumed). Framed normalization: this roadmap. Relative normal Euler number: SurfacesInFourManifolds (R02). Links in `S¹ × S²`: AnnularKhovanovHomology (not used). Movies: KnottedSurfaceMovies (not used). Lasagna and blob constructions: nobody else.
- Downstream use: ball isomorphism `S₀^𝓗(B; L) ≅ 𝓗(∂B, L)`, 6 clauses: `𝓗` → §1.2 (GlNLinkHomologyFunctoriality §§8.1, 8.3); abstract 4-ball → Conventions 2 (Mathlib `Diffeomorph`); framed `L ⊂ ∂B` → Conventions 3 (`TauCeti.SmoothLinkEmbedding`, `TauCeti.boundaryChartedSpace`); `S₀^𝓗` → §3.2; `ev` → §2.3; isomorphism → §4.1.
- Downstream use: `2g(Σ) ≥ s(X; [Σ]) + [Σ]·[Σ]`, 6 clauses: `X` → Conventions 1; closed oriented embedded `Σ` → SurfacesInFourManifolds §§1.2, 6.1; `g(Σ)` → GeometricTopology §1.7 (C06); `[Σ]`, `[Σ]·[Σ]` → SurfacesInFourManifolds §3.3; `s(X; α)` → §7.3 (§§1.4, 7.1–7.2); inequality → §7.4. Downstream use: `S₀^N(S² × D²) ≅ ℤ[A₁, …, A_{N−1}, A₀^{±1}]`, 5 clauses: `S² × D²` → FourManifolds §1.4 and GeometricTopology §1.3; `KhR_N` over ℤ → §1.3; ring structure → §6.2; cabled formula → §5.2; gradings → §3.3. None is statable at the pins: Tau Ceti has no carrier for surfaces in abstract `S³ × [0, 1]` (it has `TauCeti.KnotCobordism` for knots only), as the module docstring says.

Source independence: 22 passages compared with 7 sources; none shared beyond standard terms and forced hypothesis lists. Largest share Ren–Willis, about 25 of about 80 citations. Contents compared with Ren–Willis (§§2–6, Appendix B) and Manolescu–Neithalath (§§2–7): independent. The eight layers follow the dependency order (link homology, operad, module, computations, handles, gl(N), Lee, blob) and map one-to-one onto no run of either source's sections.

Research link: Layers 2–5 build the skein lasagna modules of Morrison–Walker–Wedrich (Geom. Topol. 2022) with the handle formulas of Manolescu–Neithalath (2022) and Manolescu–Walker–Wedrich (2023). Layer 7 is the Lee module and lasagna `s`-invariant that Ren–Willis (2024) use to distinguish an exotic pair of knot traces. This rests on the README summary and Ren–Willis §1.

## Not verifiable

- The README's claims about versions not cited (Manolescu–Neithalath v1 lacking Propositions 3.6–3.8 and Lemma 5.1; numbering of Manolescu–Walker–Wedrich v1): only the cited versions, and Morrison–Walker–Wedrich v5, were read.
- Numbering in the journal versions (Geom. Topol., J. Reine Angew. Math., Adv. Math.): not read. The README cites arXiv versions explicitly.

## Source issues

- **Misprint** in Manolescu–Walker–Wedrich, arXiv:2206.04616v2, at Remark 3.9, p. 13: the final quotient lists the generators `A₁` through `A_N`; it should be `A₁` through `A_{N−1}`, since there is no `A_N`; affects nothing.
- **Misprint** in Manolescu–Walker–Wedrich, arXiv:2206.04616v2, at Example 3.8, p. 12: the final quotient writes the last generator with a lower-case `n`; it should be `A_{N−1}`; affects nothing.
- **Error** in Manolescu–Neithalath, arXiv:2009.08520v2, at (6), §2.1, p. 4: the source shifts the Khovanov quantum degree to `−j − 2w(L)`; it should be `−j − w(L)` (Ren–Willis (9)), as the `+1`-framed unknot shows; affects nothing, since only `w = 0` is used in §6.
- **Misprint** in Manolescu–Neithalath, arXiv:2009.08520v2, at Proposition 3.8, p. 9: the homology of the cables is written as Khovanov homology `Kh`; it should be `KhR₂` (pointed out in Ren–Willis, footnote 10); affects nothing.

## For the human reviewers

- Ren–Willis (arXiv:2402.10452v3), the source with the largest share of locators (about 25 of about 80 citations), is cited only as an arXiv preprint in README References. The other main sources are cited with journal references (Geom. Topol., J. Reine Angew. Math., Adv. Math.).
