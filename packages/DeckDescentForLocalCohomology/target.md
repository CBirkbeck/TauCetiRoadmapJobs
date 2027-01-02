Verdict: design
Name: DeckDescentForLocalCohomology
Base: none
Owner: none

## Scope

A new roadmap with one part. It proves a descent criterion for comparing the continuous cohomology of
a compact group, pushed through an exact functor, with the cohomology of a second complex. It then
verifies the criterion's group-theoretic hypotheses for two families of groups: the profinite integers
and local Galois groups with coefficients of order prime to the residue characteristic. No roadmap on
main, in an open pull request or on the board plans this material (see the report). It continues no
existing roadmap, so it is not a Part II.

The roadmap owns:

- **Cover cochains and the deck action** (filed §1). For compact groups D, G, continuous homomorphisms
  ι : D → G and deg : D → Ẑ, and a continuous representation M of D over a commutative ring R, it
  defines the relative homogeneous cochains C(G; D, M). For an open normal subgroup F of G (a *level*)
  it defines the cover cochains Cov_F = C(G; K_F, M), where K_F = ker(deg) ∩ ι⁻¹(F). It also defines
  inc, res and const, and the action of D on Cov_F through D/K_F.
- **The source conditions** (filed §2). These are conditions (S1)–(S3) on the cover cochains: vanishing
  in positive degrees, or from degree 2 on; in the second case, a cochain-level description of H¹ whose
  classes die on a finer cover; and solvability of φ·y − y = x on ker(deg)-fixed cochains. Each comes in
  two variants. The filing calls them the integral and the Laurent *mode*. The design should name the
  two variants by their mathematics and should not carry over the Lean's truth-value encoding.
- **Coinduced terms, lifts and systems of lifts** (filed §3). These live in an abelian category 𝒜: a
  complex Y that is termwise coinduced from the trivial w⁻¹(K_F)-object, with (L1)–(L5) and refinements
  along smaller levels.
- **Descent data and descent in a range of degrees** (filed §4). A finite group J acts on objects of an
  abelian category with a Frobenius-type endomorphism φ. The roadmap defines cuts, stages and good data,
  proves a criterion for goodness, and proves the descent theorem: an isomorphism on Hⁿ for n ≤ N
  upstairs gives one on the J-fixed, φ-descended complexes.
- **The finite inertia quotient J_F = image of ker(deg) in G/F and its descent data** (filed §5). These
  are built on the source side and on the lifted target side.
- **Comparison on a cover**, with detection of the degree-one classes on a finer cover (filed §6).
- **The deck comparison theorem** (filed §7).
- **The source conditions in the integral mode** for D = Ẑ embedded in a compact, Hausdorff, totally
  disconnected group (filed §8). This includes the general solvability of Frobenius differences,
  filed §8(a).
- **The source conditions in the Laurent mode** for local Galois groups with coefficients of order prime
  to p (filed §9). The Laurent-mode theorem is stated for every nonarchimedean local field, beside the
  filed ℚ_p case (see Final targets).

**General statements.** The filing lists seven general statements. None of them is stated in the
libraries or in another roadmap (see Suppliers). The roadmap states each of them, in the filed section,
as a general statement with its natural home named: relative homogeneous cochains (§1); split
coinduction in an abelian category (§4); comparison of totals in a range of degrees (§4); restriction of
coinduced objects with infinite cyclic quotient (§5); continuous coinduction on a trivialized free space
(§8); open subgroups of products of ℓ-adic integers (§9); and the prime-to-p cohomological dimension of
inertia (§9). Whether two of them, split coinduction and comparison in a range, go to their suppliers'
folders at package time is the design's and the package lane's choice. ProfiniteProPGroups and
LocalGaloisGroups are completed roadmaps, so the statements whose nearest home is one of them are stated
here.

**Boundaries.**

- The canonical continuous-cohomology carrier, Shapiro's lemma, coinduction of discrete modules and
  cohomological dimension belong to ProfiniteCohomology.
- Hypercohomology and the Shapiro isomorphism for modules belong to CohomologyOfGroups.
- Total complexes and their comparison belong to SpectralSequencesAndConvergencePartII.
- Procyclic Hochschild–Serre belongs to IntegralIwasawaTheory §2.4a.
- H¹ of a procyclic group belongs to PadicPeriodRings §0.1.
- The structure of inertia, wild inertia and tame inertia, and the unramified degree, are library
  declarations.
