# Review of SturmianWordsAndThreeDistances (pull request #2959 at 634540c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three headline theorems were recomputed (complexity `n + 1`, the factor–frequency theorem for rational and irrational slopes, balance) and the proof of 4.2 was read step by step; the move from copied point-set definitions to Tau Ceti's `TauCeti.Rotation.orbitFract` and `TauCeti.Rotation.gaps` is correct at the pin. Two small corrections, neither blocking: the section number of `weyl_criterion` (carried over from the previous review) and a name attributed to SubspaceTheorem in a docstring. Three points are left for a human (one survey as the only opened source, an author-page copy, a same-named outside definition).

## C01 — `weyl_criterion` is in ProbabilisticAndMetricNumberTheory §2.4, not §2.5

A reader who opens §2.5 of that roadmap for the criterion does not find it: on main `weyl_criterion` is proved in "2.4 Weyl criteria for Haar and arbitrary limits", and §2.5 ("Linear and polynomial sequences") has `linear_equidistribution_tfae` and `uniformDistribution_mod_one_tfae` only. The README places it in §2.5 in the route of 2.1 (lines 161–165), in the *Needs:* lines of 2.1 and 3.2 (lines 181–182, 307–308), in the scope paragraph (lines 428–430) and in the supplier contract (line 494). Write "§2.4 `weyl_criterion`" in those places, "§2.4 and §2.5" in the Dependencies of Layers 2 and 3 (lines 194, 322), and the same in the pull request's description ("§2.5 supplies `linear_equidistribution_tfae` and `weyl_criterion`"). The statement used is the one §2.4 makes, so nothing else changes.

## C02 — SubspaceTheorem does not call its complexity function `Function.complexity`

