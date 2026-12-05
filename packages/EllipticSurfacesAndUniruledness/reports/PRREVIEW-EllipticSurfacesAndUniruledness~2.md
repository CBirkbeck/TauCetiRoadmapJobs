# Review of EllipticSurfacesAndUniruledness (pull request #3789 at 5f5f31b)

**Verdict:** needs changes

**Summary.** The stated theorems hold on every instance tried: the invariants, the birational-invariance and non-uniruledness statements, generic-point rigidity, the Jacobian elliptic surface invariants, Ogg's count, the bound deg j ≤ 12χ and the j-degree headline. `Suggested.lean` elaborates with only `sorry` warnings. Three findings block acceptance. First, this roadmap and GenusOneCurvesAndJacobians each cite the other as a supplier, so neither can merge first. Second, the rigidity proof of §2.4 takes the curve T′ it needs from a Bertini statement that SchemeAndStackFoundations §4.13 does not make. Third, §3.3 says to generalize the ℙ¹ construction of the Weierstrass model step by step, but the splitting step depends on H¹ groups that are nonzero over higher-genus bases. There are also seven small corrections and three format notes. For the humans: the README names no published result that uses the j-degree criterion, and the most-cited source (Hartshorne) could not be read.

## R01 (P1) — This roadmap and GenusOneCurvesAndJacobians cite each other as suppliers, so no merge order exists for the pair.

Neither pull request can merge first. GenusOneCurvesAndJacobians (open, at its head) consumes this roadmap's Conventions 9–10 and §§3.2–3.4, 3.7: see its Conventions 11–12, its §§6.1–6.3 *Needs:* lines and its supplier contract "From EllipticSurfacesAndUniruledness". In the other direction, this README lists GenusOneCurvesAndJacobians §§5.2–5.6, 6.3 in the *Needs:* of §4.1 (line 747), in Layer 4's Dependencies (line 781) and in a supplier contract "From GenusOneCurvesAndJacobians" (lines 917–924). The dependency check reports this as a cycle. §4.1 uses none of that material. Its proof is "Combine §3.7 … with Layers 1–2" (line 728), and its interface is just "the element j ∈ k(t) and `ratFuncMapDegree k j`" (line 735).

The fix is to remove GenusOneCurvesAndJacobians from the §4.1 *Needs:* line, from Layer 4's Dependencies and from the supplier contracts. Keep the application paragraph (lines 730–735) as a pointer, and keep the Downstream consumers entry (lines 790–795), which already gives the right direction. In the Summary (lines 41–44), the sentence about GenusOneCurvesAndJacobians should then call it a consumer. In the pull request description, #3790 should come out of the depends-on block and the "cites the GenusOneCurvesAndJacobians roadmap … for the j-map" clause should change to match.

## R02 (P2) — The rigidity proof of §2.4 takes its curve T′ from SchemeAndStackFoundations §4.13, which proves only Bertini smoothness.

§2.4 is a headline theorem, stated in `Suggested.lean` as `eq_const_of_geometricGenus_pos`. Its route needs "an integral curve T′ ⊆ T through both" t₁ and t₂ (lines 458–459), and lines 477–479 credit this choice to "§4.13 (Bertini for the choice of T′)". On main, §4.13 states `bertini_smoothness`: for a smooth X ⊆ ℙⁿ over an infinite field, a general hyperplane section is smooth. It says nothing about irreducibility, and nothing about sections through prescribed points, and here T = Spec A may be singular. An implementer of §2.4 is therefore left needing a lemma no section provides.

Bertini's irreducibility theorem is owned on main by LefschetzPencilsAndVanishingCycles §5.1, which is part of that target: for X geometrically irreducible of finite type and g : X → ℙ^r with dim g(X) > s, the preimage of the generic codimension-s linear subspace is geometrically irreducible (Jouanolou, Théorème 6.3, as that section cites it). There are two possible fixes:

- Cite LefschetzPencilsAndVanishingCycles §5.1 in place of SchemeAndStackFoundations §4.13, at line 478 and in the supplier contract at line 891. Then take T′ to be a general linear curve section of T rather than a curve through two prescribed points, and say why t ↦ C_t is not constant on it.
- Alternatively, state here, as a target with its source, the lemma that two points of an integral scheme of finite type over k lie on an integral curve.

