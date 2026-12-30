# Review of TransportTheoremsForMovingDomainsAndLevelSets (pull request #9999 at 3d359d4)
**Verdict:** accepted

**Summary.** Accepted: both previous findings are repaired, and the changed statements and new negative control introduce no further defect. There are no small corrections or format notes. The previous source-verification and reuse/licence questions remain for the human reviewers.

## Previous findings

- R01 — repaired: `TauCetiRoadmap/TransportTheoremsForMovingDomainsAndLevelSets/README.md`, line 331, now requires “In both targets `c ∈ (α, β)` is a regular level.” This agrees with both Lean hypotheses `hc`, at lines 309 and 318.
- R02 — repaired: `TauCetiRoadmap/TransportTheoremsForMovingDomainsAndLevelSets/README.md`, lines 111–112 and 154, restricts both scaling negative controls to `n ≥ 1`; the transport theorems still allow dimension zero.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 scaling negative control | `n=1`, `t=1`; excluded `n=0` | `ρ'=−1≠0`, `(Jρ)'=0`; dimension zero gives `ρ'=0` | Positive dimension repairs the assertion | `n ≥ 1` added |
| §2.1 collapse negative control | `n=1`, `t=0`, `z=−1,1`; excluded `n=0` | `X(0,−1)=0=X(0,1)`; singleton self-map in dimension zero is injective | Noninjectivity holds in the stated range | `n ≥ 1` added |
| §4.2 flux derivative | `Φ=x`, `a=abs(x−3)`, `Ω=(−2,2)`, shell `[−1,1]`, `c=0` | Flux `3−c`; derivative `−1`; `levelIntegral Φ (div a) 0=−1` | Prose and Lean agree | Interior-level hypothesis added |
| §4.2 tangential-field integral | `Φ=x²+y²`, shell `[1/2,3/2]`, `c=1`, `b=(−y,x)`, `h=x` | `div b=0`, `b·∇Φ=0`; integral of `−sin θ/2` is `0`, matching RHS | Interior-level hypothesis is compatible | Interior-level hypothesis added |
| §4.2 new range negative control | `Φ=x`, `a=abs(x−3)`, same shell and `Ω`, `c=3` | `∇Φ=1`; flux `abs(c−3)`; left/right difference quotients `−1,+1`; on `Ω`, `a=3−x` | Regularity alone does not suffice; revised theorem excludes this level | Check added |

Untouched statements and their adversarial rows stand as in the previous review, of `ad5fa1f`.

- Changed sample: §§1.2, 2.1 and 4.2; five statement/Check rows computed. No new section, target, source or locator; the previous scope assessment applies.
- Pinned conventions reopened: `gradient_eq_deriv'` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean:225`) and `Measure.euclideanHausdorffMeasure_zero` (`Mathlib/Geometry/Euclidean/Volume/Measure.lean:82`), supporting the singleton-level computation.
- Supplier audit: zero cross-roadmap prerequisites in the changed sections; §4.2 uses §4.1 and the unchanged pinned coarea, compact-support divergence and weak-primitive inputs. No supplier-citation table is needed.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent dependency output: `depcheck: 166 roadmaps, 1154 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against acdc36807fd1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Independent elaboration: `Suggested.lean` succeeds with exactly 22 `sorry` warnings and no others. A separate copy with `#check @name` for all 34 declarations also succeeds; the two §4.2 signatures retain `hc` and all standing hypotheses. No Lean declaration changed; the previous padding and binder checks stand.
- Change/text audit: 19 changed README lines; no outside-folder changes, removed headings, changed Lean declarations or fingerprint transitions. Title and description still match; `metadata.toml` retains `core = true`.
- Filed text: none found.

Overlap check: unchanged ownership from the scope reads at `ad5fa1f` of QuadraticFunctionalsWithSingularEndpoints, FastPhasesAndAdiabaticInvariants, LinearFlowsOnToriAndSmallDivisors, IncompressibleFlows, PeriodAndActionIntegralsOfPotentialWells, FluidMechanicsAndKineticTheoryDictionary, FluidInterfacesAndBoundaryLayersDictionary and IncompressibleFluids. No object is added by this repair. IncompressibleFluids owns Euler-specific Kelvin/Cauchy results; this roadmap retains general moving-integral identities. No new competing owner or changed citation is reported at this head.

Source independence: changed passages only; five mathematical passages reviewed, zero passages compared with full source texts because those texts remain unavailable. No source-derived prose or reused material was added: the changes restrict hypotheses and add the previous counterexample. Jardin retains the largest share, 5 of 19 locator groups; no layer was added, removed or reordered, so arrangement was not rechecked and its earlier verification limit remains.

Research link: the README connects Reynolds transport and Cauchy/Kelvin kinematics to fluid mechanics (Chorin–Marsden 1993; Majda–Bertozzi 2002), and regular-level averages and moving-shell balances to toroidal-plasma transport (D'haeseleer et al. 1991; Jardin 2010). These connections rest on the README; full-text verification was unavailable.

Scope: mainstream mathematics — analysis/geometry; verified venues: [Chorin–Marsden, Springer 1993](https://link.springer.com/book/10.1007/978-1-4612-0883-9), [Ciarlet, SIAM 2013](https://epubs.siam.org/doi/abs/10.1137/1.9781611972597.fm), [D'haeseleer et al., Springer 1991](https://www.mech.kuleuven.be/en/tme/research/energy-systems-integration-modeling/publications), [Frankel, CUP 2004](https://assets.cambridge.org/052194/1652/full_version/0521941652_pub.pdf), [Freidberg, CUP 2014](https://assets.cambridge.org/97811070/06256/frontmatter/9781107006256_frontmatter.pdf), [Majda–Bertozzi, CUP 2002](https://assets.cambridge.org/97805216/30573/frontmatter/9780521630573_frontmatter.pdf), [Jardin, CRC 2010](https://www.routledge.com/Aspects-of-Anomalous-Transport-in-Plasmas/Balescu/p/book/9781439810217), [Martinec, Birkhäuser 2019](https://link.springer.com/book/10.1007/978-3-030-05390-1); publisher metadata/frontmatter and the institutional bibliography were read.

## Not verifiable

- Carried from `ad5fa1f`: the eight books' full texts remain unverified. The earlier source-service attempts encountered paywalls, retrieval failures or rejected host classification; no new source or locator was added in this repair.
- In particular, §4.2's D'haeseleer et al. equations (4.9.24)–(4.9.26), p. 90, and (4.9.32)–(4.9.33), p. 92, remain unread; Jardin's text and contents remain unavailable.
- The prior-formalization and reuse/licence claims for `bjbraams/lean-plasma` at `800389f` remain unverified because its files could not be opened in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: none of the eight cited books was available in full text. Source support and wording remain unchecked; Jardin's contents, carrying the largest locator share, were unavailable for the arrangement comparison.
- Reuse/licence: `TauCetiRoadmap/TransportTheoremsForMovingDomainsAndLevelSets/README.md`, lines 563–571, cites Braams's lean-plasma at `800389f` as Apache-2.0 prior formalization. Its files could not be opened, so code reuse and the claimed completed proofs were not compared.
