# Review of MotivesAndAlgebraicCyclesPartII (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `88b1f7a`. It is accepted. The folder is the same as at the head the previous review read; the three changed lines (the `*Needs:*` line of §0.7, the Layer 0 Dependencies and one paragraph of the supplier contracts) replace the replete-Postnikov gap by a citation of EnhancedDerivedSheaves §E2.9, which this pull request adds and which still states Mondal–Reinecke's Theorem A with hypotheses that cover the arc-topos. The locators, the direction of supply and the elaboration were checked again at this head. There are two small corrections and no format notes, none blocking: the eleven supplier gaps inherited from `main` (untouched text) and a wrong section number in the description. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier gaps inherited from `main` are still declared, not supplied

They stand in the README, in the `*Needs:*` lines and routes of §§1.5, 2.1, 3.3, 4.1, 4.7, 5.4, 6.1, 6.3, 7.1, 7.3, 7.4, 7.6 and 7.7, and in eleven "must provide" paragraphs of `## Exact supplier contracts` (lines 1490–1498, 1508–1514, 1520–1522). An implementer of those sections works against contracts that no roadmap states. They are `compact-hausdorff-dimension`, `animated-group-completion`, `breen-deligne-resolution`, `augmentation-ideal-filtration` and `einfty-fracture-square` (EnhancedDerivedSheaves), `kh-simplicial-model`, `kh-excision`, `kh-cdh-descent` and `valuation-ring-k-regularity` (SchemeKTheoryOperations), and `suslin-rigidity` and `padic-k-integers-oc` (KTheoryFiniteLocalFields). This pull request does not touch them and its description says why it leaves the five of EnhancedDerivedSheaves open, so the remark is for a separate pull request. The repair for each is to state it in its supplier as a new section at the end of the layer the contract names, and cite it; or, where the statement is special to this roadmap, to state it here.

## C02 — The description puts the group completion of `⨿_n ∗/GL_n` in §§6.1–6.2; it is in §§6.1 and 6.3

In the table of requests not closed, the row for `animated-group-completion` says "the consumer's §§6.1–6.2 group-complete `⨿_n */GL_n`". A reader who checks that reason finds rational flag invariants in §6.2 (README line 754) and no group completion there. The group completion is in the route of §6.1 (line 750) and in that of §6.3 (line 772), and their `*Needs:*` lines carry the token (lines 752, 774). The sentence would be right as "the consumer's §§6.1 and 6.3 group-complete `⨿_n */GL_n`".

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.7 `*Needs:*` (line 152) | EnhancedDerivedSheaves §E2.9 | yes, at this head (supplier README line 2602) | yes: replete topos (`TauCeti.IsReplete`) on a small site; `hypercompleteSpaceSheaves` Postnikov complete, convergence and effectivity | the arc-site is small once the cutoff κ of the Conventions (line 25) is fixed |
| §0.7 `*Needs:*` | EnhancedDerivedSheaves §E2.1 | yes, on `main` and at this head | yes: replete topoi | citation unchanged |
| §0.7 `*Needs:*` | EnhancedDerivedSheaves §E2.3 | yes | yes: cited only to say left completeness of `D(X)` does not give the space-valued statement | citation unchanged |
| §0.7 `*Needs:*` | EnhancedDerivedSheaves §E2.7 | yes (line 2424) | yes: `spaceSheaves`, `hypercompleteSpaceSheaves`, Postnikov towers on a small site | citation unchanged |
| Layer 0 Dependencies (line 188) | EnhancedDerivedSheaves §E2.9 | yes | yes, as for §0.7 | gap token removed; no `replete-postnikov` left in the README (0 occurrences) |
| Exact supplier contracts (line 1488) | EnhancedDerivedSheaves §§E2.9, E2.7 | yes | yes; the line restates §E2.9 and adds nothing | `IsReplete.spacePostnikovComplete` is §E2.9's proposed name |

