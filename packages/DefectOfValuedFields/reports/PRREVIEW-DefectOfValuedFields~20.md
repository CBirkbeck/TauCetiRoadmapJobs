# Review of DefectOfValuedFields (pull request #9143 at a24b44a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `dc779b7`, so this round read the pull request's title and description against this head and ran the checks again. The description now states the order for this folder (the §4.2 of ResolutionInPositiveCharacteristicPartVI's pull request merges first, this pull request is rebased on it with §4.2 before §4.3), which repairs the one small correction of the previous review; its sentences on this folder agree with the head. Accepted with no findings and no small corrections; two format notes on untouched text, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the Checks under "Checks for §3.3." in §5.6 of `README.md` point at their old place

At lines 1096–1099, "the second assertion of the second bullet" reads as a bullet of §5.6, and "§5.6, Checks" points at the section the Check stands in. "Of §3.3's second bullet" and "a later Check of this section" would be unambiguous. For a separate pull request.

## N02 — Untouched text: both Checks of §1.5 of `README.md` have residual defect `1`, so they do not separate `d = d′·d̄` from `d = d′`

At lines 383–386 the first Check has `d = d′ = d̄ = 1` and the second has `d̄ = 1`. A Check that separates them: `k₀` henselian with an immediate Artin–Schreier defect extension `k₀(ϑ)/k₀` of degree `p`, `K = k₀((π))` with the composite valuation, `L = K(ϑ)`; then `d′ = 1`, `d̄ = p` and `d = p = 1·p ≠ d′`. For a separate pull request.

## Previous findings

The previous review (of `dc779b7`) had no finding (no R item). Its other remarks:

- C01 — repaired: the description now says "in this folder #9165 merges first and this pull request is rebased on it, keeping §4.2 before §4.3", and its shared-folders list gives `DefectOfValuedFields` an order ending in this pull request.
- N01, N02 — not repaired (the text is unchanged and is not this pull request's): written again above as format notes on untouched text.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.3 statement and route (cited by the description and by ResolutionInPositiveCharacteristicPartVII 6.3) | `F = ℚ_5`, `B = ℚ`, `x = √−1`, `y = 2` | one `ε = 1/(2K+2)` for every closed `S ⊇ ℚ` holding a `y` within `ε`; `N(x+h) − x = h²Q(h)` | `P = X²+1`, `b = −X/2`, `c = 1`; `N(w) = 3w/2 + w³/2`, `N(x) = x`; `Q(h) = 3x/2 + h/2`, `K = 2`, `ε = 1/6`; `|2 − x|₅ ≤ 1/5 < 1/6` | holds | none |
| §4.3 sentence on Mathlib | `IsKrasner`, `IsKrasner.of_completeSpace` at the pin | complete, nontrivially normed, ultrametric base; instance of that name | `Mathlib/Analysis/Normed/Field/Krasner.lean`: `[NontriviallyNormedField K] [CompleteSpace K] [IsUltrametricDist K]`; `instance of_completeSpace [Algebra.IsAlgebraic K L]` | holds | none |

The rows for the other statements stand as in the previous review, of `dc779b7`: the folder has not changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ResolutionInPositiveCharacteristicPartVII 6.3 | DefectOfValuedFields §4.3 | yes, at this head (README line 830) | yes: one `ε` for every closed subfield containing the image of `B`, chosen before `S` | the consumer's citation; §4.3's own *Needs:* line cites Mathlib only |

- The change since `dc779b7`: 0 lines in the folder. Against `main`: 37 inserted lines of `README.md` (§4.3, after §4.1 and before the Examples of Layer 4), none removed; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; no layer or item removed or renumbered; no fingerprint of an existing unit changes.
- The description against the heads: §4.3 stands at the end of Layer 4 (line 830); the head of ResolutionInPositiveCharacteristicPartVI's pull request inserts `### 4.2 Relatively separably closed subfields of henselian fields` after line 829 of main's README, the same place, as the description says; the pull requests of Parts III and II add sections to Layers 2 and 8 and lists of this folder, not to Layer 4; "nothing else in those folders changes" holds for this folder.
- Library declarations opened at the pin: 2 (`IsKrasner`, `IsKrasner.of_completeSpace`, Mathlib/Analysis/Normed/Field/Krasner.lean).
- Cross-roadmap citations resolved: 1 (the consumer's citation of §4.3). Source locators opened: 0 (the changed passage cites no source; no target of the seeded sample falls in a changed passage; the README flags none as unverified).
- Automatic checks: all passed. Dependency check: `depcheck: 164 roadmaps, 890 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 689413f35e3f (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check passed: no gap wording in the added section. Nothing changes outside the three roadmap folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and no other message.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (§4.1), LocalUniformization, AxKochenErshov and GaloisCharacterizationOfPadicallyClosedFields on main, and ResolutionInPositiveCharacteristicPartVI at its open head; nothing shared: the closed-subfield form is owned by §4.3 alone, and the §4.2 of Part VI is a different statement.

Source independence: changed passages only; no passage changed since `dc779b7`, so 0 passages compared with 0 sources in this round (the previous review compared the 4 passages of §4.3 with Mathlib's Krasner file: none shared); largest share K10a, 75 of 328 source-key mentions; no layer added, removed or reordered, so contents not compared.

Research link: Layers 2, 8 and 9 (defectless fields, generalized stability, inertial generation, henselian rationality) are the valuation-theoretic input of local uniformization (Knaf–Kuhlmann 2005, 2009); Layers 5 and 7 are the classification of prime-degree Galois defect extensions for deeply ramified fields (Kuhlmann–Rzepka 2023). Rests on the README's summary and references.

Scope: mainstream mathematics — Kuhlmann's refereed papers carry the headline targets: K10a, Illinois J. Math. 54 (2010), verified on Project Euclid; KR23, Trans. Amer. Math. Soc. 376 (2023), verified on the AMS listing. The added §4.3 is a closed-subfield form of Krasner's lemma, which the README derives from §4.1.

## Filed text

Filed text: none found.

## Not verifiable

- The description's sentences on the other two roadmap folders of the pull request (DerivedDeRhamCohomology §0.27 and its renumbering, ResolutionInPositiveCharacteristicPartVII) were not checked here; each folder has its own review.
- The head of the fourth open pull request that changes this folder (#6810) was not opened; the overlap data report that it merges cleanly with this one.
- The venues on the `Scope:` line are carried from the earlier reviews and were not opened again.

## Source issues

- none

## For the human reviewers

- none
