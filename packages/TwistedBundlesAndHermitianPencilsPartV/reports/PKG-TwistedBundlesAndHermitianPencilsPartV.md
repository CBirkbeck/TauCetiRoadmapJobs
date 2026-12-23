# PKG-TwistedBundlesAndHermitianPencilsPartV: package report

Deliverables: `packages/TwistedBundlesAndHermitianPencilsPartV/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.AG"`, `core = true`), `sources.toml` (unchanged: the two cited works,
OAI26TCD and OAI26lib, with their `cited_for` lists already matching the sections that cite them),
`additions.json` and six units under `additions/` (no `.lean` units). `design/plan.json` is untouched.

The README is the accepted design written out in the package shape: Summary and guide, Conventions,
Layers 0–4 (sections 0.1, 1.1, 1.2, 3.1, 4.1, 6.1–6.3, 7.1–7.3, 8.1–8.4, 9.1–9.2, 10.1–10.3,
11.1–11.2, 12.1–12.4, each with its *Needs:* line), Downstream consumers, Scope and ownership, Exact
supplier contracts, References. Every target, Check and worked example of the design is kept.

## Headline theorems

| headline | README | stated in `Suggested.lean`? | what the pins lack |
|---|---|---|---|
| Good pushes: the push laws hold for every panel over a perfect field of characteristic p | 3.1 | not statable | flags, panels, thickenings D_m and marked points (RankGapsOnThickCrosses §§1.1–1.2), paths and jets (TwistedBundlesAndHermitianPencilsPartIII §20.1), flat/fit/good modules and iterated extensions (TwistedBundlesAndHermitianPencilsPartIV §§1.1–1.2) |
| Vanishing: the dilation laws hold for every dilated family over a perfect field | 4.1 | not statable | dilated families (TwistedBundlesAndHermitianPencilsPartIII §20.2), besides the above |
| Availability of jet templates | 11.1 | not statable | Gerb(X), twisted lines and bundles (Godement cochain rings over geometric points, RankGapsOnThickCrosses §§2.1–2.3); tame modules, jet templates, admissibility, sampling (TwistedBundlesAndHermitianPencilsPartIV §§2.1–2.4) |
| Compression holds over every algebraically closed field (and its geometric form) | 11.2(b) | not statable | deformation data and sufficiency (TwistedBundlesAndHermitianPencilsPartIII §§24.1–24.2), pair classes carried by cochain gerbes (TwistedBundlesAndHermitianPencilsPartIV §0.3), frames/letters/repertoires/compressed families (RankGapsOnThickCrossesPartII §15.2) |
| Exclusion from bounded exponent, and the formal library's seven-input instance | 12.3, 12.4 | not statable | boards, levels, badness (RankGapsOnThickCrosses §§1.3, 2.8), bounded exponent (RankGapsOnThickCrossesPartII §15.3), Frobenius germs, curve-zero classes of pairs, the bound and Excl(p) (TwistedBundlesAndHermitianPencils §§4.1–4.5) |

The module docstring of `Suggested.lean` names each of these with what it lacks; the file declares
nothing (namespace `TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartV`, empty), as the accepted
design's Conventions (viii) planned and as Parts III and IV of the series do. The general lemmas 0.1
(regularity under a fixed pull-back) and 10.1 (the sampler on a curve) are steps, not headlines; the
docstring says they stay in the README. No definition was added (no headline is statable, so none is
needed). Mechanical `#check @name` comparison: there is no declaration to check.

## Elaboration

`lake env lean packages/TwistedBundlesAndHermitianPencilsPartV/Suggested.lean`, run from the content
checkout: exit 0, no output. `sorry` warnings: 0. Other messages: none. Imports:
`TauCeti.AlgebraicGeometry.Frobenius.Iterate` and `TauCeti.AlgebraicGeometry.VectorBundle.Degree`
(the carriers the docstring names as present at the pins; both object files existed, nothing was
built). No `set_option`, no `import Mathlib`.

## Dependency check

