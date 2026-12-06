# Review of SurfacesInFourManifolds (pull request #3781 at 9760931)

**Verdict:** needs changes

**Summary.** Two statements in `Suggested.lean` cannot stand. The normal Euler number is a `def` whose body is `sorry`, and four theorems are stated about it. The neatening theorem is false as written: its isotopy conclusion requires the original map to already be a smooth embedding, and the README's own tangency Check says such a map is not one. This roadmap and KnottedSurfaceMovies cite each other as suppliers, so neither can merge first. The closed case of representability restates CharacteristicClasses C2.4a. Layers 1.1 and 2.1 rebuild two structures that the pinned Tau Ceti already provides for manifolds with boundary, while saying it lacks them. The orientation convention on `Y × [0, 1]` is unstated, and under the usual product orientation the boundary-orientation claim of 1.1 fails for three-dimensional `Y`. The summary and three Checks of 2.4 treat framings as positive, but 2.4 defines them as arbitrary bases. There are also six small corrections and four format notes. For the human reviewers: none of the cited texts could be read legally, including Hirsch, which carries most of the locators.

## R01 (P1) — `normalEulerNumber` is a `def` whose body is `sorry`, and four theorems are stated about it

A `sorry`'d definition makes every statement that mentions it unfalsifiable. An implementer of `normalEulerNumber_neg`, `normalEulerNumber_eq_of_smoothIsotopic`, `normalEulerNumber_eq_zero_of_coe_eq_core` and `normalEulerNumber_eq_zero_of_mapFundamentalClass_eq_zero` (lines 218, 224, 232, 251) is given no object to reason about. The definition at lines 210–212 is `... : ℤ := sorry`. It also fixes no dimension for `S`: the model `I` is arbitrary, and only `W` is forced to be four-dimensional, through `card_eq` in `TauCeti.Manifold.OrientationLift`. So even its intended body, a signed count of zeros of a transverse normal section, is not determined by the signature.

The smallest change is to delete the definition and the four theorems from `Suggested.lean`, keep them as README targets of 3.1 and 3.3, and say in the module docstring that the normal Euler number has no carrier at the pins. Its definition needs a transverse section, and the existence of one is itself a theorem. The null-homologous headline can still be stated with a carrier the file already has. The statement "if `oS.mapFundamentalClass … ⟨f, _⟩ = 0` then `∃ F : FramedSurface (𝓡 2) (𝓡 4) S W, F.core = ⇑f`" elaborates at the pins with the section's hypotheses. It is the "trivial normal bundle" half of the README's statement in 3.3.

## R02 (P1) — The neatening theorem is false as stated, because `TauCeti.SmoothIsotopy f g` forces `f` to be a smooth embedding

The theorem is meant to turn an embedding that may be tangent to the boundary into a neat one. Its conclusion includes `Nonempty (TauCeti.SmoothIsotopy f g)` (line 91). The structure `TauCeti.SmoothIsotopy` (TauCeti/Geometry/Manifold/SmoothIsotopy/Basic.lean) has a field requiring every time slice to be a `Manifold.IsSmoothEmbedding`, and its time-0 slice is `f`. The README's Check "Tangency" in 1.2 states that a curve tangent to the boundary is not a `Manifold.IsSmoothEmbedding`. That is correct for Mathlib's chart normal form `ImmersionAtProp` (Mathlib/Geometry/Manifold/Immersion.lean): in a boundary-preserving chart `ψ`, the normal form makes `y₀ ∘ ψ ∘ f` linear in the boundary coordinate of the source, while the chain rule gives it derivative `a · (x₀ ∘ f)′(0) = 0`.

A compact counterexample is `f : [0, 1] → EuclideanHalfSpace 2`, `f(t) = (t²(1 − t)², t)`. It is a topological embedding with derivative `(…, 1) ≠ 0`, and `f⁻¹(∂W) = {0, 1} = ∂S`. All hypotheses hold, and no `SmoothIsotopy f g` exists. The docstring's own example, the half-line `[0, ∞)`, is not compact and so does not even meet the hypotheses.

