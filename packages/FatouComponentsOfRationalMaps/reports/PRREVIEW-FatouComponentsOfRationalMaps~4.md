# Review of FatouComponentsOfRationalMaps (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `7bd4391`. The head is the one the previous review read, and that review had no findings to repair; both changed passages were checked again from the text and the pinned library. The new sentence of §0.1 (a rational map of degree `d ≥ 1` has `2d − 2` critical points with multiplicity) is exactly what the cited Tau Ceti theorem gives for the map built by `ofMDifferentiable`, and the rewritten Check of §5.1 correctly derives that the rotation number of a Siegel disc is determined modulo integers. No layer, item or id is lost, every supplier citation of the two changed sections resolves on `main`, and the dependency check, the section check and the elaboration are clean. Accepted, with no small corrections and no format notes; nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1 new sentence: `∑_z (e_f(z) − 1) = 2d − 2`, `d ≥ 1` | `z²`; `z³ − 3z`; `1/z`; `(z² + 1)/z` | `1+1 = 2 = 2·2−2`; `±1` (e=2), `∞` (e=3): `1+1+2 = 4 = 2·3−2`; `0 = 2·1−2`; critical `±1`: `2 = 2·2−2` | holds | none |
| §0.1 hypothesis `d ≥ 1` | constant map | local multiplicity `0`, truncated sum `0`; right side `−2` in ℤ, junk `0` in ℕ only by truncation | excluded by `d ≥ 1`, needed | none |
| §0.1 "the theorem applied to `ofMDifferentiable`" | hypotheses at the pin | `ofMDifferentiable` needs compact, preconnected `X`, holomorphic `f`, two distinct values; `d ≥ 1` gives nonconstant; theorem: `(ramificationDegree f : ℤ) = 2·degree f − 2`, `ramificationDegree = ∑ᶠ (localMultiplicity − 1)` | citation exact | none |
| §0.1 first Check (cites the count) | `P = X²`, `Q = 1` | critical `0`, `∞`, each `e = 2`: `1 + 1 = 2 = 2d − 2` | agrees | none |
| §0.1 against ArithmeticDynamics §0.31 | degree `2d − 2` Jacobian form, characteristic 0, `d ≥ 1` | §0.31: `2d − 2` roots with multiplicity; §0.1: multiplicity of `z` is `e_f(z) − 1`; sums agree | consistent | none |
| §5.1 Check: Siegel rotation number modulo ℤ | `A = h′ ∘ h⁻¹`; `A(w) = (w + a)/(1 + āw)` | `A(e^{2πit}w) = h′(g(h⁻¹w)) = e^{2πit′}A(w)`; `w = 0`: `a = e^{2πit′}a`, `t′` irrational ⇒ `a = 0`; `A = cw` ⇒ `e^{2πi(t′−t)} = 1` | holds | none |
| §5.1 Check: no sign ambiguity for a disc | `t′ = −t`, `t = √2` | would need `e^{−4πi√2} = 1`; false | sign excluded, as stated | none |
| §5.1 Check: Herman ring up to sign (same bullet) | `h′ = r/h` | `|r/h| ∈ (1, r)`; `r/h(g z) = e^{−2πit}·r/h(z)` | holds | none |
| §5.1 Check: `(U, 2p)` (same bullet) | `g² = f^[2p]` | `h(g² z) = e^{2πi·2t}h(z)`; `2t` irrational | holds | none |
| Consumers of the count (§§4.5, 4.6) | `z² + 1/4` | cycles: parabolic `1/2` (critical `0` in its basin), superattracting `∞`: `2 ≤ 2d − 2 = 2` | consistent with the new sentence | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticDynamics §0.18 | yes | yes | rational self-maps of ℙ¹, degree, `toRatFunc` |
| 0.1 | ArithmeticDynamics §0.19 | yes | yes | action on ℙ¹(K) |
| 0.1 | ArithmeticDynamics §0.21 | yes | yes | units are PGL₂ |
| 0.1 | ArithmeticDynamics §0.31 | yes | yes | `criticalPoints` with multiplicity; count `2d − 2` in characteristic 0, `d ≥ 1` |
| 0.1 | ArithmeticDynamics §0.33 | yes | yes | multiplier at a fixed point |
| 0.1 | ArithmeticDynamics §2.18 | yes | yes | classical Fatou and Julia sets |
| 0.1, 5.1 | ArithmeticDynamics §2.23a | yes | yes | `e_f`, attracting, indifferent and repelling cycles |
| 0.1, 5.1 | ArithmeticDynamics §2.28a | yes | yes | Fatou components, periodic and wandering |

- Source locators checked against the text: none. Neither changed passage carries a locator, and the seeded targets lie in untouched text the change does not affect (the definitions of §5.1 are unchanged; only one Check of it is rewritten).
- Library declarations opened at the Tau Ceti pin: `FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two` (`Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`); `FiniteHolomorphicMap`, `FiniteHolomorphicMap.ofMDifferentiable`, `coe_ofMDifferentiable`, `degree` (`Analysis/Complex/RiemannSurface/Degree.lean`); `ramificationDegree` (`Analysis/Complex/RiemannSurface/Ramification.lean`).
- Cross-roadmap citations resolved: 8 ArithmeticDynamics sections, whose README at this head is that of `main`. QuasiconformalDeformationsOfRationalMaps cites §§0.1 and 5.1 of this roadmap (its 1.1, 1.2, 2.2, 3.x); neither changed sentence alters a statement it uses.
- README at the merge base against the head: 6 layers, none removed, retitled or added; no heading, item or id removed; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged.
- Dependency check: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7`.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings and no error. Every automatic check passed.
- Previous review of this head: accepted with no findings, so nothing to repair. The pull request's description gives this folder 0 blocking and 2 small corrections, which is what the diff shows.

Overlap check: read QuasiconformalDeformationsOfRationalMaps, ArithmeticDynamics, PlanarQuasiconformalMaps and the listing for DiscSelfMapsAndDenjoyWolff, BlochLandauAndSchottky, ConformalMapping; the count `2d − 2` is proved in Tau Ceti and stated for `criticalPoints` by ArithmeticDynamics §0.31 (owner of that multiset), and §0.1 cites both rather than restating a target; the rotation number of a Siegel disc is owned here (§5.1) and only cited by QuasiconformalDeformationsOfRationalMaps. Nothing else shared by the change.

Source independence: changed passages only — 2 passages compared with no source text, since neither carries a locator; one is a one-line standard count naming a library declaration, the other a short computation in the roadmap's own words. Largest share: Milnor, *Introductory Lectures*; contents not compared, because the change adds, removes or reorders no layer.

Research link: Layers 3 and 5 supply the classification of periodic Fatou components and Baker's lemma that McMullen–Sullivan (1998) and Zakeri (2002) use for Sullivan's no-wandering-domains theorem, which QuasiconformalDeformationsOfRationalMaps consumes; this rests on the README and its references.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable*, 3rd ed., Annals of Mathematics Studies 160, Princeton University Press, 2006, and McMullen–Sullivan, Adv. Math. 135 (1998), 351–395; both verified on the publisher's and journal records. The change adds no section, target or source, and no source author matches the pull request's author.

## Not verifiable

- The theorem `ramificationDegree_eq_two_mul_degree_sub_two` was read in source at the pin with its hypotheses; no probe applying it to a rational map was elaborated.

## Source issues

- none

## For the human reviewers

- none
