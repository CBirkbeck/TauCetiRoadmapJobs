<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40912#issuecomment-7909286742 -->
Red team round 1 pass b (claude) of a3b9097

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics (linear algebra, tensor prices). No refereed source: both sources are unrefereed (OpenAI Math Release preprint, 2026, and its Lean library, read at commit 25d68c0). Maintainers' decision 1 covers what openai/math carries: tuples, approximability, the normal form, recipes, testers, detectors, in prime characteristic under the library's price class. The characteristic-0 forms (6.2(c), 8.7(c)), the base changes (1.6, 6.2(b), 8.3) and general abelian groups in 5.3–6.2 are the roadmap's own, in neither development.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 14 passages compared with 2 sources (11 docstrings of `Suggested.lean` against those of OAI26lib's `Approx.lean` and `Theorem.lean`; README 1.3, 2.1 and 7.3 against OAI26TCD Definitions 2.3 and 2.5 and Theorem 2.7), none shared in prose (the Lean declarations are another matter: see the human reviewers' section); largest share OAI26lib, all 36 `Locator:` lines (OAI26TCD is cited only in Scope and ownership); contents compared with OAI26lib's folder layout (Approx, MatrixTuples, Rectangles, Decoding, Compression, Theorem): independent at the level of layers (Layer 1 draws on Approx, MatrixTuples/Base, MatrixTuples/Lift and Theorem; Layer 2 on MatrixTuples/Gate and Decoding/Gang; Layer 6 on Rectangles/Recipe and Decoding/Letters; Layers 4 and 5 split Rectangles), the order being forced by the `*Needs:*` lines 1 → 2, 3 → 6 and 4 → 5 → 6 → 7 → 8.

**Research link:** Layers 7–8 are the rank-test and detector exclusions that OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", uses in another form (its Theorem 2.7 and Section 7), and that the openai/math library states as `Coding.Theorem`; rests on the README's comparison paragraph and on both sources, read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the characteristic-0 and base-change forms of the headline exclusions are the roadmap's own and no refereed source or cited formal development states them. No finding; three small corrections and one format note, none blocking. Every statement of the README (36 sections) and every declaration of `Suggested.lean` was read and recomputed at its boundary cases; every supplier section, pinned declaration and source locator cited was opened.

## C01 — The reason given for not stating the costs of Layers 4–5 and the excess bound 6.1(d) in Lean does not apply to the statements it is given for

The paragraph "Formal statements" of the Conventions (README line 30) and the module docstring of `Suggested.lean` (lines 42–46) say these are not restated because the layouts of 4.2 put several registers at one site, which needs the grouping of legs. That is true of the layouts the *routes* use (`leg_p` carrying A × B in 5.2(ii)), but the statements of 5.4 and 6.1(d) only use zone(r) → zone(l), and 5.1 itself proves that the four points (r, a), (r, b), (l, a), (l, b) are distinct: each of the four registers is one leg at its own site, so the placed tensor is a `TauCeti.CoordTensor` on a four-point `Finset` with no grouping. A reader is told that these statements cannot be written at the pins when what stands in the way is only an encoding of A and B as `Fin` types at four named sites. Neither is among the four headline theorems, so nothing is missing; the sentence should say what is the case, for instance: "the excess of 5.1 has one register at each of four sites and needs no grouping, but writing it needs an encoding of the registers at named points of a `Finset`; it is not restated, and its consequence 6.2(a) is".

## C02 — `exists_forall_not_works_of_charZero_or` is a case split on two theorems stated in the same file

In `Suggested.lean` (line 630), the hypothesis `CharZero k ∨ HasEuclideanPriceSystem (AlgebraicClosure k)` is consumed by one `rcases`: the first case is `exists_forall_not_works` applied to `recipeExclusion_of_charZero` (Mathlib has the instance `CharZero (AlgebraicClosure k)` from `CharZero k`, in `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`), the second is `exists_forall_not_works` applied to `recipeExclusion_of_hasEuclideanPriceSystem` (an algebraically closed field is `Infinite` by the instance in `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`). As an acceptance test it asks for nothing beyond the two theorems it combines. Delete it from `Suggested.lean`; README 8.7(c) keeps the statement, and the `Lean:` line of 8.7 and the list in the module docstring lose the name.

## C03 — The library's class `Coding.Theorem` is not "the conclusion of 8.7(b)" but a special case of it

"Reading the library" (README line 28) and the second bullet of Downstream consumers (line 894) identify the two. In `RankTests/Theorem.lean` of OAI26lib (OAI26lib lines 130–139) the class is stated for an algebraically closed field of prime characteristic, a nonempty I, and with n chosen after the test D; 8.7(b) is over any field whose algebraic closure has the recipe exclusion, allows I empty, and gives one n for all C and D with given dim C and #Col. A consumer reading "is the conclusion" would expect an equivalence. Say "is implied by 8.7(b) over an algebraically closed field of prime characteristic that has the recipe exclusion".

## N01 — Sections of SpectralPointsOfPlacedTensors cited without a section sign

In the Conventions, "Prices" (line 26) cites "SpectralPointsOfPlacedTensors (Conventions, 1.2, 1.3, 4.1, 5.1)"; this roadmap has sections 1.2, 1.3, 4.1 and 5.1 of its own, so the bare numbers read as its own. Write "SpectralPointsOfPlacedTensors Conventions and §§1.2, 1.3, 4.1 and 5.1". (The `*Needs:*` lines and Dependencies paragraphs all carry the sign and are read correctly.)

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SpectralPointsOfPlacedTensors §4.3 | yes (open head 811058e) | yes | label law H(Δ_S(q)) = δ(S)·log₂ q, diam ≤ δ ≤ tree length, one-party tensors price 0 |
| 4.1 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | price systems; laws of 4.3–4.4 with trees anywhere in X; two-point Check gives ℓ·log₂ rank |
| 4.2 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | placed tensors, grouped tensor, products |
| 4.2 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | H ≥ 0 on nonzero tensors, constant on ≈-classes |
| 4.2 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | price of a placed tensor, value 0 at zero tensors |
| 4.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | product groups to ⊗ up to ≈; wire Check (two legs at a ≠ b give E_ab(q)) |
| 4.3 | SpectralPointsOfPlacedTensors §1.4 | yes | yes | (a): contracting two legs at one party is a restriction |
| 4.3 | SpectralPointsOfPlacedTensors §4.1 | yes | yes | monotone, additive on nonzero tensors |
| 4.3 | SpectralPointsOfPlacedTensors §4.4 | yes | yes | sum bound max + δ(S)·log₂ m; the case δ(S) = 0 gives price 0 there, so 4.3(b) holds in it too |
| 4.3 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | "in the sum bound only δ(S) enters, for S containing the legs" |
| 4.4 | SpectralPointsOfPlacedTensors §3.1 | yes | yes | (d) curve lemma, K infinite; its 𝔽₂ Check is the one quoted |
| 4.4 | SpectralPointsOfPlacedTensors §4.5 | yes | yes | closure at a fixed placement, no hypothesis on the field |
| 4.4 | SpectralPointsOfPlacedTensors §5.1 | yes | yes | H_S is a price for #S ≥ 2 |
| 6.2 | ArithmeticTensorPricesPartII §9.3(b) | yes (open head 571f6d5) | yes | "for every field A of characteristic 0 there is a price system on ℝ² over A whose wire pseudometric is the Euclidean distance"; stated there in Lean as `exists_priceSystem_sharedBitPrice_eq` |

Not suppliers, checked as prose citations: QuiverRepresentations §§1.1 and 4.1 (on main; §4.1 does use the pinned arrow extension and its classification; no degeneration is stated there); AsymptoticSpectra §3.2 (on main; the two-block rank and the Kronecker flattening are inside its route, as said); ElementarySubgroupsOfChevalleyGroups §0.3 (on main; its first Check is [[0, 1], [−1, 0]], the transpose of the matrix of 5.3, as said); CocliquesColouringsAndTheta §6.2 (on main; an inequality, as said); StronglyRegularGraphsAndDesigns Layer 5 and SchurWeyl Layer 10 (on main, headings as described); StructuredBlockOperators (an open pull request). PlanarPricesInPositiveCharacteristic, DivisorClassesOnSurfacesOverFiniteFields and RankTestsAndBlockApproximationPartII are named only as outside this roadmap or as possible consumers, never as suppliers; the first is a package on the board, the other two are at the design stage.

Restated declarations: `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem` in `Suggested.lean` (lines 249–308) agree field for field with those of SpectralPointsOfPlacedTensors' `Suggested.lean` at its open head; the fully qualified names differ by the namespace.

Dependency check, output: `depcheck: 62 roadmaps, 221 edges, 0 problem(s)`.

Needs of the sections, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## The adversarial pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, bits | X = ∅, #Y = 4 | bits(X × Y) = 0, bits X + bits Y = 2 | additivity needs nonempty, as said | none |
| 1.2 composition | (f, S), (f′, S′) | dim(S ∩ f⁻¹S′) ≥ dim S + dim S′ − dim V, so defect ≤ (δ + ε)·dim V | true | none |
| 1.2 Check, Jordan | m = 2, 3 | J_m and J_(m−1) ⊕ J_1 differ only at e_(m−1); m = 2: span e_2 ↦ 0 invariant; m = 3: e_1 ↦ e_2 leaves the span | true | none |
| 1.3, e ≥ 0 | each of the five rules; zero tuple | positive dimension propagates backwards through each rule; zero tuple has every error | true | none |
| 1.3 Check, degeneration | k → J_2 → k | product of ends is 0 on k²; without rule 5, error-0 tuples have a power ≅ (J_2)^m, rank m ≠ 0 | true | none |
| 1.4 propagation | near rule | subspace S^I, dim #I·dim S, same δ | true | none |
| 1.5 | empty family; all-ones ⊗ 1_2; diag(1,0) ± | 1 and 0; rank 2 = 1·2; sum rank 0, block rank 2 | true | none |
| 1.7 Checks | n = 0; r copies | n^(−30) = 0 junk, n^(K₀) = 0 forces empty templates unless K₀ = 0; 1_r ⊗ G ≅ r copies | true | none |
| 2.1 size | 2 cells, #W = 3, dims 1, 2 | 3 + 6 + 6 + 12 = 27 = 3·3² | true | none |
| 2.2 | C = ∅; e < 0 with C ≠ ∅ | template, error 0; M_i empty, zero tuple | true | none |
| 2.3(a) | A = ∅; W = ∅, A ≠ ∅; P = ∅; M = ∅ | 1 = 1; 0 = 0; Π ρ(g) on W^A; 0 ≠ 1 (excluded) | true with M nonempty | none |
| 2.3(b) | scalar c at one cell | G(c·v) = σ(σ⁻¹(c)·g(σ⁻¹v)) = c·G(v) | k-multilinear | none |
| 3.1(a), Check | U = V = k, c = 1, x = 2 | φE_1(0,1) = (2,0) = E_2φ(0,1); φE_2(0,1) = (4,0) ≠ (1,0) = E_1φ(0,1); general: (x² − 1)c = 0 | direction as stated | none |
| 3.2 nearness, extensions | step m + 1 | f(op_t + x·d)v = (op_u + x·f d f⁻¹)f v on S | true | none |
| 3.3 | each rule; empty product | copies of copies; common index set Π I_i; zero tuple at depth 0 | true | none |
| 3.4 | d ≤ 3s; d > 3s; d = 0; s = 1, d = 10 | b = d, r = 1; dim t < (r+1)s/r + s ≤ 3s and r·dim t ≤ d + rs ≤ 2d; empty matrices; r = 10, b = 2, rb = 20 = 2d | true | none |
| 3.5 Check | 𝔽₂, D = L | L + D = 0 has rank 0 for every L, so the line hypothesis holds and the conclusion fails at rank 2 | Check true | none |
| 4.3(g) | X = ∅; s = t; #X = 2 | 0 = 0; 0 = 0; d(s, t) | true; pair formula needs nonempty, as said | none |
| 5.2(i) | star at (r, a) | |a−b| + 3 + √(9 + (a−b)²) ≤ 1 + 3 + √10 ≈ 7.16 < 10 | true | none |
| 5.2(ii) | p = (r−1, c), q = (l+1, c) | bits X + 2√(1+(a−c)²)·bits A + 2√(1+(b−c)²)·bits B − 3(bits A + bits B) ≤ stated bound, by √(1+y²) ≤ 1 + y²/2 | true | none |
| 5.2(iii)–(v) | c = b; c = a; rank 0 | (a−b)²·bits A ≤ 1; −2000 + 1000 = −1000; −3(bits A + bits B) ≤ 0; max(0, b₀) + 10 | true | none |
| 5.2(vi), (vii) | M = 0; A′ = ∅ | both excesses ≤ 0 ≤ b₀; both sides −3(bits A + bits B) | true | none |
| 5.3(a), (b) | G = ℤ/2, ℤ/3; integer matrices | (x, y) ↦ (x, x+y) ↦ (−y, x+y) ↦ (−y, x); (0,1) ↦ (2,0) in ℤ/3; product [[0, −1], [1, 0]] | true | none |
| 5.3(c) | exchange registers | bk⁻ becomes (p, q) ↦ (p, q − p) = n·sh·n with n(p, q) = (−p, q); negated swap links a–v and b–u | true | none |
| 5.4 | bits G = 1000 | 2·√82·1000 ≈ 18110.8 > 18075; in general 18·bits G + d₀²·bits G/10 = 18·bits G + 100 > 75 + 18·bits G | true | none |
| 6.1(b) | one stage | stage_M(F ⊗ 1) − (F ⊗ 1)stage_N = stage_E(P ⊗ 1), rank ≤ #Y·#B | true | none |
| 6.1(d) | ℓ = 0; δ < 0; constants | recipe = 1, excess 0; A nonempty forces δ ≥ 0; 1 + 3 + 10 = 14 ≤ 15; bits([r] × [b]) ≤ 1 + bits A | true | none |
| 6.2 definition | ℓ = 0 with δ large; one-stage shear | conclusion is about 1_S ⊗ sh − R ⊗ 1 alone and follows from 5.4 through 5.2(v)–(vii); Σ_j P_j ⊗ T_j has entry 1 iff x′ = x, y′ = x + y | consistent | none |
| 6.2(a)–(c) | k finite; K = k | (a) needs k infinite (4.4), stated; (b) identity | true | none |
| 6.3 | steps 1–4 | rank(1 − AX) ≤ #S − rank A; stage defect b + (#J − 1)e ≤ b + #J·e (e ≥ 0); defect identity E(1 ⊗ B′) + AE′(R ⊗ 1) recomputed; total #G·τ·#S·#G | true | none |
| 7.1 | n = 2, F = 𝔽₄; j = x(p), j ≠ x(p) | 16 + 32 = 48 cells; sum val(x(p)) − val(j), 0 or 0 < |d| < 2^n | true; n ≥ 2 used for a ≠ e₁(p₁) | none |
| 7.2 | α = 1; α = 0; n = 3, 4 | n⁴·2^n > τ; n^(−4) ≤ 2^(−2000) gives n ≥ 2^500; 243 < 1000 ≤ 1024 | true | none |
| 7.3 | R = ∅; W = ∅; M = ∅ | 2⁴·2²·(1 − 2^(−8)) = 255/4 > τ; run empty contradicts ρ > 0; conditions of largeness are those of 6.3 with #I = n⁴, #J = 2^n, bits G = n⁵ | true | none |
| 8.1 Checks | full test; ι = ∅; H = 0 | (dim C·#ι)^(q+1); 0; 0 | true | none |
| 8.4 | A = k; A = ℂ over ℝ; I = 0 | sees ⇔ injective on I; no p : ℂ² → ℝ sees ℝ·(1, 0); p = 0 | true; algebraic closure needed | none |
| 8.5(ii)–(iv) | dim X = dim Y; h = 0 | kernel of p ∘ σ on X has dimension ≥ h; Ω on the zero space | true | none |
| 8.6(b), Check | q + 1 = 2, r₀ = 1, ε = 1/4, 1/2, −1/4 | telescoping gives (q+1)·ε·r₀^(q+1) ≤ ε·(2r₀)^(q+1); 5/16 ≤ 1, 3/4 ≤ 2, −3/16 > −1 | true for ε ≥ 0 | none |
| 8.6(d), (e) | B′ = ∅; I = ∅ | both sides 0; excluded in 8.7(a) by 0 + δ ≤ 0 | true | none |
| 8.7(a) | kernel and gap arithmetic | n^(−20)·b·#I^(q+1) ≤ n^(−10)·h; ρ ≤ 1 − δ·#I^(q+1)/h ≤ 1 − δ/b ≤ α; h ≤ n^(1+K₀(q+1)) | true | none |

## `Suggested.lean` declarations

All in `namespace TauCetiRoadmap.RankTestsAndBlockApproximation`; no `set_option`, no sorry'd data, `theorem` throughout. Types compared with the elaborated signatures the worker produced; I ran no Lean.

| declaration | context | README | compared |
|---|---|---|---|
| `Tuple`, `Tuple.ofMatrices`, `Tuple.pi`, `Tuple.prod`, `Tuple.copies`, `Tuple.withOps` | `k : Type` field, `Λ : Type`; index types `Fintype` | 1.1, 3.2 | real bodies; agree |
| `Tuple.Near`, `Tuple.ShortExact` | same | 1.2, 1.1 | inequality dim t ≤ dim S + δ·dim t; `Function.Exact` at the middle; agree |
| `Repertoire`, `Repertoire.size` | templates indexed by `Fin card` | 1.1 | agree |
| `Approx` | five constructors; `of_copies` has `[Nonempty I]`; `near` has `e + δ ≤ e'` | 1.3 | agree |
| `IsLight` | `[Fintype M]`; error `((n : ℝ)^30)⁻¹`, 0 at n = 0 | 1.7 | agree |
| `Gate`, `signal`, `run`, `rankFrac` | one set M at all cells; `none` for ∗ | 2.1, Conventions | agree; ρ = 0 on empty |
| `AtDepth`, `Stable`, `Packed` | recursion on depth; nonzero x; `F * T = 1` | 3.2, 3.4 | agree |
| `Approx.stable` | — | 3.3 | agree |
| `AtDepth.propagate` | `1 ≤ s`, `C.size ≤ s`, fixed A and δ | 3.5 | agree |
| `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem` | `K : Type*` | supplier's, restated | identical to the supplier's |
| `HasEuclideanPriceSystem` | `EuclideanSpace ℝ (Fin 2)` | 4.1 | agree |
| `tolerance`, `bits`, `stage`, `recipe`, `shearMatrix` | entry 1 at (p, p′) iff p = image of p′ | Conventions, 6.1, 6.2 | agree with the matrix convention |
| `RecipeExclusion` | all of G, S, I, J in `Type`; strict inequality in ℝ | 6.2 | agree, hypothesis for hypothesis |
| `recipeExclusion_of_hasEuclideanPriceSystem` | `[Infinite k]` kept | 6.2(a) | agree |
| `RecipeExclusion.of_algebra` | `[Algebra k K]`, both fields | 6.2(b) | agree |
| `recipeExclusion_of_charZero` | `[CharZero k]` | 6.2(c) | agree |
| `ReadsWith`, `not_forall_readsWith` | G = `I → J`; `0 ≤ e`; `[Nonempty S]` | 6.3 | agree |
| `IsTester`, `cap`, `IsLarge` | cells `R × Fin (n^2)`; `d ≠ 0`, `|d| < 2^n` | 7.2 | agree |
| `not_isTester` | `0 ≤ α`; a field of n² elements as hypothesis; M may be empty | 7.3 | agree |
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `.output`, `.score`, `.bound` | C commutative k-algebra; score 0 for ι empty | 8.1, 8.6 | agree |
| `Vault`, `.IsGood`, `.Corrects`, `.HasGap`, `word`, `ReadsAffinely`, `Works` | `[Fintype I]`; M finite | 8.2 | agree |
| `not_works_of_isAlgClosed` | `[IsAlgClosed k]`, `[FiniteDimensional k C]`, `n.Prime`, `[Nonempty M]` | 8.7(a) | agree |
| `exists_forall_not_works` | n chosen before C, D; `finrank k C = d`, `card D.Col = c` | 8.7(b) | agree, quantifier order as the README's "depending only on" |
| `exists_forall_not_works_of_charZero_or` | disjunctive hypothesis | 8.7(c) | agree; see C02 |

Headline theorems of the README (normal form, recipe exclusion with its characteristic-0 form, testers, detectors): all four are stated. Padding: C02 only; every definition is used by a stated theorem.

## Verified sound

- 60 declarations read (43 named, with their instances and constructors); 36 README sections and every Check read; the 39 rows above recomputed.
- 247 declaration names in the README's `Locator:` lines found in the OAI26lib files they are attributed to (each file read from the worker's cache at commit 25d68c0); the statements opened and compared for `RankTests/Approx.lean` (whole file), `RankTests/Theorem.lean` (whole file), `Rectangles/Strip.lean` (all lemma statements: constants 10, 1, 0, the rank bound τ·#(A × B), the strip conditions), `Rectangles/Recipe.lean` (`impossible`: prime characteristic, exponent 2, the class `Prices.Existence`, the constants 15 and 25), `Rectangles/Shear.lean` (`shear`, `back`, `triplet`), `Decoding/Numbers.lean` (`cap`, `Large`), `SpectralPrices/Spec.lean` (`Existence`, prime characteristic).
- OAI26TCD: Definitions 2.1–2.3 and Example 2.4 on printed p. 8, Definitions 2.5–2.6 and Theorem 2.7 on p. 9, Definition 2.11 and Lemma 2.12 on p. 10, Corollary 2.14 on p. 13, Theorem 2.20 and Lemma 2.21 on p. 15, Corollary 2.22 on p. 17, Section 7 on p. 35, Subsections 7.2–7.3 on p. 37; the five bullets of the comparison with Theorem 2.7 (signs ±1, s + 1 columns, s ≍ t² a prime power, log dim W = o(st), Definition 2.3) agree with the text.
- 30 Mathlib and 15 Tau Ceti declarations of the supplier contracts opened at the pins and found with the stated content, every one that the contracts give with a file path included (among them `Matrix.rank_map`, `Matrix.kroneckerPi_mul`, `TauCeti.QuiverRep.exists_arrowExtension_iso_fixing_ends` with the first argument the quotient, `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `GaloisField.card`, `one_add_mul_le_pow`). No lemma on the rank of a Kronecker product or of a block-diagonal family exists at either pin or in any roadmap, so 1.5 has no other owner.
- 14 supplier citations checked (table above); no gap, no addition (`additions.json` is empty), no upward edge, no cycle.
- Ownership by object searched in the roadmaps on main and the open pull requests for: approximable tuples, recipe exclusion, Euclidean price systems, ranks of Kronecker products of families. No second owner.
- Policy: no pull-request numbers, no process narrative, no machine paths, no extraction line numbers in the README or the Lean file; every section has a `*Needs:*` line and a locator.

## Not verifiable

- 8.6(c) and (f): the routes were read and are coherent with 8.5(iv), (vi) and with `Compression/Correct.lean` and `Compression/Program.lean` by declaration name, but I did not re-derive the linkage of the masked families or the multilinearity of the entries of Ω_T in full.
- The identification of the library's `Price K S` with the dual-test price of ArithmeticTensorPricesPartII §8.4 (README line 28): §8.4 exists and cites the library files for it; I did not open those files.
- "over an algebraic closure of 𝔽_p" in the comparison with OAI26TCD: the extraction of the manuscript loses the overline (OAI26TCD line 356), so the base field of its Section 2 was not confirmed from the text.
- No Lean was elaborated in this pass; the comparison of types rests on the elaborated signatures supplied with the job.

## Questions for the author

- none

## Source issues

- none

Source independence: 14 passages compared with 2 sources (11 docstrings of `Suggested.lean` against those of OAI26lib's `Approx.lean` and `Theorem.lean`; README 1.3, 2.1 and 7.3 against OAI26TCD Definitions 2.3 and 2.5 and Theorem 2.7), none shared in prose (the Lean declarations are another matter: see the human reviewers' section); largest share OAI26lib, all 36 `Locator:` lines (OAI26TCD is cited only in Scope and ownership); contents compared with OAI26lib's folder layout (Approx, MatrixTuples, Rectangles, Decoding, Compression, Theorem): independent at the level of layers (Layer 1 draws on Approx, MatrixTuples/Base, MatrixTuples/Lift and Theorem; Layer 2 on MatrixTuples/Gate and Decoding/Gang; Layer 6 on Rectangles/Recipe and Decoding/Letters; Layers 4 and 5 split Rectangles), the order being forced by the `*Needs:*` lines 1 → 2, 3 → 6 and 4 → 5 → 6 → 7 → 8.

Research link: Layers 7–8 are the rank-test and detector exclusions that OpenAI (2026), "The Tate conjecture for divisors in positive characteristic", uses in another form (its Theorem 2.7 and Section 7), and that the openai/math library states as `Coding.Theorem`; rests on the README's comparison paragraph and on both sources, read.

Scope: POSSIBLY OUT OF SCOPE — field: mathematics (linear algebra, tensor prices). No refereed source: both sources are unrefereed (OpenAI Math Release preprint, 2026, and its Lean library, read at commit 25d68c0). Maintainers' decision 1 covers what openai/math carries: tuples, approximability, the normal form, recipes, testers, detectors, in prime characteristic under the library's price class. The characteristic-0 forms (6.2(c), 8.7(c)), the base changes (1.6, 6.2(b), 8.3) and general abelian groups in 5.3–6.2 are the roadmap's own, in neither development.

## For the human reviewers

- **Scope.** README line 29 lists what has no counterpart in OAI26lib: 1.6, 3.1 beyond tuples, symmetry in 1.2, base change in 1.7, 5.3 beyond exponent 2, 6.2(b)–(c), 8.3. Headlines 6.2(c) and 8.7(c) are among them; no refereed source states them.
- **Scope.** The cited authors are OpenAI (both sources); no name matches the pull request's author. The statements above are written by the roadmap itself, with full routes, from SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, both still open pull requests.
- **Licence.** `Suggested.lean` lines 64–158 (`Tuple`, `ofMatrices`, `pi`, `prod`, `copies`, `Near`, `Approx`, `IsLight`) agree in names, binders and bodies with `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Approx.lean` and `Theorem.lean` of openai/math; the manifest records Apache-2.0.
- **Licence.** `Suggested.lean` lines 421–428 and 529–598 (`cap`, `IsLarge`, `Vault`, `IsGood`, `Corrects`, `HasGap`, `word`, `ReadsAffinely`, `Works`) likewise follow `Decoding/Numbers.lean` and `RankTests/Theorem.lean` of the same repository, with fields and hypotheses in the same order.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a3b909789e51f20c84c571f8de79edad546e1cc7", "job": "RT-RankTestsAndBlockApproximation~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
