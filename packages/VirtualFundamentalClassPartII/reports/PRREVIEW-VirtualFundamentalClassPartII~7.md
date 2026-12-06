# Review of VirtualFundamentalClassPartII (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `f141f54`. The change repoints this roadmap's citations of `chow_affine_bundle` from SchemeAndStackFoundations §5.2 to the new §5.13 that the same pull request creates. I checked it against SchemeAndStackFoundations at this head, against stacks-chow-spaces Lemma 27.3 and Stacks Lemma 42.36.3, against the *Needs:* lines and the dependency check, and against the elaboration. There is no finding. The verdict carries two small corrections: one API bullet of 3.5 and the Dependencies of Layers 3 and 4 still point to §5.2, and the description describes sections this head does not have. There are also two format notes on untouched text. The human reviewers have the gap bookkeeping to settle, and an ordering question with two other open revisions of SchemeAndStackFoundations.

## C01 — The move to §5.13 is not carried into 3.5's API bullet on homotopy invariance or into the Dependencies of Layers 3 and 4

A reader who follows the API bullet in 3.5 (lines 814–815), "on schemes it is SchemeAndStackFoundations §5.2's `chow_affine_bundle` under 2.3", lands in a section that at this head proves only that `p^*` is surjective. That section says "Its injectivity, and with it the isomorphism `chow_affine_bundle`, are §5.13's". The Dependencies of Layer 3 (line 864, "SchemeAndStackFoundations §§1.20, 5.2–5.5") and of Layer 4 (line 1032, "SchemeAndStackFoundations §§5.2, 5.4–5.5") also leave out §5.13. The *Needs:* lines of 3.5 and 4.3 now list it (lines 784 and 987).

The repair is to write "§5.13's" at line 814 and append ", 5.13" to both Dependencies lists. The order of work does not change, because §5.13 needs only §§5.2 and 5.4, which are already listed.

## C02 — The description names sections this head does not have

The description opens "In 107 roadmaps a section stated a need on a section that, directly or through others, needed it back". It then lists, among others, "`AdelicAlgebraicGroups`: §1.6 … §5.4" and "`CotangentLagrangian`: §2.4". At this head and on main, AdelicAlgebraicGroups has §§1.4, 1.5, 5.2 and 5.3 but no §1.6 or §5.4, and CotangentLagrangian has §2.3 but no §2.4. The head changes 42 files in 41 roadmap folders.

This roadmap's own change is stated correctly, as one of the "Eighteen other READMEs: a citation follows the material it uses to its new number". The fix is to limit the description to the folders this head changes, or to say which of the listed changes another pull request carries.

## N01 — Untouched text: one page for two lemmas in 8.1

In 8.1, line 1625, "vistoli1989 Lemmas 3.16 and 4.6 (p. 641, …)" gives p. 641 for both lemmas. Lemma 4.6 is on p. 648, as 3.5 cites it. This would read "pp. 641 and 648". The previous review raised the same point, and it is not repaired.

## N02 — Untouched text: source locators by extraction line numbers

The README locates its sources 155 times by line numbers of a text extraction that a reader does not have, for example "its Lemma 27.1, lines 1907–1911" in 3.5. The lemma numbers and printed pages beside them already locate each statement, so the "lines N–M" parts could be dropped in a separate pull request.

## Previous findings

The previous review, of `42d80b4`, had no finding. Its one format note was the p. 641 for vistoli1989 Lemma 4.6 in 8.1. It is not repaired ("vistoli1989 Lemmas 3.16 and 4.6 (p. 641, lines 1172–1174", line 1625) and lies in untouched text, so it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 3.5 homotopy invariance on algebraic spaces, scheme case cited as §5.13 (lines 762–768, changed) | `U = Spec k`, `N = 𝔸¹`; `c = 0`; `U = ∅` | `A_0(Spec k) = ℤ → A_1(𝔸¹) = ℤ[𝔸¹]`; `A_{−1} = 0 = A_0(𝔸¹)`; `c = 0`: `p = id`; empty: `0 = 0`. §5.13 at head: same, constant rank `r` on a scheme | citation right | none |
| Same, against stacks-chow-spaces Lemma 27.3 (0ERW) | Situation 2.1, `B = Spec k`, `δ = 0` | source: `X/B` good = quasi-separated, locally of finite type; README: quasi-separated, finite type over `k`, constant rank `c` | hypotheses agree | none |
| 3.5 API bullet, homotopy invariance (lines 812–815, affected) | SchemeAndStackFoundations §5.2 at head | §5.2: surjectivity only, "injectivity … `chow_affine_bundle`, are §5.13's"; README still says §5.2's | stale pointer | C01 |
| 4.3 `π^*` rational isomorphism, scheme input cited as §5.13 (lines 973–977, changed) | `ℳ = BG`, `E` trivial line; proper cover `Spec k → BG` | `A_0(BG)_ℚ = ℚ`, `A_1(𝔸¹ × BG)_ℚ = ℚ`; `E_X = 𝔸¹_k` on the scheme cover, `ℤ ≅ ℤ` by §5.13 | agrees with 1.1 (cover is a scheme) and the Check | none |
| *Needs:* of 3.5 and 4.3 (lines 781–784, 987, changed) and the Layer 3 and 4 Dependencies | §5.13 *Needs:* at head | §5.13 needs §5.2 and §5.4 (`chow_basis`), both already listed; SchemeAndStackFoundations cites no section of this roadmap; Dependencies at lines 864 and 1032 lack 5.13 | no cycle; summaries incomplete | C01 |
| Supplier contract, SchemeAndStackFoundations bullet (lines 2520–2521, changed) | §§5.1–5.6 and 5.13 at head | §5.13 "owns `chow_affine_bundle`"; §5.2 proper pushforward, flat pullback, localisation, surjectivity | agrees | none |
| 8.1, vistoli1989 Lemmas 3.16 and 4.6 (untouched) | printed page heads | Lemma 3.16 under head "641", Lemma 4.6 under head "648 A. Vistoli" | one page wrong | N01 |
| Description against this head | headings of AdelicAlgebraicGroups and CotangentLagrangian at head and main; `git diff --name-only` | AdelicAlgebraicGroups: §§1.4, 1.5, 5.2, 5.3 only; CotangentLagrangian: §2.3, no §2.4; 42 files in 41 folders; this folder: 0 headings changed, 7 lines repointed | description too wide; own change stated right | C02 |

