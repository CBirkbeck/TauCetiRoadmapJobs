# Review of RenyiDivergenceAndPrivacy (pull request #9623 at 151dbbc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 111 changed lines since `6e43f96`. Accepted: no findings, small corrections or format notes. The all-set probability bounds, composition and Gaussian mechanisms at nonnegative orders, revised citations, supplier contracts, fingerprints and Lean signatures were checked. The unchanged Statlib code comparison and licence claim could not be independently rechecked and remain for a human.

## Verified sound

Here `B = Ber(1/2)`, `C = Ber(1/4)`. For the nonmeasurable-set tests, the measurable atoms are `{0,1}` and `{2,3}`, with respective masses `(1/2,1/2)` for `P` and `(1/4,3/4)` for `Q`; `A = {0}`. Thus `P(A) = 1/2`, `Q(A) = 1/4` are outer measures.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Hellinger integral | `B,C`, orders `1/2,2` | `0.965925826 = √(1/8)+√(3/8)`; `1.333333333 = 4/3` | consistent | none |
| 1.2 definition and values | `B,C`, orders `0,1/2,1,2` | `0,0.069336464,0.143841036,0.287682072`; formula and branches agree | consistent | definition unchanged |
| 1.2 marked sanity checks | `renyiDiv_one`, `renyiDiv_zero` | Both close with `simp [renyiDiv]`; values on `B,C` are `0.143841036,0` | earlier C01 repaired | none |
| 1.2 scaling | `2B,3C`, orders `0,1,2` | Normalizations give `0,0.143841036,0.287682072` on both sides | consistent | none |
| 1.2 replacement of bare formula | `B,C`, order `1` | Pinned bare formula `0`; replacement `KL = 0.143841036` | replacement required as stated | none |
| 1.2 infinite values | `B,δ₀`, orders `1,2` | `D₁ = D₂ = ∞`; second point has positive `P` and zero `Q` mass | revised locators support both orders | none |
| 1.3 positivity | `B,B` and `B,C`, order `1`; order `0` control | `0 ↔ B=B`; `0.143841036 ≠ 0 ↔ B≠C`; `D₀(B,C)=0` | positive-order hypothesis needed | none |
| 1.3 singularity criterion | `δ₀,δ₁`; `B,δ₀`, orders `0,1/2` | Singular pair: `∞,∞`; nonsingular pair: `0,log 2` | both directions consistent | none |
| 1.4 Gaussian formula | Means `0,1`, variance `1`, orders `0,1/2,1,2` | Both sides `0,1/4,1/2,1`; variance-zero distinct means give `∞ ≠ 0` | common variance hypothesis retained | none |
| 2.1 left limit | `B,C`; `B,δ₀` | `D₀.₉₉₉₉₉₉=0.143840885 → KL=0.143841036`; singular-limit values `6.238325,68.621571,692.454033 → ∞` | consistent | none |
| 2.1 right limit | `B,C`; Laplace density `exp(-2|x|)` against `N(0,1)` | `0.143841187 → 0.143841036`; Laplace pair: right limit `∞`, KL `0.168938533` | finiteness alternative needed | none |
| 2.2 monotonicity | `B,C`, orders `0,1/2,1,2,3` | `0 ≤ 0.069336464 ≤ 0.143841036 ≤ 0.287682072 ≤ 0.399253848` | consistent | none |
| 3.1 data processing | Merge both points of `B,C`; identity kernel | Merging: `0 ≤ 0.287682072`; identity: `0.287682072 = 0.287682072` at order `2` | Theorem 9 covers extended orders | none |
| 3.2 products | `B⊗B,C⊗C`, orders `0,1/2,1,2` | Both sides `0,0.138672928,0.287682072,0.575364145`; empty product `0=0` | consistent | none |
| 3.3 chain bound | Uniform first marginal; equal kernels at first point, `B,C` at second | Orders `0,1/2,1,2`: `0≤0; .034367776≤.069336464; .071920518≤.143841036; .154150680≤.287682072` | consistent | none |
| 4.1 probability preservation | Nonmeasurable `A`, `α=2` | `1/2 ≤ √((4/3)(1/4)) = 0.577350269` | outer-measure extension holds | none |
| 4.1 measurable hull route | `A={0}`, hull `{0,1}` | `Q(A)=Q(hull)=1/4`; `P(A)=P(hull)=1/2` | general extension also proved in Lean | none |
| 4.1 conversion | Same `A`, `ρ=log(4/3)`, `δ=1/2,1,2` | `1/2 ≤ 7/6,4/3,13/6`; at excluded `δ=0`, `1/2>1/3` | all-set statement and boundary retained | none |
| 4.1 maximum bound | Same `A`, `δ=1/2,2` | `1/2 ≤ max(2/3,1/2)=2/3`; `1/2 ≤ max(1/6,2)=2` | unchanged stronger bound remains true | none |
| 4.2 privacy and conversion | One adjacent pair with laws `B,C`; constant and identity releases | `D₂=.287682072≤ρ`; conversion `1/2≤7/6`; constant `0≤0`, distinct Diracs `∞>ε` | definition and changed consequence agree | none |
| 4.3 adaptive composition | Two Gaussian releases, unit variance and sensitivity | Orders `0,1/2,1,2`: joint divergence `0,.5,1,2` equals summed budgets | extension includes both endpoints | none |
| 4.3 finite iteration | Three releases comparing a point mass with a uniform bit; `k=0,1,3` | All tested orders: `0=0`, `log 2=log 2`, `log 8=3 log 2=2.079441542` | finite spaces satisfy countability | none |
| 4.4 Gaussian mechanism | `d=2`, displacement `(1,2)`, variance `2`, `Δ²=5` | Orders `0,1/2,1,2`: divergence and budget `0,.625,1.25,2.5` | extension holds | none |
| 4.4 degenerate parameters | `d=0,Δ=0`; `d=0,Δ=1,α=1,v=1`; excluded `v=0` | `0=0`; `0≤1/2`; distinct noiseless releases `∞>0` | hypotheses and empty dimension handled | none |
| Added KL zero criterion | Finite measures `2δ₀,δ₀`; equal pair | `2 log 2−1=.386294361>0`; equal pair `0=0` | supplier has exact criterion | none |
| Added KL composition-product identity | `μ=2δ₀,ν=δ₀`, constant kernels `B,C` | `KL(joints)=.673976434=.386294361+.287682072` | mass correction retained | none |
| Added integral chain rule | Same measures and kernels | `.673976434=.386294361+2(.143841036)` | conditional integral weighted by `μ` | none |
| Added KL product formula | `μ=2δ₀,ν=δ₀,μ'=3B,ν'=3C` | `2.021929301=3(.386294361)+2(.431523109)` | required equal second masses hold | none |
| Added KL data processing | Merge `B,C` into one point | `0≤.143841036` | supplier matches | none |
| Added Gaussian KL contract | `N(0,1),N(1,1)` | `KL=1/2=(0−1)²/2` | pinned declaration agrees | none |
| Added extended logarithm contract | Arguments `0,1,∞` | `log 0=−∞,log 1=0,log ∞=∞` | codomain is `EReal` | none |

