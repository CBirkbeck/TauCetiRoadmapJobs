# Review of RiffleShufflesAndFiniteFieldPolynomials (pull request #3453 at 2484b6f)

**Verdict:** accepted

**Summary.** Accepted: every statement was recomputed exhaustively on small cases (including `q = 0, 1`, `n = 0, 1` and the natural-number subtraction in the Bayer–Diaconis formula) and none failed; every source locator was read at its place in Stanley, the three Fulman papers and Chebolu–Mináč and supports the statement it is attached to; the four supplier roadmaps state what is cited. There are two small corrections (a claim that Tau Ceti has no Robinson–Schensted correspondence, which the pin contradicts, and a description that still calls SymmetricFunctions an open pull request) and one format note, none blocking. One point is left for the human reviewers: the credited external Lean repository was not opened.

## C01 — Tau Ceti at the pin does have the Robinson–Schensted correspondence, so the stated reason for leaving out Stanley's Schur-measure theorem is not true

In "Scope and ownership", under "Not treated" (README line 502), the text says "no Robinson–Schensted–Knuth correspondence is available at the pins"; the pull request description repeats it under "Boundaries". A reader concludes that the theorem cannot be stated yet. The pinned Tau Ceti has `TauCeti.rsk n : Equiv.Perm (Fin n) ≃ Σ μ : n.Partition, StandardYoungTableau … × StandardYoungTableau …` (`TauCeti/Combinatorics/Young/RSK.lean`, line 199, "The Robinson–Schensted correspondence for permutations"), with the shape of `rsk n σ` identified in `Equiv.Perm.rowLens_ofPartition_rsk_apply`, and Knuth's correspondence for two-line arrays in `TauCeti/Combinatorics/Young/KnuthCorrespondence.lean`. Stanley's theorem needs only the shape of a permutation.

The smallest change: drop the parenthesis and leave the theorem as outside this roadmap's subject (the cycle structure), or replace the parenthesis by what is in fact not planned here, the Schur-function value of the law; the same sentence in the description would change with it.

## C02 — The description calls SymmetricFunctions an open pull request, but it is on main

Under "Builds on" the description says "SymmetricFunctions by Christopher Miller, open", and the dependency block lists it among the suppliers that "merge first". The roadmap is on main, with `fundamentalQuasisymmetric` in its section 5.1 and the same body as the copy here, so only CombinatoricsOfWords remains an open supplier. The text that would be right: "SymmetricFunctions by Christopher Miller, on main", with the dependency block reduced to CombinatoricsOfWords.

## N01 — The Conventions write convolution as `∗` while the Lean file uses Mathlib's `∗ₘ`

In the Conventions (README line 56) and in 1.3, "written `∗`" would read "written `∗ₘ`" to match `Measure.mconv`'s notation and `riffleShuffle_mconv`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Convention: `standardize` | `i = 311431` (Stanley's example); `bbaabcccbcbb` | ranks `412653`; `3 4 1 2 5 9 10 11 6 12 7 8`, as in both sources | agrees | none |
| 1.1 generating polynomial | all `d ≤ 3`, `n ≤ 5`, all `w`; `w = [2,0,3,1]` | monomial multisets equal in every case; class of `w` is the one word `1010`; `des(w)` variant differs in 132 cases | true | none |
| 1.2 Bayer–Diaconis | `q ≤ 5`, `n ≤ 6` (`q ≤ 3`), `n ≤ 5` otherwise; `q = 1`; `n = 0`; truncated subtraction | masses equal `C(q+n−1−d, n)/qⁿ` everywhere; `q=2,n=3`: `1/2`, four of `1/8`, `0`; `q=2,n=2`: `3/4, 1/4` | true | none |
| 1.2 Check, 52 cards | `k = 6, 7` | exact distance `0.61355`, `0.33406` | Check true | none |
| 1.3 composition | `a, b ≤ 4`, `n ≤ 4` (`n ≤ 3` when `ab > 8`), both orders, Mathlib's `(σ * τ) x = σ (τ x)` | convolution equals the `ab`-law in all cases; `n=2`: `5/8` both sides | true | none |
| 2.1 `I_q(d) = L(q, d)` | `𝔽₂` (`d ≤ 6`), `𝔽₃` (`d ≤ 5`), `𝔽₅` (`d ≤ 4`) by factoring; `q = 4` by Gauss's formula; `d = 0` | `2,1,2,3,6,9`; `3,3,8,18,48`; `5,10,40,150`; `4,6,20,60`; `0 = 0` with the suffix definition of `IsLyndon` | true | none |
| 3.1 Gessel–Reutenauer | `q ≤ 2`, `n ≤ 7`; `q = 3`, `n ≤ 6`; `q = 0` | map of (c) injective, image all Lyndon, lengths = cycle type, letters preserved; `qⁿ` multisets; `q=0`: 1 for `n=0`, else 0 | true | none |
| 3.1 Checks | `bca`; Fulman's word | along `τ`: `acb`, along `σ`: `abc`; `(ab)(ab)(b)(bc)(bcbcc)` both ways | Checks true | none |
| 3.2 cycle type vs CFL lengths | `q ≤ 3`, `n ≤ 7`; `q = 4`, `n ≤ 5`; `q = 0` | the two counts agree for every multiset | true | none |
| 3.3 Diaconis–McGrath–Pitman | `𝔽₂` `n ≤ 6`, `𝔽₃` `n ≤ 5`, `𝔽₅` `n ≤ 4`; `n = 0` | factorization-type counts equal cycle-type counts for every `μ`; `n=0`: both `1` at `μ = 0` | true | none |
| 4.1 fixed points | `q ≤ 5`, `n ≤ 5`; `n = 0` | mean equals `Σ_{j<n} q^(−j)`; `q=2,n=2`: `3/2`; `n=0`: `0` | true | none |
| 4.2 three clauses | `q ≤ 3`, `n ≤ 4`, `k ≤ 3`, powers convolved directly; `k = 0`; `Q < n` | lower bound holds, equality at reversal, `tvDist/2 ≤ n(n−1)/(2q^k)`; product `0` when `Q < n` | true | none |
| 4.2 Check, 52 cards | `k = 11, 12` | separation `0.47950`, `0.27754`; bound `0.64746` | Check true | none |
| Convention: `tvDist` | Mathlib's definition | module text gives values in `[0, 2]`; half is the usual distance | agrees | none |
| Scope: no RSK at the pins (C01) | pinned Tau Ceti | `TauCeti.rsk` at `Combinatorics/Young/RSK.lean:199` | false | C01 |

