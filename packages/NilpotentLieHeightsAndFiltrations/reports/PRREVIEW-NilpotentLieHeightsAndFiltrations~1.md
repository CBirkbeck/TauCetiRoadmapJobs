# Review of NilpotentLieHeightsAndFiltrations (pull request #3269 at ebb1ef1)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons: the vanishing statement for iterated brackets in a degree–rank filtration (4.2) is false without `i_j ≥ 1` (a counterexample in the Heisenberg algebra is below; the same slip is in the source); `Suggested.lean` has a definition whose two proof fields are `sorry`; and parts of three headline theorems that can be stated at the pins are absent from `Suggested.lean` without its docstring saying so. Every other bound, Check and convention I recomputed came out right. There are five small corrections and two format notes, none blocking, and one licence question for the human reviewers.

## R01 (P2) — The vanishing of iterated brackets in 4.2 fails when some `i_j = 0`

In 4.2, third bullet (line 532), the README says that for a degree–rank filtration of degree–rank at most `(s, r)`, "iterated brackets of `x_j ∈ G_{(i_j,0)}` with `Σ i_j > s`, or `Σ i_j = s` and more than `r` terms, vanish". An implementer asked to prove the second case cannot: `G_{(0,0)} = L` carries no rank, so a factor of degree `0` adds a term without adding rank.

Take the Heisenberg algebra with `[X, Y] = Z`, and `G_{(0,0)} = L`, `G_{(1,0)} = G_{(1,1)} = span(Y, Z)`, every other layer `0`. This is a degree–rank filtration of degree–rank at most `(1, 1)`: `[L, span(Y, Z)] = span(Z) ⊆ span(Y, Z)`, and `[span(Y, Z), span(Y, Z)] = 0 = G_{(2,·)}`. With `x₁ = Y ∈ G_{(1,0)}` and `x₂ = X ∈ G_{(0,0)}` one has `Σ i_j = 1 = s` and two terms, more than `r = 1`, but `[Y, X] = −Z ≠ 0`. The first case (`Σ i_j > s`) is fine with zeros. GTZ, Example 6.10 has the same omission (see Source issues), and the README's own canonical construction a few lines below does write `i_j ≥ 1`.

The smallest change: write "`x_j ∈ G_{(i_j,0)}` with every `i_j ≥ 1`" in that bullet. The example above would make a good negative-control Check, in the spirit of the one 4.3 already gives for centrality.

## R02 (P2) — `lowerCentralFiltration` is a definition with `sorry` in its body

In `Suggested.lean` (line 154) the fields `antitone` and `lie_mem` of `lowerCentralFiltration` are `sorry`, so the definition, and `lowerCentralFiltration_le` which is stated about it, depend on `sorryAx` through a `def` rather than through a theorem; the module docstring's sentence that "every definition has its real body" is not true of it. I confirmed this by printing the axioms of both on a copy of the file.

Both fields are true (I checked the cases `i = 0` or `j = 0`, where the claim is that the terms of the lower central series are ideals, and `i, j ≥ 1`, which is Tau Ceti's `TauCeti.lie_lowerCentralSeries_le` at `(i − 1, j − 1)`; antitonicity is Mathlib's `LieModule.antitone_lowerCentralSeries`). Two repairs, either suffices: prove the two fields in place, or follow the pattern the file already uses for `exists_canonicalDegreeRank`: state "there is an `ℕ`-filtration with `layer n = lowerCentralSeries R L L (n − 1)`" as a sorried theorem, and state the minimality directly as `(lowerCentralSeries R L L (n − 1)).toSubmodule ≤ F.layer n`.

## R03 (P2) — Parts of three headline theorems are statable at the pins but neither stated nor named as omitted

The module docstring of `Suggested.lean` lists "the headline statements" and names no headline as left out, so a reader takes the file to cover the five headline theorems of the README's summary. Three of them are covered only in part:

