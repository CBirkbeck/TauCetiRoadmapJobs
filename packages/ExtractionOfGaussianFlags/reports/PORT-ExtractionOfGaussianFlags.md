# PORT-ExtractionOfGaussianFlags

Branch `roadmap/extraction-of-gaussian-flags`, head `3e066a805ae586ebfc7ca1c83fcf6dd44f6edbe7` (`3e066a8`), one commit on top of `a5a6e69` (the supplier additions StandardDistributions §1.13 and StochasticOrders §4.6, applied by the worker). The commit adds `TauCetiRoadmap/ExtractionOfGaussianFlags/{README.md,Suggested.lean,metadata.toml}` and changes nothing outside that folder.

## Build

`lake build TauCetiRoadmap.ExtractionOfGaussianFlags.Suggested`:

    Build completed successfully (6488 jobs).

6 warnings, all `declaration uses 'sorry'` (lines 68, 75, 83, 91, 95, 103: the six theorems); no other message.

## Gate

    gate ExtractionOfGaussianFlags: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

(Before the commit, the only failure was `dirty=1`, the files not yet committed.)

## Draft pull request body

This roadmap serves three arithmetic results that the formal proofs of a machine-written source collection (the OpenAI Math Release preprints and their Lean library) reach from named inputs. They are: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those proofs reach it through VerticalFluxReduction, which applies its extraction theorem for Gaussian flags, and RestrictionToSynchronizedIntervals, which applies its stackable test; ExtractionOfGaussianFlagsPartII to ExtractionOfGaussianFlagsPartVI prove the extraction theorem. This first part is the contract of the six-part roadmap. It works in the hyperreal universe of the HyperfiniteLengthCategories family and states both results with all their definitions and constants: bands and vertical arrows between length categories at two scales, stacks, recipients, equipment and the absence of a port, ray certificates (legal families of flags whose lane-averaged squared hinges match those of a centred Gaussian) and outputs, the two halves of the extraction theorem, and templates, concerts and reading. It proves the stackable test: flags are rounded onto a fixed grid and read as tables of cuts, the certificate clauses are tested by a subadditive penalty, and the certificate is read back from intersection lengths. It also builds the calculus of powers and matrices of maps over hyperfinite index types and the Gaussian hinge moments with their hyperreal transfers. Two general sections are added to suppliers: hinge moments of a real random variable (StandardDistributions §1.13), and the determination of a law on the line by its stop-loss transforms of one degree n ≥ 1 (StochasticOrders §4.6, with its Lean signature). `Suggested.lean` states the one headline that is statable at the pins, the real Gaussian hinge moments on Mathlib's `gaussianReal`. Its docstring says that the extraction theorem and the stackable test need carriers (scales, residue fields, length categories, flags) that neither pinned library has.

## Dependencies still in pull requests

- SamplingFromExpandingNets (open pull request; §§1.1 and 1.6 read at its head).
- GlobalAndLocalRegisters (open pull request; §4.11 read at its head).
- MetricPoincareInequalities (open pull request; §1.1 is compared at 2.5 only, and is listed under the supplier contracts).

The HyperfiniteLengthCategories family (HyperfiniteLengthCategories and its Parts II, III, IV and VI) is cited throughout. It is earlier in the merge order, but it is neither on main nor an open pull request: it exists only as accepted designs on the board. I read every heading cited in the Conventions against those designs, and the section check reads their citations without a finding. The family has to reach the roadmap repository before or with this pull request. StandardDistributions and StochasticOrders are on main, and their new sections are in this branch.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the required form: one module docstring, six headline theorems of 1.2(d) on two definitions with real bodies, no sorry'd data, no `set_option`, and one Mathlib import. It is kept. The only change is to the module docstring: in the description of 1.2(c), "`a/b` infinite" became "`a/b` positive and infinite", to match the hypothesis a ≥ 0 of 1.2(c) and the docstring of `gaussTail_neg_le`.

