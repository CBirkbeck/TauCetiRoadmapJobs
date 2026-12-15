# Review of KatoEulerSystems (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `6dc83a9` (0 lines), so this round read the pull request's title and description, as they stand now, against this head. Every sentence that concerns this roadmap agrees with the head (the new §4.10 cited from §7.9, the Scope clause on EllipticCurveModularityPartII §6.0e, the two declarations left on this roadmap), and the description's counts (45 declarations closed in 8 consumers, 35 new units in 16 suppliers, 24 README files and eight Lean files) were recomputed and hold. There are no findings and no small corrections; one format note, carried and not blocking. Nothing is left for a human to decide.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

In the proof of 4.10 (line 1874), "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights by `2r`", since §0.1 there gives `ℚ_p(1)` weight `+1` by its filtration definition. Carried from the earlier reviews; the sentence is unchanged.

## Previous findings

The previous review (of `6dc83a9`) had no findings and no small corrections, and one format note.

- N01 (the word "weights" in 4.10) — not repaired: "The twist by r shifts the degrees by `−r` and lowers the weights by `2r`" stands at line 1874; written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.10 (the statement the description cites), `H⁰ = H² = 0`, `dim_E H¹ = 2`, `dim_E H¹_f = 1` for `1 ≤ r ≤ k−1` | `r = k−1` with `N = 0`, `N ≠ 0`; `k = 2`, `r = 1`; PadicHodgeRegulators §1.5 with `K = ℚ_p`, `d = [E:ℚ_p]` | Hodge–Tate degrees `−r`, `k−1−r`; weights at `r = k−1`: `−(k−1)`, `−k`, never 0; dual twist `k−r ∈ [1, k−1]`; `dim H¹ = 2d+0+0`, `dim H¹_f = 2d−d+0 = d` | holds: 2 and 1 over E; Kato2004 line 4832 (Proposition 14.12, printed pp. 241–242) has the same range and values |
| Title and description: "45 gap declarations become ordinary citations", "Citations in 8 consumer roadmaps" | distinct `gap:` tokens of each changed README at the merge base and at the head | dropped 12 + 2 + 13 + 1 + 3 + 4 + 8 + 2 = 45, in 8 READMEs; added 0 | agrees |
| Description: "35 new units in 16 supplier roadmaps", and its table | unit headings the change adds to the 16 suppliers | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35; KatoEulerSystems: §4.10 alone | agrees |
| Description: "README files (24) and eight Lean files" | files changed against `main` | 32 files: 24 `README.md`, 8 `Suggested.lean`; none outside the 24 folders | agrees |
| Description: "8 more declarations now have their statement; seven keep their token" | the table's "token kept" rows | CMRankZeroConverse 4 (§4.10 here, ComplexMultiplicationAndExplicitReciprocity §§1.6, 4.6, SelmerIwasawaCohomology §3.23) + RankOneConverse 2 + ZagierConjecturePolylogarithms 1 = 7; RankZeroOneBSDPartII the eighth | agrees |
| Description, Notes for review: "KatoEulerSystems §7.9 cites the new §4.10 … §4.10 says that its Checks, but not its statement or proof, use §§7.2 and 7.9" | the folder's change against `main` | 69 insertions, 3 deletions: heading 4.10; `4.10` in the proof and *Needs:* of 7.9; Scope clause "in every coefficient degree and including CM forms"; one line each in Dependencies, consumers, the PadicHodgeRegulators contract | agrees |
| Description: §4.10 states CMRankZeroConverse's declaration, "token kept"; "does not change that README" | CMRankZeroConverse on `main` and the list of changed files | its §1.4 still needs `gap:central-modular-local-dimensions`; the folder is not among the 32 changed files | agrees |
| Description: §§4.1, 4.4, 5.1 do not claim the zeta morphism at inadmissible places; §7.2 under a stronger hypothesis | headings 4.1, 4.4, 5.1, 7.2 at this head; the consumers' tokens on `main` | all four headings stand; CMRankZeroConverse keeps `gap:all-coefficient-places-zeta` "outside its stated range", ModularIwasawaMainConjectures keeps `gap:modular-zeta-extensions` | agrees |
| Description: EllipticCurveModularityPartII on `main` cites §2.0 and §3a.4; its docstring sentence | that README and Lean file at this head | headings 2.0 and 3a.4 exist here; README *Needs:* "§§0.0, 2.0, 3.3, 3a.3–3a.4 and 7.9"; docstring "§§0.0, 2.0 and 3a.3–3a.4"; no `gap:kato-…` token on `main` | agrees |
| Description: `AnticyclotomicLocalUnits/Suggested.lean` no longer states the auxiliary-field theorem (the commit since `6dc83a9`) | that file, its README §4.1, the pinned Tau Ceti | the Lean file names `TauCeti.NumberField.exists_auxiliaryQuadraticField` in its docstring only; README §4.1 carries the *In Tau Ceti:* line; the pin declares it in `NumberTheory/NumberField/Quadratic/AuxiliaryField.lean` | agrees; no bearing on this folder |

The rows of the previous review for the untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 (unchanged; resolved again for the row above) | PadicHodgeRegulators §1.5 | yes | yes: the dimension formulas for `H¹` and `H¹_f` of a de Rham representation over a finite extension of `ℚ_p` | no section of the folder changed since `6dc83a9` |
| 4.10 (unchanged) | AutomorphicGaloisRepresentations §§1.5, 4.5, 7.2; ArithmeticGaloisDuality §D7.4 | yes (headings on `main`; none changed by this pull request) | as in the previous reviews | not re-read in full |

- Source locators checked against the text this round: 1 (Kato2004 Proposition 14.12, pp. 241–242, for the row above). No passage changed; the other sampled targets neither lie in nor cite a changed line and stand as in the earlier reviews.
- Cross-roadmap citations resolved at this head: PadicHodgeRegulators §§0.1, 1.1, 1.5; AutomorphicGaloisRepresentations §§1.5, 4.5, 7.2; ArithmeticGaloisDuality §D7.4; CMRankZeroConverse's and ModularIwasawaMainConjectures' contracts on this roadmap; EllipticCurveModularityPartII's citations of §§0.0, 2.0, 3.3, 3a.3–3a.4, 7.9. `ClassicalAlgebraic.finiteTrace`, named in the EtaleCohomologyFoundations contract, is that roadmap's own name for a trace, not a library declaration.
- Record: against the merge base no layer or item is removed or retitled; one heading added (4.10); `Suggested.lean` unchanged by the pull request. No supplier roadmap is added or dropped.
- Title and description: the title's count and every sentence on this folder agree with the head; no change of this folder is left unstated (the description names the other open pull request that edits this README beside the generated merge-order list). The full description was read from the pull request, including the Notes for review.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. The two other open pull requests that change this roadmap merge cleanly with this head; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: 1 passage compared with 1 source this round (changed passages only: the folder has no changed passage since `6dc83a9`; 4.10 beside Kato2004 Proposition 14.12, none shared, the proof here being a different one); largest share Kato2004, the large majority of the README's locators. Contents not compared: no layer is added, removed or reordered.

Research link: 4.10 is the local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups of modular forms over abelian fields in 7.9 (Kato 2004, Theorem 14.2); CMRankZeroConverse uses it toward the rank-zero p-converse of Burungale–Tian (2025), cited in this README. Rests on the README and Kato2004 §14.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
