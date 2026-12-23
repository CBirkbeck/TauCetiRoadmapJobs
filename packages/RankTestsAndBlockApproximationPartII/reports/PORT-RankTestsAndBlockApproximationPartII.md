# PORT-RankTestsAndBlockApproximationPartII

- Branch: `roadmap/rank-tests-and-block-approximation-part-ii`
- Head commit: `7d47d0bff113e7633b9da082cb50215f3ef297a3` ("RankTestsAndBlockApproximationPartII: roadmap (README, Suggested.lean, metadata)"), on top of `d58de252f` (the two supplier additions, DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5, applied by the worker before the port).
- Files: `TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.RA"`, `core = true`). Nothing outside the folder is changed by the port commit.

## Build

`lake build TauCetiRoadmap.RankTestsAndBlockApproximationPartII.Suggested`:

```
⚠ [3181/3182] Built TauCetiRoadmap.RankTestsAndBlockApproximationPartII.Suggested (4.6s)
Build completed successfully (3182 jobs).
```

11 warnings, all `declaration uses `sorry`` (lines 55, 142, 153, 164, 467, 473, 479, 485, 495, 505, 513), one per theorem; no other message.

## Gate

```
gate RankTestsAndBlockApproximationPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
```

Dependency check:

```
depcheck: 93 roadmaps, 390 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against cf28db735f91 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap proves the extraction theorem: the linear algebra by which a good code yields, up to an error 1/N, a tuple of endomorphisms in the sense of RankTestsAndBlockApproximation. Its end goal is two positive-characteristic theorems that DivisorClassesOnSurfacesOverFiniteFields states given named inputs. Over a finite field, line-bundle classes span the Frobenius-fixed part of the ℓ-adic H²(1) of every smooth projective scheme of dimension at most 2. Over a global function field, every abelian variety has a finite Tate–Shafarevich group and satisfies the Birch–Swinnerton-Dyer rank and leading-coefficient formula. The extraction theorem reaches the first through the compression of jets of TwistedBundlesAndHermitianPencilsPartIV. TwistedBundlesAndHermitianPencilsPartV uses that compression to derive the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the theorem.

The objects are these. A corner is a space with two commuting nilpotent endomorphisms, hence a module over k[x, t]/(x^m, t^B). A code is a space of sections evaluated at 2d corners. A code is good of rank r when its corners have the right size and its sections interpolate any values modulo every allowed staircase.

The roadmap proves four groups of results:

- corners of the right size are free, with exact dimensions and opposite-monomial tests for their quotients by staircases and tails;
- goodness follows from layer-by-layer interpolation and passes to extensions obeying the laws, to finite products and to iterated extensions;
- over every field with at least 2d elements, frames chosen in strip spaces give an extractor;
- as a general statement of linear algebra, finitely many surjections onto spaces of one finite dimension are simultaneously bijective on a subspace, whenever there are fewer of them than elements of the field.

Two general statements of commutative algebra that the corners use are added to their suppliers: the length test for freeness over rings of finite length (DeformationAndDerivedPatchingAlgebra §7.11) and the monomial ideals of truncated polynomial rings with their annihilators (ZeroDimensionalIdeals §2.5). The theorem is the linear-algebra form of Section 11 of an unrefereed, machine-written manuscript, and the routes are written out from Mathlib, Tau Ceti and the cited roadmaps. Nothing here asserts the manuscript's inputs.

AI assistance: Claude (Opus 5.5) performed the port, the source, citation and ownership checks, the mathematical self-review and the Lean signature validation.

## Dependencies still in pull requests

- RankTestsAndBlockApproximation (§§1.1–1.3: tuples, short exact sequences, products and repertoires; nearness; approximability). It is the last roadmap before this one in the merge order.

The README also names, outside every `*Needs:*` line, roadmaps that are not on main:

- DivisorClassesOnSurfacesOverFiniteFields, open (its §8.2 and §8.4, in Downstream consumers and Scope and ownership);
- RankGapsOnThickCrossesPartII, open (its §§15.2 and 15.3, in Downstream consumers);
- TwistedBundlesAndHermitianPencils, open;
- TwistedBundlesAndHermitianPencilsPartIV, open;
- TwistedBundlesAndHermitianPencilsPartV, a board package;
- BabaiInvariantGroups, open (Scope and ownership).

These are consumers, comparisons or neighbours, not suppliers, and the dependency check reports no edge to them.

## What changed in the port

The package README was already in the upstream order (Summary, How to read the build, Conventions, Layers 1–6, Downstream consumers, Scope and ownership, Exact supplier contracts, References), so no section was moved. Changes:

1. **Review C01 (small correction), applied.** Now that the two supplier units are on the branch, the `*Needs:*` lines of 2.3 and 2.5 cite `DeformationAndDerivedPatchingAlgebra §7.11` and that of 2.4 cites `ZeroDimensionalIdeals §2.5`, instead of the whole layers (Layer 7, Layer 2). The section check passes with these ids.
2. **Review N01 (format note), applied.** The Summary's extraction bullet said "four properties" while 3.5 has five. It now says "five properties", with (dim) and (frames) split into two bullets.
3. **6.1, cite rather than restate.** The item "t ≅ u gives t × v ≅ u × v" is the two-family case of RankTestsAndBlockApproximation §1.1. It is no longer listed among the items to prove. A sentence after the list cites it, and the routes of 6.2(b) and (c) cite §1.1 where they reorder products. Item references were renumbered accordingly: the Check "Zero kernel term" now says "second item", and the Scope line on 6.1 was reworded.
4. **Needs lines of 3.1 and 3.4.** The parenthetical remarks "(for the last Check only)" and "(for the first Check only)" were moved out of the `*Needs:*` paragraphs into a prose sentence after each. The needs are unchanged (3.1: 2.4; 3.4: RankTestsAndBlockApproximation §1.1; 2.1, 2.4, 3.1, 3.2, 3.3).
5. **Conventions and the Lean docstring.** "6.5(b) follows in one step from the definitions" became "follows directly from the definitions …, by the product rule and then the near rule". It takes two rules of approximability, not one.

**What moved from the Lean to the README:** nothing. The package's `Suggested.lean` already met the Lean form, and its 11 theorems are the headlines: 1.1, 2.3(a), 2.4(a), 2.4(b), 4.1, 4.2, 4.3, 4.4, 6.4, 6.5(a) and the second claim of 6.5(c). The definitions are only those the headlines need. The restatement of Part I's `Tuple`, `Tuple.pi`, `prod`, `copies`, `Near`, `ShortExact`, `Repertoire` and `Approx` agrees, body for body, with the Lean file at Part I's open head, in this roadmap's namespace. No fully qualified name of Part I is reused, and no roadmap module is imported. Only the module docstring's sentence about 6.5(b) changed (point 5). Imports (`Mathlib.Basic.Real.Basic`, `Mathlib.LinearAlgebra.FiniteDimensional.Defs`, `Mathlib.Order.CompletePartialOrder`) all exist at the pin. `Mathlib.Data.Real.Basic` is a deprecated module that re-exports the first.

**Binder check.** I appended `#check @name` for the 11 theorems and the definitions with arguments to `Suggested.lean`, built once and then restored the file. Every hypothesis of each README statement is in the elaborated type:

