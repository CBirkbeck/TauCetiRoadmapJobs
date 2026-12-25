Triage (claude) of REPORT-MultiArmedBandits~1 at c240c0d
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is the fifth Check of 1.1 in
`TauCetiRoadmap/MultiArmedBandits/README.md` (Layer 1, "Policies and the law of the interaction").
`README.md` is unchanged between the reporter's `e8475b514186` and `c240c0d` (only `PROGRESS.md` and
`STATUS.md` differ), so the text read is the text on main. The Check reads: two arms,
`first = dirac 0`; two policies whose kernels `next 0` differ only at histories with `A_0 = 1` have
the same law; and if they differ at a history with `A_0 = 0` and reward `x`, with `ρ 0 0` giving
`x` positive mass, the laws of `A_1` differ. A policy (1.1 and `Policy` in
`TauCetiRoadmap/MultiArmedBandits/Suggested.lean`) is `first` together with a kernel `next n` for
every `n`. The Check constrains `first` (the setup `first = dirac 0`, which I read as applying to
both policies) and `next 0`; it says nothing about `next (n + 1)`.

**First sentence (the anchor): a hypothesis is missing.** Checked by hand. Two arms with the
discrete σ-algebra, any environment `ρ`. Let `π` and `π'` both have `first = dirac 0` and the same
`next 0`, let every `next (n + 1)` of `π` be the constant `dirac 0` and every `next (n + 1)` of
`π'` the constant `dirac 1`. Their kernels `next 0` differ nowhere, so in particular only at
histories with `A_0 = 1`; yet `A_2` has law `dirac 0` under `envLaw ρ π` and `dirac 1` under
`envLaw ρ π'`. So the sentence is false as written. Its justification ("those histories are null")
only handles the hypothesis at `n = 0` of the congruence item of 1.1; the pinned
`TauCeti.Bandit` theorem `envLaw_congr` (`TauCeti/Probability/Bandit/Policy.lean`), which I read,
requires `π.first = π'.first` and almost-everywhere agreement of `next n` for every `n`. With the
later kernels equal, the sentence is true: `A_0` has law `dirac 0`, so the histories through round
`0` with `A_0 ≠ 0` are null, and `envLaw_congr` applies. Of the two hypotheses the reporter adds,
"same first law" is already given by the Check's setup; "same later kernels" is the missing one.
The intended meaning (policies that differ only in `next 0`, only there) is clear, and the later
Check of 3.1 that uses this ("the later kernels of the previous Check") is stated correctly and
needs no change.

**Second sentence (same Check, also in the reporter's account): false as written.** Checked by
hand. Let `ρ 0 0 = (dirac x + dirac y)/2` with `x ≠ y`, both policies with `first = dirac 0`;
`π.next 0` is `dirac 0` at the history `(0, x)`, `dirac 1` at `(0, y)`; `π'.next 0` is `dirac 1` at
`(0, x)`, `dirac 0` at `(0, y)` (and both, say, `dirac 0` elsewhere; these are measurable in the
history). They differ at `(0, x)`, and `ρ 0 0 {x} = 1/2 > 0`, but under both laws `A_1` has law
`(dirac 0 + dirac 1)/2`. With the extra hypothesis that the kernels agree at `(0, y)` for
`ρ 0 0`-almost every `y ≠ x`, the claim holds: by the first item of 1.1 the law of `A_1` is
`∫ π.next 0 (0, y) ∂(ρ 0 0)(y)`, the two integrals agree off `{x}`, so equality of the laws would
force `ρ 0 0 {x} · π.next 0 (0, x) s = ρ 0 0 {x} · π'.next 0 (0, x) s` for every measurable `s`,
hence equal kernels at `(0, x)`.

**From the reporter.** Both counterexamples are the reporter's; I reworked each. The declarations
`TauCeti.Examples.BanditPlaysIn.envLaw_eq_of_first_eq_dirac` and `envLaw_map_arm_one_ne` are newer
than the pin; I read their statements in the diff of TauCeti pull request 68806
(`TauCeti/Examples/Probability/Bandit/PlaysIn.lean`). They state exactly the corrected forms above
(for a general arm `a₀` with `{a₀}` measurable): the first assumes `π.first = π'.first`,
`π.first = dirac a₀`, agreement of `next 0` at every history with first arm `a₀`, and
`π.next (n + 1) = π'.next (n + 1)` for all `n`; the second assumes in addition to the roadmap's
hypotheses that `next 0` agrees at `(a₀, y)` for `ρ 0 a₀`-almost every `y ≠ x`.

## Correction

One item changes: the fifth Check of 1.1 (Layer 1) in
`TauCetiRoadmap/MultiArmedBandits/README.md`. No definition, no proved item of 1.1 and nothing in
`TauCetiRoadmap/MultiArmedBandits/Suggested.lean` changes. The Check should say:

- Two arms, both policies with `first = dirac 0` and with the same kernels `next (n + 1)` for
  every `n`: if their kernels `next 0` differ only at histories with `A_0 = 1`, the two policies
  have the same law, since those histories are null and the congruence item applies. If instead
  their kernels `next 0` differ at the history with `A_0 = 0` and reward `x`, agree at the history
  with `A_0 = 0` and reward `y` for `ρ 0 0`-almost every `y ≠ x`, and `ρ 0 0` gives `x` positive
  mass, the laws of `A_1` differ. Without the agreement at the other rewards this fails: with
  `ρ 0 0` giving `x` and `y` mass `1/2` each and the two policies playing `0`, `1` and `1`, `0`
  after the rewards `x`, `y`, `A_1` is uniform under both.
