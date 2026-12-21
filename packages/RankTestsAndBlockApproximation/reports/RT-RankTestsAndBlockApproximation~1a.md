<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7908870323 -->
Red team round 1 pass a (claude) of a3b9097

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (OAI26lib, OAI26TCD), none shared beyond what the mathematics forces; largest share OAI26lib, 36 of 36 locator lines (OAI26TCD has 12 printed locators, all in the comparison paragraph); contents compared with OAI26lib: independent (its four folders MatrixTuples, Rectangles, Decoding, Compression do not map one to one onto the eight layers: Layers 1–3 draw on MatrixTuples and Decoding/Gang, Layer 6 on Rectangles/Recipe and Decoding/Letters, and 1.5, 1.6 and 8.3 have no counterpart; the order is forced by the needs lines 3.2→3.3→3.5→6.1→6.2→6.3→7.3→8.7).

**Research link:** The exclusions of 7.3 and 8.7 are the rank-test step in the route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic* (unrefereed preprint), whose Theorem 2.7 has another form, and of the formal library openai/math; this rests on the README's comparison paragraph and on OAI26TCD Section 2, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the unrefereed openai/math library (lean/OAI at commit 25d68c0, read), which carries tuples, approximability, recipes, testers and detectors; the characteristic-0 and base-change forms are derived here from those. Field: linear algebra, mathematics. No cited author is the pull request's author. Lowest rung: matrix rank in Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding (P1 or P2). Four small corrections and two format notes, none blocking. Every route of Layers 1–8 was recomputed with its constants; every supplier citation was opened at the supplier's head; every library declaration was opened at the pin; all 36 locator lines were checked against the library's text and the manuscript's printed numbers.

Source independence: 12 passages compared with 2 sources (OAI26lib, OAI26TCD), none shared beyond what the mathematics forces; largest share OAI26lib, 36 of 36 locator lines (OAI26TCD has 12 printed locators, all in the comparison paragraph); contents compared with OAI26lib: independent (its four folders MatrixTuples, Rectangles, Decoding, Compression do not map one to one onto the eight layers: Layers 1–3 draw on MatrixTuples and Decoding/Gang, Layer 6 on Rectangles/Recipe and Decoding/Letters, and 1.5, 1.6 and 8.3 have no counterpart; the order is forced by the needs lines 3.2→3.3→3.5→6.1→6.2→6.3→7.3→8.7).

Research link: The exclusions of 7.3 and 8.7 are the rank-test step in the route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic* (unrefereed preprint), whose Theorem 2.7 has another form, and of the formal library openai/math; this rests on the README's comparison paragraph and on OAI26TCD Section 2, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the unrefereed openai/math library (lean/OAI at commit 25d68c0, read), which carries tuples, approximability, recipes, testers and detectors; the characteristic-0 and base-change forms are derived here from those. Field: linear algebra, mathematics. No cited author is the pull request's author. Lowest rung: matrix rank in Mathlib.

## C01 — The price input also enters 6.1(d), which "How to read the build" leaves out

A reader who takes the sentence "The price input enters only in Layers 4–5 and 6.2(a)" (How to read the build, line 16) at its word will look for a price-free proof of 6.1(d). There is none: the statement of 6.1(d) is an excess bound on every strip (line 548), a strip contains a price system (5.1, line 440), and its route uses 5.2 and the curve form of 4.4. The needs line of 6.1 says so itself (4.4, 5.1, 5.2). The smallest change: "enters only in Layers 4–5, 6.1(d) and 6.2(a)".

## C02 — QuiverRepresentations names the arrow extension in its list of Tau Ceti suppliers, not in its §4.1

In Scope and ownership (line 903) the README says that QuiverRepresentations §4.1 cites `TauCeti.QuiverRep.arrowExtension` and `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends`. On main, §4.1 of `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md` ("Projective resolutions and native Ext") names neither; both are named once, in that roadmap's `### From Tau Ceti` list under its supplier contracts. A reader sent to §4.1 finds nothing. Replace "QuiverRepresentations §4.1 cites them" by "QuiverRepresentations lists them among its Tau Ceti suppliers"; the rest of the sentence (it states no degenerations) is right: I found no "degenerat" in that README.

