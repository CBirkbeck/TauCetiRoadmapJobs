# Review of SkeinLasagnaModules (pull request #3777 at ca7d842)

**Verdict:** needs changes

**Summary.** The three findings of the previous review are repaired, and every sampled locator and every Check was recomputed and holds. One finding (P2) remains, in text the repair did not touch: the monoidality datum of §1.2, on which Layers 2–5 and 8 rest, is stated on a "boundary connected sum" of abstract 3-balls, which Conventions 2 makes open manifolds without boundary, and neither this roadmap nor the cited GeometricTopology §1.3 defines that sum. There are seven small corrections and one format note, none blocking. One fact about the sources is left for the human reviewers.

## R01 (P2) — The monoidality maps of §1.2 have an undefined target: abstract 3-balls have no boundary, so `D₁ ♮ D₂` "along an arc" is not an object of this roadmap or of its cited supplier

Item 4 of §1.2 is part of the definition of the roadmap's parameter `𝓗`, and §§2.2–2.3 build every lasagna operation from it; an implementer cannot write the structure down without knowing what `𝓗(D₁ ♮ D₂, L₁ ⊔ L₂)` is evaluated on.

Conventions 2 (line 87) defines an abstract 3-ball as "an oriented three-manifold admitting an orientation-preserving diffeomorphism to `ℝ³`": an open manifold with empty boundary. Item 4 of §1.2 (line 198) then takes "a boundary connected sum `D₁ ♮ D₂` along an arc", and the *Needs:* line (line 216) cites "GeometricTopology §1.3 (boundary connected sum)". GeometricTopology §1.3 on main defines gluing along boundaries, face gluing and handle attachment, all for manifolds with boundary; it mentions a boundary connected sum once, in a bullet, and defines none, and nothing in it applies to a manifold diffeomorphic to `ℝ³`. An abstract 3-ball carries no preferred compactification either (the diffeomorphism to `ℝ³` is not chosen, and a diffeomorphism of `ℝ³` need not extend to the closed ball), so "the interior of the boundary sum of the closures" is not a definition. The same slip recurs twice. In §2.2 (line 346) the incoming boundary of the tree complement is called "the boundary connected sum of the abstract 3-balls `∂Bᵢ ∖ {qᵢ}` along `T`", while what the construction produces is the spheres minus open discs around the `qᵢ`, joined by tubes; the passage from `∂Bᵢ ∖ {qᵢ}` to that sub-ball is not stated. In §1.5 (line 311) `D × [0, 1]` is called "the abstract 4-ball", with the link `K × {0} ⊔ K × {1}` in its boundary; for `D ≅ ℝ³` this is an abstract `ℝ³ × [0, 1]` in the sense of Conventions 2, not compact, and its boundary is two copies of `ℝ³`, not a 3-sphere. Morrison–Walker–Wedrich write the sum the same way (arXiv:1907.12194v3, §4.3 and the proof of Theorem 5.2), so the looseness is the source's; a specification has to resolve it.

The smallest change is one sentence in Conventions 2 or in item 4 that says what the sum is, in a form §2.2 can use. Two options: (a) state monoidality for an abstract 3-ball `D` with two disjoint open sub-balls `D₁, D₂ ⊂ D` separated by a properly embedded plane, as maps `𝓗(D₁, L₁) ⊗ 𝓗(D₂, L₂) → 𝓗(D, L₁ ⊔ L₂)`, with the inclusion of a sub-ball containing the link inducing an isomorphism; or (b) let balls be interiors of compact 3-balls with the compactification as data and define `♮` by the one-handle attachment of GeometricTopology §1.3, as §4.4 already does in dimension four. Then, in §2.2, say which of these the incoming boundary is; in §1.5, take a closed ball `B³ ⊂ D` containing `K` and the 4-ball `B³ × [0, 1]` with its corner rounded; and in the *Needs:* line of §1.2 and the GeometricTopology contract, replace "boundary connected sum" by what §1.3 supplies (handle attachment).

