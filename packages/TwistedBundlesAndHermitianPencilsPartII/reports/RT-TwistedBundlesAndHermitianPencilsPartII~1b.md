<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42200#issuecomment-7940506617 -->
Red team round 1 pass b (claude) of 00e6fd5

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (OAI26TCD, OAI26lib, StacksVarieties, StacksMorphisms), none shared; largest share OAI26lib, 59 of about 75 locators; contents compared with OAI26lib: it is a set of Lean files with no table of contents, only its `SurfaceDeformation/Main.lean` could be read, and the order of Layers 1 → 2 → 3 is forced by the `*Needs:*` lines (1.2 needs 1.1; 2.2 needs 2.1; 2.3 and 3.1 need 1.1 and 1.2; 3.2 needs 3.1), Layer 4 needing only Layer 1: independent as far as it could be tested.

**Research link:** the layers supply the surface geometry behind the proof of the Tate conjecture for divisors over finite fields in OpenAI's 2026 preprint (OAI26TCD §8, Theorem 3.11) and its formal library; the endpoint is the unirational Fermat surface of degree p^e + 1 (Shioda 1974, as EllipticSurfacesAndUniruledness §1.5 records). Rests on the README and OAI26TCD pp. 40–41.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the positioning, the pencil and the endpoint are carried by the OpenAI collection's library (OAI26lib; `Main.lean` read). Field: algebraic geometry. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every stated result I could test holds on the instances below, every
supplier section cited on a `*Needs:*` line exists and states what is used, every library
declaration named exists at the pins, and the filed text is carried without departure. Four small
corrections and five format notes follow; none blocks.

Source independence: 12 passages compared with 4 sources (OAI26TCD, OAI26lib, StacksVarieties, StacksMorphisms), none shared; largest share OAI26lib, 59 of about 75 locators; contents compared with OAI26lib: it is a set of Lean files with no table of contents, only its `SurfaceDeformation/Main.lean` could be read, and the order of Layers 1 → 2 → 3 is forced by the `*Needs:*` lines (1.2 needs 1.1; 2.2 needs 2.1; 2.3 and 3.1 need 1.1 and 1.2; 3.2 needs 3.1), Layer 4 needing only Layer 1: independent as far as it could be tested.

Research link: the layers supply the surface geometry behind the proof of the Tate conjecture for divisors over finite fields in OpenAI's 2026 preprint (OAI26TCD §8, Theorem 3.11) and its formal library; the endpoint is the unirational Fermat surface of degree p^e + 1 (Shioda 1974, as EllipticSurfacesAndUniruledness §1.5 records). Rests on the README and OAI26TCD pp. 40–41.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the positioning, the pencil and the endpoint are carried by the OpenAI collection's library (OAI26lib; `Main.lean` read). Field: algebraic geometry. No cited author matches the pull request's author.

No finding numbered R is raised.

## C01 — The References give "Section 0FD4" for Lemmas 0FD8 and 0FD9, which lie in another section

In the References (lines 1365–1366), "Lemmas 0FD8 and 0FD9 (Section 0FD4)" sends the reader to the
section on Bertini theorems: 0FD4 opens Section 47 of the chapter (StacksVarieties line 4943),
while the Enriques–Severi–Zariski lemmas 48.2 and 48.3 stand in Section 48, whose tag is 0FVD
(StacksVarieties lines 5072–5073, 5111, 5173). The manifest has it right (0FD4 with Lemmas 0FD5 and
0FD6, as SchemeAndStackFoundations §4.13 cites them). Write "Lemmas 0FD8 and 0FD9 (Section 0FVD)",
and, if the Bertini section is meant as well, name it separately with its lemmas.

## C02 — `exists_planeSheet_birational_pow_add_one` follows from `exists_planeSheet_birational` in one step

In `Suggested.lean` (line 205) the degree-`n ^ e + 1` form asks an implementer for nothing beyond
the preceding theorem: with `d₀` from `exists_planeSheet_birational`, take `e = d₀ + 1`, and
`d₀ ≤ n ^ (d₀ + 1) + 1` because `n ≥ 2` (Mathlib `Nat.lt_pow_self`); the README's route of 2.2(d)
says the same in its last sentence. As an acceptance test it adds no content. Delete it from
`Suggested.lean`; the README keeps the statement as the second sentence of 2.2(d), with the name
removed from Convention (vi), from 2.2(d) and from the module docstring.

