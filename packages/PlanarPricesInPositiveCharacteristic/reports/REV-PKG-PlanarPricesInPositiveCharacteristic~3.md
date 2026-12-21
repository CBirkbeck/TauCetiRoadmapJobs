<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7907044842 -->
Review (codex) of 0614ba5

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Decision 1 covers the OpenAI formal tensor-geometry development, its unrefereed source and its research use. The field is mathematics and the pinned tensor/spectrum contact is concrete. Coverage of the stronger arbitrary-convex-subset headline §5.2 remains unverified: its supplier extends the whole-flat OAI26 Theorem 5.3. OAI26 and OAI26TCD identify themselves as OpenAI preprints; no refereed source for this strengthening was found in the cited works.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 23 sampled/additional passages compared with the three recorded works and the cited supplier texts; no copied expressive passage, table or figure found. Beyond the 15 seeded targets, comparisons covered the summary, residue definitions, polygon definition, diagonal route, exact-resolution definition, joint-convexity route, geometric conversion and Lean resolution docstring. Largest share: OAI26lib, 14 of 17 source occurrences across 15 locator/comparison paragraphs, excluding bibliography. Its module statements and organisation, and OAI26's contents on printed p. 6, were compared: the six layers do not reproduce the source's sixteen sections. The prerequisite chains §§2.2→2.4→2.5, §§2.3→3.2→3.3→4.3 and §§5.1→5.2→5.4 force the corresponding order.

**Research link:** OpenAI (2026), OAI26TCD Theorem 2.20, printed p. 15, uses finite planar spectral functionals for tensor comparisons in the divisor argument. OAI26lib FF/Existence.lean supplies the characteristic-p planar price used by RankTests/Rectangles/Shear.lean `shear_hard`, lines 66–69. The connection is to asymptotic tensor spectra and function-field arithmetic, as read in those sources.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the arbitrary-convex-subset shared-bit theorem has not been traced to a result covered by decision 1. The package passes the mathematical and package checks: all four previous findings are repaired, and no new blocking finding was found. There is one small correction and no format note. The original Lean file elaborates with only seven `sorry` warnings; scope and licence questions are recorded separately for human reviewers.

## C01 — The two Needs lines should cite the added section 9.4 directly when the supplier addition is applied.

The layer-level references are less precise than the routes and supplier contract. In `packages/PlanarPricesInPositiveCharacteristic/README.md`, the Needs lines of §§1.4 and 5.1, lines 92 and 419, say “ArithmeticTensorPrices Layer 9 (its section on price systems as local prices)”, whereas the routes at lines 94 and 421 use §9.4. The unit in `packages/PlanarPricesInPositiveCharacteristic/additions/price-systems-are-local-prices.md`, lines 1–3, supplies exactly that section. When applying the addition, use `ArithmeticTensorPrices §§8.4 and 9.4` in §1.4 and `ArithmeticTensorPrices §9.4` in §5.1.

The repair's explanation for retaining the layer references is consistent with the trees read: unmodified main ends that layer at §9.3. This is the previous small correction, retained for application with the supplier unit, not an unresolved mathematical prerequisite or a blocking finding.

## Verified sound

All six input files were read, including all 23 numbered README sections, their routes and Checks, all 25 Lean declarations and the supplier addition. All 15 seeded targets were rechecked. The earlier review's computed controls were retained only for unchanged statements; the changed passages and the previously defective boundary cases were recomputed below. No maintainer notes were supplied. No previous blocking finding was marked not actionable.

Previous remarks were checked individually:

| Earlier remark | Status | Repaired passage and verification |
|---|---|---|
| F01: empty rootless maps | Repaired | §2.2(c), README line 155, now says “on a nonempty map without a root”; (d), line 156, says “on a nonempty map in which no vertex carries the terminal 0”. The new Check at line 180 gives the unique passing empty labelling. `NameScheme.rooted` and `PanelCert.rooted` require a vertex before producing a root. |
| F02: negative multipliers | Repaired | §2.2(f), line 158: “by a natural number c ≤ 2^(k_0)”. This matches OAI26lib D/SeparatorGraded.lean, `Numeric.scale`, lines 239–240. Products by 0 and 1 are 0 and the original amount; −1 is outside the quantified carrier. |
| F03: doubled area | Repaired | The Check at line 179 now gives “x₁y₂ − x₂y₁”, and the route at line 168 says “half a sum of squares”. The standard-basis parallelogram has ordinary signed area 1, while D/Disk.lean's explicitly doubled `area` has value 2. Both the witness and the route have been rescaled. |
| F04: zero-site polygon | Repaired | §2.3, line 186: “N ≥ 0”; line 188 adds “none when N = 0”. The Check at line 222 has one empty internal state, weight 1, energy 0 and evaluation 1. This agrees with `Polygon (N w s : ℕ)` and the unrestricted `initial` theorem. |
| C01: precise supplier references | Not applied; retained as C01 above | The two layer references remain. Their named mathematical input is present as the §9.4 addition, and the routes and supplier contract already cite it. |
| N01: temporary publication status | Repaired | Scope and ownership, line 632: “They are owned here, as the theory of local certificates and polygons common to both readings.” The former publication-status sentence is gone. |