- **Coordinates of the second kind.** Only bijectivity is stated (`bijective_secondKind`). The triangular polynomial form of `ψ`, of its inverse and of the group law, with degree at most `s` for an adapted basis and coefficients of height at most `C (D(M+1))^E` (8.1, 8.2), is the content consumers use, and it is statable with `MvPolynomial (Fin d) ℚ` and `dynkinProduct` exactly as `exists_dynkinProduct_coord_polynomial` is.
- **Effective rational linear algebra.** The kernel basis and the flag theorem are stated; the projection `δ⁻¹ Π` and generalized inverse of 1.3 with entries bounded by `r! Mʳ` are matrix statements over `ℤ` and `ℚ` and are statable as `exists_int_basis_ker` is.
- **Filtrations and free models.** Witt's formula and the canonical degree–rank filtration are stated; the Lyndon basis with integer structure constants is not. This one needs Lyndon words and their standard bracketing, which neither pin has (I searched both for "Lyndon" and found only unrelated uses in Tau Ceti).

The smallest change: state the first two (one theorem each is enough), and name the Lyndon-basis statement in the module docstring as not stated, saying that Lyndon words and the standard bracketing are missing at the pins.

## C01 — In 8.2 the domain of `ψ_{e'}⁻¹ ∘ ψ_e` is `ψ_e⁻¹(S)`, not `ψ_e(S)`

In 8.2, second bullet (line 856), the map `ψ_{e'}⁻¹ ∘ ψ_e` is said to be polynomial "on `ψ_e(S)`". In this README `ψ_e` goes from `Kᵈ` to `L` (Layer 8, line 824), so the composite is defined on the set of `t ∈ Kᵈ` with `ψ_e(t) ∈ S`, which is `ψ_e⁻¹(S)`. GT, Lemma A.2 (ii) writes `ψ(G′)` because its `ψ` goes the other way, from the group to coordinates. Write "on `ψ_e⁻¹(S)`".

## C02 — `Module.Basis.IsNesting` is declared nowhere

Convention 13 (line 144) gives `Module.Basis.IsNesting` as an example of a name of `Suggested.lean`. The file declares `IsNesting` in the roadmap's own namespace, and neither pin has a declaration of that name, so a reader who searches for it finds nothing. Write `IsNesting`, or say that `Module.Basis.IsNesting` is the name proposed for the library.

## C03 — The README's "ordering" is weaker than GTZ, Definition 6.7, which it cites with "as in"

Convention 7 (line 107) defines an ordering as "a commutative monoid `I` with a partial order, as in GTZ, Definition 6.7", and `LieFiltration` asks for exactly `[AddCommMonoid I] [PartialOrder I]`. GTZ's definition also requires that `0` is the least element, that `i ≤ j` implies `i + k ≤ j + k`, and that initial segments are finite. Nothing I checked in Layers 3–4 uses the extra axioms for the definition itself, so the statements stand; the attribution misleads. Say that the structure keeps only the monoid and the order of GTZ's definition, and that the three orderings used satisfy all of GTZ's axioms.

## C04 — `dynkinProduct_heisenberg` restates a README Check

Its docstring says "Check (README 7.2)": it computes `X ⋆ Y = X + Y + Z/2`, which is the Check of 7.2 (line 756). As a target it asks an implementer for a small computation, not a theorem of the roadmap. If it is kept to pin the normalisation of `dynkinProduct` (the factor `1/n` and the right-normed bracket), say in the docstring that it is a sanity check of the definition; otherwise the README Check already carries it.

## C05 — The second Check of 4.2 does not separate ranks

