<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45189#issuecomment-8063795206 -->
Review (claude) of 3da26b7

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources (OAI26TSF at Definitions 8.24, 8.41, 8.42, Proposition 8.43, Definition 8.61 and Assumption 8.62 against items 1, 8, 9 and 10 of 4.17; OAI26lib in ANG/Raw/Type.lean, ANG/Raw/Pivot.lean, ANG/Slice.lean, ANG/Crossing.lean, Apex/ACT/Cert.lean, Apex/ACT/Hop.lean and Apex/Spirit.lean against 1.2, 1.5, 3.11(a), 3.13(c), 4.14(b), (c) and 4.15), none shared beyond identifiers, formulas and lists of conditions that can be written one way; largest share OAI26lib, 67 file locators against 36 printed-number locators of OAI26TSF and one of Zie95; contents compared with OAI26TSF §§8.3.1–8.3.3 and with the folders of OAI26lib: independent (§8.3.2 is divided between Layers 2 and 3, 4.14 stands with its consumers and not with the geometry, and the order of the layers is forced by the Needs lines: 2.6 needs 1.2, 1.3 and 1.18; 3.11 needs 2.6–2.8; 4.15 needs 3.12). Zie95 was not read.

**Research link:** the activation inequality of 4.15 is the hypothesis that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Assumption 8.62 with Definitions 8.41–8.61, assumes and later derives, and whose formal library uses it toward zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF §8.3 and p. 222, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are declarations of openai/math (Hue.capacity, Offer.pivot, balance, resolution, Spirit), read there at commit 25d68c0; it meets published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (convex geometry, an entropy calculus over number fields). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false statement, no missing hypothesis and no departure from the filed text, the Lean file and the two supplier units elaborate with `sorry` as the only warning, and every sampled locator holds. Three small corrections (the `*Needs:*` lines no longer name Part I of the family; the id 1.5 that the elimination unit takes in ConvexAnalysisAndDuality is also taken by an open revision of that roadmap; one consumer sentence is out of date) and two format notes, none blocking.

Source independence: 11 passages compared with 2 sources (OAI26TSF at Definitions 8.24, 8.41, 8.42, Proposition 8.43, Definition 8.61 and Assumption 8.62 against items 1, 8, 9 and 10 of 4.17; OAI26lib in ANG/Raw/Type.lean, ANG/Raw/Pivot.lean, ANG/Slice.lean, ANG/Crossing.lean, Apex/ACT/Cert.lean, Apex/ACT/Hop.lean and Apex/Spirit.lean against 1.2, 1.5, 3.11(a), 3.13(c), 4.14(b), (c) and 4.15), none shared beyond identifiers, formulas and lists of conditions that can be written one way; largest share OAI26lib, 67 file locators against 36 printed-number locators of OAI26TSF and one of Zie95; contents compared with OAI26TSF §§8.3.1–8.3.3 and with the folders of OAI26lib: independent (§8.3.2 is divided between Layers 2 and 3, 4.14 stands with its consumers and not with the geometry, and the order of the layers is forced by the Needs lines: 2.6 needs 1.2, 1.3 and 1.18; 3.11 needs 2.6–2.8; 4.15 needs 3.12). Zie95 was not read.

Research link: the activation inequality of 4.15 is the hypothesis that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Assumption 8.62 with Definitions 8.41–8.61, assumes and later derives, and whose formal library uses it toward zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; rests on the README's Summary and on OAI26TSF §8.3 and p. 222, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines are declarations of openai/math (Hue.capacity, Offer.pivot, balance, resolution, Spirit), read there at commit 25d68c0; it meets published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (convex geometry, an entropy calculus over number fields). No cited author matches the pull request's author.

## C01 — The `*Needs:*` lines of eleven sections no longer name the sections of ActivationOfProjectedProducts that their statements use.

