<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27376#issuecomment-7506894450 -->
Red team round 2 pass a (claude) of 5d5fb62

Verdict: accepted

**Source independence:** 16 passages compared with 4 sources (Abramovich–Matsuki–Rashid Definition 2.2, proof of Theorem 2.3, Proposition 4.4, Proposition-Definition 4.6, Proposition 4.7, Lemma 4.8, Theorem 5.1; Włodarczyk 2009 Definition 4.1.2 with §4.2, Lemma 4.3.1 with Corollary 4.3.4, Corollary 4.4.2, Lemmas 4.5.1–4.5.3, §4.6; Abramovich–Temkin Lemmas 3.3.1, 3.4.2, 3.5.1; Rohrer (5.3)–(5.4)), none shared beyond what a statement forces (longest common run six words, in 7.4 (b)); largest share amr1999, 31 of 101 source citations; contents compared with amr1999 (§2 cobordisms, §3 circuits, §4 collapsibility, §5 π-desingularization, §6 weak factorization, §7 strong factorization, §8 toroidal case): independent. Layer 2 merges §§2–3, Layer 3 takes §4 together with Proposition 6.1, Layers 0, 1 and 5 have no section there, Layer 4 follows Włodarczyk 2009 §4 for its route, Layer 7 rests on Abramovich–Temkin §3; the order 2 → 3 → 4 → 5 → 6 → 7 is forced by the *Needs:* lines of 3.1 (2.2, 2.3), 4.5 (3.3), 5.4 (4.5), 6.1 (3.2, 5.2–5.4) and 7.2 (6.1).

**Research link:** 6.1, 6.2 and 7.2–7.4 are the combinatorial theorems behind weak factorization of birational maps (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003, 2009) and its functorial form (Abramovich–Temkin 2019, Lemmas 3.4.2 and 3.5.1); strong factorization stays open (Da Silva–Karu 2011). Rests on the README's sources, read at those locators.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and one format note, none blocking. All four findings of round 1
are repaired at this head, and the repairs introduce no new error: the three arguments the repair
wrote itself (the one-circuit case of 3.3, the composition of the padded pieces of 3.2, the route
of 3.6 for an arbitrary support) were recomputed and hold. The second full pass found no false
statement, no unowned prerequisite and no statement of `Suggested.lean` that differs from the
README.

Source independence: 16 passages compared with 4 sources (Abramovich–Matsuki–Rashid Definition 2.2, proof of Theorem 2.3, Proposition 4.4, Proposition-Definition 4.6, Proposition 4.7, Lemma 4.8, Theorem 5.1; Włodarczyk 2009 Definition 4.1.2 with §4.2, Lemma 4.3.1 with Corollary 4.3.4, Corollary 4.4.2, Lemmas 4.5.1–4.5.3, §4.6; Abramovich–Temkin Lemmas 3.3.1, 3.4.2, 3.5.1; Rohrer (5.3)–(5.4)), none shared beyond what a statement forces (longest common run six words, in 7.4 (b)); largest share amr1999, 31 of 101 source citations; contents compared with amr1999 (§2 cobordisms, §3 circuits, §4 collapsibility, §5 π-desingularization, §6 weak factorization, §7 strong factorization, §8 toroidal case): independent. Layer 2 merges §§2–3, Layer 3 takes §4 together with Proposition 6.1, Layers 0, 1 and 5 have no section there, Layer 4 follows Włodarczyk 2009 §4 for its route, Layer 7 rests on Abramovich–Temkin §3; the order 2 → 3 → 4 → 5 → 6 → 7 is forced by the *Needs:* lines of 3.1 (2.2, 2.3), 4.5 (3.3), 5.4 (4.5), 6.1 (3.2, 5.2–5.4) and 7.2 (6.1).

Research link: 6.1, 6.2 and 7.2–7.4 are the combinatorial theorems behind weak factorization of birational maps (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003, 2009) and its functorial form (Abramovich–Temkin 2019, Lemmas 3.4.2 and 3.5.1); strong factorization stays open (Da Silva–Karu 2011). Rests on the README's sources, read at those locators.

## Round 1: each finding against this head

