# Review of NoncommutativeAndEquivariantIwasawa (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `5a55bde`: `README.md` and `Suggested.lean` are unchanged, so this round read the pull request's title and description against this head. Every sentence of them that concerns this roadmap agrees with the head, and the counts they give for the whole pull request (45 gaps, 35 new units in 16 suppliers, 8 consumers, 24 READMEs, eight Lean files) were recomputed and hold. No finding, no small correction, two format notes (both carried over); nothing is left for a human to decide in this folder.

## N01 — In §0.19 the letter `L` is both the coefficient field and the Lie-algebra functor (lines 655–669)

`dim_L M`, `L(G)`, `L_H` and `L_G` stand within a few lines of one another. A different letter for one of them (say `Lie(G)`) would remove the clash. Carried over; the text is unchanged.

## N02 — Two suppliers are cited by their former labels in seven places

§F.3 (line 1876), the construction of §4.3 (lines 2091, 2093), the Layer 4 Dependencies (line 2329) and the supplier contracts (lines 4599, 4656, 4758) write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1", while the `*Needs:*` lines of §§F.2–F.4, 4.0 and 4.3 write "ImaginaryQuadraticClassNumber §§3.1–3.2" and "Tau Ceti's module towers". Both forms resolve, so nothing is broken; one form throughout would read more easily. Carried over; the text is unchanged.

## Questions for the author

- §F.9 asks for ordinary control at every `k ≥ 2` and finite freeness at `p = 2` by the route of §F.5, whose upper bound rests on Hida 1988 and Wiles 1988, §1.4. Do those sources cover `p = 2` at level divisible by `4` over every totally real field? Both are behind paywalls and I could not read them. (Carried over; the text is unchanged.)

## Deferred findings

- D04 — stands

## Previous findings

The previous report, of `5a55bde`, has no finding and no small correction.

- N01 — not repaired: §0.19 still writes `dim_L M` beside `L(G)`, `L_H` and `L_G`. Written again above as a format note.
- N02 — not repaired: the seven places still write "H3.1", "H3.2" and "DerivedModuleAlgebra §1.T.1". Written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §F.9, level and Teichmüller twist at `p=2` (the description: level `𝔫·lcm(𝔣_2, 4O_F)`) | `F=ℚ`, `χ=χ₋₇`, `k=2`, `𝔩=3` | `χ₋₇(2)=1`, `χ₋₇(3)=−1`, `ω(3)=−1`, `⟨3⟩=−3`; level `7·lcm(1,4)=28`; eigenvalue `1+(−1)(−3)=4`; `χ₂₈(3)=(−1)(−1)=1`, `1+1·3=4` | Holds: `4=4`; with `ω` trivial, `1−3=−2` |
| §F.9, a character ramified above `p` (the description: "characters ramified above `p`") | `F=ℚ`, `p=3`, `χ=ω⁻¹`, `k=2` | level `lcm(3,3)=3`; constant of `(3E₂(3z)−E₂(z))/24` is `(3−1)/24=1/12`; `2⁻¹(1−3)ζ(−1)=½·(−2)·(−1/12)=1/12` | Holds: `1/12=1/12` |
| §1.15, additivity of the skew rank (the description: finitely generated left modules over a left noetherian domain) | `R=ℚ_p[X,Y]`; `R²→(X,Y)`; `(X,Y)⊂R` | ranks: `R²` 2, kernel `R·(Y,−X)` 1, `(X,Y)` 1, `R/(X,Y)` 0; `2=1+1`, `1=1+0` | Holds |
| §0.19, the named case (the description: product of first congruence kernels of `SL₂`, `p` odd) | `m=1`, `M=A`; `M=ℚ_p` trivial | `dim G=3m=3`; `j(A)=0`, `δ=3>0`, `A` infinite-dimensional; `j(ℚ_p)=3`, `δ=0`, dimension 1 | Holds in both directions on these instances |

The diff changes no statement: the rows for the other statements of this folder stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none changed | — | — | — | no section of this README changed since `5a55bde`, so no new citation |

- Source locators checked against the text: 0 this round. No README passage changed, so no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: none new; the one Lean line the pull request changes in this folder (`continuous_subtypeVal` in `canonicalSet`) elaborates at the pin.
- Cross-roadmap citations resolved: the consumers the description names cite the new units at this head: ModpRepresentationsOfGL2OverLocalFields §§0.16, 0.17; CompletedCohomologyAndLocalGlobalCompatibilityPartII §0.18 (three places); ArithmeticLocallySymmetricSpacesPartII §§0.19, 1.15; IntegralIwasawaTheoryPartII and PadicFamilies §5.15, §F.9.
- Record against the merge base: no heading removed or retitled; six added; no Lean declaration removed, added or restated. One existing line of the README grows, by a sentence at its end inside the supplier contracts (the Tau Ceti declarations §0.17 uses); the other added lines outside the six units are entries of the downstream-consumer list and three references. The folder is byte-identical to `5a55bde`.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 7 `sorry` warnings and nothing else.
- Pull request text, recomputed at this head: gap tokens removed against the merge base 12+2+13+1+3+4+8+2 = 45, in 8 consumer READMEs (title and "45 gap declarations", "8 consumer roadmaps"); the table of new units sums to 35 in 16 suppliers; the diff has 24 READMEs and eight Lean files; this folder's row (§§0.16–0.19, §1.15, §F.9 with their consumers), "§F.9 follows §F.5 with §§F.7 and F.8 unused" (§F.6 is in Layer 7), the Notes on §§0.16–0.19, 1.15 and F.9, and "comes before OrdinaryAutomorphicFormsAndModularityLifting in the merge order" (positions 32 and 185) all agree with the head. The description is longer than the quoted part; the sentences on this folder after the cut were read as well and agree.
- Changes outside the pull request's own folders: none (the diff against `main` touches 24 roadmap folders, all named as the pull request's own).

Overlap check: read SelmerIwasawaCohomology, IntegralIwasawaTheory and PadicFamilies (the closest-roadmap lists); nothing newly shared. The Ore-domain rank on `O[[U]]` is shared with CompletedCohomologyPartII §F.5 (D04), which is unchanged and does not cite §1.15. The one other open pull request that changes this folder merges cleanly with this one. SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by another open one: the second to merge renumbers its addition and its citations; this folder does not cite §SR.5.4.

Source independence: changed passages only. 0 passages compared with 0 sources: the folder did not change since `5a55bde`; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: §§0.16–0.19 and 1.15 are Auslander-regularity, domain and canonical-dimension inputs used by Ardakov–Wadsley (2013) and Breuil–Herzig–Hu–Morra–Schraen (2023). §F.9 is the Hilbert Hida families of Dasgupta–Kakde–Ventullo's proof of the Gross–Stark conjecture (2018). Rests on the README's sources and the texts read.

## Not verifiable

- Hida, Ann. of Math. 128 (1988), and Wiles, Invent. Math. 94 (1988), §1.4, for control at `p = 2`: paywalled; no legal copy found (see the question above).
- The existence of the open uniform subgroup of step 2 of §0.19 is asserted, not proved, in the proof of Ardakov–Wadsley's Theorem A; the README says it rests on that source.

## Source issues

- none

## For the human reviewers

- none