## C03 — The digit lemma is a statement about three arbitrary abelian groups and names no object of the roadmap

`exists_digit_decomposition` (`Suggested.lean` line 263) quantifies over free variables only
(`A`, `B`, `C`, `g`, `j`, `deg`, `H`) and its conclusion is algebra on its hypotheses; the README
itself calls it "elementary algebra" (4.3, Comparison). I checked that it is true as typed (the
route of 4.3(a), with `t = 0` and `r = 0` as boundary cases), so nothing is wrong with it, but it is
not one of the roadmap's headline theorems: the headline it serves, the lattice of 4.3(c)–(e), is
named in the docstring as not statable. Delete it from `Suggested.lean`; the README keeps 4.3(a) as
a target, without the Lean name in Convention (vi) and in 4.3(a).

## C04 — Two Checks are used with sections their `*Needs:*` lines do not list

The first Check of 4.2 (line 965) rests on the projective bundle formula of
EtaleCohomologyFoundations §0.9, which the supplier contracts list "for the Check of 4.2" (line
1343) but the `*Needs:*` line of 4.2 (lines 955–958) and the Dependencies paragraph of Layer 4 do
not. The Dependencies paragraph of Layer 4 (lines 1067–1069) also omits, for 4.2,
RankGapsOnThickCrosses §1.1, SchemeAndStackFoundations §2.22 and PurityForFlatCohomology §§7.9 and
8.10, which its `*Needs:*` line has, and that of Layer 2 omits StableReduction §2.5 for 2.2. Add
"EtaleCohomologyFoundations §0.9 (used by the Check only)" to the `*Needs:*` line of 4.2, and make
the two Dependencies paragraphs agree with the `*Needs:*` lines.

## N01 — The `*Needs:*` lines cite the added sections by layer, the text by id

In 1.1, 2.1 and 2.2 the `*Needs:*` lines read "AlgebraicVectorBundles Layer 4 (its section on …,
the section this roadmap adds at the end of that layer)", while the routes and the contracts cite
AlgebraicVectorBundles §4.3, SchemeAndStackFoundations §§4.26 and 4.27 and
AlgebraicModuliForArithmeticGeometry §1.10. Once the units are in the suppliers, the `*Needs:*`
lines would cite the sections by id like the rest.

## N02 — Two of the three new ids are also taken by other open work

SchemeAndStackFoundations §4.26 is also added by ResolutionInPositiveCharacteristic, and
AlgebraicModuliForArithmeticGeometry §1.10 by RankGapsOnThickCrosses (which adds §§1.8–1.10 and is
a supplier of this roadmap, so it merges first): the second to merge renumbers its addition and its
citations. Until then README 2.1 (lines 438 and 450) cites under §1.10 a number that, at the head of
RankGapsOnThickCrosses, belongs to another section.

## N03 — The manifest's `version_note` fields carry board paths

`sources.toml` names `packages/TwistedBundlesAndHermitianPencils/sources.toml` and two other board
package paths in the notes of OAI26TCD and OAI26lib; in the roadmap repository these paths do not
exist. Say "same key as in TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and
DivisorClassesOnSurfacesOverFiniteFields".

## N04 — A library name without its library in the unit for AlgebraicModuliForArithmeticGeometry

In `additions/amag-very-ample-composites.md` the `*Needs:*` line lists
`ProjectiveBundles.projectiveBundle` after "Mathlib"; it is Tau Ceti's
(`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`). The supplier's own §1.4 writes it
bare before its Mathlib names; put it with the Tau Ceti names.

## N05 — A suggested Check for 3.2(d)

The Example of Layer 3 fixes one ordering of the corner values (ink vanishing at (1 : −1) and
(1 : i)); with the two roots of side Y of the endpoint exchanged the first zero moves to (1 : 1).
A line saying that the zeros of the ink depend on the chosen bijections of corner values, while
the ink is nonzero at (1 : 0) and (0 : 1) for every choice, would pin that.

## Questions for the author

- The sections of AlgebraicVectorBundles Layer 4 carry signatures in that roadmap's
  `Suggested.lean` (its §4.2 lines), and the unit for §4.3 has no declaration. This package's own
  module docstring says books and spectral covers are not carriers at the pins, which would explain
  it; is that the reason, and should the unit's absence of a signature be said in the report of the
  port? I could not decide it from the files.
