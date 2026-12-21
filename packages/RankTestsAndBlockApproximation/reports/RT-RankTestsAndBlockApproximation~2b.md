<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7911723404 -->
Red team round 2 pass b (claude) of b851318

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (linear algebra, tensor prices). No refereed source: both sources are unrefereed (OpenAI Math Release preprint, December 2026, and its Lean library at commit 25d68c0, both read). Maintainers' decision 1 covers what openai/math carries: tuples, approximability, the normal form, recipes, testers, detectors, in prime characteristic under its price class. The characteristic-0 forms (6.2(c), 8.7(c)), the base changes (1.6, 6.2(b), 8.3) and general abelian groups (5.3–6.2) are the roadmap's own, in neither development; whether the decision reaches them is in doubt.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 22 passages compared with 2 sources (13 docstrings of `Suggested.lean` against the docstrings of OAI26lib's `Approx.lean` and `Theorem.lean`, 3 route sentences of 5.2, 5.3 and Conventions against docstrings of `Rectangles/Strip.lean` and `Rectangles/Shear.lean`, and README Summary, 1.3, 2.1, 4.1, 4.4, 5.4–6.2 and 7.2 against OAI26TCD Definitions 2.3, 2.5, 2.6 and 2.11, Lemmas 2.12 and 2.21 and Theorems 2.7 and 2.20), none shared in prose (the Lean declarations are another matter: see the human reviewers' section); largest share OAI26lib, 36 of 36 locator lines (OAI26TCD has 12 printed locators, all in Scope and ownership); contents compared with OAI26lib's folder layout (Approx, MatrixTuples, Rectangles, Decoding, Compression, Theorem): independent (Layer 1 draws on Approx, MatrixTuples/Base, MatrixTuples/Lift and Theorem; Layer 2 on MatrixTuples/Gate and Decoding/Gang; Layer 3 on MatrixTuples/Border and Pack; Layers 4 and 5 split Rectangles; Layer 6 joins Rectangles/Recipe with Decoding/Letters; 1.5, 1.6 and 8.3 have no module), the order being forced by the needs lines 3.2 → 3.3 → 3.5 → 6.1 → 6.2 → 6.3 → 7.3 → 8.7 and 4.3 → 5.2 → 6.1.

**Research link:** Layers 7–8 are the rank-test and detector exclusions that OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", uses in another form (its Theorem 2.7 and Section 7), and that the openai/math library states as its class `Coding.Theorem`; this rests on the README's comparison paragraph and on both sources, read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the characteristic-0 and base-change forms of the headline exclusions are the roadmap's own; no refereed source or cited formal development states them. No finding (P1 or P2); two small corrections and one format note, none blocking. Every repair of round 1 is in place at this head and none introduced an error. The whole README (36 sections, 86 Check items) and the whole `Suggested.lean` (59 declarations) were read again; every route was recomputed, the two supplier roadmaps were reread at their current heads (one has moved since round 1), every cited library declaration was reopened at the pins, and all 36 locator lines were checked name by name against the library's modules at the cited commit.

Source independence: 22 passages compared with 2 sources (13 docstrings of `Suggested.lean` against the docstrings of OAI26lib's `Approx.lean` and `Theorem.lean`, 3 route sentences of 5.2, 5.3 and Conventions against docstrings of `Rectangles/Strip.lean` and `Rectangles/Shear.lean`, and README Summary, 1.3, 2.1, 4.1, 4.4, 5.4–6.2 and 7.2 against OAI26TCD Definitions 2.3, 2.5, 2.6 and 2.11, Lemmas 2.12 and 2.21 and Theorems 2.7 and 2.20), none shared in prose (the Lean declarations are another matter: see the human reviewers' section); largest share OAI26lib, 36 of 36 locator lines (OAI26TCD has 12 printed locators, all in Scope and ownership); contents compared with OAI26lib's folder layout (Approx, MatrixTuples, Rectangles, Decoding, Compression, Theorem): independent (Layer 1 draws on Approx, MatrixTuples/Base, MatrixTuples/Lift and Theorem; Layer 2 on MatrixTuples/Gate and Decoding/Gang; Layer 3 on MatrixTuples/Border and Pack; Layers 4 and 5 split Rectangles; Layer 6 joins Rectangles/Recipe with Decoding/Letters; 1.5, 1.6 and 8.3 have no module), the order being forced by the needs lines 3.2 → 3.3 → 3.5 → 6.1 → 6.2 → 6.3 → 7.3 → 8.7 and 4.3 → 5.2 → 6.1.

