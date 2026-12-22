# PORT-TwistedBundlesAndHermitianPencilsPartII

- Branch: `roadmap/twisted-bundles-and-hermitian-pencils-part-ii`
- Head commit: `77b9f38b` "TwistedBundlesAndHermitianPencilsPartII: roadmap (README, Suggested.lean, metadata)".
  Its parent is `3ea81246`, the worker's supplier-additions commit, which is unchanged.
- Folder: `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartII/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder was edited.

## Build

`lake build TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII.Suggested`:

```
Build completed successfully (9392 jobs).
```

There are 4 warnings, each "declaration uses `sorry`", at lines 196, 208, 247 and 267: the four
headline theorems. There are no other warnings and no errors.

**Signatures.** I ran the mechanical `#check @name` check. I appended `#check @…` for all 19
declarations of `Suggested.lean` (structure fields included) and for every imported library name the
README cites, built once, compared the results, and removed the lines again.

- Every elaborated type agrees with its README statement.
- `exists_birational_veryAmple_selfIntersection_eq` keeps `[IsAlgClosed k]`, the surface hypothesis,
  very ampleness and `0 < H·H`.
- `exists_planeSheet_birational` keeps `[IsAlgClosed k]` and the surface hypothesis.
- `exists_frobenius_factorization` keeps `[Fact p.Prime]`, `[CharP k p]`, `0 < e`, `[CharP K p]` and
  the chart condition.
- `endpointSurface_GmEtale_H_two_eq_zero_of_nsmul_eq_zero` keeps `[IsAlgClosed k]`, `[CharP k p]`,
  `0 < e` and `↑n ≠ 0`.
- Nothing changed. The file has no `variable` block, so no section binder can be lost.
- The only name that did not resolve is `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`. It is
  not imported by this file, and it exists at the pin (`TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`,
  line 140, namespace `TauCeti.AlgebraicGeometry.LineBundleClass`).
- The README's other non-imported Tau Ceti names were found by grep at the pin:
  - `isFinite_of_isAmple_pullback` (`LineBundle/FinitePullback.lean:39`);
  - `flat_of_locallyQuasiFinite_to_projectivePlane` (`ProjectiveSpectrum/ProjectivePlane.lean:40`);
  - `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` (`Blowup/Point/Smooth.lean:40`);
  - `exists_blowupExceptionalIsoProjectiveLine_of_closedPoint` (`Blowup/Point/ExceptionalCurve.lean:127`);
  - `isProjective_blowupToBase` (`Blowup/Projective.lean:68`);
  - `totalSpaceHomIso` (`VectorBundle/TotalSpace/FunctorOfPoints.lean:183`);
  - `totalSpace` (`VectorBundle/Geometric/Basic.lean:221`);
  - `FiniteLocallyFreeSheaf` (`VectorBundle/FiniteLocallyFree.lean:117`).

## Gate

```
gate TwistedBundlesAndHermitianPencilsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
```

**Dependency check** (`gate --depcheck`, final README):

```
depcheck: 79 roadmaps, 291 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections`, final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882)
sections: 0 finding(s) against 8894460201b2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves the Tate conjecture for divisors on smooth projective schemes of dimension at
most two over a finite field, together with finiteness of the Tate–Shafarevich group and the rank
and leading-coefficient formula for abelian varieties over global function fields.
DivisorClassesOnSurfacesOverFiniteFields is planned to state these given named inputs. The roadmap
reaches them through TwistedBundlesAndHermitianPencilsPartIII. Its planned geometric deformation
statement, one of those inputs, joins any surface over an algebraic closure of 𝔽_p to one fixed
surface. Part II builds the surface geometry that statement assembles:

- covers of the projective plane, books (monic polynomials whose coefficient of T^i is a section of
  L^(d−i)) and their spectral covers, and sheets;