- The Locator lines name 59 files of OAI26lib, none of them `SurfaceDeformation/Main.lean`; only that
  one file is held. Were the declaration names (for example `Model.factor`, `lattice_digits`,
  `IsCover.integral_D`) read at commit 25d68c0 by the lane that wrote them? I could not open them.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a), (e) cover of degree d | d = 0; d = 1; Spec k ⊔ (Spec k ⊔ Spec k) → Spec k ⊔ Spec k | empty scheme; O_S → p_*O_X is bijective on fibres, so an isomorphism; ranks 1 and 2 | holds; Check correct | none |
| 1.1(d)(iii) book algebra | P + (Q − R); P^(s) at s = 1, 0; s^i in place of s^(d−i) | leading coefficient 1 + 1 − 1 = 1; P^(1) = P; P^(0) = T^d (0^0 = 1); 0·T² + 0·T + a_0 not monic | holds | none |
| 1.1(d)(i) spectral cover | d = 0, P = 1; d = 1, T + a_0; T² over k | P(v) = 1 = 0 forces T = ∅; S with u = −a_0; Spec k[T]/(T²), one point, rank 2 | holds | none |
| 1.1(d)(v), (f) local isomorphism | Y = X = Spec k[T]/(T²), ν^*T = 0; d distinct values over K ⊋ κ(s); d = 0 | one value 0, ν not an isomorphism; Vandermonde determinant ∏(a_j − a_i) ≠ 0 gives B ⊗ K → K^d bijective, φ ⊗ K onto, Nakayama; empty | holds; hypothesis needed | none |
| 1.2 sheets, Checks | T² − y² − w²; T² − yw; (x² : y² : w²); T² − x²; F_2 over 𝔽₃ | corners T² − 1, roots ±1, vertex (1:0:0:0); corners T², one root; D = {x² = 0}, rank 2·2 = 4; two planes, D double line; T² + 1 at 0, 1, 2 is 1, 2, 2 | all as stated | none |
| 1.2(a) flag over a base | conditions of RankGapsOnThickCrosses §1.2 one by one | d ≥ 2; π∘p flat, quasi-compact, of finite type, separated; x a coordinate or a unit in each chart, p flat; D → S × ℙ¹ a base change of p | holds | none |
| 2.1(a) one step | blow-up of ℙ² at a point, H = O(1) | (p^*H ⊗ E⁻¹)² = 1 − 1 = 0, relatively very ample by the pencil of lines, not very ample | holds; Check correct | none |
| 2.1(b) degree adjustment | h = 1, d = 65; general inequality; r = 0 or n = 0 steps | m = 9, 81 − 65 = 4², r = 4, (9H − 4E)² = 81 − 16 = 65; (a+b+c+e)² ≤ 4(hm² − d) < 4h(2m − 1) < 8hm < m² since m > 8h; (p^*K − nE)² = K² − n² | holds | none |
| 2.1 pairing, Check | O(1) on ℙ² both ways | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0; χ(O(2)) − 2χ(O(1)) + χ(O) = 6 − 6 + 1 | both 1 | none |
| 2.2(a), (e) projection | ℙ², O(2); ℙ¹ × ℙ¹, O(1,1) in characteristic 2 and ≠ 2; t² + xt + yw in characteristic 2 | d = 4; s²F(P) + sB(P, v) + F(v), separable iff B(P, v) ≠ 0 in characteristic 2; partials (t, w, y, x) vanish only at 0, branch line x = 0, D = {t² = yw}, corner fibre t² = 0 | holds; Checks correct | none |
| 2.2(c), (f) connectedness of D | ℙ² ⊔ ℙ²; T² − x²; depth at closed points | two disjoint lines; double line, connected and nonreduced; a regular system of parameters of O_(ℙ²,p(ξ)) stays regular in the flat local extension, depth ≥ 2; StacksVarieties Lemma 48.3 hypotheses (1)–(3) met | holds | none |
| 2.2(d) positioning | degree p^e + 1 with threshold m | e = m + 1 > 0, p^(m+1) + 1 ≥ m for p ≥ 2 | holds | none |
| 2.3 projected sheet | a spectral sheet; X_A integral | characteristic polynomial of T on R[T]/(P) is P; p_A⁻¹(V) schematically dense by flat base change of a dense open of ℙ², reduced and irreducible | holds | none |
| 3.1 gauges, attachment | (O, 2) on Spec ℤ; (O(1), x) on ℙ²; two equal corner roots | good locus Spec ℤ[1/2], pullback to 𝔽₂ is (𝔽₂, 0); complement of the line; δ = 0 | holds | none |
| 3.1(e) panels | split-flag conditions of RankGapsOnThickCrosses §1.2 | i∘σ = τ_(b,j)∘o by 1.1(c); σ^*i^*m_(b,j′) = o^*t_g·δ_(jj′) = δ_(jj′) | holds | none |
| 3.2(a), (b) base(a) | corners; y and w exchanged | at (0:0:1): y = 0, w = 1, ∏(T − a_(Y,i)); exchanged gives the roots of W at c_Y | holds | none |
| 3.2(c) painting | degree of δ and of the marks; d = 2, b = Y, i = 0 | 2·d(d−1) ordered pairs; (d−1) + 2d(d−1) − (d−1) = 2d(d−1); value δ at u = a_(Y,0), 0 at u = a_(Y,1) | holds | none |
| 3.2(d) pencil | restriction at (1 : 0); scaling by s^i | base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A; with s^i the Z-bracket is P_Z − base(a^Z) ≠ 0 | holds | none |
| Layer 3 Example | d = 2, cone and endpoint quadric | δ = (2μ_A + 2μ_Z)(−2μ_A − 2μ_Z)(2μ_A + 2iμ_Z)(−2μ_A − 2iμ_Z), zeros (1 : −1) and (−i : 1) = (1 : i) | as stated, for the ordering chosen (N05) | none |
| 4.1(a)–(c) endpoint | d = 0; d = 1; d = p; corners; (0 : 1 : −1) | F_0 = 0; a plane; (T − x + y + w)^p; T^d − (−1)^d and T^d + 1; T^d = 0, one point | holds | none |
| 4.1(b) certificate | ∂F_d/∂X_i | d·T^(d−1), −d·x^(d−1), d·y^(d−1), d·(−w)^(d−1): N = d, m = d − 1 | certificate of SchemeAndStackFoundations §0.9a holds | none |
| 4.1(d)–(f) parametrisation | the identity; q = 2; D ≠ 0 and D = 0 | (Y + b)^(q+1) − Y^(q+1) = Y^q b + Y b^q + b^(q+1) with Y = X + cb gives X^q b + X b^q + (c^q + c + 1)b^(q+1); F = U^q a^q + U a^(q²) + W^q + W = v^q + v + DU; v = r + Db′, U = −(D^(q−1)b′^q + b′) gives r^q + r; roots of T^q + T satisfy v^(q²−1) = (−1)^(q+1) = 1 | holds | none |
| 4.2(a) criterion | ℙ² with ψ = id; Spec ℝ, n = 2; n = 1 | H²(ℙ², μ_n) = ℤ/n = c₁(Pic)/n; ψ^* would factor through 0 while H²(ℝ, ℤ/2) = ℤ/2; trivial | holds; Checks correct | none |
| 4.2(b), (c) | ψ = id for q = 3 | κ(y) ≅ K carries k to k (the largest algebraically closed subfield), so y is the generic point and X_S would be rational; a K3 surface is not | holds | none |
| 4.3(a) digit lemma | t = 0; r = 0 with t ≥ 1; A = B = ℤ; A = ℤ², bounded digits | digits all 0, c·x = b; gcd(0, ℓ^t) ≠ 1, excluded; x = r·0 + ℓ^t·y; at most ℓ²N residues against ℓ^t/gcd(c, ℓ^t) needed | holds as typed | none |
| 4.3(b)–(e) lattice | ℓ = char k; t = 0 | no root datum of order ℓ^t for t ≥ 1 (μ_(p^t) is trivial on the étale site); ℤ/1 = 0 | holds | none |
| AlgebraicVectorBundles §4.3 (unit) | change of generator e ↦ we; T²; k × k | c_i ↦ w^(−(d−i))c_i and (we)^(d−i) cancel; rank 2, one point; (T − α)(T − β) | holds | none |
| SchemeAndStackFoundations §4.26 (unit) | 𝔸², (x, y); m = 1; 𝔾_m, (t − 1); I = 0 | {xT_1 = yT_0}; b = id, E = ℙ⁰; étale over 𝔸¹, t a nonconstant unit; X′ = ∅ | holds | none |
| SchemeAndStackFoundations §4.27 (unit) | ℙ² ⊔ ℙ²; curve of depth 1; xy on ℙ²; (b) over k̄ | two lines; two points; connected, reducible; normal connected ⇒ integral, dimension of closed points = dim X ≥ 2, (S_2) | holds | none |
| AlgebraicModuliForArithmeticGeometry §1.10 (unit) | ℙ¹, n = 2; Bl_pt ℙ², L = H − E, N = O(1) | conic; (H − E)² = 0, (2H − E)² = 4 − 1 = 3; composites of immersions (closed in open) are immersions | holds | none |