## C03 — The reason given for not restating 6.1(d) in Lean does not apply to it

The Formal statements paragraph (line 30) and the module docstring of `Suggested.lean` (lines 42–46) say that the costs of Layers 4–5 and the excess bound of 6.1(d) are not restated because the layouts of 4.2 put several registers at one site, which needs a grouping of legs neither library has. For 5.4 and 6.1(d) this is not so: their costs are taken from zone(r) to zone(l), whose four registers sit at the four points (r, a), (r, b), (l, a), (l, b), which 5.1 proves distinct, one register at each. Only 5.2(vi), the general layouts of 4.2 and the route of 5.2(ii) put two registers at one point. Since 5.4 and 6.1(d) are steps and not headline theorems, nothing has to be added to the Lean file; the sentence would be true if it said that these two are steps towards 6.2(a) (and that the general costs of 4.2–4.3 need the grouping).

## C04 — The library's class Coding.Theorem is the conclusion of 8.7(b) only for algebraically closed fields of prime characteristic

Conventions, "Reading the library" (line 28) says "its class Coding.Theorem is the conclusion of 8.7(b)", and Downstream consumers (line 894) repeats it. The class (OAI26lib, Theorem.lean, lines 130–139) quantifies over every algebraically closed field of prime characteristic at once, takes I nonempty, and lets n depend on the test D. So it is the conclusion of 8.7(b) asserted for all such fields, not for one field k. Add "for every algebraically closed field of prime characteristic" in the Conventions sentence; the Downstream bullet's second sentence already says what is needed in prime characteristic.

## N01 — Bare section numbers of another roadmap that coincide with this roadmap's own

Conventions, "Prices" (line 26) cites "SpectralPointsOfPlacedTensors (Conventions, 1.2, 1.3, 4.1, 5.1)"; this roadmap has sections 1.2, 1.3, 4.1 and 5.1 of its own. Write "SpectralPointsOfPlacedTensors, Conventions and §§1.2, 1.3, 4.1 and 5.1". The same bare form stands in six docstrings of `Suggested.lean` ("SpectralPointsOfPlacedTensors 1.2", "… 1.1", "… 4.1", "… 5.1", "ArithmeticTensorPricesPartII 9.3(b)"). The needs lines and Dependencies paragraphs all carry the sign.

## N02 — Two Checks cite a section their needs line does not list

The second Check of 4.1 uses SpectralPointsOfPlacedTensors §5.3 (its Checks), and the third Check of 5.3 cites ElementarySubgroupsOfChevalleyGroups §0.3. Both citations hold (below); neither is a dependency of the statement. A word "(Check only)" beside each would say so.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes, at the head 811058e of its open pull request | yes | label law H(Δ_S(q)) = δ(S)·log₂ q, diameter and tree bounds, price 0 at one party |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | price systems on a pseudometric space; "the laws of 4.3 and 4.4 hold for H, with trees whose vertices lie anywhere in X" |
| 4.1 (Check) | SpectralPointsOfPlacedTensors §5.3, Checks | yes | yes | two points at distance ℓ carry ℓ·log₂ rank (§5.1 first Check, §5.3 first Check) |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, grouped tensor T_x, products |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | H ≥ 0 on nonzero tensors, constant on ≈-classes |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | value 0 at zero tensors; H(T; x) independent of S |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | product groups to the Kronecker product up to ≈; second Check is the wire E_ab(q) |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes | yes | (a): contracting two legs of equal dimension at one party is a restriction |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | monotone, additive on nonzero tensors |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes | yes | sum bound max + δ_H(S)·log₂ m; with m = 2 it is 4.3(b); the case δ(S) = 0 is covered ("zero otherwise") |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | "In the sum bound of 4.4 only δ(S) enters, for S containing the legs" |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes | yes | (d), the curve lemma, K infinite; its 𝔽₂ non-example is the one quoted |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes | yes | closure at a fixed placement, for nonzero members and nonzero limit; the README treats the zero matrix separately |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | H_S is a price for S of at least two points |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes, at the head 571f6d5 of its open pull request | yes | "For every field A of characteristic 0 there is a price system on ℝ² over A (SpectralPointsOfPlacedTensors §5.1) whose wire pseudometric is the Euclidean distance" |
| 5.3 (Check) | ElementarySubgroupsOfChevalleyGroups §0.3 | yes, on main | yes | its first Check has [[0, 1], [−1, 0]], the transpose of the README's [[0, −1], [1, 0]] |
| 3.1 (statement, comparison) | QuiverRepresentations §1.1 | yes, on main | yes | vertex spaces and representations of a finite quiver |
| 1.5 (ownership remark) | AsymptoticSpectra §3.2 | yes, on main | yes | the two-matrix rank of a Kronecker product inside its route (L₁R₁, L₂R₂ through Fin (rank)); no family form |

