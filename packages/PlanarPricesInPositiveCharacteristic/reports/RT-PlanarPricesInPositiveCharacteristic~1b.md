<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40911#issuecomment-7907870183 -->
Red team round 1 pass b (claude) of 0614ba5

Verdict: accepted

**Source independence:** 10 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 14 locator lines (OAI26TCD shares one, at 6.1); contents compared with OAI26lib (a code repository without a table of contents: its module folders) and with the contents page of OAI26: independent.

**Research link:** 3.3 and 4.3 are the planar-price statement in prime characteristic that the OpenAI formal library (2026) states as its class `Existence` and uses for rank tests over function fields; (P′)_p is Theorem 2.20 of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026). Rests on README 4.3, 6.1 and on both texts, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, whose library (commit 25d68c0) and two preprints, unrefereed as verified from the files, carry the headlines. Field: mathematics (asymptotic spectra of tensors). Authors: OpenAI, not the pull request's author. Lowest rung: pinned Tau Ceti carriers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Five small corrections and four format notes, none blocking. Every Lean declaration, every README target, the supplier addition and every supplier citation were read in full; the library locators of Layers 1–4 were opened in the library's files at the cited commit; no statement was found false, vacuous or unowned.

Source independence: 10 passages compared with 3 sources, none shared; largest share OAI26lib, 14 of 14 locator lines (OAI26TCD shares one, at 6.1); contents compared with OAI26lib (a code repository without a table of contents: its module folders) and with the contents page of OAI26: independent.

Research link: 3.3 and 4.3 are the planar-price statement in prime characteristic that the OpenAI formal library (2026) states as its class `Existence` and uses for rank tests over function fields; (P′)_p is Theorem 2.20 of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026). Rests on README 4.3, 6.1 and on both texts, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, whose library (commit 25d68c0) and two preprints, unrefereed as verified from the files, carry the headlines. Field: mathematics (asymptotic spectra of tensors). Authors: OpenAI, not the pull request's author. Lowest rung: pinned Tau Ceti carriers.

## C01 — The Needs line of 6.4 omits 6.3, which its route uses

A reader who builds 6.4 from its Needs line (line 582: 4.3, 5.2, 5.4, 6.2 and supplier sections) has 6.2 only conditionally: 6.2 is stated "for a prime p for which the forms of 6.1 hold". The route (line 584) says "(b)–(f) are 6.2 by 6.3", and 6.3 is on neither the Needs line nor the Dependencies sentence for 6.4 (line 600). Nothing is mathematically missing, since 4.3 is (P_L)_p and 6.2 needs 6.1, and no cycle arises. Add 6.3 to the Needs line of 6.4 and to its Dependencies sentence.

## C02 — The Lean statement of (P′)_p is the case K = 𝔽̄_p of the statement of 6.4(d), with V₁(S) weakened to "some a > 0"

`exists_spectralPoint_scale_mul_logb_eq_dist` follows from `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` at `AlgebraicClosure (ZMod p)` with a = `firstIntrinsicVolume S`; the only extra step is a > 0, which the equation itself gives at one pair x ≠ y (the distance is positive and log₂ F ≥ 0 on a nonzero wire). The module docstring already uses this reasoning to leave (P)_p, (S)_p and (N)_p unstated ("are the statements of 6.4 at …"). So as an acceptance test the declaration asks for nothing beyond 6.4(d). If it is kept because it is the form OAI26TCD Theorem 2.20 and the README's downstream bullet use, the docstring would say that it is the instance of 6.4(d) kept for that reason; otherwise it would be deleted from `Suggested.lean`, the README keeping 6.3 as it is.

## C03 — Nine sections carry no locator, and the Conventions do not say that they cite no source

1.3, 1.4, 5.1, 5.2, 5.3, 5.4, 6.2, 6.3 and 6.4 have no "Locator:" line (6.3 and 6.4 have only "Lean:"). The paragraph "Sources and route detail" (line 24) says that every route is written here, but not which statements have no source, so a reader cannot tell an omitted locator from a statement proved here for the first time; the two suppliers say it explicitly ("… cite no published source: their statements and routes are given here in full"). Add that sentence with the list. For 5.2 the manuscript form exists and could be named as compared only: OAI26 Theorem 1.1, item 1 (p. 2), which I read (OAI26 line 52).