## Suggested.lean: declarations

Twenty declarations read, against the elaborated signatures the worker recorded (none lost a
binder). No Lean was run in this pass.

| declaration | context (binders, instances) | README | agrees |
|---|---|---|---|
| `projO1` | `k : Type u`, `[Field k]`, `σ : Type u` | Convention (ii) | yes |
| `projCoord` | as above, `i : σ` | Convention (ii) | yes |
| `pullSection` | `X S : Scheme.{u}`, `p`, `L`, `s` | Convention (i) | yes |
| `IsCoverOfDegree` | `p : X ⟶ S`, `d : ℕ`; `IsFinite ∧ Flat ∧ ∀ s, finrank = d` | 1.1(a) | yes |
| `planeScheme`, `planeCoord` | `k : Type u`; indices 0, 1, 2 for x, y, w | Convention (ii) | yes |
| `lineIdeal` | `p : X ⟶ planeScheme k` | 1.2 | yes |
| `PlaneSheet` (13 fields) | `k`, `d`; `b.succ` gives y for side 0 and w for side 1; value read through `planeCoord 1 + planeCoord 2` | 1.2 | yes |
| `PlaneSheet.instOver` | structure map `p ≫ toSpecCoeff` | 1.2 | yes |
| `IsSmoothProjectiveSurface`, `IsBirationalOver`, `IsVeryAmpleOver` | `[S.Over (Spec (.of k))]`; finite `σ : Type u` | 2.1 | yes |
| `exists_birational_veryAmple_selfIntersection_eq` | `[IsAlgClosed k]`, `hS`, `hH`, `hHH` | 2.1(b) | yes |
| `exists_planeSheet_birational` | `[IsAlgClosed k]`, `hS` | 2.2(d) | yes |
| `exists_planeSheet_birational_pow_add_one` | as above, `2 ≤ n` | 2.2(d) | yes; C02 |
| `endpointForm`, `endpointIdeal`, `endpointSurface` | `k`, `d : ℕ`, variables 0–3 for x, y, w, T | 4.1(a), (f) | yes |
| `exists_frobenius_factorization` | `[IsAlgClosed k]`, `[Fact p.Prime]`, `[CharP k p]`, `0 < e`, `K : Type u`, `[CharP K p]`, chart `X 1 + X 2` | 4.1(f) | yes |
| `exists_digit_decomposition` | `[Finite C]`, `2 ≤ ℓ`, `Nat.Coprime r (ℓ ^ t)` | 4.3(a) | yes; C03 |

