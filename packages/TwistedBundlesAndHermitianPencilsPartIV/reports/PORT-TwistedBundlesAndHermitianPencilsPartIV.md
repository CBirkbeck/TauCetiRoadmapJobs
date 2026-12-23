# PORT-TwistedBundlesAndHermitianPencilsPartIV

Branch `roadmap/twisted-bundles-and-hermitian-pencils-part-iv`, head commit `0205b7e`
("TwistedBundlesAndHermitianPencilsPartIV: roadmap (README, Suggested.lean, metadata)"). It stands
on `7e32cc8`, the worker's commit that applies the five supplier additions under the ids the units
carry: HeightsRationalPointsAndObstructions §2.30, PurityForFlatCohomology §7.16,
SchemeAndStackFoundations §§2.26 and 3.9, and EtaleCohomologyFoundations §F.9. The port commit
changes only `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIV/{README.md, Suggested.lean,
metadata.toml}`.

## Checks

- Build: `lake build TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV.Suggested`:
  `✔ [6135/6136] Built TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV.Suggested (7.2s)`,
  then `Build completed successfully (6136 jobs).` 0 warnings. The file declares nothing, so there is
  no `sorry` warning either. `Suggested.lean` did not change after that build.
- Gate, on the committed state:

  ```text
  gate TwistedBundlesAndHermitianPencilsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  ```

  The runs before the commit differed only in `dirty=1`, for the uncommitted folder.
- Dependency check:

  ```text
  depcheck: 91 roadmaps, 384 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line.
- Section check:

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
  sections: 0 finding(s) against aac8359da2ed (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- `roadmaps resolve` on the ported README lists three citations found nowhere, each expected:
  RankTestsAndBlockApproximationPartII §3.1 (that roadmap is an accepted package on the board, not
  yet a pull request: see Unresolved), and EtaleCohomologyFoundations §F.9 and PurityForFlatCohomology
  §7.16, two of the sections that this branch adds in `7e32cc8`. It found no unresolved Lean name.
  It did not check names outside TauCetiRoadmap, so I grepped the pinned sources in this worktree's
  manifest (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). Every backticked name exists under the name
  written, for example:
  - `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`:
    `Mathlib/RingTheory/Regular/IsSMulRegular.lean:174`;
  - `Submodule.le_of_le_smul_of_le_jacobson`: `Mathlib/RingTheory/Nakayama.lean:155`;
  - `Nat.ModEq.pow_totient`: `Mathlib/FieldTheory/Finite/Basic.lean:532`;
  - `iterateFrobeniusEquiv`: `Mathlib/FieldTheory/Perfect.lean:133`;
  - `Nat.lt_pow_succ_log_self` (needs `1 < b`), `Nat.pow_log_le_self` (needs `x ≠ 0`):
    `Mathlib/Data/Nat/Log.lean:195, 170`;
  - `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`:
    `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:63` (needs the base locally noetherian
    with regular local rings, which a field is);
  - `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`:
    `TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41`;
  - `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`:
    `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147`;
  - `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`:
    `TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187` (its second argument a finite
    locally free sheaf, as 10.3(iii) uses it);
  - `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`: `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140`
    (first field `CompactSpace X`);
  - `TauCeti.AlgebraicGeometry.InvertibleSheaf`: `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170`;
  - `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`: `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73`;
  - `AlgebraicGeometry.Scheme.Modules`: `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean:38`;
  - `AlgebraicGeometry.Scheme.smallEtaleTopology`: `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51`.
- `#check` comparison: `Suggested.lean` has no declaration, so there was nothing to elaborate or
  compare, and nothing changed.
- `metadata.toml`: `topic = "math.AG"`, `core = true`, as for the other parts of the series and the
  folders on main in algebraic geometry. The roadmap builds algebraic geometry, a core area.

## Draft pull request body

This roadmap serves the Tate conjecture for divisors on smooth projective schemes of dimension at
most two over a finite field: line-bundle classes span the Frobenius-fixed part of
`H²(X_F̄, ℚ_ℓ(1))`. TwistedBundlesAndHermitianPencils deduces that conjecture from its exclusion
statement. Through it, the roadmap also serves the finiteness of Tate–Shafarevich groups and the
rank and leading-coefficient formula for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields deduces from the conjecture for surfaces. The planned fifth
part of the series stands between this roadmap and those results. It is to prove the exclusion
statement from two inputs: the geometric deformation statement of
TwistedBundlesAndHermitianPencilsPartIII, and the compression statement derived here. It is also to
prove three endpoint statements; from those, with the extraction statement of
RankTestsAndBlockApproximationPartII, this roadmap derives compression.

As the fourth part of the series, it does three things:

- It reads the cochain gerbes g ∈ Gerb(X) of RankGapsOnThickCrosses through a root of unity. Every
  class of `H²(X, ℤ/n)` is carried by some g, and every g with gⁿ = 1 carries exactly one class. g is
  a curvature exactly when the Brauer image of its class vanishes. g is the curvature of an n-th root
  of the twisted line of a line bundle L exactly when its class is the Kummer class of L. The same
  holds for pairs (X, Z), with carriers trivial over Z.
