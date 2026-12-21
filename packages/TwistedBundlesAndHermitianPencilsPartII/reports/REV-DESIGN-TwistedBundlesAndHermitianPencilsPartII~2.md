<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41841#issuecomment-7927244118 -->
Review (claude) of c9e1711

Verdict: needs_changes

**Source independence:** 16 passages compared with 4 sources, none shared; largest share OAI26lib, 10 of the 10 Locator blocks of the layers (OAI26TCD carries 9 comparison locators, the two Stacks chapters 5); contents compared with OAI26lib (the import list of its top file and the 57 files opened) and with the contents page of OAI26TCD: independent.

**Research link:** the positioning, the pencil and the Hermitian endpoint are the surface geometry behind the deformation input to the Tate conjecture for divisors over finite fields and the function-field Birch–Swinnerton-Dyer formula of OpenAI (2026); this rests on the README's Summary and Downstream consumers and on OAI26TCD §8 (pp. 40–45) and Theorem 3.11 (p. 21), which I read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal collection: positioning, pencil, Chern-class and endpoint declarations were opened. The field is algebraic geometry; the construction connects to the Tate and function-field BSD programme in OAI26TCD. Its bottom layer uses native schemes and line bundles. This scope decision does not certify the proofs or unresolved suppliers.

1. **F01** (P2) The Check of 2.2 on the quadric surface is false in characteristic 2: the projection from a point is branched along a line there, not a conic

   A reader who tests the positioning on this example in characteristic 2, the characteristic of one of the roadmap's own endpoint examples, finds a different branch curve, and for a badly chosen flag no sheet at all. Section 2.2 opens with "Let k be algebraically closed" and puts no condition on the characteristic, and its second Check (line 525) says that the projection of the quadric ℙ¹_k × ℙ¹_k from a point off it "is a double cover of ℙ²_k branched along a conic". For a smooth quadric {q = 0} ⊂ ℙ³ and a centre P off it, the fibre over the line through P and v is cut out by s²·q(P) + s·B(P, v) + q(v), so the cover ramifies where B(P, v) = 0. In characteristic ≠ 2 the branch locus is the conic B(P, v)² = 4·q(P)·q(v). In characteristic 2 the form B is alternating and nondegenerate, so B(P, ·) is a nonzero linear form vanishing at P, and the branch locus is a line. Explicitly, over a field of characteristic 2 take t² + x·t + y·w = 0 in coordinates (x : y : w : t): the partial derivatives x, t, w, y have no common zero, the centre (0 : 0 : 0 : 1) is off the surface, the derivative in t is x, and the cover is ramified exactly over the line {x = 0}, where the fibre is the single point t² = yw. In this instance, with the flag as written, D_S → ℙ¹ is purely inseparable and both corner fibres are one nonreduced point, so there is no sheet.

   The smallest change: write "in characteristic ≠ 2 the projection … is a double cover of ℙ²_k branched along a conic", and add that in characteristic 2 the cover is still separable of degree 2 but ramified over a line, so that the coordinates must be chosen with the line {x = 0} different from that line. Tested on the instance above: after the change of coordinates that makes y the first coordinate, the flag curve is {t² + x·t = 0}, a line pair, so the choice must be general in the sense of 2.2(a), which gives D smooth; with such a choice the Check holds in every characteristic. The Layer 2 Example that quotes this Check (line 568) needs no change beyond it.

**Summary.** Changes are needed, for one sentence: the Check of 2.2 on the quadric surface asserts a branch conic for every algebraically closed field, and in characteristic 2 the branch locus is a line. It is the same pattern the first round found in the endpoint examples (a missing hypothesis on the field), in a place the repair did not reach. Everything else was recomputed and resolved and stands: the four applied repairs are correct, the disputed finding on the flags and panels is settled by the supplier's text, all 26 pinned declarations and all cited supplier sections exist and state what is used, and every locator of the ten sampled sections was found. There are four small corrections and one format note, none blocking.

Source independence: 16 passages compared with 4 sources, none shared; largest share OAI26lib, 10 of the 10 Locator blocks of the layers (OAI26TCD carries 9 comparison locators, the two Stacks chapters 5); contents compared with OAI26lib (the import list of its top file and the 57 files opened) and with the contents page of OAI26TCD: independent.

