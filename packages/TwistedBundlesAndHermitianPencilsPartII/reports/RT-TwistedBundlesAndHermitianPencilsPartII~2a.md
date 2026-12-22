<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42200#issuecomment-7944610704 -->
Red team round 2 pass a (claude) of 0cff785

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (OAI26TCD at Definition 8.1 and the paragraph after it, display (8.1) and its proof, the end of the proof of Lemma 10.3, Remark 10.4, Definition 8.2 to Lemma 8.5; StacksMorphisms at 38.7, 39.1, 44.7; StacksVarieties at 48.3), none shared beyond what the mathematics forces (longest common run 5 words, in item (i) of the relation to the manuscript); largest share OAI26lib, all 10 Locator lines (about 70 file locators, against 12 of OAI26TCD and 7 of the Stacks project); contents compared with OAI26lib: not possible, only one of its files is held (see the human reviewers' section); against OAI26TCD §8 (8.1 the two endpoints, then the semistable model): independent.

**Research link:** The headline targets are the surface geometry below the geometric deformation statement of OpenAI's 2026 preprint on the Tate conjecture for divisors and its formal library; the endpoint is the Fermat (Hermitian) surface of degree q + 1, whose unirationality is Shioda's (1974). Rests on EllipticSurfacesAndUniruledness §1.5, the README's relation to the manuscript and OAI26TCD §8.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26TCD and OAI26lib (openai/math, not refereed), which carry every headline. Field: algebraic geometry, theorems. No cited author matches the pull request's author. Lowest rung: pinned blow-ups and intersection numbers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and four format notes, none blocking. Every finding
and correction of round 1 is repaired at this head except two that were settled without an edit
(the shared addition ids, and the layer-form citations in three `*Needs:*` lines), and the repairs
introduced one stale line (C01). I recomputed every identity, Check and worked example of the
README and of the four supplier units, opened every cited supplier section and every cited library
declaration at the pins, and checked every locator into the three sources that are held. No stated
result, Check or sentence of commentary was found false.

Source independence: 14 passages compared with 3 sources (OAI26TCD at Definition 8.1 and the paragraph after it, display (8.1) and its proof, the end of the proof of Lemma 10.3, Remark 10.4, Definition 8.2 to Lemma 8.5; StacksMorphisms at 38.7, 39.1, 44.7; StacksVarieties at 48.3), none shared beyond what the mathematics forces (longest common run 5 words, in item (i) of the relation to the manuscript); largest share OAI26lib, all 10 Locator lines (about 70 file locators, against 12 of OAI26TCD and 7 of the Stacks project); contents compared with OAI26lib: not possible, only one of its files is held (see the human reviewers' section); against OAI26TCD §8 (8.1 the two endpoints, then the semistable model): independent.

Research link: The headline targets are the surface geometry below the geometric deformation statement of OpenAI's 2026 preprint on the Tate conjecture for divisors and its formal library; the endpoint is the Fermat (Hermitian) surface of degree q + 1, whose unirationality is Shioda's (1974). Rests on EllipticSurfacesAndUniruledness §1.5, the README's relation to the manuscript and OAI26TCD §8.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests for OAI26TCD and OAI26lib (openai/math, not refereed), which carry every headline. Field: algebraic geometry, theorems. No cited author matches the pull request's author. Lowest rung: pinned blow-ups and intersection numbers.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): the clause H²(X, 𝔾_m)[n] = 0 was statable and absent | repaired | README 4.2(d) (lines 924–930) states it on the hypersurface; `Suggested.lean` lines 259–271 state `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero` with `[IsAlgClosed k]`, `[CharP k p]`, `0 < e`, `(n : k) ≠ 0`; the docstring's second bullet now ends "The clause `H²(X, 𝔾_m)[n] = 0` needs no Chern class and is stated above"; Convention (vi) (lines 159–163) says the same. Recomputed below; no new error |
| pass a, C01 and pass b, N02: two addition ids are shared with other open work | not edited, as the repair says; still so | see C03 |
| pass a, C02: "planned" for the two roadmaps without a README | partly repaired | "is planned to state" (line 7), "is planned to consume" (line 51), "is planned to assemble" (line 1098), "is planned to rest (its §7)" (line 1106): the wording is repaired, the pointer "(its §7)" stays; see C04 |
| pass a, C03 and pass b, C03: the digit lemma in the Lean file | repaired | `exists_digit_decomposition` is gone from `Suggested.lean`; README 4.3(a) keeps the statement; the docstring's last bullet and Convention (vi) say why. The repair left one stale line, C01 |
| pass a, C04 and pass b, C04: Checks using sections outside the Needs lines | repaired | 4.2 Needs (line 979) now has EtaleCohomologyFoundations §0.9; the Layer 4 Dependencies say "for the Check on ℙ²_k" |
| pass a, N01: Dependencies paragraphs shorter than the Needs lines | repaired | Layer 2 (line 636) has StableReduction §2.5; Layer 4 (lines 1089–1092) has RankGapsOnThickCrosses §1.1, SchemeAndStackFoundations §2.22, PurityForFlatCohomology §§7.9 and 8.10 |
| pass a, N02 and pass b, N04: a Tau Ceti name under "Mathlib" in the unit for AlgebraicModuliForArithmeticGeometry | repaired | the unit's Needs line reads "Tau Ceti `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`, …"; the same slip is in another unit, N01 |
| pass a, N03 and pass b, N01: Needs lines cite the added sections by layer | disputed by the repair, with a reason that holds | the section check reads the suppliers as they are on main, where the three ids do not exist; it reports 0 findings on the present form (output below). Not raised again |
| pass b, C01: "Section 0FD4" for Lemmas 0FD8 and 0FD9 | repaired | References, line 1396: "(Section 0FVD)"; StacksVarieties line 5073 carries tag 0FVD, lines 5111 and 5173 the two lemmas |
| pass b, C02: the degree p^e + 1 form follows in one step | repaired | `exists_planeSheet_birational_pow_add_one` is gone; README 2.2(d) keeps the sentence; with threshold m, p^(m+1) + 1 ≥ 2^(m+1) + 1 > m |
| pass b, N03: board paths in the manifest | repaired | both `version_note` fields name the three roadmaps |
| pass b, N05: a Check on the listing of corner values | repaired | Layer 3 Example, lines 794–798; recomputed: with the endpoint's Y-values listed (−1, 1), a_(Y,0) − a_(Y,1) = 2μ_A − 2μ_Z, zero at (1 : 1) |

## C01 — The Mathlib contract still lists `IsOfFinAddOrder`, which nothing in the roadmap uses any more

A reader of the supplier contracts looks for where the declaration is used and finds nothing. It
was the carrier of "has finite order" in the Lean form of the digit lemma, which round 1 removed;
the name now occurs once in the package, at the end of the Algebra bullet under "From Mathlib"
(README line 1232), and 4.3(a) says "has finite order" in prose. Drop the name from that bullet.

## C02 — The Needs line of 4.1 lists §1.1 only, but 4.1(c) is a statement about spectral sheets and their corner values

A tool that builds the order of work from the Needs lines sees no edge from 4.1 to 1.2. Statement
4.1(c) (lines 825–827) says that an endpoint model "is a spectral sheet of degree d" with given
corner values, and its route produces corner points; sheets, spectral sheets and corner values are
defined in 1.2 (lines 303–309). The Needs line (line 891) and the Layer 4 Dependencies (line 1089)
give "§1.1; SchemeAndStackFoundations §0.9a". The edge creates no cycle (1.2 needs 1.1 and
suppliers only). Add §1.2 in both places.

## C03 — Two of the four section numbers given to the supplier additions are also taken by other open work; the second to merge renumbers its addition and its citations

Unchanged from round 1 and recorded once, as nothing in this package needs an edit now.
AlgebraicModuliForArithmeticGeometry §1.10 is also the id that the open pull request adding
RankGapsOnThickCrosses gives its section "Detection of cohomology on thickenings"; that roadmap is
a supplier of this one and merges first, so this package's unit and its citations (README lines
442, 455, 1125, 1331) move. SchemeAndStackFoundations §4.26 is also the id that the open pull
request adding ResolutionInPositiveCharacteristic gives its own new section; if the blow-up unit
moves, the connectedness unit §4.27 and the citations of both (lines 116, 438, 541, 1123–1124,
1312, 1319) move with it. On main both ids are free today: the layers end at §1.7a and §4.25.