The docstring of `complexity` in `Suggested.lean` (lines 37–38) says the definition is copied from SubspaceTheorem 7.3, "where it is the README's `Function.complexity`". SubspaceTheorem's README 7.3 writes `complexity a n`, and its `Suggested.lean` declares `complexity` in the namespace `TauCetiRoadmap.SubspaceTheorem`; the name `Function.complexity` occurs in neither file. The body copied is identical. Drop the clause, or write "where it is `complexity`".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 definitions; Conventions Check | `α = 1/2`, `3/2`, `1/3`, `ρ = 0` | lower `0101…`, upper `1010…`; `1212…`; `001001…` | as stated |
| 1.1 Fibonacci Check | `α = 2 − φ`, `ρ = α`, 28 letters | `0100101001001010010100100101`; letters exchanged give the source's coding `10110…`, fixed point of `1 → 10`, `0 → 1` | agrees |
| 1.1 where the words differ | `α = √2 − 1`, `ρ = 0` and `ρ = 3 − 5α` | differ at `{0}`; at `{4, 5}` | as stated |
| 1.1 upper through lower | `α ∈ {√2, −√3, 3/5}`, three `ρ`, 50 positions | `upper α ρ = −lower (−α) (−ρ)` every time | holds |
| 1.2 `complexity` | body against SubspaceTheorem `Suggested.lean` | identical `Set.ncard (Set.range …)`; `n = 0` gives `1` | verbatim copy |
| 2.1 complexity `n + 1` | 7 irrational slopes (negative, in `(0,1)`, above `1`), 6 intercepts incl. lattice ones, lower and upper, `n ≤ 7`, 6000 positions | `n + 1` factors in all 672 cases; `α = 3/2 + √2`: `{23, 32, 33}`; `α = 1/2`: 2 factors at `n = 2` | holds; irrationality needed |
| 2.1 Check cut points | `α = 2 − φ`, `n = 3` | `0, 0.2361, 0.6180, 0.8541`; words `001, 010, 100, 101` | as stated |
| 3.2 irrational slopes | same 672 cases | factor set equals `{wₜ}` over the `n + 1` points; empirical frequency within `4.8·10⁻⁴` of the gap from `t` | holds |
| 3.2 rational slopes | `p/q`, `|p| ≤ 9`, `q ≤ 6`, 7 intercepts on and off the lattice, lower and upper, `n ≤ 7`: 12768 cases, exact over a period | `wₜ` distinct; factor set equal; frequency of `w_(tⱼ)` equals `tⱼ₊₁ − tⱼ` exactly; 0 failures | holds |
| 3.2 degenerate | `n = 0`; integer `α` | one point `0`, word `[]` or constant, frequency `1`, `gaps = {1}` | holds |
| 3.2 Checks | Fibonacci, `n = 2, 3` | gaps `0.2361, 0.3820, 0.3820`; `0.2361, 0.3820, 0.2361, 0.1459`; `0.3820 = 0.2361 + 0.1459`; ratio `010 : 101 = 2.6180 = φ²` | as stated |
| 3.2 Consequence in Lean | `rw` with the third clause, then `TauCeti.Rotation.card_toFinset_gaps_le_three` | elaborates: at most three frequency values | usable as stated |
| 4.1 `IsBalanced` | prefixes of all 672 mechanical words; `0011…`, Thue–Morse, `0110…1111` | sums of equal-length factors differ by `≤ 1`; `00`/`11`: `0` vs `2`; `0110`/`1111`: `2` vs `4` | definition separates |
| 4.2, mechanical side | sums `⌊(i+n)α+ρ⌋ − ⌊iα+ρ⌋ ∈ {⌊nα⌋, ⌊nα⌋+1}`; periodic tail gives `|mpα − mc| < 1` for all `m` | `pα = c`, `α` rational | holds |
| 4.2, balanced side | steps 1–5 read; `u = upper α 0` | `a₀ = 0 = I` attained, `aₙ = 1 − {nα}`, `S = 1` not attained, `ρ = 0`; cases `S − I < 1`, `I` not attained, `I` attained all covered | holds |
| 4.2 Lean statement | constant word `0`; `5 + lower (√2 − 1) 0` | left side false (periodic; letters `5, 6`), right side false (irrational slope in `(0,1)` takes both `0` and `1`) | iff consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SubspaceTheorem 7.2 | yes | yes | the hypothesis `¬ ∃ N p, 0 < p ∧ ∀ n ≥ N, a (n + p) = a n` of its transcendence criterion |
| Conventions | ProbabilisticAndMetricNumberTheory §2.5 | yes | yes | counts over `i ≤ n` divided by `n + 1` |
| 1.2 | SubspaceTheorem 7.3 | yes | yes | `complexity`, same body |
| 2.1 | ProbabilisticAndMetricNumberTheory §2.5 `linear_equidistribution_tfae` | yes | yes | (iii) ⇒ (i) at `d = Unit` |
| 2.1 | ProbabilisticAndMetricNumberTheory §2.5 `weyl_criterion` | in §2.4 | yes | C01 |
| 2.1 | ProbabilisticAndMetricNumberTheory §2.5 `uniformDistribution_mod_one_tfae` | yes | yes | third condition to second, intervals `[a, b)` |
| 3.2 | ProbabilisticAndMetricNumberTheory §2.5 (same three) | yes, one in §2.4 | yes | as for 2.1 |