Research link: the positioning, the pencil and the Hermitian endpoint are the surface geometry behind the deformation input to the Tate conjecture for divisors over finite fields and the function-field Birch–Swinnerton-Dyer formula of OpenAI (2026); this rests on the README's Summary and Downstream consumers and on OAI26TCD §8 (pp. 40–45) and Theorem 3.11 (p. 21), which I read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal collection: positioning, pencil, Chern-class and endpoint declarations were opened. The field is algebraic geometry; the construction connects to the Tate and function-field BSD programme in OAI26TCD. Its bottom layer uses native schemes and line bundles. This scope decision does not certify the proofs or unresolved suppliers.

## The findings of the first round

- **F01 (flags and panels have no supplier), disputed by the repair: settled, the dispute holds.** RankGapsOnThickCrosses is a new roadmap in an open pull request, earlier in the merge order than this roadmap, and its README is readable at that head. Its §1.1 defines a flag ("line bundles `H_x` and `H`; a section `x` of `H_x` and sections `y`, `w` of `H` such that `x`, `y`, `w` have no common zero"; marks over the open `U_z` where `z := y + w` generates), and its §1.2 defines "lies over `π` in degree `d`", split flags and panels with exactly the conditions 3.1(e)(i) proves (`π` projective, `H` ample, `X` and `D` integral, `dim X = 2`, `dim D = 1`). The section check now reads that head and reports no unresolved citation.
- **F02 (the endpoint quadric needs a square root of −1): repaired.** Layer 1 Examples: "over a field of characteristic ≠ 2 containing an element i with i² = −1"; the Layer 3 Example and the Check of 4.1 carry the same hypothesis, and the 𝔽₃ control is added. Recomputed: T² + 1 at 0, 1, 2 in 𝔽₃ is 1, 2, 2. The repair also caught the degree-3 example (𝔽₄ ⊆ k); recomputed: T² + T + 1 at 0, 1 in 𝔽₂ is 1, 1. The same pattern survives in one more place: R01 below.
- **F03 (generators of the twisted ideal used for the untwisted Rees algebra): repaired.** "The t_i lie in the degree-one piece I·H of the twisted Rees algebra ⊕_j I^j ⊗ H^j … not in the degree-one piece I of ⊕_j I^j." Recomputed: φ_(v·e)(a ⊗ e^j) = φ_(v·e)(a·v^(−j) ⊗ (v·e)^j) = v^(−j)·a, and φ_(v·e)(s) ⊗ v·e = v^(−1)φ_e(s) ⊗ v·e = φ_e(s) ⊗ e.
- **F04 (a blow-up chart is not an affine space over a chart of the base): repaired.** "The charts of X′ are affine spaces over k, not over the charts of X: b is not smooth (Checks)." The route now uses étale coordinates and flat base change of the blow-up; both Tau Ceti declarations it names exist at the pin. Recomputed: the chart (u, t) ↦ (u, ut) has fibres {u = 0} ≅ 𝔸¹ over (0, 0), the point (1, 0) over (1, 0) and ∅ over (0, 1).
- **F05 (the filed universe-0 convention replaced): repaired.** Convention (i): "The statements §§7–16 of Convention (v) were filed for schemes in universe 0 … that case of each statement below is a target of this roadmap beside the general one, and follows from it by specialisation", and Convention (iv) limits "proved in the collection's Lean development" to universe 0. OAI26lib Cover.lean and Sheet.lean do state `Scheme.{0}` (OAI26lib Cover.lean line 20, Sheet.lean line 28 of their extractions).

## C01 — The Scope says ResolutionInPositiveCharacteristic is earlier in the merge order; it is later than this roadmap

In Scope and ownership (line 1034) the placement of the two new SchemeAndStackFoundations sections is justified by "the sections other roadmaps earlier in the merge order add to the same layer: ResolutionInPositiveCharacteristic adds SchemeAndStackFoundations §4.26". The merge order lists ResolutionInPositiveCharacteristic at line 461, after TwistedBundlesAndHermitianPencils (line 307), behind which this roadmap is placed; RankGapsOnThickCrosses (line 169) is indeed earlier. SchemeAndStackFoundations §4.26 and AlgebraicModuliForArithmeticGeometry §§1.8–1.10 exist only at the heads of the open pull requests that add those two roadmaps (on main the layers end at §4.25 and §1.7a). Say "earlier in the merge order" of RankGapsOnThickCrosses only, and of §4.26 that an open roadmap adds it; the final ids of §§4.27–4.28 are fixed when the sections are added to the supplier, and the pull request's description should name both open roadmaps. The repair report already noted this and left it unedited.

## C02 — A gauge is defined up to isomorphism of pairs, but a family's marks are sections of its line bundle

