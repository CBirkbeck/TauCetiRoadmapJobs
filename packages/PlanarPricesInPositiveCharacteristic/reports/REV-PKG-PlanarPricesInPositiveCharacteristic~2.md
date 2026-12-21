<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7905888241 -->
Review (codex) of 9389f4c

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Decision 1 covers the OpenAI formal tensor-geometry development, its unrefereed source and its research use. The field is mathematics and the library contact is concrete. Coverage of the stronger arbitrary-convex-subset headline §5.2 remains unverified: SpectralPointsOfPlacedTensors §8.3 calls its extension original; OAI26 Theorem 5.3 covers a whole flat. OAI26 and OAI26TCD identify themselves as OpenAI preprints; no refereed source for this strengthening was found in the cited works.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 23 target/prose comparisons, using the three recorded source works and the resolved supplier text, found no copied expressive passage or reused table/figure. Besides the 15 sampled targets, comparisons covered the summary, polygon definition, input assembly, exact-resolution definition, recursion, planar extension, every-field assembly and Lean resolution docstring. Largest share: OAI26lib, 14 of 17 per-source occurrences in locator/comparison paragraphs, excluding bibliography. Its module statements and organisation, and OAI26's printed contents on p. 6, were compared: the roadmap has independent scope and order. The dependencies force §§2.2→2.4→2.5, §§2.3→3.2→3.3→4.3, and §§5.1→5.2→5.4; its six layers do not reproduce the manuscript's sixteen-section contents.

**Research link:** OpenAI (2026), OAI26TCD Theorem 2.20, p. 15, uses finite planar spectral functionals for tensor comparisons in the divisor argument. OAI26lib FF/Existence.lean constructs the characteristic-p planar price used by RankTests/Rectangles/Shear.lean `shear_hard`. This connects the README's targets to asymptotic tensor spectra and function-field arithmetic.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) A vertexwise test cannot reject the empty rootless map.

   The root-exclusion clauses make the two certificate existence statements impossible as written. In §2.2(c) and (d), `packages/PlanarPricesInPositiveCharacteristic/README.md`, lines 155–156, respectively no labelling may pass without a root or without terminal 0. Take the finite vertex set V = ∅, M = 1 and, for (d), b = 1. There is exactly one map from V to any alphabet, even an empty alphabet, and every vertex test holds vacuously. Thus the number of passing labellings is 1, whereas each exclusion requires 0. The definitions at lines 142–144 impose no nonemptiness condition on V.

   The source has the missing qualification: OAI26lib D/SeparatorSpec.lean, `NameScheme.rooted`, lines 114–116, and D/DiskSpec.lean, `PanelCert.rooted`, lines 50–52, both take a vertex `v : V` before concluding that a root exists. Change just the two exclusion clauses to refer to **nonempty** maps. Keep the general finite-map interfaces: for V = ∅ the unique labelling passes, and for a nonempty rootless map the corrected source-backed clause excludes it. Add this empty-map computation as a negative control.

2. **F02** (P2) Multiplication of an amount requires a nonnegative multiplier.

   The arithmetic interface promises an output outside its own carrier. In §2.2(f), `packages/PlanarPricesInPositiveCharacteristic/README.md`, line 158, multiplication is allowed by an “integer c ≤ 2^(k_0)”, while amounts are functions to ℕ (line 149). On a one-element situation set take the constant amount x = 1, k_0 = 4096, k_1 = 4096^32 and c = −1. Its digits are constant bits, and −1 ≤ 2^4096, but cx = −1 is not an amount at any grade.

   OAI26lib D/SeparatorGraded.lean, `Numeric.scale`, lines 239–240, quantifies the multiplier in ℕ. Replace the phrase by “a natural number c ≤ 2^(k_0)” or “an integer 0 ≤ c ≤ 2^(k_0)”. Then c = 0 and c = 1 give amounts 0 and 1, while the counterexample is excluded without changing any downstream bound.

3. **F03** (P2) The one-vertex Check doubles the signed area used in its definition.

   The numerical witness does not use the normalisation specified for flows. Section 2.2 defines total area as the sum of signed polygon areas (`packages/PlanarPricesInPositiveCharacteristic/README.md`, line 145), consistently with ArithmeticTensorPricesPartII §8.1. Its Check at line 179 assigns area 2(x₁y₂ − x₂y₁) to the edge sequence x, y, −x, −y. For x = (1,0) and y = (0,1), those edges bound the positively oriented unit square: signed area 1, asserted value 2.

   OAI26lib D/Disk.lean, `area`, lines 47–50, explicitly uses **twice** the signed area; its disk identity is unaffected because both sides use that normalisation. The smallest repair preserving the README's ordinary signed-area convention is to remove the factor 2 from both area expressions in this Check, obtaining x₁y₂ − x₂y₁ and t(αy₂ − βx₂). The conclusions “limited by 2” and “not limited by 1” remain correct: the relevant bilinear form has rank 2 with either nonzero normalisation. The adjacent noninterlaced-loop example still has area 0.

4. **F04** (P2) The initial-polygon theorem includes a zero-site case excluded by its definition.

   The initial-polygon target requests an object that the preceding definition does not admit. In §2.3, `packages/PlanarPricesInPositiveCharacteristic/README.md`, line 185 restricts polygons to N ≥ 1, but clause (a), line 194, allows a patch with at most K vertices and s distinct legs without requiring either to be positive. Take K = 0, V = ∅, s = 0 and w = 1. All assumptions hold, and s ≤ 4K reads 0 ≤ 0, but the promised polygon has N = 4K = 0.

   Preserve the source's generality by defining polygons for N ≥ 0. OAI26lib D/PatchPolygon.lean, `Polygon`, lines 325–330, allows natural N including 0; D/PatchInitial.lean, `initial`, lines 96–100, has precisely the unrestricted initial-polygon statement. The empty patch then has the polygon with one empty internal assignment, weight 1, no strands, load 0 and energy 0. Its evaluation is 1, equal to the empty partition product. The positive-terminal hypotheses in §2.3(c) and §3.2 already exclude this boundary case where needed.

