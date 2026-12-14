# Review of FractionalCalculusAndMittagLeffler (pull request #3470 at 6abb045)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 63 lines changed since `3127435`; the four small corrections of the previous review are all repaired, and the two changed statements (the integer-order rule without the `C^n` hypothesis, and the Laplace rule for the Riemann–Liouville derivative with its half-plane and route) were rederived and hold. There is one small correction and no format note, none blocking. For the humans, as before: none of the book sources could be read, so no wording or locator was compared with them.

## C01 — The new prose target of §3.3 calls `I^(1−α) f` itself absolutely continuous on `[0, T]`, which makes `g(0+)` zero

In the prose target for the Riemann–Liouville derivative (§3.3, lines 346–353) the hypothesis reads "with `g = I^(1−α) f` absolutely continuous on each `[0, T]`". Tau Ceti's `TauCeti.fractionalIntegral` is `0` at `x = 0` (an integral over `0..0`), so read literally this forces `g(0+) = g(0) = 0` and excludes the case the boundary term is there for: for `f(t) = t^(α−1)/Γ(α)` the function `I^(1−α) f` is `1` on `(0, ∞)` and `0` at `0`, not continuous at `0`, while the rule gives `s^α · s^(−α) − 1 = 0 = 𝓛[D^α f](s)` with `g(0+) = 1`. The same point affects the route: `TauCeti.hasLaplace_deriv_of_primitive` asks for `g(t) = g(0) + ∫₀^t g′` at every `t ≥ 0`, including `t = 0`, so it applies to the function that takes the value `g(0+)` at `0`, not to `I^(1−α) f`. The statement is true under either reading; §2.2 already has the right wording. Writing, as there, "with `I^(1−α) f` equal on `(0, ∞)` to a function `g` absolutely continuous on each `[0, T]`" and `g(0)` for `g(0+)` makes the target and its route exact (the transform does not see the value at `0`).

## Previous findings

The previous review, of `3127435`, had no finding; its four small corrections are accounted for here.

- C01 — repaired: "Layer 4 (and, through §4.3, §1.1); Tau Ceti's completely monotone functions, Bernstein functions, Bernstein–Widder theorem and residue theorem."
- C02 — repaired: "for `f` continuous on `[0, ∞)`, `riemannLiouvilleDeriv n f x = iteratedDeriv n f x` for `x > 0`; when `f` is of class `C^n` on `(0, ∞)` the right side is the genuine `f^(n)(x)`"; the Lean hypothesis `hf'` is gone.
- C03 — repaired: "Then for `Re s > max(0, σ)` the transform `𝓛f(s)` converges and `𝓛[D^α f](s) = s^α 𝓛f(s) − g(0+)`", with a route through §2.2, §1.3 and `TauCeti.hasLaplace_deriv_of_primitive`; the wording of the hypothesis on `g` is C01 above.
- C04 — repaired: the description now says "#5884 FractionalIntegralsAndAbelIntegralEquations extends Layers 1–2 to complex orders and arbitrary base points and cites §§1.1, 1.2, 2.1 and 2.2 here", and *Downstream consumers* names it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 2.1 `riemannLiouvilleDeriv_natCast` (changed: `hf'` dropped) | `n = 0`; `n = 1`, `f = |t−1|`, `x = 1`; cast `⌊(n:ℝ)⌋₊ = n`, order `(n+1) − n = 1`, `Γ(1) = 1`, `(x−t)^0 = 1` | `n = 0`: `deriv(∫₀^x f) = f(x)` both; `n = 1`: both `deriv f 1 = 0` (junk); `deriv(I¹f) = f` on `(0,∞)`, then `iteratedDeriv_succ'` | holds for continuous `f` |
| 3.3 prose target, Laplace rule for `D^α`, `0 < α < 1` (changed) | `f = t^(α−1)/Γ(α)`; `f = 1`, `α = 1/2`; `Re s ≤ σ` | `g ≡ 1`, `D^α f = 0`, `s^α s^(−α) − 1 = 0`; `g = 2√(t/π)`, `g(0+) = 0`, `𝓛[t^(−1/2)/√π] = s^(−1/2) = s^(1/2)/s`; route: `𝓛f = s^(−α)(𝓛g′ + g(0+))`, `s·s^(α−1) = s^α` for `s ≠ 0` | holds for `Re s > max(0, σ)`; C01 on the wording |
| 3.3 `hasLaplace_caputoDeriv` (shares the changed *Needs:* line; statement unchanged) | `α = 1.6`, `f = cos`, `s = 1.5 + 0.8i` | `s^1.6 · s/(s²+1) − s^0.6 = −s^(−0.4) s/(s²+1)`; needs only 1.3, 3.1 and `TauCeti.hasLaplace_deriv`, as the line now marks | holds |
| Layer 6 Dependencies (changed) | *Needs:* of 6.1, 6.2, 6.3 | cite 4.1, 4.3, 6.1 only; 4.3 needs 1.1 | agrees |

