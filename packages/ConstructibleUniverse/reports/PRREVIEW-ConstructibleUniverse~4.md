# Review of ConstructibleUniverse (pull request #7262 at 0b303e2)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and this folder has no changes since the accepted review of `5a1f464`. Five small corrections and two format notes remain, including two corrections to the description; none blocks acceptance. The targeted build, elaboration, dependency check and section check pass. The source-verification limitations remain for human review.

## C01 — The prototype paragraph still omits five restated supplier definitions

The description's account of the ConstructibleUniverse prototype names only the three AdmissibleSets definitions. It omits the five restated definitions from TransitiveModelsAndAbsoluteness and MeasurableCardinalsAndUltrapowers, documented in `TauCetiRoadmap/ConstructibleUniverse/Suggested.lean`, lines 19–23 and declared at lines 51–75. Add: “The ConstructibleUniverse prototype imports no roadmap modules and also restates transitive classes, their structure, cardinals in a class and inner models from TransitiveModelsAndAbsoluteness, and measurable cardinals from MeasurableCardinalsAndUltrapowers.” The universe claim is now correct.

## C02 — The hull lemma still assumes admissibility although its argument does not use it

The extra hypothesis restricts use at other limit levels. In `TauCetiRoadmap/ConstructibleUniverse/README.md`, lines 404–406, the hull lemma assumes “with `L_δ` admissible”. Section 3.1, lines 319–328, supplies hulls, their cardinal bound and continuity for every limit `δ > ω`. For `β < κ`, that bound gives `|Hull_δ(β ∪ {p})| < κ`, hence its intersection with regular `κ` is bounded. At limit closure points, continuity gives `Hull_δ(α ∪ {p}) ∩ κ = α`; these points form a club. Dropping the admissibility phrase gives the generality already supported by §3.1.

## C03 — The summary promises a bijection where the layer states a surjection

In `TauCetiRoadmap/ConstructibleUniverse/README.md`, lines 21–22, the summary says an infinite level is “in bijection with `α` by a function in `L`”. Section 2.2, lines 297–298, and `Suggested.lean`, lines 175–176, state a surjection. The bijection follows using the inclusion `α ⊆ L_α`, but is not stated in the layer. Either say “is the image of `α` under a function in `L`” in the summary or add the bijection to §2.2.

## C04 — The logic roadmap still lacks its core classification

`TauCetiRoadmap/ConstructibleUniverse/metadata.toml`, line 1, contains only `topic = "math.LO"`. Add `core = true` so workers selecting core roadmaps include this logic roadmap.

## C05 — The description says the AdmissibleSets citations cannot resolve, but they now resolve

The supplier paragraph says “its sections are reported unresolved until it is in the repository”. The section check at this head instead reads AdmissibleSets at pull request #6756, head `67ee4b8`, and reports zero findings. Replace that clause with “the section check resolves its citations against the open supplier's head; AdmissibleSets must merge first”. The declared dependency and merge order remain correct.

## N01 — Layer 0's dependency summary omits AdmissibleSets §0.4

In `TauCetiRoadmap/ConstructibleUniverse/README.md`, line 144, add AdmissibleSets §0.4, already cited by §0.1 at line 98.

## N02 — Five declaration docstrings give only a README section number

In `TauCetiRoadmap/ConstructibleUniverse/Suggested.lean`, lines 99, 103, 107, 123 and 127, a short statement of the mathematics would make the declarations readable without opening the README.

## Questions for the author

- The prior question remains: does Jech, Chapter 13, state the uniform `Σ₁` definitions in §1.5 over every limit `L_δ`, `δ > ω`, without admissibility? The earlier review could not open Jech or Devlin; no source passage changed here.

## Previous findings

The previous review had no blocking findings. Its historical findings and its own remarks are accounted for below.

