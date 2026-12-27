<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47698#issuecomment-8119451790 -->
Review (codex) of 9c49d8a

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Arithmetic geometry. OAI26lib is OpenAI’s formal repository (2026); OAI26TSF is its unrefereed Math Release preprint (2026), not a journal publication. Decision 1 covers the located formal headline and central notions. The extra headline 5.21(c), however, is argued here and was not located as a proved declaration or the same manuscript theorem. No refereed source for that exact addition was found in the supplied sources. The decision’s coverage of that addition needs human interpretation.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 32 passages compared with 2 sources: 15 seeded targets, 5 further sections and 12 manuscript-comparison bullets. No copied prose, imported example list, figure or numerical table found. OAI26lib has the largest share, 24 of 24 numbered-target locator paragraphs; OAI26TSF supplies the separate comparison. Its printed contents and the formal files’ module/dependency organization were read. The six layers follow mathematical needs: approximation → prescription → harvest/release; sparse sections → conjugation → pair step; blocks → roots/templates → local targets → origin → preparation/stage. They do not reproduce the manuscript’s chapter scopes or its order of origin, orbit, spanning and lifting.

**Research link:** The README and OpenAI (2026), OAI26TSF Proposition 2.4 and §§2.4–2.8, connect points on torsors with prescribed reductions to the period-bound approach to Tate–Shafarevich finiteness. OAI26lib Seed/Approx.lean states the elliptic-over-ℚ approximation theorem that this part develops.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Two direct suppliers have not entered the permitted earlier supply.

   The package cannot yet schedule its local torsion and theta-section inputs in the required supplier-before-consumer order. The Layer 1 Dependencies in `packages/EllipticCurveTorsorPointsPartIV/README.md`, line 415, consume EllipticCurveEnvironmentsPartIII §1.1 and EllipticCurveTorsorPointsPartIII §3.11, among other sections; the contracts at lines 897–899 and 921–923 consume their full interfaces. These sections do exist as board designs: `packages/EllipticCurveEnvironmentsPartIII/design/README.md`, lines 44–58, at [board pull request 47484, head b2de5b1](https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47484), and `packages/EllipticCurveTorsorPointsPartIII/design/README.md`, lines 330–342, at [board pull request 47505, head 681e4c1](https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47505). Neither roadmap is on content main or in its completed roadmaps, neither has an indexed content-roadmap pull request, and neither occurs anywhere in `merge-order/ORDER.txt`; this package occurs at line 641. A readable board design establishes the intended mathematics but does not put that supplier in the permitted earlier supply.

   Complete the supplier intake needed to place both roadmaps before this package, and then validate these same citations against that supply. Keep the existing owners and statements: replacing their theories by local copies would introduce duplication. This is a package dependency hold, not a request that an unaccepted design already occupy the merge order. It is distinct from the external two-owner circuit discussed under the earlier findings below. For example, after intake, 1.1 must still receive the unit-multiplication law from EllipticCurveEnvironmentsPartIII §1.1(d), and 2.10 must receive the stated root-discriminant bound from EllipticCurveTorsorPointsPartIII §2.10(b).

2. **F02** (P2) Multiplication by a local unit preserves the disc radius only inside the formal neighbourhood.

   The final supplier contract promises a false global law. In `packages/EllipticCurveTorsorPointsPartIV/README.md`, line 923, it says “ρ(nP) = ρ(P) when |n| = 1” without the condition ρ(P) < 1. Take E: y² = x³ − x, a pad at the good prime 5, n = 2 and the nonzero point P = (0,0) of order two. Then |2|₅ = 1, ρ(P) = max(1,|0|₅)^(−1/2) = 1, but ρ(2P) = ρ(0) = 0. Thus the displayed equality reads 0 = 1.

   Restore “when ρ(P) < 1 and |n| = 1”, as `packages/EllipticCurveEnvironmentsPartIII/design/README.md` §1.1(d), line 54, states at board pull request 47484, head b2de5b1. The corrected clause excludes this point, while retaining the sample application: its V has ρ(V) = 1/p < 1. The applications in 1.1, 4.14 and 4.15 were checked; they already have the required small radius. Add the two-torsion computation as a negative control for the contracted law.

**Summary.** Possibly out of scope: the added headline 5.21(c) is argued here, rather than located in the formal developments covered by the maintainers’ decision. The approximation-input repair is sound, and the earlier external ownership dispute remains settled for this package. Two findings remain: two direct suppliers are outside the permitted earlier supply, and a supplier contract drops the small-radius hypothesis from a multiplication law; there is one small correction and no format note. The sampled targets agree with their sources, the filed statements are preserved, and `Suggested.lean` elaborates without warnings.

## C01 — The computed Siegel example applies the pad twice in its notation.

The first Check of 0.25, `packages/EllipticCurveTorsorPointsPartIV/README.md`, line 170, writes `F(z, i, e) = e(z)`, although (d), line 150, makes F complex-valued and subsequently applies e to F. Write `F(z, i, e) = z`, viewing the rational coordinate in ℂ. Then the displayed calculation is unchanged: the sixteen integers 0 through 15 occupy eight residue classes modulo 8, a repeated class gives difference ±8, and its 2-adic norm is 1/8. The archimedean upper bound is 32·exp(101), greater than 8. This is a notation correction to the Check, not a change to the theorem.

## Verified sound

### Earlier findings and the repair

The previous two findings were examined before the rest of the review. There were no maintainer notes to adjudicate.

| earlier finding | result | passage checked and evidence |
| --- | --- | --- |
| F01: unavailable approximation and embedding-counting contract | repaired | README 0.23–0.25 now state the general inputs and say, for example, “These statements belong with the equivariant functions and the approximation of sections of LocalDifferentsThroughEmbeddingsPartIII” (line 122). Section 1.8 states monotonicity and covering locally, using the existing definition of Often. Its Needs cite EllipticCurveTorsorPoints §3.13 and LocalDifferentsThroughEmbeddings §§1.2 and 4.11. The exact general finite-prime cost, strict congruence count and covering quantifiers were checked below. All former direct uses in 1.4, 1.6, 2.9, 3.11, 3.12, 4.16 and 4.17 now reach these local sections. |
| F02: circular ownership of the general root-discriminant input | not repaired; settled as not actionable in this package | The current Part III design still says its relative span is “SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8(a)” (line 299), and its root-discriminant route still invokes §3.8(b) (line 303). Conversely, `packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/target.md`, lines 19–23 and 98–102, gives that general theorem to EllipticCurveTorsorPointsPartIII. Those two edges alone form a circuit outside this package. Here 1.8 needs only embedding arithmetic; 2.10 and 4.17 are downstream of it. The repair’s reason that editing this package cannot remove the external two-edge circuit is correct. F02 is not re-raised. |