- `exists_submodule_forall_bijective`: no finiteness on X, `↑(Fintype.card I) < ENat.card K`, and the `Z i` finite-dimensional of `finrank` n;
- `Corner.Size.*`: `A.Laws m B`, `A.Size m B r` and `0 < m * B`;
- `Code.ShortExact.good`: both goodness hypotheses and `D.Laws q`;
- `exists_extractor`: `↑(2 * d) ≤ ENat.card k`, with d ≥ 2 the field `Setup.two_le`;
- `Extractor.approx_of_copies`: `[Nonempty I]`.

Nothing changed as a result.

## Supplier replacements and duplication removals

- No target was deleted. The one restatement of another roadmap's statement (6.1's second item, Part I §1.1) is now a citation. The Scope and ownership line on 6.1 records what Part I states and what 6.1 adds.
- **Library names checked at the pins.** Every Mathlib and Tau Ceti declaration the README names was confirmed in the pinned sources with its namespace and file, or by `#check`:
  - `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, whose hypothesis is `s.card < ENat.card K`;
  - `Submodule.exists_linearEquiv_restrict_eq`, which asks only `[FiniteDimensional K W]`;
  - `LinearMap.exists_rightInverse_of_surjective` (`Mathlib/Algebra/Module/Projective.lean`), with free modules projective;
  - `Algebra.isMulCommutative_adjoin` (`Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean`) and `IsLocalRing.length_restrictScalars` (`Mathlib/RingTheory/LocalRing/Length.lean`);
  - Tau Ceti `MonomialOrder.isGroebnerBasis_self`, `MonomialOrder.standardMonomials`, `MonomialOrder.IsGroebnerBasis.basisQuotient`, `Submodule.exists_isCompl_isCompl_of_finrank_eq`, `LinearMap.exists_injective_comp_of_surjective` and `TauCeti.exists_linearEquiv_comp_eq_of_injective`.
- **Duplication sweep, by object.** I searched main and the open heads with `roadmaps grep`, and the pinned Tau Ceti `LinearAlgebra/Submodule/` and `LinearAlgebra/FiniteDimensional/` files by hand, for:
  - opposite monomials and annihilators of monomial ideals: no match anywhere;
  - staircases: other objects only;
  - common complements: two-object complements inside routes (LieGroupoidsPoisson, ReductiveGroups, GeometryOfNumbersAndQuadraticArithmetic formations, HomotopySpheres) and Tau Ceti's two-subspace form, which is cited;
  - equal kernels: other objects (C*-algebras, continuous homomorphisms in ArithmeticStatisticsPartI, p-adic Hodge parameters) and Tau Ceti's injective case `TauCeti.exists_linearEquiv_comp_eq_of_injective`, which is cited;
  - the length test: only DeformationAndDerivedPatchingAlgebra §7.11, the addition;
  - extractors and the truncated ring k[x, t]/(x^m, t^B): only the consumer TwistedBundlesAndHermitianPencilsPartIV;
  - synthesis maps: only the frame synthesis of OperatorTheory/PrincipalAngles, another object.

  Tau Ceti's `ProperCover.lean`, `Compl.lean` and `Kernel.lean` hold no family form of 1.1 and no form of 1.2. Nothing was removed.
- **Ownership against open pull requests.** I read the closest roadmaps of `scratch/overlaps.md`: TwistedBundlesAndHermitianPencilsPartIV, RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields at their heads, and MultivariateSignDetermination, ZeroDimensionalIdeals and ComprehensiveGroebnerSystemsAndCovers on main. Corners, codes, goodness, frames of codes and extractors are owned here alone. Part IV cites this roadmap's §§3.1–3.3, 4.1–4.4 and 6.4 by these ids. The overlaps file lists no pull request that changes this roadmap, no dropped id and no second copy.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GroebnerGeometry §1.2 | main, "Normal forms and the standard-monomial basis" | yes: the standard-monomial basis for a Gröbner basis with unit leading coefficients, realised by the cited Tau Ceti declarations | |
| 2.3 | DeformationAndDerivedPatchingAlgebra §7.11 | branch base (supplier addition), "The length test for freeness" | yes: the local form (bound by ρ·length(A), equality exactly for free M, lifts of a basis of M/𝔪M a basis) and the algebra form (length = k-dimension, length(A) = dim_k A) | |
| 2.4 | ZeroDimensionalIdeals §2.5 | branch base (supplier addition) | yes: for free A_e-modules F of rank ρ, 𝔞F is the common kernel of the opposite monomials of N(𝔞), and dim F/𝔞F = ρ·#N(𝔞); e = (m, B), m, B ≥ 1 | |
| 2.5 | DeformationAndDerivedPatchingAlgebra §7.11 | as above | yes: the first statement (n generators, equality exactly for a basis) and the algebra form for A_(a,b) | |
| 3.4, 5.4, 5.5, 5.7 | RankTestsAndBlockApproximation §1.1 | open head | yes: tuples, maps, isomorphisms, short exact sequences, products | |
| 3.5 | RankTestsAndBlockApproximation §§1.1–1.3 | open head | yes | |
| 5.6 | RankTestsAndBlockApproximation §1.2 | open head | yes: nearness; 1-nearness of tuples of equal dimension with S = 0 (a Check there) | |
| 6.1 | RankTestsAndBlockApproximation §§1.1 and 1.2 | open head | yes: products of termwise isomorphic families; isomorphic tuples 0-near; composition with errors added | |
| 6.2 | RankTestsAndBlockApproximation §§1.1 and 1.3 | open head | yes: the five rules, passage to isomorphic tuples, copies | |
| 6.4, 6.5 | RankTestsAndBlockApproximation §§1.2 and 1.3 | open head | yes: symmetry (§1.2); product, near and copies rules (§1.3) | |

Outside the `*Needs:*` lines, every cited section was confirmed to exist and say what the README uses:

- DeformationAndDerivedPatchingAlgebra §7.5 says that lifted residue generators span across a nilpotent ideal with no finiteness hypothesis;
- DivisorClassesOnSurfacesOverFiniteFields §8.2 is "Crosses, corners, frames and letters", and its §8.4 states J7;
- RankGapsOnThickCrossesPartII has §§15.2 and 15.3 under those ids;
- TwistedBundlesAndHermitianPencils §4.5 is the exclusion statement, assigned there to Part V.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (Lean `↑(Fintype.card I) < ENat.card K`) | 𝔽₂², three lines; two lines; I = ∅; K^(ℕ), W₁ = {x₀ = 0}, W₂ = {x₁ = 0} | three lines: 3 < 2 false, every line of 𝔽₂² is one of them, no complement; two lines: 2 < 2 false, the third line is a common complement; I = ∅: U = 0; K^(ℕ): U = K(e₀ + e₁) meets each W_i in 0 and spans with it; Mathlib's hypothesis `s.card < ENat.card K` (Union.lean, l. 33–34) | holds; strict bound not sharp, as the Check says; the irredundant-cover argument gives ≥ #K + 1 members | none |
| 1.2 | α = id_k, β = axis k → k²; Z = X = Y = k^(ℕ), β the shift; α = β = 0 | kernels 0 = 0 with dims 1 ≠ 2; u = β misses e₀; every isomorphism works | isomorphic targets and finite-dimensional α(Z) both needed | none |
| 2.1 | A_(2,3); m = 0; k⁴ with x = t = 0; A_(2,2) staircases | box 6 = 2·3 against 12 = 3·4; (x,t)^4 = 0 as i + j = 4, i ≤ 1 forces j ≥ 3; X⁰ = 1 in the ideal, ring 0; head dimension 4 > 1; stair(1,0) = tJ + xJ = 𝔪J, stair(0,1) = J | holds | none |
| 2.2 | A_(2,2), f(1) = 1 and f(1) = x | bijection k⁴ → A_(2,2); image span{x, xt} of dimension 2 | surjectivity onto J/𝔪J needed | none |
| 2.3(a) (Lean) | m = 0, J = 0, r = 1; A_(m,B)^r | head 0 ≠ 1 without mB > 0; mB·dim head ≥ rmB ≥ mB·dim head forces dim head = r | holds; `0 < m * B` in the signature | none |
| 2.3(b) | A_(2,2), z₁₁ = 1 | syn = xt; xt·xt = x²t² = 0; opposite monomial of (1,1) is 1 and 1·xt ≠ 0 | reflection convention pinned | none |
| 2.4(a) (Lean) | A_(2,2): κ = (0,1), (1,0), and (3,1) with B = 2 | hull (0,0): stair = J, codim 0 against r·Σκ = 1; hull (1,0): codim 1, test xt kills a + bx + ct + dxt iff a = 0; hull (2,1): stair = xtJ, codim 3 = 2 + 1, tests xt, x, t give a = b = c = 0 | holds; hull needed | none |
| 2.4(b) (Lean) | A_(2,3): n = 0, 2; n = m + 1 ≤ B | J with empty test; tail₂ = t²J = span(t², xt²), codim 4 = min(2,2)·min(2,3); codim r·m·n | holds | none |
| 2.5 | A_(4,4), P = 2, a = b = 2; a = 0, P = 0 | x^(2i+i′) t^(2j+j′) meets each of the 16 box positions once, 16 = 2·2·4; laws force J = 0 | holds | none |
| 3.1 | d = 2, c = 0, h = 1, L = 14, N = 1 | b = 2·29 = 58, P = m = 3364, B = 47096, s = 23548, ds = 47096 = B; at j = m − 1, d(s − j) = 2·(6P + 1) = 40370 > 12P = 40368 | bounds hold, ds ≤ B attained | none |
| 3.2 | corners A_(m,B), S = 0; x = t = id on k^(mB) | size (q,1) as dim S = 0; family 1 at Y₀ has staircase tJ and 1 ∉ tJ, so not good; every staircase is J yet x^m = id ≠ 0 | size ≠ goodness; laws in size needed | none |
| 3.3, 4.2 | k[x,t]/(x^(2m), t^B) | dim 2mB, head of dimension 1, x^m ≠ 0 | laws of D needed (`D.Laws q` in the Lean) | none |
| 3.4 | S′ = 0; good code of rank r framing | agreement at every r ≥ dim S_A; dim V_τ = dim J/tail_P = rP² | holds | none |
| 3.5 | I = ∅ in (product) | zero code good of rank 0; two tuples of dimension 0 are 0-near (0 ≤ 0 + δ·0) | holds | none |
| 4.1 | rank 0; j = m | zero corners and sections; u = 0 as x^m = 0 | holds | none |
| 4.3, 4.4 | I = ∅; A × A; Iter(A, 2, A × A) | rank 0 = empty sum; corners 2rmB; first inclusion and second projection give the extension | ranks agree | none |
| 5.1 | smallest setup; side H, a = 0, j = 0; side V, a = 1, j = 0 | strips 40310, 6728, 0, 0 (sum 47038, plus taper 58 = 47096 = d·s); 58, 58, 58, 46864 (sum 47038); credit(a) > 3dP − P = 5P ≥ b; Σ taper = Pb + b(b+1)/2 ≤ Pb + P, at the smallest setup 195112 ≤ 198476 | identities hold | none |
| 5.2 | smallest setup, r = 1; (d) at a + b′ = h − 1 | dim St ≤ 11316496 + 195112 = 11511608; b·rPb = rP²; t-exponent > (L + h − 1 − a − b′)P ≥ LP exactly when a + b′ ≤ h − 1 | holds | none |
| 5.3, 6.4 (Lean `↑(2*d) ≤ ENat.card k`) | d = 2: 𝔽₃, 𝔽₄, infinite k | weight-0 sites 2 (H) and 3 (V); 3 < 4 true, 3 < 3 false; 4 ≤ ⊤ | #k ≥ 2d is what 1.1 needs | none |
| 5.4 | smallest setup, r = 1 | dim J_(Y_i) = 3364·47096 = 158430944 = 14·3364² = hL·rP²; 28 letters | 2.5 applies | none |
| 5.5(a) | letters with a + b < h | the route gives equality of whole families through Φ^G_i, so p(0) = 0 where op^F vanishes | holds | none |
| 5.6 | smallest setup, r = 1 | per side br + br(P + 2cm) = 195170 ≤ brP(2ch + 2) = 390224; total 29·58·3364·2 = 11316496 = P²; 1 + P + 2chP ≤ P(2ch + 2) iff P ≥ 1 | count attained at the least b | none |
| 5.7 | (a) ranks r, t | memories rP², (r+t)P², tP²; g(f(y) + l(y′)) = y′ | holds | none |
| 6.1 | t = 0; t^(I ⊔ J) | 0 → u → v short exact iff g iso; (#I + #J)·dim t on both sides | holds | second item now cited (point 3) |
| 6.2 | I = ∅; repertoire {0} | v^∅ = 0 would let 0 descend to every v; each of the five rules keeps dimension 0 | nonempty I needed and stated | 6.2(b), (c) cite Part I §1.1 |
| 6.5 | (b); (c) with I = ∅ | (b) needs the product rule, then the near rule; E(A^∅) of dimension 0, approximable with every error | holds | "one step" corrected (point 5) |
| §7.11 unit | k[ε]/(ε²): k, A × k, A²; 𝔽₄ over 𝔽₂ | lengths 1 < 2, 3 < 4, 4 = 4; length 1 against dimension 2 | finite length and residue degree 1 needed, as its Checks say | none |
| §2.5 unit | e = (2,2): (x), (x − y) | N(x) = {(0,0),(0,1)}, tests xy and x cut out span(x, xy) = (x); y is killed by y but not by x; (x − y)(a + bx + cy + dxy) = a(x − y) + (c − b)xy, annihilator span(x + y, xy) | holds; generation by monomials needed | none |

Context: every standing hypothesis is in the declaration's own signature (binder check above). Generality: the README and the Lean agree for every stated headline. Vacuity: every theorem mentions the roadmap's objects, and no hypothesis contains its conclusion.

## Unresolved

- **Length of the opening overview.** The text before `## How to read the build` has 676 words, above the "about 500" the README shape suggests for a long roadmap. Every sentence carries a headline with its hypotheses or a neighbour, and the accepted review raised only the property count. It was left as accepted.

