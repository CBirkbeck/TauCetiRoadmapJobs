Verdict: design
Name: SimultaneousVerticalRestriction
Base: none
Owner: none

# Simultaneous vertical restriction, Part I: block matrices and clones, the archive's main lift and low palette, focused places, cabs, the lens drive, tethers and convoys

Filed as board issue #46177. The design reads the whole filed text in
`packages/SimultaneousVerticalRestriction/filed.md`. This brief records the verdict and binds the design to the
conventions C1–C12 and the general statements G1–G3 below. The report
(`reports/TARGET-SimultaneousVerticalRestriction.md`) records the searches and the checks.

The most important items:
- **Verdict.** A new roadmap, Part I of the family SimultaneousVerticalRestriction. Parts II–IV are filed on the
  board as separate targets (#46287, #46491, #46554); they state and prove the collection's form of M1 Theorem 4.14.
  This part holds only their tools and states nothing of Theorem 4.14. Nothing on main, at an open head, in a board
  package or in either pinned library owns clones, focused places, cabs, lamps, the lens drive, tethers or convoys.
- **Keep the filed numbering (C1).** Fourteen open board targets cite this part by filed `§N(x)`, by numbered
  definitions such as `§6(3)` and `§15(2)`, and by the clone conditions `§3 (C1)`–`(C6)` (Consumers). Number the
  sections `L.k` with the filed number k as minor id: Layer 1 = 1.1–1.6, Layer 2 = 2.7–2.15.
- **G1. The class of place data is not needed.** In the filing it enters only at §11(e), through coherence at
  unramified primes (RestrictionSpacesOfStationsPartIII §1.2(c)). That supplier also states coherence at unramified
  primes without any hypothesis (its §1.2(c′), T1, from its §0.14(a)(iii)). So every statement and definition of
  §§11(e)–15 that says "given the class of place data" holds without it. LocalDifferentsThroughEmbeddings §3.8(g)
  states independently that the class holds.
- **G2. The conjugation law for Frobenius elements at an embedding.** It holds for every field, prime and embedding,
  with no unramified or Galois hypothesis. Filed §7(c) is its special case with chosen elements at an unramified
  prime. G2 is statable at the pinned Mathlib.
- **G3. Row-height bounds along any Cartesian factor.** Filed §1(j) is this at the two projections of S × L.
- **R1.** Eight suppliers have only triage briefs and are not in the merge order: IndexBoundsOnSubquotients and its
  PartII, SlotBundlesOfStations, InternalWeakCurves and its PartII, HorizontalLengthAndPrimeStencils and its PartII,
  and InterpolationByReferenceFlags. Layer 1 needs only the first two of them.

| Supplier | Board / PR | State | Used here (filed ids; README ids by C3) |
| --- | --- | --- | --- |
| HyperfiniteLengthCategories | board design, accepted; ORDER 530 | no PR | §§5–11 |
| HyperfiniteLengthCategoriesPartII | board design, accepted; ORDER 528 | no PR | §§1(a), 2(d), 12(a), 14(b)–(c) |
| HyperfiniteLengthCategoriesPartIII | board design, accepted; ORDER 531 | no PR | §§2(b), 12(a)–(b), 13(a), 15(a)–(f) |
| HyperfiniteLengthCategoriesPartIV | board design, accepted; ORDER 532 | no PR | §§3(a), 4(e) |
| RestrictionSpacesOfStations | PR #9131; ORDER 625 | open | §§1, 2(a)–(c), 5(a), 6(a), 7(c) |
| RestrictionSpacesOfStationsPartII | PR #9230; ORDER 636 | open | §§1, 2(a)–(c), 6, 7, 9 (6), 10 (8), 11 (2), (12), (14), (15), 15 (1), (12), 16(a) |
| RestrictionSpacesOfStationsPartIII | PR #9112; ORDER 637 | open | §2(c); and its §1.2(c′) for G1 |
| RestrictionToSynchronizedIntervals | PR #9486; ORDER 644 | open | §12(c) |
| RestrictionToSynchronizedIntervalsPartII | board package #47588; ORDER 656 | no content PR | §§2(b), 3(c), 7(d), 8(a), 9(a)–(d), 10(a)–(c), 11(a), (c) |
| EllipticCurveEnvironments | PR #9292; ORDER 93 | open | §§12, 13(c) |
| LocalDifferentsThroughEmbeddings | PR #9539; ORDER 638 | open | §§5(a), 5(d), 8(b) with its Remark, 9(a)–(c) |
| PressureLawsAndTaggedPacketsPartIII | PR #8415; ORDER 560 | open | Notation (its Conventions), §6(a) |
| IndexBoundsOnSubquotients | board design #45379, blocked | triage only | §§10(c), 11(a), (b), (d), (f), 14(a) |
| IndexBoundsOnSubquotientsPartII | board design #45371, blocked | triage only | §§1(b), 1(c), 2(c) |
| SlotBundlesOfStations | board design #45331, blocked | triage only | §14(c), (d) |
| InternalWeakCurves | board design #43396, blocked | triage only | §§3 (1), (6), 10(d), 13 |
| InternalWeakCurvesPartII | board design #43399, blocked | triage only | §12 |
| HorizontalLengthAndPrimeStencils | board design #47802, blocked | triage only | §1(c) |
| HorizontalLengthAndPrimeStencilsPartII | board design #47807, blocked | triage only | §§1(a), 3(b) |
| InterpolationByReferenceFlags | board design #47862, blocked | triage only | §§15, 16(a) |
| IdelicReciprocityCountsAndCyclotomicClassGroups | main (under ShortGRH) | merged | §1.1 item 3, compared in §7 only |

## Scope

**Why `design`.**
- The filing opens a new roadmap, SimultaneousVerticalRestriction, whose later parts are filed beside it: Part II
  (#46287) states vertical restriction, regions and the rail contract; Part III (#46491) and Part IV (#46554) prove it.
  This entry is Part I and has no headline: it holds the tools, in groups that consumers cite one by one.
- It is not a Part II of any roadmap. Its two layers reach into several families (block matrices over
  IndexBoundsOnSubquotients; stations and pages over RestrictionSpacesOfStations; archives over
  RestrictionToSynchronizedIntervalsPartII; embeddings and Frobenius elements over LocalDifferentsThroughEmbeddings
  and PressureLawsAndTaggedPacketsPartIII; pools over InterpolationByReferenceFlags). It continues none of them in
  their own direction. It builds the transport of a change of coordinates from a slot to the lenses and pools of a
  station, which none of them plans.

**Not a duplicate.** I searched main, every open head (`roadmaps grep`), the board packages, the filed texts of the
open targets and both pinned libraries by object (report, "Searches"):
- clones (unital algebra maps between matrix rings whose entries are 0 or copied and which do not raise height);
- focused places (one chosen embedding per class of equal absolute values) and the frob of such a place;
- matrices capped or neutral at a place;
- cabs, ↑ and ↓, ignition, lamps, roads, the lens drive, tethers, head cars and convoys;
- the main lift of an archive, awaken_E, the low palette and Test(E, p).

None is owned elsewhere. The near objects are owned, and this part cites them:
- the block-diagonal family V_x and inflation Inf_x along a Cartesian factor (IndexBoundsOnSubquotients §3.11,
  filed §11);
- Mathlib's `Matrix.blockDiagonal` and `Matrix.kronecker`;
- the integer row-height bounds along a factor (IndexBoundsOnSubquotientsPartII §1.1(c));
- the Frobenius at v with existence and uniqueness (PressureLawsAndTaggedPacketsPartIII Conventions and §3.6(a));
- the conjugation law at an ideal (Mathlib `IsArithFrobAt.conj`) and at a valuation subring
  (IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 item 3);
- br, fly, beam, lo, hi, loOn, hiOn and the pages (RestrictionSpacesOfStationsPartII §§2.7, 3.9–3.15);
- coherence (RestrictionSpacesOfStationsPartIII §1.2);
- block maps of a length category (HyperfiniteLengthCategoriesPartIII §§1.2, 4.15);
- pools and their cut maps (InterpolationByReferenceFlags §§4.15, 4.16).

**No merge.** I compared the target with every open target and design on the board by object, reading issue bodies as
data:
- **SimultaneousVerticalRestriction Parts II–IV** (#46287, #46491, #46554) are the later parts of this roadmap. Each
  lists this part as owned elsewhere and cites its filed ids. None restates them.
- **SimultaneousTranslatedFlags I–IV, VI** (#46270, #46360, #46405, #46449, #46808), **CalibrationOfShiftedHeightPartII**
  (#47029), **FrobeniusShearsOnGrids IV, VI** (#47125, #47367), **GaugeChangeByExchangePartIII** (#47618),
  **PresentationsOfRampStatesPartIII** (#47658) and **LiftedTorsionGridInterpolationPartIII** (#46830) are consumers.
  They cite §§1–8, 10, 13, 15 by filed id and restate nothing of them.
- **InterpolationByReferenceFlagsPartVI** (#46420) and **PartVIII** (#46622) define a *tether* of an output: a triple of
  two flags and a real number (their §9). That is a different object with the same word (C10).
- **InterpolationByReferenceFlags, HorizontalLengthAndPrimeStencils I–II, IndexBoundsOnSubquotients I–II,
  SlotBundlesOfStations, InternalWeakCurves I–II** are suppliers. Each of their briefs lists this roadmap as a consumer
  or names Theorem 4.14 as this family's.

**What this part owns.** Two layers. Layer 2 uses nothing of Layer 1, as filed. The order inside each layer is the one
the dependencies force: §2 needs §1, §3 needs §§1–2, §5 needs §3; §8 needs §7, §9 needs §§7–8, §11 needs §§7–10,
§12 needs §§9–11, §13 needs §§9–12, §15 needs §§12–14. §4 and §6 need only suppliers.
- **Layer 1, matrices and the archive (1.1–1.6).**
  - 1.1 (§1): bd(A) and P ⊗ 1_L on S × L. They are instances of IndexBoundsOnSubquotients §3.11 at the two projections
    and of Mathlib's block-diagonal and Kronecker laws. The sizes (j), and G3.
  - 1.2 (§2): the internal forms and the integer inflation E_I.
  - 1.3 (§3): clones, with (C1)–(C6), their closure, and the preservation of OK, Full, clearing, price and total.
  - 1.4 (§4): the main station of an archive, its menu and n, and Test(E, p).
  - 1.5 (§5): awaken_E and the main lift lift_z, both clones.
  - 1.6 (§6): the low palette, with δ, F_low, s_low(a) and s₀.
- **Layer 2, transport at unramified primes (2.7–2.15).**
  - 2.7 (§7): focused places, here, see, frob, the internal forms, the conjugation rule (c), (d), (h), and G2.
  - 2.8 (§8): matrices capped or neutral at a focused place, inverses, Unit(p, A).
  - 2.9 (§9): cabs, ↑ and ↓, branch, rove, vert, back, ignition.
  - 2.10 (§10): pilots on X(s) and on Y(s, p, m).
  - 2.11 (§11): lamps.
  - 2.12 (§12): roads and the lens drive.
  - 2.13 (§13): tethers.
  - 2.14 (§14): product automorphisms.
  - 2.15 (§15): head cars and convoys on a pool.

**Boundaries.**
- This part states no clause of M1 Theorem 4.14, no region, rail or penalised cost (Part II), and no step of the proof
  (Parts III–IV).
- It restates no law of V_x or Inf_x, of a page, of coherence or of a pool map: it cites them.
- §14 (product automorphisms) is general length-category mathematics on HyperfiniteLengthCategoriesPartIII's
  objects. It stays here as filed: that design is accepted and has no such section. A later move upstream is possible
  and changes no consumer, since they cite §15, not §14.

### Conventions (binding on the design)

- **C1. Section ids.**
  - Number the sections `### L.k`, with the filed number k as minor id. Layer 1 = 1.1–1.6 (filed §§1–6); Layer 2 =
    2.7–2.15 (filed §§7–15).
  - Keep every clause letter and every numbered definition: filed §6(3) is 1.6, Definition (3); §15(g) is 2.15(g); §3
    (C6) is 1.3 (C6); §8(4) is 2.8, Definition (4).
  - New clauses take the next free letter: G2 is 2.7(i) and G3 is 1.1(k). G1 adds no id (C8).
  - The Conventions of the README carry the table filed §k ↦ L.k once, so that the consumers' designs can translate.
- **C2. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page, written "OAI26BSD Section 3.3.1.5", never
    with `§`, and never by a line of a text extraction. The filed `l.N` numbers are lines of the filer's extraction:
    drop them. The pages, checked against the running heads, are:
    - Section 3.3.1.5, the item on the remote interval, p. 37 (filed §6);
    - the paragraph before Definition 4.12 on the unramified primes outside the fixed exceptional set, and
      Definition 4.13, both p. 122 (filed §12);
    - Theorem 4.14, p. 123 (Scope);
    - Section 5.2.1, p. 316 (filed §10);
    - Definition 5.11 and Proposition 5.12, p. 317 (filed §§12, 13).
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by file path and declaration name, with names
    unbackticked in parentheses. All 205 filed file:line pairs land on their declarations at that commit, but names are
    stable and lines are not.
  - Three filed declarations are private: Clones.lean full_criterion, Ride.lean beam_lamp and Ride.lean via_surj. Cite
    the public declarations that use them.
  - M1 is a comparison only, never a route input. The filed comparison paragraphs of §§6, 10, 12, 13 become Comparison
    paragraphs of 1.6, 2.10, 2.12 and 2.13.
- **C3. Supplier ids.**
  - Every family supplier keeps its filed number as minor id (their briefs' C1). Write `Supplier §L.k(x)` where the
    filing has `Supplier §k(x)`:
    - HyperfiniteLengthCategories: §5 = 2.5, §6 = 3.6, §7 = 3.7, §8 = 3.8, §9 = 4.9, §10 = 4.10, §11 = 4.11;
    - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2 = 1.2, §12 = 4.12, §14 = 5.14;
    - HyperfiniteLengthCategoriesPartIII: §2 = 1.2, §12 = 3.12, §13 = 3.13, §15 = 4.15;
    - HyperfiniteLengthCategoriesPartIV: §3 = 1.3, §4 = 1.4;
    - RestrictionSpacesOfStations: §1 = 1.1, §2 = 1.2, §5 = 1.5, §6 = 1.6, §7 = 1.7;
    - RestrictionSpacesOfStationsPartII: §1 = 1.1, §2 = 1.2, §6 = 1.6, §7 = 2.7, §9 = 3.9, §10 = 3.10, §11 = 3.11,
      §15 = 3.15, §16 = 3.16. Its numbered page clauses keep their numbers: "§9 (6)" is 3.9 (6);
    - RestrictionSpacesOfStationsPartIII: §2 = 1.2;
    - RestrictionToSynchronizedIntervals: §12 = 4.12;
    - RestrictionToSynchronizedIntervalsPartII: §2 = 1.2, §3 = 1.3, §7 = 2.7, §8 = 3.8, §9 = 3.9, §10 = 3.10, §11 = 3.11;
    - EllipticCurveEnvironments: §12 = 4.12, §13 = 4.13;
    - LocalDifferentsThroughEmbeddings: §5 = 3.5, §8 = 3.8, §9 = 3.9;
    - PressureLawsAndTaggedPacketsPartIII: "Notation" = its Conventions (bullet "Frobenius elements"), §6 = 3.6. The
      filed "§6, Known results (a)" is the route of its 3.6(a);
    - IndexBoundsOnSubquotients: §10 = 3.10, §11 = 3.11, §14 = 3.14;
    - IndexBoundsOnSubquotientsPartII: §1 = 1.1, §2 = 1.2;
    - SlotBundlesOfStations: §14 = 3.14;
    - InternalWeakCurves: §3 = 1.3, §10 = 2.10, §13 = 3.13;
    - InternalWeakCurvesPartII: §12 = 2.12 (2.6 if that design falls back to contiguous ids, as its brief's C1 allows);
    - HorizontalLengthAndPrimeStencils: §1 = 1.1;
    - HorizontalLengthAndPrimeStencilsPartII: §1(a) = 1.1, §3(b) = 3.2 (its sections are N.m, m the letter's place);
    - InterpolationByReferenceFlags: §15 = 4.15, §16 = 4.16.
  - Each listed section exists at the open heads or in the board designs and filed texts (report, §3).
  - Suppliers with only a triage brief (IndexBoundsOnSubquotients I–II, SlotBundlesOfStations, InternalWeakCurves I–II,
    HorizontalLengthAndPrimeStencils I–II, InterpolationByReferenceFlags) are cited by these ids. Use the house form for
    suppliers without a content PR when the design is gated: no ids on Needs lines, signed per section in
    `### Dependencies`.
- **C4. Block matrices are instances (1.1, 1.2).**
  - 1.1(1) is V_y(N) for y the second projection of S × L (IndexBoundsOnSubquotients §3.10(c)) with N_(s,l) = A_s.
    1.1(2) is Inf_x(P) for x the first projection.
  - Mathlib: bd(A) is `Matrix.blockDiagonal` with the two index factors exchanged (Mathlib puts the block index
    second). P ⊗ 1_L is `Matrix.blockDiagonal` of the constant family, which is `Matrix.kronecker P 1` by
    `Matrix.kronecker_one`; 1_S ⊗ A uses `Matrix.one_kronecker`.
  - So 1.1(a)–(i) are proved by citing IndexBoundsOnSubquotients §3.11(a), (b), (d), (f) and `Matrix.blockDiagonal_apply`,
    `_map`, `_zero`, `_diagonal`, `_one`, `_add`, `_mul`, `Matrix.blockDiagonalRingHom`, `Matrix.comp`,
    `Matrix.compRingEquiv` at these two factors. Each route says which instance it is. Nothing is re-proved entry by
    entry where a cited law gives it.
  - 1.1(j) is new for entries in a number field. Compare `Matrix.linfty_opNorm_blockDiagonal` and
    IndexBoundsOnSubquotientsPartII §1.1(c) (integer entries, any factor). G3 is its general form.
- **C5. The archive facts are corollaries (1.4).**
  - 1.4(a)–(c) unfold RestrictionToSynchronizedIntervalsPartII §3.9(a) (the menu is the internal primes with
    num(p) ≤ roof = Q_100000000, n = pencilWidth), §3.9(b) (the high slot is Good at QS_10000000), §3.10(b) and
    §3.11(c) (the main station carries the camp's settings).
  - State them as corollaries with those citations. Restate no part of the camp.
  - 1.4(d) uses EllipticCurveEnvironments §4.12 (the base has p ≤ C for p ∈ 𝔅) and §4.13(c) (test primes are the
    p ∉ 𝔅 with p ≤ d).
- **C6. Block maps (2.14).** The filed "block map (HLC III §15(c))" is HyperfiniteLengthCategoriesPartIII §4.15:
  - block(f) = tuple(i ↦ f_i∘eval_i) is a derived operation of its §1.2;
  - its map is given by §4.15(f);
  - eval_i∘Πf = f_i is §4.15(c).
  Cite all three. Isomorphisms and the automorphism group are its §3.13(c); "a surjective endomorphism is bijective" is
  its §3.13(a) (a surjective f with dim X ≤ dim Y).
- **C7. Two normalisations of ht and price.**
  - 1.2, 1.3 and 2.8 use the unnormalised ht, price and total of RestrictionSpacesOfStations §1.5, as filed.
  - 2.10 uses priceB, which RestrictionSpacesOfStationsPartII §1.2(b) normalises by n.
  - 1.2(e) compares ht(E_I(P)) (unnormalised, number field) with the integer height of IndexBoundsOnSubquotientsPartII
    §1.2.
  - The Notation of the README says which is meant in each section. No symbol carries two meanings in one section.
- **C8. How G1 is written.**
  - Each item of 2.11(e), 2.12 (Definition (2), (a)–(i)), 2.13(a)–(e) and 2.15 (Definitions (1)–(2), (a), (c)–(h)) is
    stated without the class of place data.
  - Its route takes coherence at a prime that is not Ram(p) from RestrictionSpacesOfStationsPartIII §1.2(c′).
  - Its Status line adds that the filed form, "given the class of place data", is the same statement with an extra
    hypothesis, and that the collection's Lean takes the class as an instance argument (Crystal/Headlight.lean focus,
    flies_lamp, readyPilotY_lamp; Crystal/Ride.lean and Crystal/Convoy.lean throughout).
  - The definitions D, car and convoy are made without the class, and the automorphism is the same.
  - LocalDifferentsThroughEmbeddings §3.8(g) (the class holds, T1) is named as a second route. If a revision of
    RestrictionSpacesOfStationsPartIII drops §1.2(c′), the items keep the filed hypothesis and cite §3.8(g) to
    discharge it (R3).
- **C9. Status words.** Keep T1 as filed. Every theorem of the filing is proved in the collection's Lean (Source
  lines). The four filed statements of §7 that the Lean proves with the class as an instance argument ((c), (d), (g),
  (h)) are stated without it, as filed, from PressureLawsAndTaggedPacketsPartIII §3.6(a) and
  LocalDifferentsThroughEmbeddings §3.9(c). Their Status says so.
- **C10. One word, one object.**
  - *Tether* here is an automorphism of X(s) tied to a cab (2.13). InterpolationByReferenceFlagsPartVI §9 has a tether of
    an output, a triple (X, Y, e). Say so once in the Notation.
  - *Focused place* is not the lens map focus(s, t, s′, t′, p) of RestrictionSpacesOfStationsPartII §3.15(11).
  - *Clone* is not the clone of ArithmeticTensorProductFormulaPartX §3.9, a metric notion.
  - *Lamp* is not lamp_a of LiftedTorsionGridInterpolationPartII.
  - *Cab*, *branch(A)* and *vert(A)* are not the branch families and vert A of RestrictionSpacesOfStationsPartII §1.2(a),
    as filed.
  - The library's names bundle and strand (Pas/Block/Bundle.lean) are not bundles of a weak curve: write bd(A) and
    P ⊗ 1_L in the README.
  - The low and high sides of a lens are not the low palette, as filed.
- **C11. The acceptance test.** Part I has no headline (filed). Of its statements, four can be stated at the pinned
  Mathlib alone, and `Suggested.lean` states them, each with `sorry`:
  1. 1.1(i), the slide identity: (P ⊗ 1_L)·bd(A) = bd(B)·(P ⊗ 1_L), through `Matrix.blockDiagonal` and
     `Matrix.kronecker` with the index exchange written as `Matrix.reindex` by `Equiv.prodComm`.
  2. 1.1(j), the two bounds. The row height is RestrictionSpacesOfStations' rowHt, restated as the simple
     definition in that roadmap's `Suggested.lean` (#9131), token for token.
  3. G2(1)–(2). The Frobenius at v is a simple predicate on `PadicComplex p`, as PressureLawsAndTaggedPacketsPartIII's
     Conventions define it.
  4. 2.7(c) in a form with no chosen data: for K Galois over ℚ with p ∤ `NumberField.discr K`, a Frobenius τ at v and a
     Frobenius τ′ at any embedding with the absolute value of v∘σ give τ·σ = σ·τ′.

  The file defines no chosen datum: no focused place, v̂ or frob. Everything internal (1.2–1.6, 2.8–2.15) needs the
  framework of HyperfiniteLengthCategories, which neither library has; the Summary says so. Imports are the Mathlib
  modules used (Data/Matrix/Block, LinearAlgebra/Matrix/Kronecker, NumberTheory/Padics/Complex, the number-field
  discriminant and embedding modules), never all of Mathlib, with no `set_option`.
- **C12. Wording for unmerged suppliers.** For the eight suppliers with only a triage brief, write "plans" or "is
  planned to state", never present-tense ownership. The accepted HyperfiniteLengthCategories designs and the
  RestrictionToSynchronizedIntervalsPartII package are in the merge order: cite them by name and README id.

## Final targets

Notation as in the filing. k is an internal Galois number field with field K_k and Galois group Gal. mat(I, J) is the
internal matrix type. ht, price and total are unnormalised (C7). z is a station with lanes L and scale d. Slots,
pages, br, fly, beam, lo, hi, loOn, hiOn and resY are those of RestrictionSpacesOfStationsPartII §§2.7, 3.9–3.15.

Part I has no headline (filed Scope). Its final targets are the items its consumers cite, stated as filed, and the
general forms G1–G3. Filed §N(x) = L.N(x) (C1); the source of each is the filed Source line (OAI26lib).

1. **Block matrices** (1.1(i), (j)). S, L finite.
   - (i) Over a commutative semiring, with families A, B : S → Matrix L L R such that A_j = B_i whenever P(i, j) ≠ 0:
     (P ⊗ 1_L)·bd(A) = bd(B)·(P ⊗ 1_L).
   - (j) Over a field, integral P gives integral P ⊗ 1_L (L any type), and integral A_s for all s gives integral bd(A).
     Over a number field: rowHt(P ⊗ 1_L) ≤ rowHt(P); and if r ≥ 0 with rowHt(A_s) ≤ r for every s, then
     rowHt(bd(A)) ≤ r.
2. **Integer inflation** (1.2(c)–(f)). For P ∈ Mat(S) (IndexBoundsOnSubquotients §3.14(a)), E_I(P) = P_k ⊗ 1_I:
   - E_I is additive; it is unital if S carries index data, and multiplicative if I is internally finite as well;
   - E_I(P) is OK;
   - for S, I internally finite, ht(E_I(P)) ≤ ht(P), the integer height (IndexBoundsOnSubquotientsPartII §1.2);
   - for S, I internally finite and families A, B : S → mat(I, I) with A_j = B_i whenever P(i, j) ≠ 0:
     E_I(P)·bd(A) = bd(B)·E_I(P).
3. **Clones** (1.3). A clone F : mat(I, I) → mat(J, J), with I and J internally finite, satisfies (C1)–(C4) (a unital
   K_k-algebra map), (C5) (every entry of F(A) is 0 or an entry of A) and (C6) (ht(F(A)) ≤ ht(A)). Then:
   - (a) A ↦ 1_S ⊗ A and P ↦ P ⊗ 1_I are clones;
   - (b) composites of clones are clones;
   - (c) F keeps 0, −, the scalars c·1, OK and Full;
   - (d) every d clearing A at c clears F(A) at c, and price(F(A)) ≤ price(A);
   - (e) for a nonempty internally finite P and B_t = F(A_t): total(B) ≤ total(A);
   - (f) 1_J ⊗ A and B ⊗ 1_I commute.
4. **Archives** (1.4, 1.5). Let z be an archive (RestrictionToSynchronizedIntervalsPartII §3.11(c)) with environment E.
   - The menu of main(z) is {p : num(p) ≤ Q_100000000}; the n of main(z) is pencilWidth; the high slot is Good at
     u = QS_200000000.
   - If p is in the menu and 1 ≺ num(p), then Test(E, p).
   - awaken_E : A ↦ A ⊗ 1_EPR(E) and lift_z : A ↦ 1_Spect ⊗ (A ⊗ 1_Pack(E)) are clones.
5. **The low palette** (1.6). δ > 0 and δ^10 = wick. Every slot of the low palette is Good at QS_20000000. If F_low(a),
   then s_low(a) is a slot of the low palette with a, ℓ, t = a, δ, wick². So is s₀ = s_low(wick^8).
6. **Focused places** (2.7(c), (d)). K a number field Galois over ℚ, v : K → ℂ_p, σ ∈ Gal(K/ℚ).
   - (c) If Unram(K, p), then Frob_v·σ = σ·frob(see(v, σ)).
   - (d) see(v, Frob_v·σ) = see(v, σ), for every p.
   - (g), (h) are their internal forms, with asHigh(v, 1, σ) = Frob_v·σ (RestrictionSpacesOfStationsPartII §1.2(b)).
7. **Neutral matrices and cabs** (2.8, 2.9).
   - For I internally finite: BA = 1 with A, B capped by 1 at i makes A neutral at i; neutral matrices are closed under
     products and inverses; Unit(p_i, A) gives neutral at i; Unit(p, A) gives Unit(p, A⁻¹).
   - Ignition of p is closed under 1, products, back, ↑ and ↓. branch(A) ignites p when Unit(p, A_σ) for every σ, and
     vert(A) does when Unit(p, A).
8. **Pilots and lamps** (2.10, 2.11).
   - For s live and A ready, pilot(s, A) is an automorphism of X(s) with map br(s, A). Ready_Y(s, p, m, A) with p in
     the menu and m valid makes fly(s, p, m, m, A) bijective.
   - lamp(w·w′, p) = lamp(w, p)·lamp(w′, p) and lamp(1, p) = 1.
   - (b) If not Ram(p): lamp(w, p)_(v, σ) = lamp(↑(w), p)_(v, asHigh(v, 1, σ)).
   - (e) Given the class of place data, if not Ram(p) and w ignites p: Flies(s, p, m, m, lamp(w, p)) and
     Ready_Y(s, p, m, lamp(w, p)) for every slot s and mode m.
9. **The lens drive** (2.12). On a road (s, t, p) (Pairing(s, t, p, 1), not Ram(p)) and for w igniting p, given the class
   of place data:
   - the beam is bijective, and D is legal;
   - D(w)∘lo = lo∘fly(s, p, canon, canon, lamp(w, p)) and D(w)∘hi = hi∘fly(t, p, canon, canon, lamp(↑(w), p)), and
     likewise with hiOn(s, t, T, p) for T live with t ≤ T;
   - D(w) depends only on the values of w at the focused places over p;
   - D(1) = 1, D(w·w′) = D(w)∘D(w′) and D(back(w)) = D(w)⁻¹.
10. **Tethers** (2.13). Given the class of place data, with s live, p in the menu and not Ram(p):
    - pilots of ready families with Unit(p, A_σ) are tethered to branch(A), and pilots of vert A to vert(A);
    - for a tethered to w at (s, p) and U ≤ X(s): paint(a(U)) = fly(s, p, canon, canon, lamp(w, p))(paint(U));
    - on a road (s, t, p): lo(paint(a(U))) = D(s, t, p, w)(lo(paint(U)));
    - on a road (l, t, p) with t ≤ s: hiOn(l, t, s, p)(paint(a(U))) = D(l, t, p, ↓(w))(hiOn(l, t, s, p)(paint(U))).
11. **Product automorphisms and convoys** (2.14, 2.15).
    - block(f) is legal in all its arguments. It is 1 when every f_i is 1, multiplicative componentwise, and
      block(f)(Π U_i) = Π f_i(U_i).
    - Given the class of place data and (R), meaning no hit of (s, t) has Ram(p):
      - convoy(s, t, ·) is unital, multiplicative and depends only on the values of the cab at the focused places over
        the hits;
      - (g) for a tethered to w at (s, p) for every hit p: poolLow(s, t)(move_a X) = move_(convoy(s, t, w))(poolLow(s, t)(X))
        for every flag X on X(s);
      - (h) for a tethered to w at (t, p) for every hit p, the same holds for poolHigh with convoy(s, t, ↓(w)).
12. **G1, the same without the class of place data.** Items 8(e), 9, 10 and 11 hold with "given the class of place
    data" deleted, and D, car and convoy are defined without it. Route: the class enters only as coherence of local
    families at a prime that is not Ram(p). RestrictionSpacesOfStationsPartIII §1.2(c′) states that coherence with no
    hypothesis (T1, from its §0.14(a)(iii), the inertia criterion). The filed forms stay final targets as filed; each is
    the general form with one more hypothesis (C8).
13. **G2, conjugation of Frobenius elements at an embedding** (new clause 2.7(i)). Let K be any field, p a prime,
    v : K → ℂ_p a ring map, and σ, τ automorphisms of K. Call τ a Frobenius at v if |v(τx) − v(x)^p| < 1 for every
    x ∈ K with |v(x)| ≤ 1 (PressureLawsAndTaggedPacketsPartIII, Conventions).
    - (1) τ is a Frobenius at v if and only if σ⁻¹τσ is a Frobenius at v∘σ.
    - (2) Whether τ is a Frobenius at v depends only on x ↦ |v(x)|, since v(τx) − v(x)^p = v(τx − x^p). So it is the
      same at equivalent embeddings.
    - (3) For K a number field, every Frobenius τ at v has v∘τ equivalent to v (LocalDifferentsThroughEmbeddings §3.9(c)
      at n = p, with §3.5(d)).
    - Filed (c) is (1) and (2) with uniqueness at an unramified prime (PressureLawsAndTaggedPacketsPartIII §3.6(a)).
      Filed (d) is (3) with (b), and it holds for every Frobenius at v, not only the chosen one.
    - Compare Mathlib `IsArithFrobAt.conj` (at an ideal) and IdelicReciprocityCountsAndCyclotomicClassGroups §1.1
      item 3 (at a valuation subring). G2 is their form at an embedding into ℂ_p, with a one-line proof.
14. **G3, row heights along any Cartesian factor** (new clause 1.1(k)). Let K be a number field, S finite and
    x : S → A a Cartesian factor (IndexBoundsOnSubquotients §3.10).
    - rowHt(Inf_x(P)) ≤ rowHt(P).
    - If r ≥ 0 and rowHt(N_s) ≤ r for every s, then rowHt(V_x(N)) ≤ r.
    - Integrality passes to V_x(N) and Inf_x(P) over any field.
    - Proof: row s of τ(V_x(N)) carries row x(s) of τ(N_s) on the fibre of s and 0 elsewhere.
    - Filed 1.1(j) is G3 at the two projections of S × L (IndexBoundsOnSubquotients §3.10(c)). G3 is the number-field
      form of IndexBoundsOnSubquotientsPartII §1.1(c), which has integer entries.

## Suppliers

- **HyperfiniteLengthCategories** (accepted design): 2.5 transfer; 3.6 internal maps, predicates, the dynamic type
  (3.6(d), the tags of 2.9(e)); 3.7(c)–(d) exp and log on ℝˢ, index data; 3.8(b)–(c) testable types are internally
  finite and closed under products; 4.9(c)–(d) laws, plots and pulled-back laws (the law of isomorphisms, filed
  Notation); 4.10, 4.11 legality and its closure rules.
- **HyperfiniteLengthCategoriesPartII** (accepted design): 1.1(a) ≺_g; 1.2(d) moderate at a larger scale; 4.12(a)
  light sets; 5.14(b)–(c) Q_i, QS_i and their order.
- **HyperfiniteLengthCategoriesPartIII** (accepted design): 1.2 signatures and block(f); 3.12(a)–(b) maps and images;
  3.13(a), (c) bijectivity and isomorphisms; 4.15(a)–(f) hyperfinite products, tuples, blocks, diag (C6).
- **HyperfiniteLengthCategoriesPartIV** (accepted design): 1.3(a) cutwise maps; 1.4(e) moves of flags.
- **RestrictionSpacesOfStations** (#9131): 1.1(a) rowHt; 1.2(a)–(c) clearing and prices; 1.5(a) station fields,
  unnormalised ht, price, total, Full, Ram; 1.6(a) Good; 1.7(c) roofs and lightness.
- **RestrictionSpacesOfStationsPartII** (#9230): 1.1 live slots; 1.2(a)–(c) branch and local families, vert, atPrime,
  vertical, priceB, CheapB, OkLocal, IntegralAt, asHigh; 1.6 modes and canon; 2.7 printings and their legality;
  3.9 (6); 3.10 (8); 3.11 (2), (12), (14), (15); 3.15 (1), (12); 3.16(a) factories.
- **RestrictionSpacesOfStationsPartIII** (#9112): 1.2(a) atPrime, vertical, OkLocal; 1.2(c), and 1.2(c′) for G1.
- **RestrictionToSynchronizedIntervals** (#9486): 4.12(c) stations.
- **RestrictionToSynchronizedIntervalsPartII** (board package, ORDER 656):
  - 1.2(b) expU, expJ; 1.3(c) job(E), masterN, master;
  - 2.7(d) Actor, Active; 3.8(a) field(E);
  - 3.9(a)–(d) the camp, menu, wick, stamp, the high slot, EPR, Pack;
  - 3.10(a)–(c) filings and lanes; 3.11(a), (c) archives and main(z).
- **EllipticCurveEnvironments** (#9292): 4.12 bases (𝔅, C, p ≤ C on 𝔅); 4.13(c) environments, jobs, test primes.
- **LocalDifferentsThroughEmbeddings** (#9539):
  - 3.5(a), (d) places, integrality at finite places;
  - 3.8(b) the class of place data, items 4–6, with its Remark; 3.8(g) the class holds (G1, second route);
  - 3.9(a)–(c) centres, equivalence of embeddings, the residue criterion.
- **PressureLawsAndTaggedPacketsPartIII** (#8415): Conventions (Frobenius at v, Frob_v, Unram); 3.6(a) existence, and
  uniqueness at an unramified prime.
- **IndexBoundsOnSubquotients** (board design, triage only): 3.10(c) the projections as factors; 3.11(a), (b), (d),
  (f) laws of V_x and Inf_x; 3.14(a) internal factors and Mat(S).
- **IndexBoundsOnSubquotientsPartII** (board design, triage only): 1.1(b)–(c) integer heights and the two bounds along
  a factor; 1.2(c) the internal integer height.
- **SlotBundlesOfStations** (board design, triage only): 3.14(c) home and paint; 3.14(d) specialisations between
  homes.
- **InternalWeakCurves** (board design, triage only): 1.3 (1), (6) bundles as legal elements; 2.10(d) images under
  specialising maps; 3.13 graded implies sound.
- **InternalWeakCurvesPartII** (board design, triage only): 2.12 the station curve is graded.
- **HorizontalLengthAndPrimeStencils** (board design, triage only): 1.1(c) sides, hits, L_p, H_p.
- **HorizontalLengthAndPrimeStencilsPartII** (board design, triage only): 1.1 lens crossings; 3.2 lensLow_p and
  lensHigh_p.
- **InterpolationByReferenceFlags** (board design, triage only): 4.15 hits and pool crossings; 4.16(a) the pool,
  poolLow, poolHigh and their cut formulas (4.16(a)(2)).
- **Mathlib** (pinned; each name checked at the pin): `Matrix.blockDiagonal` with `_apply`, `_map`, `_zero`,
  `_diagonal`, `_one`, `_add`, `_mul`; `Matrix.blockDiagonalRingHom`; `Matrix.comp`, `Matrix.compRingEquiv`;
  `Matrix.kronecker`, `Matrix.kronecker_one`, `Matrix.one_kronecker`; `Matrix.GeneralLinearGroup`;
  `Matrix.mulVec_injective_iff_isUnit`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.nonsing_inv_mul`,
  `Matrix.inv_eq_left_inv`; `Matrix.linfty_opNorm_blockDiagonal`; `AlgHom`; `IsUltrametricDist.norm_add_le_max`,
  `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg` (additive forms of `norm_mul_le_max` and
  `norm_prod_le_of_forall_le_of_nonneg`); `IsArithFrobAt.conj`; `PadicComplex`; `NumberField.discr`.
- **Tau Ceti** (pinned): nothing used. I searched for Frobenius elements at embeddings into ℂ_p and for block-diagonal
  height bounds and found none.
- **Additions.** None. The filing asks no supplier for an addition. G2 and G3 are general statements about objects that
  PressureLawsAndTaggedPacketsPartIII and IndexBoundsOnSubquotientsPartII own, and neither roadmap states them. Neither
  supplier is on main, so they stay own clauses here (2.7(i), 1.1(k)) with a sentence saying where they would belong.

## Consumers

Fourteen open board targets cite this part, by filed id (they abbreviate it "Part I" inside the family and "SVR I"
outside it). Their designs translate by C1.
- SimultaneousVerticalRestrictionPartII (#46287): §§1(2), 2(2), 4(a)–(d) and the definition of Test, 6(1)–(3), 6(a)–(b).
- SimultaneousVerticalRestrictionPartIII (#46491): §6, 6(5), 6(b).
- SimultaneousVerticalRestrictionPartIV (#46554): §§2(2); 3 (C1), (C3), (C6), (a)(ii), (c)(iii), (c)(iv), (d);
  6(1)–(3), (b), (e); 8(4), 8(b)(ii), 8(d)(iii); 9(3), 9(4); 10(1), 10(3), 10(c); 13(b); 15(2), 15(g), 15(h).
- SimultaneousTranslatedFlags (#46270): §§1 (Definitions (1), (2)), 1(a), 1(j), 2 (Definitions (1), (2)).
- SimultaneousTranslatedFlagsPartII (#46360): §§3(c)(v), 5 (Definition (1)), 5(a).
- SimultaneousTranslatedFlagsPartIII (#46405): §§1 (Definition (1)), 1(e), 1(g), 2 (Definitions (1), (2)), 2(f).
- SimultaneousTranslatedFlagsPartIV (#46449): names this roadmap only.
- SimultaneousTranslatedFlagsPartVI (#46808): §6 (Definitions (2), (3)), 6(b).
- LiftedTorsionGridInterpolationPartIII (#46830): §7 (equivalence of embeddings), 7(a).
- CalibrationOfShiftedHeightPartII (#47029): §§2 (Definition (3)), 2(c)–(e), 4(b), 10(a)–(c), 10(e).
- FrobeniusShearsOnGridsPartIV (#47125): §§1–5, 3(d), 7, 8(b), 8(c).
- FrobeniusShearsOnGridsPartVI (#47367): §§1, 3, 3(b), 4, 5, 6, 6(a), 8(b), 8(d), 10(a), 10(c).
- GaugeChangeByExchangePartIII (#47618): §§4, 4(b), 7, 7(a), 7(c), 10, 10(a).
- PresentationsOfRampStatesPartIII (#47658): §§3, 3(d), 4, 5(a).

All of these but SVR II–IV are only filed targets, so write "is planned to cite" (C12). The end goals named in the
filing, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, are reached through Parts II–IV and are named only.

G1 removes the class of place data from this part's items only. Several consumers also use the class for statements of
their own: SVR II's bound on diff(p) and its fixture, and GaugeChangeByExchangePartIII §§1, 3–5. Those keep the
hypothesis, or discharge it by LocalDifferentsThroughEmbeddings §3.8(g). Where a consumer uses the class only through
this part's 2.11–2.15 (for instance SVR IV §1(c)–(d) on short units), its design may cite G1 and drop it.

## Sources

| Key | Work | Locators | Licence, status |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, December 19, 2026 edition (M1); openai/math at commit 25d68c0, `preprints/…/paper.pdf` | Section 3.3.1.5, the remote interval (p. 37); the paragraph before Definition 4.12 and Definition 4.13 (p. 122); Theorem 4.14 (p. 123); Section 5.2.1 (p. 316); Definition 5.11 and Proposition 5.12 (p. 317) | author-page (Apache-2.0 repository of the authors), certified |
| OAI26lib | OpenAI, the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0 | the fifteen restated files: Pas/Block/{Bundle, Inside}, Archive/{Clones, Lane, Lift, Palette}, Crystal/{Iris, Neutral, Cab, Headlight, Ride, Tether, Fleet, Convoy}, Pas/Cockpit/Pilot; located only: Square/{RowHt, RowPrice}, Rectangle/Manifest, HX/{Iso, PiMap}, Pool/{Hits, Flags}, Square/STA/Paint, EllipticRank/Down/Lit | author-page, certified |

Both are recorded in `packages/SimultaneousVerticalRestriction/sources.toml`, which has 0 problems under
`sources check`. Every text the design needs was read legally, and nothing is requested. M1 is machine-written and
unrefereed. It is a comparison only (C2), and no route rests on it. No book or paper beyond these is cited, as filed.
G2 and G3 need none: they are one-line arguments from the definitions.

## Risks

- **R1. Merge order.**
  - Eight suppliers have only triage briefs and no place in ORDER.txt: IndexBoundsOnSubquotients and its PartII,
    SlotBundlesOfStations, InternalWeakCurves and its PartII, HorizontalLengthAndPrimeStencils and its PartII, and
    InterpolationByReferenceFlags.
  - This roadmap can enter the merge order only after them.
  - Layer 1 depends on the first two only. Layer 2 needs SlotBundlesOfStations and InternalWeakCurves I–II at 2.13, and
    HorizontalLengthAndPrimeStencils I–II and InterpolationByReferenceFlags at 2.15. 2.7–2.12 and 2.14 need only
    suppliers that are open PRs or accepted designs.
  - None of the suppliers cites this part, so there is no cycle.
- **R2. A thin acceptance test.** Nothing internal is statable at the pins: internal types, stations, pages and pools
  live only in board designs and open PRs, not in Mathlib or Tau Ceti. `Suggested.lean` states the four items of C11.
  If a gate refuses the restated rowHt as a duplicate of RestrictionSpacesOfStations' definition, cite that
  definition in the docstring and keep it token for token.
- **R3. G1 rests on an open head.** RestrictionSpacesOfStationsPartIII §1.2(c′) and its §0.14(a)(iii) are T1 at the
  head of #9112. LocalDifferentsThroughEmbeddings §3.8(g) is T1 at the head of #9539. If a revision drops both, the
  filed forms (given the class) remain the final targets and G1 lapses.
- **R4. Supplier ids can move.** The board-design suppliers may renumber when designed.
  HorizontalLengthAndPrimeStencilsPartII already uses N.m ids, InternalWeakCurvesPartII may fall back to 2.6, and the
  HLC III block map sits in three places (C6). Check each cited id against the supplier's design or head at design time.
- **R5. Choice in the Lean.** Focused places (focusEmb), frob and Frob_v are chosen data. The README defines them as
  the library does. `Suggested.lean` avoids them (C11). G2 and the choice-free form of 2.7(c) carry the mathematical
  content.
- **R6. Source quality.** M1 and the library are machine-written and unrefereed. Every route here goes through the
  cited roadmaps and Mathlib. The 205 filed library locators all land on their declarations at commit 25d68c0.
