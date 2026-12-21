Verdict: part-ii
Name: ResolutionInPositiveCharacteristicPartV
Base: ResolutionInPositiveCharacteristic
Owner: none

# Resolution in positive characteristic, Part V: resolving centres from a finitely covered valuation family (frames of characters, subdivision along rays, the ample centre and the regularity of its blow-up points)

This target was filed as board issue #40705. It is one part of a seven-part family filed from one formal development. The other parts:

- ResolutionInPositiveCharacteristic (Part I) has verdict `design`. Its design was accepted on the board (DESIGN #40803, review round 8) and its package is under review. Part I owns (R)_k, the language of subspaces of a function field (its Layer 3), the input GAR_k (its 5.2) and the reduction GAR_k ⇒ (R)_k.
- ResolutionInPositiveCharacteristicPartII (#40703, claimed, triage in progress) derives GAR_k from two named statements: §4 (simultaneous refinement) and §9 (resolving centres from a finitely covered valuation family). It states §9 and does not prove it.
- ResolutionInPositiveCharacteristicPartIII (#40707), PartIV (#40713), PartVI (#40830) and PartVII (#40831) are open and not yet triaged. They hold the route of Part II §4 and of Part IV §14. Part VII §19 is the account of which Lean terms close what.

**Why `part-ii`.** The seven targets are one development cut into parts. This part starts where Part II stops: Part II states §9 as a named statement, and this part proves it. The base is Part I, the family's first part, as for EntireCurvesAndGeneralTypePartII–IV. The direct supplier is Part II, whose §§1(a), 2, 3 and 8 this part uses without restating them.

**Not planned elsewhere.** The searches are listed in the report. No roadmap on main, no open roadmap pull request, no board package and neither pinned library states any of the following:

- frames of integer characters with radii (the source's Cox frames), or their subdivision along a ray;
- active lattices, their index, or the conflict count;
- ample monomials and ample degrees;
- presentations of a marked algebra, or their scalar and vector Cartier bounds;
- the centre spanned by the monomials of an ample character, or its saturated blow-up points;
- resolving centres;
- p-bases of rings;
- finiteness of the saturated subspaces of a semilinear system over a field with finite fixed field.

These are the neighbours:

- ConeComplexesAndSubdivisions (CCS) §§3.1–3.3: multiplicity, box points, the index formula and star subdivisions at lattice points. A subdivision along a ray r with q > 1 is a star subdivision of the positive orthant at the rational point r/q, read in coordinates; §3(e) here proves only an inequality of indices. Comparison only.
- DerivedDeRhamCohomology §0.23: p-bases of fields only.
- PurityForFlatCohomology §5.6: Katz's fixed basis for a bijective Frobenius-semilinear map over an algebraically closed field. This is a neighbour of the semilinear finiteness statement, not the same statement.

**No merge.**

- *Part II (#40703).* Part II is this part's supplier. Part II states §9 and owns every object in it; this part owns its route. The filer cut the two apart on purpose. Part II's filing alone is about 90 kB, it names "Part V" as the route of §9 in its §§9 and 11, and it lists what Part V takes from it.
- *Part III (#40707).* Part III reads some of the same Lean files, S/CartierFrame/Filtration.lean and S/DegreeFiltration.lean, in the route of its §11(i). Its filing hands the expansion lemmas (S/CartierFrame/{Adaptation, Expansion}) to this part, §2(a′), (a). It also hands over everything in Filtration.lean and DegreeFiltration.lean except the C_e-stable subspace of its §11(i). See decision P4.
- *Parts IV, VI, VII.* They share no object with this part. Part VII §19 cites this part's headline in its closing account.
- *DESIGN-DivisorClassesOnSurfacesOverFiniteFields.* It reaches the family only through Part I's provenance paragraph.
- *Other open targets and designs.* None of them concerns blow-ups, valuations, toric combinatorics or p-bases.

## Scope

### What this roadmap owns

In the order the mathematics forces (the filed section in brackets):

1. **Semilinear finiteness.** This is a supplier addition, not a layer here; see P3.
2. **Cartier expansions of bounded value (§2(a′), (a)).** Fix a Cartier frame (x, d) of A with Cartier coefficients C_e.
   - *The Cartier filtration.* Finite-dimensional subspaces S_0 ⊆ S_1 ⊆ … of K with V^(p^l) ⊆ S_l, C_e(S_(l+1)) ⊆ S_l and d³·S_0 ⊆ A. Its level 0 is stable under every C_e.
   - *Uniform spanning sets.* One finite set t serves every log valuation h for which the frame is orthogonal: every f ∈ U is a k-combination of members of t of h-value ≤ h(f). The monomial expansion of bounded value follows.
3. **Frames of characters (§§1(b), (e), (f), 3, 4(a)).** This layer is characteristic-free combinatorics over an arbitrary index set of points (P2(b)). It holds:
   - frames, bounds, anchoring, refinement and refinement of comparisons;
   - ample monomials, ample degrees and active lattices;
   - rays and subdivisions along them, with their existence (§3(b));
   - the conflict count (§3(c)) and ampleness (§3(d));
   - the descent of the index pair (§3(e)) and the ample degree (§3(f)), with comparisons kept under subdivision (§3(g));
   - the ample refinement (§4(a)).
4. **Presentations of a marked algebra (§§1(a), (c), (d), (g), 2(b), (c), 4(b), (c)).** It holds:
   - presentations, compatible frames and Cartier expansions;
   - scalar and vector bounds, and covering lists;
   - scalar bounds of a finitely covered family (§2(b));
   - the anchored presentation built from ideal values (§2(c));
   - ample presentations, and an ample presentation with vector bounds from an anchored one (§4(c)).
5. **The centre and its blow-up points (§5).** The values of monomials at a centred valuation (§5(a)). The centre spanned by the monomials of the ample character: its support clause, and its blow-up points saturated for some centred valuation (§5(b)).
6. **Regularity and the resolving centre (§§6, 7).** It holds:
   - Cartier expansions with characters (§6(a));
   - Frobenius generators at a saturated point (§6(b));
   - the resolving centre (§6(c));
   - the headline (§7).

### Decisions

- **P1. Supply direction and the headline's carrier.**
  - This part comes after Part II and Part I in the merge order: Part I is 461, Part II is not yet placed.
  - Part II states its §9 as a named proposition. This part proves that proposition; it does not define a second copy. The filed §7 "restated word for word" becomes, in the design, the theorem "Part II's named statement holds for every perfect field of prime characteristic". Its formal form is a theorem whose type is Part II's proposition, imported.
  - Everything §§1–7 use from Part II is cited, not restated: weights and leading parts (§1(a)); marked algebras, centred valuations, depth and tilts (§2); p-bases, Cartier coefficients and frames, orthogonality, adaptation, valuation families, residual values and finite covers (§3); lists, shared maxima and ideal values (§8). The same holds for the value field 𝕍 of Part II's Conventions.
  - From Part I come spans and units (3.1), localisations and domination (3.2), and smoothness off, resolving and regular ⇔ formally smooth (3.4). Blow-up points are Part I's addition LocalUniformization §2.6, and monomial ideals are its addition SchemeAndStackFoundations §4.26.
- **P2. Generality.** The filed headline is already general: every perfect field of prime characteristic, any transcendence degree, no good-prime or dimension restriction. Four generalisations are kept; T1 also stays a final target exactly as filed.
  - (a) *The finite-type hypothesis is automatic.* For a marked algebra, A is finitely generated over k with fraction field K, so K is essentially of finite type over k. The Lean derives this (G/AffineResolution.lean:60–62). The design states T5 and T6 for every marked algebra without the hypothesis and derives it. T1 keeps Part II §9's wording, with a Check saying that the hypothesis follows.
  - (b) *Frame combinatorics over any points and any ordered ℚ-vector space.* §§1(b), (e), (f), 3 and 4(a) involve no valuation. Points are an arbitrary set X, values are a function v : X → J → Γ, and Γ is any linearly ordered ℚ-vector space. This is the Lean's generality (G/Cox/Refinement.lean:96–115, `Frame.exists_ample_refinement`, with `[Module ℚ Γ]`). Centred valuations with values in 𝕍 are the instance used in Layers 4–6.
  - (c) *Uniform spanning sets.* In §2(a′) the Lean fixes the value group Γ before choosing t. Its proof's t is a union of bases of finitely many subspaces and does not depend on Γ, nor on anything but the C_e. The general statement takes t before Γ and h, and allows every function g with g(cx) = g(x) for c ∈ k nonzero and g(x) = max_e φ_e(g(C_e x)) for monotone φ_e. This is the Lean's private lemma `exists_spanning_set_of_semilinear` (S/CartierFrame/Adaptation.lean:27). Orthogonality of the frame is the case φ_e(γ) = p·γ + h(x^e). The same uniformity carries to §2(a).
  - (d) *The characteristic.* §§1, 3–5 use neither p nor perfectness; §§2 and 6 use both. Perfectness is needed in §6 (k ⊆ R^p), and Cartier frames exist only in characteristic p. Nothing narrower than "perfect, of prime characteristic" is assumed.
- **P3. The semilinear addition (filed "A-PFC").**
  - *Where it goes.* It becomes a new section at the end of PurityForFlatCohomology Layer 5: §5.11, the next free id, after §5.10. PFC is on main at merge order 256. It must not rewrite §5.6, which is a different statement (Katz's fixed basis over an algebraically closed field).
  - *The statement* (in the design's words). Let σ be a surjective endomorphism of a field k whose fixed field is finite, and let C_i (i ∈ ι) be σ-semilinear endomorphisms of a finite-dimensional k-space E.
    - The subspaces W with W = {x : C_i x ∈ W for all i} are finitely many.
    - For ι finite, one finite set of subspaces contains every chain S each of whose members is {x : C_i x ∈ r(i) for all i} for members r(i) of S.
    - The route goes through the finiteness of the equivariant maps into a target whose operators have joint kernel 0.
  - *Locators.* lean/OAI/LinearAlgebra/Semilinear.lean:34–38 (`finite_equivariant_maps`), 89–92 (`finite_saturated_subspaces`), 186–192 (`exists_finite_cover_of_chains`).
  - The design writes it in full under its supplier contracts, as Part I's design did for its eight additions. *Needs:* lines cite it in the layer form (P6).
- **P4. Where the Cartier filtration lives.** The C_e-stable finite-dimensional subspace is the same fact in two places: level 0 of the filtration in §2(a) here, and a step of Part III §11(i)'s route. Part III's filing keeps it as a route step and hands the rest of S/CartierFrame/Filtration.lean and S/DegreeFiltration.lean to this part. The fact is general: for a p-basis of K with a denominator for a finitely generated A, every finite subset of K lies in such a subspace.
  - Its natural home is beside Cartier frames and denominators in Part II §3, or in Part II's p-basis addition.
  - If Part II's design states it, this part cites it.
  - Otherwise this part states the whole filtration, level 0 included, as its own statement. The report notes that Part III's route uses the same fact.
- **P5. Organisation.** The layers are those of the Scope, items 2–6, named by their mathematics. The filing's single "Layer 1 (§§1–6)" is not the plan, and "Cox frame" is a name for an object, not for a layer. The dependency order is:
  - frames of characters (3) and Cartier expansions (2) are independent;
  - presentations (4) need both;
  - the centre (5) needs 3 and 4;
  - regularity and the headline (6) need 4 and 5.
  - The filed §1 splits between layers 3 and 4.
- **P6. Citations of the family's unmerged parts.**
  - The filing cites Part I and Part II by their filed numbering. The design translates every locator.
  - Part I is translated now:
    - filed "Part I §5(b)" → LocalUniformization §2.6 (Part I's addition *blow-up points*);
    - filed "Part I §5(c)" → Part I 3.4, plus SchemeAndStackFoundations §4.26 (*monomial ideals along SNC*) for the monomial clause;
    - filed "Part I §5(f)" → Part I 3.4 (regular ⇔ formally smooth).
  - Part II's sections and its p-basis addition to DerivedDeRhamCohomology are cited by the numbers of Part II's design once it exists, and by title until then.
  - On *Needs:* lines, a supplier section that is still a planned addition is cited in the layer form, "<Supplier> Layer N (its section on …)", with the § id in prose. This applies to the additions to DerivedDeRhamCohomology, PurityForFlatCohomology, LocalUniformization and SchemeAndStackFoundations.

| Filed | Here |
|---|---|
| §1(a), (c), (d), (g) | layer 4 (presentations) |
| §1(b), (e), (f) | layer 3 (frames of characters) |
| §2(a′), (a) | layer 2 (Cartier expansions); T7 |
| §2(b), (c) | layer 4; T2 |
| §3 | layer 3 |
| §4(a) | layer 3; T3 |
| §4(b), (c) | layer 4; T4 |
| §5 | layer 5; T5 |
| §6 | layer 6; T6 |
| §7 | layer 6; T1 |
| A-PFC (Needs of §2) | PurityForFlatCohomology §5.11 (addition, P3) |
| A-DDR (cited) | Part II's addition to DerivedDeRhamCohomology (not planned here) |

Not in this roadmap:

- the route of Part II §§1–8, and Part II §4, whose route is Parts III, IV, VI and VII;
- GAR_k without hypothesis, which needs Part II §10 together with both inputs;
- the general theory of p-bases of rings (Part II's addition);
- cone complexes and star subdivisions at lattice points (CCS).

## Final targets

Conventions: as in Part II and Part I (P1). Locators are files of OAI26lib at commit 25d68c0. G = lean/OAI/AlgebraicGeometry/Resolution/Graded and S = lean/OAI/AlgebraicGeometry/Resolution/Simultaneous.

**T1. Resolving centres from a finite cover** (the headline; filed §7 = Part II §9). Let k be a perfect field of prime characteristic p, and K a field over k in the same universe. Every marked algebra (A, W, G, M) over k in K that carries some valuation family with a finite cover has a resolving centre: there is a finite set S of homogeneous elements of A such that A·span(S) ≠ 0 resolves the boundary A·span(M) over A (Part I 3.4).
- The filed hypothesis "K essentially of finite type over k" is kept as filed, with the Check that it follows (P2(a)).
- Locator: G/AffineResolution.lean:65–67. There the Lean applies `exists_anchored_presentation`, `AmplePresentation.exists_of_anchored` and `AmplePresentation.resolves_boundary` in turn; no single declaration states T1.
- Route: T2, then T4, then T6. Status: T1 given T2, T4, T6.

**T2. The anchored presentation** (filed §2(c), with §2(b)). For k perfect of prime characteristic: if a valuation family over a marked algebra has a finite cover, some presentation admits an anchored frame (a compatible anchored frame with scalar Cartier bounds).
- Route: the family admits scalar bounds (§2(b), from T7 and the frames of the cover). The ideal values of Part II §8 then give the anchored frame. Its axes are the lists, its radii are the negatives of the list maxima divided by N, and its coordinates are the generators, a covering list Z and the members of the lists.
- Locator: G/ValuationFamily/ScalarPresentation.lean:142–145 (`exists_anchored_presentation`), 60–139 (`exists_anchored_presentation_of_idealValues`, line 62); G/ValuationFamily/CartierExpansion.lean:98–185 (`admitsScalarBounds_of_frames`, line 116).

**T3. The ample refinement** (filed §4(a), general form P2(b)). Data: a set X, a finite set J, a linearly ordered ℚ-vector space Γ, a value function v : X → J → Γ, a frame F₀ with finitely many axes that has bounds for v and is anchored, and a finite set D ⊆ ℤ^J. Then there is a frame F with these properties:
- F has bounds for v;
- it refines F₀ and refines the comparisons of D over F₀;
- it has an ample degree: θ with all entries < 0, and an ample monomial of degree θ at every x ∈ X.

The route uses five ingredients:
- subdivision along rays, with existence and refinement (§3(b));
- lowering the conflict count (§3(c));
- ampleness of anchored frames and of their subdivisions (§3(d));
- descent of the lexicographic index pair while some active lattice is proper (§3(e));
- the ample degree from full active lattices (§3(f)), with comparisons kept (§3(g)).

Locator: G/Cox/Refinement.lean:96–115 (`Frame.exists_ample_refinement`); G/Cox/{Ray, Subdivision, Ampleness, LatticeIndex}.lean as in the filed §3, among them `Frame.FullRank.exists_ray_decreasing_indexPair` (G/Cox/LatticeIndex.lean:306).

**T4. The ample presentation** (filed §4(c)). If a presentation of a marked algebra admits an anchored frame, there is an ample presentation with vector bounds, on the same presentation. Locator: G/Center/AmplePresentation.lean:52–94 (`AmplePresentation.exists_of_anchored`).

**T5. The centre and its saturated blow-up points** (filed §5(b), without the finite-type hypothesis, P2(a)). For an ample presentation of a marked algebra, there is a finite set S of homogeneous elements of A with three properties:
- A·span(S) is the centre C ≠ 0;
- for every local subalgebra R ⊇ A of K, the boundary is a unit for R exactly when C is;
- every blow-up point of C over A is saturated for some centred valuation x, in the three clauses (i)–(iii) of the filing.

Also in this section: the value inequality for monomials, with equality exactly on the active support (filed §5(a)). Locator: G/Center/Blowup.lean:225–252 (`exists_saturated_blowup`), with G/Center/CharacterLift.lean:63–116.

**T6. Regularity: the resolving centre of an ample presentation** (filed §6(c), with §6(a), (b)). Let k be perfect of prime characteristic, and take an ample presentation with vector bounds of a marked algebra. Then the A-span of the set S of T5 resolves the boundary over A. At every blow-up point:
- at most |Q| ≤ trdeg(K/k) normalised coordinates generate R over R^p, so they form a p-basis and R is formally smooth over k;
- the boundary ideal is a monomial in the inactive axes, which are members of a regular system of parameters.

Locator: G/Center/Resolution.lean:162–173 (`AmplePresentation.resolves_boundary`), 125–160 (`formallySmooth_and_isMonomial`, line 127); G/Center/FrobeniusGenerators.lean:236–249 (`exists_frobenius_generators`).

**T7. Cartier expansions of bounded value** (filed §2(a′), (a), general form P2(c)). Let (x, d) be a Cartier frame of A and U ⊆ K a finite-dimensional k-subspace stable under every C_e. Then there is a finite set t ⊆ U ∖ {0}, chosen before any value group, with this property: every f ∈ U lies in the k-span of {y ∈ t : h(y) ≤ h(f)}, for every log valuation h of K that is trivial on k and for which the frame is orthogonal. The same holds for every max-recurrence of the C_e.

As a consequence, for a finite-dimensional generating space V ∋ 1 of A there is a finite Y_F ⊆ A ∖ {0} such that every f ∈ V^N is spanned by monomials (y/d³)^q·x^e of h-value ≤ h(f), with y ∈ Y_F, p | q ≤ p(N + 1) and e_i < q.

Locator: S/CartierFrame/Adaptation.lean:27–133 (`exists_adapted_spanning_set`, line 94); S/CartierFrame/Expansion.lean:48–136 (`exists_monomial_expansion`, line 89); S/CartierFrame/Filtration.lean:71–122; S/DegreeFiltration.lean:22–38. Status as filed: T2 (outlined); the design completes the routes.

**Supplier addition** (not a target of this roadmap): PurityForFlatCohomology §5.11, as stated in P3.

Checks the design should carry (the first two computed here):
- T1 with M = {1}. The boundary is A, and A is smooth off A only when every local localisation of A is formally smooth. Every centred valuation has depth −x(1) = 0. S = {1} is a resolving centre: its blow-up points are the local localisations of A, and the ideal they cut is the unit ideal.
- The semilinear addition. Take σ the Frobenius of 𝔽̄_p (fixed field 𝔽_p) acting coordinatewise on E = 𝔽̄_p². For the line W spanned by (1, a), the set {x : C x ∈ W} is the line spanned by (1, a^(1/p)), which is W exactly when a ∈ 𝔽_p. So exactly p + 3 subspaces are saturated: 0, the p + 1 lines defined over 𝔽_p, and E. With σ = id over an infinite field, every subspace is saturated for C = id, so finiteness of the fixed field is needed.
- To be worked out by the design: one frame with a proper active lattice and a ray that lowers its index (§3(e)), set beside CCS §3.1's cone ⟨(1, 0), (1, 2)⟩ of multiplicity 2; and one small marked algebra whose centre and blow-up points are computed by hand (T5, T6).

## Suppliers

The merge-order positions are those of board/merge-order/ORDER.txt.

- **ResolutionInPositiveCharacteristicPartII** (#40703, not yet placed). Used: §§1(a), 2, 3, 8; the named statement §9 (T1's type); its addition on p-bases of rings to DerivedDeRhamCohomology, clauses (a), (e), (f), (g). It must precede this part.
- **ResolutionInPositiveCharacteristic** (Part I, design accepted, package in review; 461). Used: 3.1, 3.2, 3.4; its additions LocalUniformization §2.6 (*blow-up points*) and SchemeAndStackFoundations §4.26 (*monomial ideals along SNC*).
- **ResolutionInPositiveCharacteristicPartIII** (#40707), only if P4 resolves in its favour; otherwise no edge.
- **DerivedDeRhamCohomology** (on main; 33): §0.23, p-bases of fields; the ring addition is Part II's.
- **PurityForFlatCohomology** (on main; 256): the addition §5.11 (P3). §5.6 is a neighbour, not used.
- **LocalUniformization** and **SchemeAndStackFoundations** (on main): through Part I's additions above. SchemeAndStackFoundations §4.13 (regular and smooth over a perfect field) is reached through Part I 3.4.
- **Tau Ceti:** `TauCeti.formallySmooth_of_isRegularLocalRing` and `TauCeti.IsRegularLocalRing.of_formallySmooth`, through Part I 3.4.
- **Mathlib:**
  - semilinear maps `→ₛₗ[σ]` and finite-dimensional modules;
  - `AddSubgroup.index` and the structure of finite abelian groups (`AddCommGroup.equiv_directSum_zmod_of_finite'`);
  - `IsNoetherianRing` and `Algebra.FiniteType.isNoetherianRing`;
  - `Algebra.FormallySmooth`, `Algebra.EssFiniteType` and `IsLocalRing`.
- **Comparison only, no edge:** ConeComplexesAndSubdivisions §§3.1–3.3 (on main; 492); Tau Ceti `TauCeti.Toric.Fan.starSubdivisionAlong`.

## Consumers

- **ResolutionInPositiveCharacteristicPartVII** (#40831): its §19 is the account of which Lean terms close what, up to Part I's theorem. It cites T1 as the route of Part II §9.
- **The unconditional graded affine theorem.** Part II §10 is "T1 given §4 and §9". With T1 here and Part II §4 from Parts III/IV/VI/VII, the part that assembles GAR_k without hypothesis consumes T1. Through Part I 8.2, 9.2 and Layer 10 it then gives (R)_k, (R₀)_k and their consequences.
- **DivisorClassesOnSurfacesOverFiniteFields** (design on the board): reached only through Part I's provenance paragraph; no direct edge.
- **The general statements may be reused.** T3 (ample refinements of frames of characters over any ordered ℚ-vector space) and the semilinear addition are general. A toric or tropical roadmap could cite them; none does now.

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0, the update of December 19, 2026 (history.md), which adds family 386.
  - Apache-2.0; the publisher's own repository (author-page); certified. It is recorded in `sources.toml` under the key Part I uses.
  - Machine-written and not refereed. It was read as text through the sources service; nothing was built or run.
  - All 24 files the filing cites were read at that commit, with history.md: G/AffineResolution, G/Presentation, G/Cox/{Frame, Dot, Ray, Subdivision, Ampleness, LatticeIndex, Refinement}, G/ValuationFamily/{Basic, CartierExpansion, ScalarPresentation}, G/Center/{AmplePresentation, CharacterLift, Blowup, FrobeniusGenerators, Resolution}, S/CartierFrame/{Adaptation, Filtration, Expansion}, S/DegreeFiltration, lean/OAI/LinearAlgebra/Semilinear and lean/OAI/RingTheory/Frobenius/{RegularLocalRing, Etale}.
  - The locators of T1–T7 and P3 were checked there.
  - No manuscript of the collection states T1. No book or paper is cited in the filing.
- **Roadmaps of the tree** (no texts needed): Part I's design; Part II's filing; DerivedDeRhamCohomology §0.23; PurityForFlatCohomology §§5.6, 5.10; ConeComplexesAndSubdivisions §§3.1–3.3.
- One standard reference may serve the design's checks on lattice indices: CCS already cites Danilov §8.2 for the index formula.

No source is paywalled or missing, and no references request is filed.

## Risks

- **Part II is not designed yet.** Every statement here is about Part II's objects: marked algebras, centred valuations in 𝕍, valuation families, finite covers, ideal values, and its p-basis addition. T1's type is Part II's proposition.
  - A design written before Part II's design is accepted must cite by title and translate later.
  - Schedule this design after Part II's, or let it hold a coordination note.
  - If Part II's design renames or splits §§2, 3 or 8, the filed locators change.
- **Additions not yet merged.** This part depends on two kinds of section that are not on main:
  - its own addition, PurityForFlatCohomology §5.11;
  - other designs' additions: Part II's p-basis section in DerivedDeRhamCohomology, and Part I's LocalUniformization §2.6 and SchemeAndStackFoundations §4.26.

  Design reviews have looped on "undelivered supplier additions" for Part I (rounds 4–8). Two mitigations:
  - write the PFC addition in full under the supplier contracts;
  - cite planned additions in the layer form (P6).

  The maintainers may prefer to accept the design with planned additions, as they did for Part I.
- **The source.** The only source is an unrefereed, machine-written Lean library that was not built here.
  - Several routes are outlines (filed status T2): §2(a′), (a), §3(c), (d), (f). The design must write them out as mathematics in its own words.
  - The headline is a step of a proof of resolution in positive characteristic in all dimensions. That is not known in the published literature, so this part's routes cannot be checked against a paper.
  - Its statements are ordinary combinatorics and commutative algebra. A failure would show up as a false lemma in layers 3–6, which the Checks are meant to catch.
- **Shared step with Part III** (P4): one C_e-stable subspace lemma could be planned twice if Parts II, III and V do not coordinate.
- **Size and carriers.** Six dense layers. The Lean carriers need:
  - Part II's 𝕍 (an ultrapower of ℝ);
  - Mathlib semilinear maps;
  - subalgebras and submodules of K;
  - `ℤ^J` and `ℤ^T` as function types with finite index types for the axes.

  The frame combinatorics (T3) is independent of 𝕍 and can be stated over any linearly ordered ℚ-vector space. That keeps the hardest layer free of Part II.
