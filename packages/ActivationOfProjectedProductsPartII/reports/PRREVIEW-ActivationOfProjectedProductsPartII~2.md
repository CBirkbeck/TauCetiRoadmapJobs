# Review of ActivationOfProjectedProductsPartII (pull request #8982 at 29bf8e5)
**Verdict:** accepted

**Summary.** Accepted: I found no false statement, no missing hypothesis, no unowned prerequisite and no departure from the filed text. The sandwich for polyhedral cones (the one Lean statement), the bounds on the rise, the pivot, the trichotomy of slices and the three proofs written here (3.12(e), 3.13(e), 4.16(f)) were recomputed and hold; the fifteen sampled sections agree with the formal library at the files they name and with the manuscript at its printed pages. There are four small corrections and one format note, none blocking. The head is the one the previous review read, so its three small corrections stand as they were. One sequencing question is left for the human reviewers: Part I of the family has no text in the roadmap repository.

## C01 — The description calls every roadmap that is not on main a consumer, but Part I is a prerequisite with no pull request

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." A maintainer reading it will not see that this roadmap cannot be used before another one lands. ActivationOfProjectedProducts (Part I) supplies the environment of 2.6(a), the traces, feet and liveness of 2.9 and 4.15(c) and the entropy at a foot; the README cites it clause by clause in the four Dependencies paragraphs (lines 231, 333, 480, 610) and in its own subsection of the supplier contracts. It is neither on main nor in an open pull request, and the list of suppliers that merge first does not name it.

The same description reports that no path outside the roadmap's folder changes, one paragraph after naming the supplier additions; the change adds two sections to `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` and two declarations to its `Suggested.lean`.

A wording that would be right: "ActivationOfProjectedProducts (Part I), earlier in the merge order, supplies Layers 2–4 and has no pull request yet; it reaches main first", and "outside this folder only the supplier additions to ConvexAnalysisAndDuality change".

## C02 — ConvexAnalysisAndDuality §1.5 is added by two other open pull requests with another subject

At their heads, #8496 (2c424ca) and #8975 (a3ca37f) each add `### 1.5 Alternatives for convex sets` at the end of Layer 1 of ConvexAnalysisAndDuality (line 237 of that README); this pull request adds `### 1.5 Fourier–Motzkin elimination` and `### 1.6 Cuts of a convex body by hyperplanes` at the same place. The second to merge renumbers its addition and its citations. The description places this pull request after both in that folder, so the units here would become 1.6 and 1.7, and the citations to follow are README lines 356, 363, 388, 392, 480, 615, 638, 704 and 705 and the docstring of `polyhedralCone_sandwich`.

## C03 — The Downstream consumers paragraph lists SimultaneousArithmeticRealizationPartIII among the planned uses

