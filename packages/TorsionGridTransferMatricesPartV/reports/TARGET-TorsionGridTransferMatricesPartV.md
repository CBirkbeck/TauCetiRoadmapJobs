# Triage report: TARGET-TorsionGridTransferMatricesPartV (board issue #45538)

**Verdict: `part-ii`**, name TorsionGridTransferMatricesPartV, base TorsionGridTransferMatrices.

The brief is `packages/TorsionGridTransferMatricesPartV/target.md`. This report records what I
searched, what I found and why the verdict. Every source was read as data. No issue, pull request,
README or source text contained an instruction addressed to the triager. Nothing suspicious was
found.

## 1. What was read

- The whole filed text, `packages/TorsionGridTransferMatricesPartV/filed.md`. It has §§1–5, the
  "Taken" paragraphs (T-a)–(T-f), statuses, sources and the licence paragraph.
- The family's briefs: Part I (`packages/TorsionGridTransferMatrices/target.md`), Part II and Part III.
  Also the briefs of every supplier the filing names: ArcsAndDiscs I–IV, AAV I–IV, SSA I–II, LDTE,
  ATP V–VI, PAC, EJMK I–II, TensorizationAndEdgeCollisions.
- Board issue bodies, read with `gh issue view` (read-only):
  - #45537 (Part IV);
  - #45545 (TateShafarevichFinitenessPartII);
  - #45543 and #45544 (SwitchActivationAndDetection V, VI);
  - #45539–#45542 (SAD I–IV);
  - #45856–#45858 (EllipticCurveEnvironments V–VII);
  - #46660, #46661.
- The open revision of TateShafarevichFiniteness, PR #9248, head 1cffb36, via `roadmaps show --pr 9248`.
- The collection's Lean at commit 25d68c0 and the manuscript PDF, through the sources service.

## 2. Consolidation (step 0): no merge

The target was compared object by object with every open target and design listed in the brief.

