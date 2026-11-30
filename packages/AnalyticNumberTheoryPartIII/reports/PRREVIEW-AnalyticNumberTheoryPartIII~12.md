# Review of AnalyticNumberTheoryPartIII (pull request #3306 at 798b9e3)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 85 changed lines since `699d335`. I checked the two new Dini-point targets of 7.3 in the README and in `Suggested.lean`, their route, the three new Checks, the two new Tau Ceti supplier entries and the reference, as well as the description and the other open pull request that changes this roadmap. Both statements and all three Checks are correct (the computed instances are in the table below). The one finding (P2) is that the route of both targets rests on two Tau Ceti declarations that the pinned Tau Ceti does not have. There is one small correction (to the description) and one format note, and neither blocks. One licence question about the new source is left for the human reviewers.

## R01 (P2) — The route of both Dini-point targets rests on two Tau Ceti declarations that the pinned Tau Ceti does not have

At the pin, nothing supplies the analytic core of the two new targets, Dini's test for the Fourier integral. It is not a target of this roadmap, no roadmap section states it, and the declaration the route applies does not exist. An implementer who works against the pin is sent to files that are not there. The route of 7.3 (lines 245–252), its *Needs* line (lines 304–305) and the two new entries under From Tau Ceti (lines 1566–1573) cite two declarations:

- `MeasureTheory.Integrable.tendsto_intervalIntegral_fourierInv_fourier`, in `TauCeti/Analysis/Fourier/Inversion.lean`;
- `TauCeti.intervalIntegral_cpow_smul_mellin_eq`, in `TauCeti/Analysis/MellinTransform/TruncatedInversion.lean`.

The Tau Ceti that this repository pins (`2fd255d`) has no `Inversion.lean` under `TauCeti/Analysis/Fourier/` and no directory `TauCeti/Analysis/MellinTransform/`, and neither name occurs anywhere in it. I opened both files on Tau Ceti's main branch. Their statements are the ones the contracts give: the first takes an integrable `f`, `R ≠ 0` and an interval-integrable quotient `u⁻¹ • (f(x − u) − f(x))` on `[−R, R]`; the second holds for every `f`, `σ`, `T` and `x > 0`. So the contracts are right about the library, but not about the pin they are read against.

Either of two changes would be enough:

1. Land this after the repository's Tau Ceti pin moves past the commit that adds the two files. The text is then correct as written, and nothing in the folder changes.
2. To avoid waiting on the pin, state Dini's test for the Fourier integral as a sentence of 7.3: for integrable `h : ℝ → E`, `E` a complex Banach space, with `v ↦ (h(u₀ − v) − h(u₀))/v` integrable on `[−δ, δ]`, `∫_{−T}^{T} 𝐞(tu₀) 𝓕h(t) dt → h(u₀)`.
   - The route would then cite that sentence, and for the Mellin form Mathlib's `mellin_eq_fourier`.
   - The two Tau Ceti names would move to an `*In Tau Ceti:*` line once the pin carries them.

## C01 — The description says this pull request gives the Fourier Dini theorem a roadmap target, but the head states no Fourier form

The description reads: "The Fourier Dini theorem currently has no roadmap target, and this gives it one." At this head the Fourier form is cited from Tau Ceti in the route, the *Needs* line and the supplier contracts. No sentence of 7.3 states it as a target.

Correct wording would be: "The Fourier Dini theorem has no roadmap target; 7.3 consumes it from Tau Ceti." If R01 is repaired by stating the Fourier form in 7.3, the original sentence becomes true as it stands.

In the same description, "as in §7.3's Conventions" means the two-sided Laplace transform of the README's Conventions section, not anything in 7.3.

## N01 — Layer 7's Dependencies paragraph omits the inputs that 7.3 now uses

The paragraph (lines 367–370) lists the layer's Tau Ceti inputs: one-dimensional bounded variation, the Dirichlet integral and the truncated Perron kernel. It does not list the Dini Fourier inversion or the truncated Mellin identity. One clause would add them, or would add the 7.3 statement of Dini's test if R01 is repaired that way.

## Questions for the author

- The References entry (line 1707) makes two claims about the fork's `laplaceIntegralCpowTrunc_tendsto_of_integrable_local_quotient`: that it imposes Dini's condition on `h`, and that it works in the variable `x = e^{u₀}`. I could not open the file through the sources service, which has no licence class for that host. So I have not checked either claim, or that its truncation has the normalisation `(2π)⁻¹ ∫_{−T}^{T}` used in 7.3. Is that the theorem's hypothesis and normalisation?