A reader who schedules from the `*Needs:*` lines sees 2.8, 2.9, 3.12 and 3.13 as needing only this roadmap's own sections, although 2.8 is about signals on the symbol space of Part I §1.1 and 2.9 about its traces. The Conventions say so openly ("the `*Needs:*` lines name the other prerequisites", line 32), and the citations stand, with signs, in the four Dependencies paragraphs (lines 231, 333, 479, 609) and in the contract subsection for Part I; the accepted design had them on the `*Needs:*` lines of 1.2, 1.3, 2.6, 2.7, 2.8, 2.9, 3.11, 3.12, 3.13, 4.15 and 4.16. The reason is the one settled at the design stage: Part I is a design under review on the board, in no merge order and not in the roadmap repository, so a `*Needs:*` citation of it cannot resolve. I checked that the reason still holds (Part I is not among the open roadmap pull requests) and I resolved every cited clause in Part I's current draft (board design at head 103f10e): 1.1(a), (c), (d), (i); 1.2(a), (b), (c), (iii); 2.4(h); 2.5; 3.6(b), (i); 3.7; 3.8(c), (f); 4.9; 4.11(c); 5.12(a), (b), (c) all exist with the content used.

When Part I is readable in the roadmap repository, put its ids back on those eleven lines (the Dependencies paragraphs list them section by section) and delete the last sentence of "The family" in the Conventions.

## C02 — The id 1.5 of the elimination unit is also taken by an open revision of ConvexAnalysisAndDuality: the second to merge renumbers its addition and its citations.

The open pull request of SimultaneousFeasibilityOfPricesPartII revises ConvexAnalysisAndDuality and adds a different section, "1.5 Alternatives for convex sets", at the end of the same Layer 1; on main that layer ends at "1.4 Linear alternatives", so both take 1.5. If that revision merges first, the units here become 1.6 and 1.7. The `*Needs:*` lines of 3.10 and 3.11 use the layer with the section's title and need no change; the citations by id that would follow are in the routes of 3.10(a) and 3.11(a), the Dependencies of Layer 3 (line 479), Downstream consumers (line 614), Scope and ownership (line 637), the contracts (lines 660, 662, 703, 704), the docstring of `polyhedralCone_sandwich` and the opening words "1.5," and "1.6," of the two unit docstrings.

## C03 — "The other parts of SimultaneousArithmeticRealization are to use … 4.15 (Parts II and V)" is out of date for Part II, which is an open roadmap that already cites this one.

A reader of Downstream consumers (line 615) takes Part II's use to be a plan limited to 4.15. SimultaneousArithmeticRealizationPartII is an open roadmap pull request, and its Scope hands "solo prices, types on stations, studios, typed and colorful signals, realms and ≡, free deductions, the angular projection and its algebra, the triple crossing, activation problems and certificates, Ready for problems, the activation inequality, cheap signals, open stations, pads, beams and outputs" to this roadmap's §§1.1, 1.2, 2.6, 2.8, 2.9, 3.10, 3.12, 3.13 and 4.14–4.16 (it cites §4.16 nineteen times). It restates none of them. Say that SimultaneousArithmeticRealizationPartII uses those sections, beside the sentences for ActivationOfProjectedProductsPartV and SimultaneousArithmeticRealizationPartIV, and keep "are to use" for the parts that are not yet roadmaps.

## N01 — The manifest's locator for OAI26lib omits three files the README cites.

`sources.toml` lists the folders ANG, Apex/ACT, Apex/Shape.lean, Apex/Spirit.lean, Gate/Drum and DeskTheory; the README also cites ER/Apex/Wind/Angular.lean (4.14), ER/Apex/Wind/Fresh.lean (1.18) and ER/LEX/Rename.lean (1.2(c)). Add them to the locator.

## N02 — The route of the elimination unit applies a Tau Ceti lemma about continuous affine rows to a space with no topology.

The headline of ConvexAnalysisAndDuality §1.5 has `A` a bare real vector space; `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq` is stated for `V →ᴬ[ℝ] ℝ` over `[TopologicalSpace V]` with no compatibility asked (TauCeti/Analysis/Convex/Polyhedron/Projection.lean), so it applies under any topology that makes the rows continuous, the discrete one for instance. One clause in the route saying so would save an implementer the look.

