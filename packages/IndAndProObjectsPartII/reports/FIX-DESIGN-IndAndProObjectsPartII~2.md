# FIX-DESIGN-IndAndProObjectsPartII~2

Repair of the design of IndAndProObjectsPartII after the review REV-DESIGN-IndAndProObjectsPartII
(one finding, three small corrections, one format note, three questions for the author). Files
changed: `packages/IndAndProObjectsPartII/design/README.md`,
`packages/IndAndProObjectsPartII/design/plan.json`, `packages/IndAndProObjectsPartII/sources.toml`.
The design has no `Suggested.lean`, so nothing was elaborated and no `#check` pass applies.

## REV-DESIGN-IndAndProObjectsPartII/F01 (P2) — applied

§4.4: "1–5 and the limit form of 6 are proved in OAI26lib, and 7 there too" → 1–5 proved; cases
of 6 (`I` cofiltered or empty, limits existing) and 7 (`Pro C` has limits of shape `I`). §6.2,
both sentences → cases where `D` has finite (co)limits. §6.4 → case where `C` has all
filtered colimits/cofiltered limits. Plan, manifest alike.

## REV-DESIGN-IndAndProObjectsPartII/C01 (small correction) — applied

§1.2, last sentence: "for limits of arbitrary diagrams in `Pro C`" → "for limits of essentially
small cofiltered diagrams of arbitrary pro-objects" (the pro stage lemmas assume
`[EssentiallySmall.{v} I] [IsCofiltered I]`). Plan locator of 1.2 alike. No other "arbitrary
diagrams" in the README.

## REV-DESIGN-IndAndProObjectsPartII/C02 (small correction) — applied

§2.4 Check: "whose transition maps are epimorphisms" (a property of `Y_k`) → "`I` and `K` each have
one object and only its identity … The hypotheses of the section hold, the only transition maps of
`X_i` and of `Q` being identities". Plan test `one_rep_not_enough` alike. Values recomputed below.

## REV-DESIGN-IndAndProObjectsPartII/C03 (small correction) — applied

`sources.toml`: OAI26lib `cited_for` drops 1.5 and 4.2, KS06 drops 6.3. OAI26lib `locator` drops
those sections and lists IndBasic.lean, IndExact.lean (6.2) and All.lean as special cases (F01).
Plan locators of 1.5, 4.2, 6.3 → `proved here` with their routes, as the README has them.

## REV-DESIGN-IndAndProObjectsPartII/N01 (format note) — disputed

Line numbers kept. The instances are anonymous, so at the pin a file and line are their only exact
identifier, and three share one file (`Limits/Indization/Category.lean`, lines 132, 236, 243). The
filed text cites them in this form (§1 and §6 Needs). Each place already says what the instance
gives. Evidence below.

## Evidence for F01

Lines of the worker's extraction of each OAI26lib file (the file's own line is four less):

- ProIso.lean line 124 `variable [IsCofilteredOrEmpty I]`, line 126 `variable [HasLimit X] [HasLimit Y]`,
  line 148 `isIso_lim … : IsIso (limMap f)`; lines 186–189 `isIso_pro` with
  `[IsCofilteredOrEmpty I] [HasLimitsOfShape I (Pro C)]`. Statements 1–5 (lines 46–122: `of_isIso`,
  `whiskerRight`, `of_whiskerRight` with `[F.Full] [F.Faithful]`, `comp`, `whiskerLeft` with the
  lifting hypothesis of statement 5, `of_left_right`, `left_of_comp`, `right_of_comp`) need nothing
  of `I` or `C`, as stated.
- IndExact.lean lines 186, 191, 313, 318: `[HasFiniteLimits C] [HasFiniteLimits D]`, respectively
  `[HasFiniteColimits C] [HasFiniteColimits D]`, for `Ind.map` and `Pro.map`.
- All.lean lines 104 and 110 (`[HasFiniteColimits D]`, `[HasFiniteLimits D]`), lines 120 and 124
  (the priority-50 `Type 0` instances, the same hypotheses on `D`, a point the review did not name
  and the repair includes), lines 82–85 and 90–93 (`[HasFilteredColimitsOfSize.{w, w} C]`,
  `[HasCofilteredLimitsOfSize.{w, w} C]`).

