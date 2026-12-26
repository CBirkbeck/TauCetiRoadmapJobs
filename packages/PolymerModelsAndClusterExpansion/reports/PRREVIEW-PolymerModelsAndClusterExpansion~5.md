# Review of PolymerModelsAndClusterExpansion (pull request #7608 at 1e0eb3e)
**Verdict:** accepted

**Summary.** Accepted: the one remaining finding is repaired. The branch now carries the Tau Ceti pin `f98bd9c`, at which the module `Suggested.lean` imports exists and holds all four formal-logarithm theorems the roadmap names with the hypotheses the README gives; the file elaborates with `sorry` as its only warning, and no theorem in it closes in one tactic. The roadmap folder itself is unchanged since the previous review. There is one small correction and no format note, none blocking. Primary-source coverage remains for the human reviewers.

## C01 — The supplier bullet for `PowerSeries.map_logOf` omits the hypothesis the declaration carries

Under "From Tau Ceti" (README line 323) the bullet reads "`map φ (logOf f) = logOf (map φ f)` for a ring homomorphism `φ` between `ℚ`-algebras", while the three bullets above it each state their constant-coefficient hypothesis. The pinned declaration, in `TauCeti/RingTheory/PowerSeries/Log/Basic.lean`, has `(hf : constantCoeff f = 1)`. The use in 2.3 satisfies it (the constant coefficient of `Ξ_S` is `1`), so nothing stated is affected; adding "when `f` has constant coefficient `1`" makes the contract exact.

## Previous findings

- R01 — repaired: `import TauCeti.RingTheory.PowerSeries.Log.Basic` resolves at the pinned Tau Ceti `f98bd9c`, which has `TauCeti/RingTheory/PowerSeries/Log/Basic.lean`; README lines 32 and 314 point to that file; the module elaborates.
- C01 (earlier small correction) — repaired: `PowerSeries.map_logOf` is a theorem of the pinned Tau Ceti, in the file the README names, so the attribution of README lines 76 and 323 is true. Its unstated hypothesis is C01 above.
- C02 (earlier small correction) — repaired: the description now names `Log/Basic.lean` with the four theorems at pin `f98bd9c`, cites arXiv `v2`, and lists the changes since the review of `fa72b38`, the merge with main included.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Tau Ceti supplier theorems (previous R01) | Pinned `TauCeti/RingTheory/PowerSeries/Log/Basic.lean` | `subst_exp_logOf` (constantCoeff f = 1), `logOf_subst_exp` (constantCoeff g = 0), `logOf_mul` (both = 1), `map_logOf` (constantCoeff f = 1): all four present | README contracts match, one hypothesis unstated | C01 |
| 1.1 / `coeff_logOf` (first elaboration) | f = 1 + X, k = 2, 3 | k=2: j=1 gives 0, j=2 gives −1/2·1 = −1/2; k=3: only j=3, +1/3; README Check: −1/2, 1/3 | agrees; `rfl` and `simp` both fail on it | none |
| 2.5 / `ursell`, `coeff_logPartitionFunction` (first elaboration) | α = 0; α = one polymer a of size s, k = s and k ≠ s | α=0: vertex type empty, no connected edge set, ursell 0, log coefficient 0; single a: E = ∅ connected, ursell 1 = coefficient of z_a λ^s; k ≠ s: 0 | agrees | none |
| 3.2 / `totalWeight_signedLog_sub_le` | One polymer, size 1, u e^a ≤ a | LHS −log(1−u) with u ≤ a e^(−a); bound a holds iff e^a ≥ 1 + a; a = 1, u = 1/e: 0.459 ≤ 1 | agrees | none |
| 2.2 / `partitionFunction_union` | S = T = {a} (not disjoint) | Ξ_{S∪T} = 1 + zλ, Ξ_S Ξ_T = (1 + zλ)² | disjointness hypothesis is needed and present | none |

The rows for the untouched statements stand as in the previous review, of `cfd799c`.

- Changed passages: none in the folder (0 lines); what changed is the pin of Tau Ceti in the manifest, through the merge with main.
- Library declarations opened at the pin: Tau Ceti `TauCeti/RingTheory/PowerSeries/Log/Basic.lean` (`subst_exp_logOf`, `logOf_subst_exp`, `logOf_mul`, `map_logOf`); Mathlib `RingTheory/PowerSeries/Log.lean` (`coeff_log`). No declaration of the pinned Mathlib or Tau Ceti states a polymer model, an Ursell function, the tree-graph inequality or the coefficient formula of 1.1.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else. Elaborated types of the 22 declarations compared with the README: the definitions that drop `[DecidableEq P]` or `[Fintype P]` do not mention them in their types; no hypothesis is lost.
- One-tactic probe (first time the file elaborates in review): `rfl` and `simp` close none of the ten theorems.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 140 roadmaps, 690 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No supplier gap, no fingerprint change, no change outside the folder.
- Source locators: none changed; seeded sample: no sampled target falls in a changed passage.
- Cross-roadmap citations: no changed section cites another roadmap, so there is no citation table; no open pull request changes this folder or drops an id it cites.
- Filed text: none found.

Overlap check: read ExponentialFormulaAndLabelledStructures, FormalLagrangeInversion, KPZUniversalityClassDictionary, BellPolynomialsAndRiordanArrays (main) and RandomMappingsAndFunctionalGraphs (open); nothing shared.

Source independence: changed passages only: no passage changed, so none compared; largest share SS05, 5 of 7 numbered locators; arrangement not compared again (no layer added, removed or reordered).

Research link: Scott–Sokal (2005), §§1.1–1.2 and 2.2, connects these expansions and nonvanishing bounds to the independent-set polynomial and the Lovász local lemma. Jenssen–Park–Sarantis (2026 preprint), §2.2, uses the polymer/KP framework for antichain enumeration. These are the combinatorial uses named in the README.

Scope: mainstream mathematics — finite graph combinatorics and analysis; Scott–Sokal, J. Stat. Phys. 118 (2005), and Kotecký–Preiss, Comm. Math. Phys. 103 (1986), venues verified on publisher pages. Penrose's bound is restated in SS05; JPS supplies a preprint restatement of KP. No headline depends on unpublished personal mathematics.

## Filed text

Filed text: none found.

## Not verifiable

- KP86 and Pen67 in the original, and Friedli–Velenik Chapter 5: as in the previous reviews, no legal copy was read; nothing at this head touches their citations.
- The description's statement that continuous integration built the file at an earlier head: not checked; the elaboration at this head was run here instead.

## Source issues

- **Misprint** in SS05 v2 at Proposition 2.1, equation (2.12b), printed p.11: the source says the labelled-partition expression has no factorial prefactor; it should be multiplied by 1/n!, as in (2.12a); affects nothing.
- **Error** in SS05 v2 at Corollary 5.3, final maximum-degree specialization, printed p.60: the source says the closed radius Δ^Δ/(Δ+1)^(Δ+1) gives a positive lower bound without excluding Δ=0; it should require Δ≥1 there, or treat degree zero with radii strictly below one; affects the proof.
- **Misprint** in JPS v1 at §2.2, the sentence before Theorem 2.2, printed p.6: the source says incompatibility with a polymer γ is denoted using A; it should use γ in that notation; affects nothing.

## For the human reviewers

- Source coverage: KP86 and Pen67 were verified through JPS Theorem 2.2 and SS05 Proposition 2.4, not their originals; Friedli–Velenik Chapter 5 was unread. Decide whether this coverage suffices.
