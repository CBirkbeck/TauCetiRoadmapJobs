<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27376#issuecomment-7505487488 -->
Red team round 1 pass b (claude) of 68377bb

Verdict: needs_changes

**Source independence:** 12 passages compared with 6 sources (Abramovich–Matsuki–Rashid Definitions 2.2, 4.2, Theorem 5.1, proof of 4.7; Abramovich–Temkin Lemmas 3.3.1, 3.5.1; Włodarczyk 2009 Definitions 3.1.2, 3.6.1, Lemma 3.7.1, Corollary 4.3.4; Matsuki item 2; Abramovich–Karu–Matsuki–Włodarczyk Theorem 2.7.1), none shared beyond what the statements force (7.4 (b) and Lemma 3.5.1 are the same statement of some thirty words, with no run of more than eight common words); largest share amr1999, 29 of 94 source citations; contents compared with amr1999 (§§2–8): independent. Its §2 is split between 2.2 and 3.6, its §3 is 2.3–2.4, its §4 is split between Layers 1 and 3, its Proposition 6.1 is 3.7, and Layers 0, 1 and 5 have no counterpart there; the order cobordisms, circuits, collapsibility, π-desingularization, factorization is forced by the *Needs:* lines of 3.1 (2.2, 2.3), 4.5 (3.3) and 6.1 (5.2–5.4).

**Research link:** Layers 6 and 7 are the combinatorial inputs of the weak factorization theorem for birational maps (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003, 2009) and of its functorial form for qe schemes (Abramovich–Temkin 2019, Lemmas 3.4.2 and 3.5.1); strong factorization stays open (Da Silva–Karu 2011). Rests on the README and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sentence of 4.1 that describes the five types of a dependent n-cone does not describe the types of the source, so 4.2–4.5 cannot be read against it

   An implementer who defines the type from the README's sentence gets a different classification
   from the one on which every statement of 4.2, 4.3, 4.4 and the route of 4.5 depends. In 4.1 (line
   625) the type is said to be "one of five according to whether the largest positive and the largest
   negative coefficient both equal n and how many rays of each sign carry n". In Włodarczyk 2009,
   §4.2 (the list after Definition 4.2.1; `wlodarczyk2009` lines 1165–1186) the five types are
   decided by whether the largest positive and the largest negative coefficient of the normal relation
   both equal n or only one of them does, and by whether there is one ray or at least two rays *of each
   sign* (the numbers k and l of positive and of negative rays), whatever coefficients the further rays
   carry. Witness: the normal relation with coefficients `(n, 1; −n, −1)`, `n > 1`. It has `k = l = 2`
   and both extreme coefficients equal to n, so it is of the first type; exactly one ray of each sign
   carries n, so by the README's sentence it would be sorted with the relation `(n; −n)`, the fourth
   type. Likewise `(n, 1; −1)` (third type, `k = 2`) and `(n; −1, −1)` (fifth type, `k = 1`) each have
   one ray carrying n and cannot be told apart by counting the rays that carry n. The statements of 4.2
   ("lowers … for types (1) and (3), and keeps that number for types (2) and (5)") and of 4.4 are those
   of Corollaries 4.3.3, 4.3.4 and Lemmas 4.5.2, 4.5.3 only for the source's types. Smallest repair:
   replace "and how many rays of each sign carry n" by "and whether there is one ray or at least two
   rays of each sign"; tested on the witnesses, `(n, 1; −n, −1)` is then of type (1), `(n; −n)` of type
   (4), `(n, 1; −1)` of type (3) and `(n; −1, −1)` of type (5). The source's own list has misprints in
   types (2) and (5) (see Source issues), so the repaired sentence should be the README's statement of
   the five cases, not a pointer to the list.

