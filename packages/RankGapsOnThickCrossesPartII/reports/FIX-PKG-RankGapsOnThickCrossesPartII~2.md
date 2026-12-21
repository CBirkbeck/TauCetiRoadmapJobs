# Repair of the package review of RankGapsOnThickCrossesPartII (round 2)

Review: REV-PKG-RankGapsOnThickCrossesPartII of 9dca843, verdict needs_changes, four P2 findings,
no small corrections or format notes. Files changed: `README.md`, `Suggested.lean` (module
docstring only), `sources.toml`, `additions.json`, and three new units
`additions/two-lattice-sequence.md`, `additions/monomial-bases-rth-powers.md` and
`additions/frames-finite-direct-images.md`. `metadata.toml` and `design/plan.json` are unchanged;
`gaps` stays `[]`. Nothing was fetched. The manuscript and OAI26lib were read from the sources
cache at the pinned hashes and commit.

## F01 (P2) — applied

Old → new: 0.11 (two-lattice sequence) and 0.12 (monomial bases) were stated in this Layer 0, and
their records named this roadmap as supplier. They are now SchemeAndStackFoundations §2.26 (end of
Layer 2) and §0.32 (end of Layer 0), as units. Layer 0 keeps only 0.13. Sections 8.2 and 8.5, the
Dependencies, Scope and the contracts cite the new ids.

Evidence: on main (content c1c913c51), SchemeAndStackFoundations Layer 0 ends at §0.31 (line 2629)
and Layer 2 at §2.25 (line 6787). 0.32, 0.33 and 2.26 are the next free ids. Neither the README
nor any open head of a package adding to it uses them. `additions.package_problems` and
`apply_package` (worker module) report no problem, and they place the units at
`SchemeAndStackFoundations/README.md` lines 2661, 2735 and 6814 of the applied text.

- **Needs lines.** The `*Needs:*` lines of 8.2 and 8.5 name the supplier's layer and the section's
  title, for example "SchemeAndStackFoundations Layer 2 (its section on the two-lattice sequence)".
  The routes, Dependencies, Scope and contracts cite §2.26 and §0.32.
- **Why the title form.** The package-lane section check writes only this README into content
  main and applies no unit, so an id on a Needs line would be UNRESOLVED there. A first run of
  this kind on DonaldsonThomasTheoryDictionary showed exactly that. The same form was used in
  PlanarPricesInPositiveCharacteristic FIX-PKG~3.
- **Kept as imports.** The Tau Ceti polynomial bases (`basisExpand`, `expandBasis`) and
  `LaurentSeries.expand` stay cited, now inside unit 0.32.
- **Same pattern elsewhere.**
  - Removed the 0.11 bullet of the `Suggested.lean` docstring.
  - Removed the source `StacksDualizing`: its only use, 0.11, is gone. The unit cites Stacks only by
    the locators the SchemeAndStackFoundations README already gives ("Lemmas 47.10.3, 47.9.7" in
    §2.7; "Lemma 47.9.1 (0A6R)").
  - Dropped "0.11" and "0.12" from the `cited_for` list of OAI26lib.
  - Removed the 0.11/0.12 Examples and Dependencies of Layer 0, and the headline "Two lattices".
  - Updated the Section-numbers and Formal-statements conventions.
  - In the Mathlib and Tau Ceti contracts, removed the 0.11/0.12-only entries.
  - In the SchemeAndStackFoundations contract, removed §2.7 and added §§2.26, 0.32 and 0.33.

## F02 (P2) — applied

Old → new: the uncarried clause on completed local rings is now SchemeAndStackFoundations
§0.32(iv). For k perfect of characteristic p, R a power of p, X smooth of relative dimension d at
a k-rational x with local coordinates u: Ô_(X,x) ≅ k[[u]], its R-th powers are k[[u^R]], and it is
free over them on the u^β with all β_i < R.

Evidence: the route has four steps.