## C04 — The Check "The count at one step" of 3.2 uses a value of k that the route never produces

The Check (line 311) takes D = 3, w = 100 and k = 40. In the route k = ⌊w/J⌋ with J = N² + 1 and N = 4K, so at w = 100 the possible values are k = 100 (K = 0), 5 (K = 1), 1 (K = 2) and 0. The inequality ⌊k/(2D)⌋ + ⌊w/(2D)⌋ ≤ ⌊w/D⌋ holds for every k ≤ w, so nothing is false; the example is labelled with a value that is not an instance. With K = 1: k = 5, ⌊5/6⌋ + ⌊100/6⌋ = 0 + 16 = 16 ≤ 33.

## C05 — RankTestsAndBlockApproximation is listed under "Downstream consumers" but does not use this roadmap

The first bullet of "Downstream consumers" (line 604) is true as written (6.4(c) gives the hypothesis that roadmap carries), but that roadmap stands before this one in the merge order, and its design says of planar price systems in prime characteristic that it "neither states nor uses them" and keeps the hypothesis. Under this heading a reader takes it for a roadmap that cites 6.4(c). The bullet would sit under "Roadmaps that could cite this one", two bullets below.

## N01 — Checks and second routes use sections that the Needs lines do not list

The Check of 1.3 uses AsymptoticSpectra §3.2 and SpectralPointsOfPlacedTensors §5.2; that of 4.1 uses 1.3; that of 4.2 uses SpectralPointsOfPlacedTensors §9.3; that of 5.3 uses 5.2. The second routes of 3.3 and 6.3 use ArithmeticTensorPricesPartII §§2.3 and 9.2 and ArithmeticTensorPrices §9.3, which the Dependencies sentences list and the Needs lines do not. List them, marked "Check only" or "second route".

## N02 — Two library paths are not under the two folders the Conventions fix

"Reading the library" (line 23) says module paths are under FF or D. The locators of 4.2 ("Schanuel/Cube/Geodesic.lean") and 4.3 ("AlgebraicGeometry/FunctionFieldBSD/RankTests/Rectangles/Shear.lean") are under neither; write them from lean/OAI, as `sources.toml` does.

## N03 — The library's `area` is twice the signed area

In the first Check of 2.2 the value "1 …, not 2" is right for the signed area the README defines. A reader who opens D/Disk.lean finds `area [x, y, −x, −y] = 2(x₁y₂ − x₂y₁)`, the sum of the wedges over pairs without the factor 1/2. Every statement of 2.2 is homogeneous in the area, so nothing changes; a clause saying so would spare the comparison.

## N04 — The docstring of `exists_priceSystem_sharedBitPrice_eq` calls its statement the first clause of 6.4(c)

The declaration states that some price system has Euclidean wires and shared-bit price V₁, which is 6.2(b) over every field; the first clause of 6.4(c) has no V₁. "README 6.4(c), with 5.2 for that system" would match.

## Verified sound

