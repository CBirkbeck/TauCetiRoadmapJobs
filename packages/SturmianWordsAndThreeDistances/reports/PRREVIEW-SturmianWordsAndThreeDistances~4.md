# Review of SturmianWordsAndThreeDistances (pull request #2959 at 21e42aa)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since the last review adds a credit of four outside Lean developments and `core = true`; every repository, file, declaration, hypothesis and commit it names was opened and is as described, and the reduction it states (complexity `n + 1` for every irrational slope from the case `0 < α < 1` by a shift of letters) was recomputed. Two small corrections carried over from the last review (the section of `weyl_criterion`, a name attributed to SubspaceTheorem) and two format notes, none blocking. Four points are left for a human (sources and licences).

## C01 — `weyl_criterion` is in ProbabilisticAndMetricNumberTheory §2.4, not §2.5

A reader who opens §2.5 of that roadmap for the criterion does not find it: on main `weyl_criterion` is proved in "2.4 Weyl criteria for Haar and arbitrary limits", and §2.5 ("Linear and polynomial sequences") has `linear_equidistribution_tfae` and `uniformDistribution_mod_one_tfae` only. The README places it in §2.5 in the route of 2.1 (lines 169–172), in the *Needs:* lines of 2.1 and 3.2 (lines 188–189, 316–317), in the scope paragraph (lines 478–479) and in the supplier contract (line 543). Write "§2.4 `weyl_criterion`" there, "§§2.4 and 2.5" in the Dependencies of Layers 2 and 3 (lines 201, 331), and the same in the pull request's description ("§2.5 supplies `linear_equidistribution_tfae` and `weyl_criterion`"). The statement used is the one §2.4 makes, so nothing else changes.

## C02 — SubspaceTheorem does not call its complexity function `Function.complexity`

The docstring of `complexity` in `Suggested.lean` (lines 37–38) says the definition is copied from SubspaceTheorem 7.3, "where it is the README's `Function.complexity`". SubspaceTheorem's README 7.3 writes `complexity a n`, and its `Suggested.lean` declares `complexity` in the namespace `TauCetiRoadmap.SubspaceTheorem`; `Function.complexity` occurs in neither file. The body copied is identical. Drop the clause, or write "where it is `complexity`".

## N01 — The Summary's credit reads as if both repositories prove both headlines

"The first and the third headline are already proved in Lean outside Tau Ceti … in google-deepmind/formal-papers-2021 and RaggedR/continued-fractions" (lines 30–31): the second repository proves the first only, as the README's own Scope paragraph says ("It does not treat balance"). Would read exactly as "the first in both, the third in the former".

## N02 — The outside declarations are named without a commit, and one without its namespace

The Prior formalization bullets describe repositories that change (two were pushed this month); the pull request's description gives the commits at which the statements hold (`44d59df0`, `0c3bbd35`, `6fbdced1`, `ddfd8d4f`), the README does not. Adding the commit to each bullet would keep them checkable. `exists_slope_and_frequency_of_isBalancedOnLetter` is `InfiniteWord.exists_slope_and_frequency_of_isBalancedOnLetter`.

## Previous findings

