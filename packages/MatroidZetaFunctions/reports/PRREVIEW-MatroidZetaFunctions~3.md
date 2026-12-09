# Review of MatroidZetaFunctions (pull request #4817 at 26d1540)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review (looplessness in the direct-sum description of `M_F`, looplessness in the Chow-ring Hilbert series and duality, and the restated maximum-weight base) are repaired, and every formula of 1.2, 2.1, 2.2 and 2.3 was recomputed on `U_(2,2)`, `U_(2,3)`, `U_(2,4)`, `U_(3,4)`, `U_(1,2) ⊕ U_(1,1)` and `U_(1,1) ⊕ loop` and agrees with the text and with the source. There are one small correction and two format notes, none blocking; two points are left for the human reviewers.

## C01 — The characteristic-polynomial identities that the Taylor coefficients of 2.3 rest on have no stated owner

The `*Needs:*` line of 2.3 lists "Möbius identities of supplied characteristic polynomials" (line 168), and the table at the top gives Möbius inversion to "existing finite-poset incidence APIs" (line 16). A reader takes the identities to be supplied, but no supplier states them. The proof of `Z_M^top(0)=1` and `(Z_M^top)'(0)=−|E|` uses, for loopless `M`, `χ̄_M(q) = [r]_q − Σ_F χ̄_(M/F)(q)` and `Σ_F |F| χ̄_(M/F)(q) = |E|·[r−1]_q`, sums over proper nonempty flats (Jensen–Kutler–Usatine, Proposition 2.2 and Corollaries 2.3 and 2.4; JKU lines 267–293, used at lines 1132–1180). TuttePolynomialAndArrangements 2.1 gives only the Whitney form of `χ_M` and its expression through the Möbius function of the lattice of flats; the inversion step is Mathlib's (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`).

Smallest change: in 2.3 say that this roadmap proves the two identities, from the flats formula of TuttePolynomialAndArrangements 2.1 and Mathlib's Möbius inversion, with the locator "[JKU] Proposition 2.2, Corollaries 2.3–2.4"; and in the table name Mathlib's incidence algebra in place of "existing finite-poset incidence APIs".

## N01 — Lemma 6.21 of Adiprasito–Huh–Katz is not the duality statement

The reference list gives "Theorem 6.19 and Lemma 6.21 (integral Poincaré duality)". The duality is Theorem 6.19; Lemma 6.21 is the injectivity and independence step of its inductive proof (AHK lines 1570–1594). "Theorem 6.19 (integral Poincaré duality), proved with Theorem 6.18 through Lemmas 6.20–6.21" would be exact.

## N02 — Process wording and spacing

"main MatroidOptimization", "main TuttePolynomialAndArrangements", "absent at the pins" (line 38), "Native target signatures", and the closing credits paragraph describe how the text was produced, not the mathematics. In the references, "Mathematics188", "Mathematicae155", "Mathematics325" and "Birkhäuser2018" lack a space.

## Verified sound

