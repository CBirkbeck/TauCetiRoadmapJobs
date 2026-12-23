# Review of TwistedBundlesAndHermitianPencilsPartIII (pull request #8113 at a6d41fb)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding (P2). The descent headline (18.1, 18.2) can be stated at the pins: the canonical exchange morphism of extension by zero can be built from Tau Ceti's adjunction and isomorphisms, with no inverse of the base-change map. So `Suggested.lean`, which states nothing, leaves out a headline it could state, and its docstring gives a reason that is false. Otherwise the checks found no errors: the sampled locators, the routes of 17.4–25.1, the Checks, the supplier citations and the three supplier additions this roadmap relies on. There are three small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The descent statement (18.1 and 18.2) can be stated at the pins, but `Suggested.lean` states nothing, and its docstring and Conventions (vii) say that no headline can be stated

As things stand, the acceptance test leaves out a headline that the pinned libraries can express, so the finished roadmap is never tested against it. The reason the file gives is also a false claim about the pins. Here is that reason, quoted: the conclusion `v = f^* u` "needs the comparison `f^{-1} j_! ≅ j'_! f'^{-1}` of extension by zero with pullback along a morphism of schemes, which the pins do not have; a few definitions on the available carriers do not supply it." What the pins lack is only the *inverse* of that comparison, and the comparison morphism itself can be built. Write V = f⁻¹(U). The exchange morphism `j_V! j_V^* ℤ/n ⟶ f^*(j_U! j_U^* ℤ/n)` is the transpose, under `AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZeroAdjunction`, of a composite of isomorphisms that Tau Ceti already has: `smallEtalePullbackConstantSheafIso`, `smallEtaleExtensionByZeroCompSmallEtalePullbackIso`, and `smallEtalePullbackSquareIso` for the square `morphismRestrict_ι`.

This morphism is an isomorphism (compare stalks), so "v = f^*u for some u" is equivalent to "exch(v) = f^*u in H²(P, f^*j_!ℤ/n) for some u". In that formulation:

- f^* is Tau Ceti's `CategoryTheory.Sheaf.H.pullback` along `smallEtalePullback`, the pullback that TwistedBundlesAndHermitianPencils Conventions (i) uses;
- π is `Sheaf.H.map` of the counit of j_! ⊣ j^*;
- vanishing on curves is a `Prop` that quantifies over k-morphisms from smooth, projective, connected curves.

Using six such definitions with real bodies (the constant sheaf, the coefficient sheaf j_!j^*ℤ/n, its H^i, the pullback, the exchange morphism, π) and the predicate, I wrote 18.2 with every hypothesis of the README. That is: P `TauCeti.AlgebraicGeometry.IsProjective`, integral and of dimension 2; ∂P the range of a closed immersion of an integral scheme of dimension 1; Q separated of finite type; f finite over k with f⁻¹(∂Q) = ∂P; an open V with `IsIso (f ∣_ V)` meeting f(∂P); n ≥ 1. It elaborates against the pinned Mathlib and Tau Ceti with `sorry` as its only warning. The exchange morphism, and the conclusion of the statement:

```lean
noncomputable def exch (f : X ⟶ Y) (U : Y.Opens) (n : ℕ) :
    relCoeff (f ⁻¹ᵁ U) n ⟶ (f.smallEtalePullback AddCommGrpCat.{u}).obj (relCoeff U n) :=
  (((f ⁻¹ᵁ U).ι.smallEtaleExtensionByZeroAdjunction AddCommGrpCat.{u}).homEquiv _ _).symm
    (((f ⁻¹ᵁ U).ι.smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).hom ≫
    ((f ∣_ U).smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).inv ≫
    ((f ∣_ U).smallEtalePullback AddCommGrpCat.{u}).map
      ((U.ι.smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).inv ≫
        ((U.ι.smallEtaleExtensionByZeroCompSmallEtalePullbackIso AddCommGrpCat.{u}).app
          ((U.ι.smallEtalePullback AddCommGrpCat.{u}).obj (zmod Y n))).inv) ≫
    (Scheme.Hom.smallEtalePullbackSquareIso f U.ι (f ∣_ U) (f ⁻¹ᵁ U).ι AddCommGrpCat.{u}
      (morphismRestrict_ι f U)).hom.app (relCoeff U n))
-- 18.2, conclusion (v : relH (f ⁻¹ᵁ UQ) n 2, hv : VanishesOnCurves p (piMap _ n 2 v)):
--   ∃ u : relH UQ n 2, pull f (relCoeff UQ n) 2 u = Sheaf.H.map (exch f UQ n) 2 v
```

