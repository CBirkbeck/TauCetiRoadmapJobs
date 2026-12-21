# PORT-RankGapsOnThickCrosses

- Branch: `roadmap/rank-gaps-on-thick-crosses`, on top of the worker's supplier-additions commit
  `8ed67c1`.
- Head commit: `2ce376fc0335f98919c3cad6b9af7abc022b8d8c`, message `RankGapsOnThickCrosses: roadmap
  (README, Suggested.lean, metadata)`. It adds `TauCetiRoadmap/RankGapsOnThickCrosses/{README.md,
  Suggested.lean, metadata.toml}` and nothing else.
- Build: `lake build TauCetiRoadmap.RankGapsOnThickCrosses.Suggested` ends with `Build completed
  successfully (6322 jobs).` Warnings: 0. The file declares nothing, so there is no `sorry` warning
  either.
- Gate: `gate RankGapsOnThickCrosses: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
- Fingerprint changes (repository CLAUDE.md): `check_fingerprint_changes: 0 sections of 0 roadmaps
  change fingerprint against origin/main: 0 editorial, 0 strengthened, 0 unclassified; 0 problems
  with the record files.` No record file is needed.

## Draft pull request body

This roadmap builds the general machinery behind a uniform gap between normalised cohomology counts
of twisted bundles on the thickenings of an ample curve on a surface in positive characteristic. It
serves two results that the proposed roadmap DivisorClassesOnSurfacesOverFiniteFields states given
named inputs: for a smooth projective scheme of dimension at most two over a finite field, the
classes of line bundles span the Frobenius-fixed part of ℓ-adic `H²(1)`; and, for an abelian
variety over a global function field, the Tate–Shafarevich group is finite and the rank and
leading-coefficient formula holds. They are reached through the proposed continuation
RankGapsOnThickCrossesPartII, which states the gap itself. This part proves neither end goal nor
the gap. It defines boards: a surface with one ample curve carrying `2d` marked points, together
with a contractive Frobenius-type tilt. It builds a cochain model of gerbes and twisted bundles on
the Godement resolution of the small étale site, with a bridge to the twisted modules of
HeightsRationalPointsAndObstructions §2.6a. It also proves the uniform estimates the gap uses:
compression of bounds along pushes by tilts, regular alphabets after a high Frobenius, the rank-one
threshold for opposite charges and the barrier, a reservoir of bundles with complete evaluation,
and exact slot and graph comparisons. Its general inputs are added to their homes as new sections:
SchemeAndStackFoundations §§0.32–0.34 and 2.26–2.29, AlgebraicModuliForArithmeticGeometry §§1.8–1.10
and HeightsRationalPointsAndObstructions §2.30. The formal source, a machine-written library
accompanying the manuscript, is cited by file and declaration; nothing here asserts the
manuscript's theorems.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main: SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry,
HeightsRationalPointsAndObstructions, EtaleCohomologyFoundations and JacobianChallengePartII. The
sections this roadmap adds to the first three are in this branch's first commit (`8ed67c1`).

The overlap report lists SchemeAndStackFoundations §§0.32–0.34 as "only an open revision defines"
(the SchemeAndStackFoundations revision that adds G-rings under strict henselisation, universal
injectivity tested at closed points and weakly normal rings), and §2.26 likewise (the
TwistedBundlesAndHermitianPencils pull request, whose §2.26 is the ℓ-adic Kummer sequence and the
Tate module of the Brauer group). On this branch those ids are this roadmap's own additions, with
other subjects, so the report's lines do not make those pull requests dependencies. They are
collisions of ids: the second to merge renumbers its addition and its citations. This is the
accepted review's C01, which asks for no renumbering in advance.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` declared nothing; its docstring explains why none of the
three headlines (the bridge §2.7, the rank-one threshold §5.1 with the barrier §5.2, and regular
alphabets §4.2) is statable at the pins. The étale Godement cochain rings, twisted modules on banded
gerbes, boards, levels and batches have no carrier there. I checked again that this holds at the
pins:
- Tau Ceti's Godement resolution is `TauCeti.Topology.godementResolution`, on topological spaces.
- Tau Ceti's gerbes are `IsGerbe`, in `TauCeti/CategoryTheory/Sites/Descent/IsGerbe.lean`, which
  AlgebraicModuliForArithmeticGeometry §4.1 plans.
