# Review of AnalyticNumberTheoryPartI (pull request #6292 at a7e15cf)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `17bb72a`, with the pull request's title and description read against this head. The one change, in the needs line of §2.17a, repairs the previous small correction: it now takes the quadratic character `η_{E/F}` from ClassFieldTheory §11.3 and keeps §11.1 for reciprocity; §11.3 exists at this head and states what §2.17a uses, and the residue quotient holds on the three cases computed. Accepted, with no findings: one small correction (the description's list of citations names §2.7 and not §2.17a) and two format notes carried over, one on untouched text. One licence question carried over from earlier reviews is left for a human.

## C01 — The description's list of citations names §2.7 of this roadmap and not §2.17a, which now cites ClassFieldTheory §11.3 as well

Under "Citations in other roadmaps" the description says: "AnalyticNumberTheoryPartI §2.7 (which used η undefined), ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 and FunctionFieldArithmeticPartII §10.14 identify their quadratic character with ClassFieldTheory §11.3 or FunctionFieldArithmetic §4.11." At this head two sections of this roadmap cite §11.3: §2.7 (statement and needs line, lines 1336 and 1344) and §2.17a (needs line, line 1569: "ClassFieldTheory §11.3 (the quadratic character `η_{E/F}`, as in §2.7)"). A reader who takes the list as the citations of the new section misses the second. The text that would be right: "AnalyticNumberTheoryPartI §2.7 (which used η undefined) and §2.17a (needs line only), …". The title and the opening count (57 sections in seventeen roadmaps; 38 in twelve and 19 in seven) agree with the table of new sections, and nothing else the description says of this folder is contradicted: no heading, layer or Lean declaration of it is removed or added.

## N01 — The ClassFieldTheory supplier contract does not name §11.3

Under `### From ClassFieldTheory` (line 3491), Layer 11 is described through the global Artin map only. A clause such as "§11.3 supplies the quadratic character `η_{E/F}` of a quadratic extension, which §§2.7 and 2.17a read as a ray class character" would list the section those two now consume.

## N02 — Untouched text: lines 159, 1340, 3406 and 3458 against line 165, one supplier section under two labels

ImaginaryQuadraticClassNumber's class-number section is "H2.2" in the statement of §0.7, the Check of §2.7, the paragraph on what stands before this part and the supplier contract, and "§2.2" in the needs line of §0.7. One label throughout would spare the reader the detour.

## Previous findings

- The previous review, of `17bb72a`, had no findings (no R01).
- Its C01 (§2.17a pointed to ClassFieldTheory §11.1 for `η`) — repaired: line 1569 now reads "ClassFieldTheory §11.1 (global Artin reciprocity); ClassFieldTheory §11.3 (the quadratic character `η_{E/F}`, as in §2.7)". The repair introduces no new problem in the folder; the description does not record it (C01 above).
- Its N01 (supplier contract does not name §11.3) — not repaired: line 3491's paragraph is unchanged; N01 above.
- Its N02 (H2.2 against §2.2) — not repaired, untouched text; N02 above.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.17a `L_f(1,η)=κ_E/κ_F>0` (its needs line is the changed text) | `E=ℚ(i)`, `F=ℚ` | `L(1,χ₋₄)=π/4`; `κ_E=2π·h/(w·√4)=2π/8=π/4`, `κ_ℚ=1` | true |
| B | same, real quadratic | `E=ℚ(√5)`, `F=ℚ` | `L(1,χ₅)=2·log((1+√5)/2)/√5≈0.4304`; `κ_E=2²·h·R/(w·√5)=4·0.4812/(2·2.2361)≈0.4304` | true |
| C | same, previous witness recomputed | `E=ℚ(√−3)`, `F=ℚ` | `L(1,χ₋₃)=π/(3√3)≈0.6046`; `κ_E=2π/(6√3)≈0.6046` | true |
| D | changed needs entry "§11.3 (the quadratic character `η_{E/F}`, as in §2.7)" | ClassFieldTheory §11.3 items 2 and 4 at this head, `ℚ(i)/ℚ`, prime 3 | item 2: finite-order `HeckeCharacter`, kernel of index 2; item 4: `η(ϖ₃)=χ₋₄(3)=−1`, conductor finite part `(4)`, real place since `D<0` | the section defines the character §2.17a uses |
| E | changed needs entry "§11.1 (global Artin reciprocity)" | ClassFieldTheory §11.1 | states `globalClassFormation`, `globalArtinMap` and its laws; no quadratic character | description now matches the section |

