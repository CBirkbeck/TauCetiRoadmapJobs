# Review of SpecialFunctionsSpheroidal (pull request #3535 at b6962eb)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since the Liouville substitution of 2.3 now has the exponent `−1/4` with `z = cos t`, which I recomputed to give DLMF 30.2.2 exactly. Both small corrections (the bound in 6.1, the oblate invariants in 1.2) and the format note on the `*Needs:*` lines are also repaired, and no repair introduced a problem. One format note and one carried question remain, neither blocking; the point for the human reviewers is unchanged.

## N01 — The `*Needs:*` lines of 6.3 and 6.4 still omit the sections their routes use

The route of 6.3 takes the value at infinity from 6.4, and the route of 6.4 uses 6.1 and 4.5 (`A^{−m}_n ≠ 0`); both lines name SpecialFunctionsBessel 3.2 only. With 6.2 now listing 6.3, the chain 6.2 → 6.3 → 6.4 → 6.1, 4.5 has no cycle, and listing it would let an implementer see that.

## Questions for the author

- Carried from the previous review: the Check of 4.4 and the description say that Falloon–Abbott–Wang (5), p. 5479, print the denominator of the `γ²`-term of `B` as `(2ν + 4k + 3)(2ν + 4k + 5)`. The arXiv version (math-ph/0212051v1) prints `(2ν + 4k − 1)(2ν + 4k + 3)` in its (4b) and numbers its equations differently. Is the misprint in the journal version only? The journal version is paywalled, so its equation numbers and pages remain unchecked.

## Previous findings

- R01 — repaired: 2.3 now reads "the substitutions `z = cos t`, `w = (1 − z²)^{−1/4} u` and `ζ = γz` turn 30.2.1 into 30.2.2–30.2.3 and 30.2.4".
- C01 — repaired: 6.1 now has `ψ^{(j)}_N(γz) = O((2N)!/(2^N N! (γ|z|)^{N+1}))`, the size `(2N − 1)!!/|w|^{N+1}`.
- C02 — repaired: 1.2 now names "the invariants `iξ · η = iz/c` and `η² − ξ² = 1 − (x² + y² + z²)/c²`".
- N01 — repaired: 4.5, 6.2, 6.6, 7.1 and 7.2 now list the internal sections named (4.5: 2.1, 3.3, 4.4; 6.2: 2.1, 4.4, 6.3; 6.6: 5.2, 6.2, 6.5; 7.1: 3.3, 4.2, 5.2; 7.2: 4.3, 5.2).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 Liouville form (changed) | `w = (sin t)^{−1/2} g` in `w″ + cot t·w′ + (λ + γ² sin² t − μ²/sin² t) w` | first-order term `(2a + 1) cot t = 0` at `a = −½`; zeroth-order extra `½csc² − ¼cot² = ¼ + ¼csc²`; result `g″ + (λ + ¼ + γ² sin² t − (μ² − ¼)/sin² t) g` | equals DLMF 30.2.2 | none |
| 1.2 bounded product, oblate (changed) | oblate map, `ξ ↦ iξ` | `x² + y² + z² = c²(ξ² + 1)(1 − η²) + c²ξ²η² = c²(1 + ξ² − η²)`; `z = cξη`, so `iξ·η = iz/c` | holds | none |
| 6.1 bound for `j = 2, 3, 4` (changed) | `N → N + 2`, `N = n + 2k`; `N = 10` | `(2N)!/(2^N N!) = (2N − 1)!!`, `19!! = 654729075`; step factor `(2N + 1)(2N + 3) ≈ 16k²`; times `γ²/(16k²)·(γ|z|)⁻²` gives `1/|z|²` | converges for `|z| > 1`, agrees with the section's Check | none |
| `*Needs:*` of 4.5, 6.2, 6.6, 7.1, 7.2 (changed) | each added section read against the route; cycle search | 6.2 → 6.3 → 6.4 → 6.1, 4.5; 4.5 → 2.1, 3.3, 4.4; 6.6 → 5.2, 6.2, 6.5; 7.1 → 3.3, 4.2, 5.2; 7.2 → 4.3, 5.2; no back edge | no cycle | N01 |

