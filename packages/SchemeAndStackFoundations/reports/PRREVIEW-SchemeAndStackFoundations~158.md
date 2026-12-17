# Review of SchemeAndStackFoundations (pull request #2450 at 917b9c0)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `92bb039`, and of the pull request's title and description against this head. The change adds the source locator the previous review asked for in §1.29 (Poonen 2017, §5.12.5.2 and §6.5.6.3); both locators, their printed pages and the hypotheses named with them were read in the text and are right, and the description now describes the numbering of §§1.28–1.29 correctly. Accepted, with one small correction (what the two Poonen passages cover) and one format note carried over, neither blocking; nothing is left for a human to decide.

## C01 — The two Poonen passages state the existence of the contracted product, not the ample module on it

In §1.29 (line 4574) the new parenthesis "(Poonen 2017, §5.12.5.2, p. 155, for `G` smooth over a field and `X` quasi-projective, and §6.5.6.3, p. 182, for `G` and `X` affine over `S`; …)" follows the whole first sentence of *contractedProduct_quasiProjective*, which also asserts the module `L_P` with relatively ample class and the transfer of flatness and finite presentation. A reader who opens Poonen finds less and, in one respect, more: §5.12.5.2 constructs the contracted product of a torsor with a quasi-projective variety as a twist, with no linearized module assumed and none produced, and §6.5.6.3 says only that the quotient is a scheme affine over `S`. No stated result is affected, since the full statement rests on the route from §1.28. The parenthesis would be exact as "(for the representability: Poonen 2017, §5.12.5.2, p. 155, …, and §6.5.6.3, p. 182, …; the module `L_P` and the general case by the route below, from §1.28)".

## N01 — Two Checks use sections their targets' *Needs:* lines do not list

The conic Check of §1.28 (line 4555) uses Riemann–Roch in genus zero from §3.3, and the `GLₙ` Check of §1.29 (line 4649) uses the relative Proj of §0.3; neither *Needs:* line (lines 4541, 4626) lists them. Adding "§3.3 (by the Check only)" and "§0.3 (by the Check only)" would tell an implementer that the forward reference creates no cycle.

## Previous findings

- The previous review (at `92bb039`) had no finding.
- C01 (description still called WeightedBlowUps an open pull request) — repaired: the description now reads "The two sections take the numbers 1.28 and 1.29, after §§1.26–1.27 of the README on main; main's §1.31 and §1.32 follow them", which this head confirms.
- C02 (§1.29 without a source) — repaired: "(Poonen 2017, §5.12.5.2, p. 155, for `G` smooth over a field and `X` quasi-projective, and §6.5.6.3, p. 182, for `G` and `X` affine over `S`; the general case by the route below, from §1.28)"; its scope is C01 above.
- N01 (two Checks and their *Needs:* lines) — not repaired: both *Needs:* lines are unchanged; it is N01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.29 locator, Poonen 2017 §5.12.5.2, p. 155 | standing hypotheses of the passage | source: §5.12.5 fixes `G` a smooth algebraic group over `k`; `X` a quasi-projective `k`-variety with left action; quotient of `T × X` by `(t,x) ↦ (tg⁻¹, gx)`; page head reads 155. README: "`G` smooth over a field and `X` quasi-projective" | agrees (`poonen-2017` lines 6469–6502) | C01 (what is covered) |
| §1.29 locator, Poonen 2017 §6.5.6.3, p. 182 | standing hypotheses of the passage | source: §6.5.6 assumes `G` fppf and affine over `S`; `X` affine over `S`; result an `S`-scheme affine over `S`; page head before it reads 182, the next 183. README: "`G` and `X` affine over `S`" | agrees (`poonen-2017` lines 7536–7551) | C01 (what is covered) |
| §1.29 *contractedProduct_quasiProjective* in the two cited cases | field case; affine case | field: flat automatic, `Y` a twist of a quasi-projective variety; affine: `L = O_X`, `Y` affine over `S`, so `O_Y` relatively ample, as the README's next sentence says with the pinned affine representability | the statement specialises consistently to both | none |
| Convention against the source | Poonen's right torsor vs §1.16 | source `(t,x) ↦ (tg⁻¹, gx)` on `T × X`; README `[p, x]` with the diagonal action of §1.16: the same quotient after inverting the torsor action | no claim of the README depends on the handedness | none |

The rows of the previous review for the untouched statements (§1.28, the route and Checks of §1.29, the scope sentence) stand as in the previous review, of `92bb039`.

- Source locators checked against the text: 2 (Poonen 2017 §5.12.5.2 with printed p. 155; §6.5.6.3 with printed p. 182), both added by the change. None of the 15 targets of the seeded sample lies in or cites the changed passage; no locator is flagged as unverified.
- Library declarations: the change names none; the 16 opened at `92bb039` are unchanged text.
- Cross-roadmap citations resolved: 1 (QuasicoherentSheavesOnPrestacks at this head cites SchemeAndStackFoundations §1.29 in the Dependencies of its Layer 8, as the description says); the reference list has "Poonen 2017" (GSM 186, AMS).
- Title and description against this head: §§1.28–1.29 present with §§1.26–1.27 before and §§1.31–1.32 after; the SGA 1 reference, the contract entries for §§1.28–1.29, the ownership sentence, the removed deferral and the Downstream consumers sentence naming §8.4 are all as described; 0 paths changed outside the three folders. No sentence is contradicted by the head; the new locator is a repair that needs no mention.
- Record: against the merge base, headings 0 removed, 2 added; no layer removed, retitled or added; no Lean declaration removed, added or restated.
- Automatic checks: all passed for this folder (the files reported outside the folder are the pull request's own QuasicoherentSheavesOnPrestacks and ReductiveGroups). Dependency check: `depcheck: 39 roadmaps, 137 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gives 66 warnings, all `declaration uses sorry`, and no error. The change touches no Lean statement, so no signature comparison or one-tactic probe applies.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII and EtaleCohomologyFoundations (main); nothing shared. The open pull requests that touch this README merge cleanly with this head; the sectioning pull request conflicts with this one in other folders only. No cited id is dropped by an open pull request and this one drops none.

Source independence: changed passages only; 1 passage (the new parenthesis of §1.29) compared with 1 source (Poonen 2017, §§5.12.5.2 and 6.5.6.3), none shared: it is a locator with a dozen words of hypotheses; largest share of the locators the change adds: Poonen 2017, 2 of 2; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.28 is Grothendieck's effective descent theorem (SGA 1, 1971, Exposé VIII, 7.8); §1.29 is the twist QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero. Rests on README §§1.28–1.29, its consumer line and the SGA 1 text.

Scope: mainstream mathematics — §1.28 is SGA 1, Exposé VIII, Prop. 7.8 (Springer Lecture Notes in Math. 224, 1971; SMF reissue, read from its title page); §1.29 generalises Poonen, Rational Points on Varieties §§5.12.5.2, 6.5.6.3 (American Mathematical Society, 2017, read from its copyright page). No source is the pull request author's.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