The smallest change: replace the clause with what the README describes, "through maps with these properties". That is a jointly smooth `F : C^∞⟮(𝓡∂ 1).prod (𝓡∂ (k + 1)), unitInterval × S; 𝓡∂ (n + 1), W⟯` with `F (0, ·) = f` and `F (1, ·) = g`, whose slices are topological embeddings with injective `mfderiv`, satisfy the boundary condition and fix `∂S`. Alternatively, drop the isotopy clause.

## R03 (P1) — This roadmap and KnottedSurfaceMovies cite each other as suppliers, so neither can merge first

Every roadmap must have a single direction of supply. The dependency check reports: `CYCLE through open pull requests: SurfacesInFourManifolds (#3781) cites KnottedSurfaceMovies; KnottedSurfaceMovies (#3921) cites SurfacesInFourManifolds (no merge order exists while all of these stand)`.

This README consumes KnottedSurfaceMovies Layer 2 in the movie corollary of 7.1 (lines 1119–1127), the *Needs:* line of 7.1 (line 1137), the Dependencies of Layer 7 and the supplier contract "From TauCetiRoadmap.KnottedSurfaceMovies" (lines 1317–1322). At its head, KnottedSurfaceMovies consumes this roadmap's §§1.1–1.3, 5.1–5.2 and 7.1 in its own contract "From TauCetiRoadmap.SurfacesInFourManifolds". The sentence "so the corollary introduces no cycle" (line 1127) holds item by item but not between roadmaps, and the merge order is set between roadmaps.

KnottedSurfaceMovies is the consumer, so the citation should go from this side. Keep `χ(Σ) = #minima − #saddles + #maxima`, which follows from 7.1's own Euler count with `χ(∂₀Σ) = 0` and needs no other roadmap. Leave the event-by-event movie description to KnottedSurfaceMovies: its §2.3 with `M = S³`, `E = ∅` already states it, as its own Check says. Remove the supplier contract and the *Needs:* and Dependencies mentions. Mention KnottedSurfaceMovies only as a consumer: under Downstream consumers and in the summary's sentence on movies (lines 47–49 and 58–61). Then rerun the dependency check.

## R04 (P2) — The closed case of representability restates CharacteristicClasses C2.4a, a roadmap on main

The same theorem now has two owners. CharacteristicClasses C2.4a on main proves the following: for an oriented compact boundaryless `M` of dimension `m + c`, `c ∈ {1, 2}`, every class of `H_m(M; ℤ)` is `i_*[N]` for a smoothly embedded oriented closed `N`. Its `Suggested.lean` declares this as `exists_isSmoothEmbedding_mapFundamentalClass_eq`, and AlgebraicTopology 8.13 states that C2.4a is where this theorem is owned. With `m = c = 2` that is this README's clause "for closed `W` and `L = ∅`, every class of `H₂(W; ℤ)` is the class of a closed oriented embedded surface" (6.1, lines 926–929) and its Lean form `exists_smoothEmbedding_mapFundamentalClass_eq` (line 272).

The Lean form also drops the orientation of `W`. The README's setting in 6.1 (W "compact oriented"), its route through Lefschetz duality, and C2.4a all use that orientation.

The smallest change: cite CharacteristicClasses C2.4a for the closed case in 6.1 and in the supplier contracts, and remove the declaration from `Suggested.lean`. The relative statement, with link boundary `[L]`, remains this roadmap's own. If the non-orientable generality is intended, it is a kept variant. It would need one clause saying how it differs and a route that does not use duality, such as an immersed oriented surface with its double points resolved.

## R05 (P2) — Layers 1.1 and 2.1 construct two structures the pinned Tau Ceti already has, and say it lacks them

This sends an implementer to rebuild library structures, and it gives `Suggested.lean` a false reason for leaving headlines unstated.

The first structure is the product. Line 164 says products `Y × [0, 1]` are spaces "for which no `𝓡∂ (n + 1)` structure exists in Mathlib or Tau Ceti". TauCeti/Geometry/Manifold/RegularValue/Scalar/Sublevel.lean provides `TauCeti.scalarRegularBandChartedSpace`, `TauCeti.isManifold_scalarRegularBand` and `TauCeti.boundary_scalarRegularBand`. For any smooth `f : M → ℝ` on a boundaryless manifold over a model of rank `n + 1`, with regular values `a < b`, the band `f⁻¹[a, b]` is a manifold over `𝓡∂ (n + 1)` whose boundary is the two levels. Its lower-face chart has inward coordinate `f − a` in slot `0`, which is the README's chart. Taking `Prod.snd` on `Y × ℝ`, where every value is regular, gives `Y × [0, 1]`. The sublevel versions in the same file give the disc product (`‖z‖² ≤ 1` in `Σ × ℝ²`) and the shell.