The Check (line 552) says that for the free nilpotent algebra of class 3 on two generators of degree 1, `F_{(3,3)}` is spanned by `[x, [x, y]]` and `[y, [y, x]]` and `F_{(3,2)} = F_{(3,1)} = F_3`, "since a leaf may be the degree-2 element `[x, y]`". Each clause is true, but those two brackets span `F_3`, so all three layers coincide and the Check passes equally for a definition that ignores the rank. With a generator of weight 2 the ranks do separate: in the free weighted model of 5.4 on `x, x'` of weight 1 and `y` of weight 2, class 3, `F_{(3,3)}` is spanned by `[x, [x, x']]` and `[x', [x', x]]`, while `F_{(3,2)}` also contains `[x, y]` and `[x', y]`.

## N01 — TeX-style markup in a few places

The transport formula of 2.2 (`c'_{ij}{}^l`, line 382), the Heisenberg polynomial of 7.3 (`x_{0,Z}`, lines 784–785, a code span broken across two lines) and the two reference titles (`U^{s+1}[N]`, lines 1029 and 1039, outside code spans) use TeX subscripts and superscripts; elsewhere the README writes Unicode.

## N02 — The Provenance section narrates how the roadmap came about

"This roadmap was extracted from a Lean development of Hindman's finite sums-and-products theorem" and "This roadmap sharpens the bounds …" (lines 1005–1022) describe the history of the text. The credit itself should stay; it would read as timeless as an entry under References saying what the cited formalization contains.

## Questions for the author

