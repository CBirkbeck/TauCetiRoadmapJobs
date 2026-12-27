# Review of RenyiDivergenceAndPrivacy (pull request #9623 at d05a209)

**Verdict:** accepted

**Summary.** Accepted: this incremental review found no findings, small corrections or format notes. The unchanged folder, the companion roadmap's reference to its singularity criterion, the pull request's title and description, and the current checks agree. The previously unverified Statlib attribution and licence claim remains for human review.

## Previous findings

- None: the review of `151dbbc` accepted this folder without findings, small corrections or format notes. Its earlier repairs remain unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 singularity criterion, newly cited by FDivergencesAndStatisticalInformation §5.7 | Orders `0, 1/4, 3/4`; disjoint Diracs and `P=(1/3,2/3), Q=(1,0)` | Disjoint: `D=∞,∞,∞`, both predicates true. Overlapping: `D=0,0.366204096,3.295836866`, both predicates false. | Equivalence holds in all six cases | none |

The adversarial rows for untouched statements stand as in the previous review of `151dbbc`.

- Change scope: zero folder lines changed since `151dbbc`; only the permitted companion README and fingerprint record changed outside it. The worktree remains unchanged.
- Pull request text: checked against the 111-line revision from the merge base; definitions, four layers and eighteen declarations remain. The description identifies the widened orders, arbitrary-set bounds, countability condition and citation repairs; no omitted removal or supplier change was found.
- Source sample: zero changed targets or source locators in this folder; the thirteen seeded sections retain the source checks recorded at `151dbbc`.
- Signatures: compared all eighteen supplied elaborated types with the unchanged README. Probability, Markov, countability and order binders remain; direct elaboration passed with fifteen `sorry` warnings only.
- Automatic checks: every supplied check passed, including the targeted build, dependency check, section check and supplier-gap check. Independent dependency and section reruns also passed, with their complete outputs below.
- Fingerprints: this folder's ten entries are unchanged, six editorial and four strengthened; the current check reads those classifications and reports no unclassified transition. The description's total of twenty-one entries, seventeen editorial and four strengthened, matches the record.
- Filed text: none found.

```text
depcheck: 179 roadmaps, 1066 edges, 0 problem(s)
sections: 0 finding(s) against 6e43f9625d4d (CYCLE, UNRESOLVED and HELD block)
```

The changed companion dependency line, `TauCetiRoadmap/FDivergencesAndStatisticalInformation/README.md:997`, consumes this roadmap; it creates no reverse dependency. Its references resolve at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| FDivergencesAndStatisticalInformation §5.7 | RenyiDivergenceAndPrivacy §1.3 | yes | yes | Infinite divergence precisely for singular laws at orders below one |
| FDivergencesAndStatisticalInformation §5.7 | RenyiDivergenceAndPrivacy §§2.1–2.2 | yes | yes | Order-one limits and monotonicity; unchanged references |
| FDivergencesAndStatisticalInformation §5.7 | RenyiDivergenceAndPrivacy §3.2 | yes | yes | Finite products; unchanged reference |

Overlap check: the audit at `151dbbc` of HypothesisTestingExponents, RefinedMinimaxLowerBounds, RegularizedOptimalTransport, EValues, ImportanceSamplingAndVarianceReduction, FDivergencesAndStatisticalInformation, StatisticalLearningTheory, PACBayesBounds and MathematicalStatisticsNonparametric stands. Re-read the companion's §§5.2–5.7 and provenance, MathematicalStatisticsNonparametric §§1.1–1.4, and StatisticalLearningTheory Layer 7. Ownership remains general-order Rényi theory here, variational and exact-chain extensions in FDivergencesAndStatisticalInformation, affinity and chi-squared specializations in MathematicalStatisticsNonparametric, and ordinary privacy in StatisticalLearningTheory. No new overlap was reported.

Source independence: changed passages only; zero changed passages in this folder, so zero fresh source comparisons. The previous comparison stands; its largest share was van Erven–Harremoës, 23 of 31 citation groups. No layer was added, removed or reordered, so arrangement was not re-audited. The unchanged Statlib comparison remains unavailable.

Research link: The README's order and structural results are those of van Erven–Harremoës (2014), and its privacy composition and Gaussian bounds are Mironov's (2017), applied through general measurable-space interfaces. This rests on the two papers, including Theorems 3–5, 9 and 28 and Propositions 1, 3 and 7. [van Erven–Harremoës](https://arxiv.org/abs/1206.2459), [Mironov](https://arxiv.org/abs/1702.07476).

Scope: mainstream mathematics — the added statements are Theorems 3–5, 8, 9, 24, 28 of van Erven–Harremoës, IEEE Transactions on Information Theory 60 (2014), DOI 10.1109/TIT.2014.2320500 as the arXiv listing gives it; the normalization of finite measures is a convention of the definition, not a new result.

## Filed text

Filed text: none found.

## Not verifiable

- Carried from the previous review: the unchanged Statlib equivalence and code/licence claim in `TauCetiRoadmap/RenyiDivergenceAndPrivacy/README.md:142`; the source service had refused to classify the cited raw-file URL at commit `8c95743db43600d829d675bf3f8675be65e1ef10`. No fresh attempt was needed for this unchanged passage.

## Source issues

- **Misprint** in Mironov at §VI.C, p. 8, immediately before Proposition 7: the source says the normal law denoted by variance σ² has standard deviation σ²; it should be standard deviation σ; affects nothing.

## For the human reviewers

- **Licence.** The attribution claim in `TauCetiRoadmap/RenyiDivergenceAndPrivacy/README.md:142` refers to Statlib. Its source URL could not be classified by the source service; the earlier review's licence question remains unverified. No new external code is introduced by this change.
