# Review of MetaplecticAutomorphicForms (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 51 lines changed since `382c87f`: two source lines of the README gained locators (Bargmann61 in 1.5, Weil65 in 6.4b), and `PROGRESS.md` and `STATUS.md` are now the files of `main`. No statement, `*Needs:*` item or Lean declaration changed, and no finding remains. One small correction (Bargmann67 still has no locator in 1.5) and one format note, both carried and not blocking; the two remarks on the description stay deferred. Neither new locator could be read in the primary text; each is corroborated by a published paper that cites the same place for the same content. Nothing is left for a human to decide.

## C01 — Section 1.5 still cites Bargmann67 for clause (iv) without a locator

Clause (iv) of 1.5 (the entire function `ϑ_T` of a tempered distribution, with its growth bound) rests on a 101-page paper, and a reader cannot find the statement in it. The source line of 1.5 (line 363) now gives equations for Bargmann61 but still reads "Bargmann67 for (iv)". The other half of this remark is repaired: line 1756 now cites "Weil65, §52, Théorème 5, p. 76".

Smallest change: add the section or theorem of Bargmann67 that characterises the images of tempered distributions, in line 363.

## N01 — In the first Check of 3.9a, (iii) for `n=0` is trivially true, not vacuous

Unchanged (line 851): for `n=0` the hypothesis of (ii) holds and `U(V)=1`, so (iii) asserts a vector with `‖φ‖²>0`, which exists. "Holds trivially" would be the accurate word.

## Questions for the author