The rows of the previous review for untouched statements stand as in the previous review, of `17bb72a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.17a | ClassFieldTheory §11.1 | yes, on main and at this head | yes: the global Artin map and reciprocity, through which §11.3 item 1 reads the Galois character | entry reworded, no longer credited with `η` |
| §2.17a | ClassFieldTheory §11.3 | yes, added by this pull request | yes: `η_{E/F}` as idele class character and finite-order Hecke character (item 2), values at unramified primes (item 3), the case `F=ℚ` (item 4) | new entry; §11.3 names only §2.7 of this roadmap as a reader, so no cycle |
| §2.17a | LFunctions Layer 5 | yes, on main | yes: finite-order Hecke L-functions, whose holomorphy at 1 for a nontrivial character the argument uses | unchanged entry of the changed line |

- Change since `17bb72a`: README line 1569 only (1 insertion, 1 deletion); `Suggested.lean` has no diff against the merge base. Against the merge base the folder changed by 6 lines (lines 1336, 1344, 1569); no layer, heading or Lean declaration is removed, retitled or added.
- Passages that depend on the change: §2.17 and §2.22 (lines 1561, 1664) and bundle B4 (line 32) need §2.17a; none of them names a source for `η`, so none is made wrong.
- Seeded sample: none of the fifteen seeded targets (§§0.5, 0.6, 0.26, 0.29, 1.1, 1.2, 1.6, 2.2, 2.28, 2.36, 2.43, 3.10, 3.11, 3.26, 3.27) lies in or depends on the changed line, and the README flags no locator as unverified; no source locator was checked this round.
- Library declarations opened: none new; the changed line names no declaration.
- Cross-roadmap citations resolved: 3, the rows above; also AnalyticNumberTheoryPartI §2.1b, which the description says GrossZagierAndArithmeticHeights §6.79 cites, exists (lines 30, 50).
- The pull request's text: title and description read against the table of new sections and this folder's change. Counts recomputed: 5+1+5+6+2+1+4+5+5+3+3+3+6+3+3+1+1=57 sections in 17 roadmaps; 38 in 12 and 19 in 7. One sentence leaves out §2.17a (C01). Changes outside this folder lie only in the roadmap folders named as the pull request's own.
- Automatic checks: every check of the worker's run passed; its one note, a bare `import Mathlib`, is form and is not raised. Dependency check as run: `depcheck: 30 roadmaps, 123 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, each `declaration uses sorry`. The file is unchanged, so the headline theorems, the signatures and the one-tactic probe were not redone.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII, ExplicitNumberFields; the one object the change touches, the quadratic character of a quadratic extension, is owned by ClassFieldTheory §11.3 and cited from §§2.7 and 2.17a here; ExplicitNumberFields §0.4 takes the CM case, as §11.3 records; nothing else shared. No id this README cites is dropped by an open pull request; of the two other open pull requests that change this folder, neither conflicts in it (one conflicts with this pull request in ArakelovGeometryAndAbelianHeights, which that folder's review covers), and the description fixes no order between them.

Source independence: changed passages only: 1 passage (the needs line of §2.17a) compared with 0 sources, since it cites none; none shared; largest share not recounted (the change adds no locator); contents not compared (no layer added, removed or reordered).

Research link: §§2.6, 2.7 and 2.17a supply the Artin-conductor and `L(1,·)` inputs of Tsimerman 2018's bound on Faltings heights of CM abelian varieties (Theorem 3.2, Corollary 3.3), used for André–Oort for `A_g`; §2.48 is Lemma 4.3 of Lemke Oliver–Wang–Wood 2025 on 3-torsion in class groups. Rests on the README and on `loww2025`.

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1), the untouched locator of §2.7: a Springer book, no text held.
- Tsimerman [64], proof of Corollary 3.3, p.384, the untouched locator of §2.17a: the printed page of the published version was not read this round.
- The part of the description past the quoted length was read only for its sentences on this folder.

## Source issues

- none

## For the human reviewers

- Licence, carried over from earlier reviews: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether those pages are open archives is for a human.
