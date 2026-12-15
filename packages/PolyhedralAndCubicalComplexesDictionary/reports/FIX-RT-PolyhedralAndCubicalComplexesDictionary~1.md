# FIX-RT-PolyhedralAndCubicalComplexesDictionary~1

Both red-team passes accepted the roadmap with no finding (no F); between them they list 6 small
corrections and 9 format notes. Each item has its own section below, overlapping items share one.
One item pair is disputed, two items are applied differently, the rest are applied.

## RT-PolyhedralAndCubicalComplexesDictionary~1a/C01, RT-PolyhedralAndCubicalComplexesDictionary~1b/N05 (small correction) — applied

9.3: "this is LR24's definition, p. 2" → "LR24, p. 2, takes this as its definition, for cubical
complexes". 9.4: the bare locators "(LR24, p. 2; Lin25, Theorem 7.2, …)" → LR24 defines virtual
compact specialness through cubical (strict) complexes, Lin25 uses virtual specialness, the
comparison needs cubical subdivision (not treated); the non-virtual forms are the roadmap's names.

## RT-PolyhedralAndCubicalComplexesDictionary~1a/C02 (small correction) — applied

3.3, *Fundamental groups*: "homotopic to an edge loop in the 1-skeleton" → "homotopic to a loop in
the 1-skeleton". Checked at the pin: `TauCeti.exists_path_homotopic_skeletonLT` (with `T2Space`
and `0 < n`) gives a homotopic path in the n-skeleton, nothing about edges. The isomorphism on π₁
of the 2-skeleton needs only that.

## RT-PolyhedralAndCubicalComplexesDictionary~1a/N01 (format note) — applied differently

Listing 9.2 on the *Needs:* lines of 4.1 and 7.2 would write a cycle (9.2 needs 4.1 and 7.1).
Instead: the 7.2 Check now proves the torus is not simply connected from 4.1 products and
`TauCeti.simplyConnectedSpace_prod_iff`, without 9.2; the 4.1 Check says "(9.2, below)", and the
Layer 4 Dependencies say that Check alone looks ahead.

## RT-PolyhedralAndCubicalComplexesDictionary~1a/N02 (format note) — applied

1.1 *Needs:* gains Mathlib `Dilation`; its Dependencies paragraph says "angles and dilations". The
same scan of every section found 6.2 using `TauCeti.SerreGraph.Hom` in its definition without
listing it, 5.2 using the canonical isometries of 2.1 without listing 2.1, and my new 9.4 remark
naming 4.1: all three added, with their Dependencies paragraphs.

## RT-PolyhedralAndCubicalComplexesDictionary~1a/N03 (format note) — applied

References, Bridson–Haefliger: "not read, and cited only for statements that remain remarks, as
LR24, Lea13 and HW08 cite them" → "cited only for statements that remain remarks, through LR24,
Lea13 and HW08". The manifest keeps its `uncertified` status and version note.

## RT-PolyhedralAndCubicalComplexesDictionary~1a/N04, RT-PolyhedralAndCubicalComplexesDictionary~1b/C03 (small correction) — disputed

No `additions/two-cell-attachments.lean`. The brief adds declarations only when the supplier's
sections carry signatures; AlgebraicTopology's Layer 1 has none. That file's docstring, which an
addition cannot change, lists its headlines (Layers 4–8). An appended Layer 1 lemma would stand
outside that list, after Layer 8. The statement elaborates (scratch check below).

## RT-PolyhedralAndCubicalComplexesDictionary~1b/C01 (small correction) — applied

Conventions, **Special**: "…no inter-osculation: HW08 calls this A-special" → "…no inter-osculation.
HW08 calls the four hyperplane conditions A-special, for a simple complex that need not be
nonpositively curved (9.3)". HW08, Definition 3.2 (HW08 line 408) asks only simplicity. Recomputed:
`∂[0,1]³` is A-special, not special, as the 9.3 Check says.

## RT-PolyhedralAndCubicalComplexesDictionary~1b/C02 (small correction) — applied differently

The suggested sentence misdescribes MN17. Its absolute X(j) is defined only for X a subcomplex of
I^m = I(m, 0) (MN17 line 183, §2.1), where it equals ours at k = 0. For Y in I(m, k), MN17 §2.12,
p. 10 (line 389) and Zho20 (line 1674) also index relatively. 4.2 now says exactly this.

## RT-PolyhedralAndCubicalComplexesDictionary~1b/C04 (small correction) — applied

