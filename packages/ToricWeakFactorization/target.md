Verdict: design
Name: ToricWeakFactorization
Base: none
Owner: none

# Weak factorization of regular fans and regular cone complexes: cobordisms of fans, circuits, collapsibility and π-desingularization

**Why a new roadmap.** Nothing on main, at the head of an open roadmap pull request, or on the board
plans cobordisms of fans, circuits and circuit operations, collapsibility, π-desingularization, or
the factorization of a regular fan (or a regular cone complex) into regular star subdivisions and
their inverses (searches in `reports/TARGET-ToricWeakFactorization.md`). The supplier
ConeComplexesAndSubdivisions (open roadmap pull request #4702, ported from the accepted board
package of board pull request #26783) lists exactly
these subjects as outside its scope and assigns them to this roadmap (its "Scope and ownership",
last two bullets, naming Abramovich–Temkin, Lemmas 3.3.1, 3.4.2 and 3.5.1). The open targets
WeakFactorizationOfBirationalMaps (#26543) and ToroidalEmbeddings (#26516) name this roadmap as the
owner of the fan theorem and consume it; they plan varieties with a 𝔾_m-action, torification and
toroidal embeddings, which are other objects. So the verdict is a new design, not a merge, a
duplicate or a Part II: no roadmap on main is continued in the same direction (ConeComplexesAndSubdivisions,
not yet on main, stops at projective, regular and unimodular subdivisions and explicitly leaves this
subject out).

## Scope

### What the roadmap owns

1. *Chains of regular fans.* Elementary steps (a regular star subdivision along a cone of dimension
   at least two, or its inverse, a regular star assembling) between regular fans in one lattice, the
   relation "joined by a chain", and the bookkeeping of projectivity along chains (cancellation).
2. *Completion and domination of fans.* Completion of a fan to a complete fan; domination of a
   complete regular fan by regular star subdivisions along two-dimensional cones (De Concini–Procesi)
   and its form for fans that need not be complete; the toric Moishezon theorem. These are kept as
   targets of their own value; the triage routes T1–T3 without them (decision D2 below).
3. *Cobordisms of fans* in one dimension higher: π-strict convexity, π-independent and π-dependent
   cones, circuits, lower and upper boundaries, π-nonsingularity and π-multiplicity, the circuit
   structure of a simplicial dependent cone, the circuit operation in general and in the
   π-nonsingular case, composition of cobordisms, the cobordism of a sequence of moves.
4. *Collapsibility*: the circuit graph, its stability under star subdivision and composition,
   collapsibility of cobordisms that are projective (absolutely or over the base fan), the
   equivalence between chains and simplicial collapsible π-nonsingular cobordisms, and the existence
   of simplicial collapsible cobordisms between simplicial fans with the same support.
5. *Relatively projective cobordisms and level fans*: the level fans of a polytope under a linear
   projection (complete case), and their generalization to a cobordism projective over a base fan,
   which is what makes the intermediate fans of T1 projective over the base.
6. *π-desingularization* of simplicial cobordisms, with the preservation of boundaries,
   collapsibility and relative projectivity.
7. *The factorization theorems for regular fans*: T1 (relative projective form), T2 (weak
   factorization with the projectivity index), T3 (chains and cobordisms).
8. *Regular cone complexes and generalized cone complexes*: the factorization of a regular projective
   subdivision of a regular generalized cone complex with all steps projective over it, its
   functoriality for surjective face maps, the equivariance that follows, and the form for two
   regular cone complexes with a common subdivision.

### Owned elsewhere, or not treated

- Cone complexes, generalized cone complexes, subdivisions, common refinements, multiplicities,
  star subdivisions at arbitrary lattice points, convex conewise linear functions, projective
  subdivisions with their permanence and the relative Chow lemma, barycentric subdivisions, normal
  fans, regular projective subdivisions: ConeComplexesAndSubdivisions (sections in Suppliers). Not
  restated here.
- Fans, regular fans, subdivisions and the star subdivision of a regular fan along a cone: Tau Ceti
  (`TauCeti/Geometry/Toric/Algebraic/`). Not restated.
- The regular absolutely projective subdivision of a complete fan: WeilConjectures §6.3 (on main).
- Birational cobordisms as varieties with a 𝔾_m-action, their GIT quotients, torification, weak
  factorization of birational maps with its functorial and boundary forms: the planned
  WeakFactorizationOfBirationalMaps (#26543), a consumer.
- Toroidal embeddings, their complexes, and the dictionary between toroidal modifications and
  subdivisions: the planned ToroidalEmbeddings (#26516), a consumer.
- Stellar equivalence of abstract simplicial complexes and PL homeomorphism: GeometricTopology.
- *Deferred, no target:* the geometric form of T1 and T2 for toric schemes of fans over a
  commutative ring. It needs two statements no roadmap makes today: that the toric morphism induced
  by a regular star subdivision along a cone σ of dimension at least two is the blow-up of the
  orbit closure of σ, and that a projective subdivision induces a projective morphism over every
  ring. Their owner is the owner of toric schemes over a ring, which main gives twice
  (WeilConjectures §6.2 and ShimuraCompactifications §0.16); the shared ownership must be settled
  there first. The Tau Ceti library has the toric scheme of a finite fan
  (`TauCeti.Toric.Fan.algebraicRealization`) and no blow-up statement.
- *Not treated:* strong factorization (a common regular subdivision reached from each fan by regular
  star subdivisions alone) is open in rank at least three (Da Silva–Karu, Conjecture 1.1 and the
  paragraph after it; AKMW §0.5 and §6.1; the algorithm of AMR §7 is withdrawn by Matsuki's
  correction, item 1) and is no target; the common stellar subdivision at arbitrary points of
  Adiprasito–Pak (preprint, Theorem 1.1, Corollary 1.2; the regular case is their Question 7.1) is
  named only; toric flips and the toric minimal model program, secondary and fibre fans beyond the
  level fans of Layer 4, and local factorization along a valuation are not treated.

### Carriers and conventions

- A lattice is a finite free ℤ-module `N` with `i : N →+ V` and `TauCeti.Toric.IsIntegralLattice i`;
  cones are Mathlib `PointedCone ℝ V`, toric when `TauCeti.Toric.IsToricCone`; fans are
  `TauCeti.Toric.Fan i` (finite, possibly empty; the empty fan is regular), regular fans
  `TauCeti.Toric.Fan.IsRegular`, subdivisions `TauCeti.Toric.Fan.IsSubdivision` (same support, every
  cone in a cone). For a regular fan Φ and a nonzero cone σ of Φ, the regular star subdivision Φ*σ
  is `TauCeti.Toric.Fan.starSubdivisionAlong` (at the sum of the primitive generators of the rays
  of σ). The dimension of a cone is the dimension of its real span.
- One dimension higher: a second lattice `N⁺` with a primitive vector `v₀`, `N = N⁺/ℤv₀`, and
  `π : N⁺ → N` with its real extension (`TauCeti.Toric.IsIntegralLattice.extend`); split model
  `N⁺ = N ⊕ ℤ`, `v₀ = (0, 1)`. Fans in `N⁺` are Tau Ceti fans for the lattice of `N⁺`. Cobordisms
  are simplicial but not regular, so their star subdivisions at rational rays are those of
  ConeComplexesAndSubdivisions §3.3 (through §1.4), not `starSubdivisionAlong`.
- Convexity and projectivity are those of ConeComplexesAndSubdivisions, Conventions and §§4.1–4.2,
  where the convention is now fixed: convex means `ConvexOn` on every cone (a maximum of linear
  pieces); a subdivision is projective over the complex it subdivides; absolute projectivity of a
  complete fan is named so explicitly. The filing's caveats ("a proposal", "not yet fixed") are
  obsolete. Kempf–Knudsen–Mumford–Saint-Donat and AKMW use the opposite sign; the design translates
  every printed inequality.
- A fan Φ′ is a *projective subdivision* of a fan Φ when `Φ′.IsSubdivision Φ` and Φ′ is projective
  over the complex of Φ (ConeComplexesAndSubdivisions §§1.4, 2.1, 4.2).
- The sources work in `N ⊗ ℚ`; the carriers are real and the cones lattice-rational, which changes
  nothing in the statements.

### Decisions of this triage (changes to the filed text)

- **D1. Supplier numbering.** The filing cites ConeComplexesAndSubdivisions by the letters of that
  roadmap's original filing. The accepted package renumbered everything; the translation is the
  table under Suppliers. Items the filing called "marked there" are now planned there: the
  comparison with `starSubdivisionAlong` (§3.3, last statement), the passage between fans and
  complexes (§1.4, §2.1 last statement), projectivity of star subdivisions at any lattice point
  (§4.3), subdivisions, functions and projective subdivisions of generalized complexes (§6.2), and
  the regular projective subdivision keeping the regular cones (§8.2, with a route; the filing's
  "stated without proof" no longer applies). The filing's comparison with `stellarSubdivision`
  does not exist in the package and is dropped.
- **D2. Items the filing marked "to be established before design".** Their status after the triage
  (derivations in the report, §5):
  - cancellation of projectivity (filed 0 (c)): established, target 0.3;
  - domination for fans that need not be complete, and the two relative refinements (filed 1 (a′),
    (b′), (c)): established as deductions from 1.1, the proof of 1.2, ConeComplexesAndSubdivisions
    §§4.3, 4.4 and 0.3; kept as supporting targets 1.3, 1.5;
  - the projectivity index of T2 (filed "follows from T1 and the marked Layer 1 (c)"): established
    from T1 directly, without Layer 1 (route under T2);
  - the common-subdivision form for regular cone complexes (filed 6 (c)): established from T6, target
    T8;
  - equivariance (filed 6 (e)): established from T7 (b), target T7 (c);
  - the fan-language proof of T1, with the notions it needs (filed 3 (d′), 3 (e2) and the
    projectivity clause of Layer 4): formulated here (Layer 4, items 4.2–4.5, and 5.2) with a
    route. Their printed versions concern varieties only; they are the design's main work and the
    main risk. They are not separate headline targets; T1, which is printed (Abramovich–Temkin,
    Lemma 3.4.2), is.
- **D3. Layer order.** The projectivity clause of π-desingularization needs relatively projective
  cobordisms, so that layer precedes π-desingularization.
- **D4. Fan forms.** AMR Proposition 6.1 and Theorem 6.2, Bonavero Théorèmes 3.1, 3.4, 3.5 and
  AKMW Theorem 2.7.1 are phrased for toric varieties or toroidal embeddings; the targets are the
  statements on fans that their proofs establish, cited as "fan form of".
- **D5. π-desingularization, uncovered case.** The profile of AMR §5 is defined through the circuit
  of a cone (Definition 5.2 and the definitions after it), and the filing reports that AMR §5 and
  Bonavero §6 do not treat π-independent cones that are faces of no dependent cone; W09 §4.6,
  Step 6, and W03 §10.4, Step 5, do. In a cobordism between regular fans every such cone lies in
  both boundaries and is already π-nonsingular, so T1–T3 need only that case; the general
  statement T4 reads its proof from W09 §4 or W03 §10.4.
- **D6. Not added.** A factorization of simplicial fans by star subdivisions at arbitrary rational
  rays and their inverses (what 2.3 and 3.5 give without π-desingularization) was considered; no
  printed statement of it was checked, so it is not a target.
- **D7. De Concini–Procesi (filed 1 (a)).** No text read proves it and no legal copy of the
  original was found; the request for one was answered with a waiver, so the work is cited by its
  locator alone and the statement is read from Bonavero, Théorème 3.4. The triage supplies the
  proof route (report, §5.12), which uses only regular star subdivisions along two-dimensional
  cones and the walls of Φ′; T5 stays a headline target with that route.

## Final targets

### Definitions used by the targets

- *Elementary step.* Regular fans Φ, Φ′ in N are related by an elementary step when Φ′ = Φ*σ for a
  cone σ of Φ of dimension at least two, or Φ = Φ′*σ for such a cone of Φ′. *Joined by a chain*: the
  reflexive transitive closure (an equivalence relation, the step relation being symmetric). The
  empty fan is joined only to itself.
- *Cobordism* (AMR, Definition 2.2; W09, Definitions 3.1.1, 3.1.2, 3.3.1). A cone τ of `N⁺` is
  π-strictly convex when x, y ∈ τ and π(x) = −π(y) force x = y = 0 (AMR condition (2.2.1); this
  excludes the vertical ray, which W09 Definition 3.1.1 admits). It is π-independent when π is
  injective on it (v₀ not in its span), π-dependent otherwise, and a circuit when it is dependent
  and all its proper faces are independent (AMR Definition 3.1). For a fan Σ of π-strictly convex
  cones, ∂₋Σ (∂₊Σ) is the set of cones τ such that for every p in τ the points p − εv₀ (p + εv₀)
  leave the support of Σ for small ε > 0 (AMR Definition 2.2 tests every point of τ; the filing
  tests the points of the relative interior and W09 Definition 3.3.1 one such point: the design
  fixes one form and proves that it gives subfans). Σ is a cobordism between fans Δ₋ and Δ₊ of N when ∂₋Σ and
  ∂₊Σ are subfans and π maps the cones of ∂₋Σ bijectively onto those of Δ₋, each by a linear
  isomorphism, and likewise ∂₊Σ onto Δ₊; the lattice of `N⁺` need not map onto that of N on these
  cones (AMR (2.2.2) and the remark after it). W09 Definition 3.3.1 tests one interior point and
  asks only that the projected boundaries be fans; the AMR form is the one used. The empty fan is a
  cobordism between empty fans.
- *π-nonsingular* (AMR Definition 3.1; W09 Definition 3.6.1): π(τ) is a regular cone of N for every
  π-independent cone τ. *π-multiplicity* of an independent simplicial cone γ (AMR Definition 5.2):
  the multiplicity (ConeComplexesAndSubdivisions §3.1) of π(γ) for N.
- *Circuit graph, collapsible* (AMR Definition 4.2): vertices the circuits of a simplicial cobordism
  Σ, an edge δ → δ′ when some p lies in ∂₊ of the closed star of δ and in ∂₋ of the closed star of
  δ′ with p − εv₀ in the first closed star and p + εv₀ in the second for small ε > 0; Σ is
  collapsible when the graph has no directed cycle.

### Headline targets (for `Suggested.lean`)

**T1 — relative projective factorization.** Let Δ₀ be a regular fan in N and Δ₁ a regular fan that is
a projective subdivision of Δ₀. Then there are regular fans Δ₁ = F₀, F₁, …, F_l = Δ₀, each a
projective subdivision of Δ₀, such that every consecutive pair is an elementary step. (Δ₀ empty
forces Δ₁ empty and l = 0.) *Locators:* Abramovich–Temkin, Lemma 3.4.2 (regular generalized cone
complexes; the complex of a regular fan, ConeComplexesAndSubdivisions §1.4, is a case); AKMW, Theorem
2.7.1 (toroidal form with projectivity); Matsuki's correction, item 2. *Status:* printed. The printed
proofs reach the projectivity of the F_i through quotients of varieties (AKMW, proof of Theorem
2.7.1, with Propositions 2.4.3 and 2.5.2; W09, proof of Theorem 4.7.1, with Propositions 1.3.2 and
1.10.3) or by appeal to Morelli's lemma (Abramovich–Temkin, proof of Lemma 3.4.2, citing W03 Lemma
10.4.3, which states no projectivity). The fan-language route is Layers 2–5: build a relatively
projective cobordism between Δ₀ and Δ₁ (4.3), make it simplicial and π-nonsingular keeping its
boundaries and relative projectivity (T4, 5.2), read the chain from the level fans (4.5), each
circuit operation being a regular star subdivision followed by a regular assembling (2.4); the
intermediate fans are projective over Δ₀ by 4.5 and ConeComplexesAndSubdivisions §4.3 (composition).

**T2 — weak factorization of regular fans.** Let Δ, Δ′ be regular fans in N with the same support.
(i) Δ and Δ′ are joined by a chain (all its fans regular with that support; for empty support both
fans are empty and the chain has length zero). (ii) The chain F₀ = Δ, …, F_l = Δ′ can be chosen with
an index i₀ such that F_i is a projective subdivision of Δ for i ≤ i₀ and of Δ′ for i ≥ i₀. (iii) If
Δ and Δ′ are complete and absolutely projective, every F_i of (ii) is absolutely projective.
*Locators:* (i) fan form of AMR Theorem 6.2 (its proof works with nonsingular fans with the same
support); Bonavero Théorème 3.1 and W09 Theorem 4.7.1 for complete fans; attributed to Włodarczyk
(1997) and Morelli (1996). (ii) AKMW Theorem 2.7.1 and Matsuki's correction, item 2 (toroidal form).
*Status:* (i) printed in fan language (AMR §§2–6; its Theorem 4.5 uses the De Concini–Procesi lemma
of 1.2). (ii) and (iii) established here from T1: the cones σ ∩ σ′ (σ in Δ, σ′ in Δ′) form a fan W
subdividing both (the common refinement of ScatteringDiagrams §1.1, through the conversions to Tau
Ceti fans that ConeComplexesAndSubdivisions §2.2 uses; §2.2 itself refines two subdivisions of one
complex, which Δ and Δ′ need not be); refine W to W₁ projective over Δ and then to W₂ projective
over Δ′ (relative Chow lemma, §4.4); W₂ is projective over W₁ (0.3), hence over Δ (§4.3); a regular
subdivision Z of W₂ projective over it (§8.3) is projective over Δ and over Δ′; apply T1 to Z over
Δ and to Z over Δ′ and join the two chains at Z (i₀ the position of Z). (iii) follows from (ii) and
the transfer of absolute projectivity (§4.3). This route needs no Layer 1.

**T3 — chains and cobordisms.** For regular fans Δ, Δ′ in N with the same support, Δ and Δ′ are joined
by a chain if and only if there is a simplicial, collapsible, π-nonsingular cobordism between them.
From such a cobordism a chain is read off by numbering its circuits compatibly with the circuit
graph and performing their circuit operations (2.4) in that order; a cobordism without circuits
gives the chain of length zero. Conversely the cobordism of 2.6 built from a chain is π-nonsingular.
*Locators:* fan form of AMR Proposition 6.1 with Proposition 4.7 and Theorem 3.2. *Status:* printed.

**T4 — π-desingularization.** For every simplicial cobordism Σ in `N⁺` there is a simplicial cobordism
Σ′ obtained from Σ by finitely many star subdivisions at rational rays that is π-nonsingular, and
every π-independent π-nonsingular cone of Σ is a cone of Σ′. In particular a cobordism between
regular fans keeps its two boundaries; Σ′ is collapsible when Σ is (3.2). Cobordisms without
circuits are included. *Locators:* AMR Theorem 5.1; W03 Lemma 10.4.3; W09 Lemma 3.7.1 (with the
centres of the subdivisions); Bonavero Théorème 3.2; attributed to Morelli. *Status:* printed; the
proof is read from W09 §4 or W03 §10.4 (D5).

**T5 — domination and the toric Moishezon theorem.** (a) If Φ and Φ′ are complete regular fans in N,
there is a finite chain of regular star subdivisions along two-dimensional cones, starting from Φ,
whose last fan has every cone contained in a cone of Φ′. (b) Every complete regular fan becomes
absolutely projective after a finite chain of regular star subdivisions along two-dimensional cones.
*Locators:* fan forms of Bonavero Théorèmes 3.4 (De Concini–Procesi) and 3.5; AMR Theorem 4.5 (any
fan of `N⁺`, by star subdivisions, becomes a subfan of an absolutely projective complete fan).
*Status:* printed statements; (a) has no proof in any text read (Bonavero gives none; AMR Theorem 4.5
and Abramovich–Temkin, proof of Lemma 3.4.2, use it with a bare reference or none). No legal copy
of the original (De Concini–Procesi 1985) was found; its citation is waived, so it is cited by its
locator alone. The proof of (a) is therefore the design's own, on the route established in the triage
(report, §5.12): a cone of Φ lies in a cone of Φ′ once it lies on one side of every hyperplane
spanned by a wall of Φ′, and each such hyperplane is separated by subdividing the two-dimensional
cones it cuts, by induction on the largest value of the hyperplane's primitive form at a ray of a cut
cone and the number of rays where it is attained. (b) follows from (a), WeilConjectures §6.3 (a
regular absolutely projective subdivision of a complete fan), 0.3 and ConeComplexesAndSubdivisions
§4.3.

**T6 — regular generalized cone complexes.** Let Δ be a generalized cone complex with regular cones
(ConeComplexesAndSubdivisions §6.1) and f a piecewise linear function on it, convex and integral on
each cone (§6.2), whose subdivision Δ₁ → Δ is regular. Then Δ₁ → Δ factors into regular star
subdivisions at barycentres (simultaneous over all images of a cone, Abramovich–Temkin §3.2 (6) and
§3.3) and their inverses, every intermediate complex being projective over Δ. *Locator:*
Abramovich–Temkin, Lemma 3.4.2. *Status:* printed; the reduction to fans is that of its proof
(second barycentric subdivision, ConeComplexesAndSubdivisions §§6.3, 5.1, 5.2, then T1), whose
domination step is 1.5 (or is avoided by the route in the report, §5).

**T7 — functoriality and equivariance.** (a) In the category of generalized cone complexes with a
piecewise linear integral function convex on each cone, with arrows the surjective face maps
compatible with the functions, every connected component has a final object (Abramovich–Temkin,
Lemma 3.3.1). (b) The factorization of T6 can be chosen for each pair (Δ, f) so that for every
surjective face map φ : Σ → Δ the factorization of (Σ, f ∘ φ) is the pullback of that of (Δ, f)
(Abramovich–Temkin, Lemma 3.5.1). (c) Hence, if a finite group H acts on a regular cone complex Δ by
automorphisms preserving f, the factorization of (Δ, f) can be chosen H-equivariant. *Status:* (a),
(b) printed; (c) established here: the quotient map Δ → Δ/H to the generalized cone complex with the
same cones and the arrows of H is a surjective face map, and f descends. This is the combinatorial
content of AKMW §5.6, which proves equivariance through barycentric subdivisions and quotients
instead. The comparison of the morphisms of ConeComplexesAndSubdivisions §§1.3, 6.1 with the face
maps of Abramovich–Temkin §3.2 (2) and §3.3 is part of the design.

**T8 — regular cone complexes with a common subdivision.** If two regular cone complexes Δ, Δ′ have a
common subdivision, they are joined by a chain of regular star subdivisions and assemblings of
regular cone complexes, with an index i₀ as in T2 (ii). *Status:* established here from T6: refine
the common subdivision to one projective over Δ and then over Δ′ (§4.4), conclude projectivity over
both by 0.3 and §4.3, replace it by a regular subdivision projective over it (§8.2), and apply T6
twice. This is the
combinatorial form of AKMW Theorems 1.6.1 and 2.7.1 (toroidal embeddings).

### Supporting targets by layer

Status tags: *printed* (a source states it), *established* (deduced in the triage, derivation in the
report), *design* (formulated here; only a version for varieties is printed).

**Layer 0 — chains of regular fans.**
- 0.1 The definitions above.
- 0.2 An elementary step preserves support and regularity (library:
  `TauCeti.Toric.Fan.support_starSubdivisionAlong`, `TauCeti.Toric.Fan.isRegular_starSubdivisionAlong`,
  `TauCeti.Toric.Fan.starSubdivisionAlong_isSubdivision`). A regular star subdivision is the star
  subdivision at the barycentre (ConeComplexesAndSubdivisions §3.3, comparison), is the fan itself
  along a ray (§3.3), and is a projective subdivision (§4.3).
- 0.3 *Cancellation* (established). If Z subdivides Ψ, Ψ subdivides Φ, and Z is a projective
  subdivision of Φ, then Z is a projective subdivision of Ψ: the same function works, since each
  cone of Ψ lies in a cone of Φ.

**Layer 1 — completion and domination** (not on the route of T1–T3).
- 1.1 *Completion.* Every fan in N is a subfan of a complete fan in N, simplicial if it is
  (Rohrer, Theorem (5.3) and Corollary (5.4), for rational fans; first proved through Sumihiro's
  equivariant completion, the form used in the proof of AMR Theorem 2.3). *Printed.*
- 1.2 T5 (a). *Printed statement (the original is cited by its locator alone); proof established
  here (report, §5.12).*
- 1.3 *Domination without completeness* (established). If Φ is regular and Ψ is a fan whose support
  contains that of Φ, a chain of regular star subdivisions along two-dimensional cones from Φ ends
  in a fan each of whose cones lies in a cone of Ψ. From 1.1 applied to Ψ alone and the separation
  argument of 1.2, which needs neither Φ complete nor the second fan regular (report, §§5.2, 5.12).
  Used in Abramovich–Temkin, proof of Lemma 3.4.2, and AMR, proof of Theorem 8.6, for fans that
  need not be complete.
- 1.4 T5 (b), and AMR Theorem 4.5 for fans of `N⁺`. *Printed.*
- 1.5 *Relative refinements* (established). If a regular fan Φ subdivides a fan Δ₀, a chain of
  regular star subdivisions from Φ ends in a projective subdivision of Δ₀ (1.3, §4.4, 0.3, §4.3);
  two regular fans with the same support have a common regular subdivision obtained from the first
  by such a chain and projective over the second.

**Layer 2 — cobordisms of fans.**
- 2.1 The definitions above. Δ₋ and Δ₊ have the same support and the support of Σ is the union of
  the vertical segments between the two boundaries (AMR (2.2.3)). *Printed.*
- 2.2 *Circuit structure* (W09 Lemmas 3.1.3, 3.4.2, 3.4.5, Definition 3.4.1). A simplicial dependent
  cone η with rays ρ₁, …, ρ_m contains exactly one circuit. With w_i the primitive vector on π(ρ_i)
  and u_i the point of ρ_i over w_i, there is, up to a positive factor, exactly one relation
  Σ r_i u_i = c·v₀ with c > 0, hence Σ r_i w_i = 0; positive, negative and null rays by the sign of
  r_i; both signs occur; the circuit is spanned by the positive and negative rays; the maximal cones
  of ∂₋η are the facets omitting one positive ray, those of ∂₊η the facets omitting one negative
  ray; π(∂₋η) and π(∂₊η) subdivide π(η). *Printed.*
- 2.3 *General circuit operation* (W09 Lemma 3.6.2, Corollary 3.6.3). With w_η = Σ_{r_i>0} r_i w_i =
  Σ_{r_i<0} (−r_i) w_i, the ray through w_η is the intersection of the projections of the faces
  spanned by the positive and by the negative rays, and the star subdivisions of π(∂₋η) and π(∂₊η)
  at this ray coincide and are the coarsest common subdivision of the two. *Printed.*
- 2.4 *Regular circuit operation* (AMR Theorem 3.2, also for the closed star of a circuit; W09 Lemma
  3.6.2, last sentence; W03 Lemmas 10.4.5, 10.4.6). For a circuit σ of a simplicial π-nonsingular
  cobordism the r_i can be taken to be ±1, and the passage from π(∂₋) to π(∂₊) of the closed star of
  σ (ConeComplexesAndSubdivisions §1.1) is the regular star subdivision along the cone spanned by
  the w_i of the negative rays followed by the regular assembling inverse to the star subdivision
  along the cone spanned by those of the positive rays. With one positive ray it is a single
  subdivision, with one negative ray a single assembling, with one of each the identity. *Printed.*
- 2.5 *Composition* (AMR Proposition-Definition 4.6, the case of a full common boundary, where its
  condition (4.6.3) holds automatically, as AMR remark after the proof). If Σ₁ ∪ Σ₂ is a fan and
  Σ₁ ∩ Σ₂ = ∂₊Σ₁ = ∂₋Σ₂, then Σ₁ ∪ Σ₂ is a cobordism between the lower fan of Σ₁ and the upper fan
  of Σ₂, simplicial and collapsible when both are. *Printed.*
- 2.6 *Cobordism of a sequence of moves* (AMR Proposition 4.7). If a simplicial fan Δ̃ is obtained
  from a simplicial fan Δ by finitely many star subdivisions and assemblings, and s(Δ) is a fan of
  `N⁺` mapped isomorphically onto Δ by π, there are simplicial collapsible cobordisms between Δ and
  Δ̃ with lower boundary s(Δ), and between Δ̃ and Δ with upper boundary s(Δ); π-nonsingular when the
  moves are regular steps between regular fans (AMR, proof of Proposition 6.1). *Printed.*

**Layer 3 — collapsibility.**
- 3.1 A cobordism without circuits is collapsible, and its two boundary fans coincide. *Printed
  (immediate from AMR Definition 4.2).*
- 3.2 A simplicial cobordism obtained from a collapsible one by a star subdivision at a rational ray
  is collapsible (AMR Lemma 4.8); composition preserves collapsibility (2.5). *Printed.*
- 3.3 A simplicial cobordism contained in a complete absolutely projective fan of `N⁺` is
  collapsible; for h strictly convex on that fan and a(δ) the value at v₀ of the linear function of
  h on the circuit δ, a(δ) < a(δ′) along every edge δ → δ′ (AMR Proposition 4.4 and its proof).
  *Printed.*
- 3.4 T3.
- 3.5 *Existence* (AMR Theorems 2.3 and 4.3). Two simplicial fans with the same support are the
  boundaries of a simplicial collapsible cobordism; for empty fans it is empty. *Printed.* AMR's
  route uses 1.1, 1.4 in `N⁺`, 2.5, 2.6, 3.2, 3.3; a route avoiding Layer 1 goes through Layer 4
  (common refinement projective over both fans, 4.3 twice, 4.4, 2.5).
- *Check* (Matsuki's correction, item 3): over the fan of the projective plane (rays (1,0), (0,1),
  (−1,−1)) the six cones listed there form a simplicial π-nonsingular cobordism from the fan to
  itself whose circuit graph is a directed triangle: π-nonsingular does not imply collapsible.

**Layer 4 — relatively projective cobordisms and level fans.**
- 4.1 *Level fans of a polytope* (Hu, §1, Lemma 4.1, Definition 4.2, Proposition 4.3). For a
  full-dimensional rational polytope P in `M⁺ ⊗ ℝ` (`M⁺` dual to `N⁺`) and q strictly between the
  minimum and maximum of ⟨·, v₀⟩ on P, let P_q be the slice at q and, for a face G of P_q, F_G the
  smallest face of P containing G. Then π maps the cone of F_G in the normal fan of P onto the cone
  of G in the normal fan of P_q, these images are the cones of the normal fan of P_q, each once, and
  the set of cones of F_G depends only on the cell of q. Hu takes normal cones by maxima; the normal
  fan of ConeComplexesAndSubdivisions §7.1 takes minima, so the design states it with the negated
  fan. *Printed.* It is the complete case of 4.5.
- 4.2 *Definitions* (design). (a) A fan Σ̄ of `N⁺` is *projective over* a fan Δ₀ of N when
  |Σ̄| = π⁻¹(|Δ₀|), every cone of Σ̄ maps into a cone of Δ₀, and there is a function h on |Σ̄|,
  linear with rational slopes on every cone of Σ̄, `ConvexOn` on π⁻¹(σ) for every cone σ of Δ₀, with
  distinct linear functions on distinct maximal cones of Σ̄ inside each π⁻¹(σ) (the relative form of
  ConeComplexesAndSubdivisions §4.2 for a lattice surjection; that roadmap treats only
  subdivisions). (b) The *compactification* of a cobordism Σ with π(|Σ|) = |Δ₀| is Σ together with
  the cones τ + ℝ≥0·v₀ (τ in ∂₊Σ) and τ + ℝ≥0·(−v₀) (τ in ∂₋Σ) and their faces. (c) Σ is
  *relatively projective over* Δ₀ when its compactification is projective over Δ₀. These are the fan
  forms of the compactified relatively projective cobordisms of AKMW Theorem 2.3.1 and W09
  Proposition 1.3.2, and of the "quasi-projective polyhedral cobordism" of AKMW, proof of Theorem
  2.7.1.
- 4.3 *Existence for a projective subdivision* (design; fan form of AKMW Theorem 2.3.1 and W09
  Proposition 1.3.2). If Δ₁ is a projective subdivision of a regular fan Δ₀, there is a simplicial
  cobordism between Δ₀ and Δ₁ relatively projective over Δ₀. Route: normalize the convex function ψ
  of Δ₁ to vanish on the primitive ray generators of Δ₀ (so ψ ≤ 0); the cones {(x, t) : x ∈ σ,
  0 ≤ t ≤ −ψ(x)} (σ in Δ₀) with their faces form a cobordism with lower boundary Δ₀ at height 0 and
  upper boundary the graph of −ψ over Δ₁; h(x, t) = max(0, −t) + max(0, t + ψ(x)) makes the
  compactification projective over Δ₀; barycentric star subdivisions of the non-simplicial cones
  (AMR, proof of Theorem 2.3) make it simplicial, keep the boundaries (they are simplicial) and keep
  relative projectivity (§4.3).
- 4.4 *Relative collapsibility* (design; fan form of AKMW Proposition 2.4.4 and W09 Lemma 1.6.1). A
  simplicial cobordism relatively projective over Δ₀ is collapsible, with a(δ) strictly increasing
  along edges as in 3.3: the proof of AMR Proposition 4.4 runs inside π⁻¹(σ).
- 4.5 *Level fans over a base* (design; fan form of AKMW Definition 2.4.2, Propositions 2.4.3,
  2.5.2, Lemma 2.5.1 and W09 Lemmas 1.7.2, 1.9.2, 1.10.1, 1.10.2, Proposition 1.10.3; 4.1 is the
  absolute complete case). Let Σ be a simplicial π-nonsingular cobordism between regular fans,
  relatively projective over Δ₀ through h. For a real a different from every a(δ) and between the
  slopes of h along v₀ on the two ends, the minimum of h(x, t) − a·t on each vertical line is
  attained at one point; these points fill a subfan of π-independent cones of Σ whose projection
  F_a is a regular fan with the support of Δ₀, projective over Δ₀ through g_a(x) = min_t (h(x, t) −
  a·t); F_a is constant between consecutive values a(δ), equals π(∂₋Σ) below all of them and π(∂₊Σ)
  above; crossing a value a₀ it changes by the circuit operations (2.4) of the circuits δ with
  a(δ) = a₀, which act on disjoint parts of the fan (W09, proof of Theorem 4.7.1, says so for one
  elementary piece). The intermediate fans inside these operations are star subdivisions of the
  neighbouring level fans at some of the points w_δ and so projective over Δ₀ (§4.3).

**Layer 5 — π-desingularization.**
- 5.1 T4.
- 5.2 *Preservation* (design for the last clause). If Σ is a cobordism between regular fans, the
  π-desingularization of T4 keeps both boundaries, keeps collapsibility (3.2), and keeps relative
  projectivity over Δ₀: its centres lie in no boundary cone (boundary cones are π-nonsingular and are
  left untouched), so the cones added in 4.2 (b) are untouched and the star subdivisions of the
  compactification are projective over it (§4.3). The filing asked in addition for projectivity of
  star subdivisions at arbitrary centres: that is ConeComplexesAndSubdivisions §4.3.

**Layer 6 — factorization of regular fans.** T1, T2 (with the corollary for complete absolutely
projective fans), and the following checks.
- *Check* (quadrant circuit): the circuit with rays (e₁, 0), (e₂, 0), ((1, 2), 1) over the quadrant of
  ℤ² has relation −w₁ − 2w₂ + w₃ = 0; its lower fan is the quadrant, its upper fan the star
  subdivision at (1, 2), which has a cone of multiplicity two (the general operation 2.3, not 2.4).
- *Check* (a regular circuit): in ℤ³ with v₁ = (1,0,0), v₂ = (0,1,0), v₃ = (0,0,1), v₄ = (1,1,−1), the
  fans with maximal cones {⟨v₁,v₂,v₃⟩, ⟨v₁,v₂,v₄⟩} and {⟨v₁,v₃,v₄⟩, ⟨v₂,v₃,v₄⟩} are the two
  boundaries of the single circuit with rays (v₁,0), (v₂,0), (v₃,1), (v₄,1) (relation
  u₃ + u₄ − u₁ − u₂ = 2v₀), which is π-nonsingular although its rays span a sublattice of index two
  of ℤ⁴; the chain is the star subdivision along ⟨v₁,v₂⟩ followed by the assembling along ⟨v₃,v₄⟩,
  both at v₁ + v₂ = v₃ + v₄.
- *Check* (T1, smallest case): over the quadrant fan Δ₀, Δ₁ = the star subdivision at (1,1) followed
  by the star subdivision of ⟨(1,1), e₂⟩ at (1,2) is projective over Δ₀ (ConeComplexesAndSubdivisions
  §4.3, second check), and the chain Δ₁ → Δ₀ has length two.

**Layer 7 — regular cone complexes.** T6, T7, T8.

## Suppliers

All suppliers precede this roadmap in the merge order.

- **Tau Ceti** (pinned library, `TauCeti/Geometry/Toric/Algebraic/`): `TauCeti.Toric.IsIntegralLattice`,
  `TauCeti.Toric.IsIntegralLattice.extend`, `TauCeti.Toric.IsToricCone`,
  `TauCeti.Toric.primitiveGenerator`, `TauCeti.Toric.IsRegularCone`, `TauCeti.Toric.Fan`,
  `TauCeti.Toric.Fan.support`, `TauCeti.Toric.Fan.IsComplete`, `TauCeti.Toric.Fan.subfan`,
  `TauCeti.Toric.FanHom`, `TauCeti.Toric.Fan.IsSubdivision` (with `IsSubdivision.refl` and
  `IsSubdivision.trans`), `TauCeti.Toric.Fan.IsRegular`, `TauCeti.Toric.Fan.starSubdivisionAlong`
  with `TauCeti.Toric.Fan.isRegular_starSubdivisionAlong`,
  `TauCeti.Toric.Fan.starSubdivisionAlong_isSubdivision`,
  `TauCeti.Toric.Fan.support_starSubdivisionAlong` and `TauCeti.Toric.Fan.starSubdivisionAlongRay`.
  Tau Ceti has no projective fans, no cone complexes and no cobordisms.
- **Mathlib**: `PointedCone`, `PointedCone.IsFaceOf`, `PointedCone.IsSimplicial`, `ConvexOn`,
  `Relation.ReflTransGen`.
- **ConeComplexesAndSubdivisions** (open roadmap pull request #4702, a draft ported from the
  accepted board package of board pull request #26783 with the same section numbers; last in the
  merge order today, so this roadmap goes after it and #4702 must merge first). Sections used:
  §0.1–0.2 (cones with integral structure, barycentres, simplicial and regular cones); §1.1 (cone
  complexes, star and closed star); §1.3 (morphisms; strict morphisms are the face maps of
  Abramovich–Temkin §3.2 (2)); §1.4 (the complex of a fan); §2.1 (subdivisions, regular
  subdivisions, composition, fans as subdivisions of
  the complex of a fan); §2.2 (common refinements); §2.3 (induced subdivisions); §3.1 (multiplicity);
  §3.3 (star subdivisions at lattice points; comparison with `starSubdivisionAlong`); §4.1–4.2
  (convex conewise linear functions, projective subdivisions); §4.3 (composition, restriction,
  projectivity of star subdivisions, transfer of absolute projectivity); §4.4 (relative Chow lemma);
  §5.1–5.2 (barycentric subdivisions; regular ones as regular fans, Abramovich–Temkin Lemma 3.4.1
  (2)); §6.1–6.3 (generalized cone complexes, their subdivisions and functions, their barycentric
  subdivision, Abramovich–Temkin Lemma 3.4.1 (1)); §7.1 (normal fans); §8.2–8.3 (regular projective
  subdivisions, of fans keeping their regular cones).

  The filing's lettered references to it translate as follows:

  | Filed | Package |
  |---|---|
  | 0 (a) cones with integral structure | §§0.1–0.2 |
  | 0 (b) cone complexes, star, closed star | §1.1 |
  | 0 (c) morphisms and face maps | §1.3 (§6.1 for generalized complexes) |
  | 0 (d) generalized cone complexes | §§6.1–6.2 |
  | 0 (e) the complex of a fan | §1.4 |
  | 1 (a) subdivisions, coarsest common refinement | §§2.1–2.2 |
  | 1 (b) induced subdivision | §2.3 |
  | 1 (c) simplicial and regular complexes | §0.2, §2.1 |
  | 1 (d) multiplicity | §3.1 |
  | 1 (e) star subdivisions, barycentric star subdivision | §3.3 |
  | 1 (g) barycentric subdivision B, Abramovich–Temkin Lemma 3.4.1 | §§5.1–5.2, 6.3 |
  | 2 (a)–(d) conewise linear and convex functions, projective subdivisions | §§4.1–4.2 |
  | 2 (b) last sentence, absolute projectivity | Conventions, §4.3 |
  | 2 (e) composition, restriction, projectivity of star subdivisions | §4.3 |
  | 2 (f) Chow lemma, relative form | §4.4 |
  | 2 (g) normal fan of a polytope | §7.1 (minima; negate for Hu) |
  | 3 (c) regular subdivision keeping regular cones | §§8.2–8.3 |

- **WeilConjectures** §6.3 (on main): a regular absolutely projective subdivision of every complete
  fan (for T5 (b)).
- **ScatteringDiagrams** §1.1 (on main): the common refinement of two fans with the same support in
  one space, with the conversions to Tau Ceti fans that ConeComplexesAndSubdivisions §2.2 also uses
  (for T2 (ii) and 3.5).

## Consumers

- **WeakFactorizationOfBirationalMaps** (open target #26543): T1, T2, the cobordisms of Layer 2, T4,
  and T6–T7 (including the equivariance T7 (c), which it calls the combinatorial content of AKMW
  §5.6). It cites the filed numbering ("Layer 6 (b)–(e)", "Layer 4", "Layer 7"); its design must be
  told the new numbering.
- **ToroidalEmbeddings** (open target #26516): T6 and T7 (b) (filed "Layer 6 (b), (d)"), for toroidal
  modifications.
- Through WeakFactorizationOfBirationalMaps: MotivesAndAlgebraicCycles, whose gap
  "equivariant-grothendieck" (requested by TopologicalMirrorSymmetryForHitchinSystems) asks for the
  equivariant Bittner presentation from equivariant weak factorization.
- WeightedBlowUps (#26496) names this roadmap as the owner of the fan theorem without consuming it.
- The deferred geometric form would be consumed by any roadmap that needs birational invariance of
  an invariant of smooth toric schemes.

## Sources

Recorded in `packages/ToricWeakFactorization/sources.toml` (manifest key, locators used, where
read):

| Key | Work | Used | Read |
|---|---|---|---|
| amr1999 | Abramovich–Matsuki–Rashid, Tohoku Math. J. 51 (1999) | Defs 2.1, 2.2, 3.1, 4.2, 5.2; Thms 2.3, 3.2, 4.3, 4.5, 5.1, 6.2; Props 4.4, 4.7, 6.1; Prop-Def 4.6; Lemma 4.8; §5 | arXiv v2 (operator-local); numbering agrees with the J-STAGE published copy |
| matsuki2000 | Matsuki, correction, Tohoku Math. J. 52 (2000) | items 1–3 | arXiv (operator-local) |
| akmw2002 | Abramovich–Karu–Matsuki–Włodarczyk, J. Amer. Math. Soc. 15 (2002) | §§0.5, 5.6, 6.1; Thms 0.1.1, 1.6.1, 2.3.1, 2.7.1; Def 2.4.2; Props 2.4.3, 2.4.4, 2.5.2; Lemma 2.5.1 | arXiv v4 (operator-local) |
| abramovich-temkin2019 | Abramovich–Temkin, Algebra Number Theory 13 (2019) | §3.2 (1), (2), (6); §3.3; Lemmas 3.3.1, 3.4.1, 3.4.2, 3.5.1 | arXiv v1 (open repository); numbering agrees with the published copy |
| wlodarczyk2009 | Włodarczyk, Simple constructive weak factorization (2009) | Prop 1.3.2; Lemmas 1.6.1–1.10.2; Prop 1.10.3; Defs 3.1.1, 3.1.2, 3.3.1, 3.4.1, 3.6.1; Lemmas 3.1.3, 3.4.2, 3.4.5, 3.6.2, 3.7.1; Cor 3.6.3; §4.6; Thm 4.7.1 | arXiv v1 (operator-local) |
| wlodarczyk2003 | Włodarczyk, Invent. Math. 154 (2003) | Defs 10.4.1, 10.4.2; Lemmas 10.4.3, 10.4.5, 10.4.6; §10.4 Step 5 | arXiv v5 (operator-local) |
| bonavero2002 | Bonavero, Séminaire Bourbaki exp. 880 (2002) | Théorèmes 3.1–3.5 | arXiv v1 (operator-local); numbering agrees with the Numdam copy |
| hu2002 | Hu, Discrete Comput. Geom. 28 (2002) | §1; Lemma 4.1; Def 4.2; Prop 4.3 | arXiv v1 (operator-local) |
| rohrer2011 | Rohrer, Completions of fans, J. Geom. 100 (2011) | (1.7); Theorem (5.3); Corollary (5.4) | arXiv v2 (open repository) |
| dasilva-karu2011 | Da Silva–Karu, Tohoku Math. J. 63 (2011) | Conjecture 1.1 | arXiv v1 (operator-local) |
| adiprasito-pak2024 | Adiprasito–Pak, preprint | Thm 1.1, Cor 1.2, Question 7.1 (status only) | arXiv v2 (operator-local) |
| wlodarczyk1997 | Włodarczyk, Trans. Amer. Math. Soc. 349 (1997) | attribution of T2 (complete fans) | uncertified: not opened (publisher page refused the service) |
| morelli1996 | Morelli, J. Algebraic Geom. 5 (1996) | attribution (Layers 2, 5, T2) | uncertified: not opened |
| sumihiro1974 | Sumihiro, Equivariant completion, J. Math. Kyoto Univ. 14 (1974) | attribution of 1.1 | uncertified: not opened |
| deconcini-procesi1985 | De Concini–Procesi, *Complete symmetric varieties II*, Adv. Stud. Pure Math. 6 (1985) | attribution of T5 (a) | waived: not opened, cited by its locator alone |

No legal copy of De Concini–Procesi was found (Project Euclid gave the sources service no PDF
link). The request for it was answered with a waiver on board issue #26495, so it is cited by its
locator alone. The statement of T5 (a) is read from Bonavero, Théorème 3.4, and its proof is the
route of the report, §5.12. Nothing on the route of T1–T4, T6–T8 depends on it. No text is requested.

## Risks

1. **The fan-language proof of T1 is not printed.** Its projectivity rests on Layer 4 (4.2–4.5) and
   on 5.2, which the sources prove for varieties through GIT quotients (AKMW §§2.3–2.5, 2.7; W09
   §§1.3–1.10, 4.7) or skip (Abramovich–Temkin's proof of Lemma 3.4.2 cites a π-desingularization
   lemma that says nothing about projectivity). The route above (the graph cobordism of 4.3, the
   value a(δ) of 3.3, partial minimization in 4.5) must be worked out completely by the design,
   including the claim that the circuits at one critical value act on disjoint parts of the level
   fan. This is the main risk of the roadmap. T2 (i) and T3 do not depend on it (AMR's route).
2. **π-desingularization is long and its history has gaps.** Morelli's original proof was
   incomplete (Bonavero §3.4; AMR §5, Remark 5.12), AMR's strong-factorization algorithm is
   withdrawn (Matsuki, item 1), and AMR's profile does not cover independent cones off dependent
   cones (D5). The design should follow W09 §4 (or W03 §10.4) step by step and state every case
   split.
3. **Supplier not merged.** ConeComplexesAndSubdivisions is an open roadmap pull request (#4702,
   a draft); its section numbers may still move before it merges. The filing's lettered references
   to it are obsolete (table above).
4. **De Concini–Procesi is cited without a text.** The citation is waived, so T5 (a) has no printed
   proof that any reader of the roadmap can check; it rests on the triage's route (report, §5.12),
   which the design must write out in full. T5 (b), 1.3, 1.5, AMR's route to 3.5 and the printed
   proof of T6 use T5 (a); the triage's routes for T1, T2 (ii), T6 and T8 avoid it.
5. **Acceptance test.** T1–T5 are statable at the pins with simple definitions (elementary steps,
   projective subdivisions of fans, cobordisms in `N⁺`, collapsibility). T6–T7 concern generalized
   cone complexes and face maps, which neither Tau Ceti nor the supplier's `Suggested.lean` defines;
   the design may state T6 for cone complexes (reusing the supplier's carriers on ℤ^r cells) and
   keep the generalized and functorial forms in the README.
6. **Two owners of toric schemes over a ring on main** (WeilConjectures §6.2, ShimuraCompactifications
   §0.16) block the deferred geometric form, not this roadmap.
