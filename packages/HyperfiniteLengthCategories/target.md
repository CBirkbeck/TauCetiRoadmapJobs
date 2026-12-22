Verdict: design
Name: HyperfiniteLengthCategories
Base: none
Owner: none

## Scope

This is a new roadmap. It is Part I of a six-part family. Parts II–VI are their own board targets
(#41553–#41557) and become Part II–VI roadmaps on this base. The filed text
(`packages/HyperfiniteLengthCategories/filed.md`) is the specification. The report
(`reports/TARGET-HyperfiniteLengthCategories.md`) records the searches and the checks of the
filed mathematics.

This part states the collection's universe in the form its Lean uses. That universe is the classes
of bounded support inside one ultrapower along an ultrafilter that the collection constructs.
Inside it are internal types (classes of families of types, at every universe level), a transfer
calculus, an internal vocabulary with hyper arithmetic, a calculus of legal families over testable
index types, and countable saturation. Nothing on main, in the open roadmap pull requests, on the
board or in the pinned Mathlib and Tau Ceti states any of these objects (report, "Searches").

The roadmap owns four layers, as filed and named by their mathematics:

- **Layer 1, the index set (filed §§1–3).** Samples, the plane ultrafilter and its properties
  (bounds on `outer`, `budget`, `idx`, short tapes, capture), and the preorder on plane stages
  (§1). Sources of fresh coordinates, and their existence for every infinite type (§2). Worlds and
  the world ultrafilter; stages, trims and the factoring preorder; `horizonCount` and `rootCount`;
  the bound on stage coordinates; countable directedness of stages (§3).
- **Layer 2, the universe and transfer (filed §§4–5).** The image ultrafilters `base_j` and
  reindexing; the germs `G(α)` of bounded support; the standard internal type `αˢ`; internal types
  of level `u` with token and payload; representation at a stage; and the relation to ultrapowers:
  an elementary substructure of `M^U` that is the directed union of the images of the
  `M^(base_j)` (§4). Transfer at a stage and its rules, including the ∃/∀ rule with reindexing and
  the rule for quantifiers over proofs, and the quotation ★ (§5).
- **Layer 3, the internal vocabulary (filed §§6–8).** Internal maps, products, dependent maps and
  pairs; internal predicates and subtypes; internal finiteness, internal cardinality and `[n]`;
  `Dyn` and `box`; `idx` as an infinite element; discreteness of `ℕˢ` and `ℤˢ` (§6). Hyper
  arithmetic: the Mathlib classes that pass from `α` to `αˢ`, the internal casts, the analytic
  functions on `ℝˢ` and `ℂˢ`, index data and internal vectors (§7). The horizon `horizonN`,
  testable types and probes, their closure properties, and retracts onto probes (§8).
- **Layer 4, legality and saturation (filed §§9–13).** Spaces, laws, plots and legality, with
  their constructions and calculus (§9). Legality on internal types: on a testable type, legal
  equals internal (§10). The closure rules (§11). Packing, quantifiers over testable types,
  sections, presented families and selection (§12). Countable comprehension, overspill for legal
  predicates, initial segments of `ℕˢ`, and countable saturation for internal and for legal
  predicates (§13).

The order of the layers is forced. Layer 2 needs the stages and their directedness (§3(e)).
Layer 3 is transfer (§5) applied to ordinary facts. Layer 4 needs probes (§8), internal maps (§6)
and the quotation (§5(e)), and §13 needs the countable form of §3(e) and the horizon (§8(a)).

Boundaries. These are owned elsewhere and imported by name and section, never restated:

- **NonstandardExtensionsAndTransfer** (board design #42755). Its §1(a) is Łoś's theorem. Its
  §1(d) covers image ultrafilters, the induced elementary embeddings and directed unions of
  elementary substructures. Its §1(e) covers products of ultrafilters along a well-order. Its
  §§2(d), 2(e), 3(a), 4(a), 5(a)–(b), 7(a), 9(b) and its Notation are comparisons only. That
  roadmap's triage names this one as its consumer and leaves the collection's universe to it.
- **Mathlib**: the declarations listed under Suppliers.
- **Not in this part, as filed:** standard parts, scales and residue fields, and residue sums
  (Part II; the filing's forward pointers to Part II §7(c) and §§10–12 are prose comparisons only,
  see C4); length categories, flags, the selection oracle and arenas (Parts III–VI). The tactics
  `standardize`, `transfer_rep` and `legal` are described in words. The roadmap states the rules
  they implement (§5, §§9–12), never the tactics.

### Corrections and conventions (binding on the design)

- **C1, section ids.** About thirty board targets cite this part by the filed letters `§k(x)` (see
  Consumers). The design keeps the filed section numbers `k` and records one convention that maps
  each filed `§k(x)` to its heading. NonstandardExtensionsAndTransfer's triage prescribes the same
  for itself.
- **C2, §2 imports NET §1(e).** The filed route of §2(b) runs the construction of NET §1(e)
  (`add_i`, `before`, `through`, limits along tail ultrafilters) in the case `X_c = Finset K`,
  `W_c = Ultrafilter.of atTop`, and the filing itself says so. The design does not plan that
  construction again. The ultrafilter `V` and freshness come from NET §1(e): the right-to-left
  implication, applied after noting that the sets `{a : s ⊆ a}` lie in `Ultrafilter.of atTop`
  (`Ultrafilter.of_le`). §2 adds only the cardinal bound on maps `K → C`. The Lean's own
  construction (`Fresh.addCoord`, `Fresh.combine`, `Fresh.before`, `Fresh.through`) is named in the
  Relation line as the collection's realisation.
- **C3, transfer is the collection's, Łoś is NET's.** §5 is the collection's transfer calculus for
  Lean propositions about internal types at every level, including quantification over proofs. It
  is a different statement from NET §1(a) and stays. A consumer that needs Łoś's theorem for a
  first-order statement over standard sorts cites NET §1(a) through §4(e); this roadmap does not
  restate it. The same holds for §13: its statements are about legal predicates and internal
  types of this universe. The Relation lines (NET §§4(a), 7(a), 9(b) for one `base_j`) stay
  comparisons and never enter a Needs line.
- **C4, direction of supply.** No Needs line of this part cites Parts II–VI or any roadmap that
  consumes it. The filed mentions of Part II §7(c) (in §11) and Part II §§10–12 (in the comparison
  with M2 §7.3.1) become prose pointers or are dropped.
- **C5, citations.** The manuscript is cited by printed number and page: Definitions 5.21 and 5.24,
  p. 80; §7.3.1 and Definition 7.4, p. 130; Definitions 7.8 and 7.10, p. 132. It is never cited by
  lines of `build/main.tex`. The formal library is cited by file path and declaration name at
  commit 25d68c0 (for example `NSA/Shelf.lean`, `Plane.capture`), never by line numbers.
- **C6, statability of `Suggested.lean`.** Several definitions rest on existence theorems:
  - the world ultrafilter rests on a chosen source of fresh coordinates (§2(b));
  - `joint` rests on §3(e);
  - the element type of an exotic internal type is `Shrink (Fiber A)`, whose `Small` instance needs
    §3(e) and §4(d).

  No definition in `Suggested.lean` may rest on a sorried proof. The design takes the data as
  parameters (G1 below: directedness is a field of a stage system, and the collection's worlds are
  defined over a given `Source Requests`), or it proves the needed facts in `Suggested.lean`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status (T1 except
§12(b), T2). The locator `filed §k(x)` is the section and clause of the filed text. The Lean
locators are files and declarations of OAI26lib at commit 25d68c0 under
`lean/OAI/NumberTheory/RankCircuits` (`NSA/…`, `Grid/…`). Triage checked the mathematics of every
section (report, "Checks of the filed mathematics").

1. **Samples and the plane ultrafilter** (filed §1; `NSA/Shelf.lean`: `Alphabet`, `Letter`,
   `Plane.Sample`, `Plane.trim`, `Plane.sample`, `Plane.uf`, `outer_ge`, `budget_ge`, `idx_ge`,
   `short`, `capture`, the `Preorder` on `Plane.Stage`, `total`, `first_le`, `le_next`, `joint`,
   `sequence_bound`).
   - (a) Trims compose for `s(outer) ≤ t(outer)`, and the flattened tape of a trim is a prefix.
   - (b) The plane ultrafilter is the image of `Ultrafilter.of atTop` on inputs.
   - (c) For plane-most samples: `outer ≥ n`, `budget ≥ f(outer)`, `idx ≥ f(budget)`, the flattened
     tape has at most `budget` scrolls, and capture holds (`f(trim_s i)` occurs in the flattened tape
     of `trim_(s+1) i`).
   - (d) The preorder on plane stages is total, has least element 0, satisfies `s ≤ s+1`, has
     `max(s, t)` as an upper bound of `s` and `t`, and bounds every sequence.
2. **Fresh coordinates** (filed §2; `NSA/Fresh.lean`: `Source`, `Fresh.source`, `Source.exists`).
   - (a) The definition of a source of fresh coordinates for `K`.
   - (b) Every infinite `K` has one, with `C` the order type of `(2^#K).ord`. Route per C2: NET
     §1(e) with `Cardinal.lt_cof_ord_power` and `Ordinal.cof_toType`.
3. **Worlds, stages and trims** (filed §3; `NSA/Hull.lean`: `World`, `uf`, `plane`, `Stage`, `trim`,
   the `Preorder` on stages, `first`, `small`, `sequence_bound`, `joint`; `NSA/RootCount.lean`:
   `horizonCount`, `rootCount`, `le_rootCount`, `rootCount_pos`, `root_pow`).
   - (a) The world ultrafilter is `V` bound with the plane ultrafilter, and plane-most properties
     hold for most worlds.
   - (b) Stages, trims and the factoring preorder.
   - (c) The three laws of `rootCount`.
   - (d) `z_j < max(idx, horizonCount idx)` for most worlds.
   - (e) Every sequence of stages has an upper bound.
4. **Germs at bounded support; internal types** (filed §4; `NSA/Boot.lean`: `base`, `Reidx`, `G`,
   `g`, `D`, `tok`, `Fiber` with its `Small` instance, `U` (the type `αˢ`), `Obj`, `token`,
   `payload`, `germEquiv`, `germ`, `Rep` with `rep_obj`, `Rep.reidx`, `Rep.exists_rep`,
   `Rep.exists_represented`, `Rep.eq_iff`).
   - (a)–(d) as filed.
   - (e) For a many-sorted structure `M` with nonempty sorts, the classes `g_j(x)` over all stages
     form an elementary substructure of `M^U` containing the standard elements. Each
     `[x] ↦ g_j(x)` is an elementary embedding of `M^(base_j)`. Route: NET §1(d), with §3(e).
5. **Transfer and the quotation** (filed §5; `NSA/Runtime.lean`: `Tr`, `tr_const`, `tr_eq` and the
   rules, `finish`, `read`, `rep_read`; `NSA/Sequences.lean`).
   - (a)–(d) The transfer rules: constants and equality, the connectives, the ∃/∀ rule with
     reindexing, nonemptiness, the rule for quantifiers over proofs, and the conclusion from a
     samplewise statement.
   - (e) Models of data and the quotation ★.
6. **Internal maps, predicates, finiteness, the index** (filed §6; `NSA/Internal.lean`,
   `NSA/Legal.lean`, `NSA/InternalLaw.lean`, `NSA/Sections.lean`, `NSA/Sequences.lean`,
   `NSA/Cast.lean`). Clauses (a)–(f) as filed. The clause of (c) on the value map of `[n]`
   (injective, with image `{k < n}`) is written in the filing, not in the Lean.
7. **Hyper arithmetic and internal arrays** (filed §7; `NSA/Algebra.lean`, `NSA/Cast.lean`,
   `NSA/Real.lean`, `NSA/Analytic.lean`, `Grid/Index.lean`, `Grid/Array.lean`).
   - (a) The listed Mathlib classes pass from `α` to `αˢ`, and `std` is an injective, order
     reflecting ring homomorphism. In particular `ℝˢ` is a linearly ordered field.
   - (b) The internal casts.
   - (c) Square root, floor, ceiling, `exp` and `log` on `ℝˢ`; the `ℝˢ`-algebra `ℂˢ`; norms.
   - (d) Index data and the classes of internal vectors.
8. **The horizon and testable index types** (filed §8; `NSA/Horizon.lean`: `horizonN`, `Testable`,
   `Probe`; `NSA/Solo.lean`; `NSA/Legal.lean`; `NSA/InternalLaw.lean`).
   - (a) `horizonN`.
   - (b) Testable types and probes at level 3.
   - (c) Closure under `×ᵢ`, internal subtypes and internal dependent pairs, with their exponents.
   - (d) Every testable type is an internal retract of a probe.
9. **Spaces, laws, plots, legality** (filed §9; `NSA/Law.lean`: `Space`, `Space.locality`, `Law`,
   `Plot`, `Legal`, `AllLegal`, the constructions and the calculus). Clauses (a)–(d) as filed.
10. **Legality on internal types** (filed §10; `NSA/InternalLaw.lean`).
    - (b) A family over a probe is a plot exactly when it is internal.
    - (c) On a testable type, legal maps, legal predicates and legal dependent maps are internal.
11. **Closure rules of legality** (filed §11; `NSA/LegalRules.lean`, `NSA/Algebra.lean`,
    `Grid/Index.lean`). Clauses (a)–(c) as filed.
12. **Packing, quantifiers over testable types, sections, selection** (filed §12; `NSA/Legal.lean`,
    `NSA/Opack.lean`, `NSA/Sections.lean`, `NSA/Present.lean`, `NSA/Select.lean`). Clauses (a),
    (c)–(e) are T1; (b) is T2.
13. **Countable saturation, overspill, extension of sequences** (filed §13; `NSA/Saturation.lean`:
    `extend_fixed`, `extend_seq`, `idx_large`, `horizonN_gt`, `overspill`, `initial_std`,
    `saturation_ipred`, `saturation`).
    - (a) Every sequence in an internal type extends to an internal map on `ℕˢ`.
    - (b) `std n ≤ idx`, `std n < horizonN`, and `[horizonN]` is testable.
    - (c) Overspill for legal predicates on `ℕˢ`.
    - (d) Initial segments of `ℕˢ` below a standard bound are standard.
    - (e) Countable saturation for internal predicates and for legal predicates on every internal
      type.

### General statement beside the filed ones (principle 3)

The filed universe is one model, fixed by the collection's index set (§§1–3) and its horizon
formula (§3(c), §8(a)). The routes of §§4–13 use only the following properties of that model:

- the factoring preorder on stages;
- nonemptiness and directedness of stages (§3(e) for two stages);
- countable directedness, only in §13(a) and §13(e) (§3(e) for sequences);
- one element of `ℕˢ` as the bound that defines testable types (§8), which must be infinite only in
  §13(c) and §13(e) (§6(e), §13(b)).

So the theory holds for every system with these properties. The filed sections stay final targets
as filed, and this one is added:

- **G1, the bounded universe of a stage system.** A *stage system* consists of:
  - types `W` (worlds), `S` (samples) and `J` (stages), all of level 0 (or `Small.{0}`);
  - an ultrafilter `U` on `W`;
  - maps `trim : J → W → S`, preordered by `j ≤ k` iff `r ∘ trim_k = trim_j` holds `U`-almost
    everywhere for some `r : S → S`;
  - nonemptiness and directedness of `J` under that preorder, carried as fields.

  It is *countably directed* if every sequence in `J` has an upper bound. Fix a bound `H ∈ ℕˢ` and
  call an internal type testable if it is internally finite with `|A|ₕ ≤ H^n` for some `n ∈ ℕ`. A
  *horizon* is a bound with `std n < H` for every `n ∈ ℕ`. Then:
  - §4(a)–(e), §5, §6(a)–(d) and (f), §7 and §13(d) hold for every stage system;
  - §8(b)–(d), §§9–12 and the testability of `[H]` in §13(b) hold for every stage system and every
    bound `H`;
  - §13(c) holds when `H` is a horizon;
  - §13(a) holds for every countably directed stage system;
  - §13(e) holds for every countably directed stage system with a horizon.

  The collection's system is an instance: §3(e) gives countable directedness, and
  `H = horizonN` is a horizon by §13(b). The one-stage system (`J` a point, `S = W`, `trim = id`)
  gives the full ultrapower `G(α) = Filter.Germ U α`. In that case a horizon exists exactly when
  `U` is countably incomplete: take the class of a map `W → ℕ` that tends to infinity along `U`. So
  the collection's internal types, transfer, legality calculus and countable saturation also hold in
  the ultrapower of NonstandardExtensionsAndTransfer along any countably incomplete ultrafilter on a
  type of level 0. G1 also settles C6: once nonemptiness and directedness are fields,
  `Small (Fiber A)` and `joint` need no sorried theorem.

  The design either develops §§4–13 for a stage system and derives the filed sections as the
  instance (recommended), or states the filed sections and records G1 with routes that read
  verbatim in the general setting. Either way each clause carries its hypothesis (directedness,
  countable directedness, horizon) exactly. §§1–3 and §8(a) stay specific to the collection's
  model. Later parts use its particular features: capture (§1(c)), the fresh coordinates of stages
  (§3(b)) and the formula of `horizonCount`, which the Lean uses through Part II's scales.

## Suppliers

On the board (must precede this roadmap in the merge order):

- **NonstandardExtensionsAndTransfer** (design #42755, available, not yet in `merge-order/ORDER.txt`).
  Its triage states these as its final target 1, and each is recorded as a citation, not an
  addition:
  - §1(a), Łoś's theorem for many-sorted structures: the Relation lines of §5, and §4(e).
  - §1(d), the elementary embedding `M^(map p U) → M^U` and the elementary substructure of `M^U`
    formed by the classes `[y ∘ p]` over a family of maps in which any two factor through a third
    `U`-almost everywhere: input to §4(e).
  - §1(e), an ultrafilter on `∏ X_c` along a well-order whose coordinate `c` is `W_c`-generic over
    the earlier ones (with the equivalence): input to §2(b), per C2.
  - Comparisons only, never in Needs: §§2(d), 2(e), 3(a), 4(a), 5(a)–(b), 7(a), 9(b) and the
    Notation (countable incompleteness). Also its general form G1 (elementary extensions of a full
    structure), if its design states it, for the standard sorts through §4(e).

  Searched for each, by object, in NET's target file and filed text, on main, in the open pull
  requests and in Mathlib and Tau Ceti. No other owner exists: Mathlib's
  `FirstOrder.Language.Ultraproduct` is one-sorted and has no image ultrafilters, directed unions
  or products along a well-order.

Mathlib, at the pin (each name checked):

- `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.map`, `Ultrafilter.bind`
  (`Order/Filter/Ultrafilter/Defs.lean`), `Filter.atTop` with `atTop_neBot`.
- `Filter.Germ` with `Germ.coe_eq`, `Germ.map`, `Germ.map₂`, `Germ.const_inj`
  (`Order/Filter/Germ/Basic.lean`).
- `Small`, `Shrink` (`Logic/Small/Defs.lean`) and `small_of_surjective` (`Logic/Small/Basic.lean`).
- `Cardinal.lt_cof_ord_power` and `Ordinal.cof_toType`
  (`SetTheory/Cardinal/Cofinality/Ordinal.lean`).
- `Nat.findGreatest` with `Nat.le_findGreatest`, `Nat.findGreatest_spec` (`Data/Nat/Find.lean`).
- `Nat.card`, `Finite`, `Fintype`, `Fin`, `Real.exp`, `Real.log`, `Nat.ceil`, and the algebraic and
  order classes listed in filed §7(a).

Not suppliers: ValuationsOfOrderedFields (it serves Part II) and MetricUltraproductsOfNormedRings
(it serves NonstandardExtensionsAndTransfer). Tau Ceti has no ultrapower, germ or nonstandard code
at the pin, so it supplies nothing here.

Merge order: after NonstandardExtensionsAndTransfer, and so after that roadmap's own suppliers
(MetricUltraproductsOfNormedRings, line 512 of `merge-order/ORDER.txt`, and
ValuationsOfOrderedFields). Before every consumer below.

## Consumers

These board targets cite this part by its filed letters. The section lists were read from their
issue texts (data):

- **HyperfiniteLengthCategoriesPartII–PartVI** (#41553–#41557). Parts II–VI of this roadmap; the
  filing says each rests on Part I.
- **RestrictionToSynchronizedIntervals**, Parts I–VIII (#42327–#42334): §§4, 5, 7(d), 8, 9, 12, 13.
- **VerticalFluxReduction**, Parts I–III (#42191–#42193): §§1, 3(c), 5, 7(c), 8, 9, 10(c), 11.
- **ExtractionOfGaussianFlags**, Parts I and V (#42163, #42167): §§5, 8, 12.
- **InterpolationAtRetainedPlaces**, Parts I–II (#41808, #41809): §§4, 5, 9, 12.
- **ObstructionToMixing**, Parts I–III (#41706–#41708): §§5, 6(e), 10(c).
- **GlobalAndLocalRegisters**, Parts II–III (#41567, #41568): §4.
- **RestrictionSpacesOfStationsPartV** (#41564): §§4, 5.
- **SamplingFromExpandingNets** (#41558): §§5–7.
- **InternalWeakCurves**, Parts I–II (#42777, #42778): §9.
- **SimultaneousNearMinimizers** (#41572): §§1, 3–8, 13(b), with 13(e) for comparison.
- Through these, the top-level statements of the family: TateShafarevichFiniteness,
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests). None of them cites
  this roadmap directly.

Not consumers: PressureLawsAndTaggedPacketsPartV and Part VI (designs #42579, #42576) name this
part only to say their stages are other objects.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, preprint (M2), the authors' repository openai/math at commit 25d68c0, `paper.pdf`.
  Apache-2.0, licence class author-page, certified in `sources.toml` (same key and file as the other
  packages of this family). Checked locators, printed pages equal to page positions:
  - Definition 5.21 (internal sets and scales) and Definition 5.24 (ultrapowers and standard parts),
    p. 80;
  - §7.3.1 (countable saturation for families of measurements) and Definition 7.4 (countable
    saturation and reduct), p. 130;
  - Definition 7.8 (legal scalar families), p. 132, with the closure properties in the second
    paragraph after it;
  - Definition 7.10 (family axioms), p. 132, with its allowed index sets and condition (ii).

  Every filed description of these agrees with the text. The manuscript is a comparison, never a
  route input.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; licence class author-page, certified, keyed by `NSA/Boot.lean`.
  `NSA/Shelf.lean`, `Fresh.lean`, `Hull.lean`, `RootCount.lean`, `Runtime.lean`, `Saturation.lean`,
  `Law.lean` and `Horizon.lean` were read at the same commit, and every filed line locator checked
  in them agrees (report). The design rechecks the declarations it names in the other files.
- **Mathlib** files as listed under Suppliers.
- No book or paper beyond these. General background on ultrapowers is NonstandardExtensionsAndTransfer's
  (its GN and DGL), imported through that roadmap. No text is missing, so there is no
  `needs-references.toml` request.

## Risks

- **The supplier is not yet written.** NonstandardExtensionsAndTransfer is an available design.
  This roadmap cites its §1(a), §1(d) and §1(e) by the filed ids. The NET triage keeps its filed
  numbers (`### 1.x`), but the design rechecks the ids against NET's README once it exists, and
  the merge order must put NET first.
- **Many-sorted logic and universe levels in §4(e).** §4(e) uses many-sorted structures and the
  sorts `D_u` and `Type u`, which live at level `u + 1`. Mathlib's model theory is one-sorted. NET's
  design chooses between a one-sorted reduction and LogicFibrations (PR #3576). This roadmap must
  follow that choice and needs NET §1 for sorts at any universe level. If NET fixes one level,
  §4(e) is stated per level or for the standard sorts only. The other sections do not depend on
  this choice.
- **Sorried data in `Suggested.lean`** (C6). The universe of the filing is defined through a chosen
  source of fresh coordinates, `joint` and a `Shrink`. Each rests on a theorem of this roadmap.
  Without G1's structure or the proofs in place, `Suggested.lean` would carry definitions built on
  `sorry`.
- **Size of `Suggested.lean`.** The universe spans every level `u`, probes are fixed at level 3,
  `Dyn` sits at level `u + 1`, and §7 lists about thirty instances. The acceptance test should state
  the headline theorems (transfer rules, §10(c), §12(e), §13(c), §13(e), G1) with the definitions
  they need, not the whole API, and its elaboration time must be watched.
- **Section ids** (C1). About thirty consumer targets cite the filed letters. Renumbering breaks
  them.
- **Duplication against NonstandardExtensionsAndTransfer** (C2, C3). The filing re-runs NET §1(e)'s
  construction in §2 and names Łoś-type steps in §5. The design must import the former and keep
  §5 and §13 as statements about this universe, with comparisons only to NET §§2–9.
- **Machine-written sources.** The library and manuscript are unrefereed. Every route of the filing
  is T1 except §12(b) (T2, an outline of the Lean's steps). Triage checked the mathematics of every
  section and found no error. Two filed clauses have no Lean counterpart and are the roadmap's own:
  §6(c) on the value map of `[n]`, and §4(e).
- **Specific constants.** `horizonCount` involves `2^(2^(n^510000001))` and real `exp`/`log`. Every
  statement uses only its positivity and the three laws of `rootCount`, so no computation is needed.
  Later parts use the formula itself, so §3(c) keeps the filed definition exactly.
- No foundation far above the library. Every route uses Mathlib, NET §1 and earlier sections.
