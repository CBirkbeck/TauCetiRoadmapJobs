# Review of DimensionModulesAndDefinableSubspaces (pull request #7645 at 36ba0f3)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review, the reversed inequality in the overview's definition of strictness, is repaired, and the overview now agrees with §2.1 and with `CalculusData.IsStrict`. The description's copy of the same sentence is repaired too, and the previous remark on the §7.2 locator is withdrawn because it was mistaken. There is one small correction (the repaired sentence now sits very close to the source's own wording) and no format note; nothing new is left for a human to decide.

## C01 — The repaired overview sentence now reads almost word for word as the source's docstring for the same axiom.

In `TauCetiRoadmap/DimensionModulesAndDefinableSubspaces/README.md`, line 3, the overview says a calculus is strict “when an object contained in another of no greater value equals it”. The docstring of the strictness field in LSABC26, `src/New/Foundations/RankModule/Defs.lean` (line 133 of that file), shares nine consecutive words with it and differs only in its last three. The statement is a dozen words and its content is forced, so this does not block, and the word “greater” is exactly what the previous review asked for; but the roadmap's text should be its own. A wording that follows §2.1 would do, for instance: “A calculus is *strict* when A ≤ A′ and val A′ ≤ val A force A = A′.” The description's sentence (“an object below another of no greater value equals it”) is already further from the source and needs no change.

## Previous findings

- R01 — repaired: line 3 now reads “A calculus is *strict* when an object contained in another of no greater value equals it”, which is §2.1's condition (1 ∈ hom(A, A′) and val A′ ≤ val A imply A = A′).
- C01 — repaired: the description now says “an object below another of no greater value equals it”.
- C02 — not repaired: the passage is unchanged, and rightly so. The remark was mistaken: LSABC26, `src/New/Foundations/RankModule/Hom.lean` line 152, declares `Reduction.app_pow` (a reduction commutes with powers). It is withdrawn; nothing is asked.

## Verified sound

| statement | instances tried | left side or constructed value | right side or required value | result; change |
|---|---|---|---|---|
| Overview strictness (line 3, changed) | field calculus, 0 ⊂ K | val K = 1 ≤ 0 = val 0 is false | hypothesis fails, no equality forced | the model is strict; agrees with §2.1 |
| Overview strictness (line 3, changed) | two-object calculus, a ≤ b, val a = val b = 0 | val b = 0 ≤ 0 = val a holds, a ≠ b | equality would be required | not strict, as §2.1's Check says |
| Overview strictness against Lean | `CalculusData.IsStrict.eq_of_one_mem_homSet` | `1 ∈ homSet A A'`, `value A' ≤ value A` | `A = A'` | same direction as line 3 and §2.1 (README line 158) |
| Overview strictness, consequence | A < A′ in a strict calculus | val A′ ≤ val A would give A = A′ | so val A < val A′ | strict increase of val, as §4.1(a) uses |
| §7.2 locator (previous C02) | `Reduction.app_pow` | declared in `Hom.lean` line 152, inside `namespace Reduction` | README cites it under RM/Hom.lean | locator holds; remark withdrawn |

The rows of the previous review for untouched statements stand as in the previous review, of `e84eda9`.

- Change read: one word of one sentence of the overview (line 3); no section, target, source, `*Needs:*` line or Lean declaration changed, and no file outside the folder.
- Source locators checked against the text: 2 (the strictness field in LSABC26 `Defs.lean`; `Reduction`, `dist_app_le`, `continuous_app`, `dist_app_infComap` and `app_pow` in `Hom.lean`).
- Cross-roadmap citations: the changed sentence cites no other roadmap, so there is no citation table in this round; the previous review's table stands.
- Automatic checks: all passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check; no fingerprint change to classify; `core = true` is present.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else (lines 173, 212, 309, 323, 390); the file is unchanged since `e84eda9`.
- Pull request's text: title and description read against this head; they state that the pull request adds the roadmap and name its four suppliers; no sentence contradicts the head.

Dependency check output:

```text
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DimensionModulesAndDefinableSubspacesPartII, LatticeSystemsAtAPlaceAndIntegralStructures, LogVolumesOfLabelledMatricesAndTheirModelsPartII, ContinuousRankLatticesAndFiltrationsPartIII and ContinuousRankLatticesAndFiltrationsPartIV in the previous review, of `e84eda9`; the lists are the same at this head and the change touches no owned object: calculi, points and labelled formulas are owned here, relative-rank metric theory by Part III, filtration extensions by Part IV; nothing shared.

Source independence: changed passages only — 1 passage compared with 1 source (LSABC26); nine consecutive words shared with a docstring of `Defs.lean`, a forced statement of a dozen words (C01, not blocking). Largest share LSABC26, 28 of 29 source-citation groups, as in the previous review; the arrangement was not compared again, since no layer was added, removed or reordered.

Research link: LSABC26's Premodule and Hom introductions place these constructions in the Gaussian and log-volume models used in its arithmetic proofs. Hanfeng Li (2021), introduction and Definition 2.2, connects the Sylvester-rank comparison to operator algebras and L²-invariants. The four headline constructions themselves are carried by LSABC26, not asserted to occur in Li21.

Scope: in scope by a maintainers' decision — the explicit decision admitting this roadmap settles its use of unrefereed LSABC26. Its targets are algebra, starting from native matrices and submodules. Source authors/owners Sernau, Alpöge and Li do not match contributor CBirkbeck. Li's comparator is published in J. Lond. Math. Soc. (2) 103 (2021), 222–249, verified from its [arXiv publication record](https://arxiv.org/abs/1901.07158); it does not carry the headlines.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
