Verdict: design
Name: LocalDifferentsThroughEmbeddings
Base: none
Owner: none

# Local differents through embeddings, Part I: subfields of ℂ and their automorphisms, isomorphisms ℂ ≅ ℂ_p, places of a number field as embeddings with the normalised sum, heights, product formulas and real divisors, the class of place data, reduction, worlds and the adelic sum

Filed as board issue #42586. The filed text (`packages/LocalDifferentsThroughEmbeddings/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G4 below. The report
(`reports/TARGET-LocalDifferentsThroughEmbeddings.md`) records the searches, the checks of the filed
statements against the formal library, the manuscript and the pinned libraries, and the consumer
census.

The most important items:
- **G1.** The class of place data (filed §8(b)) holds. Its instance is proved in the collection's
  Lean, six consumers rely on it, and EllipticCurveTorsorPointsPartV notes that no roadmap states
  its proof. Every one of its nine statements has a route from suppliers. State the instance, and (d)–(e) without the class, as final targets.
- **G2.** The approximation statement holds at the cost log[K : ℚ] + R_K + log 2, from
  ArithmeticTensorPrices 2.3 and 2.5 (on main). The filed cost 100(1 + log[K : ℚ])² + R_K is larger.
- **G3.** The collection's normalisation counts embeddings, the library's counts places. Compare
  them through the addition (A1): the height is Mathlib's absolute logarithmic height, the
  normalised sum is Mathlib's weighted sum over places, and real divisors are the Arakelov divisors
  of ArakelovGeometryAndAbelianHeights 1.7.
- **C4.** The filed direction of supply stands: RestrictionSpacesOfStationsPartIII and
  RestrictionToSynchronizedIntervalsPartII come before this roadmap, as their triages already
  require. No cycle arises (report).

## Scope

This is a new roadmap, Part I of a two-part family. Part II is its own board target (#42587,
available, no triage file yet) and becomes a Part II roadmap on this base.

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #42586 | subfields of ℂ, ℂ ≅ ℂ_p, places as embeddings, heights, product formulas, divisors, the class of place data, reduction, worlds, the adelic sum |
| II | LocalDifferentsThroughEmbeddingsPartII | #42587 | the class of laws of local differents with its closed term, the sharp extension bound, the sum formula for the discriminant |

The roadmap restates, as the source collection's Lean has them, the arithmetic of number fields that
the collection's proofs on ranks, on zeros of L-functions and on Tate–Shafarevich groups import. Its
normalisation is the collection's own: a number field sits inside ℂ, a place is a ring map into ℂ
or into ℂ_p (every embedding counted once), sums over places are divided by the degree, divisors
take real values, and a local different is read through an isomorphism ℂ ≅ ℂ_p. It owns:

- **Layer 1, fields inside ℂ** (filed §§1–2). Automorphisms of ℂ over a subfield of any
  cardinality: extension of embeddings of algebraic extensions, moving transcendentals, finite
  orbits, fixed fields and the calculus of "g fixes K". Number fields in ℂ, fixers, restriction of
  automorphisms onto embeddings, restriction of isomorphisms ℂ ≅ ℂ_p onto p-adic embeddings, the
  index of a fixer and closedness of the subgroups above it.
- **Layer 2, isomorphisms ℂ ≅ ℂ_p** (filed §§3–4). Pads, the copy of ℚ_p they cut out in ℂ and
  the field of elements algebraic over it; isometric transport of embeddings and pads; contacts of
  two p-adic embeddings, the local different localDiff(K, e) and the unramified field ur e with
  its inertia subgroup of Aut(ℂ).
- **Layer 3, places, heights, products and divisors** (filed §§5–9). Place K, its absolute
  values, the normalised sum psum, the height, integrality and cofiniteness; the product formulas
  over any algebraically closed field of characteristic 0 and over all places; real divisors with
  degree, principal divisors, covering and bills; the adelic cost, the class of place data (nine
  statements) and its two consequences; reduction modulo the maximal ideal of ℂ_p and the centre of
  an embedding.
- **Layer 4, worlds and adelic sums** (filed §§10–12). Absolute values at worlds and the loss
  factor; the action of Aut(ℂ) on worlds, the place a world induces on a number field, functions
  Over a field, field-finite functions, averages over embeddings; the adelic sum on functions of
  worlds.
- A closing subsection (filed §13) on what the manuscript M2 states for the same objects.

Boundaries:

- **Not here: the laws of local differents.** Monotonicity, subadditivity, the sharp extension
  bound, the identification localDiff = d_𝔭·log p and the sum formula for the discriminant are
  Part II. Part I states the definitions (filed §4) and the classical reading as a Remark only.
  Nothing in Part I uses Part II.
- **Not here: the definition of worlds.** A world is a place of ℂ in the sense of
  EllipticCurveEnvironments 4.11(a) (filed §11(a) there). Filed §10 here states its absolute values
  and laws and cites the definition.
- **Not here: the collection's notation for number fields.** Arch K, finite places (p, v),
  n_K and R_K are PressureLawsAndTaggedPackets (Part I) Conventions. Unram, diffLog, Frobenius at v,
  Frob_v, e_p and the integral form of weak approximation are PressureLawsAndTaggedPacketsPartIII
  3.6 (filed §6 there).
