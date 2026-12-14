# Review of HadamardProductsAndDFiniteSeries (pull request #6060 at abb8baf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 220 changed lines since `d091f12`. Accepted: the new items (the normal form `Q(0) ≠ 0` in 2.3, the degree of an algebraic series and derivatives in `K(X)(f)` in 3.2, the span and inhomogeneous characterizations in 5.3, the inhomogeneous order bound in 6.2) were recomputed on small cases and are true as stated, their routes close, the eleven new Lean declarations elaborate and none closes in one tactic, and no layer or item of the README on `main` is removed or renumbered. There are four small corrections (one of them on untouched text) and one format note, none blocking, and one question for the author. Left for a human: every locator into Stanley's Volume 2 rests on a text nobody in this review could read, which the description also says of the author's side.

## C01 — The span characterization of 5.3 is also stated in DiophantineApproximationAndTranscendence §5.1, in a case 5.3 does not contain, and the boundary paragraph is silent on it

A reader who needs "D-finite over `k` iff the derivatives span a finite-dimensional `k(z)`-space" finds it in two roadmaps with different hypotheses and no sentence relating them. DiophantineApproximationAndTranscendence §5.1 on `main` says, for a subfield `k ⊂ ℂ` and `f ∈ ℂ[[z]]`, "Equivalently its derivatives span a finite-dimensional k(z)-space". The new 5.3 states it for `f : K⟦X⟧` over `RatFunc K` only, so with `K = ℂ` it gives the case `k = ℂ` and not `k = ℚ̄`, the case §5.2 there uses. The scope section here handles the parallel overlap for the recurrence ("5.1 here proves it for every field `k` and every commutative `k`-algebra `K`, which contains that case") but says nothing of the span.

The smallest change is one sentence in the boundary bullet on DiophantineApproximationAndTranscendence saying that §5.1 there states the span form for a subfield of `ℂ` and 5.3 here proves it for `k = K`. The author may prefer to state 5.3 for a field `k` and a field extension `K` of `k` (the `k(X)`-span inside `K⸨X⸩`): the route given goes through unchanged, both Tau Ceti lemmas it uses being stated for `k` and a `k`-algebra `K`, and the statement would then contain the other roadmap's case as 5.1 does.

## C02 — The derivative item of 3.2 claims every iterated derivative, the Lean statement gives the first only, and the route of 6.2 uses the iterates

The README's opening says `Suggested.lean` states each named item "with every conclusion this README attaches to it". The derivative item of 3.2 (line 384) says that `d⁄dX f` "lies in `K(X)(f)`, and so does every iterated derivative", while `PowerSeries.derivative_mem_adjoin` concludes only that `d⁄dX f` is in the adjoined field. The inhomogeneous route of 6.2 then takes `f′, …, f⁽ᵈ⁻¹⁾` in `K(X)(f)` "by 3.2". The iterated claim is true (the derivation of `K⸨X⸩` preserves `K(X)` and sends `f` into `K(X)(f)`, so it preserves `K(X)(f)`), so nothing stated is false; the Lean statement is weaker than the item it carries. Either state the Lean theorem for `(d⁄dX)^[i] f`, for every `i`, or say in the item that the iterates are a prose consequence, with the one-line reason.

## C03 — The description does not mention two of the four additions to this folder

The description says of this folder: "the small free parts of EC2 §§6.1 and 6.4 (degree of an algebraic series, derivatives in `K(x, f)`, Prop. 6.4.1, conjugates of Puiseux roots)". The head also adds to 2.3 the normal form of a rational series in finitely many variables (a denominator with nonzero constant term, cited to §6.3, and the item NoncommutativeRationalAndAlgebraicSeries §5.4 consumes), and to 6.2 the inhomogeneous order bound of Theorem 6.4.6. Text that would be right: "… (degree of an algebraic series, derivatives in `K(x, f)`, Prop. 6.4.1, the inhomogeneous order bound of Thm 6.4.6), the normal form `Q(0) ≠ 0` of rational series in several variables (§6.3), eleven new declarations in `Suggested.lean`; no section is removed or renumbered".

## C04 — Untouched text: README 5.1 and 5.2, and `Suggested.lean` line 432: the pinned Tau Ceti now proves two items that carry no declaration name

This is not asked of this pull request. Since the pin moved on `main`, `PowerSeries.isDFinite_iff_pRecursive` (`TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`) is the equivalence of 5.1 over every field `k` and commutative `k`-algebra `K`: replacing the `sorry` of `PowerSeries.isDFinite_iff_isPRecursive` by `exact PowerSeries.isDFinite_iff_pRecursive` elaborates. The same file has `PowerSeries.isDFinite_derivative_iff`, which contains the integration item of 5.2. In a separate change the two items would each take a line `*In Tau Ceti:*` naming the declaration, keeping their statements, and the restated headline of 5.1 would leave `Suggested.lean`.