Counts: 25 declarations read (18 definitions and structures, 7 theorems); 22 README targets and the supplier addition read; 18 locators verified (14 OAI26lib locator lines against 26 files of the library at commit 25d68c0, OAI26TCD Definition 2.18 and Theorem 2.20 at p. 15, OAI26 Theorems 1.1 and 1.2 and Section 2.2 at pp. 2, 3, 8); 56 Checks read (53 of the README, 3 of the unit), every numerical one recomputed; every supplier citation of a Needs line or a second route checked at its section (table below). No Lean was run: the elaborated type of each declaration was compared with its README statement, and no binder that a statement needs is lost (`pad` and `moveSites` drop `[Field K]` and `[DecidableEq X]`, which their types do not use, as in the suppliers' files).

Dependency check, output: `depcheck: 61 roadmaps, 219 edges, 0 problem(s)`. Section check, output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Changes of the pull request: only the package folder (README, `Suggested.lean`, `additions.json`, the addition unit, `metadata.toml`, `sources.toml`, reports). No pull-request number, process word, machine path, `lemma` or `set_option` in the README, the Lean file or the unit.

Ownership: searched main and the open heads for exact resolutions modulo an integer, the residue reading, and price systems as local prices: no other owner. ArithmeticTensorPricesPartII lists "geometric prices and the crossing tensor in positive characteristic" as outside it and unowned. No declaration shares a fully qualified name with a sibling (`exists_priceSystem_sharedBitPrice_eq` and `not_hasCheapResolutions` exist in the namespace of ArithmeticTensorPricesPartII under `[CharZero A]`; here they are in this roadmap's namespace, over every field).

Headline theorems and where they stand: no exact resolution modulo m (3.3, stated); planar dual-test prices in characteristic p (4.3, not statable, named in the docstring with the missing carrier, the grouping of legs); shared-bit price V₁ on convex sets (5.2, stated); geometric prices from minimal dual-test prices (5.4, not statable, named); the every-field statements (6.4(b), (c), (d), (f) stated; (a) not statable, named; (e) a corollary of (d)); equivalence of the five forms (6.1, not statable through (P_L)_p, named). No sorry'd data, no placeholder.

### Declarations of `Suggested.lean`

| declaration | context | instances and values | result |
|---|---|---|---|
| `IsNonzero` | Carriers; `[Field K]` | same body as the three suppliers' files | agrees |
| `label` | `[Zero R] [One R]`, any R | S = {a}: dimension q at a, coordinate 1 everywhere (all-ones vector); S = ∅: dimensions 1, coordinate 1; over a field the suppliers' definition | agrees; generalised to ℤ for 3.1 |
| `pad` | `{S ⊆ S'}` | identical text to the three suppliers | agrees |
| `moveSites` | bijection of sites | identical to ArithmeticTensorPricesPartII | agrees |
| `softMax` | — | w = 1, (0, 0): sum 2, value 1; w = g, (g, ⊥): sum 2, value g; all ⊥: sum 0, value ⊥; w = 0: the maximum | agrees with ArithmeticTensorPrices §8.1 Checks |
| `IsIntegralRestriction` | `v : AbsoluteValue K ℝ` | trivial v: every matrix allowed | agrees |
| `IsBlockFamily` | grouped indices | e₀⊗e₀, e₁⊗e₁: block; e₀⊗e₀, e₀⊗e₁: not (index 0 twice at a) | agrees with §8.2 |
| `IsFlexiblePrice` | carries nonarchimedean | c = 0 excluded in `map_smul`; S = ∅ gives scalars, value 0 | agrees |
| `IsLocalPrice` | extends the former | `map_sum` only for nonempty S; W{a} = 0 a field | agrees |
| `IsPrice` | `[Fintype J]` | same fields as SpectralPointsOfPlacedTensors | agrees |
| `PriceSystem` | `[PseudoMetricSpace X]` | two points at distance ℓ: ℓ·log₂ rank satisfies all six fields | agrees |
| `PriceSystem.sharedBitPrice` | — | S = ∅ or one point: 0 by `price_eq_zero_of_card_le_one` | agrees |
| `firstIntrinsicVolume` | real inner product space | ∅: dimension 0, value 0; {a}, a ≠ 0: Steiner interpolant 2X, coefficient of X⁰ is 0; {0, e}, ‖e‖ = 1: interpolant 1 + 2X, value 1/ω₀ = 1 | agrees with V₁ |
| `IsGeometricPrice` | `[DecidableEq K]` for the trivial absolute value | wire law gives ‖a − b‖·log₂ q, dilation by 3 triples it | agrees |
| `crossingTensor` | `[CommRing R]` | w = 1: dimensions 2, coordinate [x₀ = x₂][x₁ = x₃]; w = 0: the unit | X_w up to relabelling |
| `squareTensor` | `[CommRing R]` | dimensions 2^(u+v) at every party | Y₁^⊗u ⊗ Y₂^⊗v |
| `HasExactResolutionMod` | m : ℕ | m = 1: `ZMod 1` trivial, n = 0 works, so true; D = 1: the 2^w binor terms with tables 0, ±1 work for every m; count `2 ^ (w / D)` is the floor | equals README 3.1 and the library's `Resolution m` up to the encoding of terms |
| `HasCheapResolutions` | `(K) [Field K]` | identical to both suppliers; D = 1 holds | agrees |
| `not_hasExactResolutionMod` | `2 ≤ m` | m = 1 excluded (previous row); not refuted by flattening ranks: two terms of widths (0, w), (w, 0) already reach rank 4^w on both cuts | as README 3.3 |
| `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume` | `hC`, `S.Nonempty` explicit | C a point: 0 = 0; C a segment: tree bound and diameter give max − min = V₁; fails without convexity (second Check of 5.2), and `hC` is there | as README 5.2 |
| `exists_spectralPoint_scale_mul_logb_eq_dist` | `[Fact p.Prime]`, `2 ≤ S.card` | two points at distance ℓ: F = rank, F(wire) = 2, a = ℓ | as (P′)_p; see C02 |
| `exists_isGeometricPrice` | every field | — | as 6.4(b) |
| `exists_priceSystem_sharedBitPrice_eq` | every field | S = ∅, one point: both sides 0 | 6.2(b) over every field; see N04 |
| `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` | every field | two points: ℓ·log₂ 2 = ℓ; unit square: 2·log₂ F = 1 on a side, F = √2 ≤ 2 | as 6.4(d) |
| `not_hasCheapResolutions` | every field | — | as 6.4(f) |

### README targets

| target | instances tried | values | result |
|---|---|---|---|
| 1.1 | ℚ, c = 1, t = (1, 0), Q = {(1, 5)}; 𝔽₃; b < 0 | integral f with abs ≤ 2 and f₁ + 5f₂ = 0 is 0; over 𝔽₃, f = (1, 1) pairs to 1; Q empty forces t = 0 | holds; hypothesis needed |
| 1.2 | two sites; constant pull-back; c = 0 | ℓ·log₂ rank, sum constant attained (0, 0 ↦ ℓ); zero price | holds |
| 1.3 | δ(S₀) = 0; zero members of V; X with < 2 points | n·p(x) ≤ n·max + δ·εn; zero words dropped; p = 0 | holds |
| 1.4 | two sites; constant pull-back | soft_g(0, 0) = g; width 0, law is the maximum | holds |
| 2.1 | pins (0, 1) at m = 2; 7, 1, 2 mod 3; ε < 0 | dyadic 1/2 against residue 0; 7 − 1 − 6 = 0; 5 − 3z ∉ [−1/4, 1/4] | holds; matches `cash`, `modulus`, `Near`, `Expands` |
| 2.2 | one vertex, both pairings; empty map; a = 0, 1; mesoscopic constants | areas 0 and x₁y₂ − x₂y₁; K = 1 and 9·1025^32768; three exponent inequalities recomputed | holds; matches `Sparse`, `Cut`, `NameScheme`, `SumScheme`, `PanelCert`, `HasSeparator`, `Numeric`, `MesoScheme` |
| 2.3 | N = 5, sites 0–3; N = 4, k = ⌊w/17⌋; K = 0 | potentials 6, 6, 4, 4, 4, 6; differences 4 = 2(c−b)(N−d+a), 2 = 2(b−a)(d−c) (proved in general); 64w + 16⌊w/17⌋ ≤ 65w | holds; matches `Polygon`, `Small`, `potential`, `Small.thin`, `Spot`, `child`, `Piece`, `Thin`, `finish` |
| 2.4 | — | names of the four steps read in the library's assembly | reductions not checkable (below) |
| 2.5 | m = 1, 2; z = 0, 1 | abs(1 − z) = 0 at m = 1; abs(1 − 2z) ≥ 1 | holds; matches `diagonal_impossible`, `Near.diag` |
| 3.1 | D = 1; m = 1; w = 7, D = 2; p ≤ 2^w | 2^w terms; empty family; 8 against 2^(7/4) ≈ 3.36; w/(2D) ≤ ⌊w/D⌋ for w ≥ 2D | holds |
| 3.2 | K = 1; one step at D = 3 | depth 64·17·256 + 1 = 278529; energy 139264; C + 8 and 2D as in `depth_lemma` | holds; see C04 |
| 3.3 | D = 1; second route | clause D = 1 true, so failure at some D ≥ 2; ℚ → 𝔽_p along ℤ → 𝔽_p | holds given 2.5 or the second route |
| 4.1 | cut pseudometric of {1, 2}; unit square | sums 0, 2, 2 (tree-like); 2√2 > 2 | holds |
| 4.2 | S = {o, (1, 0)}, x = (2, 0), y = (0, 3); insertion at ∗ | ‖r(x) − r(y)‖ = 1 ≤ 2 + √13 + 3; d(a, ∗) ≤ t·d(a, b), d(∗, b) ≤ (1 − t)·d(a, b), equal by the triangle inequality | holds |
| 4.3 | 𝔽₂(t) | change of field from 𝔽₂ | holds; matches the class `Existence` and its instance |
| 5.1 | wire, t = 1/2; t = 0; T = 0 | √2 ≤ 2; both sides H(T; x); 0 ≤ 0 | holds |
| 5.2 | square, triangle, tetrahedron; star tree | 2, 3/2, 1.8245; 1 + 1/√3 ≈ 1.577 ≠ 3/2 | holds |
| 5.3 | a = 1/2 on a triangle label; a = 1; a > 1 | 0.854 = 1.707/2; identity; from D_(1/a) p = p | holds |
| 5.4 | unit square label, dilation by 3 | 2·log₂ q, tripled | holds |
| 6.1 | two points; unit square; three non-collinear points | a = ℓ; F = √2 and 2^(√2/2) ≈ 1.633 ≤ 2; values a, a, 0 | holds, both cycles closed |
| 6.2 | unit square; three corners | √2 > 1; 1.707 between √2 and 2 | holds |
| 6.3, 6.4 | 𝔽₂, ℚ; ∅ and points | each characteristic by its own route; 0 = 0 | holds; see C01 |
| ArithmeticTensorPrices §9.4 (the unit) | two points at g > 0 with value 0 at zero; distance 0; a label on three sites; a zero member; a mixed index tuple | g ≠ g·log₂ 3 ≈ 1.585g; max(0, 0) = 0; soft_g(0, 0) = g; 2^(−∞) = 0; mixed coordinates of the sum vanish | holds; follows from its cited sections; placed and numbered at the end of Layer 9; the id 9.4 is cited nowhere in that README |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes: short elements, dual tests, asymptotic spans | |
| 1.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes: laws (a), sum law with #J = 2 | |
| 1.2 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 5.1 | open head | yes | restriction of placed tensors is in §1.4 as well |
| 1.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes: "asymptotically below" over all maps | |
| 1.3 | SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4, 5.1 | open head | yes: sum bound of 4.4 through 5.1, extensionality | |
| 1.4 | ArithmeticTensorPrices §8.4 | main | yes | |
| 1.4 | ArithmeticTensorPrices Layer 9 (§9.4) | the package's addition | yes | Needs names the layer; route and contracts cite §9.4 |
| 2.1, 2.2, 2.4, 2.5 | ArithmeticTensorPricesPartII §8.1 | open head | yes: every definition read at m; step 2 of its route for large scales | |
| 2.3 | ArithmeticTensorPrices §5.1 | main | yes: four tables | |
| 2.3 | ArithmeticTensorPricesPartII §8.1 | open head | yes: patches, rules, disks | |
| 3.1 | ArithmeticTensorPrices §5.1 | main | yes | |
| 3.1 | SpectralPointsOfPlacedTensors §§9.1, 9.2 | open head | yes: binor resolution, cheap resolutions with real exponent w/D | |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | open head | yes: the patch rule, with its windows | |
| 3.2 | SpectralPointsOfPlacedTensors §9.1 | open head | yes | |
| 3.3 (second route) | ArithmeticTensorPricesPartII §§2.3, 9.2; ArithmeticTensorPrices §9.3 | open head; main | yes: 9.2(b) at the identity of ℚ, 2.3(b) for ℤ → 𝔽_p, 9.3(d) | not on the Needs line (N01) |
| 4.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes: (b) for finite live sets on finite nonempty S | |
| 4.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1, 9.2 | open head | yes: normalisation, diameter bound, relabelling | |
| 4.2 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | open head | yes: the four properties of 6.2, (c) with two left inverses | |
| 4.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes: change of field | |
| 5.1 | ArithmeticTensorPrices Layer 9 (§9.4) | the package's addition | yes | as 1.4 |
| 5.1 | ArithmeticTensorPricesPartII §1.1 | open head | yes: same hypothesis, legs of dimension ≥ 2, nonzero T | |
| 5.2 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1, 8.3 | open head | yes: the consequence of 8.3 asks exactly for (i) | |
| 5.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes: compactness, colocation | |
| 5.4 | ArithmeticTensorPrices §8.5 | main | yes | |
| 6.1 | ArithmeticTensorPrices §§8.5, 9.3 | main | yes | |
| 6.1 | ArithmeticTensorPricesPartII §8.4 | open head | yes | |
| 6.1 | SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2, 9.2 | open head | yes | |
| 6.1 | AsymptoticSpectra §3.1 | main | yes | |
| 6.2 | ArithmeticTensorPrices §§9.2, 9.3 | main | yes: 9.2(b), 9.3(b)–(d) | |
| 6.2 | SpectralPointsOfPlacedTensors §§5.2, 8.1, 9.2 | open head | yes | |
| 6.3 (second route) | ArithmeticTensorPricesPartII §§2.3, 9.2; ArithmeticTensorPrices §9.3 | open head; main | yes | not on the Needs line (N01) |
| 6.4 | ArithmeticTensorPricesPartII §§8.4, 9.3 | open head | yes: 8.4(d) in characteristic 0 | |
| 6.4 | ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2 | main; open head | yes | |
| ArithmeticTensorPrices §9.4 (the unit) | its own 8.1–8.4; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2, 5.1 | main; open head | yes: 1.4(c), 4.2 for δ > 0 and δ = 0, condition (i) of 5.1 | |

Pinned declarations opened: `Submodule.exists_dual_map_eq_bot_of_notMem`, `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `zorn_ge₀` (generated as the dual of `zorn_le₀`), `ZMod.castHom`, `TauCeti.asymptoticSpectrum`, `TauCeti.intrinsicVolume`, `TauCeti.CoordTensor.restrictLE`, `Matrix.kroneckerPi` (Tau Ceti): all present in the cited files. Tau Ceti has none of `PriceSystem`, `IsLocalPrice`, `IsGeometricPrice`, `HasCheapResolutions`, `firstIntrinsicVolume`.

## Not verifiable

- 2.4, the reductions "(c_m) from 2.2(a), (b), (d), (e); (d_m) from 2.2(b), (g); within 2.2, (d) on (c) and (g) on (f)": the proving modules (GrammarStep, PhaseA, DiskPanel, SeparatorMeso's imports) were not opened; the assembly in FF/NoPatch.lean names all seven statements of 2.2 and the four steps, no more.
- 2.2(g), the shrink B(2·10^900): the library writes `B (2*gap)`, and the file defining `gap` was not opened; Q = B(10^902), the depth 10^905·T and the bound on K were read in SeparatorMeso.lean. The grades k_n = B(10^24·32^n) of step 7 were not located.
- The route outlines of 2.2 steps 1–4 and 2.3 step 3 (spanning-tree words, the three-colouring, breadth-first names, the dissociation argument): the proofs were not read, only the statements they prove.
- GaussianModelsFromPlanarPrices is on the board at the design stage and its design does not name this roadmap, while this README says 5.1 and 5.2 contain its joint convexity and shared bit; whether its design still plans the same unit ArithmeticTensorPrices §9.4 was not checked. It is later in the merge order: when it is packaged it cites 5.1, 5.2 and §9.4 and adds nothing; if both carry the unit, the second to merge renumbers its addition and its citations.

## Source issues

- none

## For the human reviewers

- **Not tested.** In the library I opened the files behind 3.3 and 4.3 (FF/Exact.lean, FF/Spec.lean, FF/Existence.lean). For 5.2 and 6.4(b)–(d) I read only the preprint OAI26 (Theorem 1.1, p. 2); whether the library formalises them in prime characteristic was not checked.
- **Licence.** OAI26lib and both preprints are read from the repository openai/math at one commit, recorded as an author's page with Apache-2.0; no declaration of `Suggested.lean` shares name, binders and statement with a library declaration (`Resolution m` there, a different encoding here).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0614ba5486fdae0f2c80eeebd5c57707b780c41a", "job": "RT-PlanarPricesInPositiveCharacteristic~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