The smallest fix has three parts:

- State 18.2 in `Suggested.lean` in this form. Also state 18.1, its case for k algebraic over a finite field and n ≠ 0 in k, which is the filed form.
- Correct the docstring's first bullet and the sentence of Conventions (vii) "So none of the headline theorems is statable at the pins".
- The extension statements 19.1–19.2 seem to need nothing more: the pullback along the inclusion of the fibre, and the same exchange morphism. I did not elaborate them. If they meet an obstacle, the docstring should name it.

## C01 — SchemeAndStackFoundations §5.14 is the id of two different additions

This pull request adds "Dilatations of a section by a section of a line bundle on the base" as SchemeAndStackFoundations §5.14. The open revision #6898 adds "Segre classes of cones and of closed subschemes" under the same id (its `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 9849). Whichever merges second renumbers its addition and its citations; for this roadmap, those are 21.1, 21.2, 21.4, 22.4, Conventions (iv), the supplier contracts and the scope paragraphs.

## C02 — The description says the Lean file holds definitions and theorems, and that the build warns of `sorry`; at this head it declares nothing

The description reads: "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". It also says the targeted build succeeds "with `sorry` as the only warning". At this head `Suggested.lean` opens and closes the namespace with no declaration in it, and it elaborates with no warning at all. Accurate text would be: "`Suggested.lean` declares nothing; its docstring names what each headline lacks". After R01's repair, the text should instead name the statements the file then holds.

## C03 — In the route of 22.4, step (2) gives only half of the reason r is nonconstant

