# Review of ReducibleNonnegativeMatrices (pull request #4671 at 9848f55)
**Verdict:** needs changes

**Summary.** Changes are needed in two proof routes: counting predecessors can identify distinct classes, and two assertions about Cesàro means fail at the explicitly included zeroth term. The headline signatures elaborate, and the dependency check passes. There is one small correction and no format note; source access leaves the Gantmacher locators and the Hershkowitz–Schneider proof and wording checks for human verification.

## R01 (P2) — Counting predecessors does not give the injective labelling required by the normal form.

The suggested construction can produce fibres larger than the classes. In the route of 1.1, `TauCetiRoadmap/ReducibleNonnegativeMatrices/README.md`, lines 109–113, the alternative “by counting the classes strictly below” fails for the two-by-two identity matrix: its two singleton classes are incomparable, so both counts are zero, although the classes differ. Strict monotonicity on a partial order does not imply injectivity.

Use an injective enumeration of a finite linear extension. For example, replace the construction with: “Choose a linear extension of the class order and label each class by the number of elements preceding it in that linear extension. These labels are injective and strictly increase along the original strict order.” Mathlib’s `toLinearExtension` in `Mathlib/Order/Extension/Linear.lean`, line 91, supplies the extension map; the counting must take place in the resulting linear order.

## R02 (P2) — The zeroth Cesàro mean is neither stochastic nor the identity on the fixed space.

The closure argument in 4.3 needs eventual membership in the stochastic matrices. In `TauCetiRoadmap/ReducibleNonnegativeMatrices/README.md`, lines 520–524, “On `ker L` the means are the identity” and “Each mean is row-stochastic” include a false case. For `A = [1]` and `N = 0`, the stated formula gives `[0]`, whose row sum is zero, while `ker(A − I) = ℝ` and its identity is `[1]`.

Qualify both assertions by `N > 0`, and use eventual stochasticity when passing to the limit. Keep the formula at zero and the limiting theorem as stated.

## C01 — Mark this algebra roadmap as core.

`TauCetiRoadmap/ReducibleNonnegativeMatrices/metadata.toml`, line 1, contains only `topic = "math.RA"`. Add `core = true` so that workers selecting core roadmaps include this matrix-theory roadmap.

## Verified sound

The headline groups in the opening are the Frobenius normal form and spectral factorization; Frobenius–Victory, positivity and Collatz–Wielandt; the preferred basis and index theorem; and the substochastic criterion and stochastic projection. All are represented by the 16 theorem signatures. No substitute carrier or absent statable headline was found.

For the computations below, indices start at zero. Write
`N = [[0,1],[0,0]]`, `J = [[1,1],[0,1]]`,
`U = [[1,1],[0,2]]`, `D = [[2,1],[0,1]]`,
`S = [[0,1],[1,0]]`, `T = [[1/2,1/2],[0,1]]`,
`Q = [[0,1],[0,1/2]]`, and
`H = [[2,1,0],[0,1,1],[0,0,2]]`.
For singleton classes, their vertex labels also denote the classes. “Empty” means the empty index type. Computations used exact rational matrix arithmetic, kernels and determinants; eigenvalues of these triangular examples and of `S` were computed explicitly.

