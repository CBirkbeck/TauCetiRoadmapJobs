# Review of RestrictionToSynchronizedIntervalsPartV (pull request #9491 at 0973ba4)
**Verdict:** accepted

**Summary.** Accepted. I recomputed every Check and every witness of the calculus of presented subquotients (Layer 1) and of the bindings of a synchronized cut (Layer 2), and all hold. Each of the 114 supplier citations reaches a section that states what is used. Every locator into the formal library and the two manuscripts is accurate. There are three small corrections, two on the pull request's description and one wrong clause number in a route, and two format notes. Nothing is left for a human to decide.

## C01 — The description's dependency paragraph names no supplier, and its last sentence is false for four of them

A reader of the description cannot tell that this pull request depends on four roadmaps that are not yet in the repository at all. The paragraph opens "Dependencies (the roadmaps the README cites by name and section, …)" but lists none. It then says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." That is false for HyperfiniteLengthCategories and its Parts II, III and VI. The README cites them as suppliers in every layer's Dependencies (lines 262 and 457) and in the Conventions (lines 48–49). They are not on main, and having no pull request, they are absent from the merge-order list. The other names it leaves out are consumers or comparisons, such as InterpolationAtRetainedPlacesPartIV and YoungIntegrationAndRoughPaths.

A text that would be right: "Suppliers: RestrictionSpacesOfStations and its Parts II and III and RestrictionToSynchronizedIntervalsPartIII (open pull requests, in the merge order below), and HyperfiniteLengthCategories and its Parts II, III and VI, which have no pull request yet and must reach main before this one. The other roadmaps the README names are consumers, or are compared only."

## C02 — The description states the end goals as unconditional proofs, and the sentence meant to introduce them breaks off

The summary block says the family is "leading to proofs that zeros of elliptic L-functions over ℚ lie on Re s = 1". The README's Summary (line 3) says these are statements the collection's formal assemblies prove "from named inputs", and the Scope (line 474) names the rendering contract as a hypothesis of the family's headlines. Without that qualifier, the description reads as a route to unconditional proofs of the Riemann hypothesis for these L-functions and of the rank part of Birch and Swinnerton-Dyer. Separately, the sentence that follows the block ends "formal proofs reach from named inputs:", and no list follows the colon.

Would write "leading, from named inputs, to proofs that …" in the summary block, and complete the second sentence with the three results as the README's Summary states them.

## C03 — The route of the 2.9 Preliminaries cites HotPage (10) where the step needs HotPage (1)

An implementer who opens HotPage (10) finds a surjectivity statement, and still lacks the fact the step needs. The step is "dim ey(s, p, x)(T) = dim T for T ≤ range arc(p, x, s.a)(s.b)" at x = s.t·log p, in the route at line 397. It compares the range of the arc, a free bar of dimension B·unit·res μ_s (DigitPage (6)), with Y(s, p, canon), of the same dimension by HotPage (1), using the surjection of DigitPage (11). HotPage (10), the surjectivity of ey above the critical width, adds nothing to (11). The library's `Plates.dim_eye_arc` (ER/Rebase/Knot.lean) uses exactly `free_Y_mass`, `ey_arc_surj` and `arc_free_mass`. Would read "and HotPage (1), DigitPage (6) and (11)".

## N01 — The *Needs:* lines name the HyperfiniteLengthCategories roadmaps without ids

Lines 98, 134, 172, 204, 243, 288, 319, 364, 404 and 438 write "the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section". As a result, the section check reads none of those sections. The ids do stand, with their section signs, in the Dependencies paragraphs (lines 262 and 457), where the repository's tools read them, so no edge is lost. When those roadmaps have READMEs in the repository, would move the ids onto the *Needs:* lines and drop the sentence of the Conventions that explains the form (line 48).

## N02 — Two Conventions bullets describe how "the other parts of the family" cite, which is no longer true of all of them

Lines 22 and 35 say that the other parts cite this roadmap, and its suppliers, by short numbers §1–§10. The designs of Parts VI and VII already cite this roadmap's ids (§1.2(b), §2.9(c) and so on). Would state the correspondence without saying who uses it: "Section k of the short numbering §1–§10, with its clause letters, is section L.k here".