Both suppliers that are still pull requests add a new roadmap folder and stand before this roadmap in the merge order (lines 510 and 512 against 513). Roadmaps named without being suppliers: PlanarPricesInPositiveCharacteristic, DivisorClassesOnSurfacesOverFiniteFields and RankTestsAndBlockApproximationPartII are packages on the board (the README says "would use", "can cite", "is the subject of"); StronglyRegularGraphsAndDesigns Layer 5, SchurWeyl Layer 10 and CocliquesColouringsAndTheta §6.2 exist on main with the subjects the README gives them.

Dependency check, output: `depcheck: 62 roadmaps, 221 edges, 0 problem(s)` (no UPWARD, no CYCLE).

Sections check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against ef656da7170b`.

## The adversarial pass: README targets

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 Checks | Λ empty; M = {0,1}, entry at (0,1) against (1,0) and 0 | ranks 1, 1, 0; swap conjugates the first two | holds |
| 1.2 nearness, composition | dims d, S, S′ | dim(S ∩ f⁻¹S′) ≥ dim S + dim S′ − d, so d ≤ dim + (δ+ε)d | holds |
| 1.2 Check J_m | m = 2, 3 | agree on m − 1 basis vectors; m ≤ (m−1) + m·(1/m); J_3 e_1 = e_2 leaves the span, J_2 e_2 = 0 stays | holds |
| 1.3 e ≥ 0 for dim > 0 | each of the five rules; zero tuple with e = −5 | zero-dimensional tuples stay zero-dimensional under every rule; a positive-dimensional near pair has δ ≥ 0 | holds |
| 1.3 Check (zero operator on k² over {J_2}) | with and without the last rule | k → J_2 → k exact; without it, error 0 forces t^I ≅ (J_2)^m, ranks 0 against m > 0 | holds |
| 1.4 propagation | five rules; I empty; the two Checks | template b + 0; near adds δ since dim S^I = #I·dim S; second Check gives E ⊗ 1_m | holds |
| 1.5 ranks | empty family; all-ones ⊗ 1_2; diag(1,0), diag(−1,0) | 1 and 0; 1·2 = 2; sum 0, block sum 2 | holds; not in Mathlib or Tau Ceti at the pins (searched for rank of `⊗ₖ`, `kroneckerPi`, `blockDiagonal`) |
| 1.6 base change | K = k; nearness | dim_K(K ⊗ S) = dim S, same inequality | holds |
| 1.7 lightness | n = 0; constant letters; 1_r ⊗ G with r = 0 | n^(−30) junk 0; size #M ≤ n^(K₀); zero tuple | holds |
| 2.1 size | 2 cells, #W = 3, dims 1, 2 | 3 + 6 + 6 + 12 = 27 = 3·3² | holds |
| 2.2 runs | C empty; one cell | error 0 = 0·e; error 1·e; induction adds e per cell | holds |
| 2.3(a) | A empty; W empty with A nonempty; M empty | 1 = 1; 0 = 0; 0 against empty product 1 (hypothesis M nonempty needed, and stated) | holds |
| 2.3(b) | σ⁻¹ inside, σ outside | σ(g(σ⁻¹(c·v))) = c·σ(g(σ⁻¹v)) | holds |
| 3.1(a) and Check | U = V = k, c = 1, x = 2 over ℚ | φE₁(0,1) = (2,0) = E₂φ(0,1); φE₂(0,1) = (4,0) ≠ (1,0) = E₁φ(0,1); general (x² − 1)c = 0 | holds; `arrowExtension M N c` has the quotient first, as the README says |
| 3.2 nearness of depth | inductive step with d′ = f d f⁻¹ | f((op_t + x d)v) = (op_u + x d′) f v on S | holds |
| 3.3 | each rule | copies of copies; near on copies; exact sequence of copies gives depth m + 1 | holds |
| 3.4 packing | d ≤ 3s; d > 3s; A empty; δ < 0; Check s = 1, d = 10 | r·dim t ≤ d + r·s ≤ 2d; dim t < (r+1)s/r + s ≤ 3s; r = 10, dim t = 2, 20 ≤ 20 | holds |
| 3.5 propagation | A empty; 𝔽₂ | the unique letters are packed; over 𝔽₂ the line hypothesis can fail (rank ≤ 1 at L = 1) | holds |
| 4.1 | unit square; two points at distance 3, q = 4 | √2 ≤ δ ≤ 3 (and the supplier's system has δ = V₁ = 2); 3·log₂4 = 6 | holds |
| 4.3(c),(d),(g),(h) | A = 0; s = t; X empty; rows at (s,t), columns at (t,s) | 0 ≤ sum; 0; 0 against d·bits Y > 0 (nonempty needed, stated); rank #X·#Y on two points gives d·(bits X + bits Y) | holds |
| 4.4 | 𝒜 empty; A(0) = 0; 𝔽₂ curve (x, 1) | closure empty; 0 ≤ cost A(1) ≤ b; (0,1) not in the closure of {(1,1)} | holds |
| 5.1 | bits B = 1000, 4000 | (a−b)² = 1, 1/4; four corners distinct since a ≠ b, r ≠ l | holds |
| 5.2(i)–(vii) | constants | 1 + 3 + √10 ≈ 7.162 < 10; (ii): bits X + (2 + (a−c)²)bits A + (2 + (b−c)²)bits B − 3(bits A + bits B); (iii) = (a−b)²·bits A ≤ 1; (iv) −2000 + 1000; (vii) with A′ empty gives equality | holds |
| 5.3(a)–(c) | ℤ/2, ℤ/3, integer matrices | (0,1) ↦ (1,0); (0,1) ↦ (2,0) = (−1,0); [[1,0],[1,1]]·[[1,−1],[0,1]]·[[1,0],[1,1]] = [[0,−1],[1,0]]; ν bk ν (x,y) = (x − y, y) | holds |
| 5.4 | bits G = 1000 | 2·√82·1000 ≈ 18110.8 > 18075; 2(9 + d₀²/20)·bits G = 18·bits G + 100; the strip (3, 6, 0, d₀) with 5.3(c) gives bk⁻ from Z(6) to Z(3) | holds |
| 6.1(b),(d) | ℓ = 0; step 1 constants | identity, excess 0; rank ≤ ℓ·p·#B ≤ τ#A#B; 1, then 1 + 3·1 = 4, then 4 + 10 = 14 ≤ 15 | holds |
| 6.2 definition and (a)–(c) | ℓ = 0 with δ = 1; the one-stage shear | in characteristic 0 the Fourier decomposition gives rank ≥ (#G − 1)·#S·#G/4 > τ#S#G², consistent; stage = 1_S ⊗ sh exactly | holds |
| 6.3 | b < 0; e ≥ 0; defect identity | reading impossible for b < 0; E(1 ⊗ B′) + A E′(R ⊗ 1); total #G·#I(b + #J e)·#S·#G ≤ τ#S#G² | holds |
| 7.1 | n = 2, F = 𝔽₄; j = x(p), j ≠ x(p) | 16 + 32 = 48 cells; slope sum val x(p) − val j, zero or 0 < |d| < 2^n | holds |
| 7.2 | α = 1; α = 0; cap(0,0,r,n) | n⁴2^n > τ; n^(−4) ≤ 2^(−2000) gives n ≥ 2^500; 1 | holds |
| 7.3 | R empty; W or M empty; s = 0 | 64·255/256 = 255/4 > τ; rank fraction 0 < 1 − n^(−10); both conditions on the same arrays force α ≥ 1 − n^(−10), excluded by largeness | holds |
| 8.1 Checks | full test; ι empty; H = 0 | (dim C·#ι)^(q+1); 0; 0 | holds |
| 8.2 | e = 1, e = 0; n = 0; M empty | e = 0 forces N = N⁺ = 0; empty word is the 1 × 1 identity; with M empty a working detector can exist (score of the slots is 0, score of the vacuum may exceed δ), so "M nonempty" in 8.7 is needed | holds |
| 8.3 | K = k; scores | (dim C)^(q+1) on both sides | holds |
| 8.4 | n = 0; A = k; ℂ over ℝ | I = 0 forces x = y = 0; injective on I; a real form on ℂ × 0 has a kernel | holds |
| 8.5 | h = 0; dim X = dim Y; dim X < dim Y − h | zero space; ker a = 0; h ≤ 0 + (dim Y − dim X) | holds |
| 8.6 | q = 0, #Col = 1, C = k; ε = 0, 1/4, 1/2, −1/4; (c) e·word | b = 5; 0 ≤ 0, 5/16 ≤ 1, 3/4 ≤ 2, −3/16 > −1; e·Π(eG_m + (1−e)δ_m) = e·ΠG_m for n² ≥ 1 | holds |
| 8.7(a)–(c) | C = 0; I empty; kernel arithmetic | scores 0, no gap; no gap; n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; 1 − δ#I^(q+1)/h ≤ 1 − δ/b | holds |

## The adversarial pass: Suggested.lean declarations

Context: three `variable` lines `{k : Type} [Field k] {Λ : Type}` (Layers 1–3), `{K : Type*} [Field K] {ι : Type*}` and `{K : Type*} {X : Type*} [DecidableEq X]` (price systems), `{k : Type} [Field k]` (Layers 6–7), `{k} [Field k] {C} [CommRing C] [Algebra k C]` (Layer 8). No `include`, no `set_option`, no `lemma`, no sorry'd data. I read each declaration in the file and compared it with its README statement, and read the elaborated types of the ten theorems and for `IsLight`, `Vault.IsGood`, `DetectorTest.score`, `HasEuclideanPriceSystem` (none lost a binder; `[Infinite k]`, `[IsAlgClosed k]`, `[FiniteDimensional k C]`, `[Nonempty M]` are present). I ran no Lean.

| declaration | README | compared | result |
|---|---|---|---|
| `Tuple`, its three instances, `Tuple.ofMatrices`, `.pi`, `.prod`, `.copies`, `.withOps` | 1.1, 3.2 | space `M → k`, `mulVecLin`; coordinatewise operators | agree |
| `Tuple.Near` | 1.2 | `finrank V ≤ finrank S + δ·finrank V`, agreement on S only | agrees; δ ≥ 1 gives S = ⊥ |
| `Tuple.ShortExact` | 1.1 | injective, surjective, `Function.Exact` | agrees |
| `Repertoire`, `Repertoire.size` | 1.1 | `Fin card` family, sum of finranks | agree |
| `Approx` (five constructors) | 1.3 | template 0; pi; of_copies with `Nonempty I`; near with `e + δ ≤ e′`; ses on `t.prod v` | agrees; empty product gives the zero tuple at every error |
| `IsLight` | 1.7 | `C.size ≤ n ^ K₀`, `((n:ℝ)^30)⁻¹`, one σ for all z | agrees; value 0 at n = 0 as the README says |
| `Gate`, `signal`, `run`, `rankFrac` | 2.1, Conventions | `none` reads the identity entry; one M at all cells; 0/0 = 0 | agree |
| `AtDepth`, `Stable`, `Packed` | 3.2, 3.4 | depth 0 "product of templates near t"; `b ≤ 3s`, `r·b ≤ 2#A`, `p ≤ δ#A`, `F·T = 1` | agree |
| `Approx.stable` | 3.3 | same statement | true (table above) |
| `AtDepth.propagate` | 3.5 | `1 ≤ s`, `C.size ≤ s`, line hypothesis over all nonzero x | true; `withOps` of `ofMatrices L` is `ofMatrices (L + x • D)` after `toMatrix` |
| `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem` | 4.1 | set beside the declarations of the same names in SpectralPointsOfPlacedTensors' Lean file at its head | identical bodies (its `pad` section also carries `[Field K]`); different namespace, so no fully qualified name is shared |
| `HasEuclideanPriceSystem` | 4.1 | `Nonempty (PriceSystem K (EuclideanSpace ℝ (Fin 2)))` | agrees |
| `tolerance`, `bits`, `stage`, `recipe`, `shearMatrix` | Conventions, 6.1, 6.2 | `(2^2000)⁻¹`; `logb 2 0 = 0`; product in list order; entry 1 at `p = (p′.1, p′.1.2 + p′.2)` | agree with the README's convention "entry (y, x) is 1 when y = f(x)" |
| `RecipeExclusion` | 6.2 | all eleven hypotheses, strict inequality, `Nonempty S`, J finite, I any type | agrees |
| `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero` | 6.2(a)–(c) | `[Infinite k]`; `Algebra k K` between fields; `[CharZero k]` | agree; true by the routes |
| `ReadsWith`, `not_forall_readsWith` | 6.3 | `0 ≤ e`, `#I(b + #J e) ≤ τ`, `#I δ ≤ τ`, `bits (I → J)` | agree; true |
| `IsTester`, `cap`, `IsLarge`, `not_isTester` | 7.2, 7.3 | five conjuncts of largeness; `0 ≤ α`; a field of n² elements | agree; true, R empty and W or M empty included |
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest` and its three instances, `.output`, `.score`, `.bound` | 8.1, 8.6 | span of `r ↦ Σ_t ⨂ coeff • v`; `/ #ι^(q+1)`; `1 + #Col·(2(finrank k C + 1))^(q+1)` | agree |
| `Vault`, `Vault.IsGood`, `.Corrects`, `.HasGap`, `word`, `ReadsAffinely`, `Works` | 8.2 | clause by clause | agree |
| `not_works_of_isAlgClosed`, `exists_forall_not_works`, `exists_forall_not_works_of_charZero_or` | 8.7(a)–(c) | `n.Prime`, largeness at `(max 0 (1 − δ/b), 1 + K₀(q+1), K₀, q+1)`, `b ≤ n`, `b/δ ≤ n^10`; in (b), n chosen before C, D, sign, vault | agree; true, C = 0 and I empty included |

