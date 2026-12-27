# Repair report: FIX-DESIGN-RestrictionToSynchronizedIntervalsPartII~2

One review: REV-DESIGN-RestrictionToSynchronizedIntervalsPartII (findings F01–F05 and one small correction, C01). In its body the review also refers to its findings as R01–R05; R0n is F0n. Files changed: `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md` and `packages/RestrictionToSynchronizedIntervalsPartII/design/plan.json`. `sources.toml` is unchanged: Serre1981 is still cited in 3.8, in the route of (c′)–(e′).

## F01 (P1) — applied

Part I's design is accepted on board main; its headings carry exactly 4.12, 5.15, 6.17 and 6.18 with the cited subjects (evidence below). Conventions: "is cited at the ids its family numbering gives" → "numbers its sections in the same way … is §4.12". The Part I contract now lists the clauses used. Citations signed (F04).

## F02 (P2) — applied

Conventions: "a type is testable iff its internal cardinality is ≼_H 1" → "an internally finite type is testable iff …; an internally infinite type (cardinality 0) is never testable". The same pattern is repaired in the routes of 1.3(b), 1.3(e) and 3.9(d). 1.1 gains a non-example Check (ℤ/0, ℕˢ against [0], [1], [H]). Filed convention: `corrected: F02`.

## F03 (P2) — applied

3.8(c)–(e) restored as filed: "Given PlaceAPI" (with Calibrates in (e)), status T1 given PlaceAPI. PlaceAPI is described at its locator. The two-field forms stay as additions (g)–(i); their routes give (c)–(e), and (c′)–(e′) discharge them. Status, ownership and Conventions paragraphs and plan records 3.8.c–i updated.

## F04 (P2) — applied

Conventions exception removed. Every citation of HyperfiniteLengthCategories (and Parts II, III, VI) and RestrictionToSynchronizedIntervals is signed: all 14 *Needs:* lines, the four Dependencies paragraphs, routes, the Part I contract, plan ids. Example: `HyperfiniteLengthCategories 2.4; … 3.7` → `HyperfiniteLengthCategories §§2.4, 2.5, 3.6 and 3.7`. Dependencies items now use semicolons.

## F05 (P2) — applied

Owned target 3.8(f) deleted; (R) is Serre's bound at the base ℚ, cited from ExplicitNumberFields §0.7, with the specialisation in the route of (c′)–(e′). Its Checks became Checks of (R), with Serre's sharper values. The Scope claim, Formal-statements entry, Summary sentence, LocalDifferentsThroughEmbeddings consumer and plan 3.8.f were removed or rewritten. Letter (f) unused.

## Small correction C01 — applied

The one-ray Check of 4.12 is replaced by the joint-rank Check the review proposes, computed in the vector-space model: two identity rays k → k give rank 1 against a sum of ranks of 2, and two coordinate projections k² → k give rank 2. A plan test is added to 4.12.a.

## Evidence for F01

- Part I's design was merged to board main at commit 1f60e06b9 (board pull request #47339). It was then accepted: board main commit ca05130bb, "REV-DESIGN-RestrictionToSynchronizedIntervals (accepted)". Board main's `merge-order/ORDER.txt` lists RestrictionToSynchronizedIntervals at line 636, ahead of InterpolationAtRetainedPlacesPartII at line 646. The dependency check places this roadmap right after line 646. This branch's ORDER.txt predates the insertion. That design was read at board main (`packages/RestrictionToSynchronizedIntervals/design/README.md`).
- Part I's Conventions table maps §§11–12 → 4.11–4.12, §§13–16 → 5.13–5.16 and §§17–18 → 6.17–6.18. Its Downstream consumers say that this roadmap uses 4.12, 5.15, 6.17 and 6.18. Its *Needs:* lines cite none of this roadmap's sections, so there is no cycle.
- Placement check against a scratch copy of board-main ORDER (Part I included): "checked as if placed after InterpolationAtRetainedPlacesPartII … depcheck: 169 roadmaps, 964 edges, 0 problem(s)". The unedited and the edited README give the same result, so Part I becomes an earlier supplier, with no UPWARD and no CYCLE line.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | RestrictionToSynchronizedIntervals §4.12 | yes, board main, heading "4.12 Pocket scales, solvent chassis, anchorages and stations" | yes | (a) pocket scale: 1 ≺_v(G) log H. (c) anchorage of a factory (RestrictionSpacesOfStationsPartII §3.16(a)) and station = factory + anchorage + grid action. The consequences listed in (c) are pocket G, full stock (compact), wealth and box stock of views at g < G. |
| 4.14 | RestrictionToSynchronizedIntervals §5.15 | yes, "5.15 Scopes, kit parts and renders" | yes | (a) scope: a scale L with h < L ≤ G, drop(L), kit parts on q, out(b). (c) render of plates that are not plain. The plates of trial(r, b) are not plain: RestrictionSpacesOfStationsPartIII §2.12(e) builds b.sheets "not plain". |
| 4.14 | RestrictionToSynchronizedIntervals §6.18 | yes, "6.18 Albums" | yes | An album of a station for a concert (ExtractionOfGaussianFlags §2.9(b)). |
| Relation item 6, Scope | RestrictionToSynchronizedIntervals §6.17 | yes, "6.17 The rendering contract" | yes | Named as a statement and a hypothesis of the family's arrangement theorem, proved outside that roadmap (luxury). It is used in prose only. |

