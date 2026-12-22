<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42200#issuecomment-7945118716 -->
Red team round 2 pass b (claude) of 0cff785

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (OAI26TCD at Definition 8.1, the paragraph before display (8.1), the paragraph after it, the end of the proof of Lemma 10.3 and Remark 10.4; StacksMorphisms at 38.7, 39.1 and 44.7; StacksVarieties at 48.3; OAI26lib `SurfaceDeformation/Main.lean` at its lattice clause and its assembly), none shared (longest common run five words, in item (i) of the relation to the manuscript); largest share OAI26lib, about 60 of 80 locators; contents compared with OAI26lib: it is a folder of Lean files with no table of contents and only `Main.lean` is held, whose import order (HermitianSpec, Position, Projected, Pencil) is not the README's; the order of Layers 1 → 2 → 3 is forced by the `*Needs:*` lines of 1.2, 2.2, 2.3, 3.1 and 3.2, and Layer 4 needs only Layer 1: independent as far as it could be tested.

**Research link:** the layers are the surface geometry behind the geometric deformation step of OpenAI's 2026 preprint on the Tate conjecture for divisors (OAI26TCD §8, Theorem 3.11) and its formal library; the endpoint is the Fermat surface of degree p^e + 1, unirational by Shioda (1974), as EllipticSurfacesAndUniruledness §1.5 records. Rests on the README and OAI26TCD pp. 40–41.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the positioning, the pencil and the endpoint are carried by the OpenAI collection's library (OAI26lib; `Main.lean` read). Field: algebraic geometry. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. The one finding of round 1 is repaired and the repair introduced no error:
the new clause 4.2(d) and its Lean statement are true on the instances computed below and agree
with each other. Every other correction of round 1 is in place. Every stated result I recomputed
holds, every supplier section cited exists where it is cited and states what is used, every library
declaration named exists at the pins, and the filed text is carried without departure. One small
correction and four format notes follow; none blocks.

Source independence: 12 passages compared with 4 sources (OAI26TCD at Definition 8.1, the paragraph before display (8.1), the paragraph after it, the end of the proof of Lemma 10.3 and Remark 10.4; StacksMorphisms at 38.7, 39.1 and 44.7; StacksVarieties at 48.3; OAI26lib `SurfaceDeformation/Main.lean` at its lattice clause and its assembly), none shared (longest common run five words, in item (i) of the relation to the manuscript); largest share OAI26lib, about 60 of 80 locators; contents compared with OAI26lib: it is a folder of Lean files with no table of contents and only `Main.lean` is held, whose import order (HermitianSpec, Position, Projected, Pencil) is not the README's; the order of Layers 1 → 2 → 3 is forced by the `*Needs:*` lines of 1.2, 2.2, 2.3, 3.1 and 3.2, and Layer 4 needs only Layer 1: independent as far as it could be tested.

Research link: the layers are the surface geometry behind the geometric deformation step of OpenAI's 2026 preprint on the Tate conjecture for divisors (OAI26TCD §8, Theorem 3.11) and its formal library; the endpoint is the Fermat surface of degree p^e + 1, unirational by Shioda (1974), as EllipticSurfacesAndUniruledness §1.5 records. Rests on the README and OAI26TCD pp. 40–41.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the positioning, the pencil and the endpoint are carried by the OpenAI collection's library (OAI26lib; `Main.lean` read). Field: algebraic geometry. No cited author matches the pull request's author.

No finding numbered S is raised.

## Round 1, finding by finding