Previous findings at this head: R01 repaired (1.1: "define M_F to be the common value of M_w for w in relint(σ_F)", decomposition "For **loopless M**"; 2.1: "when M has a loop, every M_F has a loop and both sides … are zero"). R02 repaired (2.2: "For **loopless M**, construct the finite matroid Chow ring", "If M has a loop, the functional equation is separately the identity `0=0`"). R03 repaired (1.1: "`InitialBase` is exactly that supplier's `IsMaxWeightBase`"; the existence theorem is gone from the Lean file). C01 repaired (AHK, FY, CLNS in the references with locators; AHK and FY checked here). C02 repaired (the README now cites a book and three papers). N02, N03, N04 repaired; N01 partly (N02 above).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 maximum convention, `M_w`, `M_F` on relint | `U_(2,3)`, `w=1_F`, `F` an atom | max bases = those meeting `F`; `M_w = U_(1,1) ⊕ U_(1,2)`, loopless; min convention gives a loop | max is right | none |
| 1.1 `M_F` with a loop | `U_(1,1) ⊕ loop`, `F={E}` | `M_F` keeps `l`, `χ=0`; direct sum on `{e}` would give `q−1` | text now excludes it | none |
| 1.2 series, Proposition 3.3 relations | six matroids, `q=3`, `T=1/7`, exact | `Z = (q−1)q⁻¹/(1−q^(−r)T^n)·Z̄` and the local relation: equal as rationals in all six | agree | none |
| 2.1 flag formula, `Z_M` | `U_(2,3)`; `U_(1,2)⊕U_(1,1)`; `U_(3,4)` | series `0.288982501620`, flags `0.288982501620`; `0.469863013699` both; `0.2563002499` both (truncation `1e−13`) | agree | none |
| 2.1 local and reduced formulas | `U_(2,3)`; `U_(2,4)` | `Z⁰`: `9.36127e−5` both; `Z̄`: `13/30` both; `Z̄`: `2/15` both | agree | none |
| 2.1 with a loop | `U_(1,1) ⊕ loop` | `Z=Z⁰=Z̄=0` on both sides | agree | none |
| 2.2 functional equation | `U_(2,3)`; `U_(2,2)`; `U_(1,2)⊕U_(1,1)`; `U_(3,4)`; `U_(2,4)` | `Z̄(q⁻¹,T⁻¹)` and `q^(r−1)Z̄`: `13/10`; `11/5`; `1543/730`; `173/50`; `2/5` on both sides | agree | none |
| 2.2 Chow ring presentation, top degree | rank 1; AHK Definition 6.1 with `P=P(M)` | no proper flats, ring `ℤ`, `P̄=1`, top degree `0=r−1`; AHK's `r` is `rk M − 1` | agree | none |
| 2.3 specialization generator | `q=1+h`, `T=(1+h)^(−s)` | `1−(1+h)^(b−as) = (as−b)h+O(h²)`; generator `→ 1/(as−b)`; `A_F → 1/(|F|s+rk F)` | agree | none |
| 2.3 `Z^top` formula and Checks | `U_(2,3)`, `U_(2,2)` at `s=2/5` | flag sum `5/14`, `(2−s)/((s+1)(3s+2)) = 5/14`; `25/49`, `1/(s+1)² = 25/49` | agree | none |
| 2.3 recurrence with `χ̄` | `U_(3,4)`; `U_(1,2)⊕U_(1,1)`; `U_(2,4)`; loop case | flag sum and recurrence: `295/1127`; `25/63`; `5/21`; `0` on both sides | agree | none |
| 2.3 `Z^top(0)=1`, derivative `−|E|` | `U_(2,3)`, `U_(3,4)`, `U_(2,4)`, `U_(1,2)⊕U_(1,1)`; loop case | value `1` each; derivative `−3, −4, −4, −3`; with a loop value `0` (loopless needed, as stated) | agree | C01 (inputs) |
| Checks, rank one | `U_(1,m)` | `Σ_k (q−1)q^(−1−k)T^(mk) = (q−1)q⁻¹/(1−q⁻¹T^m)`; `Z̄=1`; `1/(1+ms)` | agree | none |
| `initial_base_exchange` | symmetric exchange on two maximal bases | exchanged weights sum to `2·max`, each `≤ max`, so both maximal; `simpa` with `M.isBase_exchange` fails | true, not padding | none |
| `exists_initial_matroid` | empty type; `M` itself as witness | only base `∅`; `⟨M, rfl, by simp⟩` leaves the maximality goal | true, not padding | none |
| `initial_base_shift` | all bases of equal size | shift adds `c·r` to every base; `simp` and `rfl` do not close | true, not padding | none |

