<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27376#issuecomment-7506912272 -->
Red team round 2 pass b (claude) of 5d5fb62

Verdict: needs_changes

**Source independence:** 20 passages compared with 5 sources (Abramovich–Matsuki–Rashid Definitions 2.2, 4.2, Propositions 4.4, 4.7, Proposition-Definition 4.6, Lemma 4.8, Theorems 4.5, 5.1; Włodarczyk 2009 §4.2, Definition 4.4.1, Lemmas 3.6.2, 4.5.3, §4.6; Abramovich–Temkin §3.2 (6), Lemmas 3.3.1, 3.4.2, 3.5.1; Matsuki items 2, 3; Rohrer, introduction), none shared beyond formulas and the six cones of the example in Matsuki's item 3, which the example forces; largest share amr1999, 31 of 100 source citations; contents compared with amr1999 (§§2–8): independent. Its §§2–3 are merged in Layer 2, its Theorem 4.5 is in Layer 1, its §5 is replaced by the route of Włodarczyk 2009 §4, Layers 0, 1 and 5 have no section there, and the order of Layers 2, 3, 4, 6 is forced by the *Needs:* lines of 3.1 (2.2, 2.3), 4.5 (3.3) and 6.1 (3.2, 5.2–5.4).

**Research link:** Layers 6 and 7 are the combinatorial theorems behind weak factorization of birational maps (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003, 2009) and its functorial form for qe schemes (Abramovich–Temkin 2019, Lemmas 3.4.2 and 3.5.1); strong factorization stays open (Da Silva–Karu 2011). Rests on the README and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) With the repair of 3.6, Layer 3 needs Layer 6 and Layer 6 needs Layer 3, and the README's prerequisites of 3.6 no longer agree with the plan's

   An implementer who builds layer by layer, as "How to read the build" describes, cannot finish Layer
   3 before Layer 6 nor Layer 6 before Layer 3. The route of 3.6 for an arbitrary support (lines
   621–625) uses 6.2 (i); its *Needs:* line says "for any support 3.4, 6.2", and the Dependencies of
   Layer 3 (line 664) say "6.2 for 3.6 on an arbitrary support"; the Dependencies of Layer 6 (line
   1001) say "Layers 0, 3 and 5", because 6.1 needs 3.2. The item graph has no cycle (6.2 → 6.1 →
   5.4 → 4.5 → 3.3 → 3.2, none of which uses 3.6), so no result is unsupported; the cycle is between
   the layers. `packages/ToricWeakFactorization/design/plan.json` still gives 3.6 the prerequisites
   1.1, 1.4, 2.2, 2.5, 3.3, 3.4, 3.5 only, so the README and the plan now state different prerequisites
   for the same target.

   Either of two repairs removes the cycle. (a) A route inside Layers 1–3, with the plan's
   prerequisites and 1.3: complete both fans to simplicial complete fans (1.1); build the cut between
   the completions, which covers the region by the argument 3.6 already gives for complete support,
   and make it simplicial; for each hyperplane `H` spanned by a facet of an n-dimensional cone of the
   completion of the first fan, star subdivide at the lattice point where a two-dimensional cone
   `⟨a, b⟩` with `ℓ(π(a)) > 0 > ℓ(π(b))` meets `π⁻¹(H)`: the new ray has `ℓ ∘ π = 0`, so no new cut
   cone appears and the number of cut cones drops by one at each step. By the argument of 1.3 every
   cone then projects into a cone of the completed first fan, so the cones projecting into the common
   support form a subfan with support the part of the cobordism over it, a cobordism between iterated
   star subdivisions of the two given fans. Then 1.4, 3.5, 3.4, 2.5 and 3.3 as in the present route.
   On the orthant witness of the Check: with the eight orthants as completion, the cone ω lies in the
   region and its projection straddles `x₃ = 0`; the star subdivision at `(1,1,0,0)` replaces it by
   `⟨(1,1,1,0), (1,1,0,0)⟩` and `⟨(1,1,0,0), (1,1,−1,0)⟩`, the first over the orthant, and the cones
   over the orthant then cover the region over it. (b) Keep 3.6 in Layer 3 for complete support and
   state the case of an arbitrary support after 6.2, in Layer 6, with the route the README now has.
   Under (a) the plan needs no change beyond the prerequisite 1.3; under (b) the statement of the
   plan's target 3.6 changes, which the author may not want.