- Sources: 16 locators opened in van Erven–Harremoës v2 (Definition 2, Remark 1, Example 2, equation (10), Theorems 1, 3–5, 8–9, 24, 28, Lemmas 1–2, and the sentences before (11) and Theorem 5); six in Mironov v3 (Definition 4, Propositions 1, 3, 7, 10, Corollary 3), with printed pages and hypotheses checked.
- Library contracts: opened `Mathlib/InformationTheory/KullbackLeibler/Basic.lean:374`, `ChainRule.lean:202`, `DataProcessing.lean:187`; `TauCeti/InformationTheory/KullbackLeibler/ChainRule.lean:151` and `:226`, `Gaussian.lean:164`; `Mathlib/Analysis/SpecialFunctions/Log/ENNRealLog.lean:48`, `Mathlib/MeasureTheory/Integral/MeanInequalities.lean:202`, and `Mathlib/MeasureTheory/Measure/MeasureSpaceDef.lean:344`, `:352`, `:359`.
- Pinned comparison: `TauCeti/InformationTheory/RenyiDivergence/Basic.lean:68` is the unnormalized formula without extended-order branches; its existing simple-order results do not prove the widened targets by one library lemma.
- Record and fingerprints: four layers, thirteen numbered sections and all eighteen Lean declarations retained; six editorial classifications preserve requirements, and §§4.1–4.4 are correctly strengthened; no unclassified unit, supplier change or unauthorized outside file.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; rerun outputs were `depcheck: 179 roadmaps, 1066 edges, 0 problem(s)` and `sections: 0 finding(s) against 6e43f9625d4d (CYCLE, UNRESOLVED and HELD block)`.
- Lean: the original module elaborated with fifteen `sorry` warnings only; a scratch `#check @name` for all eighteen declarations preserved every needed binder; one-tactic probes closed only the two explicitly marked definition checks; the measurable-hull extension compiled without warnings.
- Adversarial computations: 1,000 finite-space instances with zero masses at thirteen orders; 13,000 checks each of monotonicity, processing, products and the chain bound, 23,440 probability-preservation checks and 140,640 conversion checks; zero violations.
- Filed text: none found.

