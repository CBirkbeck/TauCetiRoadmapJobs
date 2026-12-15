# Review of MaximallyEvenSetsAndWellFormedScales (pull request #3456 at f330626)

**Verdict:** accepted

**Summary.** Accepted: every statement of the README and of `Suggested.lean` was recomputed on every subset of `ℤ/cℤ` for `c ≤ 12` (with the junk values of the Lean definitions) and no instance fails; the sampled locators agree with the texts; the supplier sections state what is used; and the earlier small correction and format note are repaired. There is one small correction (the two-gap theorem 4.2 is called "not a target" although the library does not contain it) and one format note, neither blocking. Two questions of scope and one of reuse are left for the human reviewers.

## C01 — The two-gap theorem 4.2 is a headline theorem that the text calls "not a target", although the pinned Tau Ceti does not state it

A reader who plans the work concludes that Layer 4 asks for nothing, yet after the ten targets are done the library still has no two-gap characterisation: it exists only as a proof inside `TauCetiRoadmap/MaximallyEvenSetsAndWellFormedScales/Suggested.lean` (`card_toFinset_gaps_eq_two_iff` with five private steps, lines 190–309, no `sorry`; its axioms are `propext`, `Classical.choice`, `Quot.sound`). At the pin, `TauCeti/Dynamics/Rotation/ThreeGap/ContFract.lean` has only the case of a convergent denominator (`TauCeti.Rotation.gaps_convDen_add_two`) and `Golden.lean` the golden rotation (`TauCeti.Rotation.card_toFinset_gaps_goldenRatio_eq_two_iff`). The sentences are in the summary (lines 35–37, "it is not a target, and the roadmap has ten targets"), in 4.2 (line 461) and in the scope section (lines 532–534).

The smallest change is to the wording: say that 4.2 is a target whose complete proof the Lean file supplies, to be moved into the library as it stands (eleven targets), or say where in Tau Ceti the statement is to live. The proof itself may stay.

## N01 — The `*Needs:*` line of 4.2 (lines 507–514) omits declarations its route names: `TauCeti.Rotation.card_orbitFract_of_irrational`, `TauCeti.Rotation.gaps_zero`, `TauCeti.Rotation.gaps_one`, `TauCeti.Rotation.returnPos_lt`, `TauCeti.Rotation.returnNeg_lt`, `TauCeti.Rotation.etaPos_pos`, `TauCeti.Rotation.etaNeg_pos`, `Real.convDen_pos`, `Real.not_terminatedAt_of_convDen_lt`, `Real.convErr_zero` and `Real.abs_convErr_mul_convDen_succ_add_abs_convErr_succ_mul_convDen`. All exist at the pin and are in the supplier contracts; listing them would make the line complete.

## Previous findings

The previous review (of `a6082dd`) had no finding.

