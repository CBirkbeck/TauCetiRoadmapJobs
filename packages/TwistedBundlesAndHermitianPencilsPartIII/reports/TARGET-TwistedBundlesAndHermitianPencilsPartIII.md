# Triage report: TARGET-TwistedBundlesAndHermitianPencilsPartIII (#40712)

**Verdict.** The target is `part-ii`, named TwistedBundlesAndHermitianPencilsPartIII. Its base is
TwistedBundlesAndHermitianPencils (Part I).

**Deliverables.**

- `packages/TwistedBundlesAndHermitianPencilsPartIII/target.md`
- `packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml`: five certified entries
- No `needs-references.toml`: every text needed was read legally.

## What I read

- **The filing.** I read `packages/TwistedBundlesAndHermitianPencilsPartIII/filed.md` in full.
- **The sibling filings.** I read Parts I, II, IV and V (board issues #40654, #40708, #40792 and #40793,
  read-only through `gh issue view`). I checked:
  - which ids of Part III they cite: Part IV cites §§20, 20(a)–(d), 24, 24(a)–(b) and 25; Part V cites
    §§20(a)–(b), 24(a) and 25;
  - what they own. Part II's filed §12 owns gauges, bases, families and attached or contained sheets, and
    §12(e)(iii) gives base change over the good locus of the ink. Part II's filed §8 is stated over a
    field only.
- **Part I on the board.** I read `packages/TwistedBundlesAndHermitianPencils/target.md` and
  `design/README.md`, its reports and its red-team review.
  - The design is accepted and the package is in review. Part I is at merge order 307.
  - Its ids: §3.1; §4.3 for pairs (the groups depend only on the closed set underlying Z); §4.4 for
    curve-zero (with k algebraically closed and m invertible); §4.5 for Excl.
  - Its conventions: (ii) defines curves and "vanishes on curves" over any field; (iii) root data; (v)
    the ℓ-adic notation and c₁.
  - Its Scope moves the cochain-gerbe classes (filed Part I §6) to Part IV.
- **RGTC on the board.** I read `packages/RankGapsOnThickCrosses/design/README.md`: §§1.1–1.4,
  Conventions (ii)–(iii), and §0.2 for (EB). Its letter convention accepts §1(a) and §1(d).
