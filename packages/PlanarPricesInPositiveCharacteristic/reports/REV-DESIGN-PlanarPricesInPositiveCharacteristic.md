<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40638#issuecomment-7897244473 -->
Review (claude) of e1438fd

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (the docstrings and definitions of Flavor, Near, Final, GrammarSpec, PatchSpec, PatchCrossing, Exact and Spec against 2.1, 2.3, 3.1, 3.2 and 4.3; OAI26TCD Definition 2.18 and Theorem 2.20 against 6.1; OAI26 Theorems 1.1 and 1.2 against the comparison paragraph), none shared: the library is Lean code with one-line comments and the README states its content in sentences of its own; largest share OAI26lib, 14 of 23 locators; contents compared with the library's folder FunctionFieldBSD/SpectralPrices (Spec, Existence, NonTree, Exact, NoPatch) and its folder Diagonal: independent. Layers 1, 5 and 6 have no counterpart file; Layers 2, 3 and 4 follow the order the needs lines force (3.3 needs 2.3; 4.3 needs 3.3).

**Research link:** the headline targets are theorems of the OpenAI mathematics collection (2026): no exact crossing resolution modulo m and planar prices in characteristic p in its Lean library, used there for rank tests over function fields; (P′)_p is the planar input of its preprint on the Tate conjecture for divisors (Theorem 2.20). Rests on the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for the OpenAI collection (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries the notions and headlines 1–2; the comparisons of Layers 1, 5, 6 are derived here. Field: mathematics (asymptotic spectra of tensors). No source author matches a named person.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false statement, no missing hypothesis and no upward or cyclic supply, and every sampled locator holds at the text. All 21 sections were recomputed against the three suppliers as they are now and against the cited modules of the OpenAI library at commit 25d68c0. There are five small corrections and three format notes, none blocking; the one that matters most for the next stage is that another accepted design on the board plans the same new section of ArithmeticTensorPrices, which must be added once.

There is no earlier review and there are no maintainer notes for this roadmap.

## C01 — The new section of ArithmeticTensorPrices Layer 9 is planned twice on the board, and here it is cited without an id

The design of GaussianModelsFromPlanarPrices (accepted, already in the merge order after this roadmap's place) plans the same unit, word for word in substance: a price system with the value −∞ at zero tensors is a local price for the trivial absolute value at its shared-bit price. It cites it as `ArithmeticTensorPrices §9.4` on the needs lines of its 4.1 and 4.2 (`packages/GaussianModelsFromPlanarPrices/design/README.md`, lines 272 and 287). If both packages carry the unit, the second to reach the supplier is renumbered and ArithmeticTensorPrices ends with two sections stating one theorem. The statement must land once: the package that reaches ArithmeticTensorPrices first adds it, and the other cites it and adds nothing.

In this README the needs lines of 1.4 and 5.1 (lines 92 and 329) and the two Dependencies paragraphs (lines 109 and 404) read "ArithmeticTensorPrices Layer 9, with its addition". That cites a whole layer where one unit is used and puts a remark on a needs line. Layer 9 of ArithmeticTensorPrices on main ends with `### 9.3`, and the README there mentions no 9.4, so the unit's id is 9.4: write `ArithmeticTensorPrices §9.4` in those four places, and in the scope paragraph (line 534) say "stated as ArithmeticTensorPrices §9.4" in place of "planned as an addition". I checked the mathematics of the unit as drafted under the supplier contracts (line 580); it is correct (table below, row "Layer 9 unit").

## C02 — The first downstream consumer names a roadmap that exists nowhere and translates its private labels

The bullet on RankTestsAndBlockApproximation (Downstream consumers, line 512) says that roadmap "passes from a dual-test price to a price system by 1.2" and "refers to the parts of this roadmap as PC1–PC4", then maps each label to a section. No roadmap of that name is on main, in an open roadmap pull request, in the merge order or among the board's packages (the only texts that contain the name are this package's own). A reader who looks for it finds nothing, and the label map describes a filing, not mathematics. Keep the mathematical content, "6.4(c) gives over every field a price system on ℝ² with Euclidean wires, the planar hypothesis of a planned roadmap on rank tests", and drop the sentence about PC1–PC4 and the map that follows it.

## C03 — The library's predicate NonTree is not a predicate on `Fin 4` at a fixed pairing

"Reading the library" (Conventions, line 23) says the library's NonTree "on a function of pairs of Fin 4 is non-tree at the crossing pairing". In the library NonTree is defined for a distance on any index type and is existential: some four points a, b, c, e have max(d(a, c) + d(b, e), d(a, e) + d(b, c)) < d(a, b) + d(c, e) (WireGeometry/Defs.lean, the definition NonTree). It is applied on `Fin 4` in FF/NonTree.lean (non_tree) and on an arbitrary finite nonempty S in Cube/Geodesic.lean (plane). So it is "non-tree at the crossing pairing after some relabelling of four points", which is the hypothesis of 4.2 as the README states it, not that of 4.1(b). No statement changes; the sentence should say "its predicate NonTree, for a function of pairs on any type, says that some four points violate the four-point condition strictly; on four sites this is non-tree at the crossing pairing after relabelling".

## C04 — The route of 5.2 cites SpectralPointsOfPlacedTensors §1.2 for a fact that section does not state

The route (line 346) says "A label with several legs at one site groups to the label on the set of its sites (SpectralPointsOfPlacedTensors §1.2)". §1.2 at the supplier's head defines labels with one leg per party and lists their restrictions; the grouped form with several legs at a site is not among its statements (§1.3 has only the case of all legs at one site). The fact is true and takes one line: at a site carrying r legs the grouped label has dimension 2^r and is supported on the indices (j, …, j), and the two 0/1 maps e_(j,…,j) ↦ e_j (other basis vectors to 0) and e_j ↦ e_(j,…,j) are mutual restrictions with the label of dimension 2. Write that sentence in the route and cite SpectralPointsOfPlacedTensors §1.1 (grouping) with §1.2, adding §1.1 to the needs line of 5.2.

## C05 — In 2.1, nearness is congruence only for 0 ≤ ε < 1/2

The first API bullet of 2.1 (line 131) says that "for integers and ε < 1/2, ε-nearness modulo m is congruence modulo m". For ε < 0 no two reals are ε-near, so the relation is empty and is not congruence. Every use in 2.3 has ε ∈ {0, 1/4, 1/2}. Write "0 ≤ ε < 1/2".

## N01 — "The criterion fails" in 6.4

Line 489 says "the criterion of SpectralPointsOfPlacedTensors §9.2 fails over every field". The criterion is an equivalence and it holds; what fails is each of its two equivalent conditions. "Neither side of the criterion of SpectralPointsOfPlacedTensors §9.2 holds over any field" says it.

## N02 — Words about the making of the roadmap

"a section the package adds" (line 580), "planned as an addition" (line 534), "are to be stated" (line 26) and "a roadmap later in the merge order" (line 545) describe the state of the work rather than the mathematics. At the next stage they become "ArithmeticTensorPrices §9.4", "are stated" and a plain citation.

## N03 — The contract entry for SpectralPointsOfPlacedTensors omits two sections the text uses

The entry (line 574) begins "1.2–1.3"; the Conventions inherit 1.1–1.4, the route of 3.1 and the Layer 9 unit use §1.4(c), and the scope list (line 530) names 1.1–1.4. List 1.1 and 1.4 in the contract as well.

## Questions for the author

- 5.1 and the case C = E of 5.2 are, through the dictionary of GaussianModelsFromPlanarPrices 2.2 (tensor valuations are ln 2 times price systems), the statements 4.1 and 4.3 of that design, proved there by the same route. The README says they are "owned here" (line 545). I agree with that choice (see the overlap check), but it leaves the other design restating them. Is it agreed with the author of that design that its 4.1 and 4.3 become citations of §§5.1 and 5.2 here? I could not settle this from the files.

## Adversarial pass

Values computed by me; "L" is the library at commit 25d68c0, "AP2" ArithmeticTensorPricesPartII and "SP" SpectralPointsOfPlacedTensors at the heads of their open pull requests, "AP" ArithmeticTensorPrices on main.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 dual test = span | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | over ℚ: f₁ + 5f₂ = 0 with abs(f_i) ≤ 2 forces f = 0, so t is tested, yet t ∉ span; over 𝔽₃: f = (1, 1) gives 1 + 5 = 6 ≡ 0 and f·t = 1 ≠ 0; b < 0: Q = ∅, span = {0} | holds; hypothesis needed | none |
| 1.2(a), (b) | a = b; two sites at distance ℓ; constant pull-back | d_p(a, a) = 0 by colocation (AP2 §8.4(a)); sum law with #J = 2 gives constant w_p(S)·log₂ 2 = w_p(S); e₀⊗e₀ + e₁⊗e₁ = E_ab(2): 0, 0 ↦ ℓ, constant attained; constant map: all legs at one site, price 0 | holds | none |
| 1.2 API pull-back | maps f′ : S′ → F composed with g | transported elements of g_*U along f′ are those of U along f′∘g, so the quantifier over all maps covers it; wires: g_*E_ab(2) = E_(g a, g b)(2), value c·d_q(g a, g b), 0 when g a = g b | holds | none |
| 1.3 transaction law | V containing a zero object; δ(S₀) = 0; X with fewer than 2 points; x a scalar | zero members give zero words, dropped; at most 2^(εn) nonzero words: n·p(x) ≤ n·max p(y) + δ(S₀)·εn; δ(S₀) = 0: p = 0 on S₀; fewer than two points: p = 0 | holds | none |
| 1.3 Check, cut A = {1, 2} | three pairing sums | d(1,2)+d(3,4) = 0, d(1,3)+d(2,4) = 2, d(1,4)+d(2,3) = 2: maximum attained twice | tree-like, as stated | none |
| 1.4 and its Checks | family T, 0 at width g with F(T) = g | with −∞: soft_g(g, −∞) = g ✓; with 0: soft_g(g, 0) = g·log₂(2 + 1) ≈ 1.585·g ≠ g; two sites: soft_g(0, 0) = g·log₂ 2 = g | holds | none |
| Layer 9 unit (line 580) | block family with a zero member; a site of S without legs; δ(S) = 0; S a point; scalar c = 0 | mixed index tuples of the sum vanish since a coordinate lies in at most one support, so the 0/1 maps carry Σ T_i onto ⊕ T_i; Φ(⊕) = Σ Φ gives soft_(δ(S)); zero member contributes 2^(−∞) = 0; δ(S) = 0 or one point: H = 0 on nonzero tensors, law is max; c = 0: both sides −∞ | holds | C01 |
| 2.1 against L | host with pin counts 0 at pin 0 and 1 at pin 1; 7, 1, 2 mod 3 | dyadic value 2^(−1)·1 = 1/2, residue value 0 (L: cash(e) = 1 if e = 0 else 0, Flavor.lean line 21; Host.val, Soup.term, bundleValue all weight by cash); 7 − 1 − 3·2 = 0; 5 − 3z ∈ {…, −1, 2, 5}, least abs 1 > 1/4; clause (v) is L's Expands at residue m | matches L | C05 |
| 2.2 against L | each of (a_m), (c_m), (d_m), (e_m) | HostDiagonal (Host.lean line 67), PatchImpliesCompression (GrammarSpec.lean), PhaseA with Near (1/4) (Final.lean line 24), PhaseB; the four step theorems are the ones no_patch applies (NoPatch.lean lines 28–31) and are declared as theorems in HostSimulate, GrammarStep, PhaseA, PhaseBOutput | matches L | none |
| 2.3 | m = 1, 2, 3; z = 0, 1 | 1/4 + 1/4 = 1/2; abs(1 − m·z): m = 2: 1, 1; m = 3: 1, 2; m = 1, z = 1: 0 ≤ 1/2 (no contradiction, so m ≥ 2 needed); L: Near.diag gives 1 ≤ ε | holds | none |
| 3.1 definition against L | Resolution m | ∀ D > 0, eventually in w: at most 2^(w/D) (natural division, = 2^⌊w/D⌋) terms, each Small 1 (tables ≤ 2^(1·w)), load u + v ≤ w (Term.width), congruence in ZMod m; exponent field unused | matches L | none |
| 3.1(a)–(c) | m = 1; m = 6; p = 3, entry −1; D = 1; counts at 2D | mod 1 the empty family works; mod 6 ⇒ mod 2 and mod 3; −1 ↦ 2 ≤ 2^w for w ≥ 1; D = 1: 2^w terms of SP §9.1; 2^(w/(2D)) ≤ 2^⌊w/D⌋ iff w/(2D) ≤ ⌊w/D⌋, true once w ≥ 2D since ⌊w/D⌋ ≥ w/D − 1 | holds | none |
| 3.2 against L | M; N, J, k; digit count; energy; counts | L: M = 1; straighten at N = 4K, C = K; J = N·N + 1, k = w/J; digits gives m summands in {0, 1}; child energy + k ≤ parent, size bound C + 8; energy ≤ N²·32w·N² = 32N⁴w; resolution used at 2D; final count 2^w ≤ 2^(2w); 4 ≡ 1+1+1+1 mod 5 | outline matches L | none |
| 3.3 and second route | m = 6, p = 3 | 3.1(a): mod 6 ⇒ mod 3; 3.1(b) ⇒ cheap over 𝔽₃; AP2 §9.2(b) at ℚ has the product formula at the identity, AP2 §2.3(b) at ρ : ℤ → 𝔽₃ gives a geometric price over 𝔽₃, AP §9.3(d) excludes cheap resolutions; L: impossible (hm : 2 ≤ m) | holds by both routes | none |
| 4.1(a), (b) | zero pseudometric; unit square | zero function: sums 0, 0, 0, tree-like, so non-tree ⇒ scale ≥ diameter > 0; square: 2√2 ≈ 2.828 > 2 = 2; (b): words of length n in Y₁, Y₂ are square terms of load n, at most 2^(n/D) of them | holds | none |
| 4.2 | insertion at t; bound D; three points | d(a, ∗) ≤ (1 − t)·0 + t·d(a, b), d(∗, b) ≤ (1 − t)·d(a, b) + t·0, sum ≥ d(a, b), so both equalities; ‖r(x) − x‖ ≤ ‖x − o‖ as o ∈ S, so ‖r x − r y‖ ≤ D(x, y); example: r(2, 0) = (1, 0), r(0, 3) = o (3 < √10), 1 ≤ 2 + √13 + 3 ≈ 8.606 | holds | none |
| 4.3 against L | K = 𝔽₂(t); class Existence | L: for every field K with CharP K p there is P : Price K Plane with P.d = dist (Spec.lean lines 13–15); instance: non_tree, plane, extend_field along ZMod.castHom (Existence.lean lines 64–70) | matches L | none |
| 5.1 | t = 0; a = b; wire example | δ({a}) = 0 = d(a, a); hypothesis is that of AP2 §1.1 at W = δ; (0,0)–(1,1): √2 ≈ 1.414 ≤ (2 + 2)/2 | holds | none |
| 5.2 | square, triangle, tetrahedron, star tree | 2; 3/2; 6·(π − arccos(1/3))/(2π) = 6·1.91063/6.28319 ≈ 1.8245; star: legs 1/2 + (1/√3 − 1/2) = 1/√3 (circumradius), total 3/2 + 1/√3 − 1/2 ≈ 1.577 ≠ 3/2 | holds | C04 |
| 5.3 | a = 1; a = 1/2; a = 2; label on (0,0), (1,0), (0,1) | c(i) = a·u_i at fraction 1 − a: ‖u − a·u‖ = (1 − a)‖u‖, ‖a·u‖ = a‖u‖; D_a D_b = D_(ab), D_1 = id; D_a p ≤ p and minimality give equality, a > 1 through 1/a; (1 + 1 + √2)/2 ≈ 1.707, halved ≈ 0.854 | holds | none |
| 5.4 | entry size; zero tensor | entry size is local only at width 0 (AP §8.4 Checks), V₁ of two points > 0; F(0; a·x) = −∞ = a·(−∞) | holds | none |
| 6.1 | two points; unit square; three points with the cut {x} | a = ℓ, F = rank; a = 2: side F = √2, diagonal 2^(√2/2) ≈ 1.633 ≤ 2; a·(1, 1, 0) is never three positive distances; a ≥ diam S since log₂ F(E(2)) ≤ 1 | holds | none |
| 6.1 against OAI26TCD | Theorem 2.20 | finite planar S of positive diameter, a spectral functional δ(S)·log₂ F_S over the algebraic closure of 𝔽_p with binary wires at their lengths (OAI26TCD lines 796–798); scale = a | form (P′)_p as stated | none |
| 6.2, 6.4 | 𝔽₂, ℚ; corners 1, 2, 3 | √2 ≈ 1.414 > 1 = 1 for half the Euclidean distance; label on three corners 1.707 ∈ [1.414, 2]; diameter √2 ≠ 2 = V₁ on the square | holds | N01 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | short elements, dual tests, asymptotic spans |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | laws (a): sum law, colocation |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | yes | yes | grouped tensors, prices, price systems |
| 1.3 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | yes | yes | sum bound of §4.4 with only δ(S) (§5.1 API); extensionality |
| 1.4 | ArithmeticTensorPrices §8.4 and Layer 9 | yes | yes, given the new unit | C01 |
| 2.1–2.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | definitions, inputs (a), (c)–(e), scales with large T |
| 3.1 | ArithmeticTensorPrices §5.1; SpectralPointsOfPlacedTensors §§9.1, 9.2 | yes | yes | square terms over a commutative ring; cheap resolutions |
| 3.2 | ArithmeticTensorPricesPartII §8.1; SpectralPointsOfPlacedTensors §9.1 | yes | yes | patch rule; square terms |
| 3.3 (second route) | ArithmeticTensorPricesPartII §§2.3, 9.2; ArithmeticTensorPrices §9.3 | yes | yes | 9.2(b) includes the product formula at the identity |
| 4.1 | ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | yes | yes | separation (b) needs a finite nonempty site set: four sites |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes | yes | the four properties of the class of 6.2; 8.4(c) |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | change of field for any site set |
| 5.1 | ArithmeticTensorPricesPartII §1.1; ArithmeticTensorPrices Layer 9 | yes | yes, given the new unit | C01 |
| 5.2 | SpectralPointsOfPlacedTensors §§1.2, 7.2–7.4, 8.1, 8.3 | yes | yes, except the grouped label | C04 |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | compactness, colocation |
| 5.4 | ArithmeticTensorPrices §8.5 | yes | yes | geometric prices |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2; AsymptoticSpectra §3.1 | yes | yes | |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3; SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | yes | yes | |
| 6.4 | ArithmeticTensorPricesPartII §8.4; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2 | yes | yes | 8.4(d) is characteristic 0 |

## Duplication and supplier order

Mathlib and Tau Ceti at the pins state none of the 21 sections; the search by object ("dual-test price", exact resolutions modulo m, the residue reading, cheap resolutions over 𝔽_p, joint convexity of price systems) over main and the heads of the open roadmap pull requests finds dual-test prices only in ArithmeticTensorPricesPartII §8.4, which this roadmap cites, and nothing on the other objects. ArithmeticTensorPricesPartII lists "geometric prices and the crossing tensor in positive characteristic" as owned by no roadmap, so this roadmap re-plans nothing of it; 6.4 cites its §§8.4(d) and 9.3 for characteristic 0. The one shared object is on the board: GaussianModelsFromPlanarPrices 4.1 and 4.3 (see the question above and C01). This roadmap is the owner because it is earlier in the merge order (it is placed after ArithmeticTensorPricesPartII, before that roadmap), its statements are in the suppliers' own language of price systems and are more general (any pseudometric space in 5.1, any convex subset in 5.2), and it needs them for 5.4; citing the other design would put EntropyProfilesAndGaussianModels and its further suppliers before this roadmap for no mathematical reason.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices (and GaussianModelsFromPlanarPricesPartII, which shares nothing); dual-test prices and the characteristic-0 plane: ArithmeticTensorPricesPartII; price systems, V₁, the crossing tensor and the four-point criterion: SpectralPointsOfPlacedTensors; local and geometric prices: ArithmeticTensorPrices; nothing else shared with them.

The dependency check prints:

    candidate: PlanarPricesInPositiveCharacteristic is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
    depcheck: 55 roadmaps, 189 edges, 0 problem(s)

No UPWARD or CYCLE line. The section check prints 28 lines of one shape, for the needs lines at README lines 56, 73, 193, 209, 259, 344, 420, 451 and 491, for example

    UNRESOLVED: TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:56: SpectralPointsOfPlacedTensors §1.3: no roadmap has that name

and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Every one of the 28 names SpectralPointsOfPlacedTensors. I believe they are false positives: that roadmap is in the merge order before ArithmeticTensorPrices, ArithmeticTensorPrices on main already cites it, and its README at the head of its open pull request has each cited section (§§1.2, 1.3, 4.1–4.4, 5.1, 5.2, 7.2–7.4, 8.1, 8.3, 9.1–9.3), all of which I opened. No needs line cites a roadmap later in the order, no two sections need each other, and no supplier gap is left: the one statement the suppliers lack is the Layer 9 unit of C01.

## Verified sound

- All 21 sections recomputed (table above); all 25 Checks blocks evaluated, every Check true and each tests something (none restates its definition).
- Sampled locators, all 15, read at the text: 1.1 (FF/NonTree.lean, span, line 30); 1.3 (no locator: route written in full, recomputed); 2.1 (Flavor.lean lines 11–43, Near.lean line 22, Soup.lean lines 113–116 and 198–199, GrammarKnit.lean lines 180–185, GrammarSpec.lean Compression, PatchSpec.lean lines 61–79); 2.2 (NoPatch.lean lines 19–31, Host.lean line 67, Final.lean lines 24–31); 3.1 (Exact.lean lines 29–35; PatchCrossing.lean Term and Term.Small); 3.2 (Exact.lean digits, of_thin, of_spot, depth_lemma, straighten, impossible); 3.3 (Exact.lean line 159); 4.2 (Existence.lean lines 49–70, Cube/Geodesic.lean line 118); 4.3 (Spec.lean lines 13–15, Shear.lean line 62); 5.1–5.4 (no source locator: routes in full from the cited supplier sections, recomputed); 6.2 and 6.4 (the same); 6.1 (OAI26TCD Definition 2.18 and Theorem 2.20, lines 779–798, page 15). The comparison paragraph: OAI26 Theorem 1.1 (line 49, page 2), Theorem 1.2 (line 134, page 3), spectral spaces in Section 2.2 (line 313, page 8).
- Library declarations opened at the pins: `Submodule.exists_dual_map_eq_bot_of_notMem` (`Mathlib/LinearAlgebra/Dual/Lemmas.lean`, hypothesis: projective quotient), `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (`Mathlib/Topology/Compactness/Compact.lean`, needs a nonempty index type: the finite S ∋ o, and the chain members), `zorn_ge₀` (`Mathlib/Order/Zorn.lean`, the dual of `zorn_le₀`; the empty chain needs P nonempty, as 5.3(a) says), `ZMod.castHom` (`Mathlib/Data/ZMod/Basic.lean`), `AlgebraicClosure`, `NumberField`, `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`), `TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`). All exist.
- The names the Conventions say the Lean file will restate exist in the suppliers' texts: `label`, `pad`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `firstIntrinsicVolume`, `HasCheapResolutions` (SpectralPointsOfPlacedTensors), `IsTreeLike`, `IsGeometricPrice` (ArithmeticTensorPricesPartII), `IsLocalPrice` (ArithmeticTensorPrices).
- The plan lists the same 6 layers and 21 sections as the README; every section has a needs line and every layer its Dependencies.
- Headline theorems (from the Summary): no exact resolution modulo m (3.3); planar dual-test prices in characteristic p (4.3) and over every field (6.4(a)); minimal planar dual-test prices are geometric prices (5.4) with the every-field consequences (6.4(b)–(f)); the five planar forms are equivalent and hold (6.1, 6.3). There is no Lean file at this stage; the Conventions say which headlines will be stated and why the dual-test statements cannot be (the grouping of legs of SpectralPointsOfPlacedTensors §1.1 is in neither library), the reason ArithmeticTensorPricesPartII gives for its own 8.4(d).
- Downstream use: planar dual-test price in characteristic p (the existence statement the filing asks for), 5 clauses: prime p → Conventions; field K of characteristic p → Mathlib `CharP`; dual-test price on ℝ² over K → ArithmeticTensorPricesPartII §8.4 with ℝ² as `EuclideanSpace ℝ (Fin 2)`; Euclidean wires → Conventions; existence → 4.3.
- Downstream use: a price system on ℝ² over every field with Euclidean wires (the first consumer's hypothesis), 4 clauses: field K → any; price system → SpectralPointsOfPlacedTensors §5.1; Euclidean wires → Conventions; existence → 6.4(c) (through 5.4 and ArithmeticTensorPrices §9.3(b)–(c)).
- Downstream use: (P′)_p (the planar input of DivisorClassesOnSurfacesOverFiniteFields), 5 clauses: finite S ⊂ ℝ² with at least two points → stated; spectral point on S over 𝔽̄_p → SpectralPointsOfPlacedTensors Conventions with `TauCeti.asymptoticSpectrum` and Mathlib `AlgebraicClosure`; a > 0 → 6.1 (a = w_p(S)) or 6.2(c) (a = V₁(S)); wire values → SpectralPointsOfPlacedTensors §4.2; truth → 6.3. The form agrees with that package's statement of its input.

Source independence: 12 passages compared with 3 sources (the docstrings and definitions of Flavor, Near, Final, GrammarSpec, PatchSpec, PatchCrossing, Exact and Spec against 2.1, 2.3, 3.1, 3.2 and 4.3; OAI26TCD Definition 2.18 and Theorem 2.20 against 6.1; OAI26 Theorems 1.1 and 1.2 against the comparison paragraph), none shared: the library is Lean code with one-line comments and the README states its content in sentences of its own; largest share OAI26lib, 14 of 23 locators; contents compared with the library's folder FunctionFieldBSD/SpectralPrices (Spec, Existence, NonTree, Exact, NoPatch) and its folder Diagonal: independent. Layers 1, 5 and 6 have no counterpart file; Layers 2, 3 and 4 follow the order the needs lines force (3.3 needs 2.3; 4.3 needs 3.3).

Research link: the headline targets are theorems of the OpenAI mathematics collection (2026): no exact crossing resolution modulo m and planar prices in characteristic p in its Lean library, used there for rank tests over function fields; (P′)_p is the planar input of its preprint on the Tate conjecture for divisors (Theorem 2.20). Rests on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for the OpenAI collection (github.com/openai/math, unrefereed, read at commit 25d68c0), which carries the notions and headlines 1–2; the comparisons of Layers 1, 5, 6 are derived here. Field: mathematics (asymptotic spectra of tensors). No source author matches a named person.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and the design has no Lean file; statability of the headlines was judged by reading the suppliers and the pinned libraries.
- The proofs inside the library's modules were not checked: I confirmed that the four step theorems of 2.2 are declared as theorems and that the five modules I opened for them contain no `sorry` or `axiom`, not that the library builds. The Separator, DiskPanel and DiskRouting modules were not opened.
- The polygon calculus behind 3.2 (PatchFinish.lean beyond the names used in Exact.lean) was not read line by line; the README presents 3.2 as an outline.
- Ownership against the board: one accepted design shares statements (question above); whether its author agrees is not in the files.

Automatic checks set aside as false positives: the 28 unresolved-section lines naming SpectralPointsOfPlacedTensors (above); the one "name found nowhere" lead, `PriceSystem.sharedBitPrice`, which is a declaration of SpectralPointsOfPlacedTensors that the README says the Lean file restates.

## Source issues

- **Misprint** in OAI26lib at Diagonal/Near.lean, module heading and Diagonal/GrammarSpec.lean, comment on HasCompression: the source says approximation is modulo even integers; it should be modulo multiples of the reading's modulus, 2 or m; affects nothing.

## For the human reviewers

- Ownership: 5.1 and the whole-space case of 5.2 restate 4.1 and 4.3 of the accepted design GaussianModelsFromPlanarPrices (`packages/GaussianModelsFromPlanarPrices/design/README.md`, lines 266–300); both designs also plan the same ArithmeticTensorPrices §9.4. One must cite the other.
- Licence: the library modules were read from raw files of the repository openai/math at commit 25d68c0, which I classed as an author's page (authors "OpenAI"); the manifest records its licence as Apache-2.0, which I did not read.
- Supplier state: SpectralPointsOfPlacedTensors, cited in 28 places, is still a draft pull request; ArithmeticTensorPricesPartII is an open one.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e1438fd4bac8174e47e598bbc789e7fc9cb18d07", "job": "REV-DESIGN-PlanarPricesInPositiveCharacteristic", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
