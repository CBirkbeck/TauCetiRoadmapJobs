<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7911653004 -->
Red team round 2 pass a (claude) of b851318

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (README 1.3, 1.7, 7.2, 7.3, the Summary and the comparison paragraph, and ten docstrings of `Suggested.lean`, against OAI26lib's `RankTests/Approx.lean` and `RankTests/Theorem.lean` docstrings and OAI26TCD Definitions 2.3, 2.5, 2.6, 2.11 and Theorem 2.7), none shared beyond what the mathematics forces (the closest is the sentence of 1.7 on what is common to all z, a statement of a dozen words); largest share OAI26lib, 36 of 36 `Locator:` lines (OAI26TCD: 12 printed locators, all in Scope and ownership); contents compared with OAI26lib's folder layout (Approx, MatrixTuples, Rectangles, Decoding, Compression, Theorem): independent (Layer 1 draws on Approx, MatrixTuples/Base, MatrixTuples/Lift and Theorem; Layer 2 on MatrixTuples/Gate and Decoding/Gang; Layer 6 on Rectangles/Recipe and Decoding/Letters; Rectangles is split over Layers 4 and 5; 1.5, 1.6 and 8.3 have no counterpart; the order is forced by the needs lines 3.2 → 3.3 → 3.5 → 6.1 → 6.2 → 6.3 → 7.3 → 8.7 and 4.3 → 5.2 → 6.1).

**Research link:** The exclusions of 7.3 and 8.7 are the rank-test step in the route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic* (unrefereed preprint), whose Theorem 2.7 has another form, and of the formal library openai/math; this rests on the README's comparison paragraph and on OAI26TCD Section 2, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the unrefereed openai/math library (lean/OAI at commit 25d68c0, read), which carries tuples, approximability, recipes, testers and detectors; the characteristic-0 and base-change forms are derived here from those. Field: linear algebra, mathematics. No cited author is the pull request's author. Lowest rung: matrix rank in Mathlib.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and two format notes, none blocking. All six round-1 corrections and the applied format note are repaired at this head, and no repair introduced an error. The whole README (36 sections) and the whole Lean file (59 declarations) were read again; every route was recomputed with its constants, with fresh attention to Layer 8 (8.4–8.6, which round 1 left partly unchecked), to the supplier sections at their present heads (SpectralPointsOfPlacedTensors has moved since round 1), and to the vocabulary against the manuscript.

Source independence: 16 passages compared with 2 sources (README 1.3, 1.7, 7.2, 7.3, the Summary and the comparison paragraph, and ten docstrings of `Suggested.lean`, against OAI26lib's `RankTests/Approx.lean` and `RankTests/Theorem.lean` docstrings and OAI26TCD Definitions 2.3, 2.5, 2.6, 2.11 and Theorem 2.7), none shared beyond what the mathematics forces (the closest is the sentence of 1.7 on what is common to all z, a statement of a dozen words); largest share OAI26lib, 36 of 36 `Locator:` lines (OAI26TCD: 12 printed locators, all in Scope and ownership); contents compared with OAI26lib's folder layout (Approx, MatrixTuples, Rectangles, Decoding, Compression, Theorem): independent (Layer 1 draws on Approx, MatrixTuples/Base, MatrixTuples/Lift and Theorem; Layer 2 on MatrixTuples/Gate and Decoding/Gang; Layer 6 on Rectangles/Recipe and Decoding/Letters; Rectangles is split over Layers 4 and 5; 1.5, 1.6 and 8.3 have no counterpart; the order is forced by the needs lines 3.2 → 3.3 → 3.5 → 6.1 → 6.2 → 6.3 → 7.3 → 8.7 and 4.3 → 5.2 → 6.1).

Research link: The exclusions of 7.3 and 8.7 are the rank-test step in the route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic* (unrefereed preprint), whose Theorem 2.7 has another form, and of the formal library openai/math; this rests on the README's comparison paragraph and on OAI26TCD Section 2, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the unrefereed openai/math library (lean/OAI at commit 25d68c0, read), which carries tuples, approximability, recipes, testers and detectors; the characteristic-0 and base-change forms are derived here from those. Field: linear algebra, mathematics. No cited author is the pull request's author. Lowest rung: matrix rank in Mathlib.

## Round 1, finding by finding

Round 1 raised no finding; these are its small corrections and format notes.

| round-1 item | state at b851318 | witness |
|---|---|---|
| pass a C01 (price input also enters 6.1(d)) | repaired | "How to read the build": "The price input enters only in Layers 4–5, 6.1(d) and 6.2(a)". Checked against the needs lines: 6.1 lists 4.4, 5.1, 5.2; 6.3, 7.3 and 8.7(a)–(b) take the recipe exclusion only. |
| pass a C02 (QuiverRepresentations §4.1) | repaired | Scope and ownership: "QuiverRepresentations §4.1 uses them, while its list of Tau Ceti suppliers names them". On main, §4.1 of `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md` speaks of "the pinned arrow extension with corner c" and its needs line of "the pinned arrow extensions"; the two declaration names stand in its `### From Tau Ceti` list. |
| pass a C03 = pass b C01 (why the costs are not in Lean) | repaired | "Formal statements": "A general layout of 4.2 may put several registers of a matrix at one site … The excess of 5.1, on which 5.4 and 6.1(d) rest, needs no grouping: its four registers sit one at each of four distinct points." The module docstring of `Suggested.lean` says the same. True: r − l = 3 and (a − b)²·bits B = 1000 give four distinct points. |
| pass a C04 = pass b C03 (`Coding.Theorem`) | repaired | "Reading the library": "asserts, for every algebraically closed field of prime characteristic, the conclusion of 8.7(b) for a nonempty I and with n chosen after C and the test D". Checked against the class (OAI26lib lines 130–139): `[IsAlgClosed k] [Fact (ringChar k).Prime]`, `∃ n ≥ n₀` after `D`, `[Nonempty I]`, `[Nonempty M]`. The Downstream bullet now says "follows from". |
| pass b C02 (`exists_forall_not_works_of_charZero_or`) | repaired | The declaration is gone from `Suggested.lean`; the `Lean:` line of 8.7 reads "(c) is (b) with 6.2(a) and 6.2(c)"; "Formal statements" lists "8.7(a) and 8.7(b)". No other text names it. |
| pass a N01 = pass b N01 (section signs) | repaired | "Prices": "(its Conventions and §§1.2, 1.3, 4.1 and 5.1)"; the docstrings of `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem` and `recipeExclusion_of_charZero` carry §. A search of both files for a roadmap's name followed by a bare number finds none. |
| pass a N02 ("Check only" beside two citations) | declined in the repair, and I do not hold it | Both citations stand inside `**Checks.**` lists and are comparisons, not needs; the reason given is right. |

No repair introduced an error: the changed sentences were each recomputed (rows 4.1–6.2 and 8.7 of the table below).

## C01 — The manuscript uses "block approximation" for another notion than the one the Summary gives that name

A reader who holds OAI26TCD will take "block approximation" in its sense and look for it in the wrong layer. The Summary (line 3) says a tuple "is approximable with error e, the block approximation of the title". In the manuscript, the approximation of tuples of letters by direct sums of templates is "simultaneous approximation" (Definition 2.3, p. 8; OAI26TCD line 387), while "block approximation" is Definition 2.11 (p. 10; OAI26TCD line 526): a property of operators on A ⊗ B, lying in the closure of bounded products of block and local operators plus a low-rank term. That is the counterpart of approximating a matrix by a recipe composed with R ⊗ 1 (6.1–6.2), which the comparison paragraph already pairs with Definition 2.11, without saying that this is the manuscript's block approximation. Nothing stated is false; the title is the roadmap's own. The smallest change is one clause in the comparison paragraph, for instance: "the manuscript's block approximation (Definition 2.11) is a property of operators on two registers, the counterpart of 6.1–6.2, and its name for approximability of letters (1.3) is simultaneous approximation (Definition 2.3)".

## C02 — The perfect reader of the first Check of 6.3 reads only j₀ when S is nonempty

The Check (line 612) says that the family with A_(j₀) = 1_S and A_j = 0 otherwise "reads j₀ with errors (0, 0), and only j₀". The definition above it allows any finite S. For S empty every rank is 0 = (1 − 0)·#S and 0 ≤ 0·#S, so the family reads every j. The theorem of 6.3 takes S nonempty, and with S nonempty the Check holds (rank 0 < #S for j ≠ j₀), so no stated result is touched. Add "for S nonempty".

## N01 — "corner algebra" in the opening of Layer 8 is defined nowhere

Line 713 speaks of "transition matrices over a corner algebra"; 8.2 has only a commutative k-algebra R. The term is the library's (a docstring of `Vault` in `RankTests/Theorem.lean`). "over a commutative algebra R" would say what 8.2 defines.

## N02 — Two labels

In 8.6 the letter t is a tag in "m_t = e for t ∈ {H, H⁺}" and a term in "Σ_j Σ_t (⊗_i act(coeff(r, j, t, i)))" two lines on. In the Checks of 7.2, "The smallest large n" computes only what n⁵ ≥ 1000 forces (n ≥ 4); the next Check shows that large n are at least 2^500.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes, at the head ccb2323 of its open pull request | yes | label law H(Δ_S(q)) = δ(S)·log₂ q; diam ≤ δ ≤ tree; one-party tensors cost 0 |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | price systems; "trees whose vertices lie anywhere in X"; condition (ii) is the Euclidean wire |
| 4.1 (Check) | SpectralPointsOfPlacedTensors §5.3 | yes | yes | its first Check: a two-point subset at distance ℓ carries ℓ·log₂ rank |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, grouped tensor, products |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | H ≥ 0 and constant on ≈-classes, on nonzero tensors |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | value 0 at zero tensors; H(T; x) independent of S |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | product of placed tensors groups to ⊗ up to ≈; its second Check is the wire of two legs |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes | yes | (a): contracting two legs of equal dimension at one party is a restriction |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | monotone, additive on nonzero tensors |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes | yes | sum bound max + δ_H(S)·log₂ m; m = 2 gives 4.3(b); δ_H(S) = 0 gives the zero price on S |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | "In the sum bound of 4.4 only δ(S) enters, for S containing the legs" |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes | yes | (d), the curve lemma, K infinite; its 𝔽₂ non-example is the one quoted |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes | yes | closure at a fixed placement, no hypothesis on the field, for nonzero members and limit; the README treats the zero matrix itself |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | H_S is a price for S of at least two points |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes, at the head 571f6d5 of its open pull request | yes | "For every field A of characteristic 0 there is a price system on ℝ² over A (SpectralPointsOfPlacedTensors §5.1) whose wire pseudometric is the Euclidean distance" |
| 3.1 (remark) | QuiverRepresentations §1.1 | yes, on main | yes | vertex spaces and representations of a finite quiver |
| 5.3 (Check) | ElementarySubgroupsOfChevalleyGroups §0.3 | yes, on main | yes | "Weyl and torus elements in type A" |
| 1.5 (ownership remark) | AsymptoticSpectra §3.2 | yes, on main | yes | no rank of a Kronecker product of a family; none in Mathlib or Tau Ceti either (searched for the rank of `kronecker`, `kroneckerPi`, `blockDiagonal`) |

Both suppliers that are open pull requests add new roadmap folders and stand before this roadmap in the merge order (SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, ArithmeticTensorPricesPartII, then this roadmap). Roadmaps named without being suppliers exist where the README places them: PlanarPricesInPositiveCharacteristic and StructuredBlockOperators are open pull requests; RankTestsAndBlockApproximationPartII and DivisorClassesOnSurfacesOverFiniteFields are packages on the board; StronglyRegularGraphsAndDesigns Layer 5 ("designs, incidence matrices and incidence graphs"), SchurWeyl Layer 10 ("invariants of tuples of matrices under simultaneous conjugation") and CocliquesColouringsAndTheta §6.2 (rank of a Kronecker product at most the product) are on main. The restated `IsNonzero`, `label`, `pad`, `IsPrice` and `PriceSystem` were set beside SpectralPointsOfPlacedTensors' Lean file at ccb2323: `IsPrice` and `PriceSystem` agree line for line, the three definitions in their bodies; the namespaces differ, so no fully qualified name is shared.

Dependency check, output: `depcheck: 64 roadmaps, 229 edges, 0 problem(s)` (no UPWARD, no CYCLE).

Sections check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## The adversarial pass: README targets

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 composition, symmetry | dims d, S, S′; δ < 0 | dim(S ∩ f⁻¹S′) ≥ dim S + dim S′ − d ≥ d − (δ + ε)d; f(S) has dim S and dim V_u = d; δ < 0 forces d = 0 | holds | none |
| 1.3 e ≥ 0 when dim > 0; Check on J_2 | the five rules; four rules only | each rule keeps "dim > 0 ⇒ e ≥ 0"; with four rules and error 0, t^I ≅ (J_2)^m with m > 0, operator ranks 0 against m | holds | none |
| 1.4 propagation | each rule; I empty | template b + 0; near adds δ since dim S^I = #I·dim S; ses gives c[t] × c[v] ≅ c[t × v]; I empty gives the zero tuple | holds | none |
| 1.5 | empty family; all-ones ⊗ 1_2; diag(1, 0), diag(−1, 0) | 1 and 0; 1·2 = 2; sum of rank 0, block sum of rank 2 | holds | none |
| 1.6, 1.7 | K = k; n = 0; r = 0 spectators | same inequality over K; n^(−30) is 0 in Lean and #M ≤ 0; zero tuple | holds | none |
| 2.1 size; 2.2 | 2 cells, #W = 3, dims 1, 2; C empty; e < 0 | 3 + 6 + 6 + 12 = 27 = 3·3²; error 0 = 0·e; e < 0 forces all M_i empty and the zero tuple | holds | none |
| 2.3(a), (b) | A empty; W empty; M empty; σ on the ∗-coordinate | 1 = 1; 0 = 0 (A nonempty); 0 against 1, so M nonempty is needed and stated; the signal at ∗ is 0 or 1, fixed by σ | holds | none |
| 3.1 | U = V = k, c = 1, x = 2 over ℚ | φE₁(0, 1) = (2, 0) = E₂φ(0, 1); φE₂(0, 1) = (4, 0), E₁φ(0, 1) = (1, 0); general condition (x² − 1)c = 0 | holds; `arrowExtension M N c` has spaces N × M and `exists_arrowExtension_iso_fixing_ends` is over a field with no finiteness, as the README says | none |
| 3.2, 3.3 | each rule of 1.3; empty product | d′ = f d f⁻¹ keeps (f, S); common index set Π I_i; ses of copies gives depth m + 1 | holds | none |
| 3.4 | d ≤ 3s; d > 3s; templates with N_j = 0; s = 1, d = 10 | b = d, r·b = d ≤ 2d; r·dim t ≤ d + r·s ≤ 2d and dim t < (2 + 1/r)s ≤ 3s; such templates enter t once and are counted in r·size C; r = 10, dim t = 2, 20 = 20; codim of π⁻¹(S) is codim S ≤ δd | holds | none |
| 3.5 | 𝔽₂ with Π = "rank ≤ 1", L = 1_2, D = E_11 | L + D = diag(0, 1) has rank 1, L has rank 2: the line hypothesis fails, as the Check says | holds | none |
| 4.1–4.4 | X empty; s = t; A = 0; AB = 0; 𝒜 empty; one site | cost 0 = d·bits ∅; 0; 0 ≤ sum; 0 ≤ sum of nonnegative costs; empty closure; all costs 0 ≤ b | holds | none |
| 4.3(e) matching | a site with legs in L only | bijectivity forces dimension 1 there, so the grouped tensors differ by relabelling at each site | holds | none |
| 5.2(i)–(vii) | constants; M = 0; A′ empty | 1 + 3 + √10 ≈ 7.162; (ii): bits X + (2 + (a−c)²)bits A + (2 + (b−c)²)bits B − 3(bits A + bits B); (iii) (a−b)²·bits A ≤ 1; (iv) −2000 + 1000; (v) max(0, b₀) + 10; (vii) equality −3(bits A + bits B) on both sides | holds | none |
| 5.3 | ℤ/2, ℤ/3, integer matrices; sites of the negated swap | (0,1) ↦ (1,0); (0,1) ↦ (2,0) = (−1,0); [[1,0],[1,1]]·[[1,−1],[0,1]]·[[1,0],[1,1]] = [[0,−1],[1,0]]; row register 1 pairs with column register 2: (d(a,v) + d(b,u))·bits G | holds; the library's `back` is (x, y) ↦ (y + x, y), the README's bk | none |
| 5.4 | bits G = 1000; the three strips | 2·√82·1000 ≈ 18110.8 > 18075; strip (3, 6, 0, d₀) with 5.3(c) gives bk⁻ from Z(6) to Z(3); √(81 + y) ≥ 9 + y/20 for y ≤ 40 | holds | none |
| 6.1(b), (d) | ℓ = 0; δ < 0; step 1 | identity; p ≥ 0 forces δ ≥ 0 on nonempty A; rank ≤ ℓ·p·#B ≤ τ#A#B; 1, then 1 + 3, then 4 + 10 = 14 ≤ 15 | holds | none |
| 6.2(a)–(c) and Checks | one-stage shear; ℓ = 0 | stage entry [x′ = x][y′ = x + y]; (a): 15, then 25 by 5.2(v), then 5.2(vi) against 5.4 | holds | none |
| 6.3 | I empty; b < 0; S empty in the first Check | bits G = 0 < 1000, excluded; no family reads; every j is read (C02) | holds; Check needs "S nonempty" | C02 |
| 7.1 | n = 2, 𝔽₄; j = x(p) | 16 + 32 = 48; slope sum val x(p) − Σ_(u ≠ p₁) β(u)2^(e₂(u)) = val x(p) − val j as β(p₁) = 0 | holds | none |
| 7.2 | α = 1; α = 0; cap(0, 0, r, n) | n⁴2^n > τ; n^(−4) ≤ 2^(−2000); 1; 3·cap ≤ n^(n⁴)·n^((D + 3rK₀)n⁴) for n ≥ 3 | holds | none |
| 7.3 | R empty; W empty; M empty; s = 0 | 64·255/256 = 255/4 > τ; ρ = 0 < 1 − n^(−10) twice; (zero) and (gap) on the same arrays force α ≥ 1 − n^(−10), against largeness; step 4: #I(b + #J·e) and #I·δ are the third and fifth conditions | holds | none |
| 8.1–8.3 | full test; ι empty; e = 0; n = 0; K = k | (dim C·#ι)^(q+1); 0; N = N⁺ = 0; 1 × 1 identity; identity | holds | none |
| 8.4 | n = 0; A = k; ℂ over ℝ | I = 0 gives H = 0 and p = 0; injective on I; a real form on ℂ × 0 has a kernel | holds | none |
| 8.5 | h = 0; dim X < dim Y − h; (iv) step by step | zero space; dim ker(p∘σ|X) + max(0, dim Y − dim X) ≥ h; β kills Δ(t x), (i) gives Δ(y) = 0, (ii) gives σ(x) = 0, injectivity gives a(w) = 0 | holds | none |
| 8.6(a)–(f) | q = 0, #Col = 1, C = k; ε = 0, 1/4, 1/2, −1/4; (c) per tag | b = 5; 0 ≤ 0, 5/16 ≤ 1, 3/4 ≤ 2, −3/16 > −1; telescoping gives (q + 1)·ε·r₀^(q+1) ≤ ε(2r₀)^(q+1); e·(S T)(a, b) = (S U)(a, b)·e, so mask(y) is an invertible matrix over Z applied to mask(x); (d): rank ≤ score_D(S)·(#I·#B′)^(q+1) ≤ (h − δ#I^(q+1))·#Reg | holds | none |
| 8.7(a)–(c) | I empty; M empty; kernel arithmetic | scores 0, no gap; ρ = 0/0 = 0, the compression gives no tester, so "M nonempty" is needed and stated (the library's class has it too); n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; 1 − δ#I^(q+1)/h ≤ 1 − δ/b | holds | none |

## The adversarial pass: `Suggested.lean` declarations

Context: `variable {k : Type} [Field k] {Λ : Type}` (Layers 1–3), `{K : Type*} [Field K] {ι : Type*}` and `{K : Type*} {X : Type*} [DecidableEq X]` (tensors and sites), `{K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]` (prices), `{k : Type} [Field k]` (Layers 6–7), `{k} [Field k] {C} [CommRing C] [Algebra k C]` (Layer 8). No `include`, `set_option`, `lemma`, sorry'd data, example or `#` command. I ran no Lean; I read each declaration and, for the nine theorems and for `IsLight`, `HasEuclideanPriceSystem`, `DetectorTest.score` and `DetectorTest.bound`, the elaborated types (`[Infinite k]`, `[CharZero k]`, `[IsAlgClosed k]`, `[FiniteDimensional k C]`, `[Nonempty S]`, `[Nonempty M]` are all present; in `exists_forall_not_works` the algebra C is bound inside the statement and the section's C does not enter).

| declaration | section | README | values compared | result |
|---|---|---|---|---|
| `Tuple` with three instances, `Tuple.ofMatrices`, `.pi`, `.prod`, `.copies`, `.withOps` | Tuples | 1.1, 3.2 | space `M → k` with `mulVecLin`; coordinatewise operators | agree |
| `Tuple.Near`, `Tuple.ShortExact` | Tuples | 1.2, 1.1 | `finrank V ≤ finrank S + δ·finrank V`, agreement on S only; injective, surjective, `Function.Exact` | agree |
| `Repertoire`, `Repertoire.size`, `Approx` (five constructors) | Tuples | 1.1, 1.3 | template 0; pi; `of_copies` with `Nonempty I`; `near` with `e + δ ≤ e'`; `ses` on `t.prod v` | agree |
| `IsLight` | Tuples | 1.7 | one C with `C.size ≤ n ^ K₀`, one σ, error `((n:ℝ)^30)⁻¹`, 0 at n = 0 | agrees |
| `Gate`, `signal`, `run`, `rankFrac` | Programs | 2.1, Conventions | `none` reads the identity entry; one M at all cells (said in 2.1); 0/0 = 0 | agree |
| `AtDepth`, `Stable`, `Packed` | LineClosure | 3.2, 3.4 | depth 0: a product of templates e-near t; `b ≤ 3s`, `r·b ≤ 2#A`, `p ≤ δ#A`, `F·T = 1` | agree |
| `Approx.stable`, `AtDepth.propagate` | LineClosure | 3.3, 3.5 | `1 ≤ s`, `C.size ≤ s`, line hypothesis over all nonzero x; `withOps` of `ofMatrices L` has operators `mulVecLin (L a) + x • d a` | agree; true |
| `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`, `HasEuclideanPriceSystem` | PriceSystems | 4.1 | the supplier's declarations at its present head | agree |
| `tolerance`, `bits`, `stage`, `recipe`, `shearMatrix` | Recipes | Conventions, 6.1, 6.2 | `(2^2000)⁻¹`; `logb 2 0 = 0`; product in list order; entry 1 at `p = (p'.1, p'.1.2 + p'.2)`, rows the images | agree |
| `RecipeExclusion` | Recipes | 6.2 | eleven hypotheses, strict inequality, `Nonempty S`, J finite, I any type, `l.length * δ ≤ tolerance` | agrees |
| `recipeExclusion_of_hasEuclideanPriceSystem`, `RecipeExclusion.of_algebra`, `recipeExclusion_of_charZero` | Recipes | 6.2(a)–(c) | `[Infinite k]`; `[Algebra k K]` between fields; `[CharZero k]` | agree; true |
| `ReadsWith`, `not_forall_readsWith` | Recipes | 6.3 | `0 ≤ e`, `#I(b + #J e) ≤ τ`, `#I δ ≤ τ`, `bits (I → J) ≥ 1000` (which excludes I empty) | agree; true |
| `IsTester`, `cap`, `IsLarge`, `not_isTester` | Testers | 7.2, 7.3 | five conjuncts; `0 ≤ α`; a field of n² elements; no nonemptiness assumed, and none needed (table above) | agree; true |
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest` with three instances, `.output`, `.score`, `.bound` | Detectors | 8.1, 8.6 | span of `r ↦ Σ_t ⨂ coeff • v`; `/ #ι^(q+1)`; `1 + #Col·(2(finrank k C + 1))^(q+1)` | agree |
| `Vault`, `Vault.IsGood`, `.Corrects`, `.HasGap`, `word`, `ReadsAffinely`, `Works` | Detectors | 8.2 | clause by clause; `word` is `Matrix.kroneckerPi`, entry Π_m G(w m)(a m)(b m) | agree |
| `not_works_of_isAlgClosed`, `exists_forall_not_works` | Detectors | 8.7(a), (b) | `n.Prime`, largeness at `(max 0 (1 − δ/b), 1 + K₀(q+1), K₀, q+1)`, `b ≤ n`, `b/δ ≤ n^10`; in (b) n is chosen before C, D, sign and the vault, from q, c, d, K₀, n₀, δ | agree; true |

Headline theorems (README lines 7–10): the normal form (`Approx.stable`, `AtDepth.propagate`), the recipe exclusion (`recipeExclusion_of_hasEuclideanPriceSystem`, `recipeExclusion_of_charZero`, with `RecipeExclusion.of_algebra`), testers (`not_isTester`), detectors (`not_works_of_isAlgClosed`, `exists_forall_not_works`). All are stated, none through a stand-in; `not_forall_readsWith` is the theorem 7.3 rests on. Padding: none. None of the nine theorems follows from the others or the library in one step (8.7(b) needs 7.2 and 8.3 beyond 8.7(a); 6.2(c) needs the supplier's §9.3(b)), and every definition is used by a stated theorem.

## Verified sound

- Declarations read: 59 of 59. README sections read: 36 of 36, with every Check; each numeric Check recomputed (table above).
- Supplier citations checked: 15 on needs lines and 3 in Checks or remarks, all found at the present heads and stating what is used.
- Library declarations opened at the pins: the 8 Tau Ceti matrix declarations and the 5 quiver declarations of the supplier list, `TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE`, and 20 Mathlib declarations with the files the contracts give (among them `one_add_mul_le_pow` with −2 ≤ a, `GaloisField.card` with n ≠ 0, `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `IsAlgClosure.equivOfEquiv_algebraMap`, `Module.finrank_baseChange`, `LinearMap.exists_extend`, `Basis.piTensorProduct`, `Matrix.rank_add_rank_le_card_of_mul_eq_zero`).
- Locators verified: all 36 `Locator:` lines; their 247 declaration names each resolve in the module named, at commit 25d68c0. Statements opened and compared: `RankTests/Approx.lean` (whole), `RankTests/Theorem.lean` (whole), `Rectangles/Shear.lean` (`shear`, `back`, `triplet` and `shear_hard` under `Prices.Existence`, prime characteristic and g + g = 0), `Rectangles/Recipe.lean` (`impossible`: the same hypotheses, `[Infinite k]`, constants 15 and 25), `Rectangles/Market.lean` (`cost_closed` with `[Infinite k]`), `Decoding/Tester.lean` (its `[Nonempty W] [Nonempty M]`, which 7.3 does without), `Decoding/Numbers.lean` (`cap` and the five conditions of `Large`, the same inequalities as 7.2), `SpectralPrices/Spec.lean` (`Existence`). The 12 printed locators of OAI26TCD hold: Definitions 2.1–2.3 and Example 2.4 on p. 8 (OAI26TCD lines 357–397), Definitions 2.5–2.6 and Theorem 2.7 on p. 9 (lines 408–431), Definition 2.11 and Lemma 2.12 on p. 10 (lines 526, 534), Corollary 2.14 on p. 13 (line 674), Theorem 2.20 and Lemma 2.21 on p. 15 (lines 796, 814), Corollary 2.22 on p. 17 (line 912), Section 7 on p. 35 (line 1810), Subsections 7.2–7.3 on p. 37 (lines 1886, 1934). The five differences of the comparison paragraph agree with Definitions 2.5–2.6 and Theorem 2.7 as printed.
- The library's `Price K S` as the dual-test price of ArithmeticTensorPricesPartII §8.4, which round 1 left open: §8.4 at its head gives as its locator the library's `TensorPrice/Basic.lean` (`IsPrice`, `Price`, `Laws`), and `SpectralPrices/Spec.lean` imports that folder and states `Existence` with `Price K Plane`.
- Ownership: approximability over a repertoire, depth, packing, recipes, testers and detectors are stated by no roadmap on main, no open pull request and neither library (searched by object; the closest roadmaps are the two suppliers and PlanarPricesInPositiveCharacteristic, whose subject the README excludes).
- Policy: the pull request changes only the package folder and its reports; `additions.json` is empty and no supplier statement is missing; no gap, pull-request number, process word, machine path, `lemma` or `set_option` in the README or the Lean file; every section has a needs line and a locator.

## Not verifiable

- That the Lean file elaborates: this pass runs no Lean. I read the elaborated types supplied with the job.
- ArithmeticTensorPricesPartII §9.3(b) itself: it is that roadmap's target, and only its statement was checked.
- "over an algebraic closure of 𝔽_p" in the comparison with the manuscript: the text extraction loses the overline, so the base field of its Section 2 was not confirmed from the text.

## Source issues

- none

## For the human reviewers

- **Licence.** The definitions of `Suggested.lean` (`Tuple`, `Near`, `Approx`, `IsLight`, `Vault`, `IsGood`, `Corrects`, `HasGap`, `word`, `ReadsAffinely`, `Works`, `cap`, `IsLarge`) agree in names, binders and bodies with openai/math, `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests` (`Approx.lean`, `Theorem.lean`, `Decoding/Numbers.lean`); the manifest records Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b85131843b9a4d0fb80f64f1c087925012e91ff9", "job": "RT-RankTestsAndBlockApproximation~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
