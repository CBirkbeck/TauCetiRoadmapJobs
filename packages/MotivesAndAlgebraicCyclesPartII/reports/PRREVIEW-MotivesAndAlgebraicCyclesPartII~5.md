# Review of MotivesAndAlgebraicCyclesPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `88b1f7a`. The change replaces the declared replete-Postnikov gap of §0.7, of the Layer 0 Dependencies and of the supplier contracts with citations of EnhancedDerivedSheaves §E2.9, which this pull request adds; that section stands at the end of Layer E2, states what §0.7 uses with hypotheses that cover the arc-topos, and its source (Mondal–Reinecke, Theorem A with Definition 3.5) says what it is cited for. The previous review raised no finding, so there was nothing to repair. Accepted with no findings and one small correction on untouched text, which does not block; nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier gaps that the README already had on `main` are still declared

These are in the README, in the "What … must provide" paragraphs under Exact supplier contracts (lines 1490–1522) and in the Needs lines of §§1.5, 2.1, 3.3, 4.1, 4.7, 5.4, 6.1, 6.3 and 7.1–7.7 that use them. The eleven tokens are:

- compact-hausdorff-dimension, animated-group-completion, breen-deligne-resolution, augmentation-ideal-filtration and einfty-fracture-square, on EnhancedDerivedSheaves;
- kh-simplicial-model, kh-excision, kh-cdh-descent and valuation-ring-k-regularity, on SchemeKTheoryOperations;
- suslin-rigidity and padic-k-integers-oc, on KTheoryFiniteLocalFields.

All three suppliers are on `main`. Until these are stated, the inputs of §§7.1–7.7, among others, have no owner. The repair belongs in a separate pull request. For each token, either state it in its supplier as a new section at the end of the layer the contract names and cite that section, or state it in this roadmap where it is special to it.

For animated-group-completion, the description of this pull request says the contract does not say which notion it means: the group completion of the strict monoid `ℕ[U]` used in §4.1, or the E∞ group completion of `⨿_n ∗/GL_n` used in §§6.1–6.2. A repair would settle that first.

## Verified sound

Adversarial pass. The diff changes no statement; these rows cover the statement the changed lines cite (EnhancedDerivedSheaves §E2.9) and the §0.7 clause that rests on it.

| Statement | Instances tried | README / supplier side | Computed / source side | Result |
|---|---|---|---|---|
| §0.7 via §E2.9, trivial topos | `Set` (one-point site); `Y = ∏_{i≥1} K(ℤ/2, i)` | replete ⇒ hypercomplete sheaves of spaces Postnikov complete | `TauCeti.isReplete_type` holds; `τ≤n Y = ∏_{i≤n} K(ℤ/2, i)`, limit `Y`; that tower is effective with limit `Y` | holds |
| Repleteness cannot be dropped | continuous `G`-sets, `G = ∏_{i≥1} ℤ/2` (MR Example 3.17) | §E2.9 assumes `TauCeti.IsReplete` | tower `G/U_n`, `U_n = ∏_{i>n} ℤ/2`: no point of the limit has open stabiliser, so limit `∅ → ∗` is not epi; convergence fails there | consistent: not replete, conclusion false |
| Hypercompletion is needed | `∞`-connective `f : X → Y` | made for *hypercompleteSpaceSheaves*; line 1488 says "hypercomplete" | all `τ≤n f` equivalences; in a Postnikov complete topos `f ≃ lim τ≤n f` is an equivalence (MR Remark 3.16) | holds |
| `TauCeti.IsReplete` vs MR Definition 1.1 | tower `F` of epimorphisms | Tau Ceti: `lim F → F 0` epi | MR/BS: `lim F → F_n` epi for all `n`; equivalent by `TauCeti.IsReplete.epi_π_app` | same notion |
| Small site of §E2.9 vs the arc-site | arc-site with cutoff κ (§0.2) | §E2.9: replete topos presented by a small site | §0.2 uses the κ-cutoff site; Scholze, proof of Theorem 4.20, p. 24, applies MR to the arc-topos | hypotheses covered |
| Convergence used downstream | §1.7 route: unbounded objects via repleteness (§0.7) | needs `F ≃ lim τ≤n F` | §E2.9 gives convergence and effectivity; MR Remark 1.3: Definition 3.5 is stronger than convergence | covered |
| Layer 0 Dependencies vs Layer 0 Needs | EnhancedDerivedSheaves sections | §§E2.1–E2.7, E2.9, E3.4, E5:presentability.4 | Needs of Layer 0 cite E2.1, E2.3, E2.7, E2.9, E3.4, E5:presentability.4; none cites E2.8 | agree |
| Locators of §0.7, §E2.9, [MR] | MR arXiv v2 | Theorem A p. 1; Definition 3.5 p. 8; proof p. 11 | MR line 38 (printed 1, line 44); line 429 (printed 8, line 424); line 624 (printed 11, line 575) | correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.7 | EnhancedDerivedSheaves §E2.1 | on main | yes: replete topoi, covers, countable products | unchanged item of the changed line |
| §0.7 | EnhancedDerivedSheaves §E2.3 | on main | yes, as contrast: left completeness of `D(X)` | route says it does not give the space-valued statement |
| §0.7 | EnhancedDerivedSheaves §E2.7 | on main | yes: *spaceSheaves*, *hypercompleteSpaceSheaves*, Postnikov tower | |
| §0.7 | EnhancedDerivedSheaves §E2.9 | added by this pull request, last unit of Layer E2 | yes: replete topos on a small site ⇒ hypercomplete sheaves of spaces Postnikov complete (convergence, effectivity) | sourced to MR Theorem A, Definition 3.5 |
| Layer 0 Dependencies | EnhancedDerivedSheaves §E2.9 | as above | yes | |
| Exact supplier contracts, line 1488 | EnhancedDerivedSheaves §E2.9 (`IsReplete.spacePostnikovComplete`) | proposed declaration of §E2.9 | yes; the small-site clause is Layer E2's standing convention | |

