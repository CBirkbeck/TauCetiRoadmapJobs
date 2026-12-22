Verdict: design
Name: VerticalFluxReduction
Base: none
Owner: none

# Vertical flux reduction, Part I: moderate integers and integer matrices acting on powers, tools for cuts and sectors, plates and their strictification

This target was filed as board issue #42191. The filed text (`packages/VerticalFluxReduction/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C8 and the general statements G1–G3 below. The report
(`reports/TARGET-VerticalFluxReduction.md`) records the searches and the checks.

The most important items:
- **Verdict.** This is Part I of a new three-part family. No roadmap on main, in an open pull
  request, on the board or in the pinned libraries owns plates, strictifications or the other
  objects of this part. Parts II and III (#42192, #42193) are later parts, by the board's
  convention `part-ii` on this one.
- **C1.** Five filed targets cite this part by its filed numbers: VerticalFluxReductionPartII and
  PartIII, and RestrictionToSynchronizedIntervals Parts III, VII and VIII. Keep every section
  number and clause letter. The clause letter (f) of the addition to
  DimensionModulesAndDefinableSubspaces §4.6 is also fixed, because RestrictionToSynchronizedIntervalsPartIII
  files a clause (g) after it.
- **G1.** The filed addition "Length functions" goes to DimensionModulesAndDefinableSubspaces §4.6
  as clause (f). It is a comparison for this part, on no route.
- **G2.** The deduction of §7(d) holds for any meet-preserving, length-preserving map from a lattice
  with an isotone valuation to a lattice with a positive valuation. This lattice form is a final
  target here, and it can be stated at the pins.
- **R1.** Every object of this part rests on board designs not yet written:
  HyperfiniteLengthCategories I–III and VI, GlobalAndLocalRegistersPartII and
  ExtractionOfGaussianFlags. At the pins, `Suggested.lean` can state G2 and the standard forms of
  §§4–5. The headline (§7(c)) becomes statable when those parts exist.

## Scope

**The family.** VerticalFluxReduction is a new family of three parts. This target is Part I.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | VerticalFluxReduction | #42191 (this) | integer actions on powers; tools; plates, strictifications and the strictification theorem (stated in §7(c), proved in §13) |
| II | VerticalFluxReductionPartII | #42192 | requests, the flux theorem (its §3(b)), the prediction of heights (its §8), quotes, the symmetric optimum, bands |
| III | VerticalFluxReductionPartIII | #42193 | tight strata, the compiled action, delivery and mixing; the vertical flux reduction (its §18) |

The family's headline is the vertical flux reduction, proved in Part III §18. It derives the flux
theorem (Part II §3(b)) from two inputs:
- the strictification theorem for plates, stated here in §7(c) and proved here in §13 by a closed
  term;
- the extraction theorem for Gaussian flags (ExtractionOfGaussianFlags §8, proved in
  ExtractionOfGaussianFlagsPartVI §17).

Library: proposition Plate.Theorem in `EllipticRank/HX/Plate.lean`; closed term build in
`EllipticRank/PlateBuild/Done.lean`; the reduction is the theorem reduction in
`EllipticRank/Flux/Main.lean`, which takes Plate.Theorem and Solver as its two hypotheses.

**Why `design`.** No roadmap on main, in an open pull request, on the board or in the pinned
libraries owns these objects (report, "Searches"). This part is not a continuation of a supplier:
- it applies GlobalAndLocalRegistersPartII's motors to a new market;
- it builds on the length categories of HyperfiniteLengthCategoriesPartIII.

It is Part I of a new family, so it has no base.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board.
- *VerticalFluxReductionPartII, PartIII* (#42192, #42193) are the later parts. They cite this part
  (C1) and list this part's library files as Part I's. Consumers.
- *GlobalAndLocalRegistersPartII* (design #42960) owns markets, motors, layouts, cards, tickets,
  tolls and the model M(H) of a motor (its §§4, 10, 12–14). Its brief says "the strictification
  motor is VerticalFluxReduction Part I's" and lists this part as a consumer. §§8–13 here build one
  market (the prices of guards of a plate) and apply GlobalAndLocalRegistersPartII §14 to it. That
  is an application, not a second owner.
- *HyperfiniteLengthCategoriesPartIII* (design #42875) owns length categories, cuts, products, Σ,
  weights and telescoping. Its brief says that `ER/HX` Travel, Splice and Tail are restated in this
  part and that its design does not take them in. It compares its §4 with M2 Lemma 7.16
  "Strictification" and states no strictification.
- *HyperfiniteLengthCategoriesPartVI* (design #42895) §14(a) states up and down for the presentation
  of one sector. §5(c) here states them for every presentation (i, q). At the presentation (inc,
  proj) of a sector, §5(c) is HyperfiniteLengthCategoriesPartVI §14(a), which the design cites and
  does not restate (C3).
- *ExtractionOfGaussianFlags* (design #43145) §1 owns powers X^I and matrices of maps. §1(d) here
  defines act(A) as the matrix of maps (i, j) ↦ scalar(X, A(i, j)). Its §1 has no moderate
  integers, no scalar(X, a) and no integer matrices. Supplier.
- *ExtractionOfGaussianFlagsPartIV* (target #42166, triage on board PR #43194) files, as its A2,
  the quotient of a lattice by an isotone valuation with values in an ordered abelian group, as a
  new §3.4 of ContinuousRankLatticesAndFiltrationsPartIII. §7(d)'s Classification cites it at
  N = 0, as a comparison.
- *RestrictionToSynchronizedIntervals III, VII, VIII* (#42329, #42333, #42334) cite §§1, 1(b), 3,
  10 and 13. Consumers.
- *RestrictionSpacesOfStations* (design #42910) and its Part II have *station plates*, a different
  object. The filing says so in its Notation (C6).
- *Library files.* Of the 30 files of `EllipticRank/HX` at the commit, this part restates 21. The
  others are restated elsewhere:
  - Tel, HSum, Peel, Advance and Journey in HyperfiniteLengthCategoriesPartIII;
  - Matrix and Biprod in ExtractionOfGaussianFlags §1;
  - Lucid and ZoneImage in RestrictionSpacesOfStations §13.

  No other target restates a file of `EllipticRank/PlateBuild`.
- *Libraries.* Neither pinned library has length categories, plates, strictifications, markets or
  motors. Mathlib has the finite-dimensional shadows used by the standard forms (Suppliers).

**What this part owns.** The thirteen filed sections in five layers, with the filed numbers (C1).
The filed titles use library words (market, motor, ticket, flag, pass). The design names layers
and sections by their mathematics (C7). Recommended titles:

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. Moderate integers and integer matrices acting on powers | 1 | Moderate hyperintegers, their action on objects by hyperfinite sums of identities, integer matrices | T1 |
| | 2 | The signature of integer matrices on small internal index types, and its realisation on powers | T1 |
| 2. Tools for maps, cuts and sectors | 3 | Descent of maps along arrows of a signature (spellings) | T1 |
| | 4 | Rank distance of cuts, the splice formula, powers of cuts, tails along an order | T1 |
| | 5 | Operations on sectors; envelopes; subquotient presentations and the correspondence of cuts; stacked sectors | T1 |
| | 6 | Weights, residue representatives, restricted graphs | T1 |
| 3. Plates and strictifications | 7 | Plates, strictifications and the strictification theorem; the lattice form of the deduction (G2) | (a), (b) definitions; (c) T1 by §13; (d) T1 |
| 4. Prices of guards of membership tests on a plate | 8 | The alphabet, sensors, budget and layout of a plate | T1 |
| | 9 | Lines, linear forms and scans, membership tests, solution cuts | T1 |
| | 10 | Heights, prices and scopes: loss of length of solution cuts | T1 |
| | 11 | Regions, separation, renaming and substitution | T1 |
| | 12 | The prices of a plate form a motor | T1 |
| 5. The strictification as the model of the motor | 13 | Tickets, their solution cuts and zones; the strictification of a plate | T1 |

**Boundaries.**
- *Not here:* the flux theorem, the prediction of heights and requests (Part II); the reduction
  (Part III §18); the extraction theorem (ExtractionOfGaussianFlags §8). They appear in the Scope
  paragraph only, never on a Needs line.
- *Imported by name and section (Suppliers):* every object of HyperfiniteLengthCategories I–III and
  VI; powers, matrices of maps and the quotient map of a sector (ExtractionOfGaussianFlags §§1, 4(a));
  the syntax, budgets, markets, layouts, motors, cards and the model of a motor
  (GlobalAndLocalRegistersPartII §§1–6, 10, 12–14); the rank pseudometric and the sorting
  inequality (ContinuousRankLatticesAndFiltrationsPartIII §2.2, read in R_G).
- *Compared only, never on a Needs line:* DimensionModulesAndDefinableSubspaces §§1.1, 2.1–2.4,
  4.2(a), 4.5, 4.6(d), and its Part II §§10.1–10.2, 13.2–13.4 (the Dictionary of §7 and the remark
  of §10); ContinuousRankLatticesAndFiltrationsPartIII §3.3 with A2 of ExtractionOfGaussianFlagsPartIV
  (the Classification of §7(d)); the manuscripts.
- *Owned by a supplier through an addition:* G1 (DimensionModulesAndDefinableSubspaces §4.6(f)).

### Conventions binding on the design

**C1. Section ids.** Keep §§1–13 and every clause letter. Each section is `### k.n` with n the
filed number: Layer 1 = 1.1–1.2, Layer 2 = 2.3–2.6, Layer 3 = 3.7, Layer 4 = 4.8–4.12, Layer 5 = 5.13.
`§n(x)` is clause (x) of section k.n, and the Conventions say so once. New clauses take the next
free letter. Filed targets that cite this part:

| Target | Ids cited |
| --- | --- |
| VerticalFluxReductionPartII (#42192) | §§1, 1(c)–(d), 3, 4, 4(a), 4(b), 4(b)–(c), 4(c), 5(a), 6(a)–(b), 7(c), 13 |
| VerticalFluxReductionPartIII (#42193) | §§1–2, 1(c)–(d), 2(a), 2(c), 5, 5(a), 5(b)–(c), 5(d), 7, 7(a)–(c), 13 |
| RestrictionToSynchronizedIntervalsPartIII (#42329) | §§1, 1(b), 3; §10 (as the source of DimensionModulesAndDefinableSubspaces §4.6(f)) |
| RestrictionToSynchronizedIntervalsPartVII (#42333) | §3 |
| RestrictionToSynchronizedIntervalsPartVIII (#42334) | §§3, 13 |

**C2. Citations of the sources.**
- The manuscripts are cited by printed number and printed page, never by the lines of
  `build/main.tex` that the filing gives ("TEX …"). Printed pages equal page positions in both PDFs;
  I checked the running heads:
  - OAI26TSF (M2): Definition 7.15 "Strictification" and Lemma 7.16 "Strictification", p. 137;
    §12.2 from p. 330, with Definition 12.6 "Tight cuts and flux" and the paragraph on additivity
    of flux on intervals (p. 333), Definition 12.7 "The interval category" (p. 334) and the
    paragraph "The quotient by objects of flux zero" (p. 335);
  - OAI26BSD (M1): Definition 3.66 "Coarsening and strictification", p. 91.
- In these places the main.tex labels agree with the printed numbers (7.15, 7.16, 12.7 and 3.66).
- The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
  line. I checked all 97 filed declaration locators against the files at the commit. Each names the
  declaration the filing says, and the 38 files read contain no `sorry` (report, "Checks").
- The filed "Source" ranges become declaration names: for example `HX/Plate` (Plate, Strict,
  Theorem); `PlateBuild/Done` (assign, flag_assign, exhibit_family, exportZone, strict, build).
- Abbreviations as filed: ER = `lean/OAI/NumberTheory/EllipticRank`. Library names are written in
  plain type, so that the gate does not read them as pinned-library names.

**C3. Direction of supply.**
- Needs lines cite only:
  - earlier sections of this part;
  - HyperfiniteLengthCategories I–III and VI;
  - ExtractionOfGaussianFlags §§1(b)–(d), 4(a);
  - GlobalAndLocalRegistersPartII;
  - ContinuousRankLatticesAndFiltrationsPartIII §2.2 (with the Γ-reading that
    HyperfiniteLengthCategoriesPartIII's brief files, its C4);
  - Mathlib.
- Never:
  - Parts II or III, or ExtractionOfGaussianFlagsPartVI (Scope only);
  - ExtractionOfGaussianFlagsPartIV, or ContinuousRankLatticesAndFiltrationsPartIII §3.3 and its
    §3.4 (A2): §7(d)'s Classification only;
  - DimensionModulesAndDefinableSubspaces and its Part II (Dictionary and comparisons);
  - RestrictionSpacesOfStations (Notation only);
  - the manuscripts.
- *The Classification of §7(d).* The filing cites "the addition after that section written in
  ExtractionOfGaussianFlagsPartIV §12". ExtractionOfGaussianFlagsPartIV's brief places that
  addition (its A2) as ContinuousRankLatticesAndFiltrationsPartIII §3.4. The design cites it there,
  at N = 0, as a comparison. The statements on pass are proved directly, as filed, so no Needs edge
  to ExtractionOfGaussianFlagsPartIV arises.
- *§5(c) at a sector.* For the presentation (inc, proj) of a sector, the statements on up are
  HyperfiniteLengthCategoriesPartVI §14(a). The design cites them there and states §5(c) for every
  presentation.
- *Optional citations for §10.* The tight cuts at a wire form a bounded sublattice on which ℓ is an
  isotone valuation with values in R_D. So the first clause of §10(a) is
  ContinuousRankLatticesAndFiltrationsPartIII §2.2(f) at V ≤ W, read in R_D. The design may cite it
  in place of the filed two-line route; both are correct.
- *Merge order.* This part comes:
  - after HyperfiniteLengthCategories I–III and VI, ExtractionOfGaussianFlags,
    GlobalAndLocalRegistersPartII and ContinuousRankLatticesAndFiltrationsPartIII;
  - after DimensionModulesAndDefinableSubspaces, which receives G1 (on no route);
  - before Parts II and III and RestrictionToSynchronizedIntervals III, VII and VIII.

  None of these suppliers cites this family (their briefs list it as a consumer only).

**C4. Statuses.**
- As filed:
  - §§1–6, 8–13: T1;
  - §7(a), (b): definitions;
  - §7(c): stated in §7, T1 by the closed term of §13(c);
  - §7(d): T1, deduced in §7.
- The Check, the Dictionary and the Manuscript paragraph of §7, and the remark of §10, are the
  filing's own comparisons. The README marks them as such.
- No deep term occurs. The only class arguments are the framework's smallness and testability. The
  side conditions that the Lean closes without display are written out on the routes, as filed:
  legality, transfer of finite identities, and moderateness of 0, 1, of maxima of moderate elements
  and of tiny elements.

**C5. Choices are data (G3).** The library fixes four choices:
- before(i) uses the transfer of Mathlib's `WellOrderingRel`;
- generic(A) chooses distinct stores;
- text(A, n, k) takes a fixed value at nonstandard n;
- exportZone picks a ticket with `.choose`.

The design states §4(c) for every internal strict total order on I (G3) and §13(b) for every
internal injective choice of stores. In §13(c) pass is not a definition: the strictification
theorem is an existence statement, and §13(a) makes the zone independent of the ticket chosen. No
definition of the README or of `Suggested.lean` uses `.choose`.

**C6. One word, one object.** The design names each object below differently in prose. The library
name stays as the declaration name, and each supplier homonym is named once.
- *flag(E)* (§13(a), the scope of a ticket, a tight cut) against the flags of
  HyperfiniteLengthCategoriesPartIV (decreasing families of subobjects), the family's central
  object. Rename it in prose, for example "the solution cut of a ticket".
- *D*: the scale D ≤ G against the leakage D(U, V) of HyperfiniteLengthCategoriesPartIII §7. Both
  occur in §4(a). ExtractionOfGaussianFlags' brief (its C4) asks the same.
- *plate*: against the station plates of RestrictionSpacesOfStationsPartII (the filing says so).
- *tight*: the predicate of a plate against the tight sectors of ExtractionOfGaussianFlags §3 and
  M2 Definition 12.6. Part III builds a plate whose tight cuts come from a band, so the README
  writes "tight for p".
- *mass*: mass(a) = dim a.lo + dim a.hi (§5(a)) against the mass m of
  DimensionModulesAndDefinableSubspaces §4.6 and the mass of ExtractionOfGaussianFlagsPartII §16
  (that brief asks the same).
- *tail*: tail(T, p) (§4(c)) against tail(σ, a) of ExtractionOfGaussianFlags §2 and tail(X, Y, a)
  of HyperfiniteLengthCategoriesPartVI §§7, 9.
- *charge*: charge(g) (§12) against charge_s of HyperfiniteLengthCategoriesPartVI §14(d) and the
  charge of ExtractionOfGaussianFlags §12.
- *line*: a line indexed by a wire (§9(a)) against line(a, b) of HyperfiniteLengthCategoriesPartIV
  §5 and line(a, r, n) of ExtractionOfGaussianFlags §10(d).
- *rack*: a light hyperfinite set of keys (§9(a)) against the racks of
  InterpolationAtRetainedPlacesPartIII §§1–2.
- *port(A)*: of a layout (GlobalAndLocalRegistersPartII §4(b)) against Port(c, V) of
  SamplingFromExpandingNets §6 and "no port" of ExtractionOfGaussianFlags §5(c).
- *pad(l, U)* against the type Pad of ExtractionOfGaussianFlags §11.
- *spine(g)* against the spine of GlobalAndLocalRegisters (that brief says so).
- *price*, *height*: prices and heights of guards against the many prices of the collection and the
  heights predicted in Part II §8.
- *motor*, *ticket*, *eye*, *budget*, *zone* are GlobalAndLocalRegistersPartII's objects. The
  README uses them with that roadmap's meaning (its C7 lists their other homonyms).

**C7. Titles by mathematics.** Layers and sections take the recommended titles above, or others
named by their mathematics. Library words (market, motor, ticket, pass, flag, pavilion, billboard,
cast, ink, funnel, currency) may stay as names of the objects they denote, never as titles.

**C8. The acceptance test.** See R1–R2. At the pins, `Suggested.lean` states G2 and standard forms
of §§4–5 over Mathlib. It uses no sorry'd data and no `set_option`. It records the headline §7(c)
as not statable until its suppliers exist. Once they exist:
- Plate and Strict are structures whose fields are data and propositions, as in `HX/Plate`;
- the headline is "every plate has a strictification", an existence statement, as Plate.Theorem.

The construction of §13 is never a sorry'd definition.

## Final targets

Notation, scales and suppliers' objects as filed. **(H)** marks the headline. Library locators are
files under `lean/OAI/NumberTheory/EllipticRank` at commit 25d68c0 (C2).

1. **(H) §7(c), proved in §13(c), the strictification theorem.** For all scales D ≤ G, every length
   category C at G with any signature, every object X of C and every plate p on X (§7(a)), there is
   a strictification of p (§7(b)): a length category K at D with signature sig(D) and a map pass
   from cuts at a wire to zones of K, such that pass is legal on tight cuts, dim pass(U) = ℓ(U),
   pass keeps meets of tight cuts, pass(run(f)(U)) = f(pass U), and pass is onto legal probe
   families of zones. Status T1, by the closed term p ↦ (M(H(p)), pass) of §13(c), with no
   hypothesis and no class argument. Library: HX/Plate (Plate, Strict, Theorem), PlateBuild/Done
   (strict, build). Comparison: M2 Definition 7.15 and Lemma 7.16 (p. 137), Definition 12.7
   (p. 334), the paragraph on the quotient by objects of flux zero (p. 335); M1 Definition 3.66
   (p. 91).
2. **§7(d)** (T1): in every strictification, for tight U, V at a wire:
   - pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U);
   - pass(U) = pass(V) iff 2ℓ(U ⊔ V) − ℓ(U) − ℓ(V) = 0;
   - pass is monotone and keeps joins;
   - every zone is pass(U) for a tight U;
   - so pass induces a lattice isomorphism from the quotient of the tight cuts at distance 0 onto
     the zones, carrying ℓ to dim.

   It is the case of G2 with L the tight cuts at A, M the zones of K at A and Γ = R_D.
3. **§1(a)–(d)** (T1): Z_G and its hyperfinite sums with partSum; pos; copies and scalar, the
   constancy of 1-periodic legal maps, and a ↦ scalar(X, a) a ring homomorphism into End(X),
   natural in X and compatible with hyperfinite sums; Mat_G with product, pick and transposition;
   act(A) with its laws.
4. **§2(a)–(c)** (T1): integer wires, Π of wires with slot, the arrows and knobs; the signature
   sig(D); on, run and ψ_W with their laws.
5. **§3** (T1): spellings of the listed maps, legally in all data.
6. **§4(a)–(c)** (T1): travel with its formulas, the triangle and sorting inequalities, products,
   and the effect of images and preimages; the splice formula and powers of cuts; tails and
   fragments, with the telescoping sum along before (for every internal strict total order, G3).
7. **§5(a)–(d)** (T1): images, preimages, products, powers and fragments of sectors, mass and tl;
   envelopes and their Galois insertion; up and down for every presentation (i, q), with the
   commuting-square rules; stacked sectors, alignment and the pavilion.
8. **§6(a)–(c)** (T1): the weight inequalities and the closure of weight-0 zones; residue
   representatives; restricted graphs.
9. **§7(a), (b)** (definitions): plates and strictifications. With them, the Check, the Dictionary
   to submodule calculi and the Manuscript paragraph, all comparisons.
10. **§8** (T1): the alphabet, sensors and their reading (decoding legal, encoding of legal probe
    families), the budget B(p), and the layout of sig(D), faithful on Π.
11. **§9** (T1): lines, racks, form and scan; tests and solution cuts with their rules; insert,
    keys and spine.
12. **§10(a)–(d)** (T1): the contraction and preimage formulas for ℓ; height and reach; price and
    scope with their extremal property at racks, monotonicity and subadditivity; the price of
    adding an eye claim.
13. **§11(a)–(c)** (T1): pad; the separation inequality and additivity; invariance under shifts;
    substitution; spreading operations and row maps; peek and post.
14. **§12** (T1): free tests; the charge with the layout is a motor H(p) of sig(D) at D, with the
    laws (1)–(11) of GlobalAndLocalRegistersPartII §4.
15. **§13(a)–(c)** (T1): the solution cut of a ticket and its laws (into, image, full, dim zone,
    toll, order and meets of zones); generic(A), assign(r) and exhibition; the construction of the
    strictification.
16. **G2** (final target here; see below).

**General statements (item 3 of the brief).**
- **G1 = the filed addition** (final target of DimensionModulesAndDefinableSubspaces, its §4.6, new
  clause (f), "Length functions").
  - *Setting.* M is a strict calculus whose arity one has a least subspace. ℓ maps the subspaces of
    every arity to a linearly ordered abelian group. It is monotone, and it satisfies
    ℓ(A ∩ ker t) + ℓ(tA) = ℓ(A) for every subspace A of arity ι and κ × ι matrix t.
  - *Claims.*
    - ℓ(⊥_ι) = 0;
    - ℓ(A ⊕ B) = ℓ(A) + ℓ(B);
    - ℓ is modular;
    - ℓ(tA + B) + ℓ(A ∩ t⁻¹B) = ℓ(A) + ℓ(B), so M with ℓ for val satisfies (P0)–(P6), with values
      in that group;
    - for B ≤ B′, ℓ(A ∩ t⁻¹B′) − ℓ(A ∩ t⁻¹B) ≤ ℓ(B′) − ℓ(B);
    - with a greatest subspace, codim = ℓ(⊤_ι) − ℓ is antitone and subadditive on meets.
  - *Use.* The filed route is checked (report). The statement is general: every monotone function
    with the rank–nullity split is a modular valuation satisfying (P6). This part uses it only as a
    comparison (§10's remark), because the cuts at a wire are not the subspaces of a strict calculus.
  - *Fallback.* If DimensionModulesAndDefinableSubspaces does not take it, no section of this part
    changes: §10's remark then names the shapes of DimensionModulesAndDefinableSubspaces §§4.2(a),
    4.5 and 4.6(d) only. RestrictionToSynchronizedIntervalsPartIII's clause (g) then needs another
    anchor; its triage decides that.
- **G2, the lattice form of §7(d)** (final target here, statable at the pins; a new clause of §7,
  stated before (d) is applied, at the design's choice of letter or prime).
  - *Setting.* L is a lattice, Γ a linearly ordered abelian group, and ℓ : L → Γ satisfies (V1) and
    (V2) of ContinuousRankLatticesAndFiltrationsPartIII. M is a lattice with a modular, strictly
    increasing w : M → Γ. φ : L → M keeps ⊓ and has w∘φ = ℓ.
  - *Claims.*
    - φ is monotone and keeps ⊔;
    - φ(a) ≤ φ(b) iff ℓ(a ⊓ b) = ℓ(a);
    - φ(a) = φ(b) iff 2ℓ(a ⊔ b) − ℓ(a) − ℓ(b) = 0;
    - if φ is onto, it induces a lattice isomorphism from the quotient of L by that relation onto
      M, carrying ℓ to w.
  - *Route.* The filed route of §7(d), read in a lattice: monotone by meets; joins by modularity of
    w and ℓ and strictness of w; the criterion by strictness; the sum of two nonnegative terms.
  - *Comparison.* ContinuousRankLatticesAndFiltrationsPartIII §3.3(d) assumes φ monotone with real
    values and gives the factorisation through the quotient. G2 assumes φ keeps ⊓ and derives that
    φ keeps ⊔ and the criterion, in any Γ. Neither that section nor A2 states G2 (report).
- **G3, orders and choices as parameters** (final targets here, in §§4(c), 13(b)).
  - §4(c) holds for before(i) taken in every internal strict total order on I. The telescoping is
    HyperfiniteLengthCategoriesPartII §13(a), which is stated for any such order.
  - §13(b) holds for every internal injective choice of stores.
  - The library's transfer of `WellOrderingRel` and its chosen stores are instances (C5).

**Standard forms for `Suggested.lean` at the pins** (each a check of the definitions, not a
separate target; stated over Mathlib):
- §4(a)–(b) for submodules of a finite-dimensional vector space with dim = finrank:
  - travel(U, V) = finrank(U ⊔ V) − finrank(U ⊓ V) is a metric;
  - the sorting inequality;
  - the splice formula finrank(U ⊓ f⁻¹V) + finrank(f(U) ⊔ V) = finrank U + finrank V for a linear
    map f.
- §5(c) for linear maps i : M → X and q : M → Y of modules, with up = map i ∘ comap q and
  down = map q ∘ comap i: the formulas for up(⊤), up(⊥) and up(down W), the inverse pair for
  injective i and surjective q, the meet and join rules, and the two commuting-square rules.

## Suppliers

**On the board (designs; not yet in the merge order; this part follows all of them).** I checked
each cited section in its filed text and its triage brief.
- HyperfiniteLengthCategories (#42849): §§5, 8–12, among them 8(b), 9(b), 10(c) (transfer, testable
  types and probes, laws, legality, packing).
- HyperfiniteLengthCategoriesPartII (#42868): §§2(d), 6, 7(d), 11(b), 12(a), 13(a). §13(a) is the
  telescoping along any internal strict total order (G3).
- HyperfiniteLengthCategoriesPartIII (#42875): §§2, 4–18, among them 2(a)–(c), 4 with (Z) and (L),
  5(b), 6(b), 6(d), 7(a)–(d), 8(a)–(c), 9(a), 9(c), 10(a)–(b), 12(b)–(d), 13(a)–(c), 14(a)–(b),
  15(b)–(f), 16(b)–(d), 17(a)–(b), 18(c).
  Its C4 files the Γ-reading of ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.2, which §4(a)
  uses for values in R_G. Its brief lists this part as a consumer of C4 and §18(c).
- HyperfiniteLengthCategoriesPartVI (#42895): §14, §14(a) (sectors, obj, up, down, through, and
  dim obj(through(a, b)) = D(b.lo, a.hi)).
- ExtractionOfGaussianFlags (#43145): §1(b) (matrices of maps), §1(c) (I ⊔ J with left, right,
  fork), §1(d) (the isomorphisms of powers), §4(a) (the quotient map from the object hi onto obj(s),
  surjective and legal). Its brief lists these ids for this part.
- GlobalAndLocalRegistersPartII (#42960):
  - §§1(a)–(b), 2(a)–(c), 2(e), 3(a)–(b): alphabets, the internal syntax, regions, splices,
    budgets, good expressions, safe claims, admissible guards;
  - §4(a)–(c): markets with (1)–(10), layouts, motors with (11);
  - §§5(b)–(c), 6(d): channels, plug invariance, stable operations;
  - §10(b)–(c): cards, into, lock, full, width, cross, toll;
  - §§12(b)–(c), 13(a): dim and detection, zones, image(E, f);
  - §14 with its Rules: the model M(H).

  Its brief binds it to come before this part and lists these ids.

**In open pull requests, earlier in the merge order.**
- ContinuousRankLatticesAndFiltrationsPartIII (#7443, position 7): §2.2(a), (b), (e) for §4(a)
  (optionally (f) for §10(a), C3), read in R_G through HyperfiniteLengthCategoriesPartIII's C4.
  Comparisons only: §3.3, and §3.4 = A2 of ExtractionOfGaussianFlagsPartIV (§7(d)).
- DimensionModulesAndDefinableSubspaces (#7645, position 11): receives G1 as §4.6(f). Comparisons:
  §§1.1, 2.1–2.4, 3.2, 3.4(b)–(c), 4.2(a), 4.5, 4.6(d). I read each at the head 0d7b62c. They match
  the filed comparisons. §4.6 has clauses (a)–(e), so (f) is free.
- DimensionModulesAndDefinableSubspacesPartII (#7646, position 13): §§10.1–10.2 (the completion,
  in which Â = Â′ iff d(A, A′) = 0) and §§13.2–13.4 (the calculus of a log-volume function and its
  realisation). Comparisons only.

**Addition** (searched as the report records).
- **A1 = G1. To DimensionModulesAndDefinableSubspaces §4.6, new clause (f), "Length functions".**
  - *Searched:*
    - DimensionModulesAndDefinableSubspaces and its Part II at their heads;
    - ContinuousRankLatticesAndFiltrations Parts I–IV;
    - every roadmap on main and open, through `roadmaps grep` for length functions, rank–nullity
      and isotone valuations;
    - Mathlib and Tau Ceti.
  - *Found:*
    - DimensionModulesAndDefinableSubspaces §4.1(a) proves that val itself is modular, and
      §4.6(b) gives rank–nullity for val₀. No section takes a second function ℓ with only
      monotonicity and the split.
    - Mathlib has the finite-dimensional cases (`Submodule.finrank_sup_add_finrank_inf_eq`,
      `LinearMap.finrank_range_add_finrank_ker`) and `Module.length_eq_add_of_exact`, but no
      abstract statement.
    - Tau Ceti has nothing (`TauCeti.IsSubmodular` is a single inequality).

    So the whole addition is recorded.
  - *Label:* (f), fixed. RestrictionToSynchronizedIntervalsPartIII (#42329) files a clause (g)
    "Pencils" to the same section "after the clause (f) on length functions that VFR-I §10 adds".
  - *No citation cycle:* the addition cites only DimensionModulesAndDefinableSubspaces §§1.1, 3.2
    and 3.4(b)–(c), and names §§4.2(a) and 4.5 for the shapes of its bounds, as filed. It cites
    nothing above that roadmap.

**Mathlib names the routes and the standard forms use** (each checked at the pin):
- `WellOrderingRel` (§4(c), the library's order);
- `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker` (§4(a)–(b)
  standard forms; the Check of §7);
- `Submodule.comap_map_eq`, `Submodule.comap_map_eq_of_injective`,
  `Submodule.map_comap_eq_of_surjective`, `Submodule.map_inf`, `Submodule.map_sup`,
  `Submodule.comap_inf` (§5(c) standard form);
- `IsModularLattice` (G2).

**Tau Ceti** supplies nothing here.

## Consumers

- **VerticalFluxReductionPartII, PartIII** (#42192, #42193): the later parts (C1). Part III's
  reduction (§18) takes §7(c) as one of its two hypotheses, and Part III builds plates (§7(a)).
- **RestrictionToSynchronizedIntervals III, VII, VIII** (#42329, #42333, #42334):
  - Part III uses Z_G, scalar(X, a) and constancy (§1) and spellings (§3);
  - Parts VII and VIII use spellings (§3);
  - Part VIII uses the strictification theorem (§13) through the flux theorem.
- **Through the reduction**, the end goals the filing names: TateShafarevichFiniteness (main),
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests). The filing says
  their formal proofs apply the vertical flux reduction.
- **Through G1**, any later user of length functions on strict calculi.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | Definition 7.15, Lemma 7.16 (p. 137); §12.2 (from p. 330); Definition 12.6 (p. 333); Definition 12.7 (p. 334); the paragraph on the quotient by objects of flux zero (p. 335) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition (M1) | Definition 3.66 (p. 91) | same repository and commit; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the files of C2 and of the filed Source lines, by declaration | same repository and commit; `author-page`, certified |

Both manuscripts are machine-written and not refereed. The library is consulted as text; nothing
was built. No text is missing, so `needs-references.toml` is not written. G1 and G2 need no further
source.

## Risks

- **R1. Foundations far above the library.** Every object of this part is defined in
  HyperfiniteLengthCategories I–III and VI, ExtractionOfGaussianFlags or
  GlobalAndLocalRegistersPartII. These are open board designs, none written and none in the merge
  order. This part can be designed now against their filed numbers, but it merges only after them.
  If a supplier renumbers, the design follows that supplier's table from filed ids to its sections.
- **R2. The acceptance test.** Length categories, legality, R_D, probes, powers and motors are in
  neither pinned library. At the pins, `Suggested.lean` can state:
  - G2;
  - the standard forms of §§4–5 above;
  - the finite-dimensional Check of §7 (every subspace tight, ℓ = finrank: the length axioms are
    rank–nullity and modularity).

  It uses no sorry'd data and no `set_option`. The headline is recorded as not statable until
  HyperfiniteLengthCategories I–III and ExtractionOfGaussianFlags §1 exist. Its proof needs
  GlobalAndLocalRegistersPartII as well, but its statement does not.
- **R3. The addition.** G1 goes to DimensionModulesAndDefinableSubspaces, an open pull request
  earlier in the merge order, through the board's additions mechanism. It blocks nothing here,
  because it is on no route.
- **R4. Unrefereed source.** Everything rests on a machine-written manuscript and library. Triage
  checked by hand (report, "Checks"):
  - the definitions of §7 against `HX/Plate`;
  - the routes of §7(d), G1 and G2;
  - the formulas of §§4(a)–(b) and 5(a)–(c);
  - the price identity of §10(d);
  - the toll computation of §13(a).

  It found no mathematical error, only the homonyms of C6 and the `build/main.tex` locators,
  replaced in C2.
- **R5. Size.** Thirteen sections, of which Layer 4 (§§8–12) is a complete proof whose
  legality and moderateness side conditions the Lean closes silently. The design writes each out
  on its route (C4).
