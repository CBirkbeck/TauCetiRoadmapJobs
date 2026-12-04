# Review of ArtinRepresentations (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `344f8b7`, so this round read the pull request's title and description against the head. The previous review had no finding, and its small correction on the description is repaired: the description now gives the right file count and states every edit made in this folder, each of which the head confirms. There is no finding and no small correction; one format note is carried over, not blocking. A human has only the standing question of the publisher-only sources.

## N01 — The §1.7 cross-reference is still missing from §9.1's *Needs:* line and from the supplier contract

§9.1 cites ArithmeticGaloisRepresentations §1.7 in its text (lines 1618–1619), but its *Needs:* line (line 1629, "§§1.4, 4.1") and that roadmap's entry in the supplier contracts do not list §1.7. Adding it to both would close it.

## Previous findings

- The review of `344f8b7` had no finding (no R-numbered remark). Its other remarks:
- C01 (description gave an earlier diff size and omitted this folder's repairs) — repaired: "a human should read the diff (21 files)", and the S7 row now states "the *Needs:* line of §9.2 cites Layer 2 of the archived local-fields roadmap and Tau Ceti's `hasseArf`" with the two scope bullets.
- N01 (§1.7 missing from *Needs:* and the contract) — not repaired: line 1629 still reads "§§1.4, 4.1" (N01 above).

## Verified sound

| Statement | Instances | Values computed on each side | Result; change |
|---|---|---|---|
| §9.1, absolute irreducibility implies irreducibility, converse for `n = 2`, `char ≠ 2` under oddness (the clause the description's B2 row cites) | `C₄ → GL₂(𝔽₃)`, generator `[[0,−1],[1,0]]` | Characteristic polynomial `x² + 1`: no root in `𝔽₃` (irreducible), roots `±i` in `𝔽₉` (not absolutely irreducible). Every image element has determinant 1, so no conjugation of determinant −1: not odd. | Converse needs oddness, which the text has; none. |
| same, characteristic 2 clause (conjugation must act nontrivially) | `C₃ → GL₂(𝔽₂)`, generator of order 3 | `x² + x + 1` irreducible over `𝔽₂`, splits over `𝔽₄`; image of order 3 has no involution, so conjugation acts trivially. | Hypothesis fails exactly where the conclusion fails; none. |
| §9.2 *Needs:* Tau Ceti `hasseArf`, archived local-fields roadmap Layer 2 (as the description's S7 row states) | declaration and heading at this head | `theorem hasseArf` in `NumberTheory/LocalField/Herbrand/HasseArf/Abelian.lean`; archived README "Layer 2: the Hasse–Arf theorem", §2.3. | Resolves; none. |

No statement changed; the rows of the previous review for untouched statements stand as in the previous review, of `344f8b7`.

- Pull request text read against the head: 21 files (18 READMEs, 3 `Suggested.lean`), 139 insertions, 153 deletions; this folder 17 insertions, 13 deletions in the README, `Suggested.lean` untouched; merge base `e4921d5`, 7 commits after `2b5e7783`, as the description says.
- Description claims on this folder checked (5): nine relinked archived roadmaps (counted: 9); the §1.7 cross-reference in §9.1; §9.2's *Needs:* line; the supplier-contract bullet; the two scope bullets with Layers 6 and 1. All agree with the diff against the base.
- Record: 9 layers at the merge base, 9 at the head; no heading, layer, item or Lean declaration removed, retitled or added.
- Cross-roadmap citations resolved (5): archived LocalFieldsRamification Layer 2, archived PolynomialGaloisGroups Layer 6, PolynomialGaloisGroupsPartIII Layer 1 (on main), ArithmeticGaloisRepresentations §1.7 (`ContinuousRep.IsAbsolutelyIrreducible`), archived Chebotarev and LocalGaloisGroups READMEs exist.
- Library declarations opened at the pin (1): Tau Ceti `hasseArf`.
- Source locators: none in the changed passages; the seeded sample lies in untouched text read in earlier rounds.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 22 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArtinRepresentations/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else; the file is unchanged, so the signature comparison and the one-tactic probe of earlier rounds stand. Changes outside the folder: only the seventeen other roadmap folders the pull request names as its own.

Overlap check: read InductionRestriction, ZerosOfLFunctions, RiemannHypothesisStatementsAndConsequences, PadicExtensionFamilies, AutomorphicLFunctionsAndLocalFactors (open heads), ArithmeticGaloisRepresentations, NumberFieldArithmetic, GL2AutomorphicRepresentationsAndTransfer (main), as in the earlier rounds; the third list is empty; no other open pull request changes this roadmap and it cites no id one drops. Nothing changed, so no object was added. Classification of transitive groups: archived PolynomialGaloisGroups (`n ≤ 5`) and PolynomialGaloisGroupsPartIII (`6 ≤ n ≤ 11`); absolute irreducibility: ArithmeticGaloisRepresentations §1.7; conductors: ArithmeticGaloisRepresentations Layer 3; root numbers of Artin representations: this roadmap.

Source independence: changed passages only; the folder has no changed passage since `344f8b7`, so 0 passages were compared with 0 sources; the source the README cites most, `neukirch1999`, is publisher-only and was not read; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 8 states the weight-one dictionary of Deligne–Serre (1974) and the proved cases of Artin's conjecture; Layers 2–6 carry Artin's formalism, Brauer's continuation and Deligne's local constants. Rests on the README's summary and `deligneserre1974` §3.

## Not verifiable

- The publisher-only sources of the README (`neukirch1999`, Serre's *Linear Representations* and others) lie in untouched text and were not sought.
- The description is quoted to this review only up to its "Left for a human decision" list (item S4); what follows was not read.
- The description's sentence that the seven commits since the audit only add four roadmaps: the count of seven was confirmed, their content was not.

## Source issues

- none

## For the human reviewers

- Not tested: `neukirch1999`, the source the README cites most, and Serre's *Linear Representations* (§7.7's locator) are publisher-only; no wording or arrangement comparison with them was possible.