- No twisted-module carrier exists.

Changes to the Lean file:
- The header is now `module` with two imports instead of `import Mathlib`:
  `Mathlib.AlgebraicGeometry.Sites.EtalePoint` and `TauCeti.Topology.Sheaves.Godement.Basic`.
  - A file with no import fails the gate (`no-imports: line 1: no import line`).
  - These two are the pinned pieces nearest to the missing cochain rings, and a closing paragraph of
    the docstring says so.
- The docstring now states that the file is the acceptance test and declares nothing.

Mechanical signature check: the file has no declaration, so there is no `#check @name` of its own
to compare. I put a `#check @…` of every library declaration the README names into the module
temporarily, built it, and compared each with the README's description; then I removed the lines.
All 17 elaborated as described:
- `TauCeti.brauerCohomologyEquiv` is `Additive (BrauerGroup K) ≃+` continuous `H²` of
  `Gal(SeparableClosure K/K)` with coefficients in the separable closure's units.
- `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` assumes constant rank at
  the maximal ideals, as the README says.
- `AlgebraicGeometry.Scheme.Hom.finrank` takes a point of the target.
- The other 14 declarations:
  - Tau Ceti: `…GeometricPoint.ofPoint`, `LineBundleClass.IsAmple`, `InvertibleSheaf`,
    `Scheme.Modules.Cohomology` and `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`.
  - Mathlib: `Scheme.Hom.finrank_of_isPullback`, `finrank_SpecMap_algebraMap`,
    `Module.Flat.projective_of_finitePresentation`, `AlgebraicGeometry.Flat`, `IsFinite`,
    `UniversallyInjective`, `CategoryTheory.Sheaf.H`, `Matrix.kronecker` and `Matrix.rank`.

## Supplier replacements and duplication removals

The package's *Needs:* lines used a layer form, "SchemeAndStackFoundations Layer 0 (its section on
…)", because the package's section check could not see its own supplier units. Now the units are on
this branch, so the ids replace them:
- the layer form is gone from 18 *Needs:* paragraphs (§§1.4, 2.1–2.3, 2.5–2.8, 2.10, 3.1, 3.2,
  4.1, 4.2, 5.1, 5.2, 6.2, 6.3, 7.2);
- the cited ids are SchemeAndStackFoundations §§0.32, 0.33, 0.34, 2.26, 2.27, 2.28, 2.29,
  AlgebraicModuliForArithmeticGeometry §§1.8, 1.9, 1.10 and HeightsRationalPointsAndObstructions
  §2.30.

This applies red team round 2b, note N02, which the last repair left to the port. Each paragraph now
agrees with its layer's `### Dependencies`, which already used the ids.

The Conventions table "Where the inputs of each section are stated" existed only to give those
numbers. I deleted it, and the sentence in Downstream consumers that pointed at it now points at
the *Needs:* lines and the supplier contracts below.

Duplication sweep, by object, after the edits, over main, the 70 open roadmap pull requests at their
heads and the board packages. I searched for:
- twisted bundles, Godement cochains, unit cochains, twisted lines and curvature cochains;
- Frobenius on thickenings, split evaluation and evaluation-completeness;
- Castelnuovo regularity, the rank-one threshold and generic lines;
- tilts, trades, looms and warps.

I read the closest roadmaps' scopes: TwistedBundlesAndHermitianPencils, TateShafarevichFiniteness,
PressureLawsAndTaggedPackets, PlanarPricesInPositiveCharacteristic and
RankTestsAndBlockApproximation.
- HeightsRationalPointsAndObstructions has twisted bundles on gerbes, in the sense of twisted
  modules. This roadmap cites them and does not restate them; §2.7 is the comparison with them.
- TwistedBundlesAndHermitianPencils plans its later parts on this roadmap's cochain model and owns
  none of its objects.
- No other roadmap states a board, a tilt, the étale Godement cochain model, a trade, a motion, a
  regular alphabet, the threshold, a reservoir or the comparisons.

Nothing was removed. Ownership: this roadmap owns these objects (its Scope and ownership), and none
of the roadmaps above plans them.

## Fixes from the reviewer's read

1. Summary, threshold headline: "with `d ≥ 2b + C`" became "with `d ≥ 1` and `d ≥ 2b + C`". §5.1
   quantifies over `d ≥ 1`, and with `b` negative `d ≥ 2b + C` alone does not force it.
