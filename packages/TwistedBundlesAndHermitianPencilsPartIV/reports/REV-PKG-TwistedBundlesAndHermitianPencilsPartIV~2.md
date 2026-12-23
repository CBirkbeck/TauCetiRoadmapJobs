<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43507#issuecomment-7981641802 -->
Review (claude) of c86b6bd

Verdict: accepted

**Source independence:** 22 passages compared with 2 sources (the fifteen sampled targets; the docstrings beside the dilation laws, fit modules, the regularity bound, sampling, the common-rank class and the hits of a carrier in OAI26lib; Definitions 3.2–3.3 of OAI26TCD beside 0.6), none shared beyond what the mathematics forces; largest share OAI26lib, named on 45 of 46 Locator lines; contents compared with the folder layout of OAI26lib and the section list of OAI26TCD: independent (each layer draws on several folders, and the order of the layers is forced by the needs of 5.3, 6.2, 9.4 and 12.2).

**Research link:** The compression statement 12.1 is an input of the exclusion statement in OpenAI's 2026 formal proof (OAI26lib, Assembly/TateSurface.lean; manuscript OAI26TCD) of the Tate conjecture for divisors on surfaces over finite fields; 7.5 rests on the Brauer comparison of Gabber and de Jong. Rests on the README and on OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for the four headlines, which OAI26lib (openai/math, unrefereed) carries: Gerbes/AbsClass.lean, JetCompression/PanelCode.lean, GabberTheorem/Statement.lean, JetCompression/Proof.lean, all read. Field: algebraic geometry. No cited author matches the package's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round is repaired (the unit added to EtaleCohomologyFoundations now carries the free id F.9), the repaired passages hold on the instances I recomputed, and I found no false statement, missing hypothesis or unowned prerequisite in the rest. `Suggested.lean` elaborates with no message, the fifteen sampled targets agree with the formal library at their locators, and every cross-roadmap citation resolves at the head I could read. There are two small corrections and one format note, none blocking; the first matters for the port, since one supplier (RankTestsAndBlockApproximationPartII) is still a design on the board.

Source independence: 22 passages compared with 2 sources (the fifteen sampled targets; the docstrings beside the dilation laws, fit modules, the regularity bound, sampling, the common-rank class and the hits of a carrier in OAI26lib; Definitions 3.2–3.3 of OAI26TCD beside 0.6), none shared beyond what the mathematics forces; largest share OAI26lib, named on 45 of 46 Locator lines; contents compared with the folder layout of OAI26lib and the section list of OAI26TCD: independent (each layer draws on several folders, and the order of the layers is forced by the needs of 5.3, 6.2, 9.4 and 12.2).

Research link: The compression statement 12.1 is an input of the exclusion statement in OpenAI's 2026 formal proof (OAI26lib, Assembly/TateSurface.lean; manuscript OAI26TCD) of the Tate conjecture for divisors on surfaces over finite fields; 7.5 rests on the Brauer comparison of Gabber and de Jong. Rests on the README and on OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for the four headlines, which OAI26lib (openai/math, unrefereed) carries: Gerbes/AbsClass.lean, JetCompression/PanelCode.lean, GabberTheorem/Statement.lean, JetCompression/Proof.lean, all read. Field: algebraic geometry. No cited author matches the package's author.

## The first round, remark by remark

| earlier remark | state | the repaired passage |
|---|---|---|
| F01 (P2), the id F.2 of the unit added to EtaleCohomologyFoundations | repaired | the unit's heading reads "### F.9 Gerbes neutralised along a closed subscheme", its record in `additions.json` has `"id": "F.9"`, and the README cites "EtaleCohomologyFoundations §F.9" in seven places (0.6 (b), (c), route and Status; Downstream consumers; Scope and ownership; the contract). EtaleCohomologyFoundations on main writes "F.9" nowhere, its Layer EC.3 ends at F.1, and no roadmap on main or at an open head cites such a section. The open pull request that adds TwistedBundlesAndHermitianPencilsPartIII adds a unit to the same roadmap, but as §F.2.8 at the end of Layer EC.4: no collision |
| C01, the Locator of 8.2 | repaired | "Locator: OAI26lib, JetCompression/SheafCodes/Interpolate.lean (padding, J, long, short, φline, σline, route, fading, readiness, the outbound and inbound codes), with …". I read that file: `padding` = (m + B + m)·cost + 2, `jetLength` = padding·(m·(d·s + c) + 1), `long` = e·jetLength, `short` = e·padding, `route` = φline·(ℓ_φ^short)⁻¹·ℓ_φ, as 8.2 has them |
| C02, the Needs lines without a section sign | not repaired, with a reason that has since changed | see C01 below |
| C03, two ids shared with another pull request's additions | no edit asked | see C02 below |
| C04, clause (2) of the unit on Riemann–Roch along a divisor | repaired | "such that each quotient `O_(X,x_i)/(u_i^(l_i))` is of finite dimension over `k`", with a negative-control Check (ℙ¹, L = O(1), u = 0, l = 1) and the same clause in the contract under SchemeAndStackFoundations |
| N01, "the specified form" | repaired | "### 7.2 Common rank: the form of the formal library"; Conventions (vii), the Check of 12.1 and the Ownership paragraph reworded alike. The one remaining "specified" (Conventions (i), "a specified isomorphism L\|_D ≅ O_D") is the ordinary word |
| N02, three targets without a Locator | repaired | 0.7, 7.5 and 10.5 each have "Locator: no formal counterpart; derived from …"; the README has 46 Locator lines, 46 Status lines and 46 Needs lines |

Each repaired pattern was looked for in the rest of the package: no other added unit carries an id its supplier already uses as an id of its own (2.26, 2.30, 3.9 and 7.16 are the next free ids on main; but see C02); no other clause of an added unit compares with a dimension that can be infinite; no other target lacks a Locator.

