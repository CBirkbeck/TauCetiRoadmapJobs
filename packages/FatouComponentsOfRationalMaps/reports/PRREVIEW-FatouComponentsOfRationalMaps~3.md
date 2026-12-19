# Review of FatouComponentsOfRationalMaps (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `7bd4391`. The pull request makes two corrections to this folder, and both are correct. The new item of §0.1, that a rational map of degree `d ≥ 1` has `2d − 2` critical points counted with multiplicity, is what the cited Tau Ceti theorem gives once `d ≥ 1` supplies the nonconstancy that `ofMDifferentiable` asks for. The rewritten Check of §5.1 now derives, rather than assumes, that the two rotation numbers of a Siegel disc agree modulo integers. No layer, item or id is lost; the dependency, section and build checks are clean; and every ArithmeticDynamics section the changed sections cite exists on `main` and states what is used. Accepted, with no small corrections and no format notes; nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1 new item: `∑_z (e_f(z) − 1) = 2d − 2` for `d ≥ 1` | `z²`; `1/z²`; `z³ − 3z`; Möbius `1/z` | `(2−1)+(2−1) = 2 = 2·2−2`; same, `2`; `±1` (e = 2), `∞` (e = 3): `1+1+2 = 4 = 2·3−2`; no critical point, `0 = 2·1−2` | holds | none |
| §0.1 new item: hypothesis `d ≥ 1` | constant map `∞` (degree 0) | local degree `0` everywhere, so ℕ-sum `0`; `2·0 − 2 = −2` in ℤ | statement false at `d = 0`; the hypothesis excludes it | none |
| §0.1 new item: "Tau Ceti's theorem applied to `ofMDifferentiable`" | hypotheses of `ofMDifferentiable` on `OnePoint ℂ` against "degree `d ≥ 1`" | needs compact, preconnected, holomorphic, two values; a constant map has degree `0`, so `d ≥ 1` gives two values; theorem's ℤ identity equals the ℕ one for `d ≥ 1` | citation exact | none |
| §0.1 first Check (affected) | `z²` | critical points `0`, `∞`, local degree 2 each: `1 + 1 = 2 = 2d − 2` | agrees with the new item | none |
| §5.1 Check, Siegel rotation number mod ℤ (rewritten) | `A = h′ ∘ h⁻¹`; candidate `A(w) = (w + a)/(1 + āw)`, `a ≠ 0` | `A(e^{2πit}w) = e^{2πit′}A(w)`; at `w = 0`: `a = e^{2πit′}a`, `t′` irrational forces `a = 0`; `A = cw` gives `e^{2πi(t−t′)} = 1` | holds | none |
| §5.1 Check: no sign ambiguity for discs | `t = √2`, `t′ = −√2` | would need a rotation `A` with `e^{2πi·2√2} = 1`; false | sign correctly excluded | none |
| §5.1 Check, Herman sentence (same bullet, untouched) | `h′ = r/h` | `r/h(g z) = e^{−2πit}·r/h(z)`; `r/h` maps `U` onto `{1 < |w| < r}` | holds | none |
| §5.1 Check, `(U, 2p)` (same bullet, untouched) | `g² = f^[2p]` | `h(g²z) = e^{2πi·2t}h(z)`, `2t` irrational | holds | none |
| Headline: components map onto components (§3.1) | `z² − 1` | component of `0` → component of `−1`, degree 2; back, degree 1; both `≤ d = 2` | holds | none |
| Headline: iteration on a hyperbolic domain (§2.1) | `(z + ½)/(1 + z/2)` on `𝔻` | no interior fixed point; orbits → `1`, `g′(1) = 1/3`; `g′(−1) = 3` | case (b), holds | none |
| Headline: snail lemma (§2.3) | `z/(1 + z)`, `p(t) = 1/(1 + t)` | `g(p(t)) = 1/(2 + t) = p(t + 1)`; `λ = 1` | holds | none |
| Headline: Koenigs (§4.1) | `z/(2 − z)`, `φ = z/(1 − z)` | `φ(g z) = z/(2 − 2z) = φ(z)/2`; `λ = g′(0) = 1/2` | holds | none |
| Headline: critical points and cycle count (§§4.5, 4.6; uses the new item) | `z² + 1/4` | parabolic `1/2` (`f′ = 1`), critical `0` in its basin; `∞` superattracting: 2 cycles `≤ 2d − 2 = 2` | holds | none |
| Headline: classification (§5.2) | `z²` | components `𝔻` and `{|z| > 1} ∪ {∞}`, fixed points `0`, `∞` of multiplier `0`: superattracting | holds | none |
| Headline: wandering components (§§3.2, 3.3; uses the count) | `d = 2` | at most `2d − 2 = 2` components carry a critical point, so the distinct `f^[n](U)` are free of them for large `n` | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticDynamics §0.18 | yes | yes | `RationalMap`, its degree, `toRatFunc` injective on degree ≥ 1 |
| 0.1 | ArithmeticDynamics §0.19 | yes | yes | `toEnd` on `ℙ K (Fin 2 → K)` |
| 0.1 | ArithmeticDynamics §0.21 | yes | yes | units are the degree-1 maps, `PGL(2, K)` |
| 0.1 | ArithmeticDynamics §0.31 | yes | yes | `criticalPoints`; it also states the count `2d − 2` in characteristic 0 |
| 0.1 | ArithmeticDynamics §0.33 | yes | yes | multiplier at a fixed point, chart `1/z` at `∞` |
| 0.1 | ArithmeticDynamics §2.18 | yes | yes | `classicalFatou` for the compatible uniformity of the sphere |
| 0.1, 5.1 | ArithmeticDynamics §2.23a | yes | yes | `e_f(Q)`, and `e_f(Q) − 1` as the multiplicity in `criticalPoints` |
| 0.1, 5.1 | ArithmeticDynamics §2.28a | yes | yes | Fatou components, `U_n`, periodic and wandering |

