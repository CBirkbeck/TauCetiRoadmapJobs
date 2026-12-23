# Review of CATZeroSpaces (pull request #8409 at 4cd753f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 139 changed lines since `2d69cd0`. I checked in full the two sections this pull request adds to CATZeroSpaces (1.4, the averaged quadrilateral inequality; 5.3, the flat strip for two flats) and their three Lean declarations: every route and Check was recomputed, 1.4 was proved in Lean, each Lean statement matches its README statement and the consumer's use, the file elaborates with `sorry` warnings only, and the dependency and section checks are clean. Accepted with no finding, with eight small corrections and one format note, none blocking: the four that concern this change are the competing §5.3 of #8408, the new needs missing from the Dependencies and the supplier contracts, the unrecorded fingerprint change, and a description that understates the addition; the rest concern untouched text. One licence fact is left for the human reviewers.

## C01 — Pull request #8408 adds a different §5.3 to this roadmap, so whichever of the two merges second must renumber

#8408 (ArithmeticTensorProductFormulaPartX) adds `### 5.3 Rigidity across two half-spaces` at the end of Layer 5, and its head conflicts with this one in both files. The second to merge renumbers its addition and its citations. The merge order in this description puts #8408 first. If that order holds, this pull request's section becomes §5.4, and so do ArithmeticTensorProductFormulaPartV's citations of it (its README lines 298, 304, 342, 1036 and 1119).

## C02 — The new sections' needs appear on their *Needs:* lines but not in the Dependencies of Layers 1 and 5 or in the supplier contracts

The Dependencies of Layer 1 (line 245) list the later uses of Reshetnyak's inequality and of the quadrilateral inequality, and they now omit 1.4 and 5.3. Those of Layer 5 (line 689) do not mention 5.3. "From Mathlib" (lines 853–875) lacks `Finset.expect`, `ProperSpace` and `IsCompact.exists_isMinOn`. So the lists no longer say what the roadmap rests on. The rule for supplier additions allows exactly these appended lines:
- at the end of the paragraph at line 245: "1.4 needs 1.3, and 5.3 needs 1.3 and 2.1.";
- at the end of line 689: "5.3 needs 1.3 and 2.1.";
- under "From Mathlib": "`Finset.expect`; used in 1.4. `ProperSpace`, `IsCompact.exists_isMinOn`; used in 5.3."

## C03 — The change to the roadmap's opening fingerprint has no record

The pull request has no file under `goals/fingerprint-changes/`. The content repository's check, run on the merge of this head into `main`, reads the unit `CATZeroSpaces.0` (README line 1, its own text) as changed and unclassified. With two new sections the roadmap requires more, so the kind is `strengthened`. Add the record with `tauceti-roadmap fingerprints --pr 8409 --kinds FILE`, giving that unit the kind `strengthened`.

## C04 — The description does not say what the pull request adds to CATZeroSpaces

The description says: "Supplier additions: `TauCetiRoadmap/CATZeroSpaces` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)." The head adds sections at the ends of two layers and appends three declarations to that roadmap's `Suggested.lean`. A sentence that would cover this: "Supplier additions to `TauCetiRoadmap/CATZeroSpaces`: §1.4, the averaged quadrilateral inequality (end of Layer 1), and §5.3, the flat strip for two flats (end of Layer 5), with three declarations appended to its `Suggested.lean`. Nothing else in that folder changes."

## C05 — Untouched text: Reshetnyak's inequality (1.3), Busemann convexity (2.1) and contractibility (2.2) are proved in the pinned Tau Ceti, but the README presents them as open targets and `Suggested.lean` restates them with `sorry`

At the pin, these declarations are exactly the statements of the README:
- `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`);
- `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`);
- the instance `TauCeti.IsCATZeroSpace.contractibleSpace` (`TauCeti/Topology/MetricSpace/CATZero/Contractible.lean`).