| round 1 remark | state at this head | witness |
|---|---|---|
| pass a, F01 (P2): the clause H²(X, 𝔾_m)[n] = 0 of the endpoint headline was statable and absent | repaired | README 4.2(d), line 924: "Then H²(X_(q+1), 𝔾_m)[n] = 0: every class of the étale cohomology group H²(X_(q+1), 𝔾_m) killed by n is 0"; `Suggested.lean` line 267, `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero … (hn : (n : k) ≠ 0) (x : (Scheme.GmEtale (endpointSurface k (p ^ e + 1))).H 2) (hx : n • x = 0) : x = 0`; the module docstring (lines 61–70) and Convention (vi) now name only the Chern-class clauses as not statable. Recomputed below (rows 4.2(d)). |
| pass a, C01, and pass b, N02: two added section numbers are also taken at open heads | unchanged, as the repair said; still true | N01 below |
| pass a, C02: Part III and DivisorClassesOnSurfacesOverFiniteFields spoken of as existing texts | repaired | line 7 "is planned to state", line 9 "whose planned geometric deformation statement", line 51 "is planned to consume", line 1098 "is planned to assemble", lines 1105–1106 "is planned to rest (its §7)"; the pointer to §7 is the filed one and stays |
| pass a, C03, and pass b, C03: the digit lemma in Lean names no object of the roadmap | repaired | no such declaration in `Suggested.lean`; README 4.3(a) keeps the statement; Convention (vi), lines 169–171, and the docstring, lines 72–74, say why |
| pass b, C02: the degree p^e + 1 form follows from the positioning in one step | repaired | the declaration is gone; README 2.2(d), second sentence, keeps the statement; docstring lines 36–37 |
| pass a, C04 and N01, and pass b, C04: Needs line of 4.2 and two Dependencies paragraphs incomplete | repaired | line 979 "EtaleCohomologyFoundations §§0.9, F.0.4, F.3 and F.10.2"; lines 634–636 have StableReduction §2.5 for 2.2; lines 1089–1092 have RankGapsOnThickCrosses §1.1, SchemeAndStackFoundations §2.22, PurityForFlatCohomology §§7.9 and 8.10 and "§0.9 for the Check on ℙ²_k". Each Dependencies paragraph compared again with its Needs lines: equal. |
| pass b, C01: wrong section tag for Lemmas 0FD8 and 0FD9 | repaired | line 1395 "Lemmas 0FD8 and 0FD9 (Section 0FVD)"; StacksVarieties line 5073 carries 0FVD, lines 5111 and 5173 the two lemmas |
| pass a, N02, and pass b, N04: a Tau Ceti name listed under Mathlib in the unit for AlgebraicModuliForArithmeticGeometry | repaired | the unit's Needs line: "Tau Ceti `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`, `AlgebraicGeometry.Proj.segre`, …" |
| pass b, N03: board paths in the manifest | repaired | both `version_note` fields name roadmaps |
| pass b, N05: the zeros of the ink depend on the listing | repaired | lines 794–798; recomputed below (row Layer 3 Example) |
| pass a, N03, and pass b, N01: Needs lines cite the added sections by layer | settled by the repair (the section check reads the README against main, where the ids do not exist yet); the reason holds | N02 below says what the port should then do, and why |

No repair introduced an error: the texts the repair added (4.2(d) with its route and status,
Convention (v)'s list of clauses, Convention (vi), the Layer 3 sentence, the Layer 4 introduction)
were read against the rest and recomputed.

## C01 — The supplier contract describes the certificate of SchemeAndStackFoundations §0.9a in a form that section does not have

In "From TauCetiRoadmap.SchemeAndStackFoundations" (line 1306) the contract reads "the smoothness
certificate N·X_i^m = Σ_j b_ij·∂F/∂X_j for complete intersections". The supplier's certificate for
complete intersections is written with the maximal minors of the Jacobian; the displayed identity
is its hypersurface instance, and there it has one more term: `N · X_i^m = a_i F + Σ_j b_{ij}
∂F/∂X_j` (SchemeAndStackFoundations §0.9a, the paragraph "Hypersurfaces are the instance c = 1").
The route of 4.1(b) is unaffected: d·X_i^(d−1) = ±∂F_d/∂X_i is that identity with a_i = 0, and the
supplier's own Check on the Fermat curve has the same N = d, m = d − 1. A reader who opens §0.9a
from the contract finds another formula. Write "the smoothness certificate of a projective
hypersurface, N·X_i^m = a_i·F + Σ_j b_ij·∂F/∂X_j (the case c = 1 of the certificate for complete
intersections)", and in the route of 4.1(b) "holds with a_i = 0, N = d and m = d − 1".

## N01 — Two of the four added section numbers are taken, at open heads, by other additions

AlgebraicModuliForArithmeticGeometry §1.10 (lines 442, 454, 1125, 1331 and the unit) is, at the head
of the open pull request that adds RankGapsOnThickCrosses, "Detection of cohomology on
thickenings" (it adds §§1.8–1.10); SchemeAndStackFoundations §4.26 (lines 438, 1123, 1312 and the
unit) is, at the head of the one that adds ResolutionInPositiveCharacteristic, "Ideal sheaves
monomial along a strict normal crossings support". The second to merge renumbers its addition and
its citations. RankGapsOnThickCrosses is a supplier of this roadmap and merges first, so §1.10
here will become the next free number.