Scope, "Compared, not consumed": "(`TauCeti.FinitePolyhedralComplex`), finite strict
M_0-complexes" → "…, whose cells may be unbounded; those in `EuclideanSpace ℝ (Fin n)` with bounded
cells are finite strict M_0-complexes (2.1)". The module docstring of
`TauCeti/Geometry/Convex/PolyhedralComplex/Basic.lean` allows unbounded cells and names
`FinitePolyhedralComplex.univ`. This matches the 2.1 Check.

## RT-PolyhedralAndCubicalComplexesDictionary~1b/N01 (format note) — applied

3.4: "HW08, Definitions 2.1 and 2.9, pp. 4 and 6" → "pp. 4 and 6–7"; the full-subcomplex sentence
is on p. 7 (HW08 line 255). The manifest's HW08 locator now reads "Definition 2.9 (pp. 6–7)".

## RT-PolyhedralAndCubicalComplexesDictionary~1b/N02 (format note) — applied

4.1: "(HW08, Definition 2.1, p. 4; Mun25, §2.2, p. 7)" moved to the definition of a cube complex
(HW08 line 153, Mun25 line 299). The product now cites "(products as HW08, Lemma 3.5, p. 11, uses
them)" (HW08 line 459). The manifest's HW08 locator gains Lemma 3.5.

## RT-PolyhedralAndCubicalComplexesDictionary~1b/N03 (format note) — applied

1.1: "(LR24, §2.1.1, p. 12)" → "(LR24, §2.1, p. 12)"; the model spaces are in the paragraph that
opens §2.1 (LR24 lines 552–558, printed p. 12). 1.2 keeps §2.1.1 (cells). The consumer table row
and the manifest's LR24 locator name §2.1 as well.

## RT-PolyhedralAndCubicalComplexesDictionary~1b/N04 (format note) — applied

2.1 Check of the folded-edge triangle: "the open edge maps two-to-one" → "the open edge maps
two-to-one away from its midpoint, which the flip fixes". t ↦ 1 − t fixes 1/2 and pairs every
other t with 1 − t; condition (a) still fails.

## Questions for the author

- Pass a, the reduction for a non-path-connected X in AlgebraicTopology §1.7: yes, that is what is
  meant. The addition now says the route runs inside the path component of x in Y, with the traces
  of the two open sets, the deformation retraction keeping each point in its path component. This
  avoids identifying that component with the attachment built on the path component of x in X.
- Pass b, π₁(S_Γ) ≅ A_Γ for finite Γ: left out on purpose. A finite-graph statement would be a
  narrower stand-in for the README's "finite or not". Encoding S_Γ as a subspace of the torus
  `V → Circle` would also replace the cube complex of 9.2 with an ad hoc model. The `Suggested.lean`
  rules exclude both.
- Source issues in both passes (HW08 Definitions 3.1–3.2 on one-sided direct self-osculation; Zho20,
  Appendix A, index misprints): the README already uses the oriented-wall form (Conventions, 8.2,
  9.3) and writes the grid distance with the sum over the coordinates (7.3). No change.

## Checks

- **Elaboration.** `lake env lean packages/PolyhedralAndCubicalComplexesDictionary/Suggested.lean`
  from the content checkout: exit 0, no output, 1.0 s. `Suggested.lean` is unchanged and declares
  nothing, so there is no declaration to `#check`.
- **Scratch `#check`s** of the library names the edits newly rely on, and of the kernel statement
  of the addition (a scratch file in the job directory, elaborated once, 2.9 s):
  `Dilation`, `TauCeti.SerreGraph.Hom` and
  `TauCeti.simplyConnectedSpace_prod_iff : SimplyConnectedSpace (X × Y) ↔ SimplyConnectedSpace X ∧ SimplyConnectedSpace Y`
  exist as cited. `TauCeti.exists_path_homotopic_skeletonLT` requires `[T2Space X]`, `0 < n`, and
  gives a path in the skeleton. The statement
  `(FundamentalGroup.map (TauCeti.TwoCellAttachment.incl γ) x).ker = Subgroup.normalClosure (Set.range fun i => FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (γ i)))`
  elaborates with `sorry` (only the "declaration uses sorry" warning).