**Pass a, F01 (3.6 cut out of an arbitrary completion): repaired.** 3.6 now keeps the cut for
complete support with its reason ("The cones of the completion lying in the region cover it: a
cone with a point p strictly between the levels and a point q outside the region meets a level at
a point r of the open segment from p to q …") and says "For an arbitrary common support the cut
need not cover the region … Route then: regular subdivisions of the two fans … are joined by a
chain (6.2 (i), whose route does not use this item) … and 3.4 … gives the cobordism." Recomputed:
a face of a cone that contains an interior point r of a segment `[p, q]` of the cone contains p;
so p would lie on the level. On the witness (orthant of `ℤ³`, both fans equal) the new route
returns the orthant fan at height 0. The forward use is acyclic at the level of items: 6.2 needs
0.4 and 6.1; 6.1 needs 3.2 and 5.2–5.4; 5.4 needs 4.5; 4.5 needs 3.3; 3.3 needs 3.2; none needs
3.5 or 3.6. (C01 below concerns what the forward use does to the layer order.)

**Pass a, F02 and pass b, F01 (the five types of 4.1): repaired.** 4.1 now reads "(1) both equal
n and `k, l ≥ 2`; (2) both equal n, one of k, l is 1 and the other at least 2; (3) only one of
them equals n, and there are at least two rays of that sign; (4) both equal n and `k = l = 1`;
(5) only one of them equals n, and there is a single ray of that sign", with the sign "+ when the
largest positive coefficient exceeds the largest absolute negative one, or the two are equal and
`l ≥ 2`". Compared with Włodarczyk 2009, §4.2 (wlodarczyk2009 lines 1165–1187): the types and the
sign agree, with the two misprints of the source's list read as the README says. On the reviewers'
instances: `(n,1;n,1)` type (1), `(n;n)` type (4), `(n,1;1)` type (3), `(n;1,1)` type (5). The new
Check was recomputed: `2(e₁,1) + (e₂,0) − 2(e₃,0) − ((2,1,−2),0) = (0,0,0,2)`; absolute minors of
`e₁, e₂, e₃, (2,1,−2)` with one omitted are 2, 1, 2, 1; `k = l = 2`, type (1), sign +.

**Pass b, F02 and pass a, C01 (3.3 composes closed stars): repaired.** 3.2 now states "`St(δ) ∪ ∂₋Σ`
is a simplicial cobordism between Δ₋ and Δ₋° whose only circuit is δ, its intersection with Σ°
is its upper boundary, which is `∂₋Σ°`, and Σ is their composite (2.5)", and 3.3 proves the
composite case, the one-circuit case and the reduction. Recomputed, since these are the roadmap's
own arguments:

- *One vertical segment in one cone.* In a simplicial cobordism with one circuit δ, let p be the
  highest point over x of a dependent cone ζ. Then p lies in a face of ζ omitting a negative ray
  `ρ_j` of δ. Any cone ζ′ through p that contains δ has p with coefficient 0 at `ρ_j`, so
  `p + εv₀` has coefficient `ε r_j < 0` there and is outside ζ′; an independent cone contains no
  vertical segment. So the segment of `|Σ|` over x ends at p and lies in ζ.
- *Slopes.* For an edge `δ₁ → δ₂` of Σ*v at p, the points `p ∓ εv₀` lie in one cone of Σ and in no
  common cone of Σ*v (a common cone would have both δ₁ and δ₂ as its circuit), so the additivity
  clause gives `2k(p) < k(p − εv₀) + k(p + εv₀) = 2k(p) + ε(c(δ₂) − c(δ₁))`.
- *Pieces.* A cone of Σ*v inside the support of a subfan P of Σ: if it is `C + ℝ_{≥0}v`, the
  smallest cone of Σ containing it has a relative-interior point in `|P|`, hence belongs to P, so
  C does. The cones of Σ*v in `|P|` are therefore P*v.
- *The second Check of 3.2* (two quadrants): `St(δ₁) ∩ Σ° = ∂₊St(δ₁)`, over `Q₁` only, while
  `∂₋Σ°` also contains `Q₂ × {0}`; the padded piece has upper boundary `∂₋Σ°`.

**Pass a, C02 (3.7 is an existence statement given 6.2): repaired.** "Either side forces
`|Δ| = |Δ′|` (0.1, 2.2), and by 6.2 (i) both sides hold whenever the supports are equal; the
content of the equivalence lies in its two constructions … a cobordism with m circuits gives a
chain of length at most 2m".

**Pass a, C03 and pass b, C01 (0.1, "joined to nothing"): repaired.** "so no elementary step
starts or ends at it and a chain joins it only to itself".

**Pass a, C04 (2.2, which object is reflected): repaired.** "the image of a cobordism Σ between Δ₋
and Δ₊ under `t ↦ −t` is a cobordism between Δ₊ and Δ₋".

**Pass a, N01 (numbering cited): repaired.** The five references now carry "numbering of arXiv:…".

**Pass a, N02 and pass b, N01 (remarks on how the text was written): repaired.** 1.2: "This route
is the roadmap's own: Bonavero states the result it serves (1.3) without proof"; 4.5: "and the
route is that of Włodarczyk 2009, §4"; the Scope clause is gone.

**Pass a, N03 (Hu's Lemma 4.1): not changed, with a reason that holds.** The repair says the
second occurrence is a citation inside a proof that the text extraction breaks onto a new line;
nothing in the README depends on it.

**Pass b, C02 (De Concini–Procesi without a locator): repaired.** 1.3 names the statement ("the
lemma eliminating the indeterminacy of an equivariant birational map of smooth complete toric
varieties by blowing up orbit closures of codimension two"), which is what the manifest records.

**Pass b, C03 (four headlines against six): repaired.** The module docstring lists the four
headline theorems of the Summary, then "Also stated below are the two deep results of Layer 1".

**Pass b, C04 (2.2, fourth API item): repaired.** "So the relative interior of τ consists of
lowest and of highest points of `|Σ|`, which by the support condition lie in `|∂₋Σ|` and in
`|∂₊Σ|`; hence τ is a face of a cone of each boundary, and both boundaries are closed under
faces." Recomputed: a lowest point `(x, s)` has `a ≤ s` with `(x, a)` in the support, so `a = s`;
finitely many faces of τ cover its relative interior, so one of them is τ.

**Pass b, C05 (`hsupp`): repaired.** The hypothesis is gone from
`reflTransGen_isElementaryStep_iff_exists_cobordism`; both sides force equal supports (a chain by
`TauCeti.Toric.Fan.support_starSubdivisionAlong`, since `2 ≤ finrank` gives `σ ≠ ⊥`; a cobordism
by `bijOn_lower`, `bijOn_upper` and `mem_support_iff`, recomputed in both inclusions).

**Pass b, N02 (2.3 locator): repaired.** "Definition 3.4.1, Lemma 3.4.2, Corollary 3.4.4 and the
fan statement of Lemma 3.4.5". **Pass b, N03 (extra Check in 4.1): repaired** with the F02 repair.

## C01 — The forward use of 6.2 in 3.6 makes Layer 3 depend on Layer 6, which depends on Layer 3

A reader who builds the layers in their numbered order cannot finish Layer 3: its Dependencies
paragraph (line 664) names 6.2, while Layer 6 needs Layer 3 (6.1 needs 3.2, line 957) and Layers 4
and 5 lie between. No item depends on itself (the chain is written out above), so nothing is
unsound, and the *Needs:* line of 3.6 says exactly what is used; but the layers no longer form an
order. The same repair has a second effect on 3.6: for an arbitrary support its statement is now
the corollary "6.2 (i), then 3.4", and the route through completion, the toric Moishezon theorem
and 3.5 proves only the complete case.

Would the author move the arbitrary-support half (its route and the orthant Check) to the end of
Layer 6, as an item after 6.2 with *Needs:* 3.4, 6.2 and ConeComplexesAndSubdivisions §§8.2, 8.3,
and leave 3.6 as the statement for complete fans that its first route proves? Layer 3 then needs
Layers 0–2 only, and the Summary's sentence that Layer 1 serves 3.6 stays true as written.

## C02 — In 4.4, "smaller type" means a larger type number

4.4 (line 734) says a star subdivision at a box point "creates dependent n-cones only of smaller
type" and "leaves only n-cones of smaller type". The wording is the source's, where smaller refers
to the invariant `(n, −type)`: a cone of type (4) produces one n-cone of type (5), and a cone of
type (2) produces n-cones of types (3), (4), (5) (Włodarczyk 2009, Lemmas 4.5.2 and 4.5.3 and
their proofs; wlodarczyk2009 lines 1305–1307, 1321–1323). Read with the type number, the sentence
says that type (4) leads to types (1)–(3), which is false and would make the induction of 4.5
circular. 4.1 does fix the order ("the invariant `(n, −type)` is ordered lexicographically"), so
the statements are right once "smaller" is read through it. Say "of smaller invariant (a larger
type number)" in 4.4; 4.2 already speaks of the invariant.

## C03 — The contract with WeilConjectures §6.3 does not say in which form the subdivision is consumed

1.4 takes from WeilConjectures §6.3 "a regular absolutely projective subdivision of every complete
fan", and uses it as a fan with a rational function linear on its cones, convex on V and additive
only inside cones. In WeilConjectures §6.3 on main the statement stands inside a proof-route
bullet ("constructs a regular projective subdivision of every complete fan, using a projective
subdivision and regular refinement … Include these refinement and projective-cell comparisons as
targets"), and projectivity there and in §6.4 is spoken of through projective toric varieties and
ample support functions. The passage from a projective toric variety to a strictly convex function
is geometric, and the Scope section of this roadmap excludes it. Round 1 asked this as a question;
it is still open at this head. Say in the contract "From TauCetiRoadmap.WeilConjectures" that the
form consumed is the function form.

The roadmap could also do without the citation. For a complete fan Φ, the sum of `|ℓ_H|` over the
hyperplanes H spanned by the facets of its n-dimensional cones is rational and convex on V; its
domains of linearity are the chambers of these hyperplanes, each of which lies in a cone of Φ by
the argument already in the route of 1.3; the chambers are salient because a line common to all H
would lie in every n-dimensional cone. This is an absolutely projective subdivision of Φ, and
ConeComplexesAndSubdivisions §8.3 ("if Ψ is complete and absolutely projective, so is Φ") makes
it regular.

## N01 — 0.3 cites "the composition of subdivisions there" for ConeComplexesAndSubdivisions §6.2

§6.2 states the composition of subdivisions (a subdivision of the subdivided complex is a
subdivision refining it) only through §2.1, for cone complexes, and for generalized cone complexes
says that "the permanence statements of 4.3 for composites hold". Cite §2.1 with §6.2, or say that
the generalized form is the one §6.2's composite statement presupposes.

## The pass: declarations of `Suggested.lean`

The file has no `variable` line; every declaration carries `{N V} [AddCommGroup N]
[AddCommGroup V] [Module ℝ V] {i : N →+ V}` (or `{V}`, `{W}` alone) in its own signature. The
elaborated types of the 23 declarations were compared with the README statements: none has lost a
binder. No Lean was run in this pass. `TauCeti.Toric.Fan` has the field `lattice :
IsIntegralLattice i` (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`), which includes
`Module.Free`, `Module.Finite` and `IsBaseChange ℝ`, so V is finite dimensional and spanned by the
lattice in every statement; `Fan.IsComplete` is `support = Set.univ`; `Fan.IsSubdivision` is
"every cone in a cone, same support"; `IsRegularCone` extends `IsToricCone` with a basis extending
the primitive ray generators, so the zero cone is regular.

| Declaration | Section | Instances tried, values on each side | Result |
|---|---|---|---|
| `IsRegularStarSubdivision`, `IsElementaryStep` | 0.1 | quadrant along itself: new ray `(1,1)`, span of rank 2; along a ray or `⊥`: rank 1, 0, excluded by `2 ≤ finrank`; fan with rays `e₁, (1,2), e₂`: `det = 2`, no step | agrees |
| `IsProjectiveSubdivision` | Conv., 0.2 | `Φ′ = Φ`, `ψ = 0`: holds; quadrant at `(1,1)`: `ψ = −min`, `ψ(e₁+e₂) = −1 ≠ 0`; `ψ = 0`: additive on `e₁, e₂`, rejected; `x = 0`: clause asks only that y lie in a cone, true by equal supports | agrees with the supplier's clauses |
| `IsAbsolutelyProjective` | Conv. | rank 0, `{0}`: `ψ = 0` holds; `ℙ¹`: `ψ = abs`, `abs(1 + (−1)) = 0 ≠ 2`; empty fan: not complete | agrees |
| `exists_regularStarSubdivisions_forall_le` | 1.3 | `ℙ²` under `ℙ¹ × ℙ¹`: two steps (new rays `(−1,0)`, `(0,−1)`), five maximal cones each in a quadrant; one step leaves `⟨e₂,(−1,−1)⟩` or `⟨(−1,−1),e₁⟩`; Φ empty, rank 0, rank 1: `l = 0`; Ψ not complete: the face argument of the route (smallest face through an interior point) | true as typed |
| `exists_regularStarSubdivisions_isAbsolutelyProjective` | 1.4 | `ℙ²`: `l = 0`; route `Φ_k ⊑ Φ′ ⊑ Φ`: 0.2, then 0.3, then transfer | true as typed, given §6.3 (C03) |
| `liftLattice` | Conv. | `i.prodMap (Int.castAddHom ℝ)`, an integral lattice by `IsIntegralLattice.prod` | real body |
| `IsPiStrictlyConvex`, `IsPiIndependent`, `IsCircuit` | 2.1 | `ℝ_{≥0}v₀`: `x = y = v₀` violates; `⟨(1,0),(1,1)⟩`: holds, dependent, rays independent; `⟨(1,0),(−1,1)⟩`: opposite projections; `ℤ³` cone of 2.4: `(v₃,1)+(v₄,1)−(v₁,0)−(v₂,0) = 2v₀`, all four coefficients nonzero | agrees |
| `supportOf`, `lowerBoundary`, `upperBoundary` | 2.2 | `η = {0 ≤ s ≤ min(a,b)}`: a face omitting the positive ray has `p − εv₀` with coefficient `−ε` there; lower = faces of the quadrant, upper = faces omitting a negative ray; stacked rays: both lower | agrees |
| `IsCobordism` | 2.2 | η: all six fields; `Δ × {0}`; empty; fields give `supp Δp ⊆ supp Δm` (surjectivity of `bijOn_upper`, then `mem_support_iff`) and the converse (lower, then `∃ b`, then `MapsTo`); `isPiIndependent_lower` follows from the others for a cone with a relative interior, harmless | agrees with (2.2.1)–(2.2.3) |
| `IsPiNonsingular` | 2.1 | η of 2.2: determinants 1; η of 2.3: `⟨e₁,(1,2)⟩`, determinant 2; `ℤ³` circuit: facets `1, −1, −1, 1` | agrees |
| `closedStar`, `CircuitEdge`, `IsCollapsible` | 3.1 | in a simplicial closed star of a circuit the every-point test and the interior-point test give the same boundary (a point of a face omitting `ρ_j` has coefficient 0 there in every cone through δ); six-cone cobordism over `ℙ²`: `St(δ₁) = {0 ≤ t ≤ a} ∪ {c ≤ t ≤ c + a}`, cycle `1 → 2 → 3 → 1` | agrees |
| `reflTransGen_isElementaryStep_iff_exists_cobordism` | 3.7 | `Δ = Δ′`: `Δ × {0}`, no circuit; one step: one cone, one circuit; supports differ: both sides false; one assembling: the closing cone `⟨ρ̃_1,…,ρ̃_k, ρ⟩` has relation `Σ(v_i, y_i) − (v_ρ, y_ρ)`, a positive multiple of `v₀`, lower faces are the star subdivision | true as typed |
| `starCones` | 4.5 | x outside the support: same set; x on a ray of a simplicial fan: same set; `⟨e₁,(1,2)⟩` at `(1,1)`: two cones of determinant 1 | agrees with the supplier's body, other namespace |
| `exists_piNonsingular_starSubdivisions` | 4.5 | cobordism of 2.3 at `(2,2,1)`: projected faces `⟨e₁,e₂⟩`, `⟨e₁,(1,1)⟩`, `⟨e₂,(1,1)⟩`, `⟨(1,1),(1,2)⟩`, `⟨e₂,(1,2)⟩`, determinants `±1`; lower boundary kept, upper becomes `e₁,(1,1),(1,2),e₂`, hence `∃ Δm′ Δp′`; kept cones are the independent regular ones (a cone through a π-singular cone is π-singular, multiplicities divide) | true as typed |
| `exists_chain_of_isProjectiveSubdivision` | 6.1 | `Δ₁ = Δ₀`: no circuit, `l = 0`; quadrant with `(1,1)` then `(1,2)`: length 2, at least 2 by the ray count; levels exist since every `c(δ)` lies strictly inside `(−h(−v₀), h(v₀))` | true as typed |
| `exists_chain_of_support_eq` | 6.2 | `ℙ²` and `ℙ¹ × ℙ¹`: five-ray Z, `k = 2`, length 3; no shorter (3 rays against 4, so odd; each of the three steps from `ℙ²` keeps `(−1,−1)`); both empty: `l = 0` | true as typed |

## The pass: README targets

| Target | Instances tried, values computed | Result |
|---|---|---|
| Conventions, orientation | `((1,1),1) − (e₁,0) − (e₂,0) = v₀`; moving down from a face omitting a positive ray gives coefficient `−ε r_j < 0` | sound |
| 0.3 | `E ∩ C = E ∩ (C ∩ C′)`, a face of E inside C containing x, y | sound |
| 0.4 | `(1,1)` and `(1,2)`: W has rays `e₁,(1,1),(1,2),e₂`, determinants 1, 1, 1; `W₂ ⊑ W₁ ⊑ Δ′` for 0.3 | sound |
| 1.1 | Rohrer (5.3), (5.4): fans and simplicial semifans rational for a subfield; quadrant in `ℙ¹ × ℙ¹` | sound |
| 1.2 | step along `⟨a,b⟩`: `ℓ(a+b) = m − q ∈ [0,m)`; new 2-cones `⟨a,a+b⟩` (not cut), `⟨b,a+b⟩`, `⟨c,a+b⟩` (cut only if `ℓ(c) < 0`); cut cones through a drop by exactly one; Checks: values `2, −1 → 1, −1 → 0`; orthant, `ℓ = (2,−1,−2)`: cut cones through `e₃` go 1 → 2 | sound |
| 1.3, 1.4 | straddling argument; trace of the support on a cone of the completion; restriction of a star subdivision to a subfan | sound; C03 |
| 2.2 API | fourth item recomputed (above); third item on η | sound |
| 2.3, 2.4 | `r = (−1,−2,1)`; `ℤ³`: determinant of the four rays in `ℤ⁴` is 2, `v₁+v₂ = v₃+v₄ = (1,1,0)`; one ray of each sign: identity | sound |
| 2.5, 3.2, 3.3 | recomputed (round-1 section) | sound |
| 3.4 | coning from `(v_ρ, y)`: the cone over C projects onto C, two of them meet over `C ∩ C′` in the cone over the common face; any `y` above the section works | sound |
| 3.5, 5.3 (a) | Abramovich–Matsuki–Rashid, Proposition 4.4, uses the convex sign (amr1999 lines 577–580) | sound |
| 3.6 | `ω = {(t,t,u,0) : t ≥ abs u}` meets the levels where `2t + u = 0`, `u ≥ 0`, and the vertical cones where `(t,t,u)` is a multiple of some `eᵢ`: only in 0; `(1,1,0,0)` between heights `∓2` | sound; C01 |
| 4.1 | circuit of 2.3: minors `−1, 2, 1`, type (3), sign −; new Check (round-1 section); `n = max abs r_j` since facets have multiplicity `abs r_j` and faces divide | sound |
| 4.2 | `Mid(Ctr₊)`: coefficients `2 − r_j/r_max > 0` on positive and `abs r_j / r_max > 0` on negative rays, so in the relative interior of the circuit | sound |
| 4.3, 4.4, 4.5 | against Włodarczyk 2009, Corollary 4.4.2, Lemmas 4.5.1–4.5.3, §4.6 Steps 1–6; Check at `(2,2,1)` | sound; C02 |
| 5.1 | `Δ₀ × {0}`, `h = abs s`; restriction to `V × {0}` | sound |
| 5.2 | `h = max(0,−s) + max(0, s+ψ)`: `−s`, 0, `s + ψ_C`; ψ zero on a full cone of Δ₁ inside σ forces `ψ = 0` on σ; star subdivision at a ray of a simplicial cone is the identity | sound |
| 5.3 | `λ = −½`: `−s/2`, `s/2`, least at 0; `λ = ½`: `−3s/2`, `−s/2`, `s/2 − 1`, least at 1, `g = ψ/2`; perturbation: `k = 0, s, b, a`, pieces `−s, εs, s−(1−ε)b, s−(1−ε)a`, `εs ≤ s−(1−ε)b` iff `s ≥ b`; additivity of `g_λ` through subadditivity of `h_λ` | sound |
| 5.4, 6.1, 6.2 | no centre in a boundary cone or a cone through `±v₀` | sound |
| 7.1 | orthant in two orders: three cones each, different sets; a cell of a cone complex has no two faces over one cell | sound |
| 7.2, 7.3 | `(D_f²)_g` is the common refinement of `D_f²` and `Z = (D_f)_g`, so `W ⊑ Z ⊑ D` and 0.3 applies; `det((1,2),(2,1)) = −3` | sound |
| 7.4 | final object: all face maps compatible with f (Abramovich–Temkin, proof of Lemma 3.3.1); `(a,b) ↦ (2a,b)` pulls `(1,1)` back to `(1,2)`, determinant 2 | sound |

## Dependency check

`depcheck: 45 roadmaps, 193 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
ConeComplexesAndSubdivisions is earlier in the merge order; ScatteringDiagrams and WeilConjectures
are on main. No supplier gap is declared and none is needed. Nothing was moved down from a later
roadmap.

## Verified sound

- Declarations read: 23 of 23 (17 definitions, one of them the structure `IsCobordism`; 6
  theorems). Padding: none; every definition is used by a stated theorem, and no theorem follows
  by one tactic or restates a definition. Headline theorems of the Summary: chains and cobordisms
  (3.7, with 4.5), relative factorization (6.1) and weak factorization (6.2) are stated; the
  cone-complex form (7.2–7.4) is named in the module docstring as not statable, with the missing
  carriers. Every code-font name of the roadmap's own in the README is declared, and conversely.
- Targets read: all 35 numbered items of Layers 0–7 with their 26 Check blocks, Conventions,
  Downstream consumers, Scope and the supplier contracts. Checks recomputed: all that carry
  values (table above); none false, none vacuous, none a restatement of a definition.
- Locators verified in the texts this round: 37 (Abramovich–Matsuki–Rashid Definitions 2.2 with
  (2.2.1)–(2.2.3) and the remark in (2.2.2), 4.2, Theorems 2.3 and its proof, 4.3, 4.5, 5.1,
  Propositions 4.4, 4.7 and its proof, Proposition-Definition 4.6 with the remark after it, Lemma
  4.8 and its proof; Włodarczyk 2009 Corollary 3.6.3, Lemma 3.7.1, Lemma 4.1.1, Definitions 4.1.2,
  4.2.1, 4.4.1, §4.2, Lemmas 4.3.1, 4.3.2, Corollaries 4.3.3, 4.3.4, 4.4.2, Lemmas 4.5.1–4.5.3,
  §4.6 Steps 1–6b, Theorem 4.7.1 and its proof; Abramovich–Temkin §3.2 (1), (2), (6), §3.3, Lemmas
  3.3.1, 3.4.1, 3.4.2 and its proof, 3.5.1; Rohrer (5.3), (5.4)). The others were verified in
  round 1 and their passages are unchanged at this head.
- The README's statements about what a source does or omits, checked again: the cut of Theorem 2.3
  taken for every support; the composition of closed stars in the proof of Lemma 4.8, whose
  one-circuit case is asserted without argument; the two closing cones in the proof of Proposition
  4.7; Abramovich–Temkin's proof of Lemma 3.4.2 citing Włodarczyk 2003, Lemma 10.4.3, and using a
  domination step.
- Sibling citations checked at their current heads: ConeComplexesAndSubdivisions Conventions and
  §§0.2, 1.1, 1.3, 1.4, 2.1, 2.2, 3.1, 3.3, 4.1–4.4, 5.1, 5.2, 6.1–6.3, 8.1–8.3 (21 places; each
  states what it is cited for, including the star function of §4.3, the second check of §4.3, the
  transfer of absolute projectivity and "obtained by finitely many star subdivisions at lattice
  points" in §8.2); ScatteringDiagrams §1.1 (*commonRefinement*, *toFan*, *ofFan*);
  WeilConjectures §§6.2, 6.3, 6.4; ShimuraCompactifications §0.16; the gap equivariant-grothendieck
  of TopologicalMirrorSymmetryForHitchinSystems, whose text names equivariant weak factorization.
- Pinned declarations opened: the 21 Tau Ceti names of the supplier contracts (lattices, cones,
  fans, subdivisions, the star subdivision with its three theorems and its ray,
  `TauCeti.Toric.Fan.algebraicRealization`) and Mathlib's `PointedCone.IsFaceOf`,
  `PointedCone.IsSimplicial`, `PointedCone.hull`, `PointedCone.map`; all exist with the stated
  meaning. The other Mathlib names of the contracts are core API and were not reopened.
- Ownership by object: no roadmap on main, no package on the board and none of the open roadmap
  pull requests states cobordisms of fans, completion of fans, the domination lemma, the toric
  Moishezon theorem or weak factorization of fans; ConeComplexesAndSubdivisions' scope section
  leaves cobordisms, π-desingularization and the factorization to its consumers. No declaration of
  `Suggested.lean` has the fully qualified name of a declaration of another roadmap.
- Policy: the pull request changes only the package folder; no pull-request number, process word,
  `lemma`, `set_option`, `#eval`, algorithm or machine path in the README, the Lean file or the
  manifest; imports are `Mathlib` and one Tau Ceti module that exists at the pin.

## Not verifiable

- Włodarczyk 1997, Morelli 1996, Sumihiro 1974 and De Concini–Procesi 1985: settled as
  uncertified or waived, not opened; cited for attribution, and no target rests on a statement
  read from them alone.
- Layer 4 (4.2–4.4) and 5.3 (b), (d) in full generality: compared with their sources and tested
  on the instances of the tables, not proved.
- The published numbering of the works read in their arXiv versions.
- No Lean was run; the truth of the six theorems rests on the mathematics above.

## Questions for the author

- 3.6 is used by no later item (6.2 says its route needs neither Layer 1 nor 3.6, and 3.7 rests on
  3.4). Is it kept as a theorem of its own, with Layer 1 serving only it? This bears on how C01 is
  best applied.

## Source issues

- **Gap** in amr1999 at Theorem 2.3, proof: the source says the cones of any completion lying in the region between the two levels form a cobordism; it should assume complete support, or first cover the lateral part of the region; affects the proof.
- **Gap** in amr1999 at Lemma 4.8, proof: the source says the subdivided cobordism is the composite of the subdivided closed stars of the circuits; it should pad each closed star with the lower boundary of what remains, since closed stars need not meet along full boundaries; affects the proof.
- **Gap** in amr1999 at Lemma 4.8, proof: the source says the star subdivision of the closed star of one circuit is easily seen to be collapsible; it should give an argument, for instance by the slopes of a function witnessing projectivity of the star subdivision; affects the proof.
- **Gap** in amr1999 at Proposition 4.7, proof: the source says the cobordism of a star assembling is closed by the two cones over τ alone; it should add the cones over the link of τ when τ lies in a larger cone; affects the proof.
- **Misprint** in wlodarczyk2009 at §4.2, type (2) of the list after Definition 4.2.1: the source says "k ≥ 2 and k = 1" in the symmetric case; it should be k ≥ 2 and l = 1; affects nothing.
- **Misprint** in wlodarczyk2009 at §4.2, type (5): the source gives the symmetric case as k ≥ 1, l = 1 with sign +; it should be k ≥ 2, l = 1 with sign −; affects nothing.
- **Misprint** in wlodarczyk2009 at Corollary 4.4.2, proof: the source says cones of type (3) have one positive and one negative ray; it should be type (4); affects nothing.
- **Misprint** in wlodarczyk2009 at §4.6, Step 2a: the source cites Lemma 4.4.1 for the count of cones not increasing; it should be Corollary 4.4.2; affects nothing.
- **Misprint** in wlodarczyk2009 at Theorem 4.7.1, proof: the source cites Proposition 3.6.3 and Lemma 3.6.1; they are Corollary 3.6.3 and Lemma 3.6.2; affects nothing.
- **Misprint** in abramovich-temkin2019 at Lemma 3.3.1, proof (arXiv v1): the source says any cone of the second complex is isomorphic to a cone of Σ₁; it should be Σ₂; affects nothing.

## For the human reviewers

- Licence: Adiprasito–Pak (arXiv:2404.05930v2) is an unpublished preprint, cited once in the Scope section of `packages/ToricWeakFactorization/README.md` for a result that is not a target.
- Licence: four definitions of `packages/ToricWeakFactorization/Suggested.lean` repeat bodies from the Lean file of ConeComplexesAndSubdivisions, an open roadmap of this project; the Scope section says so. No outside formalisation resembles the file.
- Scope: two arguments of Abramovich–Matsuki–Rashid (Theorem 2.3 for non-complete support, Lemma 4.8) are replaced by the roadmap's own; neither gap is among the corrections of Matsuki's erratum (matsuki2000).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d5fb62006d9d9aec7a8e6e2faae971c9e665034", "job": "RT-ToricWeakFactorization~2a", "model": "fable", "worker": "chris-x29"} -->
