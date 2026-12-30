# Review of EllipticCurveModularityPartIIGL2TypeAbelianVarieties (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 45 changed lines since `5ec944d`: all 45 are in the generated `STATUS.md` and `PROGRESS.md`, which a merge of `main` brought in; `README.md` and `Suggested.lean` are the ones the previous review accepted. This round read the pull request's title and description against the head, ran the checks again and resolved again the supplier sections the pull request's eight changed lines cite. No finding and no small correction; two format notes, neither blocking. Nothing is left for the human reviewers.

## N01 — `README.md`, `## Scope and ownership`, line 1473, says the imports are at the layers “specified below”

The sentence ends “imported at the layers specified below”, but `## Scope and ownership` stands after Layers 1–6: “above”. The pull request edits this line (its citation of SerreModularityByCompatibleSystems §S6.3), so the word can be corrected with it.

## N02 — Untouched text: `README.md`, Conventions (line 47), §2.1 (lines 337 and 357) and the supplier table (line 1490), write two proposed names of a supplier in code font

`TateModule.residualRep` and `TateModule.lambdaTateModule` are declared in no `Suggested.lean` and not in the pinned libraries; ArithmeticGaloisRepresentations §§6.1 and 6.4 give them as intended signatures. A reader who searches for them as declarations finds nothing. Saying “the map ArithmeticGaloisRepresentations §6.1 calls `TateModule.residualRep`” (and likewise for §6.4) would be enough. The pull request does not change these passages; it is for a separate pull request.

## Previous findings

The previous review had no finding and no small correction. Its two format notes:

- N01 — not repaired: line 1473 still ends “imported at the layers specified below”. Written again as N01 above.
- N02 — not repaired: lines 47, 337, 357 and 1490 are unchanged; text the pull request does not change. Written again as N02 above.

**Automatic checks.** All passed at this head. The check of the direction of supply, run again, reports 169 roadmaps, 1182 edges and 0 problems, with no UPWARD or CYCLE line. The check of the needs of sections, run again, reports 0 findings against the merge base. `Suggested.lean` elaborates with `declaration uses sorry` three times and nothing else. Against `main` the pull request changes in this folder only the README (8 insertions, 8 deletions, all citation ids); outside the roadmap folders it changes only its fingerprint-change record.

**The pull request's text.** The title and the description were read against this head. The description has no entry for this folder; its sentences “Citations elsewhere of a single section's title or object name that section” and “In the other changed READMEs only citations change, or names and numbers that belong to one” describe the folder's whole change: eight lines, each replacing a layer citation by a section id (EllipticCurveModularity §§R29.1.1, R29.3.1, R29.3.5 and R29.4.3, AutomorphicGaloisRepresentationsPartII §AG2.P.4, SerreModularityByCompatibleSystems §S6.3). No heading, layer or `Suggested.lean` declaration of the folder is removed, added or renumbered, and no supplier is added or dropped. Its closing count, 91 READMEs, 15 `Suggested.lean` files and the classification file, is what the diff against `main` shows (107 files).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 (cited by the new text of `STATUS.md` and `PROGRESS.md`): `dim_ℚ D` divides `dim A`; a stable positive-dimensional B in a `GL₂(E)`-type A is A | `B₀ × B₀`, `dim B₀ = 1`, with `ℚ(√2)`, a cubic field, a quaternion algebra; the status file's form `dim A ≤ dim_K E` with `E = K`, `dim A = 1` | `ℚ(√2)`: 2 divides 2; first factor has dim 1, 2 ∤ 1, and `√2 = [[0,2],[1,0]]` sends `(x,0)` to `(0,x)`: not stable. Cubic: 3 ∤ 2. Quaternion: 4 ∤ 2. `E = K`: `1 ∣ dim B`, `1 ≤ dim B ≤ 1`, so `B = A` | statement, its Checks and the status text agree; `n ≠ 0` is needed (with `n = 0` the first factor would count as stable) | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 (Check) | EllipticCurveModularity §R29.1.1 | yes (“Rational endomorphisms, including geometric complex multiplication”) | yes: `End_ℚ(E₀) = ℤ` | that README unchanged since `5ec944d` |
| §3.6 (step 2) | EllipticCurveModularity §R29.3.1 | yes (“Vanishing of an algebraic integer”) | yes, as in the previous review | unchanged |
| §4.3 (step 1) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes (“Arbitrary-rank compatible data and operations”) | yes, as in the previous reviews | that README unchanged |
| §4.3 (step 1) | AutomorphicGaloisRepresentations §§3.11, 4.9 and 7.3 | yes, all three headings | yes; since `5ec944d` that README changed four lines, in §0.7 (a *Needs:* line reordered) and §3.14 (two citations of AutomorphicLFunctionsAndLocalFactors given section ids), none in these three sections | supplier changed outside them |
| §4.5 | EllipticCurveModularity §§R29.3.5 and R29.4.3 | yes | yes, as in the previous review | unchanged |
| Scope, supplier table | SerreModularityByCompatibleSystems §S6.3 | yes (“Serre's modularity conjecture, strong form”) | yes, as in the previous review | that README unchanged |

- Source locators checked against the text: none; no line of `README.md` or `Suggested.lean` changed since `5ec944d`, and the seeded sample falls in no changed passage.
- Library declarations opened: none; `Suggested.lean` is unchanged (0 declarations added, removed or restated).
- Cross-roadmap citations resolved: the 6 section ids of the pull request's 8 changed lines, at this head, and the 3 sections of AutomorphicGaloisRepresentations cited beside them.
- Merge base against head: 0 headings removed, added or retitled; no layer id changed; 6 layers at both.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Automatic checks: all passed; direction of supply 169 roadmaps, 1182 edges, 0 problems; needs of sections 0 findings. Elaboration: three `declaration uses sorry` warnings (lines 77, 92, 101), nothing else.
- Overlap check: read EllipticCurveModularity (it hands GL₂-type modularity to this roadmap, which cites its R29 for dimension one), EllipticCurveModularityTotallyReal, ClassicalSerreModularity; nothing shared. The other open pull request that changes this README merges cleanly with this one; the ids two open pull requests add to one supplier are additions to other folders of this pull request, not to this one.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared with 0 sources (the changed lines are generated status text, with no source locator); largest share Ribet92, 54 of 84 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Ribet's 1992 theorems on GL₂-type abelian varieties and ℚ-curves, unconditional by Khare–Wintenberger 2009; Freitas–Le Hung–Siksek 2015 and Caraiani–Newton 2023 use modularity of ℚ-curves over quadratic fields. Rests on the README's statement of purpose and its sources Ribet92, KW-I, FLHS15, CN23.

Scope: mainstream mathematics — number theory. Ribet, Progress in Mathematics 224 (Birkhäuser, 2004), 241–261; Khare–Wintenberger, Inventiones mathematicae 178 (2009), 485–504; Freitas–Le Hung–Siksek, Inventiones 201 (2015), 159–206 (Crossref records of the three DOIs); Carayol, Ann. Sci. ENS (4) 19 (1986), 409–468 (Numdam page). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- The generated `STATUS.md` and `PROGRESS.md` name library declarations added after the pinned Tau Ceti; they were read against §1.1 only, not against the library.
- The description's entries for other roadmaps were read only for what bears on this folder; each other folder's review checks its own entry.

## Source issues

- none

## For the human reviewers

- none
