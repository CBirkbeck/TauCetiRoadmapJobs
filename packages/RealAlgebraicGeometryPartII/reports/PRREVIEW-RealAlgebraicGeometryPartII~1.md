# Review of RealAlgebraicGeometryPartII (pull request #5470 at 31eb0b6)

**Verdict:** needs changes

**Summary.** Changes are needed. Two statements are missing hypotheses that their suppliers require. First, the Lazard corollary at the end of §2.2 never says that `B` is an irreducible basis of `F`, and without that it is false. It also leaves out the analytic-submanifold base that the only supplier assumes. Second, §1.3 says the cell of a point of an arbitrary delineation is semialgebraic over a semialgebraic base, and that fails for a family whose coefficients are not polynomial. The roadmap also has no `Suggested.lean`, although its Layer 1 headlines elaborate at the pins once two short definitions are added. There are three small corrections and no format notes. One question about scope is left for the human reviewers.

## R01 (P2) — The Lazard corollary of §2.2 omits two hypotheses its only supplier needs, and it is false without the first

As written, the last bullet of §2.2 (line 222) asks for "the corollary for a preconnected `S` on which `F.lazardProjection B` is valuation-invariant". Stated that way it is false, and once the obvious repair is made it is still not supplied.

`B` is never said to be a basis of `F`. `Finset.lazardProjection F B` (`TauCeti/Geometry/RealAlgebraic/Projection/Lazard/Basic.lean`) is the set of contents of the members of `F` together with data taken from `B`, so for `B = ∅` it contains only the contents. Take n = 1, `F = {z² − x}`, `B = ∅` and `S = ℝ`. The projection is `{1}`, which is valuation-invariant. Over a base point `a`, the Lazard evaluation is `z² − a`, which has two real roots for `a > 0`, one for `a = 0` and none for `a < 0`. So `F` has no Lazard delineation over `S` and no fixed cell description.

Now assume `B` is an irreducible basis. The cited supplier, `TauCeti.nonempty_lazardDelineation_of_lazardProjection` (`Projection/Lazard/Lifting.lean`), also assumes `IsAnalyticSubmanifold d S`. RealAlgebraicGeometry Layer 8 states only the analytic-submanifold version and says that no claim for arbitrary connected subsets is needed there. The form for an arbitrary connected set is Lazard's main claim (McCallum–Parusiński–Paunescu, §2, p. 5 of the arXiv version). They prove it in §5.4 from Corollary 5.9, using a semialgebraic stratification and the curve selection lemma. Neither this roadmap nor its suppliers provide that route.

The smallest change is to state the bullet with `F.IsIrreducibleBasis B` and with `S` a preconnected analytic submanifold of some dimension `d`, as the supplier does, and to cite McCallum–Parusiński–Paunescu Theorem 5.1 and §5.3. The parenthesis in Downstream consumers (line 244) would then name the analytic-submanifold base for McCallum as well as for Lazard. If the connected-set form is the one wanted, it becomes a target of this roadmap with Corollary 5.9 and §5.4 as its locator, and with its stratification and curve-selection inputs on its *Needs:* line, each with an owner.

## R02 (P2) — §1.3 says the cell of a point of an arbitrary delineation is semialgebraic over a semialgebraic base, which fails for non-polynomial families

The paragraph after the two bullets of §1.3 (lines 139–142) is stated for any delineation `D` of any family `P`. It ends: "it is semialgebraic in ambient form when the base `S ⊆ ℝⁿ` is semialgebraic". An implementer would therefore be asked to prove a false theorem.

Take `P x = X − sin(x)` over `S = ℝ`, which is semialgebraic. It has a delineation with one root function, `sin`, of multiplicity 1. Every field holds: the fibre is never zero, its degree is 1, and its signs are −, 0 and + on the three cells. Placed in `ℝ²` by `cylinder`, the section is `{v | v₀ = sin v₁}`. Its intersection with the line `v₀ = 0` is the infinite discrete set `{(0, kπ)}`. A semialgebraic subset of a line is a finite union of points and intervals, so the section is not semialgebraic.

