# Review of ContinuousRankLatticesAndFiltrationsPartIV (pull request #7652 at 425b25c)
**Verdict:** accepted

**Summary.** Accepted: the two repaired Checks compute correctly, and the added motivation is supported by the cited source. There are no findings, small corrections or format notes; R01 remains deferred as D01. The earlier licence question remains for human review.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: README line 3 names abc over ℚ with an explicit constant and the Gaussian-model-to-Witt-vanishing chain; line 590 supplies the locator. The description's roadmap-summary block agrees and no longer gives import counts.
- N01 — repaired: the Check of 4.1, line 352, now specifies three distinct lines. The Check of 4.3, line 403, also specifies the two distinct input lines.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ContinuousRankLatticesAndFiltrations §§1.2, 3.3, 4.3, 4.4 and 5.1 | yes | yes | Rank metric; shifts; moments and marginals; image measures; squared-distance identity. |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | Part (a) gives the rank-distance expansion. |
| 4.3 | ContinuousRankLatticesAndFiltrations §§3.1 and 7.1 | yes | yes | Left-continuous L² filtrations and the regularised sup-convolution. |
| 4.3 Check | ContinuousRankLatticesAndFiltrations §§3.2 and 3.3, through Conventions | yes | yes | Line indicators and positive dilation, including endpoint values. |

Read at #6941, head 6aa627a, and #7443, head 10dd52d. No supplier citation changed.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.1, pointwise-inclusion Check | All six ordered triples of distinct lines in 𝔽₂²; repeated third line as control | Distinct: 0 ≤ ℓ₃ ≤ 𝔽₂²; T = 2 + 2 − 2 = 2. Repeated: T = 0 + 2 − 2 = 0. | Correct with distinctness | Previous N01 repaired |
| 4.3, join-preservation Check | All five subspaces of 𝔽₂², val = dim/2; map all lines to ℓ₁ | f(ℓ₂ ∨ ℓ₃) = f((x ∗ y)₁) = 𝔽₂², rank 1; f(ℓ₂) ∨ f(ℓ₃) = (u ∗ v)₁ = ℓ₁, rank 1/2. | Monotone, val-preserving; claimed conclusion fails without joins | Distinctness explicit |

Rows for untouched statements stand as in the previous review, of e083750.

- Source locators: 2 README sections (LSABC26, Theorems and Overview), the RankModule/Filtration.lean introduction, and Metric.lean `tripleGap`, `tripleGap_eq`, `integrable_and_integral_tripleGap`, plus Sum.lean `map_step_coneAdd_le` checked; hypotheses and formulas agree. The README attributes abc over ℚ to steps 1–6 and 8; the filtration introduction identifies its use in steps 3–8.
- Library declarations opened at the pin: 4, in Mathlib/MeasureTheory/Group/Prod.lean:84 and :366 (the two additive shears), Mathlib/MeasureTheory/Measure/Prod.lean:725 (`MeasureTheory.Measure.measurePreserving_swap`), and Mathlib/MeasureTheory/Integral/Prod.lean:441 (`MeasureTheory.integral_prod`).
- Cross-roadmap citations: the 4 rows above resolved; the two changed Checks use the same conventions as their suppliers.
- Automatic checks: every supplied gate check passed, including the targeted build and supplier-gap check; independently rerun dependency and section checks passed, with output below. No check was set aside.
- Elaboration: `lake env lean` on TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/Suggested.lean succeeded with exactly 10 `sorry` warnings. Lean is unchanged; the elaborated 4.1 and 4.2 signatures retain the lattice and L² hypotheses needed by the examples.
- Change and PR text: 8 README lines changed; no added target, section or source, no layer reordering, no change outside the folder. Title, description and roadmap-summary block agree with this head; `core = true` is present.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 164 roadmaps, 1140 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6aa627a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 10dd52d)
sections: 0 finding(s) against 4c65d8f2458d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous scope audit of ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, ContinuousRankLatticesAndFiltrationsPartIII, LatticeSystemsWithRealScalingAndPlaces and DimensionModulesAndDefinableSubspaces stands. The changed examples use the base roadmap's rank distance and convolution and Part III's rank-distance identities, reread here; shift-lattice ownership remains D01. The change introduces no object or ownership claim.

Source independence: changed passages only — 4 passages compared with 1 source, LSABC26 (README, RankModule/Filtration.lean, RealFiltration/Metric.lean and Sum.lean); no copied expression found. Largest locator share remains LSABC26, about 75 of about 85 as previously counted. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: Cornut (2018) develops filtration distance, sums and degree extensions for Harder–Narasimhan theory. The new motivation identifies the L² calculus used in LSABC26 (Sernau after Alpöge et al., 2026) towards its abc theorem: its README, Theorems and Overview, and RankModule/Filtration.lean explicitly connect the result and steps. Rests on the README and cited source.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: the headlines are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed), and 2.2, 3.2 and 5.3(b) are the roadmap's own statements. Field: lattice theory and integration. Cor18 read as arXiv 1703.08047v2. No cited author matches the pull request's.

## Not verifiable

- Carried forward: Cor18's journal pagination was not compared; the previous review read arXiv 1703.08047v2, whose numbering the roadmap cites. No changed passage depends on that comparison.

## Source issues

- none

## For the human reviewers

- Licence: the statements are located in lsernau/abc-lean (src/Lib/ValuedLattice/RealFiltration), restated on other carriers with other names and binders; its NOTICE says Apache 2.0 and its README "Copyright 2026 Anthropic PBC".
