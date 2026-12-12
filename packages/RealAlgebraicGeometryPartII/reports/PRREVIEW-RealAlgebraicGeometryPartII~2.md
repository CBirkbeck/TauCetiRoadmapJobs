# Review of RealAlgebraicGeometryPartII (pull request #5470 at 07e5132)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (the Lazard corollary now assumes an irreducible basis and an analytic-submanifold base, the semialgebraicity clause of §1.3 is restricted to polynomial families, and `Suggested.lean` exists and elaborates), and the full review found no false, unsupported or unowned statement. There is one small correction and one format note, neither blocking. One question about scope is left for the human reviewers.

## C01 — The *Needs:* line of §2.1 names the generic section lemma, not the one that gives a section of a delineation its dimension

§2.1 asks for dimension `d` on a section and `d + 1` on a sector. The lifting theorem it cites, `Finset.IsSquarefreeBasis.exists_delineation_orderAt_eq_of_mcCallumProjection`, only gives "some `e` with `e = d` or `e = d + 1`" for each cell, so the split by kind of cell has to come from elsewhere. For sectors the cited `TauCeti.isAnalyticSubmanifold_image_cylinder_sectorSet` does it. For sections the cited `TauCeti.isAnalyticSubmanifold_image_cylinder_sectionSet` (`TauCeti/Geometry/RealAlgebraic/Stack/Analytic.lean`) needs an analytic function agreeing with the root function as a hypothesis, which the *Needs:* line (lines 232–235) does not supply. The declaration that applies directly is `TauCeti.Delineation.isAnalyticSubmanifold_sectionSet` in the same file: for a delineation whose coefficients are analytic on the base, every ambient section is an analytic submanifold of dimension `d`. Naming it on the *Needs:* line would point an implementer at the input actually used.

## N01 — Two places where a pointer would help

§2.1 carries no source locator, although McCallum (1998) is in the reference list; the section number of the lifting theorem there, at the claim, would match §2.2. The sign-formula route of §1.2 uses "the sign at `+∞`", which Tau Ceti has as `Polynomial.exists_sign_atTop` (`TauCeti/Algebra/Polynomial/Eval/Infinity.lean`); it could stand on the *Needs:* line beside `intermediate_value_Icc`.

## Verified sound

Previous findings, at this head:

- R01 (Lazard corollary hypotheses): repaired. §2.2 now reads "an irreducible basis `B` of `F` (`F.IsIrreducibleBasis B`), and a preconnected `S` with `TauCeti.IsAnalyticSubmanifold d S`", cites McCallum–Parusiński–Paunescu, Theorem 5.1 and §5.3, and has the `B = ∅` instance as a negative-control Check; Downstream consumers names the analytic-submanifold base.
- R02 (semialgebraicity for arbitrary delineations): repaired. §1.3 now reads "When `P` is the family of fibres … the set is moreover semialgebraic in ambient form when `S` is semialgebraic; for a family whose coefficients are not polynomial in the base point it need not be", with the `X - sin y` Check.
- R03 (no `Suggested.lean`): repaired. The file has two definitions and eight theorems and elaborates with `sorry` warnings only.
- C01 (nonzero in the sign formula), C02 (locators), C03 (*Needs:* of §1.4 and §1.2): all applied.

