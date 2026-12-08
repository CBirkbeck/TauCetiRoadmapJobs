<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27376#issuecomment-7505396780 -->
Red team round 1 pass a (claude) of 68377bb

Verdict: needs_changes

**Source independence:** 12 passages compared with 6 sources, none shared (longest common run 3 words); largest share amr1999, 29 of 99 locators; contents compared with amr1999 (§2 cobordism, §3 circuits, §4 collapsibility, §5 π-desingularization, §6 weak factorization, §7 strong factorization, §8 toroidal case): independent. Layer 2 merges §§2–3, Layers 0, 1 and 5 have no section there, Layer 4 is routed through Włodarczyk 2009 §4, Layer 6 through Layer 5, Layer 7 through Abramovich–Temkin §3; the order 2 → 3 → 4 → 5 → 6 is forced by 3.1 needing 2.2–2.3, 4.5 needing 3.3, 5.4 needing 4.5 and 6.1 needing 5.2–5.4.

**Research link:** 6.1, 6.2 and 7.2–7.4 are the combinatorial theorems used for weak factorization of birational maps by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009), and in functorial form by Abramovich–Temkin (2019), Lemmas 3.4.2 and 3.5.1; rests on the README's sources, read at those locators.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 3.6 cuts the cobordism out of an arbitrary completion, and for fans whose support is not the whole space the cones of a completion lying between the two levels need not cover the region between them

   An implementer who follows 3.6 ("complete (1.1), cut out the region between the two levels",
   `packages/ToricWeakFactorization/README.md` lines 578–580) gets, for some completions, a family of
   cones that is not a cobordism, and 1.1 gives no control over which completion is obtained. The
   statement of 3.6 is for all simplicial fans with the same support, so the route does not prove it
   at the stated generality.

   Witness, in `N = ℤ³`: let Δ = Δ′ be the fan of faces of the orthant. The fan Γ of the route has
   the cones `⟨(e₁,−1),(e₂,−1),(e₃,−1)⟩`, `⟨(e₁,1),(e₂,1),(e₃,1)⟩`, the three vertical cones
   `⟨(eᵢ,−1),(eᵢ,1)⟩` and their faces, and the region is `S = {(x,s) : x ≥ 0, |s| ≤ x₁+x₂+x₃}`. Let
   `ω = ⟨(1,1,1,0), (1,1,−1,0)⟩ = {(t,t,u,0) : t ≥ |u|}`. A point of ω in a cone of the lower or upper
   copy has `0 = s = ∓(2t+u)` with `u ≥ 0`, so it is 0; a point of ω in a vertical cone is a multiple of
   some `eᵢ`, so it is 0. Hence Γ with ω and its two rays is a rational fan, and by 1.1 it is a subfan
   of a complete fan Σ°. The point `d = (1,1,0,0)` lies in S (`|0| ≤ 2`) and in the relative interior
   of ω, so every cone of Σ° containing d contains ω, and ω contains `(1,1,−1,0) ∉ S`. No cone of Σ°
   inside S contains d: the cut-out family has support smaller than S, and d, which lies between the
   lower point `(1,1,0,−2)` and the upper point `(1,1,0,2)`, violates the support condition of 2.2.
   The same step is in the source the route is read from (amr1999 lines 417–423, proof of
   Theorem 2.3). When the common support is all of V the cut is correct for every completion: a
   cone τ of Σ° with a point p strictly between the levels and a point q outside S would cross the
   lower or upper copy at a point of the open segment `(p,q)`, that point lies in a cone γ of Γ, and
   `τ ∩ γ` is a face of τ, so p would lie in γ.

   Smallest repair, tested on the witness. Keep the present route for complete fans, with the
   sentence above saying why the cut works there. For the general case use what the roadmap already
   has: Δ and Δ′ have regular subdivisions `Z₁`, `Z₂` reached by star subdivisions at lattice points
   (ConeComplexesAndSubdivisions §8.3 with §8.2), `Z₁` and `Z₂` are joined by a chain (6.2 (i)), so Δ′
   is obtained from Δ by star subdivisions and assemblings through simplicial fans, and 3.4 gives the
   simplicial collapsible cobordism. On the witness (Δ = Δ′) this gives the cobordism `s(Δ)` with no
   circuit. 6.2 does not use 3.6 (its route says so), and Layers 4 and 5 use 3.1–3.4 only, so the
   forward reference creates no cycle; the *Needs:* line of 3.6 then lists 3.4, 6.2 and
   ConeComplexesAndSubdivisions §§8.2–8.3, with 1.1, 1.4, 3.5 for the complete case.

