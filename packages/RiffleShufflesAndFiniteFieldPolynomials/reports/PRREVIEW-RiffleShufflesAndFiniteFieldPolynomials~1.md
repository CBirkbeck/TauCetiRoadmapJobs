# Review of RiffleShufflesAndFiniteFieldPolynomials (pull request #3453 at 2484b6f)

**Verdict:** accepted

**Summary.** Accepted: no finding. The nine theorems were recomputed exhaustively on small cases as the Lean file states them, degenerate cases included (`q = 0, 1`, `n = 0, 1`, `k = 0`, `q^k < n`, the natural-number subtraction of the Bayer–Diaconis formula), and none failed; all 20 source locators were read at their place and support the statements; every supplier section and library declaration cited exists and says what is claimed of it. There are three small corrections (the scope paragraph says the pins have no Robinson–Schensted–Knuth correspondence, and the pinned Tau Ceti has one; the description calls two suppliers open that are on main; the hypotheses `q ≥ 1` of 1.2 and `a, b ≥ 1` of 1.3 are not needed) and one format note, none blocking. Two points are left to the human reviewers: the licence of an external Lean repository the README credits, and two targets that no source states.

## C01 — The pinned Tau Ceti has the Robinson–Schensted–Knuth correspondence, so the reason given for leaving out Stanley's Schur-measure theorem is not true

Under "Not treated" in "Scope and ownership" (README line 502) the text says "no Robinson–Schensted–Knuth correspondence is available at the pins". A reader concludes that the theorem cannot be stated yet, and a later planner that the correspondence has to be built. At the pin, `TauCeti/Combinatorics/Young/RSK.lean` line 199 defines `TauCeti.rsk n`, an equivalence from `Equiv.Perm (Fin n)` onto pairs of standard Young tableaux of a common shape `μ : n.Partition`, and `TauCeti/Combinatorics/Young/KnuthCorrespondence.lean` line 433 defines `robinsonSchenstedKnuthEquiv` on two-line arrays.

The smallest change is to drop the parenthesis, or to replace it by what this roadmap in fact does not plan (the Schur-function value of the law of the shape).

## C02 — The description calls CombinatoricsOfWords and SymmetricFunctions open, and both are on main; it also repeats the sentence of C01

Under "Builds on" the description says "CombinatoricsOfWords, mine, open" and "SymmetricFunctions by Christopher Miller, open". Both roadmaps are on main, with `IsLyndon` (2.1), `IsCFLFactorization` and `existsUnique_isCFLFactorization` (3.1), `sum_divisors_mul_card_lyndon` (4.1) and `fundamentalQuasisymmetric` (5.1) as cited and with the same bodies as the copies here; so this roadmap has no open supplier. The text that would be right: "on main" for both. Under "Boundaries", "(no Robinson–Schensted–Knuth correspondence at the pins)" would change with C01.

## C03 — The Bayer–Diaconis formula (1.2) and the composition law (1.3) hold for `q = 0` as well, so their positivity hypotheses ask for nothing

The Lean statements carry `hq : 0 < q` (1.2) and `ha`, `hb` (1.3), and the README says "for `q ≥ 1`" and "for `a, b ≥ 1`"; an implementer would look for where they are used and find nowhere. At `q = 0`, `n ≥ 1` the shuffle is the zero measure and the right side of 1.2 is `C(n − 1 − d, n)/0ⁿ = 0`; at `q = 0`, `n = 0` there is one word (the empty one), the mass is `1`, and the right side is `C(0, 0)/0⁰ = 1`. For 1.3 with `a = 0` or `b = 0` and `n ≥ 1` both sides are the zero measure, and for `n = 0` all three are the point mass. The hypotheses of 4.1 and 4.2 are needed (at `q = 0`, `n = 1`: `0 ≠ 1` in 4.1; in 4.2 with `k = 1` the product is `1` and the mass is `0`).

The hypotheses would either be dropped from 1.2 and 1.3, or kept with a sentence in the Conventions that they are there for uniformity with Layer 4 and not used.