The rows for the untouched statements stand as in the previous review, of `58959e8`.

- Source locators checked against the text: DLMF 30.2.2–30.2.3 (substitution and normal form) and 30.14.2 (oblate map), for the changed passages; the sampled sections 2.3, 4.5 and 7.1 fall in the change through one formula and three `*Needs:*` lines, all checked.
- Library declarations: none touched by the change; `Suggested.lean` is unchanged since `58959e8`.
- Cross-roadmap citations in the changed passages: none new (the added `*Needs:*` entries are sections of this roadmap, all present).
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` gives 31 `sorry` warnings and the output of the ten `#check` lines, nothing else; single `import Mathlib` plus three `TauCeti.*` modules, no `set_option`.
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the roadmap folder.
- Pull request text: title and description read against this head; the change (four README passages, no statement added or removed, no supplier change) contradicts no sentence and leaves nothing unstated.

Overlap check: read SpecialFunctionsMathieu, SpecialFunctionsLegendre, SpecialFunctionsLame, RegularSturmLiouvilleProblems, SpecialFunctionsBessel (open revision), TurningPointsAndUniformAiryExpansions, ExponentialRieszBasesAndKadec, EllipsoidalFiguresOfEquilibrium (as in the previous review; the change touches no owned object); nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (DLMF §§30.2, 30.14), none shared beyond formulas; largest share DLMF, about 70 of 115 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent. Osipov–Rokhlin–Xiao, Kristensson, Lebedev, Temme and Courant–Hilbert could not be read.

Research link: Layer 7 is the Slepian–Pollak time–band limiting theory in the form of Osipov–Rokhlin–Xiao (2013); Layers 2–6 are the Meixner–Schäfke theory as in DLMF Chapter 30 (Volkmer) and Falloon–Abbott–Wang (2003). Rests on the README's sources and DLMF §§30.11, 30.15.

## Not verifiable

- Osipov–Rokhlin–Xiao (Springer, 2013): paywalled; its theorem, equation and page locators unchecked, as in the previous review (the statements cited to it were checked by computation there).
- Kristensson (Springer, 2010) §§8.6.2–8.6.3; Lebedev §8.6; Temme §10.2.5; Courant–Hilbert Vol. I Ch. IV §8.3: no legal copy read.
- Falloon–Abbott–Wang, journal version: paywalled; only arXiv v1 read, whose equation numbers and pages differ.

Automatic checks set aside as false positives: the section comment "Library declarations consumed" at the end of `Suggested.lean` was reported as a header with no declaration under it; it is followed by ten `#check` lines that pin library declarations, which the form rules allow.

## Source issues

- **Error** in DLMF at 30.11.6, §30.11(iii): the source says the error term for `j = 1, 2` is of order `z⁻²` times the exponential of `|Im z|`; it should be the exponential of `|Im(γz)|`, since `ψ_n^{(3,4)}(γz)` have that size; affects a stated result.
- **Gap** in DLMF at 30.8.7–30.8.8, §30.8(i): the source says the two coefficient ratios have the stated limits as `k → ∞` with no condition on `γ²`; it should be for `γ² ≠ 0`, since at `γ² = 0` the coefficients and `A_k` vanish; affects a stated result.
- **Gap** in DLMF at 30.11.4, §30.11(i): the source says the sums `A^{±m}_n(γ²)` are nonzero without argument; it should be supported by a proof or reference (for `A^{−m}_n` the value of the entire factor at `1` gives one); affects the proof.

## For the human reviewers

- Licence: the description says much of DLMF Chapter 30 is formalised in the author's own repository `bjbraams/lean-DLMF` (`DLMF/Spheroidal/`, Apache 2.0) and that no code is copied; `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` was not compared with that repository.