The second structure is the normal bundle. Lines 348–351 use `TauCeti.SmoothEmbedding.normalSpaceFiberBundle` "for boundaryless models" and build `ν_f` through the cylindrical extension. TauCeti/Geometry/Manifold/SmoothEmbedding/NormalSpace/VectorBundle/Basic.lean states that no boundarylessness is assumed, and it proves `normalSpaceContMDiffVectorBundle` for arbitrary models with corners. A neat embedding is a `Manifold.IsSmoothEmbedding`, so `TauCeti.SmoothEmbedding.ofIsSmoothEmbedding` puts it under that bundle directly.

The smallest change: cite these declarations in 1.1 and 2.1. In 1.1, keep as targets only the transport to the type `Y × Set.Icc 0 1` and its comparison with Mathlib's product structure, the product collar, stacking and the orientation statements. In 2.1, keep as targets only the boundary comparisons.

## R06 (P2) — The orientation of `Y × [0, 1]` is unstated, and under the usual product orientation the boundary claim of 1.1 is false for odd `n`

This sign is used by every boundary convention for link cobordisms. Layer 1.1 says "the product orientation of an oriented `Y` with `[0, 1]` induces `−Y` on `Y × {0}` and `Y` on `Y × {1}`", for every `n`. With `Y` first, `∂(Y × I) = (−1)ⁿ(Y × {1} − Y × {0})`. For `n = 1`, take the plane oriented by `(∂_y, ∂_t)`: the outward normal at `t = 0` is `−∂_t`, and `(−∂_t, ∂_y)` has determinant `+1`, so `Y × {0}` receives `+Y`. The same holds for `n = 3`, the case the roadmap uses.

Likewise, `D⁴` orients the shell by `(∂_r, frame of S³)`. That is `(−1)³` times the orientation with `S³` first, so "The orientation of `D⁴` restricts to the product orientation on the shell" (line 193) also needs the interval first. GeometricTopology 6.5 orients `L × [0, 1]` with `L` first and gets `∂ = L₀ ⊔ −L₁`. The Check "Identity" of 6.2 (lines 979–981) is consistent with that only if this roadmap's `L × [0, 1]` is oriented interval first. KhovanovHomology's slice convention, `dt(u) > 0` first, is interval first.

The smallest change is one sentence in Convention 5: `Y × [0, 1]` is oriented by `∂_t` followed by an oriented frame of `Y`, which is `(−1)ⁿ` times the product orientation. With that convention, 1.1, the shell statement and the Checks hold as written.

## R07 (P2) — 2.4 defines framings as arbitrary bases, but the summary and three Checks count them as if they were positive

As written, the headline classification is false. 2.4 defines a framing as "an ordered pair `(s₁, s₂)` of smooth sections of `ν_f` forming a basis of every fibre" (lines 429–431), and it states the torsor only for positive framings. The summary (lines 17–19) says the homotopy classes of framings form a torsor under `H¹(S; ℤ)`. The Checks "Discs", "Sphere" and "Higher dimension" (lines 476, 482–483, 485–486) each say a single class.

Take `S² × {pt} ⊂ S² × S²`. The framings `(e₁, e₂)` and `(e₁, −e₂)` differ by a change of frame of determinant `−1` at every point. That determinant is continuous and never zero, so they are not homotopic. That gives two classes, although `H¹(S²; ℤ) = 0`. The same happens for the disc.

The smallest change is to write "positive framings" in the summary and in those three Checks, or to build positivity into the definition of a framing in 2.4.

## C01 — Seven declarations in `Suggested.lean` ask an implementer for nothing

`toSmoothSliceSurface`, `FramedSurface.reflectSecond`, `FramedSurface.reverse` and `FramedSurface.ofProd` (lines 129, 189, 195, 200) are definitions that no stated theorem uses, and the file keeps definitions only to make a headline statable. `toSmoothSliceSurface` copies the fields of `IsNeatEmbedding` into `TauCeti.SmoothSliceSurface`.

