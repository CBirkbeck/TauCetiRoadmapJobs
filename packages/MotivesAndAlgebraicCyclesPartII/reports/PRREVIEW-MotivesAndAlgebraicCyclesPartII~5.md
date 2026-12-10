# Review of MotivesAndAlgebraicCyclesPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `88b1f7a`. It is accepted. The change replaces the replete-Postnikov gap in §0.7, the Layer 0 Dependencies and the supplier contracts with a citation of EnhancedDerivedSheaves §E2.9, which this pull request adds. That section states Mondal–Reinecke's Theorem A with hypotheses that cover the arc-topos. The locators, the direction of supply and the elaboration all check out, and the previous review left no finding open. There are three small corrections and no format notes, none blocking: the eleven supplier gaps inherited from `main` (untouched text), a wrong section number in the description, and no stated merge order with #4629. Nothing is left for a human to decide.

## C01 — Untouched text: eleven supplier gaps inherited from `main` are still declared, not supplied

These are in the README, in the `*Needs:*` lines of §§1.5, 2.1, 4.1, 4.7, 5.4, 6.1, 6.3, 7.1, 7.4, 7.6 and 7.7, and in eleven "must provide" paragraphs of `## Exact supplier contracts` (lines 1490–1498, 1508–1514, 1520–1522). Until they are supplied, an implementer of those sections works against contracts that no roadmap states. The gaps are `compact-hausdorff-dimension`, `animated-group-completion`, `breen-deligne-resolution` and `augmentation-ideal-filtration`, `einfty-fracture-square` (all EnhancedDerivedSheaves), `kh-simplicial-model`, `kh-excision`, `kh-cdh-descent` and `valuation-ring-k-regularity` (SchemeKTheoryOperations), and `suslin-rigidity` and `padic-k-integers-oc` (KTheoryFiniteLocalFields). This pull request does not touch them, so this remark is for a separate pull request. The repair for each is to state it in its supplier as a new section at the end of the layer the contract names, and cite it; or, where the statement is special to this roadmap (the description argues this for `augmentation-ideal-filtration`), to state it here.

## C02 — The description puts the group completion of `⨿_n ∗/GL_n` in §§6.1–6.2; it is in §§6.1 and 6.3

The reason the description gives for not closing `animated-group-completion` says "the consumer's §§6.1–6.2 group-complete `⨿_n */GL_n`". A reader who checks that reason will find rational flag invariants in §6.2 (README line 754) and no group completion. The group completion is in the route of §6.1 (line 750) and in that of §6.3 (line 772), and both `*Needs:*` lines carry the token (lines 752, 774). The sentence would be right as "the consumer's §§6.1 and 6.3 group-complete `⨿_n */GL_n`".

## C03 — No merge order is stated with #4629, which also edits this roadmap and whose head conflicts with this one

#4629 also changes this README: lines 968 and 1534 turn "AdicCoefficientsAndComparisons Layer L5" into "§L5.1". Its head conflicts with this pull request's head in six READMEs, among them `TauCetiRoadmap/EnhancedDerivedSheaves/README.md`, where §E2.9 is added. Neither description says which of the two is rebased on the other. The edits to this folder do not overlap, and #4629 adds no §E2.9 to EnhancedDerivedSheaves, so the citation survives either order. The description would say which pull request merges first.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.7 `*Needs:*` (line 152) | EnhancedDerivedSheaves §E2.9 | yes, at this head (supplier README line 2602) | yes: replete topos (`TauCeti.IsReplete`), small site, `hypercompleteSpaceSheaves` Postnikov complete, with convergence and effectivity | the arc-site is small once the κ-cutoff of the Conventions is fixed |
| §0.7 `*Needs:*` | EnhancedDerivedSheaves §E2.1 | yes, on `main` and at this head | yes: replete topoi, slices, invariance under equivalence | citation unchanged |
| §0.7 `*Needs:*` | EnhancedDerivedSheaves §E2.3 | yes | yes: the route cites left completeness of `D(X)` only to say it does not give the space-valued statement | citation unchanged |
| §0.7 `*Needs:*` | EnhancedDerivedSheaves §E2.7 | yes | yes: `hypercompleteSpaceSheaves`, the Postnikov tower | citation unchanged |
| Layer 0 Dependencies (line 188) | EnhancedDerivedSheaves §E2.9 | yes | yes, as for §0.7 | the gap token was removed |
| Exact supplier contracts (line 1488) | EnhancedDerivedSheaves §§E2.9, E2.7 | yes | yes; the line restates §E2.9's statement without adding to it | `IsReplete.spacePostnikovComplete` is §E2.9's proposed name (italic in the supplier) |