## R03 (P2) — §3.3 says to generalize each step of the ℙ¹, d = 1 construction to an arbitrary base curve, but the splitting step relies on H¹ vanishing that fails over higher-genus bases.

The result of §3.3 is true. The route as written fails at one step, and an implementer who follows it gets stuck. Lines 575–577 send the reader to NeronModelsAndSemistableAbelianVarietiesPartII §§4.11–4.14 with "generalize each step to arbitrary C and 𝕃". The rank-three splitting of §4.12 there splits the filtration of f_*O(3O) because Ext¹(O(−2), O) = H¹(ℙ¹, O(2)) and H¹(ℙ¹, O(3)) ⊕ H¹(ℙ¹, O(1)) vanish. Its own Check states that over a higher-genus base those Ext¹ groups need not vanish.

The smallest witness is d = 0 with 𝕃 = O_C, the surface E × C over a curve of genus g ≥ 1. The groups become Ext¹(𝕃^{−2}, O) = H¹(C, O_C) ≅ k^g and H¹(C, 𝕃³) ⊕ H¹(C, 𝕃) = H¹(C, O_C)², which are nonzero. The splitting f_*O(nO) ≅ O ⊕ 𝕃^{−2} ⊕ ⋯ ⊕ 𝕃^{−n} still holds, but for another reason, in characteristic not 2 or 3:

- the part of f_*O(3O) that the involution [−1] negates is a line subbundle mapping isomorphically onto 𝕃^{−3} (this gives y and needs 2 invertible);
- the condition a₂ = 0 fixes x up to scaling (this needs 3 invertible).

So the filtration splits canonically over any C. The fix is to replace "generalize each step" for the splitting by this normalization, or by the short form of §3.2, and to keep the other three steps.

## C01 — The sentence on K3SurfacesAndSymplecticBoundedness's two-form gap misstates both the supplier and the route.

Lines 314–318 (and the Summary, lines 44–45, and Downstream consumers, lines 785–787) say that Layer 1 supplies what K3SurfacesAndSymplecticBoundedness names, "by the route stated there: factorization into point blowups for invariance". Its Part II gap `gap:ruled-surface-two-forms` names SchemeAndStackFoundations as the supplier. K3SurfacesAndSymplecticBoundedness is on main and earlier in the merge order, so it cannot take the result from here. And §1.2 proves invariance by pulling forms back and extending them across codimension two (§1.1), not by factorization into blowups.

A wording that would be right: "§§1.2–1.3 prove the statements that K3SurfacesAndSymplecticBoundedness's `gap:ruled-surface-two-forms` asks SchemeAndStackFoundations to provide, by a different route."

## C02 — HilbertModularSurfaces does not consume §1.2; it states the complex case itself.

Lines 788–789 say that HilbertModularSurfaces §5.1 uses birational invariance of the plurigenera over ℂ and that §1.2 supplies it. On main, its §5.1 states "The plurigenera and κ are birational invariants" as part of its own minimal-model API, with *Needs:* SchemeAndStackFoundations §§5.9–5.10. Being on main, it cannot consume a later roadmap.

A wording that would be right: "HilbertModularSurfaces §5.1 states the complex case for its minimal-model API; §1.2 is the characteristic-free form."

## C03 — The characteristic-p remark of §2.4 is true, but "the same proof" does not prove it.

Lines 463–464 claim that a separable spread-out map Φ forces φ to be constant, by the same proof. That proof restricts Φ to ℙ¹ × T′ and applies §2.3 there, but separability does not survive the restriction. For example, Φ(s, u, v) = (s^p + u, v) from ℙ¹ × 𝔸² to 𝔸² is separable: with a = s^p + u and b = v, k(s, u, v) = k(a, b)(s) is purely transcendental over k(a, b). Yet its restriction to any line u = αv + β has a Jacobian of rank one everywhere.