- 6.4a restricts the range `n<m≤2n` to `F` totally real, `E` totally imaginary and polynomial Fock data, as "the setting of Ichino07", and cites Ichino07, Theorem 1.1. Does that theorem carry these conditions? Ichino07 has no open copy, so I could check neither the theorem number nor its hypotheses.
- Were the equation numbers (2.1), (2.9a) and (2.10) of Bargmann61 and the place "§52, Théorème 5, p. 76" of Weil65 read in the papers themselves? I found no open copy of either (Project Euclid refused the request for the Acta article; the Bargmann paper is paywalled) and could confirm them only through later papers that cite the same places (below).

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- The previous report, of `382c87f`, had no finding (it accepted); its non-blocking remarks are accounted for here.
- C01 (missing locators in 1.5 and 6.4b) — partly repaired: line 363 reads "Bargmann61, (2.1), (2.9a) and (2.10) … ; Bargmann67 for (iv)", line 1756 "Weil65, §52, Théorème 5, p. 76"; the Bargmann67 part is written again as C01.
- N01 (`n=0` "vacuous") — not repaired: line 851 reads "(iii) is vacuous"; written again as N01.
- The remarks on the description (its silence on this folder's supplier-contract changes, and on the order against the open revision that conflicts in this README) — not repaired: deferred (D01, D02).

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 6.4b (a), range `2n<m`, against the range of the theorem now cited (Weil65, Théorème 5: `m > 2n+4ε−2`, `ε=1/2` for Hermitian forms over a quadratic extension) | `(m,n)=(3,1)`, `(2,1)`, `(5,2)`, `(4,2)` | `2n+4ε−2 = 2n`: `3>2` in; `2>2` out; `5>4` in; `4>4` out | README range equals the source's range; the boundary `m=2n` is excluded on both sides |
| 6.4b (b) against (a) | `m=3`, `n=1`, stabiliser `U(2)`, Tamagawa `dg` | unfolding: `vol([H^{x₀}])·∫Φdμ_T`; (a): `τ(H)·∫Φdμ_T = 2·∫Φdμ_T`; `τ(U(2))=2` (6.1) | `2=2`; `m−n=2≥1`, so the stabiliser is a unitary group of positive rank |
| 1.5 (ii), norm of monomials (the normalisation the Bargmann61 kernel is cited for) | `N=1`, `κ=0,1` | `∫e^{−π|z|²}dz = 1`; `∫|z|²e^{−π|z|²}dz = 2π·1/(2π²) = 1/π = 1!·π^{−1}` | agrees with `‖z^κ‖² = κ!π^{−|κ|}` |

The rows of the previous reviews stand for every other statement, as in the review of `382c87f`: the change touches no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.5 | OrthogonalL2Bases Part A §§A2–A3, Part D | yes (Completed; A2, A3, Part D) | yes (Hermite functions, the Hermite basis of `L²(ℝ)`, the multidimensional basis) | unchanged item |
| 6.4b | AdelicAlgebraicGroups §§2.2–2.4, 2.6 (*top-form-measure*) | yes, at this head | yes (homogeneous integration, rational quotients, Tamagawa normalisation, the measure of a top form) | unchanged item |
| 6.4b | ArithmeticGaloisRepresentations §2.7, *Global inputs* | yes | yes (the adelic data for a number field with its trace character) | unchanged item |
| 6.4b | GeometryOfNumbersAndQuadraticArithmetic 2.7.6, 2.9.3a, 2a.4 | yes, at this head | yes (unimodular Hermitian lattices incl. the split case; Witt's theorems for Hermitian spaces; embeddings and isotropy) | unchanged item |

- Seeded sample: none of its fifteen targets has a changed line; they were not re-read against their sources.
- Source locators checked: 2 changed, 0 against the primary text, 2 against a secondary text. Weil65: a 2020 article on the Siegel–Weil formula over function fields cites "Thm. 5 on p. 76" of n° 52 of Weil65 for the formula in its measure form, in the range `m > 2n+4ε−2` (arXiv 1806.02049v5, extraction line 1683). Bargmann61: a 2015 article cites its Eqs. (2.1), (2.9a) and (2.10) for the kernel and its expansion in Hermite functions (arXiv 1404.6336v2, extraction line 173).
- Library declarations opened at the pin: none (the change names none).
- Cross-roadmap citations resolved: the 4 rows above, at this head.
- Record: no layer, item or id removed or renumbered; against `main` the folder differs in the README only (276 lines); `PROGRESS.md` and `STATUS.md` are those of `main`.
- Dependency check: `depcheck: 29 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass for the folder. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings only.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, AutomorphicLFunctionsAndLocalFactors, ThetaLiftsForDefiniteUnitaryGroups; nothing shared beyond what the earlier reviews record (number-field Fourier analysis owned by AnalyticNumberTheoryPartII §§5.3g–5.3h, the curve case by AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, both cited). No cited id is dropped by an open pull request; two open revisions merge cleanly with this head and one still conflicts in this README (D02).
- Title and description: read against this head; they name the Fock model (1.5, 2.5a) and Weil's mean-value form (6.4b) among the sections added, which the head has; two added locators need no sentence; what they leave unstated about this folder is D01 and D02.

Source independence: changed passages only; 2 passages compared with 2 texts (the two glosses added to the source lines, against the citing sentences of the two secondary texts; the primary texts were not readable), none shared beyond the equation numbers; largest share BFH90, 94 of 297 locator lines (as before); contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 3–6 carry the local Howe duality of Gan–Takeda (2016) and the Siegel–Weil and Rallis inner product formulas of Gan–Qiu–Takeda (2014); the added sections are the unitary inputs (Harris–Kudla–Sweet 1996, Li 1989, Liu 2021, Wu 2013, Weil 1965) of arithmetic theta lifting. Rests on the README overview and the sources read.

## Not verifiable

- Weil65, §52, Théorème 5, p. 76 (6.4b): no open copy could be read (the open archive refused the request, the publisher's copy is paywalled); the place and the range are corroborated by a secondary text only.
- Bargmann61, (2.1), (2.9a), (2.10) (1.5): paywalled; the equation numbers and their content are corroborated by a secondary text only.
- Ichino07, Theorem 1.1 (6.4a): paywalled, no open copy; the theorem number and its hypotheses were not checked (see the question above).
- MVW87, Chapter 3, Théorème 5, p. 70: not held; checked in an earlier review only through Kudla96, III.8, p. 58.
- AGHMP18, §6.1, equations (6.1.1)–(6.1.2) (6.7): not read this round; the locator is unchanged.
- Kudla94, Bargmann67, Li92, Mínguez08, Liu11, Rallis82, Braun41: not read (paywalled or not held), as before; no line citing them changed, beyond the two locators above.

## Source issues

- none

## For the human reviewers

- none
