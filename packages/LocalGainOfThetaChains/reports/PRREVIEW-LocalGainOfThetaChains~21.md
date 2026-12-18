# Review of LocalGainOfThetaChains (pull request #6707 at 5004c1e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/LocalGainOfThetaChains/`
**Verdict:** accepted

**Summary.** Accepted, with no finding: an incremental re-review of 0 changed lines in the folder since `d76762b`, in which the pull request's title and description were read against this head. Every sentence of the description that bears on this roadmap holds at the head: the one corrected clause of 4.9a (i), that no section is added, renumbered or relabelled, the list of the other parts with their states, and the checks it reports. One small correction is carried from the previous review, in untouched text, and there is no format note. Nothing new is left for a human to decide beyond the standing facts on scope and licence.

## C01 — Untouched text: 4.17 and 4.17a point to ThetaChainsOnDefiniteUnitaryGroups §2.3 for the top window and its constant `A_w`, which are defined in §2.3b

A reader who follows the pointer in 4.17 (line 1652, "the constant of the top window of ThetaChainsOnDefiniteUnitaryGroups §2.3") or in 4.17a (line 1758) finds the weight data and the words there, and neither `A_w` nor the top window. The window `a ≤ a_τ ≤ a(1 + θ_a)` with `θ_a := 1/(k·x^{A_w/2})` and `A_w ≥ 2` is in §2.3b ("Adapted weight data") of that roadmap at this head, which is also where this README's own list of supplier sections places it ("§2.1, §2.3, §2.3b: … the top entries and the top window"). Writing "§2.3b" in both places would fix it. The pull request does not touch or affect this text; the change would fit a separate pull request.

## Previous findings

The previous review, of `d76762b`, had no finding. Its one small correction, C01 (the top window cited as §2.3), is in untouched text and still applies: it is C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.9a (i), the clause the description cites ("linear term `c·T`, not `T`") | Laurent series of `℘`, `℘′`; `z = c·ℓ(T)` | `℘ = z⁻² + g₂z²/20 + …`, `℘′ = −2z⁻³ + g₂z/10 + …`; `−2℘/℘′ = z + (g₂/10)z⁵ + …`; at `z = cT + …`: `t = cT + …` | head's `c·T` right; `T` only for `c = 1` | none |

The folder changed by no line since `d76762b`: the rows for the other statements stand as in the previous review, of `d76762b`.

No section of the folder changed, so there is no changed section that cites another roadmap, and the table of supplier citations of the previous review (the fourteen of 4.9a) stands.

- The pull request's text against this head, for this folder: the bullet "LocalGainOfThetaChains 4.9a (i): the model parameter at `z = c·ℓ(T)` has linear term `c·T`, not `T`" is the folder's whole diff against the merge base `2eed295` (one line of the README, 1 insertion and 1 deletion). "No section is added, renumbered or relabelled": the pull request's diff adds and removes no heading and no numbered bold label in any of its 16 files. "the corrected text cites only sections that are on `main`": LubinTateFormalModulesAndQuasiCanonicalLifts §§4.3, 4.4, on `main`. "The wording of each correction is carried unchanged from #3027": the head of #3027 has the identical corrected line. "The three `Suggested.lean` files that change": three change in the diff, none in this folder.
- The description's first sentence: #6696 is merged, #6701, #6704 and #6706 are open, #3027 is open and its last commit predates this pull request. The body as it stands now is the one read (no difference in the prose).
- Title: "Corrections to statements and citations in the Riemann hypothesis family and DiamondsAndVStacks" describes the change of this folder (a correction to a statement of a roadmap on `main`).
- Changes since `d76762b` outside the folder: four files (`DiamondsAndVStacks/README.md`, the `Suggested.lean` of CongruenceModulesOfThetaLifts, the READMEs of DiscreteSeriesCoefficientsAndAutomorphicMetrics and ThetaLiftsForDefiniteUnitaryGroups), all in folders the pull request revises as its own, each with a bullet in the description; none is cited by 4.9a, and none changes a section this README cites for a statement (the *Needs:* lines of D2.7, 6.12 and 10.1, a route in 9.1 and 10.1–10.2, a docstring).
- Record against the merge base: one line changed; no heading, layer, Check or example removed or renumbered.
- Cross-roadmap citation resolved again for C01: ThetaChainsOnDefiniteUnitaryGroups §2.3b at this head defines the top window and `A_w`; §2.3 does not.
- Dependency check: `depcheck: 42 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `lake env lean` on `Suggested.lean` exits 0 with no message. The file is unchanged and declares nothing (its docstring names the headlines and what each lacks), so there is no `#check @` comparison and no one-tactic probe to run. Automatic checks: all pass; a note on `import Mathlib` is form only.

Overlap check: read ThetaChainsAndFrobeniusPrimeSums, ThetaChainsOnDefiniteUnitaryGroups, GluedTargetAndDivisionInequality; nothing shared. The change adds no object. The other open pull request that revises this roadmap, #3027, is named in the description with the statement that whichever merges second is rebased on the first; the two heads do not conflict in this folder.

Source independence: changed passages only; the folder changed no passage since `d76762b`, and its one changed clause against `main` (4.9a (i)) was compared with 1 source (`BannaiKobayashi2010` §2), sharing only the formula `t = −2x/y`; largest share [FormalProof], cited by declaration name and file path throughout, whose text was not read; the change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the gain at inert primes of the chains of theta lifts in the formal proof of the Riemann hypothesis for Dirichlet L-functions cited as [FormalProof]; 4.9a rests on the supersingular CM model (Deuring, Lubin–Tate, Honda) and is the inert counterpart of Bannai–Kobayashi (2010) at ordinary primes. Basis: the README's 4.9a and References; Bannai–Kobayashi read.

Scope: mainstream mathematics — the check is of what this revision of a roadmap on `main` adds: one corrected clause of 4.9a (i), no section, target or source. Number theory; the clause was recomputed and agrees with Bannai–Kobayashi, read as arXiv math/0610163v4 (journal venue not verified). No cited author is the pull request's author.

## Not verifiable

- [FormalProof] was not opened: the changed clause cites no declaration of it.

Automatic checks set aside as false positives: the search for Lean names lists the declaration names of the formal proof as found nowhere, but they are locators into [FormalProof] and not claims about this roadmap's Lean file; the listing of signatures read the word "sets" in the module docstring as a declaration, while the file declares nothing and elaborates cleanly.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap, already on `main`, has [FormalProof] as its main source, a Lean development with no refereed paper; most statements of the README are labelled *NEW* and cite it by declaration name. This revision adds none.
- Licence: the README cites file paths and declaration names of [FormalProof] and none of its text; whether citing it in this way is in order is a human's call.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read; wording and arrangement were not compared with it (the change adds no passage citing it).