- C01 (the description omitted Equidistribution 4.3) — repaired: the head cites no section of Equidistribution; 4.2 now rests on the pinned library ("Tau Ceti's three-gap theorem and continued fractions. No other layer of this roadmap."), and the description says "both on main, neither a dependency".
- N01 (no contract entry for the Tau Ceti declarations) — repaired: "### From Tau Ceti" lists each file with its declarations.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1, 2.2, 2.5 | SturmianWordsAndThreeDistances 1.1 | yes, at the head of its open pull request | yes: `lowerMechanical α ρ n = ⌊(n + 1)α + ρ⌋ − ⌊nα + ρ⌋`, real `α`, `ρ` | the Lean body here is identical to that file's |
| Conventions, 2.1, 2.2 | SturmianWordsAndThreeDistances 4.1 | yes | yes: `IsBalanced`, factor sums differ by at most `1`, words `ℕ → ℤ` | identical body |
| 2.4 | SturmianWordsAndThreeDistances 3.2 | yes | yes: first assertion, for every real `α`: factors of length `n` are the image of `orbitFract (−α) (n + 1)` | rational slope covered explicitly there |
| Scope | SturmianWordsAndThreeDistances 4.2 | yes | yes: aperiodic words only, as the scope says | not used |
| Conventions, 2.4 | SubspaceTheorem 7.3 | yes, on main | yes: `complexity`, `Set.ncard` of the factors of length `n` | identical body; definition only |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 definitions, Checks | C major; `jSet 12 7 0`, `12 7 5`, `12 5 0`, `12 8 0`; harmonic minor; `{0,1,2,6,7}`; cluster; whole-tone | steps `2212221`; spans ℓ=2 `4,3,3,4,4,3,3`, ℓ=3 five six times, six once; sets as printed; geodesic sum 36, 21 maximisers up to translation; cluster `{1,8},{2,9},{3,10},{4,11}` | holds | none |
| 1.2 J-representation | all subsets, `c ≤ 12`, `d = 0 … c`, `m ∈ [−3c, 3c)` | set of J-sets = set of maximally even `d`-sets, every `(c, d)`; `∅` both sides; 12 J-sets for `(12, 7)` | holds | none |
| 1.3 rotation and count | all pairs of maximally even sets of equal size, `c ≤ 12` | `c = 12`: counts `1,12,6,4,3,12,2,12,3,4,6,12,1` = `12/gcd(12,d)`; every pair a translate | holds | none |
| 2.1 step word TFAE | all subsets `c ≤ 12`, `ρ` over multiples of `1/(2d)`; `d = 0` (`c/0 = 0`) | three conditions equal on every subset; C major `ρ = 5/7` gives `2212221` | holds | none |
| 2.2 indicator word TFAE | all subsets `c ≤ 12`, `ρ` over multiples of `1/(2c)` | three conditions equal; C major `101011010101` = mechanical `(7/12, −6/12)` | holds | none |
| 2.3 complement, nesting | all maximally even sets `c ≤ 12`, `1 ≤ d`, `2d ≤ c`; `2d = c`; `d = 0` | counts equal `(c − 2d)/g + 1`; pentatonic in 3 diatonic sets (F, C, G); `∅`: 1 set, formula 2 | holds | none |
| 2.4 complexity | all nonempty maximally even sets `c ≤ 12`, `n ≤ 3d + 1` | equals `min(n + 1, d/g)`; C major `1,2,3,4,5,6,7,7`; whole-tone `1` | holds | none |
| 2.5 Lyndon | `q ≤ 15`, `|p| ≤ 30`, against `List.IsLyndon` (suffix form) | Lyndon exactly when `gcd(p, q) = 1` (915 pairs); `12/7`: `1221222`; `2/5`: `00101`; `2/4`: `0101` not; `q = 1`: `[p]` | holds | none |
| 3.1 preimage form | all subsets `c ≤ 12`, `t` over `ℤ/c`; `d = 0`, `d = c` | Lean right side true exactly on maximally even sets; `7·C = {0,2,4,11,1,3,5}`; `4·{0,3,5,8} = {0,2,0,2}` | holds | none |
| 3.2 Fourier | all `d`-subsets, `c ≤ 12`, floating point, tolerance `1e−9` | maximisers = maximally even sets, every `(c, d)`; `2 + √3` = 3.7320508; harmonic minor 1.9318517; `{0,1,2,6,7}` 1.0; cluster 0.2679492; `{0,3,6,9}` 4 | holds | none |
| 4.2 two step sizes | `log₂(3/2)`, `√2`, `π`, `−√7`, `φ`, `N < 200` | two gap values at `2,3,5,7,12,17,29,41,53,94,147`; `√2`: `2,3,5,7,12,17,29,41,70,…`; `π`: `2…8,15,22,…`; both sides agree | holds (and proved in Lean) | C01 |
| 4.2 against its sources | Alessandri–Berthé §3, remark; Clader–Jelmyer Theorem 1 | third length iff `n ≠ (m + 1)qₖ + qₖ₋₁ − 1`, `0 < α < 1`; Pythagorean scales, `n ≥ 2`, semiconvergents of `log₂ 3` | as cited | none |
| 2.4, 2.5 against sources | Amiot Theorem 12; Borel–Reutenauer Theorems 4.1, 5.1, Corollary 5.1 | `c ∧ d = 1`, `k < d` notes, `k` classes; `k + 1` factors of length `k`; lower Christoffel word first among its conjugates | as cited | none |
| 1.2, 1.3, 2.3, 3.1, 3.2 against sources | Bushaw et al. Definition 1; Demaine et al. Theorems 4.1, 4.5; Amiot Definition 2, Theorems 6–10, Lemmas 1–3, Proposition 2, Remarks 2–3 | `0 ≤ r ≤ n − 1`; `n ≥ k ≥ 2`; count `c/m`; nesting `c − 2d + 1` for `d < c/2`, coprime | as cited | none |

Downstream use: the J-representation applied to a concrete set (`IsMaximallyEven (jSet 12 7 5)` from 1.2), 3 clauses: the set → `jSet` (1.1); maximal evenness → `IsMaximallyEven` (1.1); the cardinality `7` → a hypothesis the caller supplies. Elaborates.
Downstream use: two gap lengths at a convergent denominator `qₖ₊₂ > qₖ₊₁` from 4.2, 4 clauses: irrational `α` → Mathlib `Irrational`; gaps → `TauCeti.Rotation.gaps`; denominators → `Real.convDen`; the congruence → hypothesis. Elaborates. The README names no downstream consumer; these are its own headlines.