- the positioning of every smooth projective surface over an algebraically closed field as a sheet
  of every large degree, by at most four point blow-ups and a generic projection, followed by its
  replacement with a spectral sheet isomorphic to it near the corners;
- families of sheets, whose contained sheets are panels, and a pencil over ℙ¹ joining any two
  spectral sheets;
- the endpoint surface T^(q+1) = x^(q+1) − y^(q+1) + (−w)^(q+1), q = p^e. Its points in a chart
  factor after Frobenius through the affine plane. So every class of H²(X, μ_n) is a Chern class and
  H²(X, 𝔾_m)[n] = 0, and over an algebraic closure of 𝔽_p the line bundles trivial along its curve D
  give the lattice that Part III carries.

The general inputs are stated in their homes, in their own generality, as four new sections of the
suppliers:

- spectral covers, characteristic polynomials and a local isomorphism criterion (AlgebraicVectorBundles);
- the embedding of a blow-up by generators of its centre, and connectedness of ample divisors
  (SchemeAndStackFoundations);
- powers and composites of relatively very ample line bundles (AlgebraicModuliForArithmeticGeometry).

`Suggested.lean` states four headlines on native carriers: the degree adjustment, the positioning,
the Frobenius factorisation and the vanishing of H²(X, 𝔾_m)[n] on the endpoint hypersurface. Its
docstring says why the spectral-cover and Chern-class headlines are not statable at the pins.

## Roadmaps this one depends on that are still pull requests

- TwistedBundlesAndHermitianPencils (Part I): Convention (iii) and §§1.1, 1.2, 1.3, 3.1 and 4.3.
- RankGapsOnThickCrosses: Convention (ii) and §§1.1, 1.2 and 1.5.

Both are earlier in the merge order. No cited id is one that only an open revision defines.

## What moved from the Lean to the README

Nothing in this port. `Suggested.lean` is byte-identical to the package's, which already satisfied
the Lean form.

The package's red-team round had already removed two theorems from it, and their statements stay in
the README:

- `exists_planeSheet_birational_pow_add_one` (README 2.2(d), second sentence), which follows at once
  from `exists_planeSheet_birational`;
- `exists_digit_decomposition` (README 4.3(a)), which is algebra on three arbitrary abelian groups
  and names no object of the roadmap.

## Supplier replacements and duplication removals

The port found no new duplication.

**Duplication sweep.** I searched by object with `roadmaps grep` over main and the open heads:
spectral covers, characteristic polynomials of sections, Fermat and Hermitian surfaces, generic
projections, point blow-ups and very ampleness, the four-square adjustment, unirationality and the
Frobenius factorisation. I also read the sibling checkouts of TwistedBundlesAndHermitianPencils and
RankGapsOnThickCrosses.

- The only other spectral covers are on curves. EndoscopicTransferAndUnitaryTraceComparison §3.8 is
  already cited as a comparison, and TopologicalMirrorSymmetryForHitchinSystems has Hitchin spectral
  curves. Both are special cases of AlgebraicVectorBundles §4.3, not owners of this roadmap's
  objects.
- The Fermat quartic in characteristic 3 appears as examples in K3Surfaces and
  EllipticSurfacesAndUniruledness, which are already cited as comparisons.
- At the pin, Tau Ceti `TauCeti/AlgebraicGeometry/Surfaces/QuarticSurface/FermatQuarticCharacteristicThree.lean`
  has the nonvanishing of the partial derivatives of the Fermat quartic in characteristic 3. That is
  a special case of the smoothness in 4.1(b), not a match.

**Supplier replacements.** The ones already recorded under "Scope and ownership" stand. They are
Tau Ceti's:

- `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`, instead of an addition to
  StableReduction §2.5;
- the point blow-up lemmas `smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint` and
  `exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`;
- `flat_of_locallyQuasiFinite_to_projectivePlane`;
- `Chow.classIntersectionNumber`, `InvertibleSheaf.zeroIdealSheaf`, `Scheme.Hom.pullbackSections`,
  `Proj.twistingSheaf`, `HomogeneousIdeal.quotientGrading` and `Scheme.GmEtale`.

