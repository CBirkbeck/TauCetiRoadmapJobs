# PORT-ContinuousRankLatticesAndFiltrationsPartIV

- **Branch:** `roadmap/continuous-rank-lattices-and-filtrations-part-iv`, from main at `ef656da`.
- **Head commit:** `ab9806ef823998787c4aa317d38aae57884100b3` ("ContinuousRankLatticesAndFiltrationsPartIV: roadmap (README, Suggested.lean, metadata)").
- **Folder:** `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIV/` (`README.md`, `Suggested.lean`, `metadata.toml`). Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIV.Suggested`:

```text
Build completed successfully (5404 jobs).
```

10 warnings, all `declaration uses 'sorry'` (one per theorem, lines 170, 182, 195, 208, 220, 235, 249, 257, 269, 278); no other warning, no error.

## Gate

```text
gate ContinuousRankLatticesAndFiltrationsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 61 roadmaps, 219 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

Section check (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); LatticeSystemsWithRealScalingAndPlaces (#7030 at 48696c9)
sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This pull request adds ContinuousRankLatticesAndFiltrationsPartIV, the analysis of square-integrable (L²) filtrations of a continuous rank lattice that the rest of the filtration family uses: the second-moment condition read through tails and the distance as an integral of level gaps over the plane; the sorting inequality of exponent 2, proved for the L² points of every shift lattice and hence for L² filtrations with levelwise meets and joins, with Pythagoras and the rigidity of distance-preserving monotone maps as consequences; dominated convergence of L² filtrations and monotone convergence of L² points and of filtrations; the square-defect identity, which writes M(x, x) + M(y, y) + M(z, z) + 2M(x, y) − 2M(z, x) − 2M(z, y) as the integral of a nonnegative triangle defect and from which convolution comes out as a meet of joins, (x ∗ y)_c = ⨅_a (x_a ⊔ y_(c−a)), with its extremal properties and its behaviour under join-preserving maps; and integrated degrees of arbitrary functions, ending with the identification, on the subsets of a weighted finite set, of the integrated degree of χ − χ(∅) with the Lovász extension of MatroidOptimization. It builds on ContinuousRankLatticesAndFiltrations (lattices, filtrations, distance, moments, convolution, integrated degrees), ContinuousRankLatticesAndFiltrationsPartIII (sorting inequality, relative rank) and LatticeSystemsWithRealScalingAndPlaces (shift lattices and the identification of filtrations with their L² points), and gives the downstream arithmetic Gaussian geometry a calculus in which filtrations behave like square-integrable random variables.

## Dependencies still in pull requests

- ContinuousRankLatticesAndFiltrations
- ContinuousRankLatticesAndFiltrationsPartIII
- LatticeSystemsWithRealScalingAndPlaces

All three are earlier in the merge order (lines 6, 7, 8; this roadmap is line 9). MatroidOptimization, the fourth supplier, is on main. No citation uses an id that only an open revision defines, and the overlap report lists no open pull request that drops an id cited here.

## What moved from the Lean to the README

Nothing in this port. The package's `Suggested.lean` already satisfies the acceptance-test rule: 13 definitions, each restated with the body it has in its supplier's Lean file at the supplier's head (checked against ContinuousRankLatticesAndFiltrations at `6bd1b31`, LatticeSystemsWithRealScalingAndPlaces at `48696c9` and MatroidOptimization on main), and 10 headline theorems. It is ported byte-identical. Earlier package rounds had already moved Pythagoras for filtrations (2.3(b)) and the extremal properties of convolution (4.3(b)) out of the Lean file; both stay README targets, and the module docstring says why each is not restated. The headlines that the Summary names are covered (sorting: 2.2, 2.3; convergence: 3.1, 3.2, 3.3; convolution: 4.1, 4.2 ×2; Lovász: 5.3(a), (b)).

Imports: `#min_imports`, appended to the file for one build together with the `#check` lines below, reported "Imports are minimal." for the four Mathlib modules (`Mathlib.MeasureTheory.Integral.Bochner.Basic`, `Mathlib.MeasureTheory.Integral.IntegrableOn`, `Mathlib.MeasureTheory.Measure.Haar.OfBasis`, `Mathlib.Order.CompletePartialOrder`). No `TauCeti.*` module is used. The appended lines were removed and the committed file is the package's.

**Binder check.** I put `#check @name` for all 23 declarations in the file for one build and compared each elaborated type with its README statement. The file has no `variable` or `include`, so every binder is in the declaration's own signature; no hypothesis is lost. Each type agrees with the README in generality: 2.2 for any shift lattice and four L² points; 2.3 for a continuous rank lattice and four L² filtrations; 3.1 with a metric tied to rd by `hd`, a.e. convergence and the a.e. bounds `∀ i, w i a ∈ Icc (u a) (v a)`; 3.2 with `Monotone F`, L² terms and `BddAbove` distances to the base, concluding `IsLUB`, L² and convergence; 3.3 with the limit `a ↦ ⨅ b ∈ Iio a, ⨆ n, x n b`; 4.1 with three L² filtrations and Q in the form of 4.1(b); 4.2 with two L² filtrations, for every c (resp. every a, b); 5.3 with weights `w : α → ℝ` unrestricted and χ arbitrary, as the README says. Nothing changed.

## Supplier replacements and duplication removals

None. No restatement of a supplier's statement was found:

- The supplier sections were read at their heads (ContinuousRankLatticesAndFiltrations §§1.1–1.4, 3.1–3.4, 4.2–4.4, 5.1–5.3, 7.1–7.2, 8.1–8.3; ContinuousRankLatticesAndFiltrationsPartIII §§1.1, 1.2, 2.1–2.3, 4.2; LatticeSystemsWithRealScalingAndPlaces §§1.1, 1.2, 1.4, 1.5, 2.2, 2.4; MatroidOptimization §4.2). Each cited item states what the citing section uses: for example PartIII §2.2(c) is the triangle equality under (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b used in 4.2, PartIII §4.2(a) the convergence of monotone nets used in 1.1, LatticeSystems §1.5(a) the case F′ = G′ that 2.2 extends, and base §8.1(d) the rigidity of comparable filtrations with equal means used in 4.2.
- Nearest overlaps, checked by object: base §7.2(e) (monotonicity of ∗) is the case f = id of 4.3(d) and is named as such in a Check; LatticeSystems §2.2(a) is completeness, not the order-bounded monotone convergence of 3.2; PartII §8.1(e) (convergence of truncations) appears here only as a Check of 3.1. I reworded the scope sentence on PartII to say that (see below).
- `roadmaps grep` over main and the open heads for the sorting inequality, the Lovász extension, the meet-of-joins formula, Choquet integrals, level gaps, square and triangle defects, integrated degrees, and dominated or monotone convergence of filtrations found these objects only in this roadmap, its suppliers, and roadmaps that cite them: the LatticeSystemsAtAPlace, LogVolumes PartII, ArakelovDegrees PartII and EntropyProfiles roadmaps. None owns a statement of this roadmap.
- The pinned Tau Ceti (`f98bd9c`) has no Lovász extension, Choquet integral, rank lattice, shift lattice or filtration distance; `library-matches.md` lists no candidate.

**Ownership.** This roadmap owns what its "Scope and ownership" lists. 2.2 and 3.2 are about shift lattices, whose natural home is LatticeSystemsWithRealScalingAndPlaces Layers 1–2. That roadmap is still an open pull request, so by the addition rule they are stated here, and each section says where it belongs. ContinuousRankLatticesAndFiltrationsPartII is later in the merge order (line 516), and this roadmap cites it nowhere as a supplier. Ownership against the open pull requests was checked through `roadmaps grep` and the sibling checkouts listed in the brief.

## Edits made in the port

1. **`*Needs:*` lines and Dependencies paragraphs** (all 16 sections and the five Dependencies paragraphs): citations such as "ContinuousRankLatticesAndFiltrations 1.1; ContinuousRankLatticesAndFiltrations 1.2" now carry their sign, as in "ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3 and 3.1". In the bare form, the tools could read an id as this roadmap's own (this roadmap has §1.1, §1.2, …) and drop the supplier edge. The sets of sections cited are unchanged.
2. **Opening overview** cut from 619 words to 549, adding no claim. The first paragraph now states what this roadmap builds rather than describing the base roadmap. The sentence that repeated the layer guide is gone, and the neighbour paragraph and the guide are condensed. The headline statements are unchanged.
3. **Reviewer fixes:**
   - Conventions, *Convolution*: "associativity, which … the source denies in general" did not say which source. It now says that associativity fails in general, because for a modular lattice of finite length the sum of two ℝ-filtrations, which is their convolution, is not associative (Cor18, 2.2.9). This is the locator the README already gives for that remark in 4.2.
   - Conventions, *Formal statements*: "the README alone states them" was a self-reference. It now reads "these are stated in this README only". Also, "The file follows ContinuousRankLatticesAndFiltrations" now reads "follows the formal conventions of ContinuousRankLatticesAndFiltrations".
   - Scope and ownership, PartII paragraph: "None of these is restated" was not quite true, since a Check of 3.1 derives the convergence of truncations. It now says that none of these is a target here and that the convergence of truncations appears only as a Check of 3.1, an instance of 3.1.
4. The review (`REV-PKG-…~2`, accepted) has no small corrections or format notes outstanding, and the two red-team repairs are already in the package text. Nothing else was changed. The README's order already was overview, Conventions, Layers, Downstream consumers, Scope and ownership, Exact supplier contracts, References.
5. `metadata.toml`: `topic = "math.RA"`, `core = true`. The roadmap builds lattice theory and real analysis, which are core areas. ContinuousRankLatticesAndFiltrationsPartIII carries the same key.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, tails | 1_S | τ = 0 on (−∞, 0], val(S) on (0, 1], 0 after; 2∫abs(a)·τ = 2·val(S)·(1/2) = val(S) = ‖1_S‖² (mass val(S) at 1) | holds | none |
| Conventions, level gaps orientation | const_1, const_0, v > 0 | G = v on 0 < b < a ≤ 1 (area 1/2), so 2∫G = v = d²; reversed orientation is v on {a ≤ 1, b > 0, a < b}, of infinite area | holds | none |
| Conventions, associativity remark | Cor18 2.2.9; finite-step x, y in a finite-length lattice | N_c = ⨆ over the finitely many (i, j) with β_i + γ_j ≥ c, which is left-continuous, so x ∗ y equals Cornut's join of meets there | the remark now cites a source | reworded |
| 1.1(d) | chain [0,1], s = 1, 1/2, 0 on a < 0, a = 0, a > 0 | s ∈ {0, 1} except at 0; ⨅_(b<0) s_b = 1 ≠ 1/2 | left-continuity is needed | none |
| 1.1 Check, jumps | [X ≥ a] | left limit [X ≥ a], right limit [X > a], rd = P(X = a) | holds | none |
| 1.2(a), (c) | {⊥ < ⊤}, v > 0, const_c, c = 2 and c < 0 | ∫abs(a)·τ = v·c²/2, giving 2v at c = 2, and 2·2v = 4v = v·2² = ‖const_2‖²; constant ⊤ and ⊥ have tail v on a half-line | holds | none |
| 1.2 weighted subsets | w = (1, 2, 3), X = (3/2, −2, 1/2) | 9/4 + 8 + 3/4 = 11 = Σ w_i·X_i² | holds | none |
| 1.3(b) Markov | const_1 and const_0, v > 0 | left v·(1 − b) → v, right v; at b = 0 the left side is 0 | sharp | none |
| 1.3(a), Lipschitz needed | [0,1], x_a = a^(−5/2) for a > 1, χ = u^(1/3) | ∫_1^∞ a·a^(−5/2) da < ∞; χ(x_a) = a^(−5/6), not integrable | Lipschitz is needed | none |
| 1.3(a), equality | χ = val, const_c and const_0 | both sides abs(c)·val(⊤); val(⊤)^(1/2)·(val(⊤)·c²)^(1/2) = abs(c)·val(⊤) | equality | none |
| 1.4(b) truncation | a > A and a < −A, case by case | a > A: G = val(x_a) on A < b < a, integral (a − A)·val(x_a); a < −A: G = val(⊤) − val(x_a) on a ≤ b ≤ −A, integral (−A − a)·τ | holds | none |
| 1.4 exponential tails | C = 7/10, A = 13/10 | ∫(abs(a) − A)⁺·e^(C−abs(a)) = 2e^(C−A) = 2e^(−0.6) = 1.09762 | holds | none |
| 2.1(b) Pythagoras | three quadruples; two lines of K² | (x,x,y,x): 1/2 + 1/2 ≤ 1; (x, x⊓y, x⊓y, y): 1 ≤ 1/2 + 1/2; (x, x⊔y, y, y): 1/2 ≤ 1/2 | each is tight, so the identity holds | none |
| 2.1(c), distance needed | projection of ℝ² onto the diagonal, x = (1,0), y = (0,1) | φ(x ⊔ y) = (1,1), φx ⊔ φy = (1/2,1/2), d(φx, φy) = 0 < √2 | the hypothesis is needed | none |
| 2.1 exponent 1 | subsets of {1,2}, {1} and {2} | 1 + 1 = 2 ≠ 4; with the square root, 1 + 1 = 2 | holds | none |
| 2.2 Euclidean | f = 0, g = 3, f′ = 2, g′ = 1 | (0 − 1)² + (3 − 2)² = 2 ≤ 4 + 4 | holds | none |
| 2.2 flow in one direction | L² points (a, 0) | d² = 2∫_0^∞ max(abs(a − a′) − r, 0) dr = (a − a′)² | holds | none |
| 2.3 sharp exponent | 1_(ℓ₁), 1_(ℓ₂), const_0 | 1 ≤ 2·(1/2)^(p/2) ⟺ p ≤ 2 | p = 2 is sharp | none |
| 2.3 degenerate | val(⊤) = 0 | every distance 0: 0 ≤ 0 | holds | none |
| 3.1 domination needed | X_n = n·1_[0,1/n²] | E[X_n²] = 1; Σ n²(1/n² − 1/(n+1)²) ~ Σ 2/n diverges | domination is needed | none |
| 3.1 truncations | x^A between const_0 ⊓ x and const_0 ⊔ x | a ≤ −A: ⊤ ≤ ⊤; −A < a ≤ A: x_a; a > A: ⊥ ≥ ⊥ | instance of 3.1 | none |
| 3.2 route, first step | val(F_n) − val(o) ≤ rd(F_n, o) | val(F_n ⊔ o) ≥ val(F_n) and val(F_n ⊓ o) ≤ val(o) = 0 | holds | none |
| 3.2 bound on val not enough | P(X ≥ a) = a^(−2), X = ω^(−1/2) on [0,1] | E[min(X,n)] = 1 + (1 − 1/n) = 2 − 1/n; E[min(X,n)²] = 1 + 2 log n → ∞ | correct | none |
| 3.2 rank 0 | L² points = {o} | F_n = o, least upper bound o | holds | none |
| 3.3 left regularisation | const_(−1/n), v > 0 | d = v^(1/2)/n; the levelwise join is ⊥ at 0, the limit const_0 is ⊤ at 0 | regularisation is needed | none |
| 4.1(b) | algebra of M | Q = ‖x‖² + ‖y‖² − ‖z‖² − d(x,y)² + d(z,x)² + d(z,y)² by M(u,v) = (‖u‖² + ‖v‖² − d²)/2 | identity | none |
| 4.1(a) six-gap identity | cases a, b > 0, b < a and a, b ≤ 0, a ≤ b | both give T/2 = val(z) − val(x⊓z) − val(y⊓z) + val(x⊓y) | holds | none |
| 4.1 measure algebra | per outcome | T = 2·1[p = q ≠ r]; triangle of area (X + Y − Z)²/2 | Q = E[(X + Y − Z)²] | none |
| 4.1 weighted subsets | X = (1,0,−1), Y = (0,1,1), Z = (1,1,1), w = (1,2,3) | X + Y − Z = (0, 0, −1), Q = 3 | holds | none |
| 4.1 pointwise inclusion | ℓ₁, ℓ₂, ℓ₃, dimension | T = 2 + 2 − 2 = 2 | strong inclusion needed | none |
| 4.1(c) | E[(X + t + Y − Z)²] | Q + 2t·E[X + Y − Z] + t²·P(Ω) | holds | none |
| 4.2 two lines | 1_(ℓ₁), 1_(ℓ₂) | c ≤ 1: all joins K²; c > 1: ℓ₁ on (0, min(1, c−1)), ℓ₂ on (max(1, c−1), c), meet 0 | const_1 | none |
| 4.2 one line twice | 1_ℓ | K² for c ≤ 0, ℓ for 0 < c ≤ 2, 0 for c > 2 | 2·1_ℓ | none |
| 4.2 equal means | 2tK + t²v ≥ 0 for every t | K = 0 when v > 0; v = 0 trivial | holds | none |
| 4.2 from base 7.2(c) | Q(x, y; x ∗ y) | 2(M_xx + M_yy + 2M_xy) − 2(M_xx + M_xy) − 2(M_yy + M_xy) = 0 | consistent | none |
| 4.3 inclusions alone | x = y = const_0, v > 0 | const_1: ⊤ at 1 but joins ⊥ on 0 < a < 1; const_(−1): ⊤ ≰ ⊥ at a = b = 0 | each alone fails | none |
| 4.3 left-continuity | X uniform, Y = −X, z_0 = ⊥ | x_a ⊓ y_(−a) = [X = a] null; z_0 = ⊥ < ⊤ | needed | none |
| 4.3(d) joins | f collapsing lines to ℓ₁ | f(ℓ₂ ⊔ ℓ₃) = K² ≠ ℓ₁; f((x ∗ y)_1) = K² of rank 1, (u ∗ v)_1 = ℓ₁ of rank 1/2 | needed | none |
| 5.1(a) flag | 𝔽₂², levels 1 < 4 | 1·2 + 3·1 = 5 = 1 + 4 | holds | none |
| 5.1(a) negative level | deg(K²) = 1, deg(ℓ) = 2 | −1 + 4 = 3 = 2 + 1 | holds | none |
| 5.1(b) f(⊤) = ⊤ needed | [0,1] into [0,2], const_1 | ID_(deg∘f) = 1; ∫_(a≤0) (1 − 2) diverges | needed | none |
| 5.1(c), (d) | const_c | ID(t·const_c) = tc·deg(⊤); ID(shift_e const_c) = (c + e)·deg(⊤) | holds | none |
| 5.2(b) agreement at ⊤ | const_(−1), v > 0; one-point lattice | 0 vs −1; both 0 | needed exactly when ⊤ ≠ ⊥ | none |
| 5.2(c) finitely many values | uniform X, deg_n = n on x_a, a < 1/n | deg_n → 0 pointwise, ID = 1 for every n | needed | none |
| 5.2 mixed moments | deg = val(S ⊓ ·) | ID = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) = M(1_S, x) (base §8.1(b)) | holds | none |
| 5.3(a) bijection | α = ∅; w with negative entries | α = ∅: one filtration and one X; for any w the integrands vanish outside [min X, max X] | holds for every w, as stated | none |
| 5.3(b) Lovász | α = {1,2}, χ = 1 on singletons, X = (2,0), (1,1), (−1,3) | ID = 2, 0, 4; Lovász at (−1,3): 3·(1 − 0) + (−1)·(0 − 1) = 4 | holds | none |
| 5.3 normalisation | χ ≡ 1 | Lovász 0, ID_0 = 0, ∫_(a>0) 1 diverges | needed | none |
| 5.3 distances | w = (1,2), X = (0,1), Y = (2,0) | 1·4 + 2·1 = 6 | holds | none |
| Lean 3.1 context | `hd : ∀ a b, dist a b = rankDist val a b` | the metric is tied to rd; `IsContinuousRankLattice` gives strict monotonicity | in scope | none |
| Lean junk values | Bochner integral of a non-integrable integrand | all integrands in the stated theorems are integrable under their hypotheses (1.2(c), 1.4(a), finite steps in 5.3) | no junk case | none |

## Unresolved

Nothing.

- The citation resolver's two leads (`IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le`, `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone`) are this roadmap's own declarations in `Suggested.lean`. Both are false positives.
- The overview is 549 words, a little above the guide of about 500. The four headline statements carry their full hypotheses, and I did not shorten them further.
- No text in the package, the reviews or the other roadmaps read here asked for anything outside this job.


Pull request: #7652 (roadmap/continuous-rank-lattices-and-filtrations-part-iv at ab9806e)