Research link: Layers 7–8 are the rank-test and detector exclusions that OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", uses in another form (its Theorem 2.7 and Section 7), and that the openai/math library states as its class `Coding.Theorem`; this rests on the README's comparison paragraph and on both sources, read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (linear algebra, tensor prices). No refereed source: both sources are unrefereed (OpenAI Math Release preprint, December 2026, and its Lean library at commit 25d68c0, both read). Maintainers' decision 1 covers what openai/math carries: tuples, approximability, the normal form, recipes, testers, detectors, in prime characteristic under its price class. The characteristic-0 forms (6.2(c), 8.7(c)), the base changes (1.6, 6.2(b), 8.3) and general abelian groups (5.3–6.2) are the roadmap's own, in neither development; whether the decision reaches them is in doubt.

## Round 1 repairs, verified at this head

| round 1 remark | repaired passage at this head | status |
|---|---|---|
| pass a C01 (the price input also enters 6.1(d)) | How to read the build, line 16: "The price input enters only in Layers 4–5, 6.1(d) and 6.2(a)" | repaired; rechecked section by section: 6.1(a)–(c) use no strip, 6.2(b) uses only `Matrix.rank_map` and 1.6, 6.2(c) reaches the price through 6.2(a), 6.3, 7.3 and 8.7 take the recipe exclusion as hypothesis |
| pass a C02 (QuiverRepresentations §4.1 does not name the declarations) | Scope and ownership, line 903: "QuiverRepresentations §4.1 uses them, while its list of Tau Ceti suppliers names them" | repaired; on main §4.1 speaks of "the pinned arrow extension with corner c" and, on its needs line, of "their classification with fixed end terms", and the declaration names stand in its list of Tau Ceti suppliers |
| pass a C03 = pass b C01 (the reason for not restating Layers 4–5 and 6.1(d)) | Formal statements, line 30: "A general layout of 4.2 may put several registers of a matrix at one site of the plane, which needs the grouping of legs … The excess of 5.1, on which 5.4 and 6.1(d) rest, needs no grouping: its four registers sit one at each of four distinct points"; the module docstring of `Suggested.lean`, lines 42–48, says the same | repaired; r − l = 3 and (a − b)²·bits B = 1000 give four distinct points; `TauCeti/LinearAlgebra/CoordTensor/` at the pin (Basic.lean, BorderRank.lean) has no grouping of legs; the section cited for grouping, SpectralPointsOfPlacedTensors §1.1, is "Grouping along maps of party types" at that roadmap's current head |
| pass a C04 = pass b C03 (`Coding.Theorem` against 8.7(b)) | Conventions, line 28: "asserts, for every algebraically closed field of prime characteristic, the conclusion of 8.7(b) for a nonempty I and with n chosen after C and the test D; 8.7(b) gives that assertion over each such field that has the recipe exclusion"; Downstream consumers, line 894: "follows from 8.7(b) over every algebraically closed field of prime characteristic that has the recipe exclusion" | repaired; the class (OAI26lib, RankTests/Theorem.lean, lines 130–139) has `[IsAlgClosed k]`, `[Fact (ringChar k).Prime]`, `[Nonempty I]`, `[Nonempty M]` and `∃ n ≥ n₀` after `D`; an algebraically closed field is its own algebraic closure, so 8.7(b) applies to it |
| pass b C02 (`exists_forall_not_works_of_charZero_or` is a case split) | the declaration is gone from `Suggested.lean`; 8.7, line 865: "(c) is (b) with 6.2(a) and 6.2(c)"; line 30: "8.7(c) is 8.7(b) with 6.2(a) and 6.2(c)"; module docstring, lines 33–35 | repaired; 8.7(c) keeps its statement in the README; for k̄ with Euc the second sentence of 6.2(c) applies with K = k̄, infinite |
| pass a N01 = pass b N01 (bare section numbers of another roadmap) | Conventions, line 26: "(its Conventions and §§1.2, 1.3, 4.1 and 5.1)"; the docstrings of `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem` and `recipeExclusion_of_charZero` carry "§" | repaired; no other roadmap name followed by a bare number remains in either file |
| pass a N02 ("Check only" beside two citations) | declined in the repair, with the reason that both citations stand inside Checks lists | settled; the reason holds: neither statement nor route of 4.1 or 5.3 uses SpectralPointsOfPlacedTensors §5.3 or ElementarySubgroupsOfChevalleyGroups §0.3 |