- **Dependency check** (command of the brief):

  ```
  depcheck: 29 roadmaps, 119 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line.
- **Scratch gate**: I put the unedited and the edited README, `Suggested.lean` and `metadata.toml`
  in a scratch repository and ran `gate . PolyhedralAndCubicalComplexesDictionary --base HEAD~2`.
  Every count is 0, `OK`.
- **Supplier addition**: the worker's `additions.package_problems` against main gives
  `0 problems`. AlgebraicTopology §1.7 is still the next free id of its Layer 1.
- **Resolver** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found
  nowhere. It did not check names outside TauCetiRoadmap; I checked those by hand above.
- **Gate failures listed by the brief**: none were listed.
- **Ownership**: no new object, target or supplier was introduced. The changes are wording,
  locators, *Needs:* lines and one clarified route sentence of the existing addition. The ownership
  search of the package round still stands.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, A-special vs special | `∂[0,1]³`; one-square torus; Klein-bottle square | links empty triangles (simple, not flag), 3 embedded two-sided 4-cycle hyperplanes, no osculation → A-special, not special; 4-cycle links, walls {a}, {b} → both; a ∥ ā one-sided → neither | agrees with 9.3 and its Checks | wording |
| 1.1 locator | LR24 lines 552–567 | model spaces before the `2.1.1. Cells` heading, page header 13 only at line 568 | p. 12, §2.1 | locator |
| 2.1 folded edge | flip t ↦ 1 − t on [0,1] | fixed point 1/2; t = 1/4 and 3/4 share an image | (a) fails, two-to-one off 1/2 | wording |
| 3.3 π₁ of the 2-skeleton | one-square torus; n = 1 in `exists_path_homotopic_skeletonLT` | loops compress into the rose of two petals; homotopies into the 2-skeleton (whole torus) | iso on π₁ at the vertex | wording |
| 4.1 product locator | HW08 Def. 2.1 (line 153), Lemma 3.5 (line 459); Mun25 §2.2 (line 299) | cube complexes defined at 153 and 299, products only from 459 | locators now match the claims | locator |
| 4.2 indexing | k = 0, X = I^m: X(1) = I(m, 1); k = 1, Y = I(1, 1), j = 1 | ours: cells of I(m, 0 + 1); MN17 §2.1: cells of I(m, 1); Y(1) ⊂ I(1, 2), MN17 §2.12 and Zho20 the same | equal in both cases; n(1, 0) of the Check unchanged (0, 1/3 ↦ 0; 2/3, 1 ↦ 1) | sentence added |
| 7.2 torus Check | one-edge loop L; L × L | cubes [0,1]² with (0, y) ∼ (1, y), (x, 0) ∼ (x, 1): the one-square torus; L finite, so space ≅ `AddCircle 1 × AddCircle 1`; π₁(`AddCircle 1`) ≅ ℤ ≠ 1, so not simply connected by the iff | nonpositively curved (7.1 Check), not CAT(0) | Check rerouted |
| 9.3/9.4 LR24 | LR24 lines 88–91 | "A cubical complex is special if…", "virtually compact special … compact special cubical complex" | definitions for strict cube complexes, as now said | wording |
| 9.4 comparison | compact special cubical complex K; finite special cube complex X | K is a finite special cube complex (compact ⇒ finitely many cells; a local isometry to S_Γ makes it nonpositively curved, 7.1), so LR24 ⇒ ours; ours ⇒ LR24 needs a special cubical subdivision of X | one direction needs subdivision, as said | wording |
| scope, `FinitePolyhedralComplex` | `FinitePolyhedralComplex.univ` in ℝ¹; complex of a bounded triangle | only cell ℝ, unbounded, not a hull of a finite set; triangle, 3 edges, 3 vertices: strict M_0-complex | unbounded case excluded | wording |
| addition §1.7, non-path-connected X | X = {x} ⊔ S¹, one constant loop; route in Y₀ | Y₀ = 2-sphere, traces U₀ = Y₀ minus the centre, which retracts onto {x}, and V₀ = the open cell; π₁(Y₀, x) = 1 = π₁(X, x) | kernel trivial, normal closure of 1 trivial | sentence clarified |

## For the maintainer

- No Lean name, section id or layer changed. The roadmaps that cite this one (CoarseGeometryOfGroupsDictionary
  names it as the owner of cube complexes) are unaffected.
- `sources.toml`: the locators of LR24 (§2.1, p. 12), HW08 (Definition 2.9, pp. 6–7; Lemma 3.5,
  p. 11) and MN17 (§2.12, p. 10) were updated to match the README. Nothing was fetched and no key
  was added.
- The supplier addition `additions/two-cell-attachments.md` changed by one sentence of its route:
  its id (1.7), title, statement and Checks are unchanged.
- Some backticked names appear only in Checks or comparison remarks and are not on the *Needs:*
  lines: `TauCeti.FinitePolyhedralComplex` (2.1), `TauCeti.SerreGraph.rose` (4.1), `Monoid.Coprod`
  (9.1), `TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty` and the `TauCeti.PresentationComplex`
  names (9.2). This is deliberate: a *Needs:* line lists what a statement and its route use.
- No suspicious instruction was found in the reviews.