In 3.1(a) (line 594) a gauge is "a pair g = (L_g, t_g) of a line bundle and a section, up to isomorphism of pairs", which is what makes gauges a commutative monoid. In 3.1(c) the marks are sections of (π∘p)^*L_g with τ^*m = t_g, which needs an actual pair: an isomorphism class does not determine L_g up to unique isomorphism, since the automorphisms of (L, t) are the units v with v·t = t (every unit when t = 0, and (1, v) on Spec k ⊔ Spec k with t = (1, 0)). No stated result changes, because every statement uses the ink only through a chosen pair and its good locus. Say in (c) that the ink is a pair (L_g, t_g), and in (a) that the monoid is that of isomorphism classes.

## C03 — The Summary and the consumers use the pencil over ℙ¹_k at (1 : 0) and (0 : 1); statement 3.2(d) only says "a base B"

The Summary states that two spectral sheets are contained "at the points (1 : 0) and (0 : 1), in one family of degree d over ℙ¹_k", and Downstream consumers cites "3.2(d) (a family over ℙ¹_k containing both)". Statement 3.2(d) (line 690) asserts only a base B with two places; the base ℙ¹_k, N = O(1), φ = (1 : 0) and ψ = (0 : 1) appear in its route. The route does prove the stronger form (recomputed below), so nothing is false; add to (d) the clause "one may take B = ℙ¹_k, φ = (1 : 0) and ψ = (0 : 1)", so that what the Summary and Part III use is a stated clause.

## C04 — The needs line of the proposed SchemeAndStackFoundations §4.28 describes §§4.13 and 5.9 as "ampleness and Serre vanishing on projective schemes"

In the section this roadmap adds on connectedness (line 1258), the needs line reads "§§4.13 and 5.9 (ampleness and Serre vanishing on projective schemes), and the references above". SchemeAndStackFoundations §4.13 is "Regular schemes, resolution of curves, Serre's criterion, Bertini" and §5.9 is the intersection pairing on surfaces; neither states Serre vanishing. What the route of (b) uses is Serre's criterion (normal implies S₂), which §4.13 does state, and (a) is cited from StacksVarieties Lemma 0FD9. Write the line as "§4.13 (Serre's criterion)" with the Stacks locator in the statement, drop §5.9, and drop "and the references above", which is not a prerequisite a scheduler can read.

## N01 — Two sentences speak of what was "filed"

Convention (i), line 66 ("were filed for schemes in universe 0") and Downstream consumers, line 1013 ("the statement filed there as its §7") describe the process, which a reader a year from now cannot place. "The formal library states §§7–16 in universe 0" and "its §7" say the same.

## Verified sound

This is a design: there is no `Suggested.lean`. Elaboration: not available (this lane does not elaborate), so no one-tactic probe and no `#check` audit were run. The headline theorems for the package stage are the positioning 2.2(d), the pencil 3.2(d), the Chern classes 4.2(b) and the endpoint specification 4.3(e); the digit lemma 4.3(a) is statable on abelian groups at the pins and is not a boundary case.

No `gap:` token, no "must provide" line, no machine path, no pull-request number, no `set_option`, no sorry'd data and no computational algorithm occur in the README. The four planned supplier sections are written out in full under Exact supplier contracts and were reviewed as part of the design. The sources manifest is unchanged.

