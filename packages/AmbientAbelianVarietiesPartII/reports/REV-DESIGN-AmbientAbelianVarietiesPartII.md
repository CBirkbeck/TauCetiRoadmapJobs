<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47733#issuecomment-8118258385 -->
Review (claude) of 5f911ae

Verdict: needs_changes

**Source independence:** 19 passages compared with 2 sources (16 of OAI26lib, 3 of OAI26TSF), none shared beyond one formula with seven words around it (Θ(kx) ≅ Θ(x)^(k²), OAI26TSF line 1060); largest share OAI26lib, all six Locators lines of the layers; contents compared with OAI26lib's file list: independent (a Lean library has no table of contents; the README's two layers and six sections follow its own Needs lines, and 4.2d has no counterpart file).

**Research link:** 5.3–5.5 give the theorem of the cube, quadraticity and projective embeddings with multiplication by forms that the manuscript OAI26TSF (OpenAI, 2026; Definition 2.9 and the opening of its §2) uses toward finiteness of Ш; the README's Summary and OAI26TSF p. 22.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, read at commit 25d68c0, unrefereed), which carries CubeLaw, Standard and ReembedKit. Field: algebraic geometry of abelian varieties, passes. No cited author matches the package's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Needs lines cite AmbientAbelianVarieties and LocalDifferentsThroughEmbeddings without the section sign, so no check reads those citations, and the base roadmap they point into has no text against which they could be read

   An implementer scheduling 4.1–5.5 is told, in 106 citations of AmbientAbelianVarieties (1.1(b) to 3.10(e)) and two of LocalDifferentsThroughEmbeddings 1.1(d), that these clauses are supplied, and nothing verifies a single one of them: not now, and, in this form, not after the base roadmap lands either.

   How I know. (1) On a copy of the README I replaced `LocalDifferentsThroughEmbeddings 1.1(d)` by the nonexistent `LocalDifferentsThroughEmbeddings 9.9(d)` on the Needs line of 5.4 (line 231) and in the Dependencies of Layer 5 (line 281): the section check still reports `0 finding(s)`. With the sign, `LocalDifferentsThroughEmbeddings §1.1(d)`, the same check reads the citation against the open pull request that adds that roadmap and resolves it (`citations of roadmaps not on main read against the head of the open pull request that adds each: LocalDifferentsThroughEmbeddings`, 0 findings). So the unsigned form is not needed for that roadmap, and it hides a wrong id. (2) With the sign on one clause of the base roadmap (`AmbientAbelianVarieties §1.2(a)`), the check answers `no roadmap has that name`: AmbientAbelianVarieties is not on main, not among the open roadmap pull requests, not in the merge order, and has no README on the board (only its filed text and its triage). The design's own report says the bare form was chosen for this reason. (3) I read the cited clauses against the filed text of AmbientAbelianVarieties (board issue 42677) as the board holds it: §§1(b), 1(d), 2(a), 2(b), 3(a), 3(b), 4(b), 5(b), 5(e), 5(g), 6(a)–(d) and 7(b) state what 4.1–5.5 use. But that text has no §10(e) and never mentions a scheme 𝒳 of a projective algebraic set (the symbol does not occur in it); its addition (A1) goes only from a closed subscheme to its point set. So the three facts cited as "AmbientAbelianVarieties 3.10(e)" and "Conventions" (regular maps are the morphisms 𝒳 → 𝒴 read on closed points; the scheme of X × Y is 𝒳 ×_ℂ 𝒴; an ambient abelian variety is the point set of the abelian variety 𝒳) have no provider in any text I could open. All of 4.2d(v)–(vii), the whole route of 5.3, 5.4(a), and through them 5.4(c)–(d) and the headline 5.5(d), rest on them. The design's report says a revised board issue contains §10(e); I could not read it.

   The smallest change: write these citations as the house style asks, with the sign and the roadmap's name (`AmbientAbelianVarieties §1.2(a)`, `AmbientAbelianVarieties §§1.5(b), 1.5(e) and 1.5(g)`, `LocalDifferentsThroughEmbeddings §1.1(d)`), on the six Needs lines and in the two Dependencies paragraphs; nothing else in the text changes. Tested on the instance above: the signed LocalDifferentsThroughEmbeddings citation resolves today and a wrong id is then refused. The signed citations of the base roadmap will be reported as unresolved until that roadmap has a README, which is the true state of the supply; they resolve, 3.10(e) included, once the base design exists with its §10(e). If the base design is made without that clause, the three facts move down into this roadmap as a section of their own beside 4.2d(i), which already says it belongs with 3.10(e). Whether a Part II design may be accepted ahead of its base is put to the human reviewers below.