## C01 — The overview says the module has a "zeroth homology" and identifies it with blob homology of a disk-like four-category that the roadmap does not build

Line 18: "Its zeroth homology is the zeroth blob homology of `W` with coefficients in the disk-like four-category of `𝓗`." A module has no zeroth homology; the module itself is meant. Layer 8 builds the blob complex of lasagna fields directly, and §8.4 puts the comparison with Morrison–Walker's general definition (where the disk-like category enters) outside the roadmap, so no layer makes this statement. "It is the zeroth homology of the blob complex of lasagna fillings (Layer 8)" is what the layers prove, and it agrees with the last headline bullet.

## C02 — The one-handle clause of the overview drops the hypothesis of §§4.5 and 5.4

Line 40: "One-handles are cut along their cocores and give coinvariants of tangle categories; `S₀^𝓗(S¹ × S³) = k`", in a list introduced by "for every commutative ring `R`". §§4.5 and 5.4 assume `𝓗` strictly monoidal over a field `k`, as the *Products* bullet does. Adding "for `𝓗` strictly monoidal over a field `k`" to the clause makes it the statement the layers make.

## C03 — The supplier contract credits EquivariantGlNLinkHomology §6.1 with filtered movie maps, which that section does not state

Line 961: "§6.1: the quantum filtration of the deformed theories, with filtered movie maps of degree `(N − 1)χ`." At its head EquivariantGlNLinkHomology §6.1 proves that the Reidemeister equivalences, changes of variable and reduced theories are filtered, and its scope section says that cobordism maps are not in that roadmap. The filtered movie maps of degree `(N − 1)χ` are GlNLinkHomologyFunctoriality §9.1 ("for a constant coefficient system the movie maps are filtered of degree `(N − 1)χ`"). Move the clause to the GlNLinkHomologyFunctoriality contract with §9.1, and add §9.1 to the *Needs:* line of §1.4, whose claim that `KhR_N(−; φ)` is filtered with `γ = 1 − N` uses it.

## C04 — "Framing number" names the total `w_S(L)` here and the framing coefficient of one knot in the pinned Tau Ceti

Conventions 4 calls `w_S(L) = Σᵢ frᵢ + 2 Σ_{i<j} lk(Kᵢ, Kⱼ)` the framing number and `frᵢ` the framing coefficient. Tau Ceti at the pin has `TauCeti.IsSolidTorusNeighborhood.framingNumber` (TauCeti/LowDimTopology/DehnSurgery/SeifertFraming.lean), the integer `n` with longitude `= λ₀ + n·μ`, which is `frᵢ`. On the positive Hopf link with framings `0` the README's framing number is `2` and the library's is `0` on each component. Ren–Willis and Manolescu–Neithalath call `w` the writhe. Would "writhe" or "total framing number" do for `w`? The supplier contracts could then name the Tau Ceti declaration as the form of `frᵢ` for a knot in `S³`.

## C05 — §5.4 places Manolescu–Walker–Wedrich, Theorem 3.10, under the field hypothesis, which it does not need

§5.4 opens "Let `𝓗` be strictly monoidal over a field `k`" and ends with Theorem 3.10. That theorem is in the source's §3, over `ℤ`, and its proof uses only the four-handle isomorphism, Theorem 3.2 and Theorem 3.7, which §§4.2, 5.2 and 5.3 here prove for every `𝓗`. As placed, the statement is narrower than its inputs give. A clause "(for every `𝓗`)" at the sentence, or moving the sentence to §5.3, restores the generality.

## C06 — Framed tangles are used in §§3.4 and 5.4 with no definition and no supplier

§3.4 sums over "all framed tangles in `P` with the given endpoints" and §5.4 takes "framed tangles in `(B³, P_p)`" as the objects of a category, but the README neither defines a tangle in a 3-manifold rel boundary points nor cites an owner; the *tangle gluing* target builds only the surfaces. The open KnottedSurfaceMovies roadmap, §1.1, constructs tangles in a compact oriented 3-manifold `M` rel a finite set `E ⊂ ∂M`, with their isotopies. Cite it (the framing is then the addition made here, as in Conventions 3), or define the carrier in Conventions 3.