The repaired patterns were searched through the rest of the package. No further unconditional root exclusion, negative multiplier domain, doubled ordinary-area witness or positive-only polygon definition was found. The empty-map exclusions leave the positive certificate statements intact. The bound and recursion in §3.2 require positive terminal count and therefore do not invoke straightening on a zero-site polygon. Both sides of the disk identity use the same area convention. Nonzero additivity and live menus retain the qualifications repaired before this round.

Principles: the residue obstruction is for every m ≥ 2, including 2, 3 and composite moduli; field statements do not impose finiteness or perfectness. No admitted data, `set_option`, foreign-roadmap import, machine path, copied expressive passage or supplier gap was found. The finite certificate and derivability statements are mathematical existence and bound statements; no executable implementation is supplied. This is a new roadmap, with no second copy on main. Its lowest carriers are pinned coordinate tensors and spectra. `core = true` agrees with its tensor algebra and metric geometry subject and the main repository's filing rule.

### Seeded source checks

All source files below were read as text; external Lean proofs were not built. OAI26lib is the development at commit 25d68c0. In particular, fetching D/SeparatorSpec.lean at that commit returned the same content hash as the cached file previously labelled `main`; the root-certificate verification is now tied to the recorded commit. No manifest field was changed. No author-flagged unverified locator was found, and all cited works have manifest entries.

| Sampled target | Locator actually opened | Support and hypotheses |
|---|---|---|
| 1.1 Dual tests outside number fields | OAI26lib TensorPrice/Basic.lean `ShortEntry`, lines 28–39; FF/NonTree.lean `span`, lines 34–54; pinned dual-separation theorem below | The source span theorem is over a prime field. The package explicitly proves its extension: outside number fields every entry is short, and vector-space quotients satisfy the projectivity needed for dual separation. Both directions use the same finite test set and entropy bound. |
| 1.2 Dual-test prices give price systems | OAI26lib FF/Existence.lean `log`, lines 30–47, and `laws`, lines 49–62; SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | The sum penalty is the width, multiplicativity is on nonzero tensors, and padding/grouping identifies the stated price system. The pull-back API follows by composing the finite site maps in the transaction definition. |
| 1.3 Price systems are dual-test prices outside number fields | Basic.lean `ShortEntry`; NonTree.lean `span`; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.4, 5.1 | A derived comparison, not a quotation of an all-field source theorem. The retraction fixes a finite live menu; scalar multiples remain restrictions; the error after division by n is δ(S₀)ε. The zero tensor and zero-scale cases are handled separately. |
| 1.4 Dual-test prices as local prices | §1.2; addition ArithmeticTensorPrices §9.4, especially route steps 2–4; main §§8.1–8.4 | Changing 0 to −∞ gives the full flexible-price and exact block-family laws. The addition is stated for arbitrary fields and pseudometric spaces and imposes no extra metric hypothesis. |
| 2.2 Local certificates on port maps | OAI26lib D/Disk.lean `Flow`, `Disk`, `OpenLift`, `Limited`, `Panel`, lines 57–84; DiskSpec.lean, lines 22–57; SeparatorSpec.lean, lines 46–141; SeparatorGraded.lean `Numeric`, lines 232–246; MesoSpec.lean, lines 74–94 | All seven interfaces match their stated domains and bounds after the repairs. Root exclusions have a nonempty domain, multipliers are natural, and ordinary area is half the source's `area`. SeparatorConstruction.lean `certificate` and `HasSeparator.assemblyStep`, lines 34–38 and 97–104, give the displayed K. |
| 2.4 The inputs at m | OAI26lib FF/NoPatch.lean `no_patch`, lines 23–35; D/HostSimulate.lean `Host.stepFlavor`, lines 457–462; GrammarStep.lean `PatchImpliesCompression.stepFlavor`, lines 709–717; PhaseA.lean, lines 143–151; PhaseBOutput.lean, lines 540–548 | The four assembly inputs are flavour-parametric. Compression needs panel certificates, open lifts, sparsity and separators; Phase A needs sparsity and mesoscopic separators. These are precisely the cited §2.2 clauses. The two thresholds precede the universal scale and host/soup quantifiers. |
| 3.2 An exact resolution gives the patch rule | OAI26lib FF/Exact.lean `Expanded`, `of_thin`, `of_spot`, `depth_lemma`, `straighten`, and proof of `impossible`, lines 45–188 | The source uses positive denominators, positive terminals, an eventual width threshold, C+8, and denominator 2D for both children and crossing terms. The polygon bounds, masks and M=1 assembly agree. The package uses the same congruence, not an approximate real identity. |
| 3.3 No exact resolution modulo any m ≥ 2 | OAI26lib FF/Exact.lean `Resolution`, lines 33–39, and `impossible`, lines 163–188; §3.1 | The modulus hypothesis is exactly m ≥ 2. The real-exponent cheap bound is converted to the floor bound using denominator 2D, not by dropping the floor. Reduction modulo a divisor and bounded residue representatives also cover composite m. |
| 4.1 Non-tree dual-test prices and cheap resolutions | OAI26lib FF/NonTree.lean `buy`, lines 74–87, `table`, lines 125–154, `non_tree`, lines 158–190; supplier four-point criterion | The source proves the prime-field case. The written converse for non-number fields uses §1.1, live-menu separation and scalar absorption into the four tables. The forward implication uses positive scale and the supplier's relabelling clause. |
| 4.2 From four sites to the plane | OAI26lib Cube/Geodesic.lean `Geometry`, lines 22–31, and `plane`, line 122 onward; ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | The supplier supplies the closed metric class theorem, insertion and compactness. The package supplies pull-backs and a common bound D for all finite-set extensions. The intersection is over a nonempty directed family of closed subsets of a compact set. |
| 4.3 Planar dual-test prices in characteristic p | OAI26lib FF/Spec.lean `Existence`, lines 17–19; FF/Existence.lean instance, lines 64–70 | The field is arbitrary with characteristic p and p prime. The source extends along `ZMod.castHom`; it does not restrict K to a finite field. The wire coefficients 0 and 1 are preserved. |
| 5.2 The shared-bit price on convex sets | SpectralPointsOfPlacedTensors §§7.2–7.4 and 8.3, README lines 602–648 and 712–753; OAI26 Theorem 5.3, printed pp. 25–26 | The supplier explicitly states the arbitrary-convex-subset five-law theorem and its price-system consequence. The package verifies its remaining joint-convexity hypothesis using §5.1 and the diagonal support of grouped labels. OAI26 itself states the whole-flat case, not the stronger convex-subset statement; this distinction is retained in the human scope question. |
| 5.3 Minimal dual-test prices are homogeneous | ArithmeticTensorPricesPartII §8.4(c); §5.1; pinned compact-intersection and Zorn declarations | Compactness is asserted even when P is empty, but existence of a minimal element requires P nonempty. For a nonempty chain the lower sets form the required compact family; for the empty chain choose any element of P. D_a has inverse D_(1/a), and minimality changes D_a p ≤ p into equality. |
| 6.1 The five forms and their equivalence | OAI26TCD Definition 2.18 and Theorem 2.20, printed p. 15, lines 779–802; its TeX lines 1273–1280; OAI26lib FF/Spec.lean | The manuscript supplies the finite-set spectral form and positive scale. The TeX confirms the algebraic closure lost in PDF extraction. It is not cited as proving the five-way equivalence: each implication has an explicit local/supplier route. |
| 6.4 Every field | §§4.3, 5.2, 5.4, 6.2; ArithmeticTensorPricesPartII §§8.4(d), 9.3; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2 | Positive characteristic comes from this package; characteristic zero is imported. The universal shared-bit assertion uses §5.2, and the spectral form needs at least two points to ensure V₁(S) > 0. The source comparison with OAI26 Theorems 1.1–1.2, printed pp. 2–3, correctly distinguishes its broader Hilbert-space assertion. |