`#min_imports` (appended temporarily, then removed) printed "Imports are minimal" for `public import Mathlib.Probability.Distributions.Gaussian.Real`. `#check @name` for all eight declarations was elaborated in one pass. Each type matches its clause of 1.2(d): the bounds; the two Lipschitz estimates; homogeneity with `0 ≤ t` as a binder; the exponential bound; the values at a = 0, with `|σ|`; and the scaled bound with `0 < b` and every real a. The file has no `variable` block, so no binder can be lost. Nothing changed after the comparison. The same pass checked the Mathlib names the README and the supplier units use (`gaussianReal`, `integral_id_gaussianReal`, `variance_id_gaussianReal`, `gaussianReal_map_neg`, `mgf_gaussianReal`, `Real.add_one_le_exp`, `Fintype.sum_sum_type`, `Finset.sum_sigma`, `Finite.exists_max`, `MeasureTheory.eLpNorm_add_le`, `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le`). I grepped the following at the pins:
- the biproduct names in `Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean`;
- `hasDerivAt_integral_of_dominated_loc_of_deriv_le` in `Mathlib/Analysis/Calculus/ParametricIntegral.lean`;
- `TauCeti.Probability.integral_abs_gaussianReal` in `TauCeti/Probability/Distributions/Gaussian/Moments.lean` (`∫ x, |x| ∂gaussianReal 0 v = √(2 * v / π)`);
- `TauCeti.IsSubmodular` in `TauCeti/Order/Lattice/Submodular.lean` (`∀ a b, f (a ⊔ b) + f (a ⊓ b) ≤ f a + f b`).

## Changes to the README (review remarks and port)

The package README was already in the required order: Summary, Conventions, Layers 1–3, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved. The accepted review (REV-PKG, 0 findings) left three small corrections and three format notes:

- **C01** (third Check of 2.3, "alone"): already resolved in the package text ("fails, for instance at (a, b)"). No change.
- **C02** (contract line for HyperfiniteLengthCategoriesPartIII §2.7): applied. I read the design. Its §2.7 is "Detection, length, rank–nullity and modularity for zones", and the leakage laws are in §2.8. The line now says what §2.7 states and this roadmap uses: the leakage D(U, V) = dim U − dim(U ⊓ V), D = 0 exactly when U ≤ V, and the modular identity for dim.
- **C03** (HyperfiniteLengthCategoriesPartIII §§1.1 and 2.22): already in the Dependencies and the contracts. No change.
- **N01** (*Needs:* lines for the supplier sections): applied. Now that the units are in their suppliers, the *Needs:* line of 1.2 cites StandardDistributions §1.13 and that of 2.6 cites StochasticOrders §4.6 (for the Remark). The Conventions bullet "Needs lines and Dependencies" now says that these are cited directly. The HyperfiniteLengthCategories family keeps the family's convention (signed lists in each layer's Dependencies, pointed to from the *Needs:* line), because the family has no content pull request yet. ExtractionOfGaussianFlagsPartII uses the same convention at its head.
- **N02** (eleven words shared with OAI26TSF in the Comparison of 2.8): applied. It now reads "some interval whose flux is at least d^(−C) for a standard C".
- **N03** (second Check of 2.9 uses dim V > 0): applied. The Check now says "for dim V > 0 (as reading asks)" and adds the case dim V = 0 under the convention x/0 = 0.

Other port edits:

- **Exact ids for the later parts.** These sentences cited sections by a label the headings do not carry ("the section the family cites as §N of …"). They now give the id the heading carries: the Comparison of 2.5, the Comparison of 2.7, the Status of 2.8 and the Downstream consumers. The ids are ExtractionOfGaussianFlagsPartII §§2.7(b), 3.11(b) and 5.26(c) (at its open head), ExtractionOfGaussianFlagsPartIII §2.17(c), ExtractionOfGaussianFlagsPartIV §§5.19(b) and 6.20, and ExtractionOfGaussianFlagsPartVI §§5.16(c) and 5.17. For Parts III, IV and VI I read the board designs: the raw cube theorem, Produces, the first half, the second half and the extraction theorem stand at those ids. These are citations of consumers in prose, never on a *Needs:* line, and the dependency check reports no problem.
- **Summary.** "The source collection's formal proofs" became "the formal proofs of a machine-written source collection", so that a cold reader knows what the collection is. The extraction-theorem bullet now says that the certificate is for the given index set and menu. The stackable-test bullet now says that the certificate is at accuracy precision. Both now state exactly what 2.6(b) and 2.9(b), (d) say. No claim was added.
- **Scope and ownership.** One paragraph records a kept variant: the first clause of 1.2(d) is the case of StandardDistributions §1.13 for X of law γ at p = 1 and 2, written for this roadmap's functions owe and tail. See "Unresolved" below.