No repair changed a definition, a statement or a declaration other than by deleting the one theorem; the changed sentences were each recomputed (rows above) and assert nothing false.

## C01 — "Block approximation", the title's term, names in the cited manuscript a different notion from the one the Summary gives it to

A reader who holds OAI26TCD meets the title's term there with another meaning and cannot tell which of the roadmap's notions it matches. The Summary (line 3) says that approximability of a tuple over a repertoire is "the block approximation of the title". In the manuscript the tuple-level notion is "simultaneous approximation" (Definition 2.3, p. 8; OAI26TCD lines 387–396), and "block approximation" is Definition 2.11 (p. 10; OAI26TCD lines 526–533): a condition on operators on A ⊗ B, namely lying in the closure of products of boundedly many block operators and local operators plus an error of small relative rank, a block operator being arbitrary on B and depending on A through a short list of small summands. In this roadmap that is the recipe of 6.1 composed with R ⊗ 1 up to rank τ·#S·#G², the object of 6.2, not the approximability of 1.3. The comparison paragraph of Scope and ownership (line 932) cites Definition 2.11 only as "its exchange obstruction". The smallest change would be one clause there, for instance: "its block approximation of operators (Definition 2.11, p. 10) corresponds to the recipes of 6.1 with the low-rank repair of 6.2, and its simultaneous approximation (Definition 2.3) to approximability (1.3), which this roadmap's title calls block approximation". The title and the Summary can stay.

## C02 — The locator of 6.3 describes the library's theorem as "for fields of prime characteristic", but the library also assumes the field infinite

The locator line of 6.3 (line 606) says of `no_letters` "there for fields of prime characteristic under Prices.Existence, with J of exponent 2". The declaration (OAI26lib, RankTests/Decoding/Letters.lean, `no_letters`) carries `[Infinite k]` beside `[Prices.Existence]` and `[Fact (ringChar k).Prime]`. The locator of 7.3 (line 693) describes the library's consumer of the same theorem correctly as "for infinite fields of prime characteristic". A reader comparing 6.3 with the library would take the library's statement to cover finite fields. Add "infinite" in the locator of 6.3. No statement of the roadmap changes: 6.3 takes the recipe exclusion as its hypothesis.

## N01 — The route of 8.7(a) cites 8.1, which the needs line of 8.7 does not list

"both scores of a gap are 0 (8.1)" (line 869) uses the convention of 8.1 for an empty ι; the needs line (line 875) and the Dependencies paragraph (line 889) list 8.2, 8.3, 8.5 and 8.6 but not 8.1. It is reached through 8.2, so no order changes; adding 8.1 to both would make the line complete.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes (open head ccb2323) | yes | H(Δ_S(q)) = δ_H(S)·log₂ q; diam(S) ≤ δ_H(S) ≤ tree length; one-party placed tensors have price 0 |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | price systems on a pseudometric space; "The laws of 4.3 and 4.4 hold for H, with trees whose vertices lie anywhere in X"; its first Check gives ℓ·log₂ rank on two points |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, the grouped tensor T_x, products |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | H ≥ 0 on nonzero tensors, constant on ≈-classes |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | price of a placed tensor, independent of S; value 0 at zero tensors |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | product of placed tensors groups to ⊗ up to ≈; its second Check is the wire E_ab(q) |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes | yes | (a): contracting two legs of equal dimension at one party is a restriction |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | monotone and additive on nonzero tensors |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes | yes | sum bound max + δ_H(S)·log₂ m for δ_H(S) > 0, the price being zero on nonzero tensors otherwise; with m = 2 this is 4.3(b) in both cases |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | "In the sum bound of 4.4 only δ(S) enters, for S containing the legs" |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes | yes | (d) the curve lemma, K infinite; its 𝔽₂ non-example is the one the Check quotes |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes | yes | closure at a fixed placement for nonzero members and a nonzero limit; the README treats zero matrices itself |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | H_S is a price for S of at least two points |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes (open head 571f6d5) | yes | "For every field A of characteristic 0 there is a price system on ℝ² over A (SpectralPointsOfPlacedTensors §5.1) whose wire pseudometric is the Euclidean distance"; in Lean there `exists_priceSystem_sharedBitPrice_eq`, on `PriceSystem A (EuclideanSpace ℝ (Fin 2))` |