The supplier `TauCeti.Delineation.isSemialgebraicStack` (`Stack/Semialgebraic.lean`) assumes exactly the missing hypothesis: `D` must delineate the fibres `p.map (eval₂Hom φ x)` of a finite family `F` of polynomials with coefficients in `MvPolynomial (Fin n) A`. The fix is to restrict the clause to that case, for example "and, when `P` is the family of fibres along `φ` of a finite `F ⊆ (MvPolynomial (Fin n) A)[X]`, it is semialgebraic in ambient form when `S` is". The Collins paragraph that follows already states it correctly.

## R03 (P2) — The roadmap has no `Suggested.lean`, although its Layer 1 headlines are statable at the pins

Without an acceptance test there is no formal statement to check the finished work against. The README's own backticked names `D.rootIndices` and `D.rootOrderEmb` (from §1.1 on) are declared nowhere, so a reader cannot tell a proposal from a declaration.

Every carrier the headlines need exists at the pins:

- For Layer 1: `TauCeti.Delineation`, `TauCeti.sectionSet`, `TauCeti.sectorSet`, `TauCeti.cylinder`, `Finset.orderEmbOfFin`, `Finset.collinsProjection`, `TauCeti.SignInvariant` and `TauCeti.IsSemialgebraic`.
- For Layer 2: `Finset.IsSquarefreeBasis`, `Finset.mcCallumProjection`, `MvPolynomial.orderAt`, `TauCeti.IsAnalyticSubmanifold`, `TauCeti.LazardDelineation`, `Finset.lazardProjection` and `Finset.IsIrreducibleBasis`.

I wrote a test file against the pins that imports `Stack.Delineation`, `Stack.Semialgebraic` and `Projection.Delineability`. It contains the two definitions below and states four headlines: the §1.1 identity, the sign formula, §1.4's lifting of fibre coverings, and §1.3's Collins form with no delineation in the statement. It elaborated with only `sorry` warnings. The §1.1 part reads:

```lean
noncomputable def rootIndices (D : TauCeti.Delineation P) (k : ι) : Finset (Fin D.count) :=
  {i | 0 < D.multiplicity k i}
noncomputable def rootOrderEmb (D : TauCeti.Delineation P) (k : ι) :
    Fin #(rootIndices D k) ↪o Fin D.count := (rootIndices D k).orderEmbOfFin rfl
theorem card_roots_toFinset (D : TauCeti.Delineation P) (k : ι) (x : X) :
    #(P k x).roots.toFinset = #(rootIndices D k) := sorry
theorem orderEmbOfFin_roots (D : TauCeti.Delineation P) (k : ι) (x : X)
    (b : Fin #(rootIndices D k)) :
    (P k x).roots.toFinset.orderEmbOfFin (card_roots_toFinset D k x) b =
      D.root (rootOrderEmb D k b) x := sorry
```

The fix is to add `Suggested.lean` with these two definitions and the headlines, each with `sorry`:

- the indexed-root identity of §1.1;
- the sign formula;
- the cell of a point of §1.3, in its Collins form;
- the lifting of fibre coverings of §1.4;
- the McCallum and Lazard forms of Layer 2, with the hypotheses of R01.

Any headline that is not statable is named in the module docstring, with the reason.

## C01 — The sign formula does not need `p ≠ 0`

For `p = 0`, the left side is `sign 0 = 0`. On the right side, `leadingCoeff 0 = 0` and the sum over `roots.toFinset = ∅` is empty, so the right side is also 0. Dropping "nonzero" in the Conventions (line 53) and in §1.2 (line 103) would make the separate clause "a nullified member has sign zero on every cell" (line 109) an instance of the formula. This is optional.

## C02 — No statement carries a source locator

The six references appear only in the list at the end, and the list does not say which statement each one supports; the Brown 2001 entry carries only a gloss. Where a statement appears in a source, cite it at the claim. Two that I checked:

- The description of cylindrical cells by indexed root expressions is Ábrahám–Davenport–England–Kremer, Definition 6 (p. 4 of the arXiv version), for §§1.2–1.3.
- The analytic Lazard lifting is McCallum–Parusiński–Paunescu, Theorem 5.1 and §5.3, for §2.2.