- **DCS.** I read its design README at its board PR head (#40568, ae0ab2d, read-only through `gh api`).
  - It has no section for (R₀). Resolution in every dimension and (R₀) are records of the Lean route, in
    its Scope and ownership under "Provenance of the formal statements".
  - J7 is its §8.4.
- **The merge order.** `merge-order/ORDER.txt` places LefschetzPencilsAndVanishingCycles at 85,
  PrismaticCohomology at 99, ArcTopologyAndDescent at 127, RankGapsOnThickCrosses at 169,
  PerfectoidQuotientsPartII at 255, PurityForFlatCohomology at 256,
  AlgebraicModuliForArithmeticGeometryPartII at 306 and TwistedBundlesAndHermitianPencils at 307. Neither
  DCS nor Part II is placed yet.

## Searches (ownership and duplication)

- **By object, in the open roadmap PRs and on main** (`roadmaps grep -i --readme-only`):
  - "curve-zero", "dilated famil" and echoes "along" a closed set: no match.
  - "transport statement", "geometric deformation" and "deformation data": unrelated matches only
    (ConformalMapping, Straightening, GeometricCurrents, GlobalGaloisDeformations).
- **On the board.** Of the packages, only Part I matches "dilated famil", "curve-zero" or "geometric
  deformation statement". Paths of panels (SurfaceFlags/Path.lean) are cited by no board package.
- **Overlap with the open targets on the board list.**
  - None of them plans these objects. The siblings (Parts II, IV and V) are supplier and consumers by the
    filer's design.
  - DCS states the manuscript's J7, not the Lean's statement.
  - RankTestsAndBlockApproximationPartII and RankGapsOnThickCrossesPartII share suppliers only.
  - So the target is not a merge.
- **Classical inputs, in the suppliers on main** (content c1c913c).
  - **EtaleCohomologyFoundations.**
    - §0.7 has supports, the localisation triangles and open Mayer–Vietoris. A grep for "excision" finds
      no étale-excision clause in it.
    - §F.0.2, §F.0.4, §F.2.1 ("Proper base change for arbitrary torsion"), §F.2.3 (local and universal
      local acyclicity), §F.3 and §F.7 exist.
  - **EtaleDualityAndPerverseSheaves.** §4.1, support estimates and weak Lefschetz for complexes.
  - **SchemeAndStackFoundations.**
    - §§0.12–0.14 cover henselisation and henselian pairs, and §2.2 covers Leray.
    - §4.13 covers resolution of curves (Tau Ceti's normalisation).
    - §5.5 covers normal cones and the deformation to the normal cone; it uses the total spaces of
      AlgebraicVectorBundles.
    - §4.11 covers modifications.
    - Its §2.9a paragraph sends étale excision to PurityForFlatCohomology §0.2.
  - **PurityForFlatCohomology §0.2.** It states étale excision for an étale X′ → X that is an isomorphism
    over Z. For smooth commutative group schemes, the same section shows that these groups are étale
    cohomology with supports.
  - **AdicEtaleGeometry §A1.0.4.** It contains Elkik's noetherian theorem and polynomial approximation.
    The same section also has approximate solutions over henselian pairs, with a nonzerodivisor t and no
    noetherian hypothesis.
  - **LefschetzPencilsAndVanishingCycles §2.5.** The homotopy lemma, over k algebraically closed with Λ
    torsion prime to char k, and the cone proposition.
  - **PerfectoidQuotientsPartII §Q7.5.** Affine blow-up algebras along a regular pair.
  - **AlgebraicModuliForArithmeticGeometryPartII §0.1.** The degree as χ(L) − χ(O), its multiplicativity
    under finite surjective maps, and the residue-weighted divisor formula on regular curves.
- **Proper excision.** The filing proposes it as a new addition to EtaleCohomologyFoundations §F.2.1.
  - The ECF README has no blow-up excision.
  - "Abstract blow-up" is found on main in ArcTopologyAndDescent §§1.3–1.4: h-sheaves send abstract
    blow-up squares with affine base to pullbacks.
  - PrismaticCohomology §2.0 says that X ↦ RΓ(X_ét, G) for a torsion étale sheaf G satisfies arc descent.
  - Together these give the abstract blow-up case. This is decision D4 of the target: import that case,
    and use the filed general form only as a fallback.
  - The fallback's route is Stacks Lemma 0EW5. It is a stalkwise proof by proper base change for actual
    blow-up squares, and the same stalk argument covers any proper map that is an isomorphism over the
    complement (StacksEtale lines 10975–11015).
- **Dilatations.** NeronModelsAndSemistableAbelianVarieties mentions "dilatations and blow-ups" and sends
  them to SchemeAndStackFoundations §§4.11–4.13, where no dilatation functor is stated. Tau Ceti has
  affine blow-up charts R[I/a] (`Blowup/AffineCharts.lean`) but no dilatation. So the filed addition to
  SchemeAndStackFoundations §5.5 has no owner yet.
- **Pinned libraries.** Neither Mathlib nor Tau Ceti has étale extension by zero, so relative cohomology
  must be defined in `Suggested.lean` if it is used there. Tau Ceti has `LineBundleClass`, `IsProjective`
  and total spaces of vector bundles.
- **Citation check.** `roadmaps resolve` on the new `target.md` lists no cross-roadmap citation and no
  Lean name that is found nowhere.

## Checks of the filing against its sources

- **Lean, openai/math commit 25d68c0**, fetched through the sources service with
  `--licence-class author-page --authors "OpenAI"`. OAI26lib in the manifest; the other files were
  fetched into a scratch manifest for verification only.
  - **SurfaceTate/Transport.lean.** `Cover` (file lines 28–42, as filed), `Cover.Extends`, `OneAffine`,
    and the class `Transport` with `descend` and `lift`.
    - The hypotheses match the filed §§17–19, including k algebraically closed with `FFAlg k`, n ≠ 0 in k
      for `descend`, and ℓ prime with ℓ ≠ 0 in k for `lift`.
    - The cover's B is integral, smooth of relative dimension 1 and projective.
  - **SurfaceDeformation/Bridge.lean.** `GeometricDeformation` is word for word the filed §25 (d free;
    one datum for every t).
  - **SurfaceDeformation/Main.lean.** `complete` and the instance `deformation` follow the filed route of
    §25. The classes are `EtIntegralBC`, `EtHomotopy`, `Transport`, `Spectral`, `Hermitian` and
    `PicCore.Bertini`.
  - **SurfaceDeformation/Shape.lean and Spec.lean.** `DeformationData` and `DeformationData.Sufficient`.
    - `Sufficient` is defined over any field k and any n.
    - Its transport clause tests every integral smooth projective curve of dimension 1. This is why D6 and
      D10 read curve-zero through Part I Conventions (ii).
  - **SurfaceDeformation/Dilation.lean.** `Dilation` has the field `reg_δ` (δ regular). The filed §20(b)
    omits it, so D10 restores it. `Dilation.Eval` and `Dilation.Travel` match §20(c)–(d).
  - **SurfaceDeformation/Travel.lean.** In `travel`, ℓ is fixed before the gauge, but the gauge, the
    depth exponent (`eventually_deep`, for all n with n ≠ 0 in k), R and the cost are obtained without
    using ℓ. This supports G3.
  - **SurfaceDeformation/Sweep.lean.** `Deep` and `eventually_deep` match §22(c)–(d): depth over all base
    curves C, gauges δ, dilatations and invertible n.
- **The manuscript, OAI26TCD (paper.pdf at the same commit).** Printed pages equal PDF positions: the
  running head of page 49 reads 49 (OAI26TCD line 2444). The statements of the filed §26 are at:
  - Proposition 8.3, p. 41 (line 2078);
  - Lemma 8.5, p. 44 (line 2220);
  - Lemma 9.1, p. 45 (line 2292);
  - Lemma 9.2, p. 47 (line 2362);
  - §9.4, p. 47 (line 2387);
  - Definition 10.1, p. 48 (line 2440);
  - Definition 10.2, p. 49 (line 2445);
  - Lemma 10.3, p. 49 (line 2452);
  - Remark 10.4, p. 50 (line 2496);
  - Lemma 10.5, p. 50 (line 2507);
  - Definition 10.6, p. 50 (line 2537);
  - Propositions 10.7–10.8, p. 51 (lines 2543, 2583).

  The filing cites the build/main.tex lines, which D3 replaces by these pages.
- **MRR20, arXiv v4.**
  - Definition 2.1 (affine blowup Bl^D_Z X), MRR20 line 130, p. 3.
  - Proposition 2.6 (the universal property on D-regular test schemes), line 230, p. 5.
  - Proposition 2.16 (flatness, and smoothness when X → S and Z → S₀ are smooth), line 490, p. 11.
  - The filed functor of §21(a) allows every test scheme, with u as extra data. So its representing
    scheme is O[u]/(δu − x). This is MRR's dilatation exactly when (δ, x) is regular, the case the filed
    addition proves. That is why MRR20 is cited for comparison, not as the home.

## Mathematical checks behind the decisions

- **D4, reduction to abstract blow-up squares.** The main step of §18 uses Z = ∂Q ∪ (Q ∖ V), so
  Q ∖ Z ⊂ V and f is an isomorphism there. Step A inside Step B becomes an isomorphism over U once Y is
  replaced by Y_red, by topological invariance. For ∂P → ∂Q: the scheme-theoretic preimage in f⁻¹(V) of
  the reduced V ∩ ∂Q is isomorphic to it, hence reduced, and its points are ∂P ∩ f⁻¹(V) because
  f⁻¹(∂Q) = ∂P. So f restricts to an isomorphism of reduced structures over V ∩ ∂Q.
- **G1.** The only cohomological inputs of the filed route are these, and none needs n invertible:
  - the Mayer–Vietoris sequences;
  - H^i(E) = 0 for i > 0 when E is finite over an algebraically closed field (E_red is a finite disjoint
    union of points; topological invariance);
  - H²(C) = 0 for dim C ≤ 0;
  - the sequence of a pair.

  Normalisation of curves needs only a perfect field (SchemeAndStackFoundations §4.13). The filing's own
  remark says that the finite-field hypothesis serves only (R₀).
- **G2.**
  - Step (6) (Leray): the lower R^q are skyscrapers at m with algebraically closed residue field, so
    E₂^{2,1} = E₂^{3,0} = 0 and the edge map onto H⁰(W, R²) is surjective.
  - Steps (1)–(3) use ECF §§F.3, F.2.3 and F.0.2 and EDPS §4.1. Each is stated for coefficients
    invertible on a separably closed base.
  - A finite surjective map of smooth curves is flat. Over an algebraically closed field, the closed
    point over φ is a k-point.
  - Nothing in the route uses that n is a prime power.

## Notes for the sibling jobs (not instructions to them; for the maintainers)

- **Part II.** Part III's Conventions (iii) needs Part II §8 over a base S. For a cover of degree d of
  ℙ²_S, the flag of the cover lies over S in degree d, D → S × ℙ¹ is a cover of degree d, and s and D → S
  are proper and flat. The Lean proves this over a base (SurfaceDeformation/Projection.lean). Part II's
  filed §8 is over a field. If Part II's design keeps it over a field, Part III states the relative form
  once (D8).
- **Parts IV and V.** They cite §§20(a)–(d), 24(a)–(b) and 25, which D2 freezes.

## Untrusted text

I found no instruction in the filing, the sibling issues, the board files or the fetched sources that
asks for a command, a credential or a change of procedure. Nothing is quoted as suspicious.

## What a later round should know

- The design should start after Part II's design is accepted, so that it can cite Part II's ids.
- The proper-excision decision (D4) prefers importing PrismaticCohomology §2.0 and ArcTopologyAndDescent
  §§1.3–1.4. If a review asks for the filed general form, the fallback is an addition to
  EtaleCohomologyFoundations §F.2.1 that names those two as the owners of the abstract blow-up case.
