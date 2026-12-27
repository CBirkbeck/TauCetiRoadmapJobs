Verdict: part-ii
Name: GaugeChangeByExchangePartIII
Base: GaugeChangeByExchange
Owner: none

# Gauge change by exchange, Part III: Frobenius steps on local families, actions of integral local families on hot objects and their quotients by p^e, and the equivariance of the vertical lens

Filed as board issue #47618. The filed text (`packages/GaugeChangeByExchangePartIII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the corrections and conventions C1–C10 and the general targets G1–G3 below. The report
(`reports/TARGET-GaugeChangeByExchangePartIII.md`) records the searches and the checks of the filed
mathematics. I checked every route against the collection's Lean, and none is false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | GaugeChangeByExchange | triage merged (board PR #48065); DESIGN #48066 blocked |
| II | GaugeChangeByExchangePartII | target #47576, claimed, no brief yet; the vertical lens Λ_i of a slot at a prime |
| III | this roadmap | target #47618 |

**Why `part-ii`.** The filing is the third part of one family, under one Scope sentence. It continues
Parts I and II in their direction and uses their objects:
- f_*F and its laws (Part I 1.1(a), (b));
- the station setting (the head of Part I 3.11);
- the reduction red_(s,p,m) of a flag (Part I 4.13);
- the vertical lens Λ_e, its projection π_e and the lens VL_e(F) of a flag (Part II, filed §§2(a), (b),
  5(a)).

The part adds three things:
- the Frobenius steps that reindex local families;
- the actions of integral local families on hot objects, with the quotient by the range of p^e on which
  p^e acts as zero;
- the exact equivariance VL_e(move_(α(s)) F) = move_b(VL_e(F)) for compatible pairs of families of
  automorphisms. This is the statement Part II's lens was built for.

The base is Part I, as the family's convention has it for later parts: the TwistedBundles and
ClippedMotionOfFlags Parts III were triaged part-ii on Part I. Part II is a second, earlier supplier
inside the family. The design must follow both in the merge order.

**No merge, not a duplicate.** I compared the target object by object with every open target and design
on the board, with main, with the open roadmap pull requests, with the board's packages and with the
pinned Mathlib and Tau Ceti (report, §§2–4).
- *The collection's files are restated nowhere else.* No roadmap, pull request, package or board issue
  restates Pas/Rhythm/Tag or Pas/Cockpit/{Tint, Table, Deck, Depth, Hot, Across, Land, Taxi, Caravan}.
  The other Cockpit files have other owners: Pas/Cockpit/Pilot (SimultaneousVerticalRestriction 2.10),
  and Hawser, Manifest, Archive, Trio and Cold (CalibrationOfShiftedHeightPartII). The
  CalibrationOfShiftedHeightPartII brief already names this target as a consumer that restates "other
  files of the same folder", and calls b_D "another construction" than its hot datum.
- *Nearest neighbours own neighbouring objects, which this part cites:*
  - SimultaneousVerticalRestriction 2.7 (focused places, and the conjugation law for Frobenius elements
    at an embedding, its G2 = 2.7(i)) and 2.10 (pilots);
  - SimultaneousTranslatedFlagsPartIV 1.1–2.7 (Galois families, gl_T, loc_T, landings);
  - CalibrationOfShiftedHeightPartII 1.1–1.5 (integer inflation, cold datum b_z(s), tuned triples,
    g_s, m_s, y_s);
  - IndexBoundsOnSubquotientsPartII 1.2–2.7 (representation data, synthetic shifts, glides);
  - RestrictionSpacesOfStationsPartII §1.2 (local families, OkLocal, asHigh) and its pages;
  - InterpolationAtRetainedPlacesPartIII §2.4(a) (links).
  None of them has the reindexing A^[j] for every j ∈ ℤˢ, actions of the ring of integral local
  families on an object of H, induced actions on quotients, congruences modulo p^e acting equally, b_D
  built from an action, the action D_d at a landing with its quotient D_(d,e), motions that commute with
  slot intertwiners, or compatible pairs (α, β).
- *Special cases elsewhere are compared, not merged.* SpecializationToCommonQuotientsPartII 2.5
  (filed §2(e)) defines partner(p, A) with partner(p, A)_(v,σ) = A(Frob_v⁻¹·σ). That family is
  atPrime(p, A)^[1] in the notation of 1.3(c), and its integrality clause is 1.3(d) at j = 1 (C7).
  ObstructionToMixingPartII 1.1 has "actions of a stock", by scalars and gates. That is another object,
  a homonym (C5).
- *The libraries.* Pinned Mathlib and Tau Ceti have arithmetic Frobenius elements at ideals, their
  comparison with absolute values, unramified uniqueness and conjugation (Classification of 1.1). They
  also have divisibility in a valuation ring read off the valuation (`Valuation.Integers.dvd_iff_le`),
  and modules over R ⧸ I on M ⧸ I • ⊤ (`isTorsionBySet_quotient_ideal_smul`). They have no length
  categories, stations or local families. Searches are in the report, §4.

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention, the same as Part I's C1, is "item L.k = filed §k, with
  clause letters and numbers kept". Future parts will cite this one by filed §k(x).
  - Layer 1 (Frobenius steps, reduction modulo p^e, integral local families): 1.1–1.3.
  - Layer 2 (actions of integral local families and congruences modulo p^e): 2.4–2.5.
  - Layer 3 (representation data, slot intertwiners, the action at a landing): 3.6–3.8.
  - Layer 4 (motions and the equivariance of the vertical lens): 4.9–4.10.
  - So filed §1(e) is 1.1(e), §5(c) is 2.5(c), §6(e) is 3.6(e), §8(d) is 3.8(d), §9(d)(6) is 4.9(d)(6)
    and §10(e)(3) is 4.10(e)(3).
  - Filed §11 (comparison with M1, no statement) becomes a closing section "Relation to the
    manuscript", with items (a)–(d), no status and no lines of needs. If a check asks for an id, it is
    5.11.
  - New items take ids that collide with no filed one. G1 is 1.1(f), G2 is section 0.12 of a Layer 0
    (if a check refuses a Layer 0, clause 2.4(h)), and G3 is 1.2(d).
  - Name each layer by its mathematics, never "Layer 1 (§§1–3)". The Conventions carry the table
    filed §k ↦ L.k once.