## C04 — "(its §7)" in the consumers paragraph points into a roadmap that has no README

A reader who follows the pointer at line 1106 finds no section: DivisorClassesOnSurfacesOverFiniteFields
is neither on main nor an open pull request, and the sentence already says "is planned to rest".
The filed text has the citation, so it is rightly kept; would the author write "(§7 of its filed
target)", or "(its planned §7)", so that the pointer says where it can be read?

## N01 — In the unit for AlgebraicVectorBundles the Tau Ceti names stand without their namespace

`additions/avb-spectral-covers.md`, Needs line: `totalSpace`, `totalSpaceHomIso`,
`FiniteLocallyFreeSheaf`, `InvertibleSheaf.zeroIdealSheaf` are `TauCeti.AlgebraicGeometry.totalSpace`
and so on, as the README's own Needs line of 1.1 writes them.

## N02 — A suggested pointer for clause (a) of that unit

For the local model Spec R[T]/(P) the pin already has the affine-line case:
`Polynomial.zeroSchemeIsoAdjoinRoot`, `Polynomial.Monic.isFinite_zeroIdealSheaf` and
`Polynomial.Monic.finrank_zeroIdealSheaf` (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/AffineLine.lean`).
They are the trivial-bundle case, no duplicate of the unit; naming them beside
`AdjoinRoot.powerBasis'` would save an implementer the search.

## N03 — The page of the end of the proof of Lemma 10.3

Item (v) of the relation to the manuscript (line 1191) locates "the end of the proof of its
Lemma 10.3 (p. 49)"; the lemma is stated on p. 49 and the correction to degree zero on both
branches is on p. 50 (OAI26TCD lines 2489–2495). "pp. 49–50" would be exact.

## N04 — `IsSmoothProjectiveSurface` is also the name of a predicate of EllipticSurfacesAndUniruledness

The fully qualified names differ, so nothing clashes. That roadmap (on main) asks geometric
integrality and uses a class; this one asks integrality and uses a `def`. The two agree over an
algebraically closed field, the only case in which this file uses its predicate. One clause in 2.1
("as in EllipticSurfacesAndUniruledness, Conventions, over an algebraically closed field") would
tell a reader that the two are the same notion there.

## The adversarial pass: README targets

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Convention (ii), corners and U_z | c_Y, c_W, (0 : 1 : −1) | c_Y = (0:0:1): x = y = 0, w = z = 1; c_W = (0:1:0): x = w = 0, y = z = 1; z = y + w = 0 on the line only at (0:1:−1) | holds | none |
| 1.1(a), (e) covers | k ⊔ k with fibre ranks 1, 2; d = 0; d = 1 | rank function (1, 2), no degree; X = ∅; O_S → p_*O_X bijective. Finite flat with constant fibre rank is finitely presented by `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` (hypothesis: rank n at every maximal ideal) | holds | none |
| 1.1(d)(iii) scaling | P = T² + a₁T + a₀; s = 0, 1 | P^(0) = T², P^(1) = P; coefficient of T^i lies in M^(d−i) ⊗ L^(d−i); with s^i: 0·T² + 0·T + a₀ | holds | none |
| 1.1(d)(iv) | Spec(k × k), u = (α, β), α = β | (T − α)², minimal polynomial T − α | holds | none |
| 1.1(d)(v), (f) | Y = X = Spec k[T]/(T²), T ↦ 0; d distinct values over K ⊋ κ(s) | one value 0, ν not an isomorphism; Vandermonde determinant ∏(a_j − a_i) ≠ 0 makes 1, u, …, u^(d−1) a K-basis of the d-dimensional fibre algebra, so the map is onto on the fibre | holds | none |
| 1.2(a), (b) | S arbitrary; x in the charts y = 1, w = 1 | x is a variable of O_S[x, w], resp. O_S[x, y]: a nonzerodivisor; flat pullback keeps it; the four conditions of RankGapsOnThickCrosses §1.2 ("d ≥ 2; π flat, quasi-compact, locally of finite type, separated; x a nonzerodivisor; D → S × ℙ¹ finite flat of rank d") each hold | holds | none |
| 1.2 Checks and Layer 1 Examples | T² − y² − w²; T² − yw; (x² : y² : w²); T² − x²; T² − x² + y² − w² over 𝔽₃ | corner restrictions T² − 1 twice; T² twice; D = {x² = 0}; planes T = ±x with D a double line; T² + 1 takes 1, 2, 2 at 0, 1, 2 | hold | none |
| 2.1(a) one step | sections s_i·s_j(f(b)) − s_j·s_i(f(b)) | cut out f(b) in the embedding; pulled back they vanish only on f⁻¹(f(b)) = {b}, f being an isomorphism over a neighbourhood of f(b); E·E = −1, E·p^*M = 0 | holds | none |
| 2.1(b) reached pairs | h = 1, d = 65; general h | m = 9, 81 − 65 = 4², r = 4 < 9, A = p^*O(9) ⊗ E^(−4), A·A = 81 − 16 = 65; (a+b+c+e)² ≤ 4(hm² − d) < 4h(2m − 1) < 8hm < m² since m > 8h; step: (p^*K ⊗ E^(−n))² = K·K − n² | holds | none |
| 2.1 Checks | ℙ², O(1); blow-up of a point | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1 − 0 + 0 = 1; χ(O(2)) − 2χ(O(1)) + χ(O) = 6 − 6 + 1 = 1; (H − E)² = 1 − 1 = 0 | hold | none |
| 2.2(a), (e) | infinite non-closed k; the characteristic-2 quadric t² + xt + yw | Bertini for S and for the curve {x = 0}; partials (t, w, y, x) vanish only at 0; fibre equation s²F(P) + sB(P, v) + F(v) with B(P, v) = x, branch line x = 0; D = {t² = yw}; with y first, D = {t(t + x) = 0} | holds; generality needed | none |
| 2.2(b) | u in the span of x, y, w | value c at both points over c_Y (x = y = 0, w/z = 1): not separating, so the conditions u(x) = u(x′) are proper | holds | none |
| 2.2(c), (f) | ℙ² ⊔ ℙ²; T² − x²; d = 0 | two lines; connected double line, not reduced; X = ∅ is not connected, so nothing is claimed; depth 2 from a regular system of parameters of O_(ℙ²,p(ξ)) in the flat local extension | holds | none |
| 2.2(d) | threshold m, d = p^(m+1) + 1 | ≥ 2^(m+1) + 1 > m; d ≥ 2 for the sheet | holds | none |
| 2.3 | a spectral sheet; D_A | characteristic polynomial of T on R[T]/(P) is P; D_A → line is the base change of p_A, flat, so the open part over V ∩ line is schematically dense | holds | none |
| 3.1(a) gauges, Checks | (O, 2) on Spec ℤ; (O(1), x) on ℙ² | good locus Spec ℤ[1/2], pullback to 𝔽₂ is (𝔽₂, 0); good locus the complement of the line | hold | none |
| 3.1(e) | the split-flag conditions of RankGapsOnThickCrosses §1.2 | H_x = H; σ^*x = σ^*a_b = 0; marks read through o^*t_g take the values δ_(jj′) | holds | none |
| 3.2(a), (b) | c_Y, c_W | base(a) at c_Y (w = 1, y = 0) is ∏(T − a_(Y,i)), at c_W is ∏(T − a_(W,i)) | holds | none |
| 3.2(c) marks | d = 2, b = Y, i = 0; line-bundle degree | (u − a_(Y,1))(a_(Y,1) − a_(Y,0))(a_(W,0) − a_(W,1))(a_(W,1) − a_(W,0)): δ at u = a_(Y,0), 0 at u = a_(Y,1); (d − 1) + 2d(d − 1) − (d − 1) = 2d(d − 1) factors of N | holds | none |
| 3.2(d) and the Example | φ = (1:0), θ = μ_A(φ); d = 2 | P(φ) = base(a^A) + (P_A − base(a^A)) + (T^d − T^d) = P_A; ink (2μ_A + 2μ_Z)(−2μ_A − 2μ_Z)(2μ_A + 2iμ_Z)(−2μ_A − 2iμ_Z), zeros (1:−1) and (−i:1) = (1:i); at (1:0) the value is 16 ≠ 0 | holds | none |
| 4.1(a)–(c) | d = 0, 1, 2, p; corners; (0:1:−1) | F₀ = 0; F_p = (T − x + y + w)^p; F_d at c_Y is T^d − (−1)^d, at c_W is T^d + 1, at (0:1:−1) is T^d; ∂F_d/∂X_i = ±d·X_i^(d−1), the certificate of SchemeAndStackFoundations §0.9a with N = d, m = d − 1, c = 1 < n | holds | none |
| 4.1(d)–(f) | the identity; D ≠ 0, D = 0; q = 2 | with Y = X + cb: (Y + b)^(q+1) − Y^(q+1) = Y^q b + Y b^q + b^(q+1) = X^q b + X b^q + (c^q + c + 1)b^(q+1); sum of the two instances U^q a^q + U a^(q²) + W^q + W = v^q + v + DU; v = r + Db′, U = −(D^(q−1)b′^q + b′) gives r^q + r; D = 0 uses q > 1; roots of T^q + T satisfy T^(q²−1) = (−1)^(q+1) = 1 | holds | none |
| 4.2(a) and Checks | ℙ², ψ = id; Spec ℝ, n = 2; ψ = id on a K3 | ℤ/n·c₁(O(1)); Br(ℝ)[2] = ℤ/2; K → κ(y) → K the identity forces κ(y) ≅ K, an algebraically closed subfield of a function field lies in the constants, so y is generic and K ≅ k(t₁, t₂) | hold | none |
| 4.2(b)–(d) | q = 3, n = 2; q = 2, n = 3; n = 1; n = p | Fermat quartic in characteristic 3: ρ = b₂ = 22 and H³(X, ℤ_ℓ) torsion-free, so Br[ℓ^∞] = 0; a cubic surface, rational, Br = 0; trivial; excluded by n ≠ 0 in k; the chart contains the points over c_W, where y + w = 1 and T^(q+1) = −1 has q + 1 roots | holds | none |
| 4.3(a) digit lemma | A = B = ℤ; A = ℤ², B = ℤ; t = 0, r = 0 | step: δ + ℓv′ ≤ 1 + ℓ(ℓ^t − 1) < ℓ^(t+1); D₀x = r(uy′) + ℓ^t(u′y′ + c′H), deg y′ = D₀ℓ^t c′ − ℓ^t c′D₀ = 0; second Check: Σ i·v_i ≡ r⁻¹x₂ mod ℓ^t, fewer than ℓ²N values for digits ≤ N | holds | none |
| 4.3(b)–(e) | ℓ = char k; t = 0; d = p^e + 1 | no root datum of order ℓ^t, t ≥ 1 (μ_p is trivial on reduced schemes of characteristic p); ℤ/1 = 0; d ≥ 3 and d ≡ 1 mod p | holds | none |
| Layer 4 Examples | q = 3; p = 2, e = 1 | T⁴ = 1 at c_Y, T⁴ = −1 at c_W; F₃ = T³ + x³ + y³ + w³ in characteristic 2, cube roots of 1 on both sides, only 1 in 𝔽₂ | hold | none |
| Unit AlgebraicVectorBundles §4.3 | T² over k; d = 0; e ↦ w·e | Spec k[T]/(T²); X_P = ∅; c_i ↦ w^(−(d−i))c_i | holds | N01, N02 |
| Unit SchemeAndStackFoundations §4.26 | 𝔸² at 0; ℙ² with two linear forms; 𝔸¹; 𝔾_m | {xT₁ = yT₀}; I(1) generated by the two forms, O(1) = b^*O(1) ⊗ O(−E); b = id, E = ℙ⁰; chart (u, t) ↦ (u, ut) with fibres a line, a point, ∅ over (0,0), (1,0), (0,1); units of k[s] are constants | holds | C03 |
| Unit SchemeAndStackFoundations §4.27 | ℙ² ⊔ ℙ²; a curve; ℙ² with s = xy | two lines; two points at depth 1; two lines meeting, connected; the statement of clause (a) is StacksVarieties Lemma 48.3 with its three hypotheses (regular section, depth ≥ 2 at closed points, X connected) | holds | none |
| Unit AlgebraicModuliForArithmeticGeometry §1.10 | ℙ¹, n = 2; blow-up of a point with N = O(1) | conic graph; (H − E)² = 0, (2H − E)² = 4 − 1 = 3; (f, v∘a) = (id × v)∘(f, a) | holds | C03 |

## The adversarial pass: declarations of `Suggested.lean`

The file has no `variable` line; every binder is in each signature. I ran no Lean; the elaborated
types are those recorded for this head, read against the README.

| declaration | README | compared | result |
|---|---|---|---|
| `projO1`, `projCoord` | Convention (ii) | real bodies on `Proj.twistingSheaf`, `Proj.toTwistingSheaf`; invertibility from `Proj.iSup_basicOpen_X_eq_top` (present at the pin) | agree |
| `pullSection` | Convention (i) | `Scheme.Hom.pullbackSections` at ⊤ | agrees |
| `IsCoverOfDegree` | 1.1(a) | finite ∧ flat ∧ `finrank = d` at every point; d = 0 gives X = ∅ | agrees |
| `planeScheme`, `planeCoord` | Convention (ii) | indices 0, 1, 2 ↦ x, y, w | agree |
| `lineIdeal` | 1.2 | zero ideal of p^*x, index 0 | agrees |
| `PlaneSheet` (8 property fields) | 1.2 | side b ↦ axis `planeCoord k b.succ`: 0 ↦ y, 1 ↦ w; vanishing of x and the axis at a k-point is the corner; value σ^*u = a·σ^*p^*(y + w); `two_le` | agrees; the wrong corner (0:1:0) for Y has y = 1 and is excluded |
| `PlaneSheet.instOver` | 1.2 | π∘p | agrees |
| `IsSmoothProjectiveSurface`, `IsBirationalOver`, `IsVeryAmpleOver` | 2.1 | integral ∧ projective ∧ smooth of relative dimension 2; over k and an isomorphism over a nonempty open (V = ∅ excluded); immersion over k into ℙ^σ_k, σ finite, pulling `projO1` to the class | agree; N04 |
| `exists_birational_veryAmple_selfIntersection_eq` | 2.1(b) | hypotheses `IsAlgClosed`, surface, very ample, 0 < H·H; ∃ d₀ ∀ d ≥ d₀ | agrees; instance d = 65 on ℙ² above |
| `exists_planeSheet_birational` | 2.2(d) | ∃ d₀ ∀ d ≥ d₀, sheet, birational, X and D smooth | agrees |
| `endpointForm`, `endpointIdeal`, `endpointSurface` | 4.1(a), (f) | X 3^d − X 0^d + X 1^d − (−X 2)^d; d = 0 gives the zero form, said in the docstring | agree |
| `exists_frobenius_factorization` | 4.1(f) | `Spec.map (iterateFrobenius K p e) ≫ s = Spec.map γ ≫ β`; chart `basicOpen (X 1 + X 2)`; for s generic no constant β works (the residue field map is the identity), so the statement is not vacuous | agrees |
| `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero` | 4.2(d) | `n • x = 0 → x = 0` on `(Scheme.GmEtale _).H 2`; n = 0 excluded by `(n : k) ≠ 0` | agrees |

Headline theorems: the positioning (stated), the pencil (not statable, said in the docstring: no
carrier for books and spectral covers), the endpoint (its 𝔾_m-clause stated in 4.2(d); its
Chern-class and lattice clauses not statable, said in the docstring; I confirmed that the pin has
`GmEtale`, `muEtale` and the Kummer sequence on the big étale site only, and no comparison of
`LineBundleClass` with H¹ of `Sheaf.H`). No declaration is padding by the one-tactic probe.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §§4.1 and 4.2 | yes, main | yes | linear schemes, relative Spec |
| 1.1 | AlgebraicVectorBundles Layer 4 (the added §4.3) | added by this package; the layer ends at §4.2 on main | yes | clauses (a)–(c) cover 1.1(d)(i), (iv), (v) and (f) |
| 1.2, 3.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes, at its open head | yes | flags, U_z, "lies over π in degree d", split flags, panels |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes, at its open head | yes | U_z |
| 1.2, 2.2 | StableReduction §2.5 | yes, main | yes | relative ampleness; finiteness is the pinned `isFinite_of_isAmple_pullback` (proper f, pulled-back class ample) |
| 1.2, 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | relative very ampleness; high powers of an ample bundle; closed for proper f |
| 2.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (the added §1.10) | added; the layer ends at §1.7a on main | yes | C03 |
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11 and 5.9 | yes, main | yes | §5.9 defines the pairing by the same four Euler characteristics as the pinned `Chow.intersectionNumber` |
| 2.1 | SchemeAndStackFoundations Layer 4 (the added §4.26) | added; the layer ends at §4.25 on main | yes | C03 |
| 2.1 | StableReduction §4.1 | yes, main | yes | blow-ups projective, O(1) the exceptional ideal |
| 2.1, 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes, main | yes | numerical intersection as the mixed coefficient; projection formula with the degree of the function-field extension, zero when the dimension drops |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, main | yes | E² = −1, π^*D·E = 0, pullback keeps intersections, over an algebraically closed field |
| 2.2 | SchemeAndStackFoundations §4.13 | yes, main | yes | `bertini_smoothness` over an infinite field, for a generating system whose morphism is an immersion |
| 2.2 | SchemeAndStackFoundations Layer 4 (the added §4.27) | added | yes | clause (a) is what 2.2(f) uses |
| 2.2 | ModularCurves §0.9 | yes, main | yes | miracle flatness at a quasi-finite point; rank locally constant |
| 4.1 | SchemeAndStackFoundations §0.9a | yes, main | yes | certificate N·X_i^m = Σ a F + Σ b Δ; smooth when N is a unit; geometrically integral for c < n and degrees ≥ 1 |
| 4.2 | TwistedBundlesAndHermitianPencils §§1.1, 1.2, 1.3 and 3.1 | yes, at its open head | yes | Kummer sequence with H²(X, 𝔾_m)[n] the image of H²(X, μ_n), n invertible; 1.2(c); 1.3(a); injectivity for noetherian integral regular X, with the smooth irreducible case |
| 4.2 | EtaleCohomologyFoundations §§0.9, F.0.4, F.3 and F.10.2 | yes, main | yes | projective bundle formula (Check only); universal homeomorphisms; finiteness; "absolute Frobenius acts as the identity on the étale site and on étale cohomology" |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes, main | yes | the cone proposition: H^i of an affine cone is that of its vertex; 𝔸^m is the cone over ℙ^(m−1) |
| 4.2 | SchemeAndStackFoundations §2.22; PurityForFlatCohomology §§7.9 and 8.10 | yes, main | yes | §7.9(b): injectivity into H²(K, 𝔾_m) for regular noetherian integral X |
| 4.3 | TwistedBundlesAndHermitianPencils §§1.1 and 4.3 | yes, at its open head | yes | pairs, π and the long exact sequence |
| 4.3 | SchemeAndStackFoundations §3.3 | yes, main | yes | degrees on curves |
| 4.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12 | yes, main | yes | 1.7(i) Nakai–Moishezon over any field; 2.12(b) torsion over an algebraic extension of a finite field, X proper |
| 4.3 | EtaleCohomologyFoundations §F.3 | yes, main | yes | finiteness |
| unit §4.26 | SchemeAndStackFoundations §§0.3, 0.8, 4.11; StableReduction §4.1 | yes, main | yes | `relativeProj_closedImmersion`; étale coordinates; SchemeAndStackFoundations already names StableReduction among its suppliers, so no new edge between roadmaps |
| unit §4.27 | SchemeAndStackFoundations §4.13 | yes, main | yes | Serre's criterion |
| unit §1.10 | AlgebraicModuliForArithmeticGeometry §1.4; SchemeAndStackFoundations §0.3 | yes, main | yes | pinned `Proj.segre`, `Proj.isClosedImmersion_segre`, `Proj.veroneseIso` exist |
| unit §4.3 | AlgebraicVectorBundles §§4.1 and 4.2 | yes, main | yes | N01 |

Comparison-only citations opened and found as described: EndoscopicTransferAndUnitaryTraceComparison
§3.8 (the spectral curve for GL_n), K3Surfaces §0.2 (sub-target (i)), EllipticSurfacesAndUniruledness
§1.5 (Fermat surfaces of degree p^ν + 1 in its Checks), SchemeAndStackFoundations §5.11.

## Mechanical checks

```
depcheck: 77 roadmaps, 278 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 86d74297cae6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD and no CYCLE line. The citation resolver lists AlgebraicVectorBundles §4.3 and
SchemeAndStackFoundations §4.27 as found nowhere: they are this package's own units. The Lean names
it lists are fields of `PlaneSheet`, declared in the file.

## Verified sound

- Declarations read: 19 of 19 (4 theorems, 15 definitions; no `variable`, no `set_option`, no
  `lemma`, no sorry'd data, one module docstring).
- Targets read: every clause of 1.1–1.2, 2.1–2.3, 3.1–3.2, 4.1–4.3, the six Conventions and the
  four supplier units; 29 rows recomputed above.
- Checks tested: 37 (README) and 14 (units); none false, none vacuous. The negative controls
  separate: the scaling by s^i, the exchanged corner, the dropped Frobenius twist, digits bounded
  independently of t.
- Locators verified: OAI26TCD 9 of 9 (Theorem 3.11 p. 21; §8 pp. 40–45; Definition 8.1 and display
  (8.1) p. 40; Definition 8.2, Proposition 8.3 p. 41; Lemma 8.4 p. 42; Lemma 8.5 p. 44; Lemma 10.3
  p. 49; Remark 10.4 p. 50; the affine equation z^a − z = x^a·y − x·y^a on p. 40); StacksMorphisms
  3 of 3 (38.7 p. 85, 39.1 p. 86, 44.7 p. 103); StacksVarieties 3 of 3 (48.2, 48.3, tag 0FVD).
- Library declarations opened at the pins: 31 Mathlib and Tau Ceti names of the README and the
  units, all present with the hypotheses the README gives them.
- Sibling citations checked: 28 rows above, on main or at the two open heads.
- Ownership: no roadmap on main or at an open head states spectral covers of books, the embedding
  of a blow-up by generators of its centre, the connectedness lemma, or a vanishing of
  H²(−, 𝔾_m)-torsion for Fermat or Hermitian surfaces; no declaration shares a fully qualified name
  with another roadmap's file.
- Policy: the pull request changes only the package folder; no process words, pull-request numbers
  or machine paths in the README, the Lean file, the units or the manifest.

Filed text: 10 numbered sections (§§7–16) and 7 unnumbered paragraphs compared; departures: none

## Not verifiable

- The OAI26lib locators (about 70 file and declaration names) and with them the filed statuses
  "proved in the collection's Lean development": only `SurfaceDeformation/Main.lean` is held. The
  statuses stay as filed.
- The filed list "Owned elsewhere" names DivisorClassesOnSurfacesOverFiniteFields §§1(a) and 7 (the
  target's first section, board issue 40708); the README carries §7 in the consumers paragraph and
  nothing for §1(a). No filed statement uses §1(a), and that roadmap has no text to open, so I could
  not tell what the citation was for.
- That the deformation statement is "one of the three inputs" behind the formal counterpart of
  Theorem 3.11: the assembling file is not held.
- Elaboration: no Lean was run in this pass.

## Source issues

- none

## For the human reviewers

- **Licence.** The sources are OpenAI's preprint and Lean library (repository openai/math, Apache-2.0 with an unfilled copyright placeholder, as the filed text records); `Suggested.lean` shares no declaration name with the one library file held.
- **Not tested.** OAI26lib has the largest share of the locators (about 70 of 90); only its `SurfaceDeformation/Main.lean` could be read, so wording and arrangement were not checked against its other files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0cff7856329cb3670305445bad324aaba2edb421", "job": "RT-TwistedBundlesAndHermitianPencilsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
