Triage (claude) of REPORT-MultiArmedBandits~2 at c240c0d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the second sentence of the fifth Check of Layer 1,
section 1.1 of `TauCetiRoadmap/MultiArmedBandits/README.md` (lines 133–135 at `c240c0d`; the file is
unchanged in this passage since `e8475b514186`). The Check reads: two arms, `first = dirac 0`; two
policies whose kernels `next 0` differ only at histories with `A_0 = 1` have the same law; "If they
differ at a history with `A_0 = 0` and reward `x`, and `ρ 0 0` gives `x` positive mass, the laws of
`A_1` differ." The first sentence restricts where the kernels differ ("only at"); the anchor does
not. As written its hypothesis is: `π.next 0` and `π'.next 0` take different values at the history
`(0, x)`, and `ρ 0 0 {x} > 0`. Nothing is said about the other histories `(0, y)`. The roadmap has
no `Suggested.lean` pin of this Check; it is prose only.

**Checked by hand.** With `first = dirac 0`, the first item of 1.1 (the integral identity at
`n = 0`, with `(A_0, X_0)` of law `dirac 0 ⊗ₘ ρ 0`) gives, for a measurable set `s` of arms,

`P(A_1 ∈ s) = ∫ π.next 0 (0, y) s ∂(ρ 0 0)(y)`.

- Counterexample to the anchor as written. Take `x ≠ y` and `ρ 0 0 = (dirac x + dirac y)/2`. Let
  `π.next 0` be `dirac 0` at `(0, x)` and `dirac 1` at `(0, y)`, and `π'.next 0` be `dirac 1` at
  `(0, x)` and `dirac 0` at `(0, y)` (any measurable choice elsewhere, e.g. these values on
  `{reward = x}` and its complement). The kernels differ at `(0, x)` and `ρ 0 0 {x} = 1/2 > 0`, so
  the anchor's hypotheses hold. But under both policies
  `P(A_1 = 0) = 1/2 · 1 + 1/2 · 0 = 1/2 = 1/2 · 0 + 1/2 · 1`, so `A_1` has law
  `(dirac 0 + dirac 1)/2` under both. The laws of `A_1` do not differ.
- The statement with the extra hypothesis is true. If also `π.next 0 (0, y) = π'.next 0 (0, y)` for
  `ρ 0 0`-almost every `y ≠ x`, then for every measurable `s`
  `P_π(A_1 ∈ s) − P_π'(A_1 ∈ s) = ρ 0 0 {x} · (π.next 0 (0, x) s − π'.next 0 (0, x) s)`,
  the integrals over the complement of `{x}` being equal. The two measures at `(0, x)` differ on
  some measurable `s` and `ρ 0 0 {x} > 0`, so the difference is nonzero for that `s`.

So the anchor is true under the reading "differ at that history and nowhere else (up to a
`ρ 0 0`-null set of rewards)", which the parallel with "differ only at" in the preceding sentence
suggests was intended, and false under the reading its words give. That is right in substance but
imprecise: a missing hypothesis.

**From the reporter (read as data).** `TauCeti.Examples.BanditPlaysIn.envLaw_map_arm_one_ne` is not
in the pinned Tau Ceti; I read it in `TauCeti/Examples/Probability/Bandit/PlaysIn.lean` at the
merge commit `d8786084cc5c` of TauCeti pull request 68806. Its statement has hypotheses
`π.first = π'.first`, `π.first = Measure.dirac a₀`,
`π.next 0 (historyZero a₀ x) ≠ π'.next 0 (historyZero a₀ x)`,
`∀ᵐ y ∂ρ 0 a₀, y ≠ x → π.next 0 (historyZero a₀ y) = π'.next 0 (historyZero a₀ y)` and
`ρ 0 a₀ {x} ≠ 0`, and concludes that the laws of `ω ↦ (ω 1).1` under `envLaw ρ π` and `envLaw ρ π'`
differ. This is the statement proved by hand above (for a general arm `a₀` in place of `0`), and
the almost-everywhere agreement hypothesis is exactly the one the anchor lacks. The reporter's
counterexample is the one verified above. The verdict rests on the hand computation, not on the
declaration's name.

The reporter's account also criticises the first sentence of the same Check ("have the same law"
needs equal first laws and equal later kernels `next (n + 1)`). That sentence is not this job's
anchor; it is noted in the Correction only because the two sentences share their hypotheses and
are best restated together. I checked the reporter's example for it: with equal `first` and equal
`next 0`, kernels `next 1` constant equal to `dirac 0` and to `dirac 1` give `A_2 = 0` and
`A_2 = 1` almost surely, so the laws differ; the sentence needs "and agree in every other respect".

## Correction

Layer 1, section 1.1, **Checks**, fifth item of `TauCetiRoadmap/MultiArmedBandits/README.md` (the
item beginning "Two arms, `first = dirac 0`"). No other layer, `Suggested.lean` or supplier
contract is affected; the item stays, restated.

The second sentence should say: if the two kernels `next 0` differ at the history with `A_0 = 0`
and reward `x`, agree at the history with `A_0 = 0` and reward `y` for `ρ 0 0`-almost every
`y ≠ x`, and `ρ 0 0` gives `x` positive mass, then the laws of `A_1` differ; the difference of the
two laws on a set `s` of arms is `ρ 0 0 {x}` times the difference of the two kernels' values on `s`
at that history. It may add that the agreement hypothesis cannot be dropped: with `ρ 0 0` giving
`x` and `y` mass `1/2` each, kernels `dirac 0`, `dirac 1` at the rewards `x`, `y` for one policy and
`dirac 1`, `dirac 0` for the other give `A_1` the law `(dirac 0 + dirac 1)/2` under both.

For consistency the first sentence of the same item should state that the two policies have the
same `first = dirac 0`, the same kernels `next (n + 1)` for every `n`, and kernels `next 0` that
differ only at histories with `A_0 = 1`; then they have the same law by `envLaw_congr`, those
histories being null.