- The target complex X and its lifts are abstract here. Building them from the manuscript's synthetic
  complexes, and the manuscript's Lemma 22.2 (omission of a vertex) and Corollary 22.6, belong to the
  consumers.
- §10 of the filing compares statements with the manuscript S2 and assigns no proof status.

## Final targets

Headlines. All of them are filed, except T1′ and T3′, which are stated beside the filed targets for
generality.

- **T1. Deck comparison theorem** (filed §7; OAI26lib, `P3/Deck/Compare.lean`, theorem `compare`).
  - Data:
    - compact topological groups D and G, and continuous homomorphisms ι : D → G and deg : D → Ẑ;
    - a commutative ring R and a Hausdorff continuous representation M of D over R (an object of
      Mathlib's `TopRep`, with R discrete);
    - a group W and a homomorphism w : W → D;
    - an abelian category 𝒜 and an additive functor Φ from R-modules to 𝒜 that preserves finite limits
      and finite colimits;
    - an integer N, a cochain complex X in 𝒜 with Xⁱ = 0 for i < 0, and a chain map
      eval : Φ(C(G; D, M)) → X;
    - a choice of mode.
  - Hypotheses:
    - (1) deg is surjective;
    - (2) w(W) = {d ∈ D : deg d ∈ ℤ};
    - (3) the source conditions of §2 hold in that mode;
    - (4) a system of lifts of §3(c) exists for that mode and N.
  - Conclusion: Hⁱ(eval) is an isomorphism for every i ≤ N. G need not be Hausdorff, and ι need not be
    injective.
- **T1′. Continuous-cohomology form** (the consequence recorded in filed §7, stated here as a target
  beside T1). Assume T1's hypotheses, and assume also that ι is a closed embedding into a profinite
  group G. Then for every i ≤ N there is an isomorphism Φ(Hⁱ_cont(D, M)) ≅ Hⁱ(X), where Hⁱ_cont(D, M)
  is Mathlib's `continuousCohomology i M`. The isomorphism is obtained from Hⁱ(eval), from
  `CategoryTheory.ShortComplex.mapHomologyIso`, and from the §1 general statement on relative
  homogeneous cochains with K = D and S = G. This is the form a library user reads. T1 is kept as filed.
- **T2. Integral mode for the profinite integers** (filed §8(b); OAI26lib, `P3/Deck/API.lean`, theorem
  `sourceGood_disc`).
  - Setting: G is a compact, Hausdorff, totally disconnected, second countable topological group;
    ι : Ẑ → G is an injective continuous homomorphism; M is a finite discrete continuous representation
    of Ẑ over R.
  - Conclusion: the source conditions hold in the integral mode for D = Ẑ and deg = id.
  - This rests on filed §8(a), the **Frobenius-difference statement**: for any compact D, any injective
    continuous ι, any continuous deg and any finite discrete M, condition (S3) holds at every level.
  - The filing notes that the library's continuous section needs no second countability. The design
    should drop that hypothesis where its route allows.
- **T3. Laurent mode for ℚ_p** (filed §9(a); OAI26lib, `P3/Deck/API.lean`, theorem `sourceGood_laur`).
  - Setting: p is a prime; D is the absolute Galois group of ℚ_p; deg is the unramified degree
    (`TauCeti.unramifiedZHatHom`), which is continuous and surjective with kernel the inertia group;
    M is a finite discrete continuous representation of D over R with p ∤ |M|; ι : D → G is an
    injective continuous homomorphism into G as in T2.
  - Conclusion: the source conditions hold in the Laurent mode.
  - (S2) holds with the explicit cocycles and primitives of filed §9(b). These come from a continuous
    character χ : K_F → ℤ/m, where m = |M|, and a continuous retraction s : G → K_F.
- **T3′. Laurent mode for every nonarchimedean local field** (generality; stated beside T3).
  - Setting: the same as T3, with ℚ_p replaced by any nonarchimedean local field K of residue
    characteristic p: a finite extension of ℚ_p or a field of Laurent series over a finite field. D is
    `Field.absoluteGaloisGroup K` and deg is `TauCeti.unramifiedZHatHom K`.
  - Why the general statement is in reach: the route of filed §9 uses only inertia, wild inertia, the
    tame quotient and the unramified degree. The library states each of these for every field with
    `[IsNonarchimedeanLocalField K]`: `TauCeti.isProP_wildInertiaSubgroup`,
    `TauCeti.nonempty_continuousMulEquiv_piPadicInt`, `TauCeti.proj_inertiaTameCharacter_surjective`,
    `TauCeti.ker_unramifiedZHatHom`, `TauCeti.unramifiedZHatHom_surjective` and
    `TauCeti.unramifiedZHatHom_eq_gen_iff`. The filed §9 statement on the cohomological dimension of
    inertia is already stated for every nonarchimedean local field.
  - The collection's Lean proves the ℚ_p case only.
  - The hypothesis p ∤ |M| is not a shortcut. For p | |M|, the first cohomology of an open subgroup of
    inertia with coefficients ℤ/p is infinite, so (S2) fails. The manuscript's Theorem 22.1 carries the
    same hypothesis.

General statements. The roadmap states each of these (details under Suppliers).

- **G1 (§1). Relative homogeneous cochains.**
  - Setting: K is a topological group, M a topological module with a jointly continuous linear
    K-action, and S a right K-space with continuous equivariant maps i : K → S and r : S → K such that
    ri = id.
  - Homotopy clause: on continuous cochains with f(xk) = ρ(k)⁻¹f(x) and the alternating-deletion
    differential, i* is a chain homotopy equivalence with homotopy inverse r*.
  - Locally compact clause: for K locally compact, the cohomology of these cochains is Hⁿ_cont(K, M) in
    every degree. This applies to K closed in a profinite S.
  - Degree-zero clause: for every nonempty S with a right K-action, with no continuity assumed,
    H⁰ = M^K.
  - Action clause: for L a subgroup of the normalizer of K in S, containing K and acting compatibly on
    M, the action f ↦ ρ(d)f(−·d) corresponds to conjugation, factoring through L/K.
- **G2 (§4). Split coinduction in an abelian category.**
  - Setting: a finite group J acts on an object A. An endomorphism t is a *cut* if
    Σ_j ρ(j)tρ(j)⁻¹ = 1 and tρ(j)t = 0 for j ≠ 1.
  - Conclusion: a cut exhibits A as coinduced from im t at the trivial subgroup. The fixed part is the
    image of the norm, H⁰ equals that fixed part, and the homogeneous J-cochain complex augmented by the
    fixed part is contractible.
- **G3 (§4). Comparison of totals in a range of degrees.**
  - Setting: a map of first-quadrant double cochain complexes that induces isomorphisms on the
    cohomology of every row in degrees ≤ N.
  - Conclusion: it induces isomorphisms on the cohomology of the totals in degrees ≤ N.
  - Augmented variant: if the columns resolve complexes A and B compatibly with a chain map g : A → B,
    then g induces isomorphisms on Hⁿ for n ≤ N. The same holds with rows and columns exchanged.
- **G4 (§5). Restriction of coinduced objects with infinite cyclic quotient.**
  - Setting: a group Q, a finite normal subgroup J with Q/J infinite cyclic generated by the class of
    φ, and P = ∏_{x∈Q} A with Q acting by right translation of the index.
  - Conclusion: projection onto the factors at a set of coset representatives is a cut for J. The
    J-fixed part is ∏_{Q/J} A. On that fixed part, ρ(φ) − 1 is a split epimorphism whose kernel is the
    diagonal copy of A.
- **G5 (§8). Continuous coinduction on a trivialized free space.**
  - Setting: D is profinite, K a closed normal subgroup, M a discrete torsion D-module, and S a right
    D-space with an equivariant homeomorphism S ≅ U × D, where U is compact Hausdorff.
  - Conclusion: the K-equivariant continuous maps S → M form the module coinduced from the trivial
    subgroup of D/K with coefficients C(U, M). Hence, if D/K ≅ Ẑ, the map γ − 1 is surjective on it for
    every γ whose image generates D/K topologically.
- **G6 (§9). Open subgroups of products of ℓ-adic integers.** For any set S of primes, every open
  subgroup of ∏_{ℓ∈S} ℤ_ℓ equals ∏_{ℓ∈S} ℓ^{a_ℓ}ℤ_ℓ with almost all a_ℓ = 0. Hence every such subgroup
  is topologically isomorphic to ∏_{ℓ∈S} ℤ_ℓ.
- **G7 (§9). Prime-to-p cohomological dimension of inertia.** Let K be a nonarchimedean local field of
  residue characteristic p with inertia group I. Every closed subgroup H of I has cd_ℓ(H) ≤ 1 for every
  prime ℓ ≠ p. Hence Hⁱ(H, M) = 0 for i ≥ 2 and every discrete torsion H-module M of order prime to p.

## Suppliers

All suppliers are on main. In the board's merge order, PadicPeriodRings, IntegralIwasawaTheory,
SpectralSequencesAndConvergencePartII and CohomologyOfGroups appear as entries, CohomologyOfGroups
latest of the four. So this roadmap goes after CohomologyOfGroups. ProfiniteCohomology is on main and
not in the order. ProfiniteProPGroups and LocalGaloisGroups are completed.

Cited by section. I read each section where it stands.

| Supplier | Sections | Used for |
|---|---|---|
| ProfiniteCohomology | §3.2 | Inhomogeneous against canonical cochains in degrees 0–2; the local-compactness discussion of the carrier (§1). |
| ProfiniteCohomology | §7.1, §7.4 | Coinduced discrete modules, and acyclicity of Coind₁ (§8). |
| ProfiniteCohomology | §10.4 | All-degree Shapiro (§1, the known case). |
| ProfiniteCohomology | §§11.5–11.6 | Monotonicity of cd_ℓ under closed subgroups, and cd_ℓ Ẑ = 1 (route to G7). |
| CohomologyOfGroups | §1.4 | Shapiro for modules, the module case of G2 and G4. |
| CohomologyOfGroups | §2.1 | Group cohomology with coefficients in a complex, the double complex of §4(c). |
| SpectralSequencesAndConvergencePartII | §1.4, §1.5 | Comparison of totals in all degrees, and the acyclic assembly lemma. |
| IntegralIwasawaTheory | §2.4a | Procyclic Hochschild–Serre for a closed normal subgroup with quotient ℤ_ℓ and ℓ-primary coefficients (§9(S1)). The relative complex C(G^{b+1}, A)^H is constructed there in the discrete ℓ-primary case. |
| PadicPeriodRings | §0.1 | H¹ of a procyclic group as coinvariants (§8). |

IntegralIwasawaTheory §2.4a is itself still a target there. G7, with the library's cohomological-
dimension declarations, gives (S1) of §9 without it. The design may take that route to avoid the
dependency.

**Library, checked at the pins.** The Mathlib names of the filing were elaborated with `#check` at the
pinned Mathlib; all of them resolve. One correction: `continuousCohomology` is a root-level
declaration. The Tau Ceti names were found in the pinned source at the files and namespaces the filing
gives; most of those modules have no build on this worker, so they were not elaborated. One name is
written bare in the filing: `h1AddEquivCoinvariants` is `TauCeti.zHat.h1AddEquivCoinvariants`. Further
Tau Ceti declarations the design should use:

- `TauCeti.ContinuousCohomology.coindShapiroHomotopyEquivOfEquivariantMap`, a homotopy equivalence for
  continuous coinduction into a locally compact group with an equivariant retraction, with topological
  coefficients;
- `TauCeti.AlexanderSpanier.prism`, the prism operator on function cochains;
- `TauCeti.cohomologicalDimensionAt_le_add_quotient`, `TauCeti.cohomologicalDimensionAt_le_of_isClosed`
  and `TauCeti.zHat.cohomologicalDimensionAt_eq_one`.

**The seven general statements.** I searched the pinned Mathlib and Tau Ceti, the supplier texts and
every roadmap on main and in open pull requests for each one. None of them is stated. What is stated is
cited here; the whole statement remains to be written.

- **G1, relative homogeneous cochains.** Nearest home: ProfiniteCohomology. Its §10.4 is closer than
  the filed §3.2.
  - Stated special cases:
    - `TauCeti.ContinuousCohomology.coindShapiroHomotopyEquivOfEquivariantMap`. S is a locally compact
      group containing K via φ, with an equivariant w. It is stated for coinduced-valued homogeneous
      cochains, not for relative cochains on S^{n+1}. The two agree for locally compact S through the
      exponential law.
    - `TauCeti.ContinuousCohomology.quasiIso_shapiroCochainMapTopRep`, for closed K in a profinite S
      with smooth discrete coefficients.
    - IntegralIwasawaTheory §2.4a, for discrete ℓ-primary coefficients with quotient ℤ_ℓ.
    - `TauCeti.ContinuousCohomology.map_eq_id_of_inner`, inner conjugation on cohomology.
  - Not stated: general right K-spaces with a retraction, the degree-zero clause for arbitrary K-spaces
    with no continuity, and the L-action clause.
- **G2, split coinduction in an abelian category.** Nearest home: CohomologyOfGroups §1.4.
  - Stated: coinduction for modules only (`Representation.coind`, `Rep.coindFunctor`,
    `TauCeti.Rep.coindSubtypeEquivPi`, `groupCohomology.coindIso`).
  - Not stated: coinduction, cuts or contractions for group objects of an arbitrary abelian category.
    Neither library nor any roadmap has them.
- **G3, comparison of totals in a range of degrees.** Nearest home: SpectralSequencesAndConvergencePartII
  §1.4.
  - Stated: §1.4 and `HomologicalComplex₂.quasiIso_total_map_of_finite_antidiagonals` and
    `HomologicalComplex₂.quasiIso_totalCoaugmentation` give quasi-isomorphisms in all degrees, which is
    the case N = ∞.
  - Not stated: no degreewise or range form was found.
- **G4, restriction of coinduced objects with infinite cyclic quotient.** Nearest home: CohomologyOfGroups
  §1.4.
  - Stated: for modules, the fixed-part identification is `Rep.quotientToInvariantsCoindBotIso`.
  - Not stated: the cut, the split epimorphism ρ(φ) − 1 and its kernel.
- **G5, continuous coinduction on a trivialized free space.** Nearest home: ProfiniteCohomology §7.1.
  - Related: §7.1 treats Coind_H^G with the action of G itself, not equivariant functions on a free
    D-space. Surjectivity of γ − 1 follows from PadicPeriodRings §0.1 and ProfiniteCohomology §7.4
    once the identification is made.
  - Nearest library objects: `TauCeti.coindTopRep` and `TauCeti.zHat.h1AddEquivCoinvariants`.
- **G6, open subgroups of products of ℓ-adic integers.** Nearest home: ProfiniteProPGroups, which is
  completed.
  - Stated: only the one-prime ideal statement `PadicInt.ideal_eq_span_pow_p`.
  - Related: Tau Ceti has `TauCeti.zHat.ringEquivPiPadicInt`, with no classification of open
    subgroups. No roadmap states the classification.
- **G7, prime-to-p cohomological dimension of inertia.** Nearest home: LocalGaloisGroups, which is
  completed and states no cohomological dimension of inertia.
  - Related roadmap statements, in other settings:
    - DiamondEtaleCohomology C8.39 bounds cd_ℓ of tame inertia for extensions of complete
      algebraically closed nonarchimedean fields.
    - ArithmeticGaloisDuality uses "tame inertia has cohomological dimension one" inside a proof
      sketch, and states no unit for it.
  - The route is short from library pieces: pro-p groups have cd_ℓ = 0 for ℓ ≠ p; a closed subgroup of
    ∏_{ℓ′≠p} ℤ_ℓ′ ⊂ Ẑ has cd_ℓ ≤ 1 by monotonicity and `TauCeti.zHat.cohomologicalDimensionAt_eq_one`;
    and `TauCeti.cohomologicalDimensionAt_le_add_quotient` combines the two.

## Consumers

The filing names these consumers. None of them is yet on main, in an open pull request or on the
board:

- CohomologyOfDiagramsAndExactnessInALength;
- LocalComparisonAndStableLengths and LocalComparisonAndStableLengthsPartVII, the local comparison of
  the manuscript S2, section 22, which builds the lifts of §3 from its synthetic complexes;
- the family's end goal, LeadingTermsOfLFunctionsOfAbelianVarieties.

T1, T1′ and the two modes are the interface those roadmaps import.

The general statements serve beyond the family:

- G1 serves every comparison of continuous cohomology of a closed subgroup with relative cochains, for
  example IntegralIwasawaTheory §2.4a.
- G3 serves truncated spectral-sequence arguments.
- G7 serves local Galois cohomology away from p, for example ArithmeticGaloisDuality's residue
  sequences.

RadialInterpolationAndSimplexCohomology, a target open on the board, is filed from the same manuscript
family. It treats radial systems and face cohomology and shares no object with this target.

## Sources

| Id | Work | Locators | Licence |
|---|---|---|---|
| OAI26lib | OpenAI, formal library of the OpenAI Math Release (repository openai/math, commit 5fb5af0), folder `lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Deck` with the supporting BSD files named in the filing. | Theorem `compare` of `Compare.lean` (§7); theorems `sourceGood_disc` and `sourceGood_laur` of `API.lean` (§§8, 9); definitions in `Defs.lean` (§§1–3). | author-page; Apache-2.0; certified. |
| OAI26SAC2 | OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*, preprint of December 25, 2026 (same repository and commit). | Section 22, pp. 151–156: Theorem 22.1 (p. 151), Definition 22.3 (p. 152), Lemma 22.4 (p. 152), Lemma 22.5 (p. 154), conclusion of the proof of Theorem 22.1 (p. 155); Lemma 22.2 and Corollary 22.6 are named only. Compared only (§10). | author-page; certified. |
| Fust2022 | P. Fust, *Continuous Group Cohomology and Ext-Groups*, arXiv:2106.04473v2 (published in Münster J. Math. 15 (2022)). | Lemma 2.1 (exponential law; cochains on the group as coinduction from the trivial subgroup), for G1. Lemma 2.3 (contraction of the augmented homogeneous complex by evaluation at 1), for §8(b)(S1). arXiv numbering cited. | open-repository; certified. |

All three are recorded in `packages/DeckDescentForLocalCohomology/sources.toml`, whose check reports no
problems. No text needed is unreadable, so nothing is requested. The collection's Lean and manuscript
are machine-written and unrefereed. Standard facts in the routes, such as the cohomological dimension
of an extension and the structure of tame inertia, enter through library declarations that carry their
own references.

## Risks

- **Source reliability.** The collection's Lean was read, not built.
  - `Compare.lean`, `API.lean` and `Defs.lean` contain no `sorry`, `admit` or `axiom`. The other files
    of the folder were not scanned in triage.
  - The manuscript is raw research data by its own README.
  - Every statement must be rederived by the design's routes, which the filing supplies section by
    section.
- **Packaging.** The source conditions, lifts with coinduction coordinates, and the mode as a truth value
  mirror the collection's Lean.
  - The design must state them as mathematics, for example as two named families of conditions, and
    name the layers by that mathematics.
  - `Suggested.lean` must state T1 with the simple definitions it needs. The definition of a system of
    lifts (§3) is long. The risk is an acceptance test that is mostly definitions. The design may have
    to state T1 through a lighter but equivalent packaging of (L1)–(L5).
- **Carrier.** C(G; D, M) consists of functions on G^{n+1}. Mathlib's `TopRep.homogeneousCochains` uses
  iterated function spaces, and the comparison between the two needs local compactness (ProfiniteCohomology
  §3.2). That holds here, since D and G are compact. G1 for general S has to be built on functions on
  S^{n+1} and compared through `TopRep.homogeneousCochainsLinearEquiv`.
- **Universes.** The collection works in `Type` and `ModuleCat.{0}`. The roadmap's statements should be
  universe-polymorphic, which may cost in the abelian-category parts of §§3–4.
- **Homes of the general statements.** Two homes are completed roadmaps. The design states those
  statements here; it cannot ask those roadmaps for additions.
  - For G2 and G3, whose homes are active roadmaps on main, the design must record planned additions,
    not gaps. Their package lane decides whether they go into the suppliers' folders.
  - A design fix cannot write another roadmap's additions.
- **IntegralIwasawaTheory §2.4a is still a target.** Taking the G7 route for §9(S1) removes the
  dependency.
- **Name.** "Local cohomology" is also the name of cohomology with supports (Mathlib's
  `localCohomology`). The README's title and summary should say that the local objects are local Galois
  groups and decomposition groups. The filed name is kept because no other roadmap, pull request or
  package uses it.
- **Consumers not yet filed.** The value of T1 to the family depends on roadmaps that do not yet exist.
  T1′, T3′ and G1–G7 are library statements of independent use.