## N02 — At the port, the Needs lines of 1.1, 2.1 and 2.2 should cite the added sections by number

They cite "AlgebraicVectorBundles Layer 4", "SchemeAndStackFoundations Layer 4" and
"AlgebraicModuliForArithmeticGeometry Layer 1" with a description in brackets (lines 272, 471–475,
556). A need of a layer is read as a need of each of its sections, so 2.2 would be recorded as
needing all of SchemeAndStackFoundations Layer 4, alterations included, where it uses one lemma on
connectedness. Nothing can change in the package (the numbers are not on main yet); once the units
are in the suppliers, cite the three sections by number.

## N03 — In the Dependencies paragraph of Layer 2, "its Layer 1" and "its Layer 4" are layers of other roadmaps

Lines 633 and 635: "the section this roadmap adds to its Layer 1" (of
AlgebraicModuliForArithmeticGeometry) and "to its Layer 4" (of SchemeAndStackFoundations). This
roadmap has a Layer 1 and a Layer 4 of its own; write the supplier's name before "Layer", as line
632 does.

## N04 — Two phrases that will not read well in the roadmap repository

"suppliers on the content repository's main branch" (Scope and ownership, line 1121) names the
repository's branch where "four supplier roadmaps" says the same; and "at the same commit" in the
References entry of OAI26lib (line 1393) refers to a commit the entry of OAI26TCD does not give
(the manifest has it): name the commit or drop the phrase.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Convention (ii) corners | c_Y, c_W, (0 : 1 : −1) | c_Y = (0:0:1): x = y = 0, w = z = 1; c_W = (0:1:0): x = w = 0, y = z = 1; z = y + w = 0 at (0:1:−1) | holds | none |
| 1.1(a), (e) | d = 0; d = 1; k ⊔ k with fibres of rank 1, 2 | p_*O = 0, X = ∅; O_S → p_*O_X bijective; rank function (1, 2) | holds | none |
| 1.1(d)(iii) scaling | P = T² + a₁T + a₀; s = 1, s = 0; s^i instead | P^(1) = P; P^(0) = T² (0⁰ = 1 on the leading term); 0·T² + 0·T + a₀ not monic; coefficient of T^i lies in M^(d−i) ⊗ L^(d−i) | holds | none |
| 1.1(d)(i), Checks | d = 0; T + a₀; T² over k | P(v) = 1 = 0 only on ∅; S with u = −a₀; Spec k[T]/(T²), rank 2, one point | holds | none |
| 1.1(d)(iv) | Spec(k × k), u = (α, β); α = β | (T − α)(T − β); (T − α)², degree 2, minimal polynomial T − α of degree 1 | holds | none |
| 1.1(f), (d)(v) | Y = X = Spec k[T]/(T²), ν^*T = 0; d distinct values over K ⊋ κ(s) | one value 0, ν not an isomorphism; Vandermonde determinant ∏_(i<j)(a_j − a_i) ≠ 0, so A ⊗ K → K^d is onto, hence bijective (both of dimension d), so B ⊗ K → A ⊗ K is onto; descends to κ(s), Nakayama, equal ranks | holds | none |
| 1.2(a) against RankGapsOnThickCrosses §1.2 | the four conditions of "lies over π in degree d" | d ≥ 2; π∘p flat, quasi-compact, of finite type, separated (finite locally free after proper); x a polynomial coordinate or a unit in each chart, p flat; D → S × ℙ¹ a base change of p | holds | none |
| 1.2 Checks and Layer 1 Examples | T² − y² − w²; T² − yw; (x²:y²:w²); T² − x²; F₂ over 𝔽₃ | corners T² − 1 and T² − 1, vertex (1:0:0:0) off the centre (0:0:0:1); corners T², T²; D = {x² = 0}; two planes, D a double line; T² + 1 at 0, 1, 2 is 1, 2, 2 | all as stated | none |
| 2.1 pairing | O(1) on ℙ²; the pinned definition | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0 = 1; Tau Ceti `Chow.intersectionNumber` is χ(𝒪) − χ(L^∨) − χ(M^∨) + χ(L^∨ ⊗ M^∨) with χ truncated below degree 3 | agrees with the README and SchemeAndStackFoundations §5.9 | none |
| 2.1(a) | blow-up of ℙ² at a point, H = O(1) | (p^*H ⊗ E⁻¹)² = 1 − 1 = 0; the sections s_i·s_j(f(b)) − s_j·s_i(f(b)) are the linear forms vanishing at f(b), which cut out the reduced point | holds | none |
| 2.1(b) | h = 1, d = 65; general d > h(8h)²; a step with n = 0 | m = 9, 81 − 65 = 4², r = 4 < 9, (9H − 4E)² = 81 − 16 = 65; h(m − 1)² < d gives hm² − d < h(2m − 1), (a+b+c+e)² ≤ 4(hm² − d) < 8hm < m² as m > 8h; (p^*K ⊗ E^(−n))² = K² − 2n·0 − n²; n = 0 changes nothing | holds | none |
| `exists_birational_veryAmple_selfIntersection_eq` | T = S, f = id, A = H^m | only the values hm² are reached, so the statement is not met by powers of H: the blow-ups are needed; `hHH` is implied by `hH` on a surface (H² is the degree of the embedding) and is harmless | true as typed, same generality as 2.1(b) | none |
| 2.2(a), (e) | quadric t² + xt + yw in characteristic 2; ℙ² with O(2) | partials (x, t, w, y) vanish only at 0; t² = 1 at the centre; D = {t² = yw}, the map to the line is (s:r) ↦ (s²:r²); with y first D = {t(t + x) = 0}; d = O(2)² = 4 | Checks hold | none |
| 2.2(b) | two points x ≠ x′ over one corner | equal values of all s_i through z would give one image in ℙ^N; the condition u(x) = u(x′) is one proper linear equation per pair | holds | none |
| 2.2(f), (c) | ℙ² ⊔ ℙ²; T² − x²; d = 0 | two lines; double line, connected, not reduced; X = ∅ is not connected, so excluded; depth: a regular system of parameters of O_(ℙ², p(ξ)) stays regular in the flat local extension | holds; hypotheses of StacksVarieties Lemma 48.3 met | none |
| 2.2(d) and `exists_planeSheet_birational` | threshold m, degree p^(m+1) + 1; d < 2 | 2^(m+1) + 1 > m; a sheet has d ≥ 2 (field `two_le`), met for large d | true as typed, same as README | none |
| 2.3 | a spectral sheet; integrality of X_A | characteristic polynomial of T on R[T]/(P) is P, ν = id; p_A⁻¹(V) ≅ p_U⁻¹(V) integral, schematically dense by flat base change of a dense open of ℙ² | holds | none |
| 3.1 against RankGapsOnThickCrosses §1.2 | split flag, panel | H_x = H; σ^*x = σ^*a_b = 0; σ^*i^*m_(b,j′) = o^*t_g·δ_(jj′), which is δ_(jj′) in the trivialisation; panel: projective, H ample, X and D integral, dim 2 and 1, all from 1.2(b) and the definition of a sheet | holds | none |
| 3.1 Checks | (O, 2) on Spec ℤ; (O(1), x) on ℙ² | good locus Spec ℤ[1/2], pullback to 𝔽₂ is (𝔽₂, 0); complement of the line | hold | none |
| 3.2(a), (b) | corners; y and w exchanged | at c_Y (y = 0, w = 1): ∏(T − a_(Y,i)); exchanged: the roots of W at c_Y; d distinct roots of a monic polynomial of degree d | holds | none |
| 3.2(c) marks | weights; d = 2, b = Y, i = 0; two equal roots | z^(1−d): H^(1−d); ∏_(j≠i)(u − z·a_(b,j)): (H ⊗ N)^(d−1); the rest: 2d(d−1) − (d−1) factors of N; total N^(2d(d−1)); at u = z·a_(b,i) the first product is z^(d−1)·∏_(j≠i)(a_(b,i) − a_(b,j)), the omitted factors, so m = δ; at u = z·a_(b,j), j ≠ i, a factor vanishes; if a_(b,i) = a_(b,j) then δ = 0, consistent with both conditions on the one section | holds | none |
| 3.2(d) pencil | φ = (1:0), ψ = (0:1); corners | at c_b both brackets vanish by (b), P = ∏(T − a_(b,i)); at φ: base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A | holds | none |
| Layer 3 Example | cone and endpoint quadric, d = 2; the other listing | a_(Y,0) − a_(Y,1) = 2μ_A + 2μ_Z, a_(W,0) − a_(W,1) = 2μ_A + 2iμ_Z; zeros (1:−1) and (−i:1) = (1:i); with (−1, 1): 2μ_A − 2μ_Z, zero (1:1); at (1:0) δ = 16, at (0:1) δ = (2)(−2)(2i)(−2i) = −16 | holds | none |
| 4.1(a)–(c) | d = 0, 1, 2, p; corners | F₀ = 0; F_d(0,0,0,1) = 1 for d ≥ 1; F_p = (T − x + y + w)^p (p odd: −(−w)^p = w^p; p = 2: signs vanish); c_Y: T^d − (−1)^d; c_W: T^d + 1; ∂F_d/∂X_i = ±d·X_i^(d−1) | holds | C01 on the wording of the certificate |
| 4.1(d)–(f) identity | general q; q = 2 | y^(q+1) − w^(q+1) at y = 1 − w is 1 − w − w^q; with w = −(W + c): W^q + W + (1 + c + c^q) = W^q + W; (x + a^q)^(q+1) − x^(q+1) = x^q·a^q + x·a^(q²) + a^(q²+q), and with x = U + c·a^q: U^q·a^q + U·a^(q²) + (c^q + c + 1)·a^(q²+q); sum v^q + v + (a^(q²) − a)·U for v = W + aU | holds | none |
| 4.1(d)–(f) solution | D ≠ 0; D = 0; where r lives | v = r + D·b′, U = −(D^(q−1)·b′^q + b′): v^q + v + D·U = r^q + r; D ≠ 0: r = 0, b′ = v/D, U = −(v^q + v)/D; D = 0: D^(q−1) = 0 since q > 1, v^q = −v, so v^(q²) = (−1)^(q+1)·v = v and v ∈ 𝔽_(q²); r depends on s, which the statement allows (β is chosen after s) | holds | none |
| `exists_frobenius_factorization` | K = k; K the function field; p = 2, e = 1 | constant β for a k-point; for the generic point κ(η) → κ(y) → K is the identity, so no factorisation through a closed point: content is real; F₃ = T³ + x³ + y³ + w³, c² + c = 1 in 𝔽₄ | true as typed, same generality as 4.1(f) | none |
| 4.2(a) | ℙ² with ψ = id; Spec ℝ, n = 2; n = 1 | H²(ℙ², μ_n) = ℤ/n·c₁(O(1)); ψ^* = γ^*β^* would factor an isomorphism of ℤ/2 through 0; trivial | holds; inputs: TwistedBundlesAndHermitianPencils §3.1 (noetherian, integral, regular local rings: the hypotheses of (a)) and its §1.1(a) | none |
| 4.2(b), (c) | q = 3; ψ = id | K3 surface with ρ = b₂ = 22, T_ℓ = 0; without Frobenius K ≅ κ(y) would make the surface rational | holds | none |
| 4.2(d) and its Lean form | n = 1; n = p; q = 3, n = 2; q = 2, n = 3; chart nonempty | 1·x = x; (p : k) = 0 excluded by `hn`; supersingular K3, Br[2] = 0 as ρ = b₂ and H³ is torsion-free; smooth cubic surface, rational, Br = 0; over c_W: T^(q+1) = −1 has q + 1 roots and y + w = 1; q + 1 ≡ 1 mod p so 4.1(b) applies | true as typed, equal to the 𝔾_m-clause of 4.2(b) | none |
| 4.3(a) | t = 0, r = 0; A = B = ℤ; A = ℤ², bounded digits | 1·b = c·x; x = r·0 + ℓ^t·y; induction: δ + ℓv′ ≤ 1 + ℓ(ℓ^t − 1) < ℓ^(t+1); deg(D₀x − ℓ^t·c′·H) = 0; D₀x = r(uy′) + ℓ^t(u′y′ + c′H); Σ i·v_i ≤ Nℓ(ℓ−1)/2 < ℓ²N residues | holds | none |
| 4.3(b)–(e) | ℓ = char k; t = 0; root data on Spec k against X_S | no root datum (n must be invertible, TwistedBundlesAndHermitianPencils Convention (iii)); ℤ/1 = 0; a datum on Spec k pulls back to X_S, the direction (c) needs; only H²(X_S, μ_ℓ) finite is used of the finiteness hypothesis, which is filed | holds | none |
| Unit AlgebraicVectorBundles §4.3 | e ↦ w·e; T²; k × k; d = 0 | c_i ↦ w^(−(d−i))·c_i against (we)^(d−i); rank 2, one point; (T − α)(T − β); ∅ | holds | none |
| Unit SchemeAndStackFoundations §4.26 | 𝔸² at the origin; m = 1; 𝔾_m with (t − 1) | {x·T₁ = y·T₀}; b = id, E = ℙ⁰; t a nonconstant unit, units of k[s] constant | holds | N01 |
| Unit SchemeAndStackFoundations §4.27 | ℙ² ⊔ ℙ²; a curve; xy on ℙ²; (b) over k̄ | two lines; two points at depth 1; two lines meeting; normal and connected gives integral, closed points of dimension dim X ≥ 2, (S₂) gives depth 2 | holds | none |
| Unit AlgebraicModuliForArithmeticGeometry §1.10 | ℙ¹, n = 2; blow-up of ℙ², L = H − E, N = O(1) | conic; (H − E)² = 0, (2H − E)² = 3; (g∘f, a, b∘f) = (id × σ)∘((g, b) × id)∘(f, a), a composite of immersions | holds | N01 |