## Evidence for F02

HyperfiniteLengthCategoriesPartII §1.2(e) (board design) reads, in its own words, "an internally finite type I is testable iff |I|ₕ ≼_H 1". HyperfiniteLengthCategories §3.8(b) defines testable as "internally finite and |A|ₕ ≤ H^n for some n ∈ ℕ". With |·|ₕ = 0 on internally infinite types (Conventions, junk values), the old sentence made ℕˢ and ℤ/0 testable (0 ≤ H⁰ = 1). The filed conventions carry the same sentence ("A type is testable iff its internal cardinality is ≼_H 1 (HLC-II §2(e))"), so the repair is a correction of the filed text.

## Evidence for F03

- Filed §8(c)–(e) read "Given PlaceAPI" ((e) with Calibrates as well), with the status "(c)–(e) T1 given PlaceAPI". The design had replaced the class by (I) alone, and by (I) and (R), which strengthens the filed statements.
- The class is OAI26lib RC/Place/API.lean, class PlaceAPI (OAI26lib cache file for Place/API.lean, lines 22–52). Its nine fields are approx, unram_iff, unram_norm, frobeniusAt_spec, eq_frobeniusAt, frobeniusAt_norm, diffLog_le, rdLog_le and exists_split. unram_iff is (I) and rdLog_le is (R) word for word, Unram K p being ¬ p ∣ discr K (Place/Frobenius.lean line 21). The README's description of the other seven was checked against these lines and against IsInertia, IsFrobenius, frobeniusAt (a Classical.epsilon choice) and diffLog (Place/Frobenius.lean lines 24–36).
- Ownership: the class is LocalDifferentsThroughEmbeddings' §8(b) (its filed text). That roadmap is a board target with no design, and it is in no merge order. Its filed *Needs:* cite this roadmap's §8, and its triage (C4) places it after this roadmap. RestrictionSpacesOfStationsPartIII (open PR #9112, Scope, "Not in this roadmap") excludes the class too.
- So the class cannot be cited on a *Needs:* line: that would be an upward edge to an unadmitted, later roadmap. It is not re-planned here either: its seven other statements rest on LocalDifferentsThroughEmbeddings' divisors and adelic cost. 3.8 therefore names the class by its locator and describes its statements. The restored clauses depend on it only through its fields (I) and (R), which 3.8 states in full, so their truth does not depend on the seven others. No *Needs:* edge is added.

## Evidence for F04

- The sign check (`depgraph.sign_problems` of the worker) gives [] on the changed lines and on the whole file. The plan validator `design.validate_plan` gives [] ("4 layers, 14 targets, 29 tests, 0 gaps"). A DFS over the plan's `target:` prerequisites finds no cycle and no missing id (52 targets).
- Every signed id exists as a heading in the board designs: HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8, 4.9 and 4.11; HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 4.12 and 5.14; HyperfiniteLengthCategoriesPartIII §§3.12 and 4.15; HyperfiniteLengthCategoriesPartVI §4.13; and Part I as in the table above.
- The accepted sibling RestrictionToSynchronizedIntervalsPartIII (board main) signs its HyperfiniteLengthCategories citations on its *Needs:* lines in the same way.
- The section check's new lines are all one structural kind, described under Checks below.

## Evidence for F05

ExplicitNumberFields §0.7 (main, README line 730 onward) states Serre's relative bound and its root-discriminant form log ρ_E ≤ log ρ_K + (1 − 1/[E:K])·Σ_(p∈P(E/K)) log p + log[E:K]. At K = ℚ, where ρ_ℚ = 1 and log ρ_E = R_E, this gives R_E ≤ (1 − 1/n)·Σ_(p ramified) log p + log n, which is at most the old (f) whenever s contains the ramified primes. For ℚ(i) the values are 1.040 against 1.386, and R = 0.693. The old (f) was a one-step weakening, not a new theorem.

## Checks

Dependency check (final README, this branch's ORDER.txt):

```text
candidate: RestrictionToSynchronizedIntervalsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartII (the intake inserts it when its design is accepted)
depcheck: 168 roadmaps, 959 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Against a scratch copy of board-main ORDER.txt (which lists Part I): "checked as if placed after InterpolationAtRetainedPlacesPartII … depcheck: 169 roadmaps, 964 edges, 0 problem(s)".

Section check (final README):

```text
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RestrictionToSynchronizedIntervalsPartII/README.md:70: HyperfiniteLengthCategories §3.6: no roadmap has that name
… (71 further UNRESOLVED lines of the same form, on the Needs lines 70, 101, 131, 161, 188, 260, 279, 325, 351, 375, 399, 434, 450 and 468)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 74 finding(s) against 0979e1b9df44 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every one of the 74 lines is an UNRESOLVED "no roadmap has that name". By roadmap: HyperfiniteLengthCategories 33, HyperfiniteLengthCategoriesPartII 35, HyperfiniteLengthCategoriesPartIII 2, HyperfiniteLengthCategoriesPartVI 1 and RestrictionToSynchronizedIntervals 3. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no UNRESOLVED of another kind (no missing section of a named roadmap).

These five suppliers are board designs with no content pull request. The content check resolves roadmap names only among main and the open roadmap pull requests. The suppliers are in the merge order: the HyperfiniteLengthCategories family at ORDER lines 527–533, and Part I at line 636 of board-main ORDER. Every cited id was checked by its heading (Evidence for F01 and F04).

Before the repair the check gave 0 findings, only because it skips a bare `Name 2.4` whose name it does not know. That is the hiding F04 objects to.

The accepted sibling RestrictionToSynchronizedIntervalsPartIII (board main), which signs its HyperfiniteLengthCategories citations on its *Needs:* lines the same way, gives 64 findings of this one kind when its design README is checked. The kinds are HyperfiniteLengthCategories 10, HyperfiniteLengthCategoriesPartII 19, HyperfiniteLengthCategoriesPartIII 32 and VerticalFluxReduction 3.

The brief counts an UNRESOLVED line as a defect of the README. These lines leave the output when the suppliers gain content pull requests. No edit of this package removes them except going back to the bare form, which F04 rightly refuses. `roadmaps resolve` reports the same suppliers as "found nowhere": the four Conventions line-32 leads the review set aside, plus RestrictionToSynchronizedIntervals §4.12 at line 389.

## Gate failures listed in the brief

None were listed.

## Adversarial pass (statements added or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: testability | ℕˢ; ℤ/0; [0], [1], [H] | ℕˢ and ℤ/0: \|·\|ₕ = 0 ≤ H⁰ = 1, internally finite = false, so not testable. [0]: 0 ≤ 1; [1]: 1 ≤ 1; [H]: H ≤ H¹, all internally finite, so testable | the corrected convention separates them; the old one admitted ℕˢ | F02 Check in 1.1 |
| 1.3(b), 1.3(e), 3.9(d) routes | each type: [n], ★Bool, products and sums, Arch(field E) | all internally finite; counts ≤ Q_501, ≤ Cloud_700000000 or ≤ Cloud_1 | testability now follows from the corrected convention | routes name internal finiteness |
| (I) | ℚ(i) at p = 2 and p = 5 | disc = −4. At p = 2, complex conjugation σ satisfies σx − x ∈ (1 + i) for every integral x, so σ is inertial and 2 \| disc. At p = 5 only the identity is inertial, and 5 ∤ 4 | both directions hold | none (statement unchanged) |
| (R) | ℚ(√−7) with s = ∅ and with s = {7}; ℚ(i), s = {2}; ℚ(ζ₈), s = {2} | 0.973 ≤ 0.693 is false (s = ∅ is excluded since 7 \| −7); 0.973 ≤ 2.639; 0.693 ≤ 1.040 (Serre) ≤ 1.386; 1.386 ≤ 1.906 (Serre) ≤ 2.079 | holds under its hypothesis; Serre's form is sharper | Checks reworded as Checks of (R) |
| (R) from ExplicitNumberFields §0.7 | K = ℚ (n = 1); ℚ(i) (n = 2) | n = 1: R = 0 ≤ 0 + 0; n = 2: (1 − 1/2)·log 2 + log 2 = 1.040 ≤ log 2 + log 2 = 1.386 | the specialisation is valid (1 − 1/n ≤ 1, log p > 0, ramified ⊆ s) | route of (c′)–(e′) |
| 3.8(c)–(e) under PlaceAPI | the class's fields | unram_iff = (I) and rdLog_le = (R), so (g) ⇒ (c), (h) ⇒ (d) and (i) ⇒ (e) | true; the library's own placeAPI makes the class hold, so the clauses are not vacuous | restored |
| 3.8(g)–(i) | as the design's (c)–(e) | unchanged routes; (h) at s = 𝔅 gives rd ≤ log dg + ★Σ_𝔅 log p ≼ Q_200^8 | true | relabelled |
| PlaceAPI description | the nine field types at the locator | approx: adelicCost = 100(1 + log n)² + rdLog; unram_norm needs Unram; frobeniusAt_spec holds at every v; eq_frobeniusAt needs Unram; exists_split for every K | the description matches each field's hypotheses | description written |
| C01 joint rank | rays id, id : k → k; projections π₁, π₂ : k² → k | rank of x ↦ (x, x) is 1 against a sum of 2; rank of id_(k²) is 2 against a sum of 2 | separates the joint rank from the sum of ranks | Check replaced |

## Beyond the filed text

Relative to the filed text, this repair adds:

- the labels 3.8(g)–(i), the design's two-field clauses kept beside the restored filed (c)–(e);
- the description of PlaceAPI's nine statements;
- the testability non-example Check in 1.1;
- the Serre values in the Checks of (R);
- the joint-rank Check in 4.12.

The design's 3.8(f) is gone, so it is no longer an addition.

## Doubts about the filed text

- The filed convention "a type is testable iff its internal cardinality is ≼_H 1" is false for internally infinite types; it is corrected (F02).
- Filed §8 cites the class PlaceAPI at "RSS-III Scope and §2". RestrictionSpacesOfStationsPartIII's README excludes the class, and the class belongs to LocalDifferentsThroughEmbeddings (§8(b) of its filed text). The README names the class by its locator in the collection's library.

## Notes for the maintainer

- LocalDifferentsThroughEmbeddings' triage (its target.md, items G1 and "8.") plans to cite "RestrictionToSynchronizedIntervalsPartII 3.8(f)" for the root-discriminant bound. That clause no longer exists. Its design should cite ExplicitNumberFields §0.7 at the base ℚ, which is the same statement in sharper form. The letter (f) of 3.8 is left unused here, so that an old citation does not resolve to another statement.
- The plan's consumers no longer list LocalDifferentsThroughEmbeddings. RestrictionToSynchronizedIntervalsPartVIII's uses of 3.8(a), 3.10, 3.11, 4.12(b) and 4.13 are unchanged.
- Part I's design is accepted on board main and listed in board-main ORDER at line 636. This branch's ORDER.txt predates that, so the placement check of this README was also run against board-main ORDER (above).
- Lean: a design has no `Suggested.lean`, so nothing was elaborated and no `#check` was run. The Formal-statements plan no longer lists 3.8(f).
- Ownership against open pull requests was checked for the two objects this repair touches. For PlaceAPI: LocalDifferentsThroughEmbeddings (board target), and RestrictionSpacesOfStationsPartIII (#9112), which excludes it. For the root-discriminant bound: ExplicitNumberFields §0.7 on main.
- Suspicious text: none found in the review or the files read.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Notation and conventions: "A type is testable iff its internal cardinality is ≼_H 1 (HLC-II §2(e))" | Conventions, "The universe" | corrected: F02. The filed wording covers every type; the new wording reads "an internally finite type is testable iff its internal cardinality is ≼_H 1; an internally infinite type is never testable" |
| Notation and conventions: the HyperfiniteLengthCategories citations; Objects of other entries: Part I §§12, 15, 18 | Conventions, "Citations of the family"; *Needs:* lines; contracts | reworded: carried at the ids the headings carry, now signed (Part I §12 = §4.12, §15 = §5.15, §17 = §6.17, §18 = §6.18, as Part I's accepted design numbers them) |
| Deep terms (PlaceAPI as the instance argument of §8(c)–(e)) | 3.8, the PlaceAPI paragraph; Scope and ownership | same: (c)–(e) carry the class as a hypothesis |
| §8 (c)–(e) and its status line | 3.8(c), (d), (e); status of 3.8 | same, restored as filed ("Given PlaceAPI", T1 given PlaceAPI); the two-field forms are additions (g)–(i) |
| §11, §14 (citations of Part I §§12, 15, 18) | 3.11, 4.14 | reworded: cited as RestrictionToSynchronizedIntervals §§4.12, 5.15 and 6.18 |
| §15, item 6 (Part I §17) | Relation to the manuscript, item 6 | reworded: RestrictionToSynchronizedIntervals §6.17 |
