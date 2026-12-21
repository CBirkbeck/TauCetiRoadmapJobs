# Review of SymbolicMethodAndCombinatorialClasses (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: the incremental changes introduce no blocking defect. The zero-numerator extension is valid, the finite-difference helper is proved, and the ownership clarifications match the cited roadmaps. There are no new small corrections or format notes; the earlier licence question remains for human reviewers.

## Previous findings

The previous review had no R-numbered findings. Its nonblocking remarks are accounted for below.

- C01 — repaired: `fwdDiff_ringChoose` is proved at Suggested.lean lines 728–732 and identified as a helper in the README and module docstring.
- C02 — repaired: README lines 1455–1456 distinguish ClassicalArithmeticCompletion §3.38's polynomial expansion from §2.10's abelian-group-valued functions and converse.
- C03 — repaired: README §2.9 and `exists_quasipolynomial_eventually_of_mul_prod` both omit the unnecessary nonzero-numerator hypothesis.
- C04 — not repaired: §2.3's characteristic-zero field hypothesis is unchanged; this earlier nonblocking observation concerns untouched text and is not raised again here.
- N01 — unchanged: the chosen rational presentations and their independence statements remain; the previous review required no change.
- N02 — repaired: the conventions now identify `reflect (natDegree Q) Q` with `Q.reverse` unconditionally, separating the degree assertion.
- N03 — repaired: the Layer 2 Dependencies paragraph now writes `ClassicalArithmeticCompletion §2.27`.
- N04 — repaired: the docstring of `existsUnique_reduced` includes the zero series.
- N05 — unchanged: the suggested zero-polynomial Check concerns untouched §2.3 and is not raised again here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: reflection and reversal | `Q=X²`, `Q=1+2X`, `Q=0` | reflection and reversal: `1=1`, `X+2=X+2`, `0=0`; degrees `0,1,−∞` | agree; nonzero constant needed for degree preservation | clarification sound |
| §2.6 reduced presentation | `F=0`; `F=(1−X)/(1−X)²` | normalized coprime pairs `(0,1)` and `(1,1−X)`; both reproduce `F` | zero included correctly | docstring repaired |
| §2.9 eventual product form | `P=0`, `J={1}`, `N₁=2` | `f(0..7)=q(0..7)=0`; `0<n+2` always, `0=n+2` never | degree bound `0≤0`; exceptional clause vacuous | hypothesis removal sound |
| §2.9 exceptional endpoint | `P=1+X²`, denominator `1−X²` | `f=1,0,2,0,2,…`; `q=2,0,2,0,2,…`; endpoint `0`: `1≠2` | agreement precisely after endpoint | retained statement sound |
| §2.9 shifted endpoint | `P=X³`, denominator `1−X²` | `f=0,0,0,1,0,1,…`; `q=0,1,0,1,0,1,…`; endpoint `1`: `0≠1` | agrees for `n>1` | retained statement sound |
| §2.10 binomial differences | `(n,k)=(-3,2),(-1,1),(0,0),(2,1)` | difference versus binomial: `6=6`, `−1=−1`, `1=1`, `2=2` | proved helper elaborates | admission removed |
| §2.10 ownership comparison | `f(n)=n²`, `n=−2`; polynomial `X²` | Newton coefficients `0,1,2`; `−2+2·3=4=(-2)²`; `X+X(X−1)=X²` | function and polynomial formulations compatible | boundary clarified |

Untouched statement rows stand as in the previous review of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Dependencies | ClassicalArithmeticCompletion §2.27 | yes, main, README line 3039 | yes: monic polynomial recurrence and characteristic polynomial | only the section sign changed |
| Nearby owners | ClassicalArithmeticCompletion §3.38 | yes, main, README line 5896 | yes: polynomial Gregory–Newton expansion | ownership comparison, not a prerequisite |
| Nearby owners | SymmetricFunctions §5.2 | yes, this head, README line 1276 | yes: labelled posets, P-partitions and decomposition | LabelledPosetsAndRankSelection opening assigns these to that owner |