Additional source reading checked the repaired initial-polygon theorem (D/PatchInitial.lean `initial`, lines 96–100), the unrestricted natural N in D/PatchPolygon.lean `Polygon`, lines 325–330, and the slot area identity in D/DiskRouting.lean `RowOk.area_sq`, line 649. The source uses doubled area there, so the repaired “half a sum of squares” is correct. The unchanged §2.1 residue substitutions, §2.5 diagonal assembly, §3.1 residue lifting, §5.1 convexity, §5.4 conversion and §§6.2–6.3 consequences were also checked against their stated providers.

### Adversarial mathematics

These are computations of conventions, degenerate cases and negative controls, together with the proof-route checks above. Finite tests are not presented as proofs of the asymptotic existence or nonexistence theorems. All sampled targets, headlines and repaired assertions are represented.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary: nonzero additivity | Zero and length-one binary wire | p(0⊗T)=0; p(0)+p(T)=1 | Nonzero restriction correctly excludes this equality | None |
| 1.1 Dual tests and span, both directions | Q={(1,5)}, t=(1,0), c=1 over ℚ and 𝔽₃ | Short rational annihilators: only (0,0), yet t∉span Q; over 𝔽₃, (1,1)·(1,5)=0 and (1,1)·t=1; for t∈Q both pairings vanish together | Non-number-field hypothesis distinguishes the cases | None |
| 1.1 Negative entropy and zero tensor | b=−1; empty Q | #Q≤1/2 forces #Q=0; span Q={0}; every test gives 0 on t=0 | Correct boundary | None |
| 1.2 Price system and pull-back | Two diagonal rank-one blocks at distance g; constant site map | Prices 0,0; sum price g; constant-map distances and prices 0 | Sum constant is attained; collapse agrees | None |
| 1.3 Inverse comparison | Cut {1,2} on four sites over 𝔽₂ and 𝔽₃ | Pairing sums 0,2,2; reconstructed zero price 0 and crossing-cut binary wire price 1 | Inverse preserves values; not every price is non-tree | None |
| 1.4 and addition §9.4 | g=1, zero summand; g=0 | soft₁(0,0)=1; soft₁(1,−∞)=1; wrong zero convention gives log₂3=1.584963; soft₀(0,0)=0 | Full law needs −∞ at zero | None |
| 2.1 Residue reading | One contribution at pin 1, none at pin 0 | Dyadic value 1/2; residue-2 value 0 | Readings differ at modulus 2 | None |
| 2.1 Nearness | (7,1), (7,2), m=3; ε<0 | 7−1−3·2=0; min abs(5−3z)=1>1/4; abs ≥0>ε | Sign and modulus correct | None |
| 2.2(a) Open lifts | One vertex, all four stubs exposed, boundary x,y,−x,−y | Boundary sum 0; lift equal to boundary; both ordinary areas 1 for standard-basis x,y | Identity uses one convention | None |
| 2.2(b) Limited maps | Noninterlaced versus interlaced loops | Area 0 versus x₁y₂−x₂y₁; the latter pairing has rank 2; 0 arcs≤200(1+k) in singleton partition | Limited by 0 versus limited by 2, not by 1 | None |
| 2.2(c),(d) Root exclusions | V=∅, M=0 or 1; one rootless vertex | Empty labellings 1, passing labellings 1; nonempty rootless passing labellings 0 by `rooted` | Repaired exclusions give no contradictory demand on ∅ | F01 repaired |
| 2.2(c) Positive names and totals | One root, M=1, weight 2, B=2 | Name 0; total 2=Σ weights | Positive case unchanged | None |
| 2.2(d) Positive panel | One vertex, four stubs, terminal 0 | Exposed vector 0; disk areas 0=0; terminal count 1 | Panel domain nonvacuous | None |
| 2.2(e) Separators | a=0, two vertices; empty map; a=1 | K=1; singleton parts give crossing count 2 and 0·2≤2; empty cut gives 0≤Kk; K at a=1 is 9·1025^32768 | Zero-shrink and empty cases agree | None |
| 2.2(f) Multipliers | x=1; c=−1,0,1 | −1∉ℕ; permitted products 0 and 1 | Negative counterexample excluded by carrier | F02 repaired |
| 2.2(f) Growth and comparisons | x=y=2^(k_n); k₀≤k_n; separately x=1,y=2 | x+y=2^(k_n+1)≤2^(k_(n+1)); cx≤2^(2k_n)≤2^(k_n^32); comparison bits 1,1,0 | Outputs fit next grade | None |
| 2.2(g) Mesoscopic bounds | T≥1, displayed a,Q,b,K | log₂(2a)=2·10^900 T+1≤10^902 T; log₂(4Q)=10^902 T+2≤10^905 T; log₂ size bound <(11·4096·10^905+10^902)T+3≤10^950 T | Constants satisfy all three conditions | None |
| 2.2 Area Check and slot route | x=(1,0),y=(0,1); x=(2,1),y=(−1,3); slot t=2 | Ordinary areas 1 and 7; doubled source areas 2 and 14; slot ordinary area t²/2=2, source t²=4 | Both repaired passages use ordinary area | F03 repaired |
| 2.3(a) Empty initial patch | K=s=0, w=0 or 1 | N=4K=0; state count 1=2^0; weight 1; evaluation 1=empty partition product | Output now admitted by definition | F04 repaired |
| 2.3(b) Zero energy | N=0; N=1 with one loop | Energies 0≤0 and 0≤ℓ; loop potential 0·1=0 | No zero-site failure | None |
| 2.3(c),(d) Thinness and digits | N=4, k=floor(w/17), w=17,100,1000; residue 4 mod 5 | Cut bounds 1104≤1105, 6480≤6500, 64928≤65000; piece width 302w≤1000w; 1+1+1+1+0=4 | Bounds and congruence agree | None |
| 2.3(e) Children | N=5, sites 0<1<2<3, k=3,u=v=1 | Crossing potential 12; side potentials 8,10; energy 36→18; drop 18≥3 | Both uncrossing directions decrease energy | None |
| 2.3(f) Masks | Pair (5,1), width 3 masked at width 2 | 5<8 but 5≥4; masked weight and boundary value 0 | Support truncation works | None |
| 2.4–2.5 Inputs and contradiction | m=1,2,3,6 | Phase errors 1/4+1/4=1/2; minimum abs(1−mz) is 0,1,1,1 respectively | Contradiction for every required modulus | None |
| 3.1 Exact/cheap comparison | m=1; lift −1 mod 3; w=7,D=2 | Empty sum works mod 1; −1 lifts to 2≤2¹; counts 8 versus 11.313708; at 2D count 3.363586≤8 | Both directions respect floor and thresholds | None |
| 3.1 Binor control | All 16 binary coordinates over ℤ, 𝔽₂, 𝔽₃, ℤ/6 | 0 mismatches in each ring; at 0110, left 0 and right 1−1=0 (1+1=0 in 𝔽₂) | D=1 expansion survives characteristic 2 | None |
| 3.2 Recursion | w=100,k=40,D=3; K=1,w=17 | floor(40/6)+floor(100/6)=22≤33; 32·256·17=139264<278529·1 | Count and energy induction bounds hold | None |
| 3.2 Zero-site boundary | K=0, N=0 | Positive terminal requirement would be 0<s≤0, with no solution | No invalid recursion at N=0 | None |
| 3.3 Exact obstruction | m=2,3,6; D=1 | Diagonal would require 1≤1/2; D=1 uses exactly 2^w terms against bound 2^w | Negation is for some D, not every D | None |
| 4.1 Non-tree criterion | Cut model and cyclic square | Pairing sums 0,2,2 versus 2√2,2,2; strict square margin 0.828427 | Existential and universal claims distinguished | None |
| 4.2 Finite sets to plane | o=(0,0), S={o,(1,0)}, x=(2,0), y=(0,3); coincident points | Projected distance 1≤5+√13=8.605551; coincident distance 0 | Common bound and diagonal convention hold | None |
| 4.3 Field extension | 𝔽₂→𝔽₂(t), 𝔽₃→𝔽̄₃ | Entries 0,1 map to 0,1; length-one binary wire remains price 1 | Infinite and imperfect fields are included | None |
| 5.1 Joint convexity | Midpoint wire; t=0; zero tensor | √2≤(2+2)/2=2; endpoint H=H; zero 0≤0 | Correct coefficients and zero case | None |
| 5.2 Shared bit | Empty C; singleton; unit segment; square; equilateral triangle; tetrahedron | No nonempty S in empty C; values 0,1,2,1.5, 3(π−acos(1/3))/π=1.824520 | Stated normalisation agrees | None |
| 5.2 Wrong model and grouping | Triangle plus centre; two binary legs at one site | Star value 1+1/√3=1.577350≠1.5; support {00,11} maps to {0,1}; mixed coordinates map to 0 | Wrong shared-bit model excluded; repeated sites handled | None |
| 5.3 Minimality and homogeneity | Unit wire a=1/2,1,2; triangle at a=1/2; empty P | D_a value a⁻¹a=1; triangle 1.707107→0.853553; empty P has 0 minimal elements and is excluded from existence | Correct inverse and existence qualification | None |
| 5.4 Geometric conversion | Square label dilated by 3; entry-size candidate | Price 2→6; unit wire geometric price 1 versus entry-size price 0 | Homogeneity and width distinguish the construction | None |
| 6.1 Five forms | Two sites distance ℓ; square scale 2; triangle flattening | Rank wire value 2 gives a=ℓ; 2log₂√2=1; 2log₂(2^(√2/2))=√2; flattening prices a,a,0 cannot give three positive distances | Scale and non-example agree | None |
| 6.2–6.3 Characteristic-p consequences | p=2,3; three square corners | Obstruction margin 1/2 in both; half-distance square sums √2,1,1; triangle V₁=1.707107 between √2 and 2 | No exceptional prime or wrong corner | None |
| 6.4 Every field | ℚ, 𝔽₂; empty/singleton sets | Unit wire 1; square shared bit 2; δ(∅)=δ({a})=0=V₁ | Characteristic branches and boundary values agree | None |