The rows for the untouched statements stand as in the previous review, of `3127435`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | FractionalIntegralsAndAbelIntegralEquations (open, a consumer) | yes, at its open head: *From FractionalCalculusAndMittagLeffler* lists §§1.1, 2.1, 2.2; its 1.1 names §§1.1–1.3 | nothing used here | a consumer, not a supplier; it does not use the dropped `C^n` hypothesis |

- Library declarations opened at the pins: `TauCeti.hasLaplace_deriv_of_primitive` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`: `f t = f 0 + ∫ u in 0..t, g u` on `Ici 0`, `HasLaplace f s z`, integrability of `e^(−st) • g`, conclusion `HasLaplace g s (s • z − f 0)`, no condition on `Re s`, as the contract says); `TauCeti.fractionalIntegral` (interval integral `0..x`, so `0` at `x = 0`); `TauCeti.HasLaplace` (over `Ioi 0`); Mathlib `iteratedDeriv_succ'` (`Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean`).
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings, the `#check` output (the two new `#check`s included) and no error; no `set_option`, no `lemma`. `#check @riemannLiouvilleDeriv_natCast` on a probe copy: binders `[NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (n) {f}`, `ContinuousOn f (Ici 0)`, `0 < x`; nothing lost, equal to the README statement.
- Padding probe on the changed theorem (`first | rfl | simp | simp [riemannLiouvilleDeriv] | infer_instance`): does not close; the goal left is `iteratedDeriv (n + 1) (fractionalIntegral 1 f) x = iteratedDeriv n f x`.
- Automatic checks, run again on this head: all pass (one note on the bare `import Mathlib`, not a remark). Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Supplier order: no roadmap is consumed; the diff adds one Tau Ceti declaration and one Mathlib declaration to the contracts, both present at the pins.
- The pull request's text: the description names `TauCeti.hasLaplace_deriv_of_primitive` among the suppliers and pull request #5884 among the related work; 29 headlines, three definitions and the four Tau Ceti imports agree with the head. Nothing to correct.
- Source locators: the diff adds none; the changed passages keep Diethelm, Definition 2.2 and Lemma 2.11, and Gorenflo–Kilbas–Mainardi–Rogosin (E.4.11), none readable (below). The sample was not re-read beyond the changed passages.

Overlap check: read FractionalIntegralsAndAbelIntegralEquations (#5884), RieszDistributionsAndFractionalIntegralsOnMatrixCones (#5620), AbelianAndTauberianTheoremsForLaplaceIntegrals (#5881), LaplaceTransformConditionalConvergenceAndAbscissae (#5744), AsymptoticExpansions, SpecialFunctionsGamma, OneParameterSemigroups as in the previous review, and #5884 again at its head; real-order base-point-`0` calculus, Caputo derivative, `E_{α,β}`: this roadmap; complex-order and arbitrary-base operators: #5884; `HasLaplace` and its derivative rules: Tau Ceti; nothing else shared.

Source independence: changed passages only; 0 passages could be compared (the changed passages cite Diethelm and Gorenflo–Kilbas–Mainardi–Rogosin, neither readable; the new route of §3.3 is derived from §§1.3, 2.2 and a Tau Ceti declaration, not from a source); largest share Diethelm, 28 of about 65 locators; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Caputo calculus and linear fractional differential equations (Diethelm, 2010); Mittag-Leffler functions and the Hille–Tamarkin resolvent (Gorenflo–Kilbas–Mainardi–Rogosin, 2014); Pollard's complete monotonicity theorem (1948); used in fractional diffusion and continuous-time random walks (Evangelista–Lenzi, 2018). Rests on the README's references and *Downstream consumers*; no source text was read.

## Not verifiable

- Diethelm (2010), Definition 2.2 and Lemma 2.11, p. 27, cited at the changed integer-order rule: paywalled, recorded as uncertified.
- Gorenflo–Kilbas–Mainardi–Rogosin (2014), (E.4.11), p. 338, cited at the changed prose target of §3.3: paywalled, uncertified; the statement was rederived instead.
- The other items of the previous review's list (Mathai–Haubold, Evangelista–Lenzi, Schilling–Song–Vondraček, Pollard, the printed NIST Handbook page, two high-cancellation numerical Checks) stand unchanged.

## Source issues

- none

## For the human reviewers

- Not tested: Diethelm has the largest share of the locators (28 of about 65) and Gorenflo–Kilbas–Mainardi–Rogosin the next (26); neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- Licence: `TauCetiRoadmap/FractionalCalculusAndMittagLeffler/README.md`, *Prior formalization*, names the author's lean-CKMA (Apache 2.0 as stated, commit f2c08ab) as the starting point of §§1.1 and 4.1; that repository was not opened to compare declarations.
- Licence: the manifest records `pollard1948` as certified from Project Euclid, but the cached text is a refusal page of the host, so no text of Pollard's note is held.
- Scope: the README reports two misprints in Gorenflo–Kilbas–Mainardi–Rogosin ((4.4.1)–(4.4.3) and the conditions of (4.10.1)); nobody on the project has read the book to confirm them before they are published as corrections.
