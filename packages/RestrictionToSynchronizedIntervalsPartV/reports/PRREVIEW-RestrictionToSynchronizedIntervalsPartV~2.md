# Review of RestrictionToSynchronizedIntervalsPartV (pull request #9491 at 0973ba4)
**Verdict:** accepted

**Summary.** Accepted: no finding. I recomputed the statements, routes and Checks of both layers (the calculus of presented subquotients and the bindings of a synchronized cut), and they hold; every supplier section cited states what is used, and every locator into the formal library and the two manuscripts is accurate. There are three small corrections (two on the pull request's description, one wrong clause number in a route) and two format notes, none blocking. The head is the one the previous review read, so its three corrections are still open. One licence fact is left for a human.

## C01 — The description's dependency paragraph names no supplier, and its last sentence is false for four of them

A reader of the description cannot tell that this pull request rests on four roadmaps that are in the repository neither on main nor as a pull request. The paragraph opens "Dependencies (the roadmaps the README cites by name and section, …)" and lists none; it ends "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories and its Parts II, III and VI are suppliers of every section (the Dependencies paragraphs of both layers, lines 262 and 457, and the Conventions, lines 48–49), are not on main, and are absent from the merge-order list because they have no pull request.

A text that would be right: "Suppliers: RestrictionSpacesOfStations and its Parts II and III and RestrictionToSynchronizedIntervalsPartIII (open pull requests, in the merge order below), and HyperfiniteLengthCategories and its Parts II, III and VI, which have no pull request yet and must reach main before this one. The other roadmaps the README names are consumers, or are compared only."

## C02 — The description states the end goals without "from named inputs", breaks a sentence off, and says the Lean file states theorems

The summary block says the family is "leading to proofs that zeros of elliptic L-functions over ℚ lie on Re s = 1 and that rank equals order of vanishing". The README's Summary (line 3) says the collection's assemblies prove these "from named inputs", and its Scope (line 474) names the rendering contract as a hypothesis of the family's headlines; without the qualifier the description reads as a route to unconditional proofs. The sentence after the block ends "formal proofs reach from named inputs:" and nothing follows the colon. The next sentence says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti", while the file declares nothing and its docstring says why.

Would write "leading, from named inputs, to proofs that …" in the block, complete the broken sentence with the three results as the README's Summary gives them, and say "the Lean file declares nothing: none of the four headlines is statable at the pins, and its docstring names each with the carriers it lacks".

## C03 — The route of the 2.9 Preliminaries cites HotPage (10) where the step needs HotPage (1)

An implementer who opens HotPage (10) finds that ey(s, p, x) is surjective for s.t·log p ≲ x, which the step does not need and which does not give it. The step (line 397, for "dim ey(s, p, x)(T) = dim T" when T ≤ range arc(p, x, s.a)(s.b) and x = s.t·log p) compares the range of the arc, a free bar of dimension B·unit·res μ_s by DigitPage (6), with Y(s, p, canon), which has that dimension by HotPage (1) of RestrictionSpacesOfStationsPartII §3.11; the surjection of DigitPage (11) is then injective on the range. The library's proof (`dim_eye_arc` in ER/Rebase/Knot.lean) uses exactly `ey_arc_surj`, `arc_free_mass` and `free_Y_mass`, the fields of DigitPage (11), DigitPage (6) and HotPage (1). Would read "and HotPage (1), DigitPage (6) and (11)". The section is already on the *Needs:* line, so no dependency changes.

## N01 — The *Needs:* lines name the HyperfiniteLengthCategories roadmaps without section ids

Lines 98, 134, 172, 204, 243, 288, 319, 364, 404 and 438 write "the sections of HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section", so someone scheduling one section must look its ids up in the layer's Dependencies paragraph (lines 262 and 457), where they stand with the section sign. No edge is lost. When those four roadmaps have READMEs in the repository, would move the ids onto the *Needs:* lines and drop the sentence of the Conventions that explains the form (line 48).

## N02 — Two Conventions bullets say how "the other parts of the family" cite, which is not true of all of them

Lines 22 and 35 say the other parts cite this roadmap and its suppliers by short numbers §1–§10. The plans of Parts VI and VII already cite this roadmap's own ids (§1.2(b), §1.3(d), §2.9(c)). Would state the correspondence without saying who uses it: "Section k of the short numbering §1–§10, with its clause letters, is section L.k here".

## Verified sound

| statement | instances tried | README side | other side | result | change |
| --- | --- | --- | --- | --- | --- |
| Conventions witness; 1.1(c) dimension | K³, U = ⟨e₁,e₂⟩, L = ⟨e₁⟩; D = ⟨e₁+e₂⟩, ⟨e₂+e₃⟩ | dim r(D) = 1 − 0 = 1; 0 − 0 = 0; dim X′ = 2 − 1 | r(D) = k; 0; modules: ((D∩U)+L)/L ≅ (D∩U)/(D∩L) | holds; dim D − dim(D ⊓ L) would give 1 at the second | none |
| 1.1(c) join clause | k², U = ⟨e₁⟩, D = ⟨e₂⟩, E = ⟨e₁+e₂⟩ | r(D) ⊔ r(E) = 0 | r(D ⊔ E) = k; U ⊓ (D ⊔ E) = U ≰ 0 | hypothesis needed, as the Check says | none |
| 1.1(c′) every relation | r = k × k; t = r ⊓ (D × ⊤) in general | D = ⊥: 1 + 0; D = ⊤: 1 + 1 | 0 + 1; 1 + 1; ker t = D ⊓ ker r, vert t = vert r, dom t = D ⊓ dom r | holds; without dim vert r: 0 ≠ 1 | none |
| 1.2(a), (a′) inclusions and equality | k², r = s = {(ae₁, a)}, f(e₁) = f(e₂) = e₁, D = ⟨e₂⟩ | f′(r(D)) = 0 | s(f(D)) = k | inclusion strict off U; equality proved for D ≤ dom r, vert s = ⊥ | none |
| 1.2(b) kernel and rank (headline) | r = id of k, s = k × 0, f = id, f′ = 0 | ker f′ = k, rank 0 | r(ker f) = 0; 1 − 0 = 1; f(U) ⊓ K = k ≰ 0. Lean `Sends.ker`, `Sends.dim_range` carry the same hypothesis | hypothesis needed | none |
| 1.2(c) projectors | k² → k, (a,b) ↦ b; p = (0,b), q = (a,0) | ranks 1, 0 | 1 − 0, 1 − 1; f(x − f(l)) = f(d) rederived from f∘f = f | holds | none |
| 1.3(a) restriction, push-forward | S = ⟨e₁+e₂⟩, S = ⟨e₁⟩ in k² over ⟨e₁⟩ | S/0, dim 1; S/S, dim 0 | dim r(S) = 1, 0; push-forward kernel f(L) by the route | holds | none |
| 1.3(c) many targets | one point, r = id, f = id, f′ = 0, K = k | dim K = 1 ≠ 0 = dim L | f′ = 0 not injective; Lean `Frames.pi_inj` has `(Sub.pi K).dim = L.dim` | hypothesis needed | none |
| 1.3(d) sector projection | lo = ⟨e₁⟩ ≤ hi = ⟨e₁,e₂⟩ in k³ | dim obj = 1; down: 1, 0 | HyperfiniteLengthCategoriesPartVI §4.14(a): 2 − 1; 1 − 0; 0 − 0 | agree | none |
| 1.4(b) freeness descends | (ℤ/p²)², L = ℤ/p² ⊕ 0; L = pℤ/p² ⊕ 0 | mass 2 − 1 = 1; no mass | X/L ≅ ℤ/p²: lengths 2, 1, 0; X/L ≅ ℤ/p ⊕ ℤ/p²: 3 = 2m, 1 = m impossible | holds; Free(L) needed | none |
| 1.4(c) leak at a mount, crop form | X = ℤ/p⁴, S = T = pX, π = ψ onto S/p²S, A = 1, B = 2 | dim g(drip) = 2 | leak(pX, p³X) = 3 − 1; dim p²X = 2; Ker_(B−A) = Im_(A+B) in bar 2B | holds | none |
| 1.5(a) joins of reductions | ℚ², A = ⟨(1,0)⟩, B = ⟨(1,p)⟩; B = ⟨(0,1)⟩ | meet of reductions length 1 vs red(A ⊓ B) = 0 | join length 2D − 1 vs 2D; second B: both (ℤ/p^D)² | hypothesis needed | none |
| 1.5(b) cold balance (headline) | I = ∅; one slot at x = μ_s and x = 0; the three cases with c = Σ/res x and c = res x/Σ | 0; unit·res μ_s; 0 | dim of empty product 0; dim X(s); dim V(0); res(val(c)·x) = Σ; Σ res μ_(t_i) = res x | holds; max would give unit·res x > 0 at I = ∅; Lean `Plates.cold_balance` same hypotheses | none |
| 2.6(a) shares | p = 3: (1,3), (1,√3), (√3,3), (1,2)+(2,3); a = 0 | 1, 1/2, 1/2, 1 | log 3/log 3; (log 2 + log 3/2)/log 3; junk log 0 = 0 gives 0 at a = 0 | holds with a > 0 (Lean `share_shell` has 0 < a) | none |
| 2.6(a) slots are arcs | slot band (a, b) | SliceOK(p, s.a, s.b) | RestrictionSpacesOfStations §1.6: b ≤ 2a; num p ≥ 2 | holds also at p = 2 | none |
| 2.6(b) subadditivity | p = 3, slope 1/2, f = 0 for b ≤ 2a, else 1 | f(1,3) = 1 | f(1,2) + f(2,3) = 0; bound 1/2 | hypothesis needed | none |
| 2.7(a) freeness of bindings | zero cut; full cut of Rooted (3) | mass 0; mass unit, bind₂ = V₂(x, p) | onDouble(p, ⊥) = ⊥; V₂ free (2B, unit·res x) | agree | none |
| 2.7(b) cut identity | x + y ≈ w | B·mass·res w | B·mass·res x + B·mass·res y | rank–nullity balances | none |
| 2.8(a) | f = id, g = −id on k; two projections of k² | 0 ≤ 1 + 1 | 2 = 1 + 1 | strict and attained | none |
| 2.8(b) twin bound | X = T = ℤ/p², B = 2: D = 0, g = id, h = 1; D = X, f = g = 0 | 0/2 + 1/1; 0 + 0 | 2/2 − 0 = 1; 2/2 − 1 = 0; route rederived: dim g(ρ_(B−h)S) ≤ h·dim S/B − h·m | equality both | none |
| 2.8(f) exact balance (headline) | b = a; b = a·num p; sum of (e) at (a,b), width x, and (b,c), width 0 | 0; B·mass·res x | heat/B + mass ≤ mass·res x·σ + mass(1+h), so heat/B ≤ mass·res x·σ + h·mass; complement gives ≥ | holds; Lean `Sync.heat_eq`, `Sync.arc` same statements | none |
| 2.8(f) stability | projector P, subspace V | leak(PV, V) = dim PV + dim(1−P)V − dim V | PV ∩ V = V ∩ range P; both sides dim V − dim(V∩ker P) − dim(V∩range P) | formula holds | none |
| 2.9 Preliminaries, dim ey(T) = dim T | x = s.t·log p, T ≤ range arc | route cites HotPage (10) | needed: HotPage (1), DigitPage (6), (11); Lean uses `free_Y_mass`, `arc_free_mass`, `ey_arc_surj` | wrong clause cited | C03 |
| 2.9(c) slot bindings (headline) | full cut; zero cut; U ≤ U_max | Y₂(s, p), mass unit·res μ_s; ⊥; dim B·mass·res μ_s | TrayPage (1), (2); ≤ B·unit·res μ_s = dim Y (HotPage (1)) | agree; Lean `free_knot₂`, `free_knot (m)` for every mode | none |
| 2.9(e) prefix split | h ≤ 0; h > 0 | E = ⊤; ey(v) = ey(w′) + ey(v − w′) | ρ_t = id for t ≤ 0; v − w′ ∈ ker cut by DigitPage (1) | holds | none |
| 2.10(a) tight intervals | φ = 0 on infinitesimals, ε = res(1/v(G)) elsewhere | f(0,1) = −ε < 0 | −f ≤ res((y−x)²) ≥ 4^(−n) > ε; f(0, 1/(k+1)) ≠ 0 exactly at standard k | holds; legality needed | none |
| 2.10(b) tightening | f(c) = δ·res ν_c; c carving s | equality | ν − μ/b ≤ μ(b−a)/(ab) ≤ (s.t/s.a³)(b−a)²; log(b/a) between (b−a)/b and (b−a)/a | holds | none |
| 2.10(c)–(d) reeds (headline) | t ≤ s with t.t < s.t; SplitCell(s, l, t) | rank slice = unit·res μ_t = dim X(t) only if carved | μ_s(t.a,t.b) = s.t·log(t.b/t.a) > μ_t; ker P(l.b) ⊓ ker(1 − P(l.b)) = 0; three slices sum to id | holds; Lean `Reed`, `Sync.cold`, `Sync.hot` same fields | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted design on the board | yes | descending wire maps, binary products |
| 1.1 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, accepted design on the board | yes | relations; dim vert + dim dom = dim R = dim ker + dim range (b); graphs (d) |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes, accepted design on the board | yes | closure rules of legality, definition by cases |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, accepted design on the board | yes | relations; dim vert + dim dom = dim R = dim ker + dim range (b); graphs (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 1.2 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted design on the board | yes | injective, surjective, bijective maps and dimension criteria |
| 1.2 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, U ⊓ range p ≤ p(U), leak formula (a); radial views (b), (c) |
| 1.3 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted design on the board | yes | small types, legal residue families |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted design on the board | yes | descending wire maps, binary products |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.11 | yes, accepted design on the board | yes | relations; dim vert + dim dom = dim R = dim ker + dim range (b); graphs (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted design on the board | yes | injective, surjective, bijective maps and dimension criteria |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, accepted design on the board | yes | subobjects as objects, inclusions, leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted design on the board | yes | hyperfinite products and maps into them |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.14 | yes, accepted design on the board | yes | sectors, obj = hi/lo, up(down U) = (U ⊓ hi) ⊔ lo, dim down(U) = dim(U ⊓ hi) − dim(U ⊓ lo) (a) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII §3.14 | yes, accepted design on the board | yes | subobjects as objects, inclusions, leakage |
| 1.4 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls: ρ_t = id for t ≤ 0 (b), Galois connection (c), dim ρ_t(U) (d), maps commute (e) |
| 1.4 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free: dim, U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B−t) (a); chord (d) |
| 1.4 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(11), (13), (14) |
| 1.4 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | drips, mount criterion (a); wraps, free drips (b) |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design on the board | yes | R_G, val order-preserving, res additive and multiplicative, res 1 = 1 |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted design on the board | yes | small types, legal residue families |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design on the board | yes | residue sums over G-small types |
| 1.5 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, accepted design on the board | yes | modularity and detection for zones |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted design on the board | yes | injective, surjective, bijective maps and dimension criteria |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted design on the board | yes | hyperfinite products and maps into them |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted design on the board | yes | dimension of a hyperfinite product |
| 1.5 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots with b ≤ 2a, μ/b ≤ ν ≤ μ/a (b), cells and additivity (c), restriction (d) |
| 1.5 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | reduction data, red_p free at labels (a) |
| 1.5 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | dim red_p(U) = active(p)·dim U, monotone, carrying (a) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft, d; 1 ≺ bar, ledge, loft (b) |
| 1.5 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | V, V₂, film, Vy, proj; red at the menu free of bar 2B |
| 1.5 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | plates and their operations |
| 2.6 | HyperfiniteLengthCategories §2.5 | yes, accepted design on the board | yes | transfer of standard statements (internal logarithm) |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted design on the board | yes | ≤ₐ and =ₐ at a value |
| 2.6 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted design on the board | yes | scales, moderate and tiny; tiny at G gives tiny at g ≤ G |
| 2.6 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design on the board | yes | R_G, val order-preserving, res additive and multiplicative, res 1 = 1 |
| 2.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted design on the board | yes | the sequences Ej_i and scales EjS_i |
| 2.6 | RestrictionSpacesOfStations §1.5 | yes, open head | yes | 2 ≤ num p, log p > 0 (b) |
| 2.6 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots with b ≤ 2a, μ/b ≤ ν ≤ μ/a (b), cells and additivity (c), restriction (d) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft, d; 1 ≺ bar, ledge, loft (b) |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | OK, ht, Pass, powMat, natMat, fare, logSize, step |
| 2.6 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, validity, load, twist |
| 2.6 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(11), (13), (14) |
| 2.6 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c) |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(1)–(7), spans (d), rebased sheets (e) |
| 2.6 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, open head | yes | telescoping on an interval, quadratic and chunk forms (b) |
| 2.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design on the board | yes | R_G, val order-preserving, res additive and multiplicative, res 1 = 1 |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted design on the board | yes | injective, surjective, bijective maps and dimension criteria |
| 2.7 | RestrictionSpacesOfStations §5.17 | yes, open head | yes | reduction data, red_p free at labels (a) |
| 2.7 | RestrictionSpacesOfStations §5.18 | yes, open head | yes | dim red_p(U) = active(p)·dim U, monotone, carrying (a) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft, d; 1 ≺ bar, ledge, loft (b) |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | OK, ht, Pass, powMat, natMat, fare, logSize, step |
| 2.7 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | V, V₂, film, Vy, proj; red at the menu free of bar 2B |
| 2.7 | RestrictionSpacesOfStationsPartII §1.5 | yes, open head | yes | crops of free bars; crop(f) injective (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | plates and their operations |
| 2.7 | RestrictionSpacesOfStationsPartII §3.8 | yes, open head | yes | SectionPage (2), (6)–(9) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1), (3)–(7), (9)–(12) |
| 2.7 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 2.7 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c) |
| 2.7 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | drips, mount criterion (a); wraps, free drips (b) |
| 2.7 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | ev∘vx = id for μ_s ≲ x (a), resX onto (b), dim X(s) (d) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.7 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(1)–(7), spans (d), rebased sheets (e) |
| 2.8 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design on the board | yes | R_G, val order-preserving, res additive and multiplicative, res 1 = 1 |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 2.8 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.8 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls: ρ_t = id for t ≤ 0 (b), Galois connection (c), dim ρ_t(U) (d), maps commute (e) |
| 2.8 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free: dim, U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B−t) (a); chord (d) |
| 2.8 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, U ⊓ range p ≤ p(U), leak formula (a); radial views (b), (c) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft, d; 1 ≺ bar, ledge, loft (b) |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | OK, ht, Pass, powMat, natMat, fare, logSize, step |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes, open head | yes | V, V₂, film, Vy, proj; red at the menu free of bar 2B |
| 2.8 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1), (3)–(7), (9)–(12) |
| 2.8 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.8 | RestrictionSpacesOfStationsPartIII §2.12 | yes, open head | yes | Rooted (b)(1)–(7), spans (d), rebased sheets (e) |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 2.9 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.9 | RestrictionSpacesOfStations §2.8 | yes, open head | yes | rolls: ρ_t = id for t ≤ 0 (b), Galois connection (c), dim ρ_t(U) (d), maps commute (e) |
| 2.9 | RestrictionSpacesOfStations §2.9 | yes, open head | yes | Free: dim, U ⊓ Im_t = ρ_t(U), Ker_t = Im_(B−t) (a); chord (d) |
| 2.9 | RestrictionSpacesOfStations §2.10 | yes, open head | yes | Free(U), Free(U ⊓ ker f) give Free(f U) (c) |
| 2.9 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, U ⊓ range p ≤ p(U), leak formula (a); radial views (b), (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft, d; 1 ≺ bar, ledge, loft (b) |
| 2.9 | RestrictionSpacesOfStationsPartII §1.2 | yes, open head | yes | OK, ht, Pass, powMat, natMat, fare, logSize, step |
| 2.9 | RestrictionSpacesOfStationsPartII §1.6 | yes, open head | yes | modes, validity, load, twist |
| 2.9 | RestrictionSpacesOfStationsPartII §2.7 | yes, open head | yes | plates and their operations |
| 2.9 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (5), (7)–(11); see C03 for 2.9 |
| 2.9 | RestrictionSpacesOfStationsPartII §3.12 | yes, open head | yes | Seat, unwind, Mounts; TrayPage (1)–(6), (9)–(11), (13), (14) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.14 | yes, open head | yes | DigitPage (1), (3)–(7), (9)–(12) |
| 2.9 | RestrictionSpacesOfStationsPartII §3.16 | yes, open head | yes | Pages |
| 2.9 | RestrictionSpacesOfStationsPartII §5.19 | yes, open head | yes | plus slots (a), onDouble, onMiddle (b), AirPage (1) (c) |
| 2.9 | RestrictionSpacesOfStationsPartII §5.20 | yes, open head | yes | drips, mount criterion (a); wraps, free drips (b) |
| 2.9 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design on the board | yes | R_G, val order-preserving, res additive and multiplicative, res 1 = 1 |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design on the board | yes | objects, subobjects, dim, modular lattice, hull |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted design on the board | yes | descending wire maps, binary products |
| 2.10 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design on the board | yes | maps (a), images (b), rank–nullity on every subobject (c), D(f(U), V) = D(U, f⁻¹V) (d) |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | slots with b ≤ 2a, μ/b ≤ ν ≤ μ/a (b), cells and additivity (c), restriction (d) |
| 2.10 | RestrictionSpacesOfStations §3.11 | yes, open head | yes | projectors, U ⊓ range p ≤ p(U), leak formula (a); radial views (b), (c) |
| 2.10 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | yes | widths, live, floorWide, ledge, loft, d; 1 ≺ bar, ledge, loft (b) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.9 | yes, open head | yes | ColdPage (2), (7), (8), (10)–(12) |
| 2.10 | RestrictionSpacesOfStationsPartII §3.11 | yes, open head | yes | HotPage (1), (5), (7)–(11); see C03 for 2.9 |
| 2.10 | RestrictionSpacesOfStationsPartIII §1.5 | yes, open head | yes | ev∘vx = id for μ_s ≲ x (a), resX onto (b), dim X(s) (d) |
| 2.10 | RestrictionSpacesOfStationsPartIII §2.10 | yes, open head | yes | restrict, mass, Sync (1)–(6) |
| 2.10 | RestrictionToSynchronizedIntervalsPartIII §1.7 | yes, open head | yes | telescoping on an interval, quadratic and chunk forms (b) |

Open heads read: RestrictionSpacesOfStations at cbeab32, its Part II at c369113, its Part III at cd41dea, RestrictionToSynchronizedIntervalsPartIII at 538a9fc. HyperfiniteLengthCategories and its Parts II, III and VI were read in their accepted designs on the board; all four stand earlier in the merge order.

- Downstream use: descent (1.1(c), 1.2(b); taken from the Summary and the consumers RestrictionToSynchronizedIntervalsPartVII and InternalWeakCurvesPartII), 7 clauses: length category at G → HyperfiniteLengthCategoriesPartIII §2.4; objects, subobjects, dim in R_G → its §3.9 and HyperfiniteLengthCategoriesPartII §2.6; relations, images, vert → HyperfiniteLengthCategoriesPartIII §3.11; maps, ker, rank → its §3.12; presentation → 1.1; descent of a map → 1.2; conclusion → 1.2(b) through 1.1(c).
- Downstream use: cold balance (1.5(b); Part VII derives its cold page from it), 9 clauses: plates, ev, resX, vx → RestrictionSpacesOfStationsPartII §2.7; widths, live → its §1.1; V(x), unit → its §1.4; res → HyperfiniteLengthCategoriesPartII §2.6; apart, μ_s → RestrictionSpacesOfStations §1.6; small legal I → HyperfiniteLengthCategoriesPartII §2.7; Π_i ev → HyperfiniteLengthCategoriesPartIII §4.15(c); Σ → HyperfiniteLengthCategoriesPartII §4.12(b); dim of the product → HyperfiniteLengthCategoriesPartIII §4.17(d).
- Downstream use: slot bindings and reeds (2.9(c), 2.10(d); Part VI), 8 clauses: Pages → RestrictionSpacesOfStationsPartII §3.16; Rooted, Sync, mass → RestrictionSpacesOfStationsPartIII §§2.12 and 2.10; ey₂, pour, Y₂, Y, radY → RestrictionSpacesOfStationsPartII §2.7; Free → RestrictionSpacesOfStations §2.9; knot₂, knot → 2.9 Definition; carving, Reed → 2.10; radial views → RestrictionSpacesOfStations §3.11; bindings → 2.7. Every clause has a provider. In Lean: none of the carriers is at the pins, so no statement was attempted; the docstring's reasons hold.
- Source locators: the ten Locators lines name 256 declarations in 25 files of OAI26lib at 25d68c0, and each occurs in the file named. Statements compared with the text: `Frames.dim_down`, `Frames.dim`, `Frames.of_match`, `Sends.ker`, `Sends.dim_range`, `Sends.surj`, `Frames.pi_inj`, `red_join`, `red_hem`, `Plates.cold_balance`, `SliceOK`, `share`, `share_shell`, `slot_slice`, `share_compl`, `twin_bound`, `Sync.capacity`, `Sync.second_reading`, `Sync.small_heat`, `Sync.twin_heat`, `Sync.heat_eq`, `Sync.arc`, `dim_eye_arc`, `kernel_eye`, `free_knot₂`, `free_knot`, `ey_arc`, `ey_eq`, `tight_interval`, `tighten`, `Reed`, `Sync.cold`, `Sync.hot`, `Sync.res_canon`. Manuscripts: OAI26TSF Theorem 16.13 (p. 443), §16.4.2 (p. 451), §16.4.3 (pp. 452–453), Theorem 18.10(3) (p. 490); OAI26BSD Theorem 3.80 (p. 102), §3.7.5 (p. 103); printed pages read from the running heads (OAI26TSF lines 22088, 22494, 24500; OAI26BSD lines 5018, 5067).
- Library declarations opened at the pins: Mathlib `le_of_forall_one_lt_le_mul` with its additive form `le_of_forall_pos_le_add` (Algebra/Order/Monoid/Unbundled/ExistsOfLE.lean), `LinearMap.quotientInfEquivSupQuotient` (LinearAlgebra/Isomorphisms.lean), `Submodule.mapQ`, `Submodule.ker_mapQ`, `Submodule.range_mapQ` (LinearAlgebra/Quotient/Basic.lean), `Submodule.toLinearPMap` (LinearAlgebra/LinearPMap.lean), `LinearMap.rank_add_le` (LinearAlgebra/Dimension/LinearMap.lean); Tau Ceti `TauCeti.SubquotientPresentation` with `mapInduced` (CategoryTheory/Abelian/SubquotientPresentation.lean). Neither library has length categories at a scale.
- Cross-roadmap citations resolved: the 114 supplier citations above; the comparisons SpectralSequencesAndConvergence §§1.1 and 1.2, YoungIntegrationAndRoughPaths §2.1 and SubadditiveAndMultiplicativeErgodicTheorems §1.1 on main; at open heads DimensionModulesAndDefinableSubspaces §§3.4, 4.1, 4.6, InterpolationAtRetainedPlacesPartIV §§0.27 and 5.22(c) (compared only, no edge), RestrictionToSynchronizedIntervals §6.17, RestrictionSpacesOfStationsPartVI §1.3. The consumers Parts VI, VII, VIII and InternalWeakCurvesPartII are plans on the board.
- Automatic checks: all passed at this head. Rerun: the dependency check prints "depcheck: 174 roadmaps, 1023 edges, 0 problem(s)"; the section check prints "sections: 0 finding(s)", reading the four open suppliers at the heads above. No change outside the folder. `metadata.toml` has topic math.NT and `core = true`. The roadmap is new, so no unit changes fingerprint.
- Elaboration: `lake env lean` on Suggested.lean prints nothing; the file declares nothing, so there is no declaration to `#check` and no padding. Its docstring names the four headlines of the Summary with the carriers each lacks.
- Previous review (same head): no finding to check for repair; its three small corrections and two format notes are repeated above, unchanged.
- Filed text: 15 sections compared (scope, statuses, owned elsewhere, standing data, §§1–10, why it matters; board issue 42331); departures: none. §6(a) carries a > 0 for the full shell and §6(b) states subadditivity in the residue form, both corrections of earlier rounds and both true (Lean `share_shell` has 0 < a; third and fourth Checks of 2.6). Beyond the filed text: 1.1(c′), 1.2(a′), 1.5(a′), the Checks, and the comparisons with Tau Ceti and InterpolationAtRetainedPlacesPartIV.

Overlap check: read RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionToSynchronizedIntervalsPartIII, RestrictionToSynchronizedIntervals; nothing shared. A search of main and the open heads for partial surjections, presentations of subquotients, bindings, slot bindings, the cold balance, the twin bound and reeds finds only this roadmap (one passing mention of slot bindings in RestrictionToSynchronizedIntervalsPartIII).

Source independence: 11 passages compared with 3 sources (OAI26BSD §3.7.5; OAI26TSF Theorem 16.13, Theorem 18.10(3), §16.4.2, §16.4.3 twice; the docstrings of OAI26lib `Trace`, `Partial`, `Frames`, `Sends`, `Reed`), none reproduced; the longest shared run is five words, "its projection to each piece", in the Comparison of 2.8 (OAI26TSF lines 22587–22588). Largest share: OAI26lib, 10 of 15 section-level locators, a folder of Lean files with no table of contents; contents compared with OAI26TSF §16.4 (2.10 ↔ §16.4.2, 2.8–2.9 ↔ §16.4.3, 1.1 ↔ Theorem 18.10: not one to one and not in the README's order): independent.

Research link: Layers 1–2 are steps of the formal development accompanying OpenAI (2026), the preprints on the Birch and Swinnerton-Dyer conjecture (Theorem 3.80, §3.7.5) and on Tate–Shafarevich groups (Theorem 16.13, §16.4; Theorem 18.10); for modules, 1.1–1.2 are the second isomorphism theorem and induced maps of quotients. Rests on the README and on the passages and library files opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and fit: the four headlines are openai/math declarations at 25d68c0 (`Frames.dim_down`, `Sends.ker`; `Plates.cold_balance`; `Sync.heat_eq`, `Sync.arc`; `free_knot₂`, `free_knot`, `Sync.cold`, `Sync.hot`), unrefereed. Field: mathematics (number theory). Author OpenAI, not CBirkbeck.

## Not verifiable

- The side conditions of the T2 routes (comparisons of scales that the library closes by tactics) were not re-derived; the statements and the steps named were read against the library files, and nothing was built.
- The repository's LICENSE file of openai/math was not opened; the licence stated in the filed text was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the README restates in prose the declarations of 25 Lean files of openai/math at 25d68c0 (References, line 542); the filed text reports Apache-2.0 for that repository, which this review did not open.