The 18 non-theorem Lean declarations have real bodies or explicit structural laws. Their additional computed controls are: a binary two-party label has coefficients 1 at 00,11 and 0 at 01,10; a singleton level-0 label has no coordinates and is zero, while the empty-site label is scalar 1. Padding a binary wire adds dimension 1, giving (2,2,1), and moving sites by the identity preserves its two nonzero coordinates. A diagonal block pair sums to rank 2; two rank-one tensors sharing a row fail `IsBlockFamily` and sum to rank 1. The zero price fails the length-one wire law (0≠1), while twice a price gives wire value 2≠1. `softMax` sends empty/all-bottom families to −∞ and gives soft₂(2,0)=3.169925, against 4.643856 for the wrong unscaled exponent. At w=0 both crossing and square tensors have dimension 1 at each party and coefficient 1. The trivial absolute value is 0 at 0 and 1 at every nonzero scalar; it allows all field matrices as integral restrictions. These controls also check the −∞/zero distinction in the flexible, local and geometric predicates.

### Supplier and ownership audit

Cross-roadmap citations were resolved again against main a47988c6 and the supplied open heads, using the roadmap search and show commands. ArithmeticTensorPrices is read on main; its open copies #5447 and #7134 were checked for overlapping ownership and disappearing ids. ArithmeticTensorPricesPartII is #6991, and SpectralPointsOfPlacedTensors is #6836 (the section check identifies head 811058e). There is no dropped cited id, conflicting addition of §9.4 or competing revision of this package in the supplied heads. The board-package index contains no additional package entry to resolve.

