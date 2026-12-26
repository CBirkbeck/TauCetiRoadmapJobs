# Review of ShimuraCompactifications (pull request #9232 at 54f5ea6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `7d33d4c`. Each claim the new §0.22 makes about Mathlib's `TotalAddMonoidAlgebra` was checked again by elaboration at the pin (the convolution formula, the unit, associativity, the semiring instance, and the absence of a commutative-ring, algebra or module structure), and the sentence the change removes, that Mathlib puts no ring structure on these functions, is false at the pin. The citations of the section, the record against the merge base, the fingerprint kind, the dependency and section checks and the elaboration of `Suggested.lean` were checked as well. Accepted with no finding: three small corrections and two format notes, none blocking, all carried over from the previous review of this same head; nothing is left for a human to decide.

## C01 — Mathlib's type needs a semiring of coefficients, so it cannot carry the module `N[[P]]`, and §0.22 does not say what does

"These and the API below are developed on Mathlib's type, with no new carrier" (§0.22, line 661) reads as covering the module `N[[P]]`, and an implementer who takes it so is stopped at once. `TotalAddMonoidAlgebra` is a structure over `[Semiring R]` (`Mathlib/Algebra/TotalMonoidAlgebra/Defs`), and at the pin `TotalAddMonoidAlgebra N P` for an `R`-module `N` fails with "failed to synthesize Semiring N". The module is used by `map`, by the comparison `R[[P]] ⊗_R N → N[[P]]`, and by §8.59, whose `q`-expansions lie in `L_R[[P]]` for an invertible module `L_R` (line 4576). The mathematics is unaffected. The smallest repair names the carrier of `N[[P]]` in that sentence, for instance "`N[[P]]` is carried by the functions `P → N`, with `R[[P]]` acting by the same convolution", or limits "with no new carrier" to the ring.

## C02 — The ownership paragraph lists the ring of formal series as owned here, though §0.22 now takes its carrier and semiring structure from Mathlib

The **Owned here.** paragraph of Scope and ownership (line 4887) lists "The ring of formal series of a commutative monoid in which each element has finitely many decompositions" without mentioning Mathlib, while §0.22 opens "The ring `R[[P]]` is Mathlib's `TotalAddMonoidAlgebra R P`". A reader of the ownership section sees two owners of one object. A clause would settle it, for instance "built on Mathlib's `TotalAddMonoidAlgebra`, which supplies the carrier and the semiring structure", followed by what this roadmap adds (the commutative ring and `R`-algebra structures, the module `N[[P]]`, and the API).

## C03 — The description says only §0.22 changes, but the head also changes the supplier contracts

"Only §0.22 of the README changes" does not match the head, which also changes the entry under `### From Mathlib` in the supplier contracts (line 4978). The bullet "List of Mathlib names" reads as if that list were in §0.22, whose own list, on its *Needs:* line, is unchanged. It would read right as "Only §0.22 of the README and its entry under `### From Mathlib` in the supplier contracts change."

## N01 — §0.22's *Needs:* line omits `TotalAddMonoidAlgebra`, now the section's carrier

The line (from line 797) lists the other Mathlib names the section uses; the type is named only at lines 649 and 4978. Add `TotalAddMonoidAlgebra` with `TotalAddMonoidAlgebra.coeff_mul` and `TotalAddMonoidAlgebra.semiring`, as the `### From Mathlib` entry does.

## N02 — The changed text of §0.22 gives Mathlib names without their namespace

`coeff_mul`, `ext`, `coeff_single`, `single_mul_single`, `ofCoeff`, `coeffEquiv`, `nonUnitalSemiring` and `semiring` (lines 653–660 and 685–687) are all `TotalAddMonoidAlgebra.*`. A bare `coeff_mul` stands a few lines from `MvPowerSeries.coeff_mul`, so a search for it finds the wrong lemma first.

## Previous findings