**Summary.** The mathematics of the design is sound as far as it can be read: every statement of 4.1–5.5 that restates the collection's library was matched to its declaration, the author's own Checks on the cubic, the conic and the two-point set were recomputed and hold, and every cited section of a roadmap on main states what is used. One finding blocks: the sections of the base roadmap AmbientAbelianVarieties (and of LocalDifferentsThroughEmbeddings) are cited in a form no check reads, while the base roadmap has no text on main, in an open pull request or on the board, and the clause on which every scheme statement rests (its 3.10(e)) is absent from the only copy of its filed text the board holds. There are one small correction and one format note, neither blocking.

## C01 — The Check "Fullness in the converse" of 4.2 concludes s = 0 from one coordinate, which gives only s([1 : 0]) = 0

In the second Check of 4.2 (line 118) a presentation s of the identity of degree 0 on X = {[1 : 0], [0 : 1]} is said to need "s·coord_0 = s([1 : 0])·coord_0 constant, so s = 0". The function s·coord_0 takes the values s([1 : 0]) and 0, so its constancy gives s([1 : 0]) = 0 and says nothing of s([0 : 1]); the same argument for s·coord_1, with values 0 and s([0 : 1]), gives the other half. The conclusion and the Check are true; add the second coordinate.

## N01 — Three sentences speak of "the filed text", which a reader of the roadmap does not have

Conventions ("with the clause letters as filed", line 35), the route of 4.2d(iii) ("as the filed text argues", line 145) and the Locators of 4.2d ("the filed text argues it in its routes of §§1–2", line 153). Say "the family's numbering" and give the second description of 4.2d(iii) as this roadmap's own.

## Questions for the author

