Verdict: design
Name: GlobalAndLocalRegisters
Base: none
Owner: none

# Global and local registers, Part I: levels of cardinality and price readers; inputs and evaluation on good worlds; registers, bundles, namings and commands; lattice programs and compilers; the delivery class

Filed as board issue #41566. The filed text (`packages/GlobalAndLocalRegisters/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the conventions C1–C8 and the general targets G1–G2 below. The report
(`reports/TARGET-GlobalAndLocalRegisters.md`) records the searches, the checks of the filed
mathematics against the formal library and the manuscript, and the consumer census.

## Scope

This is a new roadmap. It is Part I of a five-part family. Parts II–V are their own board targets
(available, no triage file yet) and become Part II–V roadmaps on this base:

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #41566 | frames, readers and the delivery class |
| II | GlobalAndLocalRegistersPartII | #41567 | the engine: lengths from a price market (the model of a motor and its rolls, §§14, 16) |
| III | GlobalAndLocalRegistersPartIII | #41568 | prices in the residue: the press |
| IV | GlobalAndLocalRegistersPartIV | #41569 | the forge: the market and the motor of a frame (§10(b)–(c)) |
| V | GlobalAndLocalRegistersPartV | #41571 | the kiln: assembling the delivery (the family's headline, §16(d)) |

The family's headline is a construction: a term of the delivery class with no hypothesis. The
class is defined here (§15(d)); the term is built in Part V §16(d). It is the formal library's
counterpart of Theorem 10.14 "Categories of global and local registers" of the manuscript M2
(Sources). Part I proves no part of the headline. It owns the vocabulary in which the class is
stated and the small statements its fields rest on.

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states any object of this part (report, "Searches"). The family's Part I goes first,
so this is a design, not a Part II. There is no merge:

- Parts II–V cite this part by its filed ids (Consumers). None restates its objects.
- The other open designs and targets that share words or suppliers state other objects. They are
  HyperfiniteLengthCategories I–VI, SimultaneousFeasibilityOfPrices I–IV, RestrictionSpacesOfStations
  I–VI, InternalWeakCurves I–II, SimultaneousNearMinimizers and NonstandardExtensionsAndTransfer.
  For example, IWC's bundles with marks are not SFP's bundles, which §9 uses. SimultaneousNearMinimizers
  proves the proposition ready; this part only carries it as a field. These targets cite this part,
  or name it, or share a supplier. None of them plans a price reader, a register signature, a
  compiler, a mill, a plant or a chute.

**What this part owns.** It has the five filed layers, in the filed order, which the dependencies
force. Each layer is named by its mathematics:

