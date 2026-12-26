# Review of ShimuraCompactifications (pull request #9232 at 54f5ea6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `7d33d4c`. Every claim the new §0.22 makes about Mathlib's `TotalAddMonoidAlgebra` at the pin was checked by elaboration (the convolution formula, the unit, associativity, the semiring instance, and the absent commutative-ring, algebra and module structures), and the sentence the change removes, that Mathlib has no ring structure on these functions, was indeed false at the pin; the section's citations, the record against the merge base, the fingerprint kind and the automatic checks were checked too. Accepted with no finding: three small corrections (Mathlib's type needs a semiring of coefficients, so it cannot carry `N[[P]]` and the text no longer names what does; the ownership paragraph does not mention Mathlib's carrier; one sentence of the description) and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Mathlib's type needs a semiring of coefficients, so it cannot carry the module `N[[P]]`, and §0.22 no longer says what does

An implementer who reads "These and the API below are developed on Mathlib's type, with no new carrier" (§0.22, line 661) as covering the module `N[[P]]` is stopped at once. `TotalAddMonoidAlgebra` is a structure over `[Semiring R]` (`Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean`), and at the pin `TotalAddMonoidAlgebra N P` for an `R`-module `N` fails to elaborate, with "failed to synthesize Semiring N". The module is used by `map`, by the comparison `R[[P]] ⊗_R N → N[[P]]`, by `twist` and `semiInvariants` of §0.22, and by §8.59, whose `q`-expansions live in `L_R[[P]]` for an invertible module `L_R` (line 4576). The Novikov series that §0.22 compares with do not have this problem, because `TauCeti.NovikovSeries` asks of its coefficients only a zero (`TauCeti/RingTheory/NovikovSeries/Basic`). The mathematics is unaffected. The smallest repair would name the carrier of `N[[P]]` in that sentence, for instance "`N[[P]]` is carried by the functions `P → N`, with `R[[P]]` acting by the same convolution", or limit "with no new carrier" to the ring.

## C02 — The ownership paragraph still lists the ring of formal series as owned here, though §0.22 now takes its carrier and semiring structure from Mathlib

The **Owned here.** paragraph of Scope and ownership (line 4887) lists "The ring of formal series of a commutative monoid in which each element has finitely many decompositions" and does not mention Mathlib. §0.22 now opens "The ring `R[[P]]` is Mathlib's `TotalAddMonoidAlgebra R P`", so a reader of the ownership section sees two owners of one object. A clause would settle it, for instance: "built on Mathlib's `TotalAddMonoidAlgebra`, which supplies the carrier and the semiring structure, with its commutative ring and `R`-algebra structures, the module `N[[P]]`, …".

## C03 — The description says only §0.22 changes, but the head also changes the supplier contracts

"Only §0.22 of the README changes" does not match the head, which also changes the entry under `### From Mathlib` in the supplier contracts (line 4978). The bullet "List of Mathlib names" reads as if that list were in §0.22, but §0.22's own list of Mathlib names, on its *Needs:* line, is unchanged. Would read right as: "Only §0.22 of the README and its entry under `### From Mathlib` in the supplier contracts change."

## N01 — §0.22's *Needs:* line (line 797) omits `TotalAddMonoidAlgebra`, now the section's carrier

That line lists every other Mathlib name the section uses. Add `TotalAddMonoidAlgebra` with `TotalAddMonoidAlgebra.coeff_mul` and `TotalAddMonoidAlgebra.semiring`, as the `### From Mathlib` entry already does.

## N02 — The changed text of §0.22 gives Mathlib names without their namespace

`coeff_mul`, `ext`, `coeff_single`, `single_mul_single`, `ofCoeff`, `coeffEquiv`, `nonUnitalSemiring` and `semiring` (lines 653–660 and 685–687) are all `TotalAddMonoidAlgebra.*`. Bare `coeff_mul` stands a few lines from `MvPowerSeries.coeff_mul`, so a reader searching for it finds the wrong lemma. The full names would let a reader find each one.

## Previous findings