## Suggested.lean: declarations

Nineteen declarations read, each against its elaborated type (no `variable` in the file, so no
binder can be lost; none is). No Lean was run in this pass.

| declaration | context (binders, instances) | README | agrees |
|---|---|---|---|
| `projO1`, `projCoord` | `k : Type u`, `[Field k]`, `σ : Type u` | Convention (ii) | yes |
| `pullSection` | `X S : Scheme.{u}`, `p`, `L`, `s` | Convention (i) | yes |
| `IsCoverOfDegree` | `IsFinite p ∧ Flat p ∧ ∀ s, p.finrank s = d` | 1.1(a) | yes |
| `planeScheme`, `planeCoord` | indices 0, 1, 2 for x, y, w | Convention (ii) | yes |
| `lineIdeal` | zero ideal of `pullSection p _ (planeCoord k 0)` | 1.2 | yes |
| `PlaneSheet` (13 fields), `PlaneSheet.instOver` | `b.succ` is y for side 0, w for side 1; value read through `planeCoord k 1 + planeCoord k 2`; structure map `p ≫ toSpecCoeff` | 1.2 | yes |
| `IsSmoothProjectiveSurface`, `IsBirationalOver`, `IsVeryAmpleOver` | `[S.Over (Spec (.of k))]`; finite `σ : Type u` | 2.1 | yes |
| `exists_birational_veryAmple_selfIntersection_eq` | `[IsAlgClosed k]`, `hS`, `hH`, `hHH` | 2.1(b) | yes |
| `exists_planeSheet_birational` | `[IsAlgClosed k]`, `hS` | 2.2(d) | yes |
| `endpointForm`, `endpointIdeal`, `endpointSurface` | variables 0–3 for x, y, w, T; every d ∈ ℕ | 4.1(a), (f) | yes |
| `exists_frobenius_factorization` | `[IsAlgClosed k]`, `[Fact p.Prime]`, `[CharP k p]`, `0 < e`, `K : Type u`, `[CharP K p]`, chart `X 1 + X 2` | 4.1(f) | yes |
| `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero` | as above, `n : ℕ`, `(n : k) ≠ 0`; `Sheaf.H` of `Scheme.GmEtale` in degree 2 | 4.2(d) | yes |

