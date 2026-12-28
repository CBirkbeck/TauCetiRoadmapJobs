# Review of RankGapsOnThickCrosses (pull request #7685 at 73c59de)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the last accepted head, and the title and description, read sentence by sentence against this head, describe the change correctly, including the supplier section ids after the merge of main and the lists of places that cite them. There are no findings; one small correction asks for one sentence of the description to say that the Lean file states no declaration. The earlier deferred point about two generated lists is settled by the merge of main. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says the Lean file states definitions and theorems, but it states none

The description's sentence "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" leads a reader to expect signatures in `TauCetiRoadmap/RankGapsOnThickCrosses/Suggested.lean`. At this head the file holds two imports, the module docstring and an empty namespace: its docstring says that it "states no declaration, because none of the headline theorems is statable at the pins", and gives the missing carrier for the bridge (§2.7), the threshold and barrier (§§5.1–5.2) and regular alphabets (§4.2).

Text that would be right: "`Suggested.lean` states no declaration: none of the headline theorems is statable at the pins, and its module docstring names the carrier each one lacks (the Godement cochain rings on the small étale site, twisted modules on a banded gerbe, boards); every target is in the README."

## Deferred findings

- D01 — resolved: the branch merged main; against main the head now changes only the four roadmap folders and its fingerprint-change record, no generated list.

## Previous findings

- R01 — not repaired: deferred (D01).
- C01 — repaired: unchanged since the previous review; §6.2's Locator names UniformRankGap/EvalLift.lean and EvalSplit.eventually_evalComplete, and its Status assigns (ii) to that declaration.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.3, contractive tilts (the description's "contractive Frobenius-type tilt") | identity on `Spec k`; identity at a closed point of a surface | `Spec k`: 𝔪 = 0 = 𝔪², contractive. Surface point: dim 𝔪/𝔪² ≥ 2, so 𝔪 ≠ 𝔪², not contractive. | Agrees with the Checks of §1.3; the identity is excluded on a panel, admitted on a point. | none |
| HeightsRationalPointsAndObstructions §2.30, weight of a direct image (cited by §2.7 and by the description) | n = 3, i = 2, two-point étale cover, rank 1 | Inertia acts by ζ² on source and image; degree-multiplied weight would give ζ⁴ = ζ ≠ ζ². Rank 2·1 = 2. Empty cover: rank 0 = 0·r. | Weight unchanged, rank d·r, as stated. | none |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `2895bfd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | yes | yes | No section changed in this round; resolved again because the description names it: direct image keeps the weight, rank d·r, projection formula. |

- The pull request's text: every checkable sentence of the title, the summary block and the prose was compared with the head. Supplier headings at the head: SchemeAndStackFoundations §§0.33, 0.34, 0.35, 2.27, 2.28, 2.29, 2.30 after main's §0.32 and §2.26 (titles as the description gives them); AlgebraicModuliForArithmeticGeometry §§1.8, 1.9, 1.10 after §1.7a; HeightsRationalPointsAndObstructions §2.30.
- The description's three lists of citing places were recomputed from the README: SchemeAndStackFoundations additions (Conventions, §§1.2–1.4, 2.1–2.3, 2.5, 2.7, 2.8, 2.10, 3.2, 4.1, 4.2, 5.1, 5.2, 6.2, 6.3, 7.2, Dependencies of Layers 1–7, Downstream consumers, Scope and ownership, supplier contracts): all present, none missing. AlgebraicModuliForArithmeticGeometry §§1.8–1.10 (§§1.2, 2.6, 3.1, 5.1, 5.2, 6.2, 6.3, 7.2, Dependencies of Layers 2, 3, 5, 6, 7, Scope and ownership, contracts, module docstring): all present. HeightsRationalPointsAndObstructions §2.30 (§2.7, Dependencies of Layer 2, Scope and ownership, contracts): all present.
- Supplier Lean addition counted in the diff: AlgebraicModuliForArithmeticGeometry's `Suggested.lean` gains 2 definitions, 5 theorems and 5 imports, as the description says. HeightsRationalPointsAndObstructions gains §2.30, one contracts bullet before its first layer and one Dependencies paragraph, as it says.
- Other pull requests' ids named in the description, read at their heads for four of them: #4629 (§§0.32–0.34), RankGapsOnThickCrossesPartII (§§0.32–0.33, §2.26), TwistedBundlesAndHermitianPencilsPartV (§0.32, §§2.26–2.27), ResolutionInPositiveCharacteristicPartVI (§0.32): titles and ids as stated. The six shared ids of the overlap list are all covered by the description's rule that the later merge renumbers.
- Automatic checks: the worker reports every check passed. Fresh dependency output: `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`. Fresh section output: `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `Suggested.lean`: exit 0, no output. The file has 0 declarations, so no signature comparison and no one-tactic probe applies; the worker's "declaration added: sheaf" and its failed signature extraction read a word of the docstring, not a declaration.
- Changes outside the four folders and the record file: none (the diff against main is empty there). Metadata: `topic = "math.AG"`, `core = true`.
- Filed text: none found.

Overlap check: the previous scope comparison of RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIV, TwistedBundlesAndHermitianPencilsPartV and TwistedBundlesAndHermitianPencils stands; the folder is unchanged, so nothing new is shared. No open pull request changes this roadmap, and no id it cites is dropped.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared in this round. Largest locator share remains OAI26lib, in all 28 section Locator paragraphs as recorded previously. No layer was added, removed or reordered; the previous contents comparison stands.

Research link: Layers 4–7 are the uniform estimates behind the rank gap that OpenAI's 2026 preprint on the Tate conjecture for divisors uses (OAI26TCD Lemmas 5.3–5.5, read); the bridge of §2.7 connects the cochain model to Lieblich's twisted sheaves (Compos. Math. 144 (2008)). Rests on the README and both sources.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”). Boards, the cochain model, the threshold and regular alphabets are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests. Field: algebraic geometry. The bridge's twisted modules rest on Lieblich, Compos. Math. 144 (2008), venue verified on the publisher's record. No cited author matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the worker's fingerprint report could not be made, so the kinds given in the pull request's record file were not judged. The repository's own check, run at this head against main, reports 240 changed sections of 2 roadmaps, all recorded as editorial, and 0 problems with the record files; 229 of them are in HeightsRationalPointsAndObstructions, the number the description gives.
- The description's sentence on AI assistance (the number of review and red-team rounds) and its account of which pull requests merged first are history, not checkable against the head beyond the ids on main, which agree.
- The section lists the description gives for the other three open pull requests it names (#8015, #8224, #8864) were taken from the overlap list, not read at their heads.

## Source issues

- none

## For the human reviewers

- none