Line 614 says that three roadmaps use this one and that "the other uses listed are planned"; line 616 then gives Part III as "Layers 1–4 with 4.15 as a hypothesis (Part III)". SimultaneousArithmeticRealizationPartIII is an open roadmap (#8995), and its text cites §§1.2, 3.12(d), 4.15 and 4.16(c), (e) of this roadmap, among others. Moving it into the first sentence of line 614, with the sections it cites, would make the paragraph true of the tree as it is.

## C04 — The `*Needs:*` line of 3.11 lists 3.10, which neither its statement nor its route uses

An implementer who schedules from that line holds 3.11 back until the cones, the hull and the sandwich of 3.10 are done, and 3.10 in turn waits for the elimination of ConvexAnalysisAndDuality §1.5. Reading 3.11: (a) rests on the cut of ConvexAnalysisAndDuality §1.6 (or on the Mathlib lemma named) and on the definition of a sector; (b) on first names, 2.6 and 2.7(c); (c) on the rule move of 2.8. Nothing there is a polyhedral cone of 3.10, a hull or the sandwich. In the filed text (§11, board issue 41536) the entry "§10" stood for the second addition written in §10's needs, which is now ConvexAnalysisAndDuality §1.6 and is already on the line. Dropping 3.10 from the `*Needs:*` line of 3.11 (line 392) and from the Dependencies paragraph of Layer 3 (line 480) would say what the section needs.

## N01 — In 3.13(c) "interior points p, q" and "p, q, r" do not say of which cones

The last two clauses of 3.13(c) (line 449) speak of "every pair of interior points p, q" and "every triple of interior points p, q, r" without naming the cones; 3.13(b) writes "interior points p of cone(K) and q of cone(L)". Would "p interior to cone(K), q to cone(L) (and r to cone(T))" be acceptable there?

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 booths, solo prices, offers | z = 0 in an offer; ≥ for ≤; library Booth, Offer, Solo | q(u) ≤ q(u+w) ≤ q(u)+c gives c ≥ 0; reversed sign: every c ≤ 0 offers every good w | holds; clauses equal mono, free, convex, cold_bound, pay_vertical, recede, copy | none |
| 1.2 sector types | fresh station of [−1,1], two labels, face e_∗; constants | solo(id, e_∗) = (1/√2)·log 2 ≈ 0.490129 > 0 with id of type K; constant: solo 0 everywhere | holds; equals Hue, Hue.make, by_pi | none |
| 1.3 capacity (headline) | K = [−1,1]: p = e_∗, p = m₁, U = V | rise(e_∗) = mass = 1/√2 ≈ 0.707107; rise(m₁) = (1−1/√2)/2 ≈ 0.146447; U = V gives price 0 | holds; equals offer_sharp, solo_le_rise, Hue.capacity | none |
| 1.4 bounds on the rise | A ≤ 0, both signs of A+B; f = m₁−m_∗, g = e_∗; f = c·e_∗, g = 0 | max(A+B,0) ≤ \|A+B\|+\|A−B\|+2A: 0 ≤ 0 or A+B ≤ 2(A+B); 0.207107 ≤ 2; c²·mass(K) > 0 = 2‖ĝ‖² | holds; f ≤ 0 on K needed | none |
| 1.5 pivot (headline) | Step 1 prices; Step 2 with w = −max(B,0)e_∗; r = 0, f = g = id in ℤ/2 | (1−s)e + solo(r+sp) < e iff solo < s·e; w, w+r ≤ 0 on K, L; r = 0: f+g = 0 known, solo(id,e_∗) = 0.4901 > 0 | holds; r ≠ 0 needed; equals Offer.pivot | none |
| 1.18 fresh stations, all costs | ι empty; d = 1, [−1,1], #A = 2; a redundant form | e = log #A, height 0; 0.490129 against 0.693147 without mass; chamber unchanged | holds; fresh_hue, fresh_e, fresh_ht are for all C, a, k, A | none |
| 2.7 vertical comparison, enabled splits | d = 0, d = 1; X = 0; residual type | solo(f,0) = 0; solo(id,e_∗) > 0 so d ≤ 0 sharp; equality; residual of type K, entropy ≤ mass(K)·log m ≤ e(pad) | holds; equals vertical, Split.enabled | none |
| 2.8 realms | six rules against the library's fields; constants | ground = Holds x (d ↦ d·e_∗); declaration = the library's key; x − (x+c) = −c transparent | holds | none |
| 3.10(c), (d) sector sandwich | ι empty; disjoint X, Y; hull of [−2,−1], [1,2] | c ≤ min(a,b), f = min(a,b)·e_∗; (d): slope of p+q in X∩Y = ∅, vacuous; hull [−2,2] | holds; equals balance, across | none |
| 3.10(e) `polyhedralCone_sandwich` (headline) | V = 0; ℓ(p+q) = 0; X = Z = ℝ, Y = {0}, ℓ = id; one-tactic probe | f = c works; ℓ(p+q) = 0 forces p = q = 0, so (0,−1) ∉ bad; without ℓ > 0: f = id and f = 0 both forced | true; positivity needed; probe leaves goals | none |
| 3.11 splits, slices, splices | K = [−1,1]: f = m₁−2m_∗, 2m_∗−m₁, m₁, 0, c·e_∗ | s−2 < 0 all; 2−s > 0 none; [−1,0], [0,1]; 0 all only; constant: no split | exactly one alternative each | C04 |
| 3.12 angular projection (headline) | K = [−1,−½], J = [½,1]; K = [−1,1], J = [0,1]; two pieces of one signal; (e) | ½−s ≥ 1 none, proj 0; −m₁ splits, proj = L(x); difference of pieces transparent by the pivot rule; two paths give ≡ | holds; origin is ε of the set of type sectors | none |
| 3.13 refinement, products, partitions | R₁ = R₂ = K; [−1,0], [0,1]; facing; (e) on both kinds of cell | not apart: would give x ≡ 2x; cover gives x ≡ sum; cell in J: both trims ≡ y′; cell off J: both trims 0 | holds; apartness by index needed | N01 |
| 4.14 problems, certificates, knots | w = 2, n = 2, z = 0.3; I empty; exponent of the row condition | knots ±½; tangent 0.05 > −0.55; claim 0 valid at every M; density of Λ is c/r^(d+2), so (R_y/R_x)^(d+2)/t^(d+1) | holds; equals Cert, Hop.Cert, Knot | none |
| 4.15 activation inequality (headline) | no edges, c ≤ 0; a = b = ¼, k = 2; library Spirit | left ≤ 0 ≤ right; factor 1, loss 2k + 1/a = 8; slot, output, xCap, yCap, Ready, val equal field by field | definition equals the library's | none |
| 4.16 inputs, pads, outputs | ι empty, singletons, k = 3; δ = 0; (f) with m, B, φ | xCap = 3·log 2·D/Z = log 8·D/Z; fee 0; (x+x′)·φ(y) = xφ(y) + x′φ(y), φ∘y typed on L | holds; equals Cheap, OpenAir, beam, output_may_fee | none |
| 4.17 comparison with OAI26TSF | 12 items at the pages named | Defs 8.24 p. 186, 8.25 p. 187, 8.26–8.28 p. 189, lemma pp. 190–191, 8.41–8.43 p. 203, 8.61–8.62 p. 222, Thm 14.1 p. 387 | contents and pages hold | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.6, 1.9 | yes, #7656 | yes: scenes and apartments; reads, tests; ports | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2, 1.3 | yes, #8410 | yes: sites; configurations; costs with mono, free, convex | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 | yes, #8422 | yes: labs with ten laws, prices of rolls as limits, fin ≤ cold; charts (f) | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes, #8408 | yes: sites, core, site maps | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: reels, products of ready reels | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at the nonarchimedean flavours, cold among them, s ⊆ r, s nonempty | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 | yes | yes: desk of a ready reel; width limit (e), U nonempty | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes, #7719 | yes: w(S) = √(2π)·∫ max ⟨g, x⟩ dγ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7, 1.9 | yes | yes: ent_c; H_x | |
| 1.4 | ArithmeticTensorProductFormula §§1.1, 1.3 | yes | yes: 1.3(a) has w({x, y}) = ‖x − y‖ | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous, homogeneous | |
| 1.18 | PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10, 5.11 | yes | yes: crown reel promoted; weight(normals K) = mass(K); desk form in 5.11(a), (b) | |
| 2.6 | PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10, 5.11 | yes | yes: kits; ht ≥ 0, ht of a product; null boundaries (b) | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2, 2.3 | yes | yes: 1.1(c) translation; cost of a context; 2.3(a) for every kit | |
| 3.10 | ConvexAnalysisAndDuality §1.5 | yes, this pull request | yes: B finite-dimensional, forms continuous, images and sums | id contested (C02) |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) cone(K) = {faces ≤ 0} | |
| 3.11 | ConvexAnalysisAndDuality §1.6 | yes, this pull request | yes: nonconstant affine g, pieces with interior cover P | id moves with C02 |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass; density of Λ (c) | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes, #8480 | yes: chunks, Wet, payoff, fleets | |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.11 | yes | yes | |
| Dependencies of Layers 1–4 | ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.11, 5.12 | in its board design only | the cited clauses are there: 1.1(a), (d), (i); 1.2(a)–(c), (i), (iii); 2.4(h); 3.6(b), (i); 3.8(c), (f); 4.11(c); 5.12(a)–(c) | not on a `*Needs:*` line (human reviewers) |