The table includes every cross-roadmap prerequisite of the changed sections and supplier addition, and also the other sections' supplier uses. A grouped list in one row denotes one citation, not omitted sections. File locators in the notes are in the named roadmap's `README.md`; the open-file reader's extra header is excluded from line numbers.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Lines 775–788: short entries, tests and asymptotic spans. |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Nonzero additivity, wire and sum laws. |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes, #6836 | yes | Lines 78–82, 305–317, 410–421: grouping, prices, padding and systems. |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Finite live menu, transported transactions. |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes, #6836 | yes | Grouping, ordinary-sum bound and invariance. |
| 1.3 Check | AsymptoticSpectra §3.2 | yes, main | yes | Lines 667–679: flattening rank for a nonempty proper cut. |
| 1.4 | ArithmeticTensorPrices §8.4 and Layer 9, named §9.4 | main plus addition | yes | Main lines 577–600 define local prices; addition gives the converse. C01 concerns precision only. |
| Addition 9.4 | ArithmeticTensorPrices §§8.1–8.4 | yes, main | yes | Lines 525–600: soft maxima, block families, flexible/local prices. |
| Addition 9.4 | SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | yes, #6836 | yes | Grouping, direct-sum restriction, positive normalisation and zero-scale case. |
| 2.1 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Flavour-dependent definitions have the five stated substitutions. |
| 2.2 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Lines 690–697 define scales, derivability and maps, including ordinary signed area. |
| 2.3 | ArithmeticTensorPrices §5.1 | yes, main | yes | Lines 370–374 give four-table contractions and load. |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Patches, rules, disks, partition functions. |
| 2.4 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Scale, host, soup and compression interfaces; new local inputs are §2.2. |
| 2.5 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Arbitrarily large scales and diagonal assembly. |
| 3.1 | ArithmeticTensorPrices §5.1 | yes, main | yes | Four integral tables and height bound. |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1, 9.2 | yes, #6836 | yes | Crossing, square terms, exact 2^w expansion and cheap-resolution quantifiers. |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes, #6991 | yes | Patch-rule definition, positive terminal count. |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | yes, #6836 | yes | Crossing coefficients and contraction form. |
| 3.3 alternate route | ArithmeticTensorPricesPartII §§9.2(b), 2.3(b) | yes, #6991 | yes | Product-formula price over ℚ and descent along ℤ→𝔽_p. |
| 3.3 alternate route | ArithmeticTensorPrices §9.3(d) | yes, main | yes | Geometric price excludes cheap resolutions. |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Separation of finite live menus on nonempty finite sites. |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes, #6836 | yes | Positive scale, diameter bound and relabelled crossing criterion. |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes, #6991 | yes | Lines 536–586 and 775–788: wire laws, four metric-class properties, compactness/insertion. |
| 4.2 Check | SpectralPointsOfPlacedTensors §9.3 | yes, #6836 | yes | Three-point tripod decomposition. |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Change along an embedding of fields, preserving wire values. |
| 5.1 | ArithmeticTensorPrices Layer 9, named §9.4 | addition | yes | Arbitrary-pseudometric-space conversion. |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | yes, #6991 | yes | Lines 44–47: nonzero tensor, nonarchimedean local price and pair-width interpolation. |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | yes, #6836 | yes | Grouped labels, four shared-bit laws, V₁ and convex-subset characterisation. |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Compact price sets and colocation value 0. |
| 5.4 | ArithmeticTensorPrices §8.5 | yes, main | yes | Local at V₁ plus positive homogeneity. |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | yes, main | yes | Geometric, price-system and crossing consequences. |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | yes, #6991 | yes | Field extension and wire preservation. |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | yes, #6836 | yes | Positive normalisation, finite models and criterion. |
| 6.1 | AsymptoticSpectra §3.1 | yes, main | yes | Lines 575–590: native tensor spectrum, at least two parties. |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | yes, main | yes | Wire values and local-price consequences. |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes, #6836 | yes | Finite models, V₁ and obstruction. |
| 6.3 alternate route | ArithmeticTensorPricesPartII §§9.2(b), 2.3(b) | yes, #6991 | yes | Arithmetic price and residue construction. |
| 6.3 alternate route | ArithmeticTensorPrices §9.3 | yes, main | yes | Local-to-planar-system conversion. |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | yes, #6991 | yes | Characteristic-zero existence, imported by name and section. |
| 6.4 | ArithmeticTensorPrices §9.3 | yes, main | yes | Consequences over any field once a geometric price exists. |
| 6.4 | SpectralPointsOfPlacedTensors §9.2 | yes, #6836 | yes | Negating cheap resolutions negates the universal four-point assertion. |
| Scope comparison | ArithmeticTensorPricesPartII §9.0(a) | yes, #6991 | yes | Separate conic-profile route over ℂ; not ownership of the package's general comparison. |