| Statement | Instances tried | README / changed side | Source / computed side | Result |
|---|---|---|---|---|
| §0.7 via §E2.9 on the point | `X = Set` | replete ⇒ hypercomplete sheaves of spaces Postnikov complete | `TauCeti.isReplete_type`; the ∞-topos is `Spaces`: every space is the limit of its Postnikov tower, every pretower is effective | holds |
| Repleteness convention | tower of epimorphisms; projection to `F 0` versus to every `F n` | `TauCeti.IsReplete`: `lim F → F 0` epi for every limit cone | MR Def. 1.1 (line 17) asks every `F_n`; the shifted tower has the same limit (`IsReplete.epi_π_app`) | agree |
| Meaning of Postnikov complete | convergence alone versus convergence and effectivity | §E2.9 states both | MR Def. 3.5 (line 429): `Post⁺ → Post` an equivalence; Rem. 1.3 (lines 40–42): stronger than convergence | holds |
| Hypercompleteness clause | all sheaves of spaces versus the hypercompletion | §0.7, line 1488 and §E2.9 all say hypercomplete | MR Theorem A (line 38) is for `Shv∞(X)^∧` | clause present on both sides |
| Size | arc-site of all Banach rings (large) | §E2.9 asks a small site | Conventions fix a cutoff κ; MR's proof picks a site `T` with `X ≃ Shv(T)` (line 624) | covered for each κ |
| Scholze locator of §0.7 | proof of Theorem 4.20, p. 24 | arc-topos replete, hence hypercomplete arc-sheaves Postnikov complete | Scholze lines 1030–1031, between the markers of printed pages 24 and 25 (running head line 1003) | holds |
| MR locators | Theorem A; Definition 3.5 | p. 1; p. 8 | line 38, printed page 1 (foot, line 44); line 429, printed page 8 (head, line 424) | hold |

- Source locators checked against the text: 4 (Mondal–Reinecke Theorem A p. 1, Remark 1.3 p. 1, Definition 3.5 p. 8; Scholze, proof of Theorem 4.20, p. 24). None of the fifteen seeded targets lies in a changed or affected passage; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.IsReplete` and `TauCeti.isReplete_type` in `TauCeti/CategoryTheory/Limits/Replete.lean`, with the module docstring's `TauCeti.IsReplete.epi_π_app`.
- Cross-roadmap citations resolved: 6 (the table above). Between the head the previous review read and this one, EnhancedDerivedSheaves changed in four places (near its lines 1255, 1778, 1846 and 3185), none in §E2.9 or §E2.7; this folder did not change.
- Duplication: Mondal–Reinecke's theorem is stated by no roadmap on `main` and, at this head, only by EnhancedDerivedSheaves §E2.9. Layers at the merge base and at this head: 13 and 13, none removed, retitled or added; no heading and no Lean declaration removed.
- Dependency check: `depcheck: 28 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier (EnhancedDerivedSheaves already was one).
- Elaboration: `lake env lean` on `Suggested.lean` exits with no output. The file is unchanged and states nothing (its docstring names each headline and the carrier it lacks), so there is nothing to probe for padding.
- Worker's checks: all passed; the inherited gaps are C01. The one lead of the citation resolver, `IsReplete.spacePostnikovComplete`, is the supplier's proposed name, written like the other supplier names of that paragraph.
- Previous review (at `bcc3230`): an acceptance with no finding. Its remark on the group-completion sections of the description is not repaired (C02); its remark on the order with #4629 is repaired: the description now gives "`MotivesAndAlgebraicCyclesPartII`: this pull request → #4629" under Shared folders; its remark on inherited gaps is untouched text (C01). The description was read as it is on the pull request now, whose branch has moved past this head; the later commits change nothing in this folder.

Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology (on `main`; the open ArcTopologyAndDescent heads are revisions of the same roadmap); nothing shared. The change adds no object; the replete Postnikov theorem has one owner, EnhancedDerivedSheaves §E2.9. #4629 also edits this README; its head does not conflict in this folder and the description states the order.

Source independence: changed passages only. 3 passages (README lines 152, 188, 1488) and the statement of §E2.9 they cite compared with 1 source (Mondal–Reinecke Theorem A, Remark 1.3, Definition 3.5), none shared beyond the forced phrase "hypercomplete ∞-topos … Postnikov complete"; largest share Scholze, about 108 of 127 locators; no layer added, removed or reordered, so contents were not compared again.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024); the changed §0.7 supplies the Postnikov completeness of the arc-topos that Scholze's proof of Theorem 4.20 takes from Mondal–Reinecke (2022/2025); §10.6 compares with the étale motives of Cisinski–Déglise (2013). Rests on the README Summary and Scholze p. 24.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
