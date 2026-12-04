# Review of MacaulayHilbertFunctions (pull request #3528 at 94396b9)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence only: the example that closes Layer 3 says the Hilbert function `(1, 3, 3, 2, 0, …)` grows maximally from degree three on, and it does so only from degree four on. Every stated result, every Check and both repaired routes of the previous review survived recomputation, and the two earlier findings are repaired. There is one small correction and one format note, neither blocking. The humans who approve have a licence point and three unread sources to weigh.

## R01 (P2) — The example closing Layer 3 says the Hilbert function `(1, 3, 3, 2, 0, …)` grows maximally from degree three on; it does not grow maximally from degree three to degree four

A reader who checks the example against 3.2 and the proof of 3.5 finds it contradicts both: maximal growth from degree `d` means `H(d + 1) = H(d)^⟨d⟩`, and here `H(3) = 2 = C(3,3) + C(2,2)`, so `2^⟨3⟩ = C(4,4) + C(3,3) = 2`, while `H(4) = 0` (the Check of 3.3 lists the same value `2^⟨3⟩ = 2`). The step from degree three to four is therefore not maximal. The parenthesis `0^⟨j⟩ = 0` justifies only the steps that start from the value `0`, that is `d ≥ 4`. This is also what the proof of 3.5 predicts: the lex ideal of 3.1 has eight of the ten monomials in degree three and every monomial in degree four, so it has generators in degree four and the stabilisation degree `D₀` of that proof is `4`, not `3`.

The smallest change, in the sentence under "Examples" at the end of Layer 3 (line 444): "it grows maximally from degree four on (`0^⟨j⟩ = 0`), and not from degree three to four (`2^⟨3⟩ = 2 > 0`)", or simply "from degree four on".

## C01 — Convention 3 still refers to a generation hypothesis that no theorem has any more

Convention 3 (line 59) says every theorem about `hilbertFunction` "assumes homogeneity, directly or through a generation hypothesis". The only statement that assumed generation in bounded degrees was Gotzmann's persistence theorem, which this head no longer states; all five theorems of Layer 3 assume `I.IsHomogeneous` directly. A reader looks for a statement with a generation hypothesis and finds none. "every theorem about it assumes homogeneity" would be accurate.

## N01 — The route of 3.4 identifies the good forms with one condition `F(c) ≠ 0`

In the route of 3.4 the forms of maximal rank are "those at which some minor of maximal size … does not vanish, a condition `F(c) ≠ 0`". The first set is the union over all such minors; the statement needs only one nonzero minor `F`, whose non-vanishing set lies inside it. "choose one minor `F` that is not identically zero; every `c` with `F(c) ≠ 0` gives such a form" says what is used.

## Questions for the author

- The locators into Mermin–Peeva (2.1, 2.2, 3.1), Mermin's thesis (2.1) and Gasharov (1.1, 3.4) could again not be opened (the author's page did not answer; the publisher's page for Gasharov is on a host the sources service does not classify). The statements were checked by computation instead, including the three numerical inputs of the route of 2.2. Could the pull request say from which URL each of these three texts was read?

## Earlier findings