The claim does hold by another argument. A nonzero two-form pulled back along a separable Φ is pulled back from T, so dΦ kills the fibre direction. Then Φ factors through Frobenius in the fibre coordinate, and one inducts on the degree of the fibre maps. Either give that argument or drop the remark.

## C04 — §2.2 is stated in the README for integral schemes of finite type, but in `Suggested.lean` only for smooth projective surfaces.

README lines 414–415 state the general form. `isUniruled_iff_isSeparablyUniruled` (line 161) assumes `[IsSmoothProjectiveSurface k S]`. The general form can be stated: appended to a copy of the file, `(X : Scheme.{u}) [X.Over (Spec (.of k))] [IsIntegral X] [LocallyOfFiniteType (X ↘ Spec (.of k))]` with `IsUniruled k X ↔ IsSeparablyUniruled k X` elaborates against the file's own definitions. Either state that form, or say in the README that the Lean statement is the surface case.

## C05 — The *Needs:* line of §2.2 leaves ownership of generic smoothness conditional.

Lines 425–426 say the result is "built here … if the pinned library does not state it". The pinned Mathlib has only the absolute statement over a perfect field (`Scheme.Hom.dense_smoothLocus_of_perfectField`, `Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`), not relative generic smoothness. So the target is built here, and the line should say so without the condition.

## C06 — The Summary's two-form sentence omits "nonzero".

Lines 7–9 read "a regular two-form on S pulls back to a nonzero regular two-form", which fails for the zero form. It should read "a nonzero regular two-form on S pulls back to a nonzero regular two-form".

## C07 — The module docstring and the pull request description drop "in characteristic zero" from the second headline.

`Suggested.lean` (lines 41–42) says the §4.1 surface "has `p_g ≥ 2` and is not uniruled". The description says it "has χ ≥ 3 and p_g ≥ 2, so is not uniruled". README §4.1 (lines 724–726) concludes non-uniruledness only in characteristic zero, and only non-separable-uniruledness in characteristic at least five. Both places should add "in characteristic zero".

## N01 — The `Suggested.lean` header is not in the required form.

It opens with `module`, seven `public import Mathlib.…` lines and `@[expose] public section`. The required form is the single line `import Mathlib` followed by the `TauCeti.*` modules. The module docstring is titled "suggested forms" rather than "target signatures". Its list of statements that are not statable (§§3.3–3.5, §4.1) also differs from the README's (§§3.1, 3.3–3.5, 3.7 and Layer 4, lines 65–67).

## N02 — The README gives pull-request numbers and GitHub URLs for roadmaps.

These appear at lines 41–42, 478, 489, 732, 747, 781, 790–791, 796–797, 824, 886–887 and 919. Citations should name the roadmap and its section only.

## N03 — Braced superscripts and subscripts appear outside code spans.

