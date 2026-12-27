# Roadmap: restriction to synchronized intervals, part II: filings, docks, the sound scan and the statement of the arrangement

**Summary.** The results this roadmap ultimately serves are arithmetic and are stated given named inputs: for an elliptic curve over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing); abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). The source collection's formal proofs of the first two apply the arrangement theorem and the closing statement composing the stages of this family, both proved in RestrictionToSynchronizedIntervalsPartVIII; its proof of the third assembles a variant from lemmas of the family. This part states the arrangement and every object it mentions, and proves the bounds those objects need; it proves no headline of the family.

A *filing* carries an elliptic environment E (EllipticCurveEnvironments), a proof of the effective prime count of RankAndOrderOfVanishing, an internal index type of even internal cardinality, a *staff* of E (an internal integral basis of the station field of E, of moderate cost) and a constant K0 with 1 ≤ K0 ≼ 1. Its parameters take their scales from a fixed *camp* and their lanes from packets, cells and moves. The *statement of the arrangement* asks for one real k ≥ 10^12 such that, for every filing with K0 = ★k and every concert p, some *dock* on the filing's parameters (a station on exactly those parameters) carries an album for p and its trial has a *history*: it comes from rooted plates through a rolling family passing the *sound scan*, a span and a render.

The headline statements of this part:

- *Station fields.* Let E be an environment with constant C, auxiliary prime ℓ and bad primes 𝔅. For every job of depth k, [S_k : ℚ] ≤ C·(ℓ^k)^C and no prime outside 𝔅 divides disc S_k; read at depth J^8, the internal station field has log-degree ≼ J^8 and logarithmic root discriminant rd = log|disc|/degree moderate at QS_200. Behind this are the inertia criterion at an embedding into ℂ_p (RestrictionSpacesOfStationsPartIII) and Serre's bound for the root discriminant of a Galois number field (ExplicitNumberFields), the latter read as R_K ≤ log[K : ℚ] + Σ_(p∈s) log p for K Galois over ℚ and a finite set s of primes outside which K is unramified.
- *Testable lanes.* For every filing z, the lanes have internal cardinality at most Cloud_640000000 and form a testable type; when K0 ≥ 10^12 the stage of z is a soundstage whose finished parameters are those of z.
- *Payloads and moves.* For a ring R and finite types I, K, (b, δ) ↦ [b, δ; 0, 1] is an isomorphism from the semidirect product R^(I×K) ⋊ GL(I, R) onto the invertible block upper triangular matrices of GL(I ⊔ K, R) with lower right block 1; moves, the wreath product of such groups by the permutations of the tiles, act on tiles × cells by the imprimitive action and intertwine the shifts of registers.

HyperfiniteLengthCategories and its Parts II, III and VI give internal types, transfer, legality, testability, scales with the sequences Q_i, Slack_i, Cloud_i, ranks, packets and lanes; RestrictionSpacesOfStations and its Parts II and III give station fields, kits, slots, station parameters, plates, trials and rolling families; EllipticCurveEnvironments gives environments and jobs; RestrictionToSynchronizedIntervals gives stations, renders and albums; InterpolationAtRetainedPlacesPartII gives soundstages.

## How to read the build

Below, Layer 1 builds internal residues and matrices, the fixed sizes, the rack and the deck, packets and cells, and the bounds on their information content; Layer 2 the block triangular groups and the moves acting on cells; Layer 3 the station field of an environment, the camp, filings and docks; Layer 4 fluency and the sound scan, the stage of a filing, the history of a trial and the statement of the arrangement.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections by the family's short references §1–§15, with clause letters. Section n of that numbering is the section k.n here, k its layer, with every clause letter kept: §8(a) is 3.8(a), §14(b) is 4.14(b).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | internal residues, grids and matrices; fixed sizes; the rack, the master grid and the deck; packets, the block action and cells; information content |
  | §§6–7 | 2.6–2.7 | block triangular matrices and payloads; integer matrices on vectors, paints, moves and actors |
  | §§8–11 | 3.8–3.11 | the station field of an environment and its staff; the camp; filings; docks and archives |
  | §§12–14 | 4.12–4.14 | fluency and the sound scan; the stage of a filing; the history of a trial and the statement of the arrangement |
  | §15 | Relation to the manuscript | the comparison with the manuscript, items 1–8 |

  Clauses with no counterpart in that numbering take a further letter of their section or a prime: 2.6(c) (payloads over every ring), 3.8(g), (h), (i) (the clauses (c)–(e) under the two statements (I) and (R) of PlaceAPI that their routes use), and 3.8(c′), (d′), (e′) (the clauses (c)–(e) with their hypothesis discharged); the letter (f) of 3.8 is not used.
- **Citations of other roadmaps.** Every roadmap is cited by the ids its headings carry. On the lines of needs and in the Dependencies of each layer, the sections of HyperfiniteLengthCategories and its Parts II, III and VI and of LocalDifferentsThroughEmbeddings are written with the roadmap's name before each id and without the section sign (HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 5.14); every other citation carries the section sign. In HyperfiniteLengthCategories and its Parts II, III and VI, the family's short reference §n(x) is the section L.n(x), L the layer holding section n: HyperfiniteLengthCategories §§4–5 are §§2.4–2.5, §§6–8 are §§3.6–3.8 and §§9–11 are §§4.9–4.11; HyperfiniteLengthCategoriesPartII §§1–2 are §§1.1–1.2, §7 is §2.7, §12 is §4.12 and §14 is §5.14; HyperfiniteLengthCategoriesPartIII §12 is §3.12 and §15 is §4.15; HyperfiniteLengthCategoriesPartVI §13 is §4.13. RestrictionSpacesOfStations §§4–7 are §§1.4–1.7; RestrictionSpacesOfStationsPartII §§1–6 are §§1.1–1.6, §7 is §2.7, §§13 and 16 are §§3.13 and 3.16 and §18 is §4.18; RestrictionSpacesOfStationsPartIII §7 is §2.7 and §§12–13 are §§2.12–2.13, and the inertia criterion at an embedding into ℂ_p is its §0.14(a)(iii); EllipticCurveEnvironments §1(b) is §1.1(b) and §§12–13 are §§4.12–4.13; InterpolationAtRetainedPlacesPartII §1 is §1.1; ExtractionOfGaussianFlags §9 is §2.9. RestrictionToSynchronizedIntervals (Part I of this family) numbers its sections in the same way, section n in layer k being k.n: its §12 (pocket scales, solvent chassis, anchorages, stations) is §4.12, its §15 (scopes, kit parts, renders) is §5.15, its §17 (the rendering contract) is §6.17 and its §18 (albums) is §6.18. Each line of needs names every section its statement and its route use; a layer's Dependencies repeat that list.
- **The universe.** ★ is the quotation of HyperfiniteLengthCategories §2.5(e), with named parameters (★[u := job E](…)); internal types, A →ᵢ B, A ×ᵢ B, internally finite types, |A|ₕ and [n] = ★(Fin n) are those of HyperfiniteLengthCategories §3.6; αˢ is the standard internal type of α, with ℕˢ and ℝˢ, and hyper arithmetic, hlog, exp, ⌊·⌋, ⌈·⌉ and √ are those of HyperfiniteLengthCategories §3.7(a)–(c); index data on I are those of HyperfiniteLengthCategories §3.7(d); testable types are those of HyperfiniteLengthCategories §3.8(b), closed under ×ᵢ by §3.8(c) there; legality is that of HyperfiniteLengthCategories §§4.9–4.11. H is the horizon in ℝˢ. log is the internal logarithm, with log 0 = 0. The relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g are those of HyperfiniteLengthCategoriesPartII §1.1(a), with ≼ and ≺ at g = 2 (so 1 ≺ x says x is infinite); scales G with value v(G), the order of scales, "moderate at G", "tiny at G" and "below the horizon" are those of HyperfiniteLengthCategoriesPartII §1.2, and an internally finite type is testable if and only if its internal cardinality is ≼_H 1 (HyperfiniteLengthCategoriesPartII §1.2(e)), while an internally infinite type, whose internal cardinality is 0, is never testable (HyperfiniteLengthCategories §3.8(b)); small types are those of HyperfiniteLengthCategoriesPartII §2.7(d), light sets those of HyperfiniteLengthCategoriesPartII §4.12(a), and internal permutations, with their group law, those of HyperfiniteLengthCategoriesPartII §5.14(f).
- **The fixed scales.** With K = 510000000 and c = 57/100000: Qbits_i, Q_i, QN_i, QS_i, Slackbits_i, Slack_i, SlackN_i = 2^(Slackbits_i) ∈ ℕˢ, SlackS_i, Cloud_i = exp(Slack_i), Ej_j and EjS_j are the sequences of HyperfiniteLengthCategoriesPartII §5.14(b)–(e), and L₀ = exp(c·log Q_K) is the L of §5.14(c) there, with exp L₀ ≤ H. The routes use five comparisons, each a clause of HyperfiniteLengthCategoriesPartII §5.14:
  - (C1) = §5.14(b): for i < j, Q_j exceeds every standard power of Q_i, and Q_0 every standard power of log Q_i;
  - (C2) = §5.14(d): every Slack_i exceeds every standard power of Q_(K−1); Slack_i exceeds every standard power of Slack_j when i < j; Slack_i ≤ Slack_0 = Q_K, and Q_K = Ej_0 ≤ Ej_j (§5.14(e));
  - (C3) = §5.14(c)–(d): exp L₀ ≤ H; 1 ≺_(Q_i) L₀ for i < K; 1 ≺_(Slack_i) L₀ and Cloud_i is below the horizon for i > 0;
  - (C4) = §5.14(e): 1 ≺_(Ej_j) Q_(K+1);
  - (C5) = §5.14(a), the exponential gap, which says that if x ≺ y, y > 0 and 2 ≤ exp x, then 1 ≺_(exp x) exp y; and 1/2 ≤ log 2 ≤ 1.
