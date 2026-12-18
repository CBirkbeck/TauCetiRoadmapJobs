# Review of BasedRingsAndFusionGradings (pull request #6418 at 8f5d515)

**Verdict:** accepted

**Summary.** Accepted: the one changed line completes the section list of the EGNO reference entry, which now covers every EGNO locator the sections use, so the format note of the previous review is repaired. No statement changed and `Suggested.lean` elaborates. There is no finding, no small correction and no format note; the previous question for the author is settled by the change to FusionArithmeticAndLifting §§2.2 and 2.5. Three points are left for the human reviewers.

## Previous findings

The previous review (of `c55460b`) had no finding; its format note and its question are accounted for here.

- N01 — repaired: "Tensor Categories, AMS, 2015, §§3.1–3.8, 4.5, 4.9–4.10, 4.14, 7.1 and 7.7." Every EGNO locator of the sections (§§3.1–3.8, Proposition 4.5.4, Remark 4.9.2, §4.14, (7.5) of §7.1, Proposition 7.7.2) falls in the list.
- Question on FusionArithmeticAndLifting §§2.2 and 2.5 — settled: their *Needs:* lines no longer cite §4.2 of this roadmap, and each section now says that no formal-codegree argument is used.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| References: the EGNO entry covers the EGNO locators of the sections | all 16 lines of the README that cite EGNO | sections cited: 3.1, 3.2–3.3, 3.4, 3.5, 3.6, 3.7, 3.8, 4.5 (Prop. 4.5.4), 4.9 (Rem. 4.9.2), 4.14, 7.1 (eq. 7.5), 7.7 (Prop. 7.7.2); all in the entry; none outside it | true | none |
| 0.3: `ℤ[x]/(x²−2)` is a weak based ring in the sense of EGNO §3.8 with `d_x = 2` (cited by the newly listed §3.8) | basis `1, x`, involution trivial | `x·x = 2·1`, so `τ(x x) = 2 = d_x`; `τ(1·x) = 0`; `τ(1·1) = 1`; unit coefficient of `x·x` is 2 > 0 but ≠ 1, so not a based ring; character `x ↦ √2` | true | none |
| 0.2: source line "Proposition 4.5.4, Remark 4.9.2, adjunction (7.5) of §7.1 and Proposition 7.7.2" (cited by the newly listed §§4.5, 7.1) | section numbers against the entry | 4.5.4 ∈ §4.5; 4.9.2 ∈ §§4.9–4.10; (7.5) ∈ §7.1; 7.7.2 ∈ §7.7 | consistent | none |

The rows for untouched statements stand as in the previous review, of `c55460b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| References (the changed passage) | no other roadmap | n/a | n/a | the changed line cites a book only; no changed section cites another roadmap |

- Source locators checked against the text: none new; the changed line adds section numbers that the sections already cite, and those locators were read in the earlier reviews.
- Cross-roadmap citations resolved: inward citations of this roadmap at this head (FusionArithmeticAndLifting §§0.1–0.4, 2.1; BraidedFusionAndModularData §§4.4–4.7; BraidedFusionWittAndCores §4.3; ModularDataClassificationCertificates §3.3.5) all name sections that exist here (0.2, 1.2, 2.1, 3.1–3.6, 4.1–4.2).
- Elaboration: `Suggested.lean` is unchanged since `c55460b` and elaborates with `sorry` the only warning; no sorry'd data, no `set_option`.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders; the other file changed since `c55460b` is `TauCetiRoadmap/FusionArithmeticAndLifting/README.md`, one of the pull request's own folders with a review of its own.
- Pull request text: no sentence about this folder is contradicted by the head (§4.2 supplied to ModularDataClassificationCertificates §3.3.5; §§3.5–3.6 consumed by FusionArithmeticAndLifting §0.4; §3.3 consumed by BraidedFusionWittAndCores §4.3); the roadmap is new, so nothing is removed against the base.
- Overlap check: read PivotalSpherical, FiniteTensorAndExactModuleCategories, BraidedFusionAndModularData, FusionArithmeticAndLifting, FusionCategoriesOverArbitraryFields; categorical cyclotomic characters → BraidedFusionAndModularData §4.7; based-ring formal codegrees → this roadmap §4.2; nothing owned twice.

Source independence: changed passages only; 1 passage compared (the EGNO reference entry) with 1 source, nothing shared beyond the title and bibliographic data; largest share EGNO, 10 of 16 section source lines; no layer added, removed or reordered, so the arrangement stands as in the previous review: independent.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The journal version of Gelaki–Nikshych was not read; the numbering checked is that of arXiv v2, which the README says it follows.
- The venue of Ostrik's paper was not confirmed from the publisher (the arXiv record carries no journal reference).

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.