Examples are `ω_S^{⊗n}`, `h^{1,0}`, `s^{i·d}` and `Ω¹_{S′}`, at lines 4–5, 87, 90, 121, 152 and elsewhere. They should be written in Unicode or put in code spans.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 invariants | ℙ², quartic, quintic, cubic, abelian surface | ℙ² P_n=0,q=0,χ=1; quartic p_g=C(3,3)=1,χ=2; quintic p_g=C(4,3)=4,χ=5; abelian P_n=1,q=h^{1,0}=2,χ=0 | holds | none |
| §0.2 `eulerCharStructureSheaf_eq` | ℙ², quartic K3; truncation 2 | ℙ² 1−0+0=1; K3 1−0+1=2; truncating at 2 gives 1≠2; Lean RHS is ℤ with ↑q, ↑p_g | holds | none |
| §0.3 h^{1,0}=q (char 0) | C×D | both sides g+h; char p not asserted | holds | none |
| §0.4 Künneth, products | ℙ¹×ℙ¹; E×E′; g=h=2; ℙ¹×C | (0,0,1); (p_g,q,χ)=(1,2,0); p_g=4,q=4,χ=1,P₂=3·3=9; P₂(ℙ¹×C)=h⁰(O(−4))·…=0; Stacks hypotheses qc + affine diagonal match | holds | none |
| §1.2 injectivity, invariance | Frobenius A→A^{(p)}; double sextic→ℙ² | F* kills forms (d(x^p)=0) though h^{1,0}=2; P_n(ℙ²)=0 ≤ P_n(K3)=1 | holds | none |
| §1.3 ruled vanishing | F_e; ℙ¹×E | P_n=0,q=0; ℙ¹×E q=1,P_n=0 | holds | C01 |
| §1.4 q, h²(O), χ invariance | blowup of ℙ², of K3 | (0,0,1) kept, K² 9→8; K3 χ=2, K² 0→−1, c₂ 24→25 by 12χ=K²+c₂ | holds | none |
| §2.1 `IsUniruled`, `IsSeparablyUniruled` | ℙ²; Fermat quartic char 3; empty domain | ℙ¹×ℙ¹ identity smooth dominant; Fermat uniruled, not separably (p_g=1); PartialMap domain dense at pin | determine objects | none |
| §2.2 agreement (char 0) | Frobenius char p; Lean scope | F dominant, nowhere smooth; Lean surfaces only, general form elaborates | holds | C04, C05 |
| §2.3 P_n>0 ⇒ not separably uniruled | Enriques n=2; n=0 | Enriques p_g=0, P₂=1 ⇒ excluded; P₀(ℙ²)=1 but ℙ² uniruled, so n≥1 needed | holds | none |
| §2.4 rigidity (headline) | ℙ²; Fermat char 3 via ℙ²_K line; closed x on quartic with line | each gives nonconstant φ: p_g, char 0, generic point all needed; curve-through-two-points step unowned | holds | R02, C03 |
| §3.3 Weierstrass model | (t⁴,t⁶) weight 2; x³+tx+1 at ∞; E×C, g≥1 | Δ=−16·31t¹²=−496t¹², ord 12 at 0, ∞ → (1,1) weight 0; (3,6,9) → III*/E₇; Ext¹=H¹(C,O)=k^g≠0 | statement holds, route fails | R03 |
| §3.4 invariants | (g,d)=(0,1),(0,2),(0,3),(1,1); E×ℙ¹ | (q,p_g,χ)=(0,0,1),(0,1,2),(0,2,3),(1,1,1),(1,0,0); P_n=n+1, n; 1−q+p_g=χ each row | holds | none |
| §3.5 Ogg | x³+tx+1; x³+(t¹²−1) | 1+1+1+9=12=12·1; 12·2=24=12·2 | holds | none |
| §3.6 deg j ≤ 12d | x³+tx+1; t¹²−1; Iₙ* | j=6912t³/(4t³+27), deg 3, j(∞)=1728; j=0; v(j)=3·2−(n+6)=−n | holds | none |
| §3.7 no section | bielliptic; Enriques; Jacobian | χ=0,p_g=0; χ=1,p_g=0=χ−1; T=0 gives p_g=d−1 | holds | none |
| §4.1 (headline 2) | K3 all I₁; deg j=36; isotrivial | 24≤12·2, p_g=1 so ">24" sharp; 36 ⇒ χ≥3, p_g≥χ−1≥2; deg j=0 no bound | holds (char 0 for uniruled) | R01, C07 |
| birational invariance (headline, Lean) | n=0; PartialIso of empty opens | P₀=1=1; empty excluded by `dense_source`, `dense_target` | holds | none |
| `not_isUniruled_of_geometricGenus_pos` | K3 char 0; Fermat char 3 | K3 p_g=1 not uniruled; Fermat uniruled with p_g=1, so `CharZero` needed | holds | none |
| `ratFuncMapDegree`, `natDegree_c₄_Δ_le`, `ratFuncMapDegree_j_le` | d=0; Δ=0; x³+tx+1 | constants give 0; c₄³/0=0 gives 0≤12d; max(3,3)=3≤12 | holds | none |
| Summary two-form sentence | zero form | 0 pulls back to 0 | slip | C06 |

