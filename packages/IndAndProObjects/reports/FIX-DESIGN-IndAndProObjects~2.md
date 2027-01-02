# FIX-DESIGN-IndAndProObjects~2

Repair of the design of IndAndProObjects after the review REV-DESIGN-IndAndProObjects (two
findings, five small corrections, two format notes, two questions for the author). Files changed:
`packages/IndAndProObjects/design/README.md`, `packages/IndAndProObjects/design/plan.json`,
`packages/IndAndProObjects/sources.toml`. The design has no `Suggested.lean`, so nothing was
elaborated and no `#check` pass applies.

## REV-DESIGN-IndAndProObjects/F01 (P2) — applied

§6.3: "(proved in OAI26lib, IndBasic.lean, the instances for Pro.const)" → "(OAI26lib proves the
case of shapes in `Type v` and the finite limits: IndBasic.lean, the instances for Pro.const; the
extension to shapes of every size is deduced in the route)". Plan locator 6.3 and manifest alike.
Pattern: §5.1 now "OAI26lib proves the case of `C` with finite limits".

## REV-DESIGN-IndAndProObjects/F02 (P2) — applied

§1.4, first Check: "the statements with a hypothesis on `C` are not triggered" → those whose
hypothesis includes the empty diagram (finite or small (co)limits, finite (co)products, empty
index) are not triggered; those on equalizers, coequalizers and (co)products of a nonempty shape
are triggered and hold vacuously. The plan's test "empty category" of 1.4 changed alike.

## REV-DESIGN-IndAndProObjects/C01 (small correction) — applied

Future tense for roadmaps that exist nowhere: Summary ("is planned to state", "will build"), the
sequels sentence, Conventions (prolongations "outside this roadmap, planned as
IndAndProObjectsPartII, in its §5"), the Layer 4 opening, §4.1, Downstream consumers ("will use")
and Scope and ownership ("Outside this roadmap and planned as its sequels"). Plan summary and
consumers alike.


## REV-DESIGN-IndAndProObjects/C02 (small correction) — applied

§6.8 `*Needs:*` gains §4.3; §4.3 `*Needs:*` gains §1.1 and §4.1. The Dependencies of Layers 4 and 6
follow (§6.8 uses §4.3 for its two consequences). Plan prerequisites: `target:4.3` added to 6.8,
`target:1.1` and `target:4.1` to 4.3; all earlier sections, no cycle.

## REV-DESIGN-IndAndProObjects/C03 (small correction) — applied

§5.5 `*Needs:*` now reads "Mathlib `NatTrans.epi_iff_epi_app`, `Limits.isLimitConstCone`; and, for
the instance in `D = Pro A`, §4.3 and §5.3"; the Dependencies of Layer 5 say the statement on an
arbitrary abelian `D` uses only Mathlib and its instance in `Pro A` uses §4.3 and §5.3.

## REV-DESIGN-IndAndProObjects/C04 (small correction) — applied

§4.3 "(Isa02, §7)" → "(stated in Isa02, §7, with the proof referred to Artin–Mazur)"; §4.2 the same
for the dual statement. §1.4 "(for finite limits, Isa02, Proposition 3.2)" → "(for limits of finite
loopless shapes, which give all finite limits through finite products and equalizers, Isa02,
Proposition 3.2)". Plan locators of 1.4, 4.2 and 4.3 alike.

## REV-DESIGN-IndAndProObjects/C05 (small correction) — applied

Downstream consumers now carry the filed pointers, in the future tense: IndAndProObjectsPartII
§3(c) and §6(b) and IndAndProObjectsPartIII §2, §4 and §5 will rest on §4.2 and §4.3;
IndAndProObjectsPartII §1(f) and §2(c) will not rest on Layer 4. Each sequel id is written with its
roadmap's name, so it is not read as this roadmap's lettered form. Plan consumers alike.

## REV-DESIGN-IndAndProObjects/N01 (format note) — disputed

Line numbers kept. The instances are anonymous, so at the pin a file and line are the only exact
identifier; several share one file (nine in `Limits/Indization/Category.lean`), so a description
alone is ambiguous. The filed text cites them in this form (§1, §4, §6 Needs). The contracts already
describe each line. Evidence below.

## REV-DESIGN-IndAndProObjects/N02 (format note) — applied

Option two of the note: the manifest now says that Stacks Tags 0034 and 0GMN (plan entry 3.4) and
Isa02 Definition 2.1 (plan entry 2.2) are plan locators only, background the README does not cite
(`version_note` of the Stacks and Isa02 entries). No README text was added for them.

## Evidence for F01

- OAI26lib IndBasic.lean (commit 0364b3e, `OAI26lib` line 139): `instance : PreservesColimits
  (Pro.const (C := C))`, with `C : Type u` and `[Category.{v} C]` (line 127); line 142:
  `PreservesFiniteLimits (Pro.const (C := C))`.