**Ownership.** Ownership against open pull requests was checked for the 81 sibling checkouts and
with the tool's index of 444 open pull requests. This roadmap owns covers, books, sheets, gauges,
families, the pencil, the endpoint and its lattice. No other roadmap plans them.

## Edits made in the port

1. **Supplier sections cited by id.** The four supplier additions are on this branch (commit
   `3ea81246`) as AlgebraicVectorBundles §4.3, SchemeAndStackFoundations §§4.26 and 4.27 and
   AlgebraicModuliForArithmeticGeometry §1.10.
   - The `*Needs:*` lines of 1.1, 2.1 and 2.2 now cite them by id, as the package's fix report asked
     to do after the port (RT round 2b/N02):
     - 1.1: "AlgebraicVectorBundles §§4.1, 4.2 and 4.3";
     - 2.1: "SchemeAndStackFoundations §§0.3, 4.11, 4.26 and 5.9" and
       "AlgebraicModuliForArithmeticGeometry §§1.4 and 1.10";
     - 2.2: "SchemeAndStackFoundations §§4.13 and 4.27".
   - The Layer 1 and Layer 2 Dependencies paragraphs say which section needs what.
2. **No provenance phrasing.** Every "which this roadmap adds" and "the section this roadmap adds
   at the end of …" is gone, from:
   - Conventions (iii) and (iv), the Layer 1 introduction and the routes of 2.1 and 2.2(f);
   - Downstream consumers;
   - the four supplier contracts.

   The sections are cited plainly. Scope and ownership says once that these general statements are
   stated and owned in the suppliers.
3. **Opening overview.**
   - It ran to 825 words. The layer guide moved, whole, under `## How to read the build`, and the
     supplier clauses became one paragraph. It is now about 500 words of prose.
   - The end goal now carries the filed "stated given named inputs": "planned to state given named
     inputs", with Part III's deformation statement "one of those inputs".
   - The endpoint headline now writes "for all t ≥ 0 and r ≥ 0 prime to ℓ", as 4.3(b) has it, in
     place of "any prescribed r prime to ℓ". No claim was added.
4. Downstream consumers: the generic bullet now names 2.1, 2.2 and 4.2(a) and points to
   AlgebraicVectorBundles §4.3 for spectral covers.
5. `metadata.toml`: `topic = "math.AG"` and `core = true`. This is algebraic geometry, a core area,
   as in the package and in the folders on main.

No statement, Check, worked example or Lean declaration changed.

## Unresolved