- Downstream use: `not_isSeparablyUniruled_of_plurigenus_pos`, 5 clauses: smooth projective surface → `IsSmoothProjectiveSurface` (§0.1); P_n, n ≥ 1 → `plurigenus` (§0.1); separably uniruled → `IsSeparablyUniruled` (§2.1); ℙ¹ × C normal form → §2.1, AlgebraicCurves Layer 12; P_n(ℙ¹ × C) = 0 and injectivity → §§0.4, 1.1–1.2, SchemeAndStackFoundations §§0.6, 2.6, 3.3.
- Downstream use: `eq_const_of_geometricGenus_pos`, 7 clauses: K ⊇ k → `Algebra k K`; x over the generic point → `genericPoint`; φ over k → `projectiveLine K` with structure maps; t₀ → section of `projectiveLine K ↘ Spec K`; spreading out → SchemeAndStackFoundations §0.9; curve T′ through two points → no provider (R02); non-uniruledness → §§2.2–2.3.
- Downstream use: §4.1 (deg j > 24 ⇒ χ ≥ 3, p_g ≥ 2), 8 clauses: char ∉ {2, 3} → Convention 1; relatively minimal elliptic fibration → NeronModelsAndSemistableAbelianVarietiesPartII §2.1; functional j → Convention 10, NeronModelsAndSemistableAbelianVarietiesPartII §4.17; deg j → `ratFuncMapDegree`; χ, p_g → `eulerCharStructureSheaf`, `geometricGenus`; deg j ≤ 12χ → §§3.6–3.7, K3SurfacesAndSymplecticBoundedness §6.0b; p_g ≥ χ − 1 → §3.7, NeronModelsAndSemistableAbelianVarietiesPartII §§4.1–4.2; Lean → not statable (no genus-one fibration carrier at the pins), named in the module docstring.
- Source locators checked against the text: 3. Stacks 0BED is Varieties Lemma 29.1 (33.29.1); 0C5R and 0C5S are Resolution of Surfaces Lemmas 17.1 and 17.2 (54.17.1–2).
- Library declarations opened at the pins: about 20.
  - Mathlib: `PartialIso`, `PartialIso.IsOver`, `Birational` (Birational/Birational.lean); `PartialMap` (Birational/RationalMap.lean); `RationalMap.IsDominant` (Birational/Dominant.lean); `comp` (Birational/Composition.lean); `Smooth`, `SmoothOfRelativeDimension`, `smoothLocus`, `dense_smoothLocus_of_perfectField` (Morphisms/Smooth.lean); `Etale`, `GeometricallyIntegral`, `IsMinimal`, `minimal`.
  - Tau Ceti: `Scheme.Modules.Cohomology`, `eulerCharBelow`, `Scheme.genus`, `finrank_cohomology_zero_trivial_eq_one_of_surjective`, `cohomologyBaseChangeLinearEquiv`, `FiniteLocallyFreeSheaf.det`, `FiniteLocallyFreeSheaf.relativeDifferentials`, `relativeDifferentialsRestrictIso`, `projectiveLine`, `IsProjectiveOver`, `functionFieldMap`, `InvertibleSheaf.dual`.
- Cross-roadmap citations resolved: about 45.
  - NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 2.3, 2.5, 4.0–4.2, 4.4, 4.10–4.17, 6.1 (Castelnuovo–Zariski is inside §6.1).
  - K3SurfacesAndSymplecticBoundedness §6.0b and its Part II gap.
  - SchemeAndStackFoundations on main: §§0.6, 0.9, 2.2, 2.6, 2.20 (three declarations), 3.3, 4.13, 5.9–5.10. At its open revision: §0.9b (two declarations).
  - EllipticCurves Layer 4; K3Surfaces §0.1; EnriquesSurfaces Conventions; ComplexComparisonPartII §C1.9; ComplexKahlerGeometry K6.0, K6.1, K7.2; AlgebraicCurves Layer 12; AlgebraicModuliForArithmeticGeometry §1.1.
  - GenusOneCurvesAndJacobians at its head; HilbertModularSurfaces §5.1; LefschetzPencilsAndVanishingCycles §5.1.