- **Layer 1, levels of cardinality and price readers (filed §§1–4).**
  - Types of cardinality level n (at most #Alphabet_n) and their closure rules; ℂ_p and A_inf (§1).
  - Admitted reads, qualified tests, spines, lines and narrow codes; every qualified query is
    rendered by a code up to invariant tables (§2).
  - Requested tickets, price readers with their quote, spend and fresh readers, and their caps;
    frames (§3).
  - Existence of a price reader under the contract, by digests of states and an injection of digest
    sets into the tickets (§4).
- **Layer 2, inputs and evaluation (filed §§5–6).** Inputs and their size facts (§5). Needed
  tickets, Done, good worlds, and the evaluation of bounded readers by an eye against good worlds
  (§6).
- **Layer 3, registers and their data (filed §§7–10).**
  - Active shapes as registers, products over G-small index types (§7).
  - The register signature sig(z) (§8).
  - Bundles, projection along a map, capacity, posted cost, the entropy reader, fine bundles (§9).
  - Namings, commands (valid, tap, blind, stereo, wait), joint and metered prices, and clearness (§10).
- **Layer 4, lattice programs and compilers (filed §§11–12).** Lattice programs on Sub V and depth
  completeness (§11). Readouts, compilers, catalogues, cold and hot compilers, and compiler pairings
  (§12).
- **Layer 5, the delivery class (filed §§13–15).** Mills (§13), plants (§14), and yields, zooms,
  chutes and deliveries (§15).

Filed §16 compares the delivery class with M2 Theorem 10.14. It states nothing (C1).

**Boundaries.** These are imported by name and section, never restated (ids per C3):
HyperfiniteLengthCategories Parts I, II, III and V; SimultaneousFeasibilityOfPrices (Part I);
PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartIV; RestrictionSpacesOfStations
(Part I) §§8(a), 17; DeligneWeightsAndPurity §0.5; Mathlib.

These are not in this part, as filed:

- **The construction of a delivery** (Part V §16(d)). The models, markets and motors it uses are
  Part II §§14, 16 and Part IV §10(b)–(c). Here they are prose pointers only (C4).
- **The proof of ready.** An input carries ready (HLC V §2(d)) as a field, and nothing here proves
  it. The formal library proves it in `EllipticRank/Particle/Ready.lean` (`Oracle.ready`). On the
  board its owner is SimultaneousNearMinimizers §21, which is a consumer of this part (§1). So it is
  a prose pointer, never a *Needs:* entry.
- **The manuscript's abelian categories** (filed §16). They are compared, not stated.

### Conventions (binding on the design)

- **C1, section ids.**
  - Parts II–V and fourteen other open board targets cite this part by the filed numbers §1–§15
    and the filed clause letters and roman numerals (Consumers). The design keeps them.
  - Recommended scheme: the minor id is the filed number. Layer 1 gives 1.1–1.4, Layer 2 gives
    2.5–2.6, Layer 3 gives 3.7–3.10, Layer 4 gives 4.11–4.12 and Layer 5 gives 5.13–5.15. If a check
    refuses ids that are not contiguous, use 1.1–1.4, 2.1–2.2, 3.1–3.4, 4.1–4.2 and 5.1–5.3. Either
    way, Conventions carries one table from every filed `§k(x)` to its place. This is the
    arrangement of the family's other triages (HLC III C1, SFP G1, RSS C1).
  - Filed §16 states nothing, so it is not a `### k.n` target. It becomes a closing subsection,
    "Relation to the manuscript", and keeps its six numbered differences (1)–(6). The filed
    pointers "§16(3)" (in §13) and "§16(5)" (in §15) point there. No consumer cites §16.
  - New clauses take the next free letter of their section. G1 and G2 go in §1 and §6.
- **C2, citations of the sources.**
  - The filing cites M2 by line of `build/main.tex` throughout. The design cites printed numbers
    and printed pages instead, never `build/main.tex` lines. In this PDF, printed pages equal page
    positions (checked against the running heads). The locators:
    - §7.3.2 and Definition 7.5, p. 130; §7.3.3, p. 131;
    - §10.1.1, p. 271; Definition 10.4 with the table hypothesis after it, p. 273;
    - §10.2.1 and Definition 10.8 (the hierarchy levels and the fixed scale), p. 277;
    - Definitions 10.9–10.12 (the raw answer function), p. 278;
    - Definition 10.13 with the height requirements after it, and §10.2.2, p. 279;
    - Theorem 10.14, p. 280, and the paragraphs after it, pp. 280–281;
    - Definition 10.15, p. 281; Definition 10.19, p. 282; Definition 10.20, p. 283;
    - §10.3, pp. 290–292. The local answer function is on p. 290. The verification of the table
      hypothesis and the passage to the scales of M2 §15.3 are on p. 292.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file path and declaration name,
    never by line numbers. Abbreviations: `ER` = `lean/OAI/NumberTheory/EllipticRank`,
    `RC` = `lean/OAI/NumberTheory/RankCircuits`, `FQ` = `ER/FQ`. The library calls the zone of a
    bundle `ingot` (`Mill.ingot`) and the observation zone `mute` (`Plant.mute`). The README writes
    zone(x) and mute_p(x, t), as filed, and gives the library names once.
  - Both the manuscript and the library are machine-written and unrefereed. They are comparisons
    and locators, never route inputs.
- **C3, citations of the suppliers.** Some suppliers' README ids differ from the filed ones. The
  design cites README ids, with this table in its Conventions:

  | Filed citation here | Owner and README id |
  | --- | --- |
  | PL §1(a), "frame" (homonym only, C6) | PressureLawsAndTaggedPackets 1.1 (head of #7656) |
  | PL §1(c), the ring A_inf of two-sided ghost sequences | PressureLawsAndTaggedPackets 1.4 |
  | PL §2(a), ports, reads, tests, pull-back, shift, determination, Can, `≤` | PressureLawsAndTaggedPackets 1.6 |
  | PL IV, Notation: tests bounded by d, additive tests | PressureLawsAndTaggedPacketsPartIV, the definitions its triage (G4) puts in its Conventions |
  | PL IV §1, the calculus of `≤` | PressureLawsAndTaggedPacketsPartIV §1(o) (README id 1.1(o) under its recommended scheme) |
  | BooleanCircuitsAndBitArithmetic, Notation (the selector) | its Conventions, "Selectors" (head of #7729) |
  | BooleanCircuitsAndBitArithmetic §2(a), (c) (renaming, composition) | its 1.2 and 1.3 |
  | BooleanCircuitsAndBitArithmetic §3(d) (the layered recursion) | its 3.4 |

  - The PL-IV facts that §2(c) uses are split between owners. `T ≤ T`, `S ≤ S + T` and the fact
    that pull-backs preserve `≤` are PL 1.6. Transitivity, `0 ≤ T`, `S + T ≤ U` iff `S ≤ U` and
    `T ≤ U`, the fact that shifts preserve `≤`, and `ex(d, f) ≤ T` iff T determines f at depth d
    are PL-IV §1(o). `S ≤ U` and `T ≤ V` give `S + T ≤ U + V` by these.
  - HLC I–III and V, SFP and RSS keep their filed ids (their triages' C1/G1). I checked every
    clause id this part cites against the filed texts: HLC I §§1(a), 6(d), 8(b), 9(c), 10(a),
    11(a), 12(a)–(c); HLC II §§1(b), 2(d), 7(d), 12(a)–(b); HLC III §§2(b)–(c), 15(a), 16(d);
    HLC V §§1(a), 1(d), 2(b), 2(d), 4(b)–(d), 11(b); SFP §§1(a), (d), (e), 2(a), (c), 3(a)–(b),
    4(b)–(c), 5(a), 6(a)–(c), 7(b), (c), (f), (g), (h). All of them exist.
  - DeligneWeightsAndPurity §0.5 is on main.
  - The design rechecks every supplier id at the supplier's README when it writes.
- **C4, direction of supply.**
  - No *Needs:* line cites Parts II–V, SimultaneousNearMinimizers, InterpolationAtRetainedPlaces or
    any other consumer.
  - These stay prose pointers: the filed mentions of Part II §§4(b), 10(b), 14, 16, Part IV
    §10(b)–(c) and Part V §16(d) (Scope, Notation, §15's headline line), the library's `FQ/Finish.lean`
    and `Particle/Ready.lean`, and SimultaneousNearMinimizers §21.
  - §11's comparison with BooleanCircuitsAndBitArithmetic is a comparison. As filed, no statement
    of that roadmap is applied, so it is never on a *Needs:* line.
- **C5, the additions to DeligneWeightsAndPurity §0.5.** The filing asks §0.5 for items (v)–(vii).
  Each was searched for by object (report). The parts already stated are citations; the rest is
  the addition. The item labels (v), (vi), (vii) are fixed. EllipticCurveEnvironments (#41709) and
  LocalDifferentsThroughEmbeddings (#42586) already cite "DeligneWeightsAndPurity §0.5 with the
  items (v)–(vii) added in GlobalAndLocalRegisters Part I §1".
  - **(v), cardinality through a dense subset, and #ℂ_p = 𝔠.** The whole item is the addition.
    - Not this object:
      - Mathlib has no bound #Y ≤ #D^ℵ₀ for a dense D and no #ℂ_[p].
      - PerfectoidSpaces §P6.2 (`completion_cardinality_bound`, on main) bounds the completion of
        a first-countable Hausdorff uniform additive group. That is another generality.
      - Tau Ceti has `TauCeti.mk_le_continuum_of_secondCountableTopology`. It gives #ℂ_p ≤ 𝔠
        only after a separability argument (Krasner), which the filed route avoids.
    - Cite in the route: Mathlib `mem_closure_iff_seq_limit`, `tendsto_nhds_unique`,
      `Cardinal.mk_arrow`, `Cardinal.continuum_power_aleph0`,
      `UniformSpace.Completion.denseRange_coe`, `continuum_le_cardinal_of_nontriviallyNormedField`
      and `PadicComplex`; Tau Ceti `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic`
      (#ℚ̄_p = 𝔠, which DWP §0.5(iii) also states).
    - Recommended form: state the bound for a first-countable Hausdorff space Y. The filed route
      works unchanged there (sequences reach the closure, and limits are unique). The metric case,
      as filed, is its instance.
  - **(vi), isomorphisms of algebraically closed fields extending two embeddings.**
    - Cite the equivalence, with the algebra structures given by i and j (Mathlib
      `faithfulSMul_iff_algebraMap_injective`):
      - Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` for one direction;
      - Mathlib `AlgEquiv.lift_trdeg_eq` for the other;
      - Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend` for the cardinal clause when K is
        countable.
    - Addition: the cardinal clause for every K with max(#K, ℵ₀) < κ = #L = #M. Its route is two
      lines:
      - Mathlib `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift` gives #L = max(#K, #s, ℵ₀) for
        a nonempty transcendence basis s;
      - an empty basis would make L algebraic, so #L ≤ max(#K, ℵ₀) by
        `Algebra.IsAlgebraic.cardinalMk_le_max`;
      - hence #s = κ, and likewise for M.
    - The remark that embeddings of a countable field into ℂ and into ℂ_p differ by an isomorphism
      ℂ ≅ ℂ_p is `exists_ringEquiv_extend` with `Cardinal.mk_complex` and (v).
  - **(vii), the fixed field of the automorphisms over a subfield.** The whole item is the
    addition.
    - Special cases already stated:
      - Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` and `fixedField_top_eq_bot`,
        for a perfect subfield;
      - BelyiMaps §10.5, statement 1, for L = ℂ.
    - A shorter route than the filed one, from Tau Ceti:
      - z transcendental: `Transcendental.exists_algEquiv_apply_eq_add_one` moves it;
      - z algebraic: z lies in the algebraic closure of k in L, which is normal over k. Restriction
        onto it is onto (`AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`), so z lies in the
        fixed field of its automorphism group. That field is purely inseparable over k
        (`TauCeti.IntermediateField.isPurelyInseparable_fixedField_top`), so z^q ∈ k.
    - Either route may be used. The filed one goes through (vi).
  - **Fallback.** If DeligneWeightsAndPurity does not take an addition, the design states it in §1
    with its label, (v), (vi) or (vii), and with its route, and records that. It is never stated
    twice. Either way, ECE and LDTE cite it by label.
- **C6, names.** The Conventions record each homonym once:
  - **level.** A level of cardinality (§1; the library's `Space n`) is not a universe level. §12's
    "internal types of level 3" and HLC III's "lowest level" are universe levels. The README says
    "level of cardinality n", the consumers' phrase (SimultaneousNearMinimizers), and "universe
    level" or "the probes' level" (HLC I §8) for the other.
  - **frame.** This part's frame (§3(c)) is not PL 1.1's frame.
  - **book.** This part's book (§2(d)) is not SFP §14's book.
  - **catalogue.** A compiler's catalogue (§12(c)) is not SFP §1(e)'s catalogue, which is the sense
    everywhere else.
  - **ticket.** A ticket is SFP §7(h)'s, an oracle ticket is HLC V §1(a)'s, and a ticket of a wire
    (Part II §10(b)) is a card.
  - **eye.** An eye (HLC V §§2–3) is neither RSS §12's precision eye(g) nor Part II §4(b)'s eye(A).
  - **good.** Good worlds of a frame (§3(c)) and of an input (§6) are not HLC V's predicate
    Good_V(s, w).
  - **register.** ObstructionToMixing's two-register coder (#41706) is another object.
  - **spine.** VerticalFluxReduction's spine(g) (#42191) is another object.
  - **bundle.** InternalWeakCurves' bundles with marks are other objects. §9's bundles are SFP
    §4(b)'s.
- **C7, statuses, as filed.**
  - T1: §1, §2, §4, §5, §6, §7, §8, §3(b), §9(c), §10(i)–(iii), the statement of §11 and §15(b).
  - Definitions: §3(a), (c), §9(a)–(b), §10(a)–(c), §11's programs and depth completeness, §12,
    §13, §14 and §15(a), (c), (d).
  - T1 means the route is complete from Mathlib, the cited sections and earlier sections, with
    every inequality written out. The design keeps the filed inequalities written out (for example
    §3(b), |quote| ≤ d·M^20 and 0 ≤ spend ≤ Γ^3·vol, and §6(b)'s 1/M tiny at G).
  - No final target of this part is the construction of a delivery.
- **C8, the acceptance test.**
  - Statable at the pins from Mathlib alone, and so in `Suggested.lean`:
    - G1;
    - §1(a)–(b), in the form "#α ≤ ℶ_n" (Mathlib `Cardinal.beth`). If HLC I's `Suggested` module
      is on main, use #Alphabet_n through it;
    - §1(c) for ℂ_[p] (Mathlib `PadicComplex`);
    - for A_inf, the bound for every subtype of ℤ → ℂ_[p] (PL 1.4 makes A_inf one), unless PL's
      `Suggested` module is on main.
  - §§2–15 need internal types, scales, length categories, observers (HLC I–III, V), palettes and
    contracts (SFP), tests (PL, PL-IV) and gauges (RSS). `Suggested.lean` imports those roadmaps'
    `Suggested` modules if they are on main when the design writes. Otherwise these sections are
    recorded as not statable, as RSS C9 does.
  - The additions of C5 belong to DeligneWeightsAndPurity, not to this `Suggested.lean`, unless the
    fallback puts them here.
  - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status (C7). The
locator `filed §k(x)` is the section and clause of the filed text. Library locators are files and
declarations of OAI26lib at commit 25d68c0 (C2). Triage checked the mathematics of every clause
named in the report ("Checks"). The statements are the filed ones and are not repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(c) | levels of cardinality; monotonicity, ℵ₀ ≤ #Alphabet_n, countable types, ℝ; closure under ⊕, ×, List, Multiset, subtypes, surjective images, injective preimages, Σ; Set and → raise the level by one; ℂ_p (levels ≥ 1), A_inf (levels ≥ 2); with the additions (v)–(vii) of C5 | T1 | `FQ/ShelfSpace.lean` (`Space` and its lemmas), `FQ/GhostSpace.lean` (`Space.cp`, `Space.ainf`); located: `RC/EC/Extend.lean` (`mk_Cp`, `extend_pair_inj`, `extend_pair_Cp`, `exists_of_fixed`) |
| T2 | §2(a)–(e) | admitted reads, qualified tests and their closure; spines, the dry spine, lines and rendering; covering of reads and tests; books on a clock, codes and their level; rendering of a qualified query by a code up to Invariant | T1 | `FQ/Frame.lean` (`Admits`, `Qualified`, `Book`, `admits`), `FQ/Qualified.lean`, `FQ/Narrow.lean` (`Spine`, `Line`, `render`, `covers_read`, `covers_test`, `Spines`, `Code`, `covers`) |
| T3 | §3(a)–(c) | requested tickets; price readers with quote, spend, fresh; their caps; frames; good worlds of a frame | definitions; (b) T1 | `FQ/Frame.lean` (`Requested`, `Reader`, `Frame`), `FQ/Good.lean` (`Frame.Good`), `FQ/Bounded.lean` (`quote_capped`, `spend_capped`) |
| T4 | §4, (a)–(b) | countability of tokens and menus; states, digests (level 8), equal digests win the same requested tickets; existence of a price reader under the contract | T1 | `FQ/Countable.lean`, `FQ/Digest.lean` (`State`, `wins`, `digest`, `Same`), `FQ/Reader.lean` (`exists_reader`) |
| T5 | §5(a)–(d) | inputs; 1 ≺ J, 0 ≤ J ≤ l ≤ L; 0 ≤ Γ ≤ M; 1 ≤ B, 0 ≤ D ≤ B ≤ l; d = 1/l | T1 | `FQ/Input.lean` (`Input`, `age_size`, `j_size`, `g_size`, `d_size`, `d_eq`) |
| T6 | §6(a)–(d) | needed tickets, Done, good worlds; honouring by a fitting set; an eye's evaluation against Done worlds and good worlds | T1 | `FQ/Good.lean` (`good_iff`, `honored`, `optimistic_on`, `eval_on`, `optimistic`, `pessimistic`, `eval_le`, `le_eval`) |
| T7 | §7(a)–(c) | active shapes, registers, Map, pair, focus, pi₀, many; activity of products over G-small index types; legality | T1 | `FQ/Carrier.lean` (`Active`, `Reg`, `pi₀`, `pi_active`, `many`, `many_base`, `unpack`) |
| T8 | §8 | eval, single, tuple, diag, subtotal; the knobs of z are coherent and form a signature at G | T1 | `FQ/Ops.lean` (`knobs`), `FQ/Wire.lean` (`packs`, the `Coherent` instance, `sig`), `FQ/IndexLaw.lean` |
| T9 | §9(a)–(c) | projection of bundles; capacity, posted cost, entropy reader; Ore(a), count, fine bundles, products of fine bundles | definitions; (c) T1 | `FQ/Ore.lean` (`Projects`, `Ore`, `Fine`, `prodOre`, `fine_prodOre`) |
| T10 | §10(a)–(c), (i)–(iii) | namings; joint; commands, valid, tap, blind, stereo, beam, meter; transfers; clearness; validity closure, boundedness of readers, clearness from good worlds | definitions; (i)–(iii) T1 | `FQ/Voice.lean` (`Voice`, `joint`, `Valid`, `beam`, `meter`, `Clear`), `FQ/Commands.lean`, `FQ/Bounded.lean` (`meter_capped`, `clear_of`) |
| T11 | §11 | lattice programs on Sub V; depth completeness; programs are legal and closed under reindexing, cases and substitution | definitions; statement T1 | `ER/XTR/Iter.lean` (`Schematic`, `IDC`, `Schematic.legal`, `reindex`, `ite`, `subst`) |
| T12 | §12(a)–(f) | Readout; compilers with (mono), (pull), (piece), (split), (sparse), (bot), (prod), (image, kernel), (window), (pi); catalogues; cold and hot compilers; compiler pairings | definitions | `ER/Low/Compiler.lean` (`Readout`, `Compiler`, `Catalog`, `Cold`, `Hot`, `Pairing`) |
| T13 | §13(i)–(vi) | gauges of z, mean over the roll, Accept, ask; mills with δ, lip, depth completeness, browse, the volume bound, zone(x) and its five laws, cash | definition | `FQ/Mill.lean` (`Input.Gauge`, `meanRoll`, `Accept`, `gaugeAsk`, `Mill`) |
| T14 | §14(i)–(x) | plants: clearness of products and the observation zones mute_p with their nine laws | definition | `FQ/Plant.lean` (`Plant`) |
| T15 | §15(a)–(d) | yields; zooms, the high input, up, fold and spread; chutes; deliveries; the statement (b) | definitions; (b) T1 | `FQ/Chute.lean` (`Zoom`, `high`, `up`, `fine_up`, `fold`, `spread`, `fold_spread`, `spread_fold`, `eval_fold`, `Chute`), `FQ/Delivery.lean` (`Yield`, `Delivery`); located: `FQ/Finish.lean` (`FQ.delivery`, Part V) |

The design keeps every filed comparison with M2 (C2 for the locators), the filed Checks and the
filed Relation paragraph of §11. Filed §16 becomes the closing comparison (C1).

### General statements beside the filed ones (principle 3)

- **G1, closure rules for every infinite cardinal.** §1(a)–(b) are the case κ = #Alphabet_n of
  one statement. For every infinite cardinal κ, the types of cardinality ≤ κ are closed under
  α ⊕ β, α × β, List α, Multiset α, subtypes, images under surjections, preimages under
  injections, and Σ_(x∈α) f(x) with every #f(x) ≤ κ. Moreover #Set α ≤ 2^κ and #(α → β) ≤ 2^κ.
  The design adds the identity #Alphabet_n = ℶ_n (induction, with Mathlib `Cardinal.beth_zero`,
  `Cardinal.beth_succ`, `Cardinal.mk_set` and `Cardinal.mk_nat`), which the filing states only as a
  remark. Level n is then #α ≤ ℶ_n, and §1(a)–(b) are G1 at κ = ℶ_n.
  - The route is the filed one. It uses Mathlib `Cardinal.add_le_of_le`, `Cardinal.mul_le_of_le`,
    `Cardinal.mk_list_le_max`, `Cardinal.mk_sigma`, `Cardinal.sum_le_sum`,
    `Cardinal.power_le_power_left`, `Cardinal.mk_le_of_surjective` and
    `Cardinal.mk_le_of_injective`.
  - It is a final target (T1), statable from Mathlib alone (C8). The filed clauses stay as filed,
    and SimultaneousNearMinimizers' citation of §1(a)–(b) stays valid.
- **G2, evaluation for every full observer.** §6(b)–(d) are stated for an eye, an observer whose
  fullness is ready, using the input's field ready. The route uses only that the observer's
  fullness holds (HLC V §4(d)). The design states (b)–(d) for every observer ω with a fullness
  `full` and a proof of `full`; eyes with the input's ready are the instance.
  - This matches HLC V's triage, which states its own evaluation layers for any observer.
  - It is a final target (T1). §6(a) does not involve ω and stays as filed. Consumers cite
    §6(c)–(d) for eyes (GLR III #41568, IRP III #41810), and those citations stay valid.

No other filed statement is a special case of a more general one that the sources support:

- §§2–4 are stated for every palette, extra and book.
- §§5–15 are stated for every input, length category, compiler and gauge of the framework.
- The levels 6 and 32 are the family's fixed constants. Tickets are elements of Alphabet_32 (HLC V
  §1(a)), and spines are of level 6 (§2(b); IRP II cites "pages (level 6)"). The route of §4 would
  take auxiliaries of any level n ≤ 29. The design may say so in a remark, but should not change
  the filed constant.

## Suppliers

These are on the board and must precede this roadmap in the merge order. None of them is in
`merge-order/ORDER.txt` yet.

- **HyperfiniteLengthCategories** (design #42849): §1(a) (the alphabets); §§4–6 (internal types,
  ★, transfer, internal maps, ×ᵢ, box ∈ Dyn, internal finiteness, |A|ₕ); §8 (testable types,
  probes); §§9–12 (laws, plots, legal families, packing, sections).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1 (≼_g, ≺_g, ≤ₐ_g, =ₐ_g); §2 (scales,
  v(G), moderate, tiny); §§5–6 (R_G, res, val); §7 (legal residue families, G-small types);
  §12 (light sets, residue sums, hsum).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): Notation; §2 (knobs, coherence,
  signatures); §4 (length categories); §§6–9 (⊥, ⊓, ⊔, dim, leakage, objects, Sub V); §§15–16 (Π, ⋁).
- **HyperfiniteLengthCategoriesPartV** (design #42890): §1 (tickets, worlds, readers, fitting sets);
  §2 (observers, near ω, the specification, ready); §3 (master); §4 (bounded readers, Good_V, the
  evaluation calculus); §11(b) (boxed families). HLC V's triage lists this part as a consumer of
  exactly these ids.
- **SimultaneousFeasibilityOfPrices** (Part I; design #42751): §§1–7 at the filed ids. Its triage
  (G1) lists this part as a consumer of §§1–7.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520): the definitions "bounded by d" and
  "additive" and §1(o) (C3). Its triage lists this part as a consumer of Notation, §1 and §1(e).
- **RestrictionSpacesOfStations** (Part I; design #42910): §8(a) (rolling actions, push, pull) and
  §17, §17(b) (reduction data and gauges). Its triage lists this part as a consumer of §§8(a), 17
  and 17(b).

This is an open pull request:

- **PressureLawsAndTaggedPackets** (#7656; `merge-order/ORDER.txt` line 61): 1.4 (A_inf) and 1.6
  (reads and tests), with 1.1 named once as a homonym (C3).

Compared, not supplying (C4):

- **BooleanCircuitsAndBitArithmetic** (#7729; `merge-order/ORDER.txt` line 548): Conventions,
  1.2, 1.3 and 3.4, as prose comparisons in §11.

On main:

- **DeligneWeightsAndPurity** §0.5 (i)–(iv), with the additions (v)–(vii) of C5 filed there.
- **BelyiMaps** §10.5, statement 1, the case L = ℂ of (vii). It is cited in the addition's text as
  the special case.
- **PerfectoidSpaces** §P6.2 is related to (v) and is named in the report. It is not cited, because
  the filed route is self-contained and citing it would put DWP after PerfectoidSpaces.

From Mathlib at the pin (each name checked):

- cardinals: `Cardinal.beth`, `Cardinal.beth_zero`, `Cardinal.beth_succ`, `Cardinal.mk_set`,
  `Cardinal.cantor`, `Cardinal.mk_real`, `Cardinal.mk_complex`, `Cardinal.mk_list_le_max`,
  `Cardinal.mk_arrow`, `Cardinal.power_le_power_right`, `Cardinal.continuum_power_aleph0`,
  `Cardinal.mk_le_of_injective`, `Function.invFun`, `Function.invFun_eq`;
- topology and p-adics: `mem_closure_iff_seq_limit`, `tendsto_nhds_unique`,
  `UniformSpace.Completion.denseRange_coe`, `Padic.denseRange_ratCast`, `PadicAlgCl`,
  `PadicComplex`, `continuum_le_cardinal_of_nontriviallyNormedField`;
- fields: `Algebra.IsAlgebraic.cardinalMk_le_max`, `IsAlgClosed.isAlgClosure_of_transcendence_basis`,
  `IsAlgClosure.equivOfEquiv`, `IsAlgClosed.cardinal_le_max_transcendence_basis`,
  `IsAlgClosed.cardinal_eq_cardinal_transcendence_basis_of_aleph0_lt'`,
  `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift`, `AlgEquiv.lift_trdeg_eq`,
  `faithfulSMul_iff_algebraMap_injective`;
- linear maps: `LinearMap.proj`, `LinearMap.single`, `LinearMap.pi`, `LinearMap.id`, `comp`,
  `prod`, `fst`, `snd`, `inl`, `inr` (§8).

From Tau Ceti at the pin (each name checked): `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`,
`TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`,
`TauCeti.IsAlgClosed.fixedField_top_eq_bot`, `Transcendental.exists_algEquiv_apply_eq_add_one`,
`AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`,
`TauCeti.IntermediateField.isPurelyInseparable_fixedField_top`, `TauCeti.Padic.cardinalMk_eq_continuum`
and `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic` (all for C5).

None of these suppliers cites this part as a supplier, so there is no cycle. HLC V, SFP, PL-IV and
RSS name this part only as a consumer.

Merge order: after PressureLawsAndTaggedPackets (line 61) and after the designs HLC I, II, III, V,
SFP, PL-IV and RSS. It goes before every consumer below, and before BooleanCircuitsAndBitArithmetic
or after it, as the comparison is prose.

## Consumers

These board targets cite this part by its filed ids. I read the ids in their issue texts (data).
Every id they cite exists in the filed text.

- **GlobalAndLocalRegistersPartII** (#41567): §15(d).
- **GlobalAndLocalRegistersPartIII** (#41568): §§2(a), 2(d), 3, 3(a)–(b), 5, 6, 6(c).
- **GlobalAndLocalRegistersPartIV** (#41569): §§2, 3, 5, 7, 7(a)–(c), 8, 9, 9(c), 10, 10(b), 15(d).
- **GlobalAndLocalRegistersPartV** (#41571): §§3, 3(a)–(c), 4(a), 5, 5(c), 6, 7–15, among them
  9(a), 10(c), 11, 12(a), 12(b)–(d), 12(f), 13, 13(v), 14, 15(a)–(d).
- **SimultaneousNearMinimizers** (#41572): §§1, 1(a)–(b) (tickets and worlds have level 32). It is
  also the owner of ready (C4).
- **InterpolationAtRetainedPlaces**:
  - I (#41808): §§5, 7, 7(b)–(c), 8, 9, 9(a), 13, 13(v), 15(d);
  - II (#41809): §§1–9, 15, among them 1(c), 2(d), 3(a), 3(c), 4, 15(b), 15(d);
  - III (#41810): §§5–10, 13, 15, among them 5(d), 6(d), 9(a), 13(i), 13(iv), 13(v), 15(a), 15(d);
  - IV (#41811): §§7–9, 13, 13(iv), 13(v), 15(d);
  - V (#41812): §§10(b), 10(ii)–(iii), 13(v), 14, 14(ii)–(x), 15(d).
- **VerticalFluxReduction**:
  - II (#42192): §§3, 3(a)–(c), 5, 7, 9, 9(b), 11, 13, 13(ii), 13(iii), 13(v);
  - III (#42193): §§5, 11, 13, 13(ii), 13(iii).
- **ExtractionOfGaussianFlags** I and II (#42163, #42164): §11.
- **RestrictionToSynchronizedIntervals**:
  - I (#42327): §§12, 12(f);
  - VIII (#42334): §§15, 15(b)–(c).
- **Through the additions of C5:** EllipticCurveEnvironments (#41709) and
  LocalDifferentsThroughEmbeddings (#42586) cite DeligneWeightsAndPurity §0.5 (v)–(vii) "added in
  GlobalAndLocalRegisters Part I §1".

Through these, the family's top statements consume it: TateShafarevichFiniteness,
RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests). None of them cites
this part directly.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`. Apache-2.0, licence
    class author-page, certified in `sources.toml`. Same key and file as in the family's other
    packages.
  - Locators: those of C2. I checked them against the text. The printed numbers and titles agree
    with the filing. So do the filed descriptions of the hierarchy levels (§10.2.1), the raw answer
    function (after Definition 10.11), flatness (Definition 10.13), the two height inequalities with
    the factor 1 − e_15⁻¹, Theorem 10.14 and the paragraphs after it, the boosted score with
    δ = 1/E_15 after Definition 10.4, and the passage to the scales e_17, e_13 and e_9 in §10.3.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; author-page, certified, keyed by `ER/FQ/Delivery.lean`.
  - I read 25 further files at the same commit through the same service: every restated and every
    located file of the filing.
  - Every filed line range I checked encloses its declarations. The definitions of `Space`,
    `Reader`, `Frame`, `exists_reader`, `Input`, the evaluation lemmas of `FQ/Good.lean`, `Mill`,
    `Plant`, `Compiler`, `Cold`, `Hot`, `Pairing`, `Schematic`, `IDC`, `Zoom`, `Chute`, `Yield` and
    `Delivery` agree with the filed statements (report).
- **Mathlib and Tau Ceti** at the pins, as listed under Suppliers.
- No book or paper is cited, as filed. The additions of C5 are classical field theory and point-set
  topology, and their routes are written in the filing.
- No text is missing, so there is no `needs-references.toml` request.

## Risks

- **Suppliers not yet written.**
  - HLC I, II, III and V, SFP, PL-IV and RSS are available designs. PL is an open pull request
    whose README renumbered its sections (C3).
  - This roadmap cites them by filed ids mapped to README ids. The design rechecks each id against
    the supplier's README when it writes, and the merge order must put them first.
  - If a supplier renumbers, the Conventions tables absorb it. Consumers cite this part's own ids,
    which C1 keeps.
- **The additions to DeligneWeightsAndPurity** (C5).
  - If §0.5 declines them, C5's fallback puts them in §1.
  - EllipticCurveEnvironments and LocalDifferentsThroughEmbeddings already cite them by label.
    Those are arithmetic roadmaps that otherwise need nothing from this family. If they reach
    design before the additions land in DWP, they wait for the addition or cite the Tau Ceti
    declarations of C5 directly. The operator may prefer to file (v)–(vii) as a separate small
    addition to DWP.
- **No headline here.** Part I states the delivery class and small T1 statements. The family's
  value rests on Parts II–V, the construction (Part V §16(d)) above all, and on the proposition
  ready, proved in SimultaneousNearMinimizers §21. Part I's own targets do not depend on either.
- **The acceptance test is thin** (C8). Only §1, G1 and the ℂ_p clause are statable from Mathlib
  alone. The rest needs the `Suggested` modules of seven roadmaps that are not on main.
  `Suggested.lean` must not fill the gap with sorried data.
- **Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and library,
  consulted as text; nothing was built. The checks I did by hand are in the report. The design
  checks the rest, in particular §2(e), §4(b) (equal digests win the same requested tickets) and
  §8 (the eight identities with families).
- **Size and homonyms.** There are fifteen sections with long field lists (§§12–14). The README
  must keep every filed clause label (C1) and name the homonyms of C6 once.
