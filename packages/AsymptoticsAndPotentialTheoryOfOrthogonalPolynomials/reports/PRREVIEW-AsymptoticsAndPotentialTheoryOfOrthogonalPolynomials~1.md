# Review of AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (pull request #3488 at 177ecb7)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the Bernstein–Walsh inequality on `[−1, 1]` (2.2) is the same theorem, with the same proof, as Bernstein's lemma in §5.1 of the open roadmap ChebyshevSeriesAndRationalApproximation, and neither text names the other, so the result has two owners. The mathematics itself held up: every statement, formula and Check I could compute is correct, including the corrected exponent in Darboux's formula off the interval, and the file elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking. None of the five cited books could be read legally, so no source locator, wording or arrangement was checked against a text; that is left to the human reviewers.

## R01 (P2) — The Bernstein–Walsh inequality on `[−1, 1]` of 2.2 is Bernstein's lemma of ChebyshevSeriesAndRationalApproximation §5.1, and neither roadmap cites the other

An implementer of either roadmap would prove the same theorem twice under two names, and a later consumer would not know which to cite. In 2.2 (README line 334, `norm_eval_le_mul_norm_joukowski_pow`) the statement is `|p(z)| ≤ ‖p‖_{[−1,1]} |w(z)|^{deg p}` with `w(z) = z + √(z − 1) √(z + 1)`. The open roadmap ChebyshevSeriesAndRationalApproximation (pull request #3260, `TauCetiRoadmap/ChebyshevSeriesAndRationalApproximation/README.md` line 430, and `Suggested.lean` line 401, `norm_eval_le_of_mem_bernsteinEllipse`) states that a complex polynomial of degree at most `d` bounded by `M` on `[−1, 1]` is bounded by `ρ^d M` on the ellipse `E_ρ`. Since `z ∈ E_ρ` exactly when `|w(z)| < ρ`, each statement gives the other (let `ρ` decrease to `|w(z)|` in one direction; take `ρ > |w(z)|` and use `|w| ≥ 1` in the other). The proof routes are also the same: the polynomial `ζⁿ p((ζ + ζ⁻¹)/2)` and the maximum modulus principle on the unit disc. The *Scope and ownership* section here does not mention that roadmap, and its closest-roadmap paragraph does not either.

The smallest change is to choose one owner and say so in *Scope and ownership*. Either 2.2 cites ChebyshevSeriesAndRationalApproximation §5.1 for the inequality and keeps the pointwise form as its one-line consequence (with `|w(z)| ≥ 1` and the identification `z ∈ E_ρ ⟺ |w(z)| < ρ` as the only new content, which is what 3.3 consumes), or 2.2 stays the owner and the scope section says that §5.1 of that roadmap is the ellipse form of it and is expected to cite 2.2. Both pull requests are new roadmaps by the same author, so either direction is available; the first keeps the earlier pull request as supplier.

## C01 — The README and the module docstring call the prose targets "headlines of the same standing", although each is statable at the pins and none is stated

`Suggested.lean` is meant to state every headline that is statable, and to name the ones that are not. The README (lines 56–58) and the docstring (lines 11–17) instead say that further "headlines" are left in prose by choice. Reading them, none is a headline in that sense: lower semicontinuity, harmonicity off the support, the behaviour at infinity and the maximum principle are steps of 1.3 and 2.1; the energies `log 2` and `−log r`, the equilibrium measure of `[a, b]`, the Green function of `[−1, 1]`, the Ullman criterion, the Erdős–Turán theorem on `[−1, 1]` and the case `x < −1` of Darboux's formula are corollaries of stated headlines. So nothing is missing from the Lean file, but the wording says otherwise. It would be enough to call them supporting targets and corollaries in both places. The docstring's list also omits two of them: the maximum principle for potentials (1.1) and the Green function of `[−1, 1]` (2.1).

## C02 — The unit-circle case of 1.2 and 1.4 is already a stated target of DiophantineApproximationAndTranscendencePartII §3.7, which the scope section does not name

DiophantineApproximationAndTranscendencePartII, on main, states in §3.7 (README line 517) that every Borel probability measure on the unit circle has logarithmic energy `≥ 0`, with equality exactly for normalized Haar measure. That is `isEquilibriumMeasure_circleMeasure` at `c = 0`, `r = 1` together with uniqueness and the minimal energy `−log 1 = 0`. *Downstream consumers* (line 609) records that this roadmap supplies the energy and equilibrium contract which that roadmap asks of ClassicalArithmeticCompletion (its line 891), and I checked that Layer 1 covers each clause of that contract. What is missing is one clause under *Not owned here* saying that §3.7 there is the special case `r = 1` and is a consumer of 1.2 and 1.4, so that the circle statement has one owner on record.

## C03 — Two pointers name a section that does not contain the item

Under *Not owned here* (line 696) the affine law `d(aK + b) = |a| d(K)` is attributed to ClassicalArithmeticCompletion §6.40; it is in §6.18 there (README line 11764), as 1.4 and the supplier contracts of this README correctly say. The definitions `Real.besselJ`, `Real.positiveZero` and `Real.besselJZero` are attributed to SpecialFunctionsBessel §10.1 (README lines 125 and 784, and the three docstrings in `Suggested.lean`); in that roadmap they are defined in its *Conventions* (line 169), and §10.1 proves that the zeros exist, are simple and are enumerated. Cite the Conventions for the definitions and §10.1 for the properties.

## C04 — The maximum principle for potentials in 1.1 fails for the zero measure on the empty set

As written (line 147), "a finite measure `μ` carried by a compact set `L`" with `U^μ ≤ M` on `L` admits `μ = 0`, `L = ∅`, `M = −1`: the hypothesis is vacuous and `U^μ = 0 > M`. Adding "`L` nonempty" (or "`μ ≠ 0`") makes the statement true; for `μ = 0` and `L` nonempty the hypothesis already forces `M ≥ 0`.

## N01 — The name `IsRegular` for a measure reads as one of two existing Mathlib notions

Mathlib has `IsRegular` (a regular element of a multiplicative structure, `Mathlib/Algebra/Regular/Defs.lean`) and `MeasureTheory.Measure.Regular` (inner and outer regularity of a measure). A predicate `IsRegular μ` on `Measure ℝ` will be read as the second. A name that says what converges, for instance one built on "regular `n`th-root asymptotics", would avoid this.

## N02 — Three sentences are tied to a moment in time

"Formalized in Tau Ceti after the pinned revision" (line 716), "are on Tau Ceti main after the pin" (line 764) and "at commit 621d29d" (line 725) describe the state of other repositories on the day of writing and will be stale once the pin moves. The first two would be better as a plain statement of what this roadmap does not own, without reference to the pin.

## Questions for the author

- The route for the maximum principle in 1.1 says that Conway's proof of Chapter 19, Proposition 5.10, "uses only the maximum principle for harmonic functions". A potential is lower semicontinuous, so the bound `limsup_{z → ζ} U^μ(z) ≤ M` at points `ζ` of `L` does not follow from `U^μ ≤ M` on `L` by semicontinuity; it needs a continuity-principle step. Is that step exactly Lemma 5.9, and should the *Needs:* line of 1.1 then list it as an input of its own, beside the two Mathlib declarations? I could not read Conway.
- In 3.1 the README says that Stahl–Totik define `c_μ` with the outer capacity of the carriers (p. 1) and that the inner form used here agrees with it by capacitability (p. 221). Is the capacity of a Borel set in their Definition 1.1.1 the outer one? I could not read Stahl–Totik; the mathematics is unaffected, since Borel sets are capacitable.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 kernel, potential, energy | `z = w`; `(0,1)`; `(0,1/2)`; Dirac mass; `⊤ − ⊤` | `⊤`; `0`; `log 2`; energy `⊤` (positive part `⊤`, negative part finite); `⊤ − ⊤ = ⊥` in `EReal` | as README | none |
| 1.1 descent (potential, energy) | atoms; `μₙ = μ`; `zₙ → z` on support | kernel jointly lower semicontinuous, bounded below on bounded sets; both sides `⊤` allowed | true | none |
| 1.1 affine covariance | arcsine law under `z ↦ 2z + 5` | `log 2 − log 2 = 0 = −log d([3,7])`, `d = 4/4 = 1`; `I = ⊤` gives `⊤ − log‖a‖ = ⊤` | true | none |
| 1.1 maximum principle (prose) | `μ = 0`, `L = ∅`, `M = −1` | hypothesis vacuous; `U = 0 > −1` | false in this case | C04 |
| 1.2 existence | `K = ∅`; `K` finite; `K = [−1,1]` | no probability measure on `∅` (hypothesis `K.Nonempty` present); finite `K`: every energy `⊤`, any Dirac qualifies | true | none |
| 1.2 minimal energy `−log d(K)` | `K = {7}`; `{0,2}`; `[−1,1]`; circle `r = 2` | `d = 0`, `−log 0 = ⊤`; `δ₂ = 2, δ₃ = 0, d = 0`; `log 2 = 0.693147`; `−log 2` | true | none |
| 1.2 uniqueness | `d(K) = 0` (finite `K`) | two Dirac masses both qualify, so `0 < d(K)` is needed and present | true | none |
| 1.2 Fekete points | `[−1,1]`, `n = 2, 3, 5, 20, 40` | `δ = 2`, `1.259921 = 2^{1/3}`, `0.904486`, `0.608310`, `0.559785`; exponent `2/(N(N−1))` matches the supplier's definition | as README | none |
| 1.3 Frostman upper bound and equality | `d(K) = 0`; arcsine at `0, 0.3, −0.9, 2, i` | `I = ⊤`, trivial; `log 2` on `[−1,1]`; `−0.623811`, `−0.188226` off it, both `≤ log 2` | true | none |
| 1.3 characterization | uniform law on `[−1,1]` (negative control) | potential `1` at `0`, `0.505368` at `0.9`; energy `3/2 − log 2 = 0.806853 > log 2` | hypotheses fail, as they must | none |
| 1.4 arcsine potential, principal branches | `z = i, −i, 2, −2, −3 + 0.5i` by quadrature | `−0.188226` twice; `−0.623811` twice; `−1.085843`; formula agrees to 30 digits; `√(z²−1)` at `−i` gives `|w| = 0.414 < 1` | true | none |
| 1.4 circle and disc | `r = 2`: `z = c`, `1`, `6` | `−log 2`, `−log 2`, `−log 6 = −1.791759`; mass of `circleMeasure` is `1` | true | none |
| 2.1 Green function | `[−1,1]` at `10`, `1000`, `10i`; disc | `g − log|z| = 0.690638`, `0.6931469306`, `0.695638`; limit `log 2 = 0.6931471806`; disc `log⁺(|z−c|/r)` | true | none |
| 2.2 Bernstein–Walsh | `p = 0`; constant; `T₅` at `2`, `i`; `ζ = 0.3 + 0.1i` | `0 ≤ 0`; equality; `362 ≤ 723.998`; `41 ≤ 82.012`; `0.499995 ≤ 1`; `log|z|` version `32 < 362` fails | true | R01 (ownership) |
| 3.1 `c_μ` and the bounds | Legendre; arcsine; Lebesgue on `[−1,3]`; atoms `e^{−k²}` on rationals; `μ = 0` | `‖Pₙ‖^{1/n} = 0.528823, 0.502864, 0.500286`; `c_μ = 1/2`; `1`; `0` with bound `0.0547`, `1.5·10⁻⁹`; `c = 0` | true; lower-bound route rechecked step by step | none |
| 3.2 Erdős–Turán | `d(S) = 0`; atomic measure above | limsup `≤ d(S) = 0`, regular trivially; density `0`, criterion silent, `‖Pₙ‖^{1/n} → 0 ≠ 1/2` | true | N01 (name) |
| 3.3 zeros of minimal-norm polynomials | `2^{1−n}Tₙ`; `xⁿ`; `n = 0` | `n`th root `0.535887 → 1/2`; limsup `1 > 1/2`, root measure `δ₀`, `∫x² = 0 ≠ 1/2`; zero measure at `n = 0` | true | none |
| 4.1 generating function | `(1/2, −3/10)`, `(−1, 0)`, `(−3, −2)` at `x = 0.3, t = 0.2`; complex `α, β, x, t` | `1.137481821452096…` both sides; `0.917028828114149…`; `0.826892380192367…`; complex case agrees to 28 digits | true | none |
| 4.2 Darboux inside | `α = β = 0, θ = 1`; `(−1, −3), θ = 0.7`; `(−2, 1/2), θ = 2.5` | `0.0189, −0.00199, −0.000124, 2.2·10⁻⁵`; `3.3·10⁻⁴ → −1.8·10⁻⁴`; `5.2·10⁻³ → −7.8·10⁻⁴` | true | none |
| 4.2 Darboux off the interval | `x = 2`; `±i`; `−2 ± 0.5i`; `−0.5 + 0.01i`; exponent `+α/2` at `α = 1/2, x = 3` | `0.999921`; `0.99972 ± 0.00005i`; `0.999954 ± 3·10⁻⁶i`; `1.0003 − 0.0004i`; wrong sign gives `0.70709 = 2^{−1/2}`, right sign `0.99998` | true with `(x−1)^{−α/2}` | none |
| 4.3 Mehler–Heine | Jacobi `(1/2, −3/10), z = 2+i`; `(−1, 1/2), z = 1−i`; Laguerre `α = 0, z = 3`; `α = −5/2, z = 1+2i` | limit `0.522932 − 0.537386i`, `n = 10⁴`: `0.522877 − 0.537447i`; `−0.124566 + 0.489594i`; `−0.374926` vs `−0.375795`; `1.61925 + 1.41596i` vs `1.61919 + 1.41726i` | true | none |
| 4.4 largest zeros | Legendre `n = 2, 10, 100, 1000`; `α = 1/2` | `1.910633`; `2.28944`, `2.39285`, `2.40362 → 2.404826`; `j_{1/2,1} = π` | true | C03 (pointer) |

- Source locators checked against a text: 0 of about 65; none of the five books is legally readable here.
- Library declarations checked at the pin: the 16 the file pins with `#check` all elaborate, and 9 were opened in the source (among them `measureT`, Chebyshev/Orthogonality.lean:50; `regularizedHGFun`, RegularizedHypergeometric.lean:192; `besselJ_def`, Bessel.lean:59; `circleAverage_log_norm_sub_const_eq_posLog`, PosLog.lean:169; `HarmonicAt.analyticAt`, Harmonic/Analytic.lean:139; AbsMax.lean:283 and :404); the pinned Tau Ceti has no logarithmic potential, energy, capacity, Jacobi or Laguerre polynomial.
- Cross-roadmap citations resolved on main: 23 section citations in 9 roadmaps; all exist with the cited content except the two pointers of C03. The twelve local copies in `Suggested.lean` agree character for character with the suppliers' definitions.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates with 25 `declaration uses 'sorry'` warnings and nothing else; no `set_option`, no sorried definition, no private path, no change outside the folder.
- Padding probe: none of the 25 theorems closes with `rfl`, `simp` or `infer_instance`. The 45 elaborated signatures were compared with their README statements; every hypothesis is an explicit binder and nothing differed.
- Pull request text: the counts (25 theorems, 8 owned definitions, 12 local copies), the supplier list by section and the Beyond list agree with the head.
- Overlap check: read SpecialFunctionsBessel (main and its open revision), JacobiOperatorsAndIndeterminateMomentProblems, ChebyshevSeriesAndRationalApproximation, NewtonianPotentialAndKelvinTransform, ProjectionsSlicesAndKakeya, ZerosOfOrthogonalPolynomials, SpecialFunctionsOrthogonalPolynomialsGeneral, and also RandomMatrices and DiophantineApproximationAndTranscendencePartII; shared: the Bernstein inequality on `[−1, 1]` with ChebyshevSeriesAndRationalApproximation §5.1 (no owner settled, R01); the unit-circle energy statement, owner DiophantineApproximationAndTranscendencePartII §3.7 as a special case (C02); the capacity, owner ClassicalArithmeticCompletion; the signed potential and the energy with external field, owner RandomMatrices (different objects, bridged in the README). The Newtonian and Riesz roadmaps exclude the logarithmic kernel.

Source independence: 0 passages compared with 0 of 5 sources, because no text could be read; largest share Borodachov–Hardin–Saff, 23 of about 65 source citations; its contents page could not be read (the publisher's page did not load), so the arrangement was not compared. By the README alone, Layers 2 to 4 draw on other sources and Layer 1 mixes three.

Research link: Layers 1–3 state the `n`th-root theory of Stahl–Totik (1992), the Erdős–Turán criterion (1940) and the Blatt–Saff–Simkani zero theorem as in Borodachov–Hardin–Saff (2019); Layer 1 is the energy and equilibrium input that DiophantineApproximationAndTranscendencePartII §§3.7 and 5 consume. This rests on the README's references and that roadmap's README.

## Not verifiable

- Borodachov–Hardin–Saff 2019, every locator (§§4.1, 4.2, 4.4, 4.6): Springer, paywalled; no local copy.
- Conway 1995, every locator (Chapters 19 and 21): Springer, paywalled; no local copy.
- Stahl–Totik 1992, Ismail 2005, Andrews–Askey–Roy 1999, every locator: Cambridge University Press landing pages only; no legal copy found, and the three are listed in the references request.
- The two misprints the README reports in Ismail p. 117, (4.8.9) and (4.8.10): the corrected formulas are right numerically (table above), but what the book prints could not be read.
- The statement that Tau Ceti has a real-valued logarithmic potential and a confined logarithmic energy after the pinned revision: only the pin was searched, and it has neither.
- The files and the commit named for lean-DLMF: the repository was not opened.

Automatic checks set aside as false positives: the section header at the end of `Suggested.lean` with no declaration under it introduces sixteen `#check` lines that pin library declarations named in the README, which is the permitted use of `#check`.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited books was legally readable; no locator, wording or arrangement was compared with a text. Borodachov–Hardin–Saff has the largest share (23 of about 65 citations, all in Layer 1 and 3.3).
- **Licence.** The README (line 724) says targets 4.1, 4.3 and 4.4 can be ports from lean-DLMF, the pull request author's own repository, stated as Apache-2.0. Its declarations were not compared with `Suggested.lean`.
- **Scope.** DiophantineApproximationAndTranscendencePartII (README line 13) says ClassicalArithmeticCompletion "is to be extended" by energy and equilibrium measures; this roadmap owns that extension instead of a Part II of that roadmap. No other roadmap, open or on main, owns it.