- It takes codes of coherent modules at the 2d marked points of the thickened curve D_m of a panel.
  It proves, given the extraction statement, that a module flat along x to order m whose restriction
  to D is fit with allowance c and rank r has a code good of rank r, once
  max(c, 0)·d + |χ(O_D)| + 1 ≤ q.c.
- On a scheme with an ample invertible sheaf, finitely many torsion elements of Gerb(X) admit
  twisted bundles of one positive rank, through the Brauer comparison of Gabber and de Jong.

These pieces lead to the compression statement. Let k be algebraically closed of characteristic
p > 0, U a panel and D deformation data for it. Assume four named statements over k: availability of
jet templates, goodness of Frobenius pushforwards, vanishing on dilated families and the extraction
statement. Then one exponent A has this property. For every n prime to p at which D is sufficient,
every curve-zero relative class α has a carrier g of c_D·α and twisted bundles G_i of charge g^i
(i < n), all of one rank, that form a family compressed of degree A. The route builds packets of
carriers on dilated families. It pushes them by Frobenius and slices them at jets. It interpolates
their codes along the base curve through one global signal section, and synthesises one repertoire
of polynomial size. It then reads frames and letters off the extracted tuples after a last
Frobenius. On panels with smooth total space this is compression in the sense of
RankGapsOnThickCrossesPartII.

Five general inputs that the suppliers lacked are added to them as new sections at the end of a
layer:

- twisted modules on 𝔾_m-banded gerbes over any scheme (HeightsRationalPointsAndObstructions §2.30);
- twisted sheaves of a common rank on gerbes with torsion classes (PurityForFlatCohomology §7.16);
- layers of modules flat along a multiple divisor (SchemeAndStackFoundations §2.26);
- Riemann–Roch along a divisor and interpolation of germs on curves (SchemeAndStackFoundations §3.9);
- gerbes neutralised along a closed subscheme, classified by `H²(X, j_!j^*A)`
  (EtaleCohomologyFoundations §F.9).

## Roadmaps this one depends on that are still pull requests

- RankGapsOnThickCrosses
- RankGapsOnThickCrossesPartII
- RankTestsAndBlockApproximation
- TwistedBundlesAndHermitianPencils
- TwistedBundlesAndHermitianPencilsPartII
- TwistedBundlesAndHermitianPencilsPartIII

RankTestsAndBlockApproximationPartII is also a supplier, with 30 citations on the `*Needs:*` lines
of Layers 2–4 and more in their Dependencies paragraphs. It is not a pull request yet: its package is accepted on the
board, and it stands at line 527 of the merge order, before this roadmap. The worker names it in the
merge-order paragraph with the six above. Its pull request must be open before this one can merge.

DivisorClassesOnSurfacesOverFiniteFields, also a pull request and earlier in the merge order, is cited
in prose only: in the Summary and in Scope and ownership, at its §§8.1, 8.4 and 10.6–10.8. It appears
on no `*Needs:*` line and in no contract. The planned TwistedBundlesAndHermitianPencils Part V is a
consumer, named in prose.

No id this README cites is defined only by an open revision. The overlap report listed
SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 under that heading,
because it read main without `7e32cc8`. This roadmap cites the sections that its own branch adds
there, not those of the open pull requests. Their ids collide with those pull requests' additions;
see Unresolved.

The Needs lines also cite three sections that RankGapsOnThickCrosses adds to
SchemeAndStackFoundations, by layer and description: "SchemeAndStackFoundations Layer 0 (its section
on Frobenius on line bundles, thickenings and fibres)", §0.34 at that pull request's head; the
section of Layer 2 on Godement cochains on the small étale site, §2.27 there; and the section of
Layer 2 on divisor sequences along nilpotent ideals, §2.28 there. They become ids once that roadmap
merges. The dependency is already carried by RankGapsOnThickCrosses itself.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, and it is carried unchanged:

- it has one module docstring, "Twisted bundles and hermitian pencils, part IV: target signatures";
- it has the namespace and no declaration;
- it has one import, `Mathlib.AlgebraicGeometry.Sites.Etale`, which exists at the pin.

The docstring says why none of the four headlines is statable. I re-checked that claim at the pinned
Tau Ceti:

- There is no Godement resolution on a site. The Godement files are `TauCeti/Topology/Sheaves/Godement/`
  and `TauCeti/Topology/Sheaves/Cohomology/Godement`, on topological spaces. So there are no cochain
  rings C⁰, C¹, C², no Gerb(X) and no twisted bundles.
- The gerbes at the pin are `TauCeti/CategoryTheory/Sites/Descent/` (gerbes and bandings on sites).
  They have no twisted modules.
- Panels, codes of sheaves, paths and dilated families are in neither library. Their roadmaps are
  not on main.

The parameter statement 11.1 is arithmetic of naturals on free variables. It is no headline and
stays in the README.