In Lean, the restatements at `Suggested.lean` lines 62 and 79 each close with one term, and the instance has the hypotheses of line 85. Following the rule for the roadmap as a record, the repair keeps the items, adds an *In Tau Ceti:* line naming each declaration, and drops the three restatements from `Suggested.lean`. The Berg–Nikolaev statement of 1.3 stays open. Once the items name these declarations, the route of 5.3 could cite the first two for (H3) and (H1). This belongs in a separate pull request.

## C06 — Untouched text: 4.1 (line 491) says that Tau Ceti has no existence theorem for Chebyshev centres

At the pin, `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) holds for probability measures on proper spaces and every exponent `1 ≤ p` in `ℝ≥0∞`, so also for `p = ⊤`. `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (same file) makes that barycentre a Chebyshev centre. A true version of the sentence: Tau Ceti proves that Chebyshev centres exist on proper spaces and has no uniqueness theorem for them, while 4.1 gives existence without properness, and uniqueness. An earlier review raised this and it is not repaired. This belongs in a separate pull request.

## C07 — Untouched text: the comparison of 3.1 in `Suggested.lean` (`isGeodesicallyConvexSet_iff_convexAlongGeodesics`, line 101) holds by unfolding the definitions

`TauCeti.ConvexAlongGeodesics` asks for convexity only between points of the effective domain, here `C`. By `TauCeti.IsGeodesicSegment.convexAlong_iff` with `m = 0` and both ends in `C`, the right side is `0`, so the condition reads `γ t ∈ C`. As a target it asks an implementer for little. Would you mark its docstring as a sanity check that the notion agrees with Tau Ceti's? An earlier review raised this and it is not repaired. This belongs in a separate pull request.

## C08 — Untouched text: the supplier contracts give two files for `cauchySeq_tendsto_of_complete` (line 855)