## C07 — The `Suggested.lean` docstring lists the complement of an open ball as missing; the pinned Tau Ceti has it as a topological manifold with boundary

The docstring says that "the complement of an open ball as a manifold with boundary" is missing. `TauCeti.ballExterior` and `Topology.IsOpenEmbedding.ballExteriorChartedSpace` (TauCeti/Geometry/Manifold/Boundary/BallExterior.lean) chart the exterior of a coordinate ball on the half-space; what is absent is its smooth structure. "as a smooth manifold with boundary" would be accurate. Nothing becomes statable by this: the module itself has no carrier.

## N01 — The degree of a filling is in Definition 5.3, not after it

Conventions 7 cites "Morrison–Walker–Wedrich, after Definition 5.3"; the formula `deg F = Σ deg vᵢ + (0, (1 − N)χ(Σ))` is the last sentence of the first paragraph of Definition 5.3 itself.

## Verified sound

Previous findings at this head: R01 (stand-in class in `Suggested.lean`) repaired: the file declares nothing and the docstring lists `s(X; 0) ≤ 0` and the monotonicity as not statable. R02 (relative normal Euler number) repaired: §1.1 now reads "let `e(Σ) := e(Σ; φ)` be the relative normal Euler number of SurfacesInFourManifolds §3.2", and the scope claims only the formula `e(Σ) = w(L₁) − w(L₀)`. R03 (§6.2 sketch) repaired: "the square of each generator acts by `A^{⊗n}`-module automorphisms". C01–C06 and N01 of that review are all applied (strict monoidality by Künneth; double-class `s`; deduction from monotonicity and Theorem 4.11(0); `(α, η)` and `ηᵣ` with sequence (8); framed-link declarations removed; GeometricTopology §1.7 for the genus; §8.4 timeless).

