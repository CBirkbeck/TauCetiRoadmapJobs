# Repair report: FIX-DESIGN-ActivationOfProjectedProductsPartII~3

Files changed:
- `packages/ActivationOfProjectedProductsPartII/design/README.md`
- `packages/ActivationOfProjectedProductsPartII/design/plan.json`
- `packages/ActivationOfProjectedProductsPartII/sources.toml` (the `cited_for` of Zie95 no longer names an expected id)

The review (REV-DESIGN-ActivationOfProjectedProductsPartII~2) has one finding, F01 (P2), and three small corrections, C01–C03. It has no format note. Its body and adversarial table also call the finding "R01"; it is the same finding. I applied F01 and all three corrections, and dispute none.

## F01 (P2) — applied

**The finding is right.** ActivationOfProjectedProductsPartIII is an open roadmap pull request (#8480, head 872a870). Its section "2.18 Chunks, fleets, wet rates and payoffs" defines:
- chunks (l, m, n), with slots x_ij, y_ki and entries (k, j);
- Wet(R, q): 0 < q ≤ 1/100, R > 0, and for n ≥ 1 either the scalar case or the matrix case;
- payoff(R, q) = (1 − 20q)·Σ R(x_ij);
- fleets, with payoff Σ_k h_k·payoff_k.

Its *Needs* line is "nothing beyond the libraries". These are the objects and constants of the old 4.14(d) and of the filed §14(d). Part III is earlier than this design, so it cannot cite this design, and the citation has to run the other way.

**What changed:**
- **4.14(d).** Old: the full definitions of chunks, Wet, payoffs and fleets. New: "*Chunks* (l, m, n) with their slots and entries, *wet* rates Wet(R, q) with their scalar and matrix cases, *payoffs*, and *fleets* … are those of ActivationOfProjectedProductsPartIII §2.18."
- **Route, Needs and Dependencies.** The route now says "(d) cites them". The `*Needs:*` line of 4.14 and the Layer 4 Dependencies paragraph gain "ActivationOfProjectedProductsPartIII §2.18", and the by-clause sentence of that paragraph gains "4.14(d) uses …".
- **Scope and ownership.** "chunks, fleets" is dropped from the list of what this roadmap owns. A bullet under "It cites and does not restate" names Part III §2.18.
- **Supplier contracts.** A new `### From TauCetiRoadmap.ActivationOfProjectedProductsPartIII` lists §2.18 and what is assumed of it.
- **Downstream consumers.** The sentence "ActivationOfProjectedProductsPartIII is to use 4.14(d)" is removed.
- **Conventions.** "The family" now says that Part III is cited by its id 2.18.
- **Words with other meanings.** This line named "the planned ActivationOfProjectedProductsPartIII". It now reads "a pivot step of ActivationOfProjectedProductsPartIII (its 1.3)"; Part III's heading 1.3 is "Pivot steps over a nonarchimedean field".
- **Plan.** 4.14's statement now cites (d), and its prerequisites gain `roadmap:ActivationOfProjectedProductsPartIII §2.18`. Part III moves from `consumers` to `suppliers`.

**Kept:** the Check "A dry chunk", recomputed below, and the library locator AX/Shape.lean, which is where the cited objects live.

**Pattern sweep.** I searched for "chunk", "fleet", "wet" and "payoff" in the README and the plan. 4.14(d), its Check and the places above are the only occurrences, and none of the other sections of this roadmap uses chunks.

**Ownership.** `roadmaps grep` for wet rates, Wet(R, q) and chunks/fleets, over main and the open heads, finds only Part III.

## Small corrections

- **C01, applied.** At #8496 (head 2c424ca), ConvexAnalysisAndDuality adds "1.5 Alternatives for convex sets" at the end of its Layer 1. On main that layer ends at 1.4.
  - Every place that wrote the expected ids §1.5 or §1.6 now names the planned section by its layer and its subject: the routes of 3.10(a) and 3.11(a), the Layer 3 Dependencies, Scope and ownership, the Mathlib and Tau Ceti contracts, and the two planned entries.
  - The two entries now end "It takes the next free id at the end of that layer" and "… after the section on Fourier–Motzkin elimination".
  - The same change was made to the plan's two gap `detail` fields and to its ConvexAnalysisAndDuality supplier entry (`sections` is now `["Layer 1"]`), and to the `cited_for` of Zie95 in `sources.toml`.
  - The `*Needs:*` lines of 3.10 and 3.11 already cited by layer and description, and are unchanged.
- **C02, applied.**
  - "All are planned" now reads: "ActivationOfProjectedProductsPartV uses the sections named for it below; the other uses listed are planned."
  - Part V's list now matches what its head d6fc2f4 cites: 1.1(a), (c), 1.2(a), 1.18, 2.6(a), (b), 2.8, 2.9, 3.11(a), 3.12(b), (d), 3.13(a)–(c), 4.14(a)–(e), 4.15 and 4.16(a), (b), (c), (e).
  - Part V does not cite 1.3 or 2.6(c), which the old list had. It does cite 3.13(b), 4.14(b), (d), (e) and 4.16(a), (c), which the old list lacked.
  - Part V only compares itself with the cuts section (its 2.7, "The route above … does not need that section"), and the entry now says so.
  - "planned" is dropped before Part III in Words with other meanings (under F01). The plan's consumer entry for Part V follows the new list.
- **C03, applied.** In PressureLawsAndTaggedPacketsPartIV at #8422 (80c867c), §5.11(a) begins "Under WAPI, for every kit k of C with an estate", and (b) states (a) without WAPI.
  - 1.18 old: "(its clause (a)); … §5.11(a) is their case for the desk of such a kit".
  - 1.18 new: "(its clause (a) under the world rules, its clause (b) without them); … §5.11(b) is their case for the desk of such a kit".
  - The plan's 1.18 statement was corrected the same way. No other place named a clause letter of §5.11.

## Checks

Dependency check (after the edits). No UPWARD or CYCLE line; the note means that Part III enters the merge order before this roadmap.

    candidate: ActivationOfProjectedProductsPartII is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
    note: supplier ActivationOfProjectedProductsPartIII of ActivationOfProjectedProductsPartII is not in the merge order; it must be inserted before ActivationOfProjectedProductsPartII
    depcheck: 118 roadmaps, 534 edges, 0 problem(s)

Section check (after the edits):
- It now reads ActivationOfProjectedProductsPartIII at #8480 (872a870) and raises nothing against it.
- The 27 findings are the same 27 lines as before, all for ActivationOfProjectedProducts (Part I), which is a design on the board. That is round 1's F01, settled as not actionable in this package, and the round-2 review confirms it.
- No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

The lines, grouped by README line (each reads in full "…: no roadmap has that name"):

    UNRESOLVED: TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md:107: ActivationOfProjectedProducts §2.4
    UNRESOLVED: …:138: §1.2 · …:249: §1.1, §1.2, §2.4, §5.12 · …:274: §1.1, §1.2 · …:301: §1.1, §1.2
    UNRESOLVED: …:317: §1.2, §2.4, §2.5, §3.6, §3.8 · …:392: §1.1, §1.2 · …:428: §1.1 · …:462: §5.12
    UNRESOLVED: …:534: §3.7, §3.8, §4.11 · …:570: §1.1, §3.7, §3.8, §4.11, §5.12
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); ArithmeticTensorProductFormula (#7719 at f8019b2); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
    sections: 27 finding(s) against e5c2d0147fab (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- `validate_plan`: `[]`.
- `design_summary`: "4 layers, 18 targets, 32 tests, 3 gaps (3 for suppliers)", unchanged.
- `manifest_text_problems` on `sources.toml`: `[]`.
- `roadmaps resolve` now gives one lead, the settled ActivationOfProjectedProducts §1.1. The ConvexAnalysisAndDuality §1.6 lead is gone, since no expected id is written any more.
- A design has no `Suggested.lean`, so nothing was elaborated and no `#check` file applies.

## Adversarial pass

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.14(d), now a citation of Part III §2.18: dry chunk | (l, m, n) = (1, 1, 0), q = 1/100, R ≡ 1 | Part III §2.18, OAI26lib AX/Shape.lean (`service` clause vacuous for n = 0) and the old 4.14(d) all give wet and payoff (1 − 0.2)·0 = 0 | the Check "A dry chunk" holds | cited |
| scalar case | (1, 1, 2), R(x_00) = R(x_01) = 1, R(y_00) = 100, q = 1/100 | 2 ≤ 4·(1/100)·100 = 4, so wet; payoff 0.8·2 = 1.6 in all three texts | agree | none |
| matrix case | (10000, 20000, 1), α = β = 1, q = 1/100; then m = 19999 | n = 1 ≤ q²l = 1 and l(α + β) = 20000 ≤ mβ = 20000, so wet, with payoff 0.8·10000 = 8000; for m = 19999, 20000 > 19999 and l ≠ 1, so not wet | agree | none |
| q bound and positivity | q = 1/50; R(y_00) = 0 | q ≤ 1/100 fails, so not wet; positivity fails, so not wet (the old wording had it as a premise, Part III and the library inside Wet; the same predicate) | agree | none |
| fleet payoff | two chunks with payoffs 1.6 and 0, heights (2, 3) | 2·1.6 + 3·0 = 3.2 in Part III and in the library's `Fleet.payoff` | agree | none |
| 1.18 pointer (C03) | PressureLawsAndTaggedPacketsPartIV §5.11 at 80c867c; K = [−1, 1], two labels | (a) under WAPI and (b) without it, both for a kit with an estate; e = 0.707107·0.693147 = 0.490129 in 1.18 and in §5.11 Checks | the new pointer is exact | wording |
| Part V list (C02) | Part V head d6fc2f4, its "clauses it uses" lines and Needs lines | cites 1.1(a), (c), 1.2(a), 1.18, 2.6(a), (b), 2.8, 2.9, 3.11(a), 3.12(b), (d), 3.13(a)–(c), 4.14(a)–(e), 4.15(a)–(c), 4.16(a), (b), (c), (e); 1.3 and 2.6(c) not cited | old list was wrong in 6 clauses | list corrected |
| planned CAD sections (C01) | ConvexAnalysisAndDuality on main; at #8496 | main: Layer 1 ends at 1.4 (Examples follow); #8496: 1.5 "Alternatives for convex sets", stating neither planned section | the expected ids would collide; layer and description stay valid either way (next free ids 1.5/1.6, or 1.6/1.7) | ids removed |
| Words with other meanings | Part III heading 117 at 872a870 | "### 1.3 Pivot steps over a nonarchimedean field" | the new reference is exact | wording |
| Part III's own citation direction | Part III's Needs lines at 872a870 | no Needs line names ActivationOfProjectedProductsPartII; it is named in prose only (Conventions, 2.18, Words, Downstream, Scope) | no cycle | none |

## Ownership against open work

- **Chunks, fleets, wet rates and payoffs:** the owner is ActivationOfProjectedProductsPartIII §2.18, which is cited now. No other open head and nothing on main states them (`roadmaps grep`).
- **The two planned sections for ConvexAnalysisAndDuality:** the open revision #8496 states neither of them. Its §1.5 separates a convex set from the negative orthant.
- Nothing else was changed this round.

## For the maintainer

- **Merge order.** ActivationOfProjectedProductsPartIII is now a supplier (4.14(d)). The dependency check notes that it must enter the merge order before this roadmap.
- **Part V.** ActivationOfProjectedProductsPartV cites this roadmap's §4.14(d) for chunks and Wet (its 1.3 and 1.5, and the second Check of its 2.8). That citation still resolves: 4.14(d) now names them as Part III's §2.18. Part V may cite Part III §2.18 directly, but nothing here requires it.
- **Part III's wording.** Part III says its 2.18 "belong[s] to the subject of the planned ActivationOfProjectedProductsPartII". That remains a prose remark and creates no edge. That text, if revised, could say that this roadmap cites §2.18.
- **ConvexAnalysisAndDuality ids.** The package gives the two planned units the next free ids of ConvexAnalysisAndDuality Layer 1: 1.5 and 1.6 if #8496 has not merged, otherwise 1.6 and 1.7. Every citation here now names them by layer and subject, so nothing needs renumbering here.
- **Changed ids.** No section, clause or id of this roadmap changed, so no other roadmap's citation of it changes.
- **Suspicious text.** None was found in the review or the fetched texts.

## Beyond the filed text

- The supplier contract `### From TauCetiRoadmap.ActivationOfProjectedProductsPartIII` (§2.18).
- The Conventions sentence on citing Part III by 2.18.
- The Scope bullet citing Part III §2.18.
- The Part V clause list in Downstream consumers, read from Part V's head.

## Filed text

| filed section | in the roadmap | status |
| --- | --- | --- |
| §14(d) (chunks, wet rates, payoffs, fleets) | 4.14(d) | cited: ActivationOfProjectedProductsPartIII §2.18. The definition is the filed one: Wet includes 0 < q ≤ 1/100 and R > 0, with the scalar case Σ_j R(x(0, j)) ≤ 4q·R(y(0, 0)) and the matrix case with n ≤ q²l and l(α + β) ≤ mβ; payoff (1 − 20q)·Σ R(x_ij); fleet payoff Σ_k h_k·payoff_k. Part III adds only that a fleet's slots and entries are the disjoint unions of its chunks', and that the payoff is 0 when n = 0, which follows. |
| §6(c), first sentence (fresh sector station) | 1.18 | moved (as before). Only the pointer to the clauses of PressureLawsAndTaggedPacketsPartIV §5.11 is reworded (C03), in agreement with the filed route ("states them for the desk of a kit with an estate, under WAPI"). |
| §10, Needs (the two additions filed for ConvexAnalysisAndDuality) | the planned sections at the end of ConvexAnalysisAndDuality Layer 1 (Exact supplier contracts; 3.10, 3.11) | same statements. Only the expected ids are no longer written (C01). |
