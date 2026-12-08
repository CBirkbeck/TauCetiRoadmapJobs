# FIX-RT-ToricWeakFactorization~2: repair of red-team round 2 (passes a and b)

Pass b has one finding (F01, P2). Pass a's C01 overlaps it, so one section settles both. The other
corrections and format notes of both passes each get their own section. Files changed:
`packages/ToricWeakFactorization/README.md` and `packages/ToricWeakFactorization/Suggested.lean`
(one docstring sentence). `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged, and
no supplier gap is needed.

## RT-ToricWeakFactorization~2b/F01, RT-ToricWeakFactorization~2a/C01 (P2) — applied

Changed: 3.6 keeps its statement (any common support S) without routing through 6.2. The new route
completes both fans first (1.1) and cuts the region. Lattice-point star subdivisions make every cone
project into a cone of the first completion; the route restricts to S, then continues as before
(1.4, 3.5, 3.4, 2.5, 3.3). This is pass b's repair (a).

Evidence. Both passes are right: the old Layer 3 Dependencies named 6.2, and Layer 6 needs Layer 3.
Pass a's alternative, moving the arbitrary-support case after 6.2, would make 3.6 a corollary of the
factorization theorem. It would also change the plan's statement of 3.6. Repair (a) keeps that
statement and needs no later layer. The new route, checked step by step:

- *Hyperplane step.* For a facet hyperplane `H = ker ℓ` of the completion Δ̄ and a two-dimensional
  cone `⟨a, b⟩` with `ℓπ(a) > 0 > ℓπ(b)`, the point `u = ℓπ(a)·b − ℓπ(b)·a` is a lattice point in the
  relative interior of `⟨a, b⟩` with `ℓπ(u) = 0`. The new two-dimensional cones `⟨u, c⟩` (c = a, b
  or a ray of the link) are not cut, so the number of cut cones drops by exactly one.
- *No vertical ray.* `π(u) = 0` would make `π(b)` a negative multiple of `π(a) ≠ 0`, against
  salience of the projection of a π-strictly convex cone. In rank one no π-strictly convex cut cone
  exists at all: `x = |π(b)|a` and `y = π(a)b` have opposite projections.
- *Restriction.* Take p over S and C the smallest cone containing p. Then `π(C)` lies in a cone σ̄ of
  Δ̄ (the straddling argument of 1.3), and `π(p) ∈ relint π(C)` lies in a face F of σ̄ belonging to
  Δ. Hence `π(C) ⊆ F ⊆ S`. Lowest points over S are the same in the subfan, so its lower boundary is
  the restriction of `π(∂₋)`, an iterated star subdivision of Δ (1.4's restriction statement).
- *Degenerate cases.* For S = ∅ the subfan is empty. For S = {0} it is the zero cone. For S = V
  there are no hyperplane steps (the plain complete-support route). In rank 0 the cut is `{0}`.
- *Witness* (reviewer's orthant, kept as the Check, extended). With ℓ = x₃,
  `u = (1,1,1,0) + (1,1,−1,0) = (2,2,0,0)`. The step replaces ω by `⟨(1,1,1,0),(1,1,0,0)⟩` (over the
  orthant) and `⟨(1,1,0,0),(1,1,−1,0)⟩` (dropped at restriction). With completed levels ω still
  meets them only where `2t + |u| = 0`, that is in 0.

*Needs:* of 3.6 is now 1.1, 1.3, 1.4, 2.2, 2.5, 3.3, 3.4, 3.5 and ConeComplexesAndSubdivisions §3.3.
Layer 3 Dependencies is now "Layers 0, 1 and 2; ConeComplexesAndSubdivisions §3.3". The same pattern
was checked elsewhere. The only other forward mention of Layer 6 in Layer 3, the remark in 3.7, is
not a dependency, and it now says "6.2 (i) below, whose route does not use this item". The
Summary's "collapsible cobordisms between complete fans" and the same phrase in the module
docstring of `Suggested.lean` now read "collapsible cobordisms from projectivity".

## RT-ToricWeakFactorization~2a/C02 (small correction) — applied

Changed: in 4.4, "only of smaller type" becomes "only of smaller invariant (a larger type number,
4.1)". "Leaves only n-cones of smaller type" becomes "of smaller invariant (a type (4) cone gives one
of type (5), and a type (5) cone none)".

Evidence: Włodarczyk 2009, Lemma 4.5.2 and its proof (wlodarczyk2009 lines 1301–1307), and
Lemma 4.5.3 with its proof (lines 1312–1324). Type (4) gives one n-cone of type (5), and type (2)
gives types (3), (4), (5). Type (5) gives only m-cones with `m < n`. Read with the type number,
the old wording was false. No other "smaller type" phrase is in the README.

## RT-ToricWeakFactorization~2a/C03 (small correction) — applied

Changed: the "From TauCetiRoadmap.WeilConjectures" contract now states what 1.4 consumes from §6.3. It
is a regular subdivision that is absolutely projective in the function form of Conventions:
rational, linear on its cones, convex on V, and additive only within cones. 1.4's route and Scope
say the same.

Evidence: WeilConjectures §6.3 on main states the regular projective subdivision only inside a
proof-route bullet, and in the language of projective toric varieties, so the form consumed had to
be named. Pass a's second suggestion, a hyperplane-arrangement route without the citation, was
checked and is correct. For `ℙ²` it gives the hexagon fan, with `f = |x₁| + |x₂| + |x₁ − x₂|` and
`f(e₁) + f(e₂) = 4 ≠ 2 = f(e₁ + e₂)`. It was not adopted, because ConeComplexesAndSubdivisions
(Scope, at its open head) assigns "the regular absolutely projective subdivision of every complete
fan" to WeilConjectures §6.3. Proving it here would plan that item a second time.

## RT-ToricWeakFactorization~2a/N01 (format note) — applied

Changed: 0.3 now reads "(ConeComplexesAndSubdivisions §6.2), read as a subdivision of D through the
composition of subdivisions (stated in §2.1 for cone complexes … and presupposed for generalized
cone complexes by the composite statements of §6.2)". The old text was "the composition of
subdivisions there". The *Needs:* line already listed §2.1.

Evidence: at ConeComplexesAndSubdivisions' head, §2.1's second bullet states the composition of
subdivisions. §6.2 states only that "the permanence statements of 4.3 for composites hold" for
generalized complexes.

## RT-ToricWeakFactorization~2b/C01 (small correction) — applied

Changed: 7.3 had "onto the lattice of the cell of its image cone". It now reads "onto the lattice of
its image cone, that is, onto the points of the lattice of the cell of the target containing the
image that lie in the span of the image (`TauCeti.Toric.coneSublattice`)". The 7.3 *Needs:* line
gains Tau Ceti `TauCeti.Toric.coneSublattice`.

Evidence: `TauCeti.Toric.coneSublattice i σ` is `(span ℝ σ).toAddSubgroup.comap i`
(`TauCeti/Geometry/Toric/Algebraic/Cone/Sublattice.lean`, line 52). On the reviewer's example, the
ray cell through `(1,1)` of the subdivided quadrant has lattice `ℤ(1,1)`, mapped onto
`ℤ² ∩ ℝ(1,1) = ℤ(1,1)`. Under the old reading the target is `ℤ²`, of rank 2, and no isomorphism
exists.

## RT-ToricWeakFactorization~2b/N01 (format note) — applied

Changed: in 4.4, "a box point w of `π(τ)`" becomes "a nonzero box point". The face `δ_{−sgn(δ)}`
now has "a nonzero box point". The same pattern in 4.5 ("the centres `(π|τ)⁻¹` of box points")
now reads "of nonzero box points".

Evidence: ConeComplexesAndSubdivisions §3.1 counts 0 as a box point, so 0 is the only box point of a
regular cone, and a star subdivision at 0 is not defined. The Check of 4.5 uses the nonzero box point
`(1,1)` of `⟨e₁,(1,2)⟩`.

## Checks run

- **Elaboration.** `lake env lean packages/ToricWeakFactorization/Suggested.lean`, run from the
  content checkout, exits 0. The only messages are six "declaration uses `sorry`" warnings, one per
  theorem (lines 99, 112, 228, 252, 273, 287); there are no errors.
  `TauCeti.Geometry.Toric.Algebraic.Fan.StarSubdivision` was already built.
- **Signatures.** I elaborated one scratch file with `#check @name` for all 23 declarations, and it
  exits 0. Every type is the one in the worker's elaborated signatures, and none lost a binder (the
  file has no `variable` line). No statement changed this round; only one docstring sentence did.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 46 roadmaps, 199 edges, 0 problem(s)`.
  There is no UPWARD, CYCLE or `moved:` line.
- **Citations.** `roadmaps resolve` finds no cross-roadmap citation and no Lean name missing.
  `TauCeti.Toric.coneSublattice` was checked by hand at the pin.
- **Scratch gate.** README, Suggested.lean and metadata.toml were run through `gate … --base HEAD~1`
  in a scratch repository whose base is this package at the head commit. Every count is 0, and the
  result is `OK`.

## Adversarial pass on the statements added or changed

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.6, hyperplane step | orthant witness, ℓ = x₃ | `u = 1·(1,1,−1,0) − (−1)·(1,1,1,0) = (2,2,0,0)`; `ℓπ(u) = 0`; `π(u) = (2,2,0) ≠ 0` | sound |
| 3.6, count of cut cones | star subdivision at u ∈ relint⟨a,b⟩ | removed: `⟨a,b⟩`; added: `⟨u,c⟩` with `ℓπ(u) = 0`, never cut; net −1 | terminates |
| 3.6, vertical ray excluded | rank 1, H = {0} | a cut cone needs `π(a) > 0 > π(b)`; `x = |π(b)|a`, `y = π(a)b` give `π(x) = −π(y) ≠ 0`, against π-strict convexity | no step needed |
| 3.6, restriction to S | S = orthant; S = ∅; S = {0}; S = V | subfan = cones over the orthant; ∅; {0}; everything, with no steps | sound |
| 3.6 Check | ω against uncompleted and completed levels, and vertical cones | `−(2t+u) = 0, u ≥ 0` gives 0; `−(2t+|u|) = 0` gives 0; `(t,t,u)` a multiple of `eᵢ` gives 0; `(1,1,0,0)` at height 0, between −2 and 2 | true |
| 4.4, invariant order | types (2), (4), (5) under Lemma 4.5.3 | (2) → (3),(4),(5); (4) → (5); (5) → m < n only; invariants `(n,−5) < (n,−4)` | true as reworded |
| 4.4, box point | `⟨e₁,(1,2)⟩`, box points 0 and `(1,1)` | lift of 0 is 0 (no star subdivision); lift of `(1,1)` is `(1,1,½)`, scaled to `(2,2,1)` | nonzero needed |
| 7.3, lattice clause | quadrant subdivided at `(1,1)`, with itself | ray cell: `ℤ(1,1) → ℤ²∩ℝ(1,1) = ℤ(1,1)`, iso; 2-cell `⟨e₁,(1,1)⟩`: `ℤ² → ℤ²`, iso; old reading: rank 1 against rank 2 | true as reworded |
| 1.4 contract (function form) | fan of `ℙ¹`; WeilConjectures §6.4 fan | `ψ = |x|`: `ψ(1) + ψ(−1) = 2 ≠ 0 = ψ(0)`; §6.4: no such ψ (not absolutely projective) | matches `IsAbsolutelyProjective` |
| 0.3 citation | ConeComplexesAndSubdivisions §2.1, §6.2 at head | §2.1: "a subdivision of the subdivided complex … refining" (composition); §6.2: composites of 4.3 only | citation accurate |
| 3.7 remark | 6.2's *Needs:* 0.1, 0.2, 0.4, 6.1; 6.1's: 0.1, 0.2, 3.2, 5.2–5.4 | 3.7 not among them | no cycle |

## Ownership, suppliers, sources

- **Ownership.** The new 3.6 route introduces no new object: completions (1.1), star subdivisions at
  lattice points (ConeComplexesAndSubdivisions §3.3), restriction to a subfan (1.4's route), and the
  straddling argument of 1.3. For C03, ownership was checked against main and the open heads with
  `roadmaps grep`. Only WeilConjectures §6.3 (main) and the Scope of ConeComplexesAndSubdivisions
  (open, earlier in the order) speak of projective subdivisions of complete fans, and the latter
  assigns them to the former. So this roadmap cites WeilConjectures §6.3 and does not reprove it.
- **Suppliers.** No supplier was added or removed, and no supplier gap is declared.
- **Sources.** No source was fetched and `needs-references.toml` was not written. Locators were
  checked in the cache: amr1999, proof of Theorem 2.3 (lines 403–433), which embeds the two fans
  without completing them; wlodarczyk2009 §4.2 and Lemmas 4.5.2–4.5.3 (lines 1165–1187, 1301–1324).

## For the maintainer

- **Plan drift.** `design/plan.json` is outside this job's edits except `gaps`. Its target 3.6
  keeps the statement the README states. Its prerequisites lack `target:1.3` and
  ConeComplexesAndSubdivisions §3.3, which the new route needs. Its 1.4 still lists WeilConjectures
  §6.3, as the README does.
- **Names.** No Lean name changed. No roadmap needs to update a citation.
- **Questions for the author.** Pass a asked whether 3.6 stays a theorem of its own. It does, with
  a route inside Layers 1–3, and Layer 1 serves it. Pass b asked about the form taken from
  WeilConjectures §6.3; the contract now states it (C03). If WeilConjectures states §6.3 only for
  varieties, its implementer has to supply the function form named there.
- **Source issue.** The amr1999 Theorem 2.3 gap (the cut taken without completing the fans) is now
  repaired in the 3.6 route itself, which completes the fans first, and is named there.