| Statement | Instances tried | Values computed (README / source or library) | Result | Change |
|---|---|---|---|---|
| 1.1 `e(Σ) = w(L₁) − w(L₀)` | disc on `U_n` from `∅`; same disc as cap `U_n → ∅` | `n − 0 = n`; cap: `lk` in `−S³` is `−n = 0 − n`; SurfacesInFourManifolds §3.2 gives `e = lk(L, L^φ) = n` | agrees | none |
| 1.1 Checks | Hopf, reversed Hopf, split `U_{+1} ⊔ U_{−1}` | `w = 0+0+2 = 2`; `2 − 4·1 = −2`; total `e = 1 − 1 = 0`, components `±1 ≠ 0` | true | none |
| 1.2 monoidality datum | `D₁, D₂ ≅ ℝ³` | `∂Dᵢ = ∅`; GeometricTopology §1.3 glues along boundaries only; no `♮` defined | undefined target | R01 |
| 1.2 graded/strict (RW after Prop 2.6, Prop 2.4) | rw lines 494–501, 454–458 | degree `χ(S)·a`; "If Z is strictly monoidal" | agrees | none |
| 1.3 regrading (sampled) | `U_n`, `X^k` | `−q − (N−1)n = N−1−2k` ⇒ `q = (1−N)(1+n) + 2k`, = degree in `R[X]/(X^N){(1−N)(1+n)}` | agrees | none |
| 1.3 framing change (mww3 Remark 2.3) | `w' = w + 1` | `KhR(L')^{q} = KhR(L)^{q+N−1} = (KhR(L){1−N})^q`; source: `±1 ↦ q^{±1∓N}` | agrees | none |
| 1.3 cobordism degree | framed, unframed | `j`-degree `(N−1)χ` ⇒ `q`: `(1−N)χ − (N−1)(w₁−w₀) = (1−N)(χ+e)` | agrees | none |
| 1.3 comparison with `Kh` (RW (9); bhpw Thm 4.6) | `U_n`, `N = 2` | `1` at `q = −1−n`; `−q−w = 1`; `Kh^{0,1}(U) = R` | agrees | none |
| 1.3 strict monoidality (mww3 Thm 2.2; mww2 §4 opening) | field `k` | free complexes, tensor of complexes, Künneth over `k`; mww2 line 715–716 states it | agrees | none |
| 1.4 Lee filtration, Check | `U₀` | `F_p` generated by generators of `q ≤ p`; `q(1) = −1`, `q(X) = q(a) = q(b) = 1`, `q(a+b) = −1` | true | C03 (citation) |
| 1.5 copairing (sampled; MN §7, lines 1567–1580) | `U`, `KhR_N` | `Σ_k X^k ⊗ X^{N−1−k} = Δ(1)` by MN (3) at `m = 0` | true | R01 (`D × [0,1]`) |
| 2.1 lasagna diagrams (sampled; MWW §5.1, Def 5.1) | text | diagram = 4-ball minus balls with surface; operad "one can extract" | agrees | none |
| 2.2 tree complements (sampled; MWW proof of Thm 5.2) | text, lines 943–968 | complement of `N(T)` ≅ `ℝ³ × [0,1]`; moves: isotopy, combinatorics far from `Σ`, through `Σ` by sweep-around | agrees | R01 (`♮`) |
| 2.3 lasagna algebra (sampled; MWW Thm 5.2, text after Def 5.1) | sphere, dotted sphere | degree `2(1−N) ≠ 0` ⇒ `0`; `ε(X^{N−1}) = 1`; "any functorial invariant … monoidality … sweep-around" | agrees | none |
| 3.2 module (sampled; MWW Def 5.4; MN §2.2; mww2 Lemma 2.1; RW Def 2.1) | text | replacement relation, three-move form with fixed balls, colimit over `C(X; L)` | agrees | none |
| 3.3 gradings (sampled; MWW after Def 5.4, Rem 5.5; mww2 (1)–(2)) | `[L] ≠ 0` | no fillings ⇒ `0`; `H₂^L` torsor over `H₂(W)` | agrees | none |
| 3.4 gluing (sampled; mww2 (3)–(7); RW Prop 2.5) | disjoint union, any `R` | `(F₁⊗F₂)/(K₁⊗F₂ + F₁⊗K₂) = F₁/K₁ ⊗ F₂/K₂`; RW gluing sum surjective | true | C06 |
| 3.5 space of skeins (RW Thm 2.13, Lemma 2.14) | trivial theory | colimit of constant `R` per component ⇒ free on `H₂^L(W)` | true | none |
| 3.6 neck cutting (sampled; MN Lemma 7.2) | torus cut along `U × [0,1]` | `Σ_{k<N} ε(X^k X^{N−1−k}) = N`, the torus value | true | none |
| 4.1 ball (sampled; MWW Ex 5.6; RW Prop 2.6) | `L = ∅`; `N = 2` | `S₀(B⁴; ∅) = 𝓗(∅) = R`; `S₀²(B⁴; L) = Kh^{h,−q−w}(mL)` | agrees | none |
| 4.3 four-sphere (MN Prop 1.6; mww2 Cor 3.5) | `ℤ`, `𝔽_p` | torus `N[∅]`, zero iff `p ∣ N`; sphere degree `2(1−N) ≠ 0` | true | none |
| 4.4 products (MN Thm 1.4, Cors 1.5, 7.3; RW Prop 2.4) | trivial theory | `k[H₂(W₁) ⊕ H₂(W₂)] = k[H₂(W₁)] ⊗ k[H₂(W₂)]` | agrees | none |
| 4.5 one-handles (sampled; mww2 Lemma 4.1, Cor 4.2, Rem 4.3) | `S¹ × U`; trivial theory | trace of id on `k[X]/(X^N)` in `h = 0` is `N`; trivial theory: `k[H₂(S¹×S³)] = k` | true | C02 (overview) |
| 5.2 cabled module (mww2 (8), Def 3.1, Thm 3.2; MN Def 3.4) | homogeneity, general `γ` | `Ψ_Z(w)`: `deg w − γ + (2\|r\|+2+\|α\|)γ`; `Ψ_D(w)`: `deg w + γ + (2\|r\|+\|α\|)γ`; equal | true | none |
| 5.4 one-handles with links (sampled; mww2 Lemmas 4.4, 4.6, Thm 4.7, Def 4.9, Cor 4.10, Thm 1.3, Thm 3.10) | shift | gluing `I × Tᵢ`: `χ` drops by `pᵢ`, so shift `{−γ Σpᵢ}`; `γ = 1−N` gives `{(N−1)Σpᵢ}` | agrees | C05, C06 |
| 6.2 `S² × D²` (MN Thm 1.2, Lemma 5.1; mww2 Ex 3.8, Rem 3.9) | `N = 2`, class `α` | `A_k`: `2(1−N) + 2(N−1−k) = −2k`; monomials `A₁^k A₀^{α−k}`: rank one at `q = −2k`, `k ≥ 0` | true | none |
| 6.3 symmetric group (glw Prop 9; MN Props 3.6–3.8) | text | `β(σᵢ) = id + Ẑ ∘ Ẑʳ = β(σᵢ⁻¹)`; `Ẑʳ ∘ Ẑ = 2·id` | agrees | none |
| 7.1 Lee generators (sampled; RW Prop 2.8, (11)–(13)) | `∅`, `U_n` | `x_∅ = 1`; `x_o = a` in `V_Lee{−n−1}`; `h = −2 lk(L₊, L₋)`; `n(Σ) = (−χ + #∂₊ − #∂₋)/2`; `s_gl2 = −s(mL) − w` | agrees | none |
| 7.2 double classes (RW §4.1, Thm 4.1) | `U ⊂ ∂B⁴` | `ε ∈ {0,1}`: `(∗,0)`, `(0,∗)`, two classes = `dim KhR_Lee(U)` | true | none |
| 7.3 `s`-invariants (sampled; RW Def 4.10, Thm 4.11, (17)) | `∅`, `(B⁴, ∅)`, `(B⁴, U₀)` | `s(∅) = 0`; `s_gl2(∅)+1 = 0`; `q(a) = 1`, `s_gl2(U) = 0`, `s(B⁴; U) = 1` | agrees | none |
| 7.4 genus bounds (RW Cors 4.15–4.19; ras Thm 1) | disc on `U₀`; knot `K`, framing `0` | `0 ≥ 1 + 0 − 1`; `2g ≥ −s(mK) + 1 − 1 = s(K)`; `s(X;0) ≤ s(∅;0) = 0` | true | none |
| 8.3 blob `H₀` (mw Props 3.1.1, 3.2.1, Cor 3.2.2) | local relation `u`; sphere blob | `u = Σcⱼ Fⱼ`, `Σcⱼ ev(Fⱼ) = 0` ⇒ `0` in `S₀`; `[sphere] = ∂(blob)` | agrees | none |
| 8.4 outside scope (sampled; mw Thms 5.2.1, 7.2.1) | text | chains-of-homeomorphisms action; `A∞` gluing formula; product formula is Thm 7.1.1 | agrees | none |
| Conventions 4 naming | Hopf link, framings `0` | README framing number `2`; `TauCeti.IsSolidTorusNeighborhood.framingNumber` `0` per component | collision | C04 |
| Headline: invariance | diffeomorphism, isotopy | relation is diffeomorphism-equivariant by §2.3; isotopy invariance in the relation | agrees | none |
| Headline: Lee basis and `s` | closed `X`, `L = ∅` | double classes = all pairs in `H₂(X)²`; `s(X; α) = q(x_{α,0})` | agrees | none |