Both suppliers are open pull requests that add a new roadmap folder and stand before this roadmap in the merge order. SpectralPointsOfPlacedTensors has moved since round 1 (from 811058e to ccb2323); every section above was reread at the new head, and the five definitions restated in `Suggested.lean` (`IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`) still have, field for field, the bodies of that roadmap's Lean file (only docstrings differ, and `pad` here drops an unused `[Field K]`); the namespaces differ, so no fully qualified name is shared.

Prose citations, not suppliers, reread on main: QuiverRepresentations §§1.1 and 4.1; AsymptoticSpectra §3.2 (the two-block rank inside its route, by the range of `fromBlocks A 0 0 D`); ElementarySubgroupsOfChevalleyGroups §0.3 (its first Check is [[0, 1], [−1, 0]], the transpose of the matrix of 5.3); CocliquesColouringsAndTheta §6.2 (rank of a Kronecker product as an inequality); StronglyRegularGraphsAndDesigns Layer 5; SchurWeyl Layer 10. PlanarPricesInPositiveCharacteristic is now an open pull request, later in the merge order; the README names it only as the owner of what this roadmap neither states nor uses, and that roadmap names this one as a possible consumer of its planar hypothesis, so no object has two owners and no edge points upward. RankTestsAndBlockApproximationPartII and DivisorClassesOnSurfacesOverFiniteFields are packages on the board; the README says "would use" and "can cite".

Dependency check, output: `depcheck: 64 roadmaps, 229 edges, 0 problem(s)` (no UPWARD, no CYCLE, no `moved:` line).

Needs of the sections, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

No supplier addition is made and none is needed (`{"additions": []}`); the README has no gap and no "must provide" line. The pull request changes only the package folder and its reports.