- R01 — repaired: the Conventions, line 51, still state arbitrary universe `u`; `Suggested.lean`, line 39, declares `universe u`.
- R02 — not repaired: the Conventions, line 79, still give chapter/section locators. The previous review withdrew this finding because the texts were unavailable; that disposition stands, with the human-review limitation below.
- C01 — partly repaired: the description now says “ConstructibleUniverse is stated for every universe”; its account of restated supplier definitions remains incomplete (C01 above).
- C02 — not repaired: §3.4 still assumes “with `L_δ` admissible” (C02 above).
- C03 — not repaired: the summary still says “in bijection”; §2.2 still says “onto” (C03 above).
- C04 — not repaired: `metadata.toml` still contains only the topic (C04 above).
- C05 — repaired: `TauCetiRoadmap/ZeroSharpAndTheCoveringLemma/README.md`, line 273, now cites the formulas `Λ` and `Sat` of §1.5.
- N01 — not repaired: Layer 0's Dependencies still omit AdmissibleSets §0.4 (N01 above).
- N02 — not repaired: the five docstrings still contain only README section numbers (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1, finite `Def`, named in the revised description and consumed by FineStructureOfL | `X = {0,1}`, with von Neumann `0,1` | `Def X = {∅,{0},{1},X} = P(X)`; falsity, equality to either parameter, and truth define the four subsets; `4 = 2²`. | agrees, also after specialization to universe 0 | none |

The rows for untouched statements stand as in the previous review of `5a1f464`.

- Change checked: zero folder lines; the title correctly describes an addition to main, with no removed sections or declarations; related sibling references to §§0.1–0.3 and §1.5 agree with this head.
- Source locators newly checked: 0; no changed target or locator enters the seeded sample. The earlier source limitations remain below.
- Signatures: all 30 actual declarations checked with `#check @name` on a copy; arbitrary-universe binders and explicit hypotheses retained, with no new divergence from the README.
- Supplier account: AdmissibleSets §§0.1–0.4, 1.1, 1.3–1.4 and 2.1–2.4 reopened at #6756; the hierarchy, definability and condensation claims in the description match those sections.
- Automatic checks: dependency, section and supplier-gap checks pass; the full gate rerun has only six outside-folder false positives for the two declared sibling roadmaps.
- Lean: targeted build and direct elaboration pass, with 19 `sorry` warnings only; the signature probe passes too. No changed theorem requires a new one-tactic probe.
- Scope of changes: no tracked or untracked worktree changes; the PR changes no files outside its three declared roadmap folders.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 71 roadmaps, 258 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AdmissibleSets (#6756 at 67ee4b8)
sections: 0 finding(s) against 525aef3e2396 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the audit of TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, AdmissibleSets, Forcing, HanfNumbers and OrdinalNotationsAndGoodstein stands from `5a1f464`; the first three scopes were reopened. AdmissibleSets owns `Def`, levels, `ordinalOf` and condensation; the other two suppliers exclude statements about `L`. The sibling changes preserve these objects and their universe-0 specializations; no new ownership conflict affects this folder.

Source independence: changed passages only; 0 passages compared with 0 sources, because no roadmap passage changed. Largest share remains Jech, 3 of 4 locators, as recorded previously. No layer was added, removed or reordered, so arrangement was not rechecked; Jech's text and contents remain unverified.

Research link: Layers 1–3 are Gödel's consistency of AC and GCH (Gödel 1938), §3.4 Jensen's diamond under `V = L` (Jensen 1972), §4.1 Scott 1961; FineStructureOfL and ZeroSharpAndTheCoveringLemma build Jensen's fine structure and covering lemma on them. Rests on the README's references and the sibling READMEs.

Scope: mainstream mathematics — Gödel, Proc. Nat. Acad. Sci. 24 (1938); Jensen, Ann. Math. Logic 4 (1972); Kanamori–Magidor, Springer LNM 669 (1978); Jech, Springer (2003); Scott, Bull. Acad. Polon. Sci. 9 (1961). Jensen, Kanamori–Magidor and Jech confirmed by DOI resolution to Elsevier and Springer; Gödel and Scott from the citations. No author matches kim-em.

## Not verifiable

- Unchanged source limitations from `5a1f464`: Jech (2003), Chapter 13; Jensen (1972); Kanamori–Magidor (1978), §2, were paywalled; Scott (1961) had no legal copy found; the sources service refused the attempted Gödel (1938) archive.
- The eleven sections without source locators remain without a direct source-text comparison; no new locator was introduced or fetched.

Automatic checks set aside as false positives: the rule against changes beyond the declared roadmap folders prevents unrelated edits from escaping review; the six flagged files belong to FineStructureOfL and ZeroSharpAndTheCoveringLemma, both explicitly included in this pull request and reviewed separately, so none violates that rule.

## Source issues

- none

## For the human reviewers

- Eleven of fifteen sections cite no source; the other four give chapter or section locators (Conventions, line 79). The earlier review could not check theorem numbers. A reader with Jech at hand could resolve this limitation.
- Not tested: Jech (2003), the source with the largest share of locators, remains unread, including its contents. The previous wording and arrangement comparison used no source text.
- AdmissibleSets remains an open supplier (README, lines 33–36). It must merge first as the description declares; the section check now resolves its citations at its open head.