At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`, and `Mathlib/Topology/MetricSpace/Cauchy.lean` does not contain the name. Drop the second file. An earlier review raised this and it is not repaired. This belongs in a separate pull request.

## N01 — Untouched text: some Checks and References describe how they were tested

These phrases record the drafting, not the mathematics: "checked on 300 rational configurations" (lines 144–145), "checked exactly on the grid of sixteenths" (373), "checked for `n ≤ 30`" (376), "checked exactly on 300 rational families" (461), "checked for integers" (612), and "not consulted" (940, 942). They belong in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.4 averaged inequality, every finite abelian group | full Lean proof; 3000 random maps of `ℤ/n × ℤ/m` (`n ≤ 7`, `m ≤ 4`) into `ℝ³` | quadrilateral at `x, x+a, x+a+b, x+b`, four averages translated; 0 violations | holds; `D(x,x) = 0` not used | none |
| 1.4 exponent-2 form | `x + x = 0` | `−a = a`, so `b − a = a + b`; `2E(a+b) ≤ 2E(a) + 2E(b)` | holds | none |
| 1.4 CAT(0) remark | Reshetnyak at `(w,x,y,z)` and `2uv ≤ u² + v²` | gives `d(w,y)² + d(x,z)² ≤` sum of the four squared sides | holds | none |
| 1.4 Check `ℤ/8` | `a = 0, …, 4` | `E = 0, 0.585786, 2, 3.414214, 4` (`= 4 sin²(πa/8)`); `2 > 1.171573`; `2 ≤ 2.343146` | true | none |
| 1.4 Check `(ℤ/2)²` | corners of the unit square | `E = 0, 1, 1, 2`; `2 = 1 + 1` | true | none |
| 1.4 Lean against README | elaborated type; `simp_all`, `aesop` | curried `D`, `Finset.univ.expect`, `hquad` for all four points; probes fail | agree; not padding | none |
| 5.3 translation invariance | `v = z/t`, (H1) at `(x, x+v; y, y+v)` | `≤ (1−t) d(fx,gy) + t(B + ‖x−y‖) → d(fx,gy)`; `−z` gives `≥` | holds | none |
| 5.3 nearest point | `‖y‖ > 2B` | `φ(y) ≥ ‖y‖ − B > B ≥ φ(0)`; `φ` 1-Lipschitz; ball compact (`FiniteDimensional.proper`) | holds; `B ≥ 0` as `d ≥ 0` | none |
| 5.3 lower bound | (H2) from `f 0` on `[o, a]`, minimality | `tD² ≤ t d(f0,ga)² − t(1−t)‖o−a‖²`, divide, `t → 0` | `D² + ‖o−a‖² ≤ d(f0,ga)²` | none |
| 5.3 equality | (H3) at `fx, fy, g(o+y), g(o+x)` | sides `‖x−y‖, D, ‖x−y‖, D`; diagonals sum `≤ 2D² + 2‖x−y‖²`, each `≥ D² + ‖x−y‖²` | equality | none |
| CAT(0) ⇒ (H1)–(H3) | `isGeodesicSegment_lineMap`, `comp_isometry`, 2.1, `dist_sq_le`, 1.3 | (H2) derived in Lean in one line from the pinned lemmas | holds | none |
| 5.3 Check, plane | `f x = (x,0)`, `g y = (y+0.3, 0.8)` | `o = −0.3`, `D = 0.8`; error `1.4·10⁻¹⁴` on integer `x, y ∈ [−5,5]` | true | none |
| 5.3 Check, unbounded | `f x = (x,0)`, `g x = (0,x)` | `d(fz,gz) = √2|z| ≠ 0 = d(f0,g0)` | true | none |
| 5.3 Check, `ℓ∞` | 10⁵ random (H1) cases; (H2) at `t = 1/2`; (H3) at `f0, g1, g2, f1` | 0 violations; `1 > 3/4`; `5 > 4`; `d(f1,g0)² = 1 ≠ 2` | true | none |
| 5.3 degenerate | `E = 0`; `E = ℝ` | constants, `o = 0`, `D² = D²`; `E = ℝ` gives 5.2's formula with `a = o` | holds on pseudometrics | none |
| 5.3 Lean against README | elaborated types of both | `Isometry`, `BddAbove`, (H1)–(H3) via `lineMap` and ranges; same three conclusions; no binder lost; probes fail | agree | none |
| 1.3, 2.1, 2.2 (untouched) | pinned Tau Ceti | lines 62, 79 close with one term; instance has line 85's hypotheses | proved at the pin | C05 |
| 3.1 comparison (untouched) | `convexAlong_iff` at `m = 0` | right side `0` for ends in `C`; condition is `γ t ∈ C` | holds by unfolding | C07 |
| 4.1 prose (untouched) | `exists_isFrechetBarycenter` at `p = ⊤` | `hp : 1 ≤ p`, `p : ℝ≥0∞`, `[ProperSpace Y]`, probability measure | sentence false | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4, 5.3 | no other roadmap | — | — | they need only 1.3, 2.1, Tau Ceti and Mathlib |

- Downstream use: ArithmeticTensorProductFormulaPartV 3.1 (strips of a member), 6 clauses: a pseudometric member `d` on `S` → §5.3 (symmetric, triangle inequality); `E = ℝ^k` → §5.3 (finite-dimensional inner product space); isometric charts → §5.3; width `≤ 1` → §5.3's bound; (H1)–(H3) at the flats → its 1.2(i)–(iii), in §5.3's forms (1.2(iii) is (H3) after symmetry); conclusions (a), (b) → §5.3.
- Downstream use: its 4.1(a) (subadditivity of shifts at exponent 2), 4 clauses: finite abelian `G` → §1.4; square function → §1.4's symmetric `D` with `hquad` (its form after symmetry; `D(x,x) = 0` unused); `shift_D = E` → §1.4; exponent 2 → §1.4's second sentence.
- Earlier review of this folder (of #8408 at a9fe7aa): it had no findings. Its C06, C07, C08 and N02 lie in untouched text here too and are not repaired; they are carried here as C06, C07, C08 and N01. Its other remarks concern #8408's own additions. As a record, the head keeps the README at the merge base line for line (139 insertions, 0 deletions; no layer or item removed or renumbered).
- Library declarations opened at the pin: 16 (Tau Ceti: `IsGeodesicSegment`, `.comp_isometry`, `isGeodesicSegment_lineMap`, `.dist_sq_le`, `IsCATZeroSpace.dist_sq_add_dist_sq_le`, `.dist_le_of_isCATZeroSpace`, `IsCATZeroSpace.contractibleSpace`, `ConvexAlongGeodesics`, `.convexAlong_iff`, `exists_isFrechetBarycenter`, `isFrechetBarycenter_top_iff_isChebyshevCenter`; Mathlib: `Finset.expect`, `IsCompact.exists_isMinOn`, `ProperSpace`, `FiniteDimensional.proper`, `cauchySeq_tendsto_of_complete`).
- Cross-roadmap citations: the changed sections cite none. ArithmeticTensorProductFormulaPartV's eleven citations of §§1.4 and 5.3 (lines 298, 304, 342, 346, 357, 363, 365, 431, 1036, 1118, 1119) were checked against the added text, and #8408's §5.3 was read at its head.
- Dependency check: `depcheck: 103 roadmaps, 456 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed at this head.
- Elaboration: `Suggested.lean` gives 23 `sorry` warnings and nothing else. The one-tactic probes close none of the three new theorems, and 1.4 has a 25-line proof. The elaborated types of the new declarations match the README, and none lost a binder.
- Overlap check: read CATZeroSpacesPartII, ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces, InjectiveMetricSpacesAndTightSpans, ManifoldOptimization, OptimalTransport, OperatorMonotoneFunctionsAndMatrixMeans and CoarseGeometryOfGroupsDictionary, and searched every open head and main by object (flats at bounded distance, translation energies, averaged quadrilateral inequality). CATZeroSpacesPartII §10.2 proves product decomposition along a line, and ContinuousRankLatticesAndFiltrationsPartII §5.1 proves the cube inequality; neither states 1.4 or 5.3, and nothing is shared.
- Sources: the seeded sample falls in this change on 1.4 and 5.3, which cite no source ("Proved here"). The other sampled targets lie in untouched text the change does not affect. Filed text: none found.

