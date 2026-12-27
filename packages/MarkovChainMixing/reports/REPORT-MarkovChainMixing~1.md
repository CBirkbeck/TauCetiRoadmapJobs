Triage (claude) of REPORT-MarkovChainMixing~1 at a1887f0
Verdict: confirmed

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/MarkovChainMixing/README.md` the two-state chain is
introduced once, in the Checks of the layer-1 section on the distance to stationarity (README line
122): `κ(a, b) = p`, `κ(b, a) = q`, `p + q > 0`, with `π = (q, p)/(p + q)`. No later section
narrows this. Section 2.4 defines `spectralGap κ π` as the infimum of
`dirichletForm κ π f / Var_π f` over the `f` with `Var_π f ≠ 0`, and says that it is `0` when `π`
is a point mass. Its first Check (README line 305) then reads "The two-state chain: `γ = p + q`",
with no further hypothesis, so it asserts `γ = p + q` for every `p, q ∈ [0, 1]` with `p + q > 0`.
The roadmap does mean to include absorbing two-state chains: a later Check (README line 532) uses
"the point mass at an absorbing state `a` of a two-state chain".

Checked by hand.

- For any `f`, with `Δ = f a − f b`:
  `dirichletForm κ π f = ½ Δ² (π(a) p + π(b) q) = Δ² · pq/(p + q)` and
  `Var_π f = π(a) π(b) Δ² = Δ² · pq/(p + q)²`.
- If `p ≠ 0` and `q ≠ 0`, the variance is nonzero exactly when `Δ ≠ 0`, and every such quotient
  equals `p + q`; so `γ = p + q`.
- If exactly one of `p`, `q` is `0` (allowed by `p + q > 0`), then `pq = 0`, `π` is the point mass
  at the absorbing state, `Var_π f = 0` for every `f`, the infimum is over the empty set, and
  `γ = 0` by the convention of 2.4 itself (and by the pinned definition, below). But `p + q > 0`.
  Example: `p = 0`, `q = 1` gives `γ = 0 ≠ 1`.

So the Check is false for the chains with exactly one of `p`, `q` zero, and true otherwise. The
defect is a missing hypothesis, as reported.

Checked in the pinned Tau Ceti. `TauCeti/Probability/MarkovChain/DirichletForm.lean` line 311–312:
`Kernel.spectralGap κ π` is `sInf` of the image of `{f | Var[f; π] ≠ 0}` under the quotient, a real
`sInf`, hence `0` on the empty set. This agrees with the roadmap's convention.
`TauCeti/Probability/MarkovChain/Examples/TwoState.lean` line 71: `twoStateChain a b` takes
`a b : unitInterval` with no positivity hypothesis, so the absorbing chains are instances.

Read as data, newer than the pin (Tau Ceti commit `6c8adc3`, the merge of the pull request the
report names). `TauCeti/Probability/MarkovChain/Examples/TwoState/SpectralGap.lean` line 111:
`twoStateChain_spectralGap (ha : a ≠ 0) (hb : b ≠ 0) :
(twoStateChain a b).spectralGap (twoStateEquilibrium a b) = a + b`; and
`TauCeti/Examples/Probability/MarkovChain/TwoState.lean` line 183: an `example` stating
`(twoStateChain 0 1).spectralGap (twoStateEquilibrium 0 1) = 0`. Both statements agree with the
hand computation above; I did not elaborate them, and the verdict rests on the computation, not on
them.

Neighbouring two-state Checks, looked at for the same defect and found unaffected:

- 2.2, "`γ⋆ = 1 − |1 − p − q|`": the eigenvalues are `1` and `1 − p − q`, and `p + q > 0` makes the
  second differ from `1`; correct on the whole stated range, absorbing chains included.
- layer 1, `d(t) = max(p, q)/(p + q) · |1 − p − q|^t` and `d̄(t) = |1 − p − q|^t`: correct for
  `p = 0` too (`d(t) = (1 − q)^t`).
- 2.1 uses `√(p/q)` and `√(q/p)` and is in a section whose standing hypothesis is irreducibility;
  3.1 and the remaining ones fix `p = 3/10`, `q = 1/10`.

Nothing in the report or the linked files asks for an action outside this triage.

## Correction

One item changes: the first Check of section 2.4 (layer 2, "The Dirichlet form and the spectral
gap") of `TauCetiRoadmap/MarkovChainMixing/README.md`. Its first sentence should say:

- The two-state chain with `p ≠ 0` and `q ≠ 0`: `γ = p + q` (for every `f`,
  `dirichletForm κ π f = pq/(p + q) · (f a − f b)²` and `Var_π f = pq/(p + q)² · (f a − f b)²`).
  If exactly one of `p`, `q` is `0`, then `π` is the point mass at the absorbing state and `γ` is
  the junk value `0`, not `p + q`; for instance `p = 0`, `q = 1`.

The rest of that Check (the lazy walk on the cycle and on the hypercube) is unchanged. The
introduction of the two-state chain in layer 1 keeps `p + q > 0`: the formulas there and in 2.2
hold on that range, so the hypothesis belongs to this Check only. `Suggested.lean` states nothing
about the two-state chain and needs no change.
