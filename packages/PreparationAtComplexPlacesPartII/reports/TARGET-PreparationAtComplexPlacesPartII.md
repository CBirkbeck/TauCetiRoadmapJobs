# TARGET-PreparationAtComplexPlacesPartII: triage report

Verdict: **part-ii**. Name: PreparationAtComplexPlacesPartII (as filed). Base: PreparationAtComplexPlaces.
The brief is `packages/PreparationAtComplexPlacesPartII/target.md`.

## Why the verdict

- **Part II of an existing roadmap, in one direction.** The target restates `ShaFiniteness/Arch/{Params, Frame, Bend,
  Match, TestOp, Snap, Pattern, Bin, Schedule, Lens, Flow}`, their `ShaAV/SF/Arch` twins and `RankCircuits/Glaze/Ruler`.
  - Every section builds on Part I's objects: kits, layouts, workshops, paints, canvases, tapers, prisms, controls.
  - Part III consumes it.
  - Part I is an open target (#45485, claimed, no brief yet), named as the base. The family's other Part II triages
    did the same: TensorizationAndEdgeCollisionsPartII on its claimed Part I, and EllipticCurveTorsorPointsPartII.
- **No merge.** Five open targets name this part:
  - PreparationAtComplexPlacesPartIII (#45487), EllipticJetMatrixKitsPartII (#45533), TorsionGridTransferMatrices
    (#45534) and SwitchActivationAndDetectionPartV (#45543) cite it by filed number;
  - Part I (#45485) names it only in its scope and its source list.

  None restates its files. The four that cite it are consumers.
- **Not a duplicate.** Main, the open roadmap pull requests, the board packages and the pinned libraries have none of
  the following: frames over a group algebra of gates, the coarse and formal tests, snaps with an edge count, bins,
  the binary schedule, localisation of kit matrices.
- **What changed against the filing.**
  - G1: localisation for every family of extensions of the embeddings, replacing the library's chosen `extC`.
  - G2: frames over any script with points in a standard finite type.
  - G3: orbits and bins on any probability space with measure-preserving bijections.
  - G4: total complexity of every number field containing √−1.
  - G5: the binary expansion in any additive commutative group.
  - C3 writes out two filed "named inputs" that are not named inputs. One follows from ExistenceOfInitialSquares
    1.2(b)'s definitions; the other is Mathlib.
  - C5 keeps total complexity a hypothesis of §1(d)–(e), so there is no forward edge to §4(a).
  - Notes N1–N4.

## Searches

### Consolidation (board)

- I fetched, read-only, the bodies of 19 board issues into scratch: #45463, #45465, #45485, #45487, #45498,
  #45532–#45545.
  - `gh issue list --search PreparationAtComplexPlacesPartII` returns #45485, #45486 (this target), #45487, #45533,
    #45534 and #45543.
- Citations of this part's filed ids (counted in the issue bodies, the form's duplicate copy excluded):
  - #45487 (Part III): 34 occurrences of "Part II §", covering §1(a), (b), (c), (c)(ii), (e)(i); §2(a), (b), (c);
    §3(c), (d)(iii)–(v), (e); §4(b), (b)(ii), (c).
  - #45533 (EllipticJetMatrixKitsPartII): §§1(c), 2(b)–(c). Its route uses "the bend of the frame at station i with
    raw part 1 (PreparationAtComplexPlacesPartII §1(c))".
  - #45534 (TorsionGridTransferMatrices, Part I): §1(c), §2(b), §2(c), and "the bound d_F < D (LocFitsV at lvl(∗),
    §1(b))".
  - #45543 (SwitchActivationAndDetectionPartV): §2(c) (testO is Rat, Tri and fl-diagonal). Its Notation restates
    fog from `Arch/Params.lean:29` (N2).
  - #45545 (TateShafarevichFinitenessPartII): only through ArchTheoryV, which is Part III §6(c).
- Overlap by files: no other issue restates any of the 23 files. Part I restates `Jets/ArchKit`, `Arch/Test`,
  `Arch/{Paint, Fill, Ticket, Stripe, Canvas, Bracket, Tiles, Taper, TileGap, Prism, Holes, Mesh, Transport, Pass,
  Control, Aut}` and `RankCircuits/Glaze/{Lantern, Column}`. Part III restates `Tape/Blocks` and `Arch/{Interface,
  Recipe, Fresh, Readdress, Exchange, Candidate, Offset, Mold, Surcharge, ChargeStep, DescentData, DescentStep, Charge,
  Gaussian, Image, ImageMatch, ImageTor, Focus, Enlarge, Clip, Foil, FoilMove, Seed, Descent, Proof}`. Part III cites
  `Arch/Params` "for the scales" and does not restate it.
- Within the matrix-kit roadmaps, `loc` (localisation of the kit matrices) is proved where the kits are built; this
  part only passes it to frames. Those roadmaps cite this part, so they are consumers (C7).

### Is it planned already (main, open pull requests, board packages)

- `roadmaps grep` on main and every open head finds no match for any of these:
  - "PreparationAtComplexPlaces", "ShaFiniteness/Arch";
  - `Arch/(Frame|Snap|Bin|Lens|Flow|TestOp|Schedule|Pattern|Params|Bend|Match)`, "Glaze/Ruler";
  - "binary schedule", "controlled transfer", "coarse and formal test", "Bin reading";
  - `len\(x ⊓ y\)|len x − len`, "standard finite set is standard";
  - "extends to an automorphism of ℂ|extend_pair".

  "valMinAbs" finds only SimultaneousArithmeticRealizationPartIII (#8995: a least-residue fact, another object) and
  Completed/AlgebraicCodingTheory.
- `packages/*/{filed,target,README}.md`: no other package restates the library files. "PreparationAtComplexPlaces"
  appears only in two reports (CrystalsAndSyntomicWindows, TransferToTheTorus), as non-overlapping families.
- The name is absent from `scratch/board-packages-index.txt`, `scratch/open-pull-requests.md` and
  `merge-order/ORDER.txt`.
- **Unfiled suppliers.** `gh issue list --search` for "ArithmeticSystemsOnShiftedLattices", "board systems",
  "Gaussian families" and "shifted lattices" returns only filings that name these roadmaps in words. None of the three
  has an issue, package, pull request or main folder. This matches the TensorizationAndEdgeCollisions(PartII) briefs.

### Suppliers, section by section

- **Part I (#45485 filing).** Its Conventions (C1)–(C6) and every clause this part cites exist with the content taken:
  - (C3) ports, named inputs, the stage vocabulary of AS, and "a bijective map f of an object induces the lattice
    isomorphism U ↦ f.map(U) … preserving len";
  - §1(a) LocParams and Localizes "for every automorphism e of ℂ";
  - §1(b) TorGood, FormalGood, ArchKit, and the abelian form with its fixed triples;
  - §1(c) upDy (opaque) and Sized; §1(d) layouts; §1(e) control, twist, torTest, formalTest;
  - §1(f) workshops with testF and testO; §1(g) safe, TwoWay, Tri, Eligible;
  - §3(g)(ii) rate 0 of wet(retreat(p)·f); (iii) dist(taper, X) ≤ m/n; (iv) bijective act commutes with tapers;
    (vi) the canvas gap bound;
  - §3(h)(i) gaps of maps; (iv) prism, mesh and stability of Cheap Sp cuts;
  - §3(i)(ii), (iv) Sharp;
  - §4(a) coefficients of inflations; §4(c) controls.
- **ExistenceOfInitialSquares** (#45324 brief and filing). §2(b): Good(n, A) is "finite support, integral, logHouse(A)
  ≼ n", with cost_n = st(logHouse/n). So the filed "named input" (a pure integral operator with Bdd(ν·c) is Good of
  cost ≤ c) is a consequence of definitions (C3). Its brief: ids k.n with the filed § as minor (C1).
- **IndexBoundsOnSubquotients** (#45379). §14(a) has internal Cartesian factors with composite, pair, orthogonality and
  inflation of integer matrices. Inflation of operators over K[Gate] is not there; it stays T-b's, as in Part I's (C3).
  §14(b) defines "a frame of S" and a "probe" coordinate, the homonyms of C8. Its brief maps §14 to 3.14.
- **EllipticCurveTorsorPoints** §1(a): D = 2^(100Bt) = r^(100B) = X^(2·10^10) = P^B, matching the filed seedBits =
  100B·t and "D = P^B".
- **EllipticCurveTorsorPointsPartV** §1(a)–(b): cap, the index set, d_F = r^5, the levels. The arena has i ∈ K with
  i² = −1 and ι : Γ → E[D] (C11).
- **AbelianTorsorPointsPartV** §1(b): D = r^(stride) = 2^(stride·t) = P^B, matching seedBits = stride·t.
- **AbelianTorsorPointsPartVI** §1: Xtor(n), Grid_n(m). §2(a): index and levels. §2(b): "−1 is a square in K", iso,
  lens(v).
- **EllipticCurveEnvironments** §1(a)–(b): torus, grids, the AddCircle norm. §10(c): the theta model's action g·P.
  §11: places and metrized theta models.
- **DeligneWeightsAndPurity 0.5** (main, `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`). Item (ii): if E is
  algebraically closed with #E = 𝔠, an embedding σ : k → ℂ of a countable subfield extends to an isomorphism E ≅ ℂ.
  With E = ℂ, k = K this is the filed use. Its Needs list Mathlib `IsAlgClosed.equivOfTranscendenceBasis` and others.
- **Nonstandard universe.** HyperfiniteLengthCategories' design (board, merge order 528) 3.6(c) states internal
  finiteness but not "elements of a standard finite type are standard" (searched 3.6 and the README). The ultrapower
  form is NonstandardExtensionsAndTransfer 1.2 (PR #8484, merge order 527), "Finite sets are not enlarged". Hence N1.
- **Cycle check.** None of the board suppliers names PreparationAtComplexPlaces on a Needs line (grep of their filed
  and target files). Part I names Parts II and III only in its scope and source list.

### Libraries (pins of `lake-manifest.json`)

- Mathlib, present:
  - `Matrix.mulVec_surjective_iff_isUnit` (`LinearAlgebra/Matrix/NonsingularInverse.lean:347`);
  - `Matrix.mulVec_surjective_iff_rank_eq_card` (`LinearAlgebra/Matrix/Rank.lean:611`);
  - `Matrix.rank_of_isUnit` (`Rank.lean:239`);
  - `NumberField.IsTotallyComplex` and `NumberField.nrRealPlaces_eq_zero_iff`
    (`NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean:219, 224`);
  - `IsPrimitiveRoot.nrRealPlaces_eq_zero_of_two_lt` (`InfinitePlace/Basic.lean:518`);
  - `ZMod.valMinAbs`; `ZMod.toAddCircle` (`Topology/Instances/AddCircle/Real.lean:64`);
  - `AddCircle.norm_div_natCast` (`Analysis/Normed/Group/AddCircle.lean:194`), whose min(m mod n, n − m mod n)/n is
    |valMinAbs|/n;
  - `MeasureTheory.MeasurePreserving`, `MeasureTheory.IsProbabilityMeasure`;
  - `Nat.binaryRec` (comparison for G5);
  - `Flow` (`Dynamics/Flow.lean:85`), a name to avoid (C8).
- Mathlib has no lemma m·‖toAddCircle x‖ = |valMinAbs x|; `valMinAbs` appears only in number-theory files. The
  collection's `Matrix.isUnit_iff_rank_card` (`Op/Inverse.lean:97`) is the composite of the three Matrix lemmas.
- Tau Ceti: torsion of `AddCircle` (`TauCeti/Algebra/AddCircle.lean`: `natCard_torsionBy`, `isAddCyclic_torsionBy`,
  namespace `AddCircle`), and `toAddCircle_one`. There are no snaps, edges, bins, grids of (ℝ/ℤ)^(2n) with
  valMinAbs norms, or automorphisms of ℂ extending embeddings: `ℂ ≃+* ℂ` appears only in representation-theoretic
  uses. `IsTotallyComplex` appears only as instances on other fields.

## Checks of the filed text

### The library (OAI26lib, commit 25d68c0)

- 31 files were fetched through the sources service, one scratch manifest each; the package manifest keeps one key.
  - Two transient failures were refetched: `ShaFiniteness/Arch/Flow`, `ShaAV/SF/Arch/{Match, TestOp}`.
  - No file contains `sorry`, `admit` or an `axiom`.
- **Every filed `file:line` lands on its declaration** (extraction line = file line + 4):
  - Params: E 23 (`upDy_facts`), 104 (`radius`), 106–169 (`LocFits` … `loc_one`); A 24, 105, 107 (`LocFitsV`), 119
    (`fek_fitsV`), 130 (`Sized.dyadic_atTop`).
  - Frame: E 18 (`structure Frame`) to 150; A 20 to 152.
  - Bend: E 23 (`bend_block`) to 95; A 25 to 97.
  - Match: E 27 (`Match`) to 60; A 29 to 62.
  - TestOp: E 63 `tor_valid`, 75 `formal_valid`, 91 `formal_band`, 112 `frameF`, 140 `testF_eq`, 147
    `testF_eligible`, 151 `testF_diag`, 175 `testO_eligible`, 179 `testO_diag`, 183 `testO_tri`, 201 `testO_onPort`;
    A 67 `tor_valid` (with d < D), 82, 99, 122, 152, 191, 195.
  - Ruler 13 (`strip`) to 155.
  - Snap: E 22 (`head`) to 161; A 25 to 176.
  - Pattern: E 29 (`Orbit`) to 145; A 31 to 147.
  - Bin: E 43 `Orbit.prob_ne_bin`, 66 `Pattern.prob_ne_bin`; A 45 (18·dim·m).
  - Schedule: E 106 `schedule`; A 121 `scheduleV` (2·dim·k).
  - Lens: E 30 `View`, 46–52 `extC`/`lens`/`extC_K`, 61 `Localizes.inflate`, 87 `Nearby`, 90 `Localized`, 150
    `localized_tor`, 162 `localized_formal`; A 45 `lens`, 57 `LocalizesV.weaken`, 151, 167.
  - Extend 48 (`extend_pair_inj`), 76 (`extend_pair`).
  - Flow: E 28 `Flow`, 61 `fund`, 63 `depth`, 144 `frameO_flow`, 149 `testO_flow`; A 30 to 151.
  - Op/Inverse 97 (`Matrix.isUnit_iff_rank_card`). StdFinite 44 (`surj`).
- **Statements match the filing**, read declaration by declaration:
  - Frame.Valid has the four fields plus 0 ≤ c, and `coeff_test` is the filed coefficient formula.
  - The abelian `tor_valid` has 2·a·L^1000 and `frameF_valid` 2·(s·L^5)·L^1000.
  - `edge_card` gives #G(d)·18·m·(r + 1/d), and `edge_cardV` 18·dim·m.
  - `Orbit` is "local, and for every q some gate g with x(g w) = x(w) + inc q".
  - `variance_gapV` has the factor 2·dim.
- **Choice sites** (grep for `choose`, `epsilon`, `some`, `surjInv`, `opaque`): only `extC` in `Arch/Lens.lean`
  (lines 46–52, `(extend_pair …).choose`). The private `localized` uses `MW.StdFinite.surj` and `choose` inside a
  proof only. upDy's opacity is Part I's. Hence G1 and C6.
- **Class arguments.** `Arch/Bend.lean` line 70 and `Arch/Match.lean` line 22 take `[t.Register]` and
  `[IsTotallyComplex D.script.K]`. `Arch/Lens.lean` lines 32–42 prove the instance. Hence C5.
- **The bin bound needs no locality.** `Orbit.prob_ne_bin` uses `prob_gate_congr` (gates preserve prob),
  `balanced_of_prob_constant` and `edge_card` (`Bin.lean` lines 28–56). Locality (`hx.loc`) enters only to make the
  snap a balanced map in T-a's sense, which includes locality. Uniform distribution and the bound need only measure
  preservation, so G3 holds on any probability space with measure-preserving bijections.

### The manuscript (OAI26TSF)

- Printed pages equal page positions: the running heads "546 Finiteness of Tate–Shafarevich groups" (OAI26TSF line
  27280), 552 (line 27579) and 558 (line 27896).
- Statements found by title in the PDF text:
  - §25 (line 27258, p. 545);
  - Definition 25.1 (line 27295, p. 546) and Definition 25.3 (line 27321, p. 546; (ii) on p. 547);
  - Definition 25.4 (line 27332) and Theorem 25.5 (line 27339), p. 547;
  - §25.2 (line 27381, p. 548), with (25.5) at line 27463, p. 549;
  - §25.3 (line 27491, p. 550), with (25.8) at line 27616, p. 552;
  - §25.5 and Definition 25.12 (lines 27906, 27909, p. 558); §25.6 (line 27971, p. 559).
- The filed comparisons match: the controlled transfer S⁻¹VU⁻¹S (lines 27295–27303); the coarse test d ≍ P^(.05/g),
  J ≍ nsL^5 (line 27323); the formal test d = D, J ≍ nsP^C/D², the arcs, k ≍ nsL² (lines 27326–27331); the score
  r0·i/k with r0 = 64C0 (lines 27332–27334); small translations change a cube reading only near a face (lines
  27262–27264).
- The filed `l.` numbers (for example l.26201 for Definition 25.1) are not PDF-text lines: Definition 25.1 is at line
  27295 of the text. As in the family's earlier triages, they are treated as TeX-source lines and never used as
  locators.

### Routes re-derived (no error found)

- **§1(b).** L·(10νw + (j + k)L) ≤ L·(10νwL + 4νwL) = 14νL²w ≤ 20νL²w ≤ ν·ε³R²ad² ≤ ε³R²jd². It uses L ≥ 1, j ≤ 2νa ≤
  2νw, k ≤ 2νw and νa ≤ j. This is the Lean's `LocFits.loc` chain (lines 150–159).
- **§1(a), the variance gap.** E: 2(log 2 + 1000 log L)/h with L = 100h is O(log L/L), which is ≤ L^(−2/3) for large
  L. A: 2n·log(2L^5000)/(n log R) ≤ 10^4·log L/L^0.9 + o(1), using log R ≥ L^0.9 (AbelianTorsorPointsPartV §1(c)).
- **§3(b), the edge count.**
  - (m + 2) ≤ 3m and 2⌈dr⌉ + 1 ≤ 3(dr + 1).
  - Hence #edge ≤ 2n·d^(2n−1)·(m + 2)(2⌈dr⌉ + 1) ≤ 18nm·d^(2n)·(r + 1/d).
- **§3(d)(iii).** Bins differ ⟹ snap_d(e x w) ∈ edge(r + 2/d). Balance of snap_d(e∘x) gives probability ≤
  18nm(r + 2/d + 1/d).
- **§3(e).** The binary induction m = 2⌊m/2⌋ + (m mod 2), the first k steps at 2t. Then the 2n coordinates in turn
  give 2n·k steps from P(0, 0) to P(2nk, id).
- **§4(c), the price inequality.**
  - j_iL² ≤ 2νsP^CL²/D² ≤ ν·fund(s)·blur/2 ⟺ 4P^(C+44A) ≤ D²L², true as D = P^B and 2B = 4·10^8 > C + 44A.
  - (y − x) ≤ (Δ + r0/rows)k/r0 ≤ (Δ + blur/2)·νsL², using r0/rows ≤ blur/2 (2r0 ≤ P^A) and k/r0 ≤ νsL².
  - The sum is ν(fund·Δ + fund·blur).

### Untrusted text

Nothing in the issue bodies, the fetched files or the manuscript asked for any action. No passage was suspicious.

## Sources

- `packages/PreparationAtComplexPlacesPartII/sources.toml` has the family's two keys, OAI26TSF and OAI26lib. Both were
  fetched by the service from openai/math at commit 25d68c0 (author-page, Apache-2.0) and certified.
- The other 30 library files went to scratch manifests only, as the family does.
- No text is missing, so `needs-references.toml` is not written. No book or paper is needed.

## What is left to the design

Everything in the brief. Nothing depends on a missing text. The board suppliers (Part I and the eight board designs)
will read as UNRESOLVED in the section check until they are content pull requests; that is sequencing (brief R2).
