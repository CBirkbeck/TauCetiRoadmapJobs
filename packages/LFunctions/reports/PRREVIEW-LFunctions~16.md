# Review of LFunctions (pull request #4687 at 35b48f9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1033 changed lines since `0a7d567`. I checked every added or changed statement, route and citation (§§2.1, 3.2–3.4, 3.8, 5.3–5.5, 6.5–6.13, 7.1, 7.3, 7.5, 8.1 and the Lean file), the record against the merge base, the Hecke, Loeffler–Stoll and Lebacque locators, the elaboration and the dependency check (both clean). Changes are needed for two findings: the new route of `unitaryPartialCompletion_eq_tsum` (§6.13) rests on a per-class kernel law that no target states (P1), and Layer 3 keeps the cycle this change removes from Layer 6, with §3.2 reading the canonical continuation that §3.4 constructs while the new routes of §2.1 and §3.8 rely on it (P2). There are four small corrections and one format note, none blocking, and one item for the human reviewers: the most-cited source, Neukirch, could not be read.

## R01 (P1) — The route of `unitaryPartialCompletion_eq_tsum` rests on a per-class kernel law that no target states

An implementer of §6.13 cannot prove `unitaryPartialCompletion_eq_tsum` from what the roadmap provides. The per-class completion is a canonical continuation, so it is `0` unless the series of a single class continues to the whole plane, and nothing in the roadmap continues a single class. The same gap then carries over to `unitaryPartialCompletion_eq_mellin` and `unitaryCompletion_eq_sum`, which §6.13 derives from it.

The route (§6.13, lines 1504–1508) says the per-class completion "continues by the per-class form of the kernel law, Neukirch VII (8.4)–(8.5), which relates the class of `𝔞` to the class of `(𝔞 𝔣₀ 𝔡)⁻¹`". The only kernel law the roadmap states, `heckeMellinTotal_inv` (§6.8, lines 1375–1386), is about the total kernel `F_D`. That kernel is the sum over the classes weighted by `χ_u(rep c)⁻¹`. Its law continues that weighted sum, not one class at a time, as soon as `h > 1` and `χ` is nontrivial (over `ℚ(√−5)`, for example). The per-class law exists in Layer 3 only for the trivial character (`mellinKernel_inv` with `mellinKernel_dualIdealLattice`). The Needs line of §6.13 (lines 1517–1520) lists nothing that supplies the law for `χ`.

The smallest change is to add to §6.8 a per-class kernel law for `heckeMellinKernel`: `f_D(χ, 𝔞, 1/u)` against the kernel of the inverse presentation over `D⁻¹`, at an integral ideal in the class of `(𝔞𝔣₀𝔡)⁻¹`, with its constant. Hecke II states the per-class functional equation as (44), p. 34. Then cite the new law in §6.13's Needs. Alternatively, continue each class series from the cards of the twists of `χ` by class-group characters and invert the finite Fourier transform, and state whatever that route needs.

## R02 (P2) — Layer 3 keeps the cycle this change removes from Layer 6

The defect is the one this change fixes in Layer 6. `completedPartialZeta` is a canonical continuation (Suggested.lean, `completedPartialZeta`), so every identity that reads it on `Re s > 1` must come after the continuation. Layer 3 states such identities before the continuation, and the plan is circular as stated. Two new routes now build on one of them: the continuation of the partial zeta functions in §2.1 (lines 441–445) and the new §3.8 (line 750) both take `completedPartialZeta_eq_tsum` as input.

§3.2 says this itself: `completedPartialZeta_eq_tsum` holds "on `Re s > 1` … the continuation existing by §3.4" (lines 548–549). Its Needs line (lines 562–564), which this change edits, does not list §3.4. Listing it would close the cycle §3.2 → §3.4 (Needs §3.3, line 640) → §3.3 (Needs §3.2, line 603) → §3.2. Five other statements sit on the same cycle, all reading the canonical function before §3.4:
- in §3.2, `completedPartialZeta_eq_tsum_fundamentalCone` and `completedDedekindZeta_eq_sum_completedPartialZeta`;
- in §3.3, `completedPartialZeta_eq_integral_unitCone` and `completedPartialZeta_eq_mellin`, which Suggested.lean states about the canonical `completedPartialZeta`;
- in §3.4, `dedekindFEPair_completed`, which reads them.

The head's own rule in §6.13 (lines 1515–1516) and in How to read the build (lines 64–65) excludes this order.