Downstream use: 4.15(c), 12 clauses: studio → 2.6(a); E.lex → 2.6(a) with ActivationOfProjectedProducts §1.1(a); problem, range → 4.14(a); Ready → 4.15(b), 4.14(b), (c); trace → ActivationOfProjectedProducts §3.6(b); exact test → PressureLawsAndTaggedPackets §1.6; foot → ActivationOfProjectedProducts §3.7; live → ActivationOfProjectedProducts §3.8; typed → 2.6(b); output, proj → 4.15(a), 3.12(c); H_τ → ActivationOfProjectedProducts §4.11; xCap, yCap, mass → 4.15(a), PressureLawsAndTaggedPacketsPartIV §5.10(b).

Downstream use: `polyhedralCone_sandwich`, 5 clauses: finite dimension → Mathlib `FiniteDimensional`; polyhedral cones → Mathlib `PointedCone.DualFG` (dual of a finite set under `LinearMap.id`, that is {v : 0 ≤ φ v for φ ∈ s}); ℓ, a, b, c, f → `Module.Dual`; elimination of p, q → ConvexAnalysisAndDuality §1.5; separation of (0, −1) → the forms that section gives.

Downstream use: 3.13(c), first clause, 5 clauses: x typed on K → 2.6(b); apart family → 3.13(c); cover at level 1 → PressureLawsAndTaggedPacketsPartIV §5.10(a); proj → 3.12(c); ≡ → 2.8.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartII, PressureLawsAndTaggedPacketsPartIV and SimultaneousFeasibilityOfPricesPartIII; nothing shared. The first three hand booths, types, studios, realms, the projection, certificates and the inequality to this roadmap by section; PressureLawsAndTaggedPacketsPartIV owns sectors, cones, mass and fresh sector desks, cited here; the beams of SimultaneousFeasibilityOfPricesPartIII are another object. TensorProductCombinatorics §1.3 (main) plans elimination for rational polyhedra, named as compared; the real form is ConvexAnalysisAndDuality §1.5.