- **Not here: the general theory.** Galois theory of ℂ over its subfields (BelyiMaps 10.5,
  DeligneWeightsAndPurity 0.5), the Galois action on ℂ_p (PadicPeriodRings 1.1), places above a
  locally compact place (GlobalFields 0.4), heights in the place normalisation (Mathlib, Tau Ceti),
  explicit adelic approximation (ArithmeticTensorPrices 2.3, 2.5), Arakelov divisors
  (ArakelovGeometryAndAbelianHeights 1.7) and Serre's discriminant bound (ExplicitNumberFields 0.7)
  are cited, never planned again.

**Consolidation.** Every open target and design on the board was compared by object (report). No
merge:
- *LocalDifferentsThroughEmbeddingsPartII* (#42587) is this roadmap's own Part II. It cites Part I
  §§1–4, 8 and 12 and plans the laws of local differents, which no section here states.
- *EllipticCurveEnvironments* (#43078) owns worlds (its 4.11(a)) and excludes places of number
  fields, heights, product formulas and local differents, which it leaves to this roadmap.
- *PressureLawsAndTaggedPacketsPartIII* (#42514) owns Unram, diffLog, Frobenius elements and
  integral weak approximation (its 3.6). This roadmap cites them.
- *RestrictionSpacesOfStationsPartIII* (#42932) states the inertia criterion (its 1.2(c′)(i)) and
  the standard facts on diffLog (its 1.2(d′)). Its triage asks this roadmap to cite them (C4).
- *RestrictionToSynchronizedIntervalsPartII* (#43244) states the root-discriminant bound (its
  3.8(f)) for this roadmap to cite (C4).
- *GlobalAndLocalRegisters* (#42955) adds items (v)–(vii) to DeligneWeightsAndPurity 0.5. This
  roadmap needs item (v) only (C3).
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741) states local differents of auxiliary
  fields and transport, through Part II's class. It cites Part I §§1, 3–4, 8–9, 12: a consumer.
- *EllipticCurveTorsorPointsPartII* (#42644) rounds and approximates in number fields at an
  explicit archimedean cost. It cites the class of place data and §§5–8, 10–12 here: a consumer.
- *PressureLawsAndTaggedPackets* Part I (open pull request #7656) has a "world" that is a signal
  model with a symbol, another object (C6).

### Conventions (binding on the design)

- **C1, section ids.** Eighteen open targets cite this roadmap by its filed numbers (Consumers).
  Keep them:
  - Layer 1: 1.1–1.2; Layer 2: 2.3–2.4; Layer 3: 3.5–3.9; Layer 4: 4.10–4.12. If a check refuses
    ids that are not contiguous, use 1.1–1.2, 2.1–2.2, 3.1–3.5, 4.1–4.3 and give a table.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n, and carry a table from every filed `§k(x)` to its place.
  - The nine statements of §8(b) keep their numbers 1–9. Consumers cite "field 1", "item 1",
    "statement 8".
  - The notation names (Amb, AutC, alg, "g fixes K", Pad p, padQ, padAlg, log⁺) stay; consumers
    cite "its Notation".
  - New clauses take the next free letter of their section (G1–G4 say which).
  - Filed §13 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
- **C2, citations of the sources.**
  - M2 is OAI26TSF. Cite it by printed numbers and pages, which the report checked against the PDF:
    Definition 2.3 (p. 18); §2.2, Definition 2.7 and the paragraphs after it (pp. 20–21); display
    (2.2) and the paragraph after Definition 2.8 on scaling by Minkowski's theorem (p. 21). The
    filing's "l.815", "l.929", "l.939–970" and "l.993–998" are lines of build/main.tex; never cite
    them.
  - The formal library is OAI26lib. Cite it by file path and declaration name, never by line. The
    filed ranges "File.lean:a–b" become names, for instance: Place/API.lean has `adelicCost`,
    `PlaceAPI`, `diffLog_nonneg`, `Unram.diffLog_eq`, `cofinite_unram`, `rdLog_sum`,
    `Divisor.small`, `exists_num_den`; Place/Complete.lean has `AdFrame.approx` and the instance
    `placeAPI`; Place/Height.lean has `Place`, `Place.abs`, `psum`, `ht`; Pad/Defs.lean has `Pad`,
    `padRes`, `padMap`, `padQ`, `padContact`, `localDiffAt`, `localDiff`; Pad/API.lean has `ur`,
    `inertia`; Pad/Transport.lean has `padAlg`; Green/Base.lean has `wact`, `place`, `Over`,
    `WFinite`, `asum`; Green/Asum.lean has `asum_spec`; Place/Product.lean has `prod_embeddings`,
    `sum_log_norm_embeddings`, `rat_product_formula`, `psum_split`, `psum_log`, `finsum_log`;
    EC/World.lean has `loss`, `v_add`, `v_sum`.
  - The manuscript is a comparison only (the closing subsection), never a route input.
- **C3, citations of the suppliers.** Where a filed citation names a roadmap section for a fact
  that the pinned Mathlib or Tau Ceti states, cite the declaration in the route and keep the
  section as the plan's owner.
  - **1.1(a), (b).** Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, with the
    algebra structures given by i and j (Mathlib `faithfulSMul_iff_algebraMap_injective`); the
    transcendence degrees agree because i(L), j(L) are algebraic over K, and in (b) because
    K(z) ≅ K(z′). This is item (vi) of the GlobalAndLocalRegisters addition in the form Tau Ceti has.
    (c) may use Tau Ceti `Transcendental.exists_algEquiv_apply_eq_add_one`.
  - **1.1(d).** Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`: a subfield of ℂ has
    characteristic 0, so it is perfect. This is item (vii) for ℂ and BelyiMaps 10.5 statement 1.
  - **1.2(b), pads onto p-adic embeddings.** Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`
    for the countable field K, with Mathlib `Cardinal.mk_complex` and #ℂ_p = 𝔠. Only that clause
    needs DeligneWeightsAndPurity 0.5 item (v), as added in GlobalAndLocalRegisters 1.1 (that
    design's C5, with its fallback). The filed citation "§0.5 with the items (v)–(vii)" may stay,
    with these declarations named in the routes.
  - **1.2(c), (d).** BelyiMaps 10.5 statements 2 and 3: the fixer of a number field is closed, a
    subgroup containing it is closed, and the index of a closed subgroup is the degree of its fixed
    field over ℚ. The filed route through 1.2(b) and the count of embeddings may be used instead.
  - **2.3(b), (e).** PadicPeriodRings 1.1, which Tau Ceti implements as the isometric Galois action
    on Mathlib's `PadicComplex` (Tau Ceti module `NumberTheory/Padics/Complex/GaloisAction`:
    `IsIsometricSMul`, unique continuous extension).
  - **3.5(d), 3.9(a)–(b).** ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups 1.2(e), with
    Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.isEquiv_place_padicPrime`,
    `RingHom.place_eq_relativeAbsValue_padicPrime` and `RingHom.norm_adicCompletionExtension_le_one_iff`.
  - **3.6.** Mathlib `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`,
    `NumberField.FinitePlace.prod_eq_inv_abs_norm`, `NumberField.InfinitePlace.card_filter_mk_eq`;
    Tau Ceti `RingHom.norm_pow_localDegree`, `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`.
  - **2.4 Remark.** Tau Ceti
    `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` and
    `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`,
    as filed. The Remark stays a Remark; Part II states it.
- **C4, direction of supply.**
  - The suppliers are those under Suppliers. Six are not on main, and one addition is pending:
    - PressureLawsAndTaggedPackets Part I (open pull request #7656);
    - PressureLawsAndTaggedPacketsPartIII, EllipticCurveEnvironments, GlobalAndLocalRegisters,
      RestrictionSpacesOfStationsPartIII and RestrictionToSynchronizedIntervalsPartII (available
      designs);
    - the addition (A1) to GlobalFields (on main).
    All must precede this roadmap in the merge order. RestrictionSpacesOfStationsPartIII (its G5)
    and RestrictionToSynchronizedIntervalsPartII (its C5) already require it.
  - Those two triages state, without the class, what §8 takes from them, so that neither imports the
    class: the inertia criterion (RestrictionSpacesOfStationsPartIII 1.2(c′)(i)), the standard facts
    on diffLog (its 1.2(d′)) and the root-discriminant bound
    (RestrictionToSynchronizedIntervalsPartII 3.8(f)). This roadmap cites them (G1). It never
    restates them. If PressureLawsAndTaggedPacketsPartIII states the same facts first, all three cite
    it there.
  - No *Needs:* line names a consumer. In particular, never Part II, although the filed §8 Remark
    derives statement 7 from Part II's sharp extension bound. G1 gives statement 7 a route that does
    not use Part II, and the Part II derivation stays in prose.
  - Comparisons stay in Classification or Compare lines: ArakelovGeometryAndAbelianHeights 1.7
    (before G3 makes it a clause), ExplicitNumberFields 0.7 (Serre's bound, statement 7),
    SmallRamificationAndAbelianVarietyBaseCases (where the different declarations are cited),
    EllipticCurveEnvironments 4.13(a) (the remark that statement 2 is).
- **C5, the addition (A1) to GlobalFields 0.4.** Searched for by object (report).
  - Special cases already stated, to cite in the route and in the addition's text:
    - at infinite places of a number field with Ω = ℂ, the count of embeddings above a place is its
      multiplicity (Mathlib `NumberField.InfinitePlace.card_filter_mk_eq`);
    - for an embedding τ of a number field into a normed ℚ_p-algebra, the induced prime, the formula
      ‖x‖_w = ‖τ(x)‖^(n_w) and the unique continuous extension to the completion (Tau Ceti
      `RingHom.padicPrime`, `RingHom.norm_pow_localDegree`, `RingHom.adicCompletionExtension`,
      `RingHom.eq_adicCompletionExtension_of_continuous`;
      ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups 1.2(e));
    - existence of an embedding into an algebraic closure of ℚ_p above each prime (Tau Ceti
      `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`).
  - Not stated anywhere: the count n_w = [L_w : K_v] of embeddings above a finite place, and the
    statement over a general locally compact base with a general complete algebraically closed Ω.
    The whole of (A1), as filed, is the addition. Its filed route is sound.
  - **Fallback.** If GlobalFields does not take it, state its number-field case (base ℚ, Ω = ℂ or
    ℂ_p) in 3.6 with its route, and record that. Never state it twice.
  - The design uses (A1) on three routes: G1 statement 1, G3, and filed §13's first difference.
- **C6, names.** The Conventions record each homonym once and keep the symbols apart within a
  section:
  - "world": here (after EllipticCurveEnvironments) a place of ℂ; in PressureLawsAndTaggedPackets
    Part I 1.5 a signal model with a symbol;
  - "place": Place K is an embedding, not Mathlib's `InfinitePlace` or `FinitePlace`, which are
    classes of embeddings; EllipticCurveEnvironments calls a world a "place of ℂ";
  - "height": ht (normalised, absolute) against Mathlib's `Height.logHeight₁` (relative to K) and
    `NumberField.absLogHeight₁` (absolute, G3); the "height" of a point in OAI26lib Green/Base.lean,
    which EllipticCurveTorsorPoints restates; ArithmeticTensorPrices' h₂;
  - "divisor": the real divisor here against the Arakelov divisor (ArakelovGeometryAndAbelianHeights
    1.7) and divisors of curves;
  - "cost": Cost a x ("a covers x") here; adelicCost; cost(a) of an orbit element in Part II; the
    costs Q of PressureLawsAndTaggedPackets;
  - "local different": localDiff(K, e) is d_𝔭·log p, in log units, against Tau Ceti's
    `TauCeti.localRootDiscrExp` (δ/e, no factor log p) and M2's d_w(H);
  - "inertia": inertia e ≤ Aut(ℂ) against inertia groups of primes and "σ inertial at v"
    (statement 2);
  - "centre": the centre 𝔭_v of an embedding (3.9), the centres b of the approximation statement,
    and the local centres of twists in EllipticCurveTorsorPoints;
  - "Over" here against Mathlib's `LiesOver`;
  - "contact" here against M2 Definition 2.17 "Contact at a finite place", another notion.
- **C7, statuses, as filed.**
  - 1.1, 1.2, 2.3, 3.5, 3.6, 3.7, 3.9, 4.10, 4.11, 4.12 are T1.
  - 2.4 is definitions; its Remark is argued here and has no status.
  - 3.8(a)–(b) are definitions, (c) is T1, (d)–(e) are T1 given the class. G1 adds unconditional
    forms, T1.
  - "Argued here" remarks that consumers cite become numbered clauses with a status. The §8 Remark's
    elementary inequality (ECTP I cites it) becomes 3.8(i) (G1). The §7 Remark becomes 3.7(f) (G3).
- **C8, the acceptance test.**
  - `Suggested.lean` states with `sorry`:
    - 3.6(b): psum(v ↦ log|x|_v) = 0 for every x;
    - 3.6(c) (G3): ht x equals `NumberField.absLogHeight₁ x`;
    - 3.8(g) (G1): the class of place data holds, as a theorem `PlaceAPI`;
    - 3.8(d′)–(e′) (G1): the small element and the numerator and denominator, with no class;
    - 3.8(f) (G2): approximation at the cost log[K : ℚ] + R_K + log 2;
    - 4.12(b): a functional with the property of 4.12(a) exists, with its laws;
    - 1.2(c): the index of the fixer of a number field is its degree.
  - The definitions it needs are simple and honest: Amb, AutC, Pad, padQ, the contact, localDiffAt,
    localDiff, ur, inertia, Place K with its absolute values, psum, ht, divisors (a structure whose
    fields are propositions), deg, prin, arch, Cost, bill, adelicCost, the Prop-valued class, worlds
    (two constructors, restated from EllipticCurveEnvironments 4.11(a) since it is no library
    module), place_K, Over, WFinite. Unram, diffLog and R_K are one-line definitions after
    PressureLawsAndTaggedPackets.
  - **No sorry'd data.**
    - The adelic sum is `Classical.epsilon` of the property of 4.12(a), as in the Lean. This needs no
      proof, and the existence theorem carries the `sorry`.
    - Frob_v is defined as PressureLawsAndTaggedPacketsPartIII 3.6 defines it. In `Suggested.lean`
      use a choice from an existence that Mathlib proves (`IsArithFrobAt.exists_of_isInvariant`),
      or Mathlib's arithmetic Frobenius. Never choose from a `sorry`'d existence.
  - Import only the Mathlib modules used: NumberField, Padics/Complex, Height/NumberField,
    IntermediateField, Real.log. Import Tau Ceti modules only where a statement names their
    declarations. No `set_option`.
- **C9, faithfulness checks the design keeps.**
  - The class quantifies over number fields K : Type (universe 0), as the Lean does. Keep it, since
    consumers apply it so.
  - psum is (Σᶠ over Place K)/[K : ℚ]. Σᶠ is 0 when the support is infinite. Statements about psum
    of a function carry the finite-support hypothesis where the Lean does.
  - contact(v, w) is −log of a real supremum over O_K. That set is bounded by 1, so the supremum
    is honest. contact(v, v) = 0 through log 0 = 0.
  - asum is arbitrary off field-finite functions. Every law except linearity carries WFinite.

### General statements (binding)

- **G1. The class of place data holds** (new 3.8(g), with 3.8(d′), (e′) and (i)).
  - Consumers rely on the instance. ECTP II uses field 1 as an instance, ECTP III cites the
    collection's proof, SmallSections III and ArcsAndDiscs I use field 1 only, ECTP IV and V say the
    instance lies on their routes, and ECTP V notes that its proof is stated in no roadmap. The collection proves it (OAI26lib Place/Complete.lean, `placeAPI`).
  - Each statement becomes a theorem of 3.8(g), numbered 1–9, with these routes:
    1. Approximation: 3.8(f) (G2), since adelicCost K ≥ log[K : ℚ] + R_K + log 2.
    2. RestrictionSpacesOfStationsPartIII 1.2(c′)(i), cited.
    3. Unram(K, p) gives e_p = 1 (PressureLawsAndTaggedPacketsPartIII 3.6(a)). Then
       ‖v(x)‖^(f_p) is a power of 1/p^(f_p) (Tau Ceti `RingHom.norm_pow_localDegree`), so a value
       below 1 is at most 1/p.
    4, 5. PressureLawsAndTaggedPacketsPartIII 3.6(a), cited.
    6. A Frobenius at v maps 𝔭_v into itself, so |v(σ·)| induces the same prime, and 3.9(b) gives
       equal absolute values.
    7. For K Galois with e, f the common ramification index and residue degree over p:
       v_p(disc K) = Σ_(𝔭|p) f·v_𝔭(𝔇) (Mathlib `NumberField.absNorm_differentIdeal`), and
       v_𝔭(𝔇) ≤ e − 1 + e·v_p(e) at each 𝔭 (Tau Ceti
       `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` on the
       completion, through `differentExponent_adicCompletion_eq_multiplicity_differentIdeal`).
       So diffLog(K, p) ≤ (1 + v_p(e))·log p ≤ log p − log‖[K : ℚ]‖_p, as e divides [K : ℚ]. This is
       the local step of ExplicitNumberFields 0.7 at the base ℚ, and it does not use Part II.
    8. RestrictionToSynchronizedIntervalsPartII 3.8(f), cited.
    9. PressureLawsAndTaggedPacketsPartIII 3.6(b), first clause, cited.
  - Then the class holds, and 3.8(d′), (e′) are (d), (e) with no class argument. Status T1.
  - 3.8(i): for n ≥ 1 and a finite set s of primes, Σ_(p∈s) v_p(n)·log p ≤ log n, that is
    −Σ_(p∈s) log‖n‖_p ≤ log n (OAI26lib Place/Wild.lean). It is the step from 7 to 8 in the filed
    Remark, and ECTP I cites it.
  - The filed (d), (e) stay final targets as filed, with the instance argument.
- **G2. Approximation at the sharp cost** (new 3.8(f)). Let K be a number field, a a divisor
  (3.7(a)) and b : Place K → K centres with b(v) = 0 for all but finitely many v and b(v) = b(w)
  when |·|_v = |·|_w. If deg a ≥ log[K : ℚ] + R_K + log 2, some x ≠ 0 in K has
  |x − b(v)|_v ≤ exp(a(v)) at every place v.
  - Route (T1):
    - By (A1) the embeddings above a place w of K number n_w = [K_w : ℚ_v]. So deg a is
      Σ_w (n_w/[K : ℚ])·a(w), ArithmeticTensorPrices' weighted sum, and the absolute values agree.
    - Realisation gives its value-group condition. Balls around b(v) of radius exp(a(v)) are O_w at
      almost all w.
    - Apply ArithmeticTensorPrices 2.5 to a − arch(log 2), whose degree is ≥ log[K : ℚ] + R_K. It
      gives x₁ in every ball, and if x₁ ≠ 0 it is the x sought.
    - Otherwise every |b(v)|_v ≤ exp(a(v) − log 2) at archimedean v and ≤ exp(a(v)) at finite v.
      ArithmeticTensorPrices 2.3 gives y ≠ 0 with |y|_v at most these radii (its threshold is at most
      R_K/2). Then |y − b(v)|_v ≤ exp(a(v)) at every v, by the triangle and ultrametric inequalities.
  - 3.8(f) gives statement 1, the filed approximation, because 100(1 + log n)² ≥ log n + log 2.
  - The filed cost stays as the definition adelicCost, which consumers use (ArcsAndDiscs I cites it).
- **G3. Comparison with the library's normalisation** (new 3.6(c) and 3.7(f)). Status T1 through
  (A1).
  - 3.6(c)(i): for f : Place K → ℝ of finite support that takes equal values at embeddings with equal
    absolute values,
    psum f = (Σ_(w ∈ InfinitePlace K) mult(w)·f_w + Σᶠ_(w ∈ FinitePlace K) n_w·f_w)/[K : ℚ].
    Here f_w is the common value and n_w the local degree.
  - 3.6(c)(ii): ht x = `NumberField.absLogHeight₁ x` (= `Height.logHeight₁ x`/[K : ℚ], Tau Ceti
    `NumberField.absLogHeight₁_eq_div`). This follows from (i) and Mathlib `NumberField.logHeight₁_eq`
    with log⁺(t^c) = c·log⁺ t. So the height laws of 3.7(e) are those of Mathlib and Tau Ceti
    (`Height.logHeight₁_mul_le`, `Height.logHeight₁_add_le`, `Height.logHeight₁_sum_le`,
    `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow`). The design may use them as
    routes of 3.7(e) beside the Lean's route through bills.
  - 3.6(c)(iii): psum(v ↦ log|x|_v) = 0 is Mathlib's `NumberField.prod_abs_eq_one` read through (i).
    This is the filed "Relation" paragraph of §6, made a clause.
  - 3.7(f): the filed Remark of §7 as a clause. A divisor a determines the Arakelov divisor
    (Π𝔭^(k_𝔭), λ_v = −mult(v)·a(v)), where a = −k_𝔭·log p/e_𝔭 at the embeddings over 𝔭. This is
    a bijection onto Div^(O_K) of ArakelovGeometryAndAbelianHeights 1.7, prin x goes to (x), and
    deg^ = −[K : ℚ]·deg. The report checked the sign and the factor.
- **G4. Generality kept as filed** (report).
  - 1.1 is stated for subfields of ℂ of any cardinality, and 1.2(b)'s surjectivity for subfields
    algebraic over ℚ. For transcendental K a map K → ℂ need not extend, and 1.1(a) is the general
    form.
  - 3.6(a) is stated over every algebraically closed field of characteristic 0.
  - Statements 2–8 of the class are for Galois K, as in the Lean. The routes of 7 and 8 use that
    every ramification index over p divides [K : ℚ], which needs Galois. Without it, Serre's bound
    (his Proposition 4, recalled in the Checks of ExplicitNumberFields 0.7) has another last term.
    No general form is stated here.
  - 2.3(c) is for number fields. The route uses a primitive element, and no consumer needs more.

## Final targets

Each target keeps its filed number and status (C1, C7). Locators are into OAI26lib by file and
declaration (C2).

**Layer 1: fields inside ℂ.**
- **1.1(a)–(e)**, for every subfield K of ℂ: extension of K-embeddings of an algebraic extension to
  automorphisms of ℂ; moving one transcendental to another over K; finite orbits are algebraic;
  K is the fixed field of the automorphisms fixing it; the calculus of "fixes". T1.
  (Green/Amb.lean, Green/Galois.lean.)
- **1.2(a)–(d)**: number fields in ℂ; fixer K with its lattice laws; every embedding of an
  algebraic K into ℂ, resp. into ℂ_p, is the restriction of an automorphism, resp. a pad;
  [Aut(ℂ) : fixer K] = [K : ℚ]; for H ≥ fixer K, the fixed field of H lies in K and its fixer is H.
  T1. (Green/Number.lean; Twist/Fixer.lean, `fixer`, `embC`.)

**Layer 2: isomorphisms ℂ ≅ ℂ_p.**
- **2.3(a)–(e)**: padRes, padMap, padQ, padAlg; isometric automorphisms of ℂ_p move a p-adic
  algebraic element to any conjugate; two p-adic embeddings of a number field with equal absolute
  values differ by one; transport of pads with equal absolute values on K; automorphisms fixing
  padQ e preserve padAlg e and |e(·)| on it. T1. (Pad/Defs.lean, Pad/Transport.lean.)
- **2.4(a)–(b)** (definitions): contact, localDiffAt, localDiff; ur e and inertia e, whose elements
  fix padQ e. The Remark gives the classical reading (C3). (Pad/Defs.lean, Pad/API.lean.)

**Layer 3: places, heights, products and divisors.**
- **3.5(a)–(d)**: Place K, its absolute values, psum and its laws, ht, integrality and the
  cofiniteness statements. T1. (Place/Height.lean, Place/Basic.lean.)
- **3.6(a)–(b)**, the product formulas (headline): the product of the τ(x) is N(x) over every
  algebraically closed field of characteristic 0; its log-norm form; over ℚ,
  log|x| + Σᶠ_p log‖x‖_p = 0; over K, psum(v ↦ log|x|_v) = 0 and Σᶠ_v log|x|_v = 0 for every x. T1.
  (Place/Product.lean, `prod_embeddings`, `sum_log_norm_embeddings`, `rat_product_formula`,
  `psum_log`, `finsum_log`.) **3.6(c)** (G3). T1 through (A1).
- **3.7(a)–(e)**: divisors, deg, prin, arch, covering, bills and the height laws. T1.
  (Place/Divisor.lean.) **3.7(f)** (G3). T1.
- **3.8(a)–(e)** (headline): adelicCost; the class of place data with its nine statements, as filed;
  without the class, diffLog ≥ 0, its vanishing at unramified p, cofiniteness and
  R_K = Σ_(p∈s) diffLog(K, p); given the class, a small element and numerator and denominator.
  (a)–(b) definitions, (c) T1, (d)–(e) T1 given the class. (Place/API.lean.)
  **3.8(f), (g), (d′), (e′), (i)** (G1, G2). T1.
- **3.9(a)–(c)**: reduction, the centre 𝔭_v, equality of centres iff equal absolute values, and
  the transfer of a congruence |w(x) − v(x)^n| < 1 from O_K to the elements of K integral at v. T1.
  (Place/Residue.lean.)

**Layer 4: worlds and adelic sums.**
- **4.10**: absolute values at worlds, values at integers and roots of unity, the loss factor and
  the sum bounds. T1. (EC/World.lean, `loss`, `v_add`, `v_sum`.)
- **4.11(a)–(c)**: the action of Aut(ℂ) on worlds; place_K, onto, with fibres the orbits of
  fixer K; Over and field-finite functions with their closure laws; averages over embeddings and
  psum of a restriction. T1. (Green/Embeddings.lean, Green/World.lean, Green/Base.lean.)
- **4.12(a)–(c)**, the adelic sum (headline): a linear functional on all functions of worlds with
  asum(f∘place_K) = psum f; its existence and laws on field-finite functions; the product formula
  at worlds and the base functions. T1. (Green/Base.lean, `asum`; Green/Asum.lean, `asum_spec`.)

Headlines, as filed: 3.6, 3.8 (with G1, its instance), 4.12.

## Suppliers

On main:
- **BelyiMaps** 10.5, statements 1–3 (1.1(d), 1.2(c)–(d)).
- **DeligneWeightsAndPurity** 0.5 (i)–(iv), and item (v) as added by GlobalAndLocalRegisters 1.1
  (1.2(b); C3).
- **PadicPeriodRings** 1.1 (2.3(b), (e)).
- **GlobalFields** 0.3 and 0.4, with the addition (A1) (C5).
- **ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups** 1.2(e) (3.5(d), 3.6, 3.9).
- **ArithmeticTensorPrices** 2.3 and 2.5 (G2).
- **ArakelovGeometryAndAbelianHeights** 1.7 (G3, 3.7(f)).
- **ExplicitNumberFields** 0.7 (statement 7's local step; comparison).
- **SmallRamificationAndAbelianVarietyBaseCases**: only as the place where the two different
  declarations of the 2.4 Remark are cited (Classification).

Open, earlier in the merge order (C4):
- **PressureLawsAndTaggedPackets** Part I (pull request #7656, head at the time of writing):
  Conventions (Arch K, finite places (p, ι_v), n_K, R_K).
- **PressureLawsAndTaggedPacketsPartIII** (DESIGN #42514): Notation and 3.6 (filed §6): Unram,
  diffLog, Frobenius at v, Frob_v, e_p; (a) Unram ⟺ e_p = 1 and Frobenius elements; (b) primes of
  degree one; (c) integral weak approximation.
- **EllipticCurveEnvironments** (DESIGN #43078): 4.11(a), worlds; 4.13(a), comparison only.
- **GlobalAndLocalRegisters** Part I (DESIGN #42955): 1.1, the addition of item (v) to
  DeligneWeightsAndPurity 0.5 (#ℂ_p = 𝔠), with that design's fallback.
- **RestrictionSpacesOfStationsPartIII** (DESIGN #42932): 1.2(c′)(i), the inertia criterion
  (statement 2); 1.2(d′), the standard facts on diffLog, which 3.8(c) cites for three of its four
  clauses (the fourth, cofiniteness, is Mathlib `NumberField.discr_ne_zero` and finiteness of the
  prime divisors of a nonzero integer).
- **RestrictionToSynchronizedIntervalsPartII** (DESIGN #43244): 3.8(f), the root-discriminant bound
  (statement 8).

Mathlib (pinned): `IntermediateField`, `NumberField`, `NumberField.RingOfIntegers`,
`NumberField.discr`, `IsGalois`, `PadicComplex`, `AbsoluteValue`, `finsum`, `Real.log`,
`Real.posLog`, `Algebra.norm_eq_prod_embeddings`, `NumberField.prod_abs_eq_one`,
`NumberField.FinitePlace.prod_eq_inv_abs_norm`, `NumberField.InfinitePlace.card_filter_mk_eq`,
`NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Ideal.card_inertia_eq_ramificationIdxIn`,
`NumberField.absNorm_differentIdeal`, `Height.logHeight₁`, `NumberField.absLogHeight₁`,
`NumberField.logHeight₁_eq`, `Height.logHeight₁_mul_le`, `Height.logHeight₁_add_le`,
`Height.logHeight₁_sum_le`, `IsArithFrobAt.exists_of_isInvariant`, `Cardinal.mk_complex`.

Tau Ceti (pinned): the declarations named in C3 and C5;
`TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`;
`NumberField.absLogHeight₁_eq_div`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow`.

Additions requested: one, (A1) to GlobalFields 0.4 (C5). The filing's other "addition" (items
(v)–(vii) of DeligneWeightsAndPurity 0.5) is GlobalAndLocalRegisters' request, of which this roadmap
needs item (v) only.

## Consumers

Every consumer below cites this roadmap by filed id (C1). I read their issue texts (data):
- **LocalDifferentsThroughEmbeddingsPartII** (#42587): §§1–4, 8, 12; §1(d)–(e), §2(a)–(b),
  §3(a), §3(e), §4(a)–(b), the §4 Remark, §6, §8(c).
- **EllipticCurveEnvironmentsPartII** (#42588): §10. **EllipticCurveEnvironmentsPartIII**
  (#42589): §§1, 10; §1(d)–(e).
- **EllipticCurveTorsorPoints**:
  - I (#42643): Notation, §§1–4, 8, 10–12; §1(d)–(e), §2(b), §2(d), §3(d)–(e), §4(b), §8(a)–(b)
    (statement 8), the §8 Remark, §11(a), §12(b)–(c);
  - II (#42644): §§1–3, 5–8, 10–12; §1(d), §5(d), §6 with (A1), §7(b), §8(b) field 1 (instance),
    §8(d), §12(b);
  - III (#42645): §§1–3, 5, 8, 10–12; §1(d), §2(b), §3(d), §8(b), §12(c);
  - IV (#42646): §§1–4, 8, 10–11; §2(b), §3(e), §4(b), §8(a)–(b), §11(c);
  - V (#42647): §§1–4, 8; §2(b), §4(b), §8(b)–(c).
- **AmbientAbelianVarieties** I–IV (#42677–#42680): Notation, §§1–4, 10–12; §1(d), §2(a), §11(a),
  §12(b)–(c).
- **ArcsAndDiscsOnAmbientAbelianVarieties** I–III (#42717–#42719): §§1, 8, 10–12; §1(d), §8(a)
  (adelicCost), §8(b) item 1 only, §12(c).
- **SmallSectionsOnAmbientAbelianVarieties** I–III (#42739–#42741): Notation, §§1–5, 8–10, 12;
  §1(d), §2(d), §3(a), §4(a)–(b), §5(d), §8(b) field 1 only, §9(a), §12(c).

Through these, the family's end goals consume it: TateShafarevichFiniteness, RankAndOrderOfVanishing
and ZerosOfEllipticLFunctions (open pull requests), which name it only.

**Not consumers:**
- RestrictionSpacesOfStationsPartIII and RestrictionToSynchronizedIntervalsPartII state what §8 needs
  without the class and are suppliers (C4).
- EllipticCurveEnvironments Part I is a supplier.
- GlobalAndLocalRegisters names this roadmap as a citer of its addition.

## Sources

- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, `paper.pdf`. Apache-2.0,
    licence class author-page, certified in `sources.toml`. Same key and file as in the family's
    other manifests.
  - Locators, checked (C2): Definition 2.3 (p. 18); §2.2 with Definition 2.7 and the paragraphs
    after it (pp. 20–21); display (2.2) and the next paragraph (p. 21).
  - For the closing subsection only.
- **OAI26lib**: the formal library of the same repository, `lean/OAI/NumberTheory`, commit 25d68c0.
  Apache-2.0, author-page, certified, keyed by `RankCircuits/Place/API.lean`.
  - Every restated and located file of the filing was read at that commit through the sources
    service (22 files besides the key).
  - The declarations agree with the filed statements where the report checked them: the class and
    its nine fields, adelicCost, the four lemmas of (c), the definitions of pads, contacts, ur,
    inertia, Place, psum, ht, the product formulas, the loss factor and asum.
  - Cited by path and declaration (C2).
- No book or paper is cited, as filed. The classical inputs come from supplier roadmaps that carry
  their own sources. ArithmeticTensorPrices 2.5 carries its locator into the source it restates.
  No text was missing, and no references request was written.

## Risks

- **Ordering.**
  - The roadmap comes after six suppliers that are not on main (C4). Two of them,
    RestrictionSpacesOfStationsPartIII and RestrictionToSynchronizedIntervalsPartII, sit deep in
    their families.
  - All eighteen consumers wait with it, and so does Part II.
  - The only uses of those two are statement 2, statement 8 and three clauses of 3.8(c). If the
    operator wants this roadmap earlier, one option is to move those statements: the inertia
    criterion and the diffLog facts to PressureLawsAndTaggedPacketsPartIII 3.6 (both triages already
    defer to it), and the root-discriminant bound beside them. That is a change to other targets,
    for the operator. This brief does not make it.
- **The additions.**
  - (A1) must be accepted by GlobalFields, or the fallback of C5 applies.
  - Item (v) must land in DeligneWeightsAndPurity 0.5 through GlobalAndLocalRegisters, or in that
    design's fallback. ECE and this roadmap cite it by label.
- **G2 rests on ArithmeticTensorPrices 2.5.** Its own route goes through
  GeometryOfNumbersAndQuadraticArithmetic 4.4.14 (a covering-radius transference bound). If that
  section changes its constant, G2's cost changes. The filed statement 1 keeps a margin of a factor
  of about 100, so G1 is safe.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. That its proofs
  close rests on the repository. Every route in the filing and in G1–G3 is written from Mathlib,
  Tau Ceti and the cited roadmaps, so the risk is confined to faithfulness of the restatement.
- **Choice in the adelic sum.** asum is fixed by choice and arbitrary off field-finite functions.
  A consumer that applies it to other functions proves nothing; C9 keeps the hypothesis on every law.
- **Id stability.** Eighteen targets cite filed numbers and letters, the nine statement numbers of
  §8(b) and the Notation names. Any renumbering breaks them (C1).
- **Universe.** The class quantifies over K : Type. A consumer at another universe level cannot
  apply it. This is as in the Lean, and C9 keeps it.