- In 1.2, second Check (line 267), "the factor `Mʳ` cannot be replaced by `r!`": is the meaning that the bound `r! Mʳ` cannot be replaced by `r!` alone? The example `A = [2 3]` supports that reading; I could not tell which replacement is meant.
- 3.1 (line 427) cites GTZ, Examples 6.13 and 6.14 for a list that includes quotients, base change and the rescaling `F_{⌈i/m⌉}`. Those two examples give products, pullbacks, pushforwards and restrictions only; is the citation meant for those four?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 heights, integral forms | `−3/4`; `1/2` with `D = 4`; sum of two | `H(−3/4) = 4`; `max(4, 2) = 4 ≥ 2`; `(ad+bc)/(bd)` gives `2H(p)H(q)` | true | none |
| 0.3 grids and polynomial maps (sampled) | `P = x²/2` at `1/3`; count with `q, T` | `1/18 ∈ (2·3²)⁻¹ℤ`; `2⌊qT⌋ + 1 ≤ 2qT + 1` per coordinate | true | none |
| `mem_denomGrid_iff` | char `p ∣ q` | `q⁻¹ = 0`: grid `{0}`, right side always true; `CharZero` is needed and present | true | none |
| 1.2 kernel, `exists_int_basis_ker` | `[1 1 1]`; `[2 3]`; `A = 0`; `m = 0` | `(−1,1,0), (−1,0,1)`; `(−3, 2)`, bound `3`; `r = 0`, bound `0!·0⁰ = 1`, standard basis | true | none |
| 1.1 lex-least minor under unitriangular `U` | rows of `UA` | greedy row set unchanged; `(UA)_P = T A_P`, `T` unitriangular, same determinant | true | none |
| 1.3 projections, `S` | entries of `δ·1 − E_Q adj(A_PQ) A_P` | `0`, `δ`, or minus an `r × r` minor: all at most `r! Mʳ` | true | none |
| 1.4 flag theorem, `exists_basis_subset_adapted_flag` | `ℚ²`, `P₁ = ℚ(1,1)`; two planes in `K³` without `Antitone` | basis must contain `(1,1)`; non-nested case needs 4 vectors in dimension 3 | true; hypothesis needed | none |
| 1.5 reduced echelon bases (sampled) | `span((2,1))`; vectors in `(l⁻¹ℤ)ⁿ` | `(1, 1/2)`; ratio of minors `= lᵏm₁ / lᵏm₂`, height `≤ lᵏC` | true | none |
| 1.6, `det_mul_mem_int_of_mulVec_mem_int` | `B = (2)` | `{y : 2y ∈ ℤ} = 2⁻¹ℤ`; `y = adj(B_P)(By)_P / δ` | true | none |
| 2.1 brackets | Heisenberg at the pin; `n = 2, 3` | `⁅x, y⁆ = z` only; coordinates `≤ M`, `≤ dM²` | true | none |
| 2.2 change of basis (sampled), Lean form | `d = 0`; general | vacuous; `d³·M_P²·M·(d−1)!M_P^{d−1}/│det P│ ≤ d³(d−1)!M_P^{d+1}M` | true | none |
| 2.3 subalgebras, quotients (sampled) | subalgebra; quotient with `r < d` | `k·(k−1)!M_b^{k−1}·d²M_b²M`; `M(1 + r·r!M_I^r) ≤ d·r!·M·M_I^r` | true | none |
| 3.1 filtrations (sampled), `lowerCentralFiltration_le` | Heisenberg; `F₀ = L, F_{≥1} = 0`; `n = 0`; rescaling | `L, RZ, 0`; degree `0` filtration of any `L`; `F₀ ⊇ F₁ = ⊤`; `⌈i/m⌉ + ⌈j/m⌉ ≥ ⌈(i+j)/m⌉` | true | R02 (form of the definition) |
| 3.2, `exists_isAdapted_isNesting(_bounded)` | `L = 0`, `s = 0`; `(X,Y,Z)` and `(X,Z,Y)` | `finrank = 0`; nesting, not nesting; `ω l > ω j ⇒ l > j`; `S = ⋃ S_j` meets flag hypothesis | true | none |
| 3.3 associated graded | `F = (L, RZ, RZ, 0)` on Heisenberg | `gr₁ = L/RZ`, `gr₂ = 0`, `gr₃ = RZ`, abelian | true | none |
| 3.4 Rees algebras (sampled) | bracket of `tᵃ ⊗ x`, `tᵇ ⊗ y`, `a ≠ 0` | lands in degree `a + b ≠ 0` with `⁅x, y⁆ ∈ F_{a+b}` | true | none |
| 4.2 vanishing bullet (sampled) | Heisenberg, `G_{(1,·)} = span(Y,Z)`, `(s,r) = (1,1)` | `[Y, X] = −Z ≠ 0` with `Σ i_j = 1`, two terms | false as written | R01 |
| 4.2 canonical layers, `exists_canonicalDegreeRank`, `canonicalLayer_map_le` | `d = 0`; `r = 0, 1`; `(d,r) < (d′,r′)`; `d = 0` in `hφ` | `F₁ = ⊤`; `max(r,1) = 1`; trees of weight `d′` lie in `F_{d′} ⊆ F_{d+1}`; trivial | true | C05 (Check) |
| 4.3 multidegree (sampled) | `[a,b] = b` with layers `Rb` | filtration of multidegree `≤ (1,1)`, `F_{(1,1)}` not central | true | none |
| 5.1 Witt (sampled), `finrank_freeNilpotent` | `q = 2`, `n ≤ 5`; `q = 0, 1`; `s = 0` | `2, 1, 2, 3, 6`; `0`; `1, 0, 0, …`; both sides `0` | true | none |
| 5.2 word expansions (sampled) | right- versus left-normed Dynkin–Specht–Wever | `r(P) = (−1)^{n−1} ℓ(rev P) = ℓ(P) = nP` | true | none |
| 5.4 free degree–rank model | `x, x'` weight 1, `y` weight 2, `(3,2)` | 6 basis words; 8 in the weighted model | true | none |
| 6.1, 6.2 squarefree, polarisation (6.1 sampled) | `ι = {1,2}`, one block | `2⁅x,y⁆h₁h₂`, `binom(2,1) = 2`; `ρ(tᵃ) = a! Σ h^S` | true | none |
| 7.1, `bchWordCoeff_den`, `sum_abs_bchWordCoeff_le` | `XY, YX, XXY`; `n = 0`; `k = 0, 1`; `ρ = 2/(3k)` | `1/2, −1/2, 1/12`; `4·½ = 2`, `36/12 = 3`; `0`; `g(ρ) ≈ 18.1 < 20`, `2/3 < log 2` | true | none |
| 7.2, `dynkinProduct_heisenberg` | `s = 2`, `x = (X, Y)` | `X + Y + (¼ + ¼)Z = X + Y + Z/2` | true | C04 |
| 7.3 (sampled), `exists_dynkinProduct_coord_polynomial` | divisibility; ℓ¹ norm; `M = 0` | `n!·L_n·n ∣ s!·L_s²`; `20(3k/2)ⁿ dⁿ (dM)^{n−1}`; `0⁰ = 1` at `n = 1` | true; Lean drops the class hypothesis harmlessly | none |
| 7.4 (sampled), grid and lattice theorems | Heisenberg `Λ₂`, `Λ₁`; `B = 0`; `s = 0` | `2X ⋆ 2Y = 2X + 2Y + 2Z`; `Z/2 ∉ ℤ³`; `{0}`; product `0`; `B^{n−1}` divisible by `D^{n−1} n! L_n n` | true | none |
| 7.5 real size estimates (sampled) | monomial of degree `m ≤ s` on the box | `│Δ│ ≤ m T^{m−1} ‖Δx‖_∞`, summed: `s N_P T^{s−1}` | true | none |
| 8.1, `bijective_secondKind` | Heisenberg `(X,Y,Z)`; `d = 0` | `aX + bY + (c + ab/2)Z`; matrix entry `ab + c`; `deg p̃_l ≤ s^l` | true | R03 (coverage) |
| 8.2 group law, change of basis (sampled) | Heisenberg matrices | `C = c + c′ − a′b` | true; domain misnamed | C01 |
| Conventions 7, 9 | GTZ Def. 6.7, 6.8; GT (A.1); `(X,Z,Y)` | GTZ has three more axioms; `IsNesting` quantifies over every `j`, including the last | definitions are the intended ones | C03 |