- Source locators checked: 4. These are stacks-chow-spaces Lemma 27.3 (0ERW) and Lemma 25.1 (0ERG), the definition of a good `X/B` in Situation 2.1, and Stacks Lemma 42.36.3 (02TY), which §5.13 cites. Two vistoli1989 page heads were also checked (pp. 641 and 648). None of the seeded sample (1.1–1.2, 2.1–2.2, 5.1, 5.4, 6.3, 7.1–7.2, 8.2–8.4, 9.1, 9.3–9.4) falls in the changed or affected text, and the README flags no locator as unverified.
- Supplier sections opened at this head: SchemeAndStackFoundations §§5.2, 5.4, 5.5 and 5.13, and the same file at the merge base, where `chow_affine_bundle` is §5.2's and there is no §5.13. On main (`242b2d9`) this roadmap's README is identical to the merge base.
- Library: the pinned Tau Ceti (`AlgebraicGeometry/Chow/Basic.lean`, `ClosedImmersion.lean`) and Mathlib have no flat pullback, no affine-bundle isomorphism and no algebraic or Deligne–Mumford stacks. The module docstring's account of the pins still holds.
- Dependency check: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. My rerun of the gate passes every check except the one for changes outside the folder, which lists the files of the other roadmap folders this pull request owns. `git diff` against the base shows no change outside those folders.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so the `#check` comparison of binders and the one-tactic probe are empty. No headline is statable at the pins, and the docstring names all twelve.
- Record: no layer, heading or item of the README at the merge base is removed or retitled, and the 14 lines change only section numbers in citations. No id of this roadmap is dropped. No open pull request drops an id cited here, and none defines an id cited here only in an open revision, since §5.13 comes with this pull request.

Overlap check: read VirtualFundamentalClass (main), StackPointsAndResidualGerbes (main), SchemeAndStackFoundations (main, this head, and the open revisions at #2531 and #3798) and AlgebraicGromovWittenTheory (open, #1998). The only object the change touches is `chow_affine_bundle`. It is owned by SchemeAndStackFoundations (§5.13 at this head) and cited here, while homotopy invariance on algebraic spaces (3.5) and on stacks (4.3) stays this roadmap's own. Nothing else is shared that the change bears on.

Source independence: changed passages only; 5 passages compared (lines 768, 781–784, 977, 987, 2520–2521) with 2 sources (stacks-chow-spaces Lemma 27.3, stacks-chow Lemma 42.36.3), none shared, since the changed words are section numbers. The largest share is vistoli1989, 79 of about 186 locator mentions. Contents were not compared, because the change adds, removes and reorders no layer.

Research link: Layers 1–5 are the intersection theory of Vistoli 1989 and Gillet 1984 with the comparison of Edidin–Graham 1998. Layers 6–8 are the virtual class of Behrend–Fantechi 1997, with Kresch 1999's canonical rational equivalence and the deformation invariance of Li–Tian 1998. Layer 9 is the obstruction theory of spaces of maps of Behrend 1997. This rests on the README's statement of purpose and its sources.

## Not verifiable

- fulton1998 Theorem 3.3 (a), on which SchemeAndStackFoundations §5.13 also rests: settled as uncertified. Stacks Lemma 42.36.3 was read in its place.

Automatic checks set aside as false positives: the check for changes outside the folder, rerun by hand without the pull request's list of folders, lists the files of the 41 other roadmap folders that this pull request changes, all of which it owns. The tool that lists the declarations of `Suggested.lean` again read the docstring phrase "theorem with the carrier it lacks" as a declaration named `with`, so the signature listing failed and the library search ran on that name; the file declares nothing.

## Source issues

- none

## For the human reviewers

- `design/plan.json` still declares `gap:closed-substacks-of-stacks` and `gap:normal-cones-of-local-immersions`, but the README states neither as a contract. The first is 1.0 here (line 220); the second is VirtualFundamentalClass §1.5 on main.
- Two open revisions of SchemeAndStackFoundations by another author (#2531, #3798) keep `chow_affine_bundle` in §5.2 and have no §5.13. Lines 768, 977 and 2520 here now cite §5.13. Whichever of them merges after this pull request decides whether §5.13 survives.