- Source locators checked against the text (AlessandriBerthe1998): §2 pp. 5–6 (lines 205–237), §2.1 pp. 6–8 with Lemma 1 (245–320), balance p. 8 (316–320), §2.3 Theorem 8 p. 11 (432–451), §3 p. 11 (467–470), §4.3 pp. 16–17 (643–670), §5 Theorem 11 and the omitted Lemma 5 (689–716): 7 sampled targets, all right.
- Library declarations opened at the pin: Tau Ceti `Dynamics/Rotation/ThreeGap/Basic.lean` (`orbitFract`, `gaps`, `sort_orbitFract`, `card_orbitFract_of_irrational`, `card_orbitFract_ratCast`, `pos_of_mem_gaps`, `card_gaps`, `sum_gaps`, `gaps_toFinset_subset`, `card_toFinset_gaps_le_three`, `toFinset_gaps_eq_of_card_eq_three`), `Golden.lean` (`gaps_goldenRatio_le_sq_mul`); Mathlib: the seven floor lemmas, `Subadditive.tendsto_lim`, `Irrational.neg`, `Irrational.ne_int`, `UnitAddTorus.mFourier`, `Fintype.prod_unique`, `Filter.limUnder`, `List.HasPeriod.gcd`, `beattySeq`, `compl_beattySeq`. All present with the stated content.
- No Sturmian, mechanical or balanced words in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, declares them.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp`, `simp_all` with the definitions, `exact?`): closes none of the three theorems. The nine elaborated types were compared with the README statements: same generality, no binder lost.
- Dependency check: `depcheck: 28 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed.
- Pull-request text against the head: adds a roadmap; imports, the count of 3 theorems and 6 definitions, and the Tau Ceti suppliers are as the head has them; only the section number of C01 is off.
- Downstream use: factor frequencies take at most three values (Summary; MaximallyEvenSetsAndWellFormedScales 2.4 applies 3.2), 4 clauses: mechanical word → 1.1; factors as `wₜ` over the points → 3.2 with `TauCeti.Rotation.orbitFract`; frequency exists → 3.1, 3.2; multiset equals gaps, hence three values → 3.2 with `TauCeti.Rotation.gaps`, `card_toFinset_gaps_le_three` (written and elaborated).
- Downstream use: balanced aperiodic binary words are mechanical of irrational slope, 4 clauses: letters `0, 1` → statement; balance → 4.1; not eventually periodic → Conventions; mechanical word, `0 < α < 1` irrational → 1.1, 4.2.

Previous review: its C01 (the section of `weyl_criterion`) is not repaired, "§2.5: `weyl_criterion`" stands at line 494: C01 above. It had no finding.

Overlap check: read Equidistribution, RotationDiscrepancy, CombinatoricsOfWords, MaximallyEvenSetsAndWellFormedScales, ImpartialGamesWythoffAndOctalPeriodicity (by search); nothing shared. Equidistribution owns the points, gaps and three-gap theorem (in Tau Ceti, cited); RotationDiscrepancy and CombinatoricsOfWords leave Sturmian words to this roadmap; MaximallyEvenSetsAndWellFormedScales is a consumer that cites 1.1, 3.2 and 4.1.

Source independence: 10 passages compared with 1 source, none shared beyond the seven-word phrase "any two factors of the same length", which the definition forces; largest share AlessandriBerthe1998, 12 of 13 source citations; contents compared with AlessandriBerthe1998: independent (its §2.1 alone covers the subjects of Layers 2, 3 and 4; Layer 1 and the proof of 4.2 are not in it). Lothaire's text was not read.

Research link: The source (Alessandri–Berthé 1998) presents the factor-frequency theorem as equivalent to the three distance theorem of Sós (1958), after Berthé (1996), and the complexity and balance characterisations as Morse–Hedlund (1940) and Coven–Hedlund (1973); rests on AlessandriBerthe1998 §§2.1, 2.3 and its bibliography.

## Not verifiable

- Lothaire, *Algebraic Combinatorics on Words*, Chapter 2, cited for the names "lower" and "upper mechanical word": not read (a commercial book; the README says it was not opened).

## Source issues

- **Misprint** in AlessandriBerthe1998 at Theorem 1, p. 3: the source says the points `iα`, `0 ≤ i ≤ n − 1`, cut the circle into `n + 1` intervals; it should be `0 ≤ i ≤ n` (or `n` intervals); affects nothing.

## For the human reviewers

- Scope: the only source opened is one survey (AlessandriBerthe1998, Enseign. Math. 1998); it states the balance theorem of 4.2 without proof and the README gives its own. Lothaire is cited for terminology and was not opened.
- Licence: AlessandriBerthe1998 was read from a copy on the page of one of its authors (V. Berthé); the README cites that copy's page numbers, not the journal's (103–132).
- Licence: the open roadmap MaximallyEvenSetsAndWellFormedScales reports that `facebookresearch/atlas-lean` defines `IsBalanced` and `IsSturmian` for words over `Bool`. Here `IsBalanced` is on `ℕ → ℤ` by sums (`Suggested.lean` line 86); that repository was not opened.