- The previous report on this folder (for another pull request) had no finding.
- Its two remarks, C01 (multichain generality of §7.35) and N01 (the order of the SchemeAndStackFoundations sections on the *Needs:* line of 7.3, now line 2369), lie in untouched text that this change does not affect. Neither is repaired, and they are not repeated here.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22: `R[[P]]` is `TotalAddMonoidAlgebra R P`, product by `coeff_mul` | `P = ℤ/2`, `R = ℤ` | `(e_1e_1)(0) = 1` over `{(0,0),(1,1)}`, `(e_1e_1)(1) = 0` over `{(0,1),(1,0)}`: `e_1² = e_0`, as §0.22's Check says | true | none |
| 0.22: unit `single 0 1`, constants `single 0 r` | `P = {0}`; `R = 0` | `one_def : 1 = single 0 1` (elaborated); `P = {0}`: product at 0 is `f(0)g(0)`, ring `R`; `R = 0`: `instUnique` gives the zero ring | true; matches the Check | none |
| 0.22: associativity and semiring instances | elaborated signatures | `nonUnitalSemiring` needs `AddSemigroup` and `HasAntidiagonal`; `semiring` needs `AddMonoid`, `HasAntidiagonal`, `DecidableEq`; README says "given decidable equality on `P`" | agree | none |
| 0.22: `single_mul_single` is `e_p e_q = e_{p+q}` | `r₁ = r₂ = 1`; `P = {0,a}`, `a+a=a` | Mathlib form: `single m₁ r₁ * single m₂ r₂ = single (m₁+m₂) (r₁r₂)`; `e_a² = e_a`, so `(1−e_a)e_a = 0`, as the (U) Check says | true | none |
| 0.22: Mathlib has no commutative ring, no `R`-algebra, no `N[[P]]` | `R` a commutative ring; `N` an `R`-module | instance search fails for `CommSemiring`, `Ring`, `Neg`, `Algebra R`, `Module R`; `TotalAddMonoidAlgebra N P` fails on `Semiring N` | true; carrier of `N[[P]]` unnamed | C01 |
| 0.22 API: `coeff p` linear; Mathlib's `ext`, `coeff_mul`; `coeff_one`, `coeff_C` from `coeff_single` | elaborated | `ext : x.coeff = y.coeff → x = y`; by `coeff_single`, `coeff 1 = Pi.single 0 1`, `coeff (C r) = Pi.single 0 r`; `→ₗ[R]` awaits the deferred module structure | true | none |
| 0.22: product equals `DiscreteConvolution.addRingConvolution` | `addRingConvolution_eq_sum_antidiagonal` | `(f ⋆ᵣ₊ g) x = ∑ over antidiagonal x of f(a)g(b)`, the same sum as `coeff_mul` | true | none |
| 0.22 removed sentence: Mathlib proves no associativity, no ring structure | same Mathlib pin at merge base and head | `TotalAddMonoidAlgebra.nonUnitalSemiring` and `.semiring` exist at the pin | old sentence false; removal right | none |
| 0.22 (affected): `P = ι →₀ ℕ` agrees with `MvPowerSeries` | the antidiagonals of the two products | both sum over `Finset.antidiagonal`; `HasAntidiagonal` is a subsingleton class (`Antidiag/Prod.lean`), so the sums agree | true | none |
| 0.23 (affected): completion is `R[F_σ][[P̄]]` | ray case `P_σ = ℕ × ℤ` | `R[F_σ]` commutative, type forms; `P̄` antidiagonal via `PositiveDegrees.ofFG`; `ℕ × ℤ`: `0 = (0,k)+(0,−k)` for every `k`, no antidiagonal, as 0.23 says | consistent | none |
| 8.59 (affected): `q`-expansion in `L_R[[P]]` | `L_R` invertible, not a ring | `TotalAddMonoidAlgebra L_R P` does not form | mathematics holds; carrier unnamed | C01 |
| 8.55 (the one Lean statement; untouched) | elaboration at this head | one `sorry` warning, line 46; no other message | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.22 | ScatteringDiagrams §0.3 | yes | yes | *AlgFiltration* and *AlgFiltration.completionSubalgebra*, as `limit` uses them |
| 0.22 | ScatteringDiagrams §0.1 | yes | yes | positive degree data |
| 0.22 | ScatteringDiagrams §4.1 | yes | yes | `Q = P` gives the degree completion, over a commutative `ℚ`-algebra |

