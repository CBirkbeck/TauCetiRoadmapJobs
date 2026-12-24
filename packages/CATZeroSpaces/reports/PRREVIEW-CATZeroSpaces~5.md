# Review of CATZeroSpaces (pull request #8409 at 4cd753f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 139 changed lines since `2d69cd0`. I checked in full the two sections the pull request adds to CATZeroSpaces (1.4, the averaged quadrilateral inequality; 5.3, the flat strip for two flats) and their three Lean declarations: every step of both routes and every Check was recomputed, 1.4 was proved in Lean from its stated hypotheses, the Lean statements agree with the README, the file elaborates with `sorry` as the only warning, and the dependency and section checks are clean. Accepted with no finding; seven small corrections and one format note, none blocking (four concern this change: the second §5.3 of #8408, the lists that do not name the new needs, the missing fingerprint record, the description; the rest are untouched text). One licence fact is left for the human reviewers.

## C01 — Pull request #8408 adds another §5.3 to this roadmap; the second to merge renumbers its addition and its citations

#8408 (ArithmeticTensorProductFormulaPartX) adds `### 5.3 Rigidity across two half-spaces` at the end of Layer 5, and its head conflicts with this one in `README.md` and `Suggested.lean`. This description's shared-folder paragraph puts this pull request first; if that holds, nothing changes here and #8408 takes §5.4. If #8408 merges first, this section becomes §5.4 and ArithmeticTensorProductFormulaPartV's citations of `CATZeroSpaces §5.3` (its README lines 304, 342, 1036, 1119) follow it.

## C02 — The Dependencies of Layers 1 and 5 and the Mathlib contracts do not name what 1.4 and 5.3 need

The new sections state their needs on their own *Needs:* lines only. The Dependencies of Layer 1 (lines 245–246) still read "Tau Ceti only" and list the later uses of the quadrilateral inequality as 5.2 alone, while 1.4 needs Mathlib `Finset.expect` and 5.3 uses the quadrilateral inequality; those of Layer 5 (line 689) say nothing of 5.3; "From Mathlib" (from line 853) lacks `Finset.expect`, `ProperSpace` and `IsCompact.exists_isMinOn`. A reader of the lists is told less than the roadmap rests on. Sentences appended at the ends of those lists repair it: "1.4 needs 1.3 and Mathlib `Finset.expect`; 5.3 also uses the quadrilateral inequality." after line 246; "5.3 needs 1.3 and 2.1." after line 689; and under "From Mathlib" an entry "`Finset.expect`; used in 1.4. `ProperSpace`, `IsCompact.exists_isMinOn`; used in 5.3."

## C03 — The change to the roadmap's fingerprint is not classified

The pull request carries no file under `goals/fingerprint-changes/`, and the content repository's check, run on the merge of this head into `main`, reads the unit `CATZeroSpaces.0` (README line 1, own text) as changed and unclassified. Two sections were added, so the roadmap requires more: the kind is `strengthened`. Add the record with `tauceti-roadmap fingerprints --pr 8409 --kinds FILE`.

## C04 — The description does not say what is added to CATZeroSpaces

It says: "Supplier additions: `TauCetiRoadmap/CATZeroSpaces` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)." The head adds one section at the end of each of two layers and three declarations to that roadmap's `Suggested.lean`. Text that would be right: "Supplier additions to `TauCetiRoadmap/CATZeroSpaces`: §1.4, the averaged quadrilateral inequality (end of Layer 1), and §5.3, the flat strip for two flats (end of Layer 5), with three declarations appended to its `Suggested.lean`; nothing else in that folder changes."

## C05 — Untouched text: README 1.3, 2.1 and 2.2 and `Suggested.lean` lines 62, 79 and 85 state as open what the pinned Tau Ceti proves

At the pin, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`) and the instance `TauCeti.IsCATZeroSpace.contractibleSpace` (`TauCeti/Topology/MetricSpace/CATZero/Contractible.lean`) are these statements: each of the three restatements closes in Lean with that one term (the third with `inferInstance`). By the rule for a roadmap as a record the items stay, each gains an *In Tau Ceti:* line naming its declaration, and the three restatements leave `Suggested.lean`; the Berg–Nikolaev statement of 1.3 stays open. This is for a separate pull request.

## C06 — Untouched text: 4.1 (line 492) says Tau Ceti has no existence theorem for Chebyshev centres

At the pin, `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) gives a barycentre for a probability measure on a proper space and every `p : ℝ≥0∞` with `1 ≤ p`, so for `p = ⊤`, and `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` in the same file identifies that barycentre with a Chebyshev centre. A true sentence: Tau Ceti proves existence of Chebyshev centres on proper spaces and has no uniqueness theorem; 4.1 gives existence without properness, and uniqueness. This is for a separate pull request.