| Statement | Instances tried | README / Lean side | Computed / library side | Result |
|---|---|---|---|---|
| §1.1 root positions, `card_roots_toFinset`, `orderEmbOfFin_roots` | `(X² − y, X)`, `y = 4`; nullified member; empty base | positions `{0,2}`, `{1}`; `root(X²−4, 1) = D.root 2` | stack `−2 < 0 < 2`, multiplicities `(1,0,1)`, `(0,1,0)`; `rootMultiplicity t 0 = 0`; no `x` over `∅` | holds |
| §1.2 `mem_sectorSet_iff` (both directions) | `y = 4`, `t = −1`; empty family; nullified member; `(X, X²)` at `t = 0` | counts `(1,0)` ↔ sector 1; `ι = ∅` gives count 0; | `#{i ∈ {0,2} : i < 1} = 1`, `#{i ∈ {1} : i < 1} = 0`; sector 0 of an empty stack is everything; `0 ∈ roots`, so in no sector | holds |
| Sign formula, `sign_eval_of_mem_sectorSet` | `X²−4` at 1; `X²` at −1; `(X−1)²(X−3)` at 0 and 2; `p = 0`; sector 1 of `(X²−y, X)` | `−1`; `+1`; `−1`, `−1`; `0 = 0`; `(−1)^(0+1)` | `−3`; `1`; `−3`, `−1`; `leadingCoeff 0 = 0`; `t² − y < 0` | holds |
| §1.2 sectors by indexed roots | `j = 0`, `1`, last; count 0 | `t < −√y`; `−√y < t < 0`; `t > √y`; cylinder | `sectorSet` definition with `i₋.succ = j`, `i₊.castSucc = j` | holds |
| §1.3 cell of a point; root-data form | `(1, 1/2)`, `(1, 0)`; two cells with equal data? | `{0 < s < √y}`; section `s = 0`; data determine the cell | sector 2; section 1; a section `i` is a root of some member (`exists_multiplicity_pos`), so data of two distinct cells differ in that member | holds |
| §1.3 semialgebraic clause | `X − sin y` over `ℝ` | excluded: polynomial families only | section meets `s = 0` in `πℤ`, not semialgebraic; `Delineation.isSemialgebraicStack` assumes fibres of a finite `F` along `φ` | holds |
| `collins_cell` | `F = ∅`; nullified member; `x ∈ S` dropped | `E` = cylinder, connected; no condition; needs `hx` | `S × ℝ` connected; roots of `0` empty at every point; `E` could be empty, not connected | holds; `hx` needed |
| §1.4, `exists_forall_compare_eq` | `(X²−y, X)`, `y = 1` to `y = 4`, `s = 1`, `s = 0`; count 0 | `t` in the same cell over `x`: e.g. `t = 1/2`, `t = 0`; any `t` | comparisons `(>, >, <)` with `−2, 0, 2` and with `−1, 0, 1`; no indexed root exists | holds |
| §1.4 covering Check | `s < 0`, `s = 0`, `s > 0`; `root(X²−y,0) < s < root(X²−y,1)` | cover and disjoint; two sectors and one section | sectors 0–1 with section 0, section 1, sectors 2–3 with section 2; sector 1, section 1, sector 2 | holds |
| §2.1, `mcCallum_cell` | supplier signature; `B = ∅`; basis member dividing no member of `F` | section dim `d`, sector `d + 1`; `E = S × ℝ` of dim `d + 1` | supplier gives `e ∈ {d, d+1}`; `Delineation.isAnalyticSubmanifold_sectionSet` gives `d`; data are those of `B`, so extra members are harmless | holds (C01) |
| §2.2 Checks | `yT` over `{0}`; `y` over `{−1, 1}`; `F = {T² − y}`, `B = ∅` | section `t = 0`, sign 0; both signs; projection `{1}`, roots 2, 1, 0 | Lazard evaluation `T`; evaluations `∓1`, count 0; content 1, and `T² − y ≠ C c`, so `B` is no basis | holds |
| §2.2 remark that degrees may vary | `yT² + 1` over `[0, ∞)` | degrees vary along `S` | evaluation `aT² + 1`: degree 2 for `a > 0`, 0 at `a = 0`, no real root, count 0 | holds |
| `lazard_cell` | carrier against supplier; `x ∉ S`; `S = ∅`; zero member | sign-invariant on the set with the data of `(x, t)` | `rename finSuccEquivLast` cancels its inverse, so `L` is the supplier's evaluation; the set is empty or one cell (`exists_dvd`, `exists_multiplicity_pos`); zero member has no roots | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RealAlgebraicGeometry Layer 5 | yes, on main (`Completed/RealAlgebraicGeometry/README.md`) | yes | delineations: the root functions, their count and the multiplicities of each member |
| 1.2 | RealAlgebraicGeometry Layer 5 | yes | yes | cited through the Layer 1 Dependencies line; sections, sectors and the cylinder of the stack |
| 1.3 | RealAlgebraicGeometry Layer 5 | yes | yes | stack partition, connected sections and sectors, Collins delineability over a preconnected base, semialgebraic stacks for polynomial families |
| 1.4 | RealAlgebraicGeometry Layer 5 | yes | yes | cited through the Layer 1 Dependencies line; disjointness of sections and sectors and their projections to the base |
| 2.1 | RealAlgebraicGeometry Layer 7 | yes | yes | lifting over a preconnected order-invariant analytic submanifold; analytic cells |
| 2.2 | RealAlgebraicGeometry Layer 8 | yes | yes | Lazard delineations; lifting for an irreducible basis over a preconnected analytic submanifold only, as now stated |