Headline theorems: the positioning (stated); the pencil (not statable: no books or spectral covers
at the pins; named in the docstring); the endpoint (the 𝔾_m-clause and the Frobenius factorisation
stated on the hypersurface; the Chern-class and lattice clauses named in the docstring as lacking
the Kummer Chern class, which TwistedBundlesAndHermitianPencils Convention (vi) also records). No
statable headline is absent. No declaration is padding: the four theorems are substantive and each
of the fifteen definitions is used by one of them.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §§4.1 and 4.2 | yes, main | yes | linear schemes; relative Spec as a right adjoint |
| 1.1 | AlgebraicVectorBundles Layer 4, the added §4.3 | added unit | yes | (a), (b), (c) give 1.1(d)(i)–(ii), (iv), (f); §4.2 is the layer's last unit on main |
| 1.2 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes, open head | yes | flags, U_z, D_m; "lies over π in degree d", split flags, panels |
| 1.2 | StableReduction §2.5 | yes, main | yes | relative ampleness |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | high powers of an ample bundle are very ample, closed embedding for proper maps |
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11 and 5.9 | yes, main | yes | `relativeProj_closedImmersion`; modifications; the pairing |
| 2.1 | SchemeAndStackFoundations Layer 4, the added §4.26 | added unit | yes | main's last unit there is §4.25; N01 |
| 2.1 | StableReduction §4.1 | yes, main | yes | blow-up projective, 𝒪(1) the exceptional ideal |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 and Layer 1, the added §1.10 | yes, main; added unit | yes | main's last unit there is §1.7a; N01 |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes | numerical intersection as the coefficient of n₁⋯n_d; projection formula with the degree of the function-field extension, zero when the dimension drops |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, main | yes | E² = −1, π^*D·E = 0, pullback preserves intersections |
| 2.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | `bertini_smoothness` over an infinite field, very ample systems |
| 2.2 | SchemeAndStackFoundations Layer 4, the added §4.27 | added unit | yes | clause (a) is StacksVarieties Lemma 48.3 |
| 2.2 | ModularCurves §0.9 | yes, main | yes | miracle flatness; rank locally constant |
| 2.2 | StableReduction §2.5 | yes, main | yes | with Tau Ceti `isFinite_of_isAmple_pullback` |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes | projection formula |
| 3.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes, open head | yes | as for 1.2 |
| 4.1 | SchemeAndStackFoundations §0.9a | yes, main | yes | hypersurface certificate, smooth and geometrically integral; C01 |
| 4.2 | TwistedBundlesAndHermitianPencils §§1.1, 1.2, 1.3 and 3.1 | yes, open head (which moved since round 1; read again) | yes | 1.1(a), 1.2(c), 1.3(a); injectivity for noetherian integral schemes with regular local rings |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes, open head | yes | U_z |
| 4.2 | EtaleCohomologyFoundations §§0.9, F.0.4, F.3 and F.10.2 | yes, main | yes | projective bundle formula (Check only); equivalence of étale sites under a universal homeomorphism; finiteness; absolute Frobenius acts as the identity |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main | yes | homotopy invariance, k algebraically closed, torsion prime to the characteristic |
| 4.2 | SchemeAndStackFoundations §2.22 | yes, main | yes | `brauer_kummer_sequence` |
| 4.2 | PurityForFlatCohomology §§7.9 and 8.10 | yes, main | yes | through TwistedBundlesAndHermitianPencils §3.1 |
| 4.3 | TwistedBundlesAndHermitianPencils §§1.1 and 4.3 | yes, open head | yes | Kummer sequence; pairs, π, the long exact sequence |
| 4.3 | SchemeAndStackFoundations §3.3 | yes, main | yes | degrees on curves |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12 | yes, main | yes | (i) Nakai–Moishezon over any field; (b) finite order over an algebraic extension of a finite field |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness |
| unit 4.26 | StableReduction §4.1; SchemeAndStackFoundations §§0.3, 0.8 and 4.11 | yes, main | yes | Rees algebra and 𝒪(1); `relativeProj_closedImmersion`; `etale_coordinates` |
| unit 4.27 | SchemeAndStackFoundations §4.13 | yes, main | yes | Serre's criterion |
| unit 1.10 | AlgebraicModuliForArithmeticGeometry §1.4; SchemeAndStackFoundations §0.3 | yes, main | yes | no stability under powers or composites is stated in §1.4 (its API and `amplePowersAndFixedTwists` read) |
| unit 4.3 | AlgebraicVectorBundles §§4.1 and 4.2 | yes, main | yes | its own roadmap |

