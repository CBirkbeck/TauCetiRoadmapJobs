# Review of NilpotentLieHeightsAndFiltrations (pull request #3269 at ab0f0a2)

**Verdict:** needs changes

**Summary.** Changes are needed, all three for the same reason: the roadmap states as its own targets results that already have an owner. Witt's dimension formula for free Lie algebras in characteristic zero is a target of AnabelianGeometryAndNonabelianChabauty on main; Lyndon words, their standard factorisation and their number are owned by the open roadmap CombinatoricsOfWords; and the height inequalities of 0.1 are lemmas of the pinned Mathlib and Tau Ceti. The three findings of the previous review are repaired, and every bound, Check and Lean statement I recomputed is correct, including the three new Layer 8 and Layer 1 theorems. There are two small corrections and one format note, none blocking, and one licence question for the human reviewers.

## R01 (P2) — Witt's dimension formula for free Lie algebras in characteristic zero is already a target of AnabelianGeometryAndNonabelianChabauty

5.1 (line 608) asks to prove that the degree-`n` piece of a free Lie algebra on `q` letters has dimension `(1/n) Σ_{m ∣ n} μ(m) q^{n/m}`, the scope section (line 920) lists "Witt's formula" among what this roadmap owns, and `finrank_freeNilpotent` in `Suggested.lean` states it over `ℚ` as a headline. Two roadmaps would then each prove the same theorem, and nothing tells an implementer which statement is the library's.

On main, `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md`, §7.3, "Witt character and the surface relation" (line 8637), constructs the degree-`n` free Lie functor `L_n(H)` of a finite-dimensional vector space in characteristic zero, proves `tr(τ | L_n(H)) = (1/n) Σ_{d ∣ n} μ(d) tr(τ^d | H)^{n/d}`, and lists "Derive the graded dimension formula" in its API; for `τ = id` this is the statement of 5.1 over a field of characteristic zero, and its Check (line 8915) computes the same values `2, 1, 2` that the Check of 5.1 does. That roadmap is earlier in the merge order. The scope section here names it only for unipotent groups as schemes.

The smallest change: in 5.1 and in the scope section, cite AnabelianGeometryAndNonabelianChabauty §7.3 for the dimension of the degree-`n` piece in characteristic zero, and say in one clause what is kept here and how it differs: the rank through the Lyndon basis over every commutative ring (hence every field), and the sum over `n ≤ s` for the quotient by `lowerCentralSeries … s`. `finrank_freeNilpotent` can stay as that truncated statement, with the docstring naming the owner of the per-degree formula.

## R02 (P2) — Lyndon words, their standard factorisation and their number are owned by the open roadmap CombinatoricsOfWords

5.1 defines a Lyndon word (line 599), defines the splitting at the longest proper Lyndon suffix (line 601), and asks to prove that the number of Lyndon words of length `n` on `q` letters is `(1/n) Σ_{m ∣ n} μ(m) q^{n/m}` (line 608). The same three objects are the subject of pull request #2949, which adds the roadmap CombinatoricsOfWords: `TauCetiRoadmap/CombinatoricsOfWords/README.md` 2.1 defines `IsLyndon` by the same condition (line 148), 2.3 proves the standard factorisation at the smallest nonempty proper suffix (line 190; for a Lyndon word this is the longest proper Lyndon suffix, so it is the same splitting), and 4.1 proves `n · L(k, n) = Σ_{d ∣ n} μ(d) k^{n/d}` (line 256). Its scope section lists all three as owned and puts "the bijection of Lyndon words with a basis of the free Lie algebra" outside its scope (line 501), which is exactly what 5.1 adds. As written the definition and the count have two owners and neither roadmap mentions the other.

The smallest change: in 5.1 take the definition, the standard factorisation and the count from CombinatoricsOfWords 2.1, 2.3 and 4.1 (in the `*Needs:*` line and the supplier contracts), keep here the standard bracketing and the basis theorem, and drop the count of words from the list of what this roadmap owns. CombinatoricsOfWords then becomes a supplier that is still an open pull request, which the description should say. If the author prefers to keep the definition here, the scope section has to say so and say which roadmap the other one cites.

## R03 (P2) — The height inequalities of 0.1 are lemmas of the pinned Mathlib and Tau Ceti, and one of them is restated in `Suggested.lean` as a headline