- The previous review read this same head and had no finding. Its three small corrections and two format notes are not repaired (the head has not moved) and are repeated above after rechecking each.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22: `R[[P]]` is `TotalAddMonoidAlgebra R P`, product by `coeff_mul` | `P = ℤ/2`, `R = ℤ`; elaborated signature | `(x*y).coeff m = ∑ over antidiagonal m`; `(e_1e_1)(0) = 1·1 = 1`, `(e_1e_1)(1) = 0`: `e_1² = e_0` | true | none |
| 0.22: unit `single 0 1`, constants `single 0 r` | `one_def`; `P = {0}` | `1 = single 0 1` (elaborated); `P = {0}`: product at 0 is `f(0)g(0)`, the ring is `R` | true | none |
| 0.22: associativity and semiring instances | elaborated signatures | `nonUnitalSemiring`: `AddSemigroup`, `HasAntidiagonal`; `semiring`: `AddMonoid`, `HasAntidiagonal`, `DecidableEq`; README: "given decidable equality on `P`" | agree | none |
| 0.22: `single_mul_single` is `e_p e_q = e_{p+q}` | `r₁ = r₂ = 1` | `single m₁ r₁ * single m₂ r₂ = single (m₁+m₂) (r₁r₂)`; with `r = 1`: `e_p e_q = e_{p+q}` | true | none |
| 0.22: Mathlib has no commutative ring, no `R`-algebra, no `N[[P]]` | `R` commutative ring, `N` an `R`-module | `Semiring` found; `CommSemiring`, `Ring`, `Algebra R`, `Module R` not synthesized; `TotalAddMonoidAlgebra N P` fails on `Semiring N` | true; carrier of `N[[P]]` unnamed | C01 |
| 0.22 API: `ext`, `coeff_mul` in Mathlib; `coeff_one`, `coeff_C` from `coeff_single` | elaborated | `ext : x.coeff = y.coeff → x = y`; `(single m r).coeff = Pi.single m r`, so `coeff 1 = Pi.single 0 1`, `coeff (C r) = Pi.single 0 r` | true | none |
| 0.22: product equals `DiscreteConvolution.addRingConvolution` | `addRingConvolution_eq_sum_antidiagonal`, elaborated | `addRingConvolution f g x = ∑ over antidiagonal x of f(a)·g(b)`, the sum of `coeff_mul` | true | none |
| 0.22 removed sentence: no associativity, no ring structure in Mathlib | the pin at head | `TotalAddMonoidAlgebra.nonUnitalSemiring` and `.semiring` elaborate | old sentence false; removal right | none |
| 8.59 (affected): `q`-expansion in `L_R[[P]]` | `L_R` invertible module, not a ring | `TotalAddMonoidAlgebra L_R P` does not form | mathematics holds; carrier unnamed | C01 |
| 8.55 (the one Lean statement, untouched) | elaboration at this head | one `sorry` warning at line 46, nothing else | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.22 | ScatteringDiagrams §0.3 | yes | yes | filtered algebras and their completions, used by `limit`; citation untouched |
| 0.22 | ScatteringDiagrams §0.1 | yes | yes | positive degree data; citation untouched |
| 0.22 | ScatteringDiagrams §4.1 | yes | yes | the degree completion; citation untouched |

- Library declarations opened at the Mathlib pin: ten in `Mathlib/Algebra/TotalMonoidAlgebra/Defs.lean` and `Mathlib/Topology/Algebra/InfiniteSum/DiscreteConvolution.lean`, by `#check`; five instance searches, four failing as the README says; `Defs.lean` is the only Mathlib file naming the type.
- Tau Ceti pin: `TauCeti/Algebra/PositiveDegrees` and `TauCeti/RingTheory/NovikovSeries` exist; `TauCeti/Algebra/TotalMonoidAlgebra` does not, so the suggested home is a proposal and no *In Tau Ceti:* line is owed.
- Record: 10 layers at the merge base and at the head; no heading removed, retitled or added; §0.22 keeps its id, title, Checks and API bullets. No file outside the folder changes besides the pull request's own fingerprint record.
- Fingerprint: one unit, §0.22, recorded `strengthened` and read so. The carrier of every API item moves to Mathlib's type, so `strengthened` is right.
- Automatic checks: every check of the gate passed; `depcheck: 154 roadmaps, 811 edges, 0 problem(s)`; `sections: 0 finding(s) against 7d33d4c85bb8`; no supplier gap. `Suggested.lean` elaborates with the one `sorry` warning.
- Downstream use: 0.23 completion of a closed stratum as `R[F_σ][[P̄]]`, 4 clauses: carrier → Mathlib `TotalAddMonoidAlgebra`; finite decompositions of `P̄` → `TauCeti.PositiveDegrees`; commutative ring and algebra structure → 0.22; identification with the adic completion → 0.22.
- `metadata.toml`: `topic = "math.AG"`, `core = true`.
- Filed text: none found.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, AbelianSchemesAndArithmeticModuli; nothing shared with the changed passages (the carrier is Mathlib's, the API on it this roadmap's). The other open pull request the overlap report names does not conflict with this head.

Source independence: changed passages only. Three passages (the opening of §0.22, its first API bullet, the `### From Mathlib` line) compared with one text, the docstrings of Mathlib's `TotalMonoidAlgebra/Defs.lean`; nothing shared beyond declaration names; the change cites no literature source. Largest share of the README's locators: [Lan], by the previous review's rough count 66 of 217. Contents not compared: the change adds, removes and reorders no layer.

Research link: §0.22's series rings are the completed local rings of the toric boundary charts (0.23) from which the toroidal compactifications of Pink (1990) and Lan (2013) are glued, and the rings holding Hilbert `q`-expansions (8.59). Rests on the README's Summary and §§0.23 and 8.59.

Scope: mainstream mathematics — headline targets in Pink (Bonner Mathematische Schriften 209, 1990), Lan (London Math. Soc. Monographs 36, Princeton University Press, 2013) and Madapusi Pera (Ann. Sci. Éc. Norm. Supér. 52, 2019); venues from the README's references, the last checked in an earlier review; the change adds no target or source.

## Not verifiable

- Fourteen targets of the seeded sample lie in untouched text the change does not affect; their locators were not opened in this review of the change. §0.22 cites no literature source.
- The venues of Pink and Lan were taken from the README's references; the publishers' pages were not opened.

## Source issues

- none

## For the human reviewers

- none
