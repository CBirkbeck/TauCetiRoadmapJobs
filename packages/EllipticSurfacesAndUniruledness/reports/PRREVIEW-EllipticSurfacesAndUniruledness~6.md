# Review of EllipticSurfacesAndUniruledness (pull request #3789 at 7dfb3cc)

**Verdict:** needs changes

**Summary.** Every stated theorem, formula and Check held on the instances computed, the three findings and seven small corrections of the previous review are all repaired, and `Suggested.lean` elaborates with only `sorry` warnings. Two findings remain. The bolded headline "a separably unirational smooth projective surface is rational" is statable at the pins but `Suggested.lean` stops at its intermediate step q = P_2 = 0; and the d = 1 case of §4.2 is listed as a target to prove although NeronModelsAndSemistableAbelianVarietiesPartII §6.1, on main, already owns that statement with the same proof. There are six small corrections and four format notes, none blocking. For the humans: Kollár's book (the most-cited source, with Cossec–Dolgachev–Liedtke) could not be read, and the README still names no published use of the j-degree criterion.

## R01 (P2) — The headline "a separably unirational smooth projective surface is rational" is statable at the pins, but `Suggested.lean` states only q = P_2 = 0.

The Summary bolds this theorem (lines 23–25) and §1.5 states it as a Theorem (lines 445–448); the Scope section lists it as owned. `Suggested.lean` has `irregularity_eq_zero_and_plurigenus_two_eq_zero_of_separablyUnirational` (line 213), whose conclusion is `irregularity k S = 0 ∧ plurigenus k S 2 = 0`, and the module docstring calls this "the input to Zariski's rationality theorem" without saying the theorem itself is not statable. So the acceptance test can be passed without the rationality conclusion ever being proved.

It is statable with carriers the file already uses. Appended to a copy of the file, the following elaborates with only the `sorry` warning (same hypotheses as line 213, rationality as birationality over k to P¹ × P¹, which Convention 5 identifies with birationality to P²):

```lean
theorem probe_rational [IsAlgClosed k] [IsSmoothProjectiveSurface k S] [Smooth (S ↘ Spec (.of k))]
    (f : (Limits.pullback (projectiveLine k ↘ Spec (.of k))
      (projectiveLine k ↘ Spec (.of k))).PartialMap S)
    (hdom : IsDominant f.hom) (hsm : Smooth f.hom)
    (hf : f.hom ≫ (S ↘ Spec (.of k)) =
      f.domain.ι ≫ Limits.pullback.snd _ _ ≫ (projectiveLine k ↘ Spec (.of k))) :
    ∃ e : S.PartialIso (Limits.pullback (projectiveLine k ↘ Spec (.of k))
      (projectiveLine k ↘ Spec (.of k))),
      e.IsOver (S ↘ Spec (.of k))
        (Limits.pullback.snd _ _ ≫ (projectiveLine k ↘ Spec (.of k))) := by
  sorry
```