- Dependency check output (only the cycle; no UPWARD line):
  `CYCLE among: EllipticSurfacesAndUniruledness, GenusOneCurvesAndJacobians` / `CYCLE through open pull requests: EllipticSurfacesAndUniruledness (#3789) cites GenusOneCurvesAndJacobians; GenusOneCurvesAndJacobians (#3790) cites EllipticSurfacesAndUniruledness (no merge order exists while all of these stand)` / `depcheck: 51 roadmaps, 229 edges, 2 problem(s)`.
- Automatic checks: the cycle is real (R01). The import form, the pull-request numbers and the braced TeX are real form issues (N01–N03). None was set aside.
- Elaboration:
  - `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and nothing else.
  - `#check @name` on all 23 declarations shows every needed binder present.
  - The one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `aesop`, `omega`) closes none of the 11 theorems.
  - The general §2.2 statement elaborates.
- Overlap check: read GenusOneCurvesAndJacobians, K3SurfacesAndSymplecticBoundedness, AlgebraicModuliForArithmeticGeometryPartII, HilbertModularSurfaces, SchemeAndStackFoundations, K3Surfaces and DynamicalDegreesOfRationalMaps. Shared objects and their owners:
  - Weierstrass data on ℙ¹, `ratFuncMapDegree` and Jacobian elliptic surfaces: owned here; GenusOneCurvesAndJacobians consumes them (R01).
  - Birational invariance of plurigenera: HilbertModularSurfaces §5.1 states the complex case, this roadmap the characteristic-free form (C02).
  - Two-form invariance and vanishing on ruled surfaces: requested of SchemeAndStackFoundations by K3SurfacesAndSymplecticBoundedness, stated here, not yet in SchemeAndStackFoundations (C01).
  - χ(O_X) = χ(O_J): owned by K3SurfacesAndSymplecticBoundedness §6.0b, cited here.
  - Bertini irreducibility: owned by LefschetzPencilsAndVanishingCycles §5.1 (R02).
  - Nothing else is shared. §0.9b exists only in the open SchemeAndStackFoundations revision, which the description names as a dependency.
- Source independence: 3 passages compared with 1 source (Stacks: §0.4 against 0BED; the factorization reference and §1.4 against 0C5R, 0C5S), none shared beyond forced formulas. The largest share is Hartshorne, 4 of 11 body locators. Contents were compared with Hartshorne's public table of contents (I–V; V.1–V.6): independent. Miranda, Kollár and Silverman could not be read, so the five further prose comparisons could not be made.
- Research link: Layers 0–2 are the characteristic-free birational invariants and uniruledness criteria of surface classification (Bombieri–Mumford 1977; Kollár 1996, Chapter IV; Shioda 1974). Layers 3–4 are Jacobian elliptic surface theory (Miranda 1989; Schütt–Shioda 2019, Chapter 5). README References only; no published use of the §4.1 criterion is named.

## Not verifiable

- Hartshorne, *Algebraic Geometry*, Theorem II.8.19, Corollary III.10.7, Lemma V.5.1, §V.1: Springer GTM 52; no legal open copy.
- Kollár, *Rational Curves on Algebraic Varieties*, Definition IV.1.1, §IV.1, Proposition IV.1.3 (the last cited in `Suggested.lean`): Springer Ergebnisse 32; no legal open copy.
- Silverman, *Advanced Topics*, §IV.9 and Table 4.1 (§3.5): Springer GTM 151; no legal open copy.
- Miranda, *The Basic Theory of Elliptic Surfaces*, Lectures II–IV (§§3.1, 3.3, 3.6): the fetch from the author's page did not complete in this session.
- Bombieri–Mumford §1 Theorem 2; Beauville; Zariski 1958; Shioda 1974; Schütt–Shioda: not in the sample and not opened.

## Source issues

- none

## For the human reviewers

- Scope: the README names no published result that uses the deg j > 24 criterion of §4.1. Its stated application is the GenusOneCurvesAndJacobians roadmap, itself an open pull request (README lines 730–735).
- Not tested: the source with the largest share of locators (Hartshorne, GTM 52) is a paywalled book. Wording was not compared with it, and the arrangement was compared only with its public table of contents. Miranda, Kollár and Silverman were not read either.