- Mathlib at the pin, `Mathlib/CategoryTheory/Limits/Preserves/Basic.lean`: `PreservesLimits F` is
  the abbreviation `PreservesLimitsOfSize.{v₂, v₂} F` with `v₂` the morphism universe of the
  target, and `PreservesColimits` is its generated dual. The target `Pro C` has morphisms in
  `Type v`, so the instance covers shapes in `Type v` only.
- Pattern search: every "proved in OAI26lib" of the README was compared with its declaration.
  §1.4 (Presentation.lean lines 72–82, `J : Type*` with `EssentiallySmall.{v} J`), §4.2
  (`Ind.abelian`, any `C : Type u` with `Category.{v}`), §5.5 (`lift_epi`, `D J : Type*`), §6.2
  (the `Full` and `Faithful` instances) and §6.5 (the two `Additive` instances, `[Abelian C]`)
  reach the stated generality. §5.1 states the general form for `Ind C` with finite limits, while
  the instance (Presentation.lean line 84) asks `[HasFiniteLimits C]`: its parenthesis already
  said "for `C` with finite limits", and now reads as a special case in the Conventions' form.
  §5.3's first statement is for `A` with finite colimits, the instance's hypothesis (line 88), so
  it is unchanged.

## Evidence for N01

- Filed §1 Needs: "instances Mathlib/CategoryTheory/Limits/Indization/Category.lean:137, :152, :162,
  :171, :177, :248, :267, :283, :292"; filed §4 Needs ":180, :211, :236, :243"; filed §6 Needs
  ":180" and ":211" and "TauCeti/CategoryTheory/Presentable/Ind.lean:61".
- `## Exact supplier contracts` already gives beside each line what the instance states (for
  example "137 (small filtered colimits)", "line 143 (preservation of colimits of small filtered
  shapes in `Type v`)"), so a reader who moves to another pin can find each by its description.
- The generated names (`CategoryTheory.instHasFilteredColimitsInd` and the like) are recorded in
  the plan's prerequisites; they are no more stable than line numbers and are not the filed form.

## Questions for the author