`FramedSurface.disjoint_range_parallelCopy` (line 183) closes in a three-line term from injectivity of the tube: `Set.disjoint_left.2` with `F.tube.isEmbedding.injective`. That term elaborates at the pins. `mapFundamentalClass_parallelCopy` (line 262) is `TauCeti.HomologicalOrientation.mapFundamentalClass_eq_of_homotopic` applied to the straight-line homotopy `t ↦ F.parallelCopy (t • p)`.

Would you mark these as sanity checks, or move them to the README as Checks and targets?

## C02 — `NeatIsotopy.exists_diffeotopy` asserts only the endpoint, while its docstring and the README call it the trace

The conclusion is `∀ x, Φ.final (f x) = g x` (line 113). The summary says "the trace of a diffeotopy", and 5.2 and the docstring say "the restriction". Either add the trace clause, `∀ t x, Φ (t, f x) = F (σ t, x)` for a reparametrisation `σ` (as in Tau Ceti's `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq`), or reword the README to say "carries `f` to `g`".

## C03 — Two reasons the module docstring gives for unstated headlines are refuted by the pins

The docstring says framings are not statable partly because `TauCeti.SmoothEmbedding.normalSpaceFiberBundle` "is for boundaryless models" (lines 30–33). It also says Morse position is not statable because its ambient structure "is itself a README target" (lines 42–43). The first is contradicted by the bundle file (R05). The second is contradicted by `TauCeti.scalarRegularBandChartedSpace`, and `TauCeti.IsMorse` exists at the pin. Either state these headlines against those carriers, or give the carrier that is actually missing, for instance homotopy classes of framings.

## C04 — Most locators name a topic, not a theorem

Hirsch is cited seven times by topic only (lines 37, 235, 301, 382, 848, 999, 1104), and Rolfsen once (line 639). The H¹-torsor classification, the linking formula of 3.2, the self-intersection formula of 3.3 and relative representability have no external locator at all. Please add chapter, section and theorem numbers. Other texts in the project point to Hirsch Chapter 4, Theorem 6.5 for the uniqueness of tubes (GeometricTopology 1.5) and to Hirsch Chapter 8, §1 for isotopies (Tau Ceti's `SmoothIsotopy` file).

## C05 — The degree-`d` illustration in 3.2 fails for negative `d`

"The boundary section `z ↦ z^d` extends by `z ↦ z^d`, with one zero of sign `d`" (lines 575–576). For `d < 0`, `z^d` has a pole at `0`. For `|d| ≥ 2`, the zero is not transverse: it has local index `d`, and a perturbation splits it into `|d|` transverse zeros of sign `sign d`. Use `z̄^{−d}` for `d < 0`, and "index" in place of "sign".

## C06 — Relative homology and the connecting map have no named provider

3.3 and 6.1 use `H₂(W, ∂W; ℤ)`, `H₂(W, L; ℤ)` and the connecting map to `H₁`, but their *Needs:* lines name no source for them. Name the native relative singular homology on `TopPair` that AlgebraicTopology 2.1 and 2.4 consume, or those sections themselves.

## N01 — The imports of `Suggested.lean` are not `import Mathlib` followed by the Tau Ceti modules used

The file imports `Mathlib.Analysis.InnerProductSpace.Projection.Reflection` (line 1) in place of `import Mathlib`.

## N02 — The README gives the pull-request number of KnottedSurfaceMovies four times

Lines 58, 1121, 1199 and 1319 say "open as TauCetiRoadmap PR 3921". Cite the roadmap and its section only.

## N03 — The file elaborates with a warning that is not `sorry`

Line 178: unused section variables `[FiniteDimensional ℝ E] [FiniteDimensional ℝ E']` in `FramedSurface.continuous_parallelCopy`. An `omit … in` clears it.

## N04 — The Lean file's framing and layer order

The docstring presents "suggested forms" to "converge on names and signatures". The expected form is "<title>: target signatures", stating the headline theorems. The section comments put Layer 6 before Layers 2–4.

## Questions for the author

- Is the closed-surface representability statement meant to hold without an orientation of `W`? The answer decides between citing CharacteristicClasses C2.4a outright and keeping a stated variant (R04). The Lean form and the README's setting disagree, and the cited Gompf–Stipsicz proposition could not be read.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 boundary orientation of `Y × I` | `Y = ℝ`, `Y = S³`; `Y`-first vs interval-first | `(−∂_t, ∂_y)` det `+1` ⇒ `+Y` at `t = 0`; interval-first ⇒ `−Y`; general sign `(−1)ⁿ` | fails for odd `n` with `Y` first | R06 |
| 1.1 shell orientation | `D⁴` shell, frame `(∂_r, S³)` | `D⁴` gives `(∂_t, S³)`; `S³`-first is `(−1)³` times it | holds only interval-first | R06 |
| 1.1 "no `𝓡∂ (n+1)` structure at the pins" | `Prod.snd` on `Y × ℝ`, values 0, 1 | band structure exists, boundary `f⁻¹{0, 1}`, slot-0 coordinate `f − a` | claim false | R05 |
| 1.2 `IsNeatEmbedding` | flat disc in `D⁴`; `t ↦ (t², t)`; `[0,1] ⊂ [0,2]` | disc transverse; tangent: `(x₀∘f)′(0) = 0`; inclusion sends `1` to the interior | separates all three | none |
| 1.2 transversality (Lean) | normal form `ψ∘f∘φ⁻¹ = L(·, 0)` | `y₀ ∘ L(u, 0) = c·u₀`, `c > 0` ⇒ derivative `≠ 0`; maximal-atlas chart compatible with `chartAt` | true | none |
| 1.2 neatening (Lean) | `f(t) = (t²(1−t)², t)` on `[0, 1]` | hypotheses hold; `SmoothIsotopy` needs `IsSmoothEmbedding f`, but `(x₀∘f)′(0) = 0` | false | R02 |
| 2.3 normal orientation | `S × {0} ⊂ S × ℝ²`; reverse `S`, `W`, both | standard `ℝ²`, `(e₁, e₂)` positive; one reversal flips, both keep | true | none |
| 2.4 torsor (summary, Checks) | `S² × {pt} ⊂ S² × S²`, disc | `(e₁,e₂)` vs `(e₁,−e₂)`: det `−1` ⇒ 2 classes; `H¹ = 0` predicts 1 | true only for positive framings | R07 |
| 2.4 torus framings | `g = e^{i(aα+bβ)}` | class `(a, b) ∈ ℤ²`; `(0, 0)` is the product framing | true | none |
| 2.4 higher dimension | `ℂP^{m−1} ⊂ ℂP^m` | `k = 2m − 3`, rank 2, `e(O(1))` generator ⇒ no framing | true | none |
| 3.1 normal Euler Checks | Δ, antidiagonal, line, conic, `ℝP² ⊂ S⁴` | `(A+B)² = 2`, `(A−B)² = −2`, `1`, `4`, `e ≡ 0 mod 2`, `±2` | true | none |
| 3.1 `normalEulerNumber` (Lean) | body; model of `S` | `sorry`; `I` arbitrary, only `W` forced to rank 4 | `sorry`'d data | R01 |
| 3.3 null-homologous ⇒ `e = 0`, trivial bundle | `Σ₁ ⊔ Σ₂`, `a₁ + a₂ = 0`; non-compact `W` | `e(Σᵢ) = ⟨uᵢ, −aⱼ⟩ = 0` each; Thom class in `H²(W, W∖Σ)` needs no compactness | true | R01 (Lean only) |
| 3.2 relative Euler number = linking | flat disc, framing `n`; Hopf annulus | `e = n = lk(U, Uⁿ)`; Seifert `0+0+2 = 2`; surface framing `−1, −1`, sum `−2`, `e = 0` | true | none |
| 3.2 degree-`d` illustration | `d = −1`, `d = 2` | `z⁻¹` undefined at 0; `z²` zero of index 2, not transverse | false for `d < 0` | C05 |
| 3.3 Hopf discs, `ℂP²` | `{z₁=0}`, `{z₂=0}`; degree `d` | sign `+1` = `lk +1`; `e = d²`; null-homologous ⇔ `d = 0` | true | none |
| 3.4 Euler bookkeeping | pants ∪ reverse; `2j` tori; `2j` spheres | `−1−1 = −2`, `g = 0+0+2−1 = 1`; `χ = 0`; `χ = 4j` | true | none |
| 4.1 push-off signs | zero `x` of `s` | frame `(e₁, e₂, e₁+ds e₁, e₂+ds e₂)` ⇒ sign `= sign det ds` | consistent with Conventions 6, 8 | none |
| 4.2 parallel copies | `S² × {pt}`, same and opposite signs | classes `2A` and `0`; `χ = 2jχ(Σ)` | true | C01 (Lean) |
| 4.3 product and twisted framings | `g = e^{iα}`, `p ≠ 0` | copy `{(x, g(x)p)}`, projects to circle of radius `|p|` | true | none |
| 5.1 `NeatIsotopy` | rotation of flat disc | boundary circle moves ⇒ not constant near `∂S` | excluded, as intended | none |
| 5.2 isotopy extension (Lean) | compact `S`, moving set `S∖U` | compact image in `int W` ⇒ `Φ` fixes `∂W` and `f(U)`; endpoint only | true, weaker than "trace" | C02 |
| 5.3 invariants not complete | unknotted `S²` vs spun trefoil | both `e = 0`, null-homologous; `π₁ = ℤ` vs trefoil group | true | none |
| 6.1 closed representability (Lean) | `W = ∅`; `ℂP²`; non-orientable `W` | `a = 0` ⇒ empty `Sig`; line generates; Lean drops orientation | restates CC C2.4a | R04 |
| 6.1 relative Check | `(D⁴, U)` | `H₂(D⁴, U) ≅ H₁(U) = ℤ`, flat disc | true | C06 |
| 6.2 cylinder conventions | `L × [0,1]` in KH and in GT 6.5 | KH `−L ⊔ L` (interval first); GT `L ⊔ −L` (`L` first) | consistent only interval first | R06 |
| 6.3 gluing `χ` | `D³/D²`, `D⁵/D³` doubles | `1+1−0 = 2 = χ(S²)`; `1+1−2 = 0 = χ(S³)` | true | none |
| 6.3 orientation of `ψ` | `(D⁴, D)` glued by identity | orientation-preserving gluing not compatibly orientable | true | none |
| 7.1 Morse count | torus movie; `S²` in `S⁴ × I` | `1−2+1 = 0`; `c₀ = c₂ = 1`, `χ = 2` | true | R03 (corollary) |
| 7.2 capped cobordism | flat disc minus small ball | birth then product, one minimum, `χ = 1` | true | none |
| Headline: isotopy extension | translation of `ℝ² × 0` in `ℝ⁴` | realised by translating `ℝ⁴`, never with compact support | Check true | none |

- Downstream use: FourDimensionalTorusSurgery's "normal bundle of an oriented torus is trivial iff `e = 0`; framings an `H¹(T²; ℤ)` torsor", 7 clauses: surface and embedding → `TauCeti.SmoothEmbedding`; orientation of `W` → `TauCeti.Manifold.Orientation`; `ν_f` → `TauCeti.SmoothEmbedding.normalSpaceContMDiffVectorBundle`; `e` → 3.1 (no Lean carrier: R01); framing → 2.4 / `FramedSurface`; torsor → 2.4 with AlgebraicTopology 8.10; criterion → 2.4 with CharacteristicClasses 2.2.
- Downstream use: SkeinLasagnaModules' "every `α ∈ H₂(W, L)` with `∂α = [L]` is the class of a surface bounded by `L`", 6 clauses: compact oriented `W` → Tau Ceti manifold over `𝓡∂ 4` and orientation; `L` → `TauCeti.SmoothLinkEmbedding` on `TauCeti.boundaryChartedSpace`; `H₂(W, L)` and `∂` → native `TopPair` homology (unnamed: C06); surface bounded by `L` → 6.1; relative class → 3.3 with AlgebraicTopology 6.3; existence → 6.1 route.
- Downstream use: KnottedSurfaceMovies' Morse position in `Y × [0, 1]`, 6 clauses: ambient → 1.1 (pinned band structure: R05); neat → 1.2; product collar → 1.1, 1.3; isotopy rel boundary → 5.1 `NeatIsotopy`; Morse function on a triad → GeometricTopology 1.3.1; distinct critical values → GeometricTopology 1.3.1.
- Source locators checked against the text: 0 of 10 (none of the four sources readable). The 15 sampled sections carry 5 external locators (1.2, 5.2, 6.1, 6.3, 7.1).
- Library declarations opened at the pins: Mathlib `ImmersionAtProp` and `IsImmersionAt` (Geometry/Manifold/Immersion.lean), `IsSmoothEmbedding` (Geometry/Manifold/SmoothEmbedding.lean), `EuclideanHalfSpace` (Geometry/Manifold/Instances/Real.lean). Tau Ceti: `SmoothIsotopy`, `SmoothIsotopic`, `SmoothIsotopy.exists_diffeotopy_apply_eq`, `Manifold.Orientation`, `OrientationLift`, `HomologicalOrientation`, `mapFundamentalClass`, `mapFundamentalClass_eq_of_homotopic`, the band and sublevel structures, `normalSpaceFiberBundle`, `normalSpaceContMDiffVectorBundle`, `eulerClass`, `IsThomClass`. All 48 `TauCeti.*` names in the README exist.
- Cross-roadmap citations resolved: GeometricTopology 1.1, 1.2, 1.3, 1.3.1, 1.4, 1.5, 1.7, 2.1, 3.3, 4.1, 4.3, 6.1, 6.5, 11.3; KhovanovHomology 7.1–7.6; CharacteristicClasses C2.1–C2.4 (and C2.4a found); AlgebraicTopology 6.3, 6.4, 8.9, 8.10, 8.13; TangentialBordism 2.1; DifferentialGeometry 2, 3, 5.1, 5.5b; FourManifolds Conventions and 3.2, all on main. KnottedSurfaceMovies 2.1–2.3 at its head. All exist.
- Automatic checks: dependency check prints the CYCLE line quoted in R03 (`depcheck: 50 roadmaps, 247 edges, 1 problem(s)`). Targeted elaboration with `lake env lean` exits 0, with 11 `sorry` warnings and 1 unused-section-variable warning (N03).
- `#check @` of all 21 declarations, elaborated together: the types match the README, except `normalEulerNumber` (`S` of any dimension), the neatening isotopy (R02) and the closed representability statement (no orientation of `W`). `FramedSurface`, `parallelCopy`, `core`, `reverse` and `ofProd` lose `[FiniteDimensional ℝ E]`. That is harmless, since no stated theorem depends on it. Nothing in the pull request's files was changed.
- Overlap check: read KnottedSurfaceMovies, FourDimensionalTorusSurgery, SkeinLasagnaModules, TanglesLongKnotsAndSatellites and GeometricTopology at its open head; GeometricTopology, KhovanovHomology, FourManifolds, CharacteristicClasses, AlgebraicTopology and TangentialBordism on main. Shared: the movie description of surfaces in `S³ × I` (owner KnottedSurfaceMovies §2.3, cited here, giving the cycle of R03) and closed representability (owner CharacteristicClasses C2.4a, R04). Nothing else is shared.
- Source independence: 0 passages compared, with 0 sources (no cited text readable); largest share Hirsch 1976, 7 of 10 locators; Hirsch's contents not read, so not tested. The layer order is the one the dependencies in "How to read the build" force.
- Research link: the targets are prerequisites of the SkeinLasagnaModules and FourDimensionalTorusSurgery roadmaps and of KnottedSurfaceMovies' movie theorems. The README also cites Massey 1969 (Whitney's conjecture on normal Euler numbers) and Gompf–Stipsicz 1999, Proposition 1.2.3. This line rests on the README alone.

## Not verifiable

- Hirsch, *Differential Topology* (1976): the DOI 10.1007/978-1-4684-9449-5 resolves only to a paywalled publisher page, and its contents page redirects to an authorisation server.
- Gompf–Stipsicz, *4-Manifolds and Kirby Calculus*, Proposition 1.2.3: the DOI 10.1090/gsm/020 returns HTTP 403 from ams.org.
- Rolfsen, *Knots and Links*: the sources service found no legal copy.
- Massey, *Proof of a conjecture of Whitney*, §2: the DOI resolves to msp.org, a host the sources service does not classify.

## Source issues

- none

## For the human reviewers

- Not tested: Hirsch 1976, which carries 7 of the 10 locators, could not be read and neither could its contents page, so the wording and arrangement checks were not run against it. No cited text was readable at all.
- Licence: Massey 1969 (Pacific J. Math. 31) is on the publisher's archive at msp.org, which the sources service does not classify. Whether that host is an open archive is for a human to decide.