## Verified sound

| statement | instances tried | README side | other side | result | change |
| --- | --- | --- | --- | --- | --- |
| Conventions witness (descent is the image) | X = K³, U = ⟨e₁, e₂⟩, L = ⟨e₁⟩, r = {(ae₁ + be₂, b)} | vert = 0, range = K, ker = L, dom = U | dim X′ = 1 = 2 − 1; ker ≤ dom always, so U, L cannot swap | holds | none |
| 1.1(c) dimension and leak form | D = ⟨e₁+e₂⟩, D = ⟨e₂+e₃⟩ in K³ | dim r(D) = 1 − 0 = 1; 0 − 0 = 0 | r(D) = k; leak form 1 − 0 = (2 − 0) − (1 − 0) | holds; dim D − dim(D ⊓ L) gives 1, wrong | none |
| 1.1(c) join clause | k², U = ⟨e₁⟩, D = ⟨e₂⟩, E = ⟨e₁+e₂⟩ | r(D) ⊔ r(E) = 0 | r(D ⊔ E) = r(U) = k; U ⊓ (D ⊔ E) = U ≰ 0 | hypothesis needed | none |
| 1.1(c′) every relation | full relation k × k on k; general t = r ⊓ (D × ⊤) | D = ⊥: 1 + 0; D = ⊤: 1 + 1 | 0 + 1; 1 + 1; vert t = vert r as 0 ∈ D | holds; without dim vert r gives 0 ≠ 1 | none |
| 1.2(a) inclusion strict; 1.2(b) needs D ≤ U | k², r = s = {(ae₁, a)}, f(e₁) = f(e₂) = e₁, D = ⟨e₂⟩ | f′(r(D)) = 0 | s(f(D)) = k | strict, as stated | none |
| 1.2(b) kernel and rank | r = id of k, s = k × 0, f = id, f′ = 0 | ker f′ = k, rank 0 | r(ker f) = 0, dim f(U) − dim f(L) = 1; f(U) ⊓ K = k ≰ 0 | hypothesis needed | none |
| 1.2(c) projectors | k² → k by (a, b) ↦ b; p = (0, b), q = (a, 0) | rank of descents 1, 0 | 1 − 0 = 1, 1 − 1 = 0; route f(x − f(l)) = f(d) checked | holds | none |
| 1.3(a) restriction, push-forward | S = ⟨e₁+e₂⟩, S = ⟨e₁⟩ in k²/⟨e₁⟩ | presents S/0, dim 1; S/S, dim 0 | dim S′ = 1, 0; push-forward ker = f(L) by the route | holds | none |
| 1.3(c) needs dim Π K = dim L | one point, r = id of k, f = id, f′ = 0, K = k | 1 ≠ 0 | f′ = 0 not injective | hypothesis needed | none |
| 1.3(d) sector projection | lo = ⟨e₁⟩ ≤ hi = ⟨e₁, e₂⟩ in k³ | dim obj = 1; down: 1, 0 | HyperfiniteLengthCategoriesPartVI §4.14(a): 2 − 1; 1 − 0; 0 − 0 | agree | none |
| 1.4(b) freeness descends | (ℤ/p²)², L = ℤ/p² ⊕ 0 | X′ free (2, 2 − 1 = 1) | X/L ≅ ℤ/p²: length p^d-images 2 − d | holds | none |
| 1.4(b) needs Free(L) | L = pℤ/p² ⊕ 0 | Free(L, 2, m) needs 1 = 2m and 0 = m | X/L ≅ ℤ/p ⊕ ℤ/p²: 3 = 2m′, 1 = m′ | no mass; as the Check says | none |
| 1.4(c) leak at a mount, crop form | X = ℤ/p⁴, S = T = pX, crop projection onto S/p²S | dim g(drip) = 2 | leak(pX, p³X) = 3 − 1 = 2; dim p²X = 2 | holds | none |
| 1.5(a) joins of reductions | ℚ², A = ⟨(1,0)⟩, B = ⟨(1,p)⟩, then B = ⟨(0,1)⟩ | red(A ⊓ B) = 0 vs meet of length 1 | red(A ⊔ B) length 2D vs 2D − 1; second B: both (ℤ/p^D)² | hypothesis needed | none |
| 1.5(a′) all reduction data | p ∉ labels; p ∈ labels | red_p = 0, both sides ⊥ | RestrictionSpacesOfStations §5.18(a): dim red = active·dim for reduction data | holds | none |
| 1.5(b) cold balance (headline) | I = ∅; one slot at x = μ_s, x = 0; three cases of the route | 0; unit·res μ_s; 0 | dim X(s) = unit·res μ_s; dim V(0) = 0; y = val(c)x has res y = Σ | holds; max in place of min gives unit·res 1 > 0 | none |
| 2.6(a) shares | p = 3: (1,3), (1,√3), (√3,3), (1,2)+(2,3); a = 0, a < 0 | 1, 1/2, 1/2, 1 | log 3/log 3; junk log 0 = 0 gives 0 at a = 0; 1 for a < 0 | holds with a > 0 (Lean `share_shell`: 0 < a) | none |
| 2.6(b) needs subadditivity | p = 3, slope 1/2, f = 0 for b ≤ 2a, 1 otherwise | f(1,3) = 1 | f(1,2) + f(2,3) = 0; bound 1/2 < 1 | hypothesis needed | none |
| 2.7(a) freeness of bindings | zero cut; full cut U_max (Rooted (3)) | mass 0, bind ⊥; mass unit, bind₂ = V₂(x, p) | RestrictionSpacesOfStationsPartII §1.4(c): V₂ free (2B, unit·res x) | agree | none |
| 2.7(b) cut identity | x + y ≈ w | B·mass·res w | B·mass·res x + B·mass·res y, res w = res x + res y | rank–nullity balances | none |
| 2.8(a) | f = id, g = −id on k; two coordinate projections on k² | 0 ≤ 1 + 1 | 2 = 1 + 1 | strict and attained | none |
| 2.8(b) twin bound | X = T = ℤ/p², B = 2: D = 0, g = id, h = 1; D = X, f = g = 0 | 0/2 + 1/1 = 1; 0 + 0 = 0 | 2/2 − 0 = 1; 2/2 − 1 = 0 | equality both | none |
| 2.8(f) exact balance (headline) | b = a; b = a·num p; summed second claims of (e) | 0; B·mass·res x | heat/B ≤ mass·res x·σ + h·mass; complement gives ≥ | holds; Lean `Sync.heat_eq` same | none |
| 2.8(f) stability | projector P, subspace V of a vector space | leak(P V, V) = dim PV + dim(1−P)V − dim V | P V ⊓ V = V ⊓ range P, so both sides dim V − dim(V⊓ker P) − dim(V⊓range P) | formula holds | none |
| 2.9(c) slot bindings (headline) | full cut; zero cut; any U ≤ U_max | knot₂ = Y₂(s, p), mass unit·res μ_s; ⊥ | TrayPage (1) mass unit·res μ_s; dim knot ≤ B·unit·res μ_s = dim Y (HotPage (1)) | agree | none |
| 2.9 pour wraps for every mode | invalid mode m | claimed for every m | RestrictionSpacesOfStationsPartII §3.12: clauses (3)–(6) for every mode, valid or not; Lean `wrap_pour (m)` | supported | none |
| 2.9 Preliminaries, dim ey(T) | x = s.t·log p, T ≤ range arc | route cites HotPage (10) | Lean `dim_eye_arc`: HotPage (1), DigitPage (6), (11) | wrong clause cited | C03 |
| 2.9(e) prefix split | h ≤ 0; h > 0 | E = ⊤; ey(v) = ey(w′) + ey(v − w′) | cut(w′) = cut(v) by DigitPage (1); v − w′ ∈ ker cut = shifted image (2.7(b)) | holds | none |
| 2.10(a) needs legality | φ = 0 on infinitesimals, ε = res(1/v(G)) otherwise | f(0, 1) = −ε < 0 | −f ≤ res((y − x)²) ≥ 4^(−n) > ε; overspill rules f(0, ·) out | holds; Check correct | none |
| 2.10(b) tightening | f(c) = δ·res ν_c; quadratic bound | equality via ν_l + ν_r = ν_c | ν − μ/b ≤ μ(b−a)/(ab) ≤ (s.t/s.a³)(b−a)²; ν = t(1/a − 1/b) | holds | none |
| 2.10(c)–(d) reeds (headline) | cold reed; t ≤ s with t.t < s.t; split cell l, t | rank slice = unit·res μ_t = dim X(t) | μ_s(t.a, t.b) > μ_t when t.t < s.t; ker P(l.b) ⊓ ker(1 − P(t.a)) = 0 | holds; carving needed | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | yes | descending wire maps (a), products and dim (b) |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, board design | yes | relations, images, dim vert + dom = dim = ker + range (b), graphs (d) |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes, board design | yes | closure rules of legality, definition by cases |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, board design | yes | relations, images, dim vert + dom = dim = ker + range (b), graphs (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | injective/surjective by dimension (a) |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, leak formula, U ⊓ range p ≤ p(U) (a); radial views (b), (c) |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | small types (2.7(d)), legal residue families |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | yes | descending wire maps (a), products and dim (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, board design | yes | relations, images, dim vert + dom = dim = ker + range (b), graphs (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | injective/surjective by dimension (a) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | subobjects as objects, inclusions injective (a); leakage (b) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board design | yes | Π_i f (c), Π_i K (d) |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes, board design | yes | sectors, obj = hi/lo, up(down T) = (T ⊓ hi) ⊔ lo, dim down (a) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, board design | yes | subobjects as objects, inclusions injective (a); leakage (b) |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls: Galois connection (c), dim ρ_t (d), maps commute (e) |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free: U ⊓ Im_t = ρ_t U in X free (a), chord (d) |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(14), (3)–(6) for every mode |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | drips, mount criterion (a); wraps and free drips (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G, val order-preserving (a), res additive and multiplicative (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes, board design | yes | small types (2.7(d)), legal residue families |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | residue sums Σ (4.12(b)) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, board design | yes | D(U, V), modularity (d), U ≤ V with equal dim (b) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | injective/surjective by dimension (a) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, board design | yes | Π_i f (c), Π_i K (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, board design | yes | dim Π_i A_i = Σ_i dim A_i (d) |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, μ/b ≤ ν ≤ μ/a (b), cells and μ_s(l, r) ≤ (t/a)(r − l) (c), s|(l, r) (d) |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | reduction data, red_p free of length D and mass dim U, 0 off labels (a); gauge (b) |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | dim red_p U = active(p)·dim U, monotone, carrying (a) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; 1 < bar (b); μ_s a width (c) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | V, V₂, film, Vy, proj (b); free bars of length 2B and B (c) |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the operations vx, vy, vy₂, ev, resX, rad, Y, ey, resY, radY, Y₂, ey₂, ver₂, res₂, tray, pour |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer, used for the internal logarithm |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | ≤ₐ and =ₐ at a value |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | scales, moderate and tiny (1.2(d)); tiny at G gives tiny at g ≤ G |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G, val order-preserving (a), res additive and multiplicative (b) |
| 2.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes, board design | yes | Ej_j, EjS_j (5.14(e)) |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | num p ≥ 2, log p > 0 (1.5(b)) |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, μ/b ≤ ν ≤ μ/a (b), cells and μ_s(l, r) ≤ (t/a)(r − l) (c), s|(l, r) (d) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; 1 < bar (b); μ_s a width (c) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | Pass, powMat, natMat, fare ≥ ht (c); fare(p, step(p, x)) ≈ x (d) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, validity, load, twist |
| 2.6 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(14), (3)–(6) for every mode |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c); Check onDouble(p, ⊥) = ⊥ |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(2)–(7), spans (d), rebased sheets (e) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, open head | yes | telescoping on an interval, quadratic and chunk forms (b) |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G, val order-preserving (a), res additive and multiplicative (b) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, board design | yes | injective/surjective by dimension (a) |
| 2.7 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | reduction data, red_p free of length D and mass dim U, 0 off labels (a); gauge (b) |
| 2.7 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | dim red_p U = active(p)·dim U, monotone, carrying (a) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; 1 < bar (b); μ_s a width (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | Pass, powMat, natMat, fare ≥ ht (c); fare(p, step(p, x)) ≈ x (d) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | V, V₂, film, Vy, proj (b); free bars of length 2B and B (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.5 | yes, open head | yes | crops; crop(f) injective (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the operations vx, vy, vy₂, ev, resX, rad, Y, ey, resY, radY, Y₂, ey₂, ver₂, res₂, tray, pour |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (6)–(9) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1), (3)–(7), (9)–(12) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages, the nine classes (a) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c); Check onDouble(p, ⊥) = ⊥ |
| 2.7 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | drips, mount criterion (a); wraps and free drips (b) |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | ev(s, x)∘vx(μ_s, x, 1) = id (a), resX onto (b), dim X(s) (d) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6); zero cut in Checks |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(2)–(7), spans (d), rebased sheets (e) |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G, val order-preserving (a), res additive and multiplicative (b) |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls: Galois connection (c), dim ρ_t (d), maps commute (e) |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free: U ⊓ Im_t = ρ_t U in X free (a), chord (d) |
| 2.8 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, leak formula, U ⊓ range p ≤ p(U) (a); radial views (b), (c) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; 1 < bar (b); μ_s a width (c) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | Pass, powMat, natMat, fare ≥ ht (c); fare(p, step(p, x)) ≈ x (d) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | V, V₂, film, Vy, proj (b); free bars of length 2B and B (c) |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1), (3)–(7), (9)–(12) |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c); Check onDouble(p, ⊥) = ⊥ |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6); zero cut in Checks |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(2)–(7), spans (d), rebased sheets (e) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls: Galois connection (c), dim ρ_t (d), maps commute (e) |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free: U ⊓ Im_t = ρ_t U in X free (a), chord (d) |
| 2.9 | RestrictionSpacesOfStations §2.10 | yes, open head | yes | freeness of an image with free kernel (c) |
| 2.9 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, leak formula, U ⊓ range p ≤ p(U) (a); radial views (b), (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; 1 < bar (b); μ_s a width (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | Pass, powMat, natMat, fare ≥ ht (c); fare(p, step(p, x)) ≈ x (d) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, validity, load, twist |
| 2.9 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | the operations vx, vy, vy₂, ev, resX, rad, Y, ey, resY, radY, Y₂, ey₂, ver₂, res₂, tray, pour |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (5), (7)–(11) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(14), (3)–(6) for every mode |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1), (3)–(7), (9)–(12) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages, the nine classes (a) |
| 2.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c); Check onDouble(p, ⊥) = ⊥ |
| 2.9 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | drips, mount criterion (a); wraps and free drips (b) |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6); zero cut in Checks |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | R_G, val order-preserving (a), res additive and multiplicative (b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, board design | yes | objects (a), modular lattice (b), dim (c), hull (d) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, board design | yes | descending wire maps (a), products and dim (b) |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, board design | yes | maps (a), images (b), rank–nullity (c), D(fU, V) = D(U, f⁻¹V) (d) |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots, μ/b ≤ ν ≤ μ/a (b), cells and μ_s(l, r) ≤ (t/a)(r − l) (c), s|(l, r) (d) |
| 2.10 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, leak formula, U ⊓ range p ≤ p(U) (a); radial views (b), (c) |
| 2.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft; 1 < bar (b); μ_s a width (c) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (2), (7), (8), (10)–(12) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (5), (7)–(11) |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | ev(s, x)∘vx(μ_s, x, 1) = id (a), resX onto (b), dim X(s) (d) |
| 2.10 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6); zero cut in Checks |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, open head | yes | telescoping on an interval, quadratic and chunk forms (b) |

Open heads read: RestrictionSpacesOfStations #9131 at cbeab32, Part II #9230 at c369113, Part III #9112 at cd41dea, RestrictionToSynchronizedIntervalsPartIII #9483 at 538a9fc. The HyperfiniteLengthCategories family was read in its accepted designs on the board (HyperfiniteLengthCategories, Parts II, III and VI), all earlier in the merge order.

- Downstream use: descent (1.1(c), 1.2(b); for Part VII and, through 1.1(c′) and 1.2(a′), for InternalWeakCurvesPartII), 7 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; objects, subobjects, dim in R_G → its §3.9 and HyperfiniteLengthCategoriesPartII §2.6; relations, images, vert → HyperfiniteLengthCategoriesPartIII §3.11; maps, ker, rank → its §3.12; presentation → 1.1; descent of maps → 1.2; conclusion → 1.2(b) via 1.1(c).
- Downstream use: cold balance (1.5(b); Part VII derives its cold page from it), 9 clauses: plates → RestrictionSpacesOfStationsPartII §2.7; widths, live → its §1.1; V(x), unit → its §1.4; res → HyperfiniteLengthCategoriesPartII §2.6; ev, resX, vx → RestrictionSpacesOfStationsPartII §2.7; apart, μ_s → RestrictionSpacesOfStations §1.6; small legal I → HyperfiniteLengthCategoriesPartII §2.7; Π_i ev → HyperfiniteLengthCategoriesPartIII §4.15(c); Σ → HyperfiniteLengthCategoriesPartII §4.12(b).
- Downstream use: slot bindings and reeds (2.9(c), 2.10(d); Part VI), 8 clauses: Pages → RestrictionSpacesOfStationsPartII §3.16; Rooted, Sync, mass → RestrictionSpacesOfStationsPartIII §§2.12, 2.10; ey₂, pour, Y₂, Y, rad, radY → RestrictionSpacesOfStationsPartII §2.7; Free → RestrictionSpacesOfStations §2.9; knot₂, knot → 2.9 Definition; carving → 2.10; Reed → 2.10(c); radial views → RestrictionSpacesOfStations §3.11. Every clause has a provider.
- Source locators checked: the 25 OAI26lib files named in the ten Locators lines, at 25d68c0. Every declaration named there exists in its file (Frames, Send, ThroughImage, ThroughPre, Couple, SubTrace, Many, Stitch, Duo, Port, Half, Hem, Shrink, Spiral ×2, ArcSlot, Hatch, Bind, Through, Heat, Balance, Knot, PrefixSplit, Radial, Reed). Statements compared for `Frames.dim_down`, `Plates.cold_balance`, `twin_bound`, `Sync.capacity`, `Sync.second_reading`, `Sync.small_heat`, `Sync.twin_heat`, `Sync.heat_eq`, `Sync.arc`, `Reed`, `tight_interval`, `tighten`, `Frames.pi_inj`, `red_join`, `Sync.prefix_split`, `share_shell` and `wrap_pour`. Manuscripts: OAI26TSF Theorem 16.13 (p. 443), §16.4.2 (p. 451), §16.4.3 (pp. 452–453) and Theorem 18.10(3) (p. 490); OAI26BSD Theorem 3.80 (p. 102) and §3.7.5 (p. 103). In both, the printed page equals the page marker (OAI26TSF lines 22088, 24500; OAI26BSD line 5018).
- Library declarations opened at the pins: Mathlib `le_of_forall_one_lt_le_mul`, whose additive form is `le_of_forall_pos_le_add` (Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean, LinearOrder + DenselyOrdered + ExistsMulOfLE + reflect-<); `LinearMap.quotientInfEquivSupQuotient` (LinearAlgebra/Isomorphisms.lean); `Submodule.mapQ`, `ker_mapQ`, `range_mapQ` (LinearAlgebra/Quotient/Basic.lean); `Submodule.toLinearPMap` (LinearAlgebra/LinearPMap.lean); `LinearMap.rank_add_le` (LinearAlgebra/Dimension/LinearMap.lean). Tau Ceti: `TauCeti.SubquotientPresentation`, `orderIso` and `mapInduced` (CategoryTheory/Abelian/SubquotientPresentation.lean). Tau Ceti has no length categories at a scale.
- Cross-roadmap citations resolved: the 114 supplier citations above. Comparisons: SpectralSequencesAndConvergence §1.1, YoungIntegrationAndRoughPaths §2.1 and SubadditiveAndMultiplicativeErgodicTheorems §1.1 on main. At their open heads: DimensionModulesAndDefinableSubspaces §§3.4, 4.1, 4.6; InterpolationAtRetainedPlacesPartIV §§0.27, 5.22(c), compared only, later in the order, not an edge; RestrictionToSynchronizedIntervals §§4.12, 6.17; RestrictionSpacesOfStationsPartVI §1.3. The designs of Parts VI and VII cite §§1.1–2.10 as the Downstream consumers say.
- Automatic checks: all passed at the head. The dependency check, rerun, prints "depcheck: 173 roadmaps, 1009 edges, 0 problem(s)". The section check, rerun, prints "0 finding(s)", reading RestrictionSpacesOfStations and its Parts II and III and RestrictionToSynchronizedIntervalsPartIII at their heads. It reads no HyperfiniteLengthCategories section (N01); the repository's citation parser reads those ids, signed, from the Dependencies paragraphs (lines 262 and 457) and from the routes.
- Elaboration: `lake env lean` on Suggested.lean prints nothing. No declaration exists, so there is nothing to `#check` and no padding. The docstring's four not-statable headlines match the README. The carriers are only in board designs and other pull requests.
- Overlap check: I read RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervals; nothing is shared. A grep of main and the open heads for the relation calculus, partial surjections, bindings, heat, knots and reeds finds only this roadmap. InternalWeakCurvesPartII, a filed target, cites 1.1 for its portals. InterpolationAtRetainedPlacesPartIV §0.27 is the second isomorphism theorem for zones, a different object, and is compared only.
- Filed text: 15 sections compared (scope, statuses, owned elsewhere, standing data, §§1–10, why it matters); departures: none. §6(a) at a = 0 and the residue form of §6(b) were corrected after earlier findings, and both corrections are true (Lean `share_shell` has 0 < a; the third Check of 2.6). The roadmap is new, so no unit changes fingerprint.

Source independence: 10 passages compared with 3 sources (OAI26BSD §3.7.5; OAI26TSF Theorem 18.10(3), §16.4.2, §16.4.3 twice; docstrings of OAI26lib `Frames`, `Partial`, `Reed`, `tight_interval`, `twin_heat`), none reproduced. The longest shared run is five words, "its projection to each piece", in the Comparison of 2.8 (OAI26TSF lines 22587–22588). Largest share: OAI26lib, 10 of 15 section-level locators, a folder of Lean files with no table of contents. Contents compared with OAI26TSF §16.4 and Theorem 18.10 (2.10 ↔ §16.4.2, 2.8–2.9 ↔ §16.4.3, 1.1 ↔ 18.10, not the README's order): independent.

Research link: Layers 1–2 are steps of the formal development accompanying OpenAI (2026), the Birch and Swinnerton-Dyer preprint (Theorem 3.80, §3.7.5) and the Tate–Shafarevich preprint (Theorem 16.13, §16.4; Theorem 18.10); for modules, 1.1–1.2 are the second isomorphism theorem and induced maps. Rests on the README and the passages and library files I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and fit: the four headlines are openai/math declarations at 25d68c0 (`Frames.dim_down`, `Sends.ker`; `Plates.cold_balance`; `Sync.heat_eq`, `Sync.arc`; `Sync.free_knot₂`, `free_knot`, `Sync.cold`, `Sync.hot`), unrefereed. Field: mathematics (number theory). Author OpenAI, not CBirkbeck.

## Not verifiable

- The side conditions of the T2 routes (comparisons of scales that the library closes by tactics) were not re-derived. I read the statements and the steps named against the Lean files, and built nothing.

## Source issues

- none

## For the human reviewers

- none