### Adversarial table (values computed for this report)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Convention (ii), corners | c_Y = (0:0:1), c_W = (0:1:0); z-locus on the line | at c_Y: x = y = 0, w = z = 1; at c_W: x = w = 0, y = z = 1; z = 0 on the line only at (0:1:−1) | corners lie in U_z; the wrong corner gives a_Y = 1 | none |
| 1.1(a),(e) | d = 0, 1; Spec k ⊔ (Spec k ⊔ Spec k) → Spec k ⊔ Spec k | ranks: empty scheme 0; isomorphism 1; the control has ranks 1 and 2 | constant rank is a condition | none |
| 1.1(d)(iii) | P = T² + a₁T + a₀, s = 0; d = 0 | P^(0) = T²; scaling by s^i would give a₀, not monic; empty product = 1 | book laws hold | none |
| 1.1(f) | values (α, β) on k × k; ν : T ↦ 0 on k[T]/(T²) | Vandermonde det = β − α; for the control both values 0, det 0, kernel of ν^# of dimension 1 | distinct values needed | none |
| 1.2 Checks | T² − y² − w², T² − yw, T² − x², squaring map | corner restrictions T² − 1, T², T²; D of the squaring map {x² = 0} | first is a sheet in char ≠ 2 (roots ±1); the others are not | none |
| Layer 1 Example | endpoint d = 2 over 𝔽₃ and 𝔽₅ | T² + 1 on 𝔽₃: 1, 2, 2; on 𝔽₅: roots 2, 3 | sheet exactly when −1 is a square | none |
| 2.1(b) | h = 1, d = 65; h = 1, d = 70 | m = 9; 81 − 65 = 4², r = 4, (9H − 4E)² = 81 − 16 = 65. 81 − 70 = 11 = 3² + 1² + 1², r = 5 < 9, pairs (5, 81) → (2, 72) → (1, 71) → (0, 70) | 4(hm² − d) < 4h(2m − 1) < m² for m > 8h | none |
| 2.1 Checks | χ(O(n)) = (n+1)(n+2)/2 | 1 − 2·0 + 0 = 1 and 6 − 2·3 + 1 = 1; (H − E)² = 1 − 1 = 0 | normalisation agrees | none |
| 2.2(d) | threshold m, p ≥ 2 | p^(m+1) + 1 ≥ 2^(m+1) + 1 > m | degree p^e + 1 with e = m + 1 > 0 | none |
| 2.2(f) | ℙ² ⊔ ℙ² with the identity; spectral cover of T² − x² | D = two disjoint lines; D = double line, connected, nonreduced | both controls hold | none |
| 2.2 Check, quadric | char ≠ 2; char 2, t² + xt + yw | branch locus x² − 4yw = 0, a conic; in char 2 ∂/∂t = x, branch locus the line x = 0, fibre t² = yw one point | false in char 2 | R01 |
| 2.3 | spectral sheet R[T]/(P) | charpoly of multiplication by T in the basis 1, …, T^(d−1) is P; ν = id | recovers itself | none |
| 3.1 against RankGapsOnThickCrosses §1.2 | conditions of "over π in degree d", split, panel | d ≥ 2; π∘p flat, proper; p^*x nonzerodivisor; D → S × ℙ¹ finite flat of rank d; H_x = H; σ^*m_(b,j) = δ_(ij); projective, ample, integral, dim 2 and 1 | each is supplied by 1.2(a),(b), the sheet or the family | none |
| 3.1 Checks | (O, 2) on Spec ℤ; (O(1), x) on ℙ² | good locus D(2), pullback to 𝔽₂ is (𝔽₂, 0); good locus the complement of the line | generator, not nonzero | none |
| 3.2(c) | d = 2 and d = 3 | number of factors: δ has 2d(d−1) = 4, 12; the mark has (d−1) + (2d(d−1) − (d−1)) = 1 + 3, 2 + 10; at u = z·a_(b,i) the first product is z^(d−1)∏(a_(b,i) − a_(b,j)), so m = δ; at u = z·a_(b,j), j ≠ i, a factor is 0 | marks are sections of the ink's line with values t_g and 0 | none |
| 3.2(d) | (μ_A, μ_Z) = (1, 0), (0, 1) | base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A; symmetric at ψ; at c_b both brackets are scalings of equal polynomials | the family contains A and Z | C03 |
| Layer 3 Example | cone and endpoint quadric, i² = −1 | differences ±2(μ_A + μ_Z) and ±2(μ_A + iμ_Z); zeros (1 : −1) and (−i : 1) = (1 : i) | ink vanishes where stated | none |
| 4.1(b) Check | d = p | F_p = (T − x + y + w)^p, using −(−w)^p = w^p (p odd) and −w² = w² (p = 2) | not reduced | none |
| 4.1(c) | corners | F_d at c_Y: T^d − (−1)^d; at c_W: T^d + 1 | corner values as stated | none |
| 4.1(e) | A = X + cb; general q; q = 2 | (A + b)^(q+1) − A^(q+1) = A^q b + A b^q + b^(q+1) = X^q b + X b^q + (c^q + c + 1)b^(q+1); F = U^q a^q + U a^(q²) + W^q + W = v^q + v + (a^(q²) − a)U; with v = r + Db′, U = −(D^(q−1)b′^q + b′): r^q + r + D^q b′^q + Db′ − D^q b′^q − Db′ = 0 | identity and solution hold; D = 0 branch: r = v, b′ = −U, no division | none |
| 4.2(a) | ℙ² with the chart 𝔸²; Spec ℝ, n = 2 | H²(ℙ², μ_n) = ℤ/n = Pic/n; ψ^* an isomorphism of H²(ℝ, ℤ/2) = ℤ/2 cannot factor through 0 | positive case and control agree | none |
| 4.2 Check, Frobenius twist | η = β∘γ with ψ = id | κ(η) → κ(y) → K composes to the identity, so κ(y) ≅ K has transcendence degree 2 and y is the generic point of 𝔸² | X_S (or a conjugate) would be rational | none |
| 4.3(a) | A = ℤ², j = pr₁, ℓ = 3, t = 2, r = 2, x = (9, 5), y = 1 | 2⁻¹ = 5 mod 9, v₁ = 25 mod 9 = 7, b = (1, −1): 2·(0, 7) + 9·(1, −1) = (9, 5) | digits up to ℓ^t − 1 are used | none |
| 4.3(a), induction | t → t + 1 | digit δ + ℓv′ ≤ 1 + ℓ(ℓ^t − 1) < ℓ^(t+1); deg(D₀x − ℓ^t c′H) = D₀ℓ^t c′ − ℓ^t c′D₀ = 0 | route complete | none |
| 4.3 Checks | t = 0; ℓ = char k | ℤ/1 = 0; no isomorphism ℤ/ℓ^t ≅ μ_(ℓ^t) for t ≥ 1 | vacuous there, as stated | none |
| new SchemeAndStackFoundations §4.27 | I = O; I = 0; ℙ², a point, H = O(1); m = 1 | X′ = X embedded by a section; X′ = ∅; H⁰(I) = 0, dim H⁰(I(1)) = 2, (H − E)² = 0; Bl of a point on a curve is the curve, E = ℙ⁰ | statement and repaired route hold | none |
| new SchemeAndStackFoundations §4.28 | two disjoint planes; a curve with two simple zeros | zero scheme has 2 components in both; connectedness, resp. depth 2, fails | hypotheses needed | C04 (needs line only) |
| new AlgebraicModuliForArithmeticGeometry §1.11 | ℙ¹, n = 2; blow-up of ℙ², L = H − E, N = H | conic with O(2); (2H − E)² = 4 − 1 = 3 | Veronese and Segre conventions agree | none |
| new AlgebraicVectorBundles §4.3 | T² over k; k × k, u = (α, β) | Spec k[T]/(T²), rank 2, one point; P_u = (T − α)(T − β) | characteristic, not minimal, polynomial | none |