## N01 — The README writes multiplicative convolution as `∗`, which in Mathlib is the additive one

The Conventions (line 56) say `Measure.mconv` is "written `∗`", and 1.3 uses it in code font (lines 165, 185); Mathlib's notation for `mconv` is `∗ₘ` and `∗` is `Measure.conv` (`Mathlib/MeasureTheory/Group/Convolution.lean` lines 39 and 42), and the Lean statement uses `∗ₘ`. Writing `∗ₘ` in the README would match.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Convention: `standardize` | `bbaabcccbcbb`; `1010` | ranks `3 4 1 2 5 9 10 11 6 12 7 8` as in Fulman1998 line 162; `1010 ↦ [2,0,3,1]` | agrees | none |
| Convention: `tvDist` | Mathlib's definition at the pin | variation of `μ − ν` on the whole space, so in `[0, 2]`; MarkovChainMixing 5.1 states the same half | agrees | none |
| 1.1 generating polynomial | all `d ≤ 3`, `n ≤ 4`, every `w`, as multisets of monomials; `d = 0`; `n = 0` | both sides equal in every case; `n = d = 2`: `x₀x₁` and `x₀² + x₀x₁ + x₁²`; `w = [2,0,3,1]`: one word, `des(w⁻¹) = 1`, `des(w) = 2` | true | none |
| 1.2 Bayer–Diaconis | all `q ≤ 5`, `n ≤ 5`, every `w`; `q = 0` | law equals `C(q+n−1−d, n)/qⁿ` throughout; `q=2, n=3`: `1/2`, four of `1/8`, reversal `0`; no truncation for `q ≥ 1`; also true at `q = 0` | true | C03 |
| 1.2 Check, 52 cards | `Q = 64, 128`, Eulerian numbers, exact rationals | `0.61355`, `0.33406` | Check true | none |
| 1.3 composition | all `a, b ≤ 3`, `n ≤ 4`, product `(σ τ) x = σ (τ x)`; `a = 0` | convolution equals the `ab`-law in every case; `n = 2`: `9/16 + 1/16 = 5/8 = C(5,2)/16`; zero measures at `a = 0`, `n ≥ 1` | true | C03 |
| 2.1 `I_q(d) = L(q, d)` | `q = 2, 3, 4`, by hand and the Möbius sum; `d = 0` | `2,1,2,3`; `3,3,8,18`; `4,6,20`; Lyndon words on two letters listed, same counts; `d = 0`: `0 = 0` | true | none |
| 3.1 Gessel–Reutenauer | all `q ≤ 3`, `n ≤ 7`; `q = 0` | map of step (c): necklaces primitive, lengths = cycle type, letters kept, image has `qⁿ` elements; inverse of (e) returns the word in every case | true | none |
| 3.1 Checks | Fulman's word; `bca` | `(ab)(ab)(b)(bc)(bcbcc)`, type `1,2,2,2,5`, same along `σ` and `τ`; `bca`: `acb` along `τ`, `abc` along `σ` | Checks true | none |
| 3.2 cycle type and CFL lengths | all `q ≤ 3`, `n ≤ 6`, every `μ` and letter count (Duval factorization); `n = 0` | counts agree for every multiset; `q=2, n=2`: `{1,1}` three times, `{2}` once, both sides; `n = 0`: `1 = 1` at `μ = 0` | true | none |
| 3.3 Diaconis–McGrath–Pitman | `𝔽₂`, `n = 2, 3`; `𝔽₃`, `n = 2`; `n = 0`; general count | `3/4, 1/4` against `3, 1` of `4`; `1/2, 1/4, 1/4` against `4, 2, 2` of `8`; `6/9, 3/9`; both sides `∏ multichoose(·, m_d)` with 2.1 | true | none |
| 4.1 fixed points | all `q ≤ 5`, `n ≤ 5`; `q = 0`, `n = 1` | mean equals `Σ_{j<n} q^(−j)`; `q=2, n=2`: `3/2`; at `q = 0`: `0 ≠ 1`, hypothesis used; source at `pᵢ = 1/a`, `k = 1`: `Σ_{j=1}^n a^(1−j)` | true | none |
| 4.2 three clauses | all `q ≤ 3`, `n ≤ 4`, `k ≤ 3`, powers convolved directly; `k = 0`; `q^k < n` | bound holds, equality at the reversal, half of `tvDist` at most `n(n−1)/(2q^k)`; product `0` when `q^k < n`; `n=2,q=2,k=1`: `1/2 = 1/2`, `1/4 ≤ 1/2` | true | none |
| 4.2 Check, 52 cards | `k = 11, 12` | separation `0.47950`, `0.27754`; bound `1326/2048 = 0.64746` | Check true | none |
| 4.2 against the source | Fulman1998 Theorem 1 at `pᵢ = 1/a` | `C(n,2) (a · a⁻²)^k = n(n−1)/(2a^k)`, with the half-sum distance | agrees | none |
| Scope: no RSK at the pins | pinned Tau Ceti | `TauCeti.rsk` at `Combinatorics/Young/RSK.lean` line 199 | false | C01 |