1. Étale coordinates at x (SchemeAndStackFoundations §0.8) give B = O_(𝔸^d,0) → C = O_(X,x), flat
   and local with 𝔪_B·C = 𝔪_C (Mathlib `Algebra.IsUnramifiedAt.map_eq`).
2. For every n, C/𝔪_C^n is finite flat over the Artinian ring B/𝔪_B^n, so free (Mathlib
   `Module.free_of_flat_of_isLocalRing`) of rank 1, and B/𝔪^n ≅ C/𝔪^n.
3. Other coordinates give an isomorphism on the associated graded ring.
4. Frobenius on k[[u]] and perfectness of k give the subring k[[u^R]]. Clause (i) with A = k
   gives the basis.

The review's rank-four instance is a Check, and a Check shows that perfectness is needed.

## F03 (P2) — applied

Old → new: the filed frame clause is now SchemeAndStackFoundations §0.33. Products b_d·e_i of a
frame b of f_*O_X over V and a frame e of M over f⁻¹(V) form a frame of f_*M. The projection
isomorphism and base change are the identity on coordinates. 15.1 gains (iii), the sheaf form: the
coordinates of F are those of the frame (b_d·ν_i).

Evidence: unit 0.33 cites the Tau Ceti declarations it rests on:

- `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward` (VectorBundle/Pushforward.lean);
- `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, which is f_*F ⊗ E ≅ f_*(F ⊗ f^*E)
  for finite locally free E;
- `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, which is
  base change of the direct image along an affine morphism.

The unit keeps the open-set and frame hypotheses. Its Check is the review's
k[t][u]/(u²), M = O_X² example, with the base change to t = 0 and the 4 × 4 identity matrix.

The route of 15.1(iii) applies the unit over Y′ = Spec O^sh_(Y,y), with V = Y′. A geometric point
is not a Zariski open, so the base change comes first. The stalk of f_*V(E) at y is
f′_*(V(E)|_(X′)) by the affine base-change lemma. Over Y′, b is a frame, so f′ is finite locally
free and hence of finite presentation, as the unit requires.

## F04 (P2) — applied

Old → new: the comparison opening "concerns …" becomes the manuscript's Theorem 5.1 (p. 25) and
Corollary 7.2 (p. 38), stated as the manuscript's, with quantifiers and bounds. Bullets for items 6–11,
13 and 14 are restored, and the scales bullet is completed. A new paragraph, *Relation to the
library's assembly*, records SurfaceTate.Exclusion, its instance and its seven named inputs.

Evidence, for §16(a), checked against OAI26TCD at the pinned hash:

- **Theorem 5.1:** A, C, δ independent of P; s/R → 0; d ≥ qAR; workspace O(R^(2(q+1))); one row
  per summand; 1 − Cs/R and 1 − δ.
- **Corollary 7.2:** d ≥ C_*·t⁴, polynomially bounded; error codimension η_t ≤ t^(−10), as in
  Definition 2.3(iii) (p. 8).

For §16(b), the pages were checked with `pdftotext` against the running heads, which equal the PDF
positions: Definition 3.6 and display (3.2) on p. 19, Definition 5.2 on p. 26, Definitions 6.1–6.2
on p. 30, Corollary 6.7 on p. 35, and Definition 7.1 with §7.3 on p. 37.

Item 8's filed "q^(−2m) in the Lean's proof" is now verified. In UniformRankGap/Supply.lean,
`supply` gives ρ = ((q^m)^2)⁻¹. In UniformRankGap/Gap.lean, `master_gap` uses ρ^(q+1).

For §16(c), the filed text gives file:line locators. The README cites module and declaration
names instead, as OAI26lib's References entry requires. The names and their files:

- `SurfaceTate.Exclusion` is a class (SurfaceTate/Exclusion.lean).
- `Synthesis.exclusion` (BoundedGerbeExponent/UniformBound.lean) takes the instance arguments
  `[Fld.Generic] [Carrier.Compression] [GeometricDeformation]`. It is
  `exclusion_of_boundedExponent` (BoundedGerbeExponent/Arithmetic.lean) applied to
  `boundedExponent`, whose instance arguments are `[ExpansionLaw] [PushLaw] [Coding.Theorem]
  [MasterGap]`.