### Sources: the sample

All ten sampled sections were checked. For OAI26lib, 57 files were read through the sources service under the existing key (41 under SurfaceDeformation, 16 elsewhere); every declaration named in the ten Locator lines and in Convention (iii) was found in the file named, and none of the files holds `sorry` or `axiom`.

| target | passage opened | what was confirmed |
|---|---|---|
| 1.1 | Cover.lean (IsCover, pull, surjective, dim); Book.lean (Book, Casts, Spectral); names in BookBasic, BookAffine, BookCover, Casts, Charpoly, CharpolyBook, LocalIso | finite, flat, rank d at every point; surjectivity and dimension for d > 0; monic with coefficient i in L^(d−i); the universal property; existence as a class |
| 1.2 | Sheet.lean (Sheet); names in Plane.lean, Projection.lean | integral X and D, 2 ≤ d, injective corner values in k, points over the corners with those values |
| 2.1 | Adjust.lean (adjust, Saved.next, squares), Surgery.lean (step, exceptional_numbers) | very ample H of positive square, all large d; names of the one-step statement |
| 2.2 | Position.lean (Surface.position, position); TripleCover.lean (Surface.projection, with `[Infinite k]`) | algebraically closed k; an isomorphism over a nonempty open; X and D smooth; degree p^e + 1 with 0 < e, by e = m + 1; (a) for infinite fields |
| 2.3 | Projected.lean (projected) | a spectral sheet with the same corner values and ν with p_A∘ν = p_U, ν^*u_A = u_U |
| 3.1 | Family.lean (Family, Attaches, Contains); Gauge.lean (the CommMonoid instance); names in Paint.lean, Base.lean | the data of a family, attachment and the cartesian square |
| 3.2 | Pencil.lean (pencil); names in Interpolate.lean, Ink.lean | any field, two end data, a base, two distinct places, containment at both |
| 4.1 | HermitianSurfaces/Param.lean (Model.factor) | k algebraically closed of characteristic p, K of characteristic p, 1 < Q, z(s) = 1, factorisation after the e-th Frobenius |
| 4.2 | HermitianSurfaces/Chern.lean (c1) | smooth sheet with the endpoint equation, a root datum on X, every class of H² a Kummer class; the class Generic |
| 4.3 | HermitianSurfaces/Digits.lean (lattice_digits); HermitianSpec.lean (Sheet.Lattice, Hermitian); names in Lattice.lean, Proof.lean | hypotheses and the order of quantifiers of the digit lemma; the lattice; the endpoint specification for algebraically closed fields algebraic over a finite field |