Pattern. Every other status sentence of the README was checked against the files and holds: §1.4
(Presentation.lean lines 118–122 and 162–173, essentially small filtered, respectively cofiltered,
as stated); §3.1 (IndExact.lean line 59, `hasPresentation_pair`, no hypothesis on `C`); the
sufficiency of §§4.1 and 5.5 (`isIso_pro`, whose `HasLimitsOfShape I (Pro C)` the instance of
Presentation.lean line 81 supplies for every essentially small cofiltered `I`); §§5.1–5.3 (Map.lean
lines 27–28, `C` and `D` with morphisms in `Type v`, nothing else; FullyFaithful.lean lines 96–100
and 144–148); §6.1 (Map.lean lines 37 and 153, Presentation.lean lines 102–108, nothing of `D`);
the "case" sentences of §§1.6, 2.4 and 5.4 name special cases already.

## Evidence for N01

- Filed §1 Needs (`packages/IndAndProObjectsPartII/filed.md`, the Needs line of §1): "Tau Ceti
  instance at TauCeti/CategoryTheory/Presentable/Ind.lean:61". Filed §6 Needs: "Mathlib instances
  CreatesColimitsOfShape J (Ind.inclusion C) (Mathlib/CategoryTheory/Limits/Indization/Category.lean:132),
  :236 and :243 of the same file, instance P.toCostructuredArrow.Final (…/IndObject.lean:115)".