- Source locators checked against the text this round: about 85, in 7 sources read at the cited versions (rw arXiv:2402.10452v3, mn arXiv:2009.08520v2, mww arXiv:1907.12194v3, mww2 arXiv:2206.04616v2, mww3 arXiv:2401.06600v3, mw arXiv:1009.5025v3) and by grep in glw, bhpw, ras (Proposition 9, Theorem 4.6, Theorem 1 present).
- Library declarations opened at the pin: `TauCeti.SmoothLinkEmbedding` (KnotTheory/SmoothLink/Basic.lean:61), `TauCeti.SmoothEmbedding` (Geometry/Manifold/SmoothEmbedding/Basic.lean:75), `TauCeti.Manifold.Orientation` (Orientation/Basic.lean:32), `IsOrientationPreservingAt` (Orientation/Preserving.lean:63), `TauCeti.boundaryChartedSpace` (Boundary/Charts.lean:195), `TauCeti.isManifold_boundary` (Boundary/Charts.lean:321), `TauCeti.ConnectedSum` (ConnectedSum/Basic.lean:140), `TauCeti.ConnectedSum.orientation` (ConnectedSum/Orientation.lean:250, general model `I`), `TauCeti.OrientedConnectedSum` (Oriented.lean:143), `nonempty_diffeomorph_sphere` (Oriented.lean:295), `TauCeti.IsSolidTorusNeighborhood.framingNumber` (DehnSurgery/SeifertFraming.lean:466), `TauCeti.ballExterior` (Boundary/BallExterior.lean:85), `TauCeti.KnotCobordism` (KnotTheory/Cobordism.lean:149, knots only); Mathlib `singularHomologyFunctor`, `ModelWithCorners.boundary`, `HomotopyEquiv`, `ChartedSpace.sum`. No lasagna or blob declaration exists at the pins.
- Cross-roadmap citations resolved at the heads or on main: about 50. GlNLinkHomologyFunctoriality Conventions, §§0.2, 4.3, 6.2–6.3, 7.1–7.5, 8.1–8.3, 9.1, scope; EquivariantGlNLinkHomology §§1.1, 6.1, scope; EquivariantKhovanovHomology Conventions 4, §§5.3–5.4, Layer 7; SurfacesInFourManifolds §§1.2–1.3, 2.4, 3.1–3.4, 4.1–4.2, 5.1–5.2, 6.1–6.3, 7.2, scope; FourManifolds §1.4; GeometricTopology §§1.1–1.5, 1.7, 3.3, 4.1, 4.3; AlgebraicTopology Layers 2–3, §§6.3–6.4; DeRhamCohomologyAndDuality Layer 5; DifferentialGeometry Layer 5; KhovanovHomology §§5.4–5.5; AnnularKhovanovHomology §§7.3–7.4; KnottedSurfaceMovies §§1.1–1.2. All sections exist; two are cited for what they do not contain (R01, C03).
- Automatic checks: all passed. Dependency check output: `depcheck: 47 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message (the file declares nothing; no `sorry`, no `set_option`). There is no declaration for a `#check` comparison or a one-tactic probe. No headline is statable at the pins: no carrier for links in abstract 3-spheres, for surfaces in four-manifolds or for `KhR_N` on cobordisms exists.
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, KnottedSurfaceMovies, SurfacesInFourManifolds, EquivariantGlNLinkHomology (open), KhovanovHomology, GeometricTopology, FourManifolds (main). gl(N) functor in abstract 3-spheres: GlNLinkHomologyFunctoriality (consumed). Framed normalization and `w`: this roadmap. Normal Euler numbers: SurfacesInFourManifolds (consumed). Tangles in 3-manifolds rel boundary points: KnottedSurfaceMovies §1.1 (used here without citation, C06). Links in `S¹ × S²`: AnnularKhovanovHomology (not used). Framed-link handlebodies: FourManifolds §1.4 (consumed). Lasagna operad, modules and blob complex: this roadmap only.
- Downstream use: ball isomorphism `S₀^𝓗(B; L) ≅ 𝓗(∂B, L)` (overview and §4.1), 6 clauses: `𝓗` → §1.2 (balls, spheres, evaluation: GlNLinkHomologyFunctoriality §§8.1, 8.3; monoidality target `D₁ ♮ D₂` → no provider, R01); abstract 4-ball → Conventions 2; framed `L ⊂ ∂B` → Conventions 3; `S₀^𝓗` → §3.2; `ev` → §2.3; isomorphism → §4.1.
- Downstream use: `2g(Σ) ≥ s(X; [Σ]) + [Σ]·[Σ]` (overview, Ren–Willis Theorem 1.8), 6 clauses: `X` → Conventions 1; closed embedded `Σ` → SurfacesInFourManifolds §§1.2, 6.1; `g(Σ)` → GeometricTopology §1.7; `[Σ]`, `[Σ]·[Σ]` → SurfacesInFourManifolds §3.3; `s(X; α)` → §7.3 (§§1.4, 7.1–7.2; EquivariantKhovanovHomology §5.3); inequality → §7.4. Downstream use: `S₀^N(S² × D²) ≅ ℤ[A₁, …, A_{N−1}, A₀^{±1}]`, 5 clauses: `S² × D²` → FourManifolds §1.4, GeometricTopology §1.3; `KhR_N` over `ℤ` → §1.3; ring structure → §6.2; cabled formula → §5.2; gradings → §3.3. None can be written in Lean at the pins.

