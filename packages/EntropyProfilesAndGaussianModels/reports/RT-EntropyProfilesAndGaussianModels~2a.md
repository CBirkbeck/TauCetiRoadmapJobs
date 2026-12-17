<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37472#issuecomment-7818291491 -->
Red team round 2 pass a (claude) of 0a03263

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The published-mathematics test fails. Field: probability and lattice theory (mathematics). The headlines (Gram formula, associativity along a chain, box inequality, Gaussian chain law) and the central notions (partition filtrations, entropy profiles, column functionals, integrated column rank) are carried only by AAC26, a GitHub repository of machine-written Lean (venue read from the files' addresses at commit 91ea0fd and the manifest: no journal, no publisher); no refereed source found in the README. AAC26's named authors do not match the pull request's author. Lowest rung is near the pins.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 1 source (7 files of AAC26, statement against code: the files have no prose), none shared beyond formulas and the structure fields noted for the human reviewers; largest share AAC26, 86 of 86 locators (PP/PartitionPathsAndColumnAxioms.lean 21 of them); contents compared with AAC26's folders: independent (ten layers against five folders, many to many).

**Research link:** none found. The README's only source is AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development; the users it names are planned roadmaps of the same family, and it names no published result that states or uses the headline targets. Rests on the README and on the source files read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Source independence: 9 passages compared with 1 source (7 files of AAC26, statement against code: the files have no prose), none shared beyond formulas and the structure fields noted for the human reviewers; largest share AAC26, 86 of 86 locators (PP/PartitionPathsAndColumnAxioms.lean 21 of them); contents compared with AAC26's folders: independent (ten layers against five folders, many to many).

Research link: none found. The README's only source is AAC26 (Alpöge, Anonymous and Claude, readable edition by Sutherland, 2026), a machine-written Lean development; the users it names are planned roadmaps of the same family, and it names no published result that states or uses the headline targets. Rests on the README and on the source files read.

Scope: POSSIBLY OUT OF SCOPE — the published-mathematics test fails. Field: probability and lattice theory (mathematics). The headlines (Gram formula, associativity along a chain, box inequality, Gaussian chain law) and the central notions (partition filtrations, entropy profiles, column functionals, integrated column rank) are carried only by AAC26, a GitHub repository of machine-written Lean (venue read from the files' addresses at commit 91ea0fd and the manifest: no journal, no publisher); no refereed source found in the README. AAC26's named authors do not match the pull request's author. Lowest rung is near the pins.

**Summary.** Possibly out of scope: every headline rests on one unrefereed, machine-written Lean repository; no refereed source states the central notions. Round 2: all fifteen remarks of round 1 (one finding, ten small corrections, four format notes) are repaired at this head, and no repair introduced an error. The full pass was run again (all 47 sections, 51 declarations, the supplier addition, 72 supplier citations at the suppliers' current texts): no finding. One small correction, two format notes and one question, none blocking.

## Round 1, finding by finding

"Pass a" and "pass b" are the two passes of round 1.

- **Pass b, F01 (P2), the density step of 7.3(a): repaired.** The route now reads "Put n_c = ⨆ {y_b ⊓ z_(c₁) : b, c₁ ∈ ℚ, b + c₁ > c}. Every such term lies below y_b ⊓ z_(c−b), and for c″ < c every y_b ⊓ z_(c−b) lies below a term of n_(c″)", followed by the three steps (finite joins, countable joins, regularisation). I recomputed the sandwich n_c ≤ N_c ≤ n_(c″) (rational b′ ≤ b and c₁′ ≤ c − b with b′ + c₁′ > c″ exist), the union of the quadrants Q(b) × Q(c₁) over rational pairs with b + c₁ > c (it is {s + u > c}) and the decreasing limit ({s + u ≥ c}). Every input of the last two steps is a cited section: ContinuousRankLatticesAndFiltrations 1.3(b), (d), 4.1 and 7.1, read at that roadmap's current text. The Needs line no longer lists 6.4, the contract line for 6.4 is gone, the Dependencies sentence of Layer 7 and the Routes item of the Conventions say the same thing. The finite-join step is declared an outline and names its difficulty; see the question below.
- **Pass a C01 and pass b C01, the carrier of the added declaration: repaired.** `additions/entropy-coarsening-equality.lean` states the theorem on the unqualified `labelEntropy` under the name `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_comp_le_and_eq_iff`, with no Tau Ceti import; the supplier's file on main defines `labelEntropy` in that namespace (its line 33) with the body of `TauCeti.labelEntropy`. The README's Tau Ceti contract now says "EntropyAndSourceCoding §1.4 is stated on that roadmap's finite-label entropy, whose body is that of `TauCeti.labelEntropy`, so 3.2 applies it to `TauCeti.labelEntropy`."
- **Pass b C02, the description of 1.1 in the added unit: repaired.** The unit reads "Relabelling (1.1) is the case where `g` is injective on the values of `X`; here injectivity is needed only on the values of positive probability", which is what the API of 1.1 of EntropyAndSourceCoding says ("if `f` is injective on the values of `X`").
- **Pass a C02, statements wider than the source: repaired.** Each source line now says so, for example at 5.6 "on the binary alphabet for filtrations that are ⊥ at times t ≤ 0, with all ξ_i ≥ 0; the form on every coordinate alphabet with negative times is this roadmap's". Witness read this round: AAC26, PP/AntitoneCastSucc.lean line 16 (the binary index type), line 123 (0 ≤ ξ i), lines 180–181 (the formula); SRI/AtTopGe.lean line 21 and SRI/IntegralCongrAeOfForallEq.lean line 21 (a field); SRI/CoordLeWithZero.lean line 170 (the Gaussian functional axioms and a further hypothesis on f). The clauses at 4.4, 4.5, 4.6, 4.7, 5.3, 5.5, 8.7 and the openings of Layers 9 and 10 are in place, and the Generality item says "Layers 7, 9 and 10".
- **Pass a C03, the locator of 9.3: repaired.** The source line is "(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean.)"; the one-row and identity formulas are at lines 67 and 90 of the first file.
- **Pass b C03, the locator of 7.2: repaired.** "(AAC26, GM/Closed.lean for the first and fourth identities, GM/HSInf.lean for the second and third.)" Read this round: AAC26, GM/HSInf.lean lines 42–43 ((S ⊔ S′) ⊓ U^ι) and lines 50–51 (tS ⊓ U^κ), both over a commutative ring, proved as the route of 7.2 says; GM/Closed.lean lines 125 and 128.
- **Pass a C04 and pass b C05, the sentence on reused identifiers: repaired.** The Sources item now says that the axiom labels "are its field names", that "No declaration name of the companion Lean file is one of the source's", that strict and val_bot are also field names of the source, and that "several short definition bodies coincide with the source's where the mathematics leaves one way to write them"; the manifest's version note says the same.
- **Pass a C05, the route of 6.2(b): repaired.** The identity (a·z) ∗ (b·z) = (a + b)·z is now proved from the base roadmap: "For a, b > 0, (a·z)_s ⊓ (b·z)_(c−s) = z_(max(s/a, (c−s)/b)) … The maximum is at least c/(a + b), with equality at s = ac/(a + b)." Recomputed: if s/a < c/(a + b) then (c − s)/b > c/(a + b); the zero scalars give const_0, the unit of ∗. Layer 6 and 9.5 cite no section of Part II any more, and the contract lists agree.
- **Pass b C04, the closure conditions in `pair`: repaired.** `Alphabet.IsGaussianOnChains.pair` has no hypothesis on `Q` beyond the chain law, and 10.3 says "The third item, and every clause of the second except the dilation, follow from the chain law alone." Recomputed: the marginals of γ_(p,q,r) are centred, so m(F x′) = 0 needs no closure condition.
- **Pass a N01, the order of the Lean sections: repaired.** The section comments now run Conventions, Layer 1, …, Layer 10, each definition before its first use.
- **Pass b N01, N02, N03: repaired.** 9.5 lists 10.2; 9.7 names `ConvexOn.slope_mono_adjacent` (present in `Mathlib/Analysis/Convex/Slope.lean` at the pin, with the statement used); the Check of 4.4 reads "as for Y = ⊤ and I ≠ ∅. For I = ∅, π^∅ = ⊥, and N_∅(Y) = zero for every Y."

No repair introduced an error: each changed passage was recomputed (rows 6.2, 7.3, 9.5, 9.7 and 10.3 of the tables below), and the three contract lists that the repair extended agree with the Needs lines.

## C01 — The Check of 10.4 is not an instance of 10.4, and read as one it would contradict the theorem

A reader who takes the Check as a test of 10.4 is misled: with μ_i = δ_(−1/i, 0) and γ = δ_0 the theorem would give ν = δ_0, while μ_i(Q(0, 0)) = 0 for every i. The sequence does not satisfy the first hypothesis. Its orthant masses converge to the function equal to 1 when a₁ < 0 and a₂ ≤ 0 and to 0 otherwise; along a^m = (−1/m, 0) ↑ (0, 0) that function is 1, and at (0, 0) it is 0, so by continuity from above it is the orthant function of no finite measure ν. Every sentence of the Check is true; what is missing is what it shows. Would add one clause: "this sequence satisfies the second hypothesis and not the first (its orthant masses converge, but not to those of a finite measure); so the first hypothesis is not a consequence of weak convergence, and the route may use portmanteau only on orthants with γ-null boundary."

## N01 — 10.3 concludes F(D_ξ x) = ξ·F x from d(F(D_ξ x), ξ·F x) = 0; that d separates L² filtrations is ContinuousRankLatticesAndFiltrations 5.3 ("d is a metric"), which the Needs line of 10.3 does not list (it is implied by Part II 7.2(a), which is listed).

## N02 — The Dependencies sentence of Layer 7 says 7.1 uses ContinuousRankLatticesAndFiltrations 9.1–9.4; the Needs line of 7.1 lists 9.1, 9.2 and 9.4, and nothing in 7.1 uses 9.3.

## Questions for the author

- In 7.3(a), finite joins: the inclusion–exclusion needs the map from finite unions of products of quadrants to joins of meets to respect meets, for the two chains y, y′ inside 𝒲 as well as across the two classes. For two chains this is ContinuousRankLatticesAndFiltrations 2.2, which that roadmap's own 7.1 uses for its finite unions and which the Needs line of 7.3 does not list. Is 2.2 an input of the outlined step? I could not decide it: for one chain against one chain the rank of a staircase join follows from 7.2 alone (with a₁ ≥ a₂ ≥ ⋯ in 𝒲 and b₁ ≤ b₂ ≤ ⋯ in 𝒲′, (Σ_(j<k) a_j ∩ b_j) ∩ a_k ∩ b_k = a_k ∩ b_(k−1), which I checked), but the meet of the two joins n_F and n′_(F′) involves four chains, and the source takes it from an abstract statement on two sublattices (AAC26, GM/Closed.lean lines 140–147) that I did not read.

## Supplier citations of the sections

ContinuousRankLatticesAndFiltrations, its Part II and RealisationOfMatrixRankFunctionals were read at the heads of their open pull requests; ProbabilisticAndMetricNumberTheory, EntropyAndSourceCoding and GaussianTailsAndOrthantProbabilities on main. The last two rows are the needs line of the unit this package adds to EntropyAndSourceCoding.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes (main) | yes | finite-label entropy, whose Lean form is `TauCeti.labelEntropy` |
| 3.2 | EntropyAndSourceCoding §1.4 | added by this package | yes | the unit `additions/entropy-coarsening-equality.md`; equality iff g is injective on the charged values |
| 6.1 | ContinuousRankLatticesAndFiltrations 1.3 | yes (open head) | yes | (b) val of directed joins and codirected meets; (d) complete lattice, meets distribute over directed joins |
| 6.1 | ContinuousRankLatticesAndFiltrations 7.1 | yes (open head) | yes | the formula, the L² property, n_c and N_c in its route |
| 6.1 | ContinuousRankLatticesAndFiltrations 7.2 | yes (open head) | yes | (a) commutativity, x ∗ const_c = shift_c x; (b) additivity of m |
| 6.1 | ContinuousRankLatticesAndFiltrations 8.1 | yes (open head) | yes | (d): x ≤ y gives m(x) ≤ m(y); with m(y) ≤ m(x), x = y |
| 6.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes (open head) | yes | (b) val of directed joins and codirected meets; (d) complete lattice, meets distribute over directed joins |
| 6.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes (open head) | yes | conditions (1)–(6); (2) is x_a = ⨅_(b<a) x_b |
| 6.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes (open head) | yes | (b): (t·x)_a = x_(a/t) for t > 0, 0·x = const_0 |
| 6.2 | ContinuousRankLatticesAndFiltrations 7.1 | yes (open head) | yes | the formula, the L² property, n_c and N_c in its route |
| 6.2 | ContinuousRankLatticesAndFiltrations 7.2 | yes (open head) | yes | (a) commutativity, x ∗ const_c = shift_c x; (b) additivity of m |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes (open head) | yes | definition; its Lean form is the restated structure |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.2 | yes (open head) | yes | products, powers, column images, rectangle products |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4 | yes (open head) | yes | generated family; (b) the least system |
| 7.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 7.1 | ContinuousRankLatticesAndFiltrations 12.5 | yes (open head) | yes | rank-distance closure of a generated family is a finite-mass system |
| 7.1 | ContinuousRankLatticesAndFiltrations 13.3 | yes (open head) | yes | independence of generated families; (a) mass 0 or 1; (b) |
| 7.2 | ContinuousRankLatticesAndFiltrations 9.2 | yes (open head) | yes | products, powers, column images, rectangle products |
| 7.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 7.3 | ContinuousRankLatticesAndFiltrations 1.3 | yes (open head) | yes | (b) val of directed joins and codirected meets; (d) complete lattice, meets distribute over directed joins |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.1 | yes (open head) | yes | quadrant functions determine finite measures on ℝ² |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.2 | yes (open head) | yes | ν_(x,y) and μ_x, μ_x([a, ∞)) = val(x_a) |
| 7.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes (open head) | yes | (a) marginals, (b) ν_(x,x), (c), (d); m and M |
| 7.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes (open head) | yes | (b) d² = ∫ (s − t)² dν; (c) moments |
| 7.3 | ContinuousRankLatticesAndFiltrations 7.1 | yes (open head) | yes | the formula, the L² property, n_c and N_c in its route |
| 7.3 | ContinuousRankLatticesAndFiltrations 7.2 | yes (open head) | yes | (a) commutativity, x ∗ const_c = shift_c x; (b) additivity of m |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.3 | yes (open head) | yes | sub-quotients, as used by 12.4(b); heading and that use read |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.4 | yes (open head) | yes | (a) lax morphisms: rank kept, φ(W^ι) = W^ι, t(φA) ⊆ φ(tA); (b) gr_C and the lax map |
| 9.1 | RealisationOfMatrixRankFunctionals 1.3 | yes (open head) | yes | v[U] = Σ_i v_i·U_i, monotone in U, the Lean `colSpan` |
| 9.1 | ContinuousRankLatticesAndFiltrations 3.1 | yes (open head) | yes | conditions (1)–(6); (2) is x_a = ⨅_(b<a) x_b |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.3 | yes (open head) | yes | Sub(ι) continuous rank lattices; images commute with joins |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.2 | yes (open head) | yes | (c): joins and meets do not increase rd |
| 9.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes (open head) | yes | (b) val of directed joins and codirected meets; (d) complete lattice, meets distribute over directed joins |
| 9.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes (open head) | yes | conditions (1)–(6); (2) is x_a = ⨅_(b<a) x_b |
| 9.2 | ContinuousRankLatticesAndFiltrations 3.4 | yes (open head) | yes | monotone rank-preserving maps; the power map |
| 9.2 | ContinuousRankLatticesAndFiltrations 4.3 | yes (open head) | yes | (a) marginals, (b) ν_(x,x), (c), (d); m and M |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 9.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes (open head) | yes | Sub(ι) continuous rank lattices; images commute with joins |
| 9.2 | ContinuousRankLatticesAndFiltrations 12.4 | yes (open head) | yes | (a) lax morphisms: rank kept, φ(W^ι) = W^ι, t(φA) ⊆ φ(tA); (b) gr_C and the lax map |
| 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes (open head) | yes | v[U] = Σ_i v_i·U_i, monotone in U, the Lean `colSpan` |
| 9.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes (open head) | yes | (a) marginals, (b) ν_(x,x), (c), (d); m and M |
| 9.3 | ContinuousRankLatticesAndFiltrations 5.2 | yes (open head) | yes | ∫ rd da = ∫ abs(s − t) dν ≤ val(⊤)^(1/2)·d |
| 9.3 | ContinuousRankLatticesAndFiltrations 7.2 | yes (open head) | yes | (a) commutativity, x ∗ const_c = shift_c x; (b) additivity of m |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes (open head) | yes | (c): joins and meets do not increase rd |
| 9.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes (open head) | yes | (b) val of directed joins and codirected meets; (d) complete lattice, meets distribute over directed joins |
| 9.4 | ContinuousRankLatticesAndFiltrations 3.3 | yes (open head) | yes | (b): (t·x)_a = x_(a/t) for t > 0, 0·x = const_0 |
| 9.4 | ContinuousRankLatticesAndFiltrations 5.2 | yes (open head) | yes | ∫ rd da = ∫ abs(s − t) dν ≤ val(⊤)^(1/2)·d |
| 9.4 | ContinuousRankLatticesAndFiltrations 7.1 | yes (open head) | yes | the formula, the L² property, n_c and N_c in its route |
| 9.4 | ContinuousRankLatticesAndFiltrations 7.2 | yes (open head) | yes | (a) commutativity, x ∗ const_c = shift_c x; (b) additivity of m |
| 9.4 | ContinuousRankLatticesAndFiltrations 8.1 | yes (open head) | yes | (d): x ≤ y gives m(x) ≤ m(y); with m(y) ≤ m(x), x = y |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.3 | yes (open head) | yes | (b): (t·x)_a = x_(a/t) for t > 0, 0·x = const_0 |
| 9.5 | ContinuousRankLatticesAndFiltrations 3.4 | yes (open head) | yes | monotone rank-preserving maps; the power map |
| 9.5 | ContinuousRankLatticesAndFiltrations 7.1 | yes (open head) | yes | the formula, the L² property, n_c and N_c in its route |
| 9.5 | ContinuousRankLatticesAndFiltrations 7.2 | yes (open head) | yes | (a) commutativity, x ∗ const_c = shift_c x; (b) additivity of m |
| 9.5 | ContinuousRankLatticesAndFiltrations 8.1 | yes (open head) | yes | (d): x ≤ y gives m(x) ≤ m(y); with m(y) ≤ m(x), x = y |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 9.5 | ContinuousRankLatticesAndFiltrations 10.3 | yes (open head) | yes | Sub(ι) continuous rank lattices; images commute with joins |
| 9.6 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 9.7 | ContinuousRankLatticesAndFiltrations 1.2 | yes (open head) | yes | (c): joins and meets do not increase rd |
| 9.7 | ContinuousRankLatticesAndFiltrations 4.2 | yes (open head) | yes | ν_(x,y) and μ_x, μ_x([a, ∞)) = val(x_a) |
| 9.7 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.1 | yes (open head) | yes | quadrant functions determine finite measures on ℝ² |
| 10.2 | ContinuousRankLatticesAndFiltrations 4.2 | yes (open head) | yes | ν_(x,y) and μ_x, μ_x([a, ∞)) = val(x_a) |
| 10.2 | ContinuousRankLatticesAndFiltrations 5.1 | yes (open head) | yes | (b) d² = ∫ (s − t)² dν; (c) moments |
| 10.2 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes (open head) | yes | (a) Hadamard; (b) cone structure, ⊞ = ∗, ⟨x, y⟩ = M(x, y), ‖x‖² = M(x, x) |
| 10.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes (open head) | yes | (a) marginals, (b) ν_(x,x), (c), (d); m and M |
| 10.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes (open head) | yes | (b) d² = ∫ (s − t)² dν; (c) moments |
| 10.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes (open head) | yes | modularity, strictness, rank–nullity, rank(U^ι) = card(ι)·rank(U), images do not increase rd |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes (open head) | yes | (b): ⟨a·x, b·y⟩ = ab⟨x, y⟩ on a CAT(0) cone |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes (open head) | yes | (a) Hadamard; (b) cone structure, ⊞ = ∗, ⟨x, y⟩ = M(x, y), ‖x‖² = M(x, x) |
| 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes (open head) | yes | quadrant functions determine finite measures on ℝ² |
| 1.4 | EntropyAndSourceCoding 1.1 | yes (main) | yes | relabelling for f injective on the values of X; each term of H(X \| Y) is ≥ 0 (section 1.4 is the unit this package adds to EntropyAndSourceCoding) |
| 1.4 | ProbabilisticAndMetricNumberTheory §5.1a | yes (main) | yes | the chain rule; already a supplier of that roadmap (section 1.4 is the unit this package adds to EntropyAndSourceCoding) |

Outside needs lines: GaussianTailsAndOrthantProbabilities 2.4 (Sheppard's quadrant formula, a Check of 10.3) is on main under that number; RealisationOfMatrixRankFunctionals 3.2 (the Check of 9.7) asks for every matrix over R and labels by Λ ∪ {∗}, and its own Check has the remark on integer matrices over ℚ; ContinuousRankLatticesAndFiltrationsPartII 4.4 (flat sets, comparison only) exists; ArithmeticDynamics 2.6 and 2.7 exist with the subjects named; the other roadmaps named in Scope and ownership exist on main (Exchangeability under `Completed/`).

## The adversarial pass: README targets

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 | binary I = {0, 1}; I = ∅; mixed (0, b), (1, b) | 4 points; one point; sizes 2 and 3 | holds | none |
| 1.2 | I = ∅; binary {0}, {1}; tail relation | π_∅ = ⊤, π^∅ = ⊥; π_0 ⊔ π_1 = ⊤, π^0 ⊓ π^1 = ⊥; above every π^I, supported on no finite I; Bell(4) = 15 | holds | none |
| 1.3 | (a) I = J; P = ⊤; P = ⊥, J = I = {0}; (b) I = I′ = {0}, P = π_0, P′ = ⊤; (c) empty family | P ⊓ π_∅ = P; π^J ⊔ π_I = π_(I∖J); π_0 against ⊥; π^0 against ⊥; ⊥ = ⊤ ⊓ π^∅ | holds; both controls separate | none |
| 2.1 | inverse of a renaming; size 3, cycle, classes {0, 1}, {2} | for a fixed part off I the map is an injection of a finite fibre, so a bijection; {1, 2}, {0} against {0, 2}, {1} | holds | none |
| 2.2 | binary {0}, {0, 1}; g on I, π^J with J ∩ I = ∅ | orders 2 and 24; points agreeing off J agree on I, so their images do | holds | none |
| 2.3 | f = ω_0, f′ = ω_1; f = 0, f′ an indicator | swap; counts (#Ω_I, 0) against (#Ω_I − 1, 1) | holds | none |
| 2.4 | r_σ r_τ; r_σ·π_J | ω ∘ τ⁻¹ ∘ σ⁻¹ = r_(στ)(ω); agreement of ω ∘ σ on J is agreement of ω on σ(J) | holds | none |
| 3.1 | binary {0}; size 3, classes {0, 1}, {2}; π^0 on I′ = {0, 1} | log 2 and 0; (2 log(3/2) + log 3)/3 ≈ 0.6365; log 2 | holds | none |
| 3.2 | π_({0,1}) < π_0; ⊥ < π_0 on {0} | 2 log 2 > log 2; log 2 = log 2, ⊥ unsupported | holds | none |
| 3.3 | (b) I = I′ = {0}; (a) π^0, {0} ⊂ {0, 1}; (d) σ(I) ⊆ I ∪ S | log 2 against 2 log 2; 0 against log 2; (c) on I ∪ S then (a) twice | holds | none |
| 4.1 | ⊥, π_1, ⊤ on I = {0} | (i)–(vi) hold; at t = 0, ⊤ ⊓ π^0 = π^0 ≠ π_1 | holds | none |
| 4.2 | N_({0})(⊤); restriction of a lift | ⊥, π^0, ⊤, restricted π_0 then ⊤ from −1; (P ⊓ π^I) ⊔ π_I = P | holds | none |
| 4.3 | I = ∅; N_({0})(⊤) on {0, 1}; I ∩ I′ at t ≤ 0 | ⊤ for t > 0 and ⊤ ⊓ ⊥ = ⊥ for t ≤ 0; π_1 ⊓ π^({0,1}) = π^0; the relation is unchanged when the coordinates of I ∖ J, I′ ∖ J are changed in both points | holds | none |
| 4.4 | sums across t = 0; L_(−1) zero; L_(−1) F(π_I); renaming on I, filtration on disjoint J at t ≤ 0 | x_j(s) ≤ π^(A_j) ≤ π_(A_k) ≤ x_k(t); N_I(⊤); zero; P and π^J both fixed | holds for every real ϱ | none |
| 4.5 | x = F(π_0), x′ = F(π_1), ϱ = −1; L_1 N_I(⊤); D_ξ L_ϱ | F(π_({0,1})), then zero = zero + zero; zero; x^I at t/ξ − ϱ on both sides | holds | none |
| 4.6 | q_j = 1; one block, q = 2 | pow_c = Σ x_j; norm² = 2·(1/2)·‖x‖² | holds | none |
| 4.7 | (a) t ≤ 0; ι_0 = ι_1 = id; (d) | both sides: related through ι and agreeing off ι(I); D_(1/√2) x of norm ‖x‖/√2; g′ acts on the copy c as r_c g r_c⁻¹ | holds | none |
| 5.1, 5.2 | F(π_I); N_I(⊤); upper quantile | q = 1, μ = log 2·δ_1; q = −1; sup{t : P(X < t) ≤ u} = inf{x : u < P(X ≤ x)}, both 1 for δ_1 | holds | none |
| 5.3 | F(π_I), N_I(⊤) on {0}; F(Y), F(Y′) with Y ≤ Y′ | log 2, −log 2, d² = 4 log 2 = log 2·2²; min(H_I(Y), H_I(Y′)) = H_I(Y′) | holds | none |
| 5.4 | J = {0}, I = {0, 1}, F(π_J), N_J(⊤); the general step | −log 2 over J, 0 over I; over I the profile is the profile over J with its zero block longer by D, and a common chain over I gives h_x(t) ≤ h_(x′)(0) for t > 0, so no h has q_x > 0 > q_(x′) | holds | none |
| 5.5 | zero; disjoint sums; T_W | q = 0 a.e. gives μ = H(I)·δ_0 and x = zero; h adds; Σ w_c²‖x‖² | holds | none |
| 5.6 | I = {0, 1}, chain π_I < π_0 < ⊤, x = F(π_0), x′ = N_I(⊤); short chain; r = 0 | ξ = (0, 1), ξ′ = (−1, −1), sums log 2 and −log 2 = −∫ q_x (5.3(c)); 0 against log 2; I = ∅, both sides 0 | holds | none |
| 6.1 | three lines in K² | x ∗ y = y ∗ z = const_1; the two sides are ℓ₃ and ℓ₁ at level 3/2; hypothesis: ℓ₃ against 0 | holds | none |
| 6.2 | (b) a = 0, b = 0, a = b = 0; z = const_c; the max formula | both sides (b·z) ∗ y, (a·z) ∗ y, y; shift_((a+b)c) y; max(s/a, (c − s)/b) ≥ c/(a + b) | holds | none |
| 7.1 | W ⊠ W in one coordinate | mass = mass² | holds | none |
| 7.2 | S = U = ℓ in K²; ranks in identities 2 and 3 | 1/2 against 1/4; (rank S + rank S′ − rank(S ∩ S′))·rank U on both sides; rank(tS)·rank U on both sides | holds | none |
| 7.3 | (b) expansion; z = z′ = const_c; (a) sandwich | cross term 2(m(y) − m(y′))(m(z) − m(z′)); translate by (c, c); n_c ≤ N_c ≤ n_(c″) | (b), (c) hold; (a) outline | none |
| 7.4 | n = 1; closedness of the two classes | gr = identity; sums and meets of pieces computed: rank increments rank(T)·(rank c_j − rank c_(j+1)) agree on both sides | closedness holds; independence is the outline | none |
| 8.1, 8.2 | (1 1); (2); (0); log-sum with a = w_j, b = abs(v_j) | (λ, 1 − λ), E ≤ log 2; E = log 2; none; Σ w log(w/abs v) ≥ −log Σ abs(v) | holds | none |
| 8.3, 8.4 | mono against icr; G(1, 0); pair at d = 0 | lower shifts give smaller spans, so f(s′) ≤ f(s); 1/√(2π) ≈ 0.399; max(ϑ, 0) | consistent | none |
| 8.5 | swap on F(π_0) | F(π_1), not on {0} | holds | none |
| 8.6 | no rows; Id; (1 1) | 0 ≤ f ≤ 0; equality; max(β_1, β_2) ≤ f | holds | none |
| 8.7 | the columns of C, C′ = pC, X; one column; (1 1) with icr | block 2 of C′ is (e_i; 0); C′ = X·q with equal labels and shifts; 0 ≤ ∫ max; E max(X₁, X₂) − E max(X₁′, X₂′) ≤ Σ E (X_i − X_i′)⁺ | holds from CA and f ≤ J | none |
| 9.1, 9.2 | ρ = ∅; v = (0); lax φ | 0; integrand −1 on (−∞, 0); v[φ∘U] ⊆ φ(v[U]) of equal rank | holds | none |
| 9.3 | const_0, const_0, shifts (0, ϑ) | W for b ≤ max(0, ϑ): max(0, ϑ) | holds | none |
| 9.4 | ξ = 0; convexity | 0 = 0; (b − a)/(1 − λ) − β′_i = u for a = λ(u + β_i) | holds | none |
| 9.5 | z = const_c; one column; ρ = ∅; equality route | card(ρ)·c on both sides; m(z) + m(y); 0 ≤ 0; z_b ∩ (y_i)_(c−β_i) ⊆ (z ∗ y_i)_(b+c−β_i) | holds | none |
| 9.6 | ℤ/2 over ℤ, const_0, const_1; diag | icr((1 1)) = 1, icr((1 2)) = 0; Σ (m(F x_j) + β_j) | holds | none |
| 9.7 | one row, one label | d/dϑ ∫ max(s, ϑ) dμ = μ(s < ϑ), so μ_i[ϑ, ∞) → μ[ϑ, ∞) without atoms; derivative formula 1 + rank(pr_j D) − rank D | consistent; outline | none |
| 10.1, 10.2 | sign changes of (p, q, r); p = 0; d² | same law; N(0, q² + r²) in the second coordinate; (p − q)² + r² | holds | none |
| 10.3 | zero over I = ∅; dilation; Sheppard | P(a ≤ 0, b ≤ 0); ξ²‖x‖² + ξ²‖x‖² − 2ξ·ξ‖x‖² = 0; 1/4 + arcsin(ρ)/(2π) | holds | N01 |
| 10.4 | γ = 0; a^m ↑ a; δ_(−1/i, 0) | ν = 0; Q(a^m) ↓ Q(a); orthant limit 1_(a₁<0, a₂≤0), not an orthant function | holds | C01 |
| EntropyAndSourceCoding 1.4 (addition) | g constant; an uncharged value merged; two of three merged | 0 < log 2; log 2 = log 2; log 3 − (2/3) log 2 ≈ 0.6365 < 1.0986; H(X) − H(g ∘ X) = Σ_a p_a log(p_(g a)/p_a) | holds | none |

## The adversarial pass: declarations of `Suggested.lean`

Context for all 51: namespace `TauCetiRoadmap.EntropyProfilesAndGaussianModels`, no `variable`, `include` or `set_option` line, universes `u v`; every binder is in the declaration's own signature. No Lean was run in this pass; the elaborated types supplied with the package were compared with the README.

| declaration | binders that matter | instances and values | result |
| --- | --- | --- | --- |
| `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem`, `IsFiniteMassSystem` | as in the supplier | compared by script, whitespace-normalised, with the file of ContinuousRankLatticesAndFiltrations at its current head: 12 of 12 identical; `filtrationDist`² = E[(s − t)²]; `degreeIntegral val` = m | sound |
| `constFiltration`, `filtrationDilation`, `colSpan` | `ℝ≥0` scalar | identical to the files of Part II and of RealisationOfMatrixRankFunctionals at their current heads; t = 0 gives const_0 | sound |
| `HasUnitColumns` | `DecidableEq ρ` | (1 1) yes; (0) no; ρ empty vacuous; (1 2) yes | sound |
| `Alphabet`, the `NeZero` instance, `Space`, `Block`, `zeroExtend`, `agreeOn`, `agreeOff` | `2 ≤ card n` | 4 points on {0, 1}; I = ∅ gives ⊤ and ⊥ | sound |
| `IsRenamingOn` | finite I | closed under inverses by the finite-fibre argument | sound |
| `fullEntropy`, `traceEntropy` | uniform law on `Block I` | size 3 with classes {0, 1}, {2}: 0.6365; `agreeOn I`: Σ log card | sound |
| `IsPartitionFiltration`, `IsOnCommonChain`, `zeroPath`, `pathDilation`, `pathSum` | fields (i)–(vii) | zero on every I; ⊥, π_1, ⊤ fails the last field; x + zero = x | sound |
| `profileQuantile`, `profilePairing`, `profileDist` | sSup over all t; integrals over (0, H(I)] | 1, −1, −log 2, 4 log 2; I = ∅: 0 | sound |
| `profilePairing_eq_sum` | `Y : Fin (r + 1) → Setoid`, strict, `Y 0 = π_I`, last ⊤, levels in `range Y` | the three instances of row 5.6; dropping `hxY` gives 0 ≠ log 2 | true as typed |
| `supConv_assoc_of_comparable` | `CompleteLattice L`, `hL`, three L² hypotheses, `hxy` | three lines without `hxy`: ℓ₃ ≠ ℓ₁ at 3/2; with it the family is a chain | true as typed |
| `supConv_filtrationDilation_add` | `a b : ℝ≥0` | a + b = 0 only when both vanish: y on both sides | true as typed |
| `rectangleProduct`, `IsClosedClass`, `AreIndependentClasses` | `ι κ : Type`, `Finite` | κ = Unit: S ∩ U^ι; W ⊠ W: mass = mass² | sound |
| `gaussianExcess`, `Alphabet.IsStablePathPredicate` | five fields | 0.399; "finitely supported" passes, "filtration on {0}" fails `transport` | sound |
| `DistOneCoord`, `oneCoordRank`, `colRankIntegral` | `ρ κ : Type`, `Fintype ρ`, Bochner integral | top of `DistOneCoord` is W of rank 1; identity with const_0: 0; (0): junk 0 | sound |
| `colRankIntegral_supConv_le`, `colRankIntegral_supConv_eq_of_independent`, `antitone_colRankIntegral_supConv_filtrationDilation` | `hM`, `hmass`, `e`, `hv`, `hz`, `hy`; `h𝒲`, `h𝒲'`, `hind`, `hyW`, `hzW`; `hz₀` | z = const_c: equality with card(ρ)·c; one column: m(z) + m(y); ρ empty: 0; ϱ = 0: icr(v, y, β) | true as typed |
| `Alphabet.IsGaussianOnChains` | all I, all (p, q, r) | consistent under sign changes and for p = 0; over two sets I by 5.4 | sound |
| `IsGaussianOnChains.apply_zeroPath`, `.single`, `.pair` | `hQ` in the first two only | I = ∅, p = q = r = 0: rank 1 for a ≤ 0 and 0 after; p = q = ‖x‖, r = 0; ∫ st dγ = pq, d² = (p − q)² + r², ∫ max(s, t + ϑ) dγ = ϑ + G(d, ϑ) | true as typed |

Padding: none found. Every definition is used by a stated headline, and no theorem follows from one library lemma (`supConv_filtrationDilation_add` needs (a) and the computation of (a·z) ∗ (b·z); the decrease of 9.5 needs the inequality and 6.2(b)). Headlines of the README: the Gram formula 5.6, associativity along a chain 6.2, the box inequality 9.5, the consequences of the chain law 10.3; all are stated, none through a stand-in.

## Verified sound

- Counts: 51 declarations read; 47 sections read with all 79 Check bullets evaluated (none false; one, in 10.4, is true but not an instance of its theorem, C01); 72 supplier citations in needs lines resolved (and the 2 of the added unit) at the suppliers' current texts; 15 restated supplier definitions compared by script with the suppliers' files (all identical); 18 of the 86 source locators opened this round in 7 files of AAC26 (PP/PartitionPathsAndColumnAxioms.lean, PP/AntitoneCastSucc.lean, GM/Closed.lean, GM/HSInf.lean, SRI/IntegralCongrAeOfForallEq.lean, SRI/AtTopGe.lean, SRI/CoordLeWithZero.lean), each holding the statement located there; 14 Mathlib and 15 Tau Ceti names opened at the pins (among them `Setoid.comap`, `Setoid.ker`, `Setoid.completeLattice`, `Matrix.map`, `Matrix.fromBlocks`, `Submodule.pi`, `Nat.pairEquiv`, `ConvexOn.slope_mono_adjacent`, `MeasureTheory.tendsto_measure_of_null_frontier`, `MeasureTheory.ProbabilityMeasure.le_liminf_measure_open_of_tendsto`, `MeasureTheory.Measure.countable_meas_level_set_pos`, `MeasureTheory.ext_of_generate_finite`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `ProbabilityTheory.multivariateGaussian`; `TauCeti.labelEntropy` and its lemmas named in the contracts, `TauCeti.sum_mul_log_div_le_of_nonneg` with its hypothesis b_i = 0 → a_i = 0, `TauCeti.sum_mul_log_div_eq_iff` for positive b, `MeasureTheory.Measure.upperQuantile` = sInf{x : t < cdf x}, `MeasureTheory.Measure.map_quantile_volume_Ioo`, `TauCeti.WassersteinSpace.isometry_quantileLp`).
- Dependency check, as run: `depcheck: 39 roadmaps, 131 edges, 0 problem(s)`. No UPWARD or CYCLE line. ContinuousRankLatticesAndFiltrations (6), RealisationOfMatrixRankFunctionals (8), ProbabilisticAndMetricNumberTheory (73) and ContinuousRankLatticesAndFiltrationsPartII (498) precede this roadmap (499) in the merge order; EntropyAndSourceCoding and GaussianTailsAndOrthantProbabilities are on main.
- The supplier addition: EntropyAndSourceCoding is on main under `TauCetiRoadmap/`; its Layer 1 ("Layer 1: entropy of families of labels") ends with 1.3 before its Examples; 1.4 occurs nowhere in its README on main or in its open revision; the unit has the form of 1.3 (heading, statement, Route, Checks, needs line), no record line, no source line, no gap, and its route derives the statement from 1.1 and the chain rule. The pinned Tau Ceti has only the injective case (`TauCeti.labelEntropy_comp_of_injective`), and no roadmap on main or at an open head states the equality case. The second record of `additions.json` is Layer 6 of this roadmap, whose supplier is still a pull request, with the sentence saying where it belongs.
- Ownership by object, searched on main and at the heads of the open roadmap pull requests: entropy profiles, coordinate alphabets, renaming groups, column functionals, the integrated column rank and the Gaussian chain law are stated nowhere else; the two supplier roadmaps name this roadmap as a planned user only. No declaration of `Suggested.lean` has the fully qualified name of a declaration of a roadmap I could read (the restated definitions are in this roadmap's namespace).
- Policy: no pull-request number, process word, machine path, `gap:` token, "must provide" line, `lemma` or `set_option` in the README, the Lean file or the addition; no line of the Lean file over 100 characters; the pull request changes only the package folder.
- Copyright: wording compared, statement against code, for 4.1 (AAC26, PP/PartitionPathsAndColumnAxioms.lean lines 67–74), 5.6 (PP/AntitoneCastSucc.lean lines 82–87, 122–124, 180–181), 7.2 (GM/HSInf.lean lines 42–58), 7.3 (GM/Closed.lean lines 145–150), 9.2 and 9.5 (SRI/AtTopGe.lean lines 26–34), 9.7 (SRI/IntegralCongrAeOfForallEq.lean lines 102–109), 8.7 (SRI/CoordLeWithZero.lean line 170), and the docstrings of `IsPartitionFiltration` and `profilePairing_eq_sum`: the README's sentences are its own; what coincides is the mathematics. Arrangement: the source is a tree of Lean files; Layers 1–5 and 8 draw on one folder, Layer 6 and 9 on another, Layer 7 on a third, Layer 10 on three, and the order of Layers 1–5 is forced by the needs lines 1.2 → 2.1 → 3.3 → 4.4 → 5.1.

## Not verifiable

- 7.3(a), the finite-join step, 7.4, the independence of the two classes for n ≥ 2, and 9.7, the induction on the rows: the README declares these three routes outlines and names the difficult step of each. I checked the statements on the instances of the tables and that the source has theorems of these shapes (AAC26, GM/Closed.lean lines 145–147; GM/HSInf.lean lines 129 and 162; SRI/IntegralCongrAeOfForallEq.lean lines 102–109, whose hypotheses are those of 9.7 over a field), not the proofs.
- Elaboration of `Suggested.lean` and of the added declaration, and whether the `import Mathlib` line of `additions/entropy-coarsening-equality.lean` is dropped when the unit is appended to a file that already has it: no Lean was run in this pass.
- 68 of the 86 source locators were not reopened this round; round 1 read all 20 files.
- The planned consumers named under Downstream consumers are neither on main, nor open, nor on the board; the README says "planned" each time and nothing rests on them.

## Source issues

- none

## For the human reviewers

- **Scope.** All 86 source locators are into AAC26 (GitHub, AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd), which `sources.toml` describes as machine-written and unrefereed; no journal article or monograph is cited for any headline or central notion.
- **Scope.** Personal mathematics: AAC26's named authors are L. Alpöge and A. V. Sutherland (with "Anonymous" and "Claude" in the README's reference); the pull request's author is CBirkbeck; no name matches.
- **Scope.** Importance and fit: every user the README names is a planned roadmap that does not exist yet; the lowest rung (Mathlib `Setoid`, Tau Ceti `labelEntropy`) is close to the library.
- **Licence.** Several definitions of `Suggested.lean` have the bodies of AAC26's (Apache-2.0), and the hypotheses of `profilePairing_eq_sum` are the fields of its chain structure (AAC26, PP/AntitoneCastSucc.lean lines 82–87; PP/PartitionPathsAndColumnAxioms.lean lines 67–74); the README and the manifest now say so.
- **Licence.** The manifest classes the repository's raw files as an author's page; the repository belongs to the readable edition's author, one of the two authors the manifest names.
- **Ownership.** Layer 6 states results the README says belong with ContinuousRankLatticesAndFiltrations 7.2, an open pull request; it now rests on that roadmap alone, so moving it there later is possible.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0a032636c70618c86cc64375d6e1c9a76b87f07d", "job": "RT-EntropyProfilesAndGaussianModels~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