- Source locators checked against the text: 19, in 5 sources (Stanley: Theorem 2.1 p. 4, display p. 5, p. 2, Theorem 2.4 p. 8, Theorem 3.1 p. 9; Fulman 1998: Description 4, Proposition 1, Theorem 1, §3, Theorem 2, Theorem 3, Corollary 2 with Remark 1; Fulman 2000: §1 p. 3, Theorem 8 p. 14, p. 15, p. 16; Fulman 2002: §1 p. 4; Chebolu–Mináč pp. 1–2). All support the statements as written.
- Library declarations opened at the pin: 21 (among them `Tuple.eq_sort_iff` `Data/Fin/Tuple/Sort.lean:182`, `IsStable` `Order/Monotone/Defs.lean:116`, `Equiv.Perm.partition` `GroupTheory/Perm/Cycle/Type.lean:564`, `Measure.mconv` `MeasureTheory/Group/Convolution.lean:35`, `tvDist` `MeasureTheory/Measure/TotalVariation/Defs.lean:62`, `natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X` `FieldTheory/Finite/Extension.lean:179`, `Polynomial.monicIrreduciblesOfDegree` `TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean:52`, `monicOfCoeff` `…/Monic/OfCoeff.lean:64`). `Polynomial.factorDegrees` in Tau Ceti is for `ℤ[X]` modulo a prime only, so it is no duplicate of the factorization type used in 3.3.
- Cross-roadmap citations resolved: CombinatoricsOfWords 2.1, 3.1, 4.1 (open, new roadmap), SymmetricFunctions 5.1 and 5.3, RandomWalksOnFiniteGroups 1.1 and Conventions, MarkovChainMixing 5.1 and 5.3, ClassicalArithmeticCompletion 2.18 and 2.39 (d), CharacterSumsOverFiniteFields 3.1 (all on main). The six copied definitions and instances have the suppliers' bodies.
- Automatic checks: all passed. Elaboration: `sorry` is the only warning (9). `#check`-level signatures compared with the README: equal generality; `convPow` drops `[Fintype G] [MeasurableSingletonClass G]`, as its supplier's does, and its type needs neither.
- One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`) on a copy: none of the 9 theorems closes. No padding found; all headline theorems of the Summary are stated.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`.

Overlap check: read CombinatoricsOfWords, PerfectSamplingAndMixingTimes, ComparisonOfMarkovChains, MaximallyEvenSetsAndWellFormedScales, RandomWalksOnFiniteGroups, SymmetricFunctions, MarkovChainMixing; nothing shared (Lyndon words, the Chen–Fox–Lyndon theorem and the Lyndon count: CombinatoricsOfWords; convolution powers: RandomWalksOnFiniteGroups; separation distance and the top-to-random shuffle: MarkovChainMixing; riffle shuffles are outside RandomWalksOnFiniteGroups by its own scope section).

Source independence: 24 passages compared with 5 sources (the 19 locators and 5 further passages: the routes of 1.1, 1.3 and 3.1, the Conventions on standardization, the docstring of 3.3), none shared; one twelve-letter example word is taken from Fulman 1998 with attribution and recomputed; largest share Fulman 1998, 8 of 20 locators; contents compared with Fulman 1998 (§§1–5): independent (its §2 is the last target here, Layer 2 has no counterpart, its §§4–5 are unused).

Research link: The headline is the theorem of Diaconis, McGrath and Pitman (1995), with the Bayer–Diaconis (1992) law and the Gessel–Reutenauer (1993) bijection; Fulman (1998, 2000, 2002) and Stanley (2001) build on them (biased shuffles, cuts, semisimple conjugacy classes). Rests on the README's sources, read at Fulman 2002 §1 and Stanley §§1–3.

## Not verifiable

- The primary papers of Diaconis–McGrath–Pitman, Gessel–Reutenauer and Bayer–Diaconis were not opened; the README gives no locator into them and attributes them through Stanley and Fulman, which were read.
- The external repository `facebookresearch/atlas-lean` and the Isabelle entry *Finite Fields* credited under "Related formal work" were not opened; the statements attributed to them were not compared.

## Source issues

- **Misprint** in Stanley2001 at §2, after Theorem 2.1, p. 5: the source says the descent number of `u` counts the places where `w` descends; it should be where `u` descends; affects nothing.
- **Misprint** in Fulman1998 at the proof of Theorem 1, p. 3: the source says the union bound is over events `A_ij`; it should be the events `V_ij` just defined (two rows equal); affects nothing.

## For the human reviewers

- **Licence.** README "Scope and ownership" (lines 508–520) credits `facebookresearch/atlas-lean` for the counting form of 1.2; the repository was not read, so its licence and any resemblance of `standardize` or 1.2 to it were not checked.
