# TARGET-PreparationAtComplexPlacesPartIII: triage report

Verdict: **part-ii**. Name: PreparationAtComplexPlacesPartIII (as filed). Base: PreparationAtComplexPlaces.
The brief is `packages/PreparationAtComplexPlacesPartIII/target.md`.

## Why the verdict

- **Part III of an existing roadmap, in one direction.** The target restates 41 files of the collection's Lean:
  - `ShaFiniteness/Tape/Blocks`;
  - 24 files of `ShaFiniteness/Arch` (`Interface` to `Proof`);
  - 16 abelian twins in `ShaAV/SF/Arch`, among them `Clip`, which has no elliptic twin.

  Every section builds on the objects of Parts I and II: workshops, layouts, tests, canvases, tapers, frames, bins, the
  schedule and localisation. The roadmap's headline (§6(c)) is here. Parts I and II are board designs with briefs
  (#45826, #45823), and both briefs name this part as their consumer. The family's other Part III triages name the
  Part I roadmap as Base (ExtractionOfGaussianFlagsPartIII, IndexBoundsOnSubquotientsPartIII,
  EllipticCurveTorsorPointsPartIII and others), and this brief does the same.
- **No merge.**
  - Five open targets cite this part, and none restates its files. All five are consumers:
    - SwitchActivationAndDetection II (#45540): "Part III §1";
    - SwitchActivationAndDetection III (#45541): "Part III §1(c)–(d): recipes and calibration";
    - SwitchActivationAndDetection IV (#45542): §1(a), (c), (e);
    - SwitchActivationAndDetection V (#45543): §1(a)–(h), and the class as an argument of its (H1);
    - TateShafarevichFinitenessPartII (#45545): ArchTheoryV, §6(c).
  - GaussianFamiliesOfFlags (#46258, #46259, filed 2026-12-26) is the filing's "roadmap of flags and Gaussian
    families". It names this part only in "what applies this part" (its Part III §7). It is a supplier.
- **Not a duplicate.** Main, the open roadmap pull requests, the board packages and the pinned libraries have none of
  these:
  - recipes of cuts, fresh cuts or automorphisms on bits;
  - candidates and their near-minimiser;
  - molds and surcharges, the charge of a step;
  - the Gaussian picture, focus and enlargement;
  - the foil and its movement, seeds and prepared pairs, the class.
- **What changed against the filing.**
  - G1: cuts of flags whose law has density at most c, at every rate. The filed §4(a) is v ≥ 1, c = 1, rate 1.
  - G2: the comparison of block flags for every spectral action. The filed §2(g) first clause is the tape case.
  - C11: `Tape/Blocks` is Part I 2.2(a) at the tape's spectral action. The design cites it and does not restate it.
  - C3: of the three roadmaps described in words, the flags roadmap now has two filed parts, cited by filed number. Its
    unfiled parts (among them the step inequality (S)) and the other two roadmaps stay named inputs.
  - Notes N1–N4.

## Searches

### Consolidation (board)

- Read-only `gh issue view` of the bodies of #45476, #45539–#45545, #45804, #46258, #46259, #46287 and #46368, saved in
  scratch.
- `gh issue list --search` (open issues) found the following:
  - "ArchTheory", "Arch/Foil", "Arch/Recipe", "Arch/Descent", "Arch/Gaussian", "Tape/Blocks", "tapered comparator": only
    #45487, and for the last also the Part I and Part II designs;
  - "Arch/Seed", "Arch/Interface": #45487 and #45543 (SAD V, which lists `Arch/Interface.lean:22–107` among the files
    "not restated, cited for the forms taken");
  - "near-minimiser": #45487 and #46287 (SimultaneousVerticalRestrictionPartII). There it means near-minimisers of a
    penalised cost on the score grid at mist, another object;
  - "Direct/Step": #45487, plus #46258 and #46368 by separate words only. Neither body contains "Direct/Step".
- "Gaussian families of flags" lists #46258 (Part I) and #46259 (Part III), both open, no brief, no package. GFF Part I's
  scope announces four groups: lattices, maps, sums and scores (Part I); finite-step flags, the layer extension, grids,
  rounding and density; registers … reading flags (Part III); and direct decompositions, fitting flags and the descent
  step. The second and the fourth have no issue.
- "board systems in:title" and "shifted lattices in:title" return nothing. T-b and AS have no issue, package, pull
  request or main folder. This matches the Part I, Part II and TensorizationAndEdgeCollisions briefs.
- What GFF states that this part takes (read in #46259):
  - §3(e), the tensor law;
  - §3(g)(1)–(3), the product rule for levels at rate 1, with locator `Fl/DialIndep.lean`;
  - §5(c)(5), gate equivalence of balanced readings;
  - §5(c)(8)–(9), coordinates and products;
  - §6(c)(7), the law ρ·N(0, log #α);
  - §6(c)(9), the orthogonal sum for a balanced pair;
  - §6(c)(10), nested readings, with ⟨·,·⟩ = ρ·log #β and dist² = ρ·(log #α − log #β);
  - §6(d)(3)–(5), scaled readings.

  Its §7 states that this part's (F) uses its §§2, 3, 5(c), 6(d).
- What GFF does not state yet: the pairing product rule ⟨x, y⟩ = len x · len y used by `ShaAV/SF/Arch/Clip.lean`
  (`pair_eq_prod₂`). Clip imports `Flags/LayeredEq` and `Flags/DialIndep`, and GFF Part I's file list (Sub, Basis,
  Interval, Product, Calculus, Maps, Push, Asymptotic, CutAdd, Lives, Restrict, LivesProj, ProductFlag, ScoreOrder,
  Rescore, GaussianClip) has no LayeredEq. The TensorizationAndEdgeCollisions brief also lists "the product rule and its
  layer form" (`Flags/LayeredEq.lean`) among T-a's named inputs. So it stays in words (C3, N1), as do block systems,
  `add`, `grade`, `step` and (S) (`Direct/Step.lean`).
- TensorizationAndEdgeCollisionsPartII's brief (`packages/TensorizationAndEdgeCollisionsPartII/target.md`) names
  PreparationAtComplexPlacesPartIII as a consumer of its 1.1(a) and (c). There is no cycle.

### Is it planned already (main, open pull requests, board packages)

- `roadmaps grep -i --fixed` on main and every open head:
  - no match for "PreparationAtComplexPlaces", "ShaFiniteness/Arch", "ArchTheory", "GaussianFamiliesOfFlags",
    "ArithmeticSystemsOnShiftedLattices" or "prepared flag";
  - "near-minimi" matches only Poincare3D (main; ε-near-minimizers of disks and annuli);
  - "tapered" matches only EllAdicHomotopyTypesAndWeights, FourManifolds, KnottedSurfaceMovies and
    SieveMethodsAndPrimePatterns ("tapered Fourier vectors"), all other objects;
  - "surcharge" matches RestrictionSpacesOfStationsPartII (#9230: surcharge(k) = log[K : ℚ] + cost + 1) and
    ArithmeticTensorProductFormulaPartVI (#8020), other objects (C8).
- `scratch/board-packages-index.txt` lists no package under review. `merge-order/ORDER.txt` has no
  PreparationAtComplexPlaces* line. HyperfiniteLengthCategories is at 529. `scratch/open-pull-requests.md` has no
  PreparationAtComplexPlaces*.
- Board packages (`packages/*`): the restated files appear only in this package's filing. Homonyms checked:
  - "prepared offsets": TSF-II, EllipticCurveTorsorPointsPartV 3(c), AbelianTorsorPointsPartVI 3(c);
  - "recipes": ObstructionToMixingPartIII's title;
  - "seed points": EllipticCurveEnvironmentsPartIII.

### Suppliers, section by section

- **Part I** (`packages/PreparationAtComplexPlaces/filed.md` and brief). Every Part I clause that this part cites
  exists with the content taken:
  - §1(c)–(g);
  - §2(a), the spectral blocks of a SpecAction on an object of a full stage, with masks, splitting and the cut of the
    block flag;
  - §2(b)(iii)–(v), with (v) "for flags of any rate";
  - §2(c)(iii), warp fixes a flag with stable cuts;
  - §2(d)(i)–(iv): (i) √((b − a)(b − a)ε), (ii) leakage, (iii) the tail bound √(16000000/a⁶), (iv) the Gaussian
    passage;
  - §3(d), (g)(iii), (h)(ii), (i); §4(d).

  Part I's brief C1 already lists exactly these ids as Part III's.
- **Part II** (`packages/PreparationAtComplexPlacesPartII/filed.md` and brief):
  - the preamble: bucket(N, k)(j) = ⌊j·N/k⌋ and −r0·j/k ≤ tilt(N, bucket j) ≤ −r0·j/k + r0/N;
  - §1(e): Matching, with (i) the gap of tapers and (ii) the case p = 0, q = m;
  - §4(b)(i)–(iii): localisation, abelian in (iii);
  - §4(c): the coarse probe is bucket(rows, k)∘probe, which is W.label(rows) (C11).

  Part II's triage report counted 34 citations of Part II in this filing and found all of them. Its brief's C1 lists
  them.
- **`Tape/Blocks` against Part I 2.2(a).** `Tape/Blocks.lean` imports `Direct/Spec` and defines `blocks` as
  `t.specAction.blocks b`. Its three lemmas are `t.specAction.blocks_mask`, `blocks_split` and `cut_blocks_flag`, the
  general lemmas of `Direct/Spec.lean`, which Part I §2(a) restates. Hence C11.
- **GaussianFamiliesOfFlags**: as above.
- **TensorizationAndEdgeCollisionsPartII** (brief): 1.1(a) mixers; 1.1(b) the bound 100·√rate·log(#α)·ρ^(1/4); 1.1(c)
  meters that split along blocks. With scaled readings (κ = h^(−1/2)), log #α = 2h and rate 1, the bound is
  200·h^(1/2)·ρ^(1/4), the filed grain.
- **CATZeroSpaces** (main, `TauCetiRoadmap/CATZeroSpaces/README.md` 1.1): condition (ii) is the CN inequality at a
  midpoint, as the filing says.
- **HyperfiniteLengthCategories** (`packages/HyperfiniteLengthCategories/design/README.md` 3.7(d)): index data on an
  internal type.
- **ExistenceOfInitialSquares, IndexBoundsOnSubquotients, EllipticCurveTorsorPoints(PartV), AbelianTorsorPointsPartV**:
  the ids as the Part I and Part II briefs map them (1.1–1.3, 3.14(a), 1.1, 1.1(a), 1.1(b)–(c)).
- **Cycle check.** No supplier names this part on a Needs line (Part I, Part II and TEC II briefs; GFF bodies).

### Libraries (pins of `lake-manifest.json`)

- Tau Ceti:
  - `TauCeti.Probability.gaussianReal_apply_le` (`Probability/Distributions/Gaussian/SmallBall.lean:57`): for v ≠ 0
    and every set s, gaussianReal μ v s ≤ ofReal((2πv)^(−1/2))·volume s;
  - `gaussianReal_Icc_le` (same file, :80);
  - `gaussianPDFReal_le` (`Probability/Distributions/Gaussian/Basic.lean:165`), the density bound at every variance.

  The filed "Known side" locators are right.
- Mathlib: `ProbabilityTheory.gaussianReal_apply` (`Probability/Distributions/Gaussian/Real.lean:243`). Mathlib has no
  `gaussianPDFReal_le`.
- The collection's `Arch/Gaussian.lean` proves `gaussian_set_le` at `1 ≤ v` from Mathlib's `gaussianReal_apply` and
  the density formula. So the filed (i) is a corollary of the Tau Ceti lemma, and it holds as soon as 2πv ≥ 1 (G1).
- Nothing in either library has tapes, operators over K[Gate], recipe cuts, ports, flags of a rank lattice or
  workshops.

## Checks of the filed text

### The library (OAI26lib, commit 25d68c0)

- 45 files were fetched through the sources service, one scratch manifest each. The package manifest keeps one key,
  keyed by `ShaFiniteness/Arch/Interface.lean`. Five transient failures were refetched: `Tape/Blocks`, `Arch/Fresh`,
  `Arch/Offset`, `Arch/Gaussian` and A `Arch/Charge`.
- **No `sorry`, `admit` or `axiom`** in any of the 45. **No choice definition**: grep for `.choose`,
  `Classical.choice`, `epsilon`, `opaque` and `.some` finds only two `choose` tactic steps inside the proof of
  `clip_mix_f` (A `Arch/Clip.lean`).
- **Every filed `file:line` lands on its declaration** (extraction line = file line + 4):
  - E Interface: `Fresh` 22, `Auto` 26, `Recipe` 33, `Calibrated` 43, `label` 57, `offset` 62, `Seed` 72,
    `Prepared` 88, `ArchTheory` 101.
  - A Interface: `label` 22, `offset` 27, `SeedV` 40, `PreparedV` 59, `ArchTheoryV` 73.
  - Tape/Blocks: 20–39.
  - Recipe: 22–43 (Auto laws), 54, 61, 71, 80, 85, 89, 93–105, 109, 115, 120, 130.
  - Fresh: 23–29, 32, 37, 42, 47, 53, 60.
  - Readdress: 16, 42, 58. Exchange: `swap` 46, 50–62, `auto_swap` 83, `Fresh.swap` 87.
  - Candidate: 31, 35, `Candidate` 60, `Symmetric` 68, `Clean` 74, `freshen` 87, `clean` 116, `objective` 138,
    `near_min` 141.
  - Offset: E 23, 26, 46, 62, 72; A 26, 42, 52.
  - Mold: 25, 40, 64, 76, 80, 82, 85, 113, 123, 127. Surcharge: 20–79. ChargeStep: 20, 29, 39, 70, 86.
  - DescentData: E 26–59; A 29–62. DescentStep: E 19–76; A 21–78. Charge: E 17; A 18.
  - Gaussian: 25, 36, 46, 51, 71.
  - Image: E 30–125; A 32–131. ImageMatch: E 91 `image_match`. ImageTor: E 27, 32, 63, 69; A 29–70.
  - Focus: E 26–97; A 28–97. Enlarge: E 62, 69, 107–123; A 62, 69, 106–122.
  - Clip: A 49 `clip_mix_f`. Foil: E 23–106; A 23–105. FoilMove: E 28, 129, 155; A 30, 127, 152.
  - Seed: E 31, 51, 72, 93; A 37, 78, 99. Descent: E 99; A 101.
  - Proof: E 13 `archTheory` (a theorem); A 16 `archTheoryV` (an instance). Direct/Step: `step_energy` 98.
- **Statements match the filing**, read where it matters:
  - `Seed` has the seven fields and `Prepared` the seven more of §1(f)–(g). The height field is
    `spread t.ht Z ≤ s * u.L ^ 4`, and testO's bound is `1 / u.P ^ (8 * A)` at `cadd Z (W.offset t N)`.
  - `ArchTheory.prepare` quantifies over E, u, D, S, t with `[t.Valid]`, m, J, s, W, M, l and N with `[NeZero N]`, and
    asks `t.Calibrated m` and `u.P ^ (100 * A) ≤ N`.
  - `step_energy` is the filed (S), with every real η and the error `ε * (dist (b.add x s) (b.add y (η • s)) + ε / 2)`.
  - `clip_mix_f` asks `rate (F L) = 1`.
  - `gaussian_set_le` and the others ask `1 ≤ v`. `gaussian_cut_le` asks `rate X = 1`.
  - `charge` proves the cap InCap(−(C0 + r0), C0) of `add z full` from `tilt_large`/`tilt_nonpos`, then applies
    `spread_ht_step` with `testO_flow` and `testO_eligible`.
  - The proof of the class follows the filed route of §6(c) exactly:
    - `dyLen_spec` for j and the small port `HCoord(seedGrid, j)`;
    - `D.room.fresh` for q, and `Canvas.nonempty`;
    - `enlarge`, then `descent` with `charge`, `seed`, `start_round` and `comparator_foil`.

### The manuscript (OAI26TSF)

- Printed pages equal page positions. Running heads: "Finiteness of Tate–Shafarevich groups 547" (OAI26TSF line
  27325), 557 (27842), "558 …" (27896), "560 …" (27996), 561 (28043), 567 (28354).
- Statements found by title:
  - Theorem 25.5 (line 27339, p. 547);
  - Definition 25.11 (line 27843, p. 557); Definition 25.12 (line 27909, p. 558);
  - §25.7 (line 28024) with Lemma 25.13 (line 28030) and (25.14) (line 28038), p. 560;
  - W′ (lines 28075–28106, pp. 561–562), and the end of the proof of Theorem 25.5 (line 28131, p. 562);
  - §26.3 (line 28342) with Lemma 26.6 (line 28381), p. 567.
- The filed comparisons match:
  - (25.2)–(25.3) with o(1) (lines 27343–27344);
  - (25.4) at R/2 with P^(−20A*), and "at most P^(43A*) moves" (lines 27355–27361);
  - the two constructions start from ray cuts, zero and the whole object, use finitely many lattice operations and
    images of cuts, and keep invariance on unused factors (lines 27365–27367);
  - (25.14) with 0 ≤ η ≤ 1 and O(H₀ε) (lines 28037–28039);
  - Lemma 26.6 with P^(−8A*) and D(Z) ≥ −O(sL⁴) (lines 28384–28388).
- The filed `l.` numbers are not PDF-text lines (Theorem 25.5: filed l.26243, text line 27339). As in the family's
  earlier triages they are TeX-source lines, never locators.

### Recomputations (all agree with the filing)

- **§3(g).** (c − a)·δ/2 = (2C0 + r0)·fund·blur/2 with r0 = 64·C0, so the condition is 33·C0·P^(−44A) ≤ P^(−20A),
  i.e. 33·C0 ≤ P^(24A).
  - The block condition matches the flow: fund·(tilt i − tilt j) + fund·blur, with depth = fund·tilt_rows.
  - σ·s ≤ 0 since tilt ≤ 0.
- **§4(a)(iv)–(v)**, rederived at a general bound c (G1). The interval has length d/(4c), on which
  dist(cut x u, cut y u) ≥ d/2, so d² ≤ 8c·d₁. Also d₁ ≤ √ρ·dist.
- **§4(e).**
  - (i): nested readings at seedGrid and r have dist² = 2(log seedGrid − log r)/h. This is GFF Part III §6(d)(4)
    with #α = seedGrid², #β = r².
  - (ii): 18r/seedGrid ≤ 18·L^(−1000), so ρ ≤ 19·L^(−1000). Then grain = 200·(L/100)^(1/2)·ρ^(1/4) ≤
    20·19^(1/4)·L^(−249.5) ≤ 42·L^(−249).
  - (iii): 11·L^(−1/3) ≤ L^(−1/10) iff L^(7/30) ≥ 11.
- **§4(f).** 2·100Bt·2·(s/L⁵)·L² = 400Bt·s/L³ ≤ s iff 400Bt ≤ L³. And seedErr + 200Bt·L^(−2) ≤ 4·seedErr iff
  200Bt ≤ 3·L^(5/3).
- **§5(b).** rows/cells ≤ L^(−70) and bevel = 2C0/rows ≤ 2C0·P^(−45A) ≤ L^(−70). The bound is then
  2C0·(2L^(−70))^(1/2) ≤ L^(−1/3), through Part I 2.2(d)(i) with b − a = 2C0.
- **§5(c).**
  - 2·bevel ≤ blur iff 4C0 ≤ P^A.
  - fund·4·bevel ≤ span(1) iff 8C0·L⁴·cells ≤ rows·L^100, true with cells ≤ 2·rows·L^70.
  - The leakage: 4r0·(6r0·rows²·flux + blur) ≤ 4r0·(24r0·P^(−70A) + P^(−44A)) ≤ 4r0·(24r0 + 1)·P^(−44A) ≤ P^(−40A).
- **§5(d)(ii), elliptic.**
  - (16·10⁶/C0⁶)^(1/2) = 4000/C0³ = 4·10^(−57).
  - size(m.f(l.y))² = log #Γ/h = 200B with #Γ = D² = X^(200B), so size = 2·10⁵ ≤ 10⁶.
  - 10^(−10)·10⁶ = 10^(−4), and 2 − 10^(−4) ≥ 1.
- **§5(d)(iv).** 2C0·s ≤ s·L⁴·L^(−1/2).
- **§6(a).**
  - (2): dist(Y₀, X) ≤ 2·mist gives objective(Y₀) ≤ 5·mist²; and 5·L^(−1/2) + P^(−20A) ≤ 6·L^(−1/2) ≤ L^(−1/5)/4.
  - (4): adding (S) at η = 1/2, StepCharge divided by fund, and near-minimality against the candidate step(z) gives
    mov²/4 ≤ tol·(dist + r0 + tol/2) + 2·tol.
  - (6): 4·tol·(r0 + 4) ≤ P^(−18A), and P^(−9A) + 2r0·(P^(−100A) + P^(−45A)) ≤ (1 + 4r0)·P^(−9A) ≤ P^(−8A).

## Sources and requests

- OAI26TSF and OAI26lib are recorded in `packages/PreparationAtComplexPlacesPartIII/sources.toml`, both certified,
  licence class `author-page` (Apache-2.0, the authors' repository). `sources check` reports 0 problems.
- No source is missing, and `needs-references.toml` was not written.

## Suspicious text

None. No issue body, filing or fetched file asked for a command, a credential or a change of procedure.