## C03 — The *Needs:* line of §1.4 omits the fact that each cell lies over the whole base

Lifting a covering of one fibre to the cylinder uses the fact that every section and every sector meets every fibre. This is `TauCeti.fst_image_sectionSet` and `TauCeti.fst_image_sectorSet` (`Stack/Basic.lean`), and §1.4's *Needs:* line (line 179) lists neither. Listing them, and listing for §1.2 the stack-level root-count characterizations `TauCeti.mem_sectionSet_iff_mem_image_card_lt` and `TauCeti.mem_sectorSet_iff_notMem_image_card_lt` (`Stack/RootCount.lean`) that its section and sector bullets refine, would point an implementer at the inputs.

## Verified sound

| Statement | Instances tried | README side | Computed / library side | Result |
|---|---|---|---|---|
| §1.1 root positions | `(X² − y, X)`, `y = 4` | positions `{0,2}` and `{1}`; `root(X²−4, 1) = D.root 2` | stack `−2 < 0 < 2`; multiplicities `(1,0,1)`, `(0,1,0)`; second root `2 = D.root 2 x` | holds |
| §1.1 nullified member, empty base | `P k ≡ 0`, `X ≠ ∅`; `X = ∅` | `rootIndices` empty over a nonempty base | `rootMultiplicity t 0 = 0` gives multiplicity 0; over `X = ∅` multiplicities are free but the statements are vacuous | holds; Check correct |
| §1.2 sectors by root counts (iff) | `y = 4`, `t = −1`; empty family | counts `(1,0)` give sector 1 | `#{i∈{0,2} : i<1} = 1`, `#{i∈{1} : i<1} = 0`; converse by `exists_multiplicity_pos`; empty `ι` forces count 0 | holds |
| §1.2 sectors by indexed roots | `j = 0, 1, last`; count 0 | `t < −√y`; `−√y < t < 0`; `t > √y`; cylinder | `i₋ = 0 = pos(X²−y, 0)`, `i₊ = 1 = pos(X, 0)`; `sectorSet` definition | holds |
| Sign formula (Conventions) | `X²−4` at 1; `X²` at −1; `(X−1)²(X−3)` at 0, 2; `−X²−1`; `p = 0` | `−1`; `+1`; `−1`, `−1`; `−1`; p = 0 excluded | `p(1) = −3`; `1`; `−3`, `−1`; `−1`; for `p = 0` both sides are 0 | holds; hypothesis unused (C01) |
| §1.2 signs on cells | `(X² − y, X)`, sector 1 | `sign 1 · (−1)^1` | `Σ_{i ≥ 1} mult = 0 + 1 = 1`, so −1; `t² − y < 0` | holds |
| §1.3 cell of a point | `y = 1`, `t = 1/2`; `t = 0`; no roots | `{0 < s < √y}`; section `s = 0`; cylinder | `t⁻ = 0 = root(X,0)`, `t⁺ = 1 = root(X²−1,1)`, sector 2; count 0 gives `X × ℝ` | holds |
| §1.3 semialgebraic clause | `P = X − sin x` over `S = ℝ` | semialgebraic when S is | section `{v₀ = sin v₁}` meets `v₀ = 0` in `{(0,kπ)}`, not semialgebraic | fails: R02 |
| §1.3 Collins form | hypotheses against Tau Ceti | connected S, sign-invariant Collins projection | `nonempty_delineation_of_signInvariant_collinsProjection` (preconnected); `isSemialgebraicStack` (polynomial family) | holds; test statement elaborates |
| §1.4 comparison | `(X, X²)`; `(X² − y, X)` | equal everywhere; `root(X,0) < root(X²−y,1)` everywhere | positions `0 = 0`; `1 < 2` at every `y` | holds |
| §1.4 lifting coverings | `{s<0}`, `{s=0}`, `{s>0}`, fibre `y = 1` | cover and disjoint on the cylinder | unions of cells: sectors 0, 1, 2, 3 and sections 0, 2 in `{s≠0}`, section 1 in `{s=0}`; each cell projects onto the base | holds |
| §2.1 McCallum cells | hypotheses against `exists_delineation_orderAt_eq_of_mcCallumProjection` | sections of dim d, sectors of dim d+1 | supplier gives `e ∈ {d, d+1}`; `exists_isAnalyticSubmanifold_of_mem_stackCells` gives sections d, sectors d+1 | holds |
| §2.2 Checks | `F = yT` over `{0}`; `F = y` over `{−1, 1}` | section `t = 0` with `F ≡ 0`; no roots, signs ± | Lazard evaluation `T`, root 0 of multiplicity 1; evaluations `±1`, count 0, valid; signs `+1`, `−1` | holds |
| §2.2 corollary, `B` unrestricted | `F = {z² − x}`, `B = ∅`, `S = ℝ` | Lazard cells over a preconnected S | projection `{1}` invariant; evaluations `z² − a` with 2, 1, 0 roots; no Lazard delineation | fails: R01 |
| §2.2 corollary, `B` irreducible | supplier signature, MPP19 | preconnected S | supplier needs `IsAnalyticSubmanifold d S`; MPP19 Cor. 5.9 needs stratification and curve selection | unsupplied: R01 |
| Headline: the b-th root is a fixed section | = §1.1 | independent of the base point | `D.root (pos k b) x`, `pos` independent of `x` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 (§§1.1–1.4) | RealAlgebraicGeometry Layer 5 | yes, on main (`Completed/`) | yes | delineability, stack partition, projection of each cell onto the base |
| §1.1 | RealAlgebraicGeometry Layer 5 | yes | yes | constant multiplicities, roots covered (`Delineation` fields) |
| §1.3 | RealAlgebraicGeometry Layer 5 | yes | yes, for the Collins family | semialgebraicity only for polynomial families (R02) |
| §2.1 | RealAlgebraicGeometry Layer 7 | yes | yes | order-invariant lifting on a connected analytic submanifold; analytic cells |
| §2.2 | RealAlgebraicGeometry Layer 8 | yes | partly | lifting only over a connected analytic submanifold, irreducible basis; excludes arbitrary connected sets (R01) |