- **Shared addition ids** (the accepted review's C01; not blocking). The second of each pair to merge
  renumbers its addition and its citations.
  - AlgebraicModuliForArithmeticGeometry §1.10 here means powers and composites of relatively very
    ample line bundles. RankGapsOnThickCrosses adds a different §1.10, "Detection of cohomology on
    thickenings", after its §§1.8–1.9.
  - SchemeAndStackFoundations §4.26 here means the embedding of a blow-up. ResolutionInPositiveCharacteristic
    adds a different §4.26, "Ideal sheaves monomial along a strict normal crossings support". This
    roadmap's §4.27 moves with its §4.26.
  - RankGapsOnThickCrosses is earlier in the merge order. If it merges first, this roadmap's unit
    and its citations become AlgebraicModuliForArithmeticGeometry §1.11.
  - If ResolutionInPositiveCharacteristic merges first, they become SchemeAndStackFoundations
    §§4.27–4.28. These are the ids the plan names.
  - The README cites these ids in Conventions (iii), the routes, Needs and Dependencies of 2.1 and
    2.2, Downstream consumers, Scope and ownership, and the supplier contracts.
- **Main has moved.** `roadmaps resolve` read main at 8d98d81. This worktree's `origin/main` is
  8894460, the base of the gate and of the section check. The resolver's two "found nowhere" leads,
  AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations §4.27, are this branch's own additions,
  not missing sections. The worker rebases before pushing.
- **Library near-matches.** LeanSearch returned HTTP errors for every declaration. Loogle found no
  hit on the conclusions' constants. My object grep at the pin found no statement of any headline.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §4.1 | main, line 659 | yes | weight grading, linear schemes; V(L) |
| 1.1 | AlgebraicVectorBundles §4.2 | main, line 693 | yes | relative Spec as a right adjoint |
| 1.1 | AlgebraicVectorBundles §4.3 | this branch, line 719 | yes | zero scheme X_P represents T ↦ {(q, v) : P(v) = 0}, finite locally free of rank d; characteristic polynomial P_u with P_u(u) = 0; local isomorphism under d distinct values |
| 2.1 | SchemeAndStackFoundations §0.3 | main, line 294 | yes | relative Proj, closed immersion from degree-one generators |
| 2.1 | SchemeAndStackFoundations §4.11 | main, line 7822 | yes | modifications |
| 2.1 | SchemeAndStackFoundations §4.26 | this branch, line 9107 | yes | X′ ⊂ ℙ^n_X with 𝒪(1) ↦ b^*H ⊗ 𝒪(−E); smooth point blow-up; E ≅ ℙ^(m−1) |
| 2.1 | SchemeAndStackFoundations §5.9 | main, line 9793 | yes | intersection pairing on surfaces |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main, line 516 | yes | relative very ampleness |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.10 | this branch, line 880 | yes | L^n very ample relative to f; L ⊗ f^*N very ample relative to g∘f |
| 2.2 | SchemeAndStackFoundations §4.13 | main, line 8027 | yes | Bertini smoothness over an infinite field; Serre's criterion |
| 2.2 | SchemeAndStackFoundations §4.27 | this branch, line 9162 | yes | (a) connected Z(s) on a connected proper scheme of depth ≥ 2 at closed points, used in 2.2(f) with s = p^*x |

The other supplier citations are unchanged from the accepted package. I re-confirmed that each id
exists and that the section states what is used:

- SchemeAndStackFoundations §0.9a: the hypersurface certificate `N·X_i^m = Σ a_ia F_a + Σ b_ie Δ_e(F)`, case c = 1;
- EtaleCohomologyFoundations §§F.0.4, F.3 and F.10.2, and §0.9;
- ModularCurves §0.9: miracle flatness and local constancy of rank;
- CyclotomicClassGroupsAndStickelberger §4.3: numerical intersection along Z and the projection
  formula with the degree factor;
- NeronModelsAndSemistableAbelianVarietiesPartII §4.0;
- AlgebraicModuliForArithmeticGeometryPartII §§1.7 and 2.12;
- LefschetzPencilsAndVanishingCycles §2.5: homotopy invariance;
- PurityForFlatCohomology §§7.4, 7.9 and 8.10;
- K3Surfaces §0.2, sub-target (i): ρ = 22 for unirational K3 surfaces, with the Fermat quartic in
  characteristic 3 in its Examples;
- EllipticSurfacesAndUniruledness §1.5 Checks: Shioda's Fermat surfaces of degree p^ν + 1;
- StableReduction §§2.5 and 4.1;
- at the open head of TwistedBundlesAndHermitianPencils: Convention (iii) (root data, n
  invertible), §1.1 (Kummer), §§1.2–1.3, §3.1 (including its smooth irreducible case) and §4.3
  (pairs), and its Convention (vi) on the missing Kummer Chern class.

## Adversarial mathematics pass

The values below were computed by a pure-Python polynomial check over 𝔽_p (scratch script), or by
hand where marked.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1(e) identity F_(q+1)(x, 1−w, w, x+a^q) = v^q + v + D·U with x = U + c·a^q, w = −(W + c), v = W + aU, D = a^(q²) − a, c^q + c = −1 | (p, q) = (2, 2), (2, 4), (3, 3), (5, 5), symbolically in U, W, a, c modulo c^q + c + 1 | difference reduces to the zero polynomial in all four cases | holds | none |
| 4.1(e) solution v = r + D·b′, U = −(D^(q−1)b′^q + b′) | q = 2, 3, 4, 5, symbolic in r, D, b′ | v^q + v + D·U − (r^q + r) = 0 identically; so r^q + r = 0 gives a solution; D ≠ 0: b′ = v/D recovers U = −(v^q + v)/D; D = 0: r = v, b′ = −U | holds | none |
| 4.1 Check: F_p = (T − x + y + w)^p in characteristic p | p = 2, 3, 5, 7 | difference is the zero polynomial | holds; (b) needs d ≠ 0 in k | none |
| 4.1(b) certificate N·X_i^m = ±∂F_d/∂X_i, m = d − 1 | d = 1, …, 5 | ∂F/∂(T, x, y, w) = (d, −d, d, (−1)^(d−1)·d)·X_i^(d−1) | each coefficient is ±d, a unit iff d ≠ 0 in k | none |
| 4.1(a) remark and Check: F_d at the centre (0:0:0:1) | d = 0, 1, 2, 3, 4 | F_0 = 0 (so {F_0 = 0} = ℙ³ contains the centre); F_d(centre) = 1 for d ≥ 1 | the d ≥ 1 hypothesis is needed and stated | none |
| 4.1(c) corner restrictions | d = 1, …, 4 | at c_Y = (0:0:1), T^d − (−1)^d; at c_W = (0:1:0), T^d + 1 | matches "T^d = (−1)^d" and "T^d = −1" | none |
| 4.1 Check over 𝔽₃, d = 2 | T² + 1 at T = 0, 1, 2 | 1, 2, 2 | no corner point at c_W; (c) needs roots in k | none |
| 4.3 Example, p = 2 | cube roots of 1 in 𝔽₂ and 𝔽₄ | 𝔽₂: {1}; 𝔽₄: {1, ω, ω + 1} (three) | as stated | none |
| 4.1 Check, q = 2: c² + c = 1 in characteristic 2 | 𝔽₄ | solutions ω, ω + 1, the primitive cube roots of 1 | as stated | none |
| 2.1(b) threshold: d > h(8h)², m least with d ≤ hm², hm² − d = a² + b² + c² + e², r = a + b + c + e < m | h = 1, 2, 3, each with the 4000 values of d above the threshold | m > 8h and h(m−1)² < d always; cases with r ≥ m: 0 | holds | none |
| 2.1 Check d = 65, h = 1 | ℙ², H = 𝒪(1) | m = 9, 81 − 65 = 16 = 4², (O(4) ⊗ O(5))² = 81, after n = 4: (9H − 4E)² = 65 | holds | none |
| 2.1 pairing normalisation on ℙ² | χ(O(n)) = (n+1)(n+2)/2 | χ(O) − 2χ(O(−1)) + χ(O(−2)) = 1; χ(O(2)) − 2χ(O(1)) + χ(O) = 1 | both give O(1)·O(1) = 1 | none |
| 2.1 Check and §1.10 Check: blow-up of ℙ² | H² = 1, H·E = 0, E² = −1 | (H − E)² = 0 (relatively very ample, not very ample); (2H − E)² = 3 | holds | none |
| 2.2 Check: characteristic-2 quadric t² + xt + yw | partials (∂x, ∂y, ∂w, ∂t) = (t, w, y, x) over 𝔽₂ (hand and script) | no nonzero common zero; value at the centre (0:0:0:1) is 1; discriminant in t is x, so branched along x = 0; at c_Y the fibre is k[t]/(t²) | smooth; the corner fibres are not étale; a general choice is needed | none |
| 2.2(f) degenerate case | X = ℙ² ⊔ ℙ², p = id on each (hand) | D_X = two disjoint lines | connectedness of X is needed | none |
| 1.1 Check: constant rank | S = Spec k ⊔ Spec k, ranks (1, 2) (hand) | no constant d | the definition excludes it | none |
| 1.1 degree 0 and 1 (hand) | P = 1; P = T + a_0 | R[T]/(1) = 0 (empty, rank 0); R[T]/(T + a_0) = R with u = −a_0 | holds | none |
| 1.1 scaling P^(s), s = 0 (hand) | P = T² + a_1T + a_0 | coefficients s^(d−i)a_i = (1, 0, 0), so P^(0) = T²; the wrong s^i gives (0, 0, a_0) | the convention is pinned | none |
| 3.2(c) marks, d = 2 | roots Y = (0, 1), W = (0, 2), z = 1 | δ = 4; m_(Y,0)(u = 0, 1) = (4, 0); m_(Y,1)(u = 0, 1) = (0, 4); m_(W,0)(u = 0, 2) = (4, 0) | m_(b,i) = δ at its own root and 0 at the others | none |
| 3.2 Example: ink of the pencil | the quadric cone (±1, ±1) and the endpoint quadric (±1, ±i) | δ(1:−1) = 0, δ(1:i) = 0, δ(1:0) = 16, δ(0:1) = −16; listing (−1, 1) on Y: δ(1:1) = 0, δ(1:−1) = −128i | zeros depend on the listing; both ends are good | none |
| 4.3(a) digit lemma, nontrivial digit | A = ℤ², B = ℤ, j = pr₁, H = (1, 0): ℓ = 2, t = 2, r = 3, x = (8, 5), y = 2; ℓ = 3, t = 3, r = 2, x = (54, 13), y = 2 | v_1 = 3, b = (2, −1): 3·(0, 3) + 4·(2, −1) = (8, 5); v_1 = 20, b = (2, −1): 2·(0, 20) + 27·(2, −1) = (54, 13) | holds; digits < ℓ^t | none |
| 4.3 Check: bounded digits fail | ℓ = 2, digit bound N = 1, 3, 7 | residues reached: 2 < 8 at t = 3; 4 < 16 at t = 4; 8 < 32 at t = 5 | the digit range must grow with t | none |
| 4.3 Check, rank one (hand) | A = B = ℤ, ℓ = 2, t = 2, r = 3, x = 8, y = 2 | 8 = 3·0 + 4·2 | holds | none |
| 4.2 Check on Spec ℝ (hand) | n = 2, root datum 1 ↦ −1 | H²(ℝ, ℤ/2) = ℤ/2 ≠ 0 = H²(Y, ℤ/2); only ψ = id exists, so no factorisation | the hypothesis of (a) is needed | none |
| Root datum at ℓ = char k (4.3 Check; hand) | Part I Convention (iii): n must be invertible | no root datum of order ℓ^t for t ≥ 1 on Spec k | the lattice clause is empty at ℓ = p, as the Check says | none |
| Context (Lean) | `#check @` of all 19 declarations | no `variable`; every hypothesis is in the declaration's own binders | holds | none |
| Generality (Lean against README) | 2.1(b), 2.2(d), 4.1(f), 4.2(d) | algebraically closed k in both; 4.1(f) and 4.2(d) for q = p^e, e > 0, as the README states; K in the universe of k is the carrier's restriction on `Spec` morphisms | agrees | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Statement: Scope, statuses, Layers paragraph | Summary; Conventions (iv)–(v); How to read the build | reworded (as in the package; the layer guide now stands under `## How to read the build`) |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded (filed letter ids translated: Part I §1(a) → §1.1, §3(a) → §3.1, §4(c) → §4.3; RankGapsOnThickCrosses §1(a)–(b) → §§1.1–1.2) |
| Conventions (i)–(iv) | Conventions (i)–(iv) | reworded; the five class hypotheses stay cited theorems, as filed |
| §7 Covers, books and spectral covers | 1.1(a)–(d) | reworded; (e)–(f) added. The filed Needs addition after AlgebraicVectorBundles §4.2 is moved to AlgebraicVectorBundles §4.3, now cited by id on 1.1's Needs line |
| §8 Sheets | 1.2(b) | reworded; 1.2(a) added |
| §9 The degree adjusted by point blow-ups | 2.1(a)–(b) | reworded. Addition (i) to StableReduction §2.5: cited, Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback`, which covers the filed case of maps given by ample sections. The addition to AlgebraicModuliForArithmeticGeometry §1.4 is moved to AlgebraicModuliForArithmeticGeometry §1.10, and addition (iv) to SchemeAndStackFoundations §4.26; both are cited by id on 2.1's Needs line |
| §10 The projection and the positioning | 2.2(a)–(d) | reworded; (e)–(f) added. The addition after bertini_smoothness is moved to SchemeAndStackFoundations §4.27(b), with the general (a), cited by id on 2.2's Needs line |
| §11 The projected sheet | 2.3 | reworded |
| §12 Gauges, families and contained sheets | 3.1 | reworded |
| §13 The pencil | 3.2 | reworded |
| §14 The endpoint surface | 4.1(a)–(d) | corrected: RT-TwistedBundlesAndHermitianPencilsPartII~2b/C01. The route of (b) writes the filed certificate "N·X_i^m = Σ_j b_ij ∂F/∂X_j with N = d, m = d − 1" as the hypersurface certificate "N·X_i^m = a_i·F + Σ_j b_ij·∂F/∂X_j" with a_i = 0, the form of SchemeAndStackFoundations §0.9a. (e) and the hypersurface form (f) are added |
| §15 Chern classes of the endpoint surface | 4.2(b) | reworded; (a), (c) and (d) added |
| §16 The digit lemma, the lattice and the endpoint specification | 4.3(a)–(e) | reworded |
| The manuscript | Scope and ownership, Relation to the manuscript (i)–(vi) | reworded |
| Relation to Part III and DivisorClassesOnSurfacesOverFiniteFields | Downstream consumers | reworded ("the planned §7 of DivisorClassesOnSurfacesOverFiniteFields") |
| Why it matters (end goal) | Summary, first two sentences | reworded; "stated given named inputs" is now carried |

All filed statuses ("proved in the collection's Lean development", T1, T2, applied) are carried as
filed. Every filed cross-roadmap citation resolves to the roadmap it names: on main, at the open head
of TwistedBundlesAndHermitianPencils or RankGapsOnThickCrosses, or, for DivisorClassesOnSurfacesOverFiniteFields
and TwistedBundlesAndHermitianPencilsPartIII, as planned roadmaps with no README yet.

## Beyond the filed text

- This port adds the `## How to read the build` heading over the moved layer guide. No mathematics
  was added.
- Carried from the package:
  - 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e)–(f), 4.2(a), 4.2(c) and 4.2(d);
  - the general clause (a) of SchemeAndStackFoundations §4.27;
  - the Lean acceptance test and its definitions;
  - Convention (vi);
  - the added Checks: characteristic 2, nonreduced covers, the two-dimensional digit example and the
    degree-zero hypersurface;
  - the comparison sentence with EllipticSurfacesAndUniruledness.

## Doubts about the filed text

- The statuses "proved in the collection's Lean development" rest on the OAI26lib files named in the
  Locator lines. I did not reopen OAI26lib; the design lane and its reviews read the files at commit
  25d68c0. The statuses stay as filed.
- A notational point, not a slip: in 4.1(d), as filed, p denotes both the characteristic and the
  projection of the endpoint model. It is left as filed; the meaning is clear from context.
- No filed statement is believed false.

## Untrusted text

Nothing suspicious was found in the reviews, the reports, the other roadmaps or the sources read.


Pull request: #7915 (roadmap/twisted-bundles-and-hermitian-pencils-part-ii at 77b9f38)
