# Review of SpecialFunctionsOrthogonalPolynomialsGeneral (pull request #3510 at 9142be1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 69 lines changed since `6b519ae`: three edited README passages (the kernel-polynomial sentence of §6.6, one downstream-consumer bullet, one scope sentence) and the generated `PROGRESS.md` and `STATUS.md` that arrive with the merge of `main`. Accepted: the one small correction of the previous review is repaired, the repaired sentence was recomputed for `M = 0` and `M = 1`, and both new cross-roadmap links resolve to sections that say what is claimed. No finding, no small correction, no format note. For the human reviewers, as before: the three books §§6.4–6.7 cite (Ismail, Gautschi, Chihara) could not be read legally.

## Previous findings

- C01 (the previous report's only remark; it had no finding) — repaired: "for each of them the kernel polynomials at `a` (4.3) are nonzero multiples of the `p_n`, since `|x − a| dν = dμ` (6.1) … the same monic kernel polynomials".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.6, third bullet: kernel polynomials of `ν` at `a` are nonzero multiples of `p_n` | `μ = (1+x)dx` on `[−1,1]`, `a = −1`; `M = 0` (`ν` Lebesgue) and `M = 1`; n = 0, 1 | `M=0`: `K₀ = 1/2`, `K₁ = 1/2 − 3x/2 = −(3/2)(X − 1/3)`; `M=1`: `ν(ℝ)=3`, `Q₁ = X+1/3`, `h₁ = 4/3`, `K₀ = 1/3`, `K₁ = 1/6 − x/2 = −(1/2)(X − 1/3)`; `p₁ = X − 1/3` | holds; constants differ with `M`, the monic normalisation is `p_n` in both | none |
| same, general argument | `ν` on `[a, ∞)`, atom at `a` allowed | 6.1 applies with `y = a ≤ x` `ν`-a.e.; `\|a − x\| dν = dμ` (the atom has weight 0); leading coefficient `Q_n(a)/h_n ≠ 0` since zeros of `Q_n` lie in `(a, ∞)` (5.1) | degree exactly `n`, so a nonzero multiple of `monic μ n` by uniqueness (2.2) | none |
| Downstream bullet: Radau and Lobatto measures from 6.1 once or twice, or 6.4 | support in `[a, b]` | `\|x−a\| dμ`: 6.1 at `y = a`; `(x−a)(b−x) dμ = \|x−b\|·\|x−a\| dμ`: 6.1 at `a` then `b`; or 6.4 with `m = 2`, `Φ = (X−a)(X−b) ≤ 0` on the support | agrees with GaussQuadratureErrorsAndExtrapolation §1.2 as on main | none |

The rows of the previous review, of `6b519ae`, stand for every statement this change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers, third bullet | GaussQuadratureErrorsAndExtrapolation §1.2 | yes, on main: "1.2 The Radau and Lobatto rules" | yes: defines the Radau and Lobatto measures `\|t − a\| dμ`, `\|t − a\|\|t − b\| dμ` and derives well-posedness from this roadmap's 6.1 at `a` and at `b` | a consumer, not a supplier; no `*Needs:*` edge |
| Scope and ownership, last not-owned bullet | OrthogonalPolynomialsOnTheUnitCircle §2.1 | yes, on main: "2.1 Geronimus' theorem" | yes: Schur parameters of the Schur function of a nontrivial probability measure are its Verblunsky coefficients | a boundary statement, not a supplier |

- Source locators checked against the text: 0; the change adds none and rewords one sentence around Chihara, Ch. I, Exercise 7.2 (not readable, below). Seeded sample: of the 15 targets only 6.6 lies in the change; recomputed above.
- Cross-roadmap citations resolved: 2 of 2, both on main and present in this branch (relative links exist).
- Library at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): neither mentions Geronimus or Uvarov, and no Christoffel hit concerns orthogonal polynomials; the pinned Tau Ceti has `Analysis/OrthogonalPolynomials/{Basic,System,Recurrence,Gaussian}.lean`, `RingTheory/Polynomial/ThreeTermRecurrence.lean` and `Algebra/ContinuedFractions/JFraction.lean`, consistent with the description's "implements §§1.1–1.4, 2.1–2.3, 3.1".
- Elaboration of `TauCetiRoadmap/SpecialFunctionsOrthogonalPolynomialsGeneral/Suggested.lean`: exit 0, 76 `sorry` warnings, no other warning, no error. The file is byte-identical to the one reviewed at `6b519ae`, so signatures and the one-tactic probe stand as before.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: no layer, heading or declaration removed or renumbered; `PROGRESS.md` and `STATUS.md` are `main`'s generated files (the folder's diff against `main` is `README.md` and `Suggested.lean` only). Nothing outside the folder changes against `main`.
- Pull-request text against this head: the pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`), the counts (76 `sorry` theorems, 6 added declarations), the sections edited (including the two links added in this revision) and the supplier paragraph agree with the head.
- Other open pull request touching this roadmap: the one marking the core roadmaps; the two heads merge cleanly, no order needed.

Overlap check: read the scope of JacobiOperatorsAndIndeterminateMomentProblems, OrthogonalPolynomialsOnTheUnitCircle, GaussQuadratureErrorsAndExtrapolation, ZerosOfOrthogonalPolynomials, KrylovMethodsAndOrthogonalPolynomials and HankelFormsAndRealMomentProblems as in the previous review, and searched all open heads and main again for the Christoffel, Uvarov and Geronimus transformations and Darboux factorizations; nothing shared. OrthogonalPolynomialsOnTheUnitCircle owns Geronimus' theorem on Schur parameters (§2.1), which the scope now links; GaussQuadratureErrorsAndExtrapolation §1.2 owns the Radau and Lobatto measures and consumes 6.1.

Source independence: changed passages only: 3 passages changed, 0 could be compared with a source (the only source they name, Chihara 1978, is not legally readable; the other two passages cite roadmaps, not sources); largest share DLMF, 53 of about 193 locators; the change adds, removes or reorders no layer, so the contents were not compared.

Research link: §§6.4–6.7 are the Christoffel, Uvarov and Geronimus modifications and the Darboux (LU/UL) step on Jacobi matrices as in Ismail (2005, §§2.7, 2.9) and Gautschi (2004, §§1.6, 2.4); they underlie Gauss–Radau and Gauss–Lobatto rules and modification of recurrence coefficients. Rests on the README's sources and downstream-consumers section.

## Not verifiable

- Chihara (1978), Ch. I, Exercise 7.2 (p. 39): that the exercise is about systems sharing their monic kernel polynomials, as the reworded sentence of §6.6 says; no legal copy found, no local copy. The mathematics of the sentence was recomputed instead.
- Ismail (2005), Gautschi (2004) and Chihara (1978) locators of §§6.4–6.7, as listed in the previous review: unchanged by this revision and still unread.

## Source issues

- none

## For the human reviewers

- **Not tested.** §§6.4–6.7 cite only Ismail (2005), Gautschi (2004) and Chihara (1978); none could be read, so their roughly 19 locators and the wording (including the route of §6.4, labelled "Ismail's proof") were not compared with the books.
- **Licence.** The README's prior-formalization section names the author's `lean-DLMF` repository; the description says it does not state the results of 6.4–6.7, and the new declarations were not compared with it.