Source independence: 20 passages compared with 6 sources (rw, mn, mww, mww2, mww3, mw); none shared beyond formulas, standard terms and the forced list of operad axioms in §2.3. Largest share rw (Ren–Willis), 29 of about 108 named citations. Contents compared with rw (§§2.1–2.6, 3, 4.1–4.3, 5, 6): independent; only Layer 7 draws on one of its sections (§4), and the eight layers follow the dependency order of the targets.

Research link: Layers 2–5 build the skein lasagna modules of Morrison–Walker–Wedrich (2022) with the handle formulas of Manolescu–Neithalath (2022) and Manolescu–Walker–Wedrich (2023); Layer 7 is the Lee module and lasagna `s`-invariants with which Ren–Willis (2024 preprint) detect an exotic pair of knot traces. Rests on the README overview and rw §1.

## Not verifiable

- The README's statements about versions it does not cite (Manolescu–Neithalath v1, Manolescu–Walker–Wedrich v1, the numbering of Morrison–Walker–Wedrich v5): only the cited arXiv versions were read this round.
- Numbering in the journal versions (Geom. Topol., J. Reine Angew. Math., Adv. Math., Compos. Math., Algebr. Geom. Topol., Invent. Math.): not read; the README cites the arXiv versions explicitly.
- Ownership against open pull requests was checked for the roadmaps named in the overlap line; TanglesLongKnotsAndSatellites was opened only at its table of contents.