**Summary.** Possibly out of scope: coverage of the arbitrary-convex-subset shared-bit theorem by the formal-development exception remains unverified. The previous ownership omissions have been addressed, but the new material has four mathematical defects involving empty maps, negative multipliers, area normalisation and zero-site polygons. Changes are needed; there is one small correction and one format note. The Lean acceptance file elaborates with only seven `sorry` warnings, and the dependency and section checks pass.

## C01 — The two Needs lines should identify the supplied section 9.4 directly.

In `packages/PlanarPricesInPositiveCharacteristic/README.md`, the Needs lines of §§1.4 and 5.1, lines 92 and 417, name “ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)”. The routes, dependency summaries and supplier contract correctly identify §9.4, and the addition now supplies exactly that section. Use `ArithmeticTensorPrices §§8.4 and 9.4` in §1.4 and `ArithmeticTensorPrices §9.4` in §5.1, so that a reader and the section scheduler see the same prerequisite. The addition is part of the reviewed supplier interface; its absence from unmodified main is not a missing theorem in this package.

## N01 — The ownership explanation contains temporary publication status.

In `packages/PlanarPricesInPositiveCharacteristic/README.md`, line 630, replace the sentence about an “open pull request, not on main” with a timeless statement that §§2.2–2.3 are owned here and provide the common certificate and polygon theory. Keep the mathematical ownership explanation and the comparison with ArithmeticTensorPricesPartII §8.1.

## Verified sound

All six input files, all 23 numbered README sections, their routes and Checks, and the supplier addition were read. The source manifest was not changed. The unchanged computed rows from the earlier review were used as permitted; every sampled target and every new mathematical interface was checked again. There were no maintainer notes to discharge and no previous finding marked not actionable.

Previous findings, checked individually:

| Earlier remark | Status | Repaired passage and verification |
|---|---|---|
| F01, unowned disk/separator/polygon prerequisites | Partly repaired | The scope now owns “local certificates on port maps and the calculus of polygons, for both readings” (§§2.2–2.3, README line 612). Section 2.4 explicitly derives compression from “2.2(a), (b), (d) and (e)” and Phase A from “2.2(b) and (g)” (line 235). These match the source assembly assumptions. The ownership omission is repaired, and §3.2 now cites §2.3 throughout; R01–R04 concern false or ill-scoped assertions newly introduced by that repair. |
| F02, price-system/local-price converse belongs to the supplier | Repaired | The addition opens “Let K be a field and H a price system on a pseudometric space (X, d) over K” and concludes that its −∞ extension “is a local price for the trivial absolute value of K at the width δ” (`additions/price-systems-are-local-prices.md`, line 3). `additions.json` assigns it to ArithmeticTensorPrices §9.4, after §9.3 in Layer 9. Main has no conflicting §9.4; its Suggested.lean explicitly omits the laws of Layer 9 (line 52), so no added Lean declaration is required by that supplier's practice. |
| F03, unrestricted additivity and possibly empty menu | Repaired | The summary now says “additive under tensor products of nonzero objects” and “a finite menu containing a nonzero object” (README line 3), matching ArithmeticTensorPricesPartII §8.4. The zero tensor no longer imposes the false equality 0 = 1 for a positive-price wire. |
| F04, wrong corner in the triangle Check | Repaired | The Check says “the sum 2 of the two distances from the corner 2” (README line 549). At (0,0), (1,0), (1,1), those distances are 1 and 1, whereas the old corner gave 1 and √2. |
| C01, recursive denominators | Repaired | Section 3.2 now says “the denominator doubles at each level of the recursion (2D, 4D, 8D, …)” (README line 300). FF/Exact.lean `depth_lemma`, lines 115–116, uses denominator 2D for both the crossing resolution and the child induction hypothesis. |

The repaired patterns were searched through the remaining package. Additivity elsewhere is either explicitly on nonzero tensors or uses the −∞ extension; all live-menu uses in §§1.3 and 4.1 retain a nonzero member. References to the removed local-price conversion point to the supplier addition. The polygon and certificate inputs are now named targets rather than exclusions. The other area identity is an equality with the same normalisation on both sides; the inconsistent numerical area witness is R03.

Principles: no route-specific prime restriction, copied expressive passage, admitted data, `set_option`, foreign roadmap import, machine path, or unowned supplier gap was found. The residue obstruction includes m = 2 and 3, and field statements include infinite and imperfect fields. The local certificate and derivability statements specify finite mathematical predicates and bounds; the text does not supply an executable implementation. This is a new roadmap, not a second copy of one on main. Ownership of existing tensors, spectra, prices and intrinsic volumes remains with the named suppliers. The `core = true` entry fits the tensor algebra and metric geometry developed here and the main README's filing rule.

The 15 seeded targets were checked as follows. A derived statement is distinguished from a theorem literally stated by an external source. OAI26lib locators refer to the recorded commit 25d68c0; source line numbers below are extraction locators, not proposed README citations.

