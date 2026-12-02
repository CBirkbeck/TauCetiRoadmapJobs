# Review of EllipticFunctionsLiouvilleTheory (pull request #3469 at c446a5b)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the README says five Tau Ceti files hold results it relies on or excludes from its targets, and none of the five exists in the pinned Tau Ceti (they are on Tau Ceti's main branch, after the pin), so the addition theorem for `℘` used in §4.3 and the degree-two theorem excluded in §4.4 have no owner at the pin. No mathematical statement was found false: all 25 Lean statements were tested on degenerate cases, every numerical Check was recomputed and agrees, and the file elaborates with `sorry` as its only warning. There is one small correction and one format note. None of the six cited books could be read, so no source locator was checked; that is left to the human reviewers.

## R01 (P2) — Five Tau Ceti files that the README cites as formalized do not exist in the pinned Tau Ceti, so two results it leans on have no owner at the pin

An implementer working at the pin is told that the addition theorem for `℘` (an input of the route of §4.3), the degree-two theorem for the function field (excluded from the targets in §4.4 as "formalized in Tau Ceti up to one step"), `σ`, and the entire case of Liouville's first theorem are in the library, and finds none of them. The README states that it is written "against the pinned Mathlib and Tau Ceti" (line 58), and the description names the pin `2fd255d`.

The repository's manifest pins Tau Ceti at `2fd255d` (committed 2026-11-04). At that commit these paths are absent:

- `TauCeti/Analysis/Complex/QuasiPeriodic/Basic.lean` (§2.1, lines 226–227; Scope, line 654);
- `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean` (§3.2, lines 431–432);
- `TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean` (§4.3, lines 535–536);
- `TauCeti/Analysis/Complex/RiemannSurface/FunctionField/Generator.lean` and `TauCeti/Analysis/Complex/RiemannSurface/WeierstrassMap.lean` (§4.4, lines 561–563).

At the pin `TauCeti/Analysis/SpecialFunctions/Elliptic/` holds only `Uniformization.lean` and `WeierstrassZeta.lean`, and a search of `TauCeti/Analysis` for a sigma function or an addition theorem for `℘` finds nothing. All five files do exist on Tau Ceti's main branch (the last commit to `AdditionTheorem.lean` is dated 2026-11-25), so the README describes a later Tau Ceti than the one it is pinned to. The same holds for the sentences built on these files: "Tau Ceti proves the injectivity through the addition theorem instead" (lines 45–46, 617–618; at the pin `Uniformization.lean` has the surjectivity, `weierstrassPoint_surjective`, and only local injectivity near lattice points), the Scope list of lines 653–661, and lines 25–28 of the docstring of `Suggested.lean`.

The smallest change is one of two. Either update the text once the repository's pin contains these files, and then check each path at that pin; or make the text true at this pin: cite `σ` by ModularCurvesPartII §1.4a alone (the supplier contract already does), describe the entire case of §2.1 as the composition of the two Mathlib lemmas only (true at the pin, where `Uniformization.lean`, lines 530–531, uses it inline), and state the addition theorem for `℘` and the degree-two theorem as prose targets here or under a named roadmap section, since "or Whittaker–Watson §20.3" is a citation and not a supplier.

## C01 — The description repeats the same claim about the pinned Tau Ceti

The description says: "Results formalized in Tau Ceti (the entire case of Liouville's first theorem, `σ`, the addition theorems, the torus residue theorem, the degree of principal divisors, the generator theorem, the degree-two Weierstrass map) are named in Scope and not restated", next to "Tau Ceti 2fd255d". At `2fd255d` the files named for these in the README are absent (R01). Once R01 is settled, the sentence should say which of these are in the pinned Tau Ceti and which are targets or owned by a named roadmap. The rest of the description agrees with the head: a new roadmap, 5 definitions and 25 theorems, 25 `sorry`, the seven Tau Ceti imports, one roadmap supplier.

## N01 — The route of §1.3 cites the wrong Mathlib lemma for "poles only on `Λ`"

In the proof route of §1.3 (lines 187–188), `PeriodPair.order_weierstrassP` gives the order `−2` at lattice points; that `℘` has no pole elsewhere is `PeriodPair.analyticOnNhd_weierstrassP`, which the *Needs:* line would list as well.