- Source locators checked against the text: 19 (JKU Definitions 1.1, 2.5, 2.6, 2.8, 3.4, 4.1, 4.3; Theorems 1.6, 1.7, 1.10, 1.11, 1.12, 2.7, 3.1, 4.6; Propositions 2.9, 3.3, 7.1; Corollary 7.2; Examples 8.1–8.2), plus AHK Definition 6.1 and Theorem 6.19 (AHK lines 1114–1150, 1570–1576) and FY §3 Theorem 2 and Corollary 1 (FY lines 337, 414–420).
- Library declarations opened at the pin: `Matroid.ExchangeProperty`, `Matroid.isBase_exchange`, `Matroid.exists_isBase` (Mathlib `Combinatorics/Matroid/Basic.lean`); Mathlib `Combinatorics/Enumerative/IncidenceAlgebra.lean`; no `IsMaxWeightBase` and no matroid characteristic polynomial in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved on main: MatroidOptimization 1.1 (`weight`, `IsMaxWeightBase`, existence), 1.2 (symmetric exchange) and its scope section; TuttePolynomialAndArrangements 1.1–1.5, 2.1 (Whitney form, vanishing with a loop, flats formula for loopless `M`), 2.2.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/MatroidZetaFunctions/Suggested.lean`: three `sorry` warnings, nothing else. The five elaborated signatures were compared with the README: each carries `[Fintype E]`, none lost a binder. No change outside the folder.
- Downstream use: flag formula for `Z_M` (JKU Theorem 3.1), 7 clauses: `χ_M` → TuttePolynomialAndArrangements 2.1; `wt_M`, maximal bases → MatroidOptimization 1.1; `M_w` → 1.1; series over `ℤ[q,q⁻¹]` → 1.2; flats → Mathlib; flags → 2.1; `M_F` → 1.1 (relint definition).
- Downstream use: functional equation (JKU Theorem 1.6), 4 clauses: `Z̄_M` → 1.2; rational-function identity → 2.1; Chow ring, basis, Hilbert series → 2.2 (FY Corollary 1); duality → 2.2 (AHK Theorem 6.19), loop case `0=0` stated.
- Downstream use: `Z_M^top(0)=1`, `(Z_M^top)'(0)=−|E|` (JKU Theorem 1.11), 4 clauses: specialization → 2.3; recurrence → 2.3; loopless → stated; the two `χ̄` identities → no stated owner, derivable (C01). None of the three is in the Lean file: the module docstring names the missing carriers (`M_w` as a matroid, `χ_M`, flag cones, rational series, specialization), and at the pins they would need five or more auxiliary definitions.

Overlap check: read TuttePolynomialAndArrangements, MatroidOptimization, SwitchingGamesForestCountsAndBracedGrids, SequencingAndScheduling; weight of a set and bases of maximum weight — owner MatroidOptimization 1.1, cited; characteristic polynomial — owner TuttePolynomialAndArrangements 2.1, cited; initial matroid, Bergman fan, matroid Chow ring, matroid zeta functions — stated by no other roadmap on main or open, owner this roadmap.

Source independence: 11 passages compared with 3 sources (JKU, AHK, FY), none shared; largest share JKU, about 18 of 24 locators; contents compared with JKU: independent (two layers against nine sections; §2.1, §2.3, §6, §8–§9 have no section here; the order 2.1 → 2.2, 2.3 is forced by their Needs lines).

Research link: the headline targets are Theorems 3.1, 1.6 and 1.11 of Jensen–Kutler–Usatine (2019), extending motivic Igusa zeta functions of hyperplane arrangements to all matroids, using the Poincaré duality of Adiprasito–Huh–Katz (2018) and the basis of Feichtner–Yuzvinsky (2004), and answering van der Veer's questions; rests on JKU's introduction.

## Not verifiable

- Chambert-Loir–Nicaise–Sebag, Chapter 7 Proposition 3.1.4: a Birkhäuser book with no open copy; read only as quoted at JKU line 1066. The README marks it secondary and 2.3 gives its own construction, which was checked.
- van der Veer's lattice definition (comparison sentence of 2.3) and the Ardila–Klivans statements behind JKU Theorem 2.7 and Proposition 2.9: read only as JKU states them.
- JKU Examples 8.1 and 8.2 were read, not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: every JKU locator is to arXiv:1910.01291v1; the article is published (J. London Math. Soc., DOI 10.1112/jlms.12386) and the README does not cite that version; agreement of numbering was not checked.
- The README ends with a credits paragraph naming AI assistance (section "Authorship and sources"); whether that belongs in a roadmap is yours to decide.