OAI26TCD (page numbers read from the running heads): §8 begins on p. 40 and §9 on p. 45; Definition 8.1 and display (8.1) on p. 40 (OAI26TCD lines 2031 and 2060); Definition 8.2 and Proposition 8.3 on p. 41; Lemma 8.4 on p. 42; Lemma 8.5 on p. 44; Lemma 10.3 on p. 49, its proof ending on p. 50; Remark 10.4 on p. 50; Theorem 3.11 on p. 21. The six comparisons of "Relation to the manuscript" agree with the text (the projection to ℙ³ and the multiplication by linear forms, the affine equation z^a − z = x^a y − x y^a, the argument for (8.1) through a purely inseparable parametrisation, injectivity and purity on ℙ²). StacksVarieties Lemma 48.3 (tag 0FD9, StacksVarieties line 5173) has the four hypotheses of the new §4.28(a). StacksMorphisms tags 0892, 01VM and 01WE are on the printed pages 85, 86 and 103 (running heads at StacksMorphisms lines 3844, 3893 and 4688).

### Library declarations opened at the pins

Mathlib: `AlgebraicGeometry.Scheme.Hom.finrank_pullback_snd`, `one_le_finrank_iff_surjective` and `isLocallyConstant_finrank` (the last with `[LocallyOfFinitePresentation f]`, as the contract says) in `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`; `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` in `Mathlib/RingTheory/LocalProperties/Invertible.lean` (finite flat, rank n at every maximal ideal); `Module.rankAtStalk_eq` in `Mathlib/RingTheory/Spectrum/Prime/FreeLocus.lean`; `Matrix.aeval_self_charpoly`; `Matrix.det_vandermonde`; `AdjoinRoot.powerBasis'` (monic g); `Nat.sum_four_squares`; `AlgebraicGeometry.IsSchemeTheoreticallyDominant` with `.of_isPullback` and `.isReduced` in `Mathlib/AlgebraicGeometry/Morphisms/SchemeTheoreticallyDominant.lean`.

