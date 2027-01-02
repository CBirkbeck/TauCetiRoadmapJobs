# Review of ChordalSLEInteriorPoint (pull request #10935 at cca067b)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since `diffusion` now fixes its filtration as the driver history stopped at the inverse clock, and the repair introduces no new problem. Two format notes remain from the previous review (TeX in the README, the import of another roadmap's module); neither blocks. The comparison with Bonanno's Lean file is still left for a human to verify.

## N01 — The README still writes its mathematics in TeX.

The new passages of §1.2 and §2.1 add more of it (`$\mathcal F$`, `$\tau_s$`, `$\mathcal G_s=\mathcal F_{\tau_s}$`). Unicode or code spans say the same, as for the passage integral of the summary, lines 14–17.

## N02 — The Lean header still imports another roadmap's module.

`Suggested.lean`, line 5, imports the chordal roadmap's `Suggested` module; the header is meant to hold Mathlib and Tau Ceti modules only. The definitions it shares (`Driver`, `life`, `domain`, `g`, `sle`, `brownianFiltration`, `IsTip`) can be specialised locally over `TauCeti.Analysis.ODE.Maximal` and `TauCeti.Probability.BrownianMotion.WienerMeasure`, keeping the attribution to the chordal roadmap.

## Previous findings

- R01 — repaired: `diffusion` now states `G s = (hτ s).measurableSpace` for stopping times `τ s` of the right-continuous augmented driver filtration, monotone in `s` and almost surely equal to `physicalTime` for all `s` at once; §§1.2 and 2.1 say the same.
- C01 — repaired: the docstring of `position` reads "§2.1. Signed coordinate in the height clock."
- N01 — not repaired: the README uses TeX throughout (N01 above).
- N02 — not repaired: `public import TauCetiRoadmap.ChordalSchrammLoewnerEvolution.Suggested` stays in the header (N02 above).

## Verified sound

| Statement | Instances tried | Computed from definitions | Claimed or required | Result | Change |
|---|---|---|---|---|---|
| 2.1 `diffusion`, time zero | level s=0, event {W₁=0} | `physicalTime W z 0`=0, so τ₀=0 a.s. and G₀=F₀, which holds every Borel null set | previous counterexample needs G₀=σ(W₀) | excluded | — |
| 2.1 `diffusion`, G determined | two families τ, τ′ equal a.s. | A∩{τ≤t} and A∩{τ′≤t} differ inside the Borel null set {τ≠τ′}∈F₀ | one stopped σ-algebra | agree | — |
| 2.1 `diffusion`, sign and start | κ=6, x=y=1, W₀=0 | V₀=arsinh 1, noise +√6·B with β=−∫\|Z\|⁻¹dB, drift (4−3)tanh V | Lean: arsinh(x/y)+√κ·B+(4−κ/2)∫tanh | agree | — |
| 1.2 τ construction | zero driver, z=2i; a path off the full event | t(s)=1−e^(−4s)<1, increasing; off the event τ_s=0 for all s | finite, nondecreasing on every path | agree | — |
| 1.2 τ stopping time | level s, time t | {τ_s≤t}=N∪(E∩({t<T, s(t)≥s}∪{T≤t})), N null Borel, {T≤t}={z∉D_t} | each piece in F_t | agree | — |
| 2.1 ratio from S (2), then arsinh | κ=6, X=Y=1 | ratio drift 4·1/2=2, noise −√6; dv drift √2−3/(2√2)=1/(2√2), noise −√3 | (4−κ/2)tanh(v)\|Z\|⁻²=1/(2√2), −√κ/\|Z\|=−√3 | agree | — |
| 2.1 `position` adapted to G | value on N | Borel function of W restricted to a null Borel set: every preimage is null Borel, in F₀⊆G_s | literal adaptation | agree | — |

The rows for the untouched statements stand as in the previous review, of `58eefd6`.