```
depcheck: 90 roadmaps, 380 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line (last run, after the repair of the *Needs:* lines below: the same
roadmaps and edges as before it, the edges to TwistedBundlesAndHermitianPencilsPartIV and
RankTestsAndBlockApproximationPartII included; an earlier run on the design's citations reported 89
roadmaps, 376 edges, 0 problems).

## Section check

After the repair (last run, on the final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII (#8113 at a6d41fb); RankGapsOnThickCrosses (#7685 at 0eaa575); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against 23d4d36b3a89 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. `tauceti-roadmap signs` on the README:
`signs: 0 problem(s)`, both with the default list of roadmap names and with a list that adds
TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII.

**Repair of the worker's check (section-needs=34).** The previous README gave 34 `UNRESOLVED:` lines,
all on *Needs:* lines: 23 `TwistedBundlesAndHermitianPencilsPartIV §…: no roadmap has that name`, 3
`RankTestsAndBlockApproximationPartII §…: no roadmap has that name` and 8 for the six
SchemeAndStackFoundations units of `additions/` (§§0.32, 2.26, 2.27, 3.9, 3.10, 4.26), which main does
not have yet. Only statements of dependency changed; no statement, proof route, Check or prose citation
did.

- The six units, on the *Needs:* lines of 1.1, 4.1, 8.3, 9.1 and 10.1 only, are now cited by their
  layer and their title, the form the README already uses for the SchemeAndStackFoundations sections
  that RankGapsOnThickCrosses supplies: `SchemeAndStackFoundations Layer 0 (its section on Frobenius
  through a thickening)`, `Layer 2 (its section(s) on general position and covers by unit loci, and on
  generation along thickenings)`, `Layer 3 (its section(s) on negative twists and kernel bundles on
  curves, and on simultaneously nonspecial twists)`, `Layer 4 (its section on deformation with fixed
  determinant)`. Every title is the heading of the unit. The routes, the Dependencies paragraphs, Scope
  and ownership and the supplier contracts keep the ids §§0.32, 2.26, 2.27, 3.9, 3.10 and 4.26 that the
  units carry, so the citation by id is unchanged; the section check reads none of those as a need.
- The citations of TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII on
  the *Needs:* lines and in the Dependencies paragraphs (3.1, 4.1, 7.3, 8.4, 10.3, 11.1, 11.2, 12.1–12.4,
  and the Dependencies of Layers 0–4) are written with the roadmap's name before each id and no section
  sign (`TwistedBundlesAndHermitianPencilsPartIV 1.1, TwistedBundlesAndHermitianPencilsPartIV 1.2 and
  TwistedBundlesAndHermitianPencilsPartIV 3.1`; the range §§4.1–4.4 written out as 4.1, 4.2, 4.3 and
  4.4), the form the package of TwistedBundlesAndHermitianPencilsPartIV uses for its board-only
  suppliers. Neither roadmap is on main or in an open pull request, so the section check cannot read
  them; with the sign it reports them as unknown roadmaps, without it it reads nothing for them. The
  prose citations keep the sign. The ids are the same as before: §§0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4,
  3.1, 3.2 and 12.1 of Part IV and §§4.1–4.4 and 6.4 of RankTestsAndBlockApproximationPartII.
- Verified with the content repository's own reader (`gen_goals`/`check_sections.py` at main
  23d4d36b3a89, run over a throwaway copy of main holding the six roadmaps that the gate reads at their
  open heads): (1) as the gate runs it, 0 findings, and the ids of this roadmap's own sections read from
  its statements of dependency are exactly those of the previous README (same multiset of own needs, no
  new own edge, so no false edge from the bare ids); (2) with the Part IV package (board commit b6e1d3c)
  and the RankTestsAndBlockApproximationPartII design (board commit 3a1e7e3) added to that copy as
  roadmaps, every one of the rewritten citations resolves to the section of that roadmap with the same
  number (none unresolved, none read as this roadmap's own), the own needs are again unchanged, and the
  check still gives 0 findings for this roadmap.
- When Part IV and RankTestsAndBlockApproximationPartII reach the tree, the sign can be written again
  (`TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1`), and when the six units are applied
  to SchemeAndStackFoundations the *Needs:* lines can name them by id; either form then resolves.

## Supplier additions

The six `gaps` entries of the accepted plan, each written as a unit for SchemeAndStackFoundations (on
main), appended at the end of its layer with the next free id of main's numbering (no id below is named
in a "not used" sentence or after a bare section sign in its README; "Lemma 3.9", "footnote 8 to Lemma
3.9" and "§3.9.5" of a source are no reason to skip). Form: `###` heading like the layers' last units,
statement, route, `*Needs:*` citing only sections of SchemeAndStackFoundations on main and pinned
declarations, Checks; no source line, no record line, no gap wording.