One finding (P2), one small correction, one format note. Every finding of round 1 is repaired at this
head. No statement of `Suggested.lean` and no Check was found false. The finding is a dependency
defect that the repair of 3.6 introduced: the mathematics of 3.6 is sound, but Layer 3 and Layer 6
now need each other.

## Round 1 findings at this head

| Round 1 remark | State | Witness at this head (`packages/ToricWeakFactorization/README.md`) |
|---|---|---|
| pass a, F01 (3.6 cuts a cobordism out of an arbitrary completion) | repaired; the repair introduces S01 | 3.6, lines 610–625: the cut is kept "when the support is all of V", with the covering argument ("a cone with a point p strictly between the levels and a point q outside the region meets a level at a point r of the open segment …"); "For an arbitrary common support the cut need not cover the region"; the new route goes through §8.3 of the supplier, 6.2 (i) and 3.4. The orthant Check (lines 631–635) was recomputed, see the table. |
| pass a, F02 and pass b, F01 (the five types of 4.1) | repaired | 4.1, lines 678–686: "(1) both equal n and `k, l ≥ 2`; (2) both equal n, one of k, l is 1 and the other at least 2; (3) only one of them equals n, and there are at least two rays of that sign; (4) both equal n and `k = l = 1`; (5) only one of them equals n, and there is a single ray of that sign", with the sign rule. Compared with the list after Definition 4.2.1 (wlodarczyk2009 lines 1170–1184): same types and signs, the two misprinted cases read as the README says. |
| pass b, F02 and pass a, C01 (3.3 composes closed stars) | repaired | 3.2, lines 523–524: "`St(δ) ∪ ∂₋Σ` is a simplicial cobordism between Δ₋ and Δ₋° whose only circuit is δ, its intersection with Σ° is its upper boundary"; 3.3, lines 555–568: the one-circuit case with its own argument, then the composite of the pieces `St(δ_j) ∪ ∂₋Σ_{≥j}`. Both arguments were followed step by step (table). |
| pass a, C02 (3.7 is an existence statement) | repaired | 3.7, lines 642–646: "by 6.2 (i) both sides hold whenever the supports are equal; the content of the equivalence lies in its two constructions … a chain of length at most 2m". |
| pass a, C03 and pass b, C01 (0.1, "joined to nothing") | repaired | 0.1, lines 143–144: "no elementary step starts or ends at it and a chain joins it only to itself". |
| pass a, C04 (2.2, reflected cobordism) | repaired | 2.2, lines 393–395: "the image of a cobordism Σ between Δ₋ and Δ₊ under `t ↦ −t` is a cobordism between Δ₊ and Δ₋". |
| pass b, C02 (De Concini–Procesi without locator) | repaired | 1.3, lines 275–277: "the lemma eliminating the indeterminacy of an equivariant birational map of smooth complete toric varieties by blowing up orbit closures of codimension two". |
| pass b, C03 (four headlines against six) | repaired (applied differently, acceptable) | Module docstring of `Suggested.lean`, lines 19–35: the four Summary headlines are listed apart from "the two deep results of Layer 1". |
| pass b, C04 (2.2, fourth bullet) | repaired | 2.2, lines 398–400: "So the relative interior of τ consists of lowest and of highest points of `|Σ|`, which by the support condition lie in `|∂₋Σ|` and in `|∂₊Σ|`". |
| pass b, C05 (`hsupp` redundant) | repaired | `Suggested.lean`, lines 228–233: the theorem has only `hΔ`, `hΔ'`; both sides still force equal supports (table). |
| pass a, N01; pass a, N02 and pass b, N01; pass b, N02; pass b, N03 | repaired | References carry "numbering of arXiv:…"; 1.2 "This route is the roadmap's own"; 4.5 "and the route is that of"; 2.3 cites "Definition 3.4.1, Lemma 3.4.2, Corollary 3.4.4 and the fan statement of Lemma 3.4.5"; the second Check of 4.1 is the type (1) cone. |
| pass a, N03 (Hu's Lemma 4.1) | disputed by the repair; not held | Not reopened in this pass. |

## C01 — In 7.3 the lattice condition on a common subdivision reads as a condition on the wrong cone

In 7.3 (lines 1072–1073) each morphism of a common subdivision is asked to map "the lattice of
every cell of Z isomorphically onto the lattice of the cell of its image cone". A reader can take
"the cell of its image cone" for the cell of Δ that contains the image, whose lattice has larger
rank whenever the image is not a whole cell, and then no proper subdivision satisfies the
condition. The characterization cited, ConeComplexesAndSubdivisions §2.1, first item, says "maps
the lattice of each cell isomorphically onto the lattice of its image cone", the image cone being
the image of the cell with the lattice it has inside the target cell. Use that wording, for
example "onto the lattice of its image, taken in the lattice of the cell of Δ containing it". The
quadrant subdivided at `(1,1)` is a common subdivision of the quadrant with itself under the
corrected sentence, as it should be.

## N01 — The box point of 4.4 has to be nonzero in its first use as well

In 4.4 (line 731) "a box point w of `π(τ)`" includes 0 in the supplier's definition
(ConeComplexesAndSubdivisions §3.1: 0 is the only box point of a regular cone), and the star
subdivision at `v = (π|τ)⁻¹(0) = 0` is not defined; the second half of the same item says "nonzero
box point". Say "nonzero" in both places.

## The pass: declarations of `Suggested.lean`

The file has no `variable` line; every declaration carries `{N V} [AddCommGroup N] [AddCommGroup V]
[Module ℝ V] {i : N →+ V}` (or `{V}`, `{W}` alone) in its own signature. The elaborated types of
the 23 declarations were compared with the README statements: none lost a binder, and the only
change since round 1 is the dropped hypothesis of the 3.7 theorem. No Lean was run in this pass. The
lattice hypothesis is in scope through the field `lattice` of `TauCeti.Toric.Fan`
(`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`); `TauCeti.Toric.Fan.IsSubdivision` is the
structure with fields `exists_cone_le` and `support_eq`, with no further condition.

| Declaration | README | Instances tried and values computed | Result |
|---|---|---|---|
| `IsRegularStarSubdivision`, `IsElementaryStep` | 0.1 | empty fan: no σ in the cones, and a fan with `Φ = Φ′*σ` has nonempty support, so the empty fan is related to nothing; `2 ≤ finrank` excludes `σ = ⊥` and rays | agrees |
| `IsProjectiveSubdivision` | Conv., 0.2 | quadrant at `(1,1)`: `ψ = −min(a,b)` linear on both cones, convex, `ψ(e₁+e₂) = −1 ≠ 0`; `ψ = 0` fails at `e₁, e₂`; compared clause by clause with the supplier's `IsProjective` | agrees |
| `IsAbsolutelyProjective` | Conv. | rank 0, fan `{0}`: `ψ = 0`, the only pair is `(0,0)`; fan of `ℙ¹`: `ψ = |x|`, `ψ(1 + (−1)) = 0 ≠ 2` | agrees |
| `exists_regularStarSubdivisions_forall_le` | 1.3 | Φ empty: `l = 0`; Φ one ray `(1,1)`, Ψ the quadrant fan: `l = 0`; `ℙ²` under `ℙ¹ × ℙ¹`: two steps, new rays `(−1,0)`, `(0,−1)`, five maximal cones each in a quadrant; a hyperplane of the completion may cut cones of Φ only, never needs Ψ regular | true as typed |
| `exists_regularStarSubdivisions_isAbsolutelyProjective` | 1.4 | rank 0: `l = 0`; route: `Φ_k ⊑ Φ′ ⊑ Φ`, cancellation needs `Φ′ ⊑ Φ`, which the supplier's refinement gives | true as typed, given WeilConjectures §6.3 |
| `liftLattice` | Conv. | `i.prodMap (Int.castAddHom ℝ)`, an integral lattice by `TauCeti.Toric.IsIntegralLattice.prod` (statement read at the pin: `IsIntegralLattice (i.prodMap i')`) | real body |
| `IsPiStrictlyConvex`, `IsPiIndependent`, `IsCircuit` | 2.1 | `ℝ_{≥0}v₀`: `x = y = v₀` have `x.1 = −y.1 = 0`, fails; `⟨(1,0),(1,1)⟩`: `v₀ = (1,1) − (1,0)` in the span, rays independent, a circuit; injectivity of π on a cone and on its span are equivalent (a cone has interior in its span) | agrees with Abramovich–Matsuki–Rashid, Definition 3.1 |
| `supportOf`, `lowerBoundary`, `upperBoundary` | 2.2 | a face of a cone of the lower boundary has all its points lowest, so the boundary is closed under faces by definition; `p = 0`: `−εv₀` lies in no π-strictly convex cone, so `⊥` is in both boundaries of a nonempty fan | agrees |
| `IsCobordism` | 2.2 | empty Θ between empty fans: all fields hold; Δm empty and Δp `= {⊥}`: `bijOn_upper` gives a cone, then `⊥` is in the lower boundary, `bijOn_lower` fails, so no cobordism; uniqueness of lowest points: with `a′ ≤ q < a ≤ b`, `mem_support_iff` puts `a − ε` in the support, against `a` in the lower boundary | agrees with (2.2.1)–(2.2.3) |
| `IsPiNonsingular` | 2.1 | cone of 2.3: face over `⟨e₁,(1,2)⟩`, determinant 2, fails; `ℤ³` circuit: determinants `1, −1, −1, 1` | agrees |
| `closedStar`, `CircuitEdge`, `IsCollapsible` | 3.1 | no loop: `p + εv₀ ∉ |St(δ)|` and `p + εv₀ ∈ |St(δ)|` cannot both hold; `ℙ²` example: over `⟨v₁,v₂⟩` the pieces are `{0 ≤ t ≤ a}` (in `St(δ₁)`) and `{a ≤ t ≤ a+b}` (in `St(δ₂)`), edge `δ₁ → δ₂` across `t = a`; likewise `2 → 3`, `3 → 1` | agrees with Definition 4.2 |
| `reflTransGen_isElementaryStep_iff_exists_cobordism` | 3.7 | `Δ = Δ′`: reflexivity and `Δ × {0}`; supports unequal: no chain (a step along σ ≠ ⊥ keeps the support) and no cobordism (previous rows); circuits with no ray of one sign are excluded by π-strict convexity, so every collapse is 0, 1 or 2 steps | true as typed |
| `starCones` | 4.5 | x outside the support: the second set is empty and the first is S; quadrant at `(1,1)`: the two cones `⟨e₁,(1,1)⟩`, `⟨(1,1),e₂⟩` and their faces | agrees with the supplier's |
| `exists_piNonsingular_starSubdivisions` | 4.5 | cobordism of 2.3 at `(2,2,1) = (e₁,0) + ((1,2),1)`: cones `⟨(e₁,0),(e₂,0),(2,2,1)⟩`, `⟨(2,2,1),(e₂,0),((1,2),1)⟩`; projected rays `e₁, e₂, (1,1), (1,2)`, the five two-dimensional faces have determinants `1, 1, −1, 1, −1`; the kept cones are the independent ones with regular projection, which contain no centre | true as typed |
| `exists_chain_of_isProjectiveSubdivision` | 6.1 | `Δ₁ = Δ₀`: `l = 0`; Δ₀ empty: Δ₁ empty; middle fan of a collapse is a star subdivision of a projective subdivision, projective by composition | true as typed |
| `exists_chain_of_support_eq` | 6.2 | `Δ = Δ′`: `l = 0`, `k = 0`; `ℙ²`, `ℙ¹ × ℙ¹`: Z with five rays, 2 + 1 steps, `k = 2`; ray counts 3 and 4 force odd length, and `(−1,−1)` survives every single step from `ℙ²` | true as typed |

## The pass: README targets

| Target | Instances tried and values computed | Result |
|---|---|---|
| 0.3 | `E ∩ C = E ∩ (C ∩ C′)`, a face of E; inside one cone of D the subdivision D′ is a fan, so the argument holds for generalized complexes | sound |
| 0.4 | rays `e₁,(1,1),(1,2),e₂`: determinants `1, 1, 1`; `W₂ ⊑ W₁ ⊑ Δ′` for the cancellation | sound |
| 1.2 | `⟨(1,2),(0,−1)⟩`: values `2, −1`, then `(1,1)` with 1, then `(1,0)` with 0; orthant, `ℓ = (2,−1,−2)`: step along `⟨e₁,e₂⟩` adds `(1,1,0)` with `ℓ = 1`, cut cones through `e₃` go from 1 to 2 | sound |
| 1.3 | straddling argument followed with `y` off the `H_j` not containing the span; trace of `|Ψ|` on a cone of the completion | sound |
| 2.3, 2.4 | `((1,2),1) − (e₁,0) − 2(e₂,0) = v₀`; `(v₃,1) + (v₄,1) − (v₁,0) − (v₂,0) = 2v₀`; `det(v₁,v₃,v₄) = −1`; one positive ray gives a subdivision, one negative ray an assembling | sound; agrees with Włodarczyk 2009, Lemma 3.6.2 and Corollary 3.6.3 |
| 2.5 | `Σ₁ = Σ₂ = Δ × {0}`: union is the same cobordism; a cone of Σ₂ lowest in the union lies in `∂₋Σ₂ = ∂₊Σ₁`, hence in `∂₋Σ₁` | sound |
| 3.3, one circuit | two cones through δ over one point x: the points differ by a multiple of `v₀ ∈ span δ`, so their images in the quotient fan by `span δ` agree and lie in the common face; a cone holding `p − εv₀` and `p + εv₀` would contain the circuit of the lower star, against p in its upper boundary | sound |
| 3.3, pieces | a cone whose relative interior meets the support of a subfan is a face of a cone of it | sound |
| 3.4 | closing cone `⟨(v_i, y_i), (Σv_i, h), ν⟩`: relation `Σ(v_i,y_i) − (Σv_i,h) = (Σy_i − h)v₀`, lower faces contain ρ, upper face omits it; independent faces project to cones of the two fans | sound |
| 3.6 | orthant Check: `ω = {(t,t,u,0) : t ≥ |u|}` meets the levels where `2t + u = 0`, `u ≥ 0`, so in 0, and the vertical cones where `t = 0`; `(1,1,0,0)` is between heights −2 and 2; `(1,1,−1,0)` has `x₃ < 0` | Check true; S01 |
| 4.1 | `2(e₁,1) + (e₂,0) − 2(e₃,0) − ((2,1,−2),0) = 2v₀`; minors `2, 1, 2, 1`; `k = l = 2`, type (1), sign +; circuit of 2.3: type (3), sign − | sound |
| 4.2–4.5 | against Corollaries 4.3.3, 4.3.4, 4.4.2, Lemmas 4.5.1–4.5.3 and §4.6 of Włodarczyk 2009 | agree; N01 |
| 5.1 | `h = |s|`: additive exactly on pairs with heights of one sign | sound |
| 5.2 | `ψ ≤ 0` after subtracting the values at the rays (Δ₀ simplicial); `h`: `−s`, `0`, `s − b` over `⟨e₁,(1,1)⟩`, `s − a` over `⟨(1,1),e₂⟩`; `h(±v₀) = 1` | sound |
| 5.3 | `λ = −½`: `−s/2`, `s/2`, least at 0; `λ = ½`: `−3s/2`, `−s/2`, `s/2 − 1`, least at 1; perturbation: `k = s` on the circuit, `k = b`, `k = a` above it, `c(δ₁) = ε`; additivity of `g_λ` gives additivity of h at the least points | sound |
| 6.1, 6.2 | level fans between consecutive critical values; the least circuit of `Σ_{>λ}` is a source by 5.3 (a) | sound |
| 7.1 | orthant: `(1,1,0)` then `(0,1,1)` gives `⟨e₁,e₁+e₂,e₃⟩, ⟨e₁+e₂,e₂,e₂+e₃⟩, ⟨e₁+e₂,e₃,e₂+e₃⟩`; the other order gives `⟨e₁,e₃,e₂+e₃⟩, ⟨e₁+e₂,e₂,e₂+e₃⟩, ⟨e₁,e₁+e₂,e₂+e₃⟩`; pullback of a single step along a face map: two faces of a cell over τ have one image, and the map is injective on the cell | sound |
| 7.2 | `Z ⊑ (D²)_f ⊑ D_f ⊑ D`, `W ⊑ Z ⊑ D`; `det((1,2),(2,1)) = −3` | sound |
| 7.3 | the lattice condition | C01 |
| 7.4 | final object: an arrow into it is, cone by cone, one of its own face maps, so it is the canonical map on supports; `(a,b) ↦ (2a,b)` pulls the ray `(1,1)` back to `(1,2)`, determinant 2 | sound; agrees with Abramovich–Temkin, Lemmas 3.3.1 and 3.5.1 |

## Dependency check

`depcheck: 45 roadmaps, 193 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
ConeComplexesAndSubdivisions is the line before this roadmap in the merge order; ScatteringDiagrams
and WeilConjectures are on main. No supplier gap is declared and none is needed. Nothing was moved
down from a later roadmap. The check sees edges between roadmaps only; S01 is inside this roadmap.

## Verified sound

- Declarations read: 23 of 23 (17 definitions, one of them a structure with six fields, and 6
  theorems). No padding: each definition is used by a stated theorem. Headline theorems of the
  Summary: relative factorization (6.1), weak factorization (6.2), chains and cobordisms (3.7 with
  4.5) are stated; the cone-complex theorem (7.2–7.4) is named in the module docstring as not
  statable, and the pinned Tau Ceti has indeed no cone complexes (searched the toric directory by
  object).
- Targets read: all 35 numbered items of Layers 0–7. Checks recomputed: 36 bullets (those of 0.1,
  0.2, 0.4, 1.1–1.3, 2.1–2.4, 3.1, 3.2, 3.4, 3.6, 3.7, 4.1, 4.5, 5.1–5.3, 6.1, 6.2, 7.1, 7.2, 7.4);
  none false, none vacuous.
- Locators opened in the texts in this pass: 56. Abramovich–Matsuki–Rashid: Definitions 2.1, 2.2
  with (2.2.1)–(2.2.3) and its remark, 3.1, 4.2, Theorems 2.3 with its proof, 3.2, 4.3, 4.5, 5.1,
  Proposition 4.4 with its proof, Proposition-Definition 4.6 with its closing remark, Proposition
  4.7 with its proof, Lemma 4.8 with its proof, and the places of Proposition 6.1 and Theorem 6.2.
  Matsuki, items 1–3. Włodarczyk 2009: Lemma 3.1.3, Definitions 3.3.1, 3.4.1, 3.6.1, Lemmas 3.4.2,
  3.4.5, 3.6.2, 3.7.1, Corollaries 3.4.4, 3.6.3, Lemma 4.1.1, Definition 4.1.2, §4.2 with Definition
  4.2.1, Lemmas 4.3.1, 4.3.2, Corollaries 4.3.3, 4.3.4, Definition 4.4.1, Corollary 4.4.2, Lemmas
  4.5.1–4.5.3, §4.6. Abramovich–Temkin: §3.2 (1) and (6), §3.3, Lemmas 3.3.1, 3.4.1, 3.4.2 with its
  proof, 3.5.1. Rohrer: Theorem (5.3), Corollary (5.4), and the introduction for the attribution to
  Sumihiro. Bonavero: Théorèmes 3.1, 3.2, 3.4, 3.5.
- The README's statements about what a source does not do, reopened: the cut for every support in
  the proof of Theorem 2.3; the two closing cones in the proof of Proposition 4.7; closed stars
  composed in the proof of Lemma 4.8; the cancellation and the domination step in Abramovich–Temkin's
  proof of Lemma 3.4.2. All four hold.
- Sibling citations checked at the cited heads: ConeComplexesAndSubdivisions, Conventions and §§0.2,
  1.1, 1.4, 2.1, 2.2, 3.1, 3.3, 4.2, 4.3 (with its second check), 4.4, 5.1, 5.2, 6.1, 6.2, 6.3, 8.1,
  8.2, 8.3, each saying what it is cited for; ScatteringDiagrams §1.1 (*commonRefinement*, *toFan*,
  *ofFan*); WeilConjectures §6.2, §6.3, §6.4; ShimuraCompactifications §0.16; the gap named under
  Downstream consumers in TopologicalMirrorSymmetryForHitchinSystems.
- Ownership by object: searched the roadmaps on main, the completed ones, the 38 open heads listed
  for this pass and the packages on the board for weak factorization of fans, cobordisms of fans,
  completions of fans, the De Concini–Procesi and toric Moishezon statements. No second owner:
  MixedHodgeModulesAndIrregularHodgeTheory uses weak factorization of varieties as an input, and
  ConeComplexesAndSubdivisions names this roadmap as a consumer. `starCones` and the projectivity
  predicate have the bodies of the supplier's declarations in another namespace.
- Policy: the pull request changes only the package folder; no `lemma`, `set_option`, `#eval`,
  machine path, pull-request number or process narrative in the README or the Lean file; every
  target has a locator or is marked as the roadmap's own argument.

Source independence: 20 passages compared with 5 sources (Abramovich–Matsuki–Rashid Definitions 2.2, 4.2, Propositions 4.4, 4.7, Proposition-Definition 4.6, Lemma 4.8, Theorems 4.5, 5.1; Włodarczyk 2009 §4.2, Definition 4.4.1, Lemmas 3.6.2, 4.5.3, §4.6; Abramovich–Temkin §3.2 (6), Lemmas 3.3.1, 3.4.2, 3.5.1; Matsuki items 2, 3; Rohrer, introduction), none shared beyond formulas and the six cones of the example in Matsuki's item 3, which the example forces; largest share amr1999, 31 of 100 source citations; contents compared with amr1999 (§§2–8): independent. Its §§2–3 are merged in Layer 2, its Theorem 4.5 is in Layer 1, its §5 is replaced by the route of Włodarczyk 2009 §4, Layers 0, 1 and 5 have no section there, and the order of Layers 2, 3, 4, 6 is forced by the *Needs:* lines of 3.1 (2.2, 2.3), 4.5 (3.3) and 6.1 (3.2, 5.2–5.4).

Research link: Layers 6 and 7 are the combinatorial theorems behind weak factorization of birational maps (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003, 2009) and its functorial form for qe schemes (Abramovich–Temkin 2019, Lemmas 3.4.2 and 3.5.1); strong factorization stays open (Da Silva–Karu 2011). Rests on the README and on the sources read.

## Not verifiable

- Abramovich–Karu–Matsuki–Włodarczyk, Włodarczyk 2003, Hu, Da Silva–Karu and Adiprasito–Pak were
  not reopened in this pass; their locators stand as both passes of round 1 verified them, and the
  sentences citing them are unchanged since.
- Włodarczyk 1997, Morelli 1996, Sumihiro 1974 and De Concini–Procesi 1985 are cited for attribution
  only and were not read (settled as uncertified or waived). No target rests on a statement read
  from them.
- The numbering of the journal versions of Abramovich–Matsuki–Rashid, Hu, Rohrer and Bonavero: only
  the arXiv versions were read, which is the numbering the References say they use.
- No Lean was run; the truth of the six theorems rests on the mathematics above.

## Questions for the author

- WeilConjectures §6.3 has the regular projective subdivision of a complete fan as a target inside
  a proof-route bullet, in the language of projective toric varieties. Does it deliver the function
  1.4 consumes (rational, linear on the cones, convex on V, strictly convex for the fan), or does
  1.4 also need the passage from an ample class to such a function? This could not be settled from
  §6.3 alone; if the latter, the contract under "From TauCetiRoadmap.WeilConjectures" should say so.

## Source issues

- **Gap** in amr1999 at Theorem 2.3, proof: the source says the cones of a completion that lie in the region between the two levels form a cobordism, for any common support; it should assume complete support or first make the cones project into the given fans; affects the proof.
- **Gap** in amr1999 at Proposition 4.7, proof: the source says the cobordism of a star assembling is closed by two cones over τ alone; it should add the cones spanned with each cone of the link of τ; affects the proof.
- **Gap** in amr1999 at Lemma 4.8, proof: the source says the subdivided closed stars of the circuits compose by Proposition-Definition 4.6; it should check conditions (4.6.2) and (4.6.3), which closed stars need not satisfy, and prove the one-circuit case; affects the proof.
- **Misprint** in amr1999 at the end of the proof of Proposition 4.7: the source says this completes the proof of Theorem 4.5; it should be Theorem 4.3; affects nothing.
- **Misprint** in wlodarczyk2009 at Lemma 3.4.2: the source says upper boundary in both alternatives; it should be the lower boundary in the second, for an omitted ray with positive coefficient; affects nothing.
- **Misprint** in wlodarczyk2009 at §4.2, type (2) of the list after Definition 4.2.1: the source says "k ≥ 2 and k = 1" in the symmetric case; it should be k ≥ 2 and l = 1; affects a stated result.
- **Misprint** in wlodarczyk2009 at §4.2, type (5): the source gives the symmetric case as k ≥ 1, l = 1 with sign +; it should be k ≥ 2, l = 1 with sign −; affects a stated result.
- **Misprint** in wlodarczyk2009 at the proof of Corollary 4.4.2: the source says cones of type (3) have one positive and one negative ray; it should be type (4); affects nothing.
- **Misprint** in wlodarczyk2009 at §4.6, Step 2a: the source cites Lemma 4.4.1 for the count of cones not increasing; it should be Corollary 4.4.2; affects nothing.
- **Misprint** in abramovich-temkin2019 at Lemma 3.3.1, proof (arXiv v1): the source says every cone of the second complex is isomorphic to a cone of Σ₁; it should be Σ₂; affects nothing.
- **Misprint** in abramovich-temkin2019 at §3.3, before Lemma 3.3.1 (arXiv v1): the source says functorial with respect to surjective cone maps; it should be surjective face maps; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` repeats the body of `starCones` and the clauses of the projectivity predicate from the Lean file of ConeComplexesAndSubdivisions, an open roadmap of this project; the README's Scope says so. No outside formalisation resembles the file.
- Not tested: nothing; the text and contents of the source with the largest share (amr1999) were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d5fb62006d9d9aec7a8e6e2faae971c9e665034", "job": "RT-ToricWeakFactorization~2b", "model": "fable", "worker": "chris-x26"} -->