The new sections were checked clause by clause, including their proof routes and Checks. The repaired pattern was searched throughout the package: LocalDifferentsThroughEmbeddingsPartIII now identifies the intended home of locally stated results rather than an unavailable consumed section. The independent eligibility problem for the two readable Part III designs is R01. No supplier addition was submitted: `additions.json` contains an empty list.

All 24 numbered mathematical sections, the opening conventions and statuses, dependency paragraphs, source comparison and contracts were read. For unchanged nonsampled material, the previous round’s computed adversarial rows were used and checked against the present text; a previous “sound” summary alone was not treated as evidence. In particular, the new Layer 0 and changed embedding-counting proof received a fresh pass. The seeded 15 targets were checked afresh. The earlier source table’s descriptions of landing as requiring k ≥ 1 and J ≤ p should not be carried forward: `force_landing` requires k ≤ p and the stated torsion/count hypotheses. Likewise the general local precision is 1 + (ν + 4 + 2b)ν; the value 41 is the ν = 4, b = 1 example.

No route-specific replacement for bad-prime theory, computational algorithm, sorry-valued datum or option override was found. The cluster and digit constructions state mathematical existence. The auxiliary construction includes primes 2 and 3 through ℓ(2) = 3 and ℓ(q) = 2 otherwise. The base roadmap is extended rather than re-planned, and this package is not a second copy of a roadmap on main. `metadata.toml` correctly has `topic = "math.NT"` and `core = true`.

### Seeded source verification

OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. Paths in this table are relative to its `lean/OAI/NumberTheory/` directory; SF abbreviates `ShaFiniteness`. The code has declaration locators, not printed theorem numbers or pages. These checks compare statements and the relevant proof steps; they do not claim an independent build of the external development.