Headline theorems: positioning (stated), the pencil (not statable: no books or spectral covers at
the pins; named in the docstring), the endpoint's Chern classes and lattice (not statable: no
Kummer Chern class at the pins; named), the Frobenius factorisation (stated in hypersurface form,
4.1(f), which the README carries as its own target beside 4.1(d)). No statable headline is absent.

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §§4.1 and 4.2 | yes (main) | yes | linear schemes, relative Spec |
| 1.1 | AlgebraicVectorBundles Layer 4, added §4.3 | added unit | yes | (a)–(c) cover 1.1(d)(i), (ii), (iv), (f) |
| 1.2 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes (open head) | yes | flags; "lies over π in degree d"; split flags, panels |
| 1.2 | StableReduction §2.5 | yes (main) | yes | relative ampleness |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes (main) | yes | powers of an ample bundle embed a proper scheme |
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11 and 5.9 | yes (main) | yes | closed immersion by degree-one generators; pairing, C·D = deg O(D)\|_C |
| 2.1 | SchemeAndStackFoundations Layer 4, added §4.26 | added unit | yes | id shared (N02) |
| 2.1 | StableReduction §4.1 | yes (main) | yes | blow-up projective, O(1) = O(−E) |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 and Layer 1, added §1.10 | yes; added unit | yes | id shared (N02) |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | yes (main) | yes | numerical intersections, projection formula with degree |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes (main) | yes | E² = −1, π^*D·E = 0 |
| 2.2 | SchemeAndStackFoundations §4.13 | yes (main) | yes | `bertini_smoothness` over an infinite field, very ample systems |
| 2.2 | SchemeAndStackFoundations Layer 4, added §4.27 | added unit | yes | clause (a) is StacksVarieties Lemma 48.3 |
| 2.2 | ModularCurves §0.9 | yes (main) | yes | miracle flatness, local constancy of rank |
| 2.2 | StableReduction §2.5 | yes (main) | yes | with Tau Ceti `isFinite_of_isAmple_pullback` |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes (main) | yes | projection formula |
| 3.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes (open head) | yes | as for 1.2 |
| 4.1 | SchemeAndStackFoundations §0.9a | yes (main) | yes | certificate, smoothness, geometric integrality for c < n |
| 4.2 | TwistedBundlesAndHermitianPencils §§1.1, 1.2, 1.3 and 3.1 | yes (open head) | yes | 1.1(a), 1.2(c), 1.3(a), injectivity for regular noetherian integral X |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes (open head) | yes | U_z |
| 4.2 | EtaleCohomologyFoundations §§F.0.4, F.3 and F.10.2 | yes (main) | yes | topological invariance, finiteness, absolute Frobenius |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes (main) | yes | homotopy invariance, affine cones |
| 4.2 | SchemeAndStackFoundations §2.22 | yes (main) | yes | Brauer group in H²(−, 𝔾_m) |
| 4.2 | PurityForFlatCohomology §§7.9 and 8.10 | yes (main) | yes | through Part I §3.1 |
| 4.3 | TwistedBundlesAndHermitianPencils §§1.1 and 4.3 | yes (open head) | yes | Kummer sequence; pairs, π, exact sequence |
| 4.3 | SchemeAndStackFoundations §3.3 | yes (main) | yes | degrees on proper curves |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12 | yes (main) | yes | (i) Nakai–Moishezon; (b) torsion over algebraic extensions of finite fields |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes (main) | yes | finiteness for proper schemes |
| 4.26 | StableReduction §4.1 | yes (main) | yes | the unit added to SchemeAndStackFoundations Layer 4: the blow-up is the relative Proj of the Rees algebra, projective, with 𝒪(1) the invertible ideal I·𝒪 = 𝒪(−E) of the exceptional divisor |
| 1.10 | SchemeAndStackFoundations §0.3 | yes (main) | yes | the unit added to AlgebraicModuliForArithmeticGeometry Layer 1: §0.3 has the closed immersion of a relative Proj given by a graded surjection from the symmetric algebra on a degree-one part of finite type, and Veronese invariance, which is what the Veronese embedding v uses |
| 1.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes (main) | yes | the same unit, citing its own roadmap: relative very ampleness through an immersion into the projective bundle of a quasi-coherent module; the unit's case is a free module of finite rank |