- Source locators checked against the text: 13 (GT: Definitions 2.1, 2.3, 2.4, A.1, condition (A.1), Lemmas A.2 (i), A.2 (ii), A.3; GTZ: Definitions 6.7, 6.8, 6.9, Examples 6.10–6.14 as five).
- Library declarations opened at the pins: 24 (among them `Rat.mulHeight₁_eq_max` at Mathlib NumberTheory/Height/NumberField.lean:532, `Matrix.det_le` at LinearAlgebra/Matrix/AbsoluteValue.lean:43, `TauCeti.lie_lowerCentralSeries_le` at TauCeti/Algebra/Lie/LowerCentralSeries.lean:43, `TauCeti.exists_basis_weight_of_antitone` at TauCeti/LinearAlgebra/Basis/Filtration.lean:35, `TauCeti.heisenbergX` at TauCeti/Algebra/Lie/Heisenberg.lean:129); all exist as cited.
- Cross-roadmap citations resolved: ScatteringDiagrams §0.4 (on main; *bchElement*, *BCHGroup*, Dynkin's form, `TauCeti.expAd` all there), ComplexKahlerGeometry §8.2, RepresentationTheory/LieGroups §§3.3 and 5.3 (headings exist on main).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NilpotentLieHeightsAndFiltrations/Suggested.lean`: succeeds, `sorry` the only warning (20 declarations, one of them the definition of R02). Elaborated types compared with the README statements: no binder lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the file's definitions unfolded) on a copy: none of the 19 sorried theorems closes.
- Duplication: no Lyndon words, Lie structure constants, `LieFiltration`, or BCH element in either pin; no other roadmap, open or on main, states the objects of Layers 0–8 (the open consumers cite this roadmap by section).
- No change outside the roadmap folder.