| Target | Text opened | Result |
|---|---|---|
| 1.1 Dual tests outside number fields | OAI26lib TensorPrice/Basic.lean `ShortEntry`, lines 28–29; FF/NonTree.lean `span`, lines 34–54; Mathlib dual separation | The source span proof is over 𝔽_p. The stated extension follows because `ShortEntry` is an implication from `NumberField K`, hence imposes no condition outside number fields; finite-dimensional dual separation supplies the converse. |
| 1.2 Dual-test prices give price systems | OAI26lib FF/Existence.lean `log`, lines 30–47, and `laws`, lines 49–62; SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | Finite log price, width penalty and nonzero multiplicativity agree. Grouping and padding are supplied by the cited sections. |
| 1.3 Inverse comparison | Basic.lean `ShortEntry`; FF/NonTree.lean `span`; SpectralPointsOfPlacedTensors §§4.4, 5.1 | This is a derived all-non-number-field comparison, not a falsely quoted theorem over all fields. The error is δ(S)εn; divide by n and let ε decrease to zero. Scalar coefficients can be absorbed without changing nonzero prices. |
| 1.4 Local prices | This package §1.2 and addition ArithmeticTensorPrices §9.4; main ArithmeticTensorPrices §§8.1–8.4 | The conversion sets zero to −∞ and has the exact block-family law. It follows at the stated arbitrary-field generality. |
| 2.1 Residue reading | OAI26lib D/Flavor.lean `cash`, `modulus`, `Expands`, lines 25–47; Near.lean `Near`, lines 25–27; Soup.lean lines 117–120, 199–203; GrammarKnit.lean lines 184–189; GrammarSpec.lean lines 84–107; PatchSpec.lean `PatchRule` | The five substitutions agree: zero-exponent indicator, modulus m, unchanged acceptance gate and exponents zero in the residue expansion. |
| 2.2 Local certificates | D/Disk.lean `Flow`, `OpenLift`, `Limited`, `Panel`, lines 57–84; DiskSpec.lean lines 22–57; SeparatorSpec.lean lines 46–141; SeparatorGraded.lean lines 232–246; MesoSpec.lean lines 74–94 | Source interfaces and constants support the intended statements. The root exclusions and multiplier domain are misstated (R01–R02), and the area Check uses the source's doubled normalisation without defining it (R03). |
| 2.5 Patch rule fails | FF/NoPatch.lean `no_patch`, lines 23–35; D/Final.lean `diagonal_impossible`, lines 37–47 | Both approximation thresholds can be met simultaneously; the accumulated error is 1/2, below the integer distance 1 for m ≥ 2. |
| 3.3 No exact resolution | FF/Exact.lean `Resolution`, lines 33–39, `depth_lemma`, lines 105–141, `straighten` and `impossible`, lines 143–188 | Natural positive denominators, eventual widths and all m ≥ 2 match. §3.1 correctly relates the real-exponent cheap bound to the floor bound using 2D. |
| 4.1 Non-tree prices and cheap resolutions | FF/NonTree.lean `buy`, lines 74–87, `table`, lines 125–154, `non_tree`, lines 158–190; supplier four-point criterion | Source proves the prime-field case. The extension to non-number fields follows from unrestricted tests and scalar absorption into the local tables. The forward implication uses the relabelled supplier criterion. |
| 5.1 Joint convexity | Addition §9.4; ArithmeticTensorPricesPartII §1.1, lines 44–47 | The source supplier assumes a nonzero tensor, a nonarchimedean local price and pair-width interpolation. The conversion supplies these, and the package treats T = 0 separately with 0 ≤ 0. |
| 5.2 Shared bit on convex sets | SpectralPointsOfPlacedTensors §8.3, lines 712–735, and §§7.2–7.4; OAI26 Theorem 5.3, printed pp. 25–26 | The supplier explicitly states the arbitrary-convex-subset characterisation and its price-system consequence. The package supplies joint convexity and handles repeated sites by mutually inverse restrictions on the diagonal support. OAI26 itself states a whole Euclidean-flat theorem; the stronger scope remains a human question. |
| 5.3 Minimal prices are homogeneous | ArithmeticTensorPricesPartII §8.4(c); Mathlib compact intersection and `zorn_ge₀`; this package §5.1 | Compactness, a lower bound for each nonempty chain, and nonemptiness of P for the empty chain give minimality. D_a has inverse D_(1/a), and minimality turns D_a p ≤ p into equality. No minimal point is asserted when P is empty. |
| 5.4 Geometric prices | ArithmeticTensorPrices §8.5; package §§1.4, 5.2–5.3 | Locality at V₁ and positive homogeneity are precisely the supplied geometric-price predicate. No arithmetic product-formula condition is silently added. |
| 6.1 Five forms | OAI26TCD Definition 2.18 and Theorem 2.20, printed p. 15, lines 779–802; its TeX lines 1273–1280; OAI26lib FF/Spec.lean lines 17–19 | The manuscript supplies the finite-set spectral form over the algebraic closure, not the five-way equivalence. The TeX confirms the overline lost in extraction. The six written implications use the resolved supplier contracts. |
| 6.3 Planar forms hold | OAI26lib FF/Existence.lean instance, lines 64–70; FF/Spec.lean; package §§4.3, 6.1 | The external instance extends the prime-field price along `ZMod.castHom` to every field of that characteristic. The alternate route uses the supplied product-formula price over ℚ and its residue price. |

No author-flagged unverified locator was found. All three works already have manifest keys and readable cached text. Additional reading covered the new polygon targets, all seven certificate assembly statements, the four flavour assembly statements, the recursive proof in FF/Exact.lean, the geometric extension in Cube/Geodesic.lean, the consumer `shear_hard`, the manuscript comparison and the addition's proof.

