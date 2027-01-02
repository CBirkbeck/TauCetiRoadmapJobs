<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/50444#issuecomment-8309995253 -->
Review (claude) of 78ab7e4

Verdict: accepted

**Source independence:** 23 passages compared with 3 sources (the 15 sampled targets and 6 further passages against the library's declarations and docstrings, 2 against Milne-ANT and Gray-EIT), none shared; largest share OAI26lib, 23 of 25 locators; contents compared with OAI26lib: independent (Layer 4 draws on three files, Layer 6 on five, 2.4 and 2.5 are extracted as general statements; the orders 1 → 2 → 4 → 6 and 1 → 3 → 4 are forced by the needs lines of 2.7, 3.9, 4.12 and 6.23, and the layer division is the filed one).

**Research link:** the sections are the vocabulary in which the formal library of the OpenAI Math Release (OpenAI, 2026) states the hypotheses of its order-of-vanishing and leading-coefficient statement for L-functions of abelian varieties over number fields; the local-degree input is Milne, Algebraic Number Theory (2020), Proposition 8.10. Rests on the README and on OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the central notions are carried by the OpenAI mathematics collection (openai/math, unrefereed), which meets the tests of published and personal mathematics and of fit. The field is mathematics (number theory, categories). The added comparisons are standard (Milne, course notes, 2020; Gray, author's edition, 2023). No author name matches.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: I found no false, vacuous, unowned or overclaimed statement, and the filed text (board issue 50369) is carried section by section with its statuses and citations. All fifteen sampled targets agree with the cited declarations of the OpenAI library at the cited commit, every Mathlib and Tau Ceti name I opened exists at the pins, and the five cited supplier sections exist and state what is used. There are three small corrections and four format notes, none blocking. This lane does not elaborate Lean, and a design has no Lean file.

## C01 — The Check "A minimum" of 1.1 calls (ℚ, 1, 0, 2) a time cylinder, but ℚ is not a level, and 1.1(d) does not say that the field of a time cylinder is one

A reader who takes the Check at its word concludes that a time cylinder may stand over any Galois number field, and then the drops of 2.7 and the tests of 2.8 range over more cells than intended. In 1.1(d), line 51, "F as in (b)" is written for the place cell only; the time cylinder reads "(F, g, a, b), with g ∈ Gal(F/ℚ)". The library's declaration takes a level there (OAI26lib SAC/Poles.lean, `Band`, whose field `F` has type `Level`; OAI26lib line 66), the Check "Which fields are levels" of the same section says that ℚ(√2) cuts out no cells, and 2.8(c)(iii) speaks of cylinders "defined over F" for a level F. The computation in the Check is right as a statement about functions (the indicator of [0, 2) × G is the sum of the two cylinders over ℚ(i)), only its first object is not a cell.

The smallest change: in 1.1(d) write "a time cylinder (F, g, a, b), F as in (b), g ∈ Gal(F/ℚ)", and in the Check (line 88) replace (ℚ, 1, 0, 2) by (ℚ(i), c, 0, 2). Then min(1 on [0, 2) × {σ(i) = −i}, 1 on [1, 3) × {σ(i) = −i}) is the indicator of (ℚ(i), c, 1, 2), as the Check concludes.

## C02 — Section 2.5 uses the category of 2.6(a) in clause (iii) and its route, but its needs line and the layer's Dependencies say it needs the libraries only

An implementer scheduling from the needs lines would start 2.5(iii) without the hypotheses it is stated under. Clause (iii), line 197, reads "In a category as in 2.6(a)", and its route (line 202) uses that X ⊗ − and − ⊗ X preserve finite limits, which is a hypothesis of 2.6(a); the needs line (line 204) lists no section, and the Dependencies paragraph (line 309) says "2.5 needs Mathlib and Tau Ceti". No cycle arises from the repair, since 2.6 needs only 2.4.

The smallest change: add §2.6 to the needs line of 2.5 and to the Dependencies sentence, marked as used by clause (iii) only; or move clause (iii) to 2.6, beside 2.6(ii), where its hypothesis lives.

## C03 — The Scope paragraph names the test sites as owned here without saying how they stand to the probe kits of EntropyTopologiesAndProbes, which the Conventions already name

The Conventions (line 36) distinguish a label cut from "a probe in the sense of EntropyTopologiesAndProbes", so the README tells the reader that such a roadmap is meant to exist; the last bullet of Scope and ownership (line 773) then says only that test sites "are stated here by their axioms". EntropyTopologiesAndProbes is a filed target on the board with no design, is in no merge order and cannot be cited. Its filed scope is a small category with nonempty Hom-sets, a terminal object, products, an ideal of null morphisms, N-kernels and a loss, the topology the loss defines, and reduced sheaves: the objects of 6.20(a), (b) and 6.21(a) without the tails, cones, the functor to profinite spaces and the signals. A reader cannot tell from the README whether the two are meant to be one object.

The smallest change: one sentence in that bullet saying that 6.20 and 6.21 are stated here in full because no roadmap on main or in the merge order states them, and that the comparison with probe kits is outside this roadmap. Nothing else changes; the statements stay as filed.

## N01 — "the second statement the filing asked to add to AlgebraicCurves" (Scope and ownership, line 770) narrates the filing; name the statement instead ("the equality of the two degrees of a line bundle").

## N02 — Proposition 8.2 of Milne-ANT stands in the References and in the manifest's locator but is cited in no section; the route of clause (d) of the GlobalFields addition cites Proposition 8.10 only. Cite 8.2 at the degree sum there, or drop it from the reference entry.

## N03 — The GlobalFields addition goes to the end of Layer 0, where the open roadmap LocalDifferentsThroughEmbeddings also adds a section (its head has "0.5 Embeddings into an algebraically closed complete field" after 0.4): the second to merge renumbers its addition and its citations. The README cites the addition by layer and title, so nothing changes now.

## N04 — In the Check "The one-object test site" of 6.20 (line 683), "Every sheaf is reduced only if it is 0" reads more easily as "a sheaf is reduced only when it is 0"; and in 6.21(a) the subcategory Q is called "of N-trivial objects" before the null morphisms of C are defined two lines below (as filed): "a full subcategory Q, whose objects are the N-trivial ones for the null morphisms defined below" would remove the forward reference.

## Adversarial table

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(i) mass = [F_v : ℚ_p]/[F : ℚ] | ℚ(i) at 5, 3, 2, ∞; ℚ(ζ₈) at 5 | 5: 2 places, 1/2 = 1/2; 3: 1 = 2/2; 2: 1 = 2/2; ∞: 1 = 2/2; ℚ(ζ₈), 5 of order 2 mod 8: 4/2 = 2 places, 1/2 = 2/4 | holds | none |
| 1.1 Check, two normalisations | same cell from ℚ(i) and ℚ(ζ₈) above 5 | reciprocal count: 1/2 and 1/2; 1/[F : ℚ]: 1/2 and 1/4 | Check true and separating | none |
| 1.1(ii) cylinder measure | ℚ(i), c, [0, 1) | 1 · (1/2) = 1/2 = (1 − 0)/2 | holds | none |
| 1.1(vii) lattice | min of [0, 2) × G and (ℚ(i), c, 1, 3) | indicator of [1, 2) × {σ(i) = −i} | true; first object not a cell | C01 |
| 1.2(a) exponent a > 1/2 | e^(−t/2)/cosh t; e^(−t/2)/cosh(t/2) | f = 1/cosh t = O(e^(−abs t)), a = 3/4 works; f ≈ 2e^(−abs(t)/2), e^t·p → 2 at +∞, not integrable | Check true and separating | none |
| 1.2(ii), (iii) | χ(σ)·e^(−t/2)/cosh t over ℚ(i); sum of families with exponents a, a′ | two values ±, not presented over ℚ; sum bounded with min(a, a′) > 1/2 and C + C′ | holds | none |
| 1.3(a)(ii) division by [K : ℚ] | p over ℚ and (p, p) over ℚ(i) | ∫p/1 = 2∫p/2; without division ∫p ≠ 2∫p | holds | none |
| 1.3 Check, value | p = e^(−t/2)/cosh t | ∫ e^(ct)/cosh t = π/cos(πc/2), c = ∓1/2: π√2 ≈ 4.4429 both | holds | none |
| 1.3(d) weights exist | H; place cells of ℚ(i) above 5; (ℚ(i), c, 0, 1) | 1 (only p = ∞ contributes); stabiliser 1 of 2: 1/2; 1/2 | equals cell measures | none |
| 2.4 | {0 < 1}, v(0) = 1, v(1) = 0 | d(0, 1) = v(1) − v(0) = −1; d(x, x) = 0 | holds | none |
| 2.5(i), (ii) | I = ∅; I = {i} | image of id of the unit = ⊤; u ⊗ 1, a subobject of Y ⊗ 1 | holds | none |
| 2.6(a), (i) | zero category; super dimension; total dimension | unit zero gives 1 = 0; value −1 on odd line; positive | holds | none |
| 2.6(ii) | subspaces of k² | d(ℓ₁, ℓ₂) = 2 − 0 = 2, d(ℓ, 0) = 1, d(⊥, ⊤) = 2 = dim | holds | none |
| 2.7(c) | width B ≤ 0; I = ∅; depth 0; an auxiliary with w(B + e) ≥ w(x) | dim 0; quotient by ⊤ has dim 0 = min(·, 0); cokernel of identity 0 = w(0); max(w(B+e), 0) − max(w(B+e) − w(x), 0) = w(x) | conditions consistent with the dimension formula | none |
| 2.8(a), (c)(ii) | s ≤ 0; s = 0; S₃ × ℤ/2 | r_x + e^(−t)r_y + ε > 0 ≥ s: no margin, K_s = ⊤ of size dim W(A)·dim W(B) = max(w(A), 0)·max(w(B), 0); g_x g_y⁻¹ ≠ g_y⁻¹ g_x for a transposition and a 3-cycle | consistent with 2.7; orientation pinned | none |
| 3.9(b), (c) | field S; N = S·(1, 0); constant π | coordinates (0, nonzero), the point [0 : 1]; constant map fails the last clause | holds | none |
| 3.10(a) action | e ↦ 2e | coordinates doubled, value × 2^d; AutomorphicBundles §0.8 with ρ(a) = a^d and e·a = a⁻¹e gives f(e·a⁻¹) = a^d f(e) | conventions agree | none |
| 3.10(i) deg P = deg π | identity of ℙ¹; y² = x³ − x with [x : 1] | zero only at [0 : 1], order 1, deg 1; x = y²/(x² − 1), order 2 at (0, 0), none at infinity, deg 2 = function field degree | holds | none |
| 3.11(b) | identity pencil, Γ = {γ}, d_γ = 0; Γ = ∅ | monomials of degree d ↔ X^x Y^y, unique coefficients; degree 0 has no monomial, section 1 not represented | holds | none |
| 4.12(a), (b), (i) | step system; c + c′; constant c | pullback of 0 along a mono is 0; join is 0 iff r > c and s > c′, possible iff t > c + c′; strict level ⊤ for t < c, weak level ⊤ at c | holds | none |
| 4.13(i), (ii) | I = ∅ | no atoms, levels in {⊤, ⊥}, closure {⊤, ⊥} | holds | none |
| 4.14(a), (ii) | two fair bits; copy | log 2 + log 2 = log 4; log 2 + 0 = log 2 | chain rule holds (Gray-EIT Cor. 2.5.1) | none |
| 4.14(b) | I = {1}, B_o = ∅, uniform bit, y = id | hypothesis empty; s_o = 0 − log(1/2): w(A)·log 2 ≤ w(∅)·log 2 | Check true | none |
| 4.15(ii) | q = m/n | n·F(q·f) = m·F(f), division unique | holds | none |
| 5.16(i) | S = ∅; S = {2} | abs(disc) > 2 for K ≠ ℚ, so ℚ_∅ = ℚ, N_∅ = G; disc ℚ(i) = −4, c ∉ N_S | holds | none |
| 5.16(ii), (iii) | u above 5 on ℚ(i); archimedean u | image of D_u trivial; D_u of order 2; indicator of a clopen set of the compact fibre is pinned by 1.1(vi) | holds | none |
| 5.17(i) | global mode symmetry; local mode | d(y⁻¹xd)d⁻¹ = dy⁻¹x ∈ N_S by normality; x⁻¹y ∈ D against yx⁻¹ ∈ D, different when D is not normal | holds | none |
| 5.18(ii) | S = ∅; {2, 3} | log 2 ≈ 0.6931; log 5 ≈ 1.6094 | holds | none |
| 5.19(i)–(iii) | K = ℚ; S = ∅; K = ℚ(√−5), S = ∅ | H = G, Q = G/N_S; Q trivial; Q trivial while the Hilbert class field has degree 2, so "proper quotient in general" holds | holds | none |
| 6.20 Check | one-object site | only the maximal sieve covers (the null arrow id must lie in it); reduced forces F = 0; one signal; info 0 | axioms satisfied | N04 wording |
| 6.20 pairing rule | ⟨f, g⟩ against ⟨g, f⟩ | swap has loss 0 both ways: ℓ(f) + ℓ(ι_f g) = ℓ(g) + ℓ(ι_g f) | holds | none |
| 6.21(i), Check | identity sequence; principal ultrafilter | δX − δX + δ(qX) = 0; not below the cofinite filter | holds | none |
| 6.22(b) | I = ∅; constant b·H | one chart, one functor; width b, chart iff b > 0 | holds | none |
| 6.23(c) | M = 0; I = ∅ | log 1 = 0 and R_d(0) = 0; product 1, b⁰ = 1 | consistent | none |
| GlobalFields addition (c), (d) | ℚ(i) at 5 and 3; ℚ(∛2) at ∞ | 1 = 2/2, 2 = 2/1; degrees 1 and 2 against 3/2, so Galois is needed | holds | none |
| AlgebraicCurves addition (a), (b) | 𝔸¹ at 0, f = x² | arcs t, t², constant: 2, 4, ∞; least 2 = dim k[x]/(x²) | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalFields §0.4 | yes, on main | yes | degree sum with equality when L ⊗ K_v is reduced |
| 1.1, 1.3, 5.16 | GlobalFields Layer 0 (planned section) | layer on main, last unit 0.4 | planned addition | general field, no Galois action on places on main |
| 2.6 | ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 3.1 | yes, at the head of the open pull request that adds it | yes | 2.2(b) pseudometric; 3.1 metric iff strictly increasing |
| 3.9 | AlgebraicModuliForArithmeticGeometry §1.1 | yes, on main | yes | points are invertible quotients, base change |
| 3.10 | AutomorphicBundles §0.8 | yes, on main | yes | f(tp) = ρ(p)⁻¹f(t); its Check f(tu) = u⁻¹f(t) agrees with 3.10(a) |
| 3.10 | AlgebraicCurves Layer 12 (planned section) | layer on main, last unit 12G | planned addition | rests on its §§9.2 and 12A, both on main |

## Questions for the author

None.

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no upward supply, no algorithm; a design has no Lean file, so nothing to elaborate (this lane does not elaborate).
- Sources, the seeded sample (15 targets: 1.1, 1.2, 1.3, 2.8, 3.9, 3.10, 3.11, 4.12, 4.14, 4.15, 5.16, 5.17, 5.18, 5.19, 6.22): every declaration named in their Locators lines exists in the cited file at the cited commit and says what the README says. Among them: `Level`, `placeMass` (OAI26lib line 49), `Band`, `Regular` with `1/2 < a` (line 109), `Weights` with `integrals` (line 144); `margin` with argument `u.2 * v.2⁻¹` and `Vanishing` (StatementsSACSections); `Curve`, `ProjectivePoint.Maps`, `Pencil`, `Homogeneous`, `zeros`, `deg`, `Splitting`, `Vanishes`, `Slot.Same` (Pencil); `Jets`, `Expr.weak`, `EntropyIneq`, `EntropyLaw` (StatementsSACSensors); `Stock`, `SensorClosure` (StatementsSACStock); `Unram`, `Trivial`, `shift`, `Zone`, `World`, `Mode.Rel` with `x i * d`, `Shape.mask`, `reach`, `Survey`, `Nation`, `Nation.Global`, `Nation.Local` (Laurent/Survey); `Plaza` with `inside_eq`, `Chart`, `Rig` (Laurent/Plaza, Rig). I also read Site, Dimensioned and Scope against 6.20, 6.21 and 6.23: they agree. The author flagged no locator as unverified.
- Milne-ANT, Proposition 8.10 and proof, printed p. 139 (Milne-ANT lines 6050–6078) and Proposition 8.2, p. 136 (line 5929); Gray-EIT, Corollary 2.5.1, printed p. 41 (lines 2578, 2608): both support the statements they are cited for.
- Library names at the pins: all 102 names of "From Mathlib" resolve in the pinned Mathlib, and all names of "From Tau Ceti" in the pinned Tau Ceti. Opened for content: `AbsoluteValue.Place` (Analysis/AbsoluteValue/Place.lean, the ℚ-normalised absolute values), `AbsoluteValue.Place.under_smul`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq` and `exists_under_eq` (NumberTheory/NumberField/PlacesOver/ValuationSubring.lean; Galois of any degree), `TauCeti.listTensor`, `TauCeti.listTensorMap` (CategoryTheory/Monoidal/ListTensor.lean; same recursion as 2.5(a)), `TauCeti.RestrictedRamification.maxUnramifiedOutside` (infinite places impose nothing, as 5.16(a)), `fixingSubgroup_maxUnramifiedOutside_eq_inertiaOutsideSubgroup`, `AlgebraicGeometry.Scheme.Modules.frameTorsor` (g • φ = φ ∘ g⁻¹), `vectorBundleDegree_toFixedRankOne_obj` with `LineBundleClass.eulerDegree_mk` (no curve hypothesis: the second filed addition to AlgebraicCurves is rightly cited, not added), `IsEffective.eulerDegree_toLineBundleClass`, `vectorBundleDegree_pullback_eq_finrank_functionField_mul_of_isCurveOver`, `TauCeti.Pro`, `TauCeti.isLocallyConstant_iff_exists_comp_quotientMk_eq`, `LocallyConstant.compactlySupported_eq_span`; Mathlib `Module.Grassmannian.map`, `NumberField.abs_discr_gt_two`, `ValuationSubring.decompositionSubgroup`, `Ring.ord_eq_addVal`.
- Planned additions (3 entries): GlobalFields and AlgebraicCurves are on main; the layers named exist; each statement is at the supplier's generality (any field and place; a k-rational point with discrete valuation ring); I found it stated nowhere (number-field and function-field instances exist in AlgebraicCurves §6.5 and in Tau Ceti, and are cited in the routes); both are listed under their suppliers as sections this roadmap adds. The third entry is stated as 2.4 with the sentence saying where it belongs. Every `gap:` prerequisite of the plan has its entry.
- Duplication audit by object: searches of main and the open roadmaps for positive dimension functions, test sites, sensor closure, the entropy law, base-point-free pencils, totally imaginary Galois number fields, formal arcs and spaces of places found homonyms only.

Overlap check: read PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPackets, LocalDifferentsThroughEmbeddings, SchemeAndStackFoundations; nothing shared (the "worlds" and "tags" of the PressureLaws family are other objects from other files). Outside the three lists, the board target EntropyTopologiesAndProbes shares the category with null morphisms, loss, entropy topology and reduced sheaves of 6.20(a), (b) and 6.21(a); it has no design and is in no merge order, so this roadmap states them, as filed (C03).
- Supplier order: dependency check output "not in the merge order yet; checked as if placed after ContinuousRankLatticesAndFiltrationsPartIII"; "depcheck: 158 roadmaps, 1113 edges, 0 problem(s)". Section check output: "0 finding(s)" (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED), with ContinuousRankLatticesAndFiltrationsPartIII read at the head of the open pull request that adds it. AlgebraicCurves does not cite GlobalFields, so the reference to AlgebraicCurves §6.5 inside the GlobalFields addition closes no cycle.
- Completeness: 23 sections, each with a needs line, a Locators line and a status; six layers each with Examples and Dependencies; all Checks recomputed above are true and each tells a wrong variant apart.

Downstream use: a stock with sensor closure and the entropy law, 8 clauses: weights → 1.3; category with dimension → 2.6; W with the sections conditions → 2.7; filtrations over slot points → 4.12 with 3.9, 3.11; rectangles and sensors → 4.13 with 2.5; entropy inequality → 4.14; closure → 4.15; vanishing → 2.8.

Downstream use: a scope certifying a rig, 7 clauses: plaza → 6.22(a); test site, reduced sheaves, entropy, signals → 6.20; dimensioned → 6.21; alphabet → 6.23(a); stock and sensors → 4.15, 4.13; charts and rig → 6.22(b) with 1.3; b·H → 1.1.

Downstream use: a presentation of Gal(Q̄/j(K)) over a world with its tags, 5 clauses: N_S and ℚ_S → 5.16(i); world and decomposition groups → 5.16; survey and presentation → 5.19 (existence 5.19(i)); paints and modes → 5.17; admissible shapes → 5.18 with 1.2.

Source independence: 23 passages compared with 3 sources (the 15 sampled targets and 6 further passages against the library's declarations and docstrings, 2 against Milne-ANT and Gray-EIT), none shared; largest share OAI26lib, 23 of 25 locators; contents compared with OAI26lib: independent (Layer 4 draws on three files, Layer 6 on five, 2.4 and 2.5 are extracted as general statements; the orders 1 → 2 → 4 → 6 and 1 → 3 → 4 are forced by the needs lines of 2.7, 3.9, 4.12 and 6.23, and the layer division is the filed one).

Research link: the sections are the vocabulary in which the formal library of the OpenAI Math Release (OpenAI, 2026) states the hypotheses of its order-of-vanishing and leading-coefficient statement for L-functions of abelian varieties over number fields; the local-degree input is Milne, Algebraic Number Theory (2020), Proposition 8.10. Rests on the README and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): the central notions are carried by the OpenAI mathematics collection (openai/math, unrefereed), which meets the tests of published and personal mathematics and of fit. The field is mathematics (number theory, categories). The added comparisons are standard (Milne, course notes, 2020; Gray, author's edition, 2023). No author name matches.

Filed text: 23 sections compared; departures: none. Carried as citations: §5(a) as `TauCeti.listTensor` and `TauCeti.listTensorMap` (the library has the morphism form the filed text says its owner lacks); the second addition of §10 as the two Tau Ceti degree lemmas. §16(a) defines N_S as the library does and states the filed description as 5.16(i). The remark of §13(b) on probes stands in the Conventions.

## Not verifiable

- The nine consumer roadmaps the Summary and Downstream consumers name (LeadingTermsOfLFunctionsOfAbelianVarieties and eight parts of the family) are on main, in an open pull request, on the board and in the merge order nowhere; they are the filed text's names and I could not read what they state.
- The library files were read as text; nothing of the OpenAI library was built.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Ownership: the board target EntropyTopologiesAndProbes (no design yet) files the objects of 6.20(a), (b) and 6.21(a) under the name probe kits; which roadmap owns them once both exist is yours to decide.
- Licence: OAI26lib is the Apache-2.0 repository openai/math; the README restates its structures field by field in prose, as the filed text requires, and quotes no line of it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "78ab7e4424bcafb389521a33c1704e24da36ba12", "job": "REV-DESIGN-PairedComplexesAndTheCapacityDeterminantPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