| target | source opened | verified content |
| --- | --- | --- |
| 0.23 | SF/Adelic/CRT.lean: padV, IsRep, exists_rep, IsRep.unique, adelic_target; Adelic/Modulus.lean: modulus_deg, modulus_arch, modulus_fin; Pad/Iso.lean: PadIso, inv, padMap, map_padQ, map_local, toRep | representatives are indexed by absolute values, not ring maps; target lies in K ⊔ padQ; finite S, natural precisions, integrality away from S and archimedean cost A + Σ n log p. The prime-ideal correspondence is explicitly argued here using the supplier’s centre criterion. |
| 0.24 | SF/Adelic/Sections.lean: covariant_iff, basis_bound_fin, basis_bound_arch, section_target; Adelic/Conjugate.lean: conjFn, conjFn_mul, covariant_iff_conj; Adelic/Covariant.lean: mono, mul, add, sub, pow, smul, conj_map | arbitrary underlying map act suffices for the initial equivariance statements; multiplicativity is imposed for conjugation composition and field transport. Finite-dimensional D, equivariant spanning family, all x and all nonnegative ξ, ε, and the log-dimension loss agree. |
| 0.25 | SF/Adelic/Small.lean: round_integer, small_span; Adelic/Entropy.lean: approx_int, local_collision, coefficient_box, local_samples | small integral spanning family; strict integral approximation; collision threshold p^(kN·#ι) < #Ξ; additive F and k·#ι < μ·#Λ; exact archimedean loss μ log p + A + 1 + log N + log 2. The expanded proof in this package obtains integral approximation from PressureLawsAndTaggedPacketsPartIII §3.6(c). |
| 1.1 | SF/Seed/Distance.lean: rad, dst, samples; Seed/Sizes.lean: good_not_dvd_D, log_finrank_nonneg, log_finrank_map, log_finrank_sup | radius 1/p, strict ultrametric comparison, k ≤ p, padQ containment, good p prime to D, finite number-field degree. |
| 1.2 | SF/Seed/Marks.lean: Marks, pins, auto_pins, marks_pins | fields and PadIso transport; offset fixed by g; correction n(U − g∗U); injective prime-to-p torsion offsets yield separated marks. |
| 1.5 | SF/Seed/Clusters.lean: Clusters, exists_clusters, test | pairwise separation ≥ r, each exceptional packet has at most k elements; good p, k ≤ p, unit N, 2J < N² and #ι·k + 2 ≤ J; sum-zero conclusion and the two product lower bounds. |
| 1.6 | SF/Seed/Landing.lean: Landed, transport, template, probe, force_landing | J distinct zeros over K ⊔ padQ; transport; weak landing radius versus strict root-location radius; k ≤ p, torsion availability and count inequalities. k = 0 is allowed. |
| 1.8 | SF/Seed/Often.lean: Often.imp, Often.mono, often_cover; SF/Twist/Approx.lean: Often | field enlargement and weakening; finite nonempty covering family, invariance under fixer K, and the lower count at every pad; success is required at every extension of a counted restriction. |
| 2.9 | SF/Seed/Harvest.lean: Harvest, harvest | finite orbit container, all pads and all larger number fields in the frequency conclusion; even J, distinct good primes, torsion/count hypotheses and the cost divided by J. |
| 2.10 | SF/Seed/Release.lean: Harvest.field, division_extension, Harvest.release | J ≥ 3 for the field bound; n ≥ 1, support in S, p outside S and unramified base; n² degree factor, quadratic height division and root-discriminant sum. The supplier’s formula exists; its eligibility is R01. |
| 3.11 | SF/Seed/Sparse.lean: disk_bound, sparse_samples, sparse | good prime, samples at distance r, d > 0, strict count k·(#ι·k) < μd, and every term in the height budget. The new 0.25 supplies exactly the required additive congruence map. |
| 4.13 | SF/Seed/Auxiliary.lean: twoOrThree, Auxiliary | quantifier order in E, S, eventual u and Input; auxiliary split field, M² degree, exp(−P) height, P^220 cost, and padQ plus prime-to-q torsion fixer. The weak definition is labelled as an addition. |
| 4.15 | SF/Seed/Auxiliary/Roots.lean: sum_grid, card, root, sum_root, sep_root, probe; Auxiliary/Template.lean: template | m² distinct roots, sum zero, twisted permutation and fixed-root laws; exact separation and lower probe exponent 1 + (ν + 4 + 2b)ν. |
| 5.18 | SF/Seed/Prep.lean: Game, Wallet, Ready, Wallet.sup, Wallet.map, prepare | wallet bounds, compositum and conjugation, readiness at weight 4, and preparation for every g. The no-hardness variant is checked by following the auxiliary and splitting-field inputs rather than attributing a new theorem to prepare. |
| 5.21 | SF/Seed/Approx.lean: approx; SF/Twist/Approx.lean: Input, Fine, Often, Approx | original ordinary and switch quantifiers, both frequencies and heights, and all six Fine clauses agree. Clause (c) remains an explicitly added argument; its uniform n-bound is checked below. |

The two “located only” references were opened too: SF/Twist/Approx.lean, Input/Fine/Approx, and RankCircuits/Place/Complete.lean, placeAPI (OAI26lib extraction lines 88–97), including its approximation proof at lines 66–84. The closed class term is present in the source text. The five further prose comparisons used 1.3/Cheap, 1.4/Prescribe, 3.12/Move, 4.16/Auxiliary.Local and 5.19/Stage.

OAI26TSF was opened at Definition 2.2 (printed p. 17), Proposition 2.4 and (2.1) (p. 18), Proposition 2.6 (p. 19), Lemma 2.11 (p. 23), Lemma 2.13 (p. 28), Lemma 2.14 (p. 32), Lemma 2.16 (pp. 33–35), §§2.7–2.8 (pp. 35–37) and Definition 2.17 (p. 37). The twelve comparison bullets preserve the distinctions: conditional frequencies over F′, arbitrary torsion level, period only for switches, normal-closure ramification bounds, Jacobian and Frobenius-orbit routes, and the summed ordinary request. The manifest has one key per work and records the versions read. No extra source or manifest change was needed.

### Adversarial computations

The rows cover the new sections, all sampled targets, the headlines and every section directly witnessing a remark. Some scalar examples test an inequality rather than instantiate the enormous parameter u. Number fields have positive finite degree and characteristic zero; zero rings and inseparable extensions are excluded. In the applications J ≥ 2, primes are at least 2, and division has n ≥ 1. Natural subtraction is used only with the displayed count lower bounds.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.23(a), representatives | K = ℚ(i), p = 5 and 3 | at 5, two primes and two absolute values; at 3, one prime and one absolute value but two embeddings. Conflicting targets i, −i would force 1 = abs(2i) ≤ 1/3 | separates representatives from embeddings | none |
| 0.23(b), direction | K = ℚ, g complex conjugation, e′ = e∘g | e′(g z) = e(g²z) = e(z); inverse identity has the same value; g(padQ e) = padQ e′ | maps and inverse have correct direction | none |
| 0.23(c), cost | K = ℚ; S empty, then S = {2}, n₂ = 3, target 1 | empty finite cost is 0, z = 0 has size 0 ≤ exp(100); z = 1 has error 0 ≤ 1/8, outside-S norms 1, archimedean size 1 ≤ 8 exp(100). Divisor degree is (100 + 3 log 2) − 3 log 2 = 100 | normalization and empty-set case agree | none |
| 0.24(a)–(b), coordinates | constant functions, K = ℚ, bases 1 and √2 | rational constant 1 is fixed; g(√2) = −√2, so that proposed basis is not equivariant; 1 = (1/√2)√2 has coefficient outside ℚ | equivariant-basis hypothesis is necessary; both implications hold | none |
| 0.24(c), degenerate bounds | D = 0; ξ = 0; ε = 0 | f = target = 0, log dim = log 0 = 0, both finite sides 0 and archimedean left 0 ≤ exp(A + Σ n log p)ε; ξ = 0 gives left 0 for every x | no division by dimension or ξ | none |
| 0.25(a), rounding induction | N = 0, then general N ≥ 0 | 5/2 < exp(1); (10 + N)/4 ≤ (5 + N)/2 because right minus left is N/4 | induction fits the advertised small basis bound | none |
| 0.25(c)–(d), strict count | p = 2, N = #ι = #Λ = 1, k = 3, μ = 4; boundary k = 1, Ξ = {0,1} | 8 < 16; collision difference ±8 has norm 1/8 and archimedean size 8 ≤ 32 exp(101). Boundary count 2 = 2 gives difference norm 1 > 1/2 | strict threshold works; example’s F has a notation slip | C01 |
| 0.25(d), empty indices | Λ empty; ι empty with μ = 0 | strict condition is k·#ι < 0 in first case, and 0 < 0 in second, both false. For empty ι and μ = 1, #Λ = 1, z = 1 is nonzero and integral | no false nonzero vector in the zero space | none |
| 1.1, distance and samples | y² = x³ − 2, Q = (3,5), p = 5; k = 1 and attempted k = p+1 | 2Q = (129/100, −383/1000), abs(x(2Q)) = 25, ρ(2Q) = 1/5; r² = 1/25 < 1/5. Single sample Q has distance 0; attempted sample pB has distance 1/p² instead of 1/p | inverse square-root normalization and k ≤ p agree with the suppliers | R01 concerns supplier eligibility |
| 1.1, degrees | K = ℚ; K = L = ℚ(i) | log 1 = 0; log[K ⊔ L : ℚ] = log 2 < log 2 + log 2; conjugation preserves degree 2 | finite-degree convention consistent | none |
| supplier contract, unit multiplication | E: y² = x³ − x, p = 5, P = (0,0), n = 2 | abs₅(2) = 1; ρ(P) = 1; 2P = 0 so ρ(2P) = 0 ≠ 1 | contracted law is false without ρ(P) < 1; the supplier has that hypothesis | R02 |
| 1.2, pins | n = 0; g fixing K; general g | at n = 0 both pins equal ω and correction is 0; fixing g gives n(U − U) = 0; in general transported pin minus new pin is n(U − g∗U). Y − pin = n(Q₁ − ctr) − ω | correction and offset signs agree | none |
| 1.3, cheap versus tight | constant 1, p = 5, k = 1; d = 1 at origin | finite fee 1 > 1/5, while constant 5 has fee 1/5 and archimedean size exp(log 5); every degree-one multiple of σ₀ vanishes at 0 | cheap is not tight; free evaluation needs d ≥ 2 | none |
| 1.4, precision | p = 5, second prime 7 | 5^−3 = 1/125 < 1/25 = 5^−2; cost increment 3 log 5 + 3 log 7 = 3 log 35 | strict root comparison and finite-prime sum agree | none |
| 1.5, cluster product | p = 5, two possible packet neighbours; empty marks | r²r² = 1/625 = r^(2+2), versus isolated lower bound r² = 1/25; empty marked count is 0, leaving J ≥ 2 | packet bound and final-pair construction fit | none |
| 1.6, landing | p = 5, k = 2; k = 0 | error 1/3125 < template lower bound 1/625; for k = 0, 1/125 < 1/25 | strict perturbation gap survives the boundary case | none |
| 1.7, bulk | J = 2, unramified or ramified base | norm z = 1/5 gives abs(product λ) = 1/5 and its square 1/25 = abs(z)²; ramification index 2 gives norm z = 5^−1/2 ≥ 1/5 | uniformizer argument does not assume an unramified base | none |
| 1.8(a), enlargement and threshold | degree 2, relative degree 3; P^200 = 2 | 1/2 becomes 3/6; J = 4 gives (J−2)/J = 1/2, J = 3 gives 1/3 < 1/2; actual deficit 2/J = 1/(4X^30000) ≤ X^−20000 | counted extensions and required threshold agree | none |
| 1.8(b), covering | two conjugations swapping two embeddings, one success per pad | each of two pads has 1 success out of 2; the event occurs on 1 embedding out of 2, so both fractions are 1/2. With empty index, count 0 ≥ θ·0 would impose nothing and falsely allow θ = 1 with empty event | nonempty index prevents the false empty cover | none |
| 2.9, harvest | J = 4, heights 0,1,2,3; two marks, k = 1 | sum 6, minimum 0 ≤ 6/4; 2·1 + 2 = 4 and each frequency is 1/4; extension degree 3 changes success count 1/4 to 3/12 | average height and all-larger-fields frequency fit | none |
| 2.10, division and field bound | n = 1,2; J = 3, κ = H = 0 over ℚ, scalar bound only | degree factors 1 and 4; h(Y/2) = h(Y)/4, h(U+Y/2) ≤ 2h(U)+h(Y)/2; bound is 2(100+1+log 3) while Rℚ = 0 | n² and discriminant constants agree; not a claim that these scalar data form a harvest | R01 concerns supplier eligibility |
| 3.11, sparse | k = 2, #ι = 2, μ = d = 3; μ = 2,d = 4 | k(#ιk) = 8 < 9 = μd; boundary gives 8 = 8 and is excluded | strict count matches 0.25 | none |
| 3.12, conjugation | d = 2,n = 5; g fixing K | 2d+n = 9; V = U−g∗U = 0 for fixing g, leaving old zeros; hardness threshold is 4[F:ℚ] and equality is excluded | a separating conjugation needs the hardness step | none |
| 4.13, weak input | trivial twist and Q = 0 | orbit size 1 < P^(10B), killed by every M, height 0 | removing hardness is a genuine strengthening, retained beside the filed definition | none |
| 4.14, blocks | base-4 expansion of 13; m = 2; q = 2,3 | 13 = 1+4+4+4 with 4 terms ≤ 8; four unit squares sum to m² = 4; ℓ(2)=3 and ℓ(3)=2 have local norm 1 | small primes and square counts covered | none |
| 4.15, roots and template | E[2]; repeated centres; ν = 4,b = 1 | cardinal 4; sum 0+τ₁+τ₂+(τ₁+τ₂) = 0; repeated centres give separation 0 < ϱ; 1+(4+4+2)4 = 41 | sum, separation and exact probe exponent agree | none |
| 4.16, precision | q = 2, ν = 4,b = 1 | ϱ = 2^−8; approximation error ≤ 2^−41 < probe fee | weak error bound and strict template bound suffice | none |
| 4.17, auxiliary height | M ≥ exp(P); inadmissible M = 2 | P^214/M² ≤ P^214 exp(−2P) ≤ exp(−P) if 214 log P ≤ P; M = 2 would give only P^214/4 | input lower bound is used; hardness is not | none |
| 5.18, wallets | two weight-1 fields, conjugation | 1+1 = 2, conjugate weight 2, final weight 2+2 = 4; A(ℚ) = 100(1+log 1)²+0 = 100 | normalization and preparation budget agree | none |
| 5.19, local budget | J = 8X^30000 | log J = log 8+300L ≤ 400L; coefficient 4·10^15+1+4·10^8+400 = 4000000400000401 < 10^16 ≤ √L | final local different ≤ L√L | none |
| 5.20, pair counts | k = 8X^29960, μ = 512X^29920, d = X^30000 | 2k² = 128X^59920 < 512X^59920 = μd; k/J = X^−40; 2μP = 1024dX^20 < 10^5dX^20 | sparse and stage budgets agree | none |
| 5.21(a)–(b), endpoints | τ = 0; power conversion | two switch events coincide at τ = 0; X^20√X = P^0.205 and X^−40 = P^−0.4; ordinary bound = P^(2−2B) | no erroneous disjointness requirement | none |
| 5.21(c), uniform n | 1 ≤ n ≤ D; endpoints 1,D | 2exp(−P)n²+2·10^9P ≤ 2+2·10^9P ≤ P² for P ≥ 4·10^9, since exp(−P)D² ≤ 1. Dividing by n² gives P² and P²/D² at the endpoints | added ordinary bound is uniform in n | none |

### Pinned declarations and the acceptance file

The following declarations were opened at the pins. Native field and point carriers do not themselves include the theta presentation, all-place metric, centres or the package’s normalization of height.

| declaration | pinned file and line | content used |
| --- | --- | --- |
| IntermediateField; IntermediateField.equivMap | Mathlib/FieldTheory/IntermediateField/Basic.lean:54, 809 | inverse-closed subalgebra; equivalence to its image |
| IntermediateField.finrank_sup_le | Mathlib/FieldTheory/IntermediateField/Adjoin/Basic.lean:104 | compositum degree bound |
| NumberField | Mathlib/NumberTheory/NumberField/Basic.lean:47 | characteristic zero and finite dimension over ℚ |
| NumberField.RingOfIntegers.basis; NumberField.RingOfIntegers.rank | Mathlib/NumberTheory/NumberField/Basic.lean:338, 443 | integral basis and equality of its rank with [K:ℚ] |
| NumberField.Embeddings.card | Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61 | cardinality over an algebraically closed characteristic-zero target |
| NumberField.house | Mathlib/NumberTheory/NumberField/House.lean:40 | canonical-embedding norm, supremum description immediately after it |
| Module.finrank | Mathlib/LinearAlgebra/Dimension/Finrank.lean:61 | cardinal rank converted to a natural; NumberField excludes infinite-rank junk values |
| Submodule.span; exists_linearIndependent | Mathlib/LinearAlgebra/Span/Defs.lean:48; Mathlib/LinearAlgebra/LinearIndependent/Lemmas.lean:801 | span and a linearly independent subset with the same span |
| Fintype.exists_ne_map_eq_of_card_lt | Mathlib/Data/Fintype/Pigeonhole.lean:47 | collision under a strict finite-cardinality inequality |
| Real.log | Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:47 | log 0 = 0 |
| WeierstrassCurve | Mathlib/AlgebraicGeometry/EllipticCurve/Weierstrass.lean:76 | five coefficients; nonsingularity and a theta presentation are not part of this carrier |
| NumberField.rootDiscr | Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:80 | absolute discriminant to the reciprocal field degree |
| differentIdeal | Mathlib/RingTheory/DedekindDomain/Different.lean:490 | inverse trace-dual ideal; no pad-based local-different interface bundled |
| PadicComplex | Mathlib/NumberTheory/Padics/Complex.lean:141 | completion of an algebraic closure of ℚ_p; notation ℂ_[p] at line 144 |
| WeierstrassCurve.Affine.Point.canonicalHeight | TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean:121 | doubling limit normalized against naive x-height, on a field with admissible absolute values |

The nearby integer-vector Siegel theorem at `TauCeti/NumberTheory/ThueSiegel.lean:252` bounds complex linear forms on integer vectors. It is not 0.25’s simultaneous congruence theorem for additive maps over arbitrary number fields. Searches by the actual carriers and operations found no native declaration supplying the assembled theta-model approximation headline. Main-roadmap scopes read were EllipticCurves, HeightsRationalPointsAndObstructions and NewtonPolygons; NewtonPolygons §6.1, `TauCetiRoadmap/NewtonPolygons/README.md:873`, is the stated Eisenstein comparison, not the force-bulk theorem itself.

The headline inventory is 5.21(a)–(b), the two prescribed reductions, and 5.21(c), the ordinary request without hardness for every admissible n. Both are named in the `Suggested.lean` module docstring, with the missing carriers identified. Defining the metrized theta model, its twist and centres, the all-place height and the local-different predicates would require the substantial constructions of the cited suppliers, not a few simple definitions. The supplier designs are readable mathematical plans, not imports available at the pins. No weaker substitute was inserted.

The required `lake env lean` elaboration of `packages/EllipticCurveTorsorPointsPartIV/Suggested.lean`, run from the pinned content checkout with the actual absolute filename, returned exit 0 and no output. There are zero declared definitions, instances or sorried theorems: the exhaustive one-tactic padding inventory and elaborated-signature inventory both have zero entries. Consequently no scratch theorem can honestly instantiate these missing theta carriers at the pins. The import exists; no Tau Ceti object build was needed. No claimed local backticked declaration is missing.

### Supplier resolution

The table distinguishes finding a statement from permission to consume its owner. L denotes the current `TauCetiRoadmap/LocalDifferentsThroughEmbeddings/README.md` at content pull request 9539; LII its Part II at content pull request 9547. E denotes `TauCetiRoadmap/EllipticCurveEnvironments/README.md` at pull request 9292, head 597216f. PIII denotes `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/README.md` at pull request 8415, head 2c122f3. T and EII denote the readable board designs `packages/EllipticCurveTorsorPoints/design/README.md` and `packages/EllipticCurveEnvironmentsPartII/design/README.md`. TIII and EIII denote the board heads specified in R01. These abbreviations describe the found column only; cited names below are written in full.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | LocalDifferentsThroughEmbeddings §§1.2, 2.3, 3.5, 3.7, 3.8 and 3.9 | L, cited sections present | yes | fields, restrictions and extension to pads; padQ, isometries and density; integrality and normalized places; divisors and degree; adelic cost and closed place-data theorem; centre criterion |
| 0.24 | LocalDifferentsThroughEmbeddings §1.1 | L, cited sections present | yes | fixed-field criterion |
| 0.25 | LocalDifferentsThroughEmbeddings §§2.3, 3.5, 3.7 and 3.8 | L, cited sections present | yes | padQ, isometries and density; integrality and normalized places; divisors and degree; adelic cost and closed place-data theorem |
| 0.25 | PressureLawsAndTaggedPacketsPartIII §3.6 | PIII, cited sections present | yes | integral weak approximation, clause (c) |
| 1.1 | EllipticCurveTorsorPoints §§1.1 and 2.5 | T, cited sections present | yes | parameters; points of prescribed depth |
| 1.1 | EllipticCurveTorsorPointsPartIII §3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | green scaling, grids and PadIso |
| 1.1 | LocalDifferentsThroughEmbeddings §4.10 | L, cited sections present | yes | world absolute values |
| 1.1 | EllipticCurveEnvironmentsPartII §2.7 | EII, cited sections present | yes | disc function and ultrametric law |
| 1.1 | EllipticCurveEnvironmentsPartIII §1.1 | EIII, cited sections present | yes, statement; eligibility unresolved | small-radius unit multiplication and torsion separation |
| 1.2 | EllipticCurveTorsorPoints §§2.2 and 3.6 | T, cited sections present | yes | algebraic points over fields; twists and centres |
| 1.2 | LocalDifferentsThroughEmbeddings §4.10 | L, cited sections present | yes | world absolute values |
| 1.2 | EllipticCurveEnvironmentsPartIII §1.1 | EIII, cited sections present | yes, statement; eligibility unresolved | small-radius unit multiplication and torsion separation |
| 1.3 | EllipticCurveTorsorPointsPartIII §§2.1, 2.5, 2.6 and 3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value; conjugation and cheap spanning; avoidance and pencil; green scaling, grids and PadIso |
| 1.3 | LocalDifferentsThroughEmbeddings §4.10 | L, cited sections present | yes | world absolute values |
| 1.4 | EllipticCurveTorsorPointsPartIII §2.1 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value |
| 1.4 | LocalDifferentsThroughEmbeddings §3.8 | L, cited sections present | yes | adelic cost and closed place-data theorem |
| 1.5 | EllipticCurveTorsorPoints §2.5 | T, cited sections present | yes | points of prescribed depth |
| 1.5 | EllipticCurveTorsorPointsPartIII §3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | green scaling, grids and PadIso |
| 1.5 | EllipticCurveEnvironments §1.1 | E, cited sections present | yes | torus grids and divisibility |
| 1.6 | EllipticCurveTorsorPoints §2.2 | T, cited sections present | yes | algebraic points over fields |
| 1.6 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4, 2.5, 2.7 and 3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value; factorization and prescribed zeros; distribution and height of zeros; conjugation and cheap spanning; root location; green scaling, grids and PadIso |
| 1.6 | LocalDifferentsThroughEmbeddings §§1.1 and 2.3 | L, cited sections present | yes | fixed-field criterion; padQ, isometries and density |
| 1.6 | EllipticCurveEnvironmentsPartII §§2.7 and 4.14 | EII, cited sections present | yes | disc function and ultrametric law; slack and metric comparison |
| 1.6 | EllipticCurveEnvironmentsPartIII §1.1 | EIII, cited sections present | yes, statement; eligibility unresolved | small-radius unit multiplication and torsion separation |
| 1.7 | EllipticCurveTorsorPointsPartIII §§2.1 and 2.3 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value; elementary sections and paired translation |
| 1.7 | LocalDifferentsThroughEmbeddings §1.1 | L, cited sections present | yes | fixed-field criterion |
| 1.7 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | LII, cited sections present | yes | local-different laws; closed instance |
| 1.7 | EllipticCurveEnvironmentsPartII §4.14 | EII, cited sections present | yes | slack and metric comparison |
| 1.7 | EllipticCurveEnvironmentsPartIII §1.1 | EIII, cited sections present | yes, statement; eligibility unresolved | small-radius unit multiplication and torsion separation |
| 1.8 | EllipticCurveTorsorPoints §3.13 | T, cited sections present | yes | Input, Fine and Often |
| 1.8 | LocalDifferentsThroughEmbeddings §§1.2 and 4.11 | L, cited sections present | yes | fields, restrictions and extension to pads; world transport and embedding averages |
| 2.9 | EllipticCurveTorsorPointsPartIII §2.4 | TIII, cited sections present | yes, statement; eligibility unresolved | distribution and height of zeros |
| 2.10 | EllipticCurveTorsorPoints §§2.2, 2.4, 3.6, 3.7 and 3.10 | T, cited sections present | yes | algebraic points over fields; quadratic height; twists and centres; fields and orbit degrees; inertia at good primes |
| 2.10 | EllipticCurveTorsorPointsPartIII §2.10 | TIII, cited sections present | yes, statement; eligibility unresolved | field root-discriminant bound; settled external F02 |
| 2.10 | LocalDifferentsThroughEmbeddings §2.4 | L, cited sections present | yes | local differents and inertia |
| 2.10 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | LII, cited sections present | yes | local-different laws; closed instance |
| 2.10 | EllipticCurveEnvironments §1.1 | E, cited sections present | yes | torus grids and divisibility |
| 3.11 | EllipticCurveTorsorPoints §2.2 | T, cited sections present | yes | algebraic points over fields |
| 3.11 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.7 and 3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value; factorization and prescribed zeros; root location; green scaling, grids and PadIso |
| 3.11 | LocalDifferentsThroughEmbeddings §1.1 | L, cited sections present | yes | fixed-field criterion |
| 3.11 | EllipticCurveEnvironmentsPartII §4.14 | EII, cited sections present | yes | slack and metric comparison |
| 3.11 | EllipticCurveEnvironmentsPartIII §1.2 | EIII, cited sections present | yes, statement; eligibility unresolved | packing |
| 3.12 | EllipticCurveTorsorPoints §§2.3, 3.6 and 3.8 | T, cited sections present | yes | green and chord transport; twists and centres; moving finite sets |
| 3.12 | EllipticCurveTorsorPointsPartIII §§2.2, 2.3, 2.5 and 3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | factorization and prescribed zeros; elementary sections and paired translation; conjugation and cheap spanning; green scaling, grids and PadIso |
| 3.12 | LocalDifferentsThroughEmbeddings §4.11 | L, cited sections present | yes | world transport and embedding averages |
| 4.13 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.13 | T, cited sections present | yes | parameters; quadratic height; twists and centres; Input, Fine and Often |
| 4.13 | LocalDifferentsThroughEmbeddings §§2.3 and 3.8 | L, cited sections present | yes | padQ, isometries and density; adelic cost and closed place-data theorem |
| 4.14 | EllipticCurveTorsorPoints §§1.1, 2.5 and 3.6 | T, cited sections present | yes | parameters; points of prescribed depth; twists and centres |
| 4.14 | LocalDifferentsThroughEmbeddings §4.10 | L, cited sections present | yes | world absolute values |
| 4.14 | EllipticCurveEnvironmentsPartII §2.7 | EII, cited sections present | yes | disc function and ultrametric law |
| 4.14 | EllipticCurveEnvironmentsPartIII §1.1 | EIII, cited sections present | yes, statement; eligibility unresolved | small-radius unit multiplication and torsion separation |
| 4.15 | EllipticCurveTorsorPoints §§2.5 and 3.6 | T, cited sections present | yes | points of prescribed depth; twists and centres |
| 4.15 | EllipticCurveTorsorPointsPartIII §§2.1, 2.2, 2.4 and 2.8 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value; factorization and prescribed zeros; distribution and height of zeros; twisted sections |
| 4.15 | EllipticCurveEnvironments §1.1 | E, cited sections present | yes | torus grids and divisibility |
| 4.15 | EllipticCurveEnvironmentsPartII §§2.7 and 4.14 | EII, cited sections present | yes | disc function and ultrametric law; slack and metric comparison |
| 4.15 | EllipticCurveEnvironmentsPartIII §1.1 | EIII, cited sections present | yes, statement; eligibility unresolved | small-radius unit multiplication and torsion separation |
| 4.16 | EllipticCurveTorsorPoints §3.6 | T, cited sections present | yes | twists and centres |
| 4.16 | EllipticCurveTorsorPointsPartIII §§2.1, 2.4, 2.7, 2.8 and 3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | section space and weighted value; distribution and height of zeros; root location; twisted sections; green scaling, grids and PadIso |
| 4.16 | LocalDifferentsThroughEmbeddings §2.3 | L, cited sections present | yes | padQ, isometries and density |
| 4.16 | EllipticCurveEnvironments §4.11 | E, cited sections present | yes | metrized theta model |
| 4.16 | EllipticCurveEnvironmentsPartII §4.14 | EII, cited sections present | yes | slack and metric comparison |
| 4.17 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6 and 3.7 | T, cited sections present | yes | parameters; quadratic height; twists and centres; fields and orbit degrees |
| 4.17 | EllipticCurveTorsorPointsPartIII §§2.4, 2.7, 2.8, 2.9 and 2.10 | TIII, cited sections present | yes, statement; eligibility unresolved | distribution and height of zeros; root location; twisted sections; small spanning sections; field root-discriminant bound; settled external F02 |
| 4.17 | LocalDifferentsThroughEmbeddings §3.8 | L, cited sections present | yes | adelic cost and closed place-data theorem |
| 5.18 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.9, 3.10, 3.11, 3.12 and 3.13 | T, cited sections present | yes | parameters; quadratic height; twists and centres; division fields; inertia at good primes; ramification bounds; splitting-field cost without hardness; Input, Fine and Often |
| 5.18 | LocalDifferentsThroughEmbeddings §2.4 | L, cited sections present | yes | local differents and inertia |
| 5.18 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | LII, cited sections present | yes | local-different laws; closed instance |
| 5.19 | EllipticCurveTorsorPoints §§1.1 and 3.13 | T, cited sections present | yes | parameters; Input, Fine and Often |
| 5.19 | LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3 | LII, cited sections present | yes | local-different laws; closed instance |
| 5.20 | EllipticCurveTorsorPoints §§1.1, 2.4, 3.6, 3.8, 3.9 and 3.13 | T, cited sections present | yes | parameters; quadratic height; twists and centres; moving finite sets; division fields; Input, Fine and Often |
| 5.20 | EllipticCurveTorsorPointsPartIII §3.11 | TIII, cited sections present | yes, statement; eligibility unresolved | green scaling, grids and PadIso |
| 5.21 | EllipticCurveTorsorPoints §3.13 | T, cited sections present | yes | Input, Fine and Often |
| 5.21 | LocalDifferentsThroughEmbeddings §3.8 | L, cited sections present | yes | adelic cost and closed place-data theorem |
| 5.21 | LocalDifferentsThroughEmbeddingsPartII §1.3 | LII, cited sections present | yes | closed instance |

| supplier contract | EllipticCurveEnvironmentsPartIII §1.1(d) | EIII, line 54 | no: the contract drops a hypothesis | R02; requires ρ(P) < 1 in the unit case |

The definitions in the conventions and the final contracts resolve to the same sections; the omitted hypothesis in the last contract is R02. In particular, L §1.1(d) is the fixed-field criterion; §1.2(b) extends restrictions to pads; §2.3(d)–(f) gives isometric transport and density; §3.5(d)–(e) gives integrality and the places above a prime; §3.7 gives the divisor arithmetic; §3.8(g) closes the place-data class; §3.9(b) identifies equal absolute values; §4.10 fixes the norm convention; and §4.11(c) gives exactly [L:K] extensions per embedding. T §3.13(c) defines Often rather than assuming an arbitrary predicate. TIII §2.10(b) has the same factor 2(2(H + m²d·h) + A + 1 + log degree) used in 2.10 and 4.17. EIII §1.1(d) includes the strict fourth-power hypothesis, and its unit case applies to samples; §1.2(d) supplies packing, not an unrelated sampling claim. PIII §3.6(c) gives integral approximation to one local target with small values at the other inequivalent places, which is precisely what the finite sum in 0.25(b) uses.

The dependency command returned:

```text
depcheck: 180 roadmaps, 1079 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Both exited successfully, without UPWARD, CYCLE or moved lines. These outputs do not certify the board-only suppliers: the second command explicitly lists just two non-main sources. The manual eligibility check is R01. The stated section dependencies inside this README are acyclic. Every mathematical section has a Needs line and a corresponding supplier list in its layer’s Dependencies; these paragraphs were read together, including the finite-prime and no-hardness additions.

### Ownership and downstream use

The overlap comparison found no second copy, conflicting change to this roadmap, dropped cited id, revision-only id or competing supplier addition. Ownership was searched by object across the pinned libraries, main roadmaps, the available board packages and open roadmap heads, using both the roadmap search tools and the local source trees. Generic fixed fields, places, heights and sections are cited at their existing owners. Layer 0 retains general arithmetic statements rather than elliptic-only specializations and identifies their intended Part III home. The library’s tight-span metric-space constructions and the pressure family’s harvest are different objects.

Overlap check: read LocalDifferentsThroughEmbeddings, EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartVII, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV. LocalDifferentsThroughEmbeddings owns the fixed fields, pad completions, divisors and place-data theorem; EllipticCurveEnvironments owns the torus, grids and metrized model; PressureLawsAndTaggedPacketsPartIII owns integral weak approximation. Parts VII and IV share no construction owned here: their games, seeds and harvest concern pressure/entropy objects. The other two closest-roadmap lists were empty. The external general span/discriminant ownership conflict remains the settled F02, not a second local target here.

The downstream statements were taken from the opening headlines and the covering criterion explicitly exported to SmallSectionsOnAmbientAbelianVarietiesPartIII. Clauses were checked against both the README and the suppliers’ statements, with R01 recording the supply limitation.

Downstream use: two prescribed reductions, 5.21(a)–(b), 9 clauses: metrized model → EllipticCurveEnvironments §4.11; S and eventual parameter → EllipticCurveTorsorPoints §§1.1 and 3.13(a); killed twist and centres → its §3.6; hardness → its §3.6 and this 3.12; point and D-torsion field containment → 2.10 and 5.18–5.19; unramifiedness, degree, root discriminant and local differents → 2.10 and 5.19 with LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3; ordinary height/frequency → 5.20(a); a separate point for each τ → 5.20(b); both switch frequencies → 1.8, 2.9 and 5.20(b). The root and local geometric inputs pass through the Part III suppliers subject to R01. No single point for all τ is promised.

Downstream use: ordinary request without hardness, 5.21(c), 6 clauses: weak input → 4.13(b); every admissible 1 ≤ n ≤ D → 5.19(b) and 5.20(c); tiny origin → 4.17(b); ready coefficient field → 5.18(e); six Fine conditions → 5.19(b); height P²/n² and fraction 1−P^−200 near centre plus E[n] → 5.20(c), 1.8(a) and EllipticCurveTorsorPointsPartIII §3.11(c). The estimates above are uniform in n. R01 applies to the supplier interface, while the proof route uses no separating conjugation.

Downstream use: covering criterion, 1.8(b), 3 clauses: count all extensions of a restriction → EllipticCurveTorsorPoints §3.13(c); pads and extension multiplicities → LocalDifferentsThroughEmbeddings §§1.2(b) and 4.11(c); fixer invariance, finite nonempty index and covering count → this 1.8(b), with its compositum-and-average proof. This replaces the earlier unavailable contract and does not depend on the root-discriminant theorem.

### Filed-text fidelity

All numbered sections of the filed text, board issue 42646, were compared, including hypotheses, quantifier order, constants, statuses and citations. The numbering convention identifies the family’s §n with the package’s minor id n. Original statements remain beside the added weaker-input theorems. The repair’s explicit `corrected: F01` entries account for moving formerly unavailable supplier inputs into actual local sections; they are not unrecorded changes of owner.

| filed section, board issue 42646 | package location | result |
| --- | --- | --- |
| §1 | 1.1 | reworded; radius, samples, sizes and status carried |
| §2 | 1.2 | reworded; mark and pin laws carried |
| §3 | 1.3 | reworded; cheap/tight spans and pencil retained |
| §4 | 1.4 | corrected: F01 for supplier citations; original two-prime statement retained and finite-prime parenthetical expanded |
| §5 | 1.5 | reworded; count, separation and sum-zero clauses retained |
| §6 | 1.6 | corrected: F01 for approximation/transport inputs; landing statement unchanged |
| §7 | 1.7 | reworded; even-degree bulk forcing retained |
| §8 | 1.8 | corrected: F01; general monotonicity and covering now stated with proof, using the existing Often definition |
| §9 | 2.9 | corrected: F01 for local approximation and covering inputs; harvest statement and all-larger-fields quantifier retained |
| §10 | 2.10 | reworded; field, division and release bounds retained |
| §11 | 3.11 | corrected: F01; 0.25 replaces the unavailable congruence supplier; strict count and budget retained |
| §12 | 3.12 | corrected: F01 for equivariant-function input; sign and hardness threshold retained |
| §13 | 4.13(a) | reworded; original definition retained beside new (b) |
| §14 | 4.14 | reworded; digits, blocks and small-prime choice retained |
| §15 | 4.15 | reworded; roots, splitting and template bound retained |
| §16 | 4.16 | corrected: F01 for pad transport; precision and local splitting unchanged |
| §17 | 4.17(a) | corrected: F01 for approximation input; original theorem and proved-source status retained |
| §18 | 5.18(a)–(c) | reworded; game, wallet and preparation retained beside weak variants |
| §19 | 5.19(a) | reworded; original stage retained beside (b) |
| §20 | 5.20(a)–(b) | reworded; both original steps retained beside (c) |
| §21 | 5.21(a)–(b) | reworded; filed headline retained, not replaced by (c) |
| §22 | Relation to the manuscript | moved; all twelve comparisons and the final list of absent counterparts retained |

Filed text: 22 sections compared; departures: none.

### Source independence, research connection and scope

Source independence: 32 passages compared with 2 sources: 15 seeded targets, 5 further sections and 12 manuscript-comparison bullets. No copied prose, imported example list, figure or numerical table found. OAI26lib has the largest share, 24 of 24 numbered-target locator paragraphs; OAI26TSF supplies the separate comparison. Its printed contents and the formal files’ module/dependency organization were read. The six layers follow mathematical needs: approximation → prescription → harvest/release; sparse sections → conjugation → pair step; blocks → roots/templates → local targets → origin → preparation/stage. They do not reproduce the manuscript’s chapter scopes or its order of origin, orbit, spanning and lifting.

Research link: The README and OpenAI (2026), OAI26TSF Proposition 2.4 and §§2.4–2.8, connect points on torsors with prescribed reductions to the period-bound approach to Tate–Shafarevich finiteness. OAI26lib Seed/Approx.lean states the elliptic-over-ℚ approximation theorem that this part develops.

Scope: POSSIBLY OUT OF SCOPE — Arithmetic geometry. OAI26lib is OpenAI’s formal repository (2026); OAI26TSF is its unrefereed Math Release preprint (2026), not a journal publication. Decision 1 covers the located formal headline and central notions. The extra headline 5.21(c), however, is argued here and was not located as a proved declaration or the same manuscript theorem. No refereed source for that exact addition was found in the supplied sources. The decision’s coverage of that addition needs human interpretation.

The field test passes: the objects are elliptic curves, number fields, torsors and heights. The source authors are OpenAI; the board author is CBirkbeck, with no matching name establishing personal authorship. Importance and fit are evidenced by the stated finiteness programme and the native field/point/height interfaces above. The published-mathematics limitation for the original formal results is covered by decision 1; the additional unformalized headline remains the same narrow human question as in the earlier review. No licence adaptation is present in `Suggested.lean`, which contains no theorem signature copied from the external formalization.

## Beyond the filed text

The substantive additions are Layer 0’s general arithmetic inputs and the local proof of the covering criterion (the F01 repair), the weak input 4.13(b), auxiliary theorem 4.17(b), weak games/preparation 5.18(d)–(e), weak stage 5.19(b), arbitrary-admissible-level ordinary step 5.20(c) and headline 5.21(c), with their expanded routes and negative controls. The original theorems and their source statuses remain. The removal of hardness follows the displayed proof route, but is not reported as a located external declaration.

## Not verifiable

- The two Part III designs are readable, but their eligibility as earlier suppliers is absent in the authoritative supply snapshot. R01 records this verified limitation; the clean mechanical output does not resolve it.
- The external OAI26lib development was inspected as source text and was not compiled. The successful Lean command validates this package’s actual acceptance file, which contains an import and explanatory docstring, not the roadmap’s mathematical proofs.
- No sampled source was inaccessible. The cached texts suffice and no new reference request was made. No claim is made to have audited every theorem of the 606-page manuscript; the stated comparison locators were read.
- Automatic checks set aside as false positives: none. The five unresolved-name leads were checked against the actual board designs or current open roadmap text; statement existence and supply eligibility are separately recorded above.

## Source issues

- none

## For the human reviewers

- README 5.21(c) is an added unformalized headline. OAI26lib carries the original headline and central notions covered by decision 1; whether that decision admits this additional result remains a scope question.
- EllipticCurveTorsorPointsPartIII §2.10 still cites SmallSectionsOnAmbientAbelianVarietiesPartIII §3.8, whose target assigns the theorem back (design line 303; target lines 98–102). The earlier external ownership finding remains settled for this package; those roadmaps need coordinated ownership.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9c49d8a78f34b4eeb12d772d49197a4163250fb6", "job": "REV-PKG-EllipticCurveTorsorPointsPartIV~2", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