## C07 — Untouched text: the Mathlib contracts (line 855) give two files for `cauchySeq_tendsto_of_complete`

At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`; the name does not occur in `Mathlib/Topology/MetricSpace/Cauchy.lean`. Drop the second file, in a separate pull request.

## N01 — Untouched text: some Checks and one reference say how they were tested

"checked exactly on the grid of sixteenths" (line 373), "checked for `n ≤ 30`" (376), "checked exactly on 300 rational families" (461), "checked for integers" (612) and "not consulted" (942) record the drafting, not the mathematics. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4, every finite abelian `G` | Lean proof from `hsymm`, `hquad` alone (`Fintype.expect_equiv` with `Equiv.addRight`, `Finset.expect_le_expect`) | quadrilateral at `x, x+a, x+a+b, x+b`; diagonals → `E(a+b)`, `E(b−a)`; sides → `E(a), E(b), E(a), E(b)` | holds; compiles with no error | none |
| 1.4 second form | `x + x = 0` | `b − a = a + b`; `2E(a+b) ≤ 2E(a) + 2E(b)` | holds | none |
| 1.4 CAT(0) remark | Reshetnyak (1.3) at `(w,x,y,z)`, `2uv ≤ u² + v²` | right side becomes the four squared sides | holds on pseudometric CAT(0) | none |
| 1.4 Check `ℤ/8` | `a = 0, 1, 2` | `4 sin²(πa/8)`: `0`, `2 − √2 = 0.585786`, `2`; `2 > 1.171573`; `2 ≤ 2.343146` | true | none |
| 1.4 Check `(ℤ/2)²` | unit square corners | `E = 0, 1, 1, 2`; `2 = 1 + 1` | true | none |
| 1.4 Lean against README | elaborated type; `simp_all`, `aesop` | curried `D`, `Finset.univ.expect`; both probes fail | agree; not padding | none |
| 5.3 translation invariance | (H1) at `x, x+v; y, y+v`, `v = z/t` | `≤ (1−t)d(fx,gy) + t(B + ‖x−y‖)`; `t → 0`; `−z` at `x+z, y+z` gives `≥` | holds | none |
| 5.3 nearest point | `‖y‖ > 2B` | `d(f0,gy) ≥ ‖y‖ − B > B ≥ d(f0,g0)`; `1`-Lipschitz by triangle inequality; `d ≥ 0` from `d(p,p) ≤ 2d(p,q)` | minimum exists | none |
| 5.3 lower bound | (H2) at `x = 0` on `[o, a]` | `tD² ≤ t d(f0,ga)² − t(1−t)‖o−a‖²`; `a = o + y − x`, `‖o−a‖ = ‖x−y‖` | `D² + ‖x−y‖² ≤ d(fx,g(o+y))²` | none |
| 5.3 equality | (H3) at `fx, fy, g(o+y), g(o+x)` | sides `‖x−y‖, D, ‖x−y‖, D`; diagonals sum `≤ 2D² + 2‖x−y‖²`, each `≥ D² + ‖x−y‖²` | equality | none |
| CAT(0) ⇒ (H1)–(H3) | `isGeodesicSegment_lineMap`, `comp_isometry`, 2.1, `dist_sq_le`, 1.3 ⇒ | `lineMap y y′ t = (1−t)y + t y′`; CN term `t(1−t)‖y−y′‖²` | holds | none |
| 5.3 Check, plane | `f x = (x,0)`, `g y = (y+0.3, 0.8)` | `d(f0,gy)² = (y+0.3)² + 0.64`; `o = −0.3`, `D = 0.8`; `(x−y)² + 0.64` | true | none |
| 5.3 Check, unbounded | `f x = (x,0)`, `g x = (0,x)` | `d(fz,gz) = √2|z|`, `d(f0,g0) = 0` | true | none |
| 5.3 Check, `ℓ∞` | `d(fa,gb) = max(|a−b|,1)` | convex in `a − b`; `d(f1,g0)² = 1 ≠ 2`; (H2): `1 > 1/2 + 1/2 − 1/4 = 3/4`; (H3): `4 + 1 = 5 > 4` | true | none |
| 5.3 degenerate | `E = 0`; `E = ℝ`; `D = 0` | constants, `o = 0`; `E = ℝ` gives 5.2's formula with `a = o` | holds | none |
| 5.3 Lean against README | both elaborated types; `simp_all`, `aesop` | `Isometry`, `BddAbove (range …)`, (H1)–(H3) by `lineMap` and ranges; same three conclusions; probes fail | agree; no binder lost | none |
| 1.3, 2.1, 2.2 (untouched) | pinned Tau Ceti | the three restatements close with one term each | proved at the pin | C05 |
| 4.1 prose (untouched) | `exists_isFrechetBarycenter`, `p = ⊤` | `hp : 1 ≤ p`, `[ProperSpace Y]`, `[IsProbabilityMeasure μ]` | sentence false | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, 5.3 | no other roadmap | — | — | their needs are 1.3, 2.1, Tau Ceti and Mathlib declarations, all found at the pin |

- Downstream use: ArithmeticTensorProductFormulaPartV 3.1, 6 clauses: symmetric `d` with triangle inequality on a set → §5.3 second statement; `E = ℝ^k` → finite-dimensional inner product space; isometric charts → `hf`, `hg`; bounded width → `hb`; its 1.2(i)–(iii) at the flats → (H1)–(H3); conclusions → the three of §5.3.
- Downstream use: ArithmeticTensorProductFormulaPartV 4.1(a), 3 clauses: finite abelian `G` → §1.4; square function → symmetric `D` with the quadrilateral inequality; exponent 2 → §1.4's second form.
- The earlier review of this head had no finding; its C01–C04 stand and are C01–C04 here (C01's statement of which pull request the description puts first is corrected), its C05, C06, C08 and N01 were verified again and are C05, C06, C07 and N01; its C07 (the 3.1 comparison) was not re-derived and is not raised. Record: 139 insertions, 0 deletions; no layer or item removed, renumbered or retitled.
- Library declarations opened at the pin: 11 (Tau Ceti `IsGeodesicSegment.comp_isometry`, `isGeodesicSegment_lineMap`, `IsGeodesicSegment.dist_sq_le`, `IsCATZeroSpace.dist_sq_add_dist_sq_le`, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `IsCATZeroSpace.contractibleSpace`, `exists_isFrechetBarycenter`, `isFrechetBarycenter_top_iff_isChebyshevCenter`; Mathlib `Finset.expect`, `IsCompact.exists_isMinOn`, `ProperSpace`). No flat strip statement exists in either library.
- Cross-roadmap citations: the changed sections make none; ArithmeticTensorProductFormulaPartV's citations of §§1.4 and 5.3 (lines 304, 342, 346, 357, 365, 431, 1036, 1118, 1119) were read against the added text.
- Dependency check: `depcheck: 119 roadmaps, 546 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed at this head. Elaboration: 23 `sorry` warnings and nothing else.
- Overlap check: read CATZeroSpacesPartII, ContinuousRankLatticesAndFiltrationsPartII, MetricPoincareInequalities; searched every open head and main for parallel flats, flats at bounded distance, translation energies and the averaged quadrilateral inequality: only this pull request's two folders state them; nothing shared.
- Sources: the sampled targets that fall in the change are 1.4 and 5.3, which cite no source and are derived in full from 1.3, 2.1 and the cited declarations; the other sampled targets are untouched and unaffected. Filed text: none found.

