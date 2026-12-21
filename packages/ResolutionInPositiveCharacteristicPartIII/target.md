Verdict: part-ii
Name: ResolutionInPositiveCharacteristicPartIII
Base: ResolutionInPositiveCharacteristic
Owner: none

# Resolution in positive characteristic, Part III: formal motions with costs, orbit valuations and the symbol height, a finite orthogonality test for Cartier frames, and the simultaneous refinement theorem given one named statement

This target was filed as board issue #40707. It is one part of a seven-part family filed from one formal development, the Lean library of the openai/math repository (OAI26lib). The other parts:

- ResolutionInPositiveCharacteristic (Part I) has verdict `design`. Its design was accepted (DESIGN #40803, review round 8); its package is under review (#41400). It owns (R)_k, the language of subspaces of a function field, the named input GAR_k (its 5.2) and the reduction GAR_k ⇒ (R)_k. Merge order 461.
- ResolutionInPositiveCharacteristicPartII (#40703, claimed, triage in progress, no file on the board yet). It derives GAR_k from two named statements: §4, simultaneous refinement, and §9, resolving centres. It defines the objects §4 needs (its Conventions and §§3–4).
- ResolutionInPositiveCharacteristicPartV (#40705) has verdict `part-ii` (triage PR #41586, not merged). It holds the route of Part II §9.
- ResolutionInPositiveCharacteristicPartIV (#40713), PartVI (#40830) and PartVII (#40831) are open and not yet triaged. They hold the route of this part's named statement (filed §12). Part IV restates it as its §14(c); Part VII §18 closes it, and Part VII §19 is the account of which Lean terms close what.

**Why `part-ii`.** The seven targets are one development cut into parts. This part starts where Part II stops. Part II states simultaneous refinement (its §4) as a named statement. This part proves it, given one statement of its own (filed §12) whose route is Parts IV, VI and VII. The base is Part I, the family's first part, as for Part V and for EntireCurvesAndGeneralTypePartII–IV. The direct supplier is Part II: this part uses Part II's objects and states none of them again (G3).

**Not planned elsewhere.** The searches are listed in the report. No roadmap on main, no open roadmap pull request, no board package and neither pinned library states any of the following:

- formal motions (Hasse–Schmidt derivations preserving a model) with costs, contraction or cutoffs;
- words, weighted values or orbit valuations;
- the symbol height, or the growth of the symbol height under a moving motion;
- capped motions, or finite tests for them;
- a finite orthogonality test for Cartier frames;
- ultralimits of valuations with transfer of piecewise-linear comparisons;
- linear splittings of the hyperreals at a scale;
- simultaneous refinement of a family of valuations.

These are the neighbours:

- JetSchemesAndArcSpaces §0.2: Hasse–Schmidt derivations, without valuations or costs. It is a supplier.
- LocalUniformization §5.4 (Abhyankar valuations are quasi-monomial) and DefectOfValuedFields §8.1 (without transcendence defect): the notion of Abhyankar valuation, not its criteria by p-bases or contraction. Suppliers or comparison only.
- PadicDifferentialEquationsAndRigidCohomology §RD.0.48: valuation p-bases in height one. Comparison only.
- Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.coordDerivation` and `Valuation.HasExtension.lift_rank_add_lift_trdeg_le` (the Abhyankar inequality): p-bases of fields, their dual derivations, and the inequality, without orthogonality or log volume. Suppliers.
- Mathlib `Hyperreal`, `ArchimedeanClass.closedBallAddSubgroup`, `ArchimedeanClass.ballAddSubgroup` and `ArchimedeanClass.stdPart`: the value field, its balls O(R) and o(R), and standard parts, without the splittings α_R, β_R. Suppliers.

**No merge.**

- *Part II (#40703).* Part II is this part's supplier. It defines the objects of its §4 and states §4; this part proves it. Its filing (about 90 kB) names "Part III" as the route of §4. It also says that seven statements of its §6 are cases of statements of this part, whose routes are here. That is a supply problem, settled in G4, not an overlap to merge. Part II's triage is in progress; this brief records what Part II's design must do for the two parts to keep one direction.
- *Part V (#40705).* It shares one lemma with this part: a finite-dimensional subspace stable under every Cartier coefficient (filed §11(i) here, Part V §2(a) there). Its triage (decision P4) and G5(b) here settle where it lives. Nothing else is shared.
- *Parts IV, VI, VII.* They consume this part: its value field, scales, capped motions and named statement (Part IV); its named statement (Part VI); its §§1–3, 5–7, 11–14 and 18 (Part VII). They prove its named statement and plan nothing of this part.
- *ValuationsOfOrderedFields (#41518), NonstandardExtensionsAndTransfer (#41519), HyperfiniteLengthCategoriesPartII (#41553).* These are general theories of ordered fields, ultrapowers and scales in ultrapowers. The balls of the natural valuation (ValuationsOfOrderedFields §5) are this part's O(R) and o(R), but none of them has splittings, valuations of function fields, or motions. Neighbours only. If one of them lands earlier in the merge order, the design cites it for the balls instead of Mathlib.
- *Other open targets and designs.* None concerns valuations of function fields, Hasse–Schmidt derivations or p-bases.

## Scope

### What this roadmap owns

In the order the mathematics forces (the filed sections are in brackets; §17 of the filing is a remark and becomes a paragraph of the Conventions):

1. **Values in the hyperreals** [§§1–4].
   - The linear splittings α_R, β_R of ℝ* at a scale R, with their order properties [§2].
   - Piecewise-linear (PL) functions in a set of parameters; the facts on tropical bound pairs and common-maximum formulas that Part II §3(d) does not state: closure under sums, maxima, minima and rational multiples; PL implies common maximum; the entries of a pair of valuation families [§3].
   - Ultralimits of log valuations along an ultrafilter, with transfer of every PL comparison [§4].
   - The realisation of a valuation ring of K containing k as a log valuation into ℝ* with infinitesimal values [§1, statement], unless Part II states it (G5(a)).
2. **Orthogonal p-bases and log volume** [§§5–6].
   - Denominators of p-bases in a finitely generated model [§5(i)].
   - Abhyankar valuations are those with an orthogonal p-basis, which can be taken in the model [§5(ii)].
   - The log-volume change of a change of p-basis, volume bounds, the Cartier loss under a volume bound, and the criterion: volume bound 0 exactly for orthogonal p-bases [§6].
3. **Formal motions: shifts, orbits, the symbol height, chains of valuations** [§§7–10].
   - Shifts of the coordinates of a p-basis as formal motions of a model, and their algebraicity [§7(i)].
   - Contraction of a shift on an orthogonal p-basis [§7(ii)].
   - Volume bounds from contracting shifts [§7(iii)].
   - Cutoffs restricted to a subset of the index set, and their monotonicity [§7(c)].
   - Words, weighted values and orbit valuations: leastness, uniqueness, existence, uniform orbits on a subset, formulas for orbits [§8].
   - The symbol height and its growth under a motion that moves an element [§9].
   - The length of a chain of strict increases of valuations, and equality of two valuations from agreement on independent symbols [§10].
4. **Capped motions and the finite orthogonality test** [§§11–14].
   - Capped motions; capped motions from finite tests; caps for the shifts of an orthogonal p-basis [§11].
   - The named statement [§12], never asserted here.
   - The rank-induction principle and Abhyankar from contraction, given the named statement [§13].
   - The finite orthogonality test, given the named statement [§14].
5. **Simultaneous refinement** [§§15–16, 18].
   - Uniform cutoff and adjusted costs [§15].
   - Frames carried back along uniform orbits [§16].
   - The refinement theorem, given the named statement: Part II §4's proposition [§18].

### Decisions

- **G1. Not a merge.** See "No merge" above. The seven targets were cut on purpose. Each part has its own theorems, and the shared objects have one owner each (G3–G5).
- **G2. Not a duplicate.** No roadmap or library declaration owns any statement listed under "Not planned elsewhere"; the report lists the searches.
- **G3. Supply direction, and what is imported from Part II.**
  - Order: Part I (461), then Part II (not yet placed), then this part, then Parts IV, VI, VII. Part V comes after Part II; its order relative to this part is free (G5(b)).
  - Imported from Part II and never restated here:
    - 𝕍 and log valuations, with "trivial on k" and "≤ on A" (Part II, Conventions);
    - p-bases of K and Cartier coefficients, Cartier frames, orthogonality, adapted pairs (Part II §3(a)–(c));
    - tropical bound pairs, common-maximum formulas and substitution (Part II §3(d)). The filing calls them "joint bounds"; the design uses Part II's name, which is also the Lean's (`TropicalBounds`, S/CommonMax.lean:15);
    - formal motions, shifts, contraction at a cost, algebraic motions, cutoffs (Part II §4(a));
    - extension data and refining families (Part II §4(b));
    - words, weighted values (the preamble of Part II §6) and orbit families (Part II §6(e)), as far as Part II's design defines them;
    - Part II's four supplier additions: to LocalFieldsRamificationPartII §5.3 (graded ring, principal symbols, Gauss valuations, the graded Abhyankar inequality: clauses (a)–(c)), to DerivedDeRhamCohomology §0.23 (p-bases of rings: clauses (a), (b), (d), (f)), to SaturationAndQuantifierElimination §3.2 (countable ordered groups in an ℵ₁-saturated divisible group), to DefectOfValuedFields §2.5 (valuation p-bases: the opening definition and clauses (a), (e)).
  - What this part adds to Part II's definitions is the generality its routes need. Values lie in any ordered abelian group where the filing allows it (G6(b)). "On a subset s" is the same notion for the restricted family (a cutoff on s at (m, c) is a cutoff of (m|s, c|s)), so it needs no new definition.
  - Formally, T1 is a theorem whose type is "the named statement for k implies Part II §4's proposition for k". The Suggested.lean imports Part II's once Part II is on main, as 31 roadmaps on main import another roadmap's Suggested.lean.
- **G4. The cycle through Part II §6, and how to break it.**
  - Part II §6 states, "in full, as its §7 uses them", the cases of seven statements of this part:
    - (a), of §7(i);
    - (c), of §7(ii);
    - (e), of §8(i)–(iii);
    - (f), of §7(iii) with §6(iii);
    - the first sentence of (g), of §10(ii);
    - (h), of §16;
    - (i), of §8(iv).

    It gives their routes as "Part III". If Part II's route to its §7 relies on them as proved statements, Part II depends on this part while this part depends on Part II's definitions: a cycle.
  - Resolution: Part II states the seven as named statements, inputs of its §7 exactly as §4 is (Part II's main theorem is already conditional on §4 and §9, so it loses nothing). This part proves the general statements and derives Part II's seven cases from them (T13), each as a theorem whose type is Part II's proposition.
  - The alternative is to move ownership of the general statements (T7, T8, T9(c), T11) into Part II, and then this part imports them. Either way each statement is planned once.
  - What must not happen is Part II proving the cases while this part proves the general statements, or Part II stating them with "route: Part III" as proved statements.
  - The design records the choice Part II's design makes. Until Part II's design exists, it writes T13 and notes the alternative.
- **G5. Lemmas shared with Part II and Part V.**
  - (a) The filed §1 statement realises a valuation ring of K containing k as a log valuation into 𝕍 with infinitesimal values, for n finite. It is a step of the route of Part II §2(ii), with the same supplier (Part II's addition to SQE §3.2). Its home is Part II, the earlier part, and this part cites it there. If Part II's design keeps it inside a route, this part states it (T5's Needs) and the report notes the shared step.
  - (b) A C_e-stable finite-dimensional subspace containing any finite subset of K, for a p-basis with a denominator. It is a step of filed §11(i) here and level 0 of Part V's Cartier filtration (Part V's triage, P4). Rule: Part II states it if its design does. Otherwise whichever of this part and Part V is earlier in the merge order states it, and the other cites it.
- **G6. Generality.** The filed headline is already general:
  - every perfect field of prime characteristic, any transcendence degree, no dimension bound;
  - any index set X of valuations, any finite set of motions;
  - "given §12" is an honest hypothesis, not a restriction (G7).

  Four generalisations are kept. T1 and T2 also stay final targets exactly as filed.
  - (a) *The value field.* The Lean's value field is an opaque copy of the germ ring of real sequences along `hyperfilter ℕ`, with the same order: OAI26lib, RingTheory/ValueField/Ultrapower.lean:28–54. That is Mathlib's `Hyperreal` (ℝ*) up to a unique ordered-field isomorphism, so the design takes 𝕍 = ℝ*. Part II's design should do the same; if it fixes another carrier, this part follows it.
  - (b) *Value groups.* Filed §§5(ii), 6, 7(ii)–(iii), 8(i)–(iii), 9 and 10 hold for log valuations into any linearly ordered abelian group. The Lean states §5(ii) so (LV/OrthogonalPBasis.lean:40, 62), and the filing writes §§6–10 with a general Γ. Only §§1–4, 8(iv), 11–15(ii) and 18 need ℝ*, because PL formulas, ultralimits and scales live there. The design states each at its generality.
  - (c) *Finite type.* For A finitely generated with fraction field K, K is essentially of finite type over k. T1 keeps Part II's wording, with a Check that this hypothesis follows. The filing says the Lean lists it too.
  - (d) *The characteristic.* Filed §17 says where p and perfectness enter. §§1–4, 8–10, 13(i)–(ii) and 15 are free of the characteristic and are stated without p. Nothing narrower than "perfect, of prime characteristic" is assumed anywhere.
- **G7. The named statement.**
  - The filed §12 is a proposition owned here, like Part I's GAR_k: defined, never asserted. Every theorem that uses it says "given §12".
  - Part IV's filing restates it "word for word" as its §14(c). Part IV's design should import this part's proposition, not define a second copy; Part VII proves it. The report notes this for Part IV's triage.
  - The filed Status says it is proved in the collection's Lean development. That is a fact about the source, not a status here.
- **G8. Citations of the family's unmerged parts.**
  - Part I by its design: filed "Part I §6" → Part I 5.2 (GAR_k); filed "Part I (its preamble)" → Part I's Conventions (status words T1, T2 and "given").
  - Part II by its design numbers once it exists, by title until then (as Part V's triage, P6).
  - Part II's four additions are planned, not on main. On *Needs:* lines they are cited in the layer form, "<Supplier> Layer N (its section on …)", with the § id in prose.
- **G9. Organisation.** The layers are those of the Scope, named by their mathematics; their order is forced by the dependencies:
  - Layer 2 needs Layer 1 only for the value field;
  - Layer 3 needs Layer 2;
  - Layer 4 needs Layers 1–3;
  - in Layer 5, §§15 and 16 need Layer 3 only, and the theorem needs everything.

  The filing's parenthesis "(in the source's form)" marks statements no roadmap has; it is not a plan. Filed §17 becomes a remark in the Conventions.

| Filed | Here |
|---|---|
| §1 (definitions) | Part II, Conventions, and its addition to LFR-II §5.3 (G3) |
| §1 (statement) | layer 1, or Part II (G5(a)) |
| §§2–4 | layer 1; T5 (§4) |
| §5(a), (b) definitions | Part II §3(a)–(c) (G3) |
| §5(i), (ii) | layer 2; T6 |
| §6 | layer 2; T7(d) |
| §7(a)–(c) definitions | Part II §4(a) (G3); the "on s" form is the restriction |
| §7(i)–(iii) | layer 3; T7(a)–(c) |
| §8 | layer 3; T8 |
| §§9, 10 | layer 3; T9 |
| §11 | layer 4; T10 |
| §12 | layer 4; T4 (named statement) |
| §13 | layer 4; T3 |
| §14 | layer 4; T2 |
| §15 | layer 5; T12 |
| §16 | layer 5; T11 |
| §17 | Conventions (remark) |
| §18 definitions | Part II §4(b) (G3) |
| §18 statement | layer 5; T1 |
| Part II §6 (seven cases) | T13 (G4) |

### Not in this roadmap

- The route of the named statement (Parts IV, VI, VII), and any unconditional form of T1, T2 or T3(c). An unconditional T1 is obtained when Part VII's theorem is applied; that is Part VII's and the assembling part's.
- The objects and additions of Part II (G3), and the rest of Part II (weights, marked algebras, valuation families, ideal values, the graded affine theorem).
- The expansion lemmas S/CartierFrame/{Adaptation, Expansion}, and the Cartier filtration beyond the stable subspace of G5(b). Both are Part V's.
- The finite-test corollaries LV/AbhyankarExtension.lean:385, 430, which nothing in the import closure of the Lean's affine resolution theorem uses.
- The general theory of p-bases of rings and of valuation p-bases (Part II's additions to DerivedDeRhamCohomology and DefectOfValuedFields).
- Compactness of valuation spectra (Completed/AdicSpaces §1.2); T5 is written directly and cites it as a comparison.

## Final targets

Conventions:
- k is a field, and K a field over k; A ⊆ K is a finitely generated k-subalgebra with fraction field K; n = trdeg(K/k). Where the Lean says so, k, K, ι and X lie in one universe.
- "k perfect of prime characteristic" means k is perfect and ringChar k is a prime p; then K has characteristic p.
- 𝕍 = ℝ* (G6(a)). Log valuations, Cartier frames, tropical bound pairs, formal motions and extension data are Part II's (G3).
- Locators are files of OAI26lib at commit 25d68c0. S = lean/OAI/AlgebraicGeometry/Resolution/Simultaneous; LV = lean/OAI/RingTheory/LogValuation; FR = lean/OAI/RingTheory/Frobenius.
- "Checked" means the declaration was read at that line through the sources service. File line = extraction line − 4 for this library.

**T1. Simultaneous refinement, given the named statement** (the headline; filed §18 = Part II §4).
- Hypotheses:
  - k is perfect of prime characteristic, and the named statement T4 holds for k;
  - K is a field over k (essentially of finite type over k, which follows from the next hypothesis; G6(c));
  - A ⊆ K is finitely generated over k with fraction field K;
  - ι is finite and X is any set;
  - extension data on A over X are given (Part II §4(b)): log valuations m(x) into 𝕍 trivial on k, a finite set L ⊆ A of marks, formal motions σ_i of A (i ∈ ι) and costs c(x, i) ∈ 𝕍, such that each σ_i contracts each m(x) at c(x, i), is algebraic, and has a cutoff for (m, c(·, i), L).
- Conclusion: there are log valuations g(x) refining the data (Part II §4(b)) and a finite set Z of Cartier frames of A containing, for every x, a frame adapted to (m(x), g(x)). That is, the frame is orthogonal for g(x), and m(x) and g(x) agree on its denominator.
- Route (filed §18):
  - one round: T2 for the current marks gives finite S and Z. The motions of S become new letters at the costs of T12(b), and the orbit valuations of T8 are taken;
  - either a frame of Z is adapted, or T9(a) raises the symbol height of the marks;
  - T11 carries frames back along the orbits;
  - n + 1 rounds suffice, since the height is at most n.
- Checks: X empty gives Z = ∅. For n = 0, g = m and Z = {(∅, 1)}.
- Locator, as filed: S/Extension.lean:282–290 (`exists_refinement`); ExtensionData and Refines at 49–85. Not read here (G10 in Risks). Part II's filing gives 47–80 and 278–290 for the same declarations; the design reconciles them.
- Status: T1 from T8(b), T10(a), T12(a), T11, given T4.

**T2. The finite orthogonality test, given the named statement** (filed §14).
- Hypotheses: k perfect of prime characteristic with T4; A as above; M ⊆ K finite.
- Conclusion: there are a finite set S of capped motions for M (T10) and a finite set Z of Cartier frames of A such that every log valuation v : K → 𝕍 trivial on k that every member of S contracts at its cost has a frame in Z orthogonal for v.
- Route: an ultralimit (T5) of counterexamples indexed by the pairs of finite sets, ordered by inclusion. The limit is contracted by every capped motion, so it is Abhyankar (T3(c)). It has an orthogonal frame (T6) with caps (T10(b)), and these transfer back to almost all members (T7(c), T7(d)).
- Check: for n = 0, S = ∅ and Z = {(∅, 1)}.
- Locator, checked: S/CappedMotion/Orthogonality.lean:97 (`exists_finite_orthogonality_test`); the ultralimit step at :58–92 (`exists_eventually_orthogonal_frame`).

**T3. Abhyankar from contraction** (filed §13).
- (a) *Last scale.* Let v : K → 𝕍 have finite rational rank and be nontrivial on K. Then some R > 0 has β_R injective on the value group of v, and α_R∘β_R∘v has smaller rational rank. Checked: LV/FiniteRankInduction.lean:26 (`exists_last_scale`).
- (b) *Rank induction.* Let n be finite and P a property of log valuations K → 𝕍 that passes from v to φ∘v for every order-preserving additive φ : 𝕍 → 𝕍. Suppose v is Abhyankar whenever: v is trivial on k with P(v), R > 0, β_R fixes every value of v, and α_R∘v is Abhyankar. Then every v trivial on k with P(v) is Abhyankar. Checked: LV/FiniteRankInduction.lean:80 (`isAbhyankar_last_induction`).
- (c) Given T4 for k, under T2's hypotheses, every log valuation v : K → 𝕍 trivial on k that every capped motion for M contracts at its cost is Abhyankar. Checked: S/CappedMotion/Orthogonality.lean:38–56.
- Status: (a), (b) T1; (c) T1 given T4. LocalUniformization §0.2 is the comparison for (a).

**T4. The named statement** (filed §12; owned here as a proposition, never asserted).
- For a perfect field k of prime characteristic, the statement N_k says the following. Let K be a field over k, A ⊆ K finitely generated with fraction field K, M ⊆ K finite, and v : K → 𝕍 a log valuation trivial on k that every capped motion for M contracts at its cost. Let R > 0 in 𝕍 be such that β_R fixes every value of v (no value has a part in o(R)), and suppose α_R∘v is Abhyankar. Then v is Abhyankar.
- Check, as filed: if all values are real multiples of R, then α_R∘v is trivial, hence Abhyankar. So N_k contains the case "rank one at the scale R".
- Locator, checked: S/CappedMotion/Abhyankar.lean:83–119 (`isAbhyankar_of_coarsening`); hypotheses at :34–38.
- Status: named statement; its route is Parts IV, VI and VII (Part VII §18).

**T5. Ultralimits of log valuations** (filed §4; unconditional).
- Hypotheses: k any field, K essentially of finite type over k, I any set, (v_i) log valuations K → 𝕍 trivial on k, U an ultrafilter on I.
- Conclusion: some log valuation w trivial on k satisfies a(w) ≤ b(w) exactly when a(v_i) ≤ b(v_i) for U-almost all i, for all a, b PL in the value functions of K.
- Route: the valuation ring of U-almost-everywhere membership, realised by G5(a); every PL function is represented by one element and a positive integer.
- Locator, checked: S/FieldValues.lean:159 (`exists_ultralimit`).
- Status: T1.

**T6. Abhyankar valuations and orthogonal p-bases** (filed §5; value group any linearly ordered abelian group, G6(b)).
- Hypotheses: k perfect of prime characteristic; A finitely generated with fraction field K.
- Conclusions:
  - (a) every p-basis of K has a nonzero denominator in A;
  - (b) a log valuation v trivial on k is Abhyankar exactly when some finite p-basis of K has orthogonal p-monomials for v. Then one of length n lies in A, and with (a) it is a Cartier frame orthogonal for v.
- Route: (a) from algebra generators of A, which p-span A over A^p; (b) from Part II's addition to DefectOfValuedFields §2.5, clause (e).
- Check: K = k(s, t), and v the order at t after s ↦ φ(t), for a power series φ = t + … transcendental over k(t). Then v(s) = v(t) and v(s − t) < v(s), so (s, t) is not orthogonal. v has rational rank 1 and residue field k, so it is not Abhyankar, and (b) says no p-basis is orthogonal.
- Locators, checked: LV/OrthogonalPBasis.lean:40 (`OrthogonalPMonomials.isAbhyankar`), :62 (`IsAbhyankar.exists_orthogonal_pBasis`); S/CartierFrame/Denominators.lean:116–152 as filed.
- Status: (a) T1; (b) T1 with Part II's addition.

**T7. Shifts and log volume** (filed §§6, 7(i)–(iii)). Let K have prime characteristic p and x a p-basis of K of length N.
- (a) Let k be perfect. If x lies in A and d ∈ A is a denominator for (A, x), each x_i has a shift by d^(2p) that is a formal motion of A. If A is finitely generated with fraction field K, then for any x each x_i has a shift by some d ≠ 0 that is a formal motion of A. A formal motion of A that kills every x_i in large orders is algebraic. Filed status T2 (the rescaling S/FormalMotion/Rescaling.lean:104, taken by statement).
- (b) If x is orthogonal for m and σ shifts x_i by d with m(d) + c ≤ m(x_i), then σ contracts m at c.
- (c) Volume bounds from contracting shifts: if the shifts σ_i of x_i by d_i contract m at c_i and m(x_i) ≤ m(d_i) + c_i + b, then x has volume bound N·b.
- (d) The log-volume calculus:
  - a volume bound b bounds the Cartier loss by N(p − 1)·b;
  - x has volume bound 0 exactly when x is orthogonal (the criterion is the collection's).
- Check (computed here): on k(t) with the t-adic log valuation, the shift f(t) ↦ f(t + T) contracts at cost −1, and the shift f(t) ↦ f(t + tT) contracts at cost 0. Both follow from (b), since (t) is orthogonal.
- Locators:
  - S/FormalMotion/Rescaling.lean:167–247, 269–275;
  - S/CartierFrame/Contraction.lean:142–170, 176–180;
  - S/CartierFrame/Jacobian.lean:235–356 (as filed; not read here, G10).
- Status: (a) T2; (b)–(d) T1, with Part II's addition to DerivedDeRhamCohomology §0.23, clauses (b) and (d).

**T8. Orbit valuations** (filed §8). Fix formal motions σ_i of A, a log valuation m and costs c_i.
- (a) An orbit valuation μ, where it exists:
  - is ≥ m on A;
  - is contracted by every σ_i at c_i;
  - is the least such log valuation on A;
  - is unique.
- (b) It exists when every maximum of weighted values is attained. Filed status T2 (S/FormalMotion/Orbit.lean:173–323, taken by statement).
- (c) For ι finite, a uniform degree bound makes the orbit valuations of a family a uniform orbit on s.
- (d) For ι finite and values in 𝕍, the orbit values of a uniform orbit have tropical bound pairs against any family contracted at common-maximum costs.
- Locators:
  - checked: S/FormalMotion/Orbit.lean:37–58;
  - as filed: S/FormalMotion/Orbit.lean:326–405; S/FormalMotion/OrbitFamily.lean:39–44, 109–131, 176–218; S/FormalMotion/Word.lean.
- Status: (b) T2; (a), (c), (d) T1 from (b).

**T9. The symbol height and chains of valuations** (filed §§9, 10; any value group).
- (a) For v trivial on k and M ⊆ K, h_v(M) is the transcendence degree over k of the subalgebra of gr_v K generated by the principal symbols of M.
  - It is monotone in M and at most n.
  - Suppose a motion contracting v at c contracts M strictly at some C > c, and moves some nonzero f ∈ N ⊇ M at cost c in some order j > 0. Then h_v(M) + 1 ≤ h_v(N).
  - Checked: S/SymbolHeight.lean:175, 179, 189.
- (b) Chain bound. Let ν_0 ≤ … ≤ ν_r be log valuations of an F-algebra S with witnesses of r persistent strict increases, and ψ : S → R an F-algebra map whose kernel has value −∞ at ν_r. Then r ≤ trdeg_F R. Checked: LV/Chain.lean:87.
- (c) Agreement on symbols. Let v ≤ u on S, with S having total ring of fractions B. If u agrees with v on r elements whose v-symbols are algebraically independent, and trdeg_k gr_u B ≤ r, then v = u. Checked: LV/AbhyankarExtension.lean:409.
- Status: T1, with Part II's addition to LocalFieldsRamificationPartII §5.3, clause (a).

**T10. Capped motions** (filed §11). Let k be perfect of prime characteristic, A finitely generated with fraction field K, M ⊆ K finite, v : K → 𝕍 trivial on k, and y a finite p-basis of K. A capped motion for M is an algebraic formal motion of A with a PL cost function, a cutoff at every valuation trivial on k, and the bound at its cost on M.
- (a) Finite tests: given a bound B on the Cartier loss of y at v, there are a finite H ⊆ K and J : ℕ → ℕ with this property. A motion that moves something, kills the y_i in orders above D, and passes the tests on H up to order J(D) at a cost c (with loss B in orders above D) is a capped motion whose cost at v is at least c. Filed status T2 (the seed, the recurrence and the cutoff, S/CappedMotion/FiniteTests.lean:1–339, taken by statement).
- (b) If y is orthogonal for v, each y_i has a capped motion for M that shifts y_i by some d ≠ 0 with v(y_i) − v(d) ≤ cost(v).
- Locators, checked: S/CappedMotion/FiniteTests.lean:348 (`exists_of_finite_tests`); S/CappedMotion/Abhyankar.lean:41–59 (`exists_shift_of_orthogonal`).
- Status: (a) T2; (b) T1 from (a), T7(a), (b).

**T11. Frames carried back along uniform orbits** (filed §16). Let ι be finite, (σ, m, c, μ) a uniform orbit on s, and g(x) log valuations with μ(x) ≤ g(x) on A, contracted by every σ_i at c(x, i). If finitely many Cartier frames contain, for each x ∈ s, one adapted to (μ(x), g(x)), then finitely many contain, for each x ∈ s, one adapted to (m(x), g(x)).
- Locator, checked: S/CartierFrame/OrbitTransfer.lean:387 (`exists_finite_adaptedPairs_of_orbitOn`).
- Status: T2 (the conjugated derivations and the expansion of the determinant, OrbitTransfer.lean:38–148, 214–243, taken by statement).

**T12. Uniform cutoff and adjusted costs** (filed §15).
- (a) Any value group. If each σ_i has a cutoff on s for L, then for some finite M ⊇ L and some D the valuations that respect (M, D) carry a uniform orbit agreeing with m on M. Checked: S/OrbitCutoff/Stabilization.lean:390 (`uniform_cutoff`).
- (b) Values in 𝕍. New letters may be given lowered costs d ≤ c, with these properties:
  - the orbit is uniform on all of X and agrees with m on L;
  - progress: either nothing is lowered, or some new letter moves a nonzero element of a finite set N at its lowered cost;
  - the lowered costs keep common-maximum formulas.

  Checked: S/Costs.lean:233 (`exists_adjustedCosts`).
- Status: (a) T2 (windows, shortening and realisation, taken by statement); (b) T1 from (a).

**T13. The cases Part II §6 states** (G4). The cases that Part II's §7 uses are each derived in Part II's wording:
- Part II §6(a) from T7(a);
- §6(c) from T7(b);
- §6(e) from T8(a)–(c);
- §6(f) from T7(c), (d);
- the first sentence of §6(g) from T9(c);
- §6(h) from T11;
- §6(i) from T8(d).

If Part II makes them named statements, each derivation is a theorem whose type is Part II's proposition. Status: as for the general statement it comes from.

Checks the design should carry, besides those above:
- (computed here) on ℝ* with R = ε infinitesimal, β_ε(3ε + ε²) = 3ε and β_ε(ε²) = 0, whatever complement α_ε uses;
- n = 0 throughout: K is perfect, the empty family is an orthogonal p-basis, and (∅, 1) is a Cartier frame;
- for M = ∅ the symbol height is 0, and for the trivial valuation gr_v K = K, so the trivial valuation is Abhyankar;
- to be worked out by the design: one orbit valuation computed by hand, for example the Euler shift on k(t) at a negative cost, with the word attaining it.

## Suppliers

Merge-order positions are those of board/merge-order/ORDER.txt.

- **ResolutionInPositiveCharacteristicPartII** (#40703, claimed; not yet placed; must precede this part). Used:
  - its Conventions (𝕍, log valuations) and §§3(a)–(d), 4(a)–(b);
  - its words and orbit families (§6), as far as its design defines them;
  - its named proposition §4, which is T1's type;
  - its four supplier additions (G3);
  - its §6's seven cases, if they become named statements (G4);
  - the realisation lemma, if its design states it (G5(a)).
- **ResolutionInPositiveCharacteristic** (Part I; design accepted, package in review; 461). Used: its Conventions (status words; "given" for named statements). Filed "Part I §6" is Part I 5.2 (GAR_k), cited in prose only.
- **LocalFieldsRamificationPartII** (on main). Used:
  - §§5.1–5.2: convex subgroups, coarsenings and height, as the comparison for scales;
  - §5.3: the Abhyankar inequality, with Part II's addition, clauses (a)–(c).

  Open PRs #1813 and #7662 change this roadmap but keep §§5.1–5.3.
- **DerivedDeRhamCohomology** (on main) §0.23: p-bases of fields; the ring version is Part II's addition, clauses (a), (b), (d), (f).
- **DefectOfValuedFields** (on main): §0.3 (valuation bases); §2.5, with Part II's addition (valuation p-bases: the opening definition and clause (e)); §8.1 (without transcendence defect, the meaning of "Abhyankar").
- **SaturationAndQuantifierElimination** (on main): §0.4 (ℵ₁-saturation of ultrapowers) and §3.2 with Part II's addition, through G5(a).
- **JetSchemesAndArcSpaces** (on main) §0.2: Hasse–Schmidt derivations of infinite order, whose components are a formal motion's.
- **LocalUniformization** (on main): §0.2 (height and rational rank) for T3(a); §5.4 for comparison.
- **PadicDifferentialEquationsAndRigidCohomology** (on main) §RD.0.48: comparison only. Open PR #4629 keeps it.
- **Completed/AdicSpaces** §1.2: comparison only, for T5.
- **Tau Ceti:**
  - `TauCeti.IsPBasis` and the p-monomials;
  - `TauCeti.IsPBasis.coordDerivation` (the derivations ∂_i dual to a p-basis) and `TauCeti.IsPBasis.kaehlerBasis`;
  - `TauCeti.sum_pow_mul_pMonomial_bijective`;
  - `Valuation.HasExtension.lift_rank_add_lift_trdeg_le` (the Abhyankar inequality).
- **Mathlib:**
  - the value field: `Hyperreal`, `Filter.hyperfilter`, `Ultrafilter`;
  - scales: `ArchimedeanClass.closedBallAddSubgroup`, `ArchimedeanClass.ballAddSubgroup` and `ArchimedeanClass.stdPart`;
  - `Valuation` and `ValuationSubring`;
  - `PowerSeries`, `Derivation`, `Matrix.det`;
  - `Algebra.trdeg`, `IsTranscendenceBasis`, `AlgebraicIndependent`;
  - `Algebra.FiniteType`, `Algebra.EssFiniteType`, `IsFractionRing`, `PerfectField`.

## Consumers

- **ResolutionInPositiveCharacteristicPartIV** (#40713). It uses this part's value field and log valuations, the scales α_R, β_R, Cartier frames and denominators, and capped motions (filed §§1, 2, 5, 11). It restates the named statement as its §14(c); it should import T4 instead (G7).
- **ResolutionInPositiveCharacteristicPartVI** (#40830). It holds part of the route of T4.
- **ResolutionInPositiveCharacteristicPartVII** (#40831). It uses filed §§1–3, 5–7 and 11–14, among them T7(a)–(c), T7(d) and T10(a), (b). Its §18 proves T4, and its §19 cites T1 and T2 in the account of the closing terms.
- **ResolutionInPositiveCharacteristicPartII**, indirectly. Its §4 is proved by T1 given T4, and its §6 cases by T13. The part that assembles GAR_k without hypothesis combines these with Part V's T1 and Part VII. Through Part I 8.2, 9.2 and Layer 10 it then gives (R)_k, (R₀)_k and the consequences.
- **DivisorClassesOnSurfacesOverFiniteFields** (design on the board): reached only through Part I's provenance paragraph; no direct edge.
- **General statements that may be reused:**
  - T5 (ultralimits of valuations of a function field, with PL transfer);
  - T6 (Abhyankar ⇔ an orthogonal p-basis exists, over a perfect field);
  - T7(d) (orthogonality as log volume 0);
  - T9(b), (c) (chain bound, agreement on symbols).

  LocalUniformization or DefectOfValuedFields could cite them in later revisions; none does now.

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0. This is the update of December 19, 2026, which adds family 386.
  - Licence: Apache-2.0, the publisher's own repository (author-page), certified. It is recorded in `sources.toml` under the key Parts I and V use.
  - It is machine-written and not refereed, and was read as text through the sources service; nothing was built or run.
  - Read at that commit: S/CappedMotion/{Abhyankar, Orthogonality, FiniteTests}, S/{FieldValues, SymbolHeight, CommonMax, Costs}, S/OrbitCutoff/Stabilization, S/CartierFrame/OrbitTransfer, S/FormalMotion/Orbit, LV/{FiniteRankInduction, Chain, AbhyankarExtension, OrthogonalPBasis} and lean/OAI/RingTheory/ValueField/Ultrapower.lean. Every declaration line the filing gives in these files was found at that line.
  - The service refused S/Extension.lean (T1) and S/CartierFrame/Jacobian.lean (T7(d)) as unrecognised files. Their locators stand as filed and are unverified (G10 in Risks).
  - No manuscript of the collection states this material; the filing says it is described only in docstrings.
- **Roadmaps of the tree** (no texts needed): Part I's design; Part II's filing; and the supplier sections listed above, all read on main for this triage.
- No book or paper is cited in the filing. Background facts are cited at their homes in the tree (DefectOfValuedFields, LocalFieldsRamificationPartII, LocalUniformization), which carry their own sources; no new text is needed.

No source is paywalled or missing, and no references request is filed.

## Risks

- **Part II is not designed yet.** Every statement here uses Part II's objects, and T1's type is Part II's proposition.
  - A design written before Part II's design is accepted must cite by title and translate later (G8).
  - Schedule this design after Part II's, or carry a coordination note.
  - If Part II's design renames or splits §§3, 4 or 6, the filed locators move.
- **The cycle through Part II §6 (G4).** It is resolved only if Part II's design either makes the seven cases named statements or takes ownership of the general statements. A Part II design that proves the cases, or calls them proved with "route: Part III", makes a cycle that review will reject in one of the two parts. Part II's triager should see the report of this job.
- **Planned additions not on main.** All four additions this part needs are Part II's, to LFR-II, DDR, SQE and DVF. Part I's design reviews looped on "undelivered supplier additions" (rounds 4–8). Cite them in the layer form (G8), and let the maintainers accept planned additions as they did for Part I.
- **The source.**
  - The only source is an unrefereed, machine-written Lean library that was not built here.
  - The headline is a step of a claimed proof of resolution of singularities in positive characteristic in all dimensions, which is not known in the published literature. So no route here can be checked against a paper.
  - Five statements are filed as T2 and taken by statement from the Lean, with outlines only: T7(a), T8(b), T10(a), T11 and T12(a). The design must write their outlines as mathematics in its own words, and its Checks must test them where they can.
  - The deepest input, T4, is never asserted here; every theorem using it is an implication.
- **G10. Two unread files.** The sources service refused S/Extension.lean and S/CartierFrame/Jacobian.lean ("unrecognised file").
  - T1's locator is therefore unverified, and it disagrees by a few lines with Part II's filing for the same declarations.
  - If the design needs these two files and the service still refuses them, it files a references request for them. They are not needed for this triage.
- **Size and carriers.** Five dense layers, with many definitions: PL functions, capped motions with PL costs, and uniform orbits on a subset.
  - Suggested.lean should hold the headline theorems only: T1, T2, T3, T5, T6 and T9. It imports Part II's Suggested.lean for 𝕍, frames, tropical bounds, motions and extension data once Part II is on main.
  - Until then the carriers must match Part II's exactly. A log valuation is most simply a Mathlib `Valuation K (WithZero (Multiplicative Γ))`, which already has the log convention (max, not min).
- **Shared steps** (G5). One realisation lemma is shared with Part II and one C_e-stable subspace lemma with Part V; each could be planned twice if the three designs do not coordinate.
- **Universes.** The Lean puts k, K, ι and X in one universe for §§11–15 and 18 (FormalMotion and ExtensionData). The statements must keep this or justify lifting it.