- Library declarations opened at the Mathlib pin: `Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean` (structure line 36, `ext` 140, `single`/`coeff_single` 198/201, `one_def` 341, `coeff_mul` 376, `single_mul_single` 387, `nonUnitalSemiring` 452, `semiring` 557; no other Mathlib file mentions the type); `Algebra/Order/Antidiag/Prod.lean` 74, 93; `Topology/Algebra/InfiniteSum/DiscreteConvolution.lean` 305, 405.
- At the Tau Ceti pin, all 24 `TauCeti.NovikovSeries` names and 4 `TauCeti.PositiveDegrees` names that §0.22 names were found. The library commit the description names, 5f52f80, lies after the pin and opens `TauCeti/Algebra/TotalMonoidAlgebra/Basic.lean`, the suggested home.
- Probe: ten `#check`s elaborated with the signatures quoted above, and five instance searches failed as the README says.
- Record: the merge base and the head both have 10 layers; none is removed or retitled. Only §0.22 and one `### From Mathlib` line change, and §0.22 keeps its id, title, Checks and every API bullet.
- Fingerprint: §0.22 is the only unit and is recorded `strengthened`. The carrier of every API item moves from a new type to Mathlib's, so a completion recorded against the old text should not carry over, and `strengthened` is right.
- Automatic checks: the gate had every count zero; the dependency check gave `depcheck: 147 roadmaps, 766 edges, 0 problem(s)`; the section check gave `sections: 0 finding(s) against 7d33d4c85bb8`; the supplier-gap check reported no gap. Elaboration of `Suggested.lean` gave one `sorry` warning and nothing else. The old name `TauCeti.AddMonoidPowerSeries` occurs on `main` only in this README.
- Downstream use: 0.23 `TauCeti.Toric.completion_closedStratum`, 5 clauses: carrier `R[F_σ][[P̄]]` → Mathlib `TotalAddMonoidAlgebra`; finite decompositions of `P̄` → `TauCeti.PositiveDegrees.ofFG` and `.hasAntidiagonal`; commutative ring and algebra structure → 0.22; `AdicCompletion` → Mathlib; identification → 0.22 `adicCompletion`.
- Filed text: none found.

Overlap check: read the scope of AutomorphicBundles (its §7.5 uses a completed series ring at Hilbert cusps and does not define the general ring), PerfectoidShimuraVarieties and AbelianSchemesAndArithmeticModuli; none shares an object with the changed passages. The carrier is Mathlib's and the API on it is this roadmap's. #6810 does not change this folder against its own base and merges cleanly with this head.

Source independence: changed passages only. Three passages (the opening of §0.22, its first API bullet, the `### From Mathlib` line) were compared with the one text they describe, the docstrings of Mathlib's `TotalMonoidAlgebra/Defs.lean`, and share nothing beyond declaration names; the change cites no literature source. Largest share of the README's locators: [Lan], about 66 of 217 by a rough count. Contents were not compared, since the change adds, removes and reorders no layer.

Research link: §0.22's series rings are the completed local rings of the toric boundary charts (0.23) from which the toroidal compactifications of Pink (1990, Ch. 5–6) and Lan (2013) are glued, and the rings in which Hilbert `q`-expansions are semi-invariant elements (8.59). This rests on the README's Summary and §§0.23, 8.59, and on Pink's table of contents.

Scope: mainstream mathematics — headline targets in Pink (Bonner Mathematische Schriften 209, 1990), Lan (London Math. Soc. Monographs 36, Princeton University Press, 2013) and Madapusi Pera (Ann. Sci. Éc. Norm. Supér. 52, 2019); venues from the README's references, the last checked in the previous review; the change adds no target or source.

## Not verifiable

- The fourteen other targets of the seeded sample lie in untouched text that the change does not affect; their locators were not opened in this review of the change. §0.22, the fifteenth, cites no literature source.
- The venues of Pink and Lan were taken from the README's references; the publishers' pages were not opened.

## Source issues

- none

## For the human reviewers

- none