| Statement | Instances tried | Values computed on the first side | Values computed on the other side | Result / change |
|---|---|---|---|---|
| `Class` | `N; S; empty` | SCCs: `{0},{1}; {0,1}; none` | Quotient cardinalities: `2;1;0` | Agree |
| `classOf` | `N; S` | `[0]=[1]`: false; true | Mutual reachability: false; true | Agree |
| Order instance and direction | `N` | `0≤1` true; `1≤0` false; `0≤0` true | Positive path forward; no reverse path; empty reflexive path | Agree |
| Finiteness instance | `I₂; S; empty` | Quotient sizes `2;1;0` | At most index sizes `2;2;0` | Agree |
| Decidable equality instance | `N; S` | Distinct vertex classes compare unequal; equal | SCC membership gives false; true | Agree |
| `block` | `U; S` | Singleton blocks `[1],[2]`; whole block `S` | Principal submatrices have those same entries | Agree |
| `classRadius` | `N; U; S` | Block radii `(0,0);(1,2);1` | Moduli of block eigenvalues `(0,0);(1,2);1` | Agree |
| `radius` | `N; U; empty` | Complex spectral radii `0;2;0` | Real values `0;2;0` | Agree; no infinite value |
| `IsBasic` and its decidability | `U; J; empty` | Classes attaining global radius: `{1};{0,1};∅` | Equality tests against radii `2;1;0` give the same sets | Agree |
| Final, initial and trivial | `N; S` | `N`: final 1, initial 0, both trivial | `S`: sole class final and initial, neither singleton nor trivial | Direction and zero-block convention agree |
| Distinguished classes | `U; D; J` | Distinguished sets `{0,1};{0};{0}` | Predecessor comparisons: `1<2; 2≮1; 1≮1` | Strict inequality is necessary |
| Resolvent convention | `B=N,t=2; B=S,t=2` | Inverses `[[1/2,1/4],[0,1/2]]; [[2/3,1/3],[1/3,2/3]]` | Both dominate `I/2`; second has four positive entries | Agree |
| Generalized eigenspace and index | `J; empty` | Kernel dimensions `0,1,2,2; 0,0` | First stabilization at `2;0` | Agree with native least-index definition |
| 1.1 `block_isIrreducible_or` | `N; J; S; empty` | Blocks `[0],[0]; [1],[1]; S; none` | Trivial; irreducible; irreducible; no class | Agree |
| 1.1 `exists_blockTriangular` | `U; I₂` | Choose labels `(0,1)`; lower entry is zero | Fibres are the two singleton classes | Theorem agrees |
| 1.1 proposed counting route | `I₂` | Predecessor counts `(0,0)`; labels equal | Two distinct classes; class equality false | R01 |
| 1.1 nonnegative hypothesis | `[[0,-1],[1,0]]` | Two singleton classes; both off-diagonal entries nonzero | Either ordering leaves a nonzero entry below the diagonal | Negative control agrees |
| 1.2 characteristic polynomial | `J; U; N; empty` | `(X−1)²; (X−1)(X−2); X²; 1` | Products of block polynomials give the same four polynomials | Agree |
| 2.1 maximum class radius | `J; U; S; empty` | Spectral radii `1;2;1;0` | Suprema of `{1,1};{1,2};{1};∅`: `1;2;1;0` | Agree, including empty supremum |
| 2.2 nonnegative eigenvector iff | `U,r=1,2; D,r=1; [0],r=0` | Vectors `(1,0),(1,1)`; none; `(1)` | Distinguished radii `1,2`; not 1 for `D`; 0 | Both directions agree |
| 2.2 support and signed uniqueness | `U,r=2; J,r=1` | `Ux=(2,2)` for `x=(1,1)`; `J(1,0)=(1,0)` | Supported eigenspaces `ℝ(1,1); ℝ(1,0)` | Agree for arbitrary signed multiples |
| 2.2 empty and negative eigenvalues | Empty; `S,r=−1` | No nonzero vector; eigenspace `ℝ(1,−1)` has no nonzero nonnegative vector | No class; nonnegativity condition on `r` fails | Both sides false |
| 2.3 positive eigenvector criterion | `U; D; diag(1,2); empty` | Positive vector exists: true, false, false, vacuously true | Basic equals final: true, false, false, vacuously true | Agree under stated entrywise positivity convention |
| 2.4 matrix and transpose | `I₂; U; diag(1,2); empty` | Both positive: true, false, false, vacuously true | No interclass entry and all basic: true, false, false, vacuously true | Agree |
| 2.5 Collatz–Wielandt infimum | `D,x=(1,ε)`; `ε=1/2,1/4,1/8` | Maximum quotients `5/2,9/4,17/8`; infimum 2 | `ρ(D)=2`; every positive vector gives a quotient greater than 2 | Agree |
| 2.5 nonempty hypothesis | Empty | Every real `t` satisfies the existential inequality | Feasible set `ℝ` has no real greatest lower bound | Required hypothesis retained in Lean |
| 2.5 attainment criterion | `D; diag(1,2); U; empty` | Attainment: false, true, true, vacuously true | Every basic class final: false, true, true, vacuously true | Agree; distinguishes 2.3 from 2.5 |
| 3.1 algebraic multiplicity | `J; U; N; empty` | Root multiplicities `2;1;2;0` | Basic-class counts `2;1;2;0` | Agree |
| 3.2 preferred basis | `N` | `x₀=(1,0), x₁=(1,1)`; `Nx₁=x₀, Nx₀=0` | `c₁₀=1`, other coefficients zero; determinant 1; generalized space `ℝ²` | Support, signs, independence and span agree |
| 3.2 reverse arrow and nonbasic intermediate | `Jᵀ; H` | `(Jᵀ−I)(1,1)=(0,1)`; `(H−2I)(1,1,1)=(1,0,0)` | Coefficient 1 on the earlier basic vector; generalized dimensions 2,2 | Agree; intermediate class does not reverse the sign |
| 3.2 one or no basic class | `U; empty` | `(U−2I)(1,1)=0`; empty family spans zero | Coefficients zero; dimensions 1,0 | Agree |
| 3.3 index theorem | `J; U; I₂; N; H; empty` | Kernel stabilization indices `2;1;1;2;2;0` | Longest basic-chain lengths `2;1;1;2;2;0` | Agree, including a chain through a nonbasic class |
| 4.1 substochastic criterion | `Q; T; diag(0,1); [0]; empty` | Radii `1/2;1;1;0;0` | All reach deficiency: true,false,false,true,true | Both directions agree |
| 4.2 eigenvalue one | `I₂; S; T; empty` | Eigenspace dimensions and multiplicities `2;1;1;0`; generalized spaces equal eigenspaces | Final-class counts `2;1;1;0`; basic sets coincide | Agree |
| 4.3 Cesàro limit | `S` | Even means `P`; odd means `((m+1)I+mS)/(2m+1) → P` | `P=[[1/2,1/2],[1/2,1/2]]`; `P²=AP=PA=P`; rank 1 | One final class; row sums 1 |
| 4.3 transient and empty cases | `T; I₂; empty` | Limits `[[0,1],[0,1]]; I₂; empty`; ranks `1;2;0` | Final counts `1;2;0`; projection identities hold | Agree; for `T`, first-column average is `2(1−2⁻ᴺ)/N → 0` |
| 4.3 assertions about every mean | `A=[1],N=0` | Mean `[0]`, row sum 0 | Identity `[1]`, stochastic row sum 1 | R02 |
| S, remark after Theorem 6.1 | `M=[[1,-1],[0,0]]` | Projection onto kernel `[[0,1],[0,1]]≥0` | Projection onto range `M` has entry −1 | Source misprint below; roadmap projection is correct |