Comparison citations opened: EndoscopicTransferAndUnitaryTraceComparison §3.8 (spectral curves over
a curve only, so the general unit has no second owner), K3Surfaces §0.2 and its Examples,
EllipticSurfacesAndUniruledness §1.5 (its Checks name Fermat surfaces of degree p^ν + 1).

Dependency check:

    depcheck: 75 roadmaps, 273 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
    sections: 0 finding(s) against 2cf5cc986ed6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 19 of 19, against their elaborated types and README statements; no
  `set_option`, no `lemma`, no sorry'd data, no placeholder.
- Targets read: 10 sections (1.1–4.3) with every clause, 6 Conventions, the 4 supplier units and
  `additions.json` (layer headings as the suppliers write them; ids past the last unit on main).
- Checks tested: 37 Checks and 7 worked examples of the README and 14 Checks of the units,
  recomputed; none false, none vacuous. 35 rows of computed instances above.
- Locators verified in the texts: StacksMorphisms Lemma 38.7 (tag 0892, p. 85; part (2), for a
  quasi-affine morphism), Definition 39.1 (01VM, p. 86), Lemma 44.7 (01WE, p. 103); StacksVarieties
  Lemma 48.3 (0FD9, p. 111) with its three hypotheses, Lemma 48.2 (0FD8), Section 0FVD; OAI26TCD
  Theorem 3.11 (p. 21), Definition 8.1 and display (8.1) (p. 40), Definition 8.2 and Proposition 8.3
  (p. 41), Lemma 8.4 (p. 42), Lemma 8.5 (p. 44), Lemma 10.3 (p. 49, its proof ending on p. 50),
  Remark 10.4 (p. 50), page numbers read from the running heads; OAI26lib `Main.lean` (the lattice
  clause with digits in `Fin (ℓ^t)`, `r` coprime to `ℓ^t` and a root datum on Spec k, as 4.3(b);
  the assembly from `position`, `projected`, `Hermitian.exists_sheet` and `pencil`, as Downstream
  consumers says).