- The review confirms every line at the pins, which the plan's `baseline` records.
- Each of the seven places says what the instance gives (for example "the colimit is computed in
  presheaves", "the formal colimit over a fixed index preserves the finite limits that `C` has"), so a
  reader at another pin can find it by that description. The same note was disputed for the base
  IndAndProObjects on the same grounds.

## Questions for the author

- A refereed statement of the regular criterion (§3.3): not settled here; no source was opened in
  this round, and the README cites Isa02 §5 only for comparison.
- The published numbering of Isa02: the README already cites the version read ("numbering as in the
  arXiv version"), and the manifest's `version_note` says the printed numbering was not checked. No
  change.
- BicategoriesOfRelations Layer 4: that roadmap is in an open roadmap pull request (its board folder
  holds only reports and `sources.toml`); at its head, Layer 4 is "relations in a regular category",
  over a regular category in Mathlib's sense. The Scope sentence placing §0.1 there is right, and
  since that roadmap is not on main, §0.1 stays stated here, as the rule for a supplier still in a
  pull request asks.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.4 status, statement 6 (F01) | `I` the cospan `1 → 0 ← 2`; `I` the discrete category on two objects `x, y`; `isIso_lim` | `isIso_lim` needs `IsCofilteredOrEmpty I` and `HasLimit` of both; statement 6 needs only the square condition and gives a cone bijection at each vertex. The discrete `I` has pullbacks (every cospan is `id, id`) and so the square condition, but is neither cofiltered (`x`, `y` have no common cone) nor empty: there witnesses force `a = id`, `r = α_x⁻¹`, and cones over `F` and `G` with vertex `T` are pairs of maps, in bijection through `α` | OAI26lib covers a case | applied |
| §4.4 status, statement 7 | `I` small cofiltered; `I` with pullbacks, only `c ∘ F` known to have a limit | `isIso_pro` needs all limits of shape `I` in `Pro C`; for small cofiltered `I` Presentation.lean line 81 gives them, so §4.1's sufficiency stays "proved" | case for 7, unchanged for §4.1 | applied |
| §6.2 status | `D` without finite limits (the README's own clause); `Type 0` instances | IndExact lines 186, 313 need `HasFiniteLimits D`; All lines 104, 110, 120, 124 need finite (co)limits in `D` | cases | applied |
| §6.4 status | `C` the finite sets, `F` the inclusion (the section's Check) | `preservesColimits_of_finite_and_filtered` needs `HasFilteredColimitsOfSize.{w, w} C`: the chain `{0} ⊂ {0, 1} ⊂ ⋯` has no colimit in `C`, so the lemma does not apply, while the statement does | case | applied |
| §1.2 status (C01) | `WalkingParallelPair` shape in `Pro C` | not cofiltered (the two arrows `0 ⇉ 1` are equalized by no map into `0` but the identity); the stage lemmas need `IsCofiltered I` | narrowed wording | applied |
| §2.4 Check (C02) | `I = K` one object; `J_i` one object; `B_k = {b₁ → b₀}` | transition maps of `X_i` and `Q`: identities, epi and mono; `“lim” Y_k = Y_k(b₁) = ℤ` (`b₁` initial); coordinate at `b₀`: `Hom(ℤ, 0) = {0}` for both `0` and `id`; at `b₁`: `0 ≠ id`; no morphism `b₀ → b₁`, so the coordinate at `b₀` fixes only itself | inside the hypotheses; the clause "in general not `φ`" confirmed | applied |
| plan locators 1.5, 4.2, 6.3 (C03) | README text of §§1.5, 4.2, 6.3 | no OAI26lib name in §§1.5, 4.2; no KS06 in §6.3; §1.6 names FiniteObs.ext only to say it is not §1.5's criterion | `proved here` | applied |

## Dependency check

    candidate: IndAndProObjectsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 160 roadmaps, 1120 edges, 0 problem(s)

No UPWARD or CYCLE line.

## Section check

    UNRESOLVED: TauCetiRoadmap/IndAndProObjectsPartII/README.md:249: IndAndProObjects §1.2: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/IndAndProObjectsPartII/README.md:249: IndAndProObjects §3.2: no roadmap has that name
    UNRESOLVED: TauCetiRoadmap/IndAndProObjectsPartII/README.md:249: IndAndProObjects §3.3: no roadmap has that name
    … (48 lines in all, every one of this form)
    sections: 48 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Every line cites the base IndAndProObjects, whose design is still a board pull request, not on main
and not in a roadmap pull request; no edit of this package can resolve them. I compared every cited
id with the base design at its head: §§1.2–1.4, 2.3, 3.1–3.3, 4.1–4.3, 6.1, 6.3, 6.4 and 6.7 all exist
there, under the subjects used. The repair changed no citation of the base. No CYCLE, HELD, NO-NEEDS
or UNSECTIONED line.

## Other checks

- Plan validator (`design.validate_plan`): `[]`; summary "7 layers, 29 targets, 40 tests, 0 gaps".
- `sources check` on the manifest: 0 problems.
- `roadmaps resolve` on the README: one lead, IndAndProObjects §6.7 (line 81), for the same reason as
  the section check.
- `plan.json` round-trips as `json.dumps(indent=1, ensure_ascii=False)`.

## Sources

No source was fetched or added. The manifest changes are C03's and F01's: `cited_for` pruned, and
the OAI26lib `locator` now lists the files that prove only special cases as such.

## Ownership

No construction, target or supplier was added; what this roadmap owns is unchanged.

## Untrusted text

Nothing in the review, the filed text or the sources asked for an action outside this job.

## For the maintainer

- No Lean name, section id, target or statement changed; only the status sentences of §§1.2, 4.4,
  6.2 and 6.4, one Check of §2.4, seven plan locators, one plan test and the manifest.
- The consumers that cite §4 (ArithmeticSectionsAndRefinableOperators) and §6
  (LocalComparisonAndStableLengthsPartIII) should not expect the formal development to cover
  statement 6 of §4.4 beyond cofiltered or empty index categories, or §§6.2 and 6.4 without the
  extra hypotheses on `D` and `C`.

## Beyond the filed text

Nothing added in this round.

## Doubts about the filed text

- Filed §4 Source lines "general: ProIso.lean:32-166 ((d)(1)-(6), the limit form of (6))" and
  "general: ProIso.lean:182-186 ((d)(7), …)", and filed §6 Source lines "general:
  IndExact.lean:182-190, 309-317 ((b), finite limits and finite colimits)", "general:
  All.lean:100-108 ((b), all small colimits and limits)" and "general: All.lean:78-93 ((d), the
  global statements)": the named development proves these only under extra hypotheses (F01). The
  statuses are corrected below; the statements are kept as filed.

## Filed text

| Filed | In the roadmap | Row |
|---|---|---|
| §1(b) (status "the first two sentences of (b) for limits of diagrams in Pro C") | §1.2 | reworded (C01): the index of those limits named, essentially small cofiltered; statement same |
| §2(d) | §2.4 | same statement; the design's Check reworded (C02) |
| §4(d)(6), (d)(7) (status) | §4.4 | corrected: REV-DESIGN-IndAndProObjectsPartII/F01. Filed `general: ProIso.lean:32-166 ((d)(1)-(6), the limit form of (6))` and `general: ProIso.lean:182-186 ((d)(7) …)` → statements 1–5 proved in OAI26lib; 6 and 7 special cases (`I` cofiltered or empty; both limits exist, respectively all limits of shape `I` in `Pro C`). Statements unchanged |
| §6(b) (status) | §6.2 | corrected: REV-DESIGN-IndAndProObjectsPartII/F01. Filed `general: IndExact.lean:182-190, 309-317` and `general: All.lean:100-108` → cases in which `D` also has finite limits, respectively finite colimits; `special case: All.lean:116-122` carried with the same hypothesis. Statement unchanged |
| §6(d) (status) | §6.4 | corrected: REV-DESIGN-IndAndProObjectsPartII/F01. Filed `general: All.lean:78-93 ((d), the global statements)` → the case in which `C` has all colimits of filtered shapes, respectively limits of cofiltered shapes, in `Type w`. Statement unchanged |
