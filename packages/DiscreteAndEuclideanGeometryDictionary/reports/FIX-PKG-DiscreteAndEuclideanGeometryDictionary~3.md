# FIX-PKG-DiscreteAndEuclideanGeometryDictionary~3

Repair of the review REV-PKG-DiscreteAndEuclideanGeometryDictionary~2 (one finding, F01, and two
small corrections, C01 and C02). Files changed: `packages/DiscreteAndEuclideanGeometryDictionary/README.md`
(4.4, 5.6) and `packages/DiscreteAndEuclideanGeometryDictionary/sources.toml` (BH24 and GLMWY03
locators). `Suggested.lean`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/`
are unchanged.

## REV-PKG-DiscreteAndEuclideanGeometryDictionary~2/F01 (P2) — applied

Verified. BH24 defines the centred autocorrelation by subtracting (intensity)² times Haar measure,
equation (2.4), p. 8 (BH24 line 342), and removes the atom at 0 only in Proposition 2.5, p. 9, whose
hypothesis is ergodicity (BH24 lines 386–388). The reviewer's mixture separates the two forms
(values recomputed in the table below).

Old (4.4): "for invariant point processes, whose centred diffraction is the diffraction without its
atom at 0". New: "for invariant point processes in terms of the centred diffraction, which for an
ergodic process is the diffraction without its atom at 0 by BH24, Proposition 2.5, p. 9". Added a
negative-control Check (the non-ergodic mixture) to 4.4, and "Proposition 2.5, p. 9" to the BH24
locator in `sources.toml`.

Pattern: `grep` for "process", "centred", "atom at 0" and "ergodic" in README and `Suggested.lean`;
4.4 is the only place the README speaks of the diffraction of a point process. The definition of
4.4 for a single point set, 4.5 and the Lean file are unaffected. BH24, Theorem 1.1, p. 2 (the
equivalence cited next) is stated for locally square-integrable invariant processes with the centred
diffraction and needs no ergodicity (BH24 lines 59–74), so that citation stands.

## Small corrections

- **C01** applied: GLMWY03 Lemma 3.1 begins on printed p. 14 and its proof ends on printed p. 15
  (GLMWY03 lines 1547–1588; printed numbers 13, 14, 15 at lines 1541, 1570, 1596). "pp. 13–15" →
  "pp. 14–15" in 5.6 (*Root quadruple*) and in the GLMWY03 locator of `sources.toml`; no other
  occurrence.
- **C02** applied: TS03 equation (3) (§I, TS03 line 99) asks for variance of order R^(d−1);
  equation (41) (§II, TS03 lines 515–519) is the vanishing of the volume coefficient, i.e. o(R^d)
  within the expansion (35). 4.4 now cites "(41), where the volume coefficient of the variance
  vanishes, and §I, equation (3), the stronger growth of order R^(d−1)". No page numbers were added
  for TS03, since the arXiv pagination differs from the published article's.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.4 comparison: centred diffraction = diffraction minus its atom at 0, for ergodic processes | ℤ + U (ergodic); mixture ½(ℤ + U) + ½(2ℤ + 2U) (not ergodic) | ℤ + U: intensity 1, diffraction δ_ℤ, atom 1, centred atom 1 − 1² = 0 = deleted atom. Mixture: intensity (1 + ½)/2 = 3/4; diffraction ½δ_ℤ + ½·(1/4)δ_{(1/2)ℤ}, atom 1/2 + 1/8 = 5/8; centred atom 5/8 − 9/16 = 1/16 ≠ 0 | holds with ergodicity; fails without it | ergodicity stated, Prop. 2.5 cited |
| 4.4 new Check: mixture is not hyperuniform | intervals of length ℓ | Var = E[Var(N ∣ component)] + Var(E[N ∣ component]) = O(1) + Var{ℓ, ℓ/2} = (ℓ/4)² = ℓ²/16, not o(ℓ); centred mass of B_ε(0) ≥ 1/16 for every ε, so η̂(B_ε)/(2ε) → ∞; with the atom deleted, mass on (−1/2, 1/2) is 0 since the nearest nonzero atoms are ±1/2 | Check true, separates the two readings | Check added |
| 4.4 physical-space form (TS03 (41)) | d = 1, Var ~ log R; d = 1 lattice ℤ + U | log R = o(R) satisfies (41) but not (3) (∼ R⁰); ℤ + U: Var bounded, satisfies both | locators now exact | C02 |
| 5.6 root quadruple bound (locator only) | (−1, 2, 2, 3) | statement unchanged; page range checked against printed numbers | holds | C01 |

## Checks run

- `lake env lean packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean` from the content
  checkout: exit 0; eleven `declaration uses 'sorry'` warnings (lines 81, 87, 94, 161, 190, 198, 206,
  232, 242, 275, 287), nothing else. The file is unchanged this round, so the elaborated signatures
  are those the worker recorded for this head; no `#check` comparison was needed.
- Dependency check (`gate --depcheck … --movable`):

  ```text
  depcheck: 72 roadmaps, 263 edges, 0 problem(s)
  ```

- Section check (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
  sections: 0 finding(s) against 7e679ad62cdc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. No gate failures were listed for
this round.

## Supplier citations of the changed sections

No `*Needs:*` line changed. The changed sections cite no other roadmap beyond what they did before:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | (none: Needs §§4.1 and 4.3, Mathlib `MeasureTheory.volume`, `Metric.ball`) | — | — | unchanged |
| 5.6 | (Needs unchanged) | — | — | locator only |

## For the maintainer

No Lean name, section id or supplier citation changed; nothing other roadmaps cite is affected. No
supplier addition was added or changed. Ownership: no new construction was introduced.

## Beyond the filed text

- 4.4 (a supporting section added by the package, not filed): one negative-control Check on the
  non-ergodic mixture ℤ + U / 2ℤ + 2U; the ergodicity qualifier with BH24, Proposition 2.5, p. 9.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Integral Apollonian circle packing | 5.6 | same | Only the page range of the GLMWY03 Lemma 3.1 locator in the *Root quadruple* bullet changed (C01); the statement and Checks are untouched. |

4.4 (hyperuniform point set) is a supporting section of the package, not a filed section; no other
filed section was touched.