2. **F02** (P2) The route of 3.3 composes the closed stars of the circuits, which 2.5 does not allow, and omits the one step that carries the proof

   The route of 3.3 (line 536) reads: write the cobordism as the composite of the closed stars of its
   circuits, in an order compatible with the graph, and of its upper boundary, and subdivide each
   piece; its *Needs:* line gives 2.5 for the composition. But 2.5 (line 467) is stated only for two
   cobordisms between `Δ₀, Δ₁` and `Δ₁, Δ₂` with `Σ₁ ∩ Σ₂ = ∂₊Σ₁ = ∂₋Σ₂`, and says itself that this is
   the case of a full common boundary of Abramovich–Matsuki–Rashid, Proposition-Definition 4.6. Closed
   stars do not meet in full boundaries. Witness, from the second Check of 5.3: over the two quadrants
   `Q₁ = ⟨e₁,e₂⟩`, `Q₂ = ⟨e₂,−e₁⟩`, each star subdivided at its barycentre, the cobordism has two
   circuits δ₁, δ₂; `St(δ₁)` is a cobordism between the fan of `Q₁` and its subdivision, `St(δ₂)` one
   between the fan of `Q₂` and its subdivision, the two share only the ray over `e₂` and its faces, and
   `∂₊St(δ₁)` (two cones over `Q₁`) is not `∂₋St(δ₂)` (one cone over `Q₂`). So 2.5 applies to no pair of
   pieces, and the general composition (conditions (4.6.2), (4.6.3) of the source,
   `amr1999` lines 623–633) is a target nowhere. The route also leaves out the step the source's
   proof rests on (`amr1999` lines 696–697): that a star subdivision of a piece with a single circuit
   is collapsible; after subdivision a piece has several circuits, and acyclicity inside it is what has
   to be shown. Smallest repair, inside the roadmap's own statements: take as pieces
   `Σ_j = St(δ_j) ∪ ∂₋(Σ_{≥ j})`, the closed star of the j-th circuit together with the lower boundary
   of what remains after the first `j − 1` collapses; by 3.2 each `Σ_j` is a cobordism between the
   consecutive fans, with one circuit, and `Σ_j ∩ Σ_{j+1} = ∂₊Σ_j = ∂₋Σ_{j+1}`, so 2.5 as stated
   composes them (on the witness, `Σ₁ = St(δ₁) ∪ {Q₂ × 0 and its faces}`, whose upper boundary is the
   lower boundary of `Σ₂ = St(δ₂) ∪ ∂₊St(δ₁)`); and state, as the first step of the route, that a
   star subdivision at a lattice point of a simplicial cobordism with one circuit is collapsible,
   with its own argument (the source gives none). The same padding is what 3.7 and 6.1 use
   implicitly through 3.2, so nothing else changes.

Two findings (both P2), five small corrections, three format notes. No stated theorem of
`Suggested.lean` was found false; both findings are in the README (a definition described wrongly
in 4.1, and a proof route in 3.3 that uses a composition statement the roadmap does not state).

## C01 — The first Check of 0.1 says a non-regular fan "is joined to nothing by a chain", but the relation is reflexive

In the first Check of 0.1 (line 142) the fan with rays `e₁`, `(1,2)`, `e₂` is said to be joined to
nothing. "Joined by a chain" is defined a few lines above as `Relation.ReflTransGen` of the step
relation, which holds between any fan and itself, and the last API bullet of 0.1 says correctly
that the empty fan "is joined only to itself". Say the same here: the fan is joined to no other
fan (no elementary step starts or ends at a fan that is not regular).

## C02 — "De Concini–Procesi, cited by its locator alone" gives no locator

In 1.3 (line 275) and in the route of 1.2 (line 256) the original is said to be cited by its
locator alone, but the README gives none: the reference list has only the page range of the
article. A reader cannot find the lemma. Either give the place (the statement on eliminating the
indeterminacy of an equivariant birational map of smooth complete toric varieties by blowing up
orbit closures of codimension two, in whatever form the manifest records it), or drop the phrase
and keep the attribution through Bonavero, Théorème 3.4, which is where the statement is read.

## C03 — The Summary names four headline theorems; the module docstring of `Suggested.lean` names six

The Summary (lines 12–29) lists relative factorization, weak factorization, chains and cobordisms,
and cone complexes. The docstring of `Suggested.lean` (lines 19–32) lists as "the headline
theorems, all stated below" also the domination theorem of 1.3 and the toric Moishezon theorem of
1.4, which the Summary does not call headline theorems and which, by the README's own sentence in
6.2 ("The route needs neither Layer 1 nor 3.6"), the factorization theorems do not use. Both are
deep and correctly stated, so nothing need leave the Lean file; the two lists should agree. Would
adding "Domination and the toric Moishezon theorem" as a fifth item of the Summary's list, with a
clause saying that Layer 1 serves the existence of collapsible cobordisms (3.6) rather than Layer 6,
suit the author?