- Source locators: the README gives none at its statements. Read at their locators: MPP19 (arXiv v2) Def. 2.10, Lazard's main claim §2 (lines 186–192), Thm 5.1 (lines 478–484), §5.3 (lines 686–701), Cor. 5.9 and §5.4 (lines 704–738); ADEK21 Def. 6 (lines 172–180).
- Library declarations opened at the pin, 24 in all. Tau Ceti `Stack/Delineation.lean` (`Delineation`, `ofRoots`, `isRoot_iff`, `range_root`), `Stack/Basic.lean` (`sectionSet`, `sectorSet`, `mem_sectorSet_iff_of_monotone`, `iUnion_sectionSet_union_iUnion_sectorSet`, disjointness, `fst_image_*`, `isConnected_*`, `cylinder`), `Stack/RootCount.lean`, `Stack/Semialgebraic.lean`, `Projection/Delineability.lean`, `Projection/McCallum/Lifting.lean`, `Stack/Analytic.lean`, `Stack/Sectors.lean`, `Stack/Lazard/Basic.lean`, `Projection/Lazard/Basic.lean`, `Projection/Lazard/Lifting.lean`, `Stack/Lazard/Lifting.lean`. Mathlib `Finset.orderEmbOfFin`, `Polynomial.mul_div_eq_iff_isRoot`, `intermediate_value_Icc`.
- Cross-roadmap citations resolved: 5, all to RealAlgebraicGeometry on main (`Completed/RealAlgebraicGeometry/README.md`, Layers 5, 7, 8).
- Automatic checks: one failed, the missing `Suggested.lean`; it is real and is R03. None set aside.
- Dependency check output: `depcheck: 37 roadmaps, 161 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Elaboration: there is no `Suggested.lean`. A test file stating Layer 1 headlines elaborated with 5 `sorry` warnings and no errors. The Layer 2 modules are not built in this checkout, so their carriers were checked by reading.
- Changes outside the roadmap folder: none. `#check @name` comparison: not applicable, since there is no Lean file.