## N01 — The supplier lists and the pinned-name list do not carry the library names the new sections use

"From Tau Ceti" lacks `PowerSeries.isDFinite_iff_not_linearIndependent` (used by the route of 5.3; it exists at the pin, in `DFinite/Basic.lean`, and is the one cited name the Lean file does not pin with `#check`), and still says the finite-rank criterion is "Used in 6.2, 6.3" though 5.3 uses it too. "From Mathlib" lacks `minpoly`, `minpoly.dvd`, `IntermediateField.adjoin.finrank`, `IsFractionRing.isAlgebraic_iff`, `RatFunc.liftAlgebra`, `Ideal.iInf_pow_eq_bot_of_isLocalRing` and `Localization.AtPrime`. In the opening, the sentence that lists the new targets among "the supporting targets that their routes use" (lines 58–63) does not fit the two characterizations of 5.3 and the inhomogeneous bound, which no headline route uses; the Lean docstring's "Further targets" is the accurate wording.

## Questions for the author

- The normal form of 2.3 is cited to "[EC2, proof of Theorem 6.3.3]". Is it stated there? No copy of Volume 2 could be read. A statement that could be read: Volume 1, 2nd ed., Chapter 4, Exercise 2(b) asks for exactly this (a series in `n` variables equal to `P/Q` with `P, Q` coprime has `Q(0, …, 0) ≠ 0`); if the Volume 2 proof only uses it, that exercise would be the locator.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 denominators with nonzero constant term | `F = 1`, `Q = P = xy`; `Q` a unit of the localization; `σ` empty | `P − Q Fₙ = Q(F − Fₙ)`, order ≥ `n`; Krull gives `P = Q P′/Q′`, then `Q Q′ F = Q P′`, cancel `Q ≠ 0`; `σ = ∅`: `Q` nonzero constant | true; route closes (unit `Q` is the trivial case) | none |
| 3.2 `algDegree` and positivity | `exp ℚ`; `f = 0`; `(1 − X)⁻¹`; Catalan `C` | transcendental: `minpoly = 0`, degree `0`; `f = 0`: `minpoly = Y`, degree `1`, and `0` is rational; `C`: root of `XY² − Y + 1`, not rational, degree `2` | Checks true; iff holds both ways | none |
| 3.2 annihilators | `P` constant in `Y`; `P = (1 − X)Y − 1` | nonzero `P ∈ K[X]` has `aeval f P = P ≠ 0`, so excluded; map to `K(X)[Y]` injective, same `natDegree`, `minpoly ∣ P` | `algDegree f ≤ natDegree P`; total degree 2, `Y`-degree 1 | none |
| 3.2 degree one | `f = 0`; `Q Y − P`, `Q(0) = 0` | linear annihilator gives `f Q = P`, `Q ≠ 0`, then 2.1 supplies a denominator with `Q.coeff 0 ≠ 0` | iff with `Sequences.IsRational` holds | none |
| 3.2 derivatives | `B = (1 − 4X)^{−1/2}`; `C` to order 4 | `B′ = 2(1 − 4X)^{−3/2} = 2B/(1 − 4X)`; `X(1 − 4X)C′ + (1 − 2X)C`: coefficients `1, 0, 0, 0` | both Checks true; first derivative only in Lean | C02 |
| 5.3 span | `exp ℚ`; `(1 − X)⁻¹`; `∑ X^(2ⁿ)` over `ZMod 2` | span dimension 1; `k!(1 − X)^{−k−1}` in the span; `f′ = 1`, `f″ = 0`, `f² + f + X = 0`, `f` not rational, dimension 2 | true over every field; DAT §5.1 states a case not contained | C01 |
| 5.3 inhomogeneous | `n = 0`; `p = 0`; characteristic `p` | `q₀ f = p`: rational, D-finite; `m`-th derivative has leading term `qₙ f⁽ⁿ⁺ᵐ⁾` with coefficient `C(m, 0) = 1` in every characteristic | iff holds over every field | none |
| 6.2 inhomogeneous order bound | `natDegree P = 1`; `f = 0`, `P = Y`; `C` | `n = 0`, `c₀ f = p`; `c₀ = 1, p = 0`; `1, f, …, f⁽ᵈ⁻¹⁾`: `d + 1` elements in dimension `d`; `C`: order `1 = d − 1`, derivative gives `X(1 − 4X)C″ + (2 − 10X)C′ − 2C` | true; `n < natDegree P` strict bound correct | none |
| 5.1 equivalence (untouched, C04) | pinned `PowerSeries.isDFinite_iff_pRecursive` | `exact` closes the restated headline; sorry count 37 → 36 | proved at the pin | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | NoncommutativeRationalAndAlgebraicSeries (consumer; this pull request's own folder) | yes, §5.4 and its supplier list | yes: it uses §1.2 and the normal form of §2.3 | a consumer, no supply edge |
| Scope, boundary bullet | NoncommutativeRationalAndAlgebraicSeries Layers 1, 2, 3, §5.1, §5.4 | yes | yes: §5.4 says the diagonal theorem "is stated in prose and is not a target" | — |
| 2.3 Check (untouched) | ClassicalArithmeticCompletion §2.26 | yes, on `main` | as before | not changed |

- Source locators checked against the text: 3 statements witnessed in readable texts (EC1 author's version, Chapter 4, Exercise 2(b), EC1 line 27613; FS Definition B.1, p. 748, FS line 37453; FS Note B.12, p. 749, FS line 37493); 0 of the 7 new EC2 locators.
- Library declarations opened at the pin: Tau Ceti `PowerSeries.IsDFinite`, `isDFinite_iff_not_linearIndependent`, `isDFinite_iff_exists_smul_iterate_mem_span`, `isDFinite_iff_pRecursive`, `isDFinite_derivative_iff` (`TauCeti/RingTheory/PowerSeries/DFinite/Basic.lean`), `smul_derivative_mem` (`Derivative.lean`); Mathlib `RatFunc.liftAlgebra` (`FieldTheory/RatFunc/Basic.lean`, scoped; without it no `Algebra (RatFunc K) K⸨X⸩` instance is found), `Ideal.iInf_pow_eq_bot_of_isLocalRing` (`RingTheory/Filtration.lean`), `IntermediateField.adjoin.finrank`, `IsFractionRing.isAlgebraic_iff`, `minpoly.dvd`, `isAlgebraic_algHom_iff`, `linearIndependent_le_span'`.
- Record: the README at the merge base has 6 layers; the head removes none, retitles none, adds sections 3.2 and 5.3 under new ids; 0 Lean declarations removed, 11 added.
- Duplication: no degree of an algebraic series, inhomogeneous characterization or multivariate normal form in the pinned libraries or in another roadmap; the span form is in DiophantineApproximationAndTranscendence §5.1 (C01).
- Automatic checks: all pass except one about a cited library name the Lean file does not pin (N01). Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HadamardProductsAndDFiniteSeries/Suggested.lean`: 37 `sorry` warnings, no error, no `set_option`. One-tactic probe (`rfl`, `simp` with and without `algDegree`, `infer_instance`) on the 10 new theorems: none closes. Elaborated types of the 11 new declarations compared with the README: binders `[Field K]`, `[CharZero K]`, `[Finite σ]` present where the README has them.
- Pull request text: title and description read against the head; one omission (C03).

Overlap check: read HypergeometricTermsAndCreativeTelescoping, DiophantineApproximationAndTranscendencePartII, FormalLagrangeInversion (scope sections, searched for the new objects), DiophantineApproximationAndTranscendence §5.1 and NoncommutativeRationalAndAlgebraicSeries; one shared statement, the span characterization of D-finiteness, stated for a subfield of `ℂ` by DiophantineApproximationAndTranscendence §5.1 and for `k = K` here (C01); the other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only: 6 passages (the normal-form item and its route in 2.3, the derivative item of 3.2, the span item and route of 5.3, the inhomogeneous route of 6.2) compared with 2 sources (EC1 author's version, FS), none shared; largest share EC2, 41 of 71 locators, whose text and contents could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: the closure theorems are those of holonomic function theory as Flajolet–Sedgewick 2009 (Definition B.1, Theorem B.2, Note B.12, crediting Stanley and Lipshitz) and Stanley 2024 (Ch. 6) state them; DiophantineApproximationAndTranscendence §5.1 uses the same D-finite series for Siegel's E- and G-functions. Rests on the README's overview and on FS.

## Not verifiable

- EC2 (Stanley, Volume 2, 2nd ed., 2024): Definition 6.1.1, §6.1, (6.2), (6.12) p. 183, proof of Theorem 6.3.3, Proposition 6.4.1 p. 203, Theorem 6.4.6 p. 205. No legal copy: not in the sources cache, not on the author's page.
- Me, La, KP: not read; the change adds no locator into them.
- The first-edition numbering of EC2 was not compared with the second edition the README cites.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC2 carries 41 of the README's 71 source locators, 7 of them new; its text and contents page could not be read, and the description says the EC2 citations "rest on Axiom's labels".
- **Licence.** The description says the pull request's roadmaps were written from the book and from AxiomMath/EnumerativeCombinatorics (Apache-2.0). The eleven new declarations of this folder were not compared with that repository.