## The adversarial pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, matrices of maps | f ∘ g | entry (y, x) = 1 iff y = f(x), so M_f·M_g has entry (z, x) = 1 iff z = f(g(x)) | true | none |
| 1.2 composition, symmetry | (f, S), (f′, S′); (f⁻¹, f(S)) | dim(S ∩ f⁻¹S′) ≥ dim S + dim S′ − dim V; dim f(S) = dim S, dim V_u = dim V_t | true | none |
| 1.3, e ≥ 0 for dim > 0 | each of the five rules, read backwards | a positive-dimensional conclusion has a positive-dimensional premise in every rule; near adds δ ≥ 0 | true | none |
| 1.3 Check, degeneration | k → J_2 → k; error 0 without rule 5 | near with e = δ = 0 is an isomorphism; products and copies keep "some t^I ≅ (J_2)^m, m ≥ 1"; ranks 0 against m | true | none |
| 1.4 propagation | empty product; near; ses | c[0] = 0; subspace S^I of dimension #I·dim S in V^I of dimension #I·dim V; c[t] × c[v] ≅ c[t × v] | true | none |
| 1.5 | empty family; index set empty for one s; block sum | 1 = empty product, 0 = empty sum; rank 0 = product with a factor 0; diag(1, 0, −1, 0) has rank 2 | true | none |
| 1.7 | σ on k(X), on k̄ | σ′(L) = σ(L) read over the larger field; size of C_K equals size of C | true | none |
| 2.2 | C = ∅; e < 0 with C ≠ ∅ | template of Γ^g, error 0 = 0·e; all M_i empty, run on the empty set, zero tuple | true | none |
| 2.3(a) | A = ∅; W = ∅ ≠ A; M = ∅ | 1 = 1; 0 = 0; 0 against the empty product 1, excluded by "nonempty M" | true | none |
| 2.3(b) | scalar c at one cell | σ(g(σ⁻¹(c·v))) = c·σ(g(σ⁻¹ v)); signals of σ ∘ L are σ of the signals of L, the entries 0 and 1 of the identity being fixed | true | none |
| 3.1(a), Check | U = V = k, c = 1, x = 2 | φE₁(0, 1) = (2, 0) = E₂φ(0, 1); φE₂(0, 1) = (4, 0) ≠ (1, 0) = E₁φ(0, 1); in general φE_(xc) − E_cφ = ((x² − 1)·c·v, 0) | true | none |
| 3.2 nearness at depth m + 1 | d′ = f d f⁻¹ | f((op_t + x·d)v) = (op_u + x·d′)f(v) for v ∈ S | true | none |
| 3.3 | products of stable tuples | common index set Π I_i, t_i^I ≅ (t_i^(I_i))^(Π_(j≠i) I_j), depth max m_i | true | none |
| 3.4 | d ≤ 3s; d > 3s; s = 1, d = 10; δ < 0 | b = d, r = 1; r = ⌊d/s⌋ ≥ 3, r·dim t ≤ d + r·s ≤ 2d, dim t < (2 + 1/r)·s ≤ 3s; r = 10, dim t = 2, 20 ≤ 20; then #A = 0 and p = 0 | true | none |
| 3.4 step 4 | π : t^r → product, F = h ∘ π | L(a)F − F(1_r ⊗ G(a)) = (L(a)h − h·op(a))π, zero on π⁻¹(S), of codimension dim V − dim S ≤ δ·d | true | none |
| 4.1 Check, two points | price on two parties with H(E(2)) = ℓ | tensors are matrices, ≈ E(rank); monotone and additive gives H = ℓ·log₂ rank | true | none |
| 4.3(c), (d), (g) | AB = 0; A = 0; X = ∅; s = t | 0 ≤ sum; 0 ≤ sum; 0 = d·bits ∅; 0 = 0; pair formula at X = ∅ fails, as its Check says | true | none |
| 5.2(i) | star at (r, a) | |a − b| + 3 + √(9 + (a − b)²) ≤ 1 + 3 + √10 ≈ 7.162 < 10 | true | none |
| 5.2(ii) | p = (r − 1, c), q = (l + 1, c) | |p − q| = 1; bits X + 2√(1 + (a − c)²)·bits A + 2√(1 + (b − c)²)·bits B − 3(bits A + bits B) ≤ bits X − (bits A + bits B) + (a − c)²·bits A + (b − c)²·bits B | true | none |
| 5.2(iii)–(v) | c = b; c = a; rank 0 | (a − b)²·bits A ≤ 1; −2000 + 1000 = −1000; −3(bits A + bits B) ≤ 0; max(b₀, 0) + 10 = b₀ + 10 | true | none |
| 5.2(vi), (vii) | M = 0; A′ = ∅ | both excesses −3(…) ≤ 0 ≤ b₀; both sides −3(bits A + bits B) | true | none |
| 5.3(a)–(c) | general (x, y); ℤ/3; integer matrices | (x, y) ↦ (x, x + y) ↦ (−y, x + y) ↦ (−y, x); (0, 1) ↦ (2, 0); [[1, 0], [1, 1]]·[[1, −1], [0, 1]]·[[1, 0], [1, 1]] = [[0, −1], [1, 0]]; rows (−y, x) at (a, b), columns (x, y) at (u, v): wires a–v and b–u | true | none |
| 5.4 | strips (0, 3, d₀, 0), (3, 6, 0, d₀), (6, 9, d₀, 0); bits G = 1000 | each cost ≤ 25 + 6·bits G; sum 75 + 18·bits G; exact cost 2√(81 + d₀²)·bits G ≥ (18 + d₀²/10)·bits G = 18·bits G + 100; at 1000: 18110.8 > 18075 | true | none |
| 6.1(b) | one stage; a list | stage_M(F ⊗ 1) − (F ⊗ 1)stage_N = (Σ_j E_ij ⊗ T_ij)(P ⊗ 1), rank ≤ #Y·#B; telescoping gives ℓ·#Y·#B | true | none |
| 6.1(d) | step 1 constants; ℓ = 0 | rank ≤ ℓ·p·#B ≤ ℓ·δ·#A·#B ≤ τ·#A·#B; 1, then 1 + 3·1 = 4, then 4 + 10 = 14 ≤ 15; identity, excess 0 | true | none |
| 6.2 definition | ℓ = 0, I = ∅; one-stage shear | claim: rank(1_S ⊗ sh − R ⊗ 1) > τ·#S·#G² for all R; with R = 1 the rank is #S·Σ_(x≠0)(#G − #G/ord x) ≥ #S·#G·(#G − 1)/2, consistent; Σ_j (1_S ⊗ P_j) ⊗ T_j has entry 1 iff s = s′, x = x′, y = x′ + y′ | consistent | none |
| 6.2(a)–(c) | K = k; k̄ with Euc | (b) is the identity; 6.2(c), second sentence, with K = k̄ | true | none |
| 6.3 | steps 1–4 | U′(1 − AUU′) = 0, rank(1 − AX) ≤ #S − rank A ≤ b·#S; stage defect b + (#J − 1)·e; 1 ⊗ BB′ − AA′(R′R ⊗ 1) = E(1 ⊗ B′) + AE′(R ⊗ 1); total #G·τ·#S·#G | true | none |
| 7.1(b) | j = x(p); j ≠ x(p); n = 2 | sum over u is val x(p) − Σ_(u≠p₁) β(u)·2^(e₂(u)) = val x(p) − val j; 0, or 0 < |d| < 2^n; 16 + 32 = 48 cells | true | none |
| 7.2 | α = 1; α = 0; n = 3 | n⁴·2^n > τ; n^(−4) ≤ 2^(−2000) forces n ≥ 2^500; 3·cap ≤ n^(n⁴(1 + D + 3rK₀)) | true | none |
| 7.3 | R = ∅; s = 0; W = ∅ or M = ∅ | 1 − n^(−10) ≤ α, then n⁴·2^n·α^(n²) ≥ 2⁴·2²·(1 − 2^(−8)) = 255/4 > τ; the same for s = 0 at the zero array; rank fraction 0 < 1 − n^(−10) | true | none |
| 7.3 step 4 | parameters of 6.3 | #I = n⁴, #J = 2^n, bits G = n⁵, b = n^(−8), e = α^(n²), w = cap ≥ 1, δ = 3·#R·n⁴·n^(−30): the five conditions of largeness | true | none |
| 8.4 | H = 0; A = k; ℂ over ℝ | p = 0 sees 0; sees ⇔ injective on I; a real form on ℂ × 0 vanishes at some z ≠ 0 | true | none |
| 8.5(ii)–(iv) | dim X ≥ dim Y; dim X < dim Y | kernel of p ∘ σ on X has dimension ≥ dim X − dim Y + h; kernel + max(0, dim Y − dim X) ≥ h in both cases; ker Ω ⊆ (ker a)^(B′) | true | none |
| 8.6(a) | single-column pure tensors | Δ of ⊗ chart⁻¹(v_i) at column j is Σ_t ⊗_i chart⁻¹(coeff·v_i), so output_D(vac) corresponds to Δ(𝒴) and rank_D(vac) = h | true | none |
| 8.6(b) | q + 1 factors in [0, r₀] | Π v_i − Π n_i = Σ_i (v_i − n_i)·Π_(j<i) v_j·Π_(j>i) n_j ≤ (q + 1)·ε·r₀^(q+1) ≤ ε·(2r₀)^(q+1) | true | none |
| 8.6(c) | y = (⊗_i S_i)·P_T(x) | column j of y is ⊗_i (S_iT_i or S_i) applied to ⊗ N_t, inside ⊗ V_t; e·(S_iT_i)(a, b) = (S_iU_i)(a, b)·e, so mask(y) = (⊗_i (S_iU_i or S_i))·mask(x), invertible in each column; Δ(y) = (⊗ S_i)·Δ(P_T x); e·Π_m (e·G_m + (1 − e)·δ_m) = e·Π_m G_m | true | none |
| 8.6(d), (e) | B′ = ∅; charged array w(i, 0) = sign(i), d = 1 | both sides 0; (score(vac) − δ)·(#I·#B′)^(q+1) ≤ (h − δ·#I^(q+1))·#B′^(q+1); δ ≤ h/#I^(q+1) | true | none |
| 8.7(a) | kernel and gap arithmetic; I = ∅; M = ∅ | n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; 1 − δ·#I^(q+1)/h ≤ 1 − δ/b ≤ α; h ≤ n^(1 + K₀(q+1)); scores 0 so no gap; with #Reg = 0 the rank fraction is 0, so "M nonempty" is needed and stated | true | none |

## `Suggested.lean` declarations

All in `namespace TauCetiRoadmap.RankTestsAndBlockApproximation`; no `set_option`, no sorry'd data, `theorem` throughout, nine theorems with `sorry`. Read in the file and compared with the elaborated types supplied with the job; I ran no Lean.

| declaration | context | README | compared |
|---|---|---|---|
| `Tuple`, three instances, `Tuple.ofMatrices`, `.pi`, `.prod`, `.copies`, `.withOps` | `{k : Type} [Field k] {Λ : Type}`; index types `Fintype` | 1.1, 3.2 | real bodies; agree |
| `Tuple.Near`, `Tuple.ShortExact` | same | 1.2, 1.1 | `finrank V ≤ finrank S + δ·finrank V`; injective, surjective, `Function.Exact`; agree |
| `Repertoire`, `Repertoire.size` | templates over `Fin card` | 1.1 | agree |
| `Approx` | five constructors; `of_copies` with `[Nonempty I]`; `near` with `e + δ ≤ e'` | 1.3 | agree |
| `IsLight` | `[Fintype M]`; `((n : ℝ) ^ 30)⁻¹`, value 0 at n = 0 | 1.7 | agree |
| `Gate`, `signal`, `run`, `rankFrac` | `none` reads the identity entry; one M at all cells; 0/0 = 0 | 2.1, Conventions | agree |
| `AtDepth`, `Stable`, `Packed` | recursion on depth; `F * T = 1`; `(p : ℝ) ≤ δ * card A` | 3.2, 3.4 | agree |
| `Approx.stable`, `AtDepth.propagate` | `1 ≤ s`, `C.size ≤ s`, line hypothesis over all nonzero x | 3.3, 3.5 | agree; `withOps` of `ofMatrices L` in direction `D.mulVecLin` is `ofMatrices (L + x • D)` |
| `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem` | `K : Type*` | the supplier's, restated | bodies identical to the supplier's at its current head |
| `HasEuclideanPriceSystem` | `EuclideanSpace ℝ (Fin 2)` | 4.1 | agrees; same carrier as the supplier's existence theorem |
| `tolerance`, `bits`, `stage`, `recipe`, `shearMatrix` | product in list order; entry 1 at `p = (p'.1, p'.1.2 + p'.2)` | Conventions, 6.1, 6.2 | agree with "entry (y, x) is 1 when y = f(x)" |
| `RecipeExclusion` | G, S, I, J in `Type`; rpow in `2 ^ (bits G / 1000)`; strict `<` | 6.2 | agrees, hypothesis for hypothesis |
| `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero` | `[Infinite k]`; `[Algebra k K]`; `[CharZero k]` | 6.2(a)–(c) | agree |
| `ReadsWith`, `not_forall_readsWith` | G = `I → J`; `0 ≤ e`; `[Nonempty S]` | 6.3 | agree |
| `IsTester`, `cap`, `IsLarge`, `not_isTester` | cells `R × Fin (n ^ 2)`; `d ≠ 0`, `|d| < 2 ^ n`; `0 ≤ α`; a field of n² elements; M and R may be empty | 7.2, 7.3 | agree; true at R, W, M empty (row 7.3) |
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest` and three instances, `.output`, `.score`, `.bound` | C a commutative k-algebra; score 0 at ι empty since q + 1 > 0 | 8.1, 8.6 | agree |
| `Vault`, `.IsGood`, `.Corrects`, `.HasGap`, `word`, `ReadsAffinely`, `Works` | `[Fintype I]`; M finite with decidable equality | 8.2 | agree, clause by clause |
| `not_works_of_isAlgClosed` | `[IsAlgClosed k]`, `[FiniteDimensional k C]`, `n.Prime`, `[Nonempty M]` | 8.7(a) | agrees |
| `exists_forall_not_works` | n chosen after q, c, d, K₀, n₀, δ and before C, D, sign, vault | 8.7(b) | agrees with "depending only on n₀, q, δ, K₀, #Col and dim C" |

Headline theorems of the README (lines 7–10): the normal form (`Approx.stable`, `AtDepth.propagate`), the recipe exclusion with its characteristic-0 form (`recipeExclusion_of_hasEuclideanPriceSystem`, `recipeExclusion_of_charZero`), testers (`not_isTester`), detectors (`exists_forall_not_works`). All four are stated, none through a stand-in. Padding: none; no remaining theorem follows from the others by one tactic (the characteristic-0 form needs the supplier's price system, which is in neither library), and every definition is used by a stated theorem.

## Verified sound

- Declarations read: 59 of 59. README targets read: 36 sections of 36 with their 86 Check items; the 38 rows above carry the values recomputed in this pass.
- Locators verified: all 36 locator lines. Each of the 247 declaration names was searched in the module it is attributed to, read at commit 25d68c0 of openai/math (29 modules), and found. Statements opened and compared: `RankTests/Approx.lean` and `RankTests/Theorem.lean` in full; `SpectralPrices/Spec.lean` (the class `Existence`: prime characteristic, `P.d = dist`); `Rectangles/Strip.lean` (strip conditions, constants 10, 1, 0, `route`, `amplify_iff`, `squeeze`); `Rectangles/Shear.lean` (`back` is (x + y, y); `triplet` and `shear_hard` assume g + g = 0); `Rectangles/Recipe.lean` (`recipe` multiplies in list order; `recipe_app` gives 15; `impossible` refutes rank ≤ τ·#((S × G) × G)); `Decoding/Numbers.lean` (`cap`, `Large`, `often_large`); `Decoding/Tester.lean` (`Tester`, `protocol` with errors (n²·n^(−10), α^(n²)), `refute` through `GaloisField n 2`); `Decoding/Letters.lean` (`no_letters`); `Compression/Proof.lean` (`impossible`, `obstruction`).
- OAI26TCD: Definitions 2.1–2.3 and Example 2.4 on printed p. 8, Definitions 2.5–2.6 and Theorem 2.7 on p. 9, Definition 2.11 and Lemma 2.12 on p. 10, Corollary 2.14 (OAI26TCD line 674), Theorem 2.20 and Lemma 2.21 (lines 796 and 814), Section 7 on p. 35, Subsections 7.2–7.3 on p. 37; the five differences listed against Theorem 2.7 agree with the text (ℤ/n with n = ℓ^t and a subgroup of bounded order; s + 1 columns, s ≍ t² a prime power; h rows with signs ±1; log dim W = o(st); Definition 2.3).
- The statement of "Reading the library" that the library's `Price` is the dual-test price of ArithmeticTensorPricesPartII §8.4, left open in round 1: `Spec.lean` imports the library's `Schanuel/TensorPrice/Labels` module, and §8.4 of that roadmap gives `TensorPrice/Basic.lean (… IsPrice, Price, Laws)` as its locator.
- Library declarations opened at the pins: 13 of Tau Ceti (`Matrix.rank_map`, `Matrix.rank_add_le`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_le_iff_exists_mul_mul_eq`, `Matrix.kroneckerPi` with `_mul` and `_one`, `TauCeti.QuiverRep.arrowExtension` with the quotient as first argument, `.arrowExtensionComplex_shortExact`, `.arrowExtensionSection`, `.exists_arrowExtension_iso_fixing_ends`, `TauCeti.CoordTensor.restrictLE`) and 30 of Mathlib, each in the file the README names where it names one; all exist with the stated content. Neither pin has a rank formula for a Kronecker product or for `Matrix.blockDiagonal`, and no roadmap states one for families, so 1.5 has no other owner.
- Supplier citations checked: 14 on needs lines (table above), 6 prose citations of roadmaps on main, 3 roadmaps named as outside this one.
- Ownership by object, in the roadmaps on main and the open pull requests: approximable tuples, depth and packing, recipes and the recipe exclusion, testers, detectors, Euclidean planar price systems. No second owner; no declaration shares a fully qualified name with another roadmap's.
- Policy: no pull-request number, process word, machine path, extraction line number, `lemma` or `set_option` in the README or the Lean file; every section has a needs line and a locator.

