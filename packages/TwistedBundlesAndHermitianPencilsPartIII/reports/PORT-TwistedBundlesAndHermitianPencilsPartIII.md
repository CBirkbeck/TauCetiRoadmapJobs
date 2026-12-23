# PORT-TwistedBundlesAndHermitianPencilsPartIII

Branch `roadmap/twisted-bundles-and-hermitian-pencils-part-iii`, head commit `a6d41fb`
("TwistedBundlesAndHermitianPencilsPartIII: roadmap (README, Suggested.lean, metadata)"). It stands
on `ea6c968`, the worker's commit that applies the three supplier additions
(EtaleCohomologyFoundations §F.2.8, SchemeAndStackFoundations §5.14, AdicEtaleGeometry §A1.17). The
port commit changes only `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/{README.md,
Suggested.lean, metadata.toml}`.

## Checks

- Build: `lake build TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII.Suggested`:
  `✔ [6455/6456] Built TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII.Suggested (2.1s)`,
  then `Build completed successfully (6456 jobs).` 0 warnings. The file declares nothing, so there is
  no `sorry` warning either.
- Gate, on the committed state: 

  ```text
  gate TwistedBundlesAndHermitianPencilsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  ```

  The run before the commit differed only in `dirty=1`, for the then-uncommitted folder.
- Dependency check:

  ```text
  depcheck: 88 roadmaps, 362 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line.
- Section check:

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartII (#7915 at ebd44f1)
  sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- `roadmaps resolve` on the ported README lists two citations found nowhere:
  EtaleCohomologyFoundations §F.2.8 and AdicEtaleGeometry §A1.17. Both are sections that this
  branch adds to its suppliers in `ea6c968`. Main lacks them, so the tool cannot find them. It found
  no unresolved Lean name. It did not check names outside TauCetiRoadmap, so I checked all 19
  backticked Mathlib and Tau Ceti names by hand at the pins in this worktree's manifest (Mathlib
  `9a422c5`, Tau Ceti `f98bd9c`). All exist under the names written, for example:
  - `AlgebraicGeometry.IsProper`: `Mathlib/AlgebraicGeometry/Morphisms/Proper.lean:40`;
  - `CategoryTheory.Sheaf.H`: `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60`;
  - `TauCeti.AlgebraicGeometry.InvertibleSheaf`: `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170`;
  - `TauCeti.AlgebraicGeometry.totalSpace`: `TauCeti/AlgebraicGeometry/VectorBundle/Geometric/Basic.lean:221`;
  - `Ideal.affineBlowup`: `TauCeti/RingTheory/Ideal/AffineBlowup/Basic.lean:86`;
  - `CategoryTheory.Sheaf.relativeH'`: `TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean:267`.
- `#check` comparison: `Suggested.lean` has no declaration, so there was nothing to elaborate or
  compare, and nothing changed.

## Draft pull request body

This roadmap serves the Tate conjecture for divisors on smooth projective schemes of dimension at
most two over a finite field: line-bundle classes span the Frobenius-fixed part of
`H²(X_F̄, ℚ_ℓ(1))`. TwistedBundlesAndHermitianPencils deduces that conjecture from its exclusion
statement. Through it, the roadmap also serves the finiteness of Tate–Shafarevich groups and the
rank and leading-coefficient formula for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields is to deduce. The fourth and fifth parts of the series
stand between this roadmap and those results. The fifth part proves the exclusion statement from two
inputs: the geometric deformation statement proved here, and the compression statement of the fourth
part, applied to the deformation data built here.

As the third part of the series, it moves étale classes of pairs (X, Z) with ℤ/n coefficients in
three ways:

- Classes that vanish on curves descend along finite maps of pairs that are isomorphisms near the
  boundary. The proof uses proper excision and Noetherian induction, resolving only curves.
- The classes of a marked fibre extend over a finite cover of a base curve. The proof uses proper
  base change, local acyclicity and the monodromy of finite lisse sheaves.
