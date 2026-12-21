# Triage report: TARGET-ArithmeticTensorProductFormulaPartV (board issue #40863)

**Verdict: `part-ii`.** Name ArithmeticTensorProductFormulaPartV, base ArithmeticTensorProductFormula. The brief for the design is `packages/ArithmeticTensorProductFormulaPartV/target.md`. The manifest `packages/ArithmeticTensorProductFormulaPartV/sources.toml` checks with 0 problems. No `needs-references.toml` request is made.

## What was read

- **The filing.** `packages/ArithmeticTensorProductFormulaPartV/filed.md`, read whole: §§1–10, the scope, the hypotheses, the statuses, the Needs and the Source lines.
- **Part I's accepted design.** `packages/ArithmeticTensorProductFormula/design/README.md`: Conventions, Layers 1–4, "Downstream consumers", "Scope and ownership".
  - Its README reads "§k(x)" in the later parts as Layer k, clause (x).
  - It lists Part V as using 1.3, 2.1, 2.3, 3.1 and 4.1.
- **Part II's accepted design.** `packages/ArithmeticTensorProductFormulaPartII/design/README.md`, Layer 4. Its 4.5(f) is the CN inequality for the classes of AP2 §6.2, the filed "Part II §4 (the CN clause)".
- **Part III.** Its triage (`packages/ArithmeticTensorProductFormulaPartIII/target.md`), and its submitted design, read from the head of board pull request #41682 (6f1316b): Layers 1, 2, 3.3, 6.1, 7.2, 14.1 and "Downstream consumers". That README says Part V uses Layer 1 (a)–(d), Layer 2, 3.3(ii), 7.2(b) and 14.1, which matches the filing.
- **The filings of Parts IV, VI, VII, VIII, IX and X** (board issues #40862, #40867, #40869, #40870, #40875, #40876), read as data:
  - Part IV §§1, 2, 5, 7, 8 and its Conventions;
  - every citation of "Part V" in the others, for Consumers.
- **ArithmeticTensorPricesPartII** at #6991 (`roadmaps show`): 6.1, 6.2, 8.4, "Downstream consumers", "Scope and ownership".
- **PlanarPricesInPositiveCharacteristic** at #7654: 4.1–4.3, whose 4.2 route step 1 proves that 𝒞_K is a class for every field.
- **CATZeroSpaces** on main: Conventions, 1.1, 1.3, 2.1, 5.1, 5.2, "Scope and ownership". **CATZeroSpacesPartII** at #7160: headings, 10.2. It has no flat strip of two flats.
- **The issues of MetricPoincareInequalities (#41528) and ObstructionToMixing (#41706)**, read as data for the overlap check.
- **The merge order**, `merge-order/ORDER.txt`: AP2 519, Part I 520, PP 522, Part II 524. Parts III and IV are not in it yet.

## Searches (ownership and duplication)

`roadmaps grep` (README text, main and every open roadmap head) for:
- "Kirszbraun": only AP2 §6.2(b) and its Check.
- "flat strip": CATZeroSpaces 5.2 (two lines, CAT(0) metric spaces), and CATZeroSpacesPartII and CubulatedHyperbolicGroupsAreVirtuallySpecial, which use it. None has two flats or the pseudometric hypotheses §3 needs.
- "Enflo": only BanachSpaceTheory (the approximation-property counterexample), not Enflo type.
- "class of pseudometrics": AP2 §6.2 and PP 4.2 route step 1.
- "wire pseudometric": SpectralPointsOfPlacedTensors, AP2 and PP. None states a class excluding a cube, a member on an infinite set, or the gain.
- "metric cotype", "Hamming cube", "paid certificate", "return rail", "excludes the … cube": no match anywhere.
- "roundness": unrelated hits.
- "ArithmeticTensorProductFormulaPartV": no roadmap or pull request uses the name. The folder exists only as this board package.

Comparison sections named by the filing exist on main:
- RandomMatrices 2.1 (Efron–Stein in its scalar interfaces);
- BooleanFunctionAnalysis 2.3 (the Poincaré inequality).

The board packages index lists no package under review. The open roadmap pull requests that matter are #6991 (AP2), #7654 (PP) and #7160 (CATZeroSpacesPartII).

## Overlap with open targets and designs (step 0)

- **Parts II–IV of the family.** Suppliers. Part IV's filing states soundness (its §5(ii)) and the barrier class (its §8(B)) with "route: Part V §8(b)" and "route: Part V §10". Both filings agree that the proofs live here, so this is one boundary, not two designs of one theory (target.md C4).
- **Parts VI–IX.** Consumers; none plans a class of pseudometrics, a mesh, a frame or the barrier.
  - Part VI cites §6 for the definition of a mesh and §6(e) read for 𝒞_ℚ.
  - Part VIII cites §7(b), (iii).
  - Part IX cites §§6(e), 7(iii), 10.
- **MetricPoincareInequalities.** Poincaré constants of kernels for metric targets, midpoint averaging, comparison, products. Its own text puts "the construction of base graphs and of expander families for classes of targets" out of its scope; §6 here builds such graphs for a class. Neighbours, kept as a comparison (C12).
- **ObstructionToMixing.** Its cubes are cubes in length categories (Layer 2 of its Part I), another object.
- **One duplicate clause between two other designs.** Part II 4.5(f) (accepted) and Part III 6.1(a) (submitted) both state the CN inequality for classes. This target cites Part II 4.5(f) (C5). The duplication is for Part III's review, and is recorded in Risk 3.

## Locators checked

**The library, OAI26lib.** Fetched through the sources service from the authors' repository at commit 25d68c0 (author-page). The service's extractions carry four header lines, so extraction line = file line + 4. Checked:
- **Flats/Barrier.lean:**
  - `loc` at file line 23 (extraction line 27);
  - `save` :29;
  - `acc` :38;
  - `no_trip` :46 (extraction 50), stated for one scale c with `Euc.Flat c.k`;
  - the `BarrierAPI` instance :58 (extraction 62).
- **Flats/Goal.lean** `BarrierAPI` :19 (extraction 23): for k ≥ 2, a flat in dimension k gives no trip at all large scales.
- **Flats/TripSpec.lean** `pole` :16, `railView` :20, `returnRail` :23, `Trip` :51. `Trip` uses the natural-number quotients `c.E / c.r ^ 900` and `c.E / c.r ^ 500`, that is the floors of the filing (C8).
- **Flats/Paid.lean:** `Paid` :20 (an inductive predicate), `const` :56, `prod` :68.
- **Euc/Gain.lean:** `exclusion` :18, `Concentrated` :44, `sample_cube` :48, `near_max` :76, `Gain` :92, `gain` :98.
- **Euc/Cube.lean:** `complete` :17, `corner` :50, `cube` :72.
- **Euc/Fill.lean:** `Contract` :25, `Contract.add` :65, `Contract.diag` :79, `Contract.exact` :103, `axis_limit` :118, `Contract.fill` :150.
- **Euc/Parallel.lean:** `Strip` :18, `drift_eq` :59, `closest` :62, `separation` :82, `cross` :101, `meet` :112, `displacement` :142, `lamp` :153, `Strip.lit` :157.
- **Euc/Mesh.lean:** `Mesh` :16, `MeshAPI` :29. **Euc/MeshProof.lean:** `transport` :21 and the instance :41, under `[Laws]`.
- **Euc/Frame.lean:** `Flat` :16, `Valid` :105, `FrameAPI` :126. **Euc/Orientation.lean:** the instance :37.
- **Euc/Beacon.lean:** `Beacon` :44, `beacon_limit` :51, `paint` :108, `beacon` :123.
- **Euc/Tools.lean:** `d_cmp` :35, `d_quad` :48, `kirsz` :75, `ultralimit` :89.
- **Barrier/Obstruction.lean** `obstruction` :31.
- **Barrier/Sound.lean:** `Trace` :24, `place` :65, `extend` :75, `realize` :92, `mix` :102, `erase` :119, `sound` :128, `bound` :145.
- **Transcendence/Schanuel/TensorPrice/Basic.lean** `Laws` :332 (extraction 336). Its fields include `wirelaws` (for fields with a map to ℂ), `compare`, `stretch` and `plane` (planar existence over number fields).
- **Transcendence/Schanuel/Cube/Geodesic.lean:**
  - `Geometry` :18, with exactly three fields: wire laws, compactness, insertion;
  - `geometry` :29, obtained from `Laws`;
  - `proper` :58, `stretch` :77, `addSite` :98, `family` :104.

Every filed line number above matched. The law class point is used in C9: the routes of §§1–7 need only `Geometry`, that is AP2 §8.4(a), (c).

**EU (key OAI26), November 24, 2026 edition, commit 25d68c0.** Printed page numbers equal the page markers.
- Inequality (4.5): OAI26 line 994, p. 22.
- Section 4.4 "Filling rectangles and cubes": line 999, pp. 22–23.
- Definition 11.1: line 2480, p. 54.
- Proposition 11.2: line 2504, p. 55. It is stated for a finite field with a largest spectral flat dimension.
- Lemma 11.3: line 2533, p. 55.

**ATG, December 11, 2026 edition, commit 25d68c0.**
- Lemma 5.6: ATG line 736. Proposition 5.7: line 740. Both p. 15; the last sentence of 5.7 is the modular counterpart of §2(f).
- Theorem 6.1: line 887, p. 18.
- Lemma 7.1: line 1096, p. 23.
- Theorem 8.1: line 1312, p. 27.
- Corollary 8.5: line 1669, p. 33.
- Section 9 starts at line 1688, p. 34. Theorem 9.1 "Acceleration under cube exclusion": line 1775, p. 35.

## Mathematics spot-checked

These are not full verifications; the design writes the routes.
- **§2(e).** The corner of the complement of s is −corner(s), and ‖corner(s)‖ = √k/2, so M·d(s, sᶜ) = 2M‖corner(s)‖. Also e_i = corner({i}) + corner({1, …, k}).
- **§3(c).** For s ∋ 1 and s′ ∌ 1, the points of §3(c) satisfy D² + D²·|(s Δ s′) ∖ {1}| = D²·|s Δ s′|. The axis bound holds for every real l, since |x| ≥ x.
- **§4(e).** With δ = θw/2 in (d) and e = τw in (c), the error is at most θw < ηw, contradicting §2(f).
- **G3.** At x, x + a, x + a + b, x + b, the averaged quadrilateral gives shift(a + b) + shift(b − a) ≤ 2·shift(a) + 2·shift(b) in every finite abelian group (D symmetric). At exponent 2 this is the filed subadditivity.
- **G5.** The weights n_v of the infinite places of a number field add up to 1, so lemma (v)'s route runs over every number field.
- **G4.** At the cold tariff every nonzero matrix has operator norm 1 (Part I 2.1, Checks), so §8(b)'s extension step does not depend on ℚ.

## Why the verdict

**Not a duplicate.** No roadmap, open pull request or library owns:
- classes of pseudometrics on sets of any size;
- cube exclusion and its consequences;
- meshes;
- frames;
- the soundness of paid certificates;
- the barrier.

The nearest statements (AP2 §6.2, PP 4.2, CATZeroSpaces 5.2, Part II 4.5(f)) are cited.

**Not a merge.** The only open items that touch the same objects are the family's own Parts II–IV (suppliers) and VI–IX (consumers), and their boundaries are already explicit in the filings.

**Part II of Part I, not a fresh design.** The family's first part fixes the vocabulary and assigns this content to the later parts. The board's convention takes Part I as the base of every later part, as for Parts II and III.

**Generality.** The filing already generalises the library's 𝒞_ℚ statements to arbitrary classes. The triage keeps that (G1), extends 𝒞_ℚ to 𝒞_K for every field (G2), and adds:
- the parallelogram form of the averaged quadrilateral inequality (G3);
- soundness over every field (G4);
- §9's lemmas over every number field (G5).

The 𝒞_ℚ forms that the later parts cite stay final targets.

## Points the design must settle

They are in target.md, C1–C12 and Risks:
- citations by section id (C1);
- the filed AP2 addition is §2(e) itself, so it is owned here once (C2);
- the CAT flat-strip addition must be stated for pseudometrics with the three inequalities, since members of a class are not geodesic (C3);
- Part IV only names soundness and the barrier (C4);
- the CN clause is cited from Part II 4.5(f) (C5);
- PP 4.2 already proves 𝒞_K is a class (C6);
- axes are Part IV's tips (C7);
- the floors in Trip (C8);
- statuses relative to suppliers and to the library's law class (C9);
- three senses of "flat" (C10);
- non-vacuity through the line class, with no citation of Part IX (C11);
- comparisons (C12).

## Untrusted text

Nothing in the issues, READMEs, library files or manuscripts read for this job asked for an action outside the brief.

## Files written

- `packages/ArithmeticTensorProductFormulaPartV/target.md`
- `packages/ArithmeticTensorProductFormulaPartV/sources.toml`: OAI26lib, OAI26 (EU) and ATG, each certified `author-page`, with the keys used across the family.
- this report.
