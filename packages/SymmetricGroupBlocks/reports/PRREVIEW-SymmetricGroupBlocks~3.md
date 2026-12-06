# Review of SymmetricGroupBlocks (pull request #3512 at c52b91b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 18 lines changed since `7abd935`: the new paragraph of §1.5 on the triangular action of the additive Jucys–Murphy elements on the Murphy tableau basis, and the matching sentence of the TypeAHeckeAlgebras contract. Its mathematics was recomputed (signs of the contents on `(2)` and `(1,1)`, the residue sequences of `(2,1)` at `p = 2, 3`, the `1`-restriction of `S^((2,1))` at `p = 3`, the action on the dual) and agrees with §§2.1 and 2.4 and with the supplier's §1.6. The three small corrections of the previous review are not repaired and are written again, one of them extended by the new paragraph; there are three small corrections and four format notes, none blocking. The unreadable texts and two licence questions remain for the human reviewers.

## C01 — The new paragraph cites "Layer 0" of a roadmap that exists nowhere in the project

§1.5 now ends "(SymmetricGroupBranchingAndEquivalences, Layer 0)" (line 342), and the Summary (line 19) and the scope (lines 580–587) name the same roadmap as a consumer. No roadmap of that name is on main or among the open roadmap pull requests; the only pointer is a link to a commit of a personal fork. A reader cannot open the layer cited, and the subjects the scope hands to it (categorical branching, the Mullineux involution, the graded comparison, the Scopes and RoCK equivalences) have no owner one can read. `ModularSchurWeyl`, the other consumer, is an open roadmap pull request.

In line 342 drop the layer number and say that the identification of this sum with the `i`-restriction functor is left to a planned roadmap on branching; in the scope say the same, and replace the two fork links by the roadmaps' names.

## C02 — `Nat.Partition.Dominates` is listed under "From Mathlib", but at the pins it is a Tau Ceti declaration

The Mathlib paragraph (lines 598–602) describes `Nat.Partition.Dominates μ λ` and links a file of a Mathlib branch under the text "Dominance relation in mathlib4#42725". The pinned Mathlib has no `Dominates` under `Mathlib/Combinatorics/Enumerative/Partition/`; the declaration is in `TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`, which `Suggested.lean` imports. An implementer who looks in Mathlib finds nothing. The convention stated is the right one.

Move the sentence to the paragraph headed "From SchurWeyl and the symmetric-group library" and drop the link to the Mathlib branch with its pull-request number.

## C03 — The cellular composition-factor bound used in §1.5 still has no supplier, only a literature citation

§1.5 (line 320) says "Apply the cellular composition-factor bound (Graham–Lehrer, Proposition 3.6)", and the TypeAHeckeAlgebras contract (line 657) repeats it. No roadmap states the bound: TemperleyLieb Layer 5, which TypeAHeckeAlgebras §1.2 consumes for cellular algebras over a field, gives the classification of simples and the semisimplicity criterion only. The bound is true and short (the span of the cells at or below `μ` is an ideal that acts nontrivially on `L_μ` and by zero on the cell module of `λ` unless `λ` is at or below `μ`), so the identification of the cell-form quotients with the `D_λ` is sound, but nobody is asked to prove the step.

Change "Apply" to "Prove, for a cellular algebra over a field," in line 320, with the citation as its locator.

## N01 — The Okounkov–Vershik link has no locator and no entry in the References

The link at line 343 (arXiv math/0503040, by Vershik and Okounkov) supports the sentences before it: the content of a box as column minus row and the bijection between standard tableaux and content vectors are its Proposition 5.3, the identification of the joint spectrum of `X₁,…,X_n` with tableaux its Theorem 5.8, and the seminormal form its Proposition 6.1. Give these numbers at the claim and list the paper in the References.

## N02 — The contract could say which form of the supplier's triangularity statement it uses

TypeAHeckeAlgebras §1.6 states the triangular action under "On a generic semisimple complex fibre prove", and for the additive elements over every commutative ring in a parenthesis only. The contract sentence (line 656) uses it over `ℤ` and modulo `p`; adding "in the form over every commutative ring stated there for the additive elements" would remove the doubt.

## N03 — The module docstring does not say that its four headlines are unstated

The docstring of `Suggested.lean` lists the Cartan identity, the cell-module comparison, the Brauer image identity and the defect-group formula as specified in prose. One clause saying that they are not stated because their carriers (the Brauer projection and `IsDefectGroup` of ModularCharactersAndBlocks §§6.1–6.2, the Murphy basis) are not declarations of the pinned Tau Ceti would make that plain.

## N04 — Most Lean names are still absent from the README

Apart from `exists_linearEquiv_dual_transpose`, `decompositionNumber`, `IsCoreBlock` and `IsRegularization`, the theorems of `Suggested.lean` are matched to their prose only through the section numbers in their docstrings.

## Previous findings