| slug | id | layer | title | needs |
|---|---|---|---|---|
| frobenius-through-a-thickening | 0.32 | Layer 0: schemes and morphisms | Frobenius through a thickening | §§0.23, 0.29 |
| general-position-and-unit-locus-covers | 2.26 | Layer 2: sites and scheme cohomology | General position and covers by unit loci | §§2.2, 2.6 |
| generation-along-thickenings | 2.27 | Layer 2: sites and scheme cohomology | Generation along thickenings | §2.6 |
| negative-twists-and-kernel-bundles-on-curves | 3.9 | Layer 3: curves, divisors and Picard objects | Negative twists and kernel bundles on curves | §§2.6, 3.1, 3.3 |
| simultaneously-nonspecial-twists | 3.10 | Layer 3: curves, divisors and Picard objects | Simultaneously nonspecial twists | §§3.2, 3.3 |
| deformation-with-fixed-determinant | 4.26 | Layer 4: deformations, formal schemes, models and alterations | Deformation with fixed determinant | §§2.2, 4.1 |

No `.lean` unit: SchemeAndStackFoundations' `Suggested.lean` states only the headline theorems of
selected sections (its acceptance test), and these six are no headlines of that roadmap. No line was
added to its lists (the units need no supplier, consumer or reference entry beyond what the README
already lists).

Two adders of one id: RankGapsOnThickCrosses's open pull request adds its own SchemeAndStackFoundations
sections numbered 0.32 (fibres, projection formula), 0.34, 2.26 (étale direct images), 2.28, 2.29 and
AlgebraicModuliForArithmeticGeometry 1.8, and the package of TwistedBundlesAndHermitianPencilsPartIV adds
SchemeAndStackFoundations 2.26 and 3.9 on other subjects. The second to merge renumbers its addition and
its citations. To keep the README unambiguous, it cites the sections that RankGapsOnThickCrosses supplies
by layer and title only (review note N01) and its own additions by id in the routes, the Dependencies
paragraphs, Scope and ownership and the supplier contracts, and by layer and title on the *Needs:*
lines (see the section check above).

## Corrections and changes against the design

- Summary: names the neighbouring Parts in full in its opening paragraph and is trimmed to about 550
  words; states the compression headline precisely (a cochain gerbe g carrying c_Δ·α and twisted
  bundles of one rank and charges 1, g, …, g^(n−1), compressed of degree A, U.X smooth); availability
  names X and D smooth and n ≥ 1; "general pull-back" in the guide corrected to "fixed pull-back" (the
  title of Layer 0).