## Previous findings

- The previous review of this folder was of another pull request (#3027, at `7633b39`). It raised no finding.
- Its one format note (Robinson's page in 8.2a) concerns a section that only #3027 adds. This head, branched from `main`, has no 8.2a, so nothing carries over.

## Verified sound

| Statement | Instances tried | Values computed (left vs right) | Result | Change |
|---|---|---|---|---|
| 7.3 Laplace form at a Dini point (`tendsto_truncated_laplaceInv_of_dini`) | `g = e^{−u²}`, `c = 0`, `u₀ = 0`, `T = 10`; `g = 1_[0,∞)`, `c = 2`, `u₀ = 1` | `erf 5 = 0.9999999999985` vs `g(0) = 1`; `T = 50`: `0.9544`, `T = 200`: `0.9942` vs `g(1) = 1` | holds | none |
| Route: truncated Laplace integral = `e^{cu₀}` × truncated Fourier integral at `T/2π` | `G(c+iy) = 𝓕h(y/2π)`, substitute `y = 2πξ` | `(2π)⁻¹dy = dξ`, limits `±T/2π`, factor `e^{cu₀}e^{iyu₀} = e^{cu₀}𝐞(ξu₀)`; limit `e^{cu₀}h(u₀) = g(u₀)` | holds | none |
| Route: Dini quotients of `h` and `g` differ by a bounded term | `g(u₀)e^{−cu₀}(e^{cv} − 1)/v` at `c = 2` | `1.264, 1.980, 2.020, 3.437` at `v = −0.5, −0.01, 0.01, 0.5` | bounded | none |
| 7.3 Mellin form at a Dini point (`tendsto_truncated_mellinInv_of_dini`) | `f = 1_(0,1]`, `σ = 1`, `x₀ = 1/2` and `2`; `x₀ ≤ 0` | `x₀ = 1/2`: `1.0183` (T=50), `0.9958` (T=200) vs `1`; `x₀ = 2`: `−0.0046`, `0.0011` vs `0`; `x₀ ≤ 0` excluded by `0 < δ < x₀` | holds | none |
| Route: Mellin to Laplace transfer | `t = x₀e^v`; factor `|e^v − 1|/(|v|e^v)`; `∫|h| du = ∫ t^{σ−1}|f(t)| dt` | factor `1.166, 1.052, 0.952, 0.864` at `v = −0.3, −0.1, 0.1, 0.3`; `MellinConvergent f σ` ⇔ `h` integrable | holds | none |
| Check: Dini fails at the jump of `1_(0,1]` | `x₀ = 1`, `t ∈ (1, 1+δ)` | quotient `1/(t − 1)`, `∫ = ∞`; Perron limit `1/2` ≠ `f(1) = 1` | true | none |
| Check: Dini without local bounded variation | `(t−1) sin(1/(t−1))` at `1` | quotient `|sin| ≤ 1`; variation ≥ `Σ_{k≤K} 2/((k+½)π)`: `1.50, 2.91, 4.38, 5.84` at `K = 10…10⁴` | true | none |
| Check: local bounded variation without Dini | `1/log(1/|t−1|)` at `1` | `f(1.001, 1.01, 1.1, 1.5) = 0.145, 0.217, 0.434, 1.443`; `∫_ε^{1/2} = loglog(1/ε) − loglog 2 = 2.30, 3.50, 5.81` at `ε = 10⁻³, 10⁻¹⁰, 10⁻¹⁰⁰` | true | none |
| Dini and bounded-variation forms agree where both apply | `g` locally BV and Dini at `u₀` | a jump `ε` gives a quotient `≥ ε/|v|`, not integrable; so `g(u₀±) = g(u₀)` and both limits are `g(u₀)` | consistent | none |
| From Tau Ceti: the two new entries | the pin `2fd255d`, and Tau Ceti main | pin: neither file nor name; main: Dini lemma (complete `E`, `R ≠ 0`, quotient on `[−R, R]`) and the truncation identity (`x > 0`, all `f, σ, T`), as stated | absent at the pin | R01 |
| Description: "this gives it one" | the head's 7.3, *Needs*, supplier contracts | Fourier form only cited from Tau Ceti; no target states it | contradicted | C01 |

- **The change and the seeded sample.** The change touches 7.3 (one paragraph, three Checks, the *Needs* line), the Layer 7 bullet of Owned here, the From Tau Ceti list, the References and the module docstring. None of the 15 seeded targets (7.4 to 13.2) falls in a changed or affected passage. 7.4 cites only the bounded-variation argument of 7.3, which is unchanged.
- **Library declarations opened at the pins.** Mathlib: `mellin_eq_fourier` (`Mathlib/Analysis/MellinInversion.lean` line 49), `mellinInv_mellin_eq` (line 92; needs `VerticalIntegrable` and `ContinuousAt`, so it is not a match), `MellinConvergent` (`Mathlib/Analysis/MellinTransform.lean` line 45) and `mellin` (line 91). In the pinned Tau Ceti, the `TauCeti/Analysis/Fourier/` listing has no `Inversion.lean` and there is no `MellinTransform/` directory. On Tau Ceti main, I opened the two files.
- **Ownership.** I searched every roadmap on main and at the open heads for Dini's condition. SpecialFunctionsGamma §4.6 has the periodic local test and RealFunctionsDerivativesAndVariation has Dini derivatives; neither is the same object. No roadmap owns Dini's test for Fourier integrals.
- **The other open pull request changing this roadmap (#3027).** A three-way merge of its README and `Suggested.lean` against this head gives 0 conflicts. The conflicts the overlap listing reports lie in two folders this pull request does not touch. No id this README cites is dropped, and this pull request drops no id.
- **Automatic checks.** All passed. Dependency check: `depcheck: 45 roadmaps, 392 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration of `Suggested.lean`.** 29 "declaration uses `sorry`" warnings and nothing else; no `set_option` and no `lemma`.
- **Signatures and padding.** The elaborated types of the two new theorems carry exactly the README's hypotheses, with no section binders involved. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `tendsto_const_nhds`) leaves both goals open, so neither is padding.
- **Files outside the folder.** None.

Overlap check: I read ZerosOfLFunctions, ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartI on main, and RiemannHypothesisStatementsAndConsequences and RieszSumsOverPrimesAndExceptionalZeros at their open head. None of them shares an object with the change:

- ZerosOfLFunctions uses Mathlib's `mellinInv_mellin_eq`.
- ArithmeticDirichletSeriesPartII owns the one-sided Laplace transform, not the two-sided one of 7.3.
- AnalyticNumberTheoryPartI uses the Dirichlet–Jordan form, which is 7.3's bounded-variation form on main.
- The two open roadmaps mention neither Mellin inversion nor Dini's condition.

Source independence: changed passages only. I compared 7 passages with 2 texts:

- The passages: the Dini paragraph of 7.3, its three Checks, the two supplier entries and the two docstrings.
- The texts: the two Tau Ceti files on Tau Ceti main.
- Overlap found: one clause of about a dozen words ("neither continuity … nor integrability of the transform … is assumed") follows the docstring of Tau Ceti's Dini lemma. That is the project's own library, and the clause is a hypothesis list that can be written in few ways, so I did not raise it.
- `pntplus-laplaceinversion` was not compared, because it could not be read.
- Largest share of the README's source citations: `kontorovichtao-pntplus`, 28 of 74 in the body.
- No layer was added, removed or reordered, so the contents were not compared.

Research link: 7.3's inversion forms carry out the Perron step of the contour route from a zero-free region to a prime number theorem with error term, Ingham's theorem as refined by Pintz (Platt–Trudgian 2020, §1). The other headlines are Erdős problem 392 (Alexeev et al. 2025) and Helfgott–Platt's (2013) Goldbach ranges. This rests on the README's statement of purpose and its references.

## Not verifiable

- `pntplus-laplaceinversion` (a file of `github.com/TauCetiProject/PrimeNumberTheoremAnd` at `88fda43`): the sources service found the host in no licence class, and the repository is not the author's own page. I did not read it, so its theorem's hypothesis and normalisation are unchecked (see the question above).
- The seeded sample: all 15 targets lie in text the change neither alters nor affects, and that text was accepted when it merged, so I did not re-read it this round.

## Source issues

- none

## For the human reviewers

- **Licence.** `pntplus-laplaceinversion` (7.3 line 237; References line 1707) is a file in the Tau Ceti fork of the PrimeNumberTheoremAnd repository, at `88fda43`, stated Apache-2.0. It is not its author's own page, and the sources service has no licence class for its host, so it was not read.