## Questions for the author

- The routes of §§2.2 and 2.4 apply `TauCeti.Contour.classicalResidueTheorem_nullHomologous` to the boundary of a parallelogram, which needs that boundary to be null-homologous in a neighbourhood and to have winding number `1` about each interior point. Is there a pinned declaration for this? A search by name for parallelogram, rectangle or polygon winding numbers in `TauCeti/Analysis/Contour` found only circle statements and star-convexity files, which I did not read through.
- The remark in §3.1 that Armitage–Eberlein Theorem 7.9 "omits the two side conditions" reports a defect of the source. The dimension count as the README states it is correct (see the table); the book could not be read, so the remark about its wording is unchecked.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsEllipticFunction`, `ellipticSubalgebra` | `℘`, `ζ`, `z℘(z)` on `ℤ+ℤi`, `z = 0.23+0.17i` | `ζ(z+1)−ζ(z) = 3.14159…`; `℘(z) = 3.80112−10.95785i`; ODE residual `4·10⁻¹²` in doubles | Checks true; body is real, elaborates |
| 1.2 parallelogram, finiteness, corner independence | `a = 0` against `ZSpan.fundamentalDomain` (`Mathlib/Algebra/Module/ZLattice/Basic.lean:93`); infinite support | both are `{m | ∀ i, repr m i ∈ Ico 0 1}`; bijection carries supports, so `finsum = 0` on both sides | sound |
| 1.3 periods | constant `f`; `℘(2z)`; `℘(z+1/2)−℘(z)` | constant: every `p` a period, hypothesis needed; `℘(2z)`: periods `Λ/2`; difference `0.83039+18.95569i` | sound |
| 2.1 first theorem, same divisor | `f = 0` (order `⊤ ≥ 0`); `f/g` of divisor `0` | constant `0`; `c ≠ 0` from `hf0` | sound |
| 2.2 residue sum | `ζ(z−a)−ζ(z−b)`; `ζ(z−a)` alone; definition at `TauCeti/Analysis/Contour/Residue/Basic.lean:80` | residues `1, −1`, sum `0`; alone: sum `1`, not elliptic; residue is `0` unless order `< 0` | sound |
| 2.3 order, zeros = poles, value count, `≥ 2`, derivative | `f = 0`, `f = c`, `℘`, `℘′`, `℘(2z)`, `ζ(z−a)−ζ(z−b)`; `℘ − e₁` | orders `0, 0, 2, 3, 8, 2`; derivative orders `3 = m+1` and `4 = 2m`; `℘″(1/2) = 189.0727 = g₂` | sound; both bounds sharp |
| 2.4 Abel's condition | `℘(z−c)`, `τ = 0.3+1.1i`, corner `−0.137−0.093i`; `f = 0` | `(1/2πi)∮f′/f = 3·10⁻¹⁵`; `(1/2πi)∮zf′/f = 1.3+1.1i = ω₁+ω₂`; zero divisor gives `0 ∈ Λ` | sound |
| 3.1 Hermite: construction, decomposition, uniqueness, dimension | `n = 0`; `℘ = −ζ′`; `−π+ζ(z)−ζ(z−1)` on `ℤ+ℤi`; `r = 1, n₁ = 1`; product of two `℘` | `n = 0` gives `C`; `η(1) = π`, so congruent points break uniqueness; dimension `1`; both sides `−12.45063−3.23532i` | sound |
| 3.2 Abel's theorem | `D = 0`; `(c)−(0)`; divisor of `℘−℘(b)` | `f = 1`; degree `0`, sum `c ∉ Λ`, no `f` (order would be `1`); sum `ω₁+ω₂ ≠ 0` | iff sound both ways |
| 4.1 even functions | `f = 0`, constants, `℘″`, `℘(2u)` | `p = 0`: `0 = 0`; `℘″`: `deg p = 2`, order `4`, value `−728.29281−499.82524i`; duplication: `0.18694−0.37494i` both sides | sound |
| 4.2 the field, uniqueness | `℘(z+a)` | both sides `−3.03364−0.38894i`; parity splits `R(℘)` from `℘′S(℘)` | sound |
| 4.3 relation, addition theorem | `(℘, ℘′)`; `(℘, ℘²)`; `g` constant; both constant; `f` constant | degrees `3 ≤ 3`, `2 ≤ 2`; `2 ≤ 4`, `1 ≤ 2`; `X₁−c`: `1 ≤ m`, `0 ≤ 0`; excluded by `hc`; `X₀−c`; symmetric form `−1473.53253+5433.84777i`, with `+g₃`: `−4522.48792−114.64039i` | sound; cleared characteristic polynomial has `X`-degree exactly `n` |
| 4.4 torus | `F` with poles (`finitePart = 0` there); `P`, `P′` | lift is periodic by construction, meromorphic by `meromorphicAt_finitePart` (`FunctionField.lean:204`); hypotheses fix `P`, `P′` uniquely | sound |
| R01: files at the pin | five cited paths at `2fd255d`; same paths on Tau Ceti main | pin: all five absent; main: all five present | false at the pin |

- Source locators checked against the text: 0 of the six books (none readable).
- Library declarations opened at the pin: 19 (Mathlib `Weierstrass.lean` 60, 72, 112, 268, 310, 506, 519, 561, 584, 921; `ZLattice/Basic.lean` 93, 259; `Meromorphic/Basic.lean` 760; `Divisor.lean` 41; Tau Ceti `Residue/Basic.lean` 80, `Cycle.lean` 226, `LogDeriv.lean` 63, `WeierstrassZeta.lean` 122, 202; `FunctionField.lean` 104, 144, 204, 237, 254, 427; `Degree.lean` 247; `FunctionField/Degree.lean` 201, 352).
- Cross-roadmap citations resolved on main: 7 (ModularCurvesPartII §§1.1, 1.4a; SpecialFunctionsJacobiElliptic §§5.1, 7.1 and its order-two item; SpecialFunctionsLame; EllipticCurvePeriodsAndModularParametrizations Layer 1).
- Elaboration: `Suggested.lean` exits 0 with 25 `sorry` warnings and no other message.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on a scratch copy: none of the 25 theorems closes.
- `#check @name` for all 30 declarations: each elaborated type agrees with its README statement; no binder is lost.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`.
- The pull request changes nothing outside the roadmap folder.

