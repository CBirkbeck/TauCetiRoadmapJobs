# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `6dc83a9`: `README.md` and `Suggested.lean` are unchanged, so this round read the pull request's title and description against this head, which now includes a merge of `main` and a repair of AnticyclotomicLocalUnits. Every sentence of them that concerns this roadmap agrees with the head, and the counts they give for the whole pull request (45 gaps, 35 new units in 16 suppliers, 8 consumers, 24 READMEs, eight Lean files) were recomputed and hold. No finding, no small correction, two format notes (both carried over); nothing is left for a human to decide in this folder.

## N01 — In §0.19 the letter `L` is both the coefficient field and the Lie-algebra functor (lines 655–669)

`dim_L M`, `L(G)`, `L_H` and `L_G` stand within a few lines of one another. A different letter for one of them (say `Lie(G)`) would remove the clash. Carried over; the text is unchanged.

## N02 — Two suppliers are cited by their former labels in seven places

§F.3 (line 1876), the construction of §4.3 (lines 2091, 2093), the Layer 4 Dependencies (line 2329) and the supplier contracts (lines 4599, 4656, 4758) write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1", while the `*Needs:*` lines of §§F.2–F.4, 4.0 and 4.3 write "ImaginaryQuadraticClassNumber §§3.1–3.2" and "Tau Ceti's module towers". Both forms resolve, so nothing is broken; one form throughout would read more easily. Carried over; the text is unchanged.

## Questions for the author

- §F.9 asks for ordinary control at every `k ≥ 2` and finite freeness at `p = 2` by the route of §F.5, whose upper bound rests on Hida 1988 and Wiles 1988, §1.4. Do those sources cover `p = 2` at level divisible by `4` over every totally real field? Both are behind paywalls and I could not read them. (Carried over; the text is unchanged.)

## Deferred findings

- D04 — stands

## Previous findings

The previous report, of `6dc83a9`, has no finding and no small correction.

- N01 — not repaired: §0.19 still writes `dim_L M` beside `L(G)`, `L_H` and `L_G`. Written again above as a format note.
- N02 — not repaired: the seven places still write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1". Written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §0.18, torsion-freeness is necessary (the description: CompletedCohomologyAndLocalGlobalCompatibilityPartII cites §0.18) | `H=ℤ/2=⟨h⟩`, `k=𝔽₂` and `k=𝔽₃` | `(1−h)(1+h)=1−h²=0`; over `𝔽₂`, `(1+h)²=2+2h=0` with `1+h≠0`; over `𝔽₃` both factors have coefficients `±1≠0` | Holds: zero divisors exist exactly as the Check says |
| §0.18, no element of order `p` is not enough | `H=ℤ₃×ℤ/2`, `e=(1+g)/2` | `e²=(1+2g+g²)/4=(2+2g)/4=e`; `e≠0,1`; `e(1−e)=0` | Holds: not a domain though `2` is a unit and no 3-torsion |
| §0.16, first Check (the description: ModpRepresentationsOfGL2OverLocalFields cites §0.16) | `R=ℤ_p[[T]]`, `M=R/(p,T)` | Koszul on `p,T`: `Ext⁰=Ext¹=0`, `Ext²=𝔽_p`, grade 2; `gr M=𝔽_p` over `𝔽_p[P,T]`, grade 2 | Holds: `2=2` |
| The description: "§F.9 follows §F.5 with §§F.7 and F.8 unused" and "comes before OrdinaryAutomorphicFormsAndModularityLifting" | headings and merge order at this head | §F.5 at line 2547, §F.9 at 2604, §F.6 in Layer 7 (4054), no §F.7 or §F.8; positions 32 and 185 | Agrees |

The diff changes no statement: the rows for the other statements of this folder stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | — | — | — | no section of this README changed since `6dc83a9`, so no new citation |

- Source locators checked against the text: 0 this round. No README passage changed, so no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: none new; the one Lean line the pull request changes in this folder (`continuous_subtypeVal` in `canonicalSet`) elaborates at the pin.
- Cross-roadmap citations resolved, at this head (after the merge of `main`): ModpRepresentationsOfGL2OverLocalFields cites §§0.16, 0.17; CompletedCohomologyAndLocalGlobalCompatibilityPartII §0.18 (four places); ArithmeticLocallySymmetricSpacesPartII §§0.19, 1.15; IntegralIwasawaTheoryPartII and PadicFamilies §5.15 cite §F.9.
- Record against the merge base (`72435ad`): no heading removed or retitled; six added; no Lean declaration removed, added or restated; 158 insertions and 2 deletions. The folder is byte-identical to `6dc83a9`.
- Automatic checks: all passed. Dependency check output: `depcheck: 29 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 `sorry` warnings and nothing else. The two definitions flagged as having lost section binders (`canonicalSet`, `saturatedSet`) are unchanged since the reviews that compared them with the README.
- Pull request text, recomputed at this head: gap tokens removed against the merge base 12+2+13+1+3+4+8+2 = 45, in 8 consumer READMEs (the title, "45 gap declarations", "8 consumer roadmaps"); each of the 35 ids of the table of new units opens exactly one unit at the head and none at the merge base, in 16 suppliers; the diff has 24 READMEs and eight Lean files, the eight the description lists; this folder's row, the sentence on `continuous_subtypeVal`, and the sentences on §§0.18 and F.9 agree with the head. #4856 and #5314 are open and #4811 is on `main`, as the description says. The count "fourteen existing sentences of suppliers" lies in other folders and was not recounted here; the description is longer than the quoted part, and what follows the cut was not read this round.
- Changes outside the pull request's own folders: none (the diff against the merge base touches 24 roadmap folders, all named as the pull request's own).

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and PadicFamilies (the closest-roadmap lists); nothing newly shared. The Ore-domain rank on `O[[U]]` is shared with CompletedCohomologyPartII §F.5 (D04), which does not cite §1.15. The one other open pull request that changes this folder merges cleanly with this one. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one: the second to merge renumbers its addition and its citations; this folder does not cite §SR.5.4.

Source independence: changed passages only. 0 passages compared with 0 sources: the folder did not change since `6dc83a9`; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: §§0.16–0.19 and 1.15 are Auslander-regularity, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013) and Breuil–Herzig–Hu–Morra–Schraen (2023). §F.9 is the Hilbert Hida families of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018). Rests on the README's sources and the texts read.

## Not verifiable

- Hida, Ann. of Math. 128 (1988), and Wiles, Invent. Math. 94 (1988), §1.4, for control at `p = 2`: paywalled; no legal copy found (see the question above).
- The existence of the open uniform subgroup of step 2 of §0.19 is asserted, not proved, in the proof of Ardakov–Wadsley's Theorem A; the README says it rests on that source.

## Source issues

- none

## For the human reviewers

- none