- Source locators checked: MR Theorem A (line 38, printed p. 1), Definitions 3.4–3.5 (lines 421–430, printed p. 8), Remarks 1.3 and 3.16, Example 3.17, proof of Theorem A (line 624, printed p. 11); Scholze, proof of Theorem 4.20 (lines 1023–1031, printed p. 24, line 1003). The seeded sample (§§1.3, 3.1, 4.1, 4.4, 4.7, 4.10, 5.2, 7.3, 8.2, 8.4, 8.5, 9.2, 9.4, 10.1, 12.3) falls outside the changed and affected passages.
- Library declarations opened at the pin: TauCeti/CategoryTheory/Limits/Replete.lean, `TauCeti.IsReplete` (line 100), `TauCeti.isReplete_type` (line 106), `TauCeti.IsReplete.epi_π_app` (docstring, line 99).
- Cross-roadmap citations resolved: EnhancedDerivedSheaves §§E2.1–E2.9, E3.4, E5:presentability.4 at this head; PerfectoidSpaces §P2.13, DiamondsAndVStacks §§D0.23, D2.7 and SchemeAndStackFoundations §2.17 (*isReplete_of_locallyWeaklyContractible*, used by a Check of §E2.9) on main. The one name the citation lookup flagged, `IsReplete.spacePostnikovComplete`, is §E2.9's proposed declaration, written in italics there and backticked here like the other supplier names of line 1486.
- Automatic checks: the worker's run passes every check. Rerun of the dependency check gives `depcheck: 30 roadmaps, 159 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Running `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing: every headline is named in its docstring as not statable, so there is nothing to probe for padding.
- Changes outside the folder: nothing outside `TauCetiRoadmap/`. The supplier addition this roadmap uses, EnhancedDerivedSheaves §E2.9, stands after §E2.8 at the end of Layer E2, and its consumer entry names §0.7. The only other open pull request changing this folder edits lines 968 and 1534, away from the changed lines, and the description fixes the order (this pull request first).
- Pull-request text: the row "EnhancedDerivedSheaves §E2.9 → MotivesAndAlgebraicCyclesPartII (§E2.9)" and "Every cited roadmap is on main" hold for this folder. The five declarations of this roadmap listed as not closed are still declared. The change removes no heading, layer, item or declaration, and adds or drops no supplier roadmap.
- Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology. Nothing is shared. Postnikov completeness for replete topoi is stated only by EnhancedDerivedSheaves §E2.9 (owner) and cited only by this roadmap, among the roadmaps on main and at the open heads.

Source independence: changed passages only; 3 passages compared with 1 source (MR Theorem A, Definitions 3.4–3.5), none shared beyond the dozen-word statement of Theorem A, which the mathematics forces; largest share Scholze, about 108 of 135 source mentions; the change adds, removes and reorders no layer, so the contents comparison stands.

Research link: §0.7 rests on Mondal–Reinecke (arXiv 2022; HHA 2025), Theorem A, which answers a question of Bhatt–Scholze. Scholze's Berkovich motives (2024) uses it to prove Theorem 4.20, and its main theorems are the roadmap's headlines, compared with Cisinski–Déglise (2013) through Bachmann (2018). Rests on the README Summary, §0.7, MR and Scholze.

## Not verifiable

- Nothing in the changed passages. BLR §9.2 (cited in the untouched §4.3) is recorded as uncertified and was not read.

Automatic checks set aside as false positives: a rerun of the checks without the list of this pull request's own roadmap folders reports the other roadmap folders it changes as changes outside the folder; each of those is the pull request's own and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