The following adversarial table covers the sample, all headlines, the new interfaces and every finding. Numerical rows check conventions and boundary cases; they are not finite proofs of asymptotic existence or nonexistence.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary: nonzero additivity | Zero and a binary wire of length 1 | p(0 ⊗ T) = 0; p(0)+p(T) = 1 | The now-restricted axiom does not assert their equality | F03 repaired |
| 1.1 Dual test/span | Q = {(1,5)}, t = (1,0), c = 1 over ℚ and 𝔽₃ | Short ℚ annihilators: only (0,0), but t ∉ span Q; over 𝔽₃, (1,1)·(1,5) = 0 and (1,1)·t = 1 | Correct hypothesis and converse | None |
| 1.1 Negative entropy | b = −1 | #Q ≤ 1/2 implies #Q = 0; span Q = {0} | Only t = 0 passes | None |
| 1.2 Price system | Two rank-one blocks, distance g; constant site map | Prices 0,0, sum price g; constant-map wire distance and every price are 0 | Sum constant attained; collapse consistent | None |
| 1.3 Inverse comparison | Flattening cut {1,2}, over 𝔽₂ and 𝔽₃ | Three pairing sums 0,2,2; reconstructed zero price 0, crossing-cut wire price 1 | Inverse convention agrees; tree example remains tree-like | None |
| 1.4 and addition §9.4 | Two sites, g = 1; zero summand; g = 0 | soft₁(0,0) = 1; soft₁(1,−∞) = 1; wrong zero value gives log₂3 = 1.584963; soft₀(0,0) = 0 | Exact law and −∞ convention verified | F02 repaired |
| 2.1 Host reading | One pin-1 contribution and none at pin 0 | Dyadic value 1/2; residue-2 value 0 | Flavours correctly differ even at 2 | None |
| 2.1 Nearness | (7,1), (7,2), m = 3; ε < 0 | 7−1−3·2 = 0; min_z abs(5−3z) = 1 > 1/4; absolute value ≥ 0 > ε | Correct modulus and nonnegative-error qualification | None |
| 2.2(a) Open lifts | One vertex, four exposed stubs, boundary x,y,−x,−y | Sum = 0; lift equals boundary; ordinary areas both 1 for standard basis x,y | Source/target identity agrees | None |
| 2.2(b) Limitation and sparsity | Noninterlaced loops; interlaced loops | Area 0 in first case; bilinear form αy₂−βx₂ has rank 2 in second; singleton partition has 0 arcs ≤ 200(1+k) | Limitation assertions hold | Area witness corrected by R03 |
| 2.2(c),(d) Root exclusions | V = ∅, M = 1, b = 1 | Unique empty labelling passes: count 1; stated rootless exclusion requires count 0 | False as written | R01 |
| 2.2(c) Names and totals with a root | One vertex, root true, weight 2, M = 1, B = 2 | Unique name 0; total = Σ weights = 2 | Consistent positive control | None |
| 2.2(d) Panel with a root | One vertex, all four darts stubs, terminal 0 at port 0 | Only exposed vector must be 0; both disk areas 0; terminal count 1 | Positive panel case consistent | None |
| 2.2(e) Separators | a = 0; a = 1; two connected vertices at a = 0 | K = 1 and K = 9·1025^32768; singleton parts give crossing count 2 and 0·2 ≤ 2+1·0 | Constants and zero-shrink case agree | None |
| 2.2(f) Amounts | x = 1, c = −1; corrected c = 0,1 | −1 ≤ 2^4096 but cx = −1 ∉ ℕ; corrected products 0 and 1 | Missing lower bound | R02 |
| 2.2(f) Positive arithmetic | Amounts x = 1, y = 2, n = 0 | Sum 3 ≤ 2^(4096^32); comparison bits [x<y],[x≤y],[x=y] = 1,1,0 | Correct within natural carrier | None |
| 2.2(g) Mesoscopic scales | T ≥ 1 with specified a,Q,b,K | log₂(2a) = 2·10^900 T+1 ≤ 10^902 T; log₂(4Q) = 10^902 T+2 ≤ 10^905 T; product log bound ≤ (11·4096·10^905+10^902)T+3 ≤ 10^950 T | Three bounds hold uniformly | None |
| 2.2 Area Check | x = (1,0), y = (0,1) | Signed area 1; asserted 2 det(x,y) = 2 | Normalisation mismatch | R03 |
| 2.3(a) Empty initial patch | K = s = 0, w = 1 | Required N = 0 versus allowed N ≥ 1; partition function = empty product = 1 | Defined output excludes permitted input | R04 |
| 2.3(b) Energy | N = 1, one loop | Potential (0−0)(1−0+0) = 0; energy 0 ≤ ℓ | Loops contribute load twice but zero energy | None |
| 2.3(c),(d) Budgets | N = 4, k = floor(w/17), w = 17,100,1000; residue 4 mod 5 | Cut bounds 1104 ≤ 1105, 6480 ≤ 6500, 64928 ≤ 65000; piece width 302w ≤ 1000w; 1+1+1+1+0 = 4 mod 5 | Correct thinness and digit budgets | None |
| 2.3(e) Children | N = 5, sites 0<1<2<3, k = 3, (u,v) = (1,1) | Crossing potential 12; side potentials 8 and 10; energy 36 → 18; drop 18 ≥ 3 | Both uncrossing inequalities agree | None |
| 2.3(f) Masks | Pair (5,1), original width 3, mask width 2 | 5 < 8 but 5 ≥ 4; masked weight and boundary partition value 0 | Correct support truncation | None |
| 2.4–2.5 Diagonal obstruction | m = 1,2,3,6 | Two errors total 1/2; min_z abs(1−mz) = 0 for m=1, and 1 for m=2,3,6 | Contradiction exactly for m ≥ 2 | None |
| 3.1 Exact/cheap comparison | m = 1; lift −1 mod 3; w=7,D=2 | Empty sum works mod 1; −1 lifts to 2 ≤ 2¹; floor count 8, real count 11.313708, count at 2D 3.363586 ≤ 8 | Both directions and floor adjustment agree | None |
| 3.2 Recursion | w=100,k=40,D=3; K=1,w=17 | floor(40/6)+floor(100/6)=22 ≤ 33; initial energy bound 139264 < 278529·1 | Doubling denominator preserves count; depth dominates energy | Earlier C01 repaired |
| 3.3 Exact obstruction | m=2,3,6; D=1 control | Diagonal would require 1 ≤ 1/2; D=1 expansion has exactly 2^w terms, permitted bound 2^w | Negation has the right quantifier order, not failure for every D | None |
| 4.1 Non-tree criterion | Cut model and cyclic unit square | Pairing sums 0,2,2 versus 2√2,2,2; square margin 0.828427 | Existential conclusion distinguished from all-prices assertion | None |
| 4.2 Four sites to plane | Nearest-point example; coincident sites | Projected distance 1 ≤ 5+√13 = 8.605551; coincident distance 0 | Bound and diagonal convention agree | None |
| 4.3 Positive characteristic | 𝔽₂ → 𝔽₂(t), 𝔽₃ → algebraic closure | Coefficients 0,1 stay 0,1; length-one binary wire remains price 1 | No finite/perfect-field restriction | None |
| 5.1 Convexity | Wire at midpoint of two placements; t=0; zero tensor | √2 ≤ (2+2)/2 = 2; endpoint H=H; zero 0≤0 | Correct signs and degenerate cases | None |
| 5.2 Shared bit | Empty C; singleton; unit segment; square; equilateral triangle; tetrahedron | No nonempty S in empty C; values 0,1,2,1.5, 3(π−acos(1/3))/π = 1.824520 | Normalisation agrees with V₁ | None |
| 5.2 Wrong tree model and repeated sites | Triangle plus centre; two binary legs grouped | Star value 1+1/√3 = 1.577350 ≠ 1.5; grouped support {00,11} maps to {0,1}, mixed coordinates to 0 | Wrong model excluded; grouping preserves a shared bit | None |
| 5.3 Homogeneity | Unit wire, a=1/2,1,2; triangle at a=1/2 | D_a value a⁻¹a = 1; triangle 1.707107 → 0.853553 | Inverse dilation and minimality have correct direction | None |
| 5.4 Geometric conversion | Square label dilated by 3; entry-size candidate | 2 → 6; unit wire geometric price 1 versus trivial entry-size price 0 | Homogeneity and nonzero-width distinction correct | None |
| 6.1 Five forms | Two sites distance ℓ; square scale a=2; triangle flattening | Rank gives 2 and a=ℓ; side 2 log₂√2=1; diagonal 2 log₂(2^(√2/2))=√2; flattening prices a,a,0 cannot give three positive distances | Both branches of equivalence use actual spectral points | None |
| 6.2 Corner Check | Corners (0,0),(1,0),(1,1) | Corner 2 distance sum 2; V₁ = 1.707107 between √2 and 2 | Correct repaired corner | F04 repaired |
| 6.3 Planar forms | p=2,3 | Obstruction margin 1−1/2 = 1/2 in both; half-distance square sums √2,1,1 | No exceptional prime or scale mismatch | None |
| 6.4 Every field | ℚ, 𝔽₂; empty/singleton finite sets | Unit wire 1, square shared bit 2; δ(∅)=δ({a})=0=V₁ | Characteristic branches and boundary values agree | None |