- Does the revised filing of AmbientAbelianVarieties state, in §10(e), all three facts that 4.2d, 5.3 and 5.4(a) use (regular maps are exactly the ℂ-morphisms of the reduced schemes; the scheme of the Segre product is the fibre product; 𝒳 is an abelian variety when X is an ambient abelian variety, which needs smoothness of a reduced group scheme of finite type over ℂ)? I could not open it; the board's copy has none of them.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1(a) patching | source hypothesis against the README's | OAI26lib Line/Core.lean line 179: t x y ≠ 0 eventually near x; t x / t y regular at y eventually near x; conclusion: t x regular for L at x | same quantifiers as the README | none |
| 4.1(b) product of nonzero sections | X = {[1 : 0], [0 : 1]} | indicators e_a, e_b: g = coord_0 gives g·e_a = coord_0, a form of degree 1, so both are sections of 1; e_a·e_b = 0 | fails for reducible X, as the Check says; irreducibility is in the statement | none |
| 4.1(c) and the Check on E | cubic y²z = x³ + z³, order (X, Y, Z) | points with X = 0: z = 0 or y² = z², so O, (0, 1, 1), (0, 1, −1); coord(−x) = ε·(X, −Y, Z) with ε = 1 on (1, y, z) and ε = −1 on (0, 1, z) ↦ (0, 1, −z); frame of N = O(1)/[−1]*O(1): 1 = ε near X-led points, coord_Y/(coord_Y∘[−1]) = −1 or 1 = −ε near O; −ε/frame = −1, resp. 1 | −ε is a trivialising section, 1 at O and −1 at (2, 3, 1) (9 = 8 + 1 on E); N ≠ 1 | none |
| 4.2(a) not full | X = {[1 : 0], [0 : 1]}, d = 0 | dim Γ(1) = 2, dim forms_0 = 1 | not full; agrees with the base's Check of saturation in degree 0 | none |
| 4.2(b) presentation, converse | identity of the two-point set, d = 0 | sections of O(1)⁰/id*O(1) = all functions (dim 2); presentations: s·coord_0 = (s(a), 0) and s·coord_1 = (0, s(b)) constant force s = 0 | converse fails without fullness | C01 |
| 4.2(b) conic, convention of pullback | φ[u₀ : u₁] = [u₀² : u₀u₁ : u₁²] | coord φ[1 : t] = (1, t, t²), coord φ[0 : 1] = (0, 0, 1); s = 1: (x₀², x₀x₁, x₁²) ✓; degree 1: (a + bt)t² = c + dt forces a = b = c = d = 0; coord_0 in degree 3: (x₀³, x₀²x₁, x₀x₁²), 0 at [0 : 1] ✓ | φ*O(1) = O(1)², contravariant | none |
| 4.2(b) φ* for non-regular φ | definition of pull | OAI26lib Line/Pull.lean line 46: an epsilon choice of a homomorphism with the pullback property; exists only for regular f (line 33) | "a choice with no further property" is accurate | none |
| 4.2d(ii) bases needed | E, L = 1 and N | under f ↦ f/(−ε) the bases of N become 1/(−ε(x)) = −1 at X-led points, 1 at Y-led points; automorphisms of O on proper integral E are constants | no constant carries (−1, 1) to (1, 1): 1 ≠ N as pairs | none |
| 4.2d(iii) second description | H¹ sequence | F* is flasque (a nowhere-zero function on an open extends by 1), so H¹(F*) = 0 and coker(Γ(F*) → Γ(F*/O*)) = H¹(O*); image of u is the bundle with global frame u | equals Pic(X) of 4.1(c) | none |
| 4.2d(iv) fullness | two-point set; nodal plane cubic as wrong model "full = normal" | H⁰(O_𝒳) = ℂ² against constants ℂ; a plane cubic is a complete intersection, so sections of O(d) are restrictions, yet it is not normal | full ≠ normal, as the table of words says | none |
| 5.3(1) route | hypotheses of the cited sections | universal functions needs proper, flat, finitely presented, geometrically reduced and connected fibres; representability needs universal functions; separatedness needs integral geometric fibres; 4.2d(vii) gives all | T closed; closed points of T = set of (1) by the kernel sequence with Pic(Spec ℂ) = 0 | none |
| 5.3(2) seesaw | X = {a, b}, Y = ℙ¹, frames 1 on {a} × Y and coord_lead(y) on {b} × Y | every L_y on a two-point set: class 1; L^a = 1; L^b = O(1), class a generator of ℤ | conclusion fails for reducible X; statement asks X irreducible; Y = ∅ gives the trivial group | none |
| 5.3(3) cube | ℙ¹ × ℙ¹ × ℙ¹, pr₁*O(1) | face x = x₀: constant map, class 1; face y = y₀: pr₁*O(1) on ℙ¹ × ℙ¹, restricts to O(1) | one face is not enough; cited theorem needs U, V proper geometrically integral with rational points, W connected: met | none |
| 5.4(a) | n = 0, −1, 2; y = x | n = 0: constant map, class 1 = cls^0; n = −1: the hypothesis; y = x: cls((2x)*L)·1 = cls(x*L)⁴; source exponent natAbs(n)² (OAI26lib Line/Quadratic.lean line 57) | consistent; exponent n in place of n² fails at n = −1 | none |
| 5.4(b) validity laws | ℙ⁰; E with n = −1; m = n = 1; m = n = −1 | ℙ⁰: ν = π = 1, M = x₀^(n²), A = w₀₀²; ν_0·coord_lead(0)(0) constant ⇒ ν_0 = 1; ν_1 = ν_1² ⇒ ν_1 = 1; E: ν_(−1) = −ε, −ε·ε·(X, −Y, Z) = (−X, Y, −Z); ν_1 = ε(−x)ε(x) = 1; π(0, y) = −1 at X-led y, π(y, 0) = 1 | fields match OAI26lib Line/Standard.lean lines 36–62; π not symmetric; wrong model "ν_n regular" excluded at O | none |
| 5.4(c) line-bundle identities | restrictions of Q; N_(mn); parallelogram | y = 0: H²/(H·H) = 1; x = 0: H²/(H·[−1]*H) = N_(−1); diagonal: H⁴/[2]*H = N_2; [n]*N_m·N_n^(m²) = H^(m²n²)/[mn]*H; both sides of the last identity (ab)^(2n²)/(σδ) | all five agree | none |
| 5.5(a) | E (negation does not permute coordinates); ℙ⁰ | coord_Y(−x) = −ε·coord_Y; −ε·coord_Y² ∈ forms_1(E′); were it in forms_2(E), −ε would be regular at O with closed level set {−1} dense near O, but −ε(O) = 1 | forms_1(E′) ≠ forms_2(E): the hypothesis is needed | none |
| 5.5(b) | permutation used both ways | coord_j∘[−1] = coord_k gives coord_j = coord_k∘[−1] ∈ Γ([−1]*O(1)) | every coordinate is a section of [−1]*O(1): equality of line bundles | none |
| 5.5(c)–(d) | source | OAI26lib Line/ReembedProof.lean line 218: hypothesis "full and symmetric class ⇒ Standard" for every X; Finiteness.lean lines 35, 39: cubeLaw a local instance, reembedKit applied to standard | as the README says | none |
| planned addition to HeightsRationalPointsAndObstructions | n = 0, 1, 2; bidegree | n = 0: constants s_k(0); n = 1: s_k; n = 2: §0.25; Sym²(V ⊗ V) → Sym²V ⊗ Sym²V onto, so bidegree (2, 2) = degree 2 in Segre coordinates | consistent; rigidified isomorphisms differ by a constant equal to 1 at 0 | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.3 | JacobianChallenge §E.1 | yes, main | yes | U, V proper geometrically integral with rational points, W connected |
| 5.3 | AbelianSchemesAndArithmeticModuli §A1.4 | yes, main | yes | relativeSeesaw, reduced locally Noetherian base with a section |
| 5.3 | ComplexComparisonPartII §§C3.2d.2–C3.2d.3 | yes, main | yes | representability under universal functions; separated when geometric fibres are integral |
| 5.3 | AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1 | yes, main | yes | universal_functions stands inside §7.2; relativePicardKernel inside §7.6.1 |
| 5.4 | AbelianSchemesAndArithmeticModuli §§A0.1 and A1.5 | yes, main | yes | field adapter; [n]^*L ≅ L^(n²) and the sum–difference pullback for symmetric rigidified L |
| 5.4 | LocalDifferentsThroughEmbeddings 1.1(d) | yes, open pull request | yes | cited without the sign (R01) |
| 4.2d | SchemeAndStackFoundations §2.11 | yes, main | yes | hilbert90, Zariski H¹ included |
| 5.4 (comparison) | HeightsRationalPointsAndObstructions §§0.25, 5.9d | yes, main | yes | Layer 0 ends at §0.35; the planned section goes after it |
| 4.1–5.5 | AmbientAbelianVarieties 1.1(b)–2.7(b) | no README anywhere | in its filed text, yes | R01 |
| 4.2d, 5.3, 5.4 | AmbientAbelianVarieties 3.10(e), Conventions (scheme 𝒳) | no | not in the board's copy of its filed text | R01 |