- Source locators checked against the text: 20, in 5 sources (Stanley2001 lines 14–22, 59–67, 128–161, 268–277, 295–304; Fulman1998 lines 66–69, 82–85, 99–105, 149–177, 214–226, 296–323; Fulman2000 lines 41–44, 490–507, 573–578, 607–616; Fulman2002 lines 55–66; CheboluMinac2011 lines 19–26, 44–75); all support the statements.
- Library declarations opened at the pin: `Tuple.sort`, `Tuple.eq_sort_iff` (`Data/Fin/Tuple/Sort.lean` 84, 182), `IsStable` (`Order/Monotone/Defs.lean` 116), `Measure.uniformOfFinset` (`Probability/Distributions/Uniform.lean` 199), `Measure.mconv` (`MeasureTheory/Group/Convolution.lean` 35), `tvDist` (`MeasureTheory/Measure/TotalVariation/Defs.lean` 62), `Equiv.Perm.partition`, `parts_partition` (`GroupTheory/Perm/Cycle/Type.lean` 564, 574), `galois_poly_separable`, `Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X` (`FieldTheory/Finite/Extension.lean` 179), `Sym.card_sym_eq_multichoose`, `Nat.multichoose_eq`, three `normalizedFactors` lemmas, `Polynomial.Monic.normalize_eq_self`, `Fin.revPerm`, `measurable_of_countable`; Tau Ceti `Polynomial.monicIrreduciblesOfDegree`, `finite_monicIrreduciblesOfDegree` (`RingTheory/Polynomial/Monic/Irreducible.lean` 52, 64), `monicOfCoeff`, `monicOfCoeff_inj`, `monicOfCoeff_coeff` (`RingTheory/Polynomial/Monic/OfCoeff.lean` 64, 95, 136). Neither library has Lyndon words, riffle shuffles or a count of monic irreducibles beyond degree one.
- Cross-roadmap citations resolved on main: 13 (CombinatoricsOfWords 2.1, 3.1, 4.1; SymmetricFunctions 5.1, 5.3; RandomWalksOnFiniteGroups 1.1, its two instances, its scope sentence; MarkovChainMixing 5.1, 5.3; CharacterSumsOverFiniteFields 3.1; ClassicalArithmeticCompletion 2.18, 2.39 (d)). The six copied definitions are character for character those of the suppliers.
- Dependency check: `depcheck: 25 roadmaps, 124 edges, 0 problem(s)`; no upward or cyclic edge. All four suppliers are on main.
- Elaboration of `Suggested.lean`: no error, nine `sorry` warnings and nothing else. The elaborated types of the 18 declarations were compared with the README: generality equal; `[DecidableEq F]` in 3.3 is needed for the normalization instance (the statement does not elaborate without it); `convPow` does not use two section binders, as in the supplier's file.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on a copy: none of the nine theorems closes. Every headline theorem of the README is stated, and the module docstring says so.
- The automatic checks passed; nothing outside the roadmap folder is changed.
- Overlap check: read CombinatoricsOfWords, RandomWalksOnFiniteGroups, SymmetricFunctions (scope sections on main), PerfectSamplingAndMixingTimes, ComparisonOfMarkovChains, MaximallyEvenSetsAndWellFormedScales (scope sections at their heads), and searched every open head and main for riffle shuffles, the Gessel–Reutenauer bijection, the Diaconis–McGrath–Pitman theorem and counts of monic irreducibles; nothing shared. Lyndon words, the Chen–Fox–Lyndon theorem and the Lyndon count are owned by CombinatoricsOfWords and cited; the others treat the top-to-random and transposition shuffles only.