## Adversarial table

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check, sign of offers | z = 0, u, w good | q(u) ≤ q(u + w) ≤ q(u) + c gives c ≥ 0; with ≥ in the definition, q(u+z+w) ≥ q(u+z) ≥ q(u+z) + c for c ≤ 0 | holds | none |
| 1.2 definition of type, sign | fresh station on [−1, 1], two labels, face e_∗ | e_∗(dir s) = 1 ≥ 0; solo(id, e_∗) = (1/√2)·log 2 = 0.707107·0.693147 = 0.490129 > 0 | the opposite sign excludes the identity, as the Check says | none |
| 1.2(a) against ANG/Raw/Type.lean | Offer.move, Hue.knows, Hue.make | hypothesis q(dir s) ≤ p(dir s) on K; (q − p) ≤ 0 on K gives solo = 0 | README = library | none |
| 1.3(b), (d) capacity | U = {0}, V = {0, p}; p = e_∗ | h_V − h_U = max(p, 0), integral = rise_K(p); rise_K(e_∗) = ∫_K 1 dω = mass(K) | holds | none |
| 1.3 Check, tilted face | K = [−1, 1], p = m₁ | ∫₀¹ s·(1/2)(1 + s²)^(−3/2) ds = (1 − 1/√2)/2 = 0.146447 ≤ 2 | holds | none |
| 1.4(a) | f = e_∗, K = [−1, 1] | rise = 0.707107 ≤ 2‖f̂‖ = 2 | holds | none |
| 1.4(b) | f = m₁ − m_∗, g = e_∗; f = c·e_∗ (c > 0), g = 0; f = 0 | √2·0.146447 = 0.207107 ≤ 2; c²·mass(K) > 0 = 2‖ĝ‖² (hypothesis f ≤ 0 on K fails); 0 ≤ 2‖ĝ‖² | holds; fails without the hypothesis, as the Check says | none |
| 1.4(b) algebra | n = ‖f̂‖, x = ‖f̂ + ĝ‖, y = ‖f̂ − ĝ‖ | (x − n)² + (y − n)² ≥ 0 and x² + y² = 2n² + 2‖ĝ‖² give n(x + y − 2n) ≤ ‖ĝ‖²; max(A + B, 0) ≤ \|A + B\| + \|A − B\| + 2A at (A, B) = (−1, 3): 2 ≤ 2 + 4 − 2 = 4; at (−3, 1): 0 ≤ 2 + 4 − 6 = 0 | holds | none |
| 1.5(c) pivot, r ≠ 0 | ℤ/2, f = g = id, K = L = [−1, 1], r = 0 | f + g = 0 known everywhere; solo(id, e_∗) = 0.490129 > 0, so f not known at e_∗ | fails at r = 0, as the Check says | none |
| 1.5(c) Step 2 | w = −max(B, 0)·e_∗ | w ≤ 0 everywhere; w + r ≤ 0 on K (r ≤ 0) and on L (r ≤ B); copying back costs s·solo(f, p − w) → 0 | route closes | none |
| 1.18 | ι = ∅; K = [−1, 1], #A = 2; #A = 1 | log #A; 0.490129; 0 | agrees with ANG/Pads.lean (fresh_e: mass·log card) | none |
| 2.6(c) | K = [−1, 1] split at 0, m = 2 | mass 1/(2√2) = 0.353553 each; e = 0.707107·log 2 = 0.490129 = mass(K)·log 2 | equality, as the Check says | none |
| 2.7(a) | d = 0, d = 1 | solo(f, 0) = 0; solo(id, e_∗) = e(x) > 0 | d ≤ 0 cannot be widened | none |
| 3.10(e) `polyhedralCone_sandwich` | V = ℝ, X = Y = Z = [0, ∞), ℓ = id, (a, b, c) = (2, 3, 1), (2, 3, 3) | hypothesis c ≤ min(a, b): true, false; f = t·id with c ≤ t ≤ min(a, b): exists, none | agree | none |
| 3.10(e) | V = ℝ², X = Y = cone(e₁), Z = cone(e₂), ℓ = sum of coordinates | hypothesis vacuous (p + q ∈ Z only at 0); f = (min(a₁, b₁), c₂) works | holds | none |
| 3.10(e), positivity of ℓ | V = ℝ, X = Z = ℝ, Y = 0, ℓ = a = id, b = c = 0 | hypothesis at p = 1: 0 ≤ 1; conclusion needs f = id and f = 0 | fails without positivity, as the Check says | none |
| 3.10(e) route | (0, −1) ∉ bad; points (p, a(p)), (q, b(q)), (−r, −c(r)) | q = 0, p − p = 0 ∈ Z, a(p) − c(0) ≤ a(p); p = q = 0, r ∈ Z, −c(r) ≤ −c(r); f(m) = g(m, 0)/g(0, −1) ≤ h on bad | route closes | none |
| 3.10(c), (d) | ι = ∅: faces a·e_∗, b·e_∗, c·e_∗; disjoint X, Y | hypothesis ⇔ c ≤ min(a, b); for (d) the slope of p + q lies in X ∩ Y = ∅, hypothesis vacuous | holds; matches ANG/Balance.lean (balance, across) | none |
| 3.11(a) trichotomy | K = [−1, 1]: f = m₁ − 2m_∗, 2m_∗ − m₁, m₁, 0 | f(dir s) = s − 2 < 0 (all); 2 − s > 0 (none); split [−1, 0], [0, 1]; f = 0: all only, none and split both ask f ≠ 0 | exactly one each | none |
| 3.12 Checks | K = [−1, −1/2], J = [1/2, 1]; K = [−1, 1], J = [0, 1] | m_∗/2 − m₁ at dir s: 1/2 − s ≥ 1 on K, none, trim 0; −m₁ splits K into [0, 1], [−1, 0], then m₁ − m_∗ = s − 1 ≤ 0 on [0, 1], all | as stated | none |
| 3.13(a), (c) | K = [−1, 1], R₁ = [−1, 0], R₂ = [0, 1]; facing of [0, 1] and [−1, 1] | cover of the level-1 interior holds; [0, 1] ⊆ [−1, 1]; cone of [0, 1] misses cone of [−3, −2]; [−1, 1] faces neither [0, 2] nor [−2, 0] | holds; hypotheses equal those of ANG/Crossing.lean (resolution, proj_cover, product_cover, triple_cover) | none |
| 4.14(c) row condition | dim of Mom = d + 1; ι = ∅ | library: (R_y/R_x)^(dim+1)/t^dim with dim = card of ({∗} ⊔ ι) = d + 1, so exponents d + 2 and d + 1; for d = 0: (R_y/R_x)²/t | README = library | none |
| 4.14(b) | I = ∅ | claim (1 − 10⁴q)·log 2·0 = 0; valid iff 0 < δ ≤ q ≤ 10⁻⁶ and the range | as the Check says | none |
| 4.14(e) knots | w = 2, n = 2, z = 0.3; w ≤ 0 | knots −1/2, 1/2; tangent(1/2, 0.3) = 0.05, tangent(−1/2, 0.3) = −0.55; strict clauses vacuous for w ≤ 0 | holds | none |
| 4.15(c) against Apex/Spirit.lean | a = b = 1/4, k = 2; b − a = 1/(2k) | factor 1, loss coefficient 2k + 1/a = 8; factor 0 | README = library (Ready, val, xCap, yCap, Spirit.lower) | none |
| 4.15 Check, no edges | c ≤ 0 | left ≤ 0; right = 0 + (2k + 1/a)(xCap + yCap − H(f, g)) ≥ 0 by 4.16(a), (c) | holds | none |
| 4.16(c) | ι = ∅, R, I, X singletons, k = 3 | xCap = 3·log 2·D/Z = log 8·D/Z | as stated | none |
| ConvexAnalysisAndDuality §1.5 (unit) | A = B = ℝ: F = (y − x, −y); F = (y); F = (y, −y, x); n = 0 | projection {x ≥ 0}, G = F₁ + F₂ = −x; projection ℝ, r = 0; projection {x ≤ 0}, G = F₃ and F₁ + F₂ = 0; both sides ℝ | holds | none |
| ConvexAnalysisAndDuality §1.6 (unit) | P = [−1, 1]: g = x; g = x − 5; g = 0; m = 0 | pieces [−1, 0], [0, 1] with interiors (−1, 0), (0, 1); pieces P and ∅; constant g: both pieces P, formula would give ∅; one piece P | holds; nonconstancy needed, as its Check says | none |