- Changed targets checked: one strengthened signature, one proved helper, one corrected theorem docstring and the reflection convention; the three affected elaborated signatures retain their required binders and agree with the prose.
- Pinned declarations opened: Mathlib `Polynomial.reverse` (Algebra/Polynomial/Reverse.lean:216), `Ring.choose_succ_succ` (RingTheory/Binomial.lean:462), `PowerSeries.coeff_subst'` (RingTheory/PowerSeries/Substitution.lean:246); Tau Ceti `LinearRecurrence.isSolution_iff_aeval_charPoly_apply` and `isSolution_eval_mul_pow` (Algebra/LinearRecurrence/ClosedForm.lean:77,95).
- Dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: targeted build and supplier-gap check passed in the supplied results; direct `lake env lean` elaboration passed with only `sorry` warnings. The proved helper needs no option override.
- Record and scope: no unauthorized file remains in the diff against the merge base; intervening changes outside the folder are main-branch updates or the named companion folders. `core = true` is present. The changed convention is editorial; §2.9 is new relative to the merge base and needs no transition entry of its own.
- PR title and description: the paragraph naming this folder correctly describes the additions, preserved numbering and new supplier; the incremental repairs contradict none of it. Source locators newly certified this round: zero; no source or layer was added.
- Filed text: none found.

Overlap check: read ClassicalArithmeticCompletion §§2.27, 3.38, SymmetricFunctions §5.2 and LabelledPosetsAndRankSelection's opening; polynomial Newton expansion belongs to ClassicalArithmeticCompletion, P-partitions to SymmetricFunctions, and the function criterion remains here. The unchanged closest-roadmap audit stands as in the previous review; the current overlap results report no competing change or dropped cited id.

Source independence: changed passages only; two mathematical passages compared with pinned library statements (reflection and binomial differences); no copied expository passage observed. No literary-source passage was newly certified. The prior audit records stanley-ec1 as largest share, 25 of 83 locators. No layer was added, removed or reordered, so its arrangement comparison stands.

Research link: Sections 2.4–2.9 are the rational-series reciprocity and quasipolynomial theory of Stanley 2012, §§4.2–4.4, and Beck–Sanyal 2018, §§4.1 and 4.5, the input to Ehrhart–Macdonald reciprocity and Ehrhart quasipolynomials (Beck–Robins 2015, §3.8). Rests on the README's consumers and on the three texts as read.

Scope: mainstream mathematics — the added targets are stated in Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012), Beck–Sanyal (American Mathematical Society, GSM 195, 2018) and Beck–Robins (Springer, 2015); publishers read from the Springer and AMS notices in the texts, Cambridge from the README; no source is the pull request author's.

## Not verifiable

- Beck–Sanyal, Proposition 4.5.1, pp. 120–121: the sources service reached the AMS DOI landing page but received HTTP 403; no text was reopened. The added zero case was checked directly above.
- Unchanged literary locators, including the seeded sample outside the changed passages, retain the previous review's verification and access limitations; they were not re-reviewed.

Automatic checks set aside as false positives: the three allegedly missing local identifiers are existing library declarations: `LinearRecurrence.isSolution_eval_mul_pow`, `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, and `PowerSeries.coeff_subst'`; the four choice-expression hits concern two rational-presentation definitions whose independence is explicitly stated by `ratFunc_eq` and `frac_eq`, and introduce no ambiguous mathematical object.

## Source issues

- none

## For the human reviewers

- Licence: four Lean statements agree in name and statement with AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, credited in the README's provenance): `fwdDiff_ringChoose` (`Counting/FiniteDifference.lean`), `exceptionalCorrection` with its criterion (`RationalSeries/ExceptionalSet.lean`), `negSeries_mul_reflect` (`RationalSeries/Reciprocity.lean`).
