# Review of KatoEulerSystems (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `5a55bde` (0 lines), so this round read the pull request's title and description against this head. Every sentence that concerns this roadmap agrees with the head (the new §4.10 cited from §7.9, the Scope clause on EllipticCurveModularityPartII §6.0e, the two declarations left on this roadmap), and the description's counts (45 declarations closed in 8 consumers, 35 new units in 16 suppliers, 24 README files and eight Lean files) were recomputed and hold. There are no findings and no small corrections; one format note, carried and not blocking. Nothing is left for a human to decide.

## N01 — In 4.10 "weights" means Frobenius weights, while the cited PadicHodgeRegulators §0.1 uses "weight" for the Hodge–Tate weight

In the proof of 4.10 (line 1874), "lowers the weights by `2r` … (`PadicHodgeRegulators` §0.1)" would read unambiguously as "lowers the Frobenius weights by `2r`", since §0.1 there gives `ℚ_p(1)` weight `+1` by its filtration definition. Carried from the earlier reviews; the sentence is unchanged.

## Previous findings

The previous review (of `5a55bde`) had no findings and no small corrections, and one format note.

- N01 (the word "weights" in 4.10) — not repaired: "The twist by r shifts the degrees by `−r` and lowers the weights by `2r`" stands at line 1874; written again above.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.10 (the statement the description's sentences cite), `H⁰ = H² = 0`, `dim_E H¹ = 2`, `dim_E H¹_f = 1` for `1 ≤ r ≤ k−1` | Hodge–Tate degrees; `r = k−1` with `N = 0` and `N ≠ 0`; `k = 2`; PadicHodgeRegulators §1.5 with `K = ℚ_p`, `d = [E:ℚ_p]` | degrees `−r`, `k−1−r`, zero only at `r = k−1`; weights there `−(k−1)`, `−k`, never 0; dual twist `k−r ∈ [1, k−1]`; `dim H¹ = 2d+0+0`, `dim H¹_f = 2d−d+0 = d` | holds: 2 and 1 over E |
| Description: "45 gap declarations become ordinary citations", "Citations in 8 consumer roadmaps" | distinct `gap:` tokens of each changed README on `main` and at the head | dropped: 12 + 2 + 13 + 1 + 3 + 4 + 8 + 2 = 45, in 8 READMEs; none added | agrees |
| Description: "35 new units in 16 supplier roadmaps", and its table | unit headings the change adds to the 16 suppliers of the table | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35; KatoEulerSystems: §4.10 alone | agrees |
| Description: "README files (24) and eight Lean files" | files changed against `main` | 32 files: 24 `README.md`, 8 `Suggested.lean`; none outside the 24 folders | agrees |
| Description: KatoEulerSystems "cites its new §4.10 from its §7.9 and adds to its Scope…" | the folder's change against `main` | 69 insertions, 3 deletions: heading 4.10; `4.10` in the proof and *Needs:* of 7.9; the Scope clause "in every coefficient degree and including CM forms"; one line each in Dependencies, consumers and the PadicHodgeRegulators contract | agrees; the list lines are covered by "entries added to their own lists" |
| Description: §4.10 states CMRankZeroConverse's declaration, "token kept" | CMRankZeroConverse on `main` | its contract on this roadmap asks for Proposition 14.12 for f and `f*`, every p, `1 ≤ r ≤ k−1`, with the `κ⁻¹` against `κ⁻²χ` check; that README is unchanged by the pull request | agrees with 4.10 and its fourth Check |
| Description: §§4.1, 4.4, 5.1 do not claim the zeta morphism at inadmissible places; §7.2 under a stronger hypothesis | the openings of 4.4, 5.1, 7.2 | 4.4 and 7.2 open "for admissible `(f,λ)`"; 5.1 is built "using §4.4" | agrees |
| Description: EllipticCurveModularityPartII on `main` cites §2.0 and §3a.4; its docstring sentence | that README and the Lean diff | headings 2.0 and 3a.4 exist here; README cites "§§0.0, 2.0, 3.3, 3a.3–3a.4 and 7.9"; the new docstring names the same sections | agrees |

The rows of the previous review for the untouched statements stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 (unchanged; resolved again for the row above) | PadicHodgeRegulators §1.5 | yes | yes: for `K/ℚ_p` finite and V de Rham, `dim H¹_f = dim D_dR/Fil⁰ + dim H⁰` and `dim H¹ = [K:ℚ_p]·dim V + dim H⁰ + dim H⁰(V^*(1))` | no section of the folder changed since `5a55bde` |

- Source locators checked against the text this round: 0 (no passage changed; the sampled targets neither lie in nor cite a changed line, and stand as in the earlier reviews).
- Cross-roadmap citations resolved at this head: PadicHodgeRegulators §1.5 (above); CMRankZeroConverse's two contracts on this roadmap; EllipticCurveModularityPartII's citations of §§0.0, 2.0, 3.3, 3a.3–3a.4, 7.9. `ClassicalAlgebraic.finiteTrace`, named in the EtaleCohomologyFoundations contract, is that roadmap's own name for the trace of its "Algebraic finite traces" unit, not a library declaration.
- Record: against the merge base no layer or item is removed or retitled; one heading added (4.10); `Suggested.lean` unchanged by the pull request. No supplier roadmap is added or dropped (PadicHodgeRegulators, AutomorphicGaloisRepresentations and ArithmeticGaloisDuality are suppliers on `main`).
- Title and description: the title's count and the description's sentences on this folder agree with the head; no change of this folder is left unstated. The description is cut in its "Notes for review"; what follows the cut was not read.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 139 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. The two other open pull requests that change this roadmap merge cleanly with this head; no id this README cites is dropped by an open pull request.

Source independence: 0 passages compared with 0 sources this round (changed passages only: the folder has no changed passage since `5a55bde`, where 5 passages were compared with Kato2004, none shared); largest share Kato2004, the large majority of the README's locators. Contents not compared: no layer is added, removed or reordered.

Research link: 4.10 is the local input (Kato 2004, Proposition 14.12) to the finiteness of Bloch–Kato Selmer groups of modular forms over abelian fields in 7.9 (Kato 2004, Theorem 14.2); CMRankZeroConverse uses it toward the rank-zero p-converse of Burungale–Tian (2025), cited in this README. Rests on the README and Kato2004 §14.

## Not verifiable

- The part of the description after the cut in "Notes for review": not quoted to this review.

## Source issues

- none

## For the human reviewers

- none