- **C2. Supplier ids.** Write the supplier's own id where the filing has a family short form. Each
  listed clause exists, with the content the filed route uses, on main, at the open heads or in the
  board's designs and briefs (report, §3).

  | Filed | Cite as |
  | --- | --- |
  | Part I §1(a), (b); head of §11; §13 | GaugeChangeByExchange 1.1(a), (b); the head of 3.11; 4.13 |
  | Part II §§2(a), (b), 5(a); §6(a) | GaugeChangeByExchangePartII 1.2(a), (b), 3.5(a) (expected under C1, since Part II's brief is not written; recheck); its relation section (a) |
  | HLC I §§5, 9(b)–(d), 10(b), (c), 11(a), (b) | HyperfiniteLengthCategories 2.5, 4.9(b)–(d), 4.10(b), (c), 4.11(a), (b) |
  | HLC II §§2(c), (d), 14(b), (c) | HyperfiniteLengthCategoriesPartII 1.2(c), (d), 5.14(b), (c) |
  | HLC III §§11(a), 12(a), (b), 13(a)–(c), 14(a) | HyperfiniteLengthCategoriesPartIII 3.11(a), 3.12(a), (b), 3.13(a)–(c), 3.14(a) |
  | HLC IV §§2–4, 4(e) | HyperfiniteLengthCategoriesPartIV 1.2–1.4, 1.4(e) |
  | IRP III §4(a) | InterpolationAtRetainedPlacesPartIII §2.4(a) |
  | RSS I §§5(a), 7(b)–(d) | RestrictionSpacesOfStations §§1.5(a), 1.7(b)–(d) |
  | RSS II §§1(a)–(c), 2(a)–(c), 4(a), 6(a), 7, 9, 10, 11 | RestrictionSpacesOfStationsPartII §§1.1(a)–(c), 1.2(a)–(c), 1.4(a), 1.6(a), 2.7, 3.9, 3.10, 3.11 |
  | RSS III §§2(a), 4(b) | RestrictionSpacesOfStationsPartIII §§1.2(a), 1.4(b) |
  | RSS V §16(b) | RestrictionSpacesOfStationsPartV §3.16(b) |
  | RSI II §§10(a), 11(c) | RestrictionToSynchronizedIntervalsPartII 3.10(a), 3.11(c) |
  | SVR I §§4, 4(b), 7, 7(a), (c), 10, 10(a), (c), Definition (3) | SimultaneousVerticalRestriction 1.4, 1.4(b), 2.7, 2.7(a), (c), 2.10, 2.10(a), (c), 2.10 Definition (3); and 2.7(i) for C6 |
  | STF IV §§1–7 with their clauses | SimultaneousTranslatedFlagsPartIV 1.1–1.4, 2.5–2.7 with the same letters (so §5(f) is 2.5(f), §7(c) is 2.7(c)) |
  | IBS I §§10, 14(a) | IndexBoundsOnSubquotients 3.10, 3.14(a) |
  | IBS II §§2–7, 4(a), (c), (d), 5(b), 6(a), 7(a), (c) | IndexBoundsOnSubquotientsPartII 1.2–1.4, 2.5–2.7, 1.4(a), (c), (d), 2.5(b), 2.6(a), 2.7(a), (c) |
  | CSH II §§1(a)–(d), 2, 2(e), 2 Definitions, 4, 4(b), 4(d), 4 Definition, 5 | CalibrationOfShiftedHeightPartII 1.1(a)–(d), 1.2, 1.2(e), 1.2 Definitions, 1.4, 1.4(b), 1.4(d), 1.4 Definition, 1.5 |
  | HPS I §3(a), (b) | HorizontalLengthAndPrimeStencils 3.3(a), (b) |
  | SBS §14(c), (d) | SlotBundlesOfStations 3.14(c), (d) |
  | IWC I §§10, 10(b)–(d), 13 | InternalWeakCurves 2.10, 2.10(b)–(d), 3.13 |
  | IWC II §12 | InternalWeakCurvesPartII 2.12 |
  | RFL I §4(b), (c) | InterpolationByReferenceFlags 1.4(b), (c) |
  | LDE I §§5(a), (d), 8(b), 9(a), (b) | LocalDifferentsThroughEmbeddings §§3.5(a), (d), 3.8(b), 3.9(a), (b); and §3.8(g) for G1 |
  | PL III §6(a) | PressureLawsAndTaggedPacketsPartIII §3.6(a); the definitions of a Frobenius at v, Frob_v and Unram are its Conventions |
  | RankAndOrderOfVanishing §5 | RankAndOrderOfVanishing §4.1, as P(1/2) (C4) |
  | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1(1)–(3) | the same, in comparison prose only |

- **C3. Citation form at the time of triage.** On 2026-12-27 these suppliers have open roadmap pull
  requests and are cited with the section sign: RestrictionSpacesOfStations (#9131), its PartII (#9230),
  PartIII (#9112) and PartV (#9182), InterpolationAtRetainedPlacesPartIII (#9349),
  PressureLawsAndTaggedPacketsPartIII (#8415), LocalDifferentsThroughEmbeddings (#9539) and
  RankAndOrderOfVanishing (#7620).
  - Every other supplier is a board package only. Cite those in the bare form (`InternalWeakCurves
    2.10`) on every line of needs and in every Dependencies paragraph:
    - GaugeChangeByExchange and its PartII;
    - HyperfiniteLengthCategories and its Parts II–IV;
    - RestrictionToSynchronizedIntervalsPartII (in ORDER at 656, no pull request);
    - SimultaneousVerticalRestriction and SimultaneousTranslatedFlagsPartIV;
    - IndexBoundsOnSubquotients and its PartII;
    - CalibrationOfShiftedHeightPartII and HorizontalLengthAndPrimeStencils;
    - SlotBundlesOfStations, InternalWeakCurves and its PartII, and InterpolationByReferenceFlags.
  - Pick one form per supplier and never mix the two in a README. Never put the italic needs marker,
    followed by signed board-only examples, in a Conventions bullet. Recheck each round, since supplier
    pull requests open.
- **C4. The estimate P is P(1/2).** The filing says an archive "includes its filing's proof of the
  prime-count estimate P (RSI II §10(a); RankAndOrderOfVanishing §5)". Write P(1/2) of
  RankAndOrderOfVanishing §4.1 carried in z (RestrictionToSynchronizedIntervalsPartII 3.10(a)), as Part
  I's C4 and CalibrationOfShiftedHeightPartII's C6 fix it. Never write bare P, and never write
  "RankAndOrderOfVanishing §5". No route of this part uses P(1/2) beyond carrying it.
- **C5. One symbol, one meaning.** The filing reuses letters and words. Fix each once in the
  Conventions, with the filed letter mentioned.
  - *v* is an embedding of K at p (Layer 1), and *u, v* are also Galois families (3.6(d), 3.7(b)).
    3.6(d) uses both at once (Unram at v, families u, v). Rename the families (e.g. u, u′).
  - *t* is the Frobenius step t_(v,j) (1.1, 1.3), the slot t ≤ s (3.7, 3.8(c)) and the target slot of
    a slot intertwiner. Rename the step (e.g. tag_j, the Lean's name, or β_j).
  - *D* is an action (Layer 2 on) and the relative rank D(U, U′) of HyperfiniteLengthCategoriesPartIII
    3.9(c), which Part II writes beside its lens. D_d and D_(d,e) are actions. Write the relative rank
    as leak(U, U′), or give the action another letter.
  - *d* is a landing (3.8–4.10) and the station scale d_z. *e* is a depth in ℕˢ and the exponent in
    1.2 (e ∈ ℕ). *K* is the field K and the range K = range powY(s, p, m, e) of 3.8(d). Write the
    latter K_e, as Part II writes K_i.
  - *S* is the operator of an action, and the slot bundle S(s, x, M) of SlotBundlesOfStations 3.13.
    *b* is the datum b_D, the automorphism b = β(p, Λ_e, D_(d,e)) of 4.10(d), and the cold datum
    b_z(s) of CalibrationOfShiftedHeightPartII. *ρ* is the first map of b_D and the family ρ_T(k).
    *π* is π_e of Part II and π_T(k). *w* is an embedding (1.1–1.2) and the map w_D (3.6(d)).
  - *g* is a scale, the map g : Y → Z of 2.4(e), and g_D(k), g_s(k). *m* is a mode and m_D(k),
    m_s(k). *x* is an element of K and a Cartesian factor of Spect. *P, Q* are matrices in Mat(Spect),
    the paint P(U) of Part II, the ideal Q = 𝔭_v of the Classification of 1.1, and the constants
    Q_n. *α* is a slot family (4.10) and a single automorphism (4.9).
  - *δ_e* (the action of p^e) is not δ = 1/Q_100000 of CalibrationOfShiftedHeightPartII 3.10.
  - *Words.*
    - *action*: an action at p on X (2.4(a)) is not the action T of a level
      (SimultaneousTranslatedFlagsPartIV 1.1), an action of a stock (ObstructionToMixingPartII 1.1), a
      rolling action (RestrictionSpacesOfStations), a diagonal action
      (IndexBoundsOnSubquotientsPartII) or the radial action of HorizontalLengthAndPrimeStencilsPartII.
    - *tuned*: a tuned triple (CalibrationOfShiftedHeightPartII 1.4) is not a tuned pair
      (IndexBoundsOnSubquotientsPartII 2.7).
    - *compatible*: a compatible pair (α, β) (4.10(b)) is not "compatible with" a datum
      (CalibrationOfShiftedHeightPartII 1.4 Definition), which 3.6(d) also uses.
    - *lens*: the vertical lens Λ_e is not the two-slot node Lens(s, t, p) of
      RestrictionSpacesOfStationsPartII §2.7, as Part II says.
    - *invariant*: "D-invariant" (2.4(f)) is the Lean's Closed, not "stable at (s, g)"
      (HorizontalLengthAndPrimeStencils 3.3(a)).
    - *natural*: natural families (4.10(b)) are compared with Mathlib `CategoryTheory.NatTrans`
      only. No functor is built.
    - *integral*: here "integral" means OkLocal for local families, IntegralAt for matrices
      (RestrictionSpacesOfStationsPartII §1.2(b)), and membership in O_w in 1.2.
- **C6. Frobenius at an embedding is cited, not redefined or re-proved.**
  - A Frobenius at v, the chosen Frob_v and Unram(K, p) are the definitions of the Conventions of
    PressureLawsAndTaggedPacketsPartIII. 1.1(a) defines only v∘σ and the step t_(v,j)(σ) =
    Frob_v^(−j)·σ, and cites the rest. Equivalence of embeddings is equality of absolute values on K,
    which LocalDifferentsThroughEmbeddings §3.9(b) shows is equality of centres. SVR's representative
    is not needed (next bullet).
  - 1.1(d), first assertion: SimultaneousVerticalRestriction 2.7(i)(2) (being a Frobenius depends only
    on |v(·)|) with uniqueness under Unram (PressureLawsAndTaggedPacketsPartIII §3.6(a)).
  - 1.1(d), second assertion: SimultaneousVerticalRestriction 2.7(i)(1) (σ⁻¹τσ is a Frobenius at v∘σ
    whenever τ is one at v) with the same uniqueness. This is the route of the Lean's frob_vertical. The
    filed route through the fixed representative of the class of v∘σ (SVR filed §7(a), (c)) is a
    detour. Keep it at most as a remark.
  - 1.1(c) at k = 1 for every Frobenius is SimultaneousVerticalRestriction 2.7(i)(3). Powers follow by
    the filed induction.
  - SimultaneousVerticalRestriction 2.7(c) is the same conjugation read at the focused place; say so in
    one sentence.
- **C7. What is restated, what is cited.**
  - 1.3(a): OkLocal contains 1 and is closed under sums and products by
    RestrictionSpacesOfStationsPartV §3.16(b), and vertical(p, ·) preserves the ring operations with
    OkLocal(vertical(p, A)) ⟺ IntegralAt(p, A) by RestrictionSpacesOfStationsPartIII §1.2(a). This part
    states only 0, negatives, differences and the subring statement.
  - 1.3(c): reindexing is new here and general. SpecializationToCommonQuotientsPartII 2.5's partner(p,
    A) is atPrime(p, A)^[1], and its OkLocal clause is 1.3(d) at j = 1. Say so in a comparison
    sentence. It is no dependency, since that part is a supplier of Part I and needs nothing here.
  - 2.4(e): right cancellation by a surjection is a one-line law of HyperfiniteLengthCategoriesPartIII
    3.12(a), 3.13(a), stated here as filed (the Lean's right_epi).
  - 3.8(d) at m = canon is Part II's lens. Λ_e, π_e and K_e are cited from Part II. 3.8(d) adds the
    induced action and its annihilation, for every landing mode m.
  - The filed "Comparison (deduced)" paragraphs (1.1, 1.2(a), 1.3(b)) stay comparisons with the pinned
    declarations (C8). They assert no identification beyond what the cited declarations state.
- **C8. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page. Printed pages equal page
    positions. The pages are:
    - Definition 4.12, p. 122 (filed §11(a));
    - the sentence on the high branch σϕ belonging to a low branch, p. 343 (§11(b));
    - the comparison of hinges, with digit layers identified by powers of p and moved cuts staying
      stable, p. 363 (§11(c), (d));
    - the end of the proof of Proposition 6.10, grading the lens into digit layers, p. 372 (the
      proposition is stated on p. 359) (§11(d));
    - the kernel of restriction on the lens invariant under the permitted local matrices, p. 383
      (§11(d)).
  - The filed "l." numbers are lines of the filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and declaration
    name: tag, frob_pow_norm, same_tag, SamePrime.frob, frob_vertical, inv_tag_step; tin, tinIdeal,
    Tint, clip, clipMat, clipMat_eq; OkLocal.neg, UnitLocal, retag, OkLocal.retag; Deck, spin_zero,
    spin_bijective, unit, depth, retag, Link, Link.cancel, Closed, down, quo; MatchDepth, MatchTint,
    Deck.spin_congr, Deck.spin_clip; helm, wind, trio, retag_tuned; Across, CabinLink; Landing.deck,
    vlDeck, link_vl, vl_depth; Neat, Neat.stable, Landing.Taxi, taxi_*; Convoy, Caravan,
    Caravan.engrave; and so on. File:line pairs are not used.
  - The pinned names of the filed Source lines exist under those names, checked at the pins:
    - Mathlib: `IsArithFrobAt`, `IsArithFrobAt.conj`, `Algebra.IsUnramifiedAt`,
      `NumberField.not_dvd_discr_iff_forall_liesOver`, `zpow_add`, `mul_inv_rev`,
      `Function.Surjective.injective_comp_right`, `Matrix.instIsStablyFiniteRingOfCommSemiring`,
      `mul_eq_one_comm`, `Function.Semiconj`;
    - Tau Ceti: `AbsoluteValue.isArithFrobAt_iff_forall_apply_smul_sub_pow_lt_one`,
      `IsArithFrobAt.eq_of_isUnramifiedAt`, `NumberField.exists_isArithFrobAt_int_of_liesOver`,
      `Ideal.isArithFrobAt_pointwise_smul_iff_eq_conj`, `AbsoluteValue.valuationSubring`,
      `AbsoluteValue.mem_valuationSubring_iff`, `AbsoluteValue.valuationSubring_comp`.
- **C9. Statuses.** Keep the filed statuses:
  - 1.1 definitions, T1, with (c)–(e) given the class (G1 removes it);
  - 1.2 definitions, T1;
  - 1.3 T1, with (d) given the class;
  - 2.4 T1, with (d) and the reindexing of (e) given the class;
  - 2.5 definitions, T1;
  - 3.6 T1, with (g) given the class;
  - 3.7 and 3.8 T1;
  - 4.9 T1, where (c) rests on InternalWeakCurvesPartII 2.12 and InterpolationByReferenceFlags 1.4(c)
    at their statuses, and (d) rests on the former through (c);
  - 4.10 T1, where (b), (d) and (e) rest on those only through 4.9(c), and the reindexing clause of (b)
    is given the class.
  - A cited statement keeps its owner's status. The Lean takes the class as an instance argument
    (`[PlaceAPI]` in Tag.lean and in the reindexing declarations of Deck, Hot and Caravan). Say so once.
- **C10. Suggested.lean.** The carriers of Layers 2–4 come from board roadmaps and are not in the
  pinned Mathlib or Tau Ceti. These carriers are ℝˢ, length categories, stations, archives, local
  families at an internal prime, H, flags and landings. Those headlines cannot be stated at the pins.
  What can be stated:
  - 1.1(e) in the G1 form (no class, Unram as `¬ (p : ℤ) ∣ NumberField.discr K`), 1.1(c) and G1's
    1.1(f). They are stated on `PadicComplex p` with the simple definitions IsFrobeniusAt and
    frobeniusAt, restated token for token from PressureLawsAndTaggedPacketsPartIII's `Suggested.lean`
    as LocalDifferentsThroughEmbeddings does, so that the file elaborates against the pins alone.
  - G3 (1.2(d)) and the filed comparison of 1.2(a), with Tau Ceti's `AbsoluteValue.valuationSubring`.

  Each is stated with `sorry`. The file imports only the Mathlib and Tau Ceti modules these need. The
  README says why nothing else is stated, and that G2's module analogue is Mathlib already (G2,
  Comparison).

## Scope

**What this part owns.** Four layers as filed (C1), a Layer 0 for G2, and the closing comparison.
0. *Ring actions on an object of a length category* (0.12, G2).
1. *Frobenius steps, reduction modulo p^e and integral local families* (1.1–1.3).
   - 1.1: v∘σ, the steps t_(v,j) and their group laws. Norm invariance under powers of Frob_v,
     invariance of Frob under equivalence and conjugation (cited per C6), and the inverse branch step
     (headline). G1.
   - 1.2: O_w, I_(w,e), R_(w,e) and the reduction extended by zero, on elements and matrices; the
     comparison I_(w,e) = p^e·O_w; G3.
   - 1.3: integral local families as a subring, integral units, the reindexing A^[j] with its laws,
     and preservation of integrality and of integral units by reindexing.
2. *Actions of integral local families and congruences modulo p^e* (2.4–2.5).
   - 2.4: actions D at p on objects of H (six fields), S^×, δ_e, reindexed actions D^[j],
     intertwiners, invariant subobjects and induced actions D_f, D/U.
   - 2.5: congruence in norm and equal reductions at depth e, the factorisation A − B =
     vertical(p, powMat(p, e))·C, and the two headlines S(A) = S(B) when δ_e = 0.
3. *Representation data, slot intertwiners and the action at a landing* (3.6–3.8).
   - 3.6: Θ_p, b_D, w_D and the tuned triple (g_D, m_D, y_D) (headline); its reindexing.
   - 3.7: linked automorphisms, intertwiners of actions and of slots, and the Cheap bound.
   - 3.8: D_d at a landing, w at a landing, intertwining by resY and radY, and the annihilation of p^e
     on Y/K_e (headline).
4. *Motions and the equivariance of the vertical lens* (4.9–4.10).
   - 4.9: automorphisms commuting with the slot intertwiners, stability under motion (headline),
     specialization at a landing and its examples.
   - 4.10: images of moved flags, natural families on actions, compatible pairs, and the equivariance
     on the vertical lens (headline) with its examples.
5. *Relation to the manuscript* (filed §11, items (a)–(d); C8).

**What it leaves to others** (cited, never restated; ids by C2):
- Frobenius at v, Frob_v, Unram: PressureLawsAndTaggedPacketsPartIII Conventions, §3.6(a); conjugation
  of Frobenius elements at embeddings: SimultaneousVerticalRestriction 2.7(i); the class of place data
  and its proof: LocalDifferentsThroughEmbeddings §3.8(b), (g); centres: §3.9.
- local families, OkLocal, IntegralAt, vertical, atPrime, scalar, powMat, asHigh, Cheap, CheapB,
  modes, X(s), Y(s, p, m), br, ver, fly, Flies, brY, verY, resY, radY, powY and the cold, flight and
  hot pages: RestrictionSpacesOfStationsPartII; the laws of vertical(p, ·) and of br and ver:
  RestrictionSpacesOfStationsPartIII §§1.2, 1.4; OkLocal closure: RestrictionSpacesOfStationsPartV
  §3.16(b).
- archives, E, Spect, Rest, main(z), Test(E, p), P(1/2): RestrictionToSynchronizedIntervalsPartII
  3.10–3.11, SimultaneousVerticalRestriction 1.4, RankAndOrderOfVanishing §4.1; pilots:
  SimultaneousVerticalRestriction 2.10.
- Galois families, B_T, V_T, ρ_T, μ_T, π_T, unif, safety, units over p, gl_T, loc_T, landings:
  SimultaneousTranslatedFlagsPartIV; Mat(Spect), ranges, representation data, synthetic shifts,
  glides: IndexBoundsOnSubquotients and its PartII; E_Rest, b_z(s), tuned triples, g_s, m_s, y_s,
  φ_s, γ_s: CalibrationOfShiftedHeightPartII.
- End(X), Aut(X), images, kernels, quotients, factorisation: HyperfiniteLengthCategoriesPartIII;
  flags and moves: HyperfiniteLengthCategoriesPartIV; legality and transfer:
  HyperfiniteLengthCategories; links: InterpolationAtRetainedPlacesPartIII §2.4(a).
- stable subobjects: HorizontalLengthAndPrimeStencils 3.3; home: SlotBundlesOfStations 3.14;
  specialization of maps: InternalWeakCurves 2.10; the curve of a station is graded:
  InternalWeakCurvesPartII 2.12; reduction of flags along specializing maps:
  InterpolationByReferenceFlags 1.4(c).
- f_*F, red_(s,p,m): GaugeChangeByExchange 1.1, 4.13; Λ_e, π_e, VL_e: GaugeChangeByExchangePartII.

**Not here:** the later topics of the family's Scope sentence, which no filed part holds yet. These are
binomial matrices on two blocks, hypotheses on motion and integer shifts, staircase flags, the choice
of a prime for comparison, gauge change by approximate transport (CalibrationOfShiftedHeightPartII
§§2.8, 3.10), direct sums and the uniform cost bound on strips. The hot datum of
CalibrationOfShiftedHeightPartII 1.2 on Y(s, p, m) is compared only.

## Final targets

Ids by C1; hypotheses as filed. Locators: filed section and OAI26lib declaration (C8). The design
states every filed item; these are the headlines.

1. **The inverse branch step (1.1(e); filed §1(e); Pas/Rhythm/Tag.lean inv_tag_step).** Let K be a
   number field Galois over ℚ, p a prime with Unram(K, p), v : K → ℂ_p a ring map, σ ∈ Gal(K/ℚ) and
   j ∈ ℤ. Then t_(v,j+1)(σ)⁻¹ = Frob_(v∘σ)·t_(v,j)(σ)⁻¹, where t_(v,j)(σ) = Frob_v^(−j)·σ. In
   particular t_(v,−k)(σ)⁻¹ = Frob_(v∘σ)·t_(v,−k−1)(σ)⁻¹ for k ∈ ℕ. As filed, it is given the class
   of place data; G1 removes the class.
2. **Congruent integral families act equally (2.5(c), (d); filed §5(c), (d); Pas/Cockpit/Depth.lean
   Deck.spin_congr, Deck.spin_clip).** Let z be an archive, p an internal prime, e ∈ ℕˢ, X an object
   of the hot category of main(z), and D an action at p on X with operator S and δ_e =
   S(vertical(p, powMat(p, e))). Suppose δ_e = 0 and A, B are integral local families at p. If
   A and B are congruent in norm at depth e, or have equal reductions at depth e, then S(A) = S(B).
3. **The tuned triple of an action (3.6(e); filed §6(e); Pas/Cockpit/Hot.lean trio).** For every
   action D at p on X and every level with an action T, (g_D, m_D, y_D) is a tuned triple for b_D in
   the sense of CalibrationOfShiftedHeightPartII 1.4 Definition. Here g_D(k) = w_D(ρ_T(k)),
   m_D(k) = w_D(unif(μ_T(k))), y_D(k) = w_D(π_T(k)), w_D(u) = S^×(atPrime(p, B_T(u))) and
   b_D = (P ↦ S(Θ_p(P)), (P, Q) ↦ S^×(Θ_p(P))). No landing and no bound on steps is assumed.
4. **Annihilation on the quotient by the range of p^e (3.8(d); filed §8(d); Pas/Cockpit/Land.lean
   vlDeck, link_vl, vl_depth).** Let d be a landing at (s, p, m) for any mode m (SimultaneousTranslatedFlagsPartIV
   2.7), Y = Y(s, p, m), e ∈ ℕˢ and K_e = range powY(s, p, m, e). Then K_e is D_d-invariant, D_(d,e)
   = D_d/K_e is a legal action at p on Y/K_e, and the projection intertwines D_d with D_(d,e). The
   operator δ_e of D_(d,e) is 0. At e = 0, K_0 = ⊤ and dim(Y/K_0) = 0. For m = canon, Y/K_e is Part II's
   lens Λ_e with projection π_e.
5. **Stability under motion (4.9(b); filed §9(b); Pas/Cockpit/Taxi.lean Neat.stable).** Let s be a
   live slot of main(z), g a scale with g ≤ d_z, α ∈ Aut(X(s)) commuting with every slot intertwiner
   from s to s, and U ≤ X(s) stable at (s, g) (HorizontalLengthAndPrimeStencils 3.3(a)). Then α(U) is
   stable at (s, g).
6. **Equivariance on the vertical lens (4.10(d); filed §10(d); Pas/Cockpit/Caravan.lean
   Caravan.engrave).** Let (α, β) be a compatible pair, with five fields as filed in 4.10(b). Let d be
   a landing at (s, p, canon), e ∈ ℕˢ and F any flag on X(s). Then VL_e(move_(α(s)) F) =
   move_b(VL_e(F)) with b = β(p, Λ_e, D_(d,e)). The equality is exact, for every e ∈ ℕˢ including 0,
   with no stability of F and no size condition beyond the landing. The examples of 4.10(e) (gl_T and
   w_D for safe u; g and m in the dial range; φ and γ when ready) are compatible pairs.

General statements beside the filed ones (principle 3). The filed forms stay final targets as filed.

- **G1 (no class of place data; new clause 1.1(f) and a reading convention).**
  - (i) Let K be a number field Galois over ℚ, p a prime, v : K → ℂ_p a ring map and τ any Frobenius
    at v. Then |v(τ^k x)| = |v(x)| for every k ∈ ℤ and x ∈ K (new clause 1.1(f)). In particular this
    holds for Frob_v, which is a Frobenius at v because one exists for Galois K
    (PressureLawsAndTaggedPacketsPartIII §3.6(a)).
  - (ii) Every item the filing states "given the class of place data" holds with that phrase deleted:
    1.1(c)–(e), 1.3(d), 2.4(d), the reindexing clause of 2.4(e), 3.6(g) and the reindexing clause of
    4.10(b). Unram stays where it is filed.
  - Route. The filing says the class enters only through its statements 4–6, and the Lean confirms
    it. Statement 4 holds for Galois K by PressureLawsAndTaggedPacketsPartIII §3.6(a), and so does
    statement 5 under Unram. (i) at k = 1 is SimultaneousVerticalRestriction 2.7(i)(3), the
    absolute value of v∘τ being that of v; the filed induction gives every k ∈ ℤ. So statement 6
    holds, and the filed routes go through unchanged. LocalDifferentsThroughEmbeddings §3.8(g),
    which proves the whole class (T1), is a second route. The SimultaneousVerticalRestriction brief
    names this part among the consumers that may discharge the class by it. Status T1.
- **G2 (ring actions on an object of a length category; section 0.12).** Let C be a length category at
  a scale (HyperfiniteLengthCategoriesPartIII 2.4), X an object, R a ring and S : R → End(X) a unital
  ring homomorphism (End(X) is a ring by HyperfiniteLengthCategoriesPartIII 3.13(c)).
  - (a) S maps units to automorphisms, and S^× : Rˣ → Aut(X) is a group homomorphism.
  - (b) Let S′ act on Y and S″ on Z. Maps f : X → Y with f∘S(r) = S′(r)∘f for all r ("intertwiners")
    contain the identity and are closed under composition. If f is surjective and g∘f intertwines,
    then g intertwines. ker f and range f are invariant. Joins and meets of invariant subobjects are
    invariant.
  - (c) For surjective f : X → Y with invariant kernel there is a unique unital ring homomorphism
    S_f : R → End(Y) with S_f(r)∘f = f∘S(r). In particular this holds for the projection X → X/U of an
    invariant U.
  - (d) If c ∈ R is central, U = range S(c) is invariant and S_(X→X/U)(c) = 0. If S(c) = 0 and
    a − b ∈ c·R, then S(a) = S(b).
  - The filed 2.4(b), (e)–(g), 2.5(c) and 3.8(d) are its instances. Take R = the subring of integral
    local families at p (1.3(a)) and c = vertical(p, powMat(p, e)), which is central
    (RestrictionSpacesOfStationsPartIII §1.2(a)). The filed action extends S to all local families
    and adds legality and Test(E, p), which G2 does not need. Legality is added in the instances.
  - Comparison. For modules this is Mathlib's: `Module.End`, `Submodule.mapQ`, and the module over
    R ⧸ I on M ⧸ I • ⊤ (`isTorsionBySet_quotient_ideal_smul`). G2 is its form inside a length
    category. It would sit naturally in HyperfiniteLengthCategoriesPartIII, which owns End(X) and
    quotients but states no ring actions. Since that supplier is earlier, it stays an own section here,
    with a sentence saying where it would belong.
  - Route. The filed routes of 2.4 and 3.8(d) use only these ring laws, with right cancellation by a
    surjection. Status T1.
- **G3 (reduction modulo a power of any element; new clause 1.2(d)).** Let K be any field, w a
  nonarchimedean absolute value on K with valuation subring O_w, π ∈ O_w nonzero and e ∈ ℕ. Then
  {x ∈ O_w : w(x) ≤ w(π)^e} = π^e·O_w, and for x, y ∈ O_w, x ≡ y modulo π^e iff w(x − y) ≤ w(π)^e.
  - The filed comparison of 1.2(a) is the case w = |w(·)| of an embedding K → ℂ_p and π = p, with
    |w(p)| = 1/p (LocalDifferentsThroughEmbeddings §3.5(d)).
  - Route. Mathlib `Valuation.Integers.dvd_iff_le` with `Valuation.valuationSubring.integers`, for
    the valuation of w, whose valuation subring is Tau Ceti `AbsoluteValue.valuationSubring`
    (`AbsoluteValue.mem_valuationSubring_iff`). Status T1. Statable at the pins (C10).

## Suppliers

**On main or in an open pull request, earlier in the merge order** (ids by C2; signed by C3).
- *RestrictionSpacesOfStations* (#9131; ORDER line 625): §§1.5(a), 1.7(b)–(d).
- *RestrictionSpacesOfStationsPartII* (#9230; line 636): §§1.1(a)–(c), 1.2(a)–(c), 1.4(a), 1.6(a),
  2.7, 3.9 (clauses (9), (13)), 3.10 (clause (8)), 3.11 (clauses (12)–(16)).
- *RestrictionSpacesOfStationsPartIII* (#9112; line 637): §§1.2(a), 1.4(b).
- *RestrictionSpacesOfStationsPartV* (#9182; line 645): §3.16(b).
- *LocalDifferentsThroughEmbeddings* (#9539; line 638): §§3.5(a), (d), 3.8(b), 3.9(a), (b); §3.8(g)
  for G1.
- *PressureLawsAndTaggedPacketsPartIII* (#8415; line 560): Conventions (Frobenius at v, Frob_v,
  Unram), §3.6(a).
- *InterpolationAtRetainedPlacesPartIII* (#9349; line 657): §2.4(a) (links).
- *RankAndOrderOfVanishing* (#7620; line 61): §4.1 (P(1/2), named in the Conventions only, C4).

**On the board, in ORDER.txt, without a pull request** (bare form, C3).
- *HyperfiniteLengthCategories* (accepted design; line 530): 2.5, 4.9(b)–(d), 4.10(b), (c), 4.11(a),
  (b).
- *HyperfiniteLengthCategoriesPartII* (line 528): 1.2(c), (d), 5.14(b), (c).
- *HyperfiniteLengthCategoriesPartIII* (line 531): 2.4, 3.11(a), 3.12(a), (b), 3.13(a)–(c), 3.14(a).
- *HyperfiniteLengthCategoriesPartIV* (line 532): 1.2–1.4, 1.4(e).
- *RestrictionToSynchronizedIntervalsPartII* (line 656): 3.10(a), 3.11(c).

**On the board, not yet in ORDER.txt** (this roadmap must follow each of them; bare form):
- *GaugeChangeByExchange* (triage merged #48065; DESIGN #48066 blocked): 1.1(a), (b), the head of 3.11,
  4.13. It lists this target among its consumers.
- *GaugeChangeByExchangePartII* (target #47576, claimed): filed §§2(a), (b), 5(a), expected 1.2(a),
  (b), 3.5(a) (C2, R1).
- *SimultaneousVerticalRestriction* (DESIGN #47932 blocked): 1.4, 1.4(b), 2.7, 2.7(a), (c), (i), 2.10,
  2.10(a), (c), 2.10 Definition (3). It lists this target among its consumers.
- *SimultaneousTranslatedFlagsPartIV* (DESIGN #47986 blocked): 1.1–1.4, 2.5–2.7 (in particular
  1.2(b), (c), (f), 1.3(e), 1.4(c), (d), 2.5(a), (b), (e)–(g), 2.6(b), (c), 2.7(c)). It lists this
  target among its consumers.
- *IndexBoundsOnSubquotients* (DESIGN #45379 blocked): 3.10, 3.14(a).
- *IndexBoundsOnSubquotientsPartII* (DESIGN #45371 blocked): 1.2–1.4, 2.5–2.7.
- *CalibrationOfShiftedHeightPartII* (DESIGN #48056 blocked): 1.1(a)–(d), 1.2, 1.2(e), 1.4, 1.4(b),
  (d), 1.5. It lists this target among its consumers.
- *HorizontalLengthAndPrimeStencils* (DESIGN #47802 blocked): 3.3(a), (b).
- *SlotBundlesOfStations* (DESIGN #45331 blocked): 3.14(c), (d).
- *InternalWeakCurves* (DESIGN #43396 blocked): 2.10, 2.10(b)–(d), 3.13.
- *InternalWeakCurvesPartII* (DESIGN #43399 blocked): 2.12.
- *InterpolationByReferenceFlags* (DESIGN #47862 blocked): 1.4(b), (c). It lists this target among
  its consumers.

**No additions are asked of any supplier.** The filing asks for none. Every cited clause exists (report,
§3). G2 notes where it would belong and stays here.

**Compared only** (no dependency; never on a line of needs, in a Dependencies paragraph or on a line
with the word "supplier"): SpecializationToCommonQuotientsPartII 2.5 (partner, C7);
ObstructionToMixingPartII 1.1 (homonym, C5); IdelicReciprocityCountsAndCyclotomicClassGroups §1.1
(open pull request #6714; inverse precomposition at valuation subrings, as filed); Mathlib
`IsArithFrobAt.conj`, `CategoryTheory.NatTrans`, `isTorsionBySet_quotient_ideal_smul`; and M1.

## Consumers

- No filed target cites this part yet (searched: every board package and filed text, main and the open
  roadmap pull requests).
- The family's Scope sentence plans later parts that are not yet filed: gauge change by approximate
  transport under automorphisms with the cost of flags near their graphs, and the uniform cost bound
  on strips. They are the expected consumers of 2.5, 3.8(d), 4.9(b) and 4.10(d).
- The end goals the filing names, ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, are named
  only.

## Sources

Both in `packages/GaugeChangeByExchangePartIII/sources.toml`, fetched through the sources service from
the authors' repository (licence class author-page, status certified; `sources check`: 0 problems).
- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  preprint, December 19, 2026 edition (openai/math at commit 25d68c0, Apache-2.0, machine-written,
  not refereed). Comparison only: Definition 4.12 (p. 122); pp. 343, 363 and 383; the end of the proof
  of Proposition 6.10 (p. 372; stated p. 359). The filer's "l." numbers are not used (C8).
- **OAI26lib.** The formal library in the same repository: lean/OAI/NumberTheory/RankCircuits,
  Pas/Rhythm/Tag.lean and Pas/Cockpit/{Tint, Table, Deck, Depth, Hot, Across, Land, Taxi,
  Caravan}.lean, all read at that commit. Cited by file and declaration name.
- No other work is cited. The classical facts behind the Classification of 1.1 are pinned declarations
  (C8). The design adds Milne's *Algebraic Number Theory* only if it states a classical fact the pins
  lack. LocalDifferentsThroughEmbeddings already cites it for Frobenius elements. Nothing was
  requested in `needs-references.toml`.

## Risks

- **R1. Part II is not triaged.** GaugeChangeByExchangePartII (#47576) is claimed with no brief. The
  ids 1.2(a), (b), 3.5(a) for its filed §§2(a), (b), 5(a) are the family convention's prediction.
  Λ_e must be Y(s, p, canon)/range powY(s, p, canon, e) with π_e its projection, as the filed Part II
  Notation says (K_i = range φ_i, φ_i = powY(s, p, canon, i)). If Part II's design changes either,
  3.8(d) and 4.10(c), (d) change with it.
- **R2. Most suppliers are briefs.** Eleven suppliers are triage briefs with blocked designs, and Part II
  has no brief (list above). Their ids may move when the designs land. Recheck C2 each round.
- **R3. The tuned-triple headline rests on one criterion.** 3.6(e) is CalibrationOfShiftedHeightPartII
  1.4(d) applied to w_D. If that design changes the eleven fields or the criterion, 3.6(e) and 4.10(e)
  follow it.
- **R4. Legality is most of the work.** Every definition of Layers 2–4 is legal jointly in its
  arguments (HyperfiniteLengthCategories 4.9–4.11). The induced action of 2.4(g) uses legal cases on an
  internal predicate. The design must write each legality step the filed routes name, not hide it.
- **R5. Nothing beyond Layer 1 is statable at the pins** (C10). The acceptance test covers 1.1 and 1.2
  only. Layers 2–4 are checked by their routes and by the collection's Lean, which proves every filed
  theorem.
- **R6. Sources.** None missing. The manuscript is used for comparison only.