Tau Ceti: `TauCeti.AlgebraicGeometry.InvertibleSheaf` (`LineBundle/Basic.lean`), `FiniteLocallyFreeSheaf`, `totalSpace` (`VectorBundle/Geometric/Basic.lean`), `totalSpaceHomIso` (`VectorBundle/TotalSpace/FunctorOfPoints.lean`), `ProjectiveBundles.projectiveBundle`, `IsProjective`, `LineBundleClass.IsAmple`; `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback` (proper f, ample pullback class), `flat_of_locallyQuasiFinite_to_projectivePlane` (integral normal source of dimension ≥ 2, three-dimensional V), `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (étale residue field); `AlgebraicGeometry.Scheme.IdealSheafData.isProjective_blowupToBase`, `exists_blowupExceptionalIsoProjectiveLine_of_closedPoint` (the ideal of the exceptional divisor restricts to O(1)), `isPullback_blowupMap_of_flat`; `TauCeti.AlgebraicGeometry.etale_coordinateBlowupChartMap`. No declaration on very ample powers or composites, on spectral covers, or on an embedding of a blow-up into projective space exists at the pin, so the four new supplier sections restate nothing.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | yes, main | yes | linear schemes, the weight grading |
| 1.1 | AlgebraicVectorBundles §4.2 | yes, main | yes | relative Spec as a right adjoint |
| 1.1 | AlgebraicVectorBundles Layer 4, new §4.3 | written in this design | yes | §4.3 is free on main and at the open revision of that roadmap |
| 1.2 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | flags, U_z, D_m, pullback of flags |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | flags over a base in degree d |
| 1.2 | StableReduction §2.5 | yes, main | yes | relative ampleness |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | high powers of a relatively ample bundle are relatively very ample, closed for proper maps |
| 2.1 | SchemeAndStackFoundations §0.3 | yes, main | yes | the closed immersion of a relative Proj generated in degree one |
| 2.1 | SchemeAndStackFoundations §4.11 | yes, main | yes | modifications and strict transforms |
| 2.1 | SchemeAndStackFoundations §5.9 | yes, main | yes | χ(O) − χ(L⁻¹) − χ(M⁻¹) + χ(L⁻¹ ⊗ M⁻¹), symmetric bilinear, any field |
| 2.1 | SchemeAndStackFoundations Layer 4, new §4.27 | written in this design | yes | C01 on its number |
| 2.1 | StableReduction §4.1 | yes, main | yes | blow-ups projective, O(1) the exceptional ideal |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | the definition by an immersion into a projective bundle |
| 2.1 | AlgebraicModuliForArithmeticGeometry Layer 1, new §1.11 | written in this design | yes | not stated in §1.4, whose proof sketch only mentions the Segre construction |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes | the projection formula with the degree of the function-field extension, zero when the dimension drops |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, main | yes | E² = −1, π^*D·E = 0, pullback preserves intersections |
| 2.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | `bertini_smoothness` over an infinite field, for a generating system giving an immersion |
| 2.2 | SchemeAndStackFoundations Layer 4, new §4.28 | written in this design | yes | Stacks 0FD9 read |
| 2.2 | ModularCurves §0.9 | yes, main | yes | flatness at a quasi-finite point with Cohen–Macaulay source and regular target; local constancy of the rank |
| 2.2 | StableReduction §2.5 | yes, main | yes | with the Tau Ceti finiteness theorem |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes | as in 2.1 |
| 3.1 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | marks as sections of H ⊗ H_x^(−1) over U_z |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | split flags and panels; conditions compared in the table above |
| 4.1 | SchemeAndStackFoundations §0.9a | yes, main | yes | the certificate N·X_i^m = Σ a F + Σ b Δ(F); smooth and geometrically integral over a field where N ≠ 0 |
| 4.2 | TwistedBundlesAndHermitianPencils §1.1 | yes, open head | yes | 0 → Pic/n → H²(μ_n) → H²(𝔾_m)[n] → 0 and pullback |
| 4.2 | TwistedBundlesAndHermitianPencils §1.2 | yes, open head | yes | finite generation when H²(μ_ℓ) is finite |
| 4.2 | TwistedBundlesAndHermitianPencils §1.3 | yes, open head | yes | ker κ is the span of c₁(Pic X) |
| 4.2 | TwistedBundlesAndHermitianPencils §3.1 | yes, open head | yes | injectivity of η^* on H²(X, 𝔾_m) for noetherian integral regular X; the smooth irreducible case |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | U_z |
| 4.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | universal homeomorphisms |
| 4.2 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness for proper schemes over a separably closed field |
| 4.2 | EtaleCohomologyFoundations §F.10.2 | yes, main | yes | absolute Frobenius acts as the identity |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main | yes | the cone proposition with Y = ℙ^(m−1) gives 𝔸^m |
| 4.2 | SchemeAndStackFoundations §2.22 | yes, main | yes | Br inside the torsion of H²(𝔾_m) |
| 4.2 | PurityForFlatCohomology §7.9 | yes, main | yes | (b): injectivity for regular noetherian integral X |
| 4.2 | PurityForFlatCohomology §8.10 | yes, main | yes | named as a home only |
| 4.3 | TwistedBundlesAndHermitianPencils §1.1 | yes, open head | yes | c₁(L) = 0 iff L ∈ n·Pic |
| 4.3 | TwistedBundlesAndHermitianPencils §4.3 | yes, open head | yes | pairs, π and the long exact sequence |
| 4.3 | SchemeAndStackFoundations §3.3 | yes, main | yes | degree on a proper curve |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (i), over an arbitrary field |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes, main | yes | (b), proper over an algebraic extension of a finite field |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes, main | yes | as in 4.2 |
| new AlgebraicVectorBundles §4.3 | AlgebraicVectorBundles §§4.1, 4.2 | yes, main | yes | |
| new SchemeAndStackFoundations §4.27 | SchemeAndStackFoundations §§0.3, 0.8, 4.11 | yes, main | yes | §0.8 has `etale_coordinates` |
| new SchemeAndStackFoundations §4.27 | StableReduction §4.1 | yes, main | yes | |
| new SchemeAndStackFoundations §4.28 | SchemeAndStackFoundations §4.13 | yes, main | yes, Serre's criterion | C04: the description is wrong |
| new SchemeAndStackFoundations §4.28 | SchemeAndStackFoundations §5.9 | yes, main | not used | C04 |
| new AlgebraicModuliForArithmeticGeometry §1.11 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | |

Comparison-only citations resolved: K3Surfaces §0.2 (its rank-22 sub-target (i)) and its Layer 0 Examples (the Fermat quartic in characteristic 3, ρ = 22); EllipticSurfacesAndUniruledness §1.5, Checks (Fermat surfaces of degree p^ν + 1); EndoscopicTransferAndUnitaryTraceComparison §3.8 (the spectral curve Y_a); EtaleCohomologyFoundations §0.9. TwistedBundlesAndHermitianPencilsPartIII and DivisorClassesOnSurfacesOverFiniteFields are packages on the board.

### Direction and section checks

```text
candidate: TwistedBundlesAndHermitianPencilsPartII is not in the merge order yet; checked as if placed after TwistedBundlesAndHermitianPencils (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 262 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every section has a needs line; the layers' Dependencies agree with them.

### Duplication and ownership

No roadmap on main or open states sheets, books over a general base, the projected sheet, the pencil, a Hermitian or Fermat surface as an object of its own, the digit lemma, the embedding of a blow-up by generators of its centre, or the connectedness of ample divisors (searched by object over main and the open roadmaps). Spectral curves over a curve stay with EndoscopicTransferAndUnitaryTraceComparison §3.8, cited for comparison; unirational surfaces with K3Surfaces and EllipticSurfacesAndUniruledness, cited for comparison.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, ResolutionInPositiveCharacteristic (its SchemeAndStackFoundations §4.26), AlgebraicModuliForArithmeticGeometryPartII, LogCalabiYauPairs and DynamicalDegreesOfRationalMaps; MinimalModelProgramDictionary was searched by object only. Kummer sequences, root data, pairs and generic-point injectivity: TwistedBundlesAndHermitianPencils; flags, split flags and panels: RankGapsOnThickCrosses; Nakai–Moishezon and torsion of numerically trivial bundles: AlgebraicModuliForArithmeticGeometryPartII; nothing else shared.

### Downstream use

The statements are those the plan's consumer, TwistedBundlesAndHermitianPencilsPartIII, takes for its geometric deformation statement.

Downstream use: positioning, 5 clauses: surface over algebraically closed k → 2.1 (definition); every large d → 2.1(b) with 2.2(a); sheet U (section, corner values, integral D) → 2.2(b), (c); birational f with X_U, D_U smooth → 2.2(d); degree p^e + 1 → 2.2(d), second sentence.

Downstream use: the family joining the positioned surface to the endpoint, 5 clauses: projected spectral sheet A with ν → 2.3; endpoint sheet Z → 4.1(c), 4.3(e); family containing A and Z → 3.2(d) (over ℙ¹_k by its route, C03); U attached through i∘ν → 3.1(e)(ii) with the identities of 2.3; panel flag → 3.1(e)(i) with RankGapsOnThickCrosses §1.2.

Downstream use: endpoint specification, 4 clauses: spectral sheet of degree p^e + 1 with X and D smooth → 4.1(b), (c); every class of H²(X, μ_n) a Chern class → 4.2(b); line bundles trivial along D, multiplier c, digits, every r prime to ℓ^t → 4.3(a), (c); for every ℓ ≠ p over algebraically closed k algebraic over 𝔽_p → 4.3(e) with EtaleCohomologyFoundations §F.3.

### Filed text

Compared with board issue 40708, section by section. Every numbered statement is carried with its hypotheses, quantifier order and status; the filed additions are carried as the four new supplier sections (those filed "after §4.2", "to §4.11", "after `bertini_smoothness`" and at §1.4 stand at the end of the same layers), and the filed addition to StableReduction §2.5 is carried as `cited:` the Tau Ceti theorem `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`, which is more general than the filed sentence (any proper morphism, no base field). The gauge of §12(a) and the marks of §13(c) are reworded from normalised families of germs to invertible sheaves (the unit family v becomes 1), with the comparison stated. Convention (i) carries the universe-0 case beside the general one (the first round's F05).

Filed text: 10 sections compared, with the conventions and the closing paragraph; departures: none.

Beyond the filed text: 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e), 4.2(a), 4.2(c) and the Checks; each was recomputed above.

## Not verifiable

- The proofs of the formal library were read as text, not built; "proved in the collection's Lean development" was checked as: the declaration exists, its statement matches, and its file has no `sorry` or `axiom`.
- DivisorClassesOnSurfacesOverFiniteFields and TwistedBundlesAndHermitianPencilsPartIII are packages on other branches of the board; that the first states the Tate conjecture and the two function-field statements rests on the filed text of board issue 40708, not on their READMEs.
- The claim that the Hermitian varieties elsewhere in the tree are curves was checked only by the presence of Hermitian curves in the three roadmaps named, not by a search of every roadmap.
- No elaboration: this lane does not elaborate, and the design has no Lean file.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c9e1711744fcbdf7a2cc6950adb62322bfb3fe22", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