Overlap check: read SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta, SpecialFunctionsLame (and ModularCurvesPartII §§1.1, 1.4a); `σ` and its quasi-periodicity are shared and owned by ModularCurvesPartII §1.4a, cited here; nothing else shared. A search of all open roadmap heads for Liouville's theorems, period parallelograms and the field `ℂ(℘, ℘′)` found no other owner.

Source independence: 0 passages compared with 0 sources, because no text could be read; largest share Whittaker–Watson, 21 of 88 locators in the layers; contents not compared with the text. By the README's own locators, Layers 1–2 run in the order of its §§20.1–20.14, which the chain §2.2 → §2.3 → §2.4 forces, and Layers 3–4 do not (§§20.52, 20.53, 20.51, 20.54).

Research link: Liouville's theorems and the field `ℂ(℘, ℘′)` are prerequisites of the uniformization of the Weierstrass cubic (ModularCurvesPartII §1.1) and of the addition laws in SpecialFunctionsJacobiElliptic §§5.1, 7.1 and Hermite's product in SpecialFunctionsLame; this rests on the README's "Downstream consumers". Its sources are textbooks (Lang 1987; Freitag–Busam 2009).

## Not verifiable

- Every locator into Whittaker–Watson, Freitag–Busam, Lang, Lawden, Stein–Shakarchi and Armitage–Eberlein, including all thirteen sampled sections: the sources service returned no text for any of the six (network errors on two attempts; the Springer DOIs are paywalled, the Cambridge page is in no licence class).
- The wording and arrangement comparison with the sources, for the same reason.
- The Scope claims about results on compact Riemann surfaces (the residue theorem for differentials, the degree of a principal divisor, Riemann–Roch) were not located at the pin by a name search and were not pursued further.

## Source issues

- none

## For the human reviewers

- Not tested: Whittaker–Watson has the largest share of the locators (21 of 88) and its text and contents page could not be read; wording and arrangement were not checked against it or any of the other five books.
- Licence: the README's "Prior formalization" section links the author's repository lean-CKMA (stated Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these theorems; the repository was not opened.