- The review of `634540c` had no finding (no R01). Its small corrections: C01 not repaired, "§2.5: `weyl_criterion`" stands at line 543 (C01 above); C02 not repaired, "where it is the README's `Function.complexity`" stands at `Suggested.lean` line 38 (C02 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.1, added sentence: other slopes reduce to `(0, 1)` by adding `m` to every letter | `α₀ ∈ {√2 − 1, (3 − √5)/2, √3 − 1}`, `m ∈ {−3, −1, 1, 2}`, 4 intercepts, lower and upper, 400 letters | letter of slope `α₀ + m` equals letter of `α₀` plus `m` every time; `√2`, `ρ = 0.3`: `121121212112` against `010010101001` | holds |
| 2.1 complexity, slopes outside `(0, 1)` | same 96 words, `n ≤ 6`, 3000 positions | `n + 1` factors in every case | holds |
| 4.2, added sentence: outside theorems (intercept in `[0, 1)`) give 4.2 for binary words | same words, `ρ ∈ {−1.7, 2.25}` against `ρ − ⌊ρ⌋` | words identical, so "some intercept" and "intercept in `[0, 1)`" agree | holds |
| 3.2, added sentence: outside result gives existence of frequencies only | `tendsto_cylinderCount_div_cylinderFreq` read | irrational `φ ∈ (0, 1)`, words `ℤ → Fin 2`, limit an integral over `t ∈ [0, 1]`; no gap or point `{−kα}` in it | as described |
| Prior formalization, formal-papers-2021 | three theorems and four definitions read in `SturmianMorseHedlund.lean`, `MechanicalWords.lean` | `ℕ → Bool`; `lowerMechSeq α ρ n = decide (floor difference = 1)`; slope in `Set.Ioo 0 1`, every `ρ`; iff with `ρ ∈ Set.Ico 0 1`; iff with balanced and not eventually periodic | as described |
| Prior formalization, RaggedR/continued-fractions | `lean/Sturmian.lean`, 4524 lines | `ncard_factors_code`, `ncard_factors_codeUp`: `Irrational α`, `0 < α < 1`, value `m + 1`; `isSturmian_iff_mechanical`: `ℓ k ≤ 1`, lengths `m ≥ 1`; no occurrence of "balanc"; no licence file | as described |
| Prior formalization, PaperLib | `InfiniteWord.lean`, `SturmianWords.lean` | `morse_hedlund_oneSided` (finite alphabet), `IsSturmianOneSided.isBalancedWord` (`[Finite α]`), slope `α₀ ∈ [0, 1]` with prefix density tending to it | as described |

The rows for the untouched statements stand as in the previous review, of `634540c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ProbabilisticAndMetricNumberTheory §2.5 `linear_equidistribution_tfae` | yes | yes | unchanged |
| 2.1 | ProbabilisticAndMetricNumberTheory §2.5 `weyl_criterion` | in §2.4 | yes | C01 |
| 2.1 | ProbabilisticAndMetricNumberTheory §2.5 `uniformDistribution_mod_one_tfae` | yes | yes | unchanged |
| 3.2 | ProbabilisticAndMetricNumberTheory §2.5 (same three) | yes, one in §2.4 | yes | as for 2.1 |

- Outside declarations opened: 11 named in the README, in 6 files of 4 repositories, at their default branches; the 4 commits of the description exist. All present with the stated hypotheses.
- Changed passages: 5 in the README (Summary, 2.1, 3.2, 4.2, Scope) and `metadata.toml` (`core = true`, right for combinatorics on words). No statement, section, target, source or Lean declaration changed.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else. The file is unchanged since `634540c`.
- Dependency check: `depcheck: 134 roadmaps, 644 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Automatic checks: all passed.
- Pull-request text against the head: the Prior formalization paragraph, the commits and `core = true` are as the head has them; only the section number of C01 is off.
- Filed text: none found.

Overlap check: read Equidistribution, RotationDiscrepancy, CombinatoricsOfWords, MaximallyEvenSetsAndWellFormedScales, ImpartialGamesWythoffAndOctalPeriodicity (by search); nothing shared. Equidistribution owns the points, gaps and three-gap theorem (in Tau Ceti, cited); MaximallyEvenSetsAndWellFormedScales is a consumer.

Source independence: changed passages only: 5 passages compared with AlessandriBerthe1998 and with the docstrings of the 11 outside declarations, none shared beyond "irrational slope … in `(0, 1)` and intercept … in `[0, 1)`", which the statement forces; largest share AlessandriBerthe1998, 12 of 13 source citations; arrangement not compared again (no layer added, removed or reordered).

Research link: The source (Alessandri–Berthé 1998) presents the factor-frequency theorem as equivalent to the three distance theorem of Sós (1958), after Berthé (1996), and the complexity and balance characterisations as Morse–Hedlund (1940) and Coven–Hedlund (1973); rests on AlessandriBerthe1998 §§2.1, 2.3 and its bibliography.

Scope: mainstream mathematics — combinatorics on words; headlines stated in Alessandri–Berthé, L'Enseignement Mathématique (2) 44 (1998) (journal verified on the MaRDI record of Zbl 0997.11051; volume and pages as the README gives them), after Morse–Hedlund, Amer. J. Math. 1940 (source's bibliography). No cited author or repository owner matches the pull request's author. Lowest rung: Tau Ceti's three-gap files.

## Not verifiable

- Lothaire, *Algebraic Combinatorics on Words*, Chapter 2, cited for the names "lower" and "upper mechanical word": not read (a commercial book; the README says it was not opened).
- Volume and page range of AlessandriBerthe1998 (44, 103–132): the record read gives the journal only; the zbMATH page refused the request.

## Source issues

- **Misprint** in AlessandriBerthe1998 at Theorem 1, p. 3: the source says the points `iα`, `0 ≤ i ≤ n − 1`, cut the circle into `n + 1` intervals; it should be `0 ≤ i ≤ n` (or `n` intervals); affects nothing.

## For the human reviewers

- Scope: the only source opened is one survey (AlessandriBerthe1998, Enseign. Math. 1998); it states the balance theorem of 4.2 without proof and the README gives its own. Lothaire is cited for terminology and was not opened.
- Licence: AlessandriBerthe1998 was read from a copy on the page of one of its authors (V. Berthé); the README cites that copy's page numbers, not the journal's (103–132).
- Licence: RaggedR/continued-fractions has no licence file; three Apache-2.0 repositories of google-deepmind are credited too. The README says nothing is taken; names, carriers (`ℕ → ℤ` against `Bool`, `ℕ`, `Fin 2`) and statements in `Suggested.lean` differ from theirs.
- Licence: the open roadmap MaximallyEvenSetsAndWellFormedScales reports that `facebookresearch/atlas-lean` defines `IsBalanced` and `IsSturmian` for words over `Bool`. Here `IsBalanced` is on `ℕ → ℤ` by sums (`Suggested.lean` line 86); that repository was not opened, and the README's Prior formalization does not name it.