- none: the previous report (of `7abd935`) had no finding. Its small corrections and format notes:
- C01 (previous) — not repaired, extended: "SymmetricGroupBranchingAndEquivalences takes the labelled modules, additive elements `X_j` and block projectors from here", fork links kept, and a new citation of its "Layer 0" (C01 above).
- C02 (previous) — not repaired: "In `Nat.Partition.Dominates μ λ` the sum of the first `t` parts of `μ` is at least that of `λ`" still stands under "From Mathlib" (C02 above).
- C03 (previous) — not repaired: "Apply the cellular composition-factor bound (Graham–Lehrer, Proposition 3.6)" (C03 above).
- N01, N02 (previous) — not repaired: `Suggested.lean` is unchanged (N03, N04 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §1.5: `X_j` triangular on the cell module, diagonal the content `b−a` | `n=2`: cells `(2)`, `(1,1)`; supplier §1.6 Check at `Q=1` | `X₂=(12)` acts by `1` on `(2)`, content of `(1,2)`; by `−1` on `(1,1)`, content of `(2,1)`; supplier: `[1]_1=1`, `[−1]_1=−1` | agrees | N02 |
| §1.5: same generalized eigenspace dimensions on the dual | action `(gf)(v)=f(g⁻¹v)`; `X_j` under inversion | transpositions are involutions, so `X_j` acts on the dual by its transpose; equal characteristic data | true | none |
| §1.5: addable boxes have distinct contents; eigenvalues recover the tableau over `ℚ` | `(2,1)`: addable `(1,3)`, `(2,2)`, `(3,1)` | contents `2, 0, −2`; okounkovvershik2005 Proposition 5.3 (line 854), Theorem 5.8 (line 923) | true | N01 |
| §1.5: several tableaux share a residue sequence modulo `p`; count is `dim V_i` (§2.4) | `(2,1)`, `p=2` and `p=3` | `p=2`: `12/3` and `13/2` both `(0,1,1)`, dimension 2; `p=3`: `(0,1,2)` and `(0,2,1)`, dimension 1 each | agrees with §2.4 Check | none |
| §1.5: sum over sequences ending in `i` is the `i`-restriction | `S^((2,1))`, `p=3`, `i=1` | `X₂+X₃` acts by `0`, so `X₃=−X₂`; on the sign vector of `𝔖₂`, `X₃=1`; removing the box of content `1` leaves `(1,1)` | true | C01 |
| TypeAHeckeAlgebras contract: triangular action in §1.6 at `q=1` | supplier §1.6 on main | diagonal `[c]_Q`, `[c]_1=c`, stated for the additive elements over every commutative ring | citation resolves | N02 |
| `decompositionNumber_of_isRegularization` (cited by the changed text through §2.4) | `p=3`, `μ=(2,1)` | sequence `(0,2,1)`: tableaux `0, 1, 1` of shapes `(3)`, `(2,1)`, `(1³)`; column of `D` is `0, 1, 1` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `7abd935`.

- Source locators checked against the text: 3 (okounkovvershik2005 Proposition 5.3 at line 854, Theorem 5.8 at line 923, Proposition 6.1 at line 989; content convention at line 842).
- Library declarations opened at the pin: 1 (`Nat.Partition.Dominates`, `TauCeti/Combinatorics/Enumerative/Partition/Dominance.lean`; none under Mathlib's `Partition/`).
- Cross-roadmap citations resolved: TypeAHeckeAlgebras §§1.2 and 1.6 on main (both exist and state what is cited); SymmetricGroupBranchingAndEquivalences found neither on main nor at any open head (C01).
- Dependency check: `depcheck: 51 roadmaps, 249 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins with 16 `sorry` warnings and nothing else; the file is unchanged since `7abd935`, so the signature comparison and the one-tactic probe of that review stand.
- Automatic checks: all passed on this head. No change outside the roadmap folder. The pull request's title and description still agree with the head; the added paragraph changes nothing they state.

Overlap check: read ModularSchurWeyl, SchurWeyl, KLRAlgebras, TypeAHeckeAlgebras; the triangular action of the additive Jucys–Murphy elements is TypeAHeckeAlgebras §1.6's and is cited, the residue-sequence count is this roadmap's §2.4; nothing has two owners. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 1 passage compared with 1 source (okounkovvershik2005 lines 838–864 and 975–994), none shared beyond standard names; largest share jameskerber1981, 7 of about 34 locators; contents not compared again (no layer added, removed or reordered), and that text could not be read.

Research link: §2.3's fixed-letter Brauer formula is the Puig–Marichal theorem that Chuang–Rouquier (2008) use in proving Broué's abelian defect group conjecture for symmetric groups; the two labellings are those of Kleshchev–Nakano (2001) and Kleshchev–Mathas–Ram (2012). Rests on chuangrouquier2008 lines 1574–1593, kmr2012 lines 105–107 and the README's Conventions.

## Not verifiable

- Mathas, Example 2.15, the locator the supplier gives for the triangular action over every commutative ring: not in the sources cache; the sign was checked on `n = 2` instead.
- Kleshchev's modular branching rule, named in the new paragraph without a reference: no text read; only the identification of the eigenspace sum with a restriction to `𝔖_(n−1)` was computed.
- As in the previous review: james1978, james1976, jameskerber1981, murphy1983, grahamlehrer1996, Kleshchev–Nakano 2001, Hemmer–Nakano 2004 and Puig 1987 could not be read.

## Source issues

- none

## For the human reviewers

- **Not tested.** jameskerber1981 has the largest share of locators (7 of about 34) and james1978 underlies all of Layer 1; neither text nor table of contents was readable, so wording and arrangement were not compared against them.
- **Licence.** `TauCetiRoadmap/SymmetricGroupBlocks/README.md` lines 664–672 name three external formalisations (categorification-lean, SymmetricGroupRep, ZeroFree) and say to coordinate before integrating code; their licences and any relation to `Suggested.lean` were not examined.
- **Licence.** The same README, lines 586–587, links two roadmap drafts at a commit of the author's personal fork; one of them is not a pull request in the project (C01).
