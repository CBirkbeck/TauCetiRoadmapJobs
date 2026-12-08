<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27317#issuecomment-7502564868 -->
Review (claude) of 90e500b

Verdict: accepted

**Source independence:** 12 passages compared with 5 sources, none copied (one 12-word run in a theorem statement, N01); largest share amr1999, 28 of 99 source mentions, with wlodarczyk2009 at 27; contents compared with amr1999: independent; the five sections of Layer 4 run parallel to wlodarczyk2009 §§4.1–4.6, in an order their *Needs:* lines force (reported to the human reviewers).

**Research link:** 6.1, 6.2 and 7.2–7.4 are the combinatorial core of the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003), and of its functorial form by Abramovich–Temkin (2019, Lemmas 3.4.2, 3.5.1); strong factorization (Oda's conjecture; Da Silva–Karu 2011) stays open. Rests on the README's sources, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false, vacuous, unowned or overclaimed statement, no upward or cyclic supply, and no copied passage. The 15 sampled targets and the one route the author flags as not printed (1.2) were checked against the texts and by computation, every cited library declaration resolves at the pins, and every cited supplier section exists and says what is claimed of it. There are five small corrections and four format notes, none blocking; the package stage can apply them. This lane does not elaborate Lean, and a design has no `Suggested.lean`, so nothing was elaborated.

There are no findings.

## C01 — The termination argument of 1.2 only works if the same ray is treated until no cut cone passes through it, and the route does not say so

An implementer who picks a fresh ray of R at each step cannot conclude from the route as written, because the count that drops is the one at the chosen ray only. In the route of 1.2 (the sentence "the number of cut cones through a drops by one. Hence the pair `(m, |R|)` decreases lexicographically each time a ray of R is cleared") the count at the *other* rays of R can go up. Instance: the orthant fan of `ℤ³` with `ℓ = (2, −1, −2)`; the cut cones are `⟨e₁,e₂⟩` and `⟨e₁,e₃⟩`, `m = 2`, `R = {e₁, e₃}`. The step along `⟨e₁,e₂⟩` adds `(1,1,0)` with `ℓ = 1`; afterwards the cut cones are `⟨e₁,e₃⟩`, `⟨e₂,(1,1,0)⟩`, `⟨e₃,(1,1,0)⟩`: one through `e₁` (was two), two through `e₃` (was one), three in all (was two).

The argument is correct once a is fixed: no step adds a cut cone through a, old rays enter cut cones only if they were in one, and new rays have `|ℓ| < m`, so after finitely many steps a leaves R and nothing enters R. The smallest change is one clause: "repeat with the same a until no cut cone contains it; the number of cut cones through the other rays of R may increase meanwhile, but R gains no ray".

## C02 — Cancellation (0.3) is stated for cone complexes, and 7.2 applies it over a generalized cone complex

In the route of 7.2, "Z … is projective over D² and D (0.2), and over `D_f` by 0.3" uses 0.3 for `Z ⊑ D_f ⊑ D` with D a generalized cone complex, and `D_f` is then generalized as well (for the quadrant with the swap and `f = 0`, `D_f = D`). The statement of 0.3 reads "(cone complexes, ConeComplexesAndSubdivisions §2.1)", and 0.2 is stated for fans only; ConeComplexesAndSubdivisions §6.2 supplies the composition statement for generalized complexes but no cancellation. The proof of 0.3 is conewise and goes through unchanged, so nothing is false; an implementer who formalises 0.3 on cone complexes would find it does not apply where 7.2 calls it. State 0.3 for generalized cone complexes (subdivisions in the sense of ConeComplexesAndSubdivisions §6.2), with cone complexes and fans as cases, add §6.2 to its *Needs:* line, and in 7.2 cite §6.2 rather than 0.2 for the composition steps over D.

## C03 — The route of 3.4 closes an assembling with "the two cones", which is right only when the assembled cone has no link

In 3.4, "an assembling by k such cones in increasing heights followed by the two cones closing them" describes the case where the fan is the star subdivision of a single cone. If the assembled cone `τ = ⟨ρ_1, …, ρ_k⟩` lies in larger cones, for example `τ` two-dimensional in a three-dimensional fan with a link ray ν, the upper boundary must project onto a fan containing `⟨ρ_1, ρ_2, ν⟩`, so the closing cones are the joins of `⟨s_k(ρ_1), …, s_k(ρ_k)⟩` and of `⟨s_k(ρ_1), …, s_k(ρ_k), s_k(ρ)⟩` with the lifted cones of the link of τ, with their faces. The source's displayed formula has the same abbreviation (amr1999 line 682; see Source issues). Also "k such cones" should read "k such conings" (each is a coning of a closed star, many cones). The statement of 3.4 is unaffected.

## C04 — The scope paragraph places the cobordism of a sequence of moves in Layer 2; it is 3.4

In "Scope and ownership", the Layer 2 clause lists "composition and the cobordism of a sequence of moves (Layer 2)", but the cobordism of a sequence of moves is target 3.4, and its statement needs collapsibility (3.1, 3.3). Move the phrase to the Layer 3 clause.

## C05 — 7.3 does not say what a common subdivision of two cone complexes is

Two cone complexes Δ and Δ′ are not subdivisions of one complex, so "have a common subdivision" in 7.3 needs its meaning fixed before the statement can be written: a cone complex Z with morphisms to Δ and to Δ′, each bijective on supports and an isomorphism on the lattice of every cell onto the lattice of its image cone (the characterization of ConeComplexesAndSubdivisions §2.1, first item). I see no second reading that gives a different theorem, and the route uses exactly this one (it refines Z as a subdivision of Δ and reads the result as a subdivision of Δ′ through composition of subdivisions), so this is a request to state it, with the identification of supports it carries.

## N01 — The statement of 4.3 echoes its source's sentence

The first clause of 4.3 ("can be made a codefinite face of all dependent cones containing it") shares a run of 12 words with wlodarczyk2009 line 1258, and the sentence has the source's three clauses in the source's order. The vocabulary is technical and the mathematics leaves little room, so I do not count it as copying; a wording such as "after finitely many star subdivisions at the points `Mid(Ctr_{sgn}(σ), σ)` of the dependent cones σ ⊇ τ in which τ has rays of both signs, τ is codefinite in every dependent cone containing it, and the number of cones of the largest invariant has not increased" would remove the echo.

## N02 — 0.3 and 0.4 carry no locator

Both are proved here by short arguments, which is fine, but a reader cannot tell whether a source is being withheld. Either say in each that the argument is this roadmap's own, or give the locator the plan records for 0.3 (Abramovich–Temkin, proof of Lemma 3.4.2).

## N03 — Two slips of wording

In the second Check of 1.2, "so `m = 2`" holds only if no other cut cone of the fan has a ray with `|ℓ| > 2`; "so `m ≥ 2`, and `m = 2` if this is the only cut cone" is exact. In the manifest, the locator of `deconcini-procesi1985` ends with "(exact number to be read from the text)", a process remark; the version note already says the number is not given.

## N04 — "printed p. 503" in 2.5 is a journal page that the text read does not show

The text recorded for `amr1999` is the arXiv version, paginated 1–56 (Proposition-Definition 4.6 is on its page 17). The journal page may well be 503, but it cannot be read from that text. Cite the Proposition-Definition by its number alone, in 2.5 and in the manifest locator, or confirm the page from the journal copy.

## Verified sound

**Principles.** General library: statements are for arbitrary regular fans with equal support (not only complete ones), for arbitrary lattices, and for generalized cone complexes; Layers 1 and 3.5–3.6 are kept although the route of 6.2 does not need them. No re-planning: cone complexes, projective subdivisions, the relative Chow lemma, barycentric subdivisions and regular refinements are cited from ConeComplexesAndSubdivisions, whose scope section hands cobordisms of fans, π-desingularization and the factorization lemmas of Abramovich–Temkin to this roadmap by name. No algorithm: π-desingularization is stated as an existence theorem with an inductive route. No `Suggested.lean` at this stage, hence no sorry'd data and no `set_option`. No machine path, pull-request number or process narrative in the README or the plan.

**Dependency check** (output):

    candidate: ToricWeakFactorization is not in the merge order yet; checked as if placed after ConeComplexesAndSubdivisions (the intake inserts it when its design is accepted)
    depcheck: 45 roadmaps, 193 edges, 0 problem(s)

No UPWARD or CYCLE line. Suppliers: ConeComplexesAndSubdivisions (an open pull request adding a new folder, earlier in the merge order), ScatteringDiagrams and WeilConjectures (both on main). Inside the roadmap I traced every *Needs:* line: 3.3 → 2.5, 3.1, 3.2; 3.4 → 3.3; 3.6 → 1.1, 1.4, 3.4, 3.5; 3.7 → 3.2, 3.4; 4.5 → 3.3, 4.1–4.4; 5.4 → 4.5, 5.3; 6.1 → 3.2, 5.2–5.4; 6.2 → 0.4, 6.1; 7.2 → 0.2, 0.3, 6.1, 7.1; no target needs a later one. Declared gaps: none, and I found no dependency that should have been one.

**Library declarations opened at the pins (22).** Tau Ceti, under `TauCeti/Geometry/Toric/Algebraic/`: `TauCeti.Toric.IsIntegralLattice`, `.prod` (conclusion `IsIntegralLattice (i.prodMap i')`, as the Conventions use it), `.extend` (`Lattice.lean`); `IsToricCone` (`Cone/Basic.lean`); `IsRegularCone`, `Fan.IsRegular` (`Regular.lean`); `primitiveGenerator` (`Ray/Primitive.lean`); `coneSublattice` (`Cone/Sublattice.lean`); `Fan` (finite set of toric cones, face-closed, no nonemptiness field: "possibly empty" is right), `Fan.support`, `Fan.IsComplete`, `Fan.subfan` (`Fan/Basic.lean`); `Fan.IsSubdivision` (fields `exists_cone_le`, `support_eq`: "same support, every cone in a cone" is right), `.refl`, `.trans` (`Fan/Subdivision.lean`); `Fan.starSubdivisionAlong` (defined for every cone of a regular fan; its docstring says the subdivision theorems assume `σ ≠ ⊥`, as the README says), `isRegular_starSubdivisionAlong` (no `σ ≠ ⊥`), `support_starSubdivisionAlong` and `starSubdivisionAlong_isSubdivision` (both with `σ ≠ ⊥`), `starSubdivisionAlongRay` (`Fan/StarSubdivision.lean`); `Fan.algebraicRealization` (`Fan/Scheme.lean`). Mathlib: `PointedCone.IsSimplicial` (`Mathlib/Geometry/Convex/Cone/Simplicial.lean`), `PointedCone.IsFaceOf` (`Mathlib/Geometry/Convex/Cone/Face/Basic.lean`); `ConvexOn` and `Relation.ReflTransGen` are standard. "Tau Ceti has no projective fans, no cone complexes and no cobordisms of fans": I searched the pinned Toric folder for these objects and found none.

**Cross-roadmap citations resolved (all).** ConeComplexesAndSubdivisions at its open head: Conventions (sign of convexity, witness `−min(a,b)`), §0.2, §1.1 (closed star; "a cell occurs at most once as a face of another"), §1.4, §2.1 (the fan correspondence is its last item), §2.2, §3.1, §3.3 (identity at a point on a ray of a simplicial complex; comparison with `starSubdivisionAlong`), §4.1 (additive form of strict convexity), §4.2 (integral witnesses), §4.3 (identity, composition with `ψ + εψ′`, star subdivisions, transfer of absolute projectivity, pullback `ψ ∘ f`), §4.4, §5.1, §5.2 (regular fan for one zero cell), §6.1, §6.2 (composition for generalized complexes), §6.3 (`B(D)` a cone complex, by simultaneous regular star subdivisions), §8.1 (keeps simplicial cells), §8.2, §8.3 (regular fan projective over the complex of a fan, keeping regular cones). ScatteringDiagrams §1.1 on main: the common refinement, "for equal supports it is the common subdivision", and the `toFan`/`ofFan` statement on `Fan.IsSubdivision`. WeilConjectures on main: §6.3 lists the regular projective subdivision of every complete fan among its targets; §6.4 is the seven-ray complete regular non-projective fan; §6.2 and ShimuraCompactifications §0.16 are the toric-scheme sections named in the scope.

**Sources: the sample.** All 15 sampled targets and the flagged route were read at their locators.

- 0.3, 0.4: no source cited; verified by proof (below).
- 1.2: flagged by the author as not printed. Proved here, with C01. Bonavero Théorème 3.4 is indeed stated without proof (bonavero2002 lines 625–628) and for complete smooth toric varieties.
- 2.3: Włodarczyk 2009 Definition 3.4.1, Lemma 3.4.2, Lemma 3.4.5 third item (wlodarczyk2009 lines 1038–1066); Abramovich–Matsuki–Rashid (3.2.2) (amr1999 lines 464–470). Orientation agrees: lower faces omit a positive ray in both.
- 3.2, 3.7: Proposition 6.1 and its proof (amr1999 lines 1497–1524), with Proposition 4.7 and Theorem 3.2.
- 3.3: Lemma 4.8 (lines 692–705) and the "Moreover" of Proposition-Definition 4.6 (lines 632–633).
- 3.5: Proposition 4.4 and its proof (lines 571–594); the source's convexity inequality is the README's sign, and its conclusion `h_σ′(0,1) > h_σ(0,1)` is `c(δ) < c(δ′)`.
- 3.6: Theorems 2.3 and 4.3 (lines 400–434, 564–622); the route's five steps are those of the two proofs.
- 4.3: Włodarczyk 2009 Definition 4.4.1, Corollary 4.4.2 (lines 1254–1260). 4.4: Lemmas 4.5.1–4.5.3 and §4.6 Step 6b (lines 1274–1347).
- 5.2, 5.3: Abramovich–Karu–Matsuki–Włodarczyk Theorem 2.3.1, Definition 2.4.2, Propositions 2.4.3, 2.4.4, 2.5.2, Lemma 2.5.1 (akmw2002 lines 608–749); Włodarczyk 2009 Proposition 1.3.2, Lemmas 1.6.1, 1.7.2, 1.9.2, 1.10.1, 1.10.2, Proposition 1.10.3 exist under those numbers; Hu Lemma 4.1 and Proposition 4.3 (hu2002 lines 297–310). The README says these are printed for varieties and that its statements are their fan forms, which is accurate.
- 6.1: Abramovich–Temkin Lemma 3.4.2 (abramovich-temkin2019 lines 742–757; its proof cites Włodarczyk 2003 Lemma 10.4.3, which states no projectivity: wlodarczyk2003 lines 2754–2758); Theorem 2.7.1 with the index `i₀` (akmw2002 lines 803–829), whose proof puts the base at the upper boundary (line 839) as the Conventions say; Matsuki, item 2 (matsuki2000 lines 47–57).
- 7.1: Abramovich–Temkin §3.2 (6) and §3.3 (lines 621–661).
- Also read: Definitions 2.1, 2.2 with (2.2.1) (which does exclude vertical rays), 3.1, 4.2, Theorems 4.5, 5.1, 6.2 of Abramovich–Matsuki–Rashid; Matsuki items 1 and 3; Włodarczyk 2009 Definitions 3.1.1 (admits vertical rays, as 2.1 says), 3.1.2, 3.3.1 (tests one interior point, as 2.2 says), 3.6.1, Lemmas 3.1.3, 3.6.2, 3.7.1, 4.1.1, Definitions 4.1.2, 4.2.1, Lemmas 4.3.1, 4.3.2, Corollaries 3.6.3, 4.3.3, 4.3.4, Theorem 4.7.1; Abramovich–Temkin Lemmas 3.3.1, 3.4.1; Bonavero Théorèmes 3.1, 3.2, 3.5; Rohrer (5.3), (5.4); Włodarczyk 2003 Lemmas 10.4.5, 10.4.6; Da Silva–Karu Conjecture 1.1 and the next paragraph; Adiprasito–Pak Theorem 1.1, Corollary 1.2, Question 7.1. All 15 cited works are in the manifest.

**Adversarial table** (sampled targets, headline theorems, and every statement a remark touches).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, orientation witness | `η = ⟨(e₁,0),(e₂,0),((1,1),1)⟩` | `((1,1),1) − (e₁,0) − (e₂,0) = (0,0,1)`; `p − εv₀ = p − εΣ r_j u_j` leaves η iff the face omits a ray with `r_j > 0`; lower faces: the quadrant; upper: `⟨e₁,(1,1)⟩`, `⟨e₂,(1,1)⟩` | holds | none |
| 0.1 Checks | rays `e₁,(1,2),e₂`; ray `ℝ_{≥0}e₁`; empty fan | `det(e₁,(1,2)) = 2`; along a ray the fan is unchanged; no cone of dimension ≥ 2 in the empty fan | hold | none |
| 0.3 Cancellation | `Σ″ = Σ′`; `Σ′ = Σ`; quadrant, star at `(1,1)` then `(1,2)` over the star at `(1,1)` | general proof: ψ convex on each cone of Σ′ (inside a cone of Σ); additive x, y in a cone C of Σ′ lie in a cone D of Σ″, and `D ∩ C` is a face of D inside C; in the example `ψ + εψ′` restricted to `⟨(1,1),e₂⟩` has pieces `(ε−1)a − εb`, `−(1+ε)a`, distinct | holds | C02 (generality) |
| 0.4 Common regular projective refinement | quadrant at `(1,1)` and at `(1,2)`; equal fans; empty fans | W has rays `e₁,(1,1),(1,2),e₂`, determinants 1, 1, 1; chain `W₂ ⊑ W₁ ⊑ Δ′` gives `W₂` over `W₁` by 0.3 and over Δ by composition | holds | none |
| 1.2 Separation | fan of `ℙ²`, `ℓ = e₂*`; cone `⟨(1,2),(0,−1)⟩`; orthant, `ℓ = (2,−1,−2)` | `ℙ²`: values 0, 1, −1, one cut cone, new ray `(−1,0)` with `ℓ = 0`; second: values 2, −1 → 1 → 0, two steps; orthant: cut cones through `e₁` 2 → 1, through `e₃` 1 → 2 | statement holds; route incomplete | C01, N03 |
| 1.3 Domination | `ℙ²` against `ℙ¹ × ℙ¹`; rank 0 and 1 | after two steps the five cones `⟨e₁,e₂⟩`, `⟨e₂,−e₁⟩`, `⟨−e₁,(−1,−1)⟩`, `⟨(−1,−1),−e₂⟩`, `⟨−e₂,e₁⟩` each lie in a quadrant; each single step leaves `⟨e₂,(−1,−1)⟩` or `⟨(−1,−1),e₁⟩`; the straddling lemma checked by the segment argument (`ℓ_F(y) > 0`, `ℓ_F < 0` beyond the exit point) | holds | none |
| 1.4 toric Moishezon | chain `Φ_k ⊑ Φ′ ⊑ Φ` | `Φ_k` over Φ by star subdivisions, over Φ′ by 0.3, absolutely projective by transfer; needs Φ′ to subdivide Φ, which WeilConjectures §6.3 gives | holds | none |
| 2.1 Checks | `ℝ_{≥0}v₀`; `⟨(1,0),(1,1)⟩`; `⟨(1,0),(−1,1)⟩` | `π(v₀) = −π(v₀) = 0` with `v₀ ≠ 0`; image `ℝ_{≥0}`, both rays independent, cone dependent; `π(1,0) = −π(−1,1)` | hold | none |
| 2.2 API and Checks | one-circuit cone; stacked rays `⟨(1,0)⟩`, `⟨(1,2)⟩`; a cobordism with no dependent cone | stacked rays: both in the lower boundary over `ℝ_{≥0}`; no dependent cone: a point above the lowest one would give a vertical segment in one cone | hold | none |
| 2.3 Circuit structure | `η = ⟨(e₁,0),(e₂,0),((1,2),1)⟩` | `((1,2),1) − (e₁,0) − 2(e₂,0) = (0,0,1)`, `r = (−1,−2,1)`; `Σ r_j v_j = 0` in a salient cone forces both signs; upper cones `⟨e₂,(1,2)⟩` (det −1), `⟨e₁,(1,2)⟩` (det 2) | holds | none |
| 2.4 Circuit operations | `ℤ³` circuit `(v₁,0),(v₂,0),(v₃,1),(v₄,1)`, `v₄ = (1,1,−1)`; circuit of 2.3; `⟨(1,0),(1,1)⟩` | sum `= (0,0,0,2) = 2v₀`, `r = (−½,−½,½,½)`; facet determinants 1, −1, −1, 1; the four rays have determinant 2 in `ℤ⁴`; `v₁ + v₂ = v₃ + v₄ = (1,1,0)`; equal `|r_j|` from `v_1 = −Σ (r_j/r_1) v_j` over a lattice basis | holds | none |
| 3.1 Check | six cones over `ℙ²` | over `⟨v₁,v₂⟩`, `x = a v₁ + b v₂`: `{0 ≤ t ≤ a}` and `{a ≤ t ≤ a+b}`; three circuits `⟨(vᵢ,0),(vᵢ,1)⟩`; edges `1→2` over `⟨v₁,v₂⟩`, `2→3` over `⟨v₂,v₃⟩`, `3→1` over `⟨v₃,v₁⟩` | holds | none |
| 3.2 Collapse of a source circuit | one-circuit cobordism; the closed star on a vertical line | the star of δ maps to a fan in `V⁺/span(δ)`, a vertical line maps to one point, so it meets the closed star in one segment; a piece of the support below it would give an edge into δ | holds | none |
| 3.3 | source statements | Lemma 4.8 has the hypotheses simplicial and collapsible, as stated | holds | none |
| 3.4 | single star subdivision; assembling with a link ray | independent faces project to cones of Δ or of its star subdivision (regular); with a link ray ν the two closing cones do not cover `⟨ρ_1,ρ_2,ν⟩` | statement holds; route abbreviated | C03 |
| 3.5 | strictness when `p ± εv₀` share a cone | if both lay in a cone Z of the ambient fan, the smallest face of Z containing p would contain the segment and be a face of the cone of `St(δ)` through `p − εv₀`, so `p + εv₀ ∈ |St(δ)|`, contradicting `p ∈ ∂₊St(δ)` | holds | none |
| 3.6 | empty fans; route steps | empty cobordism; each step has its provider (1.1, 1.4, 3.3–3.5, 2.5) | holds | none |
| 3.7 Chains and cobordisms | `ℤ³` circuit; the `ℙ²` cycle | chain of length two between `{⟨v₁,v₂,v₃⟩,⟨v₁,v₂,v₄⟩}` and `{⟨v₁,v₃,v₄⟩,⟨v₂,v₃,v₄⟩}`; the non-collapsible cobordism joins a fan to itself, so collapsibility is not a property of the boundaries; both sides of the "iff" hold for all pairs by 6.2 (i) | holds | none |
| 4.1 Check | circuit of 2.3 | minors `det(e₂,(1,2)) = −1`, `det(e₁,(1,2)) = 2`, `det(e₁,e₂) = 1`; `|r| = (1,2,1)` | holds | none |
| 4.3, 4.4 | type table of the source | statements agree with Corollary 4.4.2 and Lemmas 4.5.1–4.5.3; a nonzero box point in the relative interior of `π(τ₀)` has all coefficients in `(0,1)`, so `mult π(τ₀) > 1` and the centre lies in a π-singular cone | hold | N01 |
| 4.5 Check | star at `(2,2,1)` | `½(1,0,0) + ½(1,2,1) = (1,1,½)`; new cones `⟨(e₁,0),(e₂,0),(2,2,1)⟩` (relation `(2,2,1) − 2e₁ − 2e₂ = v₀`) and `⟨(2,2,1),(e₂,0),((1,2),1)⟩` (relation `−(2,2,1) − 2e₂ + 2(1,2,1) = v₀`); projected two-dimensional faces have determinants 1, 1, −1, 1, −1 | holds | none |
| 5.1 Check | `Δ₀ × {0}`, `h = |s|` | additive iff the two heights have one sign, i.e. a common cone `σ × ℝ_{≥0}` or `σ × ℝ_{≤0}`; a globally convex witness restricts to a strictly convex function for Δ₀ | holds | none |
| 5.2 | quadrant, `ψ = −min(a,b)`; a cone of Δ₁ on which `ψ = 0`; `Δ₁ = Δ₀` | `R = {0 ≤ s ≤ min(a,b)} = ⟨(1,0,0),(0,1,0),(1,1,1)⟩`; h is `−s`, 0, `s − a`, `s − b`; `h(±v₀) = 1`; a full-dimensional cone with `ψ = 0` forces `ψ ≡ 0` on σ, so `R_σ = σ × {0}`; `ψ ≤ 0` from subadditivity | holds | none |
| 5.3 | `λ = ∓½` on the line over `(1,1)`; two quadrants with `h + εk` | `λ = −½`: `−s/2`, `s/2`, least at 0; `λ = ½`: `−3s/2`, `−s/2`, `s/2 − 1`, least at `s = 1`, `g = −min(a,b)/2`; perturbed pieces `−s`, `εs`, `s − (1−ε)a`, `s − (1−ε)b`, `c(δ₁) = ε`, `c(δ₂) = 0`; additivity of `g_λ` gives additivity of h at the least points | holds | none |
| 6.1 Relative factorization | quadrant, rays `e₁,(1,1),(1,2),e₂`; `Δ₁ = Δ₀`; empty Δ₀ | determinants 1, 1, 1; two more rays than Δ₀, so length ≥ 2, and two assemblings give 2; the circuit of least critical value in `Σ_{>λ}` has no incoming edge, so 3.2 applies | holds | none |
| 6.2 Weak factorization | `ℙ²` and `ℙ¹ × ℙ¹`; nested subdivisions of the quadrant; empty support | Z with rays `e₁,e₂,−e₁,(−1,−1),−e₂`: two steps from `ℙ²`, one from `ℙ¹ × ℙ¹`, `i₀ = 2`; ray counts 3 and 4 give odd length; the three one-step subdivisions of `ℙ²` add `(1,1)`, `(−1,0)` or `(0,−1)` and keep `(−1,−1)` | holds | none |
| 7.1 Check and API | orthant, `e₁+e₂` then `e₂+e₃`, and the other order; barycentric steps | first order: `⟨e₁,p,e₃⟩`, `⟨p,e₂,q⟩`, `⟨p,e₃,q⟩`; second: `⟨e₁,e₃,q⟩`, `⟨p,e₂,q⟩`, `⟨e₁,p,q⟩` (`p = e₁+e₂`, `q = e₂+e₃`); after the steps in dimensions > d each cone of the intermediate complex has at most one old d-dimensional face, so the condition on S holds at each barycentric step | holds | none |
| 7.2 | quadrant with the swap; `f = |2a−b| + |a−2b|` | one simultaneous step; `det((1,2),(2,1)) = −3`, excluded; the chain `D_f → D_f² ↔ W ↔ Z ↔ D² ← D` has each link over its base and over D by composition | holds | C02 |
| 7.3 | meaning of "common subdivision" | one reading only | holds | C05 |
| 7.4 | swap quadrant; `(a,b) ↦ (2a,b)` | preimage of the ray `(1,1)` is the ray `(1,2)`, `det(e₁,(1,2)) = 2`; the final object is the source's diagram with all f-compatible face maps (abramovich-temkin2019 lines 665–671) | holds | none |

**Completeness.** Every theorem has its hypotheses; all but 0.3, 0.4 and 1.2 carry a locator (N02; 1.2 says why). Every layer ends with its dependencies. I evaluated every Check (35 bullets): all are true, and each separates the definition from a named wrong variant or computes a value. Vocabulary is the literature's or defined at first use ("straddles", "cut", "level fan", "critical value", "compactification" are defined). No backticked name is presented as this roadmap's own.

**Headline theorems and padding.** Headlines from the summary: relative factorization (6.1), weak factorization (6.2), chains and cobordisms (3.7 with 4.5), cone complexes (7.2, 7.4). There is no `Suggested.lean` at the design stage, so the padding probe and the statability check belong to the package stage.

Downstream use: 6.2 (weak factorization of regular fans; taken from the summary and the first consumer), 7 clauses: fans → `TauCeti.Toric.Fan`; regular → `Fan.IsRegular`; same support → `Fan.support`; chain → 0.1 with `Fan.starSubdivisionAlong` and `Relation.ReflTransGen`; dimension at least two → dimension of the real span (Conventions); projective subdivision of Δ, of Δ′ → Conventions and 0.2 through ConeComplexesAndSubdivisions §§1.4, 2.1, 4.2; absolutely projective → Conventions, as in ConeComplexesAndSubdivisions §4.3.

Downstream use: 6.1 (relative factorization), 4 clauses: regular fans → as above; projective subdivision → as above; chain of regular fans → 0.1; each a projective subdivision of Δ₀ → 5.3 (b) and 0.2.

Downstream use: 7.2 with 7.4 (functorial, equivariant factorization; from the summary and the consumers), 8 clauses: regular generalized cone complex → ConeComplexesAndSubdivisions §§6.1, 0.2; piecewise linear integral function convex on each cone → §§6.2, 4.1; `D_f` → §§6.2, 4.2; regular subdivision → §2.1 through §6.2; simultaneous regular star subdivision → 7.1; projective over D → §6.2; surjective face map and pullback → §6.1 and 7.1; finite group of automorphisms preserving f → §6.1 isomorphisms.

**Duplication audit.** By object, in the pinned libraries and in the roadmaps on main and at the open heads: cobordisms of fans, circuits, collapsibility of cobordisms, π-desingularization, completion of fans, the toric Moishezon theorem, domination by star subdivisions and weak factorization of fans are stated by no other roadmap; the only other mention is the scope section of ConeComplexesAndSubdivisions, which assigns them here. "Collapsible" in GeometricTopology is collapsibility of simplicial complexes, a different object, as the scope says. Regular projective refinements are cited (ConeComplexesAndSubdivisions §§8.2–8.3, WeilConjectures §6.3) and not restated. No id cited here is dropped or defined only by an open revision; no other open pull request changes this roadmap.

Overlap check: read ConeComplexesAndSubdivisions, AnalyticToricGeometry, ScatteringDiagrams, ShimuraCompactifications, LogCalabiYauPairs; star subdivision of a regular fan along a cone → Tau Ceti (from AnalyticToricGeometry), cited; common refinement of fans → ScatteringDiagrams §1.1, cited; cone complexes, projective subdivisions, barycentric and regular subdivisions → ConeComplexesAndSubdivisions, cited; smooth projective refinements of arithmetic cone systems → ShimuraCompactifications §0.15, not used here; nothing owned twice.

**Copyright.** Passages compared: the statements of 2.2, 2.4, 3.1, 3.4, 3.5, 4.3, 4.5, 7.2, 7.4 (a) and the routes of 1.4, 3.6 and 6.1 against their locators. Longest shared run: 12 words (N01); elsewhere at most 5 ("generalized cone complex and f"), in lists of hypotheses. Arrangement against the source cited most, Abramovich–Matsuki–Rashid (§§2–8): Layer 2 covers its §2 and §3 and takes composition from §4; Layer 3 takes the collapse from the proof in §6, 3.5 and 3.6 from §4 and §2, 3.7 from §6; Layer 1 takes its Theorem 4.5 out of §4; Layers 4–7 follow other sources or none (Layer 5 has no counterpart there). No one-to-one run. The order of Layers 2 → 3 → 4 → 5 → 6 → 7 is forced: 3.1 needs 2.2–2.3, 4.5 needs 3.3, 5.4 needs 4.5, 6.1 needs 5.2–5.4, 7.2 needs 6.1. Reuse: the six cones of the Check of 3.1 are the example of Matsuki's correction, item 3, cited there and verified here by an independent computation; I treat a single counterexample as a fact (see the last section).

Source independence: 12 passages compared with 5 sources, none copied (one 12-word run in a theorem statement, N01); largest share amr1999, 28 of 99 source mentions, with wlodarczyk2009 at 27; contents compared with amr1999: independent; the five sections of Layer 4 run parallel to wlodarczyk2009 §§4.1–4.6, in an order their *Needs:* lines force (reported to the human reviewers).

Research link: 6.1, 6.2 and 7.2–7.4 are the combinatorial core of the weak factorization theorem of Abramovich–Karu–Matsuki–Włodarczyk (2002) and Włodarczyk (2003), and of its functorial form by Abramovich–Temkin (2019, Lemmas 3.4.2, 3.5.1); strong factorization (Oda's conjecture; Da Silva–Karu 2011) stays open. Rests on the README's sources, read.

## Not verifiable

- `morelli1996`, `wlodarczyk1997`, `sumihiro1974` (recorded as uncertified) and `deconcini-procesi1985` (waived) were not read. The README cites them for attribution only and takes each statement from a text I did read (Bonavero Théorème 3.4; Rohrer (5.3)–(5.4); Abramovich–Matsuki–Rashid).
- The journal page "p. 503" of Proposition-Definition 4.6: the text read is the arXiv version (N04).
- The published numbering of Abramovich–Karu–Matsuki–Włodarczyk, Włodarczyk 2003, Włodarczyk 2009, Hu and Rohrer: the README cites the arXiv numbering and says so in its references.
- The full case analysis behind 4.2–4.4 (the type bookkeeping of Włodarczyk 2009, §§4.3–4.5) was checked for agreement of statements and on the example of 4.5, not re-proved.
- Lean elaboration: not available in this lane, and the design has no Lean file.
- Ownership against open pull requests was checked through the roadmap search over the open heads and main; nothing was set aside.

## Source issues

- **Misprint** in wlodarczyk2009 at Lemma 3.4.2: the source says both alternatives of the statement concern the upper boundary; it should be the upper boundary for a negative coefficient and the lower boundary for a positive one; affects nothing.
- **Misprint** in wlodarczyk2009 at Definition 4.2.1, type (2): the source says the symmetric case has k at least two and k equal to one; it should be k at least two and l equal to one; affects nothing.
- **Misprint** in wlodarczyk2009 at Definition 4.2.1, type (5): the source says the symmetric case has k at least one and positive sign; it should be k at least two and negative sign, by the definition of the sign just above; affects nothing.
- **Misprint** in wlodarczyk2009 at the proof of Corollary 4.4.2: the source says cones of type (3) have one positive and one negative ray; it should be type (4), the type with a single ray of each sign; affects nothing.
- **Misprint** in wlodarczyk2009 at §4.6, Step 2a: the source says the count of cones does not increase by Lemma 4.4.1; it should be Corollary 4.4.2, since 4.4.1 is a definition; affects nothing.
- **Misprint** in wlodarczyk2009 at the proof of Theorem 4.7.1: the source says a smooth variety dominating both sides projectively exists by Proposition 3.6.3; no such proposition exists and Corollary 3.6.3 concerns one dependent cone; affects nothing.
- **Gap** in amr1999 at the proof of Proposition 4.7 (arXiv p. 18, last display): the source says an assembling is closed by two cones on the lifted rays; it should be their joins with the lifted cones of the link of the assembled cone; affects the proof.
- **Misprint** in amr1999 at the end of the proof of Proposition 4.7 (arXiv p. 19): the source says Step 3 completes the proof of Theorem 4.5; it should be Theorem 4.3, whose three steps these are; affects nothing.
- **Error** in amr1999 at Example 4.1: the source says the eight-cone cobordism is π-nonsingular; it should be π-singular, with another example needed; affects nothing; corrected in print at matsuki2000, item 3.

## For the human reviewers

- Arrangement: sections 4.1–4.5 of the README correspond in order to §§4.1–4.2, 4.3, 4.4, 4.5, 4.6 of `wlodarczyk2009` (27 of 99 source mentions); their *Needs:* lines force the order, so I raised no finding.
- Reuse: the Check of 3.1 uses the six-cone example of `matsuki2000`, item 3 (same vectors and cones), with a citation and its own verification.
- Licence: `deconcini-procesi1985` is waived and `morelli1996`, `wlodarczyk1997`, `sumihiro1974` are uncertified; none was read, and each is cited for attribution only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "90e500b70a8c56f57f8beb5f97f95365a7fda957", "job": "REV-DESIGN-ToricWeakFactorization", "model": "fable", "worker": "chris-x26"} -->