Add this statement (under a name of the author's choosing) beside the existing one, and name it in §1.5. The q = P_2 = 0 statement can stay as the step this roadmap contributes.

## R02 (P2) — The d = 1 case of §4.2 is a target here and also a theorem of NeronModelsAndSemistableAbelianVarietiesPartII §6.1, so the statement has two owners.

§4.2 says "prove: d = 1 implies S is rational" and then "This is the rationality of Hodge-degree-one Jacobians that NeronModelsAndSemistableAbelianVarietiesPartII §6.1 also records, with the same proof" (lines 934–938); the Scope section lists the whole trichotomy as owned here and files §6.1 under "Corollaries elsewhere" as "the case d = 1 of §4.2" (lines 1012–1013). On main, §6.1 of that roadmap states: over an algebraically closed field, a smooth projective relatively minimal Jacobian elliptic surface over P¹ with Hodge degree one is rational, proved from H¹(O) = 0, ω = O(−F), H⁰(ω²) = 0 and the Castelnuovo–Zariski criterion. Hodge degree one is d = 1 (Convention 8), so the two statements coincide, hypotheses and proof included. A roadmap on main is the earlier owner, and an implementer would otherwise prove the same theorem twice.

The smallest change: in §4.2 replace "prove … d = 1 implies S is rational: q = 0 and P_2 = 0 by §3.4, then Castelnuovo–Zariski" by a citation ("d = 1: S is rational, by NeronModelsAndSemistableAbelianVarietiesPartII §6.1"), move that item in the Scope section from "Corollaries elsewhere" to "Consumed, not restated", and narrow "the rational/K3/properly elliptic trichotomy" in "Owned here" to the d = 2 and d ≥ 3 cases and the comparison of the three. The pull request description's sentence that §6.1 is a special case of §4.2 changes with it.

## C01 — §0.4 and the description say this roadmap supplies Künneth to CrystallineCohomologyPartII, which cannot consume it.

§0.4 ends "this section supplies it" (lines 268–271) and the description says "It also supplies coherent Künneth for CrystallineCohomologyPartII and birational invariance and ruled-surface vanishing of two-forms for K3SurfacesAndSymplecticBoundedness". Both roadmaps are on main and earlier in the merge order, and their declared gaps (`gap:quasi-coherent-kunneth`, `gap:ruled-surface-two-forms`) name SchemeAndStackFoundations as the supplier, so neither takes anything from here. §1.3 already words the two-form case correctly ("prove the statements that … asks SchemeAndStackFoundations to provide, by a different route").

Use the same wording in §0.4 ("§0.4 proves the statement that CrystallineCohomologyPartII's gap asks SchemeAndStackFoundations to provide") and in the description; and since SchemeAndStackFoundations does not state Künneth on main or at either open revision, say in the Scope section that this roadmap is its owner.

## C02 — The description's trichotomy sentence omits the case d = 0.

"Jacobian elliptic surfaces over P¹ satisfy the rational/K3/properly elliptic trichotomy" fails for E × P¹: d = χ = 0, q = 1 (the README's own §3.4 Check), so it is ruled over E and is none of the three. §4.2 itself states only d = 1, d = 2, d ≥ 3. A wording that is right: "Jacobian elliptic surfaces over P¹ with χ(O) ≥ 1 are rational, K3 or properly elliptic according as χ(O) = 1, 2 or ≥ 3".

## C03 — The README gives `plurigenus_le_and_hodgeNumberZero_le_of_isDominant` a wider statement than the Lean file.

§1.2 (lines 351–352) attaches to this name "P_m(Z) ≤ P_m(X) when dim X = dim Z, and h^(p,0)(Z) ≤ h^(p,0)(X) always". The Lean theorem (line 168) assumes `IsSmoothProjectiveVariety k S n` and `IsSmoothProjectiveVariety k X n` with one `n`, so it states the Hodge-number inequality only in equal dimension; the README's own Check (P¹ × C → C) is outside it. The statement with two dimensions `n`, `n'` and conclusion `hodgeNumberZero k S p ≤ hodgeNumberZero k X p` elaborates against the file. Either state that form separately, or say in §1.2 that the Lean statement is the equal-dimensional case.

## C04 — Two declarations of `Suggested.lean` follow in one step from their neighbours.

`not_isSeparablyUniruled_of_plurigenus_pos` is the contrapositive of `plurigenus_eq_zero_of_isSeparablyUniruled`: it closes by `fun hs => by have := plurigenus_eq_zero_of_isSeparablyUniruled k S (n := n) hs hm; omega`. `not_isUniruled_of_geometricGenus_pos` closes by `exact not_isUniruled_of_plurigenus_pos k S (n := 2) le_rfl h`, since `geometricGenus` unfolds to `plurigenus _ _ 1`. As targets they ask an implementer for nothing. If they are kept as the forms consumers will call, say so in their docstrings; otherwise the README statements suffice.

## C05 — The hypothesis `1 ≤ n` of `eq_const_of_plurigenus_pos` is not needed.

For n = 0 the variety is Spec k, and both `φ` and `(ℙ¹_K ↘ Spec K) ≫ x` are morphisms ℙ¹_K → Spec k over k, hence equal; so the statement holds without `hn`. Drop it from the Lean statement and from "of dimension n ≥ 1" in §2.4, or keep it and say that it only excludes the trivial case.

## C06 — The citation for the unirationality of the Fermat quartic points at the wrong place in K3Surfaces.

The Check of §1.5 (line 472) and the supplier contract (line 1103) cite "K3Surfaces, Layer 0 summary" and "the Layer 0 statement". On main the sentence (unirational with ρ = 22 in characteristic 3) is in the Examples of Layer 0 of K3Surfaces, not in a summary or a stated target. Cite "K3Surfaces, Layer 0, Examples".

## N01 — `plurigenus_le_and_hodgeOneZero_le_of_isDominant` and `functionFieldAlgebraMap` are declared in `Suggested.lean` but named nowhere in the README.

## N02 — The module docstring's list of README-only statements (§§3.1, 3.3–3.5, 3.7 and §4.1 without a section) omits §4.2, which the README's own list (lines 83–85) includes.

## N03 — Liedtke's Theorem 4.6 is on p. 21 of arXiv:0912.4291v4, not p. 22 (References, line 1157).

## N04 — The Summary carries source locators (Hartshorne, Kollár, Zariski, Ogg, Saito); the layers already give them at the claims.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 invariants | Pⁿ; degree-m surface; abelian; degree n+2 hypersurface | P_m(Pⁿ)=0; p_g=C(m−1,3): quartic 1, quintic 4, χ=2, 5; abelian surface (1,2,0); ω≅O gives P_m=1 | holds | none |
| §0.2 Serre duality | P², quartic; Ω¹ rank 2 | 1−0+0=1; 1−0+1=2; truncation at 2 gives 1≠2; h²(Ω¹)=h⁰(Ω¹^∨⊗ω)=h⁰(Ω¹) | holds | none |
| §0.3 Hodge symmetry | C×D; abelian; p>n | g+h both sides; C(g,p) both; p>n gives 0=0; no char-p claim | holds | none |
| §0.4 Künneth, products | P¹×P¹; E×E′; g=h=2; P¹×Y | (0,0,1); (1,2,0); p_g=4,q=4,χ=1,P₂=9; h⁰(O(−2m))=0; Stacks 0BED hypotheses match | holds | C01 |
| §1.1 extension, pullback | identity; constant map; codim-2 | identity gives id; constant kills positive-degree forms; depth ≥ 2 at codim ≥ 2 | holds | none |
| §1.2 injectivity, invariance | Frobenius of A; double sextic; P¹×C→C | F* kills forms, h^(1,0)=dim A; 0 ≤ 1; h^(1,0) g ≤ g, P_1: g vs 0 across dimensions | holds | C03 |
| §1.3 vanishing on P¹-families | F_e; P¹×E; m=0 | P_n=0,q=0; q=1,P_n=0; P_0=1 so m≥1 needed | holds | none |
| §1.4 q, h²(O), χ | blowup of P², of K3 | (0,0,1) kept, K² 9→8; χ=2 kept, K² 0→−1, c₂ 24→25 | holds | none |
| §1.5 Zariski (headline) | Fermat char 3; Enriques; P¹×E; norm argument | p_g=1 unirational; (q,p_g,P₂)=(0,0,1); q=1; L^e=Nm(π*L)=O, abelian variety killed by e is a point | holds | R01, C06 |
| §2.1 definitions, family criterion | P²; constant family; dim T=n | P¹×P¹ dominant; constant family dominant, so nonconstancy needed; fibre dim 1 not in a slice | determine objects | none |
| §2.2 agreement (char 0) | Frobenius char p; restrict to smooth locus | nowhere smooth; dense open restriction stays dominant partial map | holds | none |
| §2.3 P_m=0 (headline) | Enriques m=2; hypersurface degree ≥ n+2; contrapositive | P₂=1 excluded though p_g=0; P₁≥1; contrapositive closes in one step | holds | C04 |
| §2.4 rigidity (headline) | P²; n=1; Fermat char 3; closed point; n=0 | line through x nonconstant; genus ≥1 constant; char 3 counterexample; K3 with line; n=0 both maps equal | holds | C05 |
| §3.2 Weierstrass data | x³+tx+1; t¹²−1; char 2 y²+txy=x³+t | Δ=−16(4t³+27), j=6912t³/(4t³+27), Δ′ order 9; Δ=−432(t¹²−1)²; b₂=t², b₈=t³, c₄=t⁴, Δ=t⁷, j=t⁵, Δ′=s⁵ | holds | none |
| §3.3 Weierstrass model | (t⁴,t⁶) weight 2; III*; char 3 Artin–Schreier twist | Δ=−496t¹², order 12 at 0, ∞; 7 components → E₇; E₂ extension class in H¹(C,O)≠0 | holds | none |
| §3.4 invariants | (g,d)=(0,1),(0,2),(0,3),(1,1),(0,0) | (q,p_g,χ)=(0,0,1),(0,1,2),(0,2,3),(1,1,1),(1,0,0); P_n=0,1,n+1,n; 1−q+p_g=χ each | holds | none |
| §3.5 Ogg | x³+tx+1; t¹²−1; char 2 example; y²=x³−x over ℚ₂ | 1+1+1+9=12; 12·2=24; 7+5=12; 6=5+2−1, δ=3, e=3 | holds | none |
| §3.6 deg j ≤ 12d | x³+tx+1; char 2; Iₙ*; Δ=0 in Lean | deg 3 ≤ 12; deg 5 ≤ 12; 3·2−(n+6)=−n; c₄³/0=0, degree 0 | holds | none |
| §3.7 no section | bielliptic; Enriques; Jacobian | χ=0, bound −1, p_g=0; χ=1, p_g=0=χ−1; T=0 gives d−1 | holds | none |
| §4.1 (headline 2) | m=0,1,2; K3 all I₁; Lean function-field form | deg j>12m ⇒ χ≥m+1, p_g≥χ−1≥m; 24 not >24, p_g=1; k(S)≅k(t)(E) ⇒ χ=d, p_g=d−1 | holds | none |
| §4.2 cases over P¹ | d=0,1,2,3 | E×P¹: χ=0, q=1 (outside the three); (0,0,1) rational; ω≅O, q=0; K=F | holds; d=1 owned on main | R02, C02 |
| Convention 9–11 | A=−c₄/48, B=−c₆/864; e=m−1+ε | −27/6⁴=−1/48, −54/6⁶=−1/864; e: Iₙ n, II 2, III 3, IV 4, Iₙ* n+6, IV* 8, III* 9, II* 10 | holds | none |

- Downstream use: `plurigenus_eq_zero_of_isSeparablyUniruled`, 5 clauses: smooth projective variety of dimension n → `IsSmoothProjectiveVariety` (§0.1); P_m, m ≥ 1 → `plurigenus`; separably uniruled → `IsSeparablyUniruled` (§2.1, Mathlib `Scheme.PartialMap`, `Smooth`); extension across codimension two → §1.1, SchemeAndStackFoundations §0.6; vanishing on P¹ × Y° → §0.4.
- Downstream use: separably unirational ⇒ rational (§1.5), 5 clauses: dominant separable map from P¹ × P¹ → `Scheme.PartialMap`, `projectiveLine`; P_2 = 0 → §§0.4, 1.2; q = 0 → Picard scheme (ComplexComparisonPartII §C3.2d.2) and §1.5's tangent-space and norm argument; Castelnuovo–Zariski → NeronModelsAndSemistableAbelianVarietiesPartII §6.1; rational → `Scheme.PartialIso` with `IsOver`, statable, absent from the Lean file (R01).
- Downstream use: §4.1 (deg j > 12m ⇒ χ ≥ m + 1, p_g ≥ m), 7 clauses: relatively minimal elliptic fibration → NeronModelsAndSemistableAbelianVarietiesPartII §2.1; functional j → Convention 10, §4.17 there; deg j → `ratFuncMapDegree`; deg j ≤ 12χ → §§3.5–3.7, K3SurfacesAndSymplecticBoundedness §6.0b; p_g ≥ χ − 1 → §3.7, §§4.1–4.2 there; Lean, Jacobian case → `le_eulerCharStructureSheaf_and_le_geometricGenus_of_j`; case without section → not statable, named in the module docstring.
- Earlier findings: R01 (cycle with GenusOneCurvesAndJacobians) repaired, the dependency check reports no problem and the README cites nothing of it; R02 repaired, §2.4 now goes through §2.1's family criterion with LefschetzPencilsAndVanishingCycles §5.1; R03 repaired, §3.3 no longer generalizes the rank-three splitting; C01–C07 and N01–N03 repaired.
- Source locators checked against the text: 15. Stacks 0BED (Varieties Lemma 29.1), 0559 (More on Morphisms Lemma 27.5), 0C5R, 0C5S (Resolution of Surfaces Lemmas 17.1, 17.2); Liedtke Theorems 4.6, 9.2, 9.3; Kleiman Theorems 5.4, 5.11, Proposition 5.19 with pages 37, 42, 47; Cossec–Dolgachev–Liedtke Lemma 4.4.1, Definition 4.4.2, (4.4.8), Proposition 4.4.5, (4.4.32), Corollary 4.4.10; Bombieri–Mumford §1 Theorem 2.
- Library declarations opened at the pins: Mathlib `Scheme.PartialMap`, `PartialMap.IsOver`, `Scheme.PartialIso`, `PartialIso.IsOver` (`Mathlib/AlgebraicGeometry/Birational/`), `Scheme.Hom.dense_smoothLocus_of_perfectField` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`), `WeierstrassCurve.j`; Tau Ceti `projectiveLine`, `Scheme.IsProjectiveOver`, `eulerCharBelow`, and the Künneth file `Algebra/Homology/Monoidal/Homology/Kunneth/Sequence.lean` (homological, not the scheme statement). No pinned declaration states plurigenera, a canonical sheaf, uniruledness or coherent Künneth.
- Cross-roadmap citations resolved on main: NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 2.3, 2.5, 4.0–4.2, 4.4, 4.10–4.14, 4.16, 4.17, 6.1; NeronModelsAndSemistableAbelianVarieties §§5.3a–5.3e (equal characteristic included); K3SurfacesAndSymplecticBoundedness §6.0b and its Part II gap; SchemeAndStackFoundations §§0.6, 0.9, 2.2, 2.6, 2.20, 3.3, 5.9–5.10; ComplexComparisonPartII §§C1.9, C3.2d.2; ComplexKahlerGeometry K6.0, K6.1, K7.2; LefschetzPencilsAndVanishingCycles §5.1; GenericDoublePointInterpolation §2.0; AlgebraicCurves Layer 12; AlgebraicModuliForArithmeticGeometry §1.1; EllipticCurves Layer 4; K3Surfaces §0.1; EnriquesSurfaces Conventions; HilbertModularSurfaces §§5.1–5.2; CrystallineCohomologyPartII §6.8. GenusOneCurvesAndJacobians read at its open head.
- Dependency check output: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean` gives 20 `sorry` warnings and nothing else. The elaborated types of all 36 declarations were compared with the README; no binder is lost. One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `omega`) closes none of the 20; two close from a neighbour in one step (C04).
- Overlap check: read K3Surfaces, K3SurfacesAndSymplecticBoundedness, DynamicalDegreesOfRationalMaps, GenusOneCurvesAndJacobians (LogCalabiYauPairs' files were not available and it was not read), and by object HilbertModularSurfaces, LogPluricanonicalForms, NeronModelsAndSemistableAbelianVarietiesPartII, CrystallineCohomologyPartII, SchemeAndStackFoundations (main and both open revisions). Shared objects: rationality of Hodge-degree-one Jacobian surfaces, owner NeronModelsAndSemistableAbelianVarietiesPartII §6.1 (R02); Castelnuovo–Zariski, owner the same §6.1, cited here; χ(O_X) = χ(O_J), owner K3SurfacesAndSymplecticBoundedness §6.0b, cited; coherent Künneth, requested of SchemeAndStackFoundations and stated nowhere else, owner here (C01); complex birational invariance of plurigenera, HilbertModularSurfaces §5.1, of which §1.2 is the characteristic-free form; Weierstrass data, `ratFuncMapDegree`, owner here, consumed by GenusOneCurvesAndJacobians; LogPluricanonicalForms' twisted canonical line is a different object (complex pairs with boundary).
- Source independence: 9 passages compared with 6 sources (Stacks, Liedtke, Kleiman, Cossec–Dolgachev–Liedtke, Bombieri–Mumford, and NeronModelsAndSemistableAbelianVarietiesPartII §6.1 for the reused proof), none shared beyond forced formulas; largest share Kollár and Cossec–Dolgachev–Liedtke, 7 each of about 50 locators; contents compared with Cossec–Dolgachev–Liedtke §4.4: independent; Kollár's text and table of contents could not be read.
- Research link: Layer 2 states Kollár 1996, Corollary IV.1.11; §1.5 is Zariski 1958 as proved in Liedtke 2013, Theorem 9.2; Layer 3 follows the Weierstrass-model theory of Cossec–Dolgachev–Liedtke 2024, §4.4, with Ogg 1967 and Saito 1988. Rests on the README's References and on the three texts read.

## Not verifiable

- Hartshorne, *Algebraic Geometry*, Theorem II.8.19, Exercise II.8.8, §III.10, Lemma V.5.1, Remark III.7.12.3: Springer; no legal open copy.
- Kollár, *Rational Curves on Algebraic Varieties*, Definition IV.1.1, Corollary IV.1.11, Conjecture IV.1.12: Springer; no legal open copy.
- Silverman, *Arithmetic of Elliptic Curves*, Proposition VII.5.5, and *Advanced Topics*, §IV.9, Table 4.1: Springer; the only cached copy is on a third party's page and was not used.
- Miranda, *The Basic Theory of Elliptic Surfaces*, Lemma II.4.2, Table IV.3.1: the fetch from the author's page (a scan) did not complete in this session.
- Zariski 1958 (Illinois J. Math., Project Euclid), Shioda 1974, Ogg 1967, Saito 1988, Beauville Theorem V.1: no readable legal copy; the existence of unirational nonrational surfaces in every positive characteristic was checked through Liedtke, Theorem 9.3.

## Source issues

- **Misprint** in enriques-one at Lemma 4.4.1, part 5, printed p. 394: the source says the cokernel of f_*O(nE) → f_*O((n+1)E) is the n-th tensor power of L = R¹f_*O; it should be the (n+1)-st power, as its own sequence (4.4.4) gives; affects nothing.

## For the human reviewers

- Scope: the README names no published result that uses the deg j > 24 criterion of §4.1; its stated application is GenusOneCurvesAndJacobians, an open pull request (README, §4.1, "The main application").
- Not tested: Kollár 1996, joint largest share of the locators (7 of about 50), could not be read; wording and arrangement of Layer 2 were not compared with it.