## C04 — The argument given in 2.2 for "an independent cone that is a face of no dependent cone lies in both boundaries" tests only relative-interior points

The fourth API bullet of 2.2 (line 394) argues with a point p in the relative interior of a
maximal such cone τ. The README's boundary (and `lowerBoundary` in `Suggested.lean`) tests every
point of τ, and a point of a proper face F of τ may have `p − εv₀` in another cone through F: in
`ℤ² × ℤ`, the cones `τ = ⟨(e₁,1), (e₂,0)⟩` and `ζ = ⟨(e₁,0), (e₁,1)⟩` with their faces form a fan
of π-strictly convex cones in which τ is maximal, independent and a face of no dependent cone, yet
`(e₁,1) − εv₀ ∈ ζ`, so τ is not in the lower boundary. That fan is not a cobordism (its two
boundaries have different supports), and for a cobordism the bullet is true, but by a further step:
the relative interior of τ consists of lowest points, so by the support condition it lies in
`|∂₋Σ|`, hence in a cone of `∂₋Σ` of which τ is then a face, and `∂₋Σ` is closed under faces. Add
that step, since 4.5 uses the bullet.

## C05 — In `reflTransGen_isElementaryStep_iff_exists_cobordism` the hypothesis `hsupp` follows from either side

Both sides of the equivalence of 3.7 imply `Δ.support = Δ'.support` (a chain by
`TauCeti.Toric.Fan.support_starSubdivisionAlong`, a cobordism by its support condition, as 2.2
says: "the definition forces `|Δ₋| = |Δ₊|`"). The statement is true with or without it; keeping it
makes the Lean statement look weaker than the README's. It can be dropped from the signature, or
kept with a word in the docstring that it is redundant.

## N01 — Three phrases describe how the text was written, not the mathematics

"printed without proof in the texts read" (1.2, line 256), "which is why the route is read from"
(4.5, line 695) and "because a roadmap's Lean file cannot import another's" (Scope, line 1097).
Say "Bonavero states it without proof", "the route is that of", and "read in a single fan".

## N02 — "Włodarczyk 2009, Lemma 3.4.5" in 2.3 is a statement about the variety of a dependent cone

The third bullet of 2.3 (the fan of faces of η is a cobordism between `π(∂₋η)` and `π(∂₊η)`) is
the fan form; the fan statements are Lemma 3.4.2 and Corollary 3.4.4 there. A word ("fan form of")
as in Layer 5 would match the README's practice elsewhere.

## N03 — A suggested extra Check for 4.1

A relation such as `(2, 1; −2, −1)` beside `(2; −2)` (first and fourth type) would pin the
definition of the types that R01 repairs.

## The pass: declarations of `Suggested.lean`