The prescribed commands returned:

```text
depcheck: 60 roadmaps, 215 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE or moved line. Every Needs line and layer dependency paragraph was read. The addition belongs in ArithmeticTensorPrices Layer 9, is general in K and X, occupies the next free id after §9.3, and cites only inputs it uses. The main supplier's Lean docstring explicitly leaves Layer 9 laws unstated, so its established practice does not require an appended signature for this addition. No existing supplier line is changed by the unit.

Object searches covered main, the open roadmap service, the board package tree and both pinned libraries. Searches for local-price structures, price systems, shared-bit prices, wire pseudometrics and cheap/exact resolutions found no pinned theorem realising these seven new headlines. Coordinate tensors, spectra and intrinsic volumes are imported and cited. Repeated elementary supplier carrier bodies have this package's namespace; no fully qualified name is duplicated from another roadmap. The open scopes and the main scopes of ArithmeticTensorPrices, BilinearComplexityAndBorderRank and ComparisonSortingAndSelection were read directly, rather than inferred from vocabulary scores.

Overlap check: read ArithmeticTensorPricesPartII (#6991), SpectralPointsOfPlacedTensors (#6836), ArithmeticTensorPrices (main, #5447 and #7134), GaussianModelsFromPlanarPricesPartII (#7258), BilinearComplexityAndBorderRank (main), and ComparisonSortingAndSelection (main). Owners: dual-test laws, characteristic-zero existence and tensor-free metric theorem — ArithmeticTensorPricesPartII; grouping, price systems, V₁ characterisation and crossing criterion — SpectralPointsOfPlacedTensors; local/geometric price definitions and added converse §9.4 — ArithmeticTensorPrices; native tensors and spectra — AsymptoticSpectra/Tau Ceti. BilinearComplexityAndBorderRank shares the underlying tensors but owns border-rank results; GaussianModelsFromPlanarPricesPartII owns subsequent Gaussian realisations; ComparisonSortingAndSelection shares no construction. The general local-certificate and polygon interfaces are owned here, with their relation to the earlier diagonal argument stated explicitly.

### Pinned declarations and Lean acceptance test

These declarations were opened at the pins; the qualifications in the last column were checked against their uses.

| Declaration | Pinned file and line | Content checked |
|---|---|---|
| `Submodule.exists_dual_map_eq_bot_of_notMem` | `Mathlib/LinearAlgebra/Dual/Lemmas.lean:351` | Separates a vector outside a submodule when the quotient is projective; field vector spaces qualify. |
| `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` | `Mathlib/Topology/Compactness/Compact.lean:314` | Nonempty index type; reverse-inclusion direction; nonempty, compact and closed members. |
| `zorn_ge₀` | `Mathlib/Order/Zorn.lean:112` | Generated order dual of `zorn_le₀`; lower bounds for every chain, including the empty one. |
| `ZMod.castHom` | `Mathlib/Data/ZMod/Basic.lean:330` | Ring hom under divisibility and characteristic; a prime-field domain embeds in a field. |
| `NumberField` | `Mathlib/NumberTheory/NumberField/Basic.lean:47` | Characteristic zero and finite ℚ-dimension. |
| `AlgebraicClosure`, `CharP` | `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127`; `Mathlib/Algebra/CharP/Defs.lean:48` | Native closure and characteristic structures; prime/field binders remain in the signatures. |
| `ZMod`, `EuclideanSpace`, `Convex` | `Mathlib/Data/ZMod/Defs.lean:138`; `Mathlib/Analysis/InnerProductSpace/PiL2.lean:113`; `Mathlib/Analysis/Convex/Basic.lean:53` | ZMod 0 is ℤ; Euclidean space is the L² function space; convexity alone does not require nonemptiness. |
| `AbsoluteValue.trivial`, `IsNonarchimedean` | `Mathlib/Algebra/Order/AbsoluteValue/Basic.lean:304`; `Mathlib/Algebra/Order/Ring/Basic.lean:108` | The 0/1 function and maximum triangle inequality. Decidability is representational, not a mathematical field restriction. |
| `TauCeti.CoordTensor`, `restrictLE` | `TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99,251` | Native dimension function and coefficient array; dimensions may be zero. Restriction uses one local matrix per party and does not provide grouping along a noninjective map of party types. |
| `TauCeti.asymptoticSpectrum` | `TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32` | Addition, multiplication, one and restriction monotonicity on the actual tensor carrier. |
| `TauCeti.intrinsicVolume` | `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109` | Steiner-polynomial coefficient divided by ball volume; value 0 above ambient dimension. Geometric identification and dimension independence are supplied, not assumed from the name alone. |

`lake env lean` on the original acceptance file, from the pinned content environment, exited 0 with exactly seven `declaration uses sorry` warnings and no other warning. No missing Tau Ceti object file needed building. A fresh copy with `#check @name` for every one of the 25 declarations also exited 0. All types agree with the README. `pad` omits `[Field K]` because its coordinate transport needs no field operations; `moveSites` omits both `[Field K]` and `[DecidableEq X]` because it transports along an equivalence. Neither omission loses a mathematical hypothesis. All package-owned backticked names resolve to these declarations.