0.1 (lines 156–162) opens with "Prove for rationals" and lists `H(q) ≥ 1`, `H(−q) = H(q)`, `H(q⁻¹) = H(q)`, `H(pq) ≤ H(p) H(q)`, `H(p + q) ≤ 2 H(p) H(q)` and the passage from an integral form to a height. An implementer is asked for six proofs that exist at the pins, and the supplier contracts (line 975) list none of them.

In Mathlib at the pin, `Mathlib/NumberTheory/Height/Basic.lean` has `Height.one_le_mulHeight₁` (line 127), `Height.mulHeight₁_inv` (596), `Height.mulHeight₁_mul_le` (772), `Height.mulHeight₁_neg` (889) and `Height.mulHeight₁_add_le` (899), the last with the factor `2 ^ Height.totalWeight K`, which is `2` for `ℚ` by `totalWeight_eq_finrank` (`NumberField.lean`, line 157). In Tau Ceti at the pin, `Rat.mulHeight₁_intCast_div_le` (`TauCeti/NumberTheory/Height/Rat.lean`, line 123) is `H(x/y) ≤ max(|x|, |y|)` for integers `x` and `y ≠ 0`. `mulHeight₁_le_of_mul_eq_int` in `Suggested.lean` is that lemma with `q = z/D`: on a copy of the file I proved it in six lines, substituting `q = z/D`, applying the lemma and comparing the two maxima.

The smallest change: turn these bullets of 0.1 into citations (the five Mathlib names and the Tau Ceti name, added to the supplier contracts), keep as targets what the pins lack (the height of an integer, the sum of `n` rationals, the passage from heights to an integral form), and remove `mulHeight₁_le_of_mul_eq_int` from `Suggested.lean` and from the Layer 0 line of its module docstring.

## C01 — Two locators cover more than the source states

8.1 (line 840) puts "Prove (GT, Lemma A.2 (i)):" before four bullets. The lemma gives the triangular form and says only that the degrees are `O(1)` and the heights `Q^{O(1)}`; the degree `s` of the `p_l`, the degree `sˡ` of the inverse, the weighted degrees and the criterion for `ψ(t) ∈ F_j` are this roadmap's (I checked each: a word of length `n` in the Dynkin expansion contributes a monomial of degree `n ≤ s`, and inverting `t_l = u_l − p_l(t_{<l})` multiplies the degree by `s` at each step). Likewise 4.3 (line 571) puts "Prove (GTZ, Example 6.11):" before five bullets, of which the example contains the first and the third. A reader who opens the locator to check the sharper statements does not find them. Attach each locator to the bullet it supports, or say that the explicit degrees are proved here.

## C02 — The summary's "or a stated power of it" does not describe the bounds of Layer 1

The first headline of the summary (line 20) says the objects built from the kernel basis "have entries of height at most `r! Mʳ` (or a stated power of it)". The intersection bound of 1.2 is `k · r! · M^{r+1}` and the image bound is `n M²`; neither is a power of `r! Mʳ` (`k` is the number of spanning vectors and is not bounded in terms of `r` and `M`). Write "or the bound stated in Layer 1".

## N01 — Layers 5 and 7 have no theorem-level locators

The Lyndon basis over a commutative ring, the Dynkin–Specht–Wever identity and the word expansions (5.1, 5.2) cite Reutenauer and Serre only as books in the reference list, and the BCH denominator and `ℓ¹` bounds of 7.1 cite nothing. A theorem or section number for the basis theorem and for the identity would let a reader check the generality (every commutative ring) against the source.

## Previous findings