Downstream use: §1.3 in Collins form (the cell of `(x, t)` described by indexed roots at `x` is connected, sign-invariant for F, semialgebraic if S is), 8 clauses: F and φ → Mathlib `Polynomial`, `MvPolynomial`, `RingHom`; Collins projection → `Finset.collinsProjection`; sign-invariance → `TauCeti.SignInvariant`; connected S → Mathlib `IsConnected`; indexed root in range → §1.1 with `Finset.orderEmbOfFin`; the cell → §1.3 and `TauCeti.cylinder`; connected → `TauCeti.isConnected_sectionSet`/`isConnected_sectorSet` and `continuous_cylinder`; sign-invariant and semialgebraic → `TauCeti.Delineation.signInvariant_eval₂_of_mem_stackCells`, `TauCeti.Delineation.isSemialgebraicStack`.

Downstream use: §1.4 lifting of fibre coverings, 5 clauses: delineation → `TauCeti.Delineation`; indexed root expression `(k, b)` → §1.1 (`rootIndices`, `rootOrderEmb`, definable with real bodies); regions as unions of cells → §1.4 with `TauCeti.iUnion_sectionSet_union_iUnion_sectorSet` and the disjointness lemmas; each cell meets each fibre → `TauCeti.fst_image_sectionSet`, `TauCeti.fst_image_sectorSet` (C03); the conclusion → §1.4.

Downstream use: §2.2 corollary (Lazard cells with no delineation in the statement), 6 clauses: F, B → `Finset.IsIrreducibleBasis`, missing in the README (R01); preconnected S → Mathlib; analytic base → `TauCeti.IsAnalyticSubmanifold`, missing in the README (R01); valuation-invariance → `Finset.lazardProjection`, `MvPolynomial.lazardValuation`; existence → `TauCeti.nonempty_lazardDelineation_of_lazardProjection`, which needs both missing hypotheses; signs → `TauCeti.LazardDelineation.signInvariant_rename_finRotate_of_mem_stackCells`.

Overlap check: read RealAlgebraicGeometry (main, `Completed/`), RealAnalyticGeometry (main) and RealRootCountingAndIsolation (main). The open entries of the closest lists (#4186, #4189, #4349, #4355, #5417) are repository-wide pull requests (published goals, generated lists, section ids, core marks) that change none of these layers. Nothing is shared: RealAlgebraicGeometry owns delineations, projections and lifting, which this roadmap cites; RealAnalyticGeometry consumes `TauCeti.nonempty_delineation` without describing cells by indexed roots; RealRootCountingAndIsolation has no sign formula by roots above a point. Tau Ceti has no indexed-root or sign-formula statements at the pin.

Source independence: 9 passages compared with 2 sources (MPP19, ADEK21), none shared beyond standard terms ("indexed root expression", "Lazard delineable"). The largest share is none: no statement-level locators, and six references each named once in the list. Contents compared with MPP19 (§§1–7) and ADEK21: independent, since the layers follow the supplier order (Collins delineation, then McCallum and Lazard lifting). BPR contents not read.

Research link: §§1.2–1.4 are the indexed-root cell descriptions used by cylindrical algebraic coverings (Ábrahám, Davenport, England, Kremer 2021, Def. 6) and single-cell CAD (Brown–Košta 2015). Layer 2 restates them over McCallum (1998) and Lazard lifting (McCallum–Parusiński–Paunescu 2019, Thm 5.1). This rests on the README's references and on ADEK21 and MPP19 as read.

## Not verifiable

- Brown 2001 (DOI 10.1006/jsco.2000.0394) and Brown–Košta 2015 (JSC 70): the DOIs resolve only to the publisher's paywalled pages. Both are cited in the reference list and at no statement.
- McCallum 1998 (Springer chapter) and BPR Chapters 5 and 11: not fetched. Both are cited only in the reference list.
- Layer 2 statements in Lean: the Tau Ceti modules for McCallum and Lazard lifting are not built in this checkout. They were checked by reading their signatures at the pin.

## Source issues

- none

## For the human reviewers

- Scope: the headline statements are short consequences of the completed RealAlgebraicGeometry delineation API. The README's stated use (Downstream consumers, lines 242–247) is checking cells reported by CAD and cylindrical-covering procedures. The cited literature is refereed (JSC 2001, 2015, 2019; JLAMP 2021).