Previous review: no blocking findings were reported. Each earlier remark was checked against this head:

| Earlier remark | Head passage and place | Disposition |
|---|---|---|
| C01, definition checks | “This is a check of the definition, and holds by unfolding it”, `Suggested.lean` lines 52–61 | repaired; probes confirm |
| C02, conditional replacement instruction | “The definition above replaces the bare formula”, README lines 138–141 | repaired; pinned definition checked |
| C03, unnamed inputs | `Real.klDiv_gaussianReal`, Hölder and KL names, README lines 223–224, 299, 342–344, 402–405, 604–662 | repaired; contracts opened |
| C04, description omitted revision | “Corrections to two roadmaps on `main`”, description opening; detailed RenyiDivergenceAndPrivacy list | repaired |
| C05, stale roadmap status | “StatisticalLearningTheory, Layer 7”, README line 567 | repaired; main's Layer 7 opened |
| C06, misplaced example pointer | “the Laplace–Gaussian example of 2.1”, README line 674 | repaired; §2.1 contains it |
| N01, simple-order locators | “Theorem 9” at line 322, “α ∈ [0, 1)” at line 197, “before Theorem 5” at line 163 | repaired; all three source passages opened |

No changed *Needs:* line consumes another roadmap. The cross-roadmap references in changed or affected explanatory text resolve as follows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FDivergencesAndStatisticalInformation, Implementation provenance: Statlib | yes, head line 1219; main line 1208 | yes, attribution instructions exist | provenance reference; external claim not reverified |
| 1.2, 1.4, 2.1 | MathematicalStatisticsNonparametric §§1.1–1.4 | yes, main | yes | affinity, chi-squared, KL and comparison conventions agree |
| Scope and ownership | StatisticalLearningTheory Layer 7 | yes, main | yes | ordinary differential privacy; Rényi refinements excluded |
| Overview and ownership | FDivergencesAndStatisticalInformation §§5.2–5.6 | yes, main and this head | yes | consumes this roadmap's definition; owns further theory |

Headline coverage: extended-order values, positivity and singularity, the Gaussian formula, both order-one limits, monotonicity, data processing, products, the chain bound, conversion, adaptive composition and the Gaussian mechanism are stated in `Suggested.lean`. No new carrier or substitute was introduced. The description accurately identifies the existing-roadmap revision, all widened conclusions and the unchanged definitions; no target, section or supplier is removed.

