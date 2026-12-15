# Review of AnalyticNumberTheoryPartI (pull request #6292 at 559db08)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a7e15cf`, in which the pull request's title and description were read against this head. The folder is unchanged; the description now names §2.17a beside §2.7 among the sections that cite ClassFieldTheory §11.3, which repairs the previous small correction, and its title and counts (62 sections in seventeen roadmaps; 38 in twelve and 24 in eight) agree with its table of new sections. Accepted, with no findings and no small corrections; two format notes are carried over, one on untouched text. One licence question carried over from earlier reviews is left for a human.

## N01 — The ClassFieldTheory supplier contract does not name §11.3

Under `### From ClassFieldTheory` (line 3491), Layer 11 is described through the global Artin map only. A clause such as "§11.3 supplies the quadratic character `η_{E/F}` of a quadratic extension, which §§2.7 and 2.17a read as a ray class character" would list the section those two now consume.

## N02 — Untouched text: lines 159, 1340, 3406 and 3458 against line 165, one supplier section under two labels

ImaginaryQuadraticClassNumber's class-number section is "H2.2" in the statement of §0.7, the Check of §2.7, the paragraph on what stands before this part and the supplier contract, and "§2.2" in the needs line of §0.7. One label throughout would spare the reader the detour.

## Previous findings

- The previous review, of `a7e15cf`, had no findings (no R01).
- Its C01 (the description's list of citations left out §2.17a) — repaired: the description now reads "AnalyticNumberTheoryPartI §2.7 (which used η undefined) and §2.17a (needs line only), … identify their quadratic character with ClassFieldTheory §11.3". The repair introduces no new problem.
- Its N01 (supplier contract does not name §11.3) — not repaired: the paragraph at line 3491 is unchanged; N01 above.
- Its N02 (H2.2 against §2.2) — not repaired, untouched text; N02 above.

## Verified sound

| # | Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- | --- |
| A | §2.17a `L_f(1,η)=κ_E/κ_F>0`, which the description's repaired sentence names | `E=ℚ(√−7)`, `F=ℚ` | partial sum of `Σχ₋₇(n)/n` to `2·10⁶`: 1.1874109; `κ_E=2π·h/(w·√7)=π/√7=1.1874104`, `κ_ℚ=1` | true |
| B | the description's "§2.7 … and §2.17a … identify their quadratic character with ClassFieldTheory §11.3" | README lines 1336, 1344, 1569; ClassFieldTheory §11.3 at this head | §2.7 cites §11.3 in statement and needs line; §2.17a in its needs line only; §11.3 defines `η_{E/F}` as Galois and idele class character | the sentence is true |
| C | the description's counts | its table of new sections | 14+1+5+6+2+1+4+5+5+3+3+3+2+3+3+1+1=62 in 17 roadmaps; definitions 5+1+5+6+2+1+4+5+5+2+1+1=38 in 12; route 9+1+2+3+2+3+3+1=24 in 8 | title and opening agree |

The rows of the previous review for untouched statements stand as in the previous review, of `a7e15cf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | ClassFieldTheory §11.3 | yes, added by this pull request, unchanged since `a7e15cf` | yes: `η_{E/F}` as an idele class character of finite order, kernel of index two | part of the folder's change against the base |
| §2.17a | ClassFieldTheory §11.1 | yes, on main and at this head | yes: the global Artin map and reciprocity | unchanged since `a7e15cf` |
| §2.17a | ClassFieldTheory §11.3 | yes, added by this pull request | yes: the quadratic character `η_{E/F}` | unchanged since `a7e15cf` |

- Change since `a7e15cf`: none in the folder (0 insertions, 0 deletions). Against the merge base the folder changes by 6 lines of the README (lines 1336, 1344, 1569); no layer, heading or Lean declaration is removed, retitled or added, and `Suggested.lean` has no diff.
- Files changed outside the folder since `a7e15cf` lie in six roadmap folders that are the pull request's own (AbelianSchemesAndArithmeticModuli, ArakelovGeometryAndAbelianHeights, ClassicalAdicEtaleCohomology, ClassicalAdicEtaleCohomologyPartII, PELModuliPartII, ShimuraCompactifications); none is cited by this folder's changed lines, and ClassFieldTheory and GrossZagierAndArithmeticHeights are unchanged since `a7e15cf`.
- Seeded sample: none of the fifteen seeded targets (§§0.1, 0.13, 0.21, 0.22, 0.26, 2.1, 2.4, 2.12, 2.22, 2.22a, 2.41, 3.8, 3.36, 3.41, 3.42) lies in or depends on a changed passage, there being none; the README flags no locator as unverified; no source locator was checked this round.
- Library declarations opened: none; no changed line names one.
- Cross-roadmap citations resolved: 3, the rows above; also AnalyticNumberTheoryPartI §2.1b, which the description says GrossZagierAndArithmeticHeights §6.79 cites, exists here (lines 30, 50) and is cited there.
- The pull request's text: the title and the whole description as it stands on the pull request were read against this folder's change. Every sentence about this folder holds: the citation list (row B), the counts (row C), and the shared-folder line, which names the two other open pull requests that change this folder. It reports no removed section, headline or declaration of this folder, and there is none.
- Automatic checks: every check of the worker's run passed; its one note, a bare `import Mathlib`, is form and is not raised. Dependency check as run: `depcheck: 34 roadmaps, 131 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 63 warnings, each `declaration uses sorry`. The file is unchanged, so the headline theorems, the signatures and the one-tactic probe were not redone.

Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, ZerosOfLFunctions, SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartII, ExplicitNumberFields; the one object the folder's change touches, the quadratic character of a quadratic extension, is owned by ClassFieldTheory §11.3 and cited from §§2.7 and 2.17a here; nothing else shared. No id this README cites is dropped by an open pull request; of the two other open pull requests that change this folder, neither conflicts in it (one conflicts with this pull request in ArakelovGeometryAndAbelianHeights, which that folder's review covers), and the description says that no order is fixed between them.

Source independence: changed passages only: 0 passages compared with 0 sources, since the folder did not change; none shared; largest share not recounted (no locator added); contents not compared (no layer added, removed or reordered).

Research link: §§2.6, 2.7 and 2.17a supply the Artin-conductor and `L(1,·)` inputs of Tsimerman 2018's bound on Faltings heights of CM abelian varieties (Theorem 3.2, Corollary 3.3), used for André–Oort for `A_g`; §2.48 is Lemma 4.3 of Lemke Oliver–Wang–Wood 2025 on 3-torsion in class groups. Rests on the README and on `loww2025`.

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1), the untouched locator of §2.7: a Springer book, no text held.
- Tsimerman [64], proof of Corollary 3.3, p.384, the untouched locator of §2.17a: the printed page of the published version was not read this round.
- The description's sentences on the other roadmap folders were read for what they say of this folder only; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- Licence, carried over from earlier reviews: Bach [121] and Belabas–Diaz y Diaz–Friedman [122] (Math. Comp., cited by §2.42a) and Jutila [R97] (Math. Scand., cited by §1.7) are cited by publisher locator with no text held; whether those pages are open archives is for a human.