Every sorried theorem was probed with alternatives requiring `simp`, `rfl` or `infer_instance` to close the whole goal. All seven failed; none was solved. The pinned object searches and the declarations opened above supplied no single library lemma closing any headline. The file contains no boundary-case theorem, README Check restatement or stand-in for an unavailable dual-test carrier.

| README headline | Lean statement or stated obstruction | One-tactic result |
|---|---|---|
| No exact resolutions, §3.3 | `not_hasExactResolutionMod` | Unsolved |
| Planar dual-test prices, §§4.3, 6.4(a) | Module docstring lines 49–58: transaction/grouping carrier unavailable at the pins | No substitute inserted |
| Shared bit on convex sets, §5.2 | `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | Unsolved; convexity, field and nonempty finite set retained |
| Minimal planar prices are geometric, §5.4 | Named in module docstring with the same missing dual-test carrier | Geometric existence itself is stated |
| Five-way equivalence, §6.1 | Named in module docstring; its dual-test form is unavailable | The other four forms are stated through §§6.3–6.4 |
| Finite planar spectral form, §6.3 | `exists_spectralPoint_scale_mul_logb_eq_dist` | Unsolved; prime and at-least-two-point binders retained |
| Every-field geometric/system/spectral/crossing statements, §6.4(b),(c),(d),(f) | `exists_isGeometricPrice`, `exists_priceSystem_sharedBitPrice_eq`, `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist`, `not_hasCheapResolutions` | All four unsolved |

Three direct consumer probes also elaborated with only the original seven warnings. The spectral probe was:

```lean
example (K : Type*) [Field K] (S : Finset (EuclideanSpace ℝ (Fin 2)))
    (hS : 2 ≤ S.card) :
    ∃ F ∈ TauCeti.asymptoticSpectrum (TauCeti.CoordTensor.restrictLE :
      TauCeti.CoordTensor K S → _ → Prop), ∀ x y : S, x ≠ y →
      firstIntrinsicVolume S * Real.logb 2 (F (label {x, y} 2)) = dist x.val y.val :=
  exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist K S hS
