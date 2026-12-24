# FIX-RT-SimultaneousFeasibilityOfPricesPartII~1

Both passes accepted the package with no finding (no P1 or P2). Between them they listed five small corrections and six format notes. Two pairs overlap: RT~1a/C02 with RT~1b/C03, and RT~1a/N01 with RT~1b/C02. I settled each item below on the mathematics, or on the worker's checks where that was the question. Files changed: `packages/SimultaneousFeasibilityOfPricesPartII/README.md`, `Suggested.lean` and `additions/alternatives-for-convex-sets.md`. `additions.json`, `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-SimultaneousFeasibilityOfPricesPartII~1a/C01 (small correction) — applied

0.2(b) now defines depth(f) = 1 + max_j depth(a_j), the depth of both children of f. The library does the same (OAI26lib, Gems/Token.lean: `Catalog.Fork.depth`, and `depth_child` by `rfl`; extraction lines 166 and 171). The 0.2 Check adds the off-by-one variant, which would make precision(depth f) in 2.6 smaller by M^4.

## RT-SimultaneousFeasibilityOfPricesPartII~1a/C02, RT-SimultaneousFeasibilityOfPricesPartII~1b/C03 (small correction) — applied differently

Docstring of `Suggested.lean`: "each of the six headline theorems" → "the four headline theorems of the README's Summary, and the two further results of Layer 0 on which they rest", 1a's second option; 0.14(d) and 0.17(d) have their own label. The Summary's layer guide now states the smoothing lemma: averaged marginals are nearly additive and nearly linear along a ray.