- Dilatations of a section are taken along the bad fibres of a family. The depth statement says that
  a deep enough dilatation makes restriction to the dilated divisor bijective on cohomology with
  supports. Its bound is uniform in the base curve, the gauge, the dilatation and the level.

Docks, routes and hulls carry these moves along a family of sheets, which gives the travel statement.
That in turn gives the geometric deformation statement: every smooth projective surface over an
algebraic closure of a finite field of characteristic p receives a map from a smooth panel that is an
isomorphism over a nonempty open set. For each prime ℓ ≠ p, that panel has one set of deformation
data that is sufficient at every power of ℓ.

The three general inputs that the suppliers lacked are added to them as new sections at the end of a
layer:

- proper excision for torsion étale complexes (EtaleCohomologyFoundations §F.2.8);
- dilatations of a section by a section of a line bundle on the base (SchemeAndStackFoundations
  §5.14);
- approximation over a henselian base, uniform in the presentation (AdicEtaleGeometry §A1.17).

## Roadmaps this one depends on that are still pull requests

- TwistedBundlesAndHermitianPencils
- TwistedBundlesAndHermitianPencilsPartII
- RankGapsOnThickCrosses

DivisorClassesOnSurfacesOverFiniteFields, also a pull request and later in the merge order, is cited
in prose only. It appears in the Summary, in Conventions (iv) and in Scope and ownership, at its
§§8.4 and 10.6. It is not a supplier: it appears on no *Needs:* line and in no contract, and the
depcheck reports no edge to it.

No id this README cites is defined only by an open revision. The overlap report listed
SchemeAndStackFoundations §5.14 under that heading because pull request 6898 defines a §5.14. This
roadmap cites the §5.14 that its own branch adds (commit `ea6c968`), not that one.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, and it is carried unchanged:

- it has one module docstring, titled "Twisted bundles and hermitian pencils, part III: target
  signatures";
- it has the namespace and no declaration;
- it has two imports, `Mathlib.AlgebraicGeometry.Sites.Etale` and
  `TauCeti.CategoryTheory.Sites.SheafCohomology.Relative`, and both exist at the pins.

The docstring says why no headline theorem is statable, and I re-checked that claim at the pinned
Tau Ceti:

- `TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean` has `j_! ⊣ j^*`, exactness, the
  stalks, `j^* j_! ≅ 𝟭` (`smallEtaleExtensionByZeroCompSmallEtalePullbackIso`) and vanishing off the
  image. No file at the pin has the base change `f⁻¹ j_! ≅ j′_! f′⁻¹` along a morphism of schemes.
  A grep of the pinned Tau Ceti for `smallEtaleExtensionByZero` outside that file finds only
  constructibility results. So the pullback of relative classes, which 18.1–19.2, 23.3–23.4 and
  25.1 need, cannot be formed.
- `CategoryTheory.Sheaf.relativeH'` (`Relative.lean`) is relative cohomology of one morphism within
  one site. Its `map` stays in that site, so no restriction from `H^q_S(Y)` to `H^q_{S∩E}(E)` along a
  closed immersion exists, which 22.4 needs.
- There are no flags, no panels and no étale Kummer class at the pin.

EtaleCohomologyFoundations §0.7 does plan the base change of extension by zero, as a target of that
roadmap. The docstring's statement about the pins is therefore accurate.

## Supplier replacements and duplication removals

None. I swept main and the open roadmap pull requests by object with `roadmaps grep`, using these
terms: dilatation, Néron blow-up, proper excision, abstract blow-up square, marked cover, echoes,
dilated families, deformation data, geometric deformation statement, curve-zero.

