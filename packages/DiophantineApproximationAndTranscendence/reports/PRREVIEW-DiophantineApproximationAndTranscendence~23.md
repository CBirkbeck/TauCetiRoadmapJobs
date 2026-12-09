# Review of DiophantineApproximationAndTranscendence (pull request #4811 at 8679e99)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `efa4dca`: §5.8 now gives the Bombieri–André theorem its primary locator (Dwork–Gerotto–Sullivan, Theorem VII.2.1, as CDT cites it), with a References entry, and puts some formulas of two paragraphs in code spans. The locators agree with CDT's text, no statement changed, the build and the dependency check are clean, and no finding remains: accepted, with three small corrections, all to the pull request's description, and one format note. Nothing is left for a human to decide.

## C01 — The description names suppliers of §5.8 that the head does not cite

The description says "DiophantineApproximationAndTranscendence §5.8 on PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3" and "PCurvature and ConformalMappingPartII already cite other sections of DiophantineApproximationAndTranscendence, so those pairs of roadmaps now cite each other". At this head the *Needs:* line of §5.8 (README line 3857) reads PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6, and the README does not contain the name ConformalMappingPartII at all. The sentence would read "DiophantineApproximationAndTranscendence §5.8 on PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6", with the ConformalMappingPartII pair dropped from the roadmaps said to cite each other.

## C02 — "The only other added lines" does not cover what this README gained

The description says "The only other added lines are reference-list entries for sources the new units cite and, in some suppliers, lines naming the roadmaps that consume the new units." In this README the change against `main` also extends the Layer 5 Dependencies paragraph, the ownership sentence of Scope and ownership, and two paragraphs of the supplier contracts (the Tau Ceti paragraph and "From other roadmaps"). Adding "and the Dependencies, Scope and supplier-contract sentences that name what the new units need" would make it true here.

## C03 — The description's note on sources does not list §5.8 among the units citing a work new to their README

The note says a new unit cites only sources that the consumer's or the supplier's README already gave, "with exceptions in eight units", and lists them; §5.8 is not among them. §5.8 cites DGS94 (Dwork, Gerotto and Sullivan, Theorem VII.2.1 and VII.2.(2.1), (2.3)), which neither this README nor ModularFormsPartII's has on `main`, and adds References entries for CDT, Katz 1970 and DGS94. Add §5.8 to the list with these three works, saying that DGS94 is cited at the locators CDT gives and has no open copy.

## N01 — The code spans of the two changed paragraphs of §5.8 stop halfway

In the Bombieri–André paragraph and the one after it (lines 3842, 3844) the first formulas are in code spans and the later ones are not, for instance `([K_v:ℚ_p]/[K:ℚ])·log(1/R_v)`, `|G_(pk)|_v=1` and `log p/(p−1)`. One style throughout would read better.

## Previous findings

The previous report (of `efa4dca`) had no finding; its four small corrections, at this head:

- C01 (primary locator for Bombieri–André) — repaired: "(the Bombieri–André theorem, DGS94, Theorem VII.2.1, with Galochkin's condition at VII.2.(2.3), p. 227, and Bombieri's at VII.2.(2.1), p. 226: the locators CDT gives …)", with a References entry.
- C02 (the other §5.8 of eight open pull requests) — repaired: the description now says "Whichever merges second renumbers its new Layer 5 units … if this pull request is second, its unit becomes §5.10".
- C03 (suppliers named in the description) — not repaired: the description still reads "§5.8 on PCurvature §§1.1, 1.5 and ConformalMappingPartII §0.3"; written again as C01.
- C04 (the description's account of the added lines) — partly repaired: consumer lines are now "in some suppliers"; the Dependencies, Scope and contract additions are still unstated; written again as C02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §5.8, Bombieri–André form with its new locator (Galochkin ⇒ finite Σ_v weight·log(1/R_v)) | T=2z, M=1 (condition holds); T=M=1 (condition fails) | P_m/T^m=binom(1/2,m)z^(−m): R_2=1/4, R_p=1 for odd p, sum log 4. P_m=1/m!: R_p=p^(−1/(p−1)), sum Σ log p/(p−1)=∞ | consistent with Checks 2 and 3; locator agrees with CDT |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `efa4dca`.

- Source locators checked against the text: 3 (DGS94 Theorem VII.2.1; VII.2.(2.3), p. 227; VII.2.(2.1), p. 226), each as CDT gives it in the proof of Theorem 7.3.3 (CDT lines 2553–2558: Galochkin, hence by Bombieri–André the Bombieri condition). No target of the seeded sample lies in or cites the changed passages.
- Library declarations opened at the pin: none new; the change names none.
- Cross-roadmap citations resolved: ModularFormsPartII at this head cites §5.8 in §7.9 (line 710), the Layer 7 Dependencies (777), Scope and ownership (988) and its contract (1088); each matches the section's statement. The citations inside §5.8 (PCurvature, ComplexComparisonPartII) are untouched.
- The record: against the merge base no layer or item is removed, retitled or renumbered; one heading (§5.8) added. Overlap facts: no cited id dropped by an open pull request, none defined only by an open revision, none dropped here; the conflict with #4172 and the seven built on it is stated in the description with an order rule.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. The 7 Lean names the citation resolver did not find are this roadmap's own declarations in untouched text, as in the previous review.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 46 `sorry` warnings and nothing else; the Lean file is unchanged.
- Changes outside the folder are all in roadmap folders the pull request owns.

Overlap check: read SubspaceTheorem, HeightsAndUnits and LinearFormsInLogarithms; nothing shared with §5.8. This roadmap is the single owner of the Bombieri–André and Katz statements (PCurvature disclaims them, ModularFormsPartII cites §5.8).

Source independence: changed passages only; 2 passages (the locator parenthesis of §5.8 and the DGS94 References entry) compared with 1 source (CDT, proof of Theorem 7.3.3), none shared beyond the theorem's name and numbering; largest share of the README's locators E19, 164 of about 440; contents not compared, since no layer is added, removed or reordered. DGS94 itself could not be read.

Research link: §5.8 is the step from Galochkin's condition to quasi-unipotent monodromy that Calegari, Dimitrov and Tang (2025) use for their Theorem 7.3.3, through Katz (1970); ModularFormsPartII §7.9 consumes it. The summary's headlines are Roth, Schmidt's Subspace theorem, Evertse–Schlickewei–Schmidt (2002), Baker and Siegel–Shidlovskii. Rests on the README and on CDT's proof.

## Not verifiable

- Dwork–Gerotto–Sullivan 1994, Theorem VII.2.1 and pp. 226–227: paywalled, recorded as uncertified; the numbering was checked only as CDT quotes it, which is what the README says.
- CDT's journal page 691: the copy read is the arXiv version (proof on its pp. 53–54); the journal pagination was not checked.

## Source issues

- none

## For the human reviewers

- none
