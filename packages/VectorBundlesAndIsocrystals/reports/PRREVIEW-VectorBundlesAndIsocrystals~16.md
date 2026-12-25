# Review of VectorBundlesAndIsocrystals (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 52 changed lines since `70f8b4d`. None of them is the pull request's own text: they are the generated `STATUS.md` and `PROGRESS.md` and the line `core = true` of `metadata.toml`, all brought in by merging `main`; `README.md` and `Suggested.lean` are identical to the head the previous review read. The previous report had no finding, and none arises: the build, the dependency check and the section check pass at this head. Two format notes are carried over, neither blocking; nothing is left for a human beyond the final approval.

## N01 — In *Bounded period targets of BC maps* (line 1648), "the content is that one N serves every `Λ`" undersells the statement

Carried from the previous review, text unchanged. Uniformity over the elements of a single `W(Λ)` is already the point at `Λ = C`, where the unit's third Check (a source that is not BC) fails. "one N serves every element of every `W(Λ)`" would say what is meant.

## N02 — The third bullet of *Countable inverse systems of BC objects* (line 1632) says "the left heart", while LocallyAnalyticDistributions §0.0 constructs two

Carried from the previous review, text unchanged. §0.0 builds a nonseparated and a Hausdorff left heart. All terms here are Fréchet and `ker δ_Λ` is closed, so the statement holds in both; "in either left heart" would remove the choice.

## Previous findings

The previous report had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 — not repaired: line 1648 still reads "the content is that one N serves every `Λ`". Written again as N01.
- N02 — not repaired: line 1632 still reads "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces". Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `dieudonneManinEqualChar` (the Layer 1 statement the merged status text reports on: slope uniqueness proved, existence open) | `V = 0`; rank 1 with `Φ = π^s·σ`, `s = 0` and `s = −2`; `p = 2`, `f = 1` | `V = 0`: 0 blocks, slope multiset `∅` on both sides. Rank 1: one block, rank 1, exponent `s`; `gcd(|s|,1) = 1` also at `s = 0`; slopes `{0}`, `{−2}`, the same for every basis | consistent with the README item; the statement is unchanged since the merge base | none |
| `metadata.toml`, `core = true` | the roadmap's subject against the core areas | topic `math.NT`; builds isocrystals and vector bundles on the Fargues–Fontaine curve: number theory and arithmetic geometry | key correct; the line is `main`'s, not the pull request's | none |
| Description's entry for this roadmap, "0 → 8, 1 → 3, 2 → 4, 3 → 3, 4 → 3, 6 → 7 … §§5.1–5.2" | numbered `###` sections per layer at this head | Layer 0: 8; 1: 3; 2: 4; 3: 3; 4: 3; 5: 2; 6: 7; *Slope-dependent cohomology vanishing* stands in Layer 5 (line 1175); §6.7 exists (line 2033) | the entry agrees with the head | none |
| *VS Hom vanishing from torsion period modules*, *Needs:* line (1558), against the merged `main` | the cited headings at this head | PadicHodgeTheory §§0.2, 0.3, 0.4, 0.5 and 2.2 present; LocallyAnalyticDistributions §§0.0 and 0.2 present | citations still resolve after the merge | none |

The rows for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no section changed since `70f8b4d`) | PadicHodgeTheory §§0.2–0.5 and 2.2, rechecked after the merge | yes, at this head | yes, as in the previous review | the cited sections keep their ids and headings after the merge |

- Changed passages: `README.md` and `Suggested.lean` have an empty diff against `70f8b4d`; the 52 lines are `STATUS.md` (42), `PROGRESS.md` (9) and `metadata.toml` (1), none of which the pull request changes against its merge base (there the folder differs in `README.md` only, 138 insertions and 108 deletions).
- Source locators checked against the text: 0 new; no changed line carries one. None of the fifteen sampled sections lies in a changed passage.
- Library declarations opened at the pin: the carriers of `dieudonneManinEqualChar` in `Suggested.lean` (`CyclicSlopeDecomposition`, `coefficientFrobenius`, both defined in the file with real bodies).
- Record: 7 layers at the merge base and at the head, none removed or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 131 roadmaps, 635 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged, so the one-tactic probe was not rerun.
- Changes outside the folder: 106 files against the merge base: 105 are a `README.md` or `Suggested.lean` of a roadmap folder the pull request lists as its own, and one is the pull request's fingerprint-change record.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory; nothing shared: the change since the previous review adds no object. One other open pull request changes this roadmap and merges cleanly with this head.

Source independence: changed passages only. 0 passages compared: the lines changed since the previous review are generated status text and one metadata key, and no README or docstring prose changed. Largest share FS, 43 of 156 linked locators, as before. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018); Layer 5's classical category is that of Colmez–Nizioł. This rests on the README's summary and references and on FS Ch. II.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the fingerprint report could not be made for this head, so the record's classifications of this roadmap's sections were not checked.
- The merged `STATUS.md` and `PROGRESS.md` name library declarations of a Tau Ceti later than the pin (for example the Witt comparison of Layer 1), which the pinned library does not have; they are generated text from `main` and were not checked.
- Colmez's Lemme 7.10 (reference [10] of Colmez–Nizioł) and the FS, CS and Ked printed pages in untouched text: as in the previous review.

## Source issues

- none

## For the human reviewers

- none