The other two units cite only sections of the roadmap they join: the unit 4.3 of AlgebraicVectorBundles
its §§4.1 and 4.2 (linear schemes, relative Spec), the unit 4.27 of SchemeAndStackFoundations its §4.13
(Serre's condition); the unit 4.26 also cites SchemeAndStackFoundations §§0.3, 0.8 and 4.11 (relative
Proj, étale coordinates, modifications). All exist on main and state what is used.
SchemeAndStackFoundations already consumes StableReduction Layers 0–4 (its §4.11 needs StableReduction
Layer 4), so the unit 4.26 adds no new edge between the two.

Dependency check:

    depcheck: 76 roadmaps, 276 edges, 0 problem(s)

Sections check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
    sections: 0 finding(s) against c7c7b1549425 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 20 of 20, each against its README statement (table above).
- Targets read: 10 sections (1.1–4.3) with 50 lettered clauses, 6 Conventions, the 4 supplier
  units; 30 rows of computed instances above.
- Checks tested: 37 Checks and 7 worked examples of the README and 14 Checks of the units, all recomputed;
  none false, none vacuous.
- Locators verified in the texts: 16. StacksMorphisms Lemma 38.7 (p. 85, line 3866), Definition
  39.1 (p. 86, line 3919), Lemma 44.7 (p. 103, line 4697); StacksVarieties Lemmas 48.2 and 48.3
  (lines 5111 and 5173, p. 111 for the second); OAI26TCD Theorem 3.11 (p. 21), Definition 8.1 and
  display (8.1) (p. 40), Definition 8.2 and Proposition 8.3 (p. 41), Lemma 8.4 (p. 42), Lemma 8.5
  (p. 44), Lemma 10.3 (p. 49), Remark 10.4 (p. 50), §8 on pp. 40–45; items (i)–(v) of the relation
  to the manuscript read against OAI26TCD lines 2040–2071 and 2485–2500; OAI26lib
  `SurfaceDeformation/Main.lean` (universe 0, the classes `Spectral`, `Hermitian`, `PicCore.Bertini`,
  `EtHomotopy`, the lattice clause at lines 46–50, `position`, `projected`, `pencil`).