The smallest change follows Layer 6's `mellin_heckeMellinTotal`. State the unfolding and Mellin identities that §3.4 consumes on the completed series, Neukirch's product on `Re s > 1`. Then prove the forms that read `completedPartialZeta` or `completedDedekindZeta` after the continuation, in §3.4 or a later section, with their names and statements kept. ZerosOfLFunctions consumes `completedPartialZeta_eq_mellin` and `completedDedekindZeta_eq_sum_completedPartialZeta` by name.

## C01 — §6.11 reads `|W| = 1` off Neukirch's explicit constant, which `heckeMellinTotal_inv` no longer states

§6.11 (lines 1471–1476) gets `|W| = 1` from the closed form `[i^(Tr p) N((md/|md|)^p)]⁻¹ τ(χ_f)/√N(𝔣₀)`. Since this change, §6.8 asserts only that a unique `W` exists, so an implementer of §6.11 must re-prove the existence half to obtain the constant. The fix is to state the kernel law with that constant as a target of §6.8, from which the existence in `heckeMellinTotal_inv` follows, and to cite it in §6.11's Needs.

## C02 — No target says that the presentation of the inverse character at 𝔪 is again at its conductor

Three new routes use this fact:
- the uniqueness in `heckeMellinTotal_inv`, which applies `mellin_heckeMellinTotal` to `ψ` and so needs `primitiveConductor K ψ = 𝔪`;
- the `g`-side card of `ψ` in `rootNumber_eq_of_heckeMellinTotal_inv`;
- the composed kernel laws in `rootNumber_inv`.

At the pin, Tau Ceti's `HeckeCharacter.finiteConductor_inv` (`HeckeCharacter/FiniteComponent.lean`) gives the finite part. At a real place, both the parity of the archimedean restriction and that of the algebraic exponent are unchanged under inversion. One theorem in §6.5 would close this: `primitiveConductor` of the inverse presentation equals that of `χ`, with `finiteConductor_inv` in the Needs line.

## C03 — The Check on the modulus (2) in §6.8 now describes the identity of §6.13

The Check (lines 1398–1401) says that at the modulus `(2)` "the left side is `Γ_ℝ(s)(1 − 2^(−s)) ζ(s)`". That holds for `unitaryPartialCompletion_eq_mellin` (§6.13), whose left side is the completion. It does not hold beside `mellin_heckeMellinKernel`, the identity labelled (8.3) in §6.8: there the theta series over `2ℤ` reduces to `ε = 1`, the kernel equals `a₀ = 1/2`, and both sides are `0`. The fix is to say "of `unitaryPartialCompletion_eq_mellin` (§6.13)", or to move the Check there.

## C04 — The description does not mention that the functional-equation pair changed its interface

`grossencharacterFEPair` now takes the constant `W` and its law as arguments. `grossencharacterFEPair_completed` now equates the pair's `Λ` with the completed series instead of `unitaryCompletion`. ZerosOfLFunctions on main lists both `grossencharacterFEPair` and `heckeMellinTotal_inv` among the declarations it consumes. Suggested addition after "§6.9 builds the pair": "`grossencharacterFEPair` takes the constant of the kernel law and its law as arguments, and `grossencharacterFEPair_completed` now ends in the completed series of the card; §5.4 is retitled 'The analytic card of a ray-class character'."

## N01 — `unitaryPartialCompletion_eq_tsum` in Lean has no hypothesis that the presentation is at its conductor

§6.13 opens "For a presentation `χ` at its conductor" for all four bullets, but the Lean `unitaryPartialCompletion_eq_tsum` has no such hypothesis. It holds without it. Saying so in its bullet would match the README to the Lean.

## Questions for the author