- One source locator checked against the text: S equation (2), p. 4 (S line 143): the ratio has noise −dW/y and drift 4w/(x²+y²), as §2.1 uses it. The fetched arXiv text is v2, the version the README names.
- Library declarations opened at the pins: `MeasureTheory.Filtration.ambientNullAugmentation` (`TauCeti/Probability/Process/Filtration/AmbientNullAugmentation.lean`), `MeasureTheory.IsStoppingTime.measurableSpace` (`Mathlib/Probability/Process/Stopping.lean`), `MeasureTheory.Filtration.rightCont` (`Mathlib/Probability/Process/Filtration.lean`); `brownianFiltration` and `sle` in the chordal roadmap's `Suggested.lean`.
- 14 supplier citations of the two changed sections resolved on main (table below). No other source key dangles: the README cites only S and RS after the removal of L.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; no `variable`, `include` or `set_option`. The targeted build, the dependency check, the section check and the supplier-gap check did not fail at this head; the three automatic form checks that did (TeX delimiters, TeX commands, the roadmap import) are N01 and N02.
- No file changed outside the folder. `metadata.toml` has `core = true` (probability).
- The pull request's title and description agree with this head: 20 admitted targets, two suppliers on the base branch, a new roadmap.
- Filed text: none found.

```text
depcheck: 158 roadmaps, 1111 edges, 0 problem(s)
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ChordalSchrammLoewnerEvolution §1.1 | yes | yes | lifetime, survival and collision |
| 1.2 | ChordalSchrammLoewnerEvolution §2.2 | yes | yes | driver law and Brownian filtration |
| 1.2 | StochasticCalculus §0.2 | yes | yes | measurable versions |
| 1.2 | StochasticCalculus §0.3 | yes | yes | ambient null sets at time zero, then the right-continuous hull |
| 1.2 | StochasticCalculus §0.4 | yes | yes | stopping times |
| 1.2 | StochasticCalculus §1.3 | yes | yes | filtered Brownian laws |
| 1.2 | StochasticCalculus §§2.2–2.4 | yes | yes | Doob theory, sampling, local martingales |
| 1.2 | StochasticCalculus §§3.3–3.4 | yes | yes | integral process and localization |
| 1.2 | StochasticCalculus §5.1 | yes | yes | Itô formula |
| 1.2 | StochasticCalculus §7.1 | yes | yes | strict inverse, stopping-filtration construction |
| 2.1 | StochasticCalculus §§1.3, 2.2–2.4, 3.3–3.4 | yes | yes | as for 1.2 |
| 2.1 | StochasticCalculus §4.1 | yes | yes | continuous brackets |
| 2.1 | StochasticCalculus §§5.1, 5.5 | yes | yes | Itô; Lévy characterization with future independence |
| 2.1 | StochasticCalculus §7.1 | yes | yes | stopped filtration at the inverse clock |

Overlap check: read GaussianFreeFieldSLE4Coupling, ChordalConformalRestriction, ChordalSchrammLoewnerEvolution; nothing shared beyond what the previous review records (the flow, driver, law and tip are owned by ChordalSchrammLoewnerEvolution; StochasticCalculus owns the general time change; the marked height clock and the interior phases belong here). The change adds no object.

Source independence: changed passages only: 3 passages (the stopping-time paragraph of §1.2, the opening of §2.1, the note on S in the References) compared with 1 source (S p. 4), none shared; largest share S; no layer added, removed or reordered, so the arrangement was not compared again. Bonanno's file could not be read.

Research link: Schramm (2001), S pp. 3–6, applies the κ=6 passage probability to critical triangular-lattice percolation. Rohde and Schramm (2005), RS §6, use fixed-point swallowing to distinguish SLE phases. The field coupling in GaussianFreeFieldSLE4Coupling uses eternal survival at four.

Scope: mainstream mathematics — Probability. Publisher records verify Schramm, Electron. Comm. Probab. 6 (2001), Rohde–Schramm, Annals of Mathematics 161 (2005) and Aru, Probab. Theory Related Fields 163 (2015) for passage, phases and the conformal-radius diffusion. No author or repository owner matches igor-kortchemski. Layer 1 uses pinned ODEs through ChordalSchrammLoewnerEvolution.

## Not verifiable

- Bonanno, `InteractingSLE/Frozen/SLE8/ContinuousTrace.lean`, lines 22–37 at bd7b80b: the sources service reads neither the GitHub page nor its raw file, so the new sentence describing it (a continuous trace from locally uniform convergence of the inverse maps at iy) was not checked. No target uses it.

## Source issues

- none

## For the human reviewers

- README lines 443–448 cite and now describe Bonanno's Lean statement at eight. The cited GitHub file could not be classified by the sources service. Verify its statement, the new description and any reuse against the repository licence.