2. Summary, regular-alphabets headline: it now names the integer `c`, the `n²` letters and the high
   Frobenius push, in the order of §4.2: "Let `c` be an integer … for all large `n`".
3. Summary and Scope: DivisorClassesOnSurfacesOverFiniteFields is a board package, on neither main
   nor an open pull request. The Summary now calls it "the proposed roadmap", and the Scope "the
   proposed DivisorClassesOnSurfacesOverFiniteFields".
4. Summary: the guide to the layers now says "In the layers below".
5. Conventions, *Section numbers*: the paragraph used to say that other roadmaps "may cite a section
   by its layer and a letter". It now says that they cite the ids of the headings, and that a
   lettered reference `§N(x)` names the section in that position. The mapping itself is unchanged.
   The planned continuation's design uses the lettered form.
6. Scope, *Joint inputs on surfaces*: "This roadmap neither uses it nor supplies it.
   RankTestsAndBlockApproximation shares no object with this roadmap" was split in two.
   - Reason: after reflowing, the dependency check read "supplies it. RankTestsAndBlockApproximation"
     as a supplier citation and reported `moved: … right after its last supplier
     RankTestsAndBlockApproximation`.
   - The first item now reads "neither uses that input nor proves it". The filed text says that
     Part I discharges none of the joints.
   - A separate item reads "*Rank tests.* This roadmap and RankTestsAndBlockApproximation have no
     object in common." The check then returned to 250 edges with no `moved:` line.