- Library declarations at the pins: 28 opened by name and file, among them
  `Scheme.GmEtale` and `Scheme.muEtale` (small étale site), `kummerSequence_shortExact` (big site,
  as the docstring says), `LineBundleClass.frameTorsorClassEquiv` (a nonabelian H¹),
  `CategoryTheory.CommMon.gCommRingSections`, `GradedQuasicoherentAlgebra.pullbackGradedSections`,
  `flat_of_locallyQuasiFinite_to_projectivePlane` (normal, integral, dimension ≥ 2),
  `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (étale residue field),
  `Scheme.Hom.one_le_finrank_iff_surjective`, `Scheme.Hom.isLocallyConstant_finrank` (local finite
  presentation), `Proj.veroneseIso`, `Proj.isClosedImmersion_segre`,
  `isPullback_blowupMap_of_flat`, `etale_coordinateBlowupChartMap`.
- Ownership: no roadmap on main or open states connectedness of ample divisors (no occurrence of
  tag 0FD9), stability of relative very ampleness under powers and composites, the embedding of a
  blow-up by generators, or spectral covers over a general base.
- Policy: the pull request changes only the package folder; no machine path, no pull-request
  number, no source line number in the README, the Lean file or the units.
- Filed text: 16 sections compared; departures: none

(The sixteen, of the filed text of board issue 40708: scope and statuses, owned elsewhere,
Conventions, §§7–16, the manuscript, the relation to Part III, and why it matters. The added
clauses 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e)–(f), 4.2(a), (c), (d) stand beside the filed ones,
which keep their statements and statuses; §15's Br(X_S)[n] = 0 is carried inside 4.2(b).)

## Not verifiable

- The OAI26lib locators other than `Main.lean` (about 60 files and the declarations named in
  them), and with them the filed statuses "proved in the collection's Lean development": only
  `Main.lean` is held. The statuses stay as filed.
- That the deformation statement is "one of the three inputs" behind the formal counterpart of
  Theorem 3.11 (Downstream consumers): the assembling file is not held.
- "(its §7)" of DivisorClassesOnSurfacesOverFiniteFields: that roadmap has a filed target and no
  README yet. It is a consumer.
- Elaboration: no Lean was run; the types were read as recorded for this head.

## Questions for the author

- None.

## Source issues

- none

## For the human reviewers

- **Licence.** The sources are OpenAI's preprint and Lean library (repository openai/math, Apache-2.0 with an unfilled copyright placeholder, as the filed text records); `Suggested.lean` shares no declaration name with the one library file held.
- **Not tested.** OAI26lib has the largest share of the locators; only its `SurfaceDeformation/Main.lean` could be read, so wording and arrangement were not checked against its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0cff7856329cb3670305445bad324aaba2edb421", "job": "RT-TwistedBundlesAndHermitianPencilsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