- Source sample: all 13 requested sections examined; seven distinct S locators read in the publisher text: §2, Corollary 3.5, Theorems 3.7, 4.1, 6.1, 7.1 and Corollary 7.5, printed pp. 163–177. G and HS limitations are below.
- Pinned declarations opened include `toQuiver` and `IsIrreducible` (Mathlib `LinearAlgebra/Matrix/Irreducible/Defs.lean`:78,84), SCC order and `mk_le_mk` (Tau Ceti `Combinatorics/Quiver/StronglyConnectedComponent.lean`:46,57), `BlockTriangular.charpoly` (Mathlib `LinearAlgebra/Matrix/Charpoly/Basic.lean`:203), `rowStochastic` (Mathlib `LinearAlgebra/Matrix/Stochastic.lean`:43), and generalized eigenspace/index (Mathlib `LinearAlgebra/Eigenspace/Basic.lean`:556,576).
- Four Perron inputs compared at the pin: signed uniqueness and simple root (Tau Ceti `LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`:137,245), eigenvalue bound and positive-vector radius (Tau Ceti `LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`:268,305); their hypotheses cover the uses.
- One mathematical roadmap supplier resolved on main, RegularSplittingsAndMMatrices §1.3; scope citations to PeriodicNonnegativeMatrices, ClassicalErgodicTheory §8.6, MarkovChainsAndRenewal and MCMCAsymptoticVariance read. No object already supplied at the pins was found restated as a headline.
- All reported automatic checks passed, including the targeted build and supplier-gap check; independent dependency output: `depcheck: 152 roadmaps, 783 edges, 0 problem(s)`. The section check is unavailable in this checkout.
- Original `Suggested.lean` elaboration passed with exactly 16 `sorry` warnings; `#check @name` probes covered 16 theorems, six definitions and four instances. The six binder alerts discard only unnecessary instances, not mathematical hypotheses.
- One-tactic probes `simp`, `rfl`, `infer_instance` closed 0 of 16 targets; opened near-matches give no single native lemma with a whole target’s conclusion. The PR adds this folder, changes nothing outside it, and its title and description match the addition.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, resolvent fact | RegularSplittingsAndMMatrices §1.3 | Yes, README line 106 | Yes | Nonnegative `B`, radius below 1, inverse of `I−B` nonnegative; scaling gives the resolvent. |
| 2.2 | RegularSplittingsAndMMatrices §1.3, through the resolvent fact | Yes | Yes | Strictly smaller predecessor radii give invertible positive-parameter blocks. |
| 2.3 | RegularSplittingsAndMMatrices §1.3, through the resolvent fact | Yes | Yes | Nonbasic blocks are below the Perron root; zero-radius boundary handled separately. |
| 2.5 | RegularSplittingsAndMMatrices §1.3, through the resolvent fact | Yes | Yes | Applies for `t>ρ`; attainment construction uses only nonbasic blocks. |
| 3.2 | RegularSplittingsAndMMatrices §1.3, through the resolvent fact | Yes | Yes | Nonsingular class blocks use the same scaled criterion. |

Downstream use: Frobenius–Victory, six clauses: finite real nonnegative matrix → Conventions and native matrices; classes/order → Conventions and SCC order; distinguished radius → Conventions and 2.1; existence equivalence → 2.2; exact support → 2.2; signed uniqueness → 2.2 and the pinned irreducible signed-uniqueness theorem. Both 2.2 signatures elaborate with these hypotheses.