## Untrusted text

Nothing read (package, reviews, other roadmaps, tool outputs) asked for an action outside this brief.

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Scope / Owned elsewhere (Part I's Notation and §1(a)–(c); GroebnerGeometry §1.2; DeformationAndDerivedPatchingAlgebra §7.5; Mathlib lemmas) | Conventions (Tuples); Exact supplier contracts; 2.1; remark after 2.2 | cited: RankTestsAndBlockApproximation §§1.1–1.3, GroebnerGeometry §1.2, DeformationAndDerivedPatchingAlgebra §7.5 |
| §1 Corners | 2.1 | reworded |
| §2(a) | 2.2 | reworded |
| §2(b) | 2.3(a) | reworded (every section of sq₁, as the filed route shows) |
| §2(c) | 2.3(b) | same |
| §2(d) | 2.4(a), "In particular" | reworded: every κ through the hull, filed antitone form and test kept |
| §2(e) | 2.4(b), "In particular" | reworded: every n, filed n ≤ m, B form and test kept |
| §2(f) | 2.5 | same |
| §2 Check | Checks of 2.4 and 2.5 | reworded |
| §2 Needs, addition to DeformationAndDerivedPatchingAlgebra (length test) | DeformationAndDerivedPatchingAlgebra §7.11 | moved to the end of that layer; "nonzero" dropped (also true over the zero ring); algebra form read in ℕ ∪ {∞} |
| §2 Needs, addition to ZeroDimensionalIdeals (monomial ideals of A_e) | ZeroDimensionalIdeals §2.5 | moved to the end of its Layer 2 (after §2.4, not beside §2.1) |
| §3 | 3.1 | reworded (2 ≤ b, stronger than the filed 1 ≤ b) |
| §4 | 3.2, 3.3 | reworded |
| §5(a)–(c) | 3.4 | reworded |
| §6(a) | 3.5 | reworded |
| §6(b)(i) | 4.1 | reworded |
| §6(b)(ii) | 4.2(c) | reworded |
| §6(b)(iii) | 4.4 | reworded |
| §6(b)(iv) | 4.3 | reworded |
| §6(b)(v) | 6.4 | reworded: #k ≥ 2d, the filed infinite-field form kept as "In particular" |
| §6(c) | 6.5(a)–(c), 4.3 (A^I good of rank #I·r), 4.4 (isomorphic codes) | reworded |
| §6 Check | Checks of 3.3, 3.5, 4.2, 4.3 | reworded |
| §7 | 4.1 route | moved |
| §8(a)–(c) | 4.2, 4.4, 4.3 | moved |
| §9(a)–(e) | 5.1, 5.2 | moved |
| §10(a) | 1.1 | moved (filed status "general statement, to move to a roadmap of its own" carried as "belongs with these two-map forms in the linear algebra of Tau Ceti"); both its forms, for every X |
| §10(b)–(d) | 5.3, 5.4 | moved |
| §10(e)–(f) | 5.5 | moved |
| §11 | 1.2 (step (1)), 5.6 | moved |
| §12(a)–(b) | 5.7 | moved |
| §13(a) | 6.1, 6.2 | moved (in 6.1, the compatibility of ≅ with products is cited from RankTestsAndBlockApproximation §1.1 rather than listed) |
| §13(b) | 6.3 | moved |
| §13(c) | 6.4 | moved |
| §14 | Scope and ownership, comparison with the manuscript | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded: end goals of DivisorClassesOnSurfacesOverFiniteFields, chain through TwistedBundlesAndHermitianPencilsPartIV, PartV and TwistedBundlesAndHermitianPencils |

Citations as filed: "Part I" is RankTestsAndBlockApproximation §§1.1–1.3 at its head. The filed "DivisorClassesOnSurfacesOverFiniteFields §7(b)" (letters in the manuscript's form) and "the joint stated in … §7" follow that roadmap's text to its §8.2 and §8.4 (J7) at the head of its open pull request, where that text now stands. The filed "ZeroDimensionalIdeals, addition beside its §2.1" stands as §2.5 at the end of Layer 2, the place the addition rule allows. No row reads `corrected:`, since no report under `reports/` carries one. No filed statement is NOT CARRIED.

## Beyond the filed text

- frames and extractors over every field with at least 2d elements (5.3, 6.4);
- staircases for every κ through the hull, and tails for every n (2.4);
- 6.1 as a section of its own;
- transport along equal kernels as its own section, with isomorphic targets and α(Z) finite-dimensional (1.2);
- the direct derivation of the basis and locality of A_(m,B) (2.1);
- the Checks and boundary cases;
- the Lean file;
- the consumer list and the Summary's chain through them;
- the Tau Ceti cases of 1.1 and 1.2;
- the Checks of the two units.

The port added no mathematics. Its edits are citations, wording and a corrected count.

## Doubts about the filed text

- The filed algebra form of the length test ("the length of an A-module is its k-dimension") fails for an infinite-dimensional module when read with the filed convention dim = finrank: the length is ∞ and finrank is 0. The filed convention restricts dimensions to finite-dimensional spaces, so this is a matter of reading. The unit states the form in ℕ ∪ {∞}, which contains the filed case.
- The filed status "proved in the collection's Lean development" was not checked against the library in this port. The development was not opened; the package review read the ten files as text at their locators, and nothing was built. The status stays as filed.


Pull request: #8265 (roadmap/rank-tests-and-block-approximation-part-ii at 7d47d0b)
