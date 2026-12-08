# Review of AlgebraicFoliations (pull request #4690 at a37228b)
**Verdict:** accepted

**Summary.** The roadmap folder is ready for a human's final approval: it has not changed since the review of `a37228b`, which accepted it, and this round read the pull request's title and description against the head and against main and found no finding. There is one small correction (the description still calls JetSchemesAndArcSpaces a roadmap that is not on main, and it is on main now) and one format note carried from the previous review (two reference entries); neither blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says three suppliers are not on main; JetSchemesAndArcSpaces is on main now, so two remain

A reader of the description waits for a pull request that has already merged. The Dependencies paragraph says "three roadmaps that are not on main; each is added by another author's open pull request, and all three must merge before this one: JetSchemesAndArcSpaces (#3792), §0.2, …". The folder `TauCetiRoadmap/JetSchemesAndArcSpaces` is on main (added by the commit "feat: add the JetSchemesAndArcSpaces roadmap (#3792)"), and its README has "0.2 Hasse–Schmidt derivations" under that id, so the citations in the Conventions and in 1.1, 1.4, 2.3 and 3.1 resolve on main. FormalLagrangeInversion (#4333) and LogCalabiYauPairs (#4246) are still open and not on main. The generated `depends-on` block also still lists #3792 unticked, while the generated `merge-order` block names only #4246 and #4333, which is what main now shows.

The text that would be right: "two roadmaps that are not on main … both must merge before this one: FormalLagrangeInversion (#4333), §§3.1–3.2, …; and LogCalabiYauPairs (#4246), §1.2, …", with JetSchemesAndArcSpaces moved into the list "Its other suppliers are on main", and the `depends-on` block regenerated. The rest of the description agrees with the head: the title, the summary block, the list of headline theorems (each is a declaration of `Suggested.lean` or a headline its module docstring names as not statable), the suppliers on main (they are the eleven remaining "From TauCetiRoadmap.…" subsections of the supplier contracts), the single Tau Ceti import, and the validation line.

## N01 — Two reference entries are incomplete

[cascSpicer2025] gives both Forum Math. Pi and arXiv:2012.11433 without saying which numbering the locators follow (the three other entries read from arXiv carry "(numbering of the arXiv version)"); [rebeloReis] has no year.

## Previous findings

The previous report had no finding (no R-numbered remark). Its two other remarks:

- C01 — repaired, then overtaken: the description now lists all three suppliers by name, section and pull request ("JetSchemesAndArcSpaces (#3792), §0.2 …; FormalLagrangeInversion (#4333) …; LogCalabiYauPairs (#4246)"); JetSchemesAndArcSpaces has since reached main, which is C01 above.
- N01 — not repaired: "[cascSpicer2025] … Forum Math. Pi 13 (2025), e20; arXiv:2012.11433." and "[rebeloReis] … arXiv:1712.10286." are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| H: `free_logDerivations_iff` (10.2), cited by the description as Saito's criterion | `k[x,y]_{(x,y)}`, `h = xy`; `h` a unit; `n = 0` | `a∂_x+b∂_y` logarithmic iff `x∣a`, `y∣b`; `x∂_x, y∂_y` has det `xy = h` and spans; unit: all derivations, det `1 ∼ h`; empty det `1 ∼ h` | holds | none |
| Description, Dependencies paragraph | main; open pull requests; README supplier contracts | JetSchemesAndArcSpaces on main with §0.2; FormalLagrangeInversion, LogCalabiYauPairs open only; 14 "From TauCetiRoadmap" subsections = 3 named + 11 listed | one sentence out of date | C01 |
| Description, headline list | `Suggested.lean` at the head | 9 theorems, 3 definitions; 1.4, 2.1, 2.3, 3.1, 3.2, 4.4, 5.2, 9.3, 10.2 stated; 7.3 and 8.1 named as not statable | agrees | none |

The rows for the untouched statements stand as in the previous review, of `a37228b`.

- Incremental re-review of 0 changed lines since `a37228b`; no file changed outside the folder (the diff against main outside the folder is empty).
- Automatic checks, run again on this head: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else; one `import Mathlib`, one `TauCeti.*` import, no `set_option`, no sorry'd data.
- Dependency check: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No declared gaps.
- Cross-roadmap citations resolved again this round: 3 (JetSchemesAndArcSpaces §0.2 on main; MultiplierIdealsOfPairsAndPointSeparation §9.10a on main; FormalLagrangeInversion and LogCalabiYauPairs as open new roadmaps). The tools' citation and overlap reports list nothing unresolved, no other open pull request changing this roadmap and no dropped id.
- Source locators: none checked this round (no passage changed; the seeded sample falls in untouched text, checked in the previous review, of the same head). The three source issues of the previous report stand as recorded there.

Overlap check: read LogCalabiYauPairs, NashBlowups, JetSchemesAndArcSpaces; logarithmic forms along a normal crossing divisor → LogCalabiYauPairs §1.2 (cited); Hasse–Schmidt derivations and the exponential → JetSchemesAndArcSpaces §0.2 (cited, now on main); Lie derivative and minimal primes for one derivation → NashBlowups §§4.2–4.3 (cited); nothing else shared.

Source independence: changed passages only: 0 passages compared (the folder did not change); the previous review's comparison, 16 passages with 10 sources, none shared, largest share druel2021 and cascSpicer2025 with 14 each of 125 locators, contents independent, stands for the same head.

Research link: Layers 7–11 state the foliation, canonical class, invariance and discrepancy language of the foliated minimal model programme of McQuillan 2008, Cascini–Spicer 2021, 2025 and Druel 2021; Layers 1–5 state Brown–Kuan 1972, Seidenberg 1966 and the formal normal forms of Martinet 1981, inputs to Seidenberg's 1968 reduction theorem. Rests on the README and those sources.

## Not verifiable

- zariski1965, seidenberg1967, seidenberg1968, matsumura1986, bogomolovMcQuillan2016, mcquillanPanazzolo2013: uncertified or waived, no text; as in the previous review.
- The description's account of earlier review rounds ("1 independent review round and 2 red-team rounds"): not something the head or main shows.

## Source issues

- none

## For the human reviewers

- none