- R01 of the previous review (the route of Gotzmann's persistence theorem ended at an unowned step): repaired by removing the theorem as a target. Scope now says "Gotzmann's persistence theorem is not a target here", with the reason; the Summary, 3.5 and `Suggested.lean` no longer state it, and no route uses it (3.5 gets `H(d + 1) = H(d)^⟨d⟩` for large `d` from 3.1 and 2.1).
- R02 (the route of 3.4 used lemmas outside 1.2): repaired. 1.2 has items 5 ("`a^+ ≤ r` if and only if `a ≤ r_⟨d⟩`") and 6 ("`a^+ = a + (a − a_⟨d⟩)^+`"), with proofs and Checks, and 3.4 names them. Both recomputed below; the reading of Blancafort's step was confirmed on the page itself.
- C01–C05, N01–N03: all repaired (3.2 is a target again and is in `Suggested.lean`; Scope cites GroebnerGeometry §4.9; `1 ≤ a` is gone from 1.1; item 4 is attributed as an inequality; the description matches the head; the Checks carry locators and determinate instances; the Summary names consumers). The question on the passage to `n − 1` variables is answered by the paragraph in 3.4.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `isMacaulayExpansion_iff` | `1 ≤ d ≤ 4`, all admissible lists with entries ≤ 11, `0 ≤ a < min(200, C(12,d))` | unique expansion = greedy list, 0 failures; `a = 0`: only `[]` | true | none |
| 1.1 operators, Lean evaluation | `(4,21)`, `(3,7)`, `(1,3)`, `(2,3)`, `(0,1)`, `(3,12)`, `(3,3)`, `(2,5)` | `[6,4,2,1]`, `28`, `6`; `9`; `6`; `4`; `0`; `4`; `0`; `7` | agree with every Check | none |
| 1.2 items 1–4 | `1 ≤ d ≤ 6`, `a < 300`, `b < a + 60` | 0 failures; `21 − 6 = 15`; `3_⟨2⟩ = 4_⟨2⟩ = 1` | true | none |
| 1.2 items 5, 6 and consequence | `d ≤ 6`, `a, r < 300`; `a, c < 200` | 0 failures; `21^+ = 50`, `50_⟨4⟩ = 21`, `49_⟨4⟩ = 20`, `15^+ = 29`, `21 + 29 = 50` | true | none |
| 2.1 `lexSegment_upperShadow` | `0 ≤ n ≤ 5`, `1 ≤ d ≤ 5`, every segment (486 cases); `d = 0`, `n = 3`, `L = ∅` | shadow a segment and count `= a^⟨d⟩`, 0 failures; `d = 0`: `3` outside vs `1^⟨0⟩ = 0` | true, `d ≥ 1` needed | none |
| 2.2 `card_upperShadow_lexSegment_le` | `n ≤ 3`, `e ∈ {0,1,2,3,⊤}ⁿ`, `d ≤ 4`, box ≤ 12 (8441 monotone cases) | monotone: 0 failures; non-monotone: 910 failures; `e = (3,2)`: `2` vs `1`; `(⊤,3,2)`: `3` vs `2` | true, monotonicity needed | none |
| 2.2 route inputs | `n = 3`, monotone `e ∈ {1,2,3,⊤}³`, 414 sets compressed in every variable (49 not lex) | shadow in the box `= ∑ r_{i, e_i − 1}`: 0 failures; `r_{i,j}(L) ≤ r_{i,j}(C)`: 0 failures | route's formulas hold | none |
| 3.1 lex ideal | `(x³,xy,y⁴,yz,z²)`; `I = 0`, `⊤`; `n = 0` | `H = (1,3,3,2,0)`; lex sizes `0,0,3,8,15`; `⊤` forced when `H(0) = 0` | consistent | none |
| 3.2 bound | `(1,2,4)`; `I = 0`; `d = 0` | `2^⟨1⟩ = 3 < 4`; `C(n+d−1,d)^⟨d⟩ = C(n+d,d+1)` for `n, d ≤ 7`; `d = 0` would give `n ≤ 0` | true, `d ≥ 1` needed | none |
| 3.3 characterisation | 239 O-sequences `h(0..4)`, `h(1) ≤ n ≤ 3`; `n = 0`; `(1,3,5,8)` | segments nested, 0 failures; only `(1,0,0,…)`; `5^⟨2⟩ = 7 < 8` | true | none |
| 3.4 Green | `n = 0, 1`; `𝔽₂`, `(xy(x+y))`; `I = 0`; `(x²−y², xy−z²)`, `d = 3` | `0 ≤ 0`; `H = 3`, `3_⟨3⟩ = 0`, forms give `3,1,1,1`; `12_⟨3⟩ = 4 = 10 − 6` | consistent; Blancafort Thm 2.2 at `R₀ = k` gives it | N01 |
| 3.5 representation | `(x²)`; a quadric in 3 variables; `(x,y,z)`; 462 lists at `d = 40..47` | `(0,0)`: `2`; `(1,1)`: `2d + 1`; empty; 462 distinct value vectors | true | none |
| Layer 3 example | `(1,3,3,2,0,…)` | `2^⟨3⟩ = 2 ≠ 0 = H(4)`; `0^⟨j⟩ = 0` | sentence false at degree three | R01 |

Downstream use: 3.3 (Macaulay's characterisation, from the Summary), 7 clauses: field → Mathlib `Field`; `S` → `MvPolynomial (Fin n) k`; homogeneous → `Ideal.IsHomogeneous`, `MvPolynomial.homogeneousSubmodule`; proper → `I ≠ ⊤`; Hilbert function → `hilbertFunction` (Convention 3, Tau Ceti `TauCeti.GradedAlgebra.quotientPiece`); O-sequence → `IsOSequence`, 1.1; `h 1 ≤ n` → stated. Elaborates as written.

Downstream use: 3.4 (Green's theorem, from the Summary), 6 clauses: infinite field → `[Infinite k]`; homogeneous → as above; `d ≥ 1` → stated; general form → Convention 8, `∃ F ≠ 0`, `MvPolynomial.eval`; `I + (ℓ)` → `I ⊔ Ideal.span {∑ C (c i) * X i}`; `a_⟨d⟩` → `macaulayLower`, 1.1. Elaborates as written.

Downstream use: 3.5 (Gotzmann's representation, from the Summary), 4 clauses: homogeneous → as above; weakly decreasing list → `List.Pairwise (· ≥ ·)`; all large `d` → `∃ N, ∀ d ≥ N`; uniqueness → `∃!`. Elaborates as written; the truncated subtraction `d + a_i − i` is exact for `d ≥ ` the length.

- Source locators checked against the text: 27 (Blancafort 9, Güntürkün 7, Favacchio 5, Dellaca 4, Caviglia 2, Haiman–Sturmfels 2, Hoefel–Mermin 1), all where cited; 13 not openable (below).
- Library declarations checked at the pin: 19 by `#check` or by opening the file (Mathlib 14, among them `Finsupp.Lex.single_lt_iff`, `Finset.kruskal_katona`, `MvPolynomial.IsHomogeneous.aeval` with degree `n * m`, `MvPolynomial.funext`, `MonomialOrder.degLex`; Tau Ceti `quotientPiece`, `finrank_map_weightedHomogeneousSubmodule` and its `_span_leadingTerm`, `standardMonomials`, `finrank_quotientPiece_span_singleton_add`); all as described. The pinned libraries have no Macaulay expansion, lex ideal, O-sequence or Hilbert function of an ideal.
- Cross-roadmap citations resolved on main: 5 (AlgebraicModuliForArithmeticGeometry §1.5, PadicLocalLanglandsForGL2Qp §0.5, GroebnerGeometry §2.6 and §4.9, CanonicalModelsAndGonality §2.2). A search of main and the open heads for Gotzmann, lex ideals, Clements–Lindström, O-sequences, Macaulay expansions and Green's restriction theorem found no other owner.
- Overlap check: read ToricIdealsAndMarkovBases, GroebnerGeometry, ZeroDimensionalIdeals; the Hilbert function of a graded module over a polynomial ring is GroebnerGeometry's (§4.9), cited in Scope; nothing else shared.
- Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (8 declarations). `#check @name` for the 8 theorems and the two Layer 3 definitions compared with the README: every binder present, generality equal, nothing changed. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `omega`, `decide`) on a probe copy: none of the 8 closes; no padding.
- The automatic checks all passed on this head. The description was read against the head: no sentence contradicts it.
- Headline theorems (Macaulay 3.1–3.3, Clements–Lindström 2.2, Green 3.4, Gotzmann's representation 3.5): all stated in `Suggested.lean`.

Source independence: 21 passages compared with 7 sources, none shared; largest shares Güntürkün and Blancafort, about 9 and 8 of about 47 locators; contents compared with both: independent (Güntürkün treats all of this in one preliminary section before the EGH conjecture; Blancafort has no lex segments, and his sections are Artinian coefficients, Hilbert polynomials, their characterisation). Mermin–Peeva, Mermin's thesis and Gasharov could not be read.

Research link: Gotzmann's theorems give the embedding of the Hilbert scheme into two Grassmannians (Haiman–Sturmfels 2002, §4); Green's theorem gives Eakin–Sathaye-type results on reductions (Caviglia 2021); Macaulay's and Clements–Lindström's theorems are the known cases behind the Eisenbud–Green–Harris conjecture (Güntürkün 2021). Rests on the README's Summary and those texts.

## Not verifiable

- Mermin–Peeva (Introduction, Lemmas 2.5, 2.7, 2.10, 2.19, Theorems 2.18, 2.20), cited for 2.1, 2.2, 3.1: the DOI is paywalled and the author's page timed out again. Statements and the route's formulas were checked by enumeration; the locators were not.
- Mermin's thesis (Proposition 1.2.5, Theorem 2.2.8), cited for 2.1: same host, not reachable.
- Gasharov (§2, displays (1) and (2), Theorem 2.2(1)), cited for 1.1 and 3.4: the publisher's page is on a host the sources service does not classify; not read.
- The contents of atlas-lean, formal-conjectures and LeanPool described under "Prior formalization" were not reopened this round.
- Ownership against open pull requests was checked through the search of their heads, not by reading each.

## Source issues

- **Misprint** in Güntürkün (arXiv:2103.14106v2) at Theorem 2.8, p. 3: the source says persistence holds as `H(j) = H(j − 1)^⟨d⟩` for all `j ≥ d`, with the fixed exponent `d`; it should be `H(j + 1) = H(j)^⟨j⟩` for all `j ≥ d`; affects nothing.
- **Misprint** in Favacchio (arXiv:1710.09358v3) at §1, the display defining `h^⟨i⟩`, p. 1: the source says the second term is `C(m_i, i)`; it should be `C(m_{i−1} + 1, i)`; affects nothing.
- **Gap** in Blancafort (arXiv:math/9504203v1) at the proof of Theorem 2.2, case (1), subcase (a), p. 8: the source says `(r_d)^+` equals `r` plus an operator written with a lone subscript minus, which §2 never defines; it should be defined as `∑ C(k_j, j − 1)`, as in Robbiano's notes; affects nothing.

## For the human reviewers

- **Licence.** `macaulayCoeffs` uses the same greedy `Nat.findGreatest` rule as atlas-lean's `Nat.macaulayPow` (`MathlibExt/Combinatorics/Enumerative/MacaulayPow.lean`, header "All rights reserved" as read in the previous round); shapes differ. The README credits it under Scope.
- **Not tested.** Mermin–Peeva, Mermin's thesis and Gasharov (13 of about 47 locators, all of those of 2.1 and 2.2) could not be read; wording and arrangement were not compared with them. Blancafort and Güntürkün, the largest shares, were read.