- Source locators checked against the text: 3. ADEK21 Definition 6 (line 172; arXiv v2, the version the README cites) for §§1.2–1.3; MPP19 Theorem 5.1 (line 478) and §5.3 (lines 686–701) for §2.2. The seeded targets 1.1, 1.4 and 2.1 carry no source locator and rest on pinned declarations.
- Library declarations opened at the pin: 22, among them `TauCeti.Delineation` and `isRoot_iff` (`Stack/Delineation.lean`), `sectionSet`, `sectorSet`, `cylinder`, `fst_image_*`, disjointness and connectedness lemmas (`Stack/Basic.lean`), `Stack/RootCount.lean`, `Delineation.isSemialgebraicStack`, `nonempty_delineation_of_signInvariant_collinsProjection`, the McCallum lifting theorem, `Stack/Analytic.lean`, `Stack/Sectors.lean`, `LazardDelineation` and its sign lemmas, `nonempty_lazardDelineation_of_lazardProjection`, `Finset.lazardProjection`, `Finset.IsIrreducibleBasis`, `Finset.IsSquarefreeBasis`, `IsAnalyticSubmanifold`.
- Cross-roadmap citations resolved: 3 (Layers 5, 7, 8 of RealAlgebraicGeometry on main).
- Automatic checks: all passed; none set aside. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else. Elaborated types of all 10 declarations compared with the README: no binder lost, same generality.
- One-tactic probe (`rfl`, `simp` with the two definitions unfolded, `infer_instance`) on a scratch copy: none of the 8 theorems closes. Tau Ceti has no per-member indexed-root, root-count or sign-by-multiplicity statement at the pin (`Stack/RootCount.lean` counts roots of the whole family).
- Headline theorems: the indexed-root identity, sectors by root counts, signs on a sector, comparison patterns, the Collins, McCallum and Lazard cells; all stated in `Suggested.lean`, none declared not statable.
- Pull request text: title and description agree with the head (new roadmap, two layers, six sections, two definitions, suppliers RealAlgebraicGeometry Layers 5, 7, 8).

Downstream use: `collins_cell` (§1.3), 8 clauses: `F`, `φ` → Mathlib `Polynomial`, `MvPolynomial`; Collins projection → `Finset.collinsProjection`; sign-invariance → `TauCeti.SignInvariant`; connected `S` → Mathlib; root data → `Polynomial.roots`, §1.2; connected → `TauCeti.isConnected_sectionSet`/`isConnected_sectorSet`; sign-invariant → `Delineation` fields; semialgebraic → `TauCeti.Delineation.isSemialgebraicStack`.

Downstream use: lifting a fibre covering (§1.4, `exists_forall_compare_eq`), 4 clauses: delineation → `TauCeti.Delineation`; indexed root expression → §1.1 (`rootIndices`, `rootOrderEmb`, `Finset.orderEmbOfFin`); every cell meets every fibre → `TauCeti.fst_image_sectionSet`, `TauCeti.fst_image_sectorSet`; cover and disjointness → §1.4 with the partition lemmas.

Downstream use: `lazard_cell` (§2.2), 6 clauses: `F`, `B` → `Finset.IsIrreducibleBasis`; analytic base → `TauCeti.IsAnalyticSubmanifold`; preconnected → Mathlib; valuation-invariance → `Finset.lazardProjection`, `MvPolynomial.lazardValuation`; Lazard evaluation → `MvPolynomial.lazardEval`; conclusion → `TauCeti.nonempty_lazardDelineation_of_lazardProjection` with `LazardDelineation.signInvariant_sectionSet`/`signInvariant_sectorSet`.

Overlap check: read RealAlgebraicGeometry (main, `Completed/`), RealAnalyticGeometry (main), RealRootCountingAndIsolation (main); nothing shared. RealAlgebraicGeometry owns delineations, projections and lifting, which this roadmap cites; no other roadmap, open or on main, states cells by indexed root expressions. The open entries of the closest lists are repository-wide pull requests that change none of the cited layers.

Source independence: 8 passages compared with 2 sources (ADEK21, MPP19), none shared beyond standard terms; largest share ADEK21, 2 of 3 locators; contents compared with ADEK21 (preliminaries, coverings, algorithm, experiments) and MPP19 (§§1–7): independent, the two layers follow the supplier's delineation and lifting layers. Brown 2001, Brown–Košta 2015, McCallum 1998 and Basu–Pollack–Roy are in the reference list only and were not read.

Research link: §§1.2–1.4 are the indexed-root cell descriptions used by cylindrical algebraic coverings (Ábrahám, Davenport, England, Kremer 2021, Definition 6) and single-cell CAD (Brown–Košta 2015); Layer 2 states them over McCallum (1998) and Lazard lifting (McCallum–Parusiński–Paunescu 2019, Theorem 5.1). Rests on the README's references and on ADEK21 and MPP19 as read.

## Not verifiable

- Brown 2001, Brown–Košta 2015, McCallum 1998 and Basu–Pollack–Roy, Chapters 5 and 11: paywalled or not held; cited in the reference list only, at no statement.

## Source issues

- none

## For the human reviewers

- Scope: the headline statements are short consequences of the completed RealAlgebraicGeometry delineation API; the stated use (README, Downstream consumers) is validating cells reported by CAD and cylindrical-covering procedures. The cited literature is refereed (JSC 2001, 2015, 2019; JLAMP 2021).