The 18 non-theorem Lean declarations were checked against their definitions and the earlier computed controls: binary labels have support 00,11; padding gives dimensions (2,2,1), not (2,2,2); a block family of two diagonal rank-one matrices has rank-2 sum, whereas a shared row fails the block predicate. At w=0 the crossing and square tensors have dimension 1 at each party and coefficient 1. At m=1 the exact-resolution predicate accepts an empty sum; the theorem deliberately requires m≥2. The soft maximum gives soft₂(2,0)=2 log₂3=3.169925, versus 2 log₂5=4.643856 for the wrong unscaled exponent, and sends an empty or all-bottom family to −∞. The ordinary empty-site label is the scalar 1, so its price-system value is 0. These bodies do not conceal admitted data or hypotheses containing a headline conclusion.

Supplier citations were resolved afresh against main a47988c and the supplied open heads: ArithmeticTensorPricesPartII #6991 and SpectralPointsOfPlacedTensors #6836. Main ArithmeticTensorPrices §§8.1–8.5 and 9.1–9.3 were read, as were the corresponding scope boundaries in #5447 and #7134. The addition supplies §9.4 on top of main. Entries below group a list/range in one Needs citation but do not omit any cross-roadmap dependency of a changed section; unchanged sections' citations were also rechecked.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Short entries, tests and asymptotic spans; README lines 775–788. |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Sum, wire, colocation and transaction laws. |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3,4.1,5.1 | yes, #6836 | yes | Grouped tensors, prices, padding and systems; lines 79–84,306–318,411–422. |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Transaction definition and nonzero additivity. |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3,4.1,4.4,5.1 | yes, #6836 | yes | Grouping, ordinary-sum bound, extensionality. |
| 1.3 Check | AsymptoticSpectra §3.2 | yes, main | yes | Nonempty proper flattening cuts are spectral points, lines 667–679. |
| 1.4 | ArithmeticTensorPrices §8.4 and Layer 9 (§9.4) | main plus addition | yes | Width/local-price definition; converse is the addition, C01 concerns precise scheduling. |
| Addition 9.4 | ArithmeticTensorPrices §§8.1–8.4 | yes, main | yes | Soft maxima, block families and flexible/local prices; lines 526–600. |
| Addition 9.4 | SpectralPointsOfPlacedTensors §§1.3,1.4,4.1,4.2,5.1 | yes, #6836 | yes | Grouping, sum restriction, positive normalisation and zero-scale case. |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Definitions to be read with changed flavour. |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Port maps, ordinary area identity, derivability and scales; lines 690–697. New theorem domains still need R01–R03. |
| 2.3 | ArithmeticTensorPrices §5.1 | yes, main | yes | Four integral tables and load, lines 370–374. |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Patches, small rules, partition functions and disks. |
| 2.4 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Scale and host/soup/compression definitions. Foundation assumptions are now §§2.2(a)–(g). |
| 2.5 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Arbitrarily large scales and diagonal assembly. |
| 3.1 | ArithmeticTensorPrices §5.1 | yes, main | yes | Contraction tables. |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1,9.2 | yes, #6836 | yes | Exact 2^w expansion and cheap-resolution quantifiers. |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Patch-rule definition, positive terminal count. |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | yes, #6836 | yes | Crossing indicator and square contractions. |
| 3.3 alternate route | ArithmeticTensorPricesPartII §§9.2(b),2.3(b) | yes, #6991 | yes | Product-formula price over ℚ; reduction along ℤ → 𝔽_p. |
| 3.3 alternate route | ArithmeticTensorPrices §9.3(d) | yes, main | yes | Geometric price excludes cheap resolutions. |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Separation of finite live menus. |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2,4.3,9.1,9.2 | yes, #6836 | yes | Normalisation, positive diameter bound and relabelled crossing criterion. |
| 4.2 | ArithmeticTensorPricesPartII §§6.1,6.2,8.4 | yes, #6991 | yes | Wire laws, four-property metric class, compactness and insertion; §§6.1–6.2 at lines 536–586. |
| 4.2 Check | SpectralPointsOfPlacedTensors §9.3 | yes, #6836 | yes | Three-point tripod decomposition. |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Extension along field embeddings. |
| 5.1 | ArithmeticTensorPrices Layer 9 (§9.4) | addition | yes | Full arbitrary-pseudometric-space converse. |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes, #6991 | yes | Joint convexity for nonarchimedean local prices. |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1,1.2,7.2–7.4,8.1,8.3 | yes, #6836 | yes | Label grouping, shared-bit laws, V₁ and convex-subset characterisation. |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Compact price sets and colocation value 0. |
| 5.4 | ArithmeticTensorPrices §8.5 | yes, main | yes | Local at V₁ plus positive homogeneity. |
| 6.1 | ArithmeticTensorPrices §§8.5,9.3 | yes, main | yes | Geometric form, system and crossing consequences. |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Field extension and wire preservation. |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2,4.3,5.1,5.2,9.2 | yes, #6836 | yes | Normalisation, scale positivity, finite models, criterion. |
| 6.1 | AsymptoticSpectra §3.1 | yes, main | yes | Coordinate-tensor spectrum, at least two parties. |
| 6.2 | ArithmeticTensorPrices §§9.2,9.3 | yes, main | yes | Wire values and local-price consequences. |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2,8.1,9.2 | yes, #6836 | yes | Finite models, V₁ and obstruction. |
| 6.3 alternate route | ArithmeticTensorPricesPartII §§9.2(b),2.3(b) | yes, #6991 | yes | Arithmetic price and residue construction. |
| 6.3 alternate route | ArithmeticTensorPrices §9.3 | yes, main | yes | Local-to-planar-system conversion. |
| 6.4 | ArithmeticTensorPricesPartII §§8.4,9.3 | yes, #6991 | yes | Characteristic-zero existence, explicitly distinguished from characteristic p. |
| 6.4 | ArithmeticTensorPrices §9.3 | yes, main | yes | All-field consequences once geometric price exists. |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | yes, #6836 | yes | Negating cheap resolutions negates the universal four-point condition. |
| Scope comparison | ArithmeticTensorPricesPartII §9.0(a) | yes, #6991 | yes | Separate conic-profile route over ℂ, not a second ownership of this all-field comparison. |