## Supplier replacements and duplication removals

None in this port. The package had already replaced its restatements by citations. Root data, pairs,
curve-zero classes and the generic-point injectivity cite TwistedBundlesAndHermitianPencils. Flags,
panels, cochain rings and twisted bundles cite RankGapsOnThickCrosses. Corners, codes, extractors and
the extraction statement cite RankTestsAndBlockApproximationPartII. Paths, dilated families, travels
and deformation data cite TwistedBundlesAndHermitianPencilsPartIII. Library facts cite Mathlib and
Tau Ceti by name.

I ran the duplication sweep by object against main and the open heads, with `roadmaps grep`:

- codes of sheaves or modules at marked points;
- jet templates and availability;
- carried and pair classes;
- compression and compressed families;
- section transitions;
- twisted bundles of a common rank;
- pointed gerbes and neutralisations along a closed subscheme.

The sweep found no second owner:

- Codes of sheaves and jet templates occur nowhere else.
- Carried classes occur only in TwistedBundlesAndHermitianPencils. That roadmap places them in this
  part ("planned … in TwistedBundlesAndHermitianPencils, Part IV").
- Compressed families are defined in RankGapsOnThickCrossesPartII §15.2, which this roadmap cites.
  TwistedBundlesAndHermitianPencilsPartIII names the compression statement as this part's.
- "Section transition" elsewhere (MorseNovikov, HeegaardFloer, AdicSpacesPartIII) is a different
  notion.
- "Common rank" elsewhere is unrelated: HilbertModularVarietiesAndShimuraCurvesPartII §3.1 concerns
  patched modules, and the other hits are generic phrases.
- Pointed μ_n-gerbes are DivisorClassesOnSurfacesOverFiniteFields §8.1, over noetherian schemes with
  n invertible. The EtaleCohomologyFoundations §F.9 that this branch adds is the general
  classification, for every abelian sheaf on every scheme. Scope and ownership says so.

RankGapsOnThickCrosses lists the readout through a root of unity, pair classes and pointings, and
positive-rank twisted bundles in cochain form as the subject of this roadmap. So no edit was needed.

## Edits made in the port (package → port)

The package README was already in the upstream order: Summary, How to read the build, Conventions,
Layers 0–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No
reordering was needed. Edits:

- **Summary.** The end goal now states the Tate conjecture as mathematics ("classes of line bundles
  span the Frobenius-fixed part of H²(X_F̄, ℚ_ℓ(1))"), as the filed "Why it matters" does. "The
  compression statement proved here" now says "derived here": 12.1 derives Comp(k) from four named
  statements and does not prove it outright.
- **N01 (REV-PKG~2, format note).** The Status lines of 0.5 and 0.7 no longer repeat their Locator
  ("no Lean counterpart"; "the formal library proves the case 0.4").
- **Sign in the routes of 0.2(a) and 0.7.** "The class of g in H²(X, 𝔾_m) is ±exp_ζ(x)" now reads
  −exp_ζ(x). The sign is forced by the definition ζ(c) = g⁻¹ and agrees with 0.6(b) (class −ζ_*x).
  The statements, about vanishing, are unchanged.
- **Downstream consumers, Part V.** The list of what Part V is planned to cite read "0.3–0.4, §1,
  2.1–2.4, 3.1–3.2, 7.5 and 12.1". It now reads "0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4, 3.1, 3.2 and
  12.1", the ids that the accepted design of TwistedBundlesAndHermitianPencilsPartV cites. That
  design cites no 7.5 and does cite 0.7, and "§1" was no id of this roadmap.
- **Needs lines and Dependencies citing the five added sections.** They cited the units by layer and
  description, as at the design stage ("HeightsRationalPointsAndObstructions Layer 2 (its section on
  twisted modules on 𝔾_m-banded gerbes, which this roadmap adds)"). The units now stand in the
  suppliers on this branch, so these lines cite them by id: HeightsRationalPointsAndObstructions
  §§2.6a and 2.30, PurityForFlatCohomology §§7.10 and 7.16, SchemeAndStackFoundations §2.26 and §3.9,
  and EtaleCohomologyFoundations §§F.0.4 and F.9. This was done in 0.5, 0.6, 1.1, 5.2, 5.3, 7.5, 8.3
  and the Dependencies paragraphs of Layers 0–3. The section check resolves them against the branch
  (0 findings). Run on a copy outside the worktree, it read the suppliers on main and refused them
  (8 UNRESOLVED), so the ids are right only together with `7e32cc8`, as intended.
- **C01 (REV-PKG~2), the TwistedBundlesAndHermitianPencilsPartIII half.** Already applied in the
  package: every citation of that roadmap on Needs lines carries `§`.
- **C02 (REV-PKG~2).** It asks for no edit. The id collisions are listed under Unresolved.

## Unresolved

- **Signs on the RankTestsAndBlockApproximationPartII citations (C01 of REV-PKG~2, second half).**
  The review asked for the section signs to be restored "no later than the port". On the Needs lines
  and in the Dependencies paragraphs they still read "RankTestsAndBlockApproximationPartII 3.1",
  with no sign, 60 occurrences in all. With the signs restored, the section check returns
  30 `UNRESOLVED: … RankTestsAndBlockApproximationPartII §…: no roadmap has that name` lines. I ran it
  on a copy. The reason is that this roadmap has no content pull request yet, and the push gate
  counts those lines as section-check failures. So the signs stay off. This means that the mechanical
  checks do not read these citations. I read them by hand against the accepted design of that
  roadmap (board `packages/RankTestsAndBlockApproximationPartII/design/README.md`): §§2.1, 3.1–3.5,
  4.1–4.4, 6.4 and 6.5 each state what is used here. Examples are setups with b ≥ (2ch + 2)(1 + dhL)N,
  the size bound dim S_A ≤ r·Σ_(j<m)(d(s − j) + c), the five properties of an extractor, and the
  existence of an extractor for #k ≥ 2d. When that pull request opens, the worker should put `§`
  before each such id (`RankTestsAndBlockApproximationPartII §3.1`, `… §§3.1, 3.2 and 3.3`). The ids are
  the design's; if its package renumbers, they follow it.
- **Ids shared with other open pull requests.** SchemeAndStackFoundations §2.26 is also added, with
  other subjects, by the open pull requests that add TwistedBundlesAndHermitianPencils,
  RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields.
  HeightsRationalPointsAndObstructions §2.30 is also added by the pull request that adds
  RankGapsOnThickCrosses. All four are earlier in the merge order. So if one of them merges first,
  this pull request renumbers its addition and its citations. The citations are:
  - §2.26: 1.1 (API bullet and Needs), 5.3 Needs, 8.3 (route and Needs), the Dependencies of
    Layers 1–3, Downstream consumers, Scope and ownership, and the contract under
    SchemeAndStackFoundations;
  - §2.30: 0.5 ((ii), Needs, Status), 7.5 (Locator, Status, Needs), the Dependencies of Layers 0 and
    3, Downstream consumers, Scope and ownership, and two places in the contracts.

  SchemeAndStackFoundations §3.9, PurityForFlatCohomology §7.16 and EtaleCohomologyFoundations §F.9
  collide with no open head.
- **Statuses resting on OAI26lib.** I did not fetch the formal library in this port. The statuses
  "proved in the collection's Lean development" rest on the package's reviews, which read 15 sampled
  locators at commit 25d68c0. They stay as filed.

## Ownership against open work

This roadmap owns:

- the classes carried by cochain gerbes and their pair classes (Layer 0);
- codes of sheaves at marked points and their goodness (Layer 2);
- packets of carriers, interpolation along the base and synthesis (Layer 3);
- the output, hits through modules and the compression statement (Layer 4);
- the three endpoint statements as named statements (Layer 1).

TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and RankTestsAndBlockApproximationPartII
each name this part as the home of these objects (Scope and ownership, *Ownership*). The search
covered main, the open roadmap pull requests through `roadmaps grep` (459 heads) and the board
packages and designs of the series. No other roadmap states any of them.

## Supplier citations (checked at the heads listed)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1–0.7, 2.2, 2.3, 7.1, 7.3, 7.5, 9.2, 10.3–10.5 | RankGapsOnThickCrosses §§1.1, 1.2, 2.1, 2.2, 2.3, 2.7, 2.8 | yes (open head) | yes | ∂u = d₁(u)/d₀(u), L_M = d₀(e)/d₁(e), curv = ∂⁻¹; §2.7 Checks: [g] = −1 mod n for g = curv S on ℙ¹; §2.8 (L2) needs n invertible (n prime to p in 2.3); calm defined on a board |
| 10.2–10.5, 12.1, 12.2 | RankGapsOnThickCrossesPartII §§15.1, 15.2 | yes (open head) | yes | ρ_e = p^(2e)[k : k^p]^e, ρ_1 = 8 over K(s); hits for calm G on π smooth; pushes are defined up to class, so E ≅ push is a push (10.5) |
| 0.1, 0.2, 0.4, 0.7, 7.4, 12.1 | TwistedBundlesAndHermitianPencils Conventions (iii), §§1.1, 3.1, 4.3, 4.4 | yes (open head) | yes | root datum needs n invertible; exp_ζ = ζ_* then μ_n ⊂ 𝔾_m |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes (open head) | yes | "trivial along" = specified isomorphism L\|_D ≅ O_D |
| 1.2, 2.1–2.4, 3.1, 3.2, 4.3, 7.3, 7.4, 8.1–8.4, 9.2, 9.3, 12.1, 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.1–20.4, 24.1, 24.2 | yes (open head) | yes | 20.2 deg Δ ≥ 0 and an ample bundle on X; 20.3 ι_j cut out by (π^*t_c)^j; 20.4 deg Δ ≤ κ·e; 24.1 ν bijective on local rings at marks; 24.2 lattice and transport clauses |
| 6.3, 8.3, 10.3, 10.4 | RankTestsAndBlockApproximation §§1.1–1.3 | yes (open head) | yes | repertoire size = sum of dimensions; δ ≥ 1 makes equal-dimensional tuples δ-near |
| 4.1–12.2 | RankTestsAndBlockApproximationPartII §§2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5 | design on the board | yes | bare form, not read by the section check (Unresolved) |
| 0.5, 7.5 | HeightsRationalPointsAndObstructions §§2.6a, 2.30 | main, this branch | yes | 2.6a μ_n over noetherian X; 2.30 𝔾_m over any X |
| 7.5 | PurityForFlatCohomology §§7.10, 7.16 | main, this branch | yes | |
| 0.5, 0.6, 7.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3, 4.20 | main | yes | |
| 5.3 | WeightedBlowUps §6.2 | main | yes | Tor-vanishing for monomial ideals along a regular sequence gives the filtration of O_(X,p)/(x^m, t^B) by k·x^a t^b; X is projective over k, hence noetherian |
| 0.3, 0.6 | EtaleCohomologyFoundations §§0.7, F.0.4, F.9 | main, this branch | yes | |
| 1.1, 4.2, 5.2, 5.3, 8.3, 9.3 and others | SchemeAndStackFoundations §§0.4, 0.29, 2.6, 2.11, 2.26, 3.3, 3.9 | main, this branch | yes | the filed §5.9 is a slip (Doubts) |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions (iii), Frobenius on thickenings | 𝔸¹ = Spec k[t], x = t, q = 1 | F_1^*t = t^p, so F_1⁻¹{t = 0} = {t^p = 0}: Fr_(1,1) is Spec k[t]/(t^p) → Spec k[t]/(t) | holds | none |
| Conventions (iii), composite | m = h·p^a | Fr_(a,h) ∘ Fr_(e,hp^a) and Fr_(e+a,h) are both F_(e+a) on D_(hp^(e+a)) | holds | none |
| 0.1 carrying | n = 1; Spec K, K separably closed; ℙ¹, n = 3, g = curv S, S³ = L_O(1) | n = 1: ζ(0) = 1, only g = 1 carries; H²(K, ℤ/n) = 0; on ℙ¹ [g] = −1 mod 3 in H²(μ_3), so ζ(c) = g⁻¹ has class +1 = c₁(O(1)) | holds; with ζ(c) = g the class would be −1 and 0.2(c) would fail | none |
| 0.2(a) | Spec ℝ, n = 2, quaternion class | H²(ℝ, ℤ/2) = ℤ/2 → Br(ℝ) = ℤ/2 bijective (H¹(ℝ, 𝔾_m) = 0); exp ≠ 0 and no twisted line of curvature g | holds | route: ±exp_ζ(x) → −exp_ζ(x) (from ζ(c) = g⁻¹, as 0.6(b)) |
| 0.2(b) | ℙ¹, n ≥ 2, g = curv S | g is a curvature but carries c₁(O(1)) = 1 mod n ≠ 0; S^n = L_O(1) ≠ 1 | the hypothesis T^n = 1 is needed | none |
| 0.2(c) | M = O_X | x = c₁(O) = 0; T = 1, T^n = 1 = L_O for the frame 1 | agrees with (b) | none |
| 0.3 pair classes | Z = ∅; Z = X | Z = ∅: the subcomplex is everything, 0.1 again; Z = X: j_!j^* = 0, H²(X, X; ℤ/n) = 0, only g = 1 carries | holds | none |
| 0.4 | 𝔸¹ with infinitely many origins | smooth and integral over k, not quasi-compact, so not of finite type and not noetherian | outside 0.4 and 0.7, as the Check says | none |
| 0.5(i) | g = 1; Spec ℝ, quaternion g | g = 1: 𝒢_1 = B𝔾_m, global object 1, class 0; quaternion g: no global object (0.2(a)), class ≠ 0, 2·class = 0 | holds | none |
| 0.5(ii) | automorphism ζ₃; X = Spec k ⊔ Spec k, ranks (1, 2) | pullback acts by ζ₃ (weight 1), not ζ₃² = ζ₃⁻¹; ranks (1, 2) come from no single index | constant rank #I needed | none |
| 0.6 | Z = ∅; panel, Z = D, Z′ = D_m | Z = ∅: class −ζ_*π(x), RankGapsOnThickCrosses §2.7(i) with 0.1; \|D_m\| = \|D\|, so D → D_m is a universal homeomorphism | holds | none |
| 0.7 | Spec ℝ, n = 2; n = 1 | quaternion g has no generic line, so the statement is silent; n = 1: x = 0 | holds | none |
| 1.1 x-flat | m = 0, 1, 2; ℙ², x a line | m = 0: ker(id) = 0 = M; m = 1: xM = 0; m = 2: i_*O_D has ker x = M ≠ xM = 0, while O_(D_2) has ker x = (x) = x·O | definitions separate the two | none |
| 1.1 fit | conic panel, d = 4, D ≅ ℙ¹, H\|_D = O(4), M = O_D | χ = 1; c = 1: 1 ≤ 4 and H¹(O(4n)) = 0 for n ≥ 1; c = 0: 1 ≤ 0 fails | holds | none |
| 1.2 | O_(D_2) on ℙ² | x-torsion is xO_(D_2) ≅ O_D(−1); Hom(O_D, O_D(−1)) = H⁰(ℙ¹, O(−1)) = 0 | not an iterated extension of two copies of O_D | none |
| 2.1 | z = 0; a = 0 | no model, covers nothing; a ≥ 1 required | holds | none |
| 2.2 | n = 1; g = 1 | n = 1 forces g = 1, digits in {0}; g = 1 with T = 1 | holds | none |
| 2.3 | p = 2, n = 3; F_1 on a smooth total space of dimension 3 | φ(3) = 2: 2² = 4 ≡ 1, 2 ≢ 1 mod 3; rank 2³ = 8 over 𝔽̄₂, 2³·2 = 16 over 𝔽₂(s) | the multiplicity #I·p^(3q) needs k perfect (k algebraically closed in 2.4) | none |
| 2.4 | empty family; n = 1 | any templates sample the empty family; at n = 1 only g = 1 is admissible | holds | none |
| 3.1 (good), (layers) | smooth surface, p = 2, q = 1; product path | F_1 of rank 2² = 4 = p^(2q); C_(j,m) = D_m × Spec k[τ]/(τ^j), layers τ^aM/τ^(a+1)M ≅ M\|_(D_m) | holds | none |
| 3.2 (positive) | constant family, A = O_C, C of genus 1 | h¹(C, O_C) = 1, so H¹ of a pulled-back module with nonzero sections on the panel factor is nonzero | positive degree needed | none |
| 4.1 | Spec k[x, t]/(x^m), all sites at the origin, M = O | corner k[x, t]/(x^m, t^B) of dimension mB; sections infinite-dimensional | laws hold, size fails | none |
| 4.2(i) | k[t]_(t), x = 0, 0 → tO → O → k → 0 | corners mod t^B: dimensions B, B, 1; tO/t^(B+1)O → O/t^BO has kernel t^BO/t^(B+1)O ≠ 0 | regularity of t on R needed | none |
| 4.2(iii) | Spec k[ε]/(ε²) → Spec k, x = t = 0 | f^*M → M′ the identity, but the stalk map k → k[ε]/(ε²) is not onto; corners of dimensions 1 and 2 | bijectivity of the stalk maps before base change needed | none |
| 4.3 | mark of side Y, M = O, m = 2, B = 3 | axis y: basis 1, y, y², x, xy, xy², dimension 6 = 1·2·3; axis w a unit there: corner 0 | holds | none |
| 5.1 | j < m | s − j > 6P and d ≥ 2 give d(s − j) > 12P ≥ q.c | the difference is natural | none |
| 5.2 | conic panel: c = 3, −5; curve of genus g ≥ 2 | margin = 2, cost(3) = 14, cost(−5) = 2; h⁰(H^(s−j−c)) ≥ 1 − g + (s − j − c)d ≥ Σ l_σ + margin + χ(O_D) ≥ Σ l_σ + 1 | holds; without the margin the last step fails for g ≥ 2 | none |
| 5.2 (small) | c < 0 and c > 0 | c·d ≤ max(c, 0)·d ≤ q.c, so χ(M) + (s − j)rd ≤ r(d(s − j) + q.c) | holds | none |
| 5.3 | M = 0; m = 2, B = 3, r = 1 | zero code good of rank 0; corner dimension 6 = rmB (12 if the box were inclusive) | holds | none |
| 6.2 | a = 1 | M ≅ i_*L, code_R(M) ≅ code_U(L) by 4.2(iii), Iter(−, 1, −) | holds | none |
| 6.3(i) | λ = 2, j = 1, P = 1 | at most 2 items of dimension ≤ 2: size ≤ 4 = λ·(jλP²) | holds | none |
| 6.3(ii) | N = 1 | error 5 ≥ 1: every tuple of the same dimension as an approximable one qualifies (RankTestsAndBlockApproximation §1.2) | holds, says little at N = 1, as the Check says | none |
| 7.1 | r = 0 | (good) is stated for r ≥ 1 | hypothesis r ≥ 1 needed | none |
| 7.2, 7.5 | empty family; Spec ℝ, quaternion g | r = 1; r must be even (index 2) | holds | none |
| 7.5, torsion | [g] of infinite order | a bundle of index [r] and charge g has det of curvature g^r, so r[g] = 0 | torsion needed | none |
| 7.3, 7.4 | n = 1; z ↦ z∘u, n = 5, u = 2 | one carrier GU_0 of charge 1; carried class u⁻¹x = 3x | holds | none |
| 8.1 | e = 0 | Fr_(0,m) = id: slice(M) ≅ N | holds | none |
| 8.2 | κ = 0, ε = 1, deg Δ = 0 | padding = 2, short = 2, fading degree (m + B)·0 − 2 + 1 = −1; with "+ 1": 0, not < 0 | "+ 2" needed | none |
| 8.2, codimension | r = 0; r ≥ 1 | short·r·m(ds + q.c) ≤ long·r with long = short·(m(ds + q.c) + 1); strict iff r ≥ 1 | holds | none |
| 8.3 | S′ = 0 | relations hold vacuously; agreement then needs dim S_A ≤ long·r | consistent with RankTestsAndBlockApproximationPartII §3.4, Checks | none |
| 8.4 | deg Δ = κε (largest allowed) | (2m + B)κε + 1 < (2m + B)κε + 2ε for ε ≥ 1, so (m + B)deg Δ − short + 1 < −m·deg Δ | holds | none |
| 9.1 | j = 1, e = 0 | ranks r and r; Iter(code_V, 1, code_(E,1)) | holds | none |
| 9.3 | A = U, ν = id | the identity morphism of codes | holds | none |
| 9.4, 12.2 error budget | N′ = 9N | 5 + 2 + 1 + 1 = 9 steps; 9/N′ = 1/N | holds | none |
| 9.5 ceiling | J = m = A = P = 1 | a = 2, ceiling 2·(1·2·1) = 4 | holds | none |
| 10.1 channels | P = 1, σ = id; k = 𝔽₄, P = 2, σ Frobenius | quotient M → M/t^lM, kernel t^lM; read(ωv) = ω²·read(v) ≠ ω·read(v) | k-linear only for σ = id | none |
| 10.2 | h ≤ l | zero positions per i: Σ_(a<h)(h − a) = h(h + 1)/2 | holds | none |
| 10.3(iii), 10.4 | P = p^a, m = hp^a | s = (h + 6)P and Fr_(a,h)^*H_h = H_m^P give H_m^s; dim τ = r·p^(2e)·P² = r·p^(2(e+a)) = #M | holds | none |
| 10.4, perfectness | k = K(s), p = 2, e = 1, r ≥ 1 | push of rank 8r against #M = 4r: no E, the hit holds vacuously | the perfect-field clause is needed | none |
| 10.5 | k perfect, π smooth | ρ_e = p^(2e)·1^e = p^(2e) = the #M of 10.4 | holds | none |
| 11.1 | d = 2, c = 0, request (1, 14, 1), p = 2, 3 | target = 2·29·9 = 522; p = 2: 2^9 = 512 ≤ 522 < 2^10, b = 1024; p = 3: 3^5 = 243 ≤ 522 < 729, b = 729; b = 512 would be no setup | holds | none |
| 12.1 | n = 1 | one calm bundle of charge 1, compressed of degree A; the same A for every n | holds | none |
| Summary headlines | each against its section | carried classes = 0.1–0.3; codes of good modules = 5.2 with 5.3 (same hypotheses, Extract(k), clause (i) only); common rank = 7.5; compression = 12.1 with its geometric form | agree | "proved here" → "derived here" |

## Filed text

| filed section | where in the roadmap | row |
|---|---|---|
| Statement: scope paragraph | Summary; Conventions (vi)–(vii); Scope and ownership | reworded. The citation "Part I §6" (classes carried by cochain gerbes, filed as owned elsewhere) follows that text to Layer 0 here (0.1–0.4, 0.6). TwistedBundlesAndHermitianPencils places it in this part. RankTestsAndBlockApproximationPartII's filed §§1, 3–6 and 13 follow that roadmap's text to §§2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5. RankGapsOnThickCrossesPartII §15(b) is now §15.2 |
| Statement: statuses paragraph | Conventions (viii) | reworded; every status carried as filed |
| Statement: Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded. Each citation follows its roadmap's text: RankGapsOnThickCrosses §1(a)–(b) → §§1.1–1.2 and §2(a)–(c), (g) → §§2.1–2.3, 2.7; Part I §4(c)–(d) → §§4.3–4.4 and §4(e) → §4.4; Part III §§20, 24, 25 → §§20.1–20.4, 24.1–24.2, 25.1; DivisorClassesOnSurfacesOverFiniteFields §§7, 11 → its §8.4 and §§10.6–10.8. SchemeAndStackFoundations §5.9 is a slip (Doubts). The remark that AlgebraicCurves §5.3 is not used is not carried: it states nothing that is used |
| Conventions (i) | Conventions (i), (iv) | reworded: schemes in any universe, the formal library's universe 0 being a special case; modules only of neutral restrictions |
| Conventions (ii) | Conventions (ii) | same |
| Conventions (iii) | Conventions (iii) | same |
| Conventions (iv) | Conventions (viii) | reworded: files cited by name and declaration, not by line |
| §1(a), §1(b) | 1.1, 1.2 | same |
| §2(a), §2(b) | 2.1, 2.2 | same ("jet templates" for "templates") |
| §2(c) | 2.3 | corrected: F11. Filed: sampling over every G′. Now: over the G′ whose restriction to C_(jp^q, mp^q) is neutral, which is every G′ when g\|_D = 1 and n is prime to p |
| §2(d) | 2.4 | reworded: stated per field as Avail(k); "equal to O_D as families" read as "trivial along D" |
| §3(a), §3(b) | 3.1, 3.2 | same, per field |
| §4(a)–(c) | 4.1–4.3 | same |
| §5(a), §5(b) | 5.1, 5.2; SchemeAndStackFoundations §§2.26 and 3.9 (units) | same; the general statements of §5's Needs written as supplier units; corrected: C04 (REV-PKG, first round) in §3.9(2). Filed: h⁰(L) > Σ_i dim_k O_(X,x_i)/(u_i^(l_i)) for any u_i. Now: the same, with each quotient finite-dimensional over k |
| §5(c) | 5.3 | same: given the extraction statement |
| §6(a)–(c) | 6.1–6.3 | same; "catalogue" is RankTestsAndBlockApproximation's repertoire |
| §7(a) | 7.1 | reworded: "pointed" is "calm" (RankGapsOnThickCrosses §2.8); pushed(G, e, m) is defined where the restriction is neutral |
| §7(b) | 7.2, with 7.5 | same; 7.2 follows from 7.5 |
| §7(b′) | 0.5 | moved to Layer 0 |
| §7(c), §7(d) | 7.3, 7.4 | same |
| §7, comparison remark | 7.2, Checks | moved |
| §7, Needs (the two general statements) | HeightsRationalPointsAndObstructions §2.30 and PurityForFlatCohomology §7.16 (units) | reworded: written as units at the end of those layers, cited by id |
| §8(a)–(d) | 8.1–8.4 | same |
| §9(a)–(e) | 9.1–9.5 | same |
| §10(a)–(c) | 10.1–10.3 | same |
| §10(d) | 10.4, with 10.5 | corrected: F02. Filed: G hit in the sense of RankGapsOnThickCrossesPartII §15(b) on every panel. Now: hit through modules on every panel, and hit in §15.2's sense when U.X is smooth and G calm |
| §11 | 11.1 | same |
| §12(a) | 12.1 | corrected: F02. As filed for every panel, with compression through modules; the geometric form added |
| §12(b) | 12.2 | corrected: F02. As filed, with compression through modules, and §15.2's on smooth panels |
| §12, uses of the extraction statement | 12.2, Checks | moved |
| §13 (i)–(xiii) | Scope and ownership, comparison table | moved |
| §13, relation to DivisorClassesOnSurfacesOverFiniteFields | Scope and ownership | reworded: J7 at its §8.4 and the formal route at its §§10.6–10.8 |
| Why it matters (end goal) | Summary, first paragraph | reworded; the end goal as filed, now with the statement of the Tate conjecture |
| Known sources | References; the keys OAI26TCD, OAI26lib | same |

## Beyond the filed text

- In this port: the Summary's statement of the Tate conjecture and "derived here"; the sign
  −exp_ζ(x) in the routes of 0.2(a) and 0.7; the corrected list of Part V's planned citations; the
  ids of the five added sections on the Needs lines and in the Dependencies paragraphs.
- From the package, carried unchanged:
  - Layer 0 as a layer, with 0.6 and 0.7;
  - 7.5, the general form of 7.2;
  - 10.5 and the geometric form of 12.1;
  - the named statements per field;
  - the API bullets and Checks;
  - the five supplier units (HeightsRationalPointsAndObstructions §2.30, PurityForFlatCohomology
    §7.16, SchemeAndStackFoundations §§2.26 and 3.9, EtaleCohomologyFoundations §F.9);
  - the Locator lines of 0.7, 7.5 and 10.5;
  - Downstream consumers.

## Doubts about the filed text

- **The filed "SSF §5.9"** in §5's Needs is a plain slip. SchemeAndStackFoundations §5.9 on main is
  "Surfaces: the relative intersection pairing and the comparison with arithmetic surfaces". The
  statement used is the divisor sequence for vector bundles on the multiples of a Cartier divisor,
  in the Layer 2 section that RankGapsOnThickCrosses adds, and SchemeAndStackFoundations §2.26. The
  design corrected it and the port keeps the correction.
- **The sign of carrying** (from the design). With ζ(c) = g, the Chern-class clause of Part I's §6(b)
  fails on ℙ¹: the class of curv S is −1 mod n. The roadmap defines carrying by ζ(c) = g⁻¹, the
  formal library's choice, and keeps the clause.
- **RankTestsAndBlockApproximationPartII** is carried as filed. Its citations cannot be checked
  mechanically until it has a content pull request (Unresolved).
- **Statuses "proved in the collection's Lean development".** I did not open OAI26lib in this port;
  the statuses stay as filed (Unresolved).


Pull request: #8224 (roadmap/twisted-bundles-and-hermitian-pencils-part-iv at 0205b7e)