## C01 — The Needs lines cite two suppliers without a section sign, and for one of them the reason given no longer holds

On the Needs lines and in the Dependencies paragraphs, the sections of TwistedBundlesAndHermitianPencilsPartIII and of RankTestsAndBlockApproximationPartII are written with the roadmap's name before each number and no sign ("TwistedBundlesAndHermitianPencilsPartIII 20.1", first at line 545; "RankTestsAndBlockApproximationPartII 3.1", first at line 786), 46 and 60 times, while every other supplier has `§`. The repair of the first round left this as it was because neither roadmap was in the tree. TwistedBundlesAndHermitianPencilsPartIII now is: an open pull request adds it. In this form the section check does not read these citations at all, so the 24 Needs citations of that roadmap pass unexamined. I ran the check on a copy with the signs put back: all of §§20.1, 20.2, 20.3, 20.4, 24.1 and 24.2 resolve at that head, with no unresolved line for that roadmap, and I read the six sections there (table below). So for TwistedBundlesAndHermitianPencilsPartIII the signs can be restored now as a pure edit, `TwistedBundlesAndHermitianPencilsPartIII §20.1`, `TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1`.

For RankTestsAndBlockApproximationPartII the same copy gives 30 unresolved lines, one for each Needs citation ("no roadmap has that name"): that roadmap is a design under review on the board, in no content pull request and not in the merge order. The ids themselves are right: I read §§2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5 of the design at the board head I have, and each states what is used here. Its signs go back when it reaches a content pull request, and no later than the port; until then a reader should know that the mechanical check says nothing about these thirty citations (see the last section).

## C02 — Two ids of the added units are taken by a supplier's own additions

The units "§2.26 Layers of modules flat along a multiple divisor" (SchemeAndStackFoundations) and "§2.30 Twisted modules on 𝔾_m-banded gerbes" (HeightsRationalPointsAndObstructions) carry the next free ids on main. At the head of the open pull request that adds RankGapsOnThickCrosses, a supplier of this roadmap that merges first, SchemeAndStackFoundations has "§2.26 Étale direct images along integral morphisms", §2.27 (Godement cochains), §2.28 and §2.29, and that roadmap's §2.7 cites "HeightsRationalPointsAndObstructions §2.30" for direct images of twisted modules; the packages of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields add a §2.26 as well. The second to merge renumbers its addition and its citations; here that is certain to be this package, with its citations of §2.26 (1.1, 8.3, Downstream consumers, Scope and the contract entry) and of §2.30 (seven, and the contract entry).

## N01 — Status lines that repeat the Locator

After the first round's repair, 10.5 says "no formal counterpart" once, in its Locator. 0.5 ("no formal counterpart" in the Locator, "no Lean counterpart" in the Status) and 0.7 ("OAI26lib proves the case 0.4" in the Locator, "the formal library proves the case 0.4" in the Status) still say it twice; one place each would do.

## Verified sound

**Elaboration.** `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean`, run from the content checkout: exit 0, no message. The file declares nothing (one module docstring, one Mathlib import that exists at the pin, an empty namespace), so there is no `sorry` warning, no `set_option`, no sorry'd data, and the one-tactic probe has nothing to run on: nothing is padding.

**Headline theorems** (from the Summary): carried classes and pair classes (0.1–0.3); the code of a good module is good (5.3 with 5.2); common rank (7.5); compression and its geometric form (12.1, 12.2). None is statable at the pins and the module docstring names each with its missing carriers. I checked the reasons again: the pinned Mathlib has `AlgebraicGeometry.Scheme.smallEtaleTopology` (Mathlib/AlgebraicGeometry/Sites/Etale.lean) and no Godement complex on it (no file of the pinned Mathlib mentions one); Tau Ceti's `TauCeti.Topology.godement` (TauCeti/Topology/Sheaves/Godement/Basic.lean) is a functor on sheaves on a topological space; Tau Ceti has gerbes and bandings on sites (TauCeti/CategoryTheory/Sites/Descent) and no twisted modules; panels, codes, paths and dilated families are in neither library, and their roadmaps are not on main. 11.1 is arithmetic of naturals on free variables and is rightly left out.

**Library names at the pins.** Every backticked name of the README is a library name (15 distinct), and no backticked name is presented as this roadmap's own. I elaborated `#check` for sixteen names in one test file (exit 0): `Submodule.le_of_le_smul_of_le_jacobson` (Mathlib/RingTheory/Nakayama.lean), `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last` (Mathlib/RingTheory/Regular/IsSMulRegular.lean), `Nat.ModEq.pow_totient`, `iterateFrobeniusEquiv`, `Nat.log`, `Nat.lt_pow_succ_log_self` (needs 1 < b), `Nat.pow_log_le_self` (needs x ≠ 0; Mathlib/Data/Nat/Log.lean), `AlgebraicGeometry.Scheme.Modules`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` (TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean), `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean), `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom` (TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean), `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso` (TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean; its second argument is a finite locally free sheaf, as 10.3(iii) uses it), `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf`, `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support` (both for vector bundles, as the unit §3.9 says), `TauCeti.Topology.godement`. Opened in the source: `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` (TauCeti/AlgebraicGeometry/LineBundle/Ample.lean), a structure whose first field is `CompactSpace X` and whose second gives affine nonvanishing loci of sections of positive powers: it is the ample invertible sheaf of the Stacks project, so a scheme with one is quasi-compact, which the route of the unit §7.16 uses; `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (TauCeti/AlgebraicGeometry/Cohomology/Basic.lean); `TauCeti.AlgebraicGeometry.InvertibleSheaf` (used as a type in TauCeti/AlgebraicGeometry/VectorBundle/FiniteLocallyFree.lean).