The dependency commands returned exactly:

```text
depcheck: 59 roadmaps, 208 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE or moved line. All Needs and Dependencies paragraphs were read, including the alternate-route dependencies in Layers 3 and 6. No supplier id dropped by the supplied open heads, conflicting addition id, or competing revision of this roadmap was found. The general addition is in its supplier's own subject and generality; its placement after §9.3 and before Examples uses the next free id. Its block-family proof works on a nonempty site set, treats zero members separately and handles width zero by the maximum law.

Duplication was searched by object in both pinned libraries, the board package tree, main and the open roadmap search service. The elementary supplier-carrier restatements use this roadmap's namespace and do not duplicate another file's fully qualified declaration. No matching headline was found at the pins. The closest scopes were read: ArithmeticTensorPrices owns the local-price law, SpectralPointsOfPlacedTensors owns prices and the five-law criterion, and ArithmeticTensorPricesPartII owns dual-test price theory and characteristic-zero existence. The certificate and polygon interfaces now stated here were not found as separate targets in those suppliers. Their use as internal steps of the supplier's source proof does not itself create a declared upward citation. AsymptoticSpectra, BilinearComplexityAndBorderRank and ComparisonSortingAndSelection on main were also read for the library and organisation comparisons.

Overlap check: read ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #5447 and #7134), GaussianModelsFromPlanarPricesPartII (#7258), BilinearComplexityAndBorderRank (main), and ComparisonSortingAndSelection (main). Owners: dual-test laws, characteristic-zero prices and tensor-free metric theorem — ArithmeticTensorPricesPartII; grouping, price systems, V₁ criterion and crossing criterion — SpectralPointsOfPlacedTensors; local/geometric price definitions and converse §9.4 — ArithmeticTensorPrices; native tensors and spectra — AsymptoticSpectra and Tau Ceti. BilinearComplexityAndBorderRank shares the underlying tensors but owns border-rank theorems; GaussianModelsFromPlanarPricesPartII owns the later Gaussian realisation, not planar existence; ComparisonSortingAndSelection shares no construction.

Pinned declarations opened include:

| Declaration | Pinned file and line | Content checked |
|---|---|---|
| `Submodule.exists_dual_map_eq_bot_of_notMem` | Mathlib/LinearAlgebra/Dual/Lemmas.lean:351 | Requires projective quotient; field vector spaces meet it. |
| `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` | Mathlib/Topology/Compactness/Compact.lean:314 | Nonempty index type, directed reverse inclusion, nonempty compact closed members. |
| `zorn_ge₀` | Mathlib/Order/Zorn.lean:112 | Generated order dual of `zorn_le₀`; all chains include the empty chain, handled by P nonempty. |
| `ZMod.castHom` | Mathlib/Data/ZMod/Basic.lean:330 | Ring hom under divisibility and characteristic; for a prime-field domain it is injective into a field. |
| `NumberField`, `AlgebraicClosure`, `CharP` | Mathlib/NumberTheory/NumberField/Basic.lean:47; Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127; Mathlib/Algebra/CharP/Defs.lean:48 | Number fields require characteristic zero and finite ℚ-dimension; closure and characteristic binders agree. |
| `ZMod`, `EuclideanSpace`, `Convex` | Mathlib/Data/ZMod/Defs.lean:138; Mathlib/Analysis/InnerProductSpace/PiL2.lean:113; Mathlib/Analysis/Convex/Basic.lean:53 | ZMod 0 is ℤ; EuclideanSpace is the L² function space; convexity does not imply nonemptiness. |
| `AbsoluteValue.trivial`, `IsNonarchimedean` | Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:304; Mathlib/Algebra/Order/Ring/Basic.lean:108 | Values 0/1 and the maximum triangle inequality; decidability is a representation instance. |
| `TauCeti.CoordTensor`, `restrictLE` | TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99,251 | Dimensions may be zero; restriction is coefficient equality under a Kronecker product of local matrices. It does not itself group fibres of a noninjective map of party types. |
| `TauCeti.asymptoticSpectrum` | TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32 | Addition, multiplication, one and restriction monotonicity on the actual carrier; no free spectral predicate. |
| `TauCeti.intrinsicVolume` | TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109 | Steiner-interpolant coefficient divided by ball volume; zero above ambient dimension. The carrier definition is present; its geometric identification is supplied, not silently assumed as a proved headline. |

The original `Suggested.lean` elaborated from the pinned content environment, exit 0, with precisely seven warnings that declarations use `sorry`. No missing Tau Ceti object file required a build. A fresh copy with `#check @name` for all 25 declarations also elaborated. Comparison with the README found no lost mathematical hypothesis: `pad` needs no field structure, and `moveSites` needs neither a field nor decidable equality on the ambient site type for its coordinate transport. Every package-owned backticked identifier resolves to its declaration.