Overlap check: read NilmanifoldsAndNilsequences, GowersInverseTheorem, NilsequenceEquidistribution (open), ScatteringDiagrams, RepresentationTheory/AdoIwasawa (main). Shared objects: the canonical degree–rank filtration (this roadmap owns the Lie-algebra form, NilmanifoldsAndNilsequences 0.5 the group form and cites 4.2); the word-length grading and Dynkin–Specht–Wever identity for `FreeLieAlgebra ℚ (Fin 2)` (ScatteringDiagrams §0.4 owns the two-letter case, this roadmap the general alphabet and ring, as its scope section says). Nothing shared with AdoIwasawa.

Source independence: 9 passages compared with 2 sources (GT, GTZ), none shared; largest share GTZ, 8 of 13 locators; contents compared with GTZ (13 sections and 6 appendices on the inverse theorem): independent. Corwin–Greenleaf, Reutenauer and Serre were not read.

Research link: the filtrations, nesting bases and second-kind coordinates are those of Green–Tao 2012 (Appendix A) and Green–Tao–Ziegler 2012 (§6); the README names Leng–Sah–Sawhney (arXiv:2402.17994) as the consumer of Layers 1, 5 and 6. Rests on GT and GTZ as read, and on the README for the last.

## Not verifiable

- Corwin and Greenleaf, Chapter 1 (strong Malcev bases with the order reversed, Convention 9): a book with no legal open copy found; not read.
- Reutenauer, *Free Lie Algebras*, and Serre, *Lie Algebras and Lie Groups* (Lyndon basis over a commutative ring, Witt's formula, Layer 5): books, cited without theorem numbers; not read. The values of Witt's formula and the Lyndon words in the Checks were recomputed by hand.
- Leng–Sah–Sawhney, arXiv:2402.17994: cited only as a consumer; not opened.
- The published versions of GT and GTZ: I read arXiv v6 and v5; the numbering was not compared with the Annals versions.
- Ownership against NilmanifoldsAndNilsequences, NilsequenceEquidistribution, GowersInverseTheorem and PolynomialOrbitsAndCubeGroups was checked through the roadmap search tools at their heads, not from checkouts.

Automatic checks set aside as false positives: the Lyndon word `xxx'` in the Check of 5.4 was read as a placeholder marker; the TeX-subscript hits on lines 784–785 are inside a code span that runs over two lines (N01 mentions it as form only).

## Source issues

- **Error** in GTZ at Example 6.10, pp. 25–26 of arXiv v5: the source says iterated commutators of `g_j ∈ G_{(i_j,0)}` are trivial when the degrees sum to `d` and there are more than `r` factors; it should be the same with every `i_j ≥ 1` (Heisenberg group, `G_{(1,0)} = G_{(1,1)} = exp span(Y, Z)`, factors `Y`, `X`); affects a stated result.
- **Error** in GTZ at Example 6.10, p. 25 of arXiv v5: the source says that for multidegree at most `(1,1)` the group `G_{(1,1)}` is central in `G_{(0,0)}`; it should be central when `G_{(1,0)}` and `G_{(0,1)}` generate `G` (same Heisenberg example with all three layers `exp span(Y, Z)`); affects nothing.
- **Misprint** in GT at Lemma A.2, condition (A.1), p. 53 of arXiv v6: the source says the nesting condition is imposed for `i = 1, …, m − 1`; it should be for `i = 1, …, m`, otherwise the Heisenberg basis `(X, Z, Y)` qualifies and the triangular form (A.2) fails; affects nothing.

## For the human reviewers

- **Licence.** The README's Provenance section (lines 1005–1022) says the roadmap was extracted from Lean code partly derived from openai/math at `adc7f124` (Apache-2.0). I did not open that repository, so `Suggested.lean` was not compared with it.
- **Not tested.** The Layer 5 statements cite Reutenauer and Serre without theorem numbers and neither book could be read; wording and arrangement were compared only with GT and GTZ.