- Source locators checked against the text: none. Neither changed passage has a locator; §0.1, the one seeded target in the change, cites no source text; the other seeded targets are in untouched text that the change does not affect.
- Library declarations opened at the Tau Ceti pin: `FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two` (`Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`, l. 110); `FiniteHolomorphicMap`, `FiniteHolomorphicMap.ofMDifferentiable`, `coe_ofMDifferentiable`, `degree` (`Analysis/Complex/RiemannSurface/Degree.lean`, ll. 195, 497, 508, 176); `ramificationDegree` (`Analysis/Complex/RiemannSurface/Ramification.lean`, l. 82: `∑ᶠ x, (localMultiplicity f x − 1)`).
- Cross-roadmap citations resolved: 8 ArithmeticDynamics sections on `main`. QuasiconformalDeformationsOfRationalMaps cites §§0.1 and 5.1 of this roadmap; neither changed sentence alters a statement it uses.
- README at the merge base against the head: 6 layers, none removed, retitled or added; no heading, item or id removed; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)` (no UPWARD or CYCLE line). Section check: `sections: 0 finding(s) against 7bd439154ab7`.
- Elaboration: `Suggested.lean` elaborates with 14 `sorry` warnings and nothing else. Every automatic check passed.
- The findings of the review of the pull request that added this folder (R01–R06, C01, C02) are repaired in the text on `main`.

Overlap check: read the scope of QuasiconformalDeformationsOfRationalMaps, ArithmeticDynamics, DiscSelfMapsAndDenjoyWolff, BlochLandauAndSchottky, ConformalMapping and HyperbolicDynamicsAndThermodynamicFormalism, and searched PlanarQuasiconformalMaps for the changed objects. The count `2d − 2` is proved in Tau Ceti, which §0.1 now cites. ArithmeticDynamics §0.31, owner of the multiset `criticalPoints`, states the same count for it, and the §0.1 dictionary makes the two agree. The rotation number of a Siegel disc is owned here (§5.1) and only cited by QuasiconformalDeformationsOfRationalMaps. Nothing else is shared.

Source independence: changed passages only — 2 passages compared with no source text, since neither carries a locator. One is a one-line standard statement naming a library declaration, the other a four-step computation in the roadmap's own words. Largest share: Milnor, *Introductory Lectures*, 14 of 21 locator paragraphs in the layers. Contents were not compared, because the change adds, removes or reorders no layer.

Research link: Layers 3 and 5 supply the classification of periodic components and Baker's lemma that McMullen–Sullivan (1998, Lemma 6.11) and Zakeri (2002, §§1–2) use for Sullivan's no-wandering-domains theorem, which QuasiconformalDeformationsOfRationalMaps consumes. This rests on the README and its references.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable*, 3rd ed., Annals of Mathematics Studies 160, Princeton University Press, 2006, and McMullen–Sullivan, Adv. Math. 135 (1998), 351–395; both verified on the publisher's and journal records. The change adds no section, target or source, and no source author matches the pull request's author.

## Not verifiable

- I did not elaborate a probe applying `ramificationDegree_eq_two_mul_degree_sub_two` to a rational map, because its module's object file is not built in this checkout. I read the statement and hypotheses in source at the pin instead.

## Source issues

- none

## For the human reviewers

- none