- Does `mellin_heckeMellinKernel` still need `primitiveConductor K χ = 𝔪`, now that its left side is the Mellin integral rather than the completion? At the modulus `(2)` both sides vanish (C03). I did not settle the general case, where the kernel and `χ_u` both lose the ideals not prime to `𝔪`.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| `IsPrimitiveResidueCharacter` (§5.3) | `𝔪₀ = ⊤`; trivial char mod 4; `χ₄`; `ℚ(i)` mod `𝔭³` | `⊤`: vacuous (Lean example elaborated); trivial: `𝔫 = ⊤` has no `b`; `χ₄`: `b = 3`, `−1`; `𝔭³`: `b = −1`, `ρ = −1` | sound |
| `gaussSum_mul` | `(·/5)`, `y = 1/5`, `a = 2, 5`; order-3 mod 7; `𝔪₀ = ⊤`; `y = 0` | `τ(2/5) = −√5 = conj ρ(2) √5`; `a = 5`: `0 = 0`; `ω̄ τ(1/7)`; `1 = 1`; `0 = 0` | sound for every `y ∈ 𝔪₀⁻¹𝔡⁻¹` (non-unit `a`: `ay𝔪₀𝔡 ⊆ 𝔭`) |
| `norm_gaussSum` | `χ₄`, `y = 1/4`; trivial char mod 4 (control); `ℚ(i)`, `𝔭³` | `|2i| = 2 = √4`; imprimitive: `τ = i − i = 0 ≠ 2`; `√8` | sound; primitivity needed |
| `gaussSum_eq_sum`, `gaussSum_of_finitePart_eq_top` | mod 5, reps `{1,2,3,4}` vs `{6,2,3,4}`; `𝔪₀ = ⊤` | `Tr(6/5) − Tr(1/5) = 1 ∈ ℤ`; one unit, `e(Tr(y)) = 1` | sound |
| ℚ(i) Check (§5.3) | `(α) ↦ uα`, `𝔭 = (1+i)` | four units distinct mod `𝔭³`; `n = (−1, 0)`; `χ_f(i) = i⁻¹ = −i`; exponent 3 | true |
| `residueCharacter_isPrimitive` | `χ₄` at `(4)∞`; trivial at `(2)` (control) | `ρ = χ₄` primitive; at `(2)` `ρ = 1`, not primitive, `h𝔪` fails | sound; hypothesis needed |
| `mellin_heckeMellinTotal` | trivial char of `ℚ` | Mellin at `s/2` of `(θ(iu) − 1)/2` is `Γ_ℝ(s) ζ(s)`; RHS `1 · Γ_ℝ(s) ζ(s)` | sound |
| `mellin_heckeMellinKernel` | trivial, `𝔞 = (2)`, conductor one; at modulus `(2)` | both `Γ_ℝ(s)ζ(s)`; at `(2)`: kernel `= a₀ = 1/2`, both sides `0` | sound; C03 |
| `heckeMellinTotal_inv` (∃!) | trivial `ℚ`; `χ₄` | `θ(i/u) = u^(1/2) θ(iu)`, `W = 1`, `θ ≥ 1` gives uniqueness; `χ₄`: `k = 3/2`, `W = 2i/(2i) = 1` | sound; C02 for `ψ` |
| `norm_of_heckeMellinTotal_inv` | trivial; `χ₄` | `|1| = 1`; `|τ(χ₄)|/√4 = 1` | sound; C01 route |
| `rootNumber_eq_of_heckeMellinTotal_inv` | trivial `ℚ`; `χ₄` | `Λ(2) = π/6 = Λ(−1)`, ratio `1`; `Λ(χ₄,2) = 2G/π ≈ 0.583 ≠ 0`, ratio `W = 1` | sound; gamma shifts real (type `A₀`) |
| `grossencharacterFEPair(_completed)` | trivial `ℚ` | `ε = W = 1 ≠ 0`; `Λ(s/2) = Γ_ℝ(s) ζ(s)` on `Re s > 1` | sound |
| `grossencharacterData_hasDirichletAgreement` / `_hasContinuation` | trivial; `χ₄` | `coeff 1 = 1`, degree `n ≥ 1`; poles `0, 1` simple; `χ₄` entire | sound (Tau Ceti `hasDirichletAgreement_ofSeries` opened) |
| `Grossencharacter.norm_rootNumber` | `χ₄`, trivial | `1`, `1` | sound; same full name as on main |
| `completed_one_sub` (moved) | `N^m` over `ℚ` | `Λ_K(s − m)`, poles `m`, `1 + m`, hypotheses needed | sound |
| `rootNumber_inv` (moved) | `χ₄`; order 3 mod 7 | `1·1 = 1`; `W · conj W = 1` | sound; C02 |
| `unitaryPartialCompletion_eq_tsum` (moved) | trivial `ℚ` (`h = 1`); `ℚ(√−5)`, nontrivial `χ` | `h = 1`: total law suffices; `h = 2`: total law continues only the weighted class sum | R01 |
| `completedPartialZeta_eq_tsum` (§3.2) | `ℚ`, `s = 2` | RHS `Γ_ℝ(2)ζ(2) = π/6 ≠ 0`; LHS canonical, `0` without continuation | R02 |
| `completedPartialZeta_eq_partialZeta` (§3.8) | `ℚ`, trivial modulus | `Γ_ℝ(s) ζ(s)` both sides | sound; R02 input |
| §6.8 Check, modulus `(2)` | `s = 2` | per-class series `Γ_ℝ(2)(3/4)ζ(2) = π/8`; §6.8 identity `0 = 0` | C03 |
| §2.1 route (changed) | trivial modulus | `rayClassCoeff` at the class of `I⁻¹` equals the §3.2 series | sound; R02 input |