Source independence: changed passages only. 5 passages (the statements and routes of 1.4 and 5.3, the three docstrings) cite no source and were compared with none in this round; the earlier review of this head compared them with openai/math and found no shared prose, which I did not reopen. Largest share of locators: Sturm, as on `main`; no layer added, removed or reordered, so contents not compared.

Research link: Layers 1, 3 and 4 are Sturm (2003), Berg–Nikolaev and Sato (2008/2009) and the Bruhat–Tits fixed point theorem (1972), which ReductiveGroupsPartII uses for buildings; the added 1.4 and 5.3 serve the gain and parallel-flat steps (4.1, 3.1) of ArithmeticTensorProductFormulaPartV. Rests on the README and that roadmap's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published and personal mathematics for the added 1.4 and 5.3: openai/math at 25d68c0 (read) has `Square.subadd`, 1.4 at exponent 2, and `drift_eq`, `closest`, `cross`, 5.3 for price pseudometrics; the roadmap generalises both. Field: metric geometry. No cited author is CBirkbeck. Fit: ArithmeticTensorProductFormulaPartV 3.1 and 4.1.

## Not verifiable

- Whether a refereed text states 5.3 for flats of dimension above one: Bridson–Haefliger is listed in the references as not consulted and was not opened here.
- openai/math was not reopened in this round: the `Scope:` line is the earlier review's, written again as the rule for an unchanged head asks.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- The earlier review of this head reports that the conclusions of `flat_strip_of_flats_of_inequalities` (`Suggested.lean` line 268) match openai/math `HeckeWeil/Flats/Euc/Parallel.lean` (`drift_eq`, `closest`, `cross`) in form, under an Apache 2.0 licence with no copyright line; not reopened here.