Source independence: 12 passages compared with 5 sources (the statements at the locators of 1.1, 1.2, 1.3, 3.1, 3.3, 4.1, 4.2 and the Theorem 8 sentence of the scope; the routes of 1.1, 1.3, 2.1, 4.1 against the sources' proofs; the description of standardization), none shared: the routes of 2.1, 4.1 and 4.2 are different arguments from the sources'; largest share Fulman1998, 8 of 20 locators; contents compared with Fulman1998 (§1 descriptions and convolution, §2 time to uniform, §3 Gessel's bijection and cycle structure, §4 enumerative applications, §5 inversions and descents): independent, Layer 2 has no counterpart there, its §2 stands in Layer 4, its §§4–5 are not used. The one example word taken from Fulman1998 line 161 is credited.

Research link: Layer 3 is the theorem of Diaconis, McGrath and Pitman (1995) through the bijection of Gessel and Reutenauer (1993); Layer 1 is the Bayer–Diaconis (1992) law as put by Stanley (2001). Fulman (2000, 2001) extends the result to shuffles with cuts and Lie-theoretically (Fulman2000 lines 86–95, Fulman2002 lines 55–68). Rests on the sources read.

## Not verifiable

- The papers of Diaconis–McGrath–Pitman, Gessel–Reutenauer and Bayer–Diaconis are not among the texts held; the README attributes them through Stanley and Fulman, whose texts were read and make the attributions.
- `facebookresearch/atlas-lean` was read at its main branch, not at the commit the README names: `card_sort_eq` is there with the statement the README describes. The second declaration named from it and the Isabelle entry *Finite Fields* were not opened.
- The published versions of the five sources were not compared with the arXiv versions read; the README cites the arXiv numbering.

## Source issues

- **Misprint** in Stanley2001 at §2, the definition of `des` before the display for `U_q`, printed p. 5: the source says the number of descents of `u` is a count over positions of a permutation called `w`; it should be the count for `u` itself; affects nothing.
- **Misprint** in Fulman1998 at Theorem 2, printed p. 4: the source says the bijection restricts to permutations whose descent set lies in the given set, while its proof uses the descent set of the inverse; it should say the inverse (the counts by cycle type agree either way); affects nothing.
- **Misprint** in Fulman1998 at §3, the sentence introducing the bijection `U`, printed p. 4: the source says the map goes onto multisets of necklaces; it should be multisets of primitive necklaces, as its Theorem 2 says; affects nothing.
- **Misprint** in Fulman1998 at the proof of Theorem 1, printed p. 3: the source says the union bound is over events `A_ij`; it should be the events `V_ij` defined two lines before; affects nothing.

## For the human reviewers

- Licence: the README (lines 508–520) credits `facebookresearch/atlas-lean`, `MathlibExt/Probability/RiffleShuffle.lean`, for a counting form of 1.2. Its header points to the repository's LICENSE file, not read. The statement of 1.2 here differs in form and binder names (a law, `q n w`; there a count, `n a π`).
- Scope: 3.2 (README line 334) and the exact minimum of 4.2 (line 437) are marked as proved here, with no source stating them; every other target has a refereed source.