- "Proper excision", "echoes" and "dilated famil" occur nowhere else.
- "Curve-zero" occurs only in TwistedBundlesAndHermitianPencils, the supplier of §4.4.
- "Geometric deformation statement" occurs only in TwistedBundlesAndHermitianPencilsPartII, which
  names this roadmap as its owner ("belong to TwistedBundlesAndHermitianPencilsPartIII; this
  roadmap states none of them").
- On main, "dilatation" in the algebraic sense occurs in two places:
  - NeronModelsAndSemistableAbelianVarieties, in a prose pointer to SchemeAndStackFoundations
    §§4.11–4.13 (blow-ups along closed subschemes of a special fibre);
  - an example in FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII.

  Neither states the dilatation of a section by a section of a line bundle on a base, so
  SchemeAndStackFoundations §5.14 duplicates neither.
- Tau Ceti's `TauCeti/AlgebraicGeometry/Blowup/Dilatation.lean` has only the affine chart
  (`existsUnique_comp_affineBlowup_eq_iff`). §5.14 already cites it as the affine form of the
  comparison.

Ownership against the open pull requests listed in the brief was checked as above, and so were
pull requests 7673, 7685, 7915 and 8015, read through `roadmaps show`. No declaration of
`Suggested.lean` borrows another roadmap's name, since there is none.

## Edits made in the port (package → port)

The README is the package README with these changes. The package README was already in the upstream
order: Summary, Conventions, Layers 1–3, Downstream consumers, Scope and ownership, Exact supplier
contracts, References.

1. **Needs lines cite the added supplier sections by id.** This was note N02 of the accepted review;
   the fix round of red-team round 1 had deferred it until the sections stood in their suppliers.
   Now that `ea6c968` adds them, the lines read:
   - 17.4: "EtaleCohomologyFoundations §§F.2.8 and F.3";
   - 18.2: "EtaleCohomologyFoundations §F.2.8";
   - 21.1 and 21.2: "SchemeAndStackFoundations §5.14";
   - 22.4: "AdicEtaleGeometry §§A1.0.4 and A1.17; SchemeAndStackFoundations §§0.12, 0.13, 0.14 and
     5.14".

   The Dependencies paragraphs already used these ids. The section check passes with them
   (0 findings).
2. **22.1(b) says how the excision applies.** This was small correction C03 of the accepted review.
   PurityForFlatCohomology §0.2 states excision along étale maps for fppf cohomology with supports,
   and compares supported fppf cohomology of a smooth commutative group scheme with étale cohomology
   with supports (its bullet on smooth group schemes, coefficients ℤ). The clause now reads: "applied
   to the constant group scheme ℤ/n, which is étale, through the comparison of its supported fppf
   groups with étale cohomology with supports stated there".
3. **Scope and ownership names the roadmap before two bare ids.** These were "(§5.5)" in the
   SchemeAndStackFoundations bullet and "§A1.0.4" in the AdicEtaleGeometry bullet. They now read
   "SchemeAndStackFoundations §5.5" and "AdicEtaleGeometry §A1.0.4", so that no tool reads them as
   this roadmap's ids.

The accepted review's other remarks were already settled in the package:

- C01 (the DivisorClassesOnSurfacesOverFiniteFields ids) is applied: §10.6 and §8.4.
- C02 is a note on the three adders of §5.14; see "Unresolved".
- N01 (dated wording) is applied.
- N03 was applied differently in FIX-RT~1: the contract line says "for 22.4 and for a Check of 22.1".
- The review's question asked which section states that torsion étale cohomology satisfies h-descent.
  The README cites PrismaticCohomology §2.0, and that section on main states it ("For a torsion étale
  sheaf `G` on a base, `X ↦ RΓ(X_ét,G)` satisfies arc descent and excision"). Arc descent implies v-
  and h-descent, and ArcTopologyAndDescent §1.4 turns h-descent into excision for abstract blow-up
  squares with affine base. The sentence is a comparison only, and it is correct.

`metadata.toml` is `topic = "math.AG"`, `core = true`: algebraic geometry, a core area. This matches
EtaleCohomologyFoundations and AdicEtaleGeometry on main.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.4 | EtaleCohomologyFoundations §F.2.8 | this branch, `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, `### F.2.8 Proper excision`, end of Layer EC.4 | yes | homotopy cartesian square and long exact sequence for a proper g that is a universal homeomorphism over X ∖ Z, any K in D⁺ of torsion sheaves, no noetherian hypothesis; used with K = ℤ/n |
| 17.4 | EtaleCohomologyFoundations §F.3 | main, same file | yes | torsion cohomology of a finite k-scheme vanishes in positive degrees over separably closed k |
| 18.2 | EtaleCohomologyFoundations §F.2.8 | as for 17.4 | yes | the long exact sequence, natural in the square |
| 21.1 | SchemeAndStackFoundations §5.14 | this branch, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, `### 5.14 Dilatations of a section by a section of a line bundle on the base`, end of Layer 5 | yes | the universal property; (a) uniqueness, (b) restriction to opens and rescaling |
| 21.2 | SchemeAndStackFoundations §5.14 | as above | yes | (a) existence as {x = δ·u} in the total space, (c) good locus and zero scheme, (d) local form for a regular pair, (e) flatness and finiteness of b |
| 22.1 | PurityForFlatCohomology §0.2 | main, `### 0.2 Flat cohomology with supports` | yes | étale excision for fppf cohomology with supports, and its comparison with étale cohomology with supports for a smooth commutative group scheme, applied to ℤ/n |
| 22.4 | AdicEtaleGeometry §A1.17 | this branch, `TauCetiRoadmap/AdicEtaleGeometry/README.md`, `### A1.17 uniform approximation over a base`, end of Layer A1 | yes | p^h ∈ H + J, and approximation modulo p^(n−h) for n > 2h over every henselian (V, pV) with p a nonzerodivisor, h depending only on the presentation |
| 22.4 | AdicEtaleGeometry §A1.0.4 | main | yes | approximate solutions over a henselian pair (V, tV) |
| 22.4 | SchemeAndStackFoundations §§0.12, 0.13, 0.14 | main | yes | henselisation of a pair as a filtered colimit of étale algebras, its flatness, henselian pairs |
| 22.4 | SchemeAndStackFoundations §5.14 | as for 21.1 | yes | (d) local form `Spec O[u]/(δu − x)` |

The other supplier sections are unchanged from the accepted package. I opened each again at main or
at the open head:

- TwistedBundlesAndHermitianPencils at 2c3f882: Conventions; §§1.1, 3.1, 4.3, 4.4 and 4.5.
- TwistedBundlesAndHermitianPencilsPartII at ebd44f1: §§1.1, 1.2, 2.2, 2.3 and 3.1 (gauges as pairs
  (L_g, t_g), good locus where t_g generates); §§3.2 and 4.3.
- RankGapsOnThickCrosses at 0eaa575: §§1.1, 1.2 and 1.4; Conventions.
- DivisorClassesOnSurfacesOverFiniteFields at 6ef3960: §8.4 (J7) and §10.6.
- On main:
  - EtaleCohomologyFoundations §0.7: supports, Mayer–Vietoris, and extension by zero along étale
    maps with base change as a target;
  - PrismaticCohomology §2.0;
  - ArcTopologyAndDescent §§1.3 and 1.4.

## Unresolved

- **SchemeAndStackFoundations §5.14 has three adders:**
  - this branch (dilatations);
  - pull request 6898 (`### 5.14 Segre classes of cones and of closed subschemes`);
  - the board package DonaldsonThomasTheoryDictionary.

  Main, as `roadmaps grep` reads it (5dff86a), still has no §5.14. The second of these to merge
  renumbers its addition and its citations. This README cites §5.14 in 21.1, 21.2, 21.4, 22.4,
  Conventions (iv), Downstream consumers, Scope and ownership and the contracts.
- **The Summary is long.** It runs to about 790 words, against the roughly 500 the brief suggests for
  a long roadmap. Most of the length is the four headline theorems, each stated with its full
  hypotheses. Each review accepted it, and I did not cut text that reviews had settled.

## Adversarial pass

This pass was run on the ported text. Λ = ℤ/n; k is algebraically closed unless stated.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions (i), sign and dependence of c₁^ζ | n = 3, u = 2; n = 5, u = 2 | 2⁻¹ = 2 in ℤ/3, so u and u⁻¹ agree; 2⁻¹ = 3 ≠ 2 in ℤ/5, so c₁^(ζ∘2)(O(1)) = 3·c₁^ζ(O(1)) | the Check separates the two conventions at n = 5 only, as it says | none |
| 17.1 marked covers | t ↦ t² on ℙ¹, char ≠ 2, U = 𝔾_m, φ = 0; U = ∅ | e = 2; fibre over 1 is {1, −1}; W = 𝔾_m ∪ {0} = 𝔸¹, open. With U = ∅, W = {m}, a closed point of an irreducible curve, not open | (a) holds; no marked cover for U = ∅ | none |
| 17.2 extension | n = 1; Z = X; (ℙ², line) constant over S | all groups 0; j : ∅ → X gives j_! = 0, so H² = 0 on both sides; projection then fibre inclusion = id | extends in each case | none |
| 17.3 one affine fibre | ℙ² ∖ line; ℙ² ∖ conic; ℙ² ∖ ∅ | 𝔸²; the complement of a section of O(2), affine; ℙ² proper of dimension 2, not affine | Checks hold | none |
| 17.4 | normalisation of the nodal cubic, Z = node; Y = Spec k, X elliptic, U = ∅ | H¹: Λ → 0 onto; H²: Λ → 0 ⊕ Λ injective. Control: H¹(pt) = 0 → Λ² not onto for n > 1 | (b), (c) hold; g(X) ∩ U ≠ ∅ needed | none |
| 17.5 | P a nodal cubic, degree 1; P = ℙ², h the line class mod 2 | loop class ≠ 0 in H¹(P) ≅ Λ while H¹(ℙ¹) = 0, so the degree-1 analogue fails; h restricts to 1 on a line, so h does not vanish on curves | statement stays in degree 2; Checks hold | none |
| 17.6 | 𝔾_m, m = 1, F = pushforward of ℤ/2 along t ↦ t² (char ≠ 2) | stalk (ℤ/2)², global sections ℤ/2, germs = diagonal, 2 of 4 elements; F is not constant off m (the cover stays connected) | the hypothesis is needed | none |
| 18.2 descent (18.1 its case) | f = id; (ℙ², smooth conic), n = 2, char ≠ 2; n = 1 | H¹(conic) = 0 and H²(ℙ²) → H²(conic) is ×2 = 0, so H²(P, ∂P) = ℤ/2 with π(v) = h; h is 1 on a line, so the curve-zero subgroup is 0. n = 1: all 0 | statement holds; a relative class is not taken for a curve-zero one | none |
| 18.2, route "Dimension" | generic point η of P | f(η) ∈ ∂Q would give η ∈ ∂P (dim 1) against dim P = 2; f(η) ∈ V as η generizes x and V is open | f⁻¹(Z) ⊊ P has dimension ≤ 1 | none |
| 19.2 extension (19.1 its case) | constant (ℙ², line) over S; Legendre family, n = p > 2 | H⁰(ℙ²) → H⁰(line) and H²(ℙ²) → H²(line) are bijective and H¹ = 0 on both, so R⁰ = R¹ = R² = 0, constant, and the identity cover extends. n = p: H¹(E_λ; ℤ/p) is ℤ/p ordinary, 0 supersingular | route holds; n invertible used in step (2) | none |
| 20.1 paths | product path, j = 0, 1, 2; τ = σ² | dim_k k[τ]/(τ^j) = 0, 1, 2; τ = σ² gives jets X_(2j), the first nonreduced | Checks hold | none |
| 20.2 dilated families | Δ = O(−1) on ℙ¹; constant family | h⁰(O(−1)) = 0, so δ = 0 and deg Δ = −1 < 0, excluded; H ⊗ H_x⁻¹ = O = π^*O | Checks hold | none |
| 20.3 evaluations | a place with δ(c) = 0 | ι_1^*π^*δ = δ(c) = 0 ≠ 1 | no evaluation there | none |
| 20.4 travels | deg Δ = 1, κ = 0; conic u² + v² + w² = 0 over ℝ; constant family, deg Δ = 0 | 1 ≤ 0·e false; a real point forces u = v = w = 0, so 0 places; 0 ≤ 0·e | Checks hold | none |
| 20.5 painted flags | a corner section σ | σ^*m_(b,j) = t_g·δ_(ij), read as δ_(ij) through the trivialisation; without it the marks are sections of L_g, not of O | (a)–(c) hold | none |
| 21.1 dilatations | x = v, δ = t^N; x = 0, δ = t; rescaling by a = 2 | k[t, v, u]/(t^N u − v) ≅ k[t, u]; k[t, u]/(tu) against the blow-up k[t] of (t); (2t)·(u/2) = t·u, so y ↦ (b^*a)⁻¹y | the universal property is the intended one; (c) has the right direction | none |
| 21.2 | I = (t, v) in k[t, v]; x = 0 | I^n/I^(n+1) free of rank n + 1 over O/I = k, flat over A/δ = k[t]/t, so each I^n and their colimit k[t, u] are flat over k[t]; x = 0: u is a nonzero element killed by t | flatness needs x regular; holds without a noetherian T | none |
| 21.3/21.4 hulls | unit ink, r = id, δ = 1 | h = 1, H_x = H, marks f^*m; the hull is M.X | Check holds | none |
| 22.1 echoes | origin in 𝔸¹, S = Y; {0, 1}; n = p | H⁰: Λ → Λ bijective, higher groups 0; Λ → Λ² not onto for n > 1; t ∉ {f^p − f} by degree, so H¹(𝔸¹; ℤ/p) ≠ 0 against 0 | Checks hold | 22.1(b) clause added (C03) |
| 22.2 echoes on pairs | S = Y; S = ∅ | Y′ = ∅: H^q(Y, E) = 0 iff H^q(Y) → H^q(E) bijective, by the sequence of the pair; S = ∅: u = id | Checks hold | none |
| 22.3 depth | good(g) = B | δ = (r^*g)^N near bad(δ) makes δ generate there, so bad(δ) = ∅ | every x is deep | none |
| 22.4 depth statement | X = B × 𝔸¹_v, x = v, g = t | A_α/(x) = O(U) with no variable: H + J = (1), h = 0, N₀ = 1. H²_(t=0)(𝔸²) = H¹(𝔾_m × 𝔸¹) = Λ(−1) = H¹(𝔾_m) = H²_0(𝔸¹); H¹_(t=0) = 0 on both sides; H^q = 0 for q ≥ 3 | N₀ is fixed before C, r, δ, n; the Check agrees | none |
| 22.4, route step (4) | O_W/q^(m+1) → O_Z/q^(m+1) | the subobjects q^m O/q^(m+1) ≅ O/q map by j_0^*, an isomorphism; the quotients by induction; the five lemma gives an isomorphism, as j is over W′ and commutes with q^m | the local flatness criterion applies | none |
| 23.1 docks and fairness | z² = xy − b·w², char ≠ 2 | for b ≠ 0, the conic xy − bw² has nonzero determinant b/4, so the fibre is smooth; for b = 0, the gradient (−y, −x, 0, 2z) vanishes at (0:0:1:0) | (c) needs the smooth fibre | none |
| 23.2 routes | u = id_B, c = o | the route is M restricted to an affine neighbourhood of o | Check holds | none |
| 23.4 travel (23.3 its case) | e = 3, N·deg Λ_g = 4, μ = 2; degenerate case F = {a}, unit ink, r = id | deg Δ = 3·4 − 2 = 10 ≤ 12; μ = N, Δ = O(Na) ⊗ O(−Na) = O, δ = σ_a^N σ_a^(−N) = 1, deg Δ = 0 ≤ κ = N | clipping sign and bound correct; good(δ) = r⁻¹(U) ∪ {m} = W | none |
| 24.1 deformation data | L = H_x on S.X | H_x restricted to the curve D_S is ample, so of positive degree, hence not trivial | the Check holds | none |
| 24.2 sufficiency | n = 5, u = 2; n = 1; m = 0 | u⁻¹ = 3, so the digits serving ζ at r′ = 3r serve ζ∘2 at r; gcd(0, 1) = 1 and gcd(0, 5) = 5; the empty product gives c·π(α) = 0 | Checks hold | none |
| 25.1 geometric deformation | p = 2, e = 1; p = 3, e = 2; t = 0 | d = 3; d = 10; ℓ⁰ = 1, both groups 0, but the transport clause still asks for a travel | d ≥ 2; one datum for all t | none |
| EtaleCohomologyFoundations §F.2.8 (addition) | nodal cubic; Z = ∅; inclusion of the origin in 𝔸¹ | coker((a, b) ↦ (a − b, a − b)) on Λ² is Λ = H¹(Y); Z = ∅ gives topological invariance; control: K → i_*i^*K has stalks Λ and 0 at 1 | the statement and its Checks hold | none |
| AdicEtaleGeometry §A1.17 (addition) | ℤ[X]/(X² − 7) with p = 14, p = 2, p = 1 | X·2X − 2(X² − 7) = 14, so h = 1; mod 7, H + J = (2X, X²) = (X), a proper ideal of 𝔽_7[X], while 2 is a unit; (V, V) henselian forces V = 0 | (a) and the Checks hold | none |

## Filed text

| filed section | where in the roadmap | how |
|---|---|---|
| Scope (statement or topic) | Summary; Downstream consumers; Scope and ownership | reworded |
| What the statuses mean | Conventions (v) | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | cited, with each filed id followed to the id its text has now (by Conventions (vi) the filed §n(x) is §n.j): Part I §4(c)–(d), §4(e) and §3(a) → TwistedBundlesAndHermitianPencils §§4.3, 4.4, 4.5 and 3.1; RGTC §1(a)–(b), §1(d) → RankGapsOnThickCrosses §§1.1, 1.2 and 1.4; Part II §§7, 8, 10(d), 11, 12, 13(d) and 16 → TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2(d), 2.3, 3.1, 3.2(d) and 4.3; DCS §5(b) → DivisorClassesOnSurfacesOverFiniteFields §10.6, in prose; the other roadmaps at the filed ids |
| Conventions (i) | Conventions (i), (v); Provenance | reworded: the filed universe-0 case is a target beside the one-universe form, and the "proved" status refers to it |
| Conventions (ii)–(v) | Conventions (ii)–(v); painted flags as 20.5 | reworded; the class inputs of (iv) are cited theorems at their homes |
| §17(a)–(c) | 17.1–17.3 | same (reworded) |
| §18 | 18.1 (as filed); 18.2 general form; route Steps A and B as 17.4 and 17.5; Step C in the route of 18.2 | same / reworded. The filed Needs addition (proper excision) is EtaleCohomologyFoundations §F.2.8, now cited by id on the *Needs:* lines of 17.4 and 18.2 |
| §19 | 19.1 (as filed); 19.2 general form; route step (5) as 17.6 | same / reworded |
| §20(a)–(d) | 20.1–20.4 | same (reworded) |
| §21(a)–(d) | 21.1–21.4 | same (reworded); §21(b) keeps its filed hypotheses. The filed addition (dilatations) is SchemeAndStackFoundations §5.14, now cited by id on the *Needs:* lines of 21.1 and 21.2 |
| §22(a)–(d) | 22.1–22.4 | same (reworded); the filed citation of étale excision is PurityForFlatCohomology §0.2, and 22.1(b) now says how it applies. The filed addition (uniform form over a base) is AdicEtaleGeometry §A1.17, now cited by id on 22.4's *Needs:* line |
| §23(a)–(c) | 23.1–23.3; 23.4 general form | same (reworded) |
| §24(a)–(b), Check | 24.1–24.2 with its Checks | same (reworded) |
| §25 | 25.1; "Where it is consumed" in Scope and ownership | same (reworded) |
| §26 | Scope and ownership, "Comparison with the manuscript" | moved; printed numbers and pages instead of LaTeX lines |
| Relation to DivisorClassesOnSurfacesOverFiniteFields | Scope and ownership, same heading | corrected: RT-TwistedBundlesAndHermitianPencilsPartIII~1a/F02. Filed: "Its §7 states … the joint … and gives the geometric deformation statement as its Lean locator; its §11 counts that statement among the seven inputs of the exclusion term". Now: that roadmap states J7 at §8.4 with the manuscript's locators, and the count of seven is attributed to the formal library (UniformBound.lean, instance exclusion; TateSurface.lean) and TwistedBundlesAndHermitianPencils §4.5, Checks |
| Why it matters (end goal) | Summary, first two sentences | same: the Tate conjecture for divisors on surfaces over finite fields (TwistedBundlesAndHermitianPencils) and, through it, finite Ш and the rank and leading-coefficient formula (DivisorClassesOnSurfacesOverFiniteFields), with Parts IV and V between |

No filed statement is dropped. There is no `NOT CARRIED` row. The statuses are carried as filed:

- definitions;
- T1;
- T2: 19.1, 21.4, 22.4, 23.2, 23.3;
- applied: 21.2;
- "proved in the collection's Lean development": 18.1, 19.1, 21.2, 21.4, 22.2, 22.4, 23.2, 23.3,
  25.1.

## Beyond the filed text

This port adds three things:

- *Needs:* lines that cite EtaleCohomologyFoundations §F.2.8, SchemeAndStackFoundations §5.14 and
  AdicEtaleGeometry §A1.17 by id;
- one clause in 22.1(b) on how PurityForFlatCohomology §0.2 applies to ℤ/n;
- roadmap names before two ids in Scope and ownership.

Everything else beyond the filed text is the accepted package's, as its reports list:

- the general forms 18.2, 19.2 and 23.4;
- the sections 17.4–17.6 and 20.5, and clauses (a)–(c) of 23.1;
- the Checks;
- the three supplier units;
- the supplier contracts and Downstream consumers;
- the comparisons with ArcTopologyAndDescent, PrismaticCohomology §2.0 and PerfectoidQuotientsPartII
  §Q7.5;
- the citations of SchemeAndStackFoundations §0.20 and of Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`.

## Doubts about the filed text

None new. The earlier ones stand:

- Filed §21(b) assumes r flat and T locally noetherian. The route through SchemeAndStackFoundations
  §5.14(e) uses neither, so the statement is kept as filed, and the README says which hypotheses the
  route uses.
- Filed §20(b) admits δ = 0. Such a dilated family has no evaluation.
- The "proved in the collection's Lean development" statuses rest on instances in the formal library
  (SurfaceTate/TransportProof.lean, SurfaceDeformation/Main.lean, supplied at
  Assembly/TateSurface.lean). I did not open them in this port. The statuses stay.


Pull request: #8113 (roadmap/twisted-bundles-and-hermitian-pencils-part-iii at a6d41fb)