Source independence: changed passages only. I compared 5 passages (the statements and routes of 1.4 and 5.3, and the three new docstrings) with 1 source, openai/math at 25d68c0 (`HeckeWeil/Flats/Euc/Translation.lean` and `Parallel.lean`, statements and the structure of `Square.subadd`'s proof). No prose is shared. The conclusions of `flat_strip_of_flats_of_inequalities` agree in form with that library's `drift_eq`, `closest` and `cross` (reported to the human reviewers). The change adds no locator, so the largest share is Sturm's, as on `main`. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layers 1, 3 and 4 are Sturm (2003), Berg–Nikolaev/Sato (2008/2009) and the fixed point lemma of Bruhat–Tits (1972), which ReductiveGroupsPartII uses for buildings. The added 1.4 and 5.3 serve the gain and parallel-flat steps (3.1, 4.1) of ArithmeticTensorProductFormulaPartV, whose source library carries `Square.subadd` and the strip lemmas. This rests on the README and those files.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published and personal mathematics for the added 1.4 and 5.3: openai/math at 25d68c0 (read) has `Square.subadd`, 1.4 at exponent 2, and `drift_eq`, `closest`, `cross`, 5.3 for price pseudometrics; the roadmap generalises both. Field: metric geometry. No cited author is CBirkbeck. Fit: ArithmeticTensorProductFormulaPartV 3.1 and 4.1.

## Not verifiable

- Bridson–Haefliger was not opened (not consulted by the README either), so whether it states the version of 5.3 for flats was not checked. The scope rests on the decision instead.
- Of openai/math `Parallel.lean`, I read the statements of the strip lemmas, not their proofs. 5.3's route was checked by computation instead.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- In `Suggested.lean` (line 268), the three conclusions of `flat_strip_of_flats_of_inequalities` match openai/math `HeckeWeil/Flats/Euc/Parallel.lean` (`drift_eq`, `closest`, `cross`, commit 25d68c0) in binders and form; the hypotheses differ. That repository's LICENSE at that commit is Apache 2.0 with no copyright line.