Downstream use: preferred basis and index, seven clauses: basic classes → Conventions and 2.1; generalized eigenspace → native `Module.End.maxGenEigenspace`; positive support → 3.2; coefficient signs and action → 3.2; independence and span → 3.2; basic-class dimension → 3.1 and Mathlib’s `LinearMap.finrank_maxGenEigenspace_eq`; index/chain equality → 3.3. Both headline signatures elaborate.

Downstream use: stochastic projection, seven clauses: finite row-stochastic matrix → native `Matrix.rowStochastic`; Cesàro sequence → 4.3; convergence → 4.3; stochasticity → 4.3 with R02’s eventual-membership correction; projection identities → 4.3; rank equals fixed-space dimension → 4.3; fixed-space dimension equals final-class count → 4.2. The complete projection signature elaborates.

Overlap check: read MetzlerMatricesAndPositiveSystems (#4784), PeriodicNonnegativeMatrices (main, #5447 and #6810), RegularSplittingsAndMMatrices (main and #6810), and BrauerOvalsAndMinimalGersgorinSets (main and #6810), the complete three closest-roadmap lists. Owners: reducible class eigenvectors, preferred basis and stochastic projection here; irreducible periodic theory in PeriodicNonnegativeMatrices; inverse positivity in RegularSplittingsAndMMatrices §1.3; Gershgorin/Brauer regions in BrauerOvalsAndMinimalGersgorinSets; Metzler spectral/stability results in MetzlerMatricesAndPositiveSystems. Metzler consumes this roadmap’s results. No conflicting ownership, second copy or dropped cited id was found. Board-package object search found no competing matrix-theory plan.

Source independence: 12 passages compared with one readable source, S, including five further definition, convention, route and docstring passages; no copied prose found. Largest share: HS, 12 of 25 numbered locator occurrences before the bibliography, counting repeated locators and expanding ranges. S’s contents were read: its §§2–9 do not match the roadmap’s four layers one-to-one; dependencies force normal form → class eigenvectors → preferred basis/index → stochastic consequences. G and HS text/contents comparisons remain incomplete. [S publisher text](https://www.sciencedirect.com/science/article/pii/0024379586903137)

Research link: the headline targets belong to the spectral and Jordan theory of nonnegative matrices discussed by Schneider (1986), with the preferred-basis development of Hershkowitz–Schneider (1988). This is supported by S’s introduction and HS’s publisher abstract. [HS publisher record](https://www.sciencedirect.com/science/article/pii/0024379588900195)

Scope: mainstream mathematics — finite-dimensional linear algebra; Gantmacher, Chelsea (1959), verified in Cambridge’s contemporary review record; Schneider, Linear Algebra and its Applications 84 (1986), and Hershkowitz–Schneider, volume 106 (1988), verified on publisher pages. [G publication record](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/theory-of-matrices-by-f-r-gantmacher-chelsea-new-york-1959-vol-i-x-374-pages-vol-ii-ix-276-pages-600-per-volume/25B80340336B58F9757396ADAA79E592)

The personal-mathematics check found no author/owner matching brettkoonce among Gantmacher, Schneider, Hershkowitz, google-deepmind and the-omega-institute. The lowest layer starts directly from pinned finite matrices, quivers and SCCs; the pinned Perron–Frobenius results supply its block theory. The importance/fit evidence is the published spectral/Jordan programme above, rather than a new isolated lemma.

## Not verifiable

- G, chapter XIII §§3–4, Proposition 4, normal form (69), Theorems 6–7, printed pp. 69–79: the approved bibliographic lookup found no readable legal text; the cited archive scan was not verified as an authorised copy.
- HS, Lemmas 3.1–3.3 and 4.8, Theorem 4.14, Corollaries 4.38 and 5.13 and Remark 5.14, printed pp. 10–21: the source service could not accept the author-page URL and classified the publisher endpoint as uncertified; publisher metadata/abstract do not certify these proofs or locators.
- Each numbered section must state its prerequisites, resolve its cited sections and avoid dependency cycles; automated verification of these requirements was unavailable because this checkout lacks the supplied script.
- External prior-formalization audit: six PaperLib files were inspected at the stated commit, but the blanket absence claims across all cited external repositories and the claims about Tau Ceti beyond the pin were not exhaustively verified.

## Source issues

- **Misprint** in S at the remark after Theorem 6.1, printed p. 174 (publisher text): the source says the zero eigenprojection projects onto the range and annihilates the nullspace; it should be projection onto the nullspace along the range; affects nothing.

## For the human reviewers

- G’s cited chapter text was unavailable, so its locators and wording were not independently certified.
- HS carries the largest locator share; its complete text and contents were unavailable, leaving its detailed proof, wording and arrangement comparisons untested.