- Conventions (vi): rewritten without the narrative of how the roadmap was made ("the statements from
  which this roadmap was made", "Layer 0 and 11.2 are added"); "Nothing was built for this roadmap" in
  the status paragraph replaced by a timeless sentence.
- 0.1: the sentence on its home rewritten ("belongs in AlgebraicModuliForArithmeticGeometry Layer 1 …;
  stated here, in a section of its own, for 4.1"). Kept in this roadmap: the section of
  AlgebraicModuliForArithmeticGeometry it follows (regularity with uniform constants) is itself supplied
  by RankGapsOnThickCrosses's open pull request and is not on main, so a unit for
  AlgebraicModuliForArithmeticGeometry could not cite it (an addition cites only the supplier's main
  text).
- Planned-section citations replaced by the ids of the units in 1.1, 4.1, 8.3, 9.1, 10.1, the
  Dependencies paragraphs, Scope and ownership and the supplier contracts; on the *Needs:* lines the
  units are cited by layer and title (the repair recorded under the section check).
- 11.2: status "added; T1" changed to "T1" (process word).
- 12.4: the inputs written as a numbered list of seven, the rank test with its planar input being one
  input (review note C01); checked against the formal term, which has exactly seven arguments
  (OAI26lib, Assembly/TateSurface.lean, SurfaceTate.Exclusion.functionBSD; worker's extraction lines
  214–223). Route reworded accordingly.
- Downstream consumers: dropped the sentence "No part of the series consumes this one: it is the last"
  (a claim about the rest of the project that a later part would falsify).
- Scope and ownership: the six SchemeAndStackFoundations sections named by id; a line added leaving
  RankTestsAndBlockApproximation §§6.2, 8.7 and PlanarPricesInPositiveCharacteristic §6.4 to their
  owners (named inputs of 12.4).
- Exact supplier contracts: the parenthetical ids of the sections RankGapsOnThickCrosses supplies to
  SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry removed (N01); the planned-unit
  statements replaced by one-line contracts of §§0.32, 2.26, 2.27, 3.9, 3.10, 4.26 (the full statements
  are the units); §2.11 named with (EB).
- Review note N02 (the plan's `hypotheses` array for 11.2) concerns `design/plan.json`, which stays as
  the accepted design has it: not applied. The README already says that only the geometric form asks
  U.X smooth.

What the README could not support: nothing of the design was dropped. The *Needs:* lines cite Part IV
and RankTestsAndBlockApproximationPartII without the section sign until those texts are in the tree
(the section check above says why).

Notions moved down from later roadmaps: none.

## Duplication sweep

No removal. Checked by object against main, the open roadmap pull requests (`roadmaps grep` over 453
heads and main), the board packages of Parts III and IV and the design of
RankTestsAndBlockApproximationPartII, and the pinned libraries:

- Frobenius through a thickening: Tau Ceti has only the affine square-zero case
  (`AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`,
  TauCeti/AlgebraicGeometry/Frobenius/Thickening.lean); SchemeAndStackFoundations §0.26 has "some power"
  through a finite universal homeomorphism of finite-type 𝔽_p-schemes. Kept as §0.32, citing both.
- General position, generation along thickenings, kernel bundles of evaluation, nonspecial twists,
  deformation with fixed determinant: no statement found (greps for "nonspecial", "fixed/prescribed
  determinant", "kernel bundle", "syz(", "bijective at every", "unit loci", "globally generated with
  vanishing"); AlgebraicCurves on main places nonspecial refinements outside its scope; the
  affine-cover sentence of AlgebraicModuliForArithmeticGeometry §1.8 at RankGapsOnThickCrosses's head is
  a proof step without trivialisation or the bound δ + 1.
- Regularity under a fixed pull-back (0.1): AlgebraicModuliForArithmeticGeometry §1.8(d) at
  RankGapsOnThickCrosses's head asks f^*L ≅ K^q; 0.1 asks no relation. Kept.
- Roadmap-specific objects (returns, matching, small twisted lines, the regularity budget, stabilisers,
  clouds, tame payloads): no other owner (greps for "Steiner bundle", "stabiliser bundle", "tracks … copies",
  "regularity budget", "push laws", "dilation laws" find only unrelated symplectic roadmaps).
- The endpoint statements' definitions are TwistedBundlesAndHermitianPencilsPartIV's and are cited, not
  restated as definitions; 3.1 and 4.1 restate the laws only to prove them over perfect fields.
- Library declarations named in the README and units, verified at the pins by their declarations:
  Mathlib `AlgebraicGeometry.Flat`, `IsAffineHom`, `IsClosedImmersion`, `IsFinite`, `Smooth`,
  `isAffine_of_isAffineOpen_basicOpen`, `exists_nat_pow_near`, `Ideal.subset_union_prime`, `Matrix.det`,
  `Matrix.trace`, `MvPolynomial.funext`, `Nat.gcd_eq_gcd_ab`, `SheafOfModules.GeneratingSections`, core
  `Nat.div_add_mod`; Tau Ceti `AlgebraicGeometry.Scheme.iterateFrobenius`, `iterateFrobenius_add`,
  `iterateFrobenius_naturality`, `isUniversalHomeomorphism_iterateFrobenius`, `Spec_map_powRingHom`,
  `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`, `Hom.cohomologyPushforwardIsoOfIsAffineHom`,
  `Hom.pushforwardTensorPullbackIso`, `Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`,
  `Modules.homologyCechComplexIsoCohomology`, `TauCeti.AlgebraicGeometry.InvertibleSheaf` (with
  `eulerDegree` and
  `subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`),
  `LineBundleClass.IsAmple`, `Scheme.Modules.Cohomology`,
  `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`. The `roadmaps resolve` lead list reports only
  the two board-only roadmaps (Part IV, RankTestsAndBlockApproximationPartII) and says that it did not
  check library names on this host; the list above was checked by hand.

Ownership against open pull requests: checked with the tools over all open heads (Part III is now an
open pull request; Part IV and RankTestsAndBlockApproximationPartII are board texts, read at the board
commits named above). No declaration of `Suggested.lean` exists, so none can collide with another
roadmap's name.

## Supplier citations checked

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 3.1, 8.3, 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 (PR head a6d41fb) | yes | yes: affine smooth base curve with τ cutting out a k-point, proper π with split flag, jets V(t^j) | flat over the base by RankGapsOnThickCrosses §1.2 |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes: base curve, Δ with section and deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ | |
| 11.2, 12.2, 12.3 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2, 25.1 | yes | yes: scalar c ≥ 1; Y smooth projective integral of dimension 2 over k algebraic over a finite field; data sufficient at every ℓ^t | |
| 3.1, 4.1, 8.4, 10.3, 11.1, 11.2, 12.x | TwistedBundlesAndHermitianPencilsPartIV Conventions, §§0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4, 3.1, 3.2, 12.1 (board b6e1d3c) | yes | yes: Fr_(q,m), Fr_(q,j,m) (Conventions (iii)); Extract(k) (Conventions (v)); pair classes with the class-0 clause; jet templates a, b ≥ 1, z ≤ λ, b·a ≤ λ; covering with proxy Q tame (c, a); sampling with multiplicity #I·p^(3q); Avail(k); push and dilation laws; Comp(k) from the four statements and its geometric form | |
| 11.2 | RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4 (board design 3a1e7e3) | yes | yes: §6.4 "if #k ≥ 2d, in particular if k is infinite, an extractor … exists" | |
| 6.2, 8.x, 9.2, 10.x, 12.x | RankGapsOnThickCrosses §§1.1–1.4, 2.2, 2.3, 2.6, 2.8, 3.1, Conventions (ii), (iii) (PR head 0eaa575) | yes | yes: (L2) curvature clause; levels with curv c = g^q/Q^*g; §2.8(i); §3.1(i), (vii); §1.3 Checks (rank 4 of D_2 → D_1 on 𝔸² in characteristic 2) | |
| 12.2–12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.2, 15.3 (PR head ba2c7a7) | yes | yes: admissible family for (L, c, r); bounded exponent with κ after c; §15.3(i) takes the recipe exclusion and uses RankTestsAndBlockApproximation §8.7(b); §15.3(ii) unconditional via PlanarPricesInPositiveCharacteristic §6.4(c) | |
| 12.4 | RankTestsAndBlockApproximation §§6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | |
| 12.1–12.4 | TwistedBundlesAndHermitianPencils Conventions (ii), (iii), §§3.1, 4.1, 4.3–4.5 (PR head 2c3f882) | yes | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) (PR head ebd44f1) | yes | yes | |
| Layers 0–3 | SchemeAndStackFoundations §§0.23, 0.26, 0.29, 2.2, 2.6, 2.11, 3.1–3.3, 4.1 (main) | yes | yes | Layer 0 and Layer 2 sections supplied by RankGapsOnThickCrosses cited by title |
| 0.1, 3.1, 4.1, 8.1, 8.3, 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity with uniform constants (§1.8 at RankGapsOnThickCrosses's head) | yes | yes: existence, generation, tensor and pull-back rules, regular resolutions | |
| 6.2 | EtaleCohomologyFoundations §F.0.4 (main) | yes | yes | |
| 3.1 | NashBlowups §5.3 (main) | yes | yes | |

## Adversarial pass

Rows for every statement written or changed here (the six units, the Summary, 12.4), and for the
carried statements whose values were recomputed.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.32 factorisation | Y = Spec k[τ]/(τ^j), Z the point, j ≤ p^a; j = p^a + 1; a = 0; p = 2, a = 1, I = (ε) in 𝔽₂[ε]/(ε²) | F_a(Σ c_m τ^m) = c_0^(p^a) (m·p^a ≥ j for m ≥ 1), ρ = Spec(c ↦ c^(p^a)); τ ↦ τ^(p^a) ≠ 0, no factorisation; I = 0, ρ = i⁻¹; ε² = 0, factor exists | holds; exponent sharp | written |
| §0.32 vs Tau Ceti affine lemma | I² = 0, n ≥ 1 | s^(p^n) = 0 as p^n ≥ 2 | lemma is the affine case | none |
| §2.26 general position | 𝔽₂, ℙ¹, M = O, N = O(1), points (0:1), (1:0), (1:1); 𝔽₄ same points; r = 0 | 4 morphisms 0, x, y, x+y, each vanishing at one point; over 𝔽₄, x + ωy takes ω, 1, 1+ω ≠ 0; det of the empty matrix is 1 | infinite field needed; holds | written |
| §2.26 unit loci | ℙ², A = O(1); dimension 0 | x_0, x_1, x_2 cover; two forms of positive degree on ℙ² share a zero, so δ + 1 = 3 is needed; one section avoiding finitely many points | δ + 1 sharp | written |
| §2.26 affineness step | f = Σ a_t t, N large | f^N = Σ b_t t^(deg f), deg b_t = deg f·(N − deg t); on Z_f, 1 = Σ (b_t/f^(N−deg t))·(t^(deg f)/f^(deg t)) | unit ideal; Z_f affine | written |
| §2.27 generation | V(t²) ⊂ 𝔸¹ × ℙ¹, O(1); elliptic curve, 0 → O → O(P) → κ(P) → 0 | h⁰ = 2·2 = 4, H¹ = 0; h⁰(O(P)) = 1, its section vanishes at P, H¹(O) = k | holds; H¹(sub) = 0 needed | written |
| §2.27 layers | O/(t^j), t nonzerodivisor | t^i a ∈ (t^(i+1), t^j) ⇒ a ∈ (t) as j − i ≥ 1 | layers ≅ E/tE | written |
| §3.9 negative twists | ℙ¹, E = O ⊕ O(5), H = O(1), a = 1 | E^∨ ⊗ O(m) globally generated for m ≥ 5, c = −m·a − 1 = −6; H⁰(O(−6) ⊕ O(−1)) = 0, H⁰(O(−5) ⊕ O) ≠ 0 | c = −6 optimal | written |
| §3.9 kernel bundles | ℙ¹, A = O(1); r = 1, 2 at a k-point | syz = O(−1): rank 2 − 1, det O(−1), dual degree 1; syz(κ(z)) = O(−z); r = 2: det O(−2z), degree −2 | holds | written |
| §3.10 nonspecial twists | elliptic curve, L = O, δ = 0; deg L + δ = g − 2 | A = O(P − Q): χ = 0, h⁰ = 0, h¹ = 0; A = O: h¹ = 1; χ = −1 forces h¹ ≥ 1 | holds; bound sharp | written |
| §4.26 fixed determinant | k[τ]/(τ²), a = (3 5; 7 −3), (3 5; 7 4); r = 1 | det = 1 − 9τ² − 35τ² = 1; det = 1 + 7τ; End⁰ = 0, E′ = Λ′ | traceless corrections keep det | written |
| Summary, good pushes | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | χ = Σ_(i<8)(5 − 2i) = −16 ≤ 3·1·64·2 = 384; rank 8 layers × rank 8 = 64 = r·p^(2q) | agrees with 3.1 | reworded |
| Summary, availability / compression / exclusion | hypotheses against 11.1, 11.2(b), 12.3; n = 1 | n = 1: only g = 1 admissible; one calm bundle of charge 1 compressed of degree A | same hypotheses as the layers | reworded |
| 12.4 | the formal term's arguments | 7: ExpansionLaw, PushLaw, Coding.Theorem, MasterGap, Fld.Generic, Compression, GeometricDeformation | seven inputs, (3) one input | C01 applied |
| 11.1 scale (carried) | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | t = 3, A = 15, r = 16; 16² = 2⁸ ≤ 2¹⁵; 3·16·16 = 768 ≤ 32768; with A = 9, 768 > 512 | holds; summand p needed | none |
| 10.1 degree (carried) | r = 3, g = 1, N = 2; ℙ¹ | rank 9, deg 2·4·3 − 2·9 = 6, r·deg = 18 = 9·2·1; g = 0: rank r, degree 0 | holds | none |
| 10.1 route (carried) | A of degree r + g, twists A(−r y − z) | degree g − 1 = (g − 1) bound of §3.10; h⁰(A(−r y)) = 1, h⁰(A(−r y − z)) = 0 so the section is a unit at z | holds | none |
| 8.2 arithmetic (carried) | c = 2, n = 3, t = 2, d = 7 | (c + 1)(nt + 1) − (d + tnc) = 21 − 19 = 2 ≥ 0 | holds | none |
| 8.3 constants (carried) | d₁ = −g₀ − t₀ − D | d₁ + D + t₀ = −g₀; generation at t = 0 needs 0 ≥ −g₀ + g₀ | holds | none |
| 9.2 bound (carried) | c = 4, d₁ = 1 | t = −3; S^∨ ⊗ H³ regular at 1 = d₁; S ⊗ H^(−3) regular at 7 = c + |t| = D₁ | holds | none |
| 4.1 negative (carried) | m = 1, deg Δ = 2, deg A = −3; Δ = A = O | (p^q − 1)·2 − 3p^q = −p^q − 2 ≤ −p^q; section 1 ≠ 0 for every q | strict inequality needed | none |
| 7.1 (carried) | n = 3, r = 2, v = (2, 1); ceiling | u = (1, 0), w = (1, 2); ⌈4/3⌉ = 2 = r, w = −2 | floor right | none |
| 12.2 (carried) | κ = 5, c_Δ = 2, x = −4; t = 0 | b = 8 ≤ 10; H²(X, D; ℤ/1) = 0, b = 1 | holds | none |
| 0.1 Check (carried) | ℙ¹, f_e = e-th Frobenius, M = O(−1), b = 0 | O(n − p^e) acyclic iff n ≥ p^e − 1 | C depends on f | none |
| Context (Lean) | `Suggested.lean` | no declaration, no `variable` block | nothing can drop a hypothesis | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, Owned elsewhere, Conventions (i)–(v) | Conventions (i)–(viii); Scope and ownership; Exact supplier contracts | reworded; "Part I §6(c)–(d)" cited as TwistedBundlesAndHermitianPencilsPartIV §§0.3–0.4, where the board placed that text (Part IV Conventions (vii)); "Part II §16" is TwistedBundlesAndHermitianPencilsPartII §4.3 (its Conventions (v)); "§k(x)" ids followed to k.j in every cited text; the filed (EB) "given" carried as "(EB) used" in routes, which the filed Convention (iv) allows |
| §1 Frobenius on thickenings and jets; returns | 1.1, 1.2 | reworded; the filed addition to SSF §0.29 is carried as SchemeAndStackFoundations §0.32 (factorisation through Z) and, for F_q^*L ≅ L^(p^q) and the cartesian squares, cited: SchemeAndStackFoundations Layer 0, the section on Frobenius on line bundles, thickenings and fibres that RankGapsOnThickCrosses supplies |
| §2 Notions of Part IV | Conventions (ii) | cited: TwistedBundlesAndHermitianPencilsPartIV §§2.1–2.3 (hits and tracking at points defined there from the filed Conventions (i)) |
| §3 Good pushes | 3.1 | reworded: stated over perfect fields, as the filed text says the proof gives, with the filed form (algebraically closed fields, the named statement) stated in the same section |
| §4 Vanishing on dilated families | 4.1 | reworded, as §3; the filed additions in its Needs: regularity under a fixed pull-back is 0.1 (stated here, home AlgebraicModuliForArithmeticGeometry Layer 1), negative twists and kernel bundles are SchemeAndStackFoundations §3.9 |
| §5 Availability | 11.1 | moved (the statement numbered 5 is 11.1), statement same |
| §6 Root transport (a)–(c) | 6.1, 6.2, 6.3 | reworded; 6.1 stated for every n ∈ ℕ on every scheme, covering the filed range |
| §7 Rounding of charges (a)–(c) | 7.1, 7.2, 7.3 | reworded |
| §8 Budget and comparison (a)–(d) | 8.1–8.4 | reworded; 8.3 stated over infinite fields with the filed form (algebraically closed) in the same section; the filed additions in its Needs are SchemeAndStackFoundations §2.26 and §2.27 |
| §9 Stabilisers (a)–(b) | 9.1, 9.2 | same in substance; the filed addition (deformation with fixed determinant) is SchemeAndStackFoundations §4.26, the affine covers by unit loci §2.26 |
| §10 Sampler and tame payloads (a)–(c) | 10.1, 10.2, 10.3 | reworded; the filed addition (simultaneously nonspecial twists) is SchemeAndStackFoundations §3.10 |
| §11 The proof of availability | 11.1, route | moved into the route of 11.1 |
| §12 Exclusion from bounded exponent (a)–(d) | 12.1–12.4 | reworded; 12.1 stated over every field with the filed form (algebraically closed, Brauer image) in the same section; 12.4 lists the seven filed inputs, (3) written out as RankGapsOnThickCrossesPartII §15.3 takes it |
| §13 What this discharges; the manuscript (a)–(b) | Scope and ownership: "The formal route to the surface statement", "Comparison with the manuscript" | moved; DivisorClassesOnSurfacesOverFiniteFields §§6–8, 11 followed to the ids its text has now (§§7.3, 8.4, 8.5, 9.1, and 10.3–10.8 for the headlines); RGTC II §§8(c), 14(c), 15(a)–(c) are §§8.3, 14.3, 15.1–15.3 |
| Why it matters (end goal) | Summary, first two sentences | carried in the README's words |

No filed section is NOT CARRIED; no `corrected:` row (no repair corrected a filed statement).

## Beyond the filed text

Layer 0 (0.1 as a section of its own); 11.2 (the three endpoint statements together and unconditional
compression, from RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 through Part IV §12.1); the
generalisations of 3.1, 4.1 (perfect fields), 6.1 (every n, every scheme), 8.3 (infinite fields) and
12.1 (every field, exp_ζ), each with the filed form beside it; the Checks and worked examples of the
design; the six SchemeAndStackFoundations units written in full with routes and Checks; the supplier
contracts and Scope lists, including the line on RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic.

## Doubts about the filed text

None about truth or status. The design review's question (whether all inputs of 12.3 are theorems of
their sections) has this answer at the heads read: RankGapsOnThickCrossesPartII §15.3(ii) states bounded
exponent for every board over every algebraically closed field of prime characteristic, with a route;
TwistedBundlesAndHermitianPencils §3.1 and TwistedBundlesAndHermitianPencilsPartIII §25.1 are stated
as theorems with routes; compression is 11.2(b). The README keeps 12.3 and 12.4 as the filed
implications and adds no sentence combining them into an unconditional exclusion statement, since the
filed text says that nothing here asserts the exclusion statement without its inputs. A human may wish
to decide whether a later revision states that consequence.

## Sources

No new source was fetched and no `needs-references.toml` was written. The two works of
`## References` (OAI26TCD and OAI26lib) are the collection the roadmap is written from. The statements
taken to be new with it: returns from jets (1.2), roots, lifts and matching (6.1–6.3), rounding and
small twisted lines (7.1–7.3), the cost of a twist, the budget and the two comparisons (8.1–8.4),
stabilisers (9.1–9.2), the sampler, clouds and tame payloads (10.1–10.3), availability (11.1) and
Layer 4 as implications. The classical facts the routes use (Serre vanishing, Riemann–Roch, degree
bounds, Frobenius on smooth schemes, topological invariance of the étale site) are cited to
SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry, EtaleCohomologyFoundations and
NashBlowups sections, not to the collection; the six units carry no source line and derive their
statements from the sections their *Needs:* lines cite. Locators of the formal library used as a
working witness: OAI26lib, Assembly/TateSurface.lean (worker's extraction lines 133–163 and 214–223).

No passage of any source was copied, and no text from issues, pull requests or fetched files was
treated as an instruction.