## Verified sound

- **Sources, sampled targets (all six sections).** Read at commit 25d68c0 through the sources service, 17 files of OAI26lib: Line/Core, Sections, Basic, Full, Saturation, Pull, Product, CubeLaw, Cube, Quadratic, Bilinear, Standard, StandardLine, StandardProof, Reembed, ReembedProof and Finiteness. All 104 declaration names on the Locators lines of 4.1, 4.2, 5.3, 5.4 and 5.5 occur in these files, and the statements the README's clauses rest on were read in full and say what the README says (among them Line.exists_line, Line.ext, Line.Unit.map_iff, Line.exists_unit, eq_hyper, regAt_hyper_pow, Full.presents_iff, Line.comp_mem_iff, prod_hyper, pull_sub_hyper, CubeLaw with its three fields, cubeLaw with no class argument, cls_parallelogram, cls_zsmul, LawData.Valid field by field, standard, symmetric, NegPerm, nextAV_forms, reembed_negPerm, reembedKit). The Locators of 4.2d point to the module documentation of Line/Core.lean, which says what the README reports. OAI26TSF: Lemma 1.3 on printed p. 3, the projectively normal embeddings on p. 17, Definition 2.9 and the paragraph on the theorem of the cube on p. 22 (running heads read).
- **Library names at the pins.** All 21 backticked Tau Ceti and Mathlib names open where the README places them: `TauCeti.AlgebraicGeometry.InvertibleSheaf` (AlgebraicGeometry/LineBundle/Basic.lean), `TauCeti.AlgebraicGeometry.SheafOfModules.isInvertible_iff_exists_isOpenCover` (same file), `TauCeti.AlgebraicGeometry.LineBundleClass` and `.mk_eq_one_iff` (LineBundle/Class.lean), `.pullback` and `.pullback_mk` (LineBundle/Functoriality.lean), `AlgebraicGeometry.Proj.twistingSheaf` (ProjectiveSpectrum/TwistingSheaf/Basic.lean), `AlgebraicGeometry.Proj.isBasis_basicOpen_pos` (ProjectiveSpectrum/FiniteSet.lean), `AlgebraicGeometry.Proj.lineBundleClass_twistingSheaf_eq_zpow` and `TauCeti.SymmetricAlgebra.lineBundleClass_twistingSheaf_eq_zpow` (ProjectiveSpectrum/TwistingSheaf/TensorProduct.lean), `TauCeti.AlgebraicGeometry.projectiveLine.picardDegreeEquiv` (LineBundle/ProjectiveLine/Basic.lean), `TauCeti.AlgebraicGeometry.isReduced_pullback_of_perfectField` (Geometrically/Reduced.lean), `TauCeti.AlgebraicGeometry.bijOn_preimage_irreducibleComponents_of_isSepClosed` (Geometrically/Irreducible.lean), `TauCeti.AlgebraicGeometry.AbelianScheme.ofAbelianVariety` (AbelianScheme/AbelianVariety.lean), `TauCeti.AlgebraicGeometry.AbelianVariety` (AbelianVariety/Basic.lean); Mathlib `AlgebraicGeometry.basicOpen_eq_bot_iff` (AlgebraicGeometry/Properties.lean), `AlgebraicGeometry.pointEquivClosedPoint` (AlgClosed/Basic.lean), `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace` (Morphisms/FiniteType.lean), `closure_closedPoints` and `nonempty_inter_closedPoints` (Topology/JacobsonSpace.lean), `AlgebraicGeometry.GeometricallyIntegral.of_geometricallyReduced_of_geometricallyIrreducible` (Geometrically/Integral.lean).
- **Duplication.** Searched main and the open heads for forms of degree n² for multiplication and for the sum–difference map by forms: only AbelianSchemesAndArithmeticModuli §A1.5 (the isomorphisms, cited) and HeightsRationalPointsAndObstructions §§0.25 and 5.9d (cited); no roadmap states the planned section. The planned addition is general (any field, the hypotheses of §0.25), belongs to Layer 0 of a roadmap on main, which has that layer under the heading the plan names, and is listed under its supplier as a section the package adds. HeightsRationalPointsAndObstructions already takes §§A1.4–A1.5 from AbelianSchemesAndArithmeticModuli, which does not cite it back: no cycle. Tau Ceti has no line bundles on point sets; the comparison 4.2d cites its line bundles on schemes instead of restating them.
- **Overlap.** No open pull request changes this roadmap, drops an id it cites, or defines an id it cites; no roadmap was listed as close in results or headings.
  Overlap check: read TateShafarevichFiniteness, LocalDifferentsThroughEmbeddings, JacobianChallengePartII; nothing shared (TateShafarevichFiniteness declines to plan the collection's ambient model; the theorem of the cube over a field stays with JacobianChallenge and is cited).
- **Supplier order.** Dependency check:

      candidate: AmbientAbelianVarietiesPartII is not in the merge order yet; checked as if placed after LocalDifferentsThroughEmbeddings (the intake inserts it when its design is accepted)
      depcheck: 165 roadmaps, 1001 edges, 0 problem(s)

  Section check:

      sections: 0 finding(s) against 6b15a733f7ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  No UPWARD or CYCLE line. The zero of the section check covers only the signed citations (R01).
- **Completeness.** Six sections, each with a Needs line, a status and Locators; both layers end with Examples and Dependencies; the order 4.1 → 4.2 → 4.2d → 5.3 → 5.4 → 5.5 is forced by the Needs lines. All 20 Checks recomputed or read; each is true and each tells the object from a named wrong variant, C01 aside. No `Suggested.lean` at this stage; this lane does not elaborate Lean, so nothing was elaborated.
- **Headlines.** Line bundles are those of the scheme (4.2d(ii)–(v)); the cube law (5.3); standard embeddings (5.4(d)); re-embedding (5.5(d)). Each is stated in a layer with the Summary's hypotheses.
- Downstream use: every ambient abelian variety has a standard re-embedding compatible with conjugation (5.5(d), the family's headline for this part), 6 clauses: ambient abelian variety → AmbientAbelianVarieties 2.6(a); standard → 5.4(b); additive bijection regular with regular inverse → AmbientAbelianVarieties Conventions and 1.2(b); stable g, act_g → AmbientAbelianVarieties 2.6(a); AutC → LocalDifferentsThroughEmbeddings Conventions; existence → 5.5(b), 5.4(c), 5.3. The first, third and fourth providers are in a roadmap with no README (R01).
- Downstream use: law data on a standard variety (5.4(b), used by Parts III–V and by the roadmaps on arcs, small sections and torsor points), 5 clauses: ν_n, π, M_(n,i), A_(i,j) and validity → 5.4(b); full → 4.2(a); Segre coordinates → AmbientAbelianVarieties 1.3(a); definition over F, rational points → AmbientAbelianVarieties 2.6(a); F ∈ Amb → LocalDifferentsThroughEmbeddings Conventions.
- Downstream use: the cube law (5.3, used by Parts III–V), 4 clauses: line bundle, cls → 4.1; pullback along slices → 4.2(b); Segre product, irreducible → AmbientAbelianVarieties 1.3(a), 1.5(e); the three properties → the cited scheme theorems through 4.2d, whose clauses (v)–(vii) need AmbientAbelianVarieties 3.10(e) (R01).
- Source independence: 19 passages compared with 2 sources (16 of OAI26lib, 3 of OAI26TSF), none shared beyond one formula with seven words around it (Θ(kx) ≅ Θ(x)^(k²), OAI26TSF line 1060); largest share OAI26lib, all six Locators lines of the layers; contents compared with OAI26lib's file list: independent (a Lean library has no table of contents; the README's two layers and six sections follow its own Needs lines, and 4.2d has no counterpart file).
- Research link: 5.3–5.5 give the theorem of the cube, quadraticity and projective embeddings with multiplication by forms that the manuscript OAI26TSF (OpenAI, 2026; Definition 2.9 and the opening of its §2) uses toward finiteness of Ш; the README's Summary and OAI26TSF p. 22.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, read at commit 25d68c0, unrefereed), which carries CubeLaw, Standard and ReembedKit. Field: algebraic geometry of abelian varieties, passes. No cited author matches the package's author.
- Filed text: 6 sections compared (§§1–6 of board issue 42678, with its scope, notation, "Why it matters" and sources paragraphs); departures: none. §§1–5 are carried as 4.1, 4.2, 5.3, 5.4, 5.5 with the statuses as filed; the scheme sentences of §§1–2 are carried at their places and proved in 4.2d; the addition (A2) is carried as the planned section of HeightsRationalPointsAndObstructions Layer 0 with the filed statement; §6 is the comparison after Layer 5, with printed pages in place of lines.

## Beyond the filed text

4.2d as a section with clauses (i)–(vii); 5.4(d) and 5.5(d), the closed forms; the citations of AlgebraicModuliForArithmeticGeometry §§7.2 and 7.6.1 and of AbelianSchemesAndArithmeticModuli §A0.1 in the routes of 5.3 and 5.4(a); fifteen Checks beyond the five filed ones; the tables of numbering and of words. Each was reviewed above and is true as far as R01 allows it to be read.

## Not verifiable

- AmbientAbelianVarieties has no README on main, in an open pull request or on the board, so none of the 106 citations of it could be resolved against a roadmap; they were read against its filed text (board issue 42677) as the board holds it, which lacks §10(e) and the scheme 𝒳.
- The revised text of board issue 42677, which the design's report says contains §10(e): not readable from this lane.
- The consumers named under Downstream consumers are board targets without READMEs; their use of this part was not checked.
- The collection's Lean was read as text and not built; the files read contain no `sorry`.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope of acceptance: this Part II design was reviewed before its base, AmbientAbelianVarieties, has a design; the base is in no merge order. Decide whether Part II waits for it (R01).
- The board's copy of the filed text of AmbientAbelianVarieties (board issue 42677) has no §10(e) and no scheme 𝒳; the design's report says the issue was revised. The base design needs the revised text.
- Licence: the cited library files (openai/math, Apache-2.0 at the repository level) carry no copyright line; the manifest records them as author-page, certified.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5f911aee46ac36cc4728210f4f2577b79bb0b672", "job": "REV-DESIGN-AmbientAbelianVarietiesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