- Source locators checked against the text: 24 in 6 sources (Amiot 13, Demaine et al. 4, Borel–Reutenauer 3, Bushaw et al. 2, Alessandri–Berthé 1, Clader–Jelmyer 1), all of the seeded sample; none flagged unverified by the README.
- Library declarations resolved at the pins: 37 of Tau Ceti and 9 of Mathlib named in the README, all present; opened: `List.IsLyndon`, `List.isLyndon_iff_lt_rotate` (`TauCeti/Combinatorics/Words/Lyndon/Basic.lean`), `orbitFract`, `gaps`, `card_orbitFract_ratCast` (`TauCeti/Dynamics/Rotation/ThreeGap/Basic.lean`), `Real.convDen` (`Convergents.lean`), `gaps_convDen_add_two`, `card_toFinset_gaps_goldenRatio_eq_two_iff`.
- Cross-roadmap citations resolved: 5 (table above). No maximally even set, Christoffel word, semiconvergent or two-gap characterisation is stated by another roadmap on main or open, nor by the pinned libraries.
- Overlap check: read SturmianWordsAndThreeDistances, Equidistribution, RotationDiscrepancy, LagrangeAndMarkovSpectra; nothing shared (mechanical and balanced words: SturmianWordsAndThreeDistances, cited; three-gap theorem and gap lengths at convergent denominators: Equidistribution and the library, cited; the two-gap equivalence is stated by neither).
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. SturmianWordsAndThreeDistances is an open pull request that adds a roadmap; SubspaceTheorem is on main.
- Elaboration: the file elaborates, `sorry` the only warning (ten declarations); no `set_option`, no sorried data. One-tactic probes (`simp`, `rfl`, `infer_instance`, `decide`, `exact?`) close none of the ten. Elaborated types compared with the README: `indicatorWord` does not take `[NeZero c]` (its body does not need it); nothing else differs.
- Automatic checks: all passed. Nothing is changed outside the roadmap folder. The description agrees with the head (8 definitions, 3 copied; 11 theorems, 10 with `sorry`; one open supplier).

Source independence: 24 passages compared with 6 sources, none shared (Amiot's text is French and the README's sentences are not translations of it); largest share Amiot, 13 of 24 locators; contents compared with Amiot (Fourier definition, then the generating formula, then intervals and variety, then classification): independent, the roadmap starts from the span definition and reaches the Fourier form last.

Research link: Layers 1–3 are the maximal-evenness theory of Clough–Douthett (1991) as in Demaine et al. (2009) and Amiot (2006), with the Christoffel–Lyndon link of Borel–Reutenauer (2006); Layer 4 is the two-length case of the three distance theorem (Alessandri–Berthé 1998; Carey–Clampitt 1989). Rests on the README's sources, read.

## Not verifiable

- Clough–Douthett 1991, Clough–Myerson 1985, Carey–Clampitt 1989: no legal copy read; the README cites them only through the texts above, without locators.
- The published version of Demaine et al. (Comput. Geom. 42, 2009): only arXiv v1 was read, whose numbering the README cites.
- The exhaustive Checks for `c = 13, 14` and the Check of 4.2 on twelve quadratic irrationals up to `N = 450`: recomputed only for `c ≤ 12` and for five irrationals up to `N < 200`.
- The account of outside formal developments in the scope section: only the J-representation of `remidebette/music-conjectures` was opened (it exists, on scales `ℤ → ℤ`); the other repositories were not read.

## Source issues

- none

## For the human reviewers

- Scope: the subject is mathematical music theory. Refereed sources read: Demaine et al. (Comput. Geom. 2009), Borel–Reutenauer (RAIRO 2006), Alessandri–Berthé (Enseign. Math. 1998); Amiot, Bushaw et al. and Clader–Jelmyer were read as arXiv preprints.
- Scope: Layer 4 uses no object of Layers 1–3; its theorem is a corollary of the library's three-gap files, which realise Equidistribution Layer 4, and is proved in `Suggested.lean` (about 120 lines). Whether it belongs here or in Equidistribution is yours to decide.
- Licence: `remidebette/music-conjectures` (Apache-2.0 per the README) proves `isMaximallyEven_iff_exists_jFun` for scales `ℤ → ℤ` with hypotheses `0 < d` and a cyclicity predicate; the roadmap's `isMaximallyEven_iff_exists_jSet` is on `Finset (ZMod c)` with different binders. The README credits it.