| Statement | Instances tried | README / changed side | Source / computed side | Result |
|---|---|---|---|---|
| §0.7 via §E2.9 on the point | `X = Set` | replete ⇒ hypercomplete sheaves of spaces are Postnikov complete | `TauCeti.isReplete_type`; the hypercomplete ∞-topos is `Spaces`; towers converge, and pretowers are effective (Whitehead, Postnikov) | holds |
| Repleteness convention | tower `F` of epimorphisms; projections to `F₀` and to `F_n` | `TauCeti.IsReplete`: `lim F → F 0` is epi for every limit cone | MR Def. 1.1: `lim F → F_n` surjective for every n; the shifted tower `F_{n+•}` has the same limit (`IsReplete.epi_π_app`) | the two notions agree |
| Meaning of Postnikov complete | convergence alone versus convergence with effectivity | §E2.9: convergence and effectivity | MR Def. 3.5: `Post⁺ → Post` is an equivalence; by MR Lemma 3.7 (HTT 5.5.6.26) this is both conditions; MR Rem. 1.3 calls it stronger than convergence | holds |
| Hypercompleteness clause | all sheaves of spaces on a replete topos | the line says hypercomplete | MR p. 10 (line 549): `Shv∞` need not be hypercomplete; Postnikov completeness makes ∞-connective maps equivalences | clause needed, and present |
| Size of the site | arc-site of all Banach rings (large) | §E2.9 asks for a small site | Conventions: κ-cutoff (DiamondsAndVStacks §D0.23); MR's proof chooses a Grothendieck site with `X ≃ Shv(T)` (line 624) | covered for each κ |
| Scholze locator in §0.7 | proof of Theorem 4.20, p. 24 | the arc-topos is replete, hence Postnikov complete | Scholze line 1030 (printed p. 24, line 1003): the same claim, citing [MR25] | holds |
| MR locators | Theorem A; proof; Definition 3.5 | p. 1; p. 11; p. 8 | lines 38 and 44 (printed 1); 624 and 575 (printed 11); 429 and 424 (printed 8) | hold |
| Seeded §8.2 (spot check) | `f : ℙ¹_X → X` | `f_♯ ≃ f_* ⊗ ℤ(1)[2]` on `Dmot`; projection formula; Prop. 9.3 and its proof, pp. 51–52 | Scholze line 2132 (p. 51): the same isomorphism and consequence; proof ends at line 2180 (p. 52) | holds |
| Seeded §5.2 (spot check) | rational inverse, `Y₁` from `N`-th roots of unity | proof of Theorem 7.1, pp. 41–43 | proof at lines 1711–1811, pp. 40–43; `Y₁` at line 1763 (p. 42) | holds |

- Source locators checked against the text: 6. From Mondal–Reinecke, Theorem A p. 1, its proof p. 11 and Definition 3.5 p. 8. From Scholze, the proof of Theorem 4.20 p. 24, Proposition 9.3 pp. 51–52 and the proof of Theorem 7.1 pp. 40–43. The rest of the seeded sample lies outside the changed passages.
- Library declarations opened at the pin: `TauCeti.IsReplete`, `TauCeti.isReplete_type` and the docstring of `TauCeti.IsReplete.epi_π_app`, in `TauCeti/CategoryTheory/Limits/Replete.lean`.
- Cross-roadmap citations resolved: 6 (EnhancedDerivedSheaves §§E2.1, E2.3 and E2.7 on `main` and at this head, §E2.9 at this head). No roadmap on `main` or at any open head other than EnhancedDerivedSheaves at this head states Mondal–Reinecke's theorem; the search covered the theorem's wording, the authors and the arXiv id. The change adds no supplier, since EnhancedDerivedSheaves was already one.
- Dependency check: `depcheck: 30 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so there was nothing to probe for padding. The downstream-use check is for full reviews and was not run.
- Worker's checks: all passed; the inherited gaps are C01. The citation resolver's one lead, `IsReplete.spacePostnikovComplete`, is the supplier's proposed name for §E2.9, backticked like the other supplier names in the same paragraph (`spaceSheaves`, `coherentMate`).
- Previous review (round 4, at `d54ace2`): it was an acceptance with no open finding, so there is nothing to re-check. Layers at the merge base and at this head: 13 and 13, none removed, retitled or added.
- Overlap check: read RationalAnalyticPrismatization, ArcTopologyAndDescent and DiamondEtaleCohomology (on `main`), and #4629's copy of this README and of EnhancedDerivedSheaves; nothing is shared. The change adds no object, and the replete Postnikov theorem has one owner, EnhancedDerivedSheaves §E2.9.

Source independence: changed passages only. 4 passages compared with 1 source: README lines 152, 188 and 1488, and the statement of §E2.9 that they cite, against Mondal–Reinecke Theorem A, Remark 1.3 and Definition 3.5. Nothing is shared beyond the forced phrase "hypercomplete ∞-topos … Postnikov complete". The largest share is Scholze's, 108 of about 127 locators. The change adds, removes and reorders no layer, so the earlier comparison of contents stands: independent.

Research link: the headline targets are the main theorems of Scholze, *Berkovich motives* (2024). The changed §0.7 supplies the Postnikov completeness of the arc-topos that Scholze's proof of Theorem 4.20 takes from Mondal–Reinecke (2022/2025), and §10.6 compares with the étale motives of Cisinski–Déglise (2013). This rests on the README Summary and on Scholze line 1030.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