- Downstream use: `completed_one_sub` for a Grossencharacter `χ`, 7 clauses: presentation → §6.1; inverse `ψ` → `exists_inverse` §6.1; card → §6.6; continuation → §6.9 (from the §6.8 law and §6.11); `rootNumber = W` → §6.9; `|W| = 1` → §6.11 (C01); `ψ` at its conductor → no target (C02).
- Source locators checked against the text: 7 (hecke-zetafunktionen-ii (44) p. 34 line 1006, (45) p. 35 line 1029, (46) p. 35 line 1050; loeffler-stoll-lean §6 p. 54 lines 425–458; lebacque-mertens Theorem 5 line 193, Propositions 2 and 3 lines 369 and 457).
- Library declarations opened at the pins: Tau Ceti `ofSeries`, `ofSeries_rootNumber`, `hasDirichletAgreement_ofSeries` (`LFunctions/Data/Series.lean`), `HasDirichletAgreement` (`Data/Basic.lean`), `meromorphicContinuation_eqOn`, `IsUnitFundamentalDomain.inv`, `HeckeCharacter.finiteConductor_inv`, `conductorExponent_le_iff`, `pow_dvd_finiteConductor_iff`; Mathlib `toMeromorphicNFOn`, `gaussSum_mulShift_eq`, `DirichletCharacter.IsPrimitive` (ZMod only; no number-field primitive character at the pin).
- Record: no README name, item or Check of the merge base is missing at the head (names compared mechanically, removed bullets all restated); no layer id removed or retitled; `norm_rootNumber` keeps its full name.
- Cross-roadmap citations resolved: ShortGRH/ZeroFreeRegions (§§5.5, 6.13), ShortGRH/IdelicReciprocity (§6.9), ZerosOfLFunctions (consumes `heckeMellinTotal_inv` and `grossencharacterFEPair`; still satisfiable from ∃!), QuasiRiemannHypothesis §4.1 (the additive character of `gaussSum`). Nothing links the old §5.4 anchor; none of the 44 open new-roadmap heads mentions LFunctions; the eight other open pull requests that change LFunctions carry this head's README unchanged.
- Automatic checks: all passed on this head. Elaboration with `lake env lean` exited 0 with 116 `sorry` warnings and nothing else. I ran `#check @` on the 26 changed declarations in one probe file; the elaborated types match the README except for N01. The one-tactic probe (`simp`) on `Grossencharacter.norm_rootNumber` made no progress, and no new declaration is padding. The dependency check reported 51 roadmaps, 228 edges, 0 problems. The gate run by hand differs only in listing the five other folders this pull request revises, which are its own.

Overlap check: read ZerosOfLFunctions (main and the open revisions), RiemannHypothesisStatementsAndConsequences (main and its open revision), GlobalNumberFields (in Tau Ceti at the pin) and, by object, QuasiRiemannHypothesis. Shared objects: the kernel law and the functional-equation pair, owned by LFunctions §§6.8–6.9 and consumed by the other two; the Gauss sum of a primitive character of `𝓞/𝔪₀`, owned by LFunctions §5.3, where QuasiRiemannHypothesis §4.1 states only power-residue sums through Mathlib's `gaussSum`; conductors of Hecke characters, owned by GlobalNumberFields in Tau Ceti.

Source independence: changed passages only; 7 passages compared with 3 sources (hecke-zetafunktionen-ii at (44)–(46) against §§5.5, 6.8, 6.9, 6.13, 7.3; loeffler-stoll-lean §6 against §7.1; lebacque-mertens Propositions 2–3 against §8.2), none shared beyond formulas; largest share neukirch-ant, 62 of 83 source citations, text not readable (uncertified), so passages citing it were not compared; arrangement not compared (no layer added, removed or reordered).

Research link: the changed layers carry Hecke's continuation and functional equation of Grössencharakter L-functions with a root number of absolute value one (Hecke 1920, §6 (45)), the analytic input of the zero-free regions and prime-distribution theorems that ZerosOfLFunctions and ShortGRH consume; rests on the README summary and hecke-zetafunktionen-ii §§6–7.

## Not verifiable

- neukirch-ant VII (6.2)–(6.4), (7.4), (7.7), (8.3)–(8.5), cited in §§5.3, 6.7, 6.8, 6.11 and 6.13, including the claim that (6.4) is stated for every primitive character of `(𝓞/𝔪)ˣ`: uncertified (paywalled), cited by locator only.
- washington-cyclotomic (§4.2, unchanged): uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: neukirch-ant has the largest share of the source citations (62 of 83) and is recorded as uncertified, so the wording of the changed passages that cite it (§§5.3, 6.7, 6.8, 6.11, 6.13) was not compared with it.