**Sampled locators** (15 targets; each file of OAI26lib read at commit 25d68c0, fetched from the publisher's repository through the sources service; OAI26TCD in the cached text):

| target | read | agrees |
|---|---|---|
| 0.3 | Gerbes/HasClass.lean (`HasPairClass`, `exists_hasPairClass`, `hasClass`, `killed`, `unique`, `one`, `mul`, `pow`, `zpow`, `pull`, `boundary`, `of_zero`), Gerbes/Carries.lean | existence, π, g^n = 1, uniqueness, products and powers, pullback along maps of pairs, h^*g = 1 for h with image in the boundary, and for the class 0 a twisted line T with curv T = g, T^n = 1 and h^*T = 1: the five clauses of 0.3 |
| 0.5 | no formal counterpart, as its Locator says; of the ingredients named, Gerbes/Line.lean has `tl`, `curv_tl`, `tl_iso_iff` and Gerbes/Neutral.lean `Neutral.local_frame` | the statement is checked against RankGapsOnThickCrosses §2.7 (the μ_n case, same formulas) and the unit §2.30, below |
| 1.1 | CoherentSheaves/PowFlat.lean (`IsPowFlat`: exactness of s^a then s^b for a + b = m, stalkwise), CoherentSheaves/Bound.lean (`Regular`: acyclic twists for all n ≥ b, unshifted), SurfaceFlags/Fit.lean (`Fit`), JetCompression/Good.lean (`Good`, for 0 < m) | finitely presented, χ ≤ c·r·d, regular at c, a basis of rank r at each mark; good = flat to order m and fit restriction to D |
| 2.3 | HermitianEndpoint/Spec.lean (`Samples`) | nonempty finite I, G of charge g, eventually in q with p^q ≡ 1 mod n, g′ with g′^n = 1 and G′ restricting to g and G, covering with multiplicity #I·(p^q)³. The source has no neutrality binder (the row `corrected: F11` below) |
| 2.4 | same file (`Admissible`, `Abundant`, `Available`) | n > 0 prime to p, a finite family of admissible elements, templates with limit (j + m)^A sampling each; the class: k algebraically closed, the path smooth of relative dimension 2, X and D smooth, the lines trivial on D, ∃ c A with 3 ≤ c |
| 3.2 | HermitianEndpoint/DilateSpec.lean (`TorsionFreeOver`, `DilateLaws`, `DilateVanish`) | (regular), (corner), (positive) for 0 < m < s and deg A > 0, (negative) for deg A < −m·deg Δ, each "for all large q, for every M with M\|_D ≅ E"; the class over every algebraically closed field of prime characteristic |
| 6.2 | JetCompression/EndpointCode.lean (`Strong`, `iter_code`, `Tame.strong`) | good L, support, an iterated extension of a copies of the direct image give strong of rank a·r and Iter; with the push laws a tame (c, r) module is strong of rank j·r |
| 7.2 | GabberTheorem/Statement.lean (`Gabber`) | noetherian, Krull dimension < ⊤, an ample line, a finite family with g_i^n = 1 for some n > 0: one r > 0 and a twisted bundle of index Fin r of each charge |
| 7.4 | JetCompression/Packet.lean (`Packet`, `Packet.GU`, `packet`) | n > 0 prime to the characteristic, a root datum on Spec k, sufficiency, α curve-zero: g carrying scalar·α as a pair class and a packet whose carriers have charge g^i; the proof takes the transport clause, pair classes, the common rank on the dilated family and the lattice clause in the order of the README's route |
| 8.3 | JetCompression/SheafCodes/Interpolate.lean (`Ready`, `deficit`, `interpolate`, `app`), Signal.lean | agreement of outbound with the product of the inbound codes at rank long·r through the two delivery maps; with extraction and inbound codes good of rank J·r, App at v + 1/N + 1/N |
| 8.4 | JetCompression/SheafCodes/Vanishing.lean (`φline_degree`, `σline_degree`, `fade_cost`, `ready_frob`) | both lines of degree long; deg(D⁻¹·toll·route) < −m·deg Δ; readiness of the Frobenius push for all large e, from the four dilation laws |
| 9.4 | JetCompression/Synthesis.lean (`reach`) | four supports, templates on the jet of length J, sampling along every σ_s; eventually in e with p^e ≡ 1 mod n: good of rank r·(p^e)² and App at 9/N |
| 10.3 | JetCompression/Channel.lean (`Channel`: additive, onto, kernel in t^l, σ-semilinear, monomials to P-th powers), Reify.lean (`Models`, `SectionTransition`, `Models.sectionTransition`), Output.lean (`models`, with the twist h + 6 and σ c = c^P) | (i), (iii) as stated; T = σ⁻¹ of the matrices of the operators, as the route says |
| 10.4 | JetCompression/Spec.lean (`HitsCarrier`, `Compressed`), Output.lean (`output`) | #M = r·(p^e)², E neutral with sheaf isomorphic to the push, letters framing E and App at 1/N of σ(T); compression: all h > 0, l ≥ d(h + 6), N > 0, infinitely many e, one σ and one repertoire of size ≤ (h + l + N)^A |
| 11.1 | JetCompression/Proof.lean (`Request`, `size`, `target`, `setup`, `exists_pow`, `polynomial`) | target = (2ch + 2)(1 + dhl)·9N, b = p^(log_p target + 1), N of the setup 9N; one exponent for all requests |

OAI26TCD: the page whose running head reads 19 holds Definitions 3.2 (banded gerbe), 3.3 (pointing) and 3.5; the Locator of 0.6 is right, and the printed page numbers equal the page markers there.

**Adversarial table** (the repaired passages, the sampled targets, the headlines and the added units; values computed for this round).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| unit §3.9 (2), repaired | ℙ¹, O(1), u = 0, l = 1; u a uniformiser, l = 2; l = 0 | quotient O_(ℙ¹,x), infinite-dimensional: excluded, and no nonzero linear form has zero germ; dim 2 against h⁰ = 2: not >, and no linear form vanishes twice; u⁰ = 1, quotient 0, any nonzero section serves | holds; both Checks true | none |
| unit §3.9 (1), (3) | ℙ¹, M = O, A = O(1); two lines with M = O_(L₁); M ⊗ A⁻¹ with H¹ = 0 | 1 + n; 1 + n against 1 + 2n (rank 1 at a, 0 at b: one rank is needed); H¹(image) is a quotient of H¹(M ⊗ A⁻¹) since H² of the kernel is 0 in dimension ≤ 1 | holds | none |
| unit §F.9, the id and the statement | Z = ∅; Z = X; A = 𝔾_m at a closed point of a curve | H²(X, j_!j^*A) = H²(X, A); = 0; stalk of i⁻¹𝔾_m = units of the strict henselisation, not of the residue field. Five-term sequence = the long exact sequence of 0 → j_!j^*A → A → i_*i⁻¹A → 0 with i_* exact | holds; F.9 free | none |
| 0.6 with the unit | Z = ∅; a panel with Z = D, Z′ = D_m | (b) is the absolute class −ζ_*π(x); D → D_m is a closed immersion and a homeomorphism, n invertible: (L2) of RankGapsOnThickCrosses §2.8 gives g\|_(D_m) = 1 from g^n = 1 and g\|_D = 1 | holds | none |
| 0.1 sign (headline) | ℙ¹, n = 3; n = 2; n = 1 | RankGapsOnThickCrosses §2.7, Checks: [curv S] = −1 mod n and the Kummer boundary of O(1) is [g⁻¹]; so g = ζ(c)⁻¹ with [c] = +1; the other sign gives 2 ≠ 1 mod 3; mod 2 the two agree, so the Check rightly asks n ≥ 3; for n = 1 only g = 1 carries | holds | none |
| 0.3 | Z = ∅; Z = X | subcomplex = whole complex; subcomplex 0, so only g = 1 carries, and h^*g = 1 for every h | holds | none |
| 0.5 | g = 1; Spec k ⊔ Spec k, ranks (1, 2); an automorphism ζ₃ | B𝔾_m and vector bundles; no index I has #I = 1 and 2; pullback along ζ₃ multiplies by ζ₃, the other convention by ζ₃² ≠ ζ₃ | holds | none |
| 0.7, 0.4 | Spec ℝ, n = 2; n = 1; a line with infinitely many origins | quaternion class, no generic line: silent; x = 0; not quasi-compact, outside both. TwistedBundlesAndHermitianPencils §3.1 at its head asks exactly noetherian, integral, regular local rings | holds | none |
| 1.1 | m = 0; m = 1; O_D on the double line of ℙ²; the conic panel | v = 0 must equal M: M = 0; both conditions empty; ker x = O_D ≠ 0 = x·O_D; χ(O_D) = 1 ≤ 1·1·4 and 1 > 0 | holds | none |
| 2.3, 2.4 | g\|_D ≠ 1; g^n ≠ 1; p = 2, n = 3; k = 𝔽₂(s); n = 1 | I nonempty fixes the charge, which restricts to g\|_D ≠ 1: no G′ is neutral; no g′ with g′^n = 1 restricts to g; 4 ≡ 1, 2 ≢ 1 mod 3; rank 2³·2 = 16 against 8; only g = 1 is admissible | holds | none |
| 3.2 | the constant family over C of genus ≥ 1, A = O_C, M = O | F_*O on D × C is an exterior product, and H⁰(D_m, F_*O ⊗ H^s) ⊗ H¹(C, F_*O_C) ≠ 0: (positive) fails for degree 0, as the Check says | Check true | none |
| 5.2, 5.3 (headline) | the conic panel; c < 0; genus 2 without the margin; r = 0; m = 2, B = 3 | margin 2, cost(3) = 14, cost(−5) = 2; Σ l ≤ d(s − j) − q.c ≤ (s − j − c)d − margin whatever the sign of c, and h⁰ ≥ χ(O_D) + (s − j − c)d ≥ Σ l + 1; without margin h⁰ ≥ −1 + (s − j − c)d does not exceed (s − j − c)d; zero code; corner k[x, t]/(x², t³) of dimension 6 | holds given Extract(k)(i) | none |
| 6.2, 6.3 | a = 1; λ = 2, j = 1, P = 1; r = 0 | 5.3 itself; size ≤ 2·(1·2·1) = 4; the empty copy step is trivial and the last descent uses a ≥ 1 | holds | none |
| 7.2, 7.5 (headline), unit §7.16 | empty family; Spec ℝ quaternions; a non-torsion class; degrees 2 and 3 on two pieces | r = 1; r ∈ {2, 4, …}; End(E) of rank r² would kill r·[g]; three and two copies give rank 6 on both | holds; quasi-compactness comes from the ample sheaf | none |
| unit §2.30 | O ⊕ O(2) on ℙ¹; F = ⊕ O on Spec k[t] | h⁰(End) = 2 + 3 + 0 = 5 ≠ 4; (t⁻ⁱ)_i is not in (∏ k[t])[1/t] | Checks true | none |
| unit §2.26 | n = 1; n = 2 on ℙ²; a = 0 or b = 0; s = 0 | one layer; O_D and O_D(−1); ker x^n = M and ker 1 = 0 = x^n M; no nonzerodivisor | holds, both directions of the converse traced | none |
| 7.4 | n = 1; n = 5, u = 2 | one carrier of charge 1; class becomes 2⁻¹x = 3x, not 2x | holds | none |
| 8.2, 8.3, 8.4 | κ = 0, ε = 1, deg Δ = 0; general; deg Δ < 0; r = 0 | padding = short = 2, degree −1; (2m + B)·deg Δ + 1 ≤ (2m + B)κε + 1 < (2m + B)κε + 2ε; still true; short·r·Σ_(i<m)(d(s − i) + q.c) ≤ short·r·m(ds + q.c) ≤ long·r with all terms 0. Both sequences of the codimension step have the kernel M ⊗ moving(ℓ_φ^(1−short)); (x, a_b)^(m+B−1) ⊆ (x^m, a_b^B) since i + j ≥ m + B − 1 forces i ≥ m or j ≥ B | holds | none |
| 9.4, 9.5 | the budget; J = m = A = P = 1 | 5 + 2 + 1 + 1 = 9; a = 2, ceiling 4 | holds | none |
| 10.3, 10.4, 10.5 | P = p^a; k = K(s), p = 2, e = 1; k perfect | r·p^(2e)·P² = r·p^(2(e+a)); push of rank 8r against index 4r, no E for r ≥ 1, both 0 for r = 0; over perfect k both conditions quantify over the E with V(E) ≅ the push, a push being a representative of the direct-image class (RankGapsOnThickCrossesPartII §15.1) | holds | none |
| 11.1 | d = 2, c = 0, (1, 14, 1); p = 2, 3 | target 2·29·9 = 522; 2¹⁰ = 1024, 3⁶ = 729, 729² = 531441; 2⁹ = 512 < 522 is no setup (the design asks b ≥ target); size ≥ 16 | holds | none |
| 12.1, 12.2 (headline) | n = 1; the budget; a finite field | A does not depend on n; 9/(9N) = 1/N; k is algebraically closed, hence infinite and perfect, so clause (v) and σ exist | holds given the four named statements | none |

**Downstream use.** The statements are the ones the Summary and the filed "Why it matters" name.

Downstream use: the compression statement Comp(k) (12.1), 11 clauses: k algebraically closed of characteristic p → Mathlib; panel U → RankGapsOnThickCrosses §1.2; deformation data and sufficiency → TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2; root datum z → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §§4.3, 4.4; g carrying c_D·α → 0.3; G_i of index [r] and charge g^i → RankGapsOnThickCrosses §2.3 with 7.4, 7.5; compressed through modules → 10.4; the geometric form → 10.5 with RankGapsOnThickCrossesPartII §15.2; Avail, PushGood, DilateVanish → 2.4, 3.1, 3.2; Extract(k) → Conventions (v) over RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4.

Downstream use: goodness of the code of a good module (5.3), 6 clauses: panel and marks → RankGapsOnThickCrosses §1.2; setup → RankTestsAndBlockApproximationPartII §3.1; good (c, r) → 1.1; support → 5.1, 5.2 with the unit SchemeAndStackFoundations §3.9; the code → 4.1, 4.3; good of rank r → RankTestsAndBlockApproximationPartII §3.2 through clause (i).

Downstream use: common rank (7.5), 4 clauses: ample invertible sheaf → Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`; torsion elements of Gerb(X) → RankGapsOnThickCrosses §2.2; twisted bundle of index [r] and a charge → its §2.3; existence → 0.5 with the units PurityForFlatCohomology §7.16 and HeightsRationalPointsAndObstructions §2.30.

In Lean: none of the three can be written at the pins, for the reasons the module docstring gives, which I checked above; no test statement was possible.

**Supplier order.** The dependency check: `depcheck: 89 roadmaps, 373 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (pull request 7685 at 0eaa575); RankTestsAndBlockApproximation (pull request 7661 at 1531293); RankGapsOnThickCrossesPartII (pull request 7710 at ba2c7a7)` and `sections: 0 finding(s)`. It does not read the unsigned citations (C01); on a copy with the signs restored it also reads TwistedBundlesAndHermitianPencilsPartIII (pull request 8113 at a6d41fb), resolves all of its sections, and reports the thirty of RankTestsAndBlockApproximationPartII as unresolved. The new edges of the added units run downward (PurityForFlatCohomology → HeightsRationalPointsAndObstructions → AlgebraicModuliForArithmeticGeometry; EtaleCohomologyFoundations → AlgebraicModuliForArithmeticGeometry), and AlgebraicModuliForArithmeticGeometry on main names none of the three, HeightsRationalPointsAndObstructions not PurityForFlatCohomology. No `gap:` token and no "must provide" line anywhere; each of the five planned statements of the accepted plan is a unit with a record, at the end of the layer the plan names, under the next free id of that layer on main. No machine path, pull-request number, date or HTML comment in the README, the units, the Lean file or the manifest. `metadata.toml` has `topic = "math.AG"` and `core = true`.

**Supplier citations** (the Needs items, citing another roadmap, of every section and of the added units; "open head" is the head of the open pull request that adds the roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1 and 2.2 | open head | yes | the rings C^i, strict functoriality and n-th roots of units (§2.1); Gerb(X) is the group of unit 2-cochains with coboundary 1 (§2.2) |
| 0.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | open head of RankGapsOnThickCrosses, which adds it | yes | the Godement complex computes H^q(X, F), and is strictly functorial |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | open head | yes | a root datum is an isomorphism ℤ/n → μ_n with n invertible, pulled back along morphisms |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 | open head | yes | curv = (∂L)⁻¹ (§2.2); g is a curvature exactly when [g] = 0, for every scheme (§2.7(iii)) |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | open head | yes | c₁ is the boundary of the Kummer sequence, for n invertible on X |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | open head | yes | pairs, H^i(X, j_!j^*A), π, maps of pairs |
| 0.3 | EtaleCohomologyFoundations §0.7 | main | yes |  |
| 0.3 | RankGapsOnThickCrosses §2.2 | open head | yes | Gerb(X) = cocycles |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.7 | open head | yes | §2.7(i), (ii) are for μ_n over noetherian X and are used as the model of the route; (iii) is for every scheme |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | main, with the unit of this package | yes | C02 |
| 0.5 | SchemeAndStackFoundations §2.11 | main | yes |  |
| 0.6 | RankGapsOnThickCrosses §§2.7 and 2.8 | open head | yes | (L2): g^n = 1 and f^*g = 1 force g = 1 for f integral, universally injective and surjective, n invertible |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes |  |
| 0.6 | EtaleCohomologyFoundations §F.0.4 | main | yes |  |
| 0.6 | EtaleCohomologyFoundations Layer EC.3 (its section on gerbes neutralised along a closed subscheme, which this roadmap adds) | main, with the unit of this package | yes | id F.9 free |
| 0.7 | RankGapsOnThickCrosses §§2.2 and 2.7 | open head | yes |  |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | open head | yes | noetherian, integral, regular local rings |
| 1.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes | x a nonzerodivisor, D → ℙ¹ finite flat of rank d, 2d distinct rational marks |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | main, with the unit of this package | yes | C02 |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head | yes | C01; paths and their jets X_j, with the pulled-back flag |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head | yes | C01 |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2 and 2.3 | open head | yes | flags and D (§1.1); twisted lines, their curvature and the twisted line of a line bundle with a frame (§2.2); §2.3 is used only to read a twisted line as a bundle of one-element index |
| 2.3 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head | yes |  |
| 2.3 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 2.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it (§0.34 there) | yes | clauses (a), (b), (e) as cited |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head | yes | C01 |
| 2.4 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head | yes | C01 |
| 3.1 | RankGapsOnThickCrosses §1.2 | open head | yes | x is a nonzerodivisor in every local ring of a panel |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head | yes | C01; the product path of the Checks is in its Checks |
| 3.1 | SchemeAndStackFoundations §0.29 | main | yes | the absolute Frobenius and its iterates |
| 3.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it | yes | (b) for the maps Fr_(q,m), (e) for the rank p^(2q) on a smooth surface over a perfect field |
| 3.2 | RankGapsOnThickCrosses §1.1 | open head | yes |  |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | open head | yes | C01; the constant family of the Checks is there |
| 3.2 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 3.2 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses | yes |  |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1, 3.2, 3.3 | board design | yes | C01; setups with their 2d sites, codes, morphisms of codes |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 3.3 | board design | yes | C01; the laws (m, B); extensions exact on sections and at every corner; Iter asks the laws of the extension |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | main | yes | direct images of quasi-coherent modules (§0.4); §2.6 is where the cohomology of quasi-coherent modules stands, the exact sequence of cohomology itself being the pinned library's |
| 4.3 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes | D_m is cut out by x^m, the axes a_Y = y, a_W = w, z = y + w (§1.1); the 2d marked points (§1.2) |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head | yes | C01 |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | board design | yes | C01; d(s − j) > 12P ≥ c for j < m |
| 5.2 | RankGapsOnThickCrosses §1.2 | open head | yes | D → ℙ¹ finite and flat of rank d, D integral, d distinct rational marked points on each axis; étaleness at the marks follows, the fibre of degree d holding d distinct rational points |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | board design | yes | C01; c < 2ch + 2 ≤ b ≤ P and s − j > 6P, in its route |
| 5.2 | SchemeAndStackFoundations §§2.6 and 3.3 | main | yes | finiteness of coherent cohomology over k, cited in §2.6; the degree as χ(E) − r·χ(O) (§3.3) |
| 5.2 | SchemeAndStackFoundations Layer 3 (its section on Riemann–Roch along a divisor and interpolation of germs on curves, which this roadmap adds) | main, with the unit of this package | yes | clauses (1), (2), (3) as the route uses them; in (2) the quotients are of dimension l over k, finite |
| 5.3 | RankGapsOnThickCrosses §1.2 | open head | yes | as for 5.2 |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 4.1 | board design | yes | C01; size (m, B, r); size (q, r) and layering; a layered code of size (q, r) is good of rank r |
| 5.3 | WeightedBlowUps §6.2 | main | yes | monomial ideals along regular parameters, for Y locally noetherian: with J = (X^m, T^B) the quotient is filtered with subquotients O/(x, t) = k, m·B of them |
| 5.3 | SchemeAndStackFoundations §2.6 | main | yes | as for 4.2 |
| 5.3 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | main, with the unit of this package | yes | the layers M|_D ⊗ O(−aD), a < m |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | board design | yes | C01; good of rank r |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | board design | yes | C01 |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3, 3.5, 4.3, 4.4, 6.5 | board design | yes | C01; site-injective morphisms; (dim) and (descent); products of good codes; iterated extensions; §6.5(a); of (c), the first claim for the r copies and the second, which asks I nonempty, for the a ≥ 1 copies of M |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | open head | yes | repertoires and their size; nearness with S = 0 for δ ≥ 1; the near rule |
| 7.1 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head | yes | V(A) of a neutral bundle, compatible with pull-backs (§2.3(i)); calm means neutral on every D_n (§2.8) |
| 7.1 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 7.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it | yes | (b), (e) |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.4, 24.1 | open head | yes | C01; dilated families; travels, with e ≥ 1 evaluations and deg Δ ≤ κ·e; deformation data (A, ν, S, R_S, L_•, c, κ) |
| 7.3 | RankGapsOnThickCrosses §2.3 | open head | yes | index, charge, pull-back, neutrality |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.4, 24.1, 24.2 | open head | yes | C01; an ample line bundle on the total space; the lattice and transport clauses; the rule c₁^(ζ∘u) = u⁻¹·c₁^ζ in the Checks of §24.2 |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3 and 4.4 | open head | yes |  |
| 7.5 | PurityForFlatCohomology §7.10 | main | yes | ample invertible sheaf, so quasi-compact and separated |
| 7.5 | PurityForFlatCohomology Layer 7 (its section on twisted sheaves of a common rank on gerbes with torsion classes, which this roadmap adds) | main, with the unit of this package | yes |  |
| 7.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | main, with the unit of this package | yes | C02 |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main | yes |  |
| 7.5 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1, 20.2, 20.3 | open head | yes | C01; ι_j a closed immersion cut out by (π^*t_c)^j with ι_j^*π^*δ = 1 |
| 8.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it | yes | (b): the square of V(x^(m p^e)) → V(x^m) over F is cartesian |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.3, 20.4 | open head | yes | C01; H ⊗ H_x⁻¹ ≅ π^*Δ; ι_j cut out by (π^*t_c)^j with ι_j^*π^*δ = 1; deg Δ ≤ κ·e |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | board design | yes | C01 |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4, 3.5, 4.3 | board design | yes | C01 |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | open head | yes | the near rule and the symmetry of nearness |
| 8.3 | SchemeAndStackFoundations §2.6 | main | yes |  |
| 8.3 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | main, with the unit of this package | yes | clause (restriction) |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | open head | yes | C01 |
| 8.4 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | board design | yes | C01; rank n·r |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII 20.3 | open head | yes | C01; the ι_j are compatible with the inclusions of jets and equal the fibre map on the closed fibre |
| 9.2 | RankGapsOnThickCrosses §2.3 | open head | yes | V is compatible with pull-backs |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | open head | yes | C01; ν^*F_A = F_U with the marks, ν bijective on local rings at the 2d marked points |
| 9.3 | SchemeAndStackFoundations §0.29 | main | yes | the absolute Frobenius is the identity on points |
| 9.3 | RankGapsOnThickCrosses §1.2 | open head | yes | the marks separate the marked points of an axis |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5, 6.5 | board design | yes | C01; (descent), and §6.5(a) for site-injective morphisms |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1, 3.2 | board design | yes | C01; corners, codes |
| 10.1 | RankGapsOnThickCrosses §1.2 | open head | yes | panels and their marked points |
| 10.2 | RankGapsOnThickCrosses §1.2 | open head | yes |  |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | letters on Λ_(d,h,l); the count h(h + 1)/2 is in its Checks |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | board design | yes | C01 |
| 10.3 | RankTestsAndBlockApproximation §1.1 | open head | yes |  |
| 10.3 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | frames with the twist h + 6 |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses | yes |  |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | board design | yes | C01; (frames), (dim) |
| 10.4 | RankTestsAndBlockApproximation §§1.1 and 1.3 | open head | yes |  |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | open head | yes |  |
| 10.4 | RankGapsOnThickCrosses §2.3 | open head | yes |  |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1 and 15.2 | open head | yes | hits are defined there for panels with π smooth and [k : k^p] finite, ρ_e = p^(2e) for k perfect |
| 10.5 | RankGapsOnThickCrosses §2.3 | open head | yes | every morphism V(A) → V(B) comes from a unique A → B |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | board design | yes | C01; b ≥ (2ch + 2)(1 + dhL)N |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | compressed of degree c, for calm bundles on panels with π smooth; the caution on calmness |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII 24.1, 24.2 | open head | yes | C01; sufficiency at n, with its lattice and transport clauses |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | open head | yes | curve-zero classes, over an algebraically closed field as here |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | board design | yes | C01; an extractor exists when #k ≥ 2d, so over every infinite field |
| add. SchemeAndStackFoundations §3.9 | SchemeAndStackFoundations §§2.6 and 3.3 | main | yes |  |
| add. EtaleCohomologyFoundations §F.9 | EtaleCohomologyFoundations §§0.7 and F.0.4 | main | yes |  |
| add. EtaleCohomologyFoundations §F.9 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes |  |
| add. EtaleCohomologyFoundations §F.9 | SchemeAndStackFoundations §2.11 | main | yes |  |
| add. SchemeAndStackFoundations §2.26 | SchemeAndStackFoundations §0.4 | main | yes | kernels and cokernels of quasi-coherent modules |
| add. HeightsRationalPointsAndObstructions §2.30 | HeightsRationalPointsAndObstructions §2.6a | main | yes | the μ_n case over noetherian X, with the same API names |
| add. HeightsRationalPointsAndObstructions §2.30 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes | gerbes, bandings, neutralisations, the class in H² |
| add. HeightsRationalPointsAndObstructions §2.30 | SchemeAndStackFoundations §2.22 | main | yes | Azumaya algebras, and the gerbe of local splittings with its band by 𝔾_m |
| add. PurityForFlatCohomology §7.16 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes) | main, with the unit of this package | yes | C02 |
| add. PurityForFlatCohomology §7.16 | AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20 | main | yes |  |
| add. PurityForFlatCohomology §7.16 | SchemeAndStackFoundations §2.22 | main | yes | the map from the Brauer group of Azumaya algebras to H²(X, 𝔾_m) |

The Needs lines of the sections not listed cite the same sections of the same suppliers (and WeightedBlowUps §6.2 and SchemeAndStackFoundations §0.4, both on main); the first round resolved each, and the ids resolve again at the present heads.

**Duplication.** Searched by object, on main and at the open heads: gerbes neutralised along a closed subscheme with the group H²(X, j_!j^*A); twisted modules on 𝔾_m-banded gerbes; twisted sheaves of one common rank; Riemann–Roch along a divisor with interpolation of germs; modules flat along a multiple divisor; hits and compression through modules; jet templates. No roadmap states any of them. PurityForFlatCohomology §7.10 names twisted sheaves in its route and states the Brauer comparison only; HeightsRationalPointsAndObstructions §2.6a is for μ_n over noetherian schemes; at the head of the open pull request that adds RankGapsOnThickCrosses, SchemeAndStackFoundations has divisor sequences for vector bundles (§2.28 there), which the unit §2.26 says it extends. Neither pinned library has any of the seven.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, DivisorClassesOnSurfacesOverFiniteFields; hits and compressed families → RankGapsOnThickCrossesPartII (§15.2; this roadmap owns only the variant through modules and the comparison 10.5); Gerb(X), twisted bundles, calm bundles, the μ_n bridge → RankGapsOnThickCrosses; root data, pairs, curve-zero classes → TwistedBundlesAndHermitianPencils, which places carried classes and pair classes in this part; pointed μ_n-gerbes in the manuscript's form → DivisorClassesOnSurfacesOverFiniteFields §8.1; carried classes, pair classes and everything of Layers 1–4 → this roadmap. Nothing has two owners. No open pull request changes this roadmap, and it drops no id.

**Copyright and reuse.** At the 22 places compared, no sentence of the README, of the units or of the docstring follows a docstring of the formal library or a sentence of the manuscript; lists of hypotheses coincide only where the mathematics leaves one way to write them (the four conditions of a fit module). The comparison table is the roadmap's own and nothing is taken over as it stands. The Lean file declares nothing.

**Filed text.** Compared with the filed text of board issue 40792, section by section.

| filed section | in the roadmap | result |
|---|---|---|
| Conventions | Conventions (i)–(ix) | reworded; universe 0 said to be a special case |
| §1 | 1.1, 1.2 | same |
| §2 | 2.1–2.4 | same, but §2(c): `corrected: F11` (sampling over the G′ with neutral restriction; the filed module of a non-neutral restriction is unspecified, and the source has no such binder) |
| §3 | 3.1, 3.2 | same; statuses "named statement; route in Part V; proved in the collection's Lean development" as filed |
| §4 | 4.1–4.3 | same, the node stated with germs at the sites |
| §5 | 5.1–5.3, with the units SchemeAndStackFoundations §§2.26 and 3.9 | same, but clause (2) of the filed addition: `corrected: C04` (the quotients finite-dimensional; checked: with u = 0 the filed clause compares with an infinite dimension). The filed aside on AlgebraicCurves §5.3, "not used in the route", is a remark and states nothing |
| §6 | 6.1–6.3 | reworded ("repertoire" for the filed catalogue, the name of RankTestsAndBlockApproximation §1.1) |
| §7 | 7.1–7.4, 7.2 beside the added 7.5, (b′) as 0.5, with the units HeightsRationalPointsAndObstructions §2.30 and PurityForFlatCohomology §7.16 | reworded ("calm" for the filed "pointed"; "weight one" where the filed text has "±1"); the formal library's own route for (b) is described in Scope and ownership |
| §8 | 8.1–8.4 | same |
| §9 | 9.1–9.5 | same |
| §10 | 10.1–10.4, with the added 10.5 | same, but §10(d): `corrected: F02` (hits through modules on every panel; the supplier defines hits only for calm bundles on panels with π smooth) |
| §11 | 11.1 | same |
| §12 | 12.1, 12.2 | `corrected: F02`, every panel as filed, the geometric form added; the filed fifth input, the common rank, is 7.5 |
| §13 | Scope and ownership (the table and the paragraph on DivisorClassesOnSurfacesOverFiniteFields) | same; cited: that roadmap's §§8.4 and 10.6–10.8 at its head, where the filed text has §§7 and 11 |

The filed citations of RankTestsAndBlockApproximationPartII follow that text to its present numbering (§§2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5 for the filed §§1, 3–6, 13; the filed clauses (iii) and (iv) of the extraction statement are its §§4.4 and 4.3, and the README's table of uses follows). The end goal of the filed "Why it matters" opens the Summary, in the README's words.

Filed text: 14 sections compared; departures: none

**Beyond the filed text.** Layer 0 (0.1–0.7, placed here by TwistedBundlesAndHermitianPencils), 7.5, 10.5, the geometric form of 12.1, the five units as sections of their suppliers, the Locator lines of 0.7, 7.5 and 10.5, and the Checks; each was reviewed above.

## Not verifiable

- RankTestsAndBlockApproximationPartII was read as a design on the board, at the board head I have; it is under review, so its numbering can still move, and the section check cannot read citations of it (C01).
- The routes marked T2 rest on the formal library's files; I read the statements and the proof outlines at the sampled locators and built nothing.
- Ownership against the open pull requests was checked for the roadmaps the search reaches (453 open heads and main), not beyond.

Automatic checks set aside as false positives: the four citation leads (RankTestsAndBlockApproximationPartII "in no roadmap": a design on the board; TwistedBundlesAndHermitianPencilsPartIII "in no roadmap": an open pull request adds it; EtaleCohomologyFoundations §F.9 and PurityForFlatCohomology §7.16: units this package adds); the "only an open revision defines" leads for SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30, which are this package's own units under ids that other additions also take (C02); the report that no signature could be elaborated, which comes from a file that declares nothing.

## Source issues

- none

## For the human reviewers

- RankTestsAndBlockApproximationPartII, cited on 30 Needs lines of Layers 2–4, is a board design under review, in no content pull request and absent from the merge order; its own suppliers are on main or at line 526, so inserting it creates no upward edge.
- The port must follow RankGapsOnThickCrosses: this package's SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are ids that roadmap's pull request already takes (C02).
- Licence: both sources are in the repository openai/math, whose LICENSE is Apache-2.0 with the copyright line of its appendix not filled in (the filed text, board issue 40792, says so); the manifest records them as the author's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c86b6bdb7ffa3b7e5146a9f1029834e474dd27a6", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