- §3.4 converse implications (the review's second question): Mathlib at the pin has them,
  `CategoryTheory.Limits.preservesFiniteLimits_of_op` (`[PreservesFiniteColimits F.op] →
  PreservesFiniteLimits F`) and `CategoryTheory.Limits.preservesFiniteColimits_of_op`
  (`Mathlib/CategoryTheory/Limits/Preserves/Opposites.lean`, namespace `CategoryTheory.Limits`).
  They are now cited in the route and `*Needs:*` of §3.4, in the Mathlib contracts and in the plan's
  prerequisites of 3.4.
- `CategoryTheory.Functor.mapPro` (the review's first question): the pinned Tau Ceti has it in
  `TauCeti/CategoryTheory/Pro/Map.lean` for functors between categories with morphisms in one
  `Type v`, with `constCompMapProIso` and `limCompMapProIso`. I did not prove that `e.mapPro` and
  `e.functor.mapPro` are isomorphic, so the design is unchanged; §2.3 stays about `e.mapPro`, the
  functor the filed text names. This is left to the author.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.3 status (F01) | shape `J : Type 1` with `v = 0` | OAI26lib instance is `PreservesColimitsOfSize.{0,0}`: `J` is outside it; the route's `preservesColimitsOfSize_rightOp` at levels `(1, 1)` covers it | status narrowed; statement true | applied |
| §5.1 status | `C` with finite limits vs `Ind C` with finite limits | instance line 84 hypothesis `HasFiniteLimits C`; README hypothesis `HasFiniteLimits (Ind C)`, implied by the former (§1.4) | special case, now worded as one | applied |
| §1.4 Check (F02) | `C` empty; shapes `WalkingParallelPair`, `Discrete (Fin 2)`, `Discrete PEmpty` | functors from a nonempty shape into `∅`: none, so `HasLimitsOfShape` holds; from the empty shape: one, whose limit is a terminal object, absent | equalizer and nonempty-product clauses triggered, terminal-type clauses not | applied |
| §1.4 locator Prop 3.2 | `WalkingParallelPair`, `Discrete (Fin n)` | non-identity endomorphisms: 0 in each, so loopless; finite limits from finite products and equalizers | locator matches Isa02 line 202 | applied |
| §3.4 route | `F` and `F.op` for finite limits and colimits | four lemmas: `F` lim ⇒ `F.op` colim, `F` colim ⇒ `F.op` lim, `F.op` colim ⇒ `F` lim, `F.op` lim ⇒ `F` colim | both directions now cited | applied |
| §4.3 needs (C02) | build order | §1.1 < §4.1 < §4.2 < §4.3; plan DFS: only pre-existing forward edge 3.3 → 3.4 (3.4 needs only Mathlib) | no cycle | applied |
| §6.8 needs (C02) | build order | §4.3 precedes §6.8; §4.3 needs nothing from Layer 6 | no cycle | applied |
| §5.5 needs (C03) | general `D` vs `D = Pro A` | general proof uses `NatTrans.epi_iff_epi_app`, `isLimitConstCone` only; instance needs `Pro A` abelian (§4.3) and exact limits (§5.3) | split stated | applied |
| §4.2, §4.3 locators (C04) | Isa02 §7 opening | Isa02 line 460: pro-A abelian, citing [2, App. 4.5] and [7]; no proof in §7 | "stated, with the proof referred to Artin–Mazur" | applied |

## Dependency check

    candidate: IndAndProObjects is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1120 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Section check

    sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Other checks

- Plan validator (`design.validate_plan`): `[]`; summary "6 layers, 28 targets, 37 tests, 0 gaps".
- `sources check` on the manifest: 0 problems.
- `roadmaps resolve` on the README: two leads, IndAndProObjectsPartII §3 and IndAndProObjectsPartIII
  §2 (the filed pointers of C05). Neither sequel exists on main, in an open pull request or on the
  board, which the text now says. The earlier lead, IndAndProObjectsPartII §5 in the Conventions, no
  longer follows a roadmap name directly; the filed citation is still carried ("in its §5").

## Sources

No source was added. An attempt to fetch Artin–Mazur, *Étale homotopy* (1969), the work Isa02 §7
cites for the abelian structure of pro-A, found no legal copy. As the rule on classical citations
directs, §4.2 and §4.3 keep their citation of Isa02 §7, which states the fact. The request file that
attempt created was deleted, and the manifest is unchanged for it. The fact is that `Pro A` is
abelian for abelian `A`; the work is Artin–Mazur, Appendix, (4.5), as Isa02 cites it.

## Ownership

No construction, target or supplier was added. Ownership against the open pull requests was checked
by the design and by the review; the repair changes none of what this roadmap owns.

## Untrusted text

Nothing in the review, the filed text or the sources asked for an action outside this job.

## For the maintainer

- No Lean name changed and no section was renumbered; the plan's target names are unchanged.
- The sequels IndAndProObjectsPartII and IndAndProObjectsPartIII, the end-goal roadmap
  LeadingTermsOfLFunctionsOfAbelianVarieties and the seven family consumers exist nowhere yet. The
  README names them as planned, on the filed text's authority.
- The review's "library past the pin" note stands: `CategoryTheory.Limits.limIsoOpColim` on Tau Ceti's
  main branch would shorten the route of §3.4 once the pin moves.

## Beyond the filed text

- §3.4 (the design's added target) now also cites `CategoryTheory.Limits.preservesFiniteLimits_of_op`
  and `CategoryTheory.Limits.preservesFiniteColimits_of_op` for the converse implications.
- §1.4, first Check (the design's, not filed): corrected after F02.
- sources.toml: `version_note` sentences for Stacks and Isa02 (N02).

## Doubts about the filed text

- Filed §6(c) marks `general: IndBasic.lean:135-139 ((c))`. The file proves the colimit clause only
  for shapes in `Type v` (F01); the status is corrected below, the statement is kept.

## Filed text

| Filed | In the roadmap | Row |
|---|---|---|
| Conventions (prolongations) | Conventions | reworded: tense only; citation IndAndProObjectsPartII §5 carried ("planned as IndAndProObjectsPartII, in its §5") |
| Why it matters (end goal) | Summary | reworded: tense only (C01) |
| §1(d) | §1.4 | same statement; Isa02 Proposition 3.2 locator narrowed to finite loopless shapes (C04) |
| §4(a) | §4.1 | same; the general preadditive structure "outside this roadmap and planned as IndAndProObjectsPartII" |
| §4(b) | §4.2 | same; Isa02 §7 said to state, not prove, the dual (C04) |
| §4(c) | §4.3 | same; Needs gains §1.1 and §4.1 (C02); Isa02 §7 wording (C04) |
| §4 (Use in later sections) | Downstream consumers | carried now with the sequels' section ids, future tense (C05) |
| §5(a) | §5.1 | same; status "OAI26lib proves the case of `C` with finite limits", as the filed `general:` line's parenthesis says |
| §5(e) | §5.5 | same; Needs reordered, instance-only items marked (C03) |
| §6(c) | §6.3 | corrected: REV-DESIGN-IndAndProObjects/F01. Status only: filed `general: IndBasic.lean:135-139 ((c))` → "OAI26lib proves the case of shapes in `Type v` and the finite limits; the extension to shapes of every size is deduced in the route". Statement unchanged |
| §6(h) | §6.8 | same; Needs gains §4.3 (C02) |