- Sibling citations checked: 31 rows above, plus the comparison citations
  (EndoscopicTransferAndUnitaryTraceComparison §3.8, K3Surfaces §0.2 and Layer 0 Examples,
  EllipticSurfacesAndUniruledness §1.5 Checks, SchemeAndStackFoundations §5.11,
  LefschetzPencilsAndVanishingCycles, AlgebraicCurves).
- Library declarations: the 60 Mathlib and Tau Ceti names of the README and the units, and those of the module
  docstring, exist at the pins; `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`
  read (constant rank at maximal ideals), `Scheme.Hom.finrank_pullback_snd` (finite and flat),
  `isFinite_of_isAmple_pullback` (proper), `flat_of_locallyQuasiFinite_to_projectivePlane` (normal
  integral, dimension ≥ 2), `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (étale
  residue field).
- Ownership: no roadmap on main or open, and no pinned declaration, states spectral covers of
  monic polynomials over a general base, the embedding of a blow-up by generators of I·H,
  connectedness of ample divisors (0FD9), or stability of relative very ampleness under powers and
  composites; no `Suggested.lean` on main or at an open head declares the six definition names of
  this file.
- Policy: the pull request changes only the package folder; no `lemma`, no `set_option`, no
  pull-request number, no machine path, no source line number in the README, the Lean file or the
  units.
- Filed text: 10 numbered sections (§§7–16) and 5 unnumbered paragraphs (scope and statuses, owned
  elsewhere, Conventions, the manuscript, relation to Part III) of board issue 40708 compared;
  departures: none. The two additions the filed text made to StableReduction §2.5 and that it
  described for ModularCurves §0.9 are carried as citations of Tau Ceti's
  `isFinite_of_isAmple_pullback` and of ModularCurves §0.9; the gauge of §12(a) is stated for
  invertible sheaves with the germ presentation as a Comparison; §15's Br(X_S)[n] = 0 is carried as
  H²(X_S, 𝔾_m)[n] = 0 with the Brauer statement as a consequence, following Part I's Convention (v).

## Not verifiable

- The citation of DivisorClassesOnSurfacesOverFiniteFields "(its §7)" in the Summary and in
  Downstream consumers (line 1082), which the filed text carries: that roadmap is a package on the
  board with a target and no README yet, so no §7 could be opened. It is a consumer, not a supplier.

- The OAI26lib locators (59 files, none of them the one file held, and the declarations
  named in them), and with them the filed statuses "proved in the collection's Lean development":
  only `Main.lean` is held. The statuses stay as filed.
- The arrangement of the layers against OAI26lib's file listing, for the same reason.
- Elaboration: no Lean was run in this pass; the signatures were read as recorded.
- The statement in Downstream consumers that the deformation statement is "one of the three
  inputs" behind the formal counterpart of Theorem 3.11: the assembling file is not held.

## Source issues

- none

## For the human reviewers

- **Licence.** The sources are OpenAI's preprint and Lean library (repository openai/math, Apache-2.0 with an unfilled copyright placeholder, as the filed text records); `Suggested.lean` shares no declaration name with the one library file I could read.
- **Not tested.** OAI26lib has the largest share of the locators (59 of about 75); only its `SurfaceDeformation/Main.lean` could be read, so wording and arrangement were not checked against its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "00e6fd57e8effe2bf8fd046253fd07ea67000631", "job": "RT-TwistedBundlesAndHermitianPencilsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