Step (2) says: "Otherwise r is nonconstant, since δ = (r^*g)^N ≠ 0 near bad(δ)." That reason excludes only a constant r with image in bad(g). A constant r with image in good(g) is excluded for a different reason: (r^*g)^N would then generate near bad(δ), which would force bad(δ) = ∅. One added clause would fix this, for instance: "and if r were constant with value in good(g), δ would generate near bad(δ), so bad(δ) would be empty".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conv. (i), c₁^ζ sign and ζ-dependence | ℙ¹; n = 3, u = 2; n = 5, u = 2 | trace +1 vs −1 (differ for n ≥ 3); 2⁻¹ = 2 mod 3, 2⁻¹ = 3 mod 5, so u vs u⁻¹ differ at n = 5 | Checks true and separating | none |
| 17.2 extends at level n | n = 1; Z = X; X = S × F | all groups 0; H²(X_W, X_W) = 0 = H²(X_m, X_m); projection splits restriction | holds | none |
| 17.3 one affine fibre | ℙ² × S, Z = line, conic, ∅ | 𝔸² affine smooth; ℙ² ∖ conic affine (O(2) ample); ℙ² proper, dim 2, not affine | Checks true | none |
| 17.4 proper maps | nodal cubic normalisation; Y = Spec k, X elliptic, U = ∅ | H¹(Y) = ℤ/n → H¹(ℙ¹) = 0 onto, H²(Y) ≅ H²(ℙ¹) = ℤ/n; (ℤ/n)² not hit from 0 | g(X) ∩ U ≠ ∅ needed | none |
| 17.6 constant off a point | g_*ℤ/2 for t ↦ t² on 𝔾_m, m = 1 | stalk (ℤ/2)²; H⁰ = ℤ/2 maps diagonally | negative control valid | none |
| 18.1 (filed) vs OAI `Transport.descend` | hypothesis by hypothesis | projective, integral, dim 2; D integral dim 1; Q SFT; finite; preimage; V meeting f(∂P); n ≠ 0: identical | same statement | none |
| 18.2 descent | P = ℙ², ∂P conic, n = 2; n = 1; identity | H²(ℙ², conic; ℤ/2) ≅ ℤ/2, π(v) = h nonzero on a line ⇒ curve-zero subgroup 0; n = 1 all 0 | holds; statable | R01 |
| 19.2 extension | n = p (Legendre); U = ∅; constant family | H¹(E; ℤ/p) = ℤ/p ordinary, 0 supersingular; U = ∅ admits no cover; identity cover extends | invertibility needed; holds | none |
| 20.2 dilated family | P.X × C, δ = 1; O(−1) on ℙ¹ | H ⊗ H_x⁻¹ = O = π^*Δ; deg O(−1) = −1 excluded | Checks true | none |
| 20.3 evaluation | constant family at product path; δ(c) = 0 | ι_j: P.X × k[τ]/τ^j ≅ P.X × O_C/𝔪_c^j; ι_1^*δ = δ(c) = 0 ≠ 1 | (b) c ∈ good(δ) | none |
| 22.1 echoes | S = Y = 𝔸¹, E = {0}, {0,1}; level p in char p | ℤ/n → ℤ/n iso; ℤ/n → (ℤ/n)² diagonal, not onto for n > 1; H¹(𝔸¹; ℤ/p) ∋ [t] ≠ 0 vs 0 | Checks true | none |
| 22.2 echoes on pairs | S = Y; S = ∅ | H^q(Y, E) = 0 ⟺ H^q(Y) ≅ H^q(E) by LES; cofibre = total fibre shifted | holds | none |
| 22.3 depth | good(g) = B | (r^*g)^N a unit ⇒ bad(δ) = ∅, echo along ∅ | vacuous case right | none |
| 22.4 depth statement | X = B × 𝔸¹_v, x = v, g = t, δ = t^N | H^q_{t=0}(𝔸²) = H^q_0(𝔸¹) = H^{q−1}(𝔾_m): ℤ/n at q = 2, else 0; dilatation = total space of Δ⁻¹ | holds for every N ≥ 1 | C03 |
| 23.1 docks, fairness | z² = xy − bw² | b ≠ 0 smooth quadric; b = 0 cone, singular at z = x = y = 0 | (c) needs smooth fibre | none |
| 23.2 routes | u = id, c = o; u(c) ∉ good(ink) | restriction of M to an affine nbhd; painting undefined | Checks true | none |
| 23.3 travel (filed) vs OAI `travel` | hypothesis by hypothesis | docks a ≠ b, S and D_S smooth, ℓ ≠ 0 in k; cost = deg of line of g^N ≥ 0 | same statement | none |
| 23.4 travel | V = B, unit ink, F = {a} | g = (O(a), σ_a), μ = N, Δ = O(Na) ⊗ O(−Na) = O, δ = 1, e = 1; deg Δ = eκ − μ ≤ eκ − 1 | holds | none |
| 24.2 sufficiency | n = 1; m = 0; ζ∘u, n = 5, u = 2 | gcd(0, n) = n; c₁^(ζ∘u) = u⁻¹c₁^ζ, r′ = 3r prime to 5 | Checks true | none |
| 25.1 geometric deformation | p = 2, e = 1; ℓ = p | d = 3 ≥ 2; level p needs n invertible (fails) | holds; matches `GeometricDeformation.move` | none |
| AdicEtaleGeometry §A1.17 (used by 22.4) | ℤ[X]/(X² − 7), p = 14, p = 2 | 14 = X·2X − 2(X² − 7), h = 1; mod 7, H + J = (X) ∌ 2 | holds | none |
| SchemeAndStackFoundations §5.14 (used by 21.x, 22.4) | x = v, δ = t^N; x = 0, δ = t | Y ≅ 𝔸²_(t,u); Spec k[t,u]/(tu), u is t-torsion ⇒ not flat | holds | none |
| EtaleCohomologyFoundations §F.2.8 (used by 17.4, 18.2) | nodal cubic; X′ = Z = {0} ⊂ 𝔸¹ | H¹(Y) = coker((a,b) ↦ (a−b, a−b)) = ℤ/n; stalks at 1: ℤ/n vs 0 | hypothesis needed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 at 2c3f882 | yes | H^i(X, Z) = H^i(X, j_!j^*A), maps of pairs |
| 17.4 | EtaleCohomologyFoundations §F.2.8 | added here | yes | proper, universal homeomorphism off Z, D⁺ torsion |
| 17.4 | EtaleCohomologyFoundations §F.3 | main | yes | affine vanishing for every torsion sheaf |
| 17.5 | SchemeAndStackFoundations §0.20 | main | yes | finite integral closure |
| 17.5 | SchemeAndStackFoundations §4.13 | main | yes | regular schemes, curves |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | main | yes | topological invariance |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | #7673 | yes | curve-zero |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | LES, naturality of ∂ |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | #7673 | yes | curve-zero over alg. closed k |
| 18.2 | EtaleCohomologyFoundations §F.2.8 | added here | yes | isomorphism case |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | pairs |
| 19.2 | EtaleCohomologyFoundations §0.7 | main | yes | j_!, open–closed sequence |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | main | yes | lisseMonodromyEquiv |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | main | yes | proper base change, any torsion |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | main | yes | smooth ULA, cospecialisation |
| 19.2 | EtaleCohomologyFoundations §F.3 | main | yes | finiteness, lisse direct images |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | main | yes | (d) smooth affine H^i_c = 0, i < d |
| 19.2 | SchemeAndStackFoundations §0.20 | main | yes | normalisation finite |
| 19.2 | SchemeAndStackFoundations §2.2 | main | yes | Leray |
| 19.2 | SchemeAndStackFoundations §2.11 | main | yes | finite pushforward exact, integral base change |
| 19.2 | SchemeAndStackFoundations §4.13 | main | yes | normal dim 1 ⇒ regular |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | #7685 at 0eaa575 | yes | (EB) |
| 20.1 | RankGapsOnThickCrosses §1.1 | #7685 | yes | flags, pullback |
| 20.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | split flags, panels |
| 20.2 | RankGapsOnThickCrosses §1.1 | #7685 | yes | H, H_x |
| 20.2 | RankGapsOnThickCrosses §1.2 | #7685 | yes | flag over π in degree d |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | degree, divisor formula ⇒ ≥ 0 |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 at ebd44f1 | yes | (a) over every base |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | ink, marks, (e)(i)–(iii) |
| 20.5 | RankGapsOnThickCrosses §1.1 | #7685 | yes | marks in H ⊗ H_x⁻¹ on U_z |
| 20.5 | RankGapsOnThickCrosses §1.2 | #7685 | yes | split: σ^*m = δ_ij |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | gauges (a) |
| 21.1 | SchemeAndStackFoundations §5.14 | added here | yes | (a)–(c) |
| 21.2 | SchemeAndStackFoundations §5.14 | added here | yes | (a), (c), (d), (e) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | cover of the plane |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | families, ink |
| 21.3 | RankGapsOnThickCrosses §1.2 | #7685 | yes | over π in degree d |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | deg ≥ 0 |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | D_M → B × ℙ¹ cover of degree d |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | marks, ink |
| 21.4 | RankGapsOnThickCrosses §1.1 | #7685 | yes | flag data |
| 21.4 | RankGapsOnThickCrosses §1.2 | #7685 | yes | flag over base |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | deg ≥ 0 |
| 22.1 | EtaleCohomologyFoundations §0.7 | main | yes | supports, excision, Mayer–Vietoris |
| 22.1 | PurityForFlatCohomology §0.2 | main | yes | étale excision; smooth group = étale supports |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | relative complexes |
| 22.2 | EtaleCohomologyFoundations §0.7 | main | yes | localisation triangles |
| 22.2 | SchemeAndStackFoundations §2.11 | main | yes | finite pushforward |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | #7685 | yes | (EB) |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | gauges, base curves |
| 22.4 | AdicEtaleGeometry §A1.0.4 | main | yes | henselian-approximate-solutions, t nonzerodivisor |
| 22.4 | AdicEtaleGeometry §A1.17 | added here | yes | uniform h |
| 22.4 | SchemeAndStackFoundations §0.12 | main | yes | henselisation of a pair |
| 22.4 | SchemeAndStackFoundations §0.13 | main | yes | ind-étale, flat |
| 22.4 | SchemeAndStackFoundations §0.14 | main | yes | henselian pairs |
| 22.4 | SchemeAndStackFoundations §5.14 | added here | yes | local form, uniqueness |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | main | yes | homotopy lemma, k-schemes, any T |
| 22.4 | AdicSpacesPartIII §R2.1 | main | yes | adic-local-flatness-criterion, noetherian case |
| 22.4 | EtaleCohomologyFoundations §0.7 | main | yes | supports |
| 22.4 | PurityForFlatCohomology §0.2 | main | yes | étale excision |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | proper flat |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | contains, (e)(i) |
| 23.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | panels |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | (e)(iii) |
| 23.2 | RankGapsOnThickCrosses §1.2 | #7685 | yes | split flags |
| 23.4 | RankGapsOnThickCrosses §1.2 | #7685 | yes | H_x ample ⇒ complement affine |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | main | yes | deg r^*Λ = e·deg Λ |
| 24.1 | RankGapsOnThickCrosses §1.1 | #7685 | yes | pulled-back flags |
| 24.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | marked points |
| 24.2 | TwistedBundlesAndHermitianPencils §1.1 | #7673 | yes | Kummer c₁ |
| 24.2 | TwistedBundlesAndHermitianPencils §4.3 | #7673 | yes | π, pullback |
| 24.2 | TwistedBundlesAndHermitianPencils §4.4 | #7673 | yes | curve-zero |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.1 | #7915 | yes | spectral covers |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | #7915 | yes | sheets |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.2 | #7915 | yes | (d) degree p^e + 1 |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §2.3 | #7915 | yes | ν iso near corners |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | #7915 | yes | (e)(i)–(ii) |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §3.2 | #7915 | yes | (d) pencil over ℙ¹ |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §4.3 | #7915 | yes | (b) lattice, every r prime to ℓ^t; (d)–(e) |
| 25.1 | RankGapsOnThickCrosses §1.2 | #7685 | yes | panel integrality, dims |