Not applied: six headlines in the Summary (1b's proposal). The brief allows two to four, and the Summary already runs to 571 words.

## RT-SimultaneousFeasibilityOfPricesPartII~1a/N01, RT-SimultaneousFeasibilityOfPricesPartII~1b/C02 (small correction) — applied differently

The Needs line of 0.17 keeps the layer form. I dropped only the remark 1b objected to: it now reads "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)". The route, the Dependencies, the Scope and the contracts already cite §1.5.

Why not §1.5 on the Needs line: the section check reads the README against content main and applies no addition, where ConvexAnalysisAndDuality has no §1.5. I ran a probe on a scratch copy with `ConvexAnalysisAndDuality §1.5` on that line. It blocks:

    UNRESOLVED: TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md:348: ConvexAnalysisAndDuality §1.5: not in the README
    sections: 1 finding(s) against fd04deaa1ba9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Both items expect the § form only "once the unit stands in the supplier", which is the port.

## RT-SimultaneousFeasibilityOfPricesPartII~1a/N02, RT-SimultaneousFeasibilityOfPricesPartII~1b/N02 (format note) — disputed

No change. The worker's residue scan (`PROCESS_WORDS` in its gates module) refuses `\bcheckpoint\b` anywhere in the README, case-insensitive, code spans included. `Execute/Checkpoint.lean`, `Seal.Checkpoint` and `Checkpoint.step` all match it. 1b's fallback holds: the Conventions say the waypoints of 5.16 are the source's checkpoints (the plural passes), and the locator names the file's other declarations.

## RT-SimultaneousFeasibilityOfPricesPartII~1a/N03 (format note) — applied

In the module docstring of `Suggested.lean`, "a roadmap whose module this file does not import" became "whose objects neither Mathlib nor Tau Ceti has at the pins". The paragraph was reflowed; no declaration changed.

## RT-SimultaneousFeasibilityOfPricesPartII~1a/N04 (format note) — applied

The note asks for no edit: it records that ConvexAnalysisAndDuality's Layer 1 will have two Checks blocks after the port. That still holds. The unit's own block now has five Checks (see RT~1b/C01), and the block after 1.4 is untouched.

## RT-SimultaneousFeasibilityOfPricesPartII~1b/C01 (small correction) — applied

The unit `additions/alternatives-for-convex-sets.md` (ConvexAnalysisAndDuality §1.5) gains the strict form: for ι finite and nonempty, a compact convex K ⊆ ι → ℝ with no point whose coordinates are all ≤ 0 has a probability vector p with Σ_i p_i x_i > 0 on K. It comes with its route (`geometric_hahn_banach_compact_closed`, now on the Needs line) and two Checks.

Why: the base part's triage (`packages/SimultaneousFeasibilityOfPrices/target.md`, A1) plans this section, under the same title and id, with both statements. SimultaneousNearMinimizers' triage (its G2) cites "statement (2)" of it. The README contract says no section here uses this form.

## RT-SimultaneousFeasibilityOfPricesPartII~1b/N01 (format note) — applied

0.3's Needs line now adds PressureLawsAndTaggedPackets §1.6, for its order on tests and retiming. Same pattern elsewhere: 0.4 uses pull-backs, sums and the exact reads ex(d, f), and 0.7 uses reads and their depths (Clamp) and ports (joints); both now cite §1.6. The Layer 0 Dependencies paragraph and the "Used in" list of the PressureLawsAndTaggedPackets contract follow.

## Checks run

- **Elaboration.** `lake env lean packages/SimultaneousFeasibilityOfPricesPartII/Suggested.lean`, run from the content checkout: the only messages are the two `declaration uses 'sorry'` warnings (lines 82 and 96), in about 3 s.
- **Binders (`#check @`).** A scratch copy of the file with `#check @` for all four declarations elaborates. The types are unchanged from the worker's `signatures.md` and agree with README 3.9(c):
  - `spinBackground : {ι} → [Fintype ι] → {N} → Multiset ι → ℕ → (ι → Fin N) → Multiset ι`;
  - `smoothedMarginal` with `[Fintype ι] [DecidableEq ι]`;
  - the two theorems with `0 < N`, `0 < k`, `hc`, and `hs` or `h0` with `hρ`.

  Only the docstring changed. A second scratch file confirmed `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` at the pin (Mathlib/Analysis/LocallyConvex/Separation.lean, lines 95 and 198).
- **Dependency check:** `depcheck: 112 roadmaps, 508 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)`
  - `sections: 0 finding(s) against fd04deaa1ba9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Supplier-addition check.** The worker's `additions.package_problems`, run locally on the package with the accepted plan: `0 problem(s)`. The unit still applies as §1.5 at the end of ConvexAnalysisAndDuality Layer 1, and the README cites `ConvexAnalysisAndDuality §1.5`.
- **Citation leads** (`citations.md`): ConvexAnalysisAndDuality §1.5 is this package's own addition. "SimultaneousFeasibilityOfPrices, Layer 1" is the base part, a board package with no README on main. Both are as the accepted design has them; neither is a defect of this round.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of its open pull request (4300cfd), heading "1.6 Reads, tests and recoverability" | yes: tests as finite multisets of reads, the order S ≤ T, and retiming of reads (used in LocalCore's cold scaling) | added this round (RT~1b/N01) |
| 0.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes: pull-back of reads along maps (the projections of ⊔ and Π), sums of tests, exact reads (ex(d, f) in read and proj) | added (pattern of RT~1b/N01) |
| 0.7 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads with their depths (Clamp) and ports (blocks of a joint at the ports of a mode) | added (pattern of RT~1b/N01) |
| 0.17 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, §1.5, which this package adds) | Layer 1 on main ends at 1.4; the unit is `additions/alternatives-for-convex-sets.md`, id 1.5 | yes: its first statement, with ι the nonempty set of trades and s the convex set of excess vectors | remark dropped (RT~1b/C02) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.2(b), depth of a fork | fork with no argument; fork with two arguments of depth 1; library definition | max over ∅ = 0, so depth(f) = 1 = depth of its children (the 0.2 Check); 1 + max(1, 1) = 2; OAI26lib `Fork.depth` = sup + 1, `depth_child` by `rfl` | agrees with every use: 0.7(a) "a fork is good likewise"; 2.6 precision(depth f) and precision(depth f − 1) ≥ argument precisions; 2.7 Route "a fork has depth at least 1" | definition added |
| 0.2 Check, off-by-one variant | precision(n) = M^(4n)/F (2.5) | precision(1)/precision(2) = M^(−4) | variant smaller by M^4, as written | sentence added |
| §1.5 first statement (unchanged) | route re-read | g_i ≥ 0 via a = (u + 1)/g_i < 0; Σ g_i = 0 forces f = 0 and 0 < u ≤ 0 | holds | none |
| §1.5 second statement | K = ∅; ι a point; K = {(0, 1)}; K = {(ε, ε)}; the route | ∅: uniform p works (ι nonempty); ι a point: K ⊆ (0, ∞), p = 1 gives x > 0; {(0, 1)}: needs p₂ > 0; {(ε, ε)}: uniform gives ε; route: 0 ∈ C gives v < 0, so u < 0; t·y ∈ C gives f ≥ 0 on C, so h_i = f(−e_i) ≥ 0; Σ h = 0 forces f = 0 and 0 < u < 0; p·x = −f(x)/Σh > −u/Σh > 0 | holds | bullet and route added |
| §1.5 Check, the segment | K = segment from (1, −1) to (−1, 2), x(t) = (1 − 2t, −1 + 3t) | x₁ ≤ 0 iff t ≥ 1/2; x₂ ≤ 0 iff t ≤ 1/3; p·x(0) = 2p₁ − 1, p·x(1) = 2 − 3p₁; p = (3/5, 2/5) gives 1/5 and 1/5; uniform gives 0 at t = 0 | positive exactly for 1/2 < p₁ < 2/3, as written | Check added |
| §1.5 Check, compactness | S = {x₁ > 0} ∪ {x₁ = 0, x₂ > 0} | convex (a segment from the open half-plane to the axis stays in it); at (0, 1) the value is 1 − a > 0 iff a < 1; at (1, x₂) the value a + (1 − a)x₂ is > 0 for all x₂ iff a = 1; p = (1, 0) gives x₁ ≥ 0 | no strictly positive p; the first statement still holds | Check added |
| §1.5 Check, empty ι, for K | ι = ∅ | the one point has every coordinate ≤ 0 vacuously, so K = ∅, and no p sums to 1 | as written | clause added |
| Summary guide, smoothing lemma | 3.9(c)(i), (ii) and the remark after (c) | (i) bounds marg(s) − Σ marg({i}) by K·#s(#s − 1)/N; (ii) bounds k·Σ_ρ marg − c(kρ); 3.9 calls these "nearly additive" and "nearly linear along a ray" | agrees | phrase added |
| Needs lines of 0.3, 0.4, 0.7 | PressureLawsAndTaggedPackets §1.6 at 4300cfd | defines ports, reads with depths, tests as multisets, pull-back, retiming, shifting, ≤ | each use is covered | citations added |
| `Suggested.lean` docstring | headline list vs README Summary | Summary: 5.17(e), 2.7(e), 5.17(d), 4.12(f), the four docstring headline bullets; 0.14(d) and 0.17(d) now "further results of Layer 0" | agrees | reworded |

## For the maintainer

- **One id, two planned adders.** ConvexAnalysisAndDuality §1.5 "Alternatives for convex sets" is also planned by the base part SimultaneousFeasibilityOfPrices (triage A1, design not yet accepted), with the same two statements. The unit here now carries both, so that roadmap can cite this section rather than add a second one. SimultaneousNearMinimizers' triage (G2) cites "statement (2)" of it, which is the unit's second bullet.
- **Needs line after the port.** Once the unit stands in ConvexAnalysisAndDuality, the Needs line of 0.17 can read `ConvexAnalysisAndDuality §1.5`, like the rest of the README.
- **Names.** No name another roadmap cites changed. No Lean name changed.
- **Ownership against open pull requests.** I rechecked it for the one new statement, the strict form. The triages above plan it in this same section; Mathlib (`geometric_hahn_banach_compact_closed` is the tool, not the statement) and Tau Ceti (`TauCeti/Geometry/Convex/Cone/Alternative.lean`, finite families only) do not state it.

## Beyond the filed text

- The strict, compact form in the unit for ConvexAnalysisAndDuality §1.5, with its route and two Checks (RT~1b/C01). The filed comparison names only the separation from the open negative orthant.
- An explicit definition of the depth of a fork in 0.2(b), and one sentence of Check. The filed text lists "forks and their depth" among the Part I objects.
- One clause in the Summary's layer guide stating the smoothing lemma.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | outcome |
| --- | --- | --- |
| "Owned elsewhere and not restated, in Part I" (§§1–3: tokens, forks and their depth; §§4–7: blocks, bundles, Prices, Cut, Clamp) | Layer 0, 0.2, 0.3, 0.4 and 0.7 | reworded: 0.2(b) now states the depth of a fork, as the filed "forks and their depth" names it; 0.3, 0.4 and 0.7 gain a Needs citation only |
| "Compared, not applied" paragraph (the separation of Part I §16, from the open negative orthant) | ConvexAnalysisAndDuality §1.5, first statement (this package's unit), cited from 0.17(d)(i) | same; the unit adds a second statement beside it (above) |