## Dependency and section checks (final)

    depcheck: 68 roadmaps, 250 edges, 0 problem(s)

    sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` gives four leads. Each one is an id that `8ed67c1` adds on this branch; the tool
reads origin/main, which does not have them:
- SchemeAndStackFoundations §§2.27, 2.28 and 2.29: on this branch the headings are at
  `TauCetiRoadmap/SchemeAndStackFoundations/README.md` lines 6894, 6965 and 6999;
- HeightsRationalPointsAndObstructions §2.30: line 1437 of its README.

No Lean name is unresolved.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | yes | yes | limits with affine transitions, spreading out of finite presentation |
| 1.4 | SchemeAndStackFoundations §0.29 | yes | yes | absolute and relative Frobenius, `finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `isUniversalHomeomorphism_frobenius` |
| 1.4 | SchemeAndStackFoundations §0.34 | yes | yes | (a) `F^*L ≅ L^{p^e}`, (d) `𝔪` into `𝔪^{p^e}`, (e) rank `p^{ne}` on smooth schemes |
| 1.4 | JacobianChallengePartII §0.0 | yes | yes | descent of invertible sheaves, morphisms and finitely many equalities to a finite stage |
| 1.5 | SchemeAndStackFoundations §2.5 | yes | yes | `G⁰(F) = ∏_x (i_x)_* F_x` on a topological space |
| 2.1, 2.2, 2.3 | SchemeAndStackFoundations §2.27 | yes | yes | cosimplicial Godement on the small étale site over `P(X)`, exactness, local triviality of 1-cocycles of sheaves of groups, strict functoriality |
| 2.5 | SchemeAndStackFoundations §0.32 | yes | yes | direct images along finite locally free morphisms: fibres, projection formula, ranks |
| 2.5 | SchemeAndStackFoundations §2.26 | yes | yes | geometric lifts with the same field, finite stalk formula |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | `IsRegularAt`, `HasBound`, rules (a)–(f) with uniform constants |
| 2.7 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20 | yes | yes | gerbes, bandings, neutralisations, the class in `H²` on arbitrary sites |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes | yes | `TwistedModule(𝒢, i)` by the character `ζ ↦ ζ^i` on a `μ_n`-banded fppf gerbe over noetherian `X` |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | yes | yes | `TwistedModule.pushforward`: weights kept, rank `d·r`, projection formula, base change |
| 2.7 | SchemeAndStackFoundations §2.3 | yes | yes | torsors under a sheaf of groups |
| 2.7 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison`, for any separable closure; `TauCeti.brauerCohomologyEquiv` uses the same Mathlib `continuousCohomology` (ProfiniteCohomology's carrier), with `K^s` = `SeparableClosure K` |
| 2.7, 2.10 | SchemeAndStackFoundations §2.27 | yes | yes | δ-functor isomorphism with étale cohomology; change of point system |
| 2.8 | SchemeAndStackFoundations §2.26 | yes | yes | at most one lift for universally injective `f`, exactly one over `f(X)` |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes | yes | a universal homeomorphism gives an equivalence of small étale sites |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | (a) existence, (b) generation, (c) tensor, (d) pull-back, (e) push and the iterate rule, (f) thickening |
| 3.2 | SchemeAndStackFoundations §0.33 | yes | yes | the diagonal and the sections of a universally injective morphism are thickenings |
| 3.2 | SchemeAndStackFoundations §2.28 | yes | yes | `eulerChar_nilpotentIdeal` |
| 4.1, 4.2 | SchemeAndStackFoundations §0.34 | yes | yes | (b) the cartesian Frobenius square of `V(x^m)` |
| 5.1 | AlgebraicModuliForArithmeticGeometry §§1.8 and 1.9 | yes | yes | tensor rule; `negativeVanishing` for `i < e`, `n ≤ −(b + C)` |
| 5.1, 5.2 | SchemeAndStackFoundations §2.28 | yes | yes | `thickDivisor_filtration` with graded pieces `M|_D ⊗ O(−jD)` |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes | yes | as above, on `D` with `e = 1`, `i = 0` |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | yes | yes | iterate rule, generation |
| 6.2 | SchemeAndStackFoundations §§0.32, 0.34 and 2.6 | yes | yes | affine projection formula, Frobenius fibres, Serre vanishing |
| 6.3 | AlgebraicModuliForArithmeticGeometry §§1.9 and 1.10 | yes | yes | §1.10(b) sections with no common zero, (c) finite flat cover, with `m₀` before `M` |
| 6.3 | SchemeAndStackFoundations §§0.32, 0.34 and 2.28 | yes | yes | base change of the pool, Frobenius square, divisor filtration |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes | yes | negative vanishing on the surface |
| 7.2 | SchemeAndStackFoundations §§2.5, 2.28 and 2.29 | yes | yes | Grothendieck vanishing; divisor sequence; top cohomology and `χ` under generically bijective maps |

## Adversarial pass

These rows are what the port's edits touch (the Summary headlines) and the Checks I recomputed in my
reviewer's read.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, threshold headline vs §5.1 | `b = −5`, `C = 0`, `d = 0` | `2b + C = −10 ≤ 0 = d`, but §5.1 requires `d ≥ 1`; `0D` is empty | the Summary admitted `d = 0` | `d ≥ 1` added |
| §5.1, empty index | `I = ∅` | `A ⊗ B` of index `∅ × J = ∅`; sections of `E` are `C⁰(dD)^∅ = {0}` | the nonzero-section hypothesis fails, so the statement holds vacuously, not falsely | none |
| §5.1, `g = 1` | `g = 1` | `1 = curv 1` | conclusion holds | none |
| §5.1 Example | `k = 𝔽₃((t))`, `(2, t)` | `2 = −1` is not a square in `𝔽₃`, so `k(√2) = 𝔽₉((t))` is unramified; norms have even valuation and `v(t) = 1` | the class is nonzero | none |
| §4.2 Check | `q = 2`, `x = 3`, `c = 0` | `n = 12`: `1 + 12·144 = 1729 > 1728 = 12³`; `n = 13`: `2029 ≤ 2197` | as stated | none |
| §2.1 identities | cosimplicial | `d₀₂d₀ = δ¹δ¹ = δ²δ¹ = d₀₁d₀`; `d₁₂d₀ = δ⁰δ¹ = δ²δ⁰ = d₀₁d₁`; `d₀₂d₁ = δ¹δ⁰ = δ⁰δ⁰ = d₁₂d₁` | true | none |
| §2.1, `n`-th roots in `C^i`, `i ≥ 1` | stalks of `G^i(O)` | a filtered colimit of products of strictly henselian rings with `n` invertible; a unit at the colimit is a unit at some stage | every unit is an `n`-th power | none |
| §2.7(iii) Check | `K = ℝ` | `Ĥ⁰(ℤ/2, ℂ^×) = ℝ^×/ℝ_{>0} = {±1}` | as stated | none |
| §2.9 Check | full warp, `q = 2` | `a = (2, −1, −1)`: sum `2`; `a = (1, −1, −1)`: sum `0`; without `c^{a(j)}` the charge is `Q^*g·g^{−2}` | as stated | none |
| §3.3(ii) route | excess map | `e ↦ x + ⌈e/r⌉` at `e = 2x + 2`, `r = 2`: `2x + 1 ≤ 2x + 2` | the interval is stable | none |
| §1.2 Check | `ℙ²`, `O(a)` | degree of `[y : w]` on `D` is `a·a`; `a = 1` gives 1 `< 2 = d_min` | as stated | none |
| §1.3 conic Check | `x = Y² − XZ`, `y = X² − Z²`, `w = X² + Z²` | on `D`: `y = s⁴ − t⁴`, `w = s⁴ + t⁴`; the involution sends `u ↦ −u` and fixes only `u ∈ {0, ∞}` | moves all 8 marks | none |
| §1.3 thickening Check | `𝔸²`, char 2 | `k[u, v]/(u²)` over `k[v²]` has basis `1, u, v, uv`: rank 4 | `r² = 4` | none |
| §2.6 Check | `O(−1)` on `ℙ¹` | `O(n − 1)` has `H¹ = 0` iff `n ≥ 0`; `O(n + 1)` iff `n ≥ −2` | bound exactly 0 | none |
| §6.2 Check (i) | `ℙ¹_{𝔽_{p²}}` over `𝔽_p` | `(a, b) ↦ a^{p^n} + b^{p^n}ω` kills `(ω^{p^n}, −1)`, since `ω^{p^{2n}} = ω`; for `p = 2`, `−1 = 1` | split evaluation fails | none |
| §7.2 Check (ii) | `ℙ²`, `D` a line, `n = 2` | `χ(O_D) + χ(O_D(−1)) = 1 + 0`; `χ(O) − χ(O(−2)) = 1 − 0` | 1 both ways | none |
| §7.2 Check (iii) | `A = H^{t−1}` | each layer differs by `deg H|_D = δ` | difference `nδ` | none |
| §6.4 Check | `ℙ¹_{𝔽₂}`, three marks | `X`, `Y`, `X + Y` vanish at `(0:1)`, `(1:0)`, `(1:1)` | no section invertible at all three | none |

## Anything unresolved

- **Colliding supplier ids.** The ids SchemeAndStackFoundations §§0.32–0.34 and §2.26 are also
  added, with other subjects, by two open pull requests:
  - the SchemeAndStackFoundations revision (G-rings under strict henselisation, universal
    injectivity at closed points, weakly normal rings);
  - TwistedBundlesAndHermitianPencils (the ℓ-adic Kummer sequence and the Tate module).

  The second to merge renumbers its addition and its citations. On this roadmap's side the
  citations are in the *Needs:* lines, the Dependencies paragraphs, Convention (iii) and the
  supplier contracts.
- **Layer-form needs inside the applied supplier units.** Three units on this branch, in the
  worker's commit `8ed67c1`, still cite in the layer form that this port removed from its own
  README:
  - AlgebraicModuliForArithmeticGeometry §1.8: "SchemeAndStackFoundations Layer 0 (its section on
    direct images along finite locally free morphisms)";
  - AlgebraicModuliForArithmeticGeometry §1.10: the same, and "SchemeAndStackFoundations Layer 2
    (its section on divisor sequences)";
  - HeightsRationalPointsAndObstructions §2.30: "SchemeAndStackFoundations Layer 0 (its section on
    direct images along finite locally free morphisms: ranks and the projection formula)".

  The ids are §0.32 and §2.28. The port edits no other folder, so I left them. The worker may
  replace them in the additions commit, as the cited sections now exist.
- **DivisorClassesOnSurfacesOverFiniteFields.** It is a board package, on neither main nor an open
  pull request. The Summary names it as the filed text does, calling it "proposed"; no *Needs:*
  line cites it.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary; Conventions (iv); Scope and ownership (*Not in this roadmap*, *Relation to the manuscript*) | reworded (unchanged by the port, except the Scope's split of the *Joint inputs* item) |
| "What the statuses mean" | Scope and ownership, *Provenance and status*; each section's Status line | same |
| "Owned elsewhere" | Scope and ownership, *Stated elsewhere*; Exact supplier contracts | cited: AlgebraicModuliForArithmeticGeometry §§4.1–4.3, 4.20 and §1.5; HeightsRationalPointsAndObstructions §2.6a; SchemeAndStackFoundations §§0.9, 0.29, 2.3, 2.5, 2.6, 2.11; EtaleCohomologyFoundations §F.0.4. The filed additions to SchemeAndStackFoundations §§0.4, 0.23, 0.29, 2.5, 2.6, 2.11, 3.3, 5.9 and AlgebraicModuliForArithmeticGeometry §1.5 are moved to new sections at the end of their layers (next row) |
| Additions written in the filed Needs lines | SchemeAndStackFoundations §§0.32 (to §0.4), 0.33 (to §0.23), 0.34 (to §0.29), 2.26 (to §2.11), 2.27 (to §2.5, étale form), 2.28 (to §§2.6 and 5.9), 2.29 (to §§2.5 and 3.3); AlgebraicModuliForArithmeticGeometry §§1.8, 1.9 (to §1.5, with §2.20's duality), 1.10; HeightsRationalPointsAndObstructions §2.30 (to §2.6a) | moved, by the rule for supplier additions; the port now cites them by id |
| Conventions (i)–(iv) | Conventions (i)–(iv) | reworded (as accepted); the port changed no statement in them |
| §1(a)–(c) flags, panels, tilts, boards | §§1.1–1.3, with the presentation in families in §1.5 | reworded (as accepted) |
| §1(d) Frobenius tilts and boards | §1.4 | same; the port changed only its *Needs:* line to ids (SchemeAndStackFoundations §0.34) |
| §2(a)–(f) rings, twisted lines, twisted bundles, classes, push, bounds | §§2.1–2.6 | same; *Needs:* lines to ids |
| §2(g) bridge | §2.7 | same; *Needs:* line to ids (HeightsRationalPointsAndObstructions §2.30, SchemeAndStackFoundations §2.27) |
| §2(h) lifting and levels | §2.8 | same; *Needs:* line to ids |
| §2(i) warps, looms, batches | §2.9 | same |
| §3(a) regularity applied | §3.1 | same; *Needs:* line to ids (AlgebraicModuliForArithmeticGeometry §1.8) |
| §3(b) trades | §3.2 | same; *Needs:* line to ids |
| §3(c) motions | §3.3 | same |
| §4 regular alphabets | §§4.1–4.2; Summary headline | same in the layer; the Summary's statement is reworded to carry `c` and the quantifier order of §4.2 |
| §5(a) rank-one threshold | §5.1; Summary headline | same in the layer; the Summary now carries `d ≥ 1`, as the filed text and §5.1 do |
| §5(b) barrier | §5.2 | same; *Needs:* line to ids |
| §6(a)–(d) reservoir, supply, vacuum, correction | §§6.1–6.4 | same; *Needs:* lines to ids |
| §7(a)–(b) comparisons | §§7.1–7.2 | same; *Needs:* line to ids |
| "Relation to DivisorClassesOnSurfacesOverFiniteFields" | Summary; Scope and ownership, *Joint inputs on surfaces* | reworded: "neither uses that input nor proves it" in place of "nor supplies it", which keeps the filed meaning (Part I discharges none of the joints) |
| "Why it matters for the library" (end goal) | Summary, first two sentences | reworded; DivisorClassesOnSurfacesOverFiniteFields is called "the proposed roadmap", since it is a board package only |

No filed statement was dropped, weakened or strengthened by the port, and no row carries
`corrected:`: no repair report has one.

## Beyond the filed text

The port adds:
- the two imports of `Suggested.lean` and the docstring paragraph that explains them;
- the explicit `d ≥ 1` in the Summary.

Everything else beyond the filed text was in the accepted package and is unchanged, as its reports
list:
- §1.5 and §2.10;
- the essential surjectivity in §2.3(i);
- the field comparison in §2.7(iii);
- the Checks and Examples.

## Doubts about the filed text

None. The filed statuses (T1, T2, "proved in the collection's Lean development", outline) are
carried as filed. I did not open the named formal development for this port; the earlier package
rounds read it as text.

## Untrusted text

No text I read asked for any action outside this job.


Pull request: #7685 (roadmap/rank-gaps-on-thick-crosses at 2ce376f)