- **Names.** The collection's names of its objects (rack, deck, packet, radio, reel, pod, cell, registry, payload, paint, move, actor, camp, staff, filing, dock, archive, fluency, history) are used as names and defined where they first appear; where the manuscript has a name (station, working packet, lane) it leads. Words with other meanings, each fixed in its section:
  - T is the radius U^922 in 1.2–1.3, the hypernatural QN_700000000 of the settings in 3.9, and a type in 2.7(c); U is Q_0 here, not the scale U = QS_(2·10^8) of InterpolationAtRetainedPlacesPartII §1.1(a), which is the camp's u;
  - copies is Q_450 for the rack (1.2–1.3) and ⌊#P/(#S)^B⌋ for the block action (1.4(b)); J is the size Q_200, except in 2.7(a), where J is a finite type; K is 510000000 in the fixed scales, an index type in 2.6, and a number field in the statements (I), (R) and PlaceAPI of 3.8; S is the size expJ(3) in 1.2 and a type in 1.4(b); d is ℓ^k for a job and the argument of radius, bins and length in 1.3(e);
  - a *packet* is an element of the Packet type of 1.4(a); the packets on a type of HyperfiniteLengthCategoriesPartVI §4.13(e) are written "packets on Button", and the manuscript's working packet (Definition 3.63) is one of these;
  - a *cell* (1.4(b)) is not a cell of a slot (RestrictionSpacesOfStations §1.6); the *stage* (4.13) is not a stage of a stage system (HyperfiniteLengthCategories §0.14); the *rack* is not that of InterpolationAtRetainedPlacesPartIII, and the *deck* and the *radio* are not those of PressureLawsAndTaggedPacketsPartV; a *concert* is that of ExtractionOfGaussianFlags §2.9(b), not that of InterpolationAtRetainedPlacesPartIII; *panels* (the library's word for the block triangular matrices of 2.6(a)) are not the panels of InterpolationAtRetainedPlacesPartIII.
- **Sources and statuses.** OAI26BSD (M1) is the manuscript *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by file and declaration name in plain type, with RC = lean/OAI/NumberTheory/RankCircuits and ER = lean/OAI/NumberTheory/EllipticRank; these are the library's names, not Lean names of this roadmap. Both are machine-written and unrefereed. Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections and earlier sections, and every inequality among scales that it uses is written out. *Definitions*: the section, or the part named, only defines. Every theorem of 1.1–4.14 restated from the collection's library has a declaration with a closed term in the file its Locator line names and is proved in the collection's Lean development, under the hypotheses stated, 3.8(c)–(e) under the collection's class PlaceAPI, an instance argument there, of which (I) and (R) are the two statements its proofs use (none of those files contains sorry, an axiom or native_decide); nothing is built here. The clauses 2.6(c), 3.8(g)–(i), 3.8(c′)–(e′), the Checks and the section Relation to the manuscript are written here. A statement that only the manuscript makes is introduced by "the manuscript states".
- **Junk values.** ZMod 0 = ℤ, so ℤ/0 = ★ℤ is not internally finite, and |·|ₕ is 0 on internally infinite types (the convention of `Nat.card`); natural division by 0 is 0, so the block action has no copies when S is empty and B > 0; log 0 = 0, so info is 0 on empty types; stamp(a, l, t) is a fixed default stamp outside a > 0, 0 < l ≤ 1/2, t > 0 (3.9(b)); act(S, P, B) is trivial when S or P is infinite (1.4(b)).
- **Conventions with witnesses.**
  - *The exponential gap without 2 ≤ exp x.* At x = 1/2 and y = idx (the infinite hypernatural of HyperfiniteLengthCategories §3.6(e), read in ℝˢ): x ≺ y, exp(1/2) ≈ 1.6487 < 2, so ≺_(exp x) is ≺ (the cap s_g = max(2, |g|)), and 1 ≺ exp(idx) holds, as 1.2(a) says. At x = 0, y = 1: x ≺ y and y > 0, but 1 ≺_(exp 0) exp 1 = e fails, e being finite; 1.2(a) asks 1 ≺ y.
  - *Registers are pulled back.* With one marker and one bit, s = (1, 1) and t = (−1, 0) give mat(s) = [1, 1; 0, 1], mat(t) = [−1, 0; 0, 1], st = (−1, 1) and mat(st) = [−1, 1; 0, 1] = mat(s)·mat(t). For the register row (x, y), tug(st)(x, y) = (x, y)·mat(st) = (−x, x + y) = tug(t)(tug(s)(x, y)), while tug(s)(tug(t)(x, y)) = (−x, −x + y): tug(st) = tug(t)∘tug(s) (2.7(b)).
  - *Coordinates of the wreath product.* For T = {0, 1}, π the transposition and c = (x, y) with values in a group M, (π, c)·(π, c) = (id, (c(π0)·c(0), c(π1)·c(1))) = (id, (y·x, x·y)); in the coordinates of `TauCeti.WreathProduct` the element is (a, π) with a = c∘π⁻¹ = (y, x), and `TauCeti.PermutationWreathProduct.mul_left` gives (a·a)(0) = a(0)·a(π⁻¹0) = y·x, the same (2.7(c)). For x, y that do not commute (two transpositions of S₃ with one common point), y·x ≠ x·y, so the order of the factors is fixed by the convention.
  - *The deck clamps.* For ℓ = 11, k = 24 and width 1: with 2 levels, 12·2·1 = 24 ≤ 24, so stride = 1, step = 11, cut(1) = 11^12 and side(1) = 11^(24−12) = 11^12, with side(1)·cut(1) = 11^24 = d; with 3 levels, 36 > 24, so stride = 0, every cut is 1 and every side is d (1.3(d)).
- **Formal statements.** `Suggested.lean` states, against the pinned Mathlib and Tau Ceti, the headline theorem that is statable there: payloads over every ring (2.6(c)), with the three definitions it needs (`payloadAction`, `Payload` and `payloadMat`). The other headline statements, the bounds on the station field of an environment and the existence of a staff (3.8), the action of moves on actors (2.7(c)–(d)), the testable lanes of a filing (3.10(c)) and the finished parameters of its stage (4.13), are about internal types, scales, station parameters and environments, carriers defined by HyperfiniteLengthCategories and its Parts II, III and VI, by RestrictionSpacesOfStations and its Parts II and III, by EllipticCurveEnvironments and by RestrictionToSynchronizedIntervals, and by neither pinned library; the file names them in its docstring, with what each lacks, and does not state them. The statement of the arrangement (4.14(b)) is a definition here, a proposition that RestrictionToSynchronizedIntervalsPartVIII proves. The API of the other sections, among it the block action of 1.4(b) and the functoriality of stir (2.7(a)), which follow in a few steps from Mathlib, stays in this README.

## Layer 1: Internal residues and matrices, fixed sizes, and the cell types of the lane layout

The lanes of a filing are built from cells: registries of grid points together with an observed pod, the output of a radio that hears permutations of packets. This layer defines the internal residue rings, grids and matrices these types are made of, the fixed sizes taken from the scale sequences, the rack of sizes and the deck of a job, the packets, the radio and the cells, and bounds their information content so that every cell type is testable.

### 1.1 Internal residues, grids and matrices

(a) For n ∈ ℕˢ, ℤ/n is the internal type ★(ZMod n) (HyperfiniteLengthCategories §2.5(e)), with the transferred 0, 1, +, − and ·, and the value map ℤ/n → ℕˢ, ★ of `ZMod.val`. G_n is the internal type ★(G_n) of the grids of EllipticCurveEnvironments §1.1(b), with the transferred 0, + and −, and the value map into the standard internal type of the torus T², ★ of the inclusion. Prove that both are nonempty and that, for n ≠ 0, both are internally finite with |ℤ/n|ₕ = n and |G_n|ₕ = n².

(b) For internal types I, J and a type R, HMatrix(I, J, R) = ★(Matrix I J R). Prove:
- its entries lie in Rˢ, and two internal matrices with the same entries are equal; it carries the pointwise 0, +, −, is an additive commutative monoid or group when R is one, and a module over Aˢ when R is a module over a semiring A;
- for a semiring R and index data on J (HyperfiniteLengthCategories §3.7(d)), the product HMatrix(I, J, R) × HMatrix(J, K, R) → HMatrix(I, K, R) is ★ of the matrix product; with index data on I the square matrices HMatrix(I, I, R) form a semiring, a ring when R is a ring, with ★ of the inverse (Mathlib's `Matrix.inv`) when R is commutative;
- columns, rows and the transpose need no structure on R; the dot product needs a semiring R and index data on its index type; the matrix–vector product needs a semiring R and index data on the column type, and (xy)u = x(yu) needs index data on both contracted types; single vectors need `Zero R` and index data on their index type; the determinant needs a commutative ring R and index data on I; the entries of sums, negatives, differences, scalar multiples, transposes, rows and columns are the expected ones;
- for a semiring R and index data on I, HGL(I, R) = ★(GL(I, R)) is a group with an injective homomorphism into the square matrices HMatrix(I, I, R).

Route (T1). Transfer (HyperfiniteLengthCategories §2.5) of the laws of Mathlib's `ZMod` with `ZMod.card`, of `Matrix` with its product, `Matrix.det`, `Matrix.inv`, `Matrix.transpose`, `dotProduct`, `Matrix.mulVec` and `Pi.single`, and of `Matrix.GeneralLinearGroup` with the injectivity of `Units.val`; and of #G_n = n² for n ≥ 1 (EllipticCurveEnvironments §1.1(b)). Nonemptiness is transfer of 0 ∈ ZMod n and 0 ∈ G_n. The structure needed by each operation is the one its Mathlib counterpart needs, with index data supplying the Fintype and DecidableEq arguments (HyperfiniteLengthCategories §3.7(d)).

*Needs:* HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7; EllipticCurveEnvironments §1.1; Mathlib `ZMod`, `ZMod.val`, `ZMod.card`, `Matrix`, `Matrix.det`, `Matrix.inv`, `Matrix.transpose`, `dotProduct`, `Matrix.mulVec`, `Pi.single`, `Matrix.GeneralLinearGroup`, `Units.val`.

Locators: OAI26lib RC/HZMod.lean (HZMod, its operations, the value map, the finiteness and card lemmas), RC/HGrid.lean (HGrid, its operations, value, finiteness and card), RC/Grid/Matrix.lean (HMatrix, entry, ext, the additive and module instances, mul, the semiring and ring instances, hdot, hcol, hrow, htrans, hmvec, hsingle, hdet, hmvec_mul and the apply lemmas) and RC/Grid/GL.lean (HGL, hm, hm_injective, hm_one, hm_mul). HyperfiniteLengthCategories §3.7(d) has the internal vectors I →ᵢ Rˢ with the same pointwise structure; HMatrix(I, J, R) agrees with them on I ×ᵢ J entrywise.

*Status:* definitions; T1.

**Checks.**
- *The count of a grid.* For n = std 2, G_2 is the standard copy of the four points of order dividing 2, and |G_2|ₕ = 4 = n²; the count n, plausible for a cyclic residue type, would give 2.
- *n ≠ 0 is needed for finiteness.* ℤ/0 = ★ℤ and G_0 = ★T² are internally infinite; their internal cardinalities are the value 0 of `Nat.card` on infinite types, so the cardinality formulas still read 0 = 0 and 0 = 0², while internal finiteness fails. Hence ℤ/0, like ℕˢ, is not testable although its internal cardinality 0 is ≼_H 1: testability by cardinality applies to internally finite types only (Conventions), whereas [0], [1] and [horizonN], internally finite with cardinalities 0, 1 and horizonN, are testable, horizonN ∈ ℕˢ being the hypernatural whose image in ℝˢ is H (HyperfiniteLengthCategories §3.8(a)).
- *A transferred determinant.* For I = [std 2] and the standard integer matrix with rows (1, 2) and (3, 4), the internal determinant is std(1·4 − 2·3) = std(−2).

### 1.2 Fixed sizes from the scale sequences

Define the elements of ℝˢ: U = Q_0, W = U^1024, T = U^922 (a radius, not the T of the settings), J = Q_200, copies = Q_450, m = Q_500^1000, breadth = Q_500^5, noiseCut = U^10, seedCap = Q_1000, pencilWidth = Q_1000000000, frameCap = Q_700, clockCap = W⁴, anchorFreq = Q_2000000; the scales gS = QS_1000000 and topS = QS_1260000; and expU(i) = exp(U^(i+1)), expJ(i) = exp(J^(i+1)), shearBase = expU(5119), columnBase = expU(6143) and S = expJ(3). Each of U, W, T, J, copies, m, breadth, noiseCut, seedCap and pencilWidth has a copy in ℕˢ, a power of a QN_i, whose cast to ℝˢ is it.

Prove:

(a) *Exponential gaps.* If x > 0 and 1 ≺ x, then 1 ≺_x exp x. If x ≺ y, y > 0 and 1 ≺ y, then 1 ≺_(exp x) exp y. If x, y > 0, log x ≺ log y, log y > 0 and 1 ≺ log y, then 1 ≺_x y.

(b) log expU(i) = U^(i+1) and log expJ(i) = J^(i+1); for i < j, 1 ≺_(expU(i)) expU(j) and 1 ≺_(expJ(i)) expJ(j); for all i and j, 1 ≺_(Q_i) expU(j) and 1 ≺_(expU(i)) expJ(j).

(c) 1 ≺_(expJ(10^6)) H, and 1 ≺_(expJ(10^6)) Cloud_i for every i.

(d) 1 ≺_(columnBase) S; 1 ≺_W m; 1 ≺_(v(gS)) pencilWidth; 1/expJ(1000) is tiny at topS; expU(1024) is below the horizon.

Route (T1).
- (a) The first clause is HyperfiniteLengthCategoriesPartII §5.14(a), cited. The second: when 2 ≤ exp x it is (C5); when exp x < 2, ≺_(exp x) is the relation ≺, as s_(exp x) = 2, and 1 ≺ exp y follows from the first clause at y (1 ≺ y and y > 0 give 1 ≺_y exp y, and y ≥ 2 as y is infinite, so exp y exceeds every standard power of 2). The third is the second at (log x, log y), with exp∘log the identity on positive elements (transfer of Mathlib `Real.exp_log`).
- (b) Transfer of `Real.log_exp`. For i < j, U^(j+1) ≥ U·U^(i+1) with U infinite, so U^(i+1) ≺ U^(j+1), and the second clause of (a) applies; the same for J. log Q_i ≺ Q_0 ≤ U^(j+1) by (C1), and the third clause of (a) gives 1 ≺_(Q_i) expU(j). U^(i+1) = Q_0^(i+1) ≺ Q_200 ≤ J^(j+1) by (C1), and the second clause gives 1 ≺_(expU(i)) expJ(j).
- (c) J^(10^6+1) = Q_200^(10^6+1) ≺ Q_201 by (C1), and Q_201 ≺ L₀ by (C3), as 201 < K; (C5), with 2 ≤ expJ(10^6), gives 1 ≺_(expJ(10^6)) exp L₀ ≤ H. J^(10^6+1) ≺ Slack_i by (C2), as Q_200 ≤ Q_(K−1), and (C5) with Cloud_i = exp(Slack_i) gives the second claim.
- (d) U^6144 = Q_0^6144 ≺ Q_200 ≤ J^4, so log columnBase ≺ log S, and (a). Q_0^1024 ≺ Q_500 (C1), so W^n < m for every standard n. Q_1000000000 exceeds every standard power of Q_1000000 (C1), and v(gS) is equivalent to Q_1000000 (HyperfiniteLengthCategoriesPartII §5.14(c)). v(topS) is equivalent to Q_1260000, and n·log Q_1260000 ≺ Q_0 ≤ J^1001 for every standard n (C1), so expJ(1000) exceeds every standard power of v(topS), and its inverse is tiny there. n·U^1025 ≺ L₀ for every standard n (C3), so H ≥ exp L₀ exceeds every standard power of expU(1024).

*Needs:* HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.7; Mathlib `Real.exp_log`, `Real.log_exp`.

Locators: OAI26lib RC/Igneous/Numbers.lean (powerN, U, W, T, J, copies, m, breadth, noiseCut, seedCap, pencilWidth with their ℕˢ copies and casts, frameCap, clockCap, anchorFreq, gS, expGap, expU, expJ, expU_gap, expJ_gap, log_expU, log_expJ, Q_expU_gap, expU_expJ_gap, expU_large, expJ_large) and RC/Igneous/Giant.lean (topS, spire_cloud).

*Status:* definitions; T1. The first clause of (a) is HyperfiniteLengthCategoriesPartII §5.14(a).

**Checks.**
- *1 ≺ y is needed in the second clause of (a).* At (x, y) = (0, 1), x ≺ y and y > 0, but exp 1 = e is finite, so 1 ≺_(exp 0) e fails (Conventions, witnesses).
- *The two T are different.* The radius T = Q_0^922 lies below Q_1 (C1), while the T of the settings is QN_700000000 ≥ Q_1.
- *A value.* log expU(0) = U = Q_0, and expU(0) = exp(Q_0) exceeds every standard power of Q_0, by the first clause of (a).

### 1.3 The rack, the master grid and the deck

(a) A *rack* consists of naturals levels, copies, markers, breadth, width, batch and a radio configuration, the naturals echoes, flips, slips, rooms, aepBatch, replicas and dirty. Its types are Level = Fin levels, Copy = Fin copies, Row = Level × Bool × Copy, Marker = Fin markers, BitSlot = Fin(2·width + 2), Mask = Fin breadth, Bit = BitSlot × Mask × Fin batch × Bool, Col = Marker ⊔ Bit and Axis = Row × Col. The *internal rack* is ★ of the rack with levels J, copies, markers m, breadth, width W, batch Q_500 and radio configuration (Q_890, Q_975, Q_1100000, Q_995, Q_1400000, Slack_690000000, Q_50000), all read in ℕˢ (1.2). Its internal types are Level = [J], Copy = [copies], Marker = [m], Mask = [breadth], Batch = [Q_500], BitSlot = [2W + 2], Row = Level ×ᵢ ★Bool ×ᵢ Copy, Bit = BitSlot ×ᵢ Mask ×ᵢ Batch ×ᵢ ★Bool, Col = ★(Marker ⊔ Bit) and Axis = Row ×ᵢ Col. Prove that (i, b, c) ↦ row(i, b, c) is a bijection whose inverse is the three projections, and that the inclusions of markers and of bits into Col are injective with disjoint images covering Col.

(b) Prove: |Row|ₕ = J·2·copies < Q_451; |Col|ₕ = m + (2W + 2)·breadth·Q_500·2 < Q_501; all these counts are positive; and Level, Copy, Marker, Mask, Batch, BitSlot, Col, ★Bool, Row and Bit are testable.

(c) For an environment E (EllipticCurveEnvironments §4.13(c)) with constant C and auxiliary prime ℓ, job(E) is the internal job ★[j := J](the job of E with depth k = max(C, j^8) and auxiliary torsion point [(1/d⁸, 0)], d = ℓ^k), the point being of order exactly d⁸ (EllipticCurveEnvironments §1.1(c)); its depth is J^8, and nothing in this roadmap depends on the choice of the point. masterN(E) = d = ℓ^(J^8) ∈ ℕˢ, master(E) is d read in ℝˢ, radix(E) = ★ℓ and primeLog = log ★ℓ. Prove: 11 ≤ ★ℓ ≼ 1; 1 ≤ primeLog ≼ 1; log master = J^8·primeLog; master > 0; 1 ≺_(expJ(6)) master; and 1 ≺_master expJ(8).

(d) The *deck* of a rack r and a job u of E with d = ℓ^k: stride = width^8 if 12·levels·width^8 ≤ k, and 0 otherwise; step = ℓ^stride; for i ∈ Level, cut(i) = step^(12i), height(i) = k − 12·i·stride and side(i) = ℓ^height(i). Prove that 12·levels·stride ≤ k and side(i)·cut(i) = d. Internally (the internal rack and u = job(E)), with level(i) ∈ ℝˢ the value of i, prove: stride = W^8; 0 ≤ level(i) < J; height(i) = J^8 − 12·level(i)·W^8; log step = W^8·primeLog; step > 0, 1 ≺_(expU(8190)) step and 1 ≺_step expU(8192); log cut(i) = 12·level(i)·log step; log side(i) = height(i)·primeLog; cut(i) ≥ 1 and 1 ≺_(cut(i)) expJ(1); and side(i) = master/cut(i).

(e) For d ∈ ℕ: radius(d) = (8d⁴)^⌈log₂ d⌉·2048·(2d + 6), with ⌈log₂ d⌉ = `Nat.clog` 2 d; bins(d) = 2·radius(d)·256^d + 1; length(d) = (bins(d)^(d·d))²·256^d. Prove that radius(d) > 0 for d > 0 and length(d) > 0. The *tiles* of a rack are Fin length(markers); internally tileCount = ★length(m), Tile = [tileCount] and frameRadius = ★radius(m). Prove: tileCount > 0; 1 ≤ frameRadius ≤ Q_501; tileCount ≤ 2^(m⁴); 0 ≤ log tileCount ≤ m⁴; tileCount ≤ Cloud_700000000; and Tile is nonempty and testable.

Route (T1).
- (a) Transfer of the bijections of products and sums.
- (b) The counts are products of counts (HyperfiniteLengthCategories §3.6). Q_200·2·Q_450 < Q_451 and Q_500^1000 + (2Q_0^1024 + 2)·Q_500^6·2 < Q_501 by (C1). Each of these types is internally finite, as the types [n] and ★Bool are and internal products and sums of internally finite types are (transfer, HyperfiniteLengthCategories §§2.5 and 3.6), and its count is at most Q_501, which is below the horizon (HyperfiniteLengthCategoriesPartII §5.14(c)); so the count is ≼_H 1 and the type is testable (HyperfiniteLengthCategoriesPartII §1.2(e)).
- (c) ★C ≤ J^8, as C is standard and J infinite, so the maximum is J^8 (transfer). log d = k·log ℓ; ℓ ≥ 11 (EllipticCurveEnvironments §4.12) gives log ℓ ≥ 1, since e < 3. J^7 ≺ J^8·log ℓ ≺ J^9, as J is infinite and log ℓ standard, and the third clause of 1.2(a), with log expJ(i) = J^(i+1), gives the two gaps.
- (d) The clamp gives 12·levels·stride ≤ k, and side(i)·cut(i) = ℓ^(k − 12i·stride + 12i·stride) = d. Internally 12·J·W^8 ≤ J^8, as W^8 = Q_0^8192 ≺ Q_200 (C1). log step = U^8192·log ℓ with U^8191 ≺ U^8192·log ℓ ≺ U^8193, and 1.2(a). log cut(i) ≤ 12·J·U^8192·log ℓ ≺ J² = log expJ(1), and 1.2(a). step ≥ 1 gives cut(i) ≥ 1.
- (e) At d = 2^n: ⌈log₂ 2^n⌉ = n, (8·2^(4n))^n = 2^((3 + 4n)n) and 2048·(2·2^n + 6) ≤ 2^(14 + n), so radius(2^n) ≤ 2^((3 + 4n)n + 14 + n). Here m = 2^n with n = 1000·Qbits_500, and (3 + 4n)n + 14 + n ≤ Qbits_501, because log Q_501 = Qbits_501·log 2 exceeds every standard power of log Q_500 = Qbits_500·log 2 (HyperfiniteLengthCategoriesPartII §5.14(b)); so frameRadius ≤ 2^(Qbits_501) = Q_501. If radius(d) ≤ 2^b, then bins(d) ≤ 2^(b + 8d + 2) and length(d) ≤ 2^((b + 8d + 2)·d²·2 + 8d). At b = Qbits_501 ≤ m (log Q_501 ≺ Q_0 ≤ m by (C1)) the exponent is at most 2·10m·m² + 8m ≤ m⁴. Then log tileCount ≤ m⁴·log 2 ≤ m⁴ ≤ Slack_700000000 by (C2), so tileCount ≤ Cloud_700000000, which is below the horizon (C3); Tile = [tileCount] is internally finite, so it is testable as in (b).

*Needs:* §§1.1 and 1.2; EllipticCurveEnvironments §§1.1, 4.12 and 4.13; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; Mathlib `Nat.clog`.

Locators: OAI26lib RC/Igneous/Rack.lean (RadioCfg, radioCfg, Rack, its types, rack and the counts), RC/Igneous/Job.lean (job, depthN, masterN, primeBase, master, primeLog, log_master, master_size), RC/Igneous/Deck.lean (stride, step, cut, height, side, side_cut, level, log_step, step_size, log_cut, log_side, cut_size, side_eq), RC/Frames/Size.lean (radius, bins, length) and RC/Freeze/Tile.lean (tileCount, Tile, frameRadius, frameRadius_bound, tileCount_bound, tileCount_log, tileCount_sparse). The library's job fixes the auxiliary torsion point by choice; here it is the named point of (c).

*Status:* definitions; T1.

**Checks.**
- *The deck clamps* (Conventions, witnesses): with 2 levels the identity side(1)·cut(1) = 11^12·11^12 = 11^24 = d is exercised at a nonzero stride, with 3 levels at stride 0.
- *The radius at small sizes.* radius(1) = 8^0·2048·8 = 16384 = 2^14, the bound 2^((3 + 4n)n + 14 + n) at n = 0 with equality; radius(2) = 128·2048·10 = 2621440 ≤ 2^22 = 4194304, the bound at n = 1. ⌈log₂⌉ is the ceiling: `Nat.clog` 2 3 = 2, where the floor would give 1.
- *The window of the master grid is sharp.* 1 ≺_master expJ(7) fails: log expJ(7) = J^8 and log master = J^8·primeLog have the finite ratio primeLog, so expJ(7) ≤ master, and (c) cannot be improved to expJ(7).

### 1.4 Packets, the block action and cells

Let r be a rack, E an environment, u a job of E with d = ℓ^k, and side, cut and step those of 1.3(d).

(a) Marks = (Marker → ℤ/d), Bits = (Bit → ℤ/ℓ), Letter(i) = G_(side(i)) for i ∈ Level, Letters = the product over the rows of Letter(the level of the row), Dummy = ℤ/step^48, Soundings = (Fin echoes → ℤ/d) and Annex = Marks × Soundings. A *packet* is an element of the finite type Packet = Marks × Bits × Letters × Dummy × Annex. Registry = (Axis → G_d).

(b) *The radio.* Dirt = Fin 2^dirty, Coin = Fin 2^flips, Bank = (Fin slips → (Coin × Coin) × (Coin × Coin)), Feed = Packet × Bank, Feedstock = Feed × (Fin rooms → Feed), wordLength = ⌈aepBatch·log₂ #Feedstock + √aepBatch⌉, Button = Fin wordLength, Blob = (Button → Bool), Reel = (Fin replicas → Blob × Bool), Pod = Dirt × Reel (finite and nonempty) and Cell = Registry × Pod.
*Block action.* For types S, P and B ∈ ℕ: copies = ⌊#P/(#S)^B⌋ (`Nat.card`, natural division) and Block = (Fin B → S) × Fin copies. For finite S and P, place is a chosen embedding Block ↪ P; onBlock : Perm S → Perm Block lets a permutation act on each of the B entries of the first factor; and act(S, P, B) : Perm S → Perm P is, for S and P finite, the extension of onBlock through place by the identity off its image (Mathlib `Equiv.Perm.viaEmbeddingHom`), and the trivial homomorphism otherwise. Prove that act(S, P, B) is a homomorphism with act(g)(place x) = place(onBlock(g)x) for finite S and P, and that hact = ★act on internal permutations has hact(1) = 1 and hact(gh) = hact(g)·hact(h).
*Homomorphisms.* feed : Perm Packet → Perm Feedstock acts on the first packet only; repeater : Perm Blob → Perm Reel acts on every blob and fixes the extra bits; encode = act(Feedstock, Blob, aepBatch); radioIn : Perm Reel → Perm Pod acts on the second factor; and hear = radioIn∘repeater∘encode∘feed : Perm Packet → Perm Pod. Prove that these are homomorphisms.

(c) signal(x, b) : Col → ℤ sends a marker k to the value in [0, d) of x_k and a bit j to the value in [0, ℓ) of b_j. chop(i) : G_d → Letter(i), P ↦ cut(i)·P. modulate(x, b) : Registry → Letters is the map ρ ↦ (row ↦ chop(level of row)(Σ_c signal(x, b)(c)·ρ(row, c))). advance(ρ) is the permutation (x, b, y, e, a) ↦ (x, b, y + modulate(x, b)(ρ), e, a) of Packet. cellShift(ρ)(ρ′, ω) = (ρ + ρ′, ω); the *register* of a cell (ρ′, ω) is ρ′ and its *observation* is observe(ρ′, ω) = hear(advance(ρ′))(ω); pack(ρ, ω) = (ρ, hear(advance ρ)⁻¹(ω)). Prove: chop(i) is well defined and additive, and modulate(x, b) is additive; advance(ρ + σ) = advance(ρ)∘advance(σ); observe(cellShift(ρ)a) = hear(advance ρ)(observe a); pack(ρ, ω) has register ρ and observation ω; pack(register(a), observe(a)) = a; and two cells with equal registers and equal observations are equal.

(d) Internally (the internal rack, u = job(E)): GridM = the internal G_masterN, Marks = Marker →ᵢ ℤ/masterN, Bits = Bit →ᵢ ℤ/★ℓ, Letter(i) = the internal G_(sideN(i)), Letters, Dummy = ℤ/stepN^48, Packet, Pod, Registry = Axis →ᵢ GridM and Cell = Registry ×ᵢ Pod, the ★ of (a)–(b), internally finite and nonempty, with the projections marks, bits, letters, dummy and spare (the marks of the annex), and the ★ of chop, advance, cellShift, hear, observe and pack. Prove the internal forms of (c): observe(cellShift(ρ)a) = hear(advance ρ)(observe a), pack(ρ, ω) has register ρ and observation ω, and pack(register(a), observe(a)) = a. The internal radio sizes are echoes, flips, slips, rooms, aepBatch, replicas, dirty = Q_890, Q_975, Q_1100000, Q_995, Q_1400000, Slack_690000000, Q_50000; Soundings = [echoes] →ᵢ ℤ/masterN; Dirt, Coin, Bank, Feed, Feedstock, wordLength and Button = [wordLength] are the ★ of (b); Blob is the type of packets on Button and Reel the type of lanes of replicas packets on Button (HyperfiniteLengthCategoriesPartVI §4.13(e)); the internal hear(p) on Reel is relay(hact(Feedstock, Blob, aepBatch)(feed p)), and hear on Pod sends (e, ω) to (e, hear(p)(ω)).

Route (T1).
- (b) Extensionality for the homomorphisms. act: Mathlib `Equiv.Perm.viaEmbeddingHom` and `Equiv.Perm.viaEmbedding_apply`; the embedding exists by `Function.Embedding.nonempty_of_card_le`, as #Block = (#S)^B·copies ≤ #P (put a = (#S)^B: if a > 0 then a·⌊#P/a⌋ ≤ #P by natural division; if a = 0 the product is 0). hact by transfer (HyperfiniteLengthCategories §2.5), on the internal permutations of HyperfiniteLengthCategoriesPartII §5.14(f).
- (c) side(i)·cut(i)·P = d·P = 0 for P ∈ G_d (1.3(d) and EllipticCurveEnvironments §1.1(b)), so chop(i) lands in Letter(i); additivity of finite sums. advance(ρ + σ) from the additivity of modulate(x, b), advance changing neither x nor b. observe∘cellShift from advance(ρ + ρ′) = advance(ρ)∘advance(ρ′) and hear being a homomorphism. The pack laws because hear(advance ρ) is a bijection.
- (d) Transfer (HyperfiniteLengthCategories §2.5).

*Needs:* §§1.1 and 1.3; EllipticCurveEnvironments §1.1; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.13; Mathlib `Equiv.Perm.viaEmbeddingHom`, `Equiv.Perm.viaEmbedding_apply`, `Function.Embedding.nonempty_of_card_le`, `Nat.card`.

Locators: OAI26lib RC/Igneous/Packet.lean (Marks, Bits, Letter, Letters, Dummy, Soundings, Annex, Packet, Registry, Dirt, Coin, Bank, Feed, Feedstock, wordLength, Button, Blob, Reel, feed, repeater, encode, Pod, radioIn, hearPod, Cell, signal, chop, modulate, advance, advance_add, cellShift, observe, observe_cellShift, packCell, cell_ext and the internal forms), ER/Oscillator/Radio.lean (the radio sizes, Feedstock, Button, Blob, Reel, hear) and ER/XTR/AEP/Act.lean (copies, Block, place, onBlock, act, act_place, hact, hact_one, hact_mul).

*Status:* definitions; T1.

**Checks.**
- *A block action computed.* For S = Fin 2, P = Fin 9 and B = 3: copies = ⌊9/8⌋ = 1, Block has 8 elements, and act(g) for the transposition g of S is, on the 8 placed points, the map sending each triple to its complement, a product of four disjoint transpositions, and fixes the ninth point.
- *Degenerate block actions.* If (#S)^B > #P, copies = 0, Block is empty and act is trivial; if B = 0, Fin 0 → S has one element, onBlock is trivial, and so is act.
- *The observation alone does not determine a cell.* For registers ρ ≠ ρ′ and any pod ω, the cells (ρ, ω) and (ρ′, hear(advance ρ′)⁻¹(hear(advance ρ)ω)) have the same observation; the register is needed, as (c) says.
- *advance is a shift.* advance(0) is the identity, and advance(ρ)⁻¹ = advance(−ρ), by advance(ρ + σ) = advance(ρ)∘advance(σ).

### 1.5 Information content and testability of the cell types

For an internal type A, info(A) = log|A|ₕ ≥ 0.

(a) Prove: info(A ×ᵢ B) = info A + info B for internally finite nonempty A and B; info(A →ᵢ B) = |A|ₕ·info B for internally finite A and B; info(ℤ/n) = log n and info(G_n) = 2·log n for n ≠ 0. For an environment E: info(Marks) = m·log master, info(Bits) = |Bit|ₕ·primeLog, info(Letter(i)) = 2·log side(i), info(Dummy) = 48·log step, and info(Packet) is the sum of the infos of its five factors.

(b) Prove: info(Letters) ≺ Q_451; info(Bits) ≺ Q_500^8; info(Packet) ≺ Q_891; info(Bank) = slips·flips·4·log 2; info(Feed) ≺ Q_1101000; info(Feedstock) = (1 + rooms)·info(Feed) ≺ Q_1200000; wordLength = ⌈aepBatch·info(Feedstock)/log 2 + √aepBatch⌉ ≺ Q_1401000; info(Reel) ≺ Slack_689000000; info(Pod) ≺ Slack_688000000; info(Registry) ≺ Q_502; info(Cell) ≺ Slack_687000000.

(c) Prove: if A is internally finite and nonempty with info A ≤ Slack_i, then 1 ≤ |A|ₕ ≤ Cloud_i; if moreover info A ≤ Slack_1, then A is testable. Packet, Marks, Bits, Letters, Dummy, GridM, ℤ/masterN, Registry, Pod, Dirt, Coin, Bank, Feedstock and Reel are testable.

Route (T1).
- (a) Transfer of #(A × B) = #A·#B and #(B^A) = #B^#A (Mathlib `Nat.card_prod`, `Nat.card_fun`), of #(ZMod n) = n and of |G_n| = n² (1.1), and the logarithm of products and powers.
- (b) With log d = J^8·log ℓ (1.3(c)) and log side(i) ≤ J^8·log ℓ: info(Letter(i)) ≤ 2·J^8·log ℓ ≤ Q_201, so info(Letters) ≤ J·2·copies·Q_201 = 2·Q_200·Q_450·Q_201 ≺ Q_451. info(Bits) = (2W + 2)·breadth·Q_500·2·log ℓ, whose ratio to Q_500^8 is infinitesimal. info(Packet) = (2m + echoes)·J^8·log ℓ + info(Bits) + info(Letters) + 48·W^8·log ℓ, each term ≺ Q_891, as Q_891 exceeds every standard power of Q_890 and of Q_500 (C1). info(Feed) = info(Packet) + Q_1100000·Q_975·4·log 2 ≺ Q_1101000; (1 + Q_995)·info(Feed) ≺ Q_1200000; wordLength ≤ Q_1400000·info(Feedstock)/log 2 + √Q_1400000 + 1 ≺ Q_1401000, with log 2 ≥ 1/2 (C5). A lane of Slack_690000000 packets on Button with an extra bit has info Slack_690000000·(wordLength + 1)·log 2 ≺ Slack_689000000, as Slack_689000000 exceeds every standard power of Slack_690000000 and of Q_1401000 ≤ Q_(K−1) (C2). info(Pod) = Q_50000·log 2 + info(Reel) ≺ Slack_688000000. info(Registry) = |Row|ₕ·|Col|ₕ·2·J^8·log ℓ ≤ Q_451·Q_501·2·J^8·log ℓ ≺ Q_502 (1.3(b), (C1)). info(Cell) = info(Registry) + info(Pod) ≺ Slack_687000000 (C2).
- (c) |A|ₕ ≥ 1 as A is nonempty, and |A|ₕ = exp(info A) ≤ exp(Slack_i). Cloud_1 is below the horizon (C3), so |A|ₕ ≼_H 1 and A is testable (HyperfiniteLengthCategoriesPartII §1.2(e)). Each listed info is at most Slack_1 by (a), (b) and (C2); for Dirt, Coin and Bank the infos are Q_50000·log 2, Q_975·log 2 and info(Bank).

*Needs:* §§1.1, 1.3 and 1.4; HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; Mathlib `Nat.card_prod`, `Nat.card_fun`, `Real.log_mul`, `Real.log_pow`.

Locators: OAI26lib RC/Ramp/Size.lean (info, info_prod, info_array, info_zmod, info_grid, the bounds from info_packet_bound to info_cell, card_limits_step, info_testable).

*Status:* T1.

**Checks.**
- *Nonemptiness is needed for products.* For A empty and |B|ₕ = 3, |A ×ᵢ B|ₕ = 0, so info(A ×ᵢ B) = log 0 = 0, while info A + info B = 0 + log 3.
- *Map types need no nonemptiness.* For B empty and A nonempty, |B^A| = 0 and info = log 0 = 0 = |A|ₕ·log 0; for A and B empty, |B^A| = 1 and both sides are 0.
- *Slack_1, not Slack_0.* Cloud_0 = exp(Q_K) lies above the horizon (HyperfiniteLengthCategoriesPartII §5.14, Checks), so info A ≤ Slack_0 does not give testability; (c) asks info A ≤ Slack_1.

### Examples

- The standard residue ring ℤ/std 5 and grid G_(std 3), with 5 and 9 elements; the internal rack with |Row|ₕ = 2·Q_200·Q_450.
- A deck with 2 levels at ℓ = 11, k = 24 and width 1 (Conventions, witnesses); the block action of Fin 2 on Fin 9 with B = 3 (1.4, Checks).

### Dependencies

1.1 needs HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7; and EllipticCurveEnvironments §1.1. Its Checks also use HyperfiniteLengthCategories 3.8. 1.2 needs HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; and HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.7. 1.3 needs 1.1; 1.2; EllipticCurveEnvironments §§1.1, 4.12 and 4.13; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14. 1.4 needs 1.1; 1.3; EllipticCurveEnvironments §1.1; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartII 5.14; and HyperfiniteLengthCategoriesPartVI 4.13. 1.5 needs 1.1; 1.3; 1.4; HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14.

## Layer 2: Block triangular groups and the wreath product acting on cells

The marks of a packet are changed by integer matrices that fix the bits: block upper triangular matrices with lower right block 1, a group isomorphic to a semidirect product. Moves let a permutation of tiles carry such a change at every tile, and form a wreath product; they act on actors, pairs of a tile and a cell, so that shifts of registers are intertwined.

### 2.6 Block triangular matrices and payloads

Let R be a ring and I, K finite types with decidable equality.

(a) For a ∈ GL(I, R), b ∈ R^(I×K) and c ∈ GL(K, R), write [a, b; 0, c] ∈ GL(I ⊔ K, R) for the block upper triangular matrix with blocks a, b, 0, c (Mathlib `Matrix.fromBlocks` a b 0 c). Prove that it is invertible with inverse [a⁻¹, −a⁻¹bc⁻¹; 0, c⁻¹], that [a, b; 0, c]·[a′, b′; 0, c′] = [aa′, ab′ + bc′; 0, cc′], and that [1, 0; 0, 1] = 1.

(b) A *payload* on (I, K) is an element s = (bend, delta), bend ∈ GL(I, ℤ) and delta ∈ ℤ^(I×K), of the semidirect product ℤ^(I×K) ⋊ GL(I, ℤ) for the action of GL(I, ℤ) on ℤ^(I×K) by left multiplication (Mathlib `SemidirectProduct`, its pairs written here with the component in GL(I, ℤ) first). Prove: 1 = (1, 0), s·t = (bend_s·bend_t, bend_s·delta_t + delta_s) and s⁻¹ = (bend_s⁻¹, −bend_s⁻¹·delta_s); and mat(s) = [bend, delta; 0, 1] is an injective homomorphism into GL(I ⊔ K, ℤ), whose values are block upper triangular with lower right block 1.

(c) *Over every ring.* The pairs (b, δ) with b ∈ GL(I, R) and δ ∈ R^(I×K) form the semidirect product R^(I×K) ⋊ GL(I, R) for the action by left multiplication, with the law of (b) read over R. Prove that mat(b, δ) = [b, δ; 0, 1] is an injective homomorphism into GL(I ⊔ K, R) whose image is the set of M ∈ GL(I ⊔ K, R) whose lower left block is 0 and whose lower right block is 1. (b) is the case R = ℤ. In `Suggested.lean` the action of GL(I, R) by left multiplication, the semidirect product and the map are `payloadAction`, `Payload` and `payloadMat`, and (c) is `payloadMat_mul_injective_range`.

Route (T1).
- (a) The product is block multiplication (Mathlib `Matrix.fromBlocks_multiply`), over any ring; both products of [a, b; 0, c] with the stated inverse are 1 by the same multiplication, with aa⁻¹ = a⁻¹a = 1 and cc⁻¹ = c⁻¹c = 1 and `Matrix.fromBlocks_one`. For commutative R this is Mathlib `Matrix.fromBlocksZero₂₁Invertible` with `Matrix.invOf_fromBlocks_zero₂₁_eq`, read for units a and c.
- (b), (c) The law is that of Mathlib `SemidirectProduct`, (n, g)·(n′, g′) = (n·φ_g(n′), gg′), with n = delta written additively (Mathlib `Multiplicative`) and φ_g(n′) = g·n′, a homomorphism GL(I, R) → MulAut(R^(I×K)) by associativity of matrix multiplication. mat(st) = mat(s)·mat(t) is (a) at c = c′ = 1. mat is injective because its blocks at (I, I) and (I, K) are bend and delta (Mathlib `Matrix.fromBlocks_inj`). For the image: if M = [A, B; 0, 1] is a unit with inverse [A′, B′; C′, D′], then M·M⁻¹ = 1 gives C′ = 0, D′ = 1 and AA′ = 1, and M⁻¹·M = 1 gives A′A = 1, so A ∈ GL(I, R) and M = mat(A, B).

*Needs:* Mathlib `Matrix.fromBlocks`, `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_one`, `Matrix.fromBlocks_inj`, `Matrix.fromBlocksZero₂₁Invertible`, `Matrix.invOf_fromBlocks_zero₂₁_eq`, `Matrix.GeneralLinearGroup`, `SemidirectProduct`, `Multiplicative`, `MulAut`.

Locators: OAI26lib RC/Marker/Panels.lean (panels, the matrix of (a), over any ring; panels_val, panels_mul, panels_inv, panels_one; Payload, with the group laws carried back along mat; mat, mat_val, mat_one, mat_mul, mat_inv, mat_injective, the group instance). (c) is written here. Comparison: for one-point I and K, (c) is the identification of R ⋊ Rˣ, units acting by left multiplication, with the mirabolic subgroup of GL₂(R), the matrices [a, b; 0, 1] with a a unit, which Tau Ceti states over every ring as `TauCeti.GL2Mirabolic.affineGroupMulEquiv`, sending (b, a) to [a, b; 0, 1] as mat does. For I = Fin n and one-point K, Tau Ceti has over every ring the matrices L(a, y) = [a, y; 0, 1] of size n + 1 (`TauCeti.leftCornerGL`), with the law L(a, y)·L(b, z) = L(ab, a·z + y) of (b) (`TauCeti.leftCornerGL_mul_leftCornerGL`), the inverse (`TauCeti.leftCornerGL_inv`), injectivity (`TauCeti.leftCornerGL_inj`) and, as range, the invertible matrices whose last row is the last standard row (`TauCeti.range_uncurry_leftCornerGL`). For all finite I and K, the image in (c) is the subgroup of GL(I ⊔ K, R) fixing the standard rows indexed by K (`TauCeti.columnRowFixingSubgroup`, with no fixed column, by `TauCeti.mem_columnRowFixingSubgroup_iff`); the argument on the image above is Tau Ceti's `Matrix.GeneralLinearGroup.toBlocks₁₁GL` (the invertible upper left block of such an M) with `Matrix.GeneralLinearGroup.eq_fromBlocksGL_mul_upperBlockGL` (M = [A, 0; 0, 1]·[1, A⁻¹B; 0, 1]); and the transposed family, the matrices [g, 0; u, 1] of GL(I ⊔ K, R) with g ∈ GL(I, R), split over GL(I, R) with kernel the K × I matrices, is `TauCeti.affineGroup` (`TauCeti.mem_affineGroup_iff`, `TauCeti.affineInclusion`, `TauCeti.affineProjection`, `TauCeti.affineTranslation`, `TauCeti.ker_affineProjection`). Over a commutative ring the inverse transpose g ↦ (gᵀ)⁻¹ exchanges that family and the image in (c), sending [b, δ; 0, 1] to [(bᵀ)⁻¹, 0; −δᵀ(bᵀ)⁻¹, 1] (at b = 2, δ = 1 over ℚ, [2, 0; 1, 1]⁻¹ = [1/2, 0; −1/2, 1]); over a noncommutative ring transposition does not reverse products of matrices with entries in R. Over a commutative ring the matrix of (a) is `TauCeti.blockUpperGL`.

*Status:* definitions; T1.

**Checks.**
- *The law of payloads, computed.* For I = K = Fin 1 over ℤ, s = (−1, 3) and t = (1, 5): s·t = (−1, −5 + 3) = (−1, −2), and mat(s)·mat(t) = [−1, 3; 0, 1]·[1, 5; 0, 1] = [−1, −2; 0, 1] = mat(s·t). The variant law (bend_s·bend_t, bend_t·delta_s + delta_t) gives (−1, 8), which mat does not carry to the product.
- *An involution.* s = (−1, 3) has s·s = (1, (−1)·3 + 3) = (1, 0) = 1, and [−1, 3; 0, 1]² = 1.
- *The inverse.* Over ℚ, [2, 1; 0, 3]⁻¹ = [1/2, −1/6; 0, 1/3], with −a⁻¹bc⁻¹ = −(1/2)·1·(1/3).
- *Units, not all block matrices.* Over ℤ, [2, 0; 0, 1] is block upper triangular with lower right block 1 but not invertible, and is not in the image of mat; over ℚ it is mat(2, 0).
- *The lower left block is part of the condition.* Over ℤ with I = K = Fin 1, [1, 0; 1, 1] is invertible, with inverse [1, 0; −1, 1], and has lower right block 1, but its lower left block is 1, so it is not mat(b, δ) for any payload: an image described by the lower right block alone would contain it.

### 2.7 Integer matrices on vectors; paints, moves and actors

Let r be a rack and E an environment; Packet, Registry, Cell, hear, advance, cellShift and observe are those of 1.4.

(a) For an integer matrix A ∈ ℤ^(I×J) with J finite and an abelian group M, stir(A) : (J → M) → (I → M) is x ↦ (i ↦ Σ_j A_ij·x_j). Prove that stir(A) is additive, stir(1) = id, and stir(AB) = stir(A)∘stir(B) for B ∈ ℤ^(J×K) with K finite; and that integers congruent mod n act equally on G_n.

(b) A *paint* is a payload on (Marker, Bit) (2.6). For x ∈ Marks and z ∈ Bits, hue(x, z) : Col → ℤ/d sends a marker k to x_k and a bit j to the value of z_j mod d; then signal(x, z) mod d = hue(x, z). repaint(s, x, z) is the marker part of stir(mat s)(hue(x, z)); paintPacket(s) replaces the marks x of a packet by repaint(s, x, its bits) and keeps the rest; tug(s) : Registry → Registry is ρ ↦ ((a, c) ↦ Σ_k mat(s)_kc·ρ(a, k)); paintCell(s) = tug(s⁻¹) × hear(paintPacket s). Prove:
- repaint(s, x, z) = stir(bend_s)x + stir(delta_s)(z mod d); hue(repaint(s, x, z), z) = stir(mat s)(hue(x, z)); repaint(1, ·, z) = id and repaint(st, ·, z) = repaint(s, ·, z)∘repaint(t, ·, z); s ↦ paintPacket(s) is a homomorphism into Perm Packet;
- tug(s) is additive, tug(1) = id and tug(st) = tug(t)∘tug(s);
- modulate(repaint(s, x, z), z)(ρ) = modulate(x, z)(tug(s)ρ), and paintPacket(s)∘advance(tug(s)ρ) = advance(ρ)∘paintPacket(s);
- s ↦ paintCell(s) is a homomorphism into Perm Cell, with paintCell(s)∘cellShift(tug(s)ρ) = cellShift(ρ)∘paintCell(s) and observe∘paintCell(s) = hear(paintPacket s)∘observe.

(c) For a type T and a group M, the permutation wreath product (T → M) ⋊ Perm T (`TauCeti.WreathProduct` M T) is written here in the coordinates (π, c), π ∈ Perm T and c : T → M, standing for its element (c∘π⁻¹, π). Prove that in these coordinates (π, c)·(π′, c′) = (ππ′, b ↦ c(π′b)·c′(b)), 1 = (id, 1) and (π, c)⁻¹ = (π⁻¹, b ↦ c(π⁻¹b)⁻¹). A *move* of r is an element of the wreath product of the paints by the permutations of its tiles (1.3(e)); the internal moves Move are its ★, a group. For s ∈ Move and a tile b, with s = (π, c): moveTile(s) is the internal permutation π of Tile; moveBend(s, b), moveDelta(s, b) and moveMat(s, b) are the bend, the delta and the matrix of the paint c(b); move(π, a, δ) is the move with these components for internal families a, δ on Tile. Prove: moveMat(st, b) = moveMat(s, moveTile(t)b)·moveMat(t, b), moveMat(s⁻¹, b) = moveMat(s, moveTile(s)⁻¹b)⁻¹ and moveMat(1, b) = 1. With moveCell(E, s, b) = ★paintCell(the paint of s at b) at u = job(E), and movePacket and moveTug likewise, prove: moveCell(E, 1, b) = 1; moveCell(E, st, b) = moveCell(E, s, moveTile(t)b)·moveCell(E, t, b); moveCell(E, s, b)∘cellShift(moveTug(s, b)ρ) = cellShift(ρ)∘moveCell(E, s, b); observe∘moveCell = hear(movePacket)∘observe; movePacket keeps the bits and the letters and sends the marks x to stir(bend)x + stir(delta)(bits mod d); and moveTug(s, b)ρ at (a, c) is Σ_k moveMat(s, b)_kc·ρ(a, k).

(d) For p ∈ Perm I and f : I → Perm A, shear(p, f) is the permutation (i, a) ↦ (p(i), f(i)(a)) of I × A (Mathlib `Equiv.prodShear`). *Actors* are the elements of Tile × Cell and *strokes* the maps Tile → Registry. actorShift(x) = shear(id, b ↦ cellShift(x(b))), so that (b, ρ, ω) ↦ (b, x(b) + ρ, ω). For a move s = (π_s, c_s), moveActor(s) = shear(π_s, b ↦ paintCell(c_s(b))), and moveStroke(s, x)(b) = tug(c_s(b))(x(π_s b)). Prove: actorShift(0) = 1 and actorShift(x + y) = actorShift(x)·actorShift(y); moveActor is the imprimitive action of the wreath product on Tile × Cell for the action paintCell of the paints on cells (`TauCeti.WreathProduct.imprimitiveToPerm`), so a homomorphism from the moves; and moveActor(s)∘actorShift(moveStroke(s, x)) = actorShift(x)∘moveActor(s). Internally, Actor(E) = Tile ×ᵢ Cell(E) and Stroke(E) = Tile →ᵢ Registry(E), with the ★ of actorShift, moveActor and moveStroke; prove moveActor(1) = 1, moveActor(st) = moveActor(s)·moveActor(t) and the shift law; that Tile is nonempty; and that log|Actor(E)|ₕ ≺ Slack_680000000, 1 ≤ |Actor(E)|ₕ ≤ Cloud_680000000 and Actor(E) is testable.

Route (T1).
- (a) Rearranging finite sums (Mathlib `Finset.sum_comm`); integers a ≡ b mod n differ by a multiple of n, which kills G_n (EllipticCurveEnvironments §1.1(b)).
- (b) hue(repaint) from the block form of mat(s), with lower right block 1; repaint(st) from mat(st) = mat(s)·mat(t) (2.6) and (a); tug(st) by transposition of the product (Conventions, witnesses). modulate∘repaint: the coefficients of ρ(row, k) on the two sides are congruent mod d, by hue(repaint), and ρ(row, k) ∈ G_d, so (a) applies. The conjugation law follows by evaluating both sides on a packet. paintCell(st) from tug(t⁻¹s⁻¹) = tug(s⁻¹)∘tug(t⁻¹) and the homomorphisms hear and paintPacket. The shift law and the observe law by unfolding observe and using the conjugation law with tug(s⁻¹)∘tug(s) = tug(s·s⁻¹) = id.
- (c) The coordinates: the law of `TauCeti.WreathProduct`, Perm T acting on T → M by f ↦ f∘π⁻¹, is (a, q)·(b, r) = (a·(b∘q⁻¹), qr) (`TauCeti.PermutationWreathProduct.mul_left`, with the inverse `TauCeti.PermutationWreathProduct.inv_left`; the convention of ArithmeticDynamics §5.36), and the bijection (π, c) ↦ (c∘π⁻¹, π) carries the stated product to it: this is the isomorphism of ArithmeticDynamics §5.36c, for the pairs (σ, (a_x)) with product (στ, (a_(τ(x))·b_x)). Concretely, the image of the product has at i the value c(π⁻¹i)·c′(π′⁻¹π⁻¹i), which is a(i)·b(q⁻¹i) for a = c∘π⁻¹, b = c′∘π′⁻¹ and q = π. The moveMat laws are the paint component of the product and of the inverse, with mat a homomorphism (2.6); the moveCell laws from paintCell being a homomorphism and (b); transfer (HyperfiniteLengthCategories §2.5) for the internal forms.
- (d) Pointwise. The imprimitive action of (a, π), a = c∘π⁻¹, sends (i, x) to (π i, a(π i)·x) = (π i, paintCell(c(i))(x)) (`TauCeti.WreathProduct.imprimitiveToPerm_apply`), which is moveActor(π, c); so moveActor is a homomorphism, as `TauCeti.WreathProduct.imprimitiveToPerm` is. The shift law is the shift law of (b) at each tile. Tile is nonempty as length(m) > 0 (1.3(e)). log|Actor|ₕ = log tileCount + info(Cell) ≤ m⁴ + info(Cell) ≺ Slack_680000000 (1.3(e), 1.5(b), (C2)), and 1.5(c).

*Needs:* §§1.3, 1.4, 1.5 and 2.6; EllipticCurveEnvironments §1.1; ArithmeticDynamics §§5.36 and 5.36c; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; Tau Ceti `TauCeti.WreathProduct`, `TauCeti.PermutationWreathProduct.mul_left`, `TauCeti.PermutationWreathProduct.inv_left`, `TauCeti.WreathProduct.imprimitiveToPerm`, `TauCeti.WreathProduct.imprimitiveToPerm_apply`; Mathlib `Equiv.prodShear`, `Finset.sum_comm`, `MulAction.compHom`.

Locators: OAI26lib RC/Marker/Packet.lean (stir, stir_one, stir_mul, zsmul_grid_congr, Paint, hue, repaint, paintPacket, tug, modulate_repaint, paint_advance, paintCell, paintCell_shift, observe_paintCell), RC/Marker/Move.lean (PaintedPerm, the wreath product in the coordinates (π, c); Move, moveTile, moveBend, moveDelta, moveMat with moveMat_one, moveMat_mul, moveMat_inv, move, moveCell, movePacket, moveTug, moveCell_shift, observe_moveCell, moveTug_apply, marks_movePacket), RC/Marker/Col.lean (its instance) and RC/Archive/Actor.lean (ensemble, the shear; Actor, Stroke, actorShift, moveActor, moveStroke, moveActor_shift, actor_log, actor_card).

*Status:* definitions; T1.

**Checks.**
- *Registers are pulled back* (Conventions, witnesses): tug(st) = tug(t)∘tug(s) at s = (1, 1), t = (−1, 0), and tug(s)∘tug(t) differs.
- *The coordinates of a square* (Conventions, witnesses): (π, c)² = (id, (y·x, x·y)) for the transposition π of {0, 1}; the paint component at 0 of a product is c(π′0)·c′(0), not c(0)·c′(π⁻¹0).
- *Congruent integers act equally.* On ℤ/5 with A = [2] and B = [3], stir(A)∘stir(B) = stir([6]), which is the identity, as 6 ≡ 1 mod 5.
- *The imprimitive action, coordinate by coordinate.* For the move (π, c), the actor (b, x) goes to (π b, paintCell(c(b))x): the paint used is the one at the source tile b, which in the coordinates (a, π) of `TauCeti.WreathProduct` is a(π b).

### Examples

- Payloads on (Fin 1, Fin 1) over ℤ: the group of matrices [±1, δ; 0, 1], δ ∈ ℤ, isomorphic to ℤ ⋊ {±1}, the infinite dihedral group.
- A move on two tiles with paints in a nonabelian group (Conventions, witnesses).

### Dependencies

2.6 needs Mathlib only. 2.7 needs 1.3; 1.4; 1.5; 2.6; EllipticCurveEnvironments §1.1; ArithmeticDynamics §§5.36 and 5.36c; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.8; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14, with the Tau Ceti declarations of its *Needs:* line.

## Layer 3: The station field of an environment, the camp of scales, filings and docks

A filing's parameters are station parameters: ambient data from the station field of an environment with a staff, and settings from a fixed camp of scales with a menu of primes and a lane type built from Layers 1–2. This layer bounds the station field, defines the camp and its lane layout, defines filings with their parameters, and defines docks, the stations on prescribed parameters.

### 3.8 The station field of an environment and its staff

Let E be an environment (EllipticCurveEnvironments §4.13(c)) with constant C, auxiliary prime ℓ and bad primes 𝔅 (EllipticCurveEnvironments §4.12).

(a) For a job j of E, its *station field* is the Galois number field S_k of j. field(E) is the internal station field (RestrictionSpacesOfStations §1.5) ★[j := job(E)](the station field of j) (1.3(c)). Prove: field(E) is internally totally complex and internally contains some i with i² = −1; for every job j of E, log[S_k : ℚ] ≤ log C + C·log d with d = ℓ^k; and hence, for dg = dg(field E), 0 ≤ log dg ≤ ★log C + ★C·log master(E) and log dg ≼ J^8.

(b) A *staff* of E is a kit of field(E) (RestrictionSpacesOfStations §§1.4–1.5) whose kitCost is moderate at QS_200, together with the facts that rd(field E) is moderate at QS_200 and that every internal prime p with Ram(p) lies in ★𝔅.

Two statements on places of number fields enter (c)–(e) and (g)–(i):
- (I) the *inertia criterion*: for every number field K Galois over ℚ, every prime p and every ring map v : K → ℂ_p, p does not divide disc K if and only if every σ ∈ Gal(K/ℚ) with |v(σx) − v(x)| < 1 whenever |v(x)| ≤ 1 is the identity;
- (R) the *root-discriminant bound*: for every number field K Galois over ℚ and every finite set s of primes such that no prime outside s divides disc K, R_K ≤ log[K : ℚ] + Σ_(p∈s) log p, where R_K = log|disc K|/[K : ℚ].

*PlaceAPI* is the class of place data of LocalDifferentsThroughEmbeddings §3.8(b), the collection's class PlaceAPI (OAI26lib RC/Place/API.lean): the conjunction of nine statements on the places of all number fields, of which (I) is the second and (R) the eighth, p ∤ disc K being the condition Unram(K, p) there. Its first statement is simultaneous approximation: for every divisor a of K (LocalDifferentsThroughEmbeddings §3.7(a): a finitely supported real function on the places of K, its embeddings into ℂ and into the ℂ_p, equal at places with the same absolute value, and realised: at every finite place v, exp(a(v)) is |y|_v for some y ∈ K) whose degree is at least the adelic cost 100·(1 + log[K : ℚ])² + R_K, and for all targets in K, finitely supported and equal at places with the same absolute value, some x ≠ 0 in K lies within exp(a(v)) of the target at every place v. The clauses (c)–(e) take PlaceAPI as their hypothesis, as the collection states them; (g)–(i) are the same clauses under the two statements of the class that their routes use.

(c) Given PlaceAPI: for every job j of E and every prime p ∉ 𝔅, p does not divide the discriminant of S_k.

(d) Given PlaceAPI: rd(field E) is moderate at QS_200, and Ram(p) implies p ∈ ★𝔅 for every internal prime p.

(e) Given PlaceAPI and Calibrates (RestrictionSpacesOfStations §1.4): E has a staff.

(g) Given (I): for every job j of E and every prime p ∉ 𝔅, p does not divide the discriminant of S_k.

(h) Given (I) and (R): rd(field E) is moderate at QS_200, and Ram(p) implies p ∈ ★𝔅 for every internal prime p.

(i) Given (I), (R) and Calibrates: E has a staff.

(c′) For every job j of E and every prime p ∉ 𝔅, p does not divide the discriminant of S_k.

(d′) rd(field E) is moderate at QS_200, and Ram(p) implies p ∈ ★𝔅 for every internal prime p.

(e′) Given Calibrates: E has a staff.

Route.
- (a) EllipticCurveEnvironments §4.13(d) gives S_k totally complex and containing a square root i of −1, transferred (HyperfiniteLengthCategories §2.5). [S_k : ℚ] divides C·ℓ^(kC) = C·d^C (EllipticCurveEnvironments §4.13(b), adequacy for k ≥ C), so [S_k : ℚ] ≤ C·d^C and log[S_k : ℚ] ≤ log C + C·log d. Transfer at job(E), with log master = J^8·log ℓ (1.3(c)), gives log dg ≤ ★log C + ★C·J^8·log ℓ ≼ J^8, log C, C and log ℓ being standard; dg ≥ 1 (RestrictionSpacesOfStations §1.5(a)) gives log dg ≥ 0.
- (g) S_k is unramified at p ∉ 𝔅 in the sense of EllipticCurveEnvironments §4.13(a)–(b): for every ring map v : S_k → ℂ_p, only the identity satisfies the condition of (I). Some such v exists, ℂ_p being algebraically closed of characteristic 0 (Mathlib `IsAlgClosed.lift`), and (I) at that v gives p ∤ disc S_k.
- (h) Transfer of (R) with s = 𝔅, which (g) allows: rd ≤ log dg + ★Σ_(p∈𝔅) log p ≼ J^8 = Q_200^8, which is moderate at QS_200 (HyperfiniteLengthCategoriesPartII §§1.2(d) and 5.14(c)). Ram(p) is p | disc (RestrictionSpacesOfStations §1.5), so (g), transferred, puts p in ★𝔅.
- (i) Calibrates gives a standard d₀ such that, transferred to field(E), some kit t has kitCost(t) ≤ (2 + log dg + rd)^(d₀). The base is moderate at QS_200 by (a) and (h), and so is its d₀-th power (HyperfiniteLengthCategoriesPartII §1.2(d)); t with the facts of (h) is a staff.
- (c), (d), (e) are (g), (h), (i): PlaceAPI contains (I) and (R), its second and eighth statements (LocalDifferentsThroughEmbeddings §3.8(b); the collection's fields unram_iff and rdLog_le).
- (c′), (d′), (e′) are (g), (h), (i) with their hypotheses discharged. (I) is RestrictionSpacesOfStationsPartIII §0.14(a)(iii). (R) is Serre's bound read at the base ℚ: for K Galois over ℚ and n = [K : ℚ], ExplicitNumberFields §0.7 with ground field ℚ, where ρ_ℚ = 1 and log ρ_K = R_K, gives R_K ≤ (1 − 1/n)·Σ_p log p + log n, the sum over the primes ramified in K (Serre1981, §1.4, Proposition 6, p. 130, in the form log|disc K| ≤ (n − 1)·Σ_(p | disc K) log p + n·log n). A prime ramified in K divides disc K (Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`), hence lies in s; the terms log p are positive and 1 − 1/n ≤ 1; so R_K ≤ log n + Σ_(p∈s) log p.

*Needs:* §1.3; EllipticCurveEnvironments §§4.12 and 4.13; RestrictionSpacesOfStations §§1.4 and 1.5; RestrictionSpacesOfStationsPartIII §0.14; LocalDifferentsThroughEmbeddings 3.8; ExplicitNumberFields §0.7; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14; Mathlib `NumberField.discr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `IsGalois`, `Module.finrank`, `NumberField.IsTotallyComplex`, `IsAlgClosed.lift`, `PadicComplex`.

Locators: OAI26lib RC/Archive/Field.lean (Job.nf, field, field_complex, field_i, deg_est, field_deg; job_unram, field_rd and field_ram under the instance PlaceAPI; Staff; staffed under PlaceAPI and Calibrates) and RC/Place/API.lean (the class PlaceAPI, whose fields unram_iff and rdLog_le are (I) and (R)), with its divisors from RC/Place/Divisor.lean (the structure Divisor); the collection's term for the class is RC/Place/Complete.lean (placeAPI, with unram_iff_inertia and PadTrace.rd_bound). (g)–(i) and (c′)–(e′) are written here. Comparison: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 bounds log|disc L|/n, for every number field L of degree n unramified outside m, by Σ_(p|m) log p + log lcm(1, …, n), with no Galois hypothesis and the larger last term log lcm(1, …, n) ≥ log n.

*Status:* definitions; (a) T1; (c)–(e) T1 given PlaceAPI (and Calibrates in (e)); (g)–(i) T1 given their hypotheses; (c′) and (d′) T1; (e′) T1 given Calibrates.

**Checks.**
- *In the approximation statement of PlaceAPI (the first statement of LocalDifferentsThroughEmbeddings §3.8(b)), the targets must agree at places with the same absolute value.* For K = ℚ(i), with complex embeddings σ and σ̄, the divisor equal to 300 at σ and at σ̄ and to 0 elsewhere (its finite radii e^0 = 1 = |1|_v) has degree (300 + 300)/2 = 300, above the adelic cost 100·(1 + log 2)² + log 2 ≈ 287.37. Targets 0 at σ and N = 10^131 at σ̄ (0 elsewhere) are finitely supported but not compatible: an x with |σ(x)| ≤ e^300 and |σ̄(x) − N| ≤ e^300 would give N ≤ |σ̄(x)| + |σ̄(x) − N| ≤ 2·e^300, whereas N/e^300 ≈ 5.15, so the statement without the compatibility condition is false.
- *In the approximation statement of PlaceAPI, the finite radii of a divisor must be absolute values of elements of K* (the realisation of LocalDifferentsThroughEmbeddings §3.7(a)). For K = ℚ, let s be the 30 primes p ≤ 113, and let a be 100.3 at the archimedean place, −0.01 at each p ∈ s and 0 elsewhere, with every target 0. This a is finitely supported and equal at places with the same absolute value, and its degree 100.3 − 30·0.01 = 100 equals the adelic cost 100·(1 + log 1)² + 0. A nonzero x with |x|_p ≤ 1 at every prime is an integer, and |x|_p ≤ e^(−0.01) < 1 makes every p ∈ s divide x, so log|x| ≥ Σ_(p ≤ 113) log p ≈ 107.07, while the archimedean bound asks log|x| ≤ 100.3: no such x exists. Here e^(−0.01) ≈ 0.990 lies strictly between 1/p and 1, so it is not |y|_p for any y ∈ ℚ, and the condition on the finite radii of a divisor excludes this a.
- *In (R), the set s must contain the ramified primes.* For K = ℚ(√−7), Galois of degree 2 with disc K = −7: R_K = (log 7)/2 ≈ 0.973. With s = {7}, the bound is log 2 + log 7 ≈ 2.639; with s = ∅, which (R) excludes since 7 divides disc K, it would read 0.973 ≤ log 2 ≈ 0.693, which is false.
- *Values of (R) and of Serre's bound.* For ℚ(i), s = {2}: R_K = (log 4)/2 = log 2 ≈ 0.693, Serre's bound at the base ℚ (ExplicitNumberFields §0.7) gives (1/2)·log 2 + log 2 ≈ 1.040, and (R) the weaker log 2 + log 2 ≈ 1.386. For ℚ(ζ₈), of degree 4 with disc 2^8 and s = {2}: R_K = 8·log 2/4 = 2·log 2 ≈ 1.386 ≤ (3/4)·log 2 + log 4 ≈ 1.906 ≤ log 4 + log 2 ≈ 2.079.
- *The bound at depth J^8.* For a job of depth k, [S_k : ℚ] ≤ C·ℓ^(kC); at the internal job of depth J^8 this gives log dg ≤ ★log C + ★C·J^8·primeLog ≤ (★log C + ★C·primeLog)·J^8, a standard multiple of J^8 = Q_200^8, so log dg ≼ J^8 and log dg is moderate at QS_200; for a standard job (k = C, say) the same bound reads log[S_C : ℚ] ≤ log C + C²·log ℓ, a real number.

### 3.9 The camp, its settings, the high slot and the lane layout

(a) The *camp* has one element, main, with roof = Q_100000000; the scales u = QS_200000000, r = QS_300000000, h = QS_400000000, G = SlackS_600000000 and sharp = EjS_54; and T = QN_700000000 and n = QN_1000000000 = pencilWidth (1.2) in ℕˢ. These are the constants U, R, H, floorG and ceilG of InterpolationAtRetainedPlacesPartII §1.1(a), the T of §1.1(c) there, and the n = QN_(10^9) of its §1.1(b). The *menu* is the hyperfinite set of internal primes p with num(p) ≤ roof, the ★ of the set of primes in [0, ⌊x⌋] at x = roof (RestrictionSpacesOfStations §1.5). Prove: the menu is light at u, contains every standard prime and, for every environment E, every internal prime of ★𝔅. For E and a nonempty internally finite L, the camp's *settings at (E, L)* (RestrictionSpacesOfStations §1.7(c)) are G, sharp, h, r, bar = v(r), u, n, T, the lanes L, the menu, the marked prime q = ★ℓ and roomy = false; prove that they satisfy the conditions of RestrictionSpacesOfStations §1.7(c).

(b) wick = 1/Q_10000000. For reals a, l, t with a > 0, 0 < l ≤ 1/2 and t > 0, stamp(a, l, t) is the stamp with band (a, e^l·a) and thickness t (RestrictionSpacesOfStations §1.6), and a fixed default stamp otherwise; its internal version gives, for a, l, t ∈ ℝˢ with the same conditions, a slot whose a, ℓ and t are a, l and t. The *high slot* is the slot at (anchorFreq, 1/Q_3000000, √wick). Prove that it is Good at QS_10000000.

(c) EPR(E) is the standard one-point type (nonempty, testable). Active(E) = Actor(E) ×ᵢ EPR(E) (2.7(d)); Facade(E) = Arch(field E); radixCopies = ⌊Cloud_649999989⌋ and scratchCopies = ⌊Cloud_649999996⌋ in ℕˢ; addrBits = SlackN_649999997 and addrPow = 2^addrBits; extraCopies = ⌈addrPow/(|Active(E)|ₕ·|Facade(E)|ₕ)⌉; Radix, Scratch and Extra are [radixCopies], [scratchCopies] and [extraCopies]; Pack(E) = (Facade ×ᵢ (Extra ×ᵢ Scratch)) ×ᵢ Radix; and Addr(E) = Active ×ᵢ (Facade ×ᵢ Extra).

(d) Prove: 1 ≤ |Active|ₕ ≤ Cloud_680000000; Facade is nonempty and testable with |Facade|ₕ = dg and 1 ≤ dg ≤ Cloud_680000000; Cloud_649999989 − 1 < radixCopies ≤ Cloud_649999989, and likewise scratchCopies at 649999996; Cloud_649999998 ≤ addrPow ≤ Cloud_649999997; addrPow ≤ |Addr|ₕ ≤ addrPow + |Active|ₕ·|Facade|ₕ; 0 < extraCopies ≤ Cloud_649999996; Radix, Scratch and Extra are nonempty and testable; Active ×ᵢ Pack is testable; and 0 < |Pack|ₕ ≤ Cloud_649999988.

Route (T1).
- (a) Transfer of the description of the primes up to ⌊x⌋ for x ≥ 0. The menu has at most roof + 1 elements, moderate at u as Q_100000000 ≺ Q_200000000 (C1); so it is light at u (HyperfiniteLengthCategoriesPartII §4.12(a)). A standard p has num(p) = p ≤ roof; p ∈ 𝔅 has p ≤ C ≤ roof (EllipticCurveEnvironments §4.12). The conditions of RestrictionSpacesOfStations §1.7(c): G ≤ sharp, as Slack_600000000 ≤ Q_K = Ej_0 ≤ Ej_54 (C2); ⊥ < u; bar = v(r) > 0; 1 ≺_(v(u)) bar and bar moderate at r (C1); r < h by (C1); h < G, as Slack_600000000 exceeds every standard power of Q_400000000 (C2); 1 ≺_(v(sharp)) T and T⁴ ≺_(v(sharp)) n, as v(sharp) is equivalent to Ej_54, Q_700000000 ≥ Q_(K+1) exceeds every standard power of Ej_54 (C4), and Q_1000000000 every standard power of Q_700000000 (C1); log p ≤ num(p) ≤ roof (RestrictionSpacesOfStations §1.5(b)) is moderate at u; q = ★ℓ is a standard prime, so it lies in the menu.
- (b) e^l ≤ e^(1/2) ≤ 2, as log 2 ≥ 1/2 (C5), so the band (a, e^l·a) has e^l·a ≤ 2a; ℓ = log(e^l·a/a) = l; transfer. The high slot meets the conditions, and a = Q_2000000, 1/a, t = Q_10000000^(−1/2), 1/t and 1/ℓ = Q_3000000 are moderate at QS_10000000 (C1).
- (d) |A ×ᵢ B|ₕ = |A|ₕ·|B|ₕ (HyperfiniteLengthCategories §3.6); |EPR| = 1 and 2.7(d); |Arch| = [K : ℚ] (Mathlib `NumberField.Embeddings.card`, transferred), with log dg ≼ J^8 ≤ Slack_680000000 (3.8(a), (C2)) and 1.5(c); the floor bounds; addrPow = exp(Slack_649999997·log 2), and Slack_649999998 ≤ Slack_649999997·log 2 ≤ Slack_649999997 by (C2) and log 2 ≤ 1; for x ≥ 0 and y > 0, x ≤ y·⌈x/y⌉ ≤ x + y gives the bounds on |Addr|ₕ; then extraCopies ≤ addrPow/(|Active|ₕ·|Facade|ₕ) + 1 ≤ Cloud_649999997 + 1 ≤ Cloud_649999996 (C2); nonemptiness from positive counts; testability as internally finite types (the types [n], HyperfiniteLengthCategories §3.6, and Arch(field E), the ★ of the finite type of ring maps into ℂ) with counts at most Cloud_1 (C3), and as products of testable types (HyperfiniteLengthCategories §3.8(c)); log|Pack|ₕ ≤ Slack_680000000 + 2·Slack_649999996 + Slack_649999989 ≤ Slack_649999988 (C2).

*Needs:* §§1.2, 1.3, 1.5, 2.7 and 3.8; RestrictionSpacesOfStations §§1.5, 1.6 and 1.7; EllipticCurveEnvironments §4.12; InterpolationAtRetainedPlacesPartII §1.1; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 5.14; Mathlib `NumberField.Embeddings.card`, `Nat.Prime`, `Nat.floor`, `Nat.ceil`, `Real.exp_le_exp`.

Locators: OAI26lib RC/Archive/Bands.lean (Camp, roof, u, r, h, G, sharp, T, n, primes, mem_primes, the lightness instance, standard_mem, settings, bad_mem, main_n), RC/Archive/Frequency.lean (wickRatio, stampBlank, stampSlot, stampSlot_eq, hiSlot, hiSlot_eq, good_hi), RC/Leaf/Platform.lean (EPR) and RC/Archive/Pack.lean (Active, Facade, the copies, addrPow, Pack, Addr and their bounds, pack_card).

*Status:* definitions; T1.

**Checks.**
- *The high slot is Good at QS_10000000 and at no smaller fixed scale QS_i with i < 10000000.* Its 1/t = Q_10000000^(1/2) is moderate at QS_10000000, and at QS_2000000 it is not, Q_10000000 exceeding every standard power of Q_2000000 (C1).
- *The default stamp.* At (a, l, t) = (1, 1, 1), e^1 > 2, so the band (1, e) breaks b ≤ 2a and stamp(1, 1, 1) is the default stamp.
- *The menu.* std 2 and ★ℓ lie in the menu; an internal prime with num(p) > Q_100000000 does not.
- *The camp's scales are those of the stage.* u, r, h, G, sharp and T are the scales U, R, H, floorG, ceilG and T = QN_(7·10^8) of InterpolationAtRetainedPlacesPartII §1.1(a), (c), so the parameters at the camp's settings with roomy = false are that roadmap's finish (4.13).

### 3.10 Filings

(a) A *filing* z consists of: an environment E (EllipticCurveEnvironments §4.13(c)); a proof of the effective prime count P(1/2) of RankAndOrderOfVanishing §4.1, carried as data; an internal type Spect of the lowest universe with index data, nonempty, with |Spect|ₕ even and log|Spect|ₕ moderate at gS = QS_1000000; a staff of E (3.8(b)); and K0 ∈ ℝˢ with 1 ≤ K0 ≼ 1. No proof in this roadmap reads the prime count, and the arrangement (4.14(b)) speaks only of filings that carry it; RankAndOrderOfVanishing §4.1(b) proves P(1/2) from Mathlib's `RiemannHypothesis`.

(b) For a filing z: k = field(E) and job = job(E); the *ambient data* of z (RestrictionSpacesOfStations §1.7(b)) are k, the kit of the staff, the internal total complexity of k (3.8(a)) and K0. For a nonempty internally finite L, paramsAt(L) are the station parameters (RestrictionSpacesOfStations §1.7(d)) with the ambient data of z, the camp's settings at (E, L) (3.9(a)) and the *fits*: log dg, rd and kitCost moderate at u = QS_200000000, and every p with Ram(p) in the menu. The *lanes* of z are Spect ×ᵢ (Active(E) ×ᵢ Pack(E)) (3.9(c)), and params(z) = paramsAt(lanes). Prove that kitCost and rd of k are moderate at QS_200 and that the fits hold, so that paramsAt(L) are station parameters.

(c) Prove: 1 ≤ |Spect|ₕ ≤ Cloud_680000000; Spect and the lanes are testable; and |lanes|ₕ ≤ Cloud_640000000.

Route (T1).
- (b) log dg ≼ J^8 = Q_200^8 (3.8(a)), and rd and kitCost are moderate at QS_200 (the staff), hence at QS_200000000 (C1 and HyperfiniteLengthCategoriesPartII §1.2(d)); a p with Ram(p) lies in ★𝔅 (the staff), so in the menu (3.9(a)).
- (c) log|Spect|ₕ is at most a standard power of v(gS), which is equivalent to Q_1000000, so at most Slack_680000000 (C2), and 1.5(c) gives the bounds and testability. |lanes|ₕ = |Spect|ₕ·|Active|ₕ·|Pack|ₕ, whose logarithm is at most 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000 (3.9(d), (C2)); products of testable types are testable (HyperfiniteLengthCategories §3.8(c)).

*Needs:* §§1.2, 1.5, 3.8 and 3.9; RestrictionSpacesOfStations §1.7; EllipticCurveEnvironments §4.13; RankAndOrderOfVanishing §4.1; HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14.

Locators: OAI26lib RC/Archive/Foundation.lean (Filing, with the field effective of type PNT.Effective; k, job, ambient, kit_mod, rd_mod, paramsAt, lanes, params, spect_card, the testability instance, lanes_card); RC/Analytic/PNT.lean (Effective), located only.

*Status:* definitions; (b) the fits and (c) T1.

**Checks.**
- *Even, not merely nonempty.* Spect = [std 2] is admissible (even, log 2 moderate at gS); Spect = [std 1] is not, its internal cardinality being odd.
- *A filing needs a staff.* By 3.8(e′), a staff exists given Calibrates (RestrictionSpacesOfStations §1.4); with no staff, no filing exists on E and the arrangement says nothing about E.

### 3.11 Docks and archives

Let q be station parameters.

(a) A *shell* on q is a motor on q, a plain liner of the chassis (q, motor) and a printing of the sheets so formed (RestrictionSpacesOfStationsPartII §§1.4 and 2.7); its plates are the plain plates so formed. A *mooring* of plain plates t is: Pages(t) (RestrictionSpacesOfStationsPartII §3.16(a)); unit(t) = 1; val(rate(t)) ≺_(v(h)) 1 for the scale h of the parameters of t; PricePage(t) (RestrictionSpacesOfStationsPartII §3.13(c)); an anchorage (RestrictionToSynchronizedIntervals §4.12(c)) of the factory (RestrictionSpacesOfStationsPartII §3.16(a)) formed by t with these data; and a grid action on the sheets of t (RestrictionSpacesOfStationsPartIII §2.7). A *dock* on q is a shell on q with a mooring of its plates; station(d) is the station (RestrictionToSynchronizedIntervals §4.12(c)) formed by that factory with the anchorage and the grid action; its parameters are q.

(b) Prove: for every station z with parameters q there is a dock d on q with station(d) = z.

(c) An *archive* is a filing f with a dock on params(f); main(a) is the station of its dock, and carries its pages, its price page and the compactness of its cold category (RestrictionToSynchronizedIntervals §4.12(c)). Prove that the scale G = SlackS_600000000 of the camp is a pocket scale (RestrictionToSynchronizedIntervals §4.12(a): 1 ≺_(v(G)) log H), and that for scales g < G the views of the cold category of main(a) at g have box stock (RestrictionToSynchronizedIntervals §4.12(c)).

Route (T1).
- (a), (b) A station is, field by field, a motor, a plain liner, a printing, pages, unit = 1, the bound on the rate, the price page, an anchorage and a grid action (RestrictionToSynchronizedIntervals §4.12(c); RestrictionSpacesOfStationsPartII §3.16(a)); for parameters equal to q these are a shell and a mooring, and the dock so formed has station(d) = z by definition.
- (c) v(G) is equivalent to Slack_600000000 (HyperfiniteLengthCategoriesPartII §5.14(d)); exp L₀ ≤ H gives L₀ ≤ log H, and 1 ≺_(Slack_600000000) L₀ (C3), so log H exceeds every standard power of v(G). The other claims are those of stations (RestrictionToSynchronizedIntervals §4.12(c)), at g < G.

*Needs:* §§3.9 and 3.10; RestrictionToSynchronizedIntervals §4.12; RestrictionSpacesOfStationsPartII §§1.4, 2.7, 3.13 and 3.16; RestrictionSpacesOfStationsPartIII §2.7; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartII 5.14.

Locators: OAI26lib RC/Archive/Record.lean (Shell, Shell.plates, Moor, Dock, Dock.station, Dock.ofStation; Archive, main, the instances of pages, price page and compactness; the pocket instance of the camp's G; the box stock instance below G).

*Status:* definitions; (b), (c) T1.

**Checks.**
- *A scale below the horizon that is not a pocket.* L₀ is below the horizon (H ≥ exp L₀ exceeds every standard power of L₀), but log H ≤ L₀ + 1 for H ≤ exp L₀ + 1 (HyperfiniteLengthCategoriesPartII §5.14(c)), so 1 ≺_(L₀) log H fails and of(L₀), the scale of L₀ (HyperfiniteLengthCategoriesPartII §1.2(b)), is not a pocket scale; the camp's G sits far below it.
- *The dock is determined by its station.* The fields of station(d) are those of d, so docks on q and stations with parameters q correspond one to one; (b) is the surjectivity.

### Examples

- The field ℚ(i) with s = {2} in the root-discriminant bound (3.8, Checks); the menu's standard primes 2, 3, 5, ….
- An archive: a filing with a dock on its parameters, whose station has the camp's pocket scale G.

### Dependencies

3.8 needs 1.3; EllipticCurveEnvironments §§4.12 and 4.13; RestrictionSpacesOfStations §§1.4 and 1.5; RestrictionSpacesOfStationsPartIII §0.14; LocalDifferentsThroughEmbeddings 3.8; ExplicitNumberFields §0.7; HyperfiniteLengthCategories 2.5; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14. Its Checks and its description of the class PlaceAPI also use LocalDifferentsThroughEmbeddings 3.7. 3.9 needs 1.2; 1.3; 1.5; 2.7; 3.8; RestrictionSpacesOfStations §§1.5, 1.6 and 1.7; EllipticCurveEnvironments §4.12; InterpolationAtRetainedPlacesPartII §1.1; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 5.14. 3.10 needs 1.2; 1.5; 3.8; 3.9; RestrictionSpacesOfStations §1.7; EllipticCurveEnvironments §4.13; RankAndOrderOfVanishing §4.1; HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartII 5.14. Its Checks also use RestrictionSpacesOfStations §1.4. 3.11 needs 3.9; 3.10; RestrictionToSynchronizedIntervals §4.12; RestrictionSpacesOfStationsPartII §§1.4, 2.7, 3.13 and 3.16; RestrictionSpacesOfStationsPartIII §2.7; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartII 5.14.

## Layer 4: Joint ranks of restriction rays, the stage of a filing and the statement of the arrangement

The history of a trial asks a rolling family to pass a scan of joint ranks of restriction rays; the stage of a filing joins filings to the soundstages of the interpolation family; and the statement of the arrangement quantifies over filings, concerts and docks.

### 4.12 Fluency and the sound scan

(a) For plates z (plain or not), a slot s, an internal prime p, a slot t and a local family A at p (RestrictionSpacesOfStationsPartII §1.2(a)): ray(s, p, t, A) = resY(s, t, p, canon)∘fly(s, p, canon, canon, A) : Y(s, p, canon) → Y(t, p, canon) (RestrictionSpacesOfStationsPartII §§1.6 and 2.7). For an internal type I of the lowest universe, small at the scale G of z (HyperfiniteLengthCategoriesPartII §2.7(d)), and families t : I → slots and A : I → local families at p: fluency(z, s, p, t, A) ∈ R_G is the rank (HyperfiniteLengthCategoriesPartIII §3.12(b)) of the map Π_i ray(s, p, t_i, A_i) : Y(s, p, canon) → Π_i Y(t_i, p, canon) (HyperfiniteLengthCategoriesPartIII §4.15(c)). Prove that ray is legal in all its arguments.

(b) Let z be plain plates with Rooted(z) and r a rolling family for z (RestrictionSpacesOfStationsPartIII §§2.12(b) and 2.13(a)). r *passes the sound scan* if for every span b of z (RestrictionSpacesOfStationsPartIII §2.12(d)) there are spans c, d of z with unit(z) = amount(b) + amount(c) + amount(d) such that, for every slot s live for z and live for the rebased sheets of b (RestrictionSpacesOfStationsPartII §1.1; RestrictionSpacesOfStationsPartIII §2.12(e)), every p in the menu of the parameters of z, every internal type I of the lowest universe small at G, and all legal t : I → slots and A : I → local families at p with t_i ≤ s, Flies(s, p, canon, canon, A_i) for z, and Flies(s, p, canon, canon, A_i) for trial(r, e) for every span e and every i:

    fluency(trial(r, b), s, p, t, A) + fluency(trial(r, c), s, p, t, A) + fluency(trial(r, d), s, p, t, A) ≤ fluency(z, s, p, t, A).

Each trial(r, e) has the scale G of z (RestrictionSpacesOfStationsPartIII §2.12(e)), so I is small for it.

Route. Definitions; ray is a map as the composite of the maps resY and fly, its graph the composite relation (HyperfiniteLengthCategoriesPartIII §3.12(a)), and it is legal in all its arguments as a composite of legal maps (HyperfiniteLengthCategories §§4.9 and 4.11; the operations of a printing are legal, RestrictionSpacesOfStationsPartII §2.7). RestrictionToSynchronizedIntervalsPartVIII proves that every rooted z has a rolling family that is sound (RestrictionSpacesOfStationsPartIII §2.13(b)) and passes the sound scan.

*Needs:* RestrictionSpacesOfStations §§1.5, 1.6 and 1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6 and 2.7; RestrictionSpacesOfStationsPartIII §§2.12 and 2.13; HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.11.

Locators: OAI26lib ER/Down/Fluency.lean (rayCanon, legal_rayCanon, fluency) and ER/Down/SoundScan.lean (SoundScan).

*Status:* definitions.

**Checks.**
- *The empty index.* For I empty, Π_i Y(t_i, p, canon) is the product over the empty index, the zero object (HyperfiniteLengthCategoriesPartIII §4.15, Checks), so every fluency is 0 and the inequality of (b) reads 0 ≤ 0; the scan has content only at nonempty I.
- *A joint rank, not a sum of ranks.* In the model of vector spaces over a field k, take I with two points: if both rays are the identity k → k, the product map k → k² is x ↦ (x, x), of rank 1, while the ranks of the two rays add up to 2; if the rays are the two coordinate projections k² → k, the product map is the identity of k², of rank 2. Fluency, the rank of the product map, gives 1 and 2; a definition by the sum of the ranks of the rays would give 2 in both cases.

### 4.13 The stage of a filing

Let z be a filing (3.10) with 10^12 ≤ K0. stage(z) is the soundstage (InterpolationAtRetainedPlacesPartII §1.1(b)) with field k = field(E), the kit of the staff, K0, n = QN_1000000000, bar = v(QS_300000000), lanes the lanes of z, primes the camp's menu and q = ★ℓ. Prove that its stage limits hold: the total complexity of k (3.8(a)); 10^12 ≤ K0 ≼ 1; bar = v(R) and n = QN_1000000000 by definition; |lanes|ₕ ≤ Cloud_640000000 (3.10(c)); q in the menu; the menu light at QS_200000000; num(p) ≤ Q_100000000 on the menu (3.9(a)); and the fits of params(z) (3.10(b)). Prove that finish(stage(z)) = params(z).

Route (T1). The fields are those listed. finish (InterpolationAtRetainedPlacesPartII §1.1(c)) is params(floorG, ceilG, false) = params(SlackS_600000000, EjS_54, false), with h = QS_400000000, r = QS_300000000, u = QS_200000000 and T = QN_700000000; these are the camp's settings at (E, lanes) (3.9(a)) with the ambient data and the fits of z, so the equality holds by definition.

*Needs:* §§3.8, 3.9 and 3.10; InterpolationAtRetainedPlacesPartII §1.1; RestrictionSpacesOfStations §1.7; HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 5.14.

Locators: OAI26lib ER/Down/Stage.lean (stage, finish_stage, the latter by definitional equality).

*Status:* definition; T1.

**Checks.**
- *The bound on K0 is needed.* A filing with K0 = 1 has no stage: the stage limits ask 10^12 ≤ K0.
- *The bar.* bar = v(QS_300000000) is the value of the camp's r, so the settings of finish carry bar = v(r), as the camp's settings do (3.9(a)).

### 4.14 The history of a trial and the statement of the arrangement

(a) A plain trial y (RestrictionSpacesOfStationsPartII §3.16(a)) *has a history* if there are: plain plates z with Rooted(z); a rolling family r for z; a span b of z; a scope s on the parameters of trial(r, b) (RestrictionToSynchronizedIntervals §5.15(a): a scale L_s with h < L_s ≤ G); kit parts κ on the coarsened parameters drop(s) (RestrictionToSynchronizedIntervals §5.15(a)); a render of the plates of trial(r, b) by κ at s (RestrictionToSynchronizedIntervals §5.15(c)); and pages of the plain plates out(κ) formed by κ, such that y is out(κ) with these pages, Gauges(z) (RestrictionSpacesOfStationsPartII §4.18(c)), r passes the sound scan (4.12(b)), the logarithm of the internal cardinality of the lanes of z is moderate at L_s, and the lanes of z form a testable type.

(b) *The statement of the arrangement.* There is a real k ≥ 10^12 such that for every filing z (3.10) with K0 = ★k and every concert p (ExtractionOfGaussianFlags §2.9(b)) there is a dock d on params(z) (3.11(a)) such that station(d) has an album for p (RestrictionToSynchronizedIntervals §6.18) and the trial underlying station(d) has a history. The order of the quantifiers is ∃k ∀z ∀p ∃d: one constant serves all filings and concerts, and the dock depends on both.

Route. Definitions. RestrictionToSynchronizedIntervalsPartVIII proves (b) from five hypotheses; a dock is a station on the given parameters (3.11(b)).

*Needs:* §§3.10, 3.11 and 4.12; RestrictionToSynchronizedIntervals §§5.15 and 6.18; RestrictionSpacesOfStationsPartII §§3.16 and 4.18; RestrictionSpacesOfStationsPartIII §§2.12 and 2.13; ExtractionOfGaussianFlags §2.9; HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.2.

Locators: OAI26lib ER/Desk/History.lean (History) and ER/Desk/Result.lean (Arranges). The proof of (b) is located only, in ER/Desk/Finale.lean (arranges).

*Status:* definitions.

**Checks.**
- *One constant for all filings.* Filings with K0 = ★k′ for k′ ≠ k are not covered by (b), and a filing with K0 < 10^12 never is, since k ≥ 10^12; the weaker reading ∀z ∃k would let k depend on the filing, and is not the statement.
- *The dock depends on the concert.* (b) does not ask one dock for all concerts p; the order ∀p ∃d lets the album, and with it the dock, change with p (Relation to the manuscript, item 5).

### Examples

- The stage of a filing with K0 = ★10^12, whose finished parameters are the filing's parameters.
- A trial with a history: the out-plates of a render of the trial of a rolling family at a span, with their pages.

### Dependencies

4.12 needs RestrictionSpacesOfStations §§1.5, 1.6 and 1.7; RestrictionSpacesOfStationsPartII §§1.1, 1.2, 1.6 and 2.7; RestrictionSpacesOfStationsPartIII §§2.12 and 2.13; HyperfiniteLengthCategoriesPartIII 3.12 and HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartII 2.6 and HyperfiniteLengthCategoriesPartII 2.7; and HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.11. 4.13 needs 3.8; 3.9; 3.10; InterpolationAtRetainedPlacesPartII §1.1; RestrictionSpacesOfStations §1.7; and HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 4.12 and HyperfiniteLengthCategoriesPartII 5.14. 4.14 needs 3.10; 3.11; 4.12; RestrictionToSynchronizedIntervals §§5.15 and 6.18; RestrictionSpacesOfStationsPartII §§3.16 and 4.18; RestrictionSpacesOfStationsPartIII §§2.12 and 2.13; ExtractionOfGaussianFlags §2.9; HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.8; and HyperfiniteLengthCategoriesPartII 1.2.

## Relation to the manuscript

The family cites this as its §15, by item. M1 is the manuscript OAI26BSD, cited by printed number and page. Each item compares; none is a statement of this roadmap.

1. The manuscript's Definition 3.63 "Ray certificate on a lane" (p. 87) indexes the flags of a certificate by vectors and by lists of working packets; every packet in such a list carries one further bit, its inert bit, which stays fixed while permutations of the packet alphabet act packet by packet. The reel of 1.4 is such a list: Slack_690000000 packets on Button, each with an extra bit, permuted through the block action and relay, with sizes of its own.
2. The manuscript's Theorem 3.80 "Final restriction theorem" (p. 102) gives one system with the two-sided hypotheses, the matching of its Theorem 3.65 (p. 88) and the condition Q of its Theorem 3.75 (p. 96). Its statement has no counterpart of the sound scan (4.12(b)); its proof passes from the system of Theorem 3.65 through the path theorem to a final system, while the history (4.14(a)) records as data a rooted raw trial, its rebased trial at a span, and a render.
3. The hypotheses of the manuscript's Theorem 3.82 "Restrictions and optimization in one system" (p. 107) are of three kinds: scales P, s, F in the range of its Theorem 3.65 (p. 88), at which the logarithms of n and of [K : ℚ], the costs of both bases and the logarithmic root discriminant are moderate at P; the data of its Proposition 3.43 (p. 63), whose tensor functionals come from a theorem it cites; and, within its range (3.9), the guarantees of selection of its Theorem 3.26 (p. 46). 4.14(b) has no hypothesis: it ranges over all filings with K0 = ★k and all concerts, the field bounds entering as fields of the staff (3.8(b)) and through 3.8(a).
4. What the manuscript's Theorem 3.82 concludes is everything its Theorem 3.80 concludes, now for a single system: bounds on degrees from above and below, a bound on the dyadic index, cuts matched with computations, and the rules Q for rewards. 4.14(b) concludes, for each filing and concert, a station on the filing's parameters, whose pages are the collection's form of the manuscript's hypotheses on systems (RestrictionSpacesOfStationsPartII §3.16), an album (the matching of its Definition 3.64 (p. 87) on one lane of the unit section) and a history.
5. In the manuscript's Theorem 3.82 one system serves; in 4.14(b) the dock depends on the concert.
6. The reward rules Q and the optimisation of degrees occur in 4.14 only as the render of the history; the rendering contract (RestrictionToSynchronizedIntervals §6.17) is a hypothesis of the arrangement's proof in RestrictionToSynchronizedIntervalsPartVIII, and is proved outside this roadmap (the collection's term for it is ER/Desk/Premium.lean, luxury).
7. The manuscript's Theorem 3.82 works at P, s, F (its proof takes G = e_.2 in Theorem 3.75) and, for the elliptic data of its §3.3.1 (p. 31), at P = P₀, s = s₀, F = F₀, N = N₀. 4.14(b) works at the camp's scales (3.9(a)), with at most Cloud_640000000 lanes (3.10(c)) and the station field of the job at depth J^8 (3.8(a)).
8. A filing carries P(1/2) and a type Spect of even internal cardinality, and one standard K0 ≥ 10^12 serves all filings; the manuscript's Theorem 3.82 takes none of these.

## Downstream consumers

- RestrictionToSynchronizedIntervalsPartVIII proves the arrangement 4.14(b). Its routes use the square root of −1 in the internal station field (3.8(a)), filings and docks (3.10, 3.11(a)), the pocket of the camp (3.11(c)), the sound scan (4.12(b)) and the stage (4.13); it proves that every rooted plate has a sound rolling family passing the sound scan, and its comparison with the manuscript refers to items 3–8 of the Relation to the manuscript.
- RestrictionToSynchronizedIntervalsPartVII uses ray and fluency (4.12(a)) and proves the sound scan for its rolling family.
- Through RestrictionToSynchronizedIntervalsPartVIII, the end goals named in the Summary.

## Scope and ownership

This roadmap owns, as the source collection's objects behind the statement of the arrangement: internal residue rings, grids and matrices (1.1); the fixed sizes of the lane layout and their gaps (1.2); the rack, the master grid, the deck and the tiles (1.3); packets, the radio with its block action, and cells (1.4); their information bounds (1.5); payloads (2.6) and the paints, moves and actors acting on cells (2.7); the station field of an environment with its staff, with the clauses on discriminants and staffs under PlaceAPI, under (I) and (R), and with these discharged (3.8); the camp, the high slot and the lane layout (3.9); filings (3.10); docks and archives (3.11); fluency and the sound scan (4.12); the stage of a filing (4.13); and the history of a trial and the statement of the arrangement (4.14).

What it takes from others is named in each section: the framework of internal types, transfer, legality, testable types, scales, the fixed scale sequences, rank and hyperfinite products, packets and lanes (HyperfiniteLengthCategories and its Parts II, III and VI); station fields, kits, Calibrates, slots and station parameters (RestrictionSpacesOfStations); live slots, local families, motors, printings, plates, pages, trials, factories and the gauge law (RestrictionSpacesOfStationsPartII); the inertia criterion at an embedding, grid actions, rooted plates, spans, rebased sheets and rolling families (RestrictionSpacesOfStationsPartIII); grids, bases, environments, jobs and their station fields (EllipticCurveEnvironments); stations, anchorages, pocket scales, scopes, kit parts, renders and albums (RestrictionToSynchronizedIntervals); soundstages and finish (InterpolationAtRetainedPlacesPartII); concerts (ExtractionOfGaussianFlags); the effective prime count (RankAndOrderOfVanishing); Serre's discriminant bound (ExplicitNumberFields); the class of place data PlaceAPI, a hypothesis of 3.8(c)–(e) (LocalDifferentsThroughEmbeddings); and the wreath product in the coordinates of self-similar groups (ArithmeticDynamics).

Already in the libraries, and cited rather than stated: the block triangular inverse and product (Mathlib `Matrix.fromBlocksZero₂₁Invertible`, `Matrix.invOf_fromBlocks_zero₂₁_eq`, `Matrix.fromBlocks_multiply`), semidirect products (Mathlib `SemidirectProduct`), permutations along an embedding (Mathlib `Equiv.Perm.viaEmbeddingHom`), shears (Mathlib `Equiv.prodShear`), the wreath product with its imprimitive action (Tau Ceti `TauCeti.WreathProduct`, `TauCeti.WreathProduct.imprimitiveToPerm`), the payloads of one-point index types as the mirabolic subgroup of GL₂(R) (Tau Ceti `TauCeti.GL2Mirabolic.affineGroupMulEquiv`), those of I = Fin n and a one-point K as the invertible matrices of size n + 1 whose last row is standard (Tau Ceti `TauCeti.leftCornerGL` with its product, inverse, injectivity and range), the image of 2.6(c) as a subgroup (Tau Ceti `TauCeti.columnRowFixingSubgroup`), the invertible upper left block of a matrix with lower blocks 0 and 1 (Tau Ceti `Matrix.GeneralLinearGroup.toBlocks₁₁GL`, `Matrix.GeneralLinearGroup.eq_fromBlocksGL_mul_upperBlockGL`) and the transposed family [g, 0; u, 1] for all finite index types (Tau Ceti `TauCeti.affineGroup`); 2.6(c) is the upper form for all finite I and K, as an injective homomorphism from Mathlib's semidirect product, and the first exponential gap of 1.2(a) (HyperfiniteLengthCategoriesPartII §5.14(a)). The root-discriminant bound (R) for Galois number fields is Serre's bound read at the base ℚ, which ExplicitNumberFields §0.7 states: it is cited, not stated here, and the route of 3.8(c′)–(e′) carries the specialisation.

This roadmap does not prove the arrangement: RestrictionToSynchronizedIntervalsPartVIII proves 4.14(b) from five hypotheses, the flux theorem of VerticalFluxReductionPartII §1.3(b) (proved in VerticalFluxReductionPartIII §4.18 from the hypotheses stated there), the stackable test of ExtractionOfGaussianFlags §2.9(e) (proved in ExtractionOfGaussianFlags §3.14(e)), the rendering contract of RestrictionToSynchronizedIntervals §6.17 (proved outside this roadmap; the collection's term is ER/Desk/Premium.lean, luxury), soundness of the rolling (RestrictionToSynchronizedIntervalsPartVIII), and delivery (InterpolationAtRetainedPlacesPartIII §3.11(f), proved from hypotheses in InterpolationAtRetainedPlacesPartV §5.27). Nor does it prove Calibrates, which 3.8(e), (i) and (e′) take as a hypothesis; a filing carries its staff as a field. The class PlaceAPI of nine statements on places of number fields, the hypothesis of 3.8(c)–(e), is the class of place data of LocalDifferentsThroughEmbeddings §3.8(b), which states it in full and proves it (LocalDifferentsThroughEmbeddings §3.8(g)); this roadmap does not state its seven other statements: 3.8(c)–(e) take the class as their hypothesis and use of it only (I) and (R), 3.8(g)–(i) take those two statements alone, and 3.8(c′)–(e′) need neither.

## Exact supplier contracts

### From Mathlib

`ZMod`, `ZMod.val`, `ZMod.card`, `Matrix`, `Matrix.det`, `Matrix.inv`, `Matrix.transpose`, `dotProduct`, `Matrix.mulVec`, `Pi.single`, `Matrix.GeneralLinearGroup`, `Units.val` (1.1); `Real.exp_log`, `Real.log_exp` (1.2); `Nat.clog` (1.3); `Equiv.Perm.viaEmbeddingHom`, `Equiv.Perm.viaEmbedding_apply`, `Function.Embedding.nonempty_of_card_le`, `Nat.card` (1.4); `Nat.card_prod`, `Nat.card_fun`, `Real.log_mul`, `Real.log_pow` (1.5); `Matrix.fromBlocks`, `Matrix.fromBlocks_multiply`, `Matrix.fromBlocks_one`, `Matrix.fromBlocks_inj`, `Matrix.fromBlocksZero₂₁Invertible`, `Matrix.invOf_fromBlocks_zero₂₁_eq` (for a commutative ring; the inverse there is fromBlocks(A⁻¹, −A⁻¹BD⁻¹, 0, D⁻¹), the formula of 2.6(a)), `SemidirectProduct` (with the product (n, g)·(n′, g′) = (n·φ_g(n′), gg′)), `Multiplicative`, `MulAut` (2.6); `Equiv.prodShear`, `Finset.sum_comm`, `MulAction.compHom` (2.7); `NumberField.discr`, `NumberField.not_dvd_discr_iff_isUnramifiedIn` (p ∤ disc K exactly when (p) is unramified in the ring of integers), `IsGalois`, `Module.finrank`, `NumberField.IsTotallyComplex`, `IsAlgClosed.lift`, `PadicComplex` (3.8); `NumberField.Embeddings.card` (the number of ring maps K → ℂ is [K : ℚ]), `Nat.Prime`, `Nat.floor`, `Nat.ceil`, `Real.exp_le_exp` (3.9); `RiemannHypothesis` (named in 3.10).

### From Tau Ceti

`TauCeti.WreathProduct` (the semidirect product (T → M) ⋊ Perm T along `mulAutArrow`), `TauCeti.PermutationWreathProduct.mul_left` ((a·b)(x) = a(x)·b(a.right⁻¹ • x)), `TauCeti.PermutationWreathProduct.inv_left`, `TauCeti.WreathProduct.imprimitiveToPerm` and `TauCeti.WreathProduct.imprimitiveToPerm_apply` (the imprimitive action on ι × Λ for an action of the base group on Λ, sending (i, x) to (q i, a(q i)·x)), all in `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean` (2.7). `TauCeti.GL2Mirabolic.affineGroupMulEquiv` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Mirabolic.lean` (over every ring R, the isomorphism from R ⋊ Rˣ, units acting by left multiplication, onto the matrices [a, b; 0, 1] of GL₂(R) with a a unit, sending (b, a) to [a, b; 0, 1]), compared with 2.6(c). Also compared with 2.6, all over a ring unless said otherwise: `TauCeti.leftCornerGL`, `TauCeti.leftCornerGL_mul_leftCornerGL`, `TauCeti.leftCornerGL_inv`, `TauCeti.leftCornerGL_inj` and `TauCeti.range_uncurry_leftCornerGL` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Corner.lean` (for a ∈ GL(Fin n, A) and a column y, the matrix L(a, y) = [a, y; 0, 1] of size n + 1, with L(a, y)·L(b, z) = L(ab, a·z + y), L(a, y)⁻¹ = L(a⁻¹, −a⁻¹y), injectivity in (a, y), and range the invertible matrices whose last row is the last standard row); `TauCeti.columnRowFixingSubgroup` and `TauCeti.mem_columnRowFixingSubgroup_iff` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ColumnRowFixing.lean` (over a semiring, the subgroup of GL(ι, R) fixing the standard columns indexed by P and the standard rows indexed by Q; with P empty and Q the indices of K in I ⊔ K, the image in 2.6(c)); `TauCeti.fromBlocksGL`, `Matrix.upperBlockGL`, `Matrix.GeneralLinearGroup.toBlocks₁₁GL` and `Matrix.GeneralLinearGroup.eq_fromBlocksGL_mul_upperBlockGL` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Elementary.lean` (for finite m, k, the block diagonal homomorphism GL(m) × GL(k) → GL(m ⊔ k), the matrices [1, X; 0, 1], the invertible upper left block of a g ∈ GL(m ⊔ k) with lower left block 0 and lower right block 1, over a semiring, and the factorisation of such a g as fromBlocksGL(that block, 1) times upperBlockGL(its inverse times the upper right block)); `TauCeti.affineGroup`, `TauCeti.mem_affineGroup_iff`, `TauCeti.affineInclusion`, `TauCeti.affineProjection`, `TauCeti.affineTranslation` and `TauCeti.ker_affineProjection` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Affine.lean` (for finite n, m, the subgroup of GL(n ⊔ m, R) of the matrices [g, 0; u, 1], with the inclusion of GL(n, R), the projection onto it, the embedding of the m × n matrices and its image as the kernel of the projection); `TauCeti.blockUpperGL` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperTriangular/Block/Basic.lean` (over a commutative ring, [a, M; 0, b] in GL(m ⊔ n)).

### From TauCetiRoadmap.HyperfiniteLengthCategories

§§2.4 and 2.5 (internal types, transfer and the quotation ★ with named parameters), §3.6 (internal maps and products, finiteness, |A|ₕ, [n]), §3.7 (hyper arithmetic, hlog and exp, index data and internal vectors), §3.8 (testable types, closed under products), §§4.9 and 4.11 (legality and its closure rules).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

§1.1 (the relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws), §1.2 (the horizon, scales, values, moderate and tiny elements, closure of moderate elements under natural powers, testability by internal cardinality), §2.6 (the residue field R_G at a scale G, the ordered field in which fluency takes its values, with its value map val : R_G → ℝˢ), §2.7 (small types), §4.12 (light sets), §5.14 (the sequences Q_i, QN_i, QS_i, Slack_i, SlackN_i, SlackS_i, Cloud_i, Ej_j, EjS_j, the horizon formula, the exponential gaps and internal permutations).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

§3.12 (maps and their composites, images and the rank of a map) and §4.15 (hyperfinite products and the product map Πf).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartVI

§4.13(e) (bits, packets on a type, lanes and relay).

### From TauCetiRoadmap.RestrictionSpacesOfStations

§1.4 (kits and Calibrates), §1.5 (internal station fields with kits, kitCost, dg, rd, Ram, Arch; internal primes with num and log), §1.6 (stamps and slots, Good), §1.7 (roofs, ambient data, settings, fits and station parameters).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartII

§1.1 (live slots), §1.2 (local families at a prime), §1.4 (motors, chassis, liners and sheets), §1.6 (the lattice mode canon), §2.7 (printings, plates, resY, fly and Flies), §3.13 (PricePage), §3.16 (pages, trials and factories), §4.18 (the gauge law Gauges).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

§0.14 (the inertia criterion at an embedding into ℂ_p, (a)(iii), for Galois number fields), §2.7 (grid actions), §2.12 (rooted plates, spans, amounts and rebased sheets), §2.13 (rolling families and trial(r, b)).

### From TauCetiRoadmap.EllipticCurveEnvironments

§1.1 (the grids G_n ⊂ T² with #G_n = n², and the point [(1/n, 0)] of order exactly n), §4.12 (bases: the auxiliary prime ℓ ≥ 11, the bad primes 𝔅 with p ≤ C, the constant C), §4.13 (adequate fields, environments, jobs, S_k, unramified primes in the collection's sense, total complexity and the square root of −1).

### From TauCetiRoadmap.RestrictionToSynchronizedIntervals

§4.12 (pocket scales, 1 ≺_(v(G)) log H, in (a); anchorages and stations, factories with an anchorage and a grid action on their sheets, in (c), with the consequences stated there: the scale of a station is a pocket scale, its cold category has full stock, and for every scale g < G the views of the cold category at g have box stock), §5.15 (scopes of station parameters, scales L with h < L ≤ G, the coarsened parameters drop(L), kit parts and out in (a); renders of plates that are not plain in (c)), §6.18 (albums of a station for a concert). §6.17 (the rendering contract) is named in the Relation to the manuscript and in Scope and ownership only, as a hypothesis of the proof of the arrangement in RestrictionToSynchronizedIntervalsPartVIII.

### From TauCetiRoadmap.InterpolationAtRetainedPlacesPartII

§1.1 (the constants U, R, H, floorG, ceilG; stage data, StageLimits, soundstages, params and finish).

### From TauCetiRoadmap.ExtractionOfGaussianFlags

§2.9(b) (concerts).

### From TauCetiRoadmap.RankAndOrderOfVanishing

§4.1 (the statement P(σ), read at σ = 1/2, carried by a filing as data).

### From TauCetiRoadmap.ExplicitNumberFields

§0.7 (Serre's bound for relative discriminants of Galois extensions, in root-discriminant form; read at the base ℚ, where it gives the root-discriminant bound (R), in the route of 3.8(c′)–(e′)).

### From TauCetiRoadmap.LocalDifferentsThroughEmbeddings

§3.8(b) (the class of place data PlaceAPI, the conjunction of nine statements on the places of number fields, whose second statement is the inertia criterion (I) and whose eighth is the root-discriminant bound (R), Unram(K, p) being p ∤ disc K; the hypothesis of 3.8(c)–(e)), and §3.7(a) (divisors, realised at the finite places, named in the Checks of 3.8).

### From TauCetiRoadmap.ArithmeticDynamics

§5.36 (the convention of `TauCeti.WreathProduct`, components indexed by the letters they lead to) and §5.36c (the isomorphism (σ, (a_x)) ↦ ((a_(σ⁻¹(y)))_y, σ) from the pairs with product (στ, (a_(τ(x))·b_x)) onto `TauCeti.WreathProduct`).

## References

- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0 (machine-written, not refereed): §3.3.1 (p. 31), Theorem 3.26 (p. 46), Proposition 3.43 (p. 63), §3.7 (p. 86), Definitions 3.63 and 3.64 (p. 87), Theorem 3.65 (p. 88), Theorem 3.75 (p. 96), Theorem 3.80 (p. 102), Theorem 3.82 (p. 107).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (machine-written, unrefereed): the files named on the Locator lines.
- [Serre1981] J.-P. Serre, *Quelques applications du théorème de densité de Chebotarev*, Publications Mathématiques de l'IHÉS 54 (1981), 123–201: §1.3, Proposition 5 (p. 129), and §1.4, Proposition 6 (p. 130).
