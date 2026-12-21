# Review of LogVolumesOfLabelledMatricesAndTheirModels (pull request #7653 at 384ed7d)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the nine lines changed since `fe3a7a7` found no false, unsupported or unowned statement. The four small corrections of the previous review are repaired, and the one sentence of mathematics the repair adds (the weight as n_v times the step of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1) was recomputed and holds. The title and the description agree with this head. There are no small corrections and two format notes, neither blocking; the scope rests on a maintainers' decision, and one licence fact is left for the human reviewers.

## N01 — The *Needs:* line of 3.1 still omits EntropyProfilesAndGaussianModels §4.4

3.1(a) concludes that every coefficient path g·x_ξ is a finitely supported filtration; that renamings preserve finite support is §4.4 there, which the line (line 321) does not list. The clause also follows from the listed §§2.1, 2.2 and 4.1, so nothing is unowned; naming §4.4 saves the rederivation.

## N02 — "that formula multiplied by n_v" means its logarithm

In the new line on EffectiveCountsOfNumberFieldsAndClassGroupTorsion in the Scope section (line 878), the formula just quoted is |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), while the first clause of 5.4(a) is n_v·log|z|_v = −w_𝔭·ord_𝔭(z). Would "the logarithm of that formula multiplied by n_v" do?

## Previous findings

The previous review, of `fe3a7a7`, had no finding; its small corrections and its format note are accounted for here.

- C01 — repaired: "Filtrations, and so coefficient paths (3.1(a)), are increasing: their levels become coarser as the level t grows, from ⊥ to ⊤."
- C02 — repaired: "EffectiveCountsOfNumberFieldsAndClassGroupTorsion (§2.1 there) takes the same order ord_𝔭 … The weight here is w_𝔭 = n_v·step_𝔭, with n_v of 5.4" (wording: N02).
- C03 — repaired: "PrimePowerFiltrationSystems is planned to work with uniform variables on the mixed alphabet"; the description's summary block now says "is planned to use uniform variables".
- C04 — repaired: the Summary opens "LogVolumesOfLabelledMatricesAndTheirModelsPartII builds, on the realisation of a convex log volume by lattices (the last headline below), the lattice system at a place of that log volume and the steps of its labels."
- N01 — not repaired: the *Needs:* line of 3.1 lists "EntropyProfilesAndGaussianModels §§1.2, 1.3, 2.1, 2.2, 4.1, 4.2 and 4.5" (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope, w_𝔭 = n_v·step_𝔭 (cites 5.3, 5.4) | ℚ at 2; ℚ(i) at (1 + i), e = 2, f = 1; ℚ(i) at (3), e = 1, f = 2; ℚ(√−5) at a prime above 3, e = f = 1 | log 2 = 1·log 2; (log 2)/2 = 1·(log 2)/2; (log 9)/2 = 1·log 3; (log 3)/2 = (1/2)·log 3; in general (e·f/d)·(log p)/e = f·log p/d = log N𝔭/d | true | none |
| Scope, first clause of 5.4(a) from the step formula | z = 1 + i at (1 + i); z = 3 at (3) of ℚ(i) | n_v·log 2^(−1/2) = −(log 2)/2 = −w_𝔭·1; 1·log(1/3) = −log 3 = −w_𝔭·1 | true after taking logarithms | N02 |
| Conventions, filtrations and coefficient paths are increasing | EntropyProfilesAndGaussianModels §4.1 (i), (iv), (v); x_ξ for ξ = 1_n at t = −1, 1/2, 2 | conditions read at the supplier's head; levels ⊥, π_({n}), ⊤ | true; an arbitrary path need not be increasing, and the sentence no longer says so | none |
| Summary, first sentence | LogVolumesOfLabelledMatricesAndTheirModelsPartII at its open head: Summary, Layers 10 and 13 | lattice system at a place of a realisation (10.2), steps of labels (13.1), built on (C, U, Φ) of Layer 8 | true | none |
| Downstream consumers, PrimePowerFiltrationSystems | main, the open roadmap pull requests, the merge order | no folder of that name in any; EntropyProfilesAndGaussianModels also writes "planned to use" | "is planned" is right | none |

The rows for the statements the diff does not touch stand as in the previous review, of `fe3a7a7`.

- Source locators: none in the changed passages; the diff adds no source and no locator.
- Library and supplier text opened: EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 on main (order as `Valuation.ord`, step (log p)/e(𝔭 | p), the formula at a prime, the absolute value extending that of ℚ_p); EntropyProfilesAndGaussianModels §4.1 at its open head; this README's 5.3 (w_𝔭 = log N𝔭/d) and 5.4 (n_v = [K_v : ℚ_p]/d).
- Automatic checks: all passed at this head, none set aside. Dependency check: `depcheck: 65 roadmaps, 232 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, the four suppliers not on main read at the heads of the pull requests that add them. No path outside the folder changes; no fingerprint changes.
- Elaboration: `Suggested.lean` (unchanged since `fe3a7a7`) elaborates, nine `sorry` warnings and nothing else.
- Title and description against this head: the description says it adds a roadmap (true: 1533 added lines, no folder on main), names the three headline groups as the README has them, the consumer LogVolumesOfLabelledMatricesAndTheirModelsPartII, the planned PrimePowerFiltrationSystems, and the four open suppliers, which are those the section check reads; its summary block opens "Why Tau Ceti wants it" with Part II, as the README's Summary now does. No sentence contradicts the head.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Paths | EntropyProfilesAndGaussianModels §§4.1, 4.2, 4.7 and 5.4 | yes | yes | §4.1 (i), (iv), (v) for the changed sentence |
| Scope, Neighbours | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes (main) | yes | a neighbour, no statement taken; not a *Needs:* citation |

Overlap check: read LogVolumesOfLabelledMatricesAndTheirModelsPartII, EntropyProfilesAndGaussianModels (open) and EffectiveCountsOfNumberFieldsAndClassGroupTorsion (main), the roadmaps the change bears on; the third list is empty. Shared: the order at a prime of a number field, the library's `Valuation.ord` in both this roadmap and EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1; that roadmap owns the step and this one the weight, and the Scope section now states the relation.

Source independence: changed passages only; 4 passages compared with 1 source (the Summary's first sentence, the Conventions sentence on filtrations, the consumer line, the Scope line on EffectiveCountsOfNumberFieldsAndClassGroupTorsion), none shared: none has a counterpart in LSABC26; largest share LSABC26, 30 of 30 section locators, as before; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the objects are those of the Gaussian-model step of LSABC26 (Sernau with Claude, 2026, a rewriting of the Lean proofs of Alpöge et al.) towards abc and related statements; 5.4 is the product formula with the house bound of Liouville's inequality. Rests on LSABC26's file headers, which I read, and the README's Sources convention.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"), which the maintainers have applied to this pull request, meets the tests of published mathematics, personal mathematics and importance and fit for LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: mathematics (counting probability, convexity, number fields). No cited author or owner matches CBirkbeck.

## Filed text

Filed text: none found.

## Not verifiable

- none in the changed passages. The two items of the previous review (LSABC26 files cited in 5.1 and 5.2) are untouched and stand as reported there.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` state the same mathematics as declarations of LSABC26 (for example its `ConvexLogVolume`, `Symmetry`, `siteVariance`, `HasOrderGE`), under other names and binders; the manifest records that repository as Apache-2.0, machine-written and unrefereed.