```

The geometric-price probe required `open Classical in` at the declaration to supply `DecidableEq K` while elaborating its type; putting `classical` only inside the proof is too late for that type. This adds no field hypothesis. The exact-resolution probe unpacked the negation into a positive D for which the eventual resolution assertion fails; simplifying the dependent proof binder with `exists_prop` gives the expected conjunction. These are representation details, not defects in the package.

Downstream use: exact crossing obstruction (summary and §3.3), 6 clauses: modulus m ≥ 2 → §3.3; positive D → §3.1 and `HasExactResolutionMod`; failure at arbitrarily large widths → negation of its `∀ᶠ`; integral four-table contractions → ArithmeticTensorPrices §5.1 and the native definition; term/load/entry bounds → §3.1; coordinate congruence → `ZMod m`. The unpacked native statement elaborates.

Downstream use: finite planar Euclidean spectral points (summary and §6.4(d)), 6 clauses: arbitrary field → §6.4 and characteristic-zero supplier; finite set of at least two sites → §6.4(d); genuine spectral point → AsymptoticSpectra §3.1 and `TauCeti.asymptoticSpectrum`; binary wire → SpectralPointsOfPlacedTensors §1.2 and `label`; scale V₁ → §§5.2 and 6.2; every distinct endpoint pair → §6.4(d). The displayed native statement elaborates.

Downstream use: geometric prices from price systems and minimal dual-test prices (summary and §§1.4, 5.2–5.4), 7 clauses: arbitrary field/pseudometric sites → SpectralPointsOfPlacedTensors §5.1; zero value 0 → `PriceSystem`; replacement by −∞ → addition §9.4; trivial absolute value → `AbsoluteValue.trivial`; exact local block law → addition §9.4; width V₁ → §5.2; positive homogeneity → §5.3 and ArithmeticTensorPrices §8.5. Geometric existence elaborates on the native carriers; the dual-test version remains expressly unavailable for the documented carrier reason.

## Not verifiable

- The external OpenAI Lean development was read, not rebuilt. This review verifies the cited interfaces and relevant proof text, not the complete axiom closure of that development.
- Coverage of the arbitrary-convex-subset strengthening by maintainers' decision 1 remains unestablished. OAI26 Theorem 5.3 is a whole-flat theorem; OAI26lib `EuclideanPrice.lean` defines `DiagonalPriceLawsOn` and elementary subset laws, not that characterisation. The supplier states a detailed extension route, so the mathematical prerequisite is present; its scope status is a separate human question.
- GaussianModelsFromPlanarPrices was not among the readable main/open/package heads supplied. Its Part II was read, but the consumer-only conversion factor ln 2 in the package was not independently certified against the base roadmap.
- The package author's identity is not specified in the package metadata. No match or mismatch with the source author OpenAI is inferred.

Automatic checks set aside as false positives: the two unresolved `PriceSystem.*` names are package declarations verified by elaboration; ArithmeticTensorPrices §9.4 is the supplied addition; the omitted field/decidability binders of `pad` and `moveSites` are not needed by those bodies. No dependency or section failure was set aside.

Source independence: 23 sampled/additional passages compared with the three recorded works and the cited supplier texts; no copied expressive passage, table or figure found. Beyond the 15 seeded targets, comparisons covered the summary, residue definitions, polygon definition, diagonal route, exact-resolution definition, joint-convexity route, geometric conversion and Lean resolution docstring. Largest share: OAI26lib, 14 of 17 source occurrences across 15 locator/comparison paragraphs, excluding bibliography. Its module statements and organisation, and OAI26's contents on printed p. 6, were compared: the six layers do not reproduce the source's sixteen sections. The prerequisite chains §§2.2→2.4→2.5, §§2.3→3.2→3.3→4.3 and §§5.1→5.2→5.4 force the corresponding order.

Research link: OpenAI (2026), OAI26TCD Theorem 2.20, printed p. 15, uses finite planar spectral functionals for tensor comparisons in the divisor argument. OAI26lib FF/Existence.lean supplies the characteristic-p planar price used by RankTests/Rectangles/Shear.lean `shear_hard`, lines 66–69. The connection is to asymptotic tensor spectra and function-field arithmetic, as read in those sources.

Scope: POSSIBLY OUT OF SCOPE — Decision 1 covers the OpenAI formal tensor-geometry development, its unrefereed source and its research use. The field is mathematics and the pinned tensor/spectrum contact is concrete. Coverage of the stronger arbitrary-convex-subset headline §5.2 remains unverified: its supplier extends the whole-flat OAI26 Theorem 5.3. OAI26 and OAI26TCD identify themselves as OpenAI preprints; no refereed source for this strengthening was found in the cited works.

## Source issues

- **Misprint** in OAI26lib at D/SoupFast.lean, docstring of `PhaseB` (source-code module, no printed page): the source says approximation is modulo 2; it should be modulo the chosen flavour's modulus; affects nothing.
- **Misprint** in OAI26lib at D/GrammarSpec.lean, docstring of `HasCompression` (source-code module, no printed page): the source says the error is considered up to even integers; it should be considered up to multiples of the chosen modulus; affects nothing.

## For the human reviewers

- Determine whether decision 1 covers §5.2 on arbitrary convex subsets. SpectralPointsOfPlacedTensors §8.3 supplies an extension; OAI26 Theorem 5.3, p. 25, states the whole-flat case, and OAI26lib `EuclideanPrice.lean` supplies only subset laws.
- OAI26lib's `lean/LICENSE` is Apache-2.0. The manifest also attributes Apache-2.0 to the separate preprints, but that file alone does not settle their licence. No copied source passage or external Lean declaration was identified in this package.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0614ba5486fdae0f2c80eeebd5c57707b780c41a", "job": "REV-PKG-PlanarPricesInPositiveCharacteristic~3", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
