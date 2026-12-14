# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at 5a55bde)

**Verdict:** accepted

**Summary.** An incremental re-review of the 35 lines changed since `3d2f4bb`: they are the generated `PROGRESS.md` and `STATUS.md`, which arrived with the merge of `main`; `README.md` and `Suggested.lean` are unchanged, and so is every statement. The merge changed three suppliers this README cites, none in a section it cites, and the grade statements of §F.1 that the new progress entry describes were recomputed and hold. No finding, no small correction, two format notes (both carried over); nothing is left for a human to decide in this folder.

## N01 — In §0.19 the letter `L` is both the coefficient field and the Lie-algebra functor (lines 655–669)

`dim_L M`, `L(G)`, `L_H` and `L_G` stand within a few lines of one another. A different letter for one of them (say `Lie(G)`) would remove the clash. Carried over; the text is unchanged.

## N02 — Two suppliers are cited by their former labels in seven places

§F.3 (line 1876), the construction of §4.3 (lines 2091, 2093), the Layer 4 Dependencies (line 2329) and the supplier contracts (lines 4599, 4656, 4758) write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1", while the `*Needs:*` lines of §§F.2–F.4, 4.0 and 4.3 write "ImaginaryQuadraticClassNumber §§3.1–3.2" and "Tau Ceti's module towers". Both forms resolve, so nothing is broken; one form throughout would read more easily. Carried over; the text is unchanged.

## Questions for the author

- §F.9 asks for ordinary control at every `k ≥ 2` and finite freeness at `p = 2` by the route of §F.5, whose upper bound rests on Hida 1988 and Wiles 1988, §1.4. Do those sources cover `p = 2` at level divisible by `4` over every totally real field? Both are behind paywalls and I could not read them. (Carried over; the text is unchanged.)

## Deferred findings

- D04 — stands

## Previous findings

The previous report, of `3d2f4bb`, has no finding and no small correction.

- N01 — not repaired: §0.19 still writes `dim_L M` beside `L(G)`, `L_H` and `L_G`. Written again above as a format note.
- N02 — not repaired: the seven places still write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1". Written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.1, coefficient shift `j_{O[[U]]}(M)=j_{k[[U]]}(M)+1` for finite `k[[U]]`-modules (described by the new progress entry) | `U=1`, `M=k`; `U=ℤ_p`, `M=k` trivial | `U=1`: `Hom_O(k,O)=0`, `Ext¹_O(k,O)=k`, so `1`; `j_k(k)=0`. `U=ℤ_p`: `k=O[[T]]/(ϖ,T)` gives `2`; over `k[[T]]`, `1` | Holds: `1=0+1`, `2=1+1` |
| §F.1, grade of the zero module is infinity (the Check of §F.1, quoted by the new progress entry) | `M=0`; `M=O[[T]]/(T)` over `O[[T]]` | `M=0`: every `Ext` vanishes, grade `⊤`, and `⊤=⊤+1` in `ℕ∞` agrees with the shift. `O[[T]]/(T)`: `Hom=0`, `Ext¹=O≠0`, grade `1` | Holds; grade zero for `0` would make the shift read `0=0+1` at `M=0` |
| §F.1, grade along a short exact sequence (the inequality the progress entry attributes to the library, beyond the pin) | `0→k[[T]]→k[[T]]→k→0`, multiplication by `T` | grades `0, 0, 1`; `min(0,1)=0≤0` | Consistent with §F.1; not a statement of this README |

The diff changes no statement: the rows for the other statements of this folder stand as in the previous review, of `3d2f4bb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §F.5 (line 2569), untouched | PadicFamilies §§5.9a–5.10 | yes, at this head (`### 5.9a`, `### 5.10`) | yes, as before | the merge changed PadicFamilies in Layer 4, its Dependencies and §5.15 only |
| line 1921 and supplier contracts (line 4550), untouched | SelmerIwasawaCohomology §§2.7–2.10, 2.12, 3.15 | yes, at this head | yes, as before | the merge changed §§3.22, 3.23, 4.30 and contract lines only |
| none changed | — | — | — | no section of this README changed, so no new citation |

- Source locators checked against the text: 0 this round. No README passage changed, so no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: the pinned Tau Ceti (`f98bd9c`) has no `RingTheory/Grade` module; the grade the new progress entry reports is at `5979d7e`, later than the pin, so §F.1 owes no record line at this pin.
- Cross-roadmap citations resolved: the citations of the three suppliers the merge changed (AdelicImagesAndModularCurves, PadicFamilies, SelmerIwasawaCohomology); the consumers of §F.9 (PadicFamilies §5.15, IntegralIwasawaTheoryPartII) still cite it for what it states; the citation search finds no citation or Lean name of this README missing.
- Record against the merge base: no heading removed or retitled; six added; no Lean declaration removed, added or restated. `README.md` and `Suggested.lean` are byte-identical to `3d2f4bb`.
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 `sorry` warnings and nothing else.
- Pull request text: every sentence naming this roadmap (§0.18 as a citation target, the row §§0.16–0.19, 1.15, F.9 with its consumers, §§F.7 and F.8 unused, the one changed Lean line `continuous_subtypeVal`) agrees with this head. The diff has 24 READMEs, as stated. "Six Lean files" counts a commit made after this head, in ArithmeticKTheoryPartII only; this head has five.
- Changes outside the pull request's own folders: none (the diff against `main` touches 24 roadmap folders, all named as the pull request's own).

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and PadicFamilies (the closest-roadmap lists) for what the merge changed in them; nothing newly shared. The Ore-domain rank on `O[[U]]` is shared with CompletedCohomologyPartII §F.5 (D04), which is unchanged. The one other open pull request that changes this folder merges cleanly with this one. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one: the second to merge renumbers its addition and its citations; this folder does not cite §SR.5.4.

Source independence: changed passages only. 0 passages compared with 0 sources: the changed lines are the generated progress and status files, with no source wording and no README text; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: §§0.16–0.19 and 1.15 are Auslander-regularity, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013) and Breuil–Herzig–Hu–Morra–Schraen (2023). §F.9 is the Hilbert Hida families of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018). Rests on the README's sources and the texts read.

## Not verifiable

- Hida, Ann. of Math. 128 (1988), and Wiles, Invent. Math. 94 (1988), §1.4, for control at `p = 2`: paywalled; no legal copy found (see the question above).
- The existence of the open uniform subgroup of step 2 of §0.19 is asserted, not proved, in the proof of Ardakov–Wadsley's Theorem A; the README says it rests on that source.

## Source issues

- none

## For the human reviewers

- none