- Downstream use: 25.1 (the roadmap's purpose; consumed by Parts IV–V), 8 clauses: k alg. closed, algebraic over 𝔽_p → Mathlib `IsAlgClosed`, `CharP`, `Algebra.IsAlgebraic`; Y smooth projective integral surface → Mathlib `Smooth`, `IsIntegral`, Tau Ceti `IsProjective`; panel U, U.X and D_U smooth → RankGapsOnThickCrosses §1.2; f iso over nonempty V → Mathlib `IsIso (f ∣_ V)`; data → 24.1 (20.1, RankGapsOnThickCrosses §§1.1–1.2, Tau Ceti `InvertibleSheaf`); lattice clause → TwistedBundlesAndHermitianPencils Conventions (iii), §1.1; transport clause → TwistedBundlesAndHermitianPencils §§4.3–4.4, 20.2, 20.4; one datum for all t → quantifier order of 25.1.
- Downstream use: 18.2, 7 clauses: alg. closed k → Mathlib; pairs and f^* → TwistedBundlesAndHermitianPencils §4.3; P projective, integral, dim 2 → Tau Ceti/Mathlib; ∂P integral dim 1 → Mathlib `IsClosedImmersion`, `IsIntegral`; Q SFT → Mathlib; f finite, f⁻¹∂Q = ∂P, V → Mathlib; curve-zero → TwistedBundlesAndHermitianPencils §4.4. Statable at the pins (R01).
- Downstream use: 23.4, 6 clauses: panels A, S → RankGapsOnThickCrosses §1.2; M → TwistedBundlesAndHermitianPencilsPartII §3.1(c); docks → 23.1; path R → 20.1; L, travel → 20.2, 20.4; ι_φ^* → TwistedBundlesAndHermitianPencils §4.3.
- Overlap check: read TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, DivisorClassesOnSurfacesOverFiniteFields, EtaleDualityAndPerverseSheavesPartII, CrystallineCohomologyPartII, DeligneWeightsAndPurityPartII. Shared objects and their owners: sheets, families, gauges, pencil and endpoint belong to TwistedBundlesAndHermitianPencilsPartII (cited); pairs, curve-zero classes, root data and c₁ belong to TwistedBundlesAndHermitianPencils (cited); flags and panels belong to RankGapsOnThickCrosses (cited); (R₀) and J7 belong to DivisorClassesOnSurfacesOverFiniteFields (named as their home only). The "jets" of RankGapsOnThickCrossesPartII are a different object, and CrystallineCohomologyPartII §1.4 is excision for Witt cohomology. Nothing else is shared; no roadmap on main states proper excision or dilatations.
- Source locators checked: the 15 sampled targets plus 17.1, 21.1, 24.1 and 25.1 against OAI26lib at 25d68c0 (Transport.lean, TransportDescent, TransportProof, Puncture, SchPair, Dilation, Sprout, Echo, Sweep, Dock, Fair, Route, Travel, Passage, Spec, Shape, Bridge, UniformBound, Assembly/TateSurface); 14 OAI26TCD page locators (markers = printed); MRR20 Definition 2.1, Lemma 2.5, Propositions 2.6, 2.9 and 2.16 (pp. 3–11); Elkik §0.2, p. 555; StacksEtale 0EW5, 0EW3. All correct.
- Library declarations opened at the pins (26): Mathlib `Scheme.Hom.smoothLocus`, `Algebra.IsSmoothAt.of_formallySmooth_fiber` (`RingTheory/Smooth/Fiber.lean`), `UniversallyInjective`, `IsAffineHom`, `SmoothOfRelativeDimension`, `Algebra.FormallySmooth.iff_split_injection`, `Algebra.smoothLocus`, `morphismRestrict_ι`, `Sheaf.H.map`; Tau Ceti `smallEtaleExtensionByZero`, `smallEtaleExtensionByZeroAdjunction`, `smallEtaleExtensionByZeroCompSmallEtalePullbackIso`, `smallEtalePullbackSquareIso`, `smallEtalePullbackConstantSheafIso`, `Sheaf.H.pullback`, `Sheaf.relativeH'`, `InvertibleSheaf`, `LineBundleClass.IsAmple`, `totalSpace`, `totalSpaceHomEquiv`, `Ideal.affineBlowup`, `adjoinRootEquivAffineBlowup`, `affineBlowupQuotEquivPolynomial`, `IsWeaklyRegular.associatedGradedEquiv`, `Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, `existsUnique_comp_affineBlowup_eq_iff`. All exist under the names written.
- Cross-roadmap citations resolved: 80 (table above), together with the prose citations DivisorClassesOnSurfacesOverFiniteFields §§8.4 and 10.6, PrismaticCohomology §2.0, ArcTopologyAndDescent §§1.3–1.4 and PerfectoidQuotientsPartII §Q7.5. Every one is found and states what is said of it.
- Automatic checks: all passed. Dependency check: `depcheck: 84 roadmaps, 335 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3`.
- Elaboration: `Suggested.lean` elaborates with no output and no declaration, and metadata has `core = true` (math.AG). The statement of 18.2 written for R01 elaborates with `sorry` as its only warning, after building `TauCeti.AlgebraicGeometry.Sites.Etale.ExtensionByZero`.
- Filed text: 10 sections compared (Conventions (i)–(v), §§17–26 and the closing paragraph); departures: none. The filed citation "DCS §5(b)" is named as the home of (R₀) and not cited as a supplier, since DivisorClassesOnSurfacesOverFiniteFields comes later in the merge order; the case used is SchemeAndStackFoundations §§0.20 and 4.13. Part II §§7–16 and DCS §§5(b) and 7 follow those roadmaps' present numbering (Part II Conventions (v); DCSFF §§10.6 and 8.4).

Source independence: 26 passages compared with 5 sources (OAI26lib: 19 declarations; OAI26TCD: §1.3 and the nine comparison items; MRR20; Elkik; StacksEtale), none shared beyond standard terms; largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib's file list: the sections follow its SurfaceTate and SurfaceDeformation files only in the order the Needs lines force (25.1 needs 18.1, 23.3, 24.2; 23.4 needs 19.2, 21.4, 22.4), and the layering and the general forms 18.2, 19.2, 23.4 are the roadmap's own: independent.

Research link: 25.1 is the geometric deformation statement. It is one of the seven class inputs from which OpenAI's formal library derives the exclusion statement (OAI26lib, 2026, BoundedGerbeExponent/UniformBound.lean, instance `exclusion`), which lies behind the Tate conjecture for divisors over finite fields (OAI26TCD, 2026, §1.3 and §§8–10). This rests on the README's Summary and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). OAI26lib (openai/math at 25d68c0, read) carries every headline and notion: descend, lift, eventually_deep, travel, GeometricDeformation.move, Sprout, Echo, Dock. OAI26TCD §1.3 builds on arithmetic tensor geometry. Field: algebraic geometry. No cited author matches CBirkbeck. 18.2, 19.2 and 23.4 only generalise carried statements.

## Not verifiable

- OAI26lib files that are not in the sources cache and were not fetched: SurfaceDeformation/Principal.lean (21.2), SurfaceDeformation/LiftRing.lean and Correction.lean (22.4, step 3), NumberTheory/Transcendence Deep/ProjectiveLine/Induction.lean (18.2), Deep/ProjectiveLine/KummerRoot.lean and PeriodRelations/Picard/Etale.lean (24.2). These are secondary locators; each section's main declaration was checked.

## Source issues

- none

## For the human reviewers

- none