- Filed text: 17 sections compared (board issue 41536, §§1–17, with its scope paragraph and "Why it matters"); departures: none. Filed §6(c), first sentence, is 1.18; filed §14(d) is carried as the citation of ActivationOfProjectedProductsPartIII §2.18, whose definitions are the filed ones; the two filed additions to ConvexAnalysisAndDuality are its §§1.5 and 1.6. Beyond the filed text: 1.18 as a section, 3.10(e) with its Lean statement, 3.12(e), 3.13(e), 4.16(f), the Checks, the reference Zie95.
- Earlier review: it had no finding; its three small corrections are C01–C03 above, unchanged because the head is unchanged.
- Source locators checked against the text: OAI26TSF at 13 places, printed pages read from the running heads (184–187, 189–192, 203, 222, 387); 35 files of OAI26lib at commit 25d68c0 (ANG/Raw: Price, Solo, Offer, Type, Product, Copy, Rise, Pivot; ANG: Pads, Studio, Vertical, Enable, Realm, May, Polyhedron, Hull, Balance, Slice, Splice, Projection, Path, Algebra, Refine, Crossing; Apex: ACT/Cert, ACT/Hop, ACT/Knot, Shape, Spirit, Wind/Angular; Gate/Drum: Copy, Space, Beam, Path, Form).
- Library declarations opened at the pins: Mathlib `PointedCone.DualFG` and `PointedCone.dual` (Geometry/Convex/Cone/DualFinite.lean, Dual.lean); eleven Mathlib names of the supplier contracts elaborated by `#check`. Tau Ceti, read at the pin: `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (Analysis/Convex/Polyhedron/Projection.lean), `TauCeti.exists_nonneg_mul_le_iff` (Analysis/Convex/FourierMotzkin.lean), `PointedCone.fg_iff_dualFG` (Geometry/Convex/Cone/MinkowskiWeyl.lean), `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` (Geometry/Convex/Cone/Farkas.lean), the five `TauCeti.Convex.signCell` names (Analysis/Convex/Polyhedron/SignCell/Basic.lean). The pin has no projection of a polyhedral cone along a finite-dimensional factor and no sandwich.
- Cross-roadmap citations resolved: every `*Needs:*` citation (table above) at the open heads #7656, #8410, #8422, #7719, #8408, #8480; the consumers' citations of this roadmap at #8490, #8905, #8995, #8832; the chain's sections ActivationOfProjectedProductsPartV §§1.4, 1.5, 2.9, 3.14 and ArithmeticTensorProductFormulaPartX §2.5 by heading.
- Automatic checks: all passed. Dependency check rerun: "depcheck: 133 roadmaps, 643 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)", read against the six open heads above.
- Elaboration: `Suggested.lean` elaborates with the one `sorry` warning; its one declaration has no section binder and its elaborated type is 3.10(e). The probe `first | simp | exact ⟨c, by simp_all⟩ | exact ⟨0, by simp_all⟩ | aesop` leaves goals.
- metadata: `topic = "math.NT"`, `core = true`, right for a roadmap in number theory.

Source independence: 31 passages compared with 2 sources (OAI26lib docstrings and definitions in the 35 files above against 1.1–1.5, 1.18, 2.6–2.8, 3.10–3.13, 4.14–4.16; OAI26TSF pp. 185–191, 203, 222, 387 against the routes of 1.3 and 1.5 and the twelve items of 4.17), none shared beyond formulas, identifiers and lists of conditions that can be written one way; largest share OAI26lib, 68 file locators against about 40 of OAI26TSF and 2 of Zie95; contents compared with OAI26lib's file list and OAI26TSF §§8.3.1–8.3.3: independent (realms of §8.3.3 stand in Layer 2 before the splits of §8.3.2 in Layer 3; the order is forced by 1.3 on 1.2, 1.5 on 1.4, 2.7 on 1.5, 3.12 on 3.11, 4.15 on 3.12). Zie95 was not read.

Research link: 4.15(c) is the activation inequality that the OpenAI collection (2026) takes as data for zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Ш (OAI26TSF Assumption 8.62, Proposition 8.43, read; README Summary). Layers 1–3 are the angular calculus of its §§8.3.1–8.3.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: OAI26lib (openai/math, commit 25d68c0, read) carries capacity, the pivot, the sector sandwich, the projection and the inequality; 3.10(e) is their polyhedral form by Fourier–Motzkin elimination (Ziegler, Springer GTM 152, 1995, not read). Field: mathematics (number theory); no cited author matches CBirkbeck.

## Not verifiable

- Zie95 Lecture 1, named in the locators of 3.10 for Fourier–Motzkin elimination: settled as uncertified, not read.
- ActivationOfProjectedProducts (Part I): no text on main or in an open pull request; its cited clauses were read in its design on the board.
- ActivationOfProjectedProductsPartIV §§1.1(d), 2.8(b), 3.9, 3.13(b) and 4.17, named in the route of 4.15, in 4.17 and under Downstream consumers: found by heading in its design on the board only.
- The Tau Ceti declarations of the supplier contracts were read in their files at the pin and not elaborated (their object files are not built in this checkout).

## Source issues

- none

## For the human reviewers

- ActivationOfProjectedProducts (Part I) supplies Layers 2–4 and the statement 4.15(c), and exists only as a design on the board; its ids stand in the Dependencies paragraphs, off the `*Needs:*` lines (README line 32). Whether this pull request waits for Part I is yours to decide.