## Not verifiable

- That `Suggested.lean` elaborates: this pass runs no Lean; the elaborated types supplied with the job were read instead.
- ArithmeticTensorPricesPartII §9.3(b), the existence of the planar price system in characteristic 0, is that roadmap's own target; only its statement was checked.
- "over an algebraic closure of 𝔽_p" in the comparison with OAI26TCD: the text extraction prints the base field of its Section 2 without the overline (OAI26TCD line 356), so the bar was not read from the text.
- 8.6(f): the multilinearity of the entries of Ω_T in the signals was checked term by term (each entry is a k-linear combination over columns of products over the cells of forms linear in one signal), but the identification of Reg with M^(Pos × [n²]) and of the run with that matrix was not written out index by index.

## Source issues

- none

## For the human reviewers

- **Scope.** README line 29 lists what has no counterpart in OAI26lib: 1.6, 3.1 beyond tuples, symmetry in 1.2, base change in 1.7, 5.3 beyond exponent 2, 6.2(b)–(c), 8.3. The headline forms 6.2(c) and 8.7(c) are among them; no refereed source states them.
- **Scope.** Both cited sources have OpenAI as author; no name matches the pull request's author. The statements above are derived in the README from SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, both still open pull requests.
- **Licence.** `Suggested.lean` lines 64–160 (`Tuple`, `ofMatrices`, `pi`, `prod`, `copies`, `Near`, `ShortExact`, `Approx`, `IsLight`) agree in names, binders and bodies with `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Approx.lean` and `Theorem.lean` of openai/math; the manifest records Apache-2.0.
- **Licence.** `Suggested.lean` lines 423–430 and 531–600 (`cap`, `IsLarge`, `Vault`, `IsGood`, `Corrects`, `HasGap`, `word`, `ReadsAffinely`, `Works`) likewise follow `Decoding/Numbers.lean` and `RankTests/Theorem.lean` of that repository, fields and hypotheses in the same order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b85131843b9a4d0fb80f64f1c087925012e91ff9", "job": "RT-RankTestsAndBlockApproximation~2b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