- `SurfaceTate.Exclusion.functionBSD` (Assembly/TateSurface.lean) is `@Synthesis.exclusion` applied
  to the seven `*.functionBSD` terms.

DivisorClassesOnSurfacesOverFiniteFields has only a triage `target.md`, with no README. It is
therefore named by content ("its rank test, its Brauer classes with twisted bundles and its rank
test from the cross"), not by its filed §§6–8.

## Checks

Elaboration, from the content directory: `lake env lean <abs>/packages/RankGapsOnThickCrossesPartII/Suggested.lean`. Exit 0, one warning:

```text
Suggested.lean:337:8: warning: declaration uses `sorry`
```

(The line moved from 343 to 337 because six docstring lines were removed. The theorem is unchanged.)

Probe: a scratch copy of `Suggested.lean` followed by `#check @TauCetiRoadmap.RankGapsOnThickCrossesPartII.<name>` for all 27 declarations. Exit 0, 27 signatures printed, no error, the same single `sorry` warning. The 27 are:

- `Pos`, `Slot`, `Tag`, `Slot.space`;
- `DetectorTest`, `DetectorTest.output`, `DetectorTest.score`;
- `Stage`, `Stage.fil`, `Stage.IsTwistStable`, `pair`, `pairSpan`, `Stage.frobAt`, `Stage.graph`,
  `Stage.graphSpan`;
- `sign`, `Off`, `dropAt`;
- `Stage.Recovery`, `Stage.VacuumStructure`, `Stage.VacuumStructure.density`, `Stage.Charged`,
  `Stage.branchDim`, `pairDefect`, `Stage.graphDefect`, `Stage.Dominates`;
- `detection_law`.

Dependency check (exit 0):

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

Section check of this README (exit 0):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Additions, with the worker's `additions.package_problems` and `additions.apply_package` against
content main: no problem. The units take the ids they carry:
`{'two-lattice-sequence': ('2.26', …), 'monomial-bases-rth-powers': ('0.32', …), 'frames-finite-direct-images': ('0.33', …)}`.

Section check of the supplier README with the three units applied (scratch copy), as
SchemeAndStackFoundations:

```text
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)
```

The content checkout is unchanged (`git status` empty).

## Adversarial pass on the changed statements

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| SSF §2.26 (a), (c) | ℙ¹, S = {∞}, E = O(n·∞), n = −4, …, 3 | kernel / cokernel of k[t] → k((u))/u^(−n)k[[u]]: (0,3), (0,2), (0,1), (0,0), (1,0), (2,0), (3,0), (4,0); h⁰, h¹ of O(n): the same eight pairs | agree | none |
| SSF §2.26, two points | ℙ¹, S = {0, ∞}, E = O | kernel k (Laurent polynomials in t and t⁻¹ at once), cokernel 0 | agrees with h⁰ = 1, h¹ = 0 | none |
| SSF §2.26, double line | {x² = 0} ⊂ ℙ², f_S = u | constant part: kernel 1, cokernel 0; nilpotent part (exponents ≤ −1 against ≥ 0): kernel 0, cokernel 0; χ = 1 | agrees with χ(O_L(−1)) + χ(O_L) = 0 + 1 | none |
| SSF §2.26, hypotheses | S = ∅, E = O(−2) on ℙ¹; doubled origin of 𝔸² | the sequence gives H¹ = 0, while h¹ = 1; H²(X, O) ≅ H¹(𝔸² ∖ 0, O) ≠ 0 and no f_s exists (dim Ô_s = 2) | both hypotheses needed, as the Checks say | none |
| SSF §0.32(ii), order clause | 20000 random sums Σ_(e<R) x^e·g_e(x^R), R ∈ {2,…,5}, m ∈ [−4, 4] | ord_x ≥ Rm against all ord_y(g_e) ≥ m | 0 mismatches | none |
| SSF §0.32(i)/(iv), basis | (R, d) = (2,2), (3,2), (2,3), (4,1) | exponents a ↦ (a mod R, a div R) injective on [0, 3R)^d; basis sizes 4, 9, 8, 4 = R^d | unique decomposition holds | none |
| SSF §0.32(iv), smooth point | 𝔸² over perfect k, char 2, origin | Ô = k[[u,v]], squares k[[u²,v²]], basis 1, u, v, uv | rank 4 = 2², the review's instance | none |
| SSF §0.32(iv), perfectness | k = 𝔽_p(s), p = 2, 3, 5, the line at 0 | rank of k[[u]] over k^p[[u^p]] = p·[k : k^p] = 4, 9, 25, against R^d = 2, 3, 5 | fails without perfectness, as the Check says | none |
| SSF §0.32(iii) | A = k, R = 2, n = 1 | basis x^0t^0, x^0t^1, x^1t^0, x^1t^1 of k((t))[x]/(x²) over k((t²)) | dimension 4 = 2·2 | none |
| SSF §0.33 | Y = Spec k[t], X = Spec k[t][u]/(u²), M = O_X² | frame 1·e1, u·e1, 1·e2, u·e2, rank 4 = 2·2; at t = 0 the same four columns, a k-basis of k[u]/(u²)²; projection iso for N = O_Y with frame 1: matrix I₄ | agree with the review's values | none |
| SSF §0.33, products needed | same example | e1, e2 span a free k[t]-submodule of rank 2 ≠ 4 | the frame is not the image of a frame of M | none |
| 15.1(iii) | f = id, D = {∗}, b = 1 | the frame (b·ν_i) is ν, and F = E; the projection iso for L is the identity | agree | none |
| 15.1(iii) | absolute p-Frobenius of 𝔸¹ over perfect k, E = O (I a point) | b = 1, x, …, x^(p−1); products b_d·1 give a frame of F_*O of rank p | equals #D·#I = p·1 | none |
| §16, item 8 | q = 2, m = 1 | OAI26lib: ρ = ((q^m)²)⁻¹ = 1/4, δ = ρ^(q+1) = 1/64; README: δ = ρ^(q+1) with ρ = q^(−2m) = 1/4 | agree | none |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.13 | RankGapsOnThickCrosses §0.4 | board package `RankGapsOnThickCrosses/design/README.md`, `### 0.4 Uniform regularity for an ample line bundle` (line 299) | yes | rules (b) and (c); the statement of 0.13 is unchanged, only its Layer 0 Examples and Dependencies changed |
| 8.2 | SchemeAndStackFoundations §0.32 | this package's unit `additions/monomial-bases-rth-powers.md`, applied as `### 0.32` at the end of Layer 0 | yes | clauses (ii) (order) and (iii) (two-variable truncation); the Needs line names "Layer 0 (its section on monomial bases over R-th powers)" |
| 8.5 | RankGapsOnThickCrosses §§1.2, 2.3 | `### 1.2 Flags over a base, split flags and panels` (line 679), `### 2.3 Twisted bundles` (line 940) | yes | unchanged citations |
| 8.5 | SchemeAndStackFoundations §2.6 | main, `### 2.6 Quasi-coherent cohomology` (line 4913) | yes | vanishing on affines and finiteness |
| 8.5 | SchemeAndStackFoundations §2.26 | this package's unit `additions/two-lattice-sequence.md`, applied as `### 2.26` at the end of Layer 2 | yes | the exact sequence, natural in E; the Needs line names "Layer 2 (its section on the two-lattice sequence)" |
| 15.1 | RankGapsOnThickCrosses §§0.2, 2.1, 2.2, 2.3, 2.5 | lines 182, 877, 913, 940, 1005 of the same board README | yes | §0.2 the stalk clause of (EB); §2.5 lists "for neutral A, V(f_*A) = f_*V(A)", which (iii) uses |
| 15.1 | SchemeAndStackFoundations §0.33 | this package's unit `additions/frames-finite-direct-images.md`, applied as `### 0.33` at the end of Layer 0 | yes | *pushforward_frame* and *projectionFormula_frame*, over V = Y′ |
| unit 2.26 | SchemeAndStackFoundations §§2.6, 2.7 | main, lines 4913 and 4989 | yes | §2.7 states the localisation triangle, excision, the module comparison `localCohomology_module_comparison` and flat excision (Stacks, Lemmas 47.10.3, 47.9.7) |
| unit 0.32 | SchemeAndStackFoundations §0.8 | main, `### 0.8 Flatness over Dedekind bases, spreading out, étale coordinates and quasi-sections` (line 699) | yes | étale coordinates of a smooth morphism |
| unit 0.33 | SchemeAndStackFoundations §0.4 | main, `### 0.4 Direct images and extension of quasi-coherent and coherent modules` (line 362) | yes | f_* of quasi-coherent modules is quasi-coherent |

## Filed text

| filed section | status | where |
|---|---|---|
| §8 Needs, the two-lattice addition (filed at SSF §3.3) | moved | SchemeAndStackFoundations §2.26, now a supplier addition. Its place is the end of Layer 2, not §3.3, because the accepted statement is for noetherian schemes and quasi-coherent modules and rests on §§2.6–2.7. An addition takes the next free id at the end of a layer. Cited in 8.5 |
| §8 Needs, the monomial-basis addition (filed beside SSF §0.29) | moved | SchemeAndStackFoundations §0.32 (i)–(iii), at the end of Layer 0; cited in 8.2 |
| §8 Needs, the clause on completed local rings of smooth k-schemes | reworded | SchemeAndStackFoundations §0.32(iv); was NOT CARRIED |
| §15 Needs, the further frame clause | reworded | SchemeAndStackFoundations §0.33, and 15.1(iii); was NOT CARRIED |
| §16(a) | reworded | Scope and ownership, *Comparison with the manuscript*: Theorem 5.1 and Corollary 7.2, attributed to the manuscript, with all filed clauses |
| §16(b) items 6–11, 13, 14 | reworded | the same paragraph, one bullet each; item 12 (scales) is completed with the manuscript's d = t^14, R ≍ t^13, s ≍ t² and d ≥ C_*t⁴, s ≍ t |
| §16(c), the assembly lines of OAI26lib's exclusion class | reworded | Scope and ownership, *Relation to the library's assembly*, cited by module and declaration name; was NOT CARRIED |
| §16(c), the other roadmap | reworded | DivisorClassesOnSurfacesOverFiniteFields named by content, since it has no README to cite by § |

## Beyond the filed text

- **SchemeAndStackFoundations §2.26** is for any noetherian scheme and quasi-coherent module, with
  the vanishing above degree 1. The filed clause had curves proper over a field and E locally free.
  This generality was in the accepted design (as 0.11) and is unchanged.
- **SchemeAndStackFoundations §0.33** allows N to be any finite locally free module with a frame,
  not only a line bundle. It adds the statement that base change sends frames to frames.
- **15.1(iii)**, the sheaf form of the push law, reads the coordinates of F as a frame of f_*V(E).

## For the maintainer

- The package adds §§0.32, 0.33 and 2.26 to SchemeAndStackFoundations. They take no Lean
  declarations in its `Suggested.lean`: they are inputs, not headlines. 2.26 is also not statable
  at the pins, since neither pin gives the stalk of a sheaf of modules its O_(X,s)-module
  structure.
- The `*Needs:*` lines of 8.2, 8.5 and 15.1 use the layer-and-title form, because the package-lane
  section check applies no unit. Once the units are on main, they can cite §0.32, §2.26 and §0.33.
- 0.11 and 0.12 are no longer sections of this roadmap. Only this roadmap cited them.
- The *Relation to the library's assembly* paragraph records OAI26lib's form. No statement of this
  roadmap rests on it, and Scope still excludes the arithmetic consequences.