## Supplier citations

Read at the heads the section check reads: PressureLawsAndTaggedPackets 4300cfd, PressureLawsAndTaggedPacketsPartII b8bf580, PressureLawsAndTaggedPacketsPartIV 9924448, ArithmeticTensorProductFormula ad5954d, ArithmeticTensorProductFormulaPartX 79e6dc6, ActivationOfProjectedProductsPartIII 872a870; ConvexAnalysisAndDuality on main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes: reads, tests, exact tests | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes: sites, steps and mixes; configurations; the cost class | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: labs with base, prod, pull, mono, free, convex, anchor; Roll.cold_zero, Stock.price_push; charts in 5.10(f) | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes | yes: sites of a scene, steps and mixes | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: reels, stations, rigs | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at the nonarchimedean flavours (cold is one), s ⊆ r finite, s nonempty, x holding f on s | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: 5.10(e) the width limit for finite U ⊆ V, U nonempty; the desk of a ready reel | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes | yes: w(S) = √(2π)·∫ max ⟨g, x⟩ dγ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes: ent_c; desks and H_x | |
| 1.4 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes: 1.3(a) gives w({x, y}) = ‖x − y‖ | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous, positively homogeneous | max(f, 0) qualifies |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: 5.10(f) weight(normals K) = mass(K); 5.11(a) under the world rules, (b) without, both for a kit with an estate | 1.18 is the form for all costs |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ht_nonneg, ht_prod; mass; the fresh sector station | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes: exact tests, Q_c, the flow laws | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) Q(v, s + x, t shifted by x) = Q(v, s, t); 2.3(a) the flow of the setup of every kit satisfies the flow laws | |
| 3.10 | ConvexAnalysisAndDuality Layer 1 (its section on Fourier–Motzkin elimination) | the unit of this package | yes: projection along a finite-dimensional factor with continuous rows; images and sums | id shared with an open revision (C02) |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) cone(K) = {p : f(p) ≤ 0 for every face f} | |
| 3.11 | ConvexAnalysisAndDuality Layer 1 (its section on cuts of a convex body by hyperplanes) | the unit of this package | yes: interiors and cover, used with P = K, m = 1 | |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: sectors, mass, dens | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes: chunks (l, m, n), Wet(R, q) with 0 < q ≤ 1/100, 4q, n ≤ q²l, l(α + β) ≤ mβ | |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 | yes | yes: e and ht of products; the fresh sector station | |
| Dependencies of Layers 1–4 | ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.11, 5.12 | in Part I's board design (head 103f10e) only | yes, clause by clause (C01) | not on a `*Needs:*` line |