- R01 (4.2, `i_j ≥ 1`): repaired. Line 536 now reads "vanish when `Σ i_j > s`, and when every `i_j ≥ 1`, `Σ i_j = s` and there are more than `r` terms", and the Heisenberg counterexample is a Check (line 557).
- R02 (`lowerCentralFiltration` with `sorry` fields): repaired. Both fields are proved; the definition depends on `propext` and `Quot.sound` only.
- R03 (headlines statable but absent): repaired. `exists_int_generalizedInverse`, `exists_secondKind_polynomial` and `exists_secondKind_mul_polynomial` are stated, and the module docstring names the Lyndon basis as not stated, with the missing carrier.
- C01 (`ψ_e⁻¹(S)`), C02 (`IsNesting`), C03 (the axioms of GTZ, Definition 6.7), C04 (`dynkinProduct_heisenberg` marked as a sanity check), C05 (the Check of 4.2 now separates ranks: I recomputed `F_{(3,3)}` of dimension 2 and `F_{(3,2)} = F_3` of dimension 4): repaired.
- N01 (TeX markup): repaired. N02 (Provenance): reworded; it no longer narrates.
- Both questions are answered in the text (lines 271 and 429–432).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 heights and integral forms; `mulHeight₁_le_of_mul_eq_int` | `−3/4`; `1/2`, `D = 4`; `n` summands | `H = 4`; `max(4, 2) = 4 ≥ 2`; denominator `≤ Hⁿ`, numerator `≤ n Hⁿ` | true; in the pins | R03 |
| 0.4 rational structures | `K ⊇ ℚ` a field | flat, so `baseChange` commutes with `⊓`; names `Submodule.baseChange`, `LieSubmodule.lie_baseChange` exist | true | none |
| 1.1 minors, Cramer | adjugate; `A x = b`; unitriangular `U` | `(n−1)! M^{n−1}`; `n · (n−1)! M^{n−1} M'`; `(UA)_P = T A_P`, `det T = 1` | true | none |
| 1.2 kernel etc.; `exists_int_basis_ker` | `[1 1 1]`; `[2 3]`; `A = 0`, `M = 0` | `(−1,1,0), (−1,0,1)`; `(−3, 2)`; `r = 0`, bound `0!·0⁰ = 1` | true | none |
| 1.2 intersection, preimage | `[u │ −w]` kernel `(a, b)` | `Σ aᵢuᵢ` entries `≤ k · r! Mʳ · M` | true | C02 (summary wording) |
| 1.3; `exists_int_generalizedInverse` | `S = E_Q adj(A_PQ) E_P`, `P = δ − S A`; `A = 0` | `A S A = δ A`; entries of `P`: `0`, `δ` or a minor; `(r−1)! M^{r−1} ≤ r! Mʳ`; `δ = 1, P = 1` | true | none |
| 1.3 quotients | `e_Q = A_PQ⁻¹(u_P − A_PJ e_J)` | coordinates are minors over `δ`: height `≤ r! Mʳ` | true | none |
| 1.4; `exists_basis_subset_adapted_flag` | `ℚ²`, `P₁ = ℚ(1,1)` | basis must contain `(1,1)` | true | none |
| 1.6; `det_mul_mem_int_of_mulVec_mem_int` | `B = (2)`; counting | `{y : 2y ∈ ℤ} = 2⁻¹ℤ`; `δ y = adj(B_P)(By)_P`; `≤ ((2M+1)ⁿ)ⁿ` | true | none |
| 2.2; `lieStructureConst_changeBasis` | `d = 0`; `D = 0`; general | vacuous; `z = 0`; `d³ · M_P² · M · (d−1)! M_P^{d−1}` | true | none |
| 2.3 quotients | `r < d`; `r = 0` | `M(1 + r · r! M_I^r) ≤ d · r! · M · M_I^r` since `1 ≤ (d − r) r! M_I^r` | true | none |
| 3.1; `lowerCentralFiltration`, `lowerCentralFiltration_le` | `n = 0, 1`; rescaling | `F₀ = F₁ = L`; `⌈i/m⌉ + ⌈j/m⌉ ≥ ⌈(i+j)/m⌉` | true | none |
| 3.2; `exists_isAdapted_isNesting(_bounded)` | `(X,Y,Z)`, `(X,Z,Y)`; `s = 0`; nilpotent with ideals `I_j` | nesting, not nesting; `L = 0`; `L` acts on `I_j/I_{j+1}` by a nilpotent character, so `0` | true | none |
| 3.3 associated graded | Heisenberg, `F = (L, RZ, RZ, 0)`; refiltration | `gr₁ = L/RZ`, `gr₂ = 0`, `gr₃ = RZ`, abelian; `σ_j x = 0 ∈ U_j` for `x ∈ F_{j+1}` | true | none |
| 4.2 third bullet and its Checks | Heisenberg, `G_{(1,·)} = span(Y,Z)`; weights `1,1,2`, class 3 | `[Y,X] = −Z`; `dim F_{(3,3)} = 2`, `dim F_{(3,2)} = 4` | true | none |
| `exists_canonicalDegreeRank`, `canonicalLayer_map_le` | `d = 0`; `r = 0`; leaves `m ≥ max(r,1)` | `F_{(0,0)} = F₁`, so `F₁ = ⊤` is needed; `F_{(d,0)} = F_d`; `G_{(d,m)} ⊆ G_{(d,r)}` | true | none |
| 5.1 Witt; `wittNumber`, `finrank_freeNilpotent` | `q = 2`, `n ≤ 5`; `n = 0`; `s = 0` | `2, 1, 2, 3, 6`; `0`; both sides `0` | true; owned elsewhere | R01, R02 |
| 5.2 word expansions | tree with `n` leaves; `[P] = nP` | `ℓ¹` norm doubles at each bracket: `2^{n−1}`; degree 2: `[XY − YX] = 2[X,Y]` | true | none |
| 5.4 free degree–rank models | `x, x'` weight 1, `y` weight 2, `(3,2)`; universal property | 6 words against 8; weight `s`, length `m > r` lands in `G_{(s,m)} = 0` | true | none |
| 6.2 polarisation | `ι = {1,2}`, one block; `ρ(tᵃ)` | `2⁅x,y⁆h₁h₂`, `binom(2,1) = 2`; `a! · e_a(h)` | true | none |
| 7.1; `bchWordCoeff_den`, `sum_abs_bchWordCoeff_le` | `XY, YX, XXY`; `n = 0`; `k = 0`; `ρ = 2/(3k)` | `1/2, −1/2, 1/12`; `2`, `3`; `0 ≤ 20`; `0 ≤ 0`; `g(ρ) = 0.948/0.052 ≈ 18.1 < 20` | true | none |
| 7.2; `dynkinProduct`, `dynkinProduct_heisenberg` | `s = 2` | `X + Y + ½(½[X,Y] − ½[Y,X]) = X + Y + Z/2` | true | none |
| 7.3; `exists_dynkinProduct_coord_polynomial` | divisibility; `ℓ¹`; `M = 0`; conjugation | `n! L_n n ∣ s! L_s²`; `20 (3k/2)ⁿ dⁿ (dM)^{n−1}`; `0⁰ = 1`; `(ad x)ʲ` entries `≤ d^{2j−1} Mʲ` | true | none |
| 7.4; grid and lattice theorems | Heisenberg `Λ₂`, `Λ₁`; `B = 0`; `s = 0` | `(ab' − ba')/2` even; `Z/2 ∉ ℤ³`; `{0}`; `(B/D)^{n−1}/D_s ∈ ℤ` | true | none |
| 8.1; `secondKind`, `bijective_secondKind`, `exists_secondKind_polynomial` | Heisenberg; `d = 0`; `s = 1`; degrees | `aX + bY + (c + ab/2)Z`, matrix entry `ab + c`; vacuous; `p = 0`; `deg t_l ≤ s · s^{l−1}` | true | C01 (locator) |
| 8.2; `exists_secondKind_mul_polynomial` | Heisenberg matrices | `C = c + c' − a'b`; `v_l − t_l − u_l` involves indices `< l` only | true | none |
| Convention 9 against Tau Ceti | `exists_basis_weight_of_antitone` on `k ↦ F_{k+1}` | library: `F_k = span{w > k}`, so `F_j = span{ω ≥ j}`, weights in `[1, N]` | agrees | none |