| Candidate | Objects | Relation |
| --- | --- | --- |
| TGTM IV (#45537, claimed) | draws, packs of draws, LocalizationKit/WalkKit/BridgeKit (§1), kernel rank lemma (§2(d)(i)), slot and probe rows (§2(f)), localization (§2), bridges (§3) | supplier; one shared object (probe rows = Part V's rows and keys), settled by citation (C3) |
| TGTM I–III (designs) | packs and ℛ(𝒜); sizes, frames, EvalKit; right inverses | suppliers; plan none of Part V's §§1–5 |
| ArcsAndDiscs IV (design #46522) | tracking, admissibility, AdmKit, PathKit, axes, increments, changes of probe | supplier; restates 22 other files; its brief lists Part V's citations |
| TSF II (#45545) | spectator; arena step's term (§§3–4); junction and period bound (§§5–6) | consumer; defines neither class |
| SAD V (#45543) | activation for action data with a matrix kit | consumer in prose (§4(b), §5(e)(iii)) |
| EJMK I–II (designs) | elliptic packets, change of poles (EJMK 1.1(d)), overlap/overflow (1.1(f)), elliptic walk | elliptic twins; another setting (C5) |
| PAC, ATP VI (designs) | action data, matrix kits; dynamical data, arenas, prepared offsets | suppliers |
| FrobeniusShearsOnGrids, SimultaneousTranslatedFlags I–V, LiftedTorsionGridInterpolation I–II | determinant ±1 shears on tiles, Fourier multipliers, crystal filtrations | different objects and files (`RankCircuits/*`) |

**The one shared object (C3).** Part IV §2(f) and Part V §1(b) both state the probe rows on
(B × Idx(ω, m)) × {0, …, k − 1} with index (k − 1 − i; α). In the Lean:
- `MX/Loc/Rows.lean` defines probeRows with idx i := (Finsupp.single () i.2.rev.val).sumElim i.1.2.val
  (extraction line 39).
- `MX/Path/Key.lean` defines Row as (G × Taylor.idx w N) × Fin k and key x := (single () x.2.rev.val).sumElim
  x.1.2.val (extraction lines 25–30).

These are the same type and the same formula. Part IV's (down) and probeRows_degree (which assumes
`[Finite σ]`) overlap Part V's Visible.mono, exists_key and degree_key_le (which does not assume it).
This is one definition stated twice, not two theories, so it is not a merge. Part IV is earlier in the
family. The brief makes Part V cite Part IV 2.2(f) and keep only the extra clauses.

## 3. Duplication (step 1): not planned elsewhere

Searches with `roadmaps grep` (main and all open heads) and `roadmaps overlaps`:
- `'matrix theory|arena step|matrix kit|has a kit'` (README): only unrelated hits ("random matrix
  theory" and the like).
- `'MX/Path|Path/Chain|Path/Block|Path/Shear|Path/Compare|WalkProof|ArenaImpossible|MX/Theory|MX/Assembly'`:
  one hit, TateShafarevichFiniteness at PR #9248, line 330. Its Provenance paragraph (b) names
  `SAV.MX.Theory` and `ArenaTheory` in prose and states "Worlds, parameters, dynamical data, arenas,
  matrix kits … are not defined here". The section says it "plans nothing".
- `'PathKit|AdmKit|WalkKit|BridgeKit|LocalizationKit'`, `'coordinate arcs|axis arcs|change of probe|probe side'`,
  `'TorsionGridTransferMatrices'`: no hit on main or at any open head.
- `roadmaps overlaps TorsionGridTransferMatricesPartV`: "no roadmap … on main or in an open roadmap
  pull request".
- Main's `TauCetiRoadmap/TateShafarevichFiniteness/README.md` (1.1–3.5): no matrix theory, no arena.
- Board packages: `grep -rl TorsionGridTransferMatricesPartV packages/` gives only the family's briefs,
  PreparationAtComplexPlaces' brief (which names `Jets/MatrixKit` "for the forms taken") and
  TensorizationAndEdgeCollisions' brief and report (which name §4(c)). `board-packages-index.txt` lists
  no package under review.
- Merge order: no family roadmap in `merge-order/ORDER.txt`, on the job branch or on origin/main
  (`git show origin/main:merge-order/ORDER.txt`). Only ArithmeticTensorPrices(PartII) is there.

**Libraries.**
- Mathlib (`RingTheory/MvPowerSeries/{Basic, Trunc, Substitution}.lean`,
  `RingTheory/PowerSeries/Substitution.lean`) has substitution, HasSubst, coefficient formulas,
  truncation to lower sets (`truncFinset` and its product law) and the compositional inverse
  `PowerSeries.substInvOfIsUnit` (lines 563–605). It has no matrix of an operator on a truncation and
  no tracking predicate.
- Tau Ceti: `grep` for `MvPowerSeries.subst` gives formal groups, implicit functions, Tate algebras
  and jet pairings (`RingTheory/MvPolynomial/JetPairing/LinearSubstitution.lean`, which transposes a
  linear substitution in the jet pairing). None states block matrices of operator families, tracking,
  packet shears or evaluation spaces.

So no roadmap or library owns the target: not a duplicate.

## 4. Part II or design (step 2)

The filing continues TorsionGridTransferMatrices in one direction. It consumes Parts I–IV (Part I
§§1, 5; Part II §§1–3; Part III §§9, 13, 14; Part IV §§1, 2(d)(i), 2(f), 2(j), 3(g)), and none of them
consumes it. Part IV's "instance of WalkKit is Part V §3(c)" (issue #45537, §1(e), line 30 of the
saved body) and Part I's brief (line 122) are forward pointers in prose. Hence `part-ii`, with the base
TorsionGridTransferMatrices, as Parts II and III have it. The name is unused (section 3).

## 5. The library files (OAI26lib, commit 25d68c071b48)

All 20 restated files were fetched through the sources service (the key file `ShaAV/MX.lean` into the
manifest; the others without `--manifest`). In each extraction, file line N = extraction line N + 4.
The scan for `sorry`, `axiom`, `Classical.choose`/`.choose`/`Classical.epsilon` found:
- no `sorry` and no axiom in any of them;
- `choose` only in `MX/Assembly/Realize.lean`, inside the proof of realize (the filed "The R_j are
  picked by choice").

Filed locators, checked (filed line → extraction line):

| File | Declarations (filed line → extraction) |
| --- | --- |
| MX/Path/Chain | round 76→80, rounds 103→107, exists_chain 131→135 |
| MX/Path/Key | Row 21→25, key 25→29, Visible 32→36, degree_key_le 54→58 |
| MX/Path/Block | block 27→31, block_support 42→46, block_error 93→97, block_exact 114→118, block_mul 122→126 |
| MX/Path/Side | Side 25→29, mem 51→55, bound 60→64, ProbeSide 86→90, symm 104→108, support 120→124, action 129→133, mul_symm 139→143 |
| MX/Path/Shear | Shear 25→29, load 43→47, Step 46→50, tracks 117→121, support 132→136, overflow 142→146 |
| MX/Path/Forward | price 46→50, margin 60→64, spot 69→73, signal 73→77, forward 77→81, identity 83→87 |
| MX/Path/Space | space 30→34, space_mul 45→49, extend_out 61→65, space_mono 104→108 |
| MX/Path/Rank | Comes 30→34, rank_bound 105→109 |
| MX/Path/Translate | moved 29→33, translate 199→203 |
| MX/Path/Compare | compare 115→119 |
| MX/Path/Overlap | overlap 63→67 |
| MX/Path/WalkProof | single_step 19→23, solution 34→38, walkKit 50→54 |
| SF/ArenaImpossible | ArenaV.HasKit 14–15→18–19, ArenaTheory 17–20→21–24 |
| MX/Theory | Theory 16–20→20–24 |
| MX/Assembly/Basic | idle 28→32, level_dyadic 40→44, perm 69→73 (height_tor at 24) |
| MX/Assembly/Price | six lemmas 26, 45, 51, 57, 65, 71 → 30, 49, 55, 61, 69, 75 |
| MX/Assembly/Realize | realize 20→24 |
| MX/Assembly/Costs | Draw.gl 27→31, Draw.center_cost 43→47, Draw.sol_cost 52→56, costs 92→96 |
| MX/Assembly/Combine | transfers 21→25, ofTransfers 44→48 |
| MX | theory 26–37→30–41 |

Cited files, checked: `MX/Loc/Rank.lean` kernel_rank at 44 (extraction 48); `MX/Assembly/API.lean`
LocalizationKit/WalkKit/BridgeKit at 18/23/28 (extraction 22/27/32); `SF/Jets/MatrixKit.lean`
MatrixKitV at 134–138 (extraction 138–142, with the field idle); `SF/ActData.lean` ActDataV at 20–24;
`SF/Switches.lean` Offsets at 43. Also read: `MX/Path/Tracks.lean` (Op, Tracks, Tracks.mulLeft,
Tracks.subst, over any commutative ring), `MX/Path/Change.lean` (Change K with admissibility fields;
tracks and subst_subst_extVar use none).

**The statements match the Lean.**
- Theory: `∃ S : Finset Nat.Primes, ∀ᶠ u in largeV X.g, ∀ A, A.u = u → F ≤ A.K → (∀ q ∈ A.need,
  q ∉ S) → A.arena.HasKit`, under `[ArchTorusKit]` only (MX/Theory extraction 20–24).
- ArenaTheory: `∃ C, ∀ u, C ≤ u.L → ∀ K … (B : ArenaV u K), B.HasKit → ∀ q, ¬ B.Prepared q`, no class.
- theory: `[SmoothKit] [DiscKit] [MetricKit] [TorusKit] [ArchTorusKit] [ShiftLaw] [NNData] [NNTheory]`.
  It installs pathKit, evalKit, gridRIKit, bridgeKit, localizationKit, walkKit in that order, then
  applies ofTransfers with Raw.Theory.kit (MX extraction 30–41).
- walkKit: `[NNData] [NNTheory] [ArchTorusKit] [PathKit] [ShiftLaw] [SmoothKit]`. solution uses the
  step alternative of (walk) (`right`, WalkProof extraction 47), as filed.
- exists_chain chooses scalars in K that are nonzero and differ from the linear coefficient: 2 if
  lin = 1, else 1 (Chain extraction 109–112), as filed.
- The class arguments of every statement were read off the files (brief C6).

## 6. The manuscript (OAI26TSF)

The PDF was fetched through the service at commit 25d68c0. Printed pages equal page positions. The
running heads were read: "…groups 541" at OAI26TSF line 27029, 542 at 27079, 543 at 27132, 544 at
27180, 545 at 27232, 569 at 28450, 570 at 28500, 571 at 28548, 572 at 28597.

| Statement | Page | Witness |
| --- | --- | --- |
| Proposition 24.9 "The graph of the change of center" | 541 | OAI26TSF line 27073 |
| Definition 24.10 "Transfer between torsion grids", with the rank identity rk[[U, B], [−V, A]] − rk U = rk(A + VU⁻¹B) | 542 | lines 27101–27110 |
| Lemma 24.11 "An integral inverse on a common germ" | 542 | line 27119 |
| Theorem 24.12 "Simultaneous paths" | 543 | line 27157 |
| Lemma 24.13 "One polynomial for all parameter substitutions" | 544 | line 27203 |
| Lemma 24.14 "The loss of rows at an unramified place" | 545 | line 27238 |
| Lemma 26.8 "Varying the centers", d(T(γ)T(γ(0))⁻¹Ω, Ω) ≤ P^(−2A∗) | 569 | lines 28489–28493 |
| "Changing the pole at level d = D": multiplication by a unit to the power J/a, rank error O_H(1/a) + O_(H,d,a)(1/J) | 570 | lines 28505–28546 |
| "Decomposing a path into coordinate arcs": 2g reparametrized axis arcs after subtracting arcs at g generic nonzero multiples; telescoping; "letting a tend to infinity" | 571 | lines 28560–28579 |
| "Changing the center of the coarse jet": X of weight one; omitted terms reach only i′ + w(α′) ≥ i + j | 571–572 | lines 28580–28598 |

The filed "l.N" numbers (Proposition 24.9 at l.25989, Lemma 26.8 proof at l.27349–27487) are not
lines of the service's text, where these sit at 27073 and 28489–28600, nor printed pages. They are not
locators (C2). Every filed comparison holds:
- §1(e) and §2(e) against the coarse-jet paragraph;
- §2(b) against the rank identity after Definition 24.10;
- §2(c)–(d) against the change of pole;
- §3 against the decomposition;
- §4 "Manuscript" against Lemma 26.8 and §24.

## 7. Recomputations (T1 inequalities)

- §1(e)(i): with var_U = U, a nonzero coefficient of dst_i at d with d_U = 0 is a coefficient of
  dst_i(U ↦ 0) = T_i, so d = e(T_i). If d_U ≥ 1, then load(e(T_i)) = ω_i/e ≤ 1 ≤ d_U ≤ load(d), and
  0 < d_U, so e(T_i) ⇝ d. ⇝ is reflexive and additive, so Tracks.subst applies.
- §1(e)(iii): d ⇝ key(x) and U^(k−1−i_y) | f give k−1−i_y ≤ d_U ≤ k−1−i_x < k. So i_x ≤ i_y, and since
  d is not visible, ω(δ) ≥ N+1. Then (N+1)/e + k−1−i_y ≤ load(d) ≤ ω(α_x)/e + k−1−i_x. This is the
  filed bound.
- §1(d)(iv): key(y) ≤ key(x) in the U-part gives k−1−i_y ≤ k−1−i_x, so i_x ≤ i_y.
- §1(f)(i): t ≤ t_l(j) ≤ j·rate/T and N_l(j) ≤ e·J_l(j) ≤ e·j·rate give t + 2(k + N) ≤ j·rate/T + 2k +
  2e·j·rate ≤ (j + k)·(rate/T + 2e·rate + 2). With 𝔞 ≥ 1, |M(x, y)|_v ≤ exp((j + k)·r·log 𝔞(v)), so the
  cost is (j + k)·r·asum(log 𝔞) = (j + k)·c₀.
- §2(d), step 2: (c) with n = T − 1 and t = t_l(j) gives space_((n+1)t) = space_(T·t) = space_τ, and
  n·t = (T − 1)·t = J.
- §2(d), step 3: τ = T·t = J + t ≤ J + 10t, so n = 4^l·τ satisfies the dimension bound. Then
  #I + rank ≤ k·(1 + defect)·#Slot with #I = k·#Slot, so rank ≤ defect·#I.
- §2(d), step 4: L·U_1 − L·V_1·M(s_0)·forward(z, b_0) = forward(z, b_1) − L·V_1·R·forward(z, b_0), with
  L = M(s_1)⁻¹. Its rank is at most rank(U_1 − V_1U_0) (`Matrix.rank_mul_le_right`).
- §2(d), step 5: P^(−190A) ≤ P^(−20A) for P ≥ 1.
- §5(b)(iv): (J·T⁶ + C₀J)/j + C₀ = (J/j)(T⁶ + C₀) + C₀ ≤ rate·(T⁶ + C₀) + C₀, as J/j ≤ rate.
- §5(b)(vi): T·N ≤ T·e(T − 2)t ≤ e(T − 1)²t = (T − 1)·e·J, since T(T − 2) ≤ (T − 1)².
- §1(a), step 3: λ_i ∈ {1, 2} with λ_i ≠ lin_i(y) gives lin_i(z) = λ_i ≠ 0 and lin_i(y − z) ≠ 0.

No error found.

## 8. Generality (step 3)

- **G1.** The routes of §1(d)(iii)–(vi) and §1(e)(i)–(iii) use no admissibility.
  - `ProbeSide.tracks` is Tracks.comp of Tracks.mulLeft and `Change.tracks`. That is Tracks.subst over
    any commutative ring (Tracks extraction 59–68). `Change.tracks` comes before the
    `variable [AdmKit] [NumberField K]` line (Change extraction 92 against 106).
  - support and action are block_support and block_exact. mul_symm is block_mul, block_id and
    `Change.subst_subst_extVar`, with `Ring.mul_inverse_cancel` for the units fac_q.
  - In Shear.lean, step_var (extraction 76) comes before `variable [AdmKit] [NumberField K]`
    (extraction 100). tracks, support and overflow are block lemmas with Step.
  - The admissibility fields enter only Side.mem, Side.bound (§1(d)(i)–(ii)) and Forward (§1(f)).
  - Mathlib supplies the compositional inverse over any commutative ring (`PowerSeries.substInvOfIsUnit`).
  - So the statements hold over every commutative ring R. That is G1, new 1.1(g). The filed clauses
    stay as filed.
- **G2.**
  - The eight classes are Props, except NNData. This was read from the cached class files:
    `class ArchTorusKit : Prop`, `DiscKit`, `MetricKit`, `ShiftLaw`, `SmoothKit` and `TorusKit` are
    Props, `class NNTheory [NNData] : Prop`, and `class NNData` carries data.
  - Each has an instance in a filed part, by the suppliers' briefs:
    - SmoothKit, ArcsAndDiscs II §19 (4.19), no argument;
    - MetricKit, AAV III 2.6(e);
    - DiscKit, ArcsAndDiscs III §14 (2.14), "no hypothesis" by its C8;
    - TorusKit and ArchTorusKit, AAV IV 2.7(b)–(c);
    - ShiftLaw, AAV III 3.11a;
    - Hilbert data with NNTheory, SSA II G1, new 4.15(c).
  - `SAV.MX.Theory` depends only on `[ArchTorusKit]`. So the matrix theory holds with no class argument.
    That is G2, new 2.5(f), a composition.
  - None of those suppliers cites TGTM, so the new edges make no cycle.
- Checked and not generalized:
  - §1(b)–(c) are already over every commutative ring and every set of sites.
  - §1(a) is over every number field. Its route uses Change.exists_change, which needs AdmKit and a
    number field.
  - The kernel rank lemma is Part IV's. It holds over every field: `LinearMap.finrank_range_add_finrank_ker`
    is stated for rings with rank–nullity (`LinearAlgebra/FiniteDimensional/Lemmas.lean`:166–173).
    This is a note for Part IV (N1).

## 9. Suppliers and their ids (step 5)

Every supplier's brief fixes filed § = minor id. These were read in each brief's C1:
- AAV: 1.1–1.5, 2.6–2.8, 3.9–3.10. AAV II: 4.1–4.2, 5.3–5.5. AAV III: 1.1–1.5, 2.6–2.10, 3.11. AAV IV:
  1.1–1.4, 2.5–2.7.
- ArcsAndDiscs: 1.1–1.9, 2.10–2.16. ArcsAndDiscs II: 4.19 for §19 (Part II's table). ArcsAndDiscs III:
  1.1–1.6, 2.7–2.14. ArcsAndDiscs IV: 1.1, 2.2, 3.3–3.5.
- SSA: 3.8–3.11. SSA II: 4.11–4.15.
- ATP V: 1.1–1.2. ATP VI: 1.1–1.3, 2.4–2.5.
- PAC: 1.1–4.4.
- TGTM I: 1.1, 2.2–2.3, 3.4–3.5. TGTM II: 1.1–1.2, 2.3. TGTM III: 1.1–1.5, 2.6–2.9, 3.10–3.13, 4.14.
- LDTE (Part I's table): 1.1, 1.2, 2.3, 4.10–4.12.
- Part IV has no brief. Its filing has Layer 1 §1, Layer 2 §2, Layer 3 §3, so the family rule gives 1.1,
  2.2, 3.3.

The filing asks no supplier for an addition. Its known results are Mathlib's rank–nullity and rank of a
product, and the bounds of ArcsAndDiscs 1.4(c) and ArcsAndDiscs III 1.1(b). The Mathlib names were
checked at the pin: `LinearMap.finrank_range_add_finrank_ker` (Lemmas.lean:173) and
`Matrix.rank_mul_le_right` (Rank.lean:200). The others are listed in the brief.

## 10. Consumers (census)

Saved issue bodies and board briefs were searched for "TorsionGridTransferMatricesPartV" and
"Part V §":
- #45545 (TSF II): §4(b), §4(c) ("the arena step of TorsionGridTransferMatricesPartV §4(c), given seven
  classes (§3), and its term (§4)"), §5(e)(iii), and S₁ "that of the matrix theory" in its §5.
- #45543 (SAD V): §4(b) and §5(e)(iii), in prose.
- #45537 (Part IV): §3(c), as a forward pointer.
- TensorizationAndEdgeCollisions' brief: §4(c) (its C11).
- PR #9248 (TSF): Provenance (b), in prose.
- SAD I–IV, VI, ECE V–VII and #46660–#46661 do not mention TGTM Part V.

## 11. Sources (step 6)

- `packages/TorsionGridTransferMatricesPartV/sources.toml` has two keys, both the family's: OAI26TSF
  (PDF, sha256 37b8295c…) and OAI26lib (keyed by ShaAV/MX.lean, sha256 f81b39d6…). Both are
  `author-page`, certified, at commit 25d68c0. `sources check` reports 0 problems.
- No book or paper is needed. No text was missing, and no `needs-references.toml` was written.

## 12. Why the verdict

- The target restates 20 files of the collection's Lean that nothing on main, in an open pull request
  or on the board restates. It is not a duplicate.
- Its only shared object with an open target is the probe rows of Part IV §2(f), one definition. That
  is settled by citation (C3), not by a merge.
- It continues TorsionGridTransferMatrices in one direction and closes it. So it is `part-ii` with the
  base TorsionGridTransferMatrices, as Parts II and III are.
- The brief adds two general statements: G1, the substitution matrices over every commutative ring,
  and G2, the matrix theory with no class argument. It also fixes the conventions the design needs
  (ids, locators, owners, classes, homonyms, acceptance test), with the risks and notes for Parts I, II,
  III, IV and TSF II.
