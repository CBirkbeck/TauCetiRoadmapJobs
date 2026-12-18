# Review of AnalyticNumberTheoryPartI (pull request #7026 at 5b7969e)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `4bedce6`, so this round read the pull request's title and description against the head and re-resolved what §2.7, the one passage the pull request changes here, cites. The description's row for this roadmap, its commit count and its shared-folder line all agree with the head; the changes the branch gained since `4bedce6` lie in four other folders, are each described, and leave ClassFieldTheory §§11.1, 11.3 and 13.1 as §2.7 uses them. No findings: accepted, with one small correction and one format note carried from the previous review (both on untouched text, neither blocking), and nothing left for a human to decide.

## C01 — Untouched text: two places still write `f_η=D_(E/F)` for what §2.7 now calls the finite part of the conductor

§2.7 says that the conductor of `η` has finite part `D_(E/F)` and an infinite part. The ClassFieldTheory supplier contract (README line 3493, "for quadratic `E/F`, `f_η=D_(E/F)`") and the *Needs:* line of §2.31 (line 1801, "the quadratic conductor `f_η=D_(E/F)`") still equate the conductor with `D_(E/F)`. A reader who takes `f_η` there for the conductor of ClassFieldTheory §13.1, which carries the real places, gets a false equation: for `ℚ(i)/ℚ` that conductor is `(4)·∞` while `D=(4)`. Writing "the finite part `f_η` of the conductor of `η` is `D_(E/F)`" in both places would match §2.7 and §2.22. This is for a separate pull request; a repair of this review leaves it alone.

## N01 — Untouched text: the ClassFieldTheory supplier contract (line 3493) does not name §11.3, which §§2.7, 2.17a and 2.22 cite for `η_{E/F}`

## Previous findings

- The previous report (of `4bedce6`) had no findings; its C01 and N01 concern text this pull request does not touch and are carried above unchanged.

## Verified sound

| statement | instances | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.7 conductor clause (cited text; recomputed on a new instance) | `F=ℚ`, `E=ℚ(√−3)` | `D=(3)`; `(ℤ/3)ˣ/{±1}=1`, so no nontrivial character of modulus `(3)` without `∞`; `χ₋₃(−1)=−1`; conductor `(3)·∞`; the real place of `ℚ` becomes complex | true as worded | none |
| §2.7 factorization | `ℚ(√−3)/ℚ`: `p=3, 7, 2` | `ζ_E`: `1−T`, `(1−T)²`, `1−T²`; `ζ·L`: `(1−T)·1`, `(1−T)(1−T)` (`χ₋₃(7)=+1`), `(1−T)(1+T)` (`χ₋₃(2)=−1`) | agree | none |
| ClassFieldTheory §11.3, closing paragraph on §2.7 | same field | "conductor has finite part the relative discriminant": `(3)=D` | agrees with §2.7 | none |
| Contract line `f_η=D_(E/F)` (C01) | `ℚ(i)/ℚ` | finite part `(4)=D`; §13.1 conductor `(4)·∞≠(4)` | true as finite part only | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `4bedce6`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | ClassFieldTheory §11.3 | yes, at this head | yes: `η_{E/F}` as idele class and ray class character; its closing paragraph describes §2.7 in the words of the new clause | not touched since `4bedce6` |
| §2.7 | ClassFieldTheory §11.1 | yes | yes: the global Artin map for the Artin–Hecke reading | not touched since `4bedce6` |
| §2.7 | ClassFieldTheory §13.1 | yes | yes: conductor–discriminant, the finite conductor of the route | not touched since `4bedce6` |
| §2.7 | GlobalNumberFields Layer 9 | yes (Completed) | yes: Hecke characters and their conductors | unchanged |

- Change since `4bedce6`: 0 lines in this folder. Outside it, four commits change ArithmeticGaloisRepresentations, ClassFieldTheory (§7.2, its *Needs:* line and its Tau Ceti table row only), FactorRigidity and NeronModelsAndSemistableAbelianVarieties; none touches a section this README cites in §2.7.
- Pull request text against the head: 16 commits on the branch, the twelve cherry-picked repairs and four made here, each of the four described in its own paragraph; the table row "AnalyticNumberTheoryPartI, §2.7" is the folder's whole change (4 lines, 2 in, 2 out, no heading, layer or Lean declaration added or removed); ten READMEs changed, as "the 10 changed READMEs" says; the shared-folder line for this folder names the three other open pull requests that change it. No sentence about this folder is contradicted by the head and no change to it is left unstated.
- Record: 4 layers at the merge base, none removed or retitled; §2.7 keeps its id and subject.
- Source locators: none added or altered; no target of the seeded sample (§§0.17, 0.22, 0.26, 0.34, 1.9, 2.3a, 2.8, 2.22a, 2.25, 2.32, 2.39, 3.27, 3.31, 3.37, 3.38) lies in a changed passage, so none was due.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AnalyticNumberTheoryPartI/Suggested.lean` exits 0 with 63 warnings, all `declaration uses 'sorry'`.
- Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass for this folder (one form note, bare `import Mathlib`, needs no remark). No file changes outside the pull request's ten listed folders. A trial merge of this head with `main` is clean.

Overlap check: read ZerosOfLFunctions, SieveMethodsAndPrimePatterns, RieszSumsOverPrimesAndExceptionalZeros (on `main`) and ExplicitNumberFields as the previous review did; nothing changed in this folder since, so nothing shared: the conductor of `η_{E/F}` is owned by ClassFieldTheory (§§11.3, 13.1) and consumed here. No open pull request drops an id this README cites, and none conflicts in this folder.

Source independence: changed passages only; no passage changed since `4bedce6`, so none was compared; the pull request's two changed sentences of §2.7 were compared with ClassFieldTheory §§11.3 and 13.1 in the previous review, none shared beyond notation; Neukirch [98] could not be read; contents not compared (no layer added, removed or reordered).

Research link: §2.7's factorization gives `L(1,η)=κ_E/κ_F` (§2.17a), the quadratic case of the lower bound on `L(1,ρ)` used by Tsimerman (2018) in the proof of André–Oort for `A_g`; rests on the README's §§2.17a, 2.22 and its source `tsimerman2018`.

Scope: mainstream mathematics — a correction a review asked for, adding no section, target or source; §2.7 is the Artin factorization of a quadratic Dedekind zeta function (Neukirch, Algebraic Number Theory, Springer 1999, as the README cites it; venue not re-read, the text being unreadable here).

## Not verifiable

- Neukirch [98], Chapter VII §10, Definition (10.1) and the corollary on `ζ_L` (cited by §2.7, locator unchanged by this pull request): no legal copy in the sources cache or among the operator's local texts.

Automatic checks set aside as false positives: a rerun of the checks reports the pull request's nine other roadmap folders as changes outside this folder; they are the pull request's own folders, each with a review of its own, so this protects nothing here.

## Source issues

- none

## For the human reviewers

- none