- Source locators checked against the text: 13 (GT: Definition 2.3 at line 586, Definition A.1 at 2533, condition (A.1) at 2558, Lemma A.2 (i) and (ii) at 2556–2567, Lemma A.3 at 2597; GTZ: Definitions 6.7, 6.8, 6.9 at 1152–1202, Examples 6.10–6.14 at 1210–1261).
- Library declarations opened or elaborated at the pins: 31, all present (among them `Matrix.det_le` at Mathlib LinearAlgebra/Matrix/AbsoluteValue.lean:43, `Rat.mulHeight₁_eq_max` at NumberTheory/Height/NumberField.lean:532, `TauCeti.exists_basis_weight_of_antitone` at TauCeti/LinearAlgebra/Basis/Filtration.lean:35, `TauCeti.lie_lowerCentralSeries_le` at TauCeti/Algebra/Lie/LowerCentralSeries.lean:43, `TauCeti.expAd` at TauCeti/Algebra/Lie/InnerAutomorphism.lean:109, `Matrix.mulHeight` at TauCeti/NumberTheory/Height/Matrix.lean:79).
- Cross-roadmap citations resolved on main: ScatteringDiagrams §0.4 (line 255; *bchElement*, *BCHGroup*, Dynkin's form with right-normed brackets, `TauCeti.expAd`), ComplexKahlerGeometry §8.2 (line 3229), RepresentationTheory/LieGroups §§3.3 and 5.3 (lines 561, 890); the five other roadmaps named in the scope section exist.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NilpotentLieHeightsAndFiltrations/Suggested.lean`: succeeds, `sorry` the only warning (22 sorried theorems, no sorried definition). Elaborated types of all declarations compared with the README: no binder lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a copy: none of the 22 theorems closes. `mulHeight₁_le_of_mul_eq_int` closes in six lines from `Rat.mulHeight₁_intCast_div_le` (R03).
- Duplication by object: neither pin has Lyndon words, structure constants of an arbitrary basis, `LieFiltration`, or a BCH element (Tau Ceti's `IsSl2System.structureConstant` is the root-vector constant, another object).
- No change outside the roadmap folder; pins in the description (`1b1ccf4b`, `2fd255d`) agree with the manifest.

Overlap check: read NilmanifoldsAndNilsequences, GowersInverseTheorem, NilsequenceEquidistribution, PolynomialOrbitsAndCubeGroups (open; they cite this roadmap by section and own the group forms), ScatteringDiagrams and RepresentationTheory/AdoIwasawa (main), and, found by searching for the objects, CombinatoricsOfWords (open) and AnabelianGeometryAndNonabelianChabauty (main). Shared: Lyndon words, standard factorisation and their count, owner CombinatoricsOfWords (R02); Witt's dimension formula in characteristic zero, owner AnabelianGeometryAndNonabelianChabauty §7.3 (R01); the word-length grading and Dynkin–Specht–Wever for two letters over `ℚ`, owner ScatteringDiagrams §0.4, as the scope section says. Nothing shared with AdoIwasawa.

Source independence: 9 passages compared with 2 sources (GT, GTZ), none shared; largest share GTZ, 9 of 15 locators; contents compared with GTZ (sections on the inverse theorem, §6 on orderings and filtrations): independent. Corwin–Greenleaf, Reutenauer and Serre were not read.

Research link: the filtrations, nesting bases and coordinates of the second kind are those of Green–Tao 2012 (Appendix A) and Green–Tao–Ziegler 2012 (§6), both read; the README names Leng–Sah–Sawhney (arXiv:2402.17994) as the consumer of Layers 1, 5 and 6. Rests on GT and GTZ as read, and on the README for the last.

## Not verifiable

- Corwin and Greenleaf, Chapter 1 (strong Malcev bases with the order reversed, Convention 9): no legal open copy; not read.
- Reutenauer, *Free Lie Algebras*, and Serre, *Lie Algebras and Lie Groups* (Layer 5): books cited without theorem numbers; not read. Witt's numbers and the Lyndon words of the Checks were recomputed by hand.
- The published versions of GT and GTZ: arXiv v6 and v5 were read; the numbering was not compared with the Annals versions.
- openai/math at `adc7f124` (Provenance): not opened.

Automatic checks set aside as false positives: the Lyndon word `xxx'` in the Check of 5.4 was read as a placeholder marker.

## Source issues

- **Error** in GTZ at Example 6.10, pp. 25–26 of arXiv v5: the source says iterated commutators of `g_j ∈ G_{(i_j,0)}` are trivial when the degrees sum to `d` and there are more than `r` factors; it should be the same with every `i_j ≥ 1` (Heisenberg group, `G_{(1,0)} = G_{(1,1)} = exp span(Y, Z)`, factors `Y`, `X`); affects a stated result.
- **Error** in GTZ at Example 6.10, p. 25 of arXiv v5: the source says that for multidegree at most `(1,1)` the group `G_{(1,1)}` is central in `G_{(0,0)}`; it should be central when `G_{(1,0)}` and `G_{(0,1)}` generate `G` (Heisenberg group with all three layers `exp span(Y, Z)`); affects nothing.
- **Misprint** in GTZ at Example 6.11, p. 26 of arXiv v5: the source says the total-degree filtration is the join over multidegrees of total degree at most `i`, and writes `d` for the total degree of the generating commutators; it should be total degree at least `i`, and `d′`; affects nothing.
- **Misprint** in GT at Lemma A.2, condition (A.1), p. 53 of arXiv v6: the source says the nesting condition is imposed for `i = 1, …, m − 1`; it should be for `i = 1, …, m`, otherwise the Heisenberg basis `(X, Z, Y)` qualifies and the triangular form (A.2) fails; affects nothing.

## For the human reviewers

- **Licence.** The README's Provenance section (lines 1016–1035) says a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0) contains weaker forms of Layers 1–7. That repository was not opened, so `Suggested.lean` was not compared with it.
- **Not tested.** Layer 5 cites Reutenauer and Serre without theorem numbers and neither book could be read; wording and arrangement were compared only with GT and GTZ.
- **Status.** The description says the pull request is a draft pending the author's own read-through.