Downstream use: all-set conversion, five clauses: probability laws → Conventions and §4.1; order above one → §4.1; finite nonnegative budget → §4.1; arbitrary set and positive δ → §4.1 plus Mathlib's measurable hull; adjacent-pair application → §4.2.

Downstream use: adaptive composition, five clauses: probability first release → §4.3; Markov second release → §4.3; countability at each step → §4.3 and §3.3; every fixed-output conditional budget → §4.2 and §4.3; nonnegative order and summed budget → §3.3.

Downstream use: Gaussian mechanism, five clauses: finite coordinate query and squared sensitivity → §4.4; positive common variance → §1.4; product law → Mathlib `Measure.pi`; divergence sum → §3.2; every nonnegative order and privacy predicate → §§1.4 and 4.2.

Overlap check: read HypothesisTestingExponents, RefinedMinimaxLowerBounds, RegularizedOptimalTransport, EValues, ImportanceSamplingAndVarianceReduction, FDivergencesAndStatisticalInformation, StatisticalLearningTheory, PACBayesBounds and MathematicalStatisticsNonparametric. This roadmap owns general-order Rényi divergence and Rényi privacy; FDivergencesAndStatisticalInformation owns its variational and exact-chain extensions; MathematicalStatisticsNonparametric owns affinity and chi-squared specializations; StatisticalLearningTheory owns ordinary differential privacy. HypothesisTestingExponents consumes the Rényi results. The remaining candidates share KL or density machinery owned by the libraries, without duplicating the changed targets. No conflicting open revision or dropped cited id was found.

Source independence: 13 changed passages compared with two papers, with added supplier descriptions also compared to the pinned code; no copied expression found beyond mathematical formulas and standard terminology. Changed passages only. Largest share: van Erven–Harremoës, 23 of 31 explicitly named citation groups in the README. No layer was added, removed or reordered, so arrangement was not re-audited. The unchanged Statlib implementation comparison was unavailable.

Research link: The README's order and structural results are those of van Erven–Harremoës (2014), and its privacy composition and Gaussian bounds are Mironov's (2017), applied through general measurable-space interfaces. This rests on the two papers, including Theorems 3–5, 9 and 28 and Propositions 1, 3 and 7. [van Erven–Harremoës](https://arxiv.org/abs/1206.2459), [Mironov](https://arxiv.org/abs/1702.07476).

Scope: mainstream mathematics — the added statements are Theorems 3–5, 8, 9, 24, 28 of van Erven–Harremoës, IEEE Transactions on Information Theory 60 (2014), DOI 10.1109/TIT.2014.2320500 as the arXiv listing gives it; the normalization of finite measures is a convention of the definition, not a new result.

The Scope line is carried from the previous review as required. This revision repairs existing targets without adding a section or source. Mironov's venue was also verified as IEEE CSF 2017, pp. 263–275, in its arXiv publication record. The mathematical targets rest on these published works; Statlib's author Rémy Degenne matches the contributor, but is implementation provenance, not the sole source of the mathematics.

## Filed text

Filed text: none found.

## Not verifiable

- The unchanged Statlib equivalence for all finite measures and its code/licence comparison in README §1.2, lines 142–144: the source service refused to classify the cited repository's raw file URL at commit `8c95743db43600d829d675bf3f8675be65e1ef10`; no alternative host was tried.

## Source issues

- **Misprint** in Mironov at §VI.C, p. 8, immediately before Proposition 7: the source says the normal law denoted by variance σ² has standard deviation σ²; it should be standard deviation σ; affects nothing.

## For the human reviewers

- **Licence.** The attribution claim in `TauCetiRoadmap/RenyiDivergenceAndPrivacy/README.md:142` refers to Statlib. Its source URL could not be classified by the source service; the earlier review's licence question remains unverified. No new external code is introduced by this change.