## Supplier replacements and duplication removals

- Supplier replacements: the two *Needs:* citations above, from the layer and subject to StandardDistributions §1.13 and StochasticOrders §4.6. The supplier contracts already listed both sections. Everything else that the package cites from the library (`TauCeti.Probability.integral_abs_gaussianReal` for StandardDistributions §1.10, Mathlib's Gaussian mean, variance and symmetry) was already cited and not restated.
- Duplication sweep, by object, on main and at the heads of the open roadmap pull requests (`roadmaps grep`): "ray certificate", "stackable test", "located cube", "hinge moment", "stop-loss transform(s) of (higher) degree", "concert", "repetition type / Reps(k)" have no match outside this roadmap. "flag transfer" and "Gaussian flags" match only ExtractionOfGaussianFlagsPartII, a consumer that cites this roadmap. The "vertical arrow" matches on main are vertical arrows of double categories and of commutative diagrams (MatesDoubleCategories, CrystallineCohomology and others), a different object. "hinge" matches on main are unrelated words. The Lean names `gaussOwe`, `gaussTail`, `gaussHinge_*` occur in no other roadmap. Loogle and LeanSearch (library-matches) give no library statement of any of the six theorems. The matrix calculus of 1.1 is only compared with Mathlib's `biproduct.matrix`, which needs finite index types. The overlap report lists no other pull request that changes this roadmap, no dropped id and no shared new id.
- Removals: none.

## Unresolved

- **1.2(d) and StandardDistributions §1.13.** The Gaussian paragraph of the new StandardDistributions §1.13 states h_1 ≤ h_2 ≤ |σ| + |a|, the 1-Lipschitz bounds and h_2 ≤ e^(a + σ²) for X standard Gaussian. The general part of that section states h_p ≥ 0, h_p(0, a) = max(a, 0) and homogeneity. The first clause of 1.2(d), and with it `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussHinge_homogeneous` and `gaussTail_le_exp`, is that instance under this roadmap's names. I kept these statements:
  - the accepted design planned exactly this split (general section in the supplier, Gaussian real form stated in this roadmap's Lean file);
  - the package review accepted it as the statable form of the third headline;
  - owe and tail are this roadmap's own objects, which 1.2(a)–(c) transfer and the whole roadmap uses through htail.

  I recorded the instance as a kept variant under Scope and ownership. A stricter reading of "cite the supplier and delete the restatement" would delete those four theorems and the first clause of 1.2(d), and cite §1.13. That would leave `gaussHinge_zero_right` and `gaussTail_neg_le` as the whole Lean file. A human reviewer may prefer that.
- **The HyperfiniteLengthCategories family is not yet in the roadmap repository** (board designs only). `roadmaps resolve` lists its citations as "found nowhere". It also lists ExtractionOfGaussianFlagsPartIII §2.17, ExtractionOfGaussianFlagsPartIV §5.19 and ExtractionOfGaussianFlagsPartVI §5.16, which are board designs, and StochasticOrders §4.6, which is this branch's addition and not yet on main. Each of these was checked by hand and exists where stated.
- **Summary length.** The opening overview is about 670 words, above the guide of about 500 for a long roadmap. It states the extraction theorem and the stackable test with their full hypotheses. I did not shorten it, because that would cost hypotheses or the definition of a ray certificate.
- ZerosOfEllipticLFunctions stands earlier in the merge order than this roadmap, although it is one of the end goals. It is named only in the Summary and in Downstream consumers, never on a *Needs:* line, so no edge arises.

## Checks run

Dependency check:

    depcheck: 159 roadmaps, 834 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at e7d3cee); SamplingFromExpandingNets (#9158 at 095dbb5)
    sections: 0 finding(s) against 6ec999dcf20b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Supplier citations of the changed *Needs:* lines:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | StandardDistributions §1.13 | yes, in this branch (`### 1.13 Hinge moments of a real random variable`) | yes | the Gaussian paragraph gives h_1 ≤ h_2 ≤ \|σ\| + \|a\|, the 1-Lipschitz bounds, h_2 ≤ e^(a + σ²); the general clauses give h_p(0, a) = max(a, 0) and homogeneity: the first clause of 1.2(d) |
| 2.6 | StochasticOrders §4.6 | yes, in this branch (`### 4.6 Determination by stop-loss transforms of higher degree`) | yes | used at n = 2 in the Remark; hypotheses n ≥ 1 and finite n-th moments |

Ownership against open pull requests was checked with the tools over all 535 open roadmap pull requests (the 161 of the list with checkouts, through `roadmaps grep` and `overlaps`).

## Adversarial mathematics pass

I recomputed the statements of the Lean file, the two supplier units this roadmap rests on, and every Check this port touched. The package's pass and the review's pass (REV-PKG) cover the unchanged statements of Layers 2–3; I re-read them and recomputed the sample below. Values: φ(1) = 0.241971, Φ̄(1) = 0.158655, 1/√(2π) = 0.398942, log 2 = 0.693147. I computed the Gaussian integrals by quadrature.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `gaussHinge_bounds` | (σ, a) = (1, 0), (0, 2), (0, −2), (−2, 0), (1, −1), (3, 0) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; 2 ≤ 2 ≤ 2 (equality); 0 ≤ 0 ≤ 2; 0.79788 ≤ 1.41421 ≤ 2; 0.08332 ≤ 0.27448 ≤ 2; 1.19683 ≤ 2.12132 ≤ 3 | true | none |
| `gaussHinge_lipschitz` | (1, −1) against (1, 0); (2, 1) against (−1, 0.5) | tail: 0.43263 ≤ 1, owe: 0.31563 ≤ 1; tail: 1.01998 ≤ 3.5, owe: 0.69780 ≤ 3.5 | true | none |
| `gaussHinge_homogeneous` | t = 3 at (1, −1); t = 0; t = −1 at (1, 0) | tail(3, −3) = 0.82344 = 3·0.27448; owe(3, −3) = 0.24995 = 3·0.08332; t = 0: 0 = 0; t = −1: 0.70711 ≠ −0.70711 | true for t ≥ 0, a binder | none |
| `gaussTail_le_exp` | (1, 0), (0, −2), (1, −1), (3, 0), (1, −5) | 0.70711 ≤ 2.71828; 0 ≤ 0.13534; 0.27448 ≤ 1; 2.12132 ≤ 8103.1; tail(1, −5)² = 26·Φ̄(5) − 5φ(5) ≈ 2.1·10⁻⁸, so 1.45·10⁻⁴ ≤ e⁻⁴ = 0.0183 | true | none |
| `gaussHinge_zero_right` | σ = 1, −2, 0.5 | owe: 0.39894, 0.79788, 0.19947 = \|σ\|/√(2π); tail²: 0.5, 2, 0.125 = σ²/2; with σ/√(2π) in place of \|σ\| the value at σ = −2 would be −0.79788 < 0 | true; the absolute value is needed | none |
| `gaussTail_neg_le` | (σ, a, b) = (1, 1, 1), (1, 0, 1), (1, −1, 1), (0.3, −2, 3), (2, −1, 0.5), (0, −1, 1), (1, 10, 0.5) | 0.27448 ≤ 1; 0.70711 ≤ 2.71828; 1.38732 ≤ 7.38906; 2.02237 ≤ 5.90190; 2.03996 ≤ 3.28·10⁷; 1 ≤ 2.71828; tail(1, −10) ≈ 10⁻¹² ≤ 5.6·10⁻⁸ | true for every real a | none |
| definitions `gaussOwe`, `gaussTail` | wrong models: no square root; variance 2 | without the root s(2, 0) = 2 ≠ 2·s(1, 0) = 1, excluded by homogeneity; with N(0, 2), tail(1, 0) = 1 ≠ 1/√2, excluded by `gaussHinge_zero_right` | pinned by the stated laws | none |
| 1.2(c) route | x = −a/b + (σ/b)², −x positive infinite | e^x(1 − x) ≤ e^x·e^(−x) = 1 by y + 1 ≤ e^y at y = −x, so e^x ≤ 1/(1 − x), infinitesimal; σ = b = a gives b·0.27448, not ≺ b | b ≺ a needed and stated | none |
| 1.2 Check "a computed tail" | tail(1, −1)² = 2Φ̄(1) − φ(1) | 0.317311 − 0.241971 = 0.075340; √ = 0.27448 (quadrature 0.27448) | as printed | none |
| StandardDistributions §1.13 (Gaussian clause) | ‖X‖₁, ‖X‖₂, E e^(2σX) for X ~ N(0, 1) | √(2/π) = 0.79788 ≤ 1; 1; e^(2σ²), so h_2 ≤ e^a·e^(σ²) = e^(a + σ²) | the first clause of 1.2(d) follows | none |
| StochasticOrders §4.6 | N(0, 1) against Rademacher at t = 0 and 1; n = 0 | degree 2 at t = 0: 1/2 and 1/2; at t = 1: (1 + 1)Φ̄(1) − φ(1) = 0.07534 against 0; for n = 0 both sides are 1 for every pair of laws | true for n ≥ 1, a hypothesis (`hn : 1 ≤ n`) | none |
| 2.9 Check, forwarding at receipt (N03) | dim V = 0, dim W = 1, x(i) = ⊤ | right side val(dim V/dim V) = 0 by x/0 = 0, so dim y(i) = 0 ≠ dim W | the clause on ⊤ needs dim V > 0, as reading asks | Check reworded |
| 2.6 Checks | I = {1, 2}, v = (1, 0), w = (0, 1); I = {1}; F ≡ 0 at v = 1_{i}, a = 0 | √(2 log 2) = 1.17741; √(log 2) = 0.83255; htail(√(log 2), 0)² = (log 2)/2 = 0.34657 against 0 | as printed | none |
| Constants, the order | (C1)–(C3) at the indices | 100 < 502900000 < 503000000 < 509999900; Slack_600000000 exceeds every power of Q_509999999 ≥ Q_509999900; Slack_0 = Q_510000000 exceeds every power of Slack_600000000 | locPrice < precision < accuracy < locTier < receipt < ledgerD | none |
| 2.3 Check, identity arrow | slack(a) = dim a.hi − dim a.lo | slack(a ⊓ b) + slack(a ⊔ b) = (dim a.hi + dim b.hi) − (dim a.lo + dim b.lo) by modularity; width bound for (u, u) ≤ (w, w): dim w − dim u = D(w, u) | a band, width bound with equality | none |
| 2.7 Check, apart and bad | three lines of a plane | apart(ℓ₁, ℓ₂) = 0 + 2 − 2 = 0; apart(ℓ₁, ℓ₁) = 1 + 2 − 1 = 2; bad(…, ⊤) = 2 − 2 = 0; bad(…, ⊥) = 2 − 1 = 1 | as printed | none |
| 3.10(d) | mesh(0, 1, 3/10), mesh(0, 1/5, 3/10), a = b | n = 4, width 0.25 ∈ [0.15, 0.3], 5 ≤ 5.33 points; n = 1, width 0.2 ∈ [0.15, 0.3]; n = max(0, 1) = 1, grain {a} | as printed | none |
| 3.12 Check, queue | \|I\| = 2, m = {1} | 2 elements ≤ 1 + 2² = 5 ≤ 2e⁴ = 109.2 | as printed | none |
| 3.13(a) Check | X = c(S), Y = c(−S), a = S, shifts ±Δ, b = S + Δ | (3S + 3Δ)² − (3S)² = 18SΔ + 9Δ² ≤ 27SΔ ≤ 40SΔ; at S = Δ = 1: 27 | as printed | none |
| 3.14(a) Check | constant flags x, y in dimension 1 | portion 1 at the tile (x, y) only; hear(off, c) = max(x − y + c, 0)², hear(on) = (x − y)² | as printed | none |

## Filed text

| Filed section | In the roadmap | Result |
| --- | --- | --- |
| §1 Powers, unions, repetitions, matrices of maps | 1.1 | corrected: F02 (REV-DESIGN-ExtractionOfGaussianFlags~2). Filed: "Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f"; carried: "if every k(i) is G-moderate, Σ_p f(index p) = Σ_i res(k(i))·f(i) for legal f : I → R_G". The rest reworded |
| §2 Gaussian hinges at a scale | 1.2(a)–(c), with (d) added; the filer's addition as StandardDistributions §1.13 | reworded; the addition the filer placed "to StandardDistributions §1.10" stands as a new section at the end of that layer, StandardDistributions §1.13, which the *Needs:* line of 1.2 now cites by that id |
| §3 Bands, vertical arrows, windows | 2.3 | reworded; (d) added |
| §4 Stacks | 2.4 | reworded |
| §5 Recipients, equipment, failed expansion | 2.5 | reworded; the citation of Part II §7(b) now reads ExtractionOfGaussianFlagsPartII §2.7(b), the id that part's heading carries |
| §6 Ray certificates and outputs | 2.6; the filer's addition as StochasticOrders §4.6 | reworded; the addition the filer placed "to StochasticOrders §4.1" stands as a new section at the end of that layer, StochasticOrders §4.6, which the *Needs:* line of 2.6 now cites by that id |
| §7 The statements of the two halves | 2.7 | reworded; the citations of Part II §§11, 26(c), Part III §17(c) and Part IV §§19(b), 20 now read ExtractionOfGaussianFlagsPartII §§3.11(b), 5.26(c), ExtractionOfGaussianFlagsPartIII §2.17(c) and ExtractionOfGaussianFlagsPartIV §§5.19(b), 6.20 |
| §8 The extraction theorem | 2.8 | same statement; status "stated here", proved in the collection's Lean development; Part IV §20, Part VI §16(c) and §17 now read ExtractionOfGaussianFlagsPartIV §6.20, ExtractionOfGaussianFlagsPartVI §§5.16(c) and 5.17 |
| §9 Templates, concerts, the stackable test | 2.9 | reworded |
| §10 Flags on a grain | 3.10 | reworded; the route's "HLC-IV §5(c)" is HyperfiniteLengthCategoriesPartIV §2.5(f), a slip corrected at the design stage |
| §11 Grids, keys, transcription | 3.11 | reworded |
| §12 Auditions, penalty, stacking | 3.12 | reworded |
| §13 Perturbation and the lift | 3.13 | reworded |
| §14 Reading back; the stackable test proved | 3.14 | reworded; the headline proved, T1 |

The statuses are carried as filed (T1, definitions, "stated here" for §8, "proved in the collection's Lean development"). The end goal of the filed "Why it matters" opens the Summary in its first two sentences: zeros on Re s = 1, rank equal to the order of vanishing and finite Ш, reached through VerticalFluxReduction and RestrictionToSynchronizedIntervals. The filed constants paragraph is in the Conventions.

## Beyond the filed text

- 1.2(d): the real form of 1.2(a) (the Gaussian case of StandardDistributions §1.13, kept as a variant), the values at a = 0 and the scaled exponential bound for every real a; the six Lean statements with the definitions `gaussOwe`, `gaussTail`.
- 2.3(d) (tight sectors form a sublattice), the Checks, and the witness of the order of the scales.
- The supplier units: the Checks and the second route of StochasticOrders §4.6, its Lean declaration, and the Checks of StandardDistributions §1.13.
- In this port: the exact ids of the later parts (Comparison of 2.5 and 2.7, Status of 2.8, Downstream consumers), read from the open head of ExtractionOfGaussianFlagsPartII and the board designs of Parts III, IV and VI; the case dim V = 0 in the second Check of 2.9; the clause "for that index set and menu" in the Summary.

## Doubts about the filed text

- None about the mathematics. The filed "HLC-IV §5(c)" in the route of §10 was a plain slip (the levelwise comparison is clause (f) of HyperfiniteLengthCategoriesPartIV §2.5), corrected at the design stage.
- The status "proved in the collection's Lean development" rests on reading, not on a build. In this port I opened two files of the named development at commit 25d68c0. `lean/OAI/NumberTheory/EllipticRank/XTR/Main.lean` has `solver` with the closed term `fun n h => (h.fields n).output` and no `sorry`. `lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean` defines `owe` and `tail` exactly as `gaussOwe` and `gaussTail`, has `owe_le_tail`, `tail_le`, `tail_lip`, `tail_scale` (with `0 ≤ t`) and `tail_exp` with the statements of 1.2(d), and no `sorry`. The package review read the other files. Nothing was compiled, so whether the closed terms type-check is not verified here. The status stays as filed.


Pull request: #9330 (roadmap/extraction-of-gaussian-flags at 3e066a8)