## Verified sound

- **Elaboration.** `lake env lean` on `packages/ActivationOfProjectedProductsPartII/Suggested.lean`: one warning, `declaration uses sorry`, no error. The two unit declarations, appended to ConvexAnalysisAndDuality's `Suggested.lean` as it is on main, elaborate with no error. `#check`-level comparison of the one elaborated signature with 3.10(e): `FiniteDimensional ℝ V`, three `DualFG` hypotheses, both positivity hypotheses, same conclusion; nothing lost.
- **Padding.** One-tactic probe on the one sorried theorem with `simp`, `rfl`, `exact?` and `infer_instance`: each fails. Nothing is padding. No `set_option`, no sorried data, no `lemma`.
- **Headline theorems.** Capacity 1.3(b), (d); the pivot 1.5(c); the sandwich 3.10(c), (e); the angular projection 3.12(d) with 3.13(c); the activation inequality 4.15(c). The sandwich for polyhedral cones is stated; the module docstring names the other five with the carriers each lacks (stations, configurations, sectors, environments, traces), none of which exists at the pins.
- **Library names opened at the pins.** Mathlib: `PointedCone.DualFG` (Geometry/Convex/Cone/DualFinite.lean, the dual of a finite set, `0 ≤ p x y`; it includes no pointedness), `PointedCone.dual`, `Convex.closure_interior_eq_closure_of_nonempty_interior` (Analysis/Convex/Topology.lean), `parallelogram_law_with_norm` (Analysis/InnerProductSpace/Basic.lean), `Submodule.FG.map`, `Module.finBasis`, `Filter.limUnder`, `InnerProductSpace.toDual`, `abs_sub_abs_le_abs_sub`, `MeasureTheory.integral_mono_of_nonneg`, `le_of_tendsto_of_tendsto`, `ProbabilityTheory.stdGaussian`. Tau Ceti: `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (Analysis/Convex/Polyhedron/Projection.lean; the rows are g_i for a_i ≥ 0 and a_j·g_i − a_i·g_j for a_i < 0 < a_j, as the contract says), `TauCeti.IsConvexPolyhedron`, `PointedCone.fg_iff_dualFG` (Geometry/Convex/Cone/MinkowskiWeyl.lean, for `LinearMap.id` on the dual, the pairing the Lean file uses), `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`, `TauCeti.Convex.signCell`, `isOpen_signCell`, `closure_signCell`, `iUnion_signCell`, `signCell_disjoint`. All exist.
- **Sources.** Every file and declaration name on the 17 `Locators:` lines exists in OAI26lib at commit 25d68c0 (67 file locators, all names). Read against the text for the sample: 1.1 (Booth, Booth.q, Offer, cold_bound, pay_vertical), 1.2 (Hue and its lemmas), 1.4 (rise_nonneg, rise_le, rise_quadratic), 1.5 (mix, discount, small, tilted, pivot), 1.18 (fresh_hue, fresh_e, fresh_ht, for all costs and every chart), 2.6 (Studio, Kind, lex, gallery, Typed; pad_l, pad_r, pad_ht, pad_e, Split.mass_le, Split.budget), 2.7 (tap_vert, solo_down, Offer.down, vertical, rangeLog_zmod, enabled), 3.10 (balance, across), 3.11 (Split, Slice, reg, thick, slice), 3.12 (Colorful, trim, origin, proj), 3.13 (Facing, Typed.refine, Apart, proj_cover, proj_nested, resolution, product_cover, triple_cover), 4.14 (Problem, Range, Grouping, Spec, box, Block, Cert, both Activates), 4.15 (slot, output, xCap, yCap, Ready, val, Spirit), 4.16 (names only). 4.17: Definition 8.24 on p. 186, 8.25 on p. 187, 8.26–8.28 on p. 189, the triple crossing on pp. 190–191, §8.3.4 on p. 191, §8.3.5 on p. 192, Definitions 8.41–8.42 and Proposition 8.43 on p. 203, Definition 8.61 and Assumption 8.62 on p. 222, Theorem 14.1 on p. 387; items 1, 8, 9 and 10 say what those passages say (the factor (1 − (b − a)(k − 1)/(1 − b))₊, the division by N, the bound hA(1 − A/M), shares in [a, b] with b < 1 at positive level).
- **Supplier units.** Both are placed after "1.4 Linear alternatives", the last unit of Layer 1 of ConvexAnalysisAndDuality on main, as `###` headings with the next ids; that README names neither 1.5 nor 1.6. Each has a title, a bold headline with its Lean name, a route, a `*Needs:*` line of pinned declarations and Checks with a negative control; neither has a record line, a source line, a gap or a list line. Their statements are those the filed text gives for the two additions, in the supplier's generality (no sector, no station). Not stated elsewhere: Tau Ceti eliminates one nonnegative parameter and treats sign cells of the whole space; `PointedCone.fg_iff_dualFG` with `Submodule.FG.map` gives the finite-dimensional images only, which the unit says; TensorProductCombinatorics §1.3 asks for elimination as an adapter for rational polyhedra and states no real cone form.
- **Duplication.** 1.18 against PressureLawsAndTaggedPacketsPartIV §5.11: that section is the desk form for a kit with an estate; 1.18 says where it belongs. 4.14(d) cites ActivationOfProjectedProductsPartIII §2.18 and restates nothing. No declaration name of the Lean file occurs in another roadmap.
- Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII, SimultaneousArithmeticRealizationPartIV; fresh sector stations: PressureLawsAndTaggedPacketsPartIV §5.11 owns the desk form and this roadmap 1.18 the form for all costs; the meshing of a sector: ActivationOfProjectedProductsPartV owns its 2.7 and compares it with 3.13(a) and the cuts unit; everything else shared is cited from this roadmap, which owns it. No roadmap on main is close. The id 1.5 in ConvexAnalysisAndDuality: C02. LowRankRandomizedAndTensorApproximation §3.6, named in the route of 1.3, is defined by the pull request of PressureLawsAndTaggedPacketsPartIV, already a supplier here.
- **Supplier order.** Dependency check: `depcheck: 131 roadmaps, 627 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: 0 findings (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED), the six suppliers that are open pull requests read at the heads listed above. Every section has a `*Needs:*` line; no gap token and no "must provide" anywhere in the package.
- **Process residue.** No machine path, pull-request number, date or hand-off note in the README, the Lean file, the manifest or the units. `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Downstream use: the activation inequality 4.15(c), 9 clauses: studio → 2.6(a); activation problem → 4.14(a); Ready → 4.15(b) with 4.14(b), (c); trace and foot → ActivationOfProjectedProducts §§3.6, 3.7; live → ActivationOfProjectedProducts §3.8; typed → 2.6(b); output → 4.15(a) with proj of 3.12(c); xCap, yCap → 4.15(a) with mass of PressureLawsAndTaggedPacketsPartIV §5.10; H_τ → ActivationOfProjectedProducts §4.11.
- Downstream use: the sandwich for sectors 3.10(c), (d), 4 clauses: cones of sectors as polyhedral cones → PressureLawsAndTaggedPacketsPartIV §5.10(a); the positive form e_∗ → Conventions; the sandwich → `polyhedralCone_sandwich`; disjointness → the route of (d). In Lean: a test statement of (d) for two `DualFG` cones (the same form on X twice, hypothesis discharged by `False.elim`) follows from `polyhedralCone_sandwich` in three lines, and `(⊤ : PointedCone ℝ ℝ).DualFG LinearMap.id` is `⟨∅, by simp⟩`; no hidden instance or hypothesis.
- Filed text: 19 sections compared (the Scope paragraph, §§1–17, "Why it matters") with board issue 41536; departures: none. §14(d) is cited: ActivationOfProjectedProductsPartIII §2.18, with the filed constants; the filed "addition … to LowRankRandomizedAndTensorApproximation §3.1" in §3 follows that text to the id it has now, §3.6; the two additions filed "to ConvexAnalysisAndDuality §1.3" are the two units, with every filed clause, placed at the end of that layer; the first sentence of the filed §6(c) stands in 1.18. Added beyond the filed text and checked above: 3.10(e), 3.12(e), 3.13(e), 4.16(f), the affine form in the elimination unit, the Checks.