Headline theorems (README lines 7–10): normal form (`Approx.stable`, `AtDepth.propagate`), recipe exclusion (`recipeExclusion_of_hasEuclideanPriceSystem`, `recipeExclusion_of_charZero`), testers (`not_isTester`), detectors (`exists_forall_not_works`, `…_of_charZero_or`). All are stated; none through a stand-in. Padding: none found; the file has ten theorems and no example, control or boundary-case statement, and every definition is used by a stated theorem.

## Verified sound

- Declarations read: 60 of 60. README targets read: 36 sections of 36, with 86 Check items, each recomputed (table above gives the values of the ones with numbers).
- Supplier citations checked: 15 on needs lines and 3 in Checks or remarks, all found and all stating what is used (table above).
- Library declarations opened at the pins: 8 of Tau Ceti's matrix files (`Matrix.rank_map`, `Matrix.rank_add_le`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_le_iff_exists_mul_mul_eq`, `Matrix.kroneckerPi`, `Matrix.kroneckerPi_mul`, `Matrix.kroneckerPi_one`), 5 of its quiver files (`TauCeti.QuiverRep`, `.arrowExtension`, `.arrowExtensionComplex_shortExact`, `.arrowExtensionSection`, `.exists_arrowExtension_iso_fixing_ends`), `TauCeti.CoordTensor` and `.restrictLE`, and 24 Mathlib declarations of the supplier list, each in the file the README names; all exist with the stated content.
- Locators verified: all 36 locator lines. 238 declaration names of OAI26lib resolve in the modules named (read at commit 25d68c0), the ten of Theorem.lean by eye (OAI26lib lines 42–139), and the three "through" names (`rank_piKronecker`, `LowRank.blockDiagonal`, `LowRank.kronecker`). The README's statements about the library hold: `Prices.Existence` is a price on the plane with distance wires for fields of prime characteristic; `impossible`, `shear_hard` and `no_letters` assume it, prime characteristic and x + x = 0. The 12 printed locators of OAI26TCD hold: Definitions 2.1–2.3 and Example 2.4 on p. 8 (OAI26TCD lines 357–397), Definitions 2.5–2.6 and Theorem 2.7 on p. 9 (lines 408–431), Definition 2.11 and Lemma 2.12 on p. 10 (lines 526–536), Corollary 2.14 on p. 13 (line 674), Theorem 2.20 and Lemma 2.21 on p. 15 (lines 796, 814), Corollary 2.22 on p. 17 (line 912), Section 7 on p. 35 and Subsections 7.2–7.3 on p. 37 (lines 1886, 1934). The five differences listed in the comparison paragraph agree with Definitions 2.2–2.6 and Theorem 2.7 as printed.
- Ownership: no roadmap on main or open, and neither library, states approximability over a repertoire, depth, packing, recipes, testers or detectors (searched by object; the closest open roadmaps are the two suppliers). The rank of a Kronecker product of a family has no other owner.
- Policy: the pull request changes only the package folder and its reports; no supplier addition is made and none is needed (`{"additions": []}`); no gap, no pull-request number, no process word, no machine path, no `lemma`, no `set_option` in the README or the Lean file.
- Wording: the docstrings and the definitions of 1.1–1.3, 1.7, 3.2, 7.2 and 8.2 were set beside the library's docstrings and the manuscript's Definitions 2.3, 2.5–2.6, 2.11 and Section 7.3; no sentence is shared.

## Not verifiable

- That the Lean file elaborates: this pass runs no Lean. The elaborated types of the declarations were read instead.
- ArithmeticTensorPricesPartII §9.3(b) itself (existence of the planar price system in characteristic 0) is that roadmap's target; only its statement was checked here.
- The claim that the library's `Price K S` is the dual-test price of ArithmeticTensorPricesPartII §8.4: §8.4 exists and defines dual-test prices, but the library's definition of `Price` lies in a module this roadmap does not cite, and I did not open it.

## Source issues

- none

## For the human reviewers

- **Licence.** Over twenty definitions of `Suggested.lean` (`Tuple`, `Approx`, `Packed`, `Vault`, `Works`, …) agree in names, binders and bodies with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD (RankTests/Approx.lean, Theorem.lean, FrobeniusGraphDetection/Test.lean); the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a3b909789e51f20c84c571f8de79edad546e1cc7", "job": "RT-RankTestsAndBlockApproximation~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