All seven sorried theorems were tested with alternatives that require one of `simp`, `rfl` or `infer_instance` to close the entire goal. All seven failed to close; none became a solved theorem. The library comparison found no one-lemma proof of a headline. This is a padding probe, not a search for proofs of the deep statements.

| README headline | Lean acceptance statement or documented obstruction | Padding result |
|---|---|---|
| No exact resolutions, §3.3 | `not_hasExactResolutionMod` | No simple tactic closed it. |
| Planar dual-test price, §§4.3,6.4(a) | Named in module docstring, lines 49–58; transaction/grouping carrier absent at pins | No substitute is inserted. |
| Convex-set shared bit, §5.2 | `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | No simple tactic closed it; convexity and nonempty S remain in type. |
| Minimal planar prices are geometric, §5.4 | Named in module docstring; same absent dual-test carrier | The native geometric-price existence consequence is stated. |
| Five-way equivalence, §6.1 | Named in module docstring; dual-test form unavailable; other forms stated through §§6.3–6.4 | No free Prop carrier or weakened equivalence. |
| Finite planar spectral form, §6.3 | `exists_spectralPoint_scale_mul_logb_eq_dist` | No simple tactic closed it; prime and at-least-two-point binders retained. |
| Every-field geometric/system/spectral/crossing statements, §6.4(b),(c),(d),(f) | `exists_isGeometricPrice`, `exists_priceSystem_sharedBitPrice_eq`, `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist`, `not_hasCheapResolutions` | None of the four closed by a simple tactic. |

Downstream use: exact crossing obstruction (summary and §3.3), 6 clauses: modulus m ≥ 2 → §3.3; every positive D → §3.1 and `HasExactResolutionMod`; eventual width and its negation → `∀ᶠ` in that definition; integral bounded tables → ArithmeticTensorPrices §5.1 and the definition; count/load bounds → §3.1; coordinate congruence → casts to `ZMod m`. Its native signature elaborates.

Downstream use: Euclidean spectral points for finite planar sets (summary and §6.4(d)), 6 clauses: arbitrary field → §6.4 with the characteristic-zero supplier; finite set of at least two sites → §6.4(d); genuine spectral point → AsymptoticSpectra §3.1 and `TauCeti.asymptoticSpectrum`; binary wire → SpectralPointsOfPlacedTensors §1.2 and `label`; scale V₁ → §§5.2,6.2; all distinct endpoint pairs → §6.4(d). The following direct consumer probe elaborated:

```lean
example (K : Type*) [Field K] (S : Finset (EuclideanSpace ℝ (Fin 2)))
    (hS : 2 ≤ S.card) :
    ∃ F ∈ TauCeti.asymptoticSpectrum (TauCeti.CoordTensor.restrictLE :
      TauCeti.CoordTensor K S → _ → Prop), ∀ x y : S, x ≠ y →
      firstIntrinsicVolume S * Real.logb 2 (F (label {x, y} 2)) = dist x.val y.val :=
  exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist K S hS