## Not verifiable

- Zie95 (uncertified in the manifest, paywalled): Lecture 1 was not read; it carries one chapter-level citation in 3.10 and no headline.
- OAI26lib was read as text; nothing of it was built, so "proved in the collection's Lean development" was checked as "a declaration with that statement and a closed term stands in the file", for the declarations listed above.
- ActivationOfProjectedProductsPartIV §§1.1(d), 2.8(b), 3.9, 3.13(b), 4.17, named in Downstream consumers, the route of 4.15 and item 10 of 4.17 (never on a `*Needs:*` line): that roadmap is a design under review on the board and I did not open it.
- Item 11 of 4.17 (the scores 2cz − c² of §14.2): I read the statement of Theorem 14.1 on p. 387, not the passage with the scores.

## Source issues

- none

## For the human reviewers

- Sequencing: ActivationOfProjectedProducts (Part I) is a board design with a "needs changes" review, in no merge order; this README cites its clauses in four Dependencies paragraphs and one contract subsection, and its headline 4.15(c) cannot be stated without it.
- Licence: `packages/ActivationOfProjectedProductsPartII/sources.toml` records openai/math at commit 25d68c0 as Apache-2.0, machine-written and unrefereed; I did not read the repository's licence file.
- Not tested: Zie95 was not read (uncertified); it carries no headline.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3da26b7e75abcd811b38e7068ec12138afd6b9e5", "job": "REV-PKG-ActivationOfProjectedProductsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
