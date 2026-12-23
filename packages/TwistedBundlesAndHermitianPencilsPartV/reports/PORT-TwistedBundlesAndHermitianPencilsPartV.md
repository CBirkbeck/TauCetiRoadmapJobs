# PORT-TwistedBundlesAndHermitianPencilsPartV

## Checks

- Branch: `roadmap/twisted-bundles-and-hermitian-pencils-part-v`, created at `6531a52` (the worker's
  commit applying the six supplier additions to `TauCetiRoadmap/SchemeAndStackFoundations/README.md`).
- Head commit: `8aaf129967b7e3f8c0b01580ffc2e13e004bddca`, "TwistedBundlesAndHermitianPencilsPartV:
  roadmap (README, Suggested.lean, metadata)". It adds only
  `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartV/{README.md,Suggested.lean,metadata.toml}`.
- Build (`lake build TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartV.Suggested`):
  `Build completed successfully (12088 jobs).` Warnings: 0 (the file declares nothing, so there is
  no `sorry` warning either).
- Push gate summary line:
  `gate TwistedBundlesAndHermitianPencilsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- Dependency check (`gate --depcheck … --movable`), whole output:

  ```
  depcheck: 94 roadmaps, 410 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line.
- Section check (`gate --sections … --base origin/main`), whole output:

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIV (#8224 at 8fbc132); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); RankTestsAndBlockApproximation (#7661 at 1531293)
  sections: 0 finding(s) against 64174d6fef27 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- Citation resolver (`roadmaps resolve`) on the ported README: one lead,
  "RankTestsAndBlockApproximationPartII §§4.1: no roadmap RankTestsAndBlockApproximationPartII on main
  or in an open pull request". Checked: that roadmap is an accepted package on the board with no pull
  request yet; its §§4.1–4.4 and 6.4 exist in the package README and state what 11.2 uses (under
  Unresolved). No Lean name found nowhere.
- Library names: every backticked library declaration of the README and of the module docstring was
  elaborated once by a temporary `#check @…` block in `Suggested.lean` (19 names: `Nat.gcd_eq_gcd_ab`,
  `Nat.div_add_mod`, `exists_nat_pow_near`, `Matrix.det`, `AlgebraicGeometry.Smooth`, `.Flat`,
  `.IsFinite`, `.IsAffineHom`, `AlgebraicGeometry.Scheme.iterateFrobenius`, `…_naturality`, `…_add`,
  `…exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`,
  `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`, `…pushforwardTensorPullbackIso`,
  `…finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `TauCeti.AlgebraicGeometry.InvertibleSheaf`,
  `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`,
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`); all resolved, and
  the elaborated types agree with what the README says of them (e.g. the affine factorisation asks
  `I ^ 2 = ⊥` and `0 < n`; `exists_nat_pow_near` gives `y ^ n ≤ x < y ^ (n + 1)`). The block was then
  removed. `Suggested.lean` declares nothing, so the `#check @name` comparison of this roadmap's own
  declarations has nothing to compare; nothing changed.
- `metadata.toml`: `topic = "math.AG"`, `core = true` (algebraic geometry, a core area), as in the
  folders on main (compared with NashBlowups and SchemeAndStackFoundations).

## Draft pull request body

This roadmap serves the Tate conjecture for divisors on smooth projective schemes of dimension at most
two over a finite field (line-bundle classes span the Frobenius-fixed part of `H²(X_F̄, ℚ_ℓ(1))`) and,
through it, the finiteness of Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula for
abelian varieties over global function fields, the two theorems that DivisorClassesOnSurfacesOverFiniteFields
states given named inputs. They are reached through TwistedBundlesAndHermitianPencils, which deduces
the first from its exclusion statement, a uniform bound on Brauer images of relative classes on
surfaces over an algebraic closure of 𝔽_p. As the fifth part of that series, this roadmap proves the
exclusion statement from injectivity at the generic point, bounded exponent of boards
(RankGapsOnThickCrossesPartII), the geometric deformation statement
(TwistedBundlesAndHermitianPencilsPartIII) and compression, and it proves the three endpoint
statements that TwistedBundlesAndHermitianPencilsPartIV states and uses: goodness of Frobenius
pushforwards on the thickenings D_m of a panel and on the jets of its paths (over every perfect field),
vanishing on dilated families (over every perfect field), and availability of jet templates sampling
every admissible family of cochain gerbes (over every algebraically closed field). With the extraction
statement of RankTestsAndBlockApproximationPartII these give, through TwistedBundlesAndHermitianPencilsPartIV,
the compression statement with no hypothesis. The routes rest on general lemmas built here: returns
from jets (the absolute Frobenius of a jet factors through its closed fibre), lifts of roots of
twisted lines along returns, rounding of charges by Euclidean division of digits, a uniform regularity
budget, comparison at marked points, stabiliser bundles that lift to every jet after every twist in a
lattice, and one vector bundle on a curve tracking every line bundle of degree zero; regularity under a
fixed pull-back is stated as a section of its own. Six general facts on schemes (Frobenius through a
thickening, general position and covers by unit loci, generation along thickenings, negative twists
and kernel bundles on curves, simultaneously nonspecial twists, deformation with fixed determinant)
are new sections at the ends of their layers of SchemeAndStackFoundations. None of the headline
theorems is statable at the pins (no panels, paths, cochain gerbes or boards in either library), so
`Suggested.lean` states none and its docstring records what each lacks.

## Roadmaps this one depends on that are still pull requests

Cited in `*Needs:*` lines or supplier contracts, read at their open heads:

- TwistedBundlesAndHermitianPencils
- TwistedBundlesAndHermitianPencilsPartII
- TwistedBundlesAndHermitianPencilsPartIII
- TwistedBundlesAndHermitianPencilsPartIV
- RankGapsOnThickCrosses (also the supplier, in its own pull request, of the sections of
  SchemeAndStackFoundations Layers 0 and 2 and AlgebraicModuliForArithmeticGeometry Layer 1 that this
  README cites by layer and title)
- RankGapsOnThickCrossesPartII
- RankTestsAndBlockApproximation
- PlanarPricesInPositiveCharacteristic

Not yet a pull request: RankTestsAndBlockApproximationPartII (an accepted package on the board; cited
in 11.2 for its §§4.1–4.4 and 6.4). It must reach a pull request, and merge, before this one.

Cited but not a dependency: DivisorClassesOnSurfacesOverFiniteFields (still a pull request), named in
the Summary, under Downstream consumers and in the comparison under Scope and ownership; no section of
this roadmap needs it.

The six SchemeAndStackFoundations sections are already applied on this branch (commit `6531a52`); the
README cites them as §§0.32, 2.26, 2.27, 3.9, 3.10 and 4.26.

## What moved from the Lean to the README

Nothing: the package's `Suggested.lean` already declared nothing (no headline is statable at the pins;
the docstring names, for each of the five headlines, the carriers the pins lack), so there was no
padding, sorry'd data or API lemma to move. Changes to the file:

- the module docstring rewrapped so that no line exceeds 100 columns (the review's format note N04;
  the one identifier longer than a line now stands on its own line);
- imports: I removed the two `TauCeti.*` imports, since nothing in the file uses them, but the gate then
  refused the file (`no-imports=1`: "line 1: no import line"), so they are restored as in the package
  (`TauCeti.AlgebraicGeometry.Frobenius.Iterate` and `TauCeti.AlgebraicGeometry.VectorBundle.Degree`,
  the modules of the two declarations the docstring names). Both exist at the pin and were built.

## Supplier replacements and duplication removals

None. Nothing the README states is in Mathlib or the pinned Tau Ceti (the Tau Ceti affine factorisation
`exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` is the special case `I² = 0`, positive exponent,
affine base of SchemeAndStackFoundations §0.32 and is cited as such). The duplication sweep (below)
found no second owner on main or in an open pull request of any object this roadmap owns, so "Scope and
ownership" records no removal.

## Edits made in the port (package → port)

The package README was already in the house order (Summary, Conventions, Layers 0–4, Downstream
consumers, Scope and ownership, Exact supplier contracts, References), so no reordering was needed.
Each edit, with the reason:

1. Summary: the scheme of the Tate statement is now named (X was used undefined); the chain names
   injectivity at the generic point among the inputs of the exclusion statement (12.3 takes it); "for
   every m ≥ 1" in the good-pushes headline and "n ≥ 1" in the compression headline, as in 3.1 and
   11.2; the neighbour paragraph names the roadmaps in full (it read "Part III", "Part IV", "its Part
   II") with one clause each, and SchemeAndStackFoundations for the general facts.
2. Citations of TwistedBundlesAndHermitianPencilsPartIII written in the house form `§20.1`, `§20.2`,
   `§24.1`, `§24.2`, `§25.1` (they read "TwistedBundlesAndHermitianPencilsPartIII, its section 20.1");
   all exist at its head. "the endpoint sheet of its section 4.3 … is named in prose only" now reads
   that the endpoint sheet of TwistedBundlesAndHermitianPencilsPartII §4.3 is used by no statement here.
3. The review's N02: the citations of TwistedBundlesAndHermitianPencilsPartIV were already signed; those
   of RankTestsAndBlockApproximationPartII stay unsigned, because the signed form is refused while that
   roadmap has no pull request (tested on a scratch copy: five `UNRESOLVED: … no roadmap has that name`
   lines). TwistedBundlesAndHermitianPencilsPartIV's own port uses the same unsigned form for it.
4. The review's N03: the Check of 4.1 now says "Δ = O_C with its section δ = 1", and Conventions (iv)
   lists the section δ among the data of a dilated family (TwistedBundlesAndHermitianPencilsPartIII
   §20.2 has it).
5. The review's N01 was already applied in the package (12.1 and 12.2 say "a private lemma, reached
   through exclusion_of_boundedExponent").
6. 3.1 and 4.1: TwistedBundlesAndHermitianPencilsPartIV §§3.1 and 3.2 define the push and dilation laws
   with k algebraically closed, while 3.1 and 4.1 prove them over a perfect field; the opening sentence
   now says "the four conditions of the push laws of … §3.1, which that section states over an
   algebraically closed field". The conditions were already listed in full, so the statement is
   unchanged.
7. 4.1: the definition of torsion-free over C names the morphism f it uses.
8. 12.1, route: "X is smooth and integral over k, hence noetherian" needs X quasi-compact; it now says
   X is projective, smooth and integral (a board is a panel with X and D smooth, RankGapsOnThickCrosses
   §1.3, already in its Needs), and §0.4 of Part IV is "the case of its §0.7 for smooth integral schemes
   of finite type", as that section states it.
9. 1.1, Check: the product-path Check said ρ is "F_a^X followed by nothing more than the projection",
   the wrong order; it is the projection followed by F_a^X (ρ = F_a^X ∘ pr_X, as the Check's formula
   already said).
10. 7.2, Check: the n = 1 Check ("every T with curv T = 1 is small … when T·tl(C) = 1") assumed the
    conclusion; it now computes that for n = 1 smallness means T·tl(C) = 1, and derives curv T = 1.
11. Timeless wording: "Six sections are added with this roadmap …" now reads "Six sections of
    SchemeAndStackFoundations, at the ends of their layers, state general results that the routes above
    use"; the downstream-consumer bullet no longer offers SchemeAndStackFoundations's sections as this
    roadmap's.

## Unresolved

- **RankTestsAndBlockApproximationPartII has no pull request.** 11.2 cites its §§4.1–4.4 and 6.4 in the
  unsigned form `RankTestsAndBlockApproximationPartII 4.1, …` on its `*Needs:*` line and in the
  Dependencies of Layer 3. When that roadmap's pull request opens, both lines should become
  `RankTestsAndBlockApproximationPartII §§4.1, 4.2, 4.3, 4.4 and 6.4`. Until then the dependency check
  does not see this edge; the worker should name the roadmap in the merge-order paragraph.
- **Shared SchemeAndStackFoundations ids (the review's C01).** Other open pull requests and board
  packages add their own units under §0.32, §2.26, §2.27, §3.9 and §4.26 (overlap report). The second
  to merge renumbers its addition and its citations. In this README every citation of §0.32, §2.26,
  §2.27, §3.9, §3.10 or §4.26 means this roadmap's unit, and the sections that RankGapsOnThickCrosses
  adds to SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry (at its head SSF §§0.32,
  0.34, 2.26, 2.28, 2.29 and AMAG §1.8) are cited by layer and title only, so that no id is ambiguous.
  The section check accepts these as layer-level edges. Once RankGapsOnThickCrosses lands, they can be
  replaced by the ids those sections then have.
- **0.1 belongs in AlgebraicModuliForArithmeticGeometry Layer 1**, after the section on regularity
  with uniform constants that RankGapsOnThickCrosses adds there. While that section exists only in an
  open pull request, 0.1 stays here as a section of its own (the README says where it belongs).
- **TwistedBundlesAndHermitianPencilsPartIV still calls this roadmap "planned"** (its Conventions (vi),
  the statuses of 2.4, 3.1 and 3.2, and its Downstream consumers). Updating that is for a revision of
  that roadmap, not this port.
- **Formal library not opened in this port.** I did not open OAI26lib; the locators and statuses are
  those of the accepted package, whose review read fifteen targets at their locators.

## Ownership against open work

The duplication sweep was done by object with `roadmaps grep` over the 459 open roadmap pull requests
at their heads and every roadmap on main, then by reading the closest roadmaps of the overlap report
(TwistedBundlesAndHermitianPencilsPartIV, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII,
TwistedBundlesAndHermitianPencilsPartIII, TwistedBundlesAndHermitianPencilsPartII) at their heads.

| object (section) | searched for | result |
|---|---|---|
| stabiliser bundles (9.1) | `Steiner bundle`, `stabili[sz]er bundle` | no match anywhere |
| kernel bundles of evaluation (SSF §3.9, used in 10.1) | `syz(`, `syzygy bundle`, `kernel bundle` | only differential-geometric kernel bundles (SmoothBundlesConnections, IndexTheory, LieGroupoidsPoisson, …); unrelated |
| simultaneously nonspecial twists (SSF §3.10) | `nonspecial` | representation-theoretic or Enriques-surface uses; AlgebraicCurves places nonspecial-divisor refinements outside its scope |
| deformation with fixed determinant (SSF §4.26) | `prescribed determinant`, `fixed determinant` | Galois deformations with fixed determinant only; unrelated |
| regularity under a fixed pull-back (0.1) | `fixed pull-back`, `regularity under` | no algebraic-geometric statement |
| exclusion from bounded exponent (12.1–12.4) | `bounded exponent` with `exclusion`/`Excl` | only TwistedBundlesAndHermitianPencilsPartIV's consumer note, which assigns it to this Part |
| availability, jet templates (11.1) | `jet templates`, `Avail(k)` | TwistedBundlesAndHermitianPencilsPartIV only, which defines the statement and assigns its route here |
| Frobenius pushes (3.1) | `Frobenius push` | RankGapsOnThickCrossesPartII Layer 15 (pushes along tilts, bases and the push law of §15.1: a different statement, an input of 12.4); NashBlowups §5.3 (cited) |
| returns from jets (1.2) | `return for (`, `retreat` | no match |
| rounding (7.1), regularity budget (8.2), general position (SSF §2.26) | `Euclidean division`, `budget`, `costs at most`, `general position` | unrelated subjects |
| roots of twisted lines (6.1) | read RankGapsOnThickCrosses §2.8 | §2.8 lifts roots along universal homeomorphisms ((L1), (L2)); 6.1 (Bézout on isomorphism classes, roots of neutral lines, Frobenius on neutral lines) is not there; 6.2 cites (L2) |
| digits and lattices (7.1) | read TwistedBundlesAndHermitianPencilsPartII §4.3 | its digit lemma is a different statement (digits of Picard classes modulo ℓ^t); no overlap |

This roadmap owns what its Scope and ownership lists. TwistedBundlesAndHermitianPencilsPartIV assigns
the routes of the three endpoint statements to this Part in its own text. No declaration of
`Suggested.lean` exists, so no fully qualified name can clash.

## Supplier citations (checked at the heads listed)

Every cited section exists at the head given in the section-check output (PartIV re-checked at
`8fbc132`; its README is unchanged from `0205b7e`, where I read it). RankTestsAndBlockApproximationPartII
was read in its accepted board package.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (ii), 3.1, 10.3 | TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 | head | yes: x-flat to order m; fit (c, r) with χ ≤ c·r·d, acyclic for n ≥ c, free of rank r at the 2d marks; good on D_m; iterated extensions; hits | definitions copied in Conventions (ii) agree word for word in content |
| 8.4, 10.3, 11.1 | TwistedBundlesAndHermitianPencilsPartIV §§2.1–2.4 | head | yes: tame (c, r); templates with z ≤ λ, b·a ≤ λ; covering; admissibility for every r prime to n; sampling with multiplicity #I·p^(3q); Avail(k) with c ≥ 3 | 11.1 is Avail(k) word for word in hypotheses |
| 3.1, 4.1 | TwistedBundlesAndHermitianPencilsPartIV §§3.1, 3.2 | head | yes: the four push laws and the four dilation laws (stated there over an algebraically closed field) | edit 6 |
| 11.2, 12.2–12.4 | TwistedBundlesAndHermitianPencilsPartIV §12.1, Conventions (v) | head | yes: Comp(k) from Avail, PushGood, DilateVanish, Extract; the geometric form from Comp(k); Extract(k) clauses (i)–(v) | |
| 11.2, 12.1, 12.2 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4, 0.7 | head | yes: pair classes with the trivialising twisted line of the class 0 and the boundary clause; 0.7 on noetherian integral schemes with regular local rings | |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1–4.4, 6.4 | board package | yes: goodness from layers, extensions, products, iterated extensions; an extractor when #k ≥ 2d | unsigned form (Unresolved) |
| 1.1–3.1, 8.3, 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | head | yes | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | head | yes: section δ, deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ | |
| 11.2, 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2 | head | yes: scalar c ≥ 1; sufficiency | c_Δ ≥ 1 used in the Check of 12.2 |
| 12.3, 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | head | yes | |
| 12.1–12.4 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4, 4.5, Conventions (ii), (iii) | head | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | head | yes | |
| Layers 1–4 | RankGapsOnThickCrosses Conventions (ii), (iii), §§1.1–1.5, 2.2, 2.3, 2.6, 2.8, 3.1 | head | yes: panels projective with X, D integral; boards are panels with π and D smooth; (L2) | |
| 11.2, Layer 4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.2, 15.3 | head | yes | |
| 12.4 | RankTestsAndBlockApproximation §§6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | heads | yes | |
| several | SchemeAndStackFoundations Layer 0 / Layer 2 sections by title; AlgebraicModuliForArithmeticGeometry Layer 1 section by title | RankGapsOnThickCrosses head (SSF §§0.32, 0.34, 2.26, 2.28, 2.29; AMAG §1.8) | yes, titles match exactly | Unresolved, second item |
| several | SchemeAndStackFoundations §§0.23, 0.26, 0.29, 2.6, 2.11, 3.1, 3.2, 3.3; NashBlowups §5.3; EtaleCohomologyFoundations §F.0.4 | main | yes | |
| 1.1, 4.1, 8.3, 9.1, 10.1 | SchemeAndStackFoundations §§0.32, 2.26, 2.27, 3.9, 3.10, 4.26 | this branch (`6531a52`) | yes | the six units of this roadmap |

## Adversarial pass

Values recomputed in this port; the instances of the package review that I re-derived are marked
"(rechecked)".

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions (i), Check | ℙ¹, p = 2; 𝔸¹ | F_1^*O(1) = O(2); F_1⁻¹(V(x)) = V(x²) | true | none |
| Conventions (ii), hits Check | ℙ¹, points (0 : 1), (1 : 0) | x + y takes 1 and 1; x takes 0 at (0 : 1); Hom(O(1), O) = H⁰(O(−1)) = 0 | true | none |
| Conventions (iv), product path | jet Frobenius on k[τ]/(τ^j) → k[τ]/(τ^(jp)) | Σ a_iτ^i ↦ Σ a_i^p τ^(ip) | Frobenius on X times τ ↦ τ^p over the p-th power of k | none |
| 0.1(a) | ℙ¹, f_e absolute Frobenius, M = O(−1), b = 0; p = 2, e = 3 | f_e^*M = O(−8) regular at C iff C ≥ 7 = p^e − 1; identity: C = b; dimension shifting H^i(f^*M(n)) ≅ H^(i+ℓ)(K_ℓ(n)) = 0 once ℓ ≥ cd(Y), i ≥ 1 | C depends on f; route sound | none |
| 1.1(ii) | product path, p = 2, a = 2, j = 3 and j = 5 | F_2(τ) = τ⁴ = 0 in k[τ]/(τ³); τ⁴ ≠ 0 in k[τ]/(τ⁵); (i_j∘ρ)^*(Σ f_iτ^i) = f_0⁴ = (F_2)^*(Σ f_iτ^i) | ρ = F_a^X ∘ pr_X | Check wording fixed (edit 9) |
| 1.2 | j = m = 1, a = 0; m = 0; j = 1, a = 0, m = 2 | return (id_X, id_D); empty div; x\|_(D_2) ≠ 0, so no div | true; uniqueness from monomorphisms | none |
| 3.1 (good) | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) = 40 − 56 = −16 ≤ 3·1·64·2 = 384; np^q − i ≥ 24 − 7 = 17 = 2p^q + 1 for n ≥ 3; rank at marks 8·8 = 64 = r·p^(2q) | fit (3, r·p^(2q)) | none |
| 3.1, perfectness Check | k = 𝔽₂(s), smooth curve | [k(t) : k(t)²] = [k : k²]·2 = 4 | fibre of F_(1*)O has dimension 4 ≠ 2 | none |
| 3.1, rank Check | 𝔸², p = 2, D_2 → D_1 | k[x, y]/(x²) over k[y²]: basis {1, x}×{1, y} | rank 4 = p^(2q) | none |
| 4.1 (positive)(1) | exponents; C = ℙ¹ over 𝔽₄ read over 𝔽₂ | K^t ⊗ H^(n−t) ⊗ π^*(A ⊗ R^(−t)) has H-exponent n and C-part A; e = 2, g′ = 0: deg_k O(−1) = −2 = 2g_C − 2 (not above), yet acyclic; deg_k O(−2) = −4, H¹ = 𝔽₄ | geometric connectedness needed; route applies §3.2 over k′ | none |
| 4.1 (positive)(2) | s = m + 1, deg A = 1, deg Δ = 0 (rechecked) | sp^q − a ≥ p^q + 1; deg(Δ^a ⊗ A^(p^q)) = p^q | both twists ≥ p^q | none |
| 4.1 (negative) | m = 2, deg Δ = 1, deg A = −3 and −2 | top layer (2p^q − 1) − 3p^q = −p^q − 1; at deg A = −2 = −m·deg Δ: (2p^q − 1) − 2p^q = −1 for every q | strict inequality needed | none |
| 4.1, constant family Check | Δ = O_C, δ = 1, m = 1, A = O_C, M = O | section 1 of the pushed structure sheaf on a corner, every q | strict inequality needed | δ introduced (edit 4) |
| 6.1(a) | ℤ/4 with x = 2, y = 0, r = 2, n = 4; r = 3, n = 4; n = 0 | 2x = 2y = 0, 4x = 4y = 0, x ≠ y; 3·3 − 2·4 = 1; gcd(r, 0) = r forces r = 1, α = 1 | coprimality needed; n = 0 harmless | none |
| 6.1(b) | n = 1 | T¹ = 1 forces T = 1, M = O | true | none |
| 6.2, 6.3 | n = 1; general q (rechecked) | g = 1, T′ = 1; (T^(p^q))^n = tl(V^(p^(q+a))) | true | none |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling variant; n = 5, r = 3, v = (4, 2) | u = (1, 0), w = (1, 2), L_1⁴L_2²L_1⁻³ = L_1L_2²; ceiling gives u = 2 = r, w = −2; u = (2, 1), w = (2, 1) (12 = 10 + 2, 6 = 5 + 1) | floor is right | none |
| 7.2 | n = 1; n = 0, β = 0 | only digit 0, so T·tl(C) = 1, curv T = 1; (T·tl C)⁰ = 1 = tl(O), (curv T)⁰ = 1 | true | n = 1 Check rewritten (edit 10) |
| 7.3 | p = 2, a = 2, n = 3, v = (2) | u = ⌊8/3⌋ = 2 < 4, w = 8 − 6 = 2 < 3; (T·tl(lattice u)⁻¹)³ = tl(L^8·L^(−6)) = tl(L²) | small for (L, n, lattice(u)⁻¹) | none |
| 8.1 | ℙ¹, H = O(1), L_1 = O(1); L_1 = O(2), N = 3, v = 2 | O regular at −1; O(−1) regular at 0, not −1: cost exactly 1; O(−4) costs 4 ≤ N·c = 6 | true | none |
| 8.2 | c = 2, n = 3, t = 2, d = 7; c = 1, n = 4, t = 2, d = 9; p = 2 with n = 3, 4 | c + nt + 1 − d = 2 and 1; 4 ≡ 1 mod 3 at q = 2; 2^q mod 4 ∈ {2, 0} | D₀ = c + 1; empty clause when p \| n | none |
| 8.3 | constants; 𝔽₂, ℙ¹, three points | d₁ + D + t₀ = −g₀, so the sheaf is generated at t = 0 and acyclic at n = 0 (g₀ ≥ 0); 0, x, y, x + y each vanish at one of the points | infinite field needed | none |
| 8.4 | p = 2, q = 1, #I = 3, a_K = 5 | rank E = 3·8 = 24; B^⊕24 and E^⊕5 both of rank 120; k[τ]/(τ^(2j)) free of rank 2 over k[τ]/(τ^j) via τ ↦ τ² | multiplicity #I·p^(3q) | none |
| 9.1 | a = (3 5; 7 −3), (3 5; 7 4); e = 0; ideal t^ν | det(1 + τa) = 1 − 9τ² − 35τ² = 1; = 1 + 7τ; r = 1, j = 1; (t^ν)² = 0 in O/(t^(ν+1)) as 2ν ≥ ν + 1, annihilator (t) | det(S ⊗ L) = (L³ ⊗ det A)^r = δ^r ≅ F_e^*δ = i_j^*ρ^*δ | none |
| 9.2 | c = 5, t = −2 | S ⊗ H^(−2) regular at 7, its dual at 3: bound 7 = c + \|t\|; (i_j^*B)^∨ ⊗ C = S^∨ ⊗ H² regular at 3 = d₁ = c + t | true | none |
| 10.1 | r = 3, g = 1, N = 2; r = 4, g = 2, N = 2; ℙ¹ | rank 9, degree 24 − 18 = 6, r·deg V = 18 = 9·2; rank 16, degree 48 − 32 = 16 = N·g·r^(N−1); ℙ¹: N = 1, degree r − r = 0; deg A(−ry − z) = g − 1, χ = 0; deg A(−ry) = g, h⁰ = 1 | C = N·g | none |
| 10.2 | degree-0 line bundle | r·0 = 0 ≤ 1·c | a cloud with (c, r, 1) | none |
| 10.3 | y = 4, rank E = 3, deg F_a^*V = 8 | χ(F_a^*V ⊗ E) = 4 deg E + 24 + 12(1 − g) = 4χ(E) + 24 | the formula of the route | none |
| 11.1 | p = 2, r₀ = 3, β = 2, N = 1; A = 9 instead; p = 3, r₀ = 2, β = 1, N = 2, h = 3 | t = 3, A = 15, r = 16, 256 ≤ 2^15, 768 ≤ 2^15; 768 > 512; t = 3, A = 24, h^t = 27, r = 81, 3·81³ = 3^13 ≤ 3^24 | scale correct; the summand p needed | none |
| 11.2 | infinite k, every d | #k ≥ 2d holds | Extract(k) for algebraically closed k | none |
| 12.1 | x = −2, u = 3; x = 0; N = 1; noetherianity | −6e = 0 ⇔ 6e = 0; 0·e = 0; H²(X, D; ℤ/1) = 0; X projective over k | true | route names projectivity (edit 8) |
| 12.2 | t = 0; c_Δ | ℓ⁰ = 1, level (1, 1, 1); b = \|x\|·c_Δ ≥ 1 as x ≠ 0 and c ≥ 1 (PartIII §24.1) | 1 ≤ b ≤ κ·c_Δ | none |
| 12.3, 12.4 | count of inputs | four inputs give bounded exponent (RankGapsOnThickCrossesPartII §15.3), three more give Excl(p) | seven arguments | none |
| Summary headlines | each against its section | good (3, r·p^(2q)) unfolds to the four clauses written; availability = 11.1; compression = 11.2(b); exclusion = 12.3 | agree after edit 1 | edit 1 |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Opening (scope, statuses, owned elsewhere, Conventions (i)–(v)) | Conventions (i)–(viii); Scope and ownership; Exact supplier contracts | reworded; (EB) "given" carried as "(EB) used", which the filed Convention (iv) allows; "Part I §6(c)–(d)" cited as TwistedBundlesAndHermitianPencilsPartIV §§0.3–0.4, where the board placed that text; "Part II §16" is TwistedBundlesAndHermitianPencilsPartII §4.3 |
| §1 Frobenius on thickenings and jets; returns | 1.1, 1.2 | same; the filed addition to SSF §0.29 is SchemeAndStackFoundations §0.32 (factorisation through Z), and its clauses on F_q^*L and on zero schemes are cited from the SchemeAndStackFoundations Layer 0 section that RankGapsOnThickCrosses adds (the filed text's name of that place followed to where it is now) |
| §2 Notions of Part IV | Conventions (ii) | cited: TwistedBundlesAndHermitianPencilsPartIV §§1.1–2.3; hits and tracking at points defined in Conventions (ii) from the filed Conventions (i) |
| §3 Good pushes | 3.1 | reworded: the perfect-field form the filed text says the proof gives is the statement, and the filed form (every algebraically closed field, the named statement) is stated beside it "in particular" |
| §4 Vanishing on dilated families | 4.1 | reworded, as §3; route corrected: RT~1a/F02 (geometric connectedness of the base curve); the filed additions: regularity under a fixed pull-back is 0.1 (here, home AlgebraicModuliForArithmeticGeometry Layer 1), negative twists and kernel bundles are SchemeAndStackFoundations §3.9 |
| §5 Availability | 11.1 | moved (the statement numbered 5 is 11.1); statement same, word for word in hypotheses and constants |
| §6 Root transport | 6.1–6.3 | reworded; 6.1 for every n ∈ ℕ on every scheme, the filed range a case; filed status "T1 given RGTC §2(h)" carried as T1 with RankGapsOnThickCrosses §2.8 cited |
| §7 Rounding of charges | 7.1–7.3 | same; "given (EB)" in (c) carried as "(EB) used" |
| §8 Budget and comparison | 8.1–8.4 | reworded; 8.3 over an infinite field with the filed form (algebraically closed) kept "in particular"; the filed additions are SchemeAndStackFoundations §§2.26 and 2.27 (the second filed for SSF §4.6, placed at the end of SSF Layer 2, the layer of its subject) |
| §9 Stabilisers | 9.1, 9.2 | same; corrected: RT~1a/F01 (restored the filed characteristic p in 9.2); the filed addition is SchemeAndStackFoundations §4.26 (filed for SSF §4.6, placed at the end of SSF Layer 4) |
| §10 Sampler and tame payloads | 10.1–10.3 | same; the filed addition (simultaneously nonspecial twists, filed for SSF §3.2) is SchemeAndStackFoundations §3.10 |
| §11 The proof of availability | route of 11.1 | moved; constants in the filed order |
| §12 Exclusion from bounded exponent | 12.1–12.4 | reworded; 12.1 over a field of characteristic p through TwistedBundlesAndHermitianPencilsPartIV §0.7, with the filed form (algebraically closed, Brauer image) kept "in particular"; 12.3 for one prime p with the filed form (every prime) kept "in particular"; 12.4's input (3) written out as RankGapsOnThickCrossesPartII §15.3 takes it |
| §13 What this discharges; the manuscript | Scope and ownership ("The formal route to the surface statement", "Comparison with the manuscript") | moved; corrected: C01 of FIX-DESIGN~4 (the formal route is the formal library's; DivisorClassesOnSurfacesOverFiniteFields cited at its present §§7.3, 8.4, 8.5, 9.1); manuscript locators by printed number and page, without the lines of build/main.tex (the manifest's rule) |
| Why it matters (end goal) | Summary, first two sentences; draft pull request body | carried in the README's words |

No filed section is NOT CARRIED. The port changed no filed statement; edits 6 and 8 touch §§3, 4 and 12
in wording only.

## Beyond the filed text

Layer 0 (0.1 as a section of its own); 11.2 (the three endpoint statements together and unconditional
compression, from RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 through
TwistedBundlesAndHermitianPencilsPartIV §12.1); the generalisations of 3.1 and 4.1 (perfect fields),
6.1 (every n, every scheme), 8.3 (infinite fields) and 12.1 (fields of characteristic p, exp_ζ), each with
the filed form beside it; the Checks and worked examples; the six SchemeAndStackFoundations units
written in full with routes and Checks; the supplier contracts and Scope lists, including the lines on
RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic. Added in this port: the
neighbour paragraph of the Summary, the clarifications of edits 6–8, and the two corrected Checks
(edits 9–10). No statement about the literature was added.

## Doubts about the filed text

- I did not open OAI26lib in this port, so I cannot confirm from my own reading that the declarations at
  the filed locators bear out the status "proved in the collection's Lean development". The statuses
  stay as filed. The accepted package review read fifteen of the targets at their locators and found
  each supported.
- §13(b) gives manuscript locators with lines of build/main.tex. The manifest's version note says
  those lines are not the printed numbering, so the README cites printed numbers and pages only. This
  changes the form of the locators, not a statement.
- No plain slip was corrected.

## Suspicious text

None found in the files read (package, reports, supplier heads).


Pull request: #8268 (roadmap/twisted-bundles-and-hermitian-pencils-part-v at 8aaf129)