All declarations carry their binders in their own signatures (`{N V} [AddCommGroup N]
[AddCommGroup V] [Module ℝ V] {i : N →+ V}`, or `{V}`/`{W}` alone for the cone predicates); the
file has no `variable` line, no `set_option`, one `import Mathlib` and one Tau Ceti module, which
exists at the pin. The elaborated types of the 23 declarations (17 definitions, one of them the
structure `IsCobordism` with six fields, and 6 theorems) were compared with the README statements:
nothing lost, nothing changed. No Lean was run in this pass. The lattice hypothesis is in scope through `TauCeti.Toric.Fan.lattice`, a field of the
fan structure (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`), so no theorem is stated for a
non-lattice `i`.

| Declaration | Layer | Instances tried and values | Result |
|---|---|---|---|
| `IsRegularStarSubdivision` | 0.1 | quadrant along itself: new ray `(1,1)`; along the ray `e₁`: the library's cones for `A = {ρ}` are the faces again (read in `Fan.starSubdivision`) | agrees with README |
| `IsElementaryStep` | 0.1 | symmetric by its disjunction; `2 ≤ finrank` excludes the identity step along a ray and `σ = ⊥` | agrees |
| `IsProjectiveSubdivision` | 0.2 | `Φ' = Φ`, `ψ = 0`: holds; quadrant at `(1,1)`: `ψ = −min` holds, `ψ = 0` fails (`0 = 0 + 0` at `e₁, e₂`, no common cone); both fans empty: holds | agrees with the supplier's `IsProjective` clause by clause |
| `IsAbsolutelyProjective` | 0.2 | rank 0, fan `{0}`: holds with `ψ = 0`; fan of `ℙ¹`: `|x|` holds, `−|x|` not convex | agrees |
| `exists_regularStarSubdivisions_forall_le` | 1.3 | `Φ` empty: `l = 0`; `ℙ²` under `ℙ¹ × ℙ¹`: two steps, five maximal cones each in a quadrant; one step leaves a cone across two quadrants | true as typed |
| `exists_regularStarSubdivisions_isAbsolutelyProjective` | 1.4 | rank 0 and 1: `l = 0`; hypotheses regular and complete both present | true as typed |
| `liftLattice` | Conv. | `i.prodMap (Int.castAddHom ℝ)`, the form of `IsIntegralLattice.prod` | real body |
| `IsPiStrictlyConvex` | 2.1 | `ℝ_{≥0}v₀`: fails with `x = y = v₀`; `⟨(1,0),(−1,1)⟩`: fails; `⟨(1,0),(1,1)⟩`: holds | agrees |
| `IsPiIndependent`, `IsCircuit` | 2.1 | `⟨(1,0),(1,1)⟩` in `ℤ²`: dependent, both rays independent, a circuit; the `ℤ³` cone of 2.4: `r = (−½,−½,½,½)`, all nonzero, a circuit | agrees |
| `supportOf`, `lowerBoundary`, `upperBoundary` | 2.2 | one-circuit cone over the quadrant: lower = faces of `⟨(e₁,0),(e₂,0)⟩` (4 cones), upper = 6 cones over the star subdivision; the face `⟨(e₁,0),((1,1),1)⟩` is not lower (`p − εv₀` has coordinates `(a+ε, ε, c−ε) ≥ 0`); stacked rays: both rays lower, `BijOn` fails | agrees; closed under faces |
| `IsCobordism` | 2.2 | `Δ × {0}`: all six fields hold; rank 0: `{0}` between `{0}` and `{0}`; empty fan between empty fans; fields force `|Δm| = |Δp|` and injectivity of π on the boundary supports (computed) | agrees with (2.2.1)–(2.2.3) |
| `IsPiNonsingular` | 2.1 | cone of 2.3: face over `⟨e₁,(1,2)⟩`, determinant 2, fails; `ℤ³` circuit: facets `1,−1,−1,1`, holds though the rays have index 2 in `ℤ⁴` (determinant 2 computed) | agrees |
| `closedStar`, `CircuitEdge`, `IsCollapsible` | 3.1 | no loop `δ → δ` is possible (a point of the lower boundary of `St(δ)` has `p − εv₀ ∉ |St(δ)|`); the six-cone cobordism over `ℙ²`: pieces `{0 ≤ t ≤ a}`, `{a ≤ t ≤ a+b}` over `⟨v₁,v₂⟩`, cycle `1 → 2 → 3 → 1`, not collapsible | agrees |
| `reflTransGen_isElementaryStep_iff_exists_cobordism` | 3.7 | `Δ = Δ'`: chain of length 0 and `Δ × {0}` (no circuit); the `ℙ²` cobordism does not refute it (the statement asks for some cobordism); one step: the cone over the star with one circuit | true as typed; C05 |
| `starCones` | 4.5 | same body as the supplier's; `x` outside the support gives the same set (a trivial step, harmless under ∃); rank one at `x = 1`: the three cones again | agrees |
| `exists_piNonsingular_starSubdivisions` | 4.5 | cobordism of 2.3 at `(2,2,1) = (e₁,0) + ((1,2),1)`: new relation `(2,2,1) − 2e₁ − 2e₂ = v₀` and `−(2,2,1) − 2e₂ + 2(1,2,1) = v₀`; six projected faces of determinant ±1; upper boundary `e₁,(1,1),(1,2),e₂`; lower kept | true as typed; kept cones are exactly the regular independent ones |
| `exists_chain_of_isProjectiveSubdivision` | 6.1 | `Δ₀` empty forces `Δ₁` empty, `l = 0`; `Δ₁ = Δ₀`: `l = 0`; quadrant with `(1,1)` then `(1,2)`: length 2 | true as typed |
| `exists_chain_of_support_eq` | 6.2 | `ℙ²` and `ℙ¹ × ℙ¹`: `Z` with five rays, `k = 2`, length 3, and no shorter chain (parity of the ray count; the three star subdivisions of `ℙ²` add `(1,1)`, `(−1,0)`, `(0,−1)`) | true as typed |

## The pass: README targets

| Target | Instances and computed values | Result |
|---|---|---|
| 0.3 cancellation | route followed cone by cone: `E ∩ C = E ∩ (C ∩ C′)` is a face of E | sound |
| 0.4 common refinement | `(1,1)` and `(1,2)`: determinants `1, 1, 1`; chain of suppliers `W₂ ⊑ W₁ ⊑ W`, cancellation applied to `W₂ ⊑ W₁ ⊑ Δ′` | sound |
| 1.2 separation | measure `(m, |R|)` rechecked: new ray has `ℓ = m − q ∈ [0, m)`; `⟨c, a+b⟩` cut only if `ℓ(c) < 0` and then `⟨a,c⟩` was cut; orthant with `ℓ = (2,−1,−2)`: cut cones through `e₃` go from 1 to 2; both Checks recomputed (values `1,0`; `2,−1 → 1 → 0`) | sound |
| 1.3 domination | straddling argument; trace of `|Ψ|` on a cone of the completion | sound |
| 1.4 Moishezon | cancellation applied to `Φ_k ⊑ Φ′ ⊑ Φ` | sound, given WeilConjectures §6.3 |
| 2.2 API | fourth bullet | true for cobordisms; argument incomplete (C04) |
| 2.3, 2.4 | `r = (−1,−2,1)`; `ℤ³` circuit `2v₀`; both star subdivisions at `(1,1,0)`; a 2-ray circuit gives the identity | sound |
| 2.5, 3.3 | closed stars over two quadrants | R02 |
| 3.2 | vertical convexity of `|St(δ)|` proved independently (two cones through δ over one point share the link part) | sound |
| 3.4 | the closing cones over link cones; the source writes two cones only (`amr1999` line 682) | sound; a gap in the source |
| 4.1 | minors `−1, 2, 1` against `|r| = (1,2,1)`; types | R01 |
| 4.2–4.5 | against Włodarczyk 2009 §§4.3–4.6 | agree with the source's types |
| 5.1 | `Δ₀ × {0}` with `h = |s|` | sound |
| 5.2 | `h = max(0,−s) + max(0, s+ψ)`: `−s`, `0`, `s + ψ_C`; `h(±v₀) = 1` | sound |
| 5.3 | slopes `−h(−v₀) − λ`, `c(δ) − λ`, `h(v₀) − λ`; `λ = ∓½` on the line over `(1,1)`: least at `s = 0`, resp. `s = 1`, `g_{½} = ψ/2`; perturbation: pieces `−s, εs, s − (1−ε)a, s − (1−ε)b`, `c(δ₁) = ε`; strictness along an edge rederived from the additivity clause | sound |
| 5.4, 6.1, 6.2 | no centre in a boundary cone or a cone through `±v₀` | sound |
| 7.1 | orthant, two orders: three cones each, different; the barycentric steps satisfy the "no two faces" condition in the intermediate complex (cells `⟨γ, b(τ₁), …⟩` have one face of the current dimension) | sound |
| 7.2–7.4 | chain `D_f → D_f² ↔ W ↔ Z ↔ D² ← D`; `det((1,2),(2,1)) = −3`; `(a,b) ↦ (2a,b)` pulls `(1,1)` back to `(1,2)` | sound |

## Dependency check

`depcheck: 45 roadmaps, 193 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
ConeComplexesAndSubdivisions is the line before this roadmap in the merge order; ScatteringDiagrams
and WeilConjectures are on main. No supplier gap is declared and none is needed. Nothing was moved
down from a later roadmap.

## Verified sound

- Declarations read: 23 of 23 (table above). Padding: none found; every definition is used by a
  stated theorem (`supportOf` and `closedStar` by `CircuitEdge`). Headline theorems of the Summary:
  three statable and stated (3.7 with 4.5, 6.1, 6.2); the fourth (7.2–7.4) is named in the module
  docstring as not statable, with the missing carriers.
- Targets read: all of Layers 0–7 (35 numbered items) with their 35 Check bullets; 30 recomputed
  (the others are arguments, read and followed), none false (C01 is a matter of wording), none
  vacuous.
- Supplier citations checked at the cited heads: ConeComplexesAndSubdivisions Conventions and
  §§0.2, 1.1, 1.3, 1.4, 2.1, 2.2, 3.1, 3.3, 4.1–4.4, 5.1, 5.2, 6.1–6.3, 8.1–8.3 (each says what it
  is cited for, including "§4.3, second check" and the transfer of absolute projectivity);
  ScatteringDiagrams §1.1 (`commonRefinement`, `toFan`, `ofFan`, proposed names there);
  WeilConjectures §6.3 and §6.4; ShimuraCompactifications §0.16; the gap of
  TopologicalMirrorSymmetryForHitchinSystems named under Downstream consumers. 25 pinned
  declarations of the supplier contracts opened in Tau Ceti and Mathlib; all exist with the stated
  meaning.
- Ownership by object: searched every roadmap on main and at the open heads for weak factorization
  of fans, cobordisms of fans, completion of fans, the De Concini–Procesi and toric Moishezon
  statements and common refinements; no second owner. ShimuraCompactifications §0.15 concerns
  refinements of admissible cone decompositions under an arithmetic group, another object. The
  definitions `starCones`, `IsProjectiveSubdivision` of this file and `starCones`, `IsProjective`
  of the supplier's file live in different namespaces and have the same bodies and sign.
- Locators verified against the texts: 76 (Abramovich–Matsuki–Rashid: Definitions 2.1, 2.2 with
  (2.2.1)–(2.2.3) and its remark, 3.1, 4.2, 5.2, Theorems 2.3, 3.2, 4.3, 4.5, 5.1, 6.2,
  Propositions 4.4, 4.7, 6.1, Proposition-Definition 4.6 with its closing remark, Lemma 4.8, §7; Matsuki items 1–3; Abramovich–Karu–Matsuki–Włodarczyk §§0.5, 5.6, 6.1, Theorems 1.6.1, 2.3.1,
  2.7.1 and its proof, Definition 2.4.2, Propositions 2.4.3, 2.4.4, 2.5.2, Lemma 2.5.1;
  Abramovich–Temkin §3.2 (1), (6), §3.3, Lemmas 3.3.1, 3.4.2, 3.5.1; Włodarczyk 2009 Definitions
  3.1.1, 3.1.2, 3.3.1, 3.4.1, 3.6.1, 4.1.2, 4.2.1, 4.4.1, Lemmas 3.1.3, 3.4.2, 3.4.5, 3.6.2, 3.7.1, 4.1.1,
  4.3.1, 4.3.2, 4.5.1–4.5.3, Corollaries 3.6.3, 4.3.3, 4.3.4, 4.4.2, §4.6, Theorem 4.7.1, and the
  existence of the cited items of §1; Włodarczyk 2003 Lemmas 10.4.3, 10.4.5, 10.4.6; Bonavero
  Théorèmes 3.1, 3.2, 3.4, 3.5; Rohrer (5.3), (5.4); Da Silva–Karu Conjecture 1.1; Adiprasito–Pak
  Theorem 1.1, Corollary 1.2, Question 7.1; Hu Lemma 4.1, Proposition 4.3).
- The README's four statements about what a source does not do were checked and hold: the two
  closing cones in the proof of Proposition 4.7; the base at the upper boundary in the proof of
  Theorem 2.7.1; no projectivity in Włodarczyk 2003, Lemma 10.4.3; Abramovich–Temkin's proof of
  Lemma 3.4.2 using the cancellation and a domination step without comment.
- Policy: the change is confined to the package folder; no `lemma`, `set_option`, `#eval`,
  machine path or pull-request number in the README, the Lean file or the manifest.

Source independence: 12 passages compared with 6 sources (Abramovich–Matsuki–Rashid Definitions 2.2, 4.2, Theorem 5.1, proof of 4.7; Abramovich–Temkin Lemmas 3.3.1, 3.5.1; Włodarczyk 2009 Definitions 3.1.2, 3.6.1, Lemma 3.7.1, Corollary 4.3.4; Matsuki item 2; Abramovich–Karu–Matsuki–Włodarczyk Theorem 2.7.1), none shared beyond what the statements force (7.4 (b) and Lemma 3.5.1 are the same statement of some thirty words, with no run of more than eight common words); largest share amr1999, 29 of 94 source citations; contents compared with amr1999 (§§2–8): independent. Its §2 is split between 2.2 and 3.6, its §3 is 2.3–2.4, its §4 is split between Layers 1 and 3, its Proposition 6.1 is 3.7, and Layers 0, 1 and 5 have no counterpart there; the order cobordisms, circuits, collapsibility, π-desingularization, factorization is forced by the *Needs:* lines of 3.1 (2.2, 2.3), 4.5 (3.3) and 6.1 (5.2–5.4).

Research link: Layers 6 and 7 are the combinatorial inputs of the weak factorization theorem for birational maps (Abramovich–Karu–Matsuki–Włodarczyk 2002; Włodarczyk 2003, 2009) and of its functorial form for qe schemes (Abramovich–Temkin 2019, Lemmas 3.4.2 and 3.5.1); strong factorization stays open (Da Silva–Karu 2011). Rests on the README and on the sources read.

## Not verifiable

- The published numbering of Abramovich–Matsuki–Rashid (Tohoku Math. J.), of Hu and of Rohrer: only
  the arXiv versions were read; the README cites the first by the journal without saying whose
  numbering it uses, and the manifest states that the numberings agree.
- Włodarczyk 1997, Morelli 1996, Sumihiro 1974 and De Concini–Procesi 1985 were not opened (settled
  as uncertified or waived); they are cited for attribution, and no target rests on a statement read
  from them.
- Włodarczyk 2009, Lemmas 1.6.1, 1.7.2, 1.9.2, 1.10.1, 1.10.2 and Proposition 1.10.3 were located but
  not compared line by line with 5.3: they are statements about quotients of varieties, and 5.3 is
  the roadmap's own fan form, which was checked directly instead.
- No Lean was run; truth of the six theorems rests on the mathematics above.

## Questions for the author

- WeilConjectures §6.3 has the regular projective subdivision of a complete fan as a target inside a
  proof-route bullet, in the language of projective toric varieties. Is the statement 1.4 needs (a
  rational function linear on the cones, convex on V and strictly convex for the fan) what that
  target delivers, or does 1.4 also need the passage between an ample support function and
  absolute projectivity? I could not settle this from §6.3 alone; if the latter, the contract under
  "From TauCetiRoadmap.WeilConjectures" should say which statement is consumed.

## Source issues

- **Gap** in amr1999 at the proof of Proposition 4.7, printed p. 18 of arXiv v2: the source says the cobordism of a star assembling is closed by two cones spanned by the top lifts of the rays of τ, with and without the ray ρ; it should also contain the cones spanned by these and the rays of each cone of the link of τ; affects the proof.
- **Misprint** in wlodarczyk2009 at Lemma 3.4.2: the source says an independent face lies in the upper boundary in both alternatives of the "resp."; it should be the lower boundary in the second, for an omitted ray with positive coefficient; affects nothing.
- **Misprint** in wlodarczyk2009 at §4.2, type (2) of the list after Definition 4.2.1: the source says "k ≥ 2 and k = 1" for the symmetric case; it should be k ≥ 2 and l = 1; affects a stated result.
- **Misprint** in wlodarczyk2009 at §4.2, type (5): the source gives the symmetric case as k ≥ 1, l = 1 with sign +; it should be k ≥ 2, l = 1 with sign −; affects a stated result.
- **Misprint** in wlodarczyk2009 at the proof of Corollary 4.4.2: the source says cones of type (3) have one positive and one negative ray; it should be type (4); affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` repeats the body of `starCones` and the clauses of the projectivity predicate from the Lean file of ConeComplexesAndSubdivisions (an open roadmap of the same project); the README's Scope section says so. No outside formalisation was found to resemble the file.
- Not tested: nothing; the text and contents of the source with the largest share (amr1999) were read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "68377bbe5ae0383d4d904d001ef2686c3a266934", "job": "RT-ToricWeakFactorization~1b", "model": "fable", "worker": "chris-x29"} -->