```

Downstream use: geometric prices from price systems and minimal dual-test prices (summary and §§1.4,5.2–5.4), 7 clauses: arbitrary field/pseudometric sites → SpectralPointsOfPlacedTensors §5.1; zero value 0 → `PriceSystem`; replacement by −∞ → addition §9.4; trivial absolute value → `AbsoluteValue.trivial`; local block law → addition §9.4; width V₁ → §5.2; positive homogeneity → §5.3 and geometric definition ArithmeticTensorPrices §8.5. The native geometric-existence probe elaborated after adding `classical` to supply `DecidableEq K`; this is no field restriction. These probes test interfaces using admitted headlines, not their proofs.

## Not verifiable

- External OAI26lib declarations and relevant proof text were read, not rebuilt. This report does not certify their complete axiom closure or every internal proof. The source-support checks identify the supplied mathematical interfaces and the errors introduced in their restatement.
- The arbitrary-convex-subset strengthening has a precise supplier statement and route, but its coverage by the maintainers' formal-development decision is not established. OAI26 Theorem 5.3 concerns a whole flat. The cached EuclideanPrice.lean contains subset laws, not this characterisation theorem, and is recorded at a moving main URL rather than the package's commit.
- GaussianModelsFromPlanarPrices itself was not among the readable main/open/package heads supplied for this review. Its name is in the merge order and its Part II was read. The asserted conversion of its valuations by ln 2 was not independently certified; it is a consumer, not a prerequisite.
- The package author's identity is absent from the reviewed metadata. No match or mismatch of that identity with OpenAI's source authors is asserted.

Automatic checks set aside as false positives: the two unresolved `PriceSystem.*` names are declarations of this package, confirmed by elaboration; ArithmeticTensorPrices §9.4 is the supplied addition, not an unowned gap; the dropped field/decidability binders of `pad` and `moveSites` are unnecessary for their bodies. No gate failure was set aside.

Source independence: 23 target/prose comparisons, using the three recorded source works and the resolved supplier text, found no copied expressive passage or reused table/figure. Besides the 15 sampled targets, comparisons covered the summary, polygon definition, input assembly, exact-resolution definition, recursion, planar extension, every-field assembly and Lean resolution docstring. Largest share: OAI26lib, 14 of 17 per-source occurrences in locator/comparison paragraphs, excluding bibliography. Its module statements and organisation, and OAI26's printed contents on p. 6, were compared: the roadmap has independent scope and order. The dependencies force §§2.2→2.4→2.5, §§2.3→3.2→3.3→4.3, and §§5.1→5.2→5.4; its six layers do not reproduce the manuscript's sixteen-section contents.

Research link: OpenAI (2026), OAI26TCD Theorem 2.20, p. 15, uses finite planar spectral functionals for tensor comparisons in the divisor argument. OAI26lib FF/Existence.lean constructs the characteristic-p planar price used by RankTests/Rectangles/Shear.lean `shear_hard`. This connects the README's targets to asymptotic tensor spectra and function-field arithmetic.

Scope: POSSIBLY OUT OF SCOPE — Decision 1 covers the OpenAI formal tensor-geometry development, its unrefereed source and its research use. The field is mathematics and the library contact is concrete. Coverage of the stronger arbitrary-convex-subset headline §5.2 remains unverified: SpectralPointsOfPlacedTensors §8.3 calls its extension original; OAI26 Theorem 5.3 covers a whole flat. OAI26 and OAI26TCD identify themselves as OpenAI preprints; no refereed source for this strengthening was found in the cited works.

## Source issues

- **Misprint** in OAI26lib at D/SoupFast.lean, docstring of `PhaseB` (source-code module, no printed page): the source says approximation is modulo 2; it should be modulo the chosen flavour's modulus; affects nothing.
- **Misprint** in OAI26lib at D/GrammarSpec.lean, docstring of `HasCompression` (source-code module, no printed page): the source says the error is considered up to even integers; it should be considered up to multiples of the chosen modulus; affects nothing.

## For the human reviewers

- Confirm whether decision 1 covers §5.2 on arbitrary convex subsets. SpectralPointsOfPlacedTensors §8.3 identifies an original strengthening; OAI26 Theorem 5.3, p. 25, states the whole-flat case. This scope question is separate from the four findings.
- OAI26lib's `lean/LICENSE` is Apache-2.0. The preprint manifest notes also claim Apache-2.0, but that file alone does not establish licensing of the separate preprints directory. No source passage or external Lean declaration was identified as copied here.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9389f4c0ac65fb45f57d0fe8a9273811ef89c412", "job": "REV-PKG-PlanarPricesInPositiveCharacteristic~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