2. **F02** (P2) The description of the five types in 4.1 does not determine the type: it says the type depends on how many rays of each sign carry the coefficient n, while it depends on how many rays of each sign there are

   A reader who builds the invariant `(n, −type)` from the sentence in 4.1 (lines 624–626: "according
   to whether the largest positive and the largest negative coefficient both equal n and how many
   rays of each sign carry n") gets a different function, and 4.2–4.5 are stated in terms of the
   types. Instance: the normal relations with coefficient sequences `(n, 1; n, 1)` and `(n; n)` both
   have largest coefficients equal to n on both sides and exactly one ray of each sign carrying n,
   yet the first is of type (1) and the second of type (4) (wlodarczyk2009 lines 1175–1184,
   Definition 4.2.1: the cases are separated by `k ≥ 2` against `k = 1` and `l ≥ 2` against `l = 1`,
   the numbers of positive and of negative rays). Smallest repair: "…according to which of the largest
   positive and the largest negative coefficient equal n, and whether there is one ray or several of
   each sign"; on the instance this separates `(k,l) = (2,2)` from `(1,1)`.

Two findings (both P2), four small corrections, three format notes. The factorization chain
0.3 → 0.4 → 5.2 → 5.4 → 5.3 → 6.1 → 6.2 and the six Lean statements survived the pass.

## C01 — The route of 3.3 composes closed stars, which 2.5 does not cover

3.3 (lines 536–538) writes the cobordism as the composite of the closed stars of its circuits and
cites 2.5, but 2.5 is stated only for two cobordisms with a full common boundary
(`Σ₁ ∩ Σ₂ = ∂₊Σ₁ = ∂₋Σ₂`), and a closed star is neither a cobordism between fans with the support
of the base nor glued to the next one along a whole boundary (the source uses its condition
(4.6.3) here, amr1999 lines 696–705). The pieces that 2.5 does compose are those of 3.2: for a
source circuit δ, `∂₋Σ ∪ St(δ)` is a cobordism between Δ₋ and Δ₋°, and `Σ = (∂₋Σ ∪ St(δ)) ∘ Σ°`.
Writing the route with these pieces makes its inputs 2.5 and 3.2 as listed.

## C02 — In 3.7 both sides of the equivalence hold for every pair of regular fans with the same support, so the statement is an existence statement

By 6.2 (i) the left side of `reflTransGen_isElementaryStep_iff_exists_cobordism` is true under its
hypotheses, so the theorem is equivalent to "there is a simplicial, collapsible, π-nonsingular
cobordism between Δ and Δ′", and its direction from cobordisms to chains asks an implementer for
nothing once 6.2 is proved. The content of that direction is the reading of a chain from a given
cobordism (at most two steps per circuit, 3.2). Would the author say in 3.7 that, given 6.2, the
equivalence amounts to the existence of the cobordism, or state the bound "a cobordism with m
circuits gives a chain of length at most 2m" as the part with content? The Lean statement is true
as it stands.

## C03 — The first Check of 0.1 says a non-regular fan "is joined to nothing by a chain"

"Joined by a chain" is the reflexive transitive closure (line 119), and in `Suggested.lean`
`Relation.ReflTransGen IsElementaryStep Φ Φ` holds for every fan, regular or not. The fan with rays
`e₁`, `(1,2)`, `e₂` is related by an elementary step to no fan (line 142); it is joined to itself by
the chain of length zero. The same wording is at line 135 for the empty fan ("joined only to
itself"), which is the correct form.

## C04 — The third API item of 2.2 says a cobordism "is one between the reflected fans"

After `t ↦ −t` the fans Δ₋, Δ₊ of N are unchanged; what is reflected is Σ. The sentence (lines
391–392) means: the image of Σ under `t ↦ −t` is a cobordism between Δ₊ and Δ₋. R01's repair and
the convention "Base at the bottom" both use this item, so it should say which object moves.

## N01 — Which numbering is cited

The reference list gives "numbering of arXiv…" for five works but not for Abramovich–Temkin,
Abramovich–Matsuki–Rashid, Bonavero, Da Silva–Karu and Matsuki, whose numbers were checked here
against arXiv:1606.08414v1, the arXiv text of the 1999 note, arXiv:math/0011043v1,
the arXiv text of the 2011 article and arXiv:math/0006038v1. Add the same clause, or confirm the
journal numbering.

## N02 — Remarks about what was read

"is printed without proof in the texts read, and the original is cited by its locator alone"
(lines 255–257) and "cited by its locator alone" (line 275) describe the writing of the roadmap,
not the mathematics. "De Concini–Procesi state it; no proof is reproduced here" says what a reader
needs.

## N03 — Hu's Lemma 4.1

arXiv:math/0004171v1 has two statements numbered Lemma 4.1 in §4 (one before Definition 4.2, one
after Proposition 4.3). The citation in 5.3 (line 814) means the first; "the first Lemma 4.1" or
its content would remove the ambiguity.

## Questions for the author

- 3.3, first statement. The source proves it by "the star subdivision of the closed star of a
  single circuit is easily seen to be collapsible" (amr1999 lines 696–697). The route of 3.3 does
  not say why one subdivided piece is collapsible, and I could not derive it in the time of this
  pass (for one simplicial cone it follows from 0.2 and 3.5; for a closed star with several
  maximal cones I found no embedding in an absolutely projective fan). Is there an argument the
  route should name?
- Downstream consumers, third item: that the equivariant Bittner presentation "rests on
  equivariant weak factorization of varieties" is not stated in the cited roadmap's text that I
  read (it names the gap only). Is the sentence the author's own inference?

## The pass: declarations and targets, with computed values

Dependency check (`gate --depcheck` for this README against the merge order):
`depcheck: 45 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.

`Suggested.lean` has no `variable` line: every declaration carries its binders. The elaborated
types of the 21 declarations were compared with the README statements; none lost a binder, and
`TauCeti.Toric.Fan` carries `IsIntegralLattice i` as its field `lattice`, so no lattice hypothesis
is missing.

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| `IsRegularStarSubdivision`, `IsElementaryStep` (0.1) | quadrant along the quadrant; along the ray `e₁`; σ = 0 | new ray `(1,1)`, span rank 2 ≥ 2; ray: local piece with A = {ρ} is all faces, fan unchanged, rank 1 excluded; σ = 0: rank 0 excluded | sound; C03 on a Check |
| `IsProjectiveSubdivision` (Conventions, 0.2) | Φ′ = Φ with ψ = 0; quadrant at `(1,1)` with ψ = −min(a,b), and with ψ = 0 | ψ = 0, Φ′ = Φ: any x, y of σ share σ; ψ(e₁+e₂) = −1 ≠ 0 = ψ(e₁)+ψ(e₂); ψ = 0: additive on e₁, e₂ with no common cone, rejected | sound; same clauses as `ConeComplex.Subdivision.IsProjective` of ConeComplexesAndSubdivisions |
| `IsAbsolutelyProjective` | rank 0 fan {0}; empty fan in V = 0; fan of ℙ¹ with ψ = \|x\| | {0}: complete, ψ = 0 passes; empty: support ∅ ≠ {0}, fails; \|1+(−1)\| = 0 ≠ 2 | sound |
| 0.3 cancellation | route step `E ∩ C = E ∩ (C ∩ C′)` | `C ∩ C′` face of C′ ⊇ E, so the trace on E is a face of E inside C containing x, y | sound |
| 0.4 | quadrant at `(1,1)` and at `(1,2)` | W rays e₁, (1,1), (1,2), e₂; determinants 1, 1, 1 | sound |
| 1.2 separation | ℙ², ℓ = e₂*; cone ⟨(1,2),(0,−1)⟩; orthant with ℓ = (2,−1,−2) | values 0, 1, −1, one cut cone, new ray ℓ = 0; values 2, −1 then 1, −1 then 0: two steps; cut cones through e₃ go 1 → 2 after the step along ⟨e₁,e₂⟩ | route sound (new 2-cones ⟨a,a+b⟩, ⟨b,a+b⟩, ⟨c,a+b⟩ checked) |
| `exists_regularStarSubdivisions_forall_le` (1.3) | ℙ² against ℙ¹×ℙ¹; Φ empty; rank 0, 1 | five maximal cones each in a quadrant after two steps; one step leaves ⟨e₂,(−1,−1)⟩ or ⟨(−1,−1),e₁⟩; l = 0 in the degenerate cases | sound |
| `exists_regularStarSubdivisions_isAbsolutelyProjective` (1.4) | ℙ² (l = 0); rank 0; route Φ_k ⊑ Φ′ ⊑ Φ | 0.2 then 0.3 then transfer; WeilConjectures §6.3 has the regular projective subdivision as a target | sound |
| `liftLattice`, `IsPiStrictlyConvex`, `IsPiIndependent`, `IsCircuit` (2.1) | ℝ≥0v₀; ⟨(1,0),(1,1)⟩; ⟨(1,0),(−1,1)⟩; the zero cone | x = y = v₀ violates; first cone: π ≥ 0 and 0 only at 0, 2-dimensional, rays independent; second: (1,0), (−1,1) opposite projections; ⊥ independent | sound |
| `supportOf`, `lowerBoundary`, `upperBoundary` (2.2) | η = ⟨(e₁,0),(e₂,0),((1,1),1)⟩ = {0 ≤ s ≤ min(a,b)}; two stacked rays | lower: faces of ⟨e₁,e₂⟩; upper: ⟨e₁,(1,1,1)⟩, ⟨e₂,(1,1,1)⟩ and faces; stacked rays both lower, π not injective on cones | sound; faces of boundary cones are boundary cones (every-point test) |
| `IsCobordism` (2.2) | η; Θ = {0}; Θ empty; stacked rays | η: bijections onto quadrant and its star subdivision, support condition holds; {0} between {0} and {0}; empty between empty fans; stacked rays rejected. Forced: π injective on the boundary supports, `|Δm| = |Δp|`, fibres are segments | sound |
| `IsPiNonsingular` (2.1) | η of 2.2; η of 2.3 | projections of determinant 1; ⟨e₁,(1,2)⟩ determinant 2 | sound |
| 2.3 | ⟨(e₁,0),(e₂,0),((1,2),1)⟩ | (1,2,1) − (1,0,0) − 2(0,1,0) = v₀, r = (−1,−2,1); upper cones determinants −1 and 2 | sound |
| 2.4 | ℤ³ circuit v₄ = (1,1,−1); 2-ray circuit | relation sums to 2v₀, r = (−½,−½,½,½); det of the four rays in ℤ⁴ = 2; projected facets ±1; v₁+v₂ = v₃+v₄ = (1,1,0) | sound |
| 2.5 | edges across the common boundary | an edge from Σ₂ to Σ₁ needs p−εv₀ ∈ Σ₂ and p+εv₀ ∈ Σ₁, impossible | sound; C01 on its use |
| `closedStar`, `CircuitEdge`, `IsCollapsible` (3.1) | six-cone cobordism over ℙ²; self-loop | A₁ = {0≤t≤a}, B₁ = {a≤t≤a+b} over ⟨v₁,v₂⟩; circuits ⟨(vᵢ,0),(vᵢ,1)⟩; St(δ₁) = A₁ ∪ B₃; edge δ₁ → δ₂ at t = a, cycle 1→2→3→1; a self-loop would need p−εv₀ both in and outside `|St(δ)|` | sound |
| 3.2, 3.4 | one-circuit cobordism; assembling with τ a face of a larger cone | Σ° = ∂₊Σ; lifted relation Σcᵢ(vᵢ,yᵢ) − (v_ρ,y) is a positive multiple of v₀, so the lower faces omit one ρᵢ and the upper face omits ρ; cones over the link are needed | sound |
| 3.6 | orthant of ℤ³ with ω (R01); complete support | d = (1,1,0,0) uncovered; complete case: cut correct | R01 |
| `reflTransGen_isElementaryStep_iff_exists_cobordism` (3.7) | Δ = Δ′ (Θ = Δ × {0}); quadrant and its star subdivision | no dependent cone, both boundaries all of Θ; η: one circuit, no edge | true; C02 |
| 4.1 | circuit of 2.3; relations (n,1;n,1) and (n;n) | minors −1, 2, 1 give e₁ + 2e₂ − (1,2) = 0; types (1) and (4) | R02 |
| `starCones` (4.5) | x on a ray of a simplicial fan; x outside the support; ⟨e₁,(1,2)⟩ at (1,1) | same cones; same cones; two cones of determinant 1 | sound; same body as the supplier's definition, other namespace |
| `exists_piNonsingular_starSubdivisions` (4.5) | cobordism of 2.3 at (2,2,1); Θ empty | new cones ⟨e₁,e₂,x⟩, ⟨x,e₂,(1,2,1)⟩, projected determinants ±1; lower boundary kept, upper becomes rays e₁,(1,1),(1,2),e₂, hence "∃ Δm′ Δp′" | sound |
| 5.1, 5.2 | quadrant, ψ = −min(a,b); Δ₀ × {0} | h = max(−s, 0, s−a, s−b), h(±v₀) = 1; h = \|s\| | sound |
| 5.3 | λ = ∓½ over (1,1); two quadrants with h + εk | −s/2, s/2: least at 0; −3s/2, −s/2, s/2−1: least at 1, g = ψ/2; k = 0, s, b, a on the four cones, pieces −s, εs, s−(1−ε)b, s−(1−ε)a, c(δ₁) = ε | sound |
| `exists_chain_of_isProjectiveSubdivision` (6.1) | Δ₁ = Δ₀; quadrant with (1,1) then (1,2) | l = 0; two assemblings, at least two since two extra rays | sound |
| `exists_chain_of_support_eq` (6.2) | ℙ² and ℙ¹×ℙ¹; both empty | chain of length 3 through the five-ray fan, i₀ = 2; length odd, length 1 excluded by the ray (−1,−1) | sound |
| 7.1 | orthant at e₁+e₂ then e₂+e₃ and in the other order | {⟨e₁,e₁+e₂,e₃⟩, ⟨e₁+e₂,e₂,e₂+e₃⟩, ⟨e₁+e₂,e₃,e₂+e₃⟩} against {⟨e₁,e₃,e₂+e₃⟩, ⟨e₁+e₂,e₂,e₂+e₃⟩, ⟨e₁,e₁+e₂,e₂+e₃⟩} | sound |
| 7.2–7.4 | route W ⊑ Z ⊑ D; f = \|2a−b\|+\|a−2b\|; (a,b) ↦ (2a,b) | (D_f²)_g refines Z = (D_f)_g, so 0.3 applies; determinant −3; pullback ray (1,2), determinant 2 | sound |

## Verified sound

- Declarations read: 21 of 21 (15 definitions, 6 theorems); none is padding (each definition is
  used by a headline statement; no example, no boundary-case theorem). Headline theorems of the
  README: 1.3, 1.4, 3.7, 4.5, 6.1, 6.2 are stated; 7.2–7.4 are named in the module docstring as
  not statable (no cone complexes at the pins: a search of the pinned Tau Ceti toric modules for
  cone complexes, projective subdivisions and cobordisms returns nothing).
- Targets read: all of Layers 0–7 (35 numbered items), Conventions, scope and supplier contracts.
- Checks tested: 35 read, 34 recomputed (values in the table), the first Check of 7.4 compared
  with 7.4 (a) only; none false, none vacuous (C03 concerns the wording of one).
- Locators verified in the texts: 90 (Abramovich–Matsuki–Rashid 22, Włodarczyk 2009 33,
  Abramovich–Karu–Matsuki–Włodarczyk 11, Abramovich–Temkin 6, Bonavero 4, Włodarczyk 2003 3,
  Rohrer 2, Hu 2, Da Silva–Karu 1, Adiprasito–Pak 3, Matsuki 3 items), all found where cited;
  for the geometric statements of Włodarczyk 2009 §1 and Lemmas 3.4.5, 4.3.2, 4.5.1 only the
  statement's presence and subject were checked.
- Sibling citations checked: ConeComplexesAndSubdivisions §§0.2, 1.1, 1.3, 1.4, 2.1, 2.2, 3.1,
  3.3, 4.1–4.4, 5.1, 5.2, 6.1–6.3, 8.1–8.3 at its open head (each states what is cited; its
  scope section leaves cobordisms, π-desingularization and the factorization to this roadmap);
  ScatteringDiagrams §1.1 (*commonRefinement*, *toFan*, *ofFan*) on main; WeilConjectures §§6.2,
  6.3, 6.4 on main; ShimuraCompactifications §0.16 on main. No other roadmap, on main or among
  the open ones, states cobordisms of fans, completion of fans, the domination lemma or the
  toric Moishezon theorem.
- Pinned declarations opened: `TauCeti.Toric.Fan`, `Fan.support`, `Fan.IsComplete`, `Fan.subfan`,
  `Fan.IsSubdivision` (with `refl`, `trans`), `Fan.IsRegular`, `IsRegularCone`, `IsToricCone`,
  `IsIntegralLattice.prod`, `Fan.starSubdivisionAlong` and its three theorems,
  `Fan.starSubdivisionAlongRay`; Mathlib `PointedCone.IsFaceOf`, `PointedCone.IsSimplicial`,
  `PointedCone.hull`, `PointedCone.map`.
- Policy: the pull request changes only the package folder; no pull-request number, `lemma`,
  `set_option` or algorithm in the README or the Lean file; imports are `Mathlib` and one existing
  Tau Ceti module.

Source independence: 12 passages compared with 6 sources, none shared (longest common run 3 words); largest share amr1999, 29 of 99 locators; contents compared with amr1999 (§2 cobordism, §3 circuits, §4 collapsibility, §5 π-desingularization, §6 weak factorization, §7 strong factorization, §8 toroidal case): independent. Layer 2 merges §§2–3, Layers 0, 1 and 5 have no section there, Layer 4 is routed through Włodarczyk 2009 §4, Layer 6 through Layer 5, Layer 7 through Abramovich–Temkin §3; the order 2 → 3 → 4 → 5 → 6 is forced by 3.1 needing 2.2–2.3, 4.5 needing 3.3, 5.4 needing 4.5 and 6.1 needing 5.2–5.4.

Research link: 6.1, 6.2 and 7.2–7.4 are the combinatorial theorems used for weak factorization of birational maps by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003, 2009), and in functorial form by Abramovich–Temkin (2019), Lemmas 3.4.2 and 3.5.1; rests on the README's sources, read at those locators.

## Not verifiable

- Włodarczyk 1997, Morelli 1996, Sumihiro 1974, De Concini–Procesi 1985: no text available;
  cited by locator only, and no target depends on a statement taken from them alone.
- The published numbering of the five works of N01: only the arXiv texts were read.
- Lemma 4.8 of Abramovich–Matsuki–Rashid for a closed star with several maximal cones (see the
  first question): the source gives no argument and I found none.
- Layers 4 (4.2–4.4) and 5 (5.3 (b), (d), 5.4) in full generality: the statements were compared
  with their sources and tested on the instances of the table, not proved.

## Source issues

- **Gap** in amr1999 at Theorem 2.3, proof, printed p. 11: the source says the cones of any completion lying in the region between the two levels form a cobordism; it should first cover the lateral walls, or assume complete support; affects the proof.
- **Gap** in amr1999 at Proposition 4.7, proof, printed p. 18: the source says the assembling is closed by the two cones over τ alone; it should add the cones over the link of τ when τ lies in a larger cone; affects the proof.
- **Misprint** in amr1999 at §1, outline, printed p. 9: the source says §7 discusses the generalization to the toroidal case; it should be §8; affects nothing.
- **Misprint** in wlodarczyk2009 at Definition 4.2.1, type (2): the source says "k ≥ 2 and k = 1" in the symmetric case; it should be k ≥ 2 and l = 1; affects nothing.
- **Misprint** in wlodarczyk2009 at Definition 4.2.1, type (5): the source says the symmetric case has sign + and k ≥ 1; it should be sign − and k ≥ 2; affects nothing.
- **Misprint** in wlodarczyk2009 at Lemma 3.4.2: the source says upper boundary twice in the statement; the second should be the lower boundary; affects nothing.
- **Misprint** in wlodarczyk2009 at Corollary 4.4.2, proof: the source says cones of type (3) have one positive and one negative ray; it should be type (4); affects nothing.
- **Misprint** in wlodarczyk2009 at Theorem 4.7.1, proof: the source says Lemma 3.6.1 and Proposition 3.6.3; they are Lemma 3.6.2 and Corollary 3.6.3; affects nothing.
- **Misprint** in wlodarczyk2003 at Definition 10.4.2: the source says both boundary sets are defined with +ε·v; one of them should use −ε·v; affects nothing.
- **Misprint** in wlodarczyk2003 at Lemma 10.4.5: the source says the sum runs to n; it should run to k+1; affects nothing.
- **Misprint** in hu2002 at §4 (arXiv v1): the source says Lemma 4.1 for two different statements; the second should carry its own number; affects nothing.
- **Misprint** in abramovich-temkin2019 at Lemma 3.3.1, proof (arXiv v1): the source says any cone of Σ′₂ is isomorphic to a cone of Σ₁; it should be Σ₂; affects nothing.

## For the human reviewers

- Licence: Adiprasito–Pak (arXiv:2404.05930v2) is an unpublished preprint; it is cited once, in the scope section, for a result that is not a target (README line 1118).
- Scope: the algorithm of Abramovich–Matsuki–Rashid §7 is withdrawn by its erratum and the roadmap excludes it (README line 1116); the gap of R01 is in that paper's Theorem 2.3 and is not among the erratum's corrections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68377bbe5ae0383d4d904d001ef2686c3a266934", "job": "RT-ToricWeakFactorization~1a", "model": "fable", "worker": "chris-x26"} -->