## Source issues

- **Misprint** in Manolescu–Walker–Wedrich, arXiv:2206.04616v2, at Remark 3.9, p. 13: the source says the final quotient is by `A₀ − 1` and `A₁` through `A_N`; it should be `A₁` through `A_{N−1}`, there being no generator `A_N`; affects nothing.
- **Misprint** in Manolescu–Walker–Wedrich, arXiv:2206.04616v2, at Example 3.8, p. 12: the source says the last generator of the ideal has index lower-case `n − 1`; it should be `N − 1`; affects nothing.
- **Error** in Manolescu–Neithalath, arXiv:2009.08520v2, at (6), §2.1, p. 4: the source says `KhR₂` in degree `(i, j)` is Khovanov homology in degree `(i, −j − 2w)` of the same link; it should be degree `(i, −j − w)` of the mirror (Ren–Willis (9)), as the `+1`-framed unknot shows; affects nothing.
- **Misprint** in Manolescu–Neithalath, arXiv:2009.08520v2, at Proposition 3.8, p. 9: the source says the summands are Khovanov homology `Kh` of the cables; it should be `KhR₂` (Ren–Willis, footnote 10); affects nothing.
- **Misprint** in Morrison–Walker–Wedrich, arXiv:1907.12194v3, at Remark 5.5, p. 22: the source says the module of a link that is not null-homologous is the empty set; it should be the zero module; affects nothing.

## For the human reviewers

- Ren–Willis (arXiv:2402.10452v3), the source with the largest share of locators (29 of about 108), and Morrison–Walker–Wedrich, *Invariants of surfaces* (arXiv:2401.06600v3), are cited in README References as arXiv preprints only; the other sources carry journal references.
