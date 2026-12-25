# TARGET-AbelianTorsorPointsPartIII — triage report

**Verdict: `part-ii`**, name AbelianTorsorPointsPartIII, base AbelianTorsorPoints. The brief is
`packages/AbelianTorsorPointsPartIII/target.md`. This report says what I searched, what I found,
what I checked in the filed text, and why the verdict.

## 1. Why this verdict

- **Part of a six-part family, built on Parts I and II.** Filed §17 uses AbelianTorsorPoints Part
  II §2 (slope_h of a series) and §6(a)–(c), (e) (jets of forms at a point). I read both in the Part
  II issue text (#45386): §6(a) defines jet(z, k, L, f) exactly as §17 uses it, and §6(e) is the
  slope criterion for transversality under SmoothKit. The filed preamble closes BertiniTheory by
  Part I §16(b) (#45385: "The certificate and the instance of the Bertini class", Polar/Proof.lean
  instBertiniTheory).
- **No edge runs back.** Parts I, II, IV and VI name Part III only in the family's list of parts
  (prose). I grepped the five sibling issues for "Part III §": Part IV's only hit is "SSA Part III,
  conventions (iv)" (SmallSections), Part VI has none, and Parts I–II have none. Part V cites this
  part (§4 below). So the supply runs I, II → III → V.
- **Not a merge.** The one shared statement with an open design is diff_bound (§2 below), a
  single statement inside a different theory. The brief resolves it by ownership (C4), as the
  AmbientAbelianVarietiesPartV triage resolved its 3.8a conflict.
- **Not a duplicate.** Nothing on main, in the open roadmap pull requests or in the pinned
  libraries owns the objects (§3).

## 2. Consolidation: open targets and designs compared by object

I read the board's list and opened the triage files of every design of the family, and the issue
texts (read-only, `gh issue view`) of the targets without files: #45363, #45385, #45386, #45388,
#45389, #45390.

- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (DESIGN #43397). Its triage restates
  Seed/Auxiliary/Pads, Seed/Ram/* and "Seed/Trap/*", and its final target 2 is "A bound on local
  differents by separation (2.6, consequence, T2; Seed/Trap/Different.lean, diff_bound, with
  Trap/{Frame, Continue, Transfer})". That is filed §13 here. Its Risks say the consequence is T2
  because "Its transfer step (1c) is a compactness argument over all worlds, and the filing does not
  write it out. It rests on Trap/Approx.lean (approx_zero), located only." This filing writes that
  step (§11(a), the ultrapower argument) and the chain §§10–13 at T1. Decision (C4): this part owns
  2.10–2.13.
  - **Note for that design's author.** Drop the consequence of 2.6 (final target 2 of the triage).
    That also drops the supplier edges its triage lists "for §6's consequence only"
    (AmbientAbelianVarieties 2.6(a)–(b), 2.7(c); AmbientAbelianVarietiesPartII 5.4(b);
    AmbientAbelianVarietiesPartIII 1.1, 1.3–1.4, 2.6(b), (c), (e), 2.7(a)–(b)). A prose sentence
    naming AbelianTorsorPointsPartIII 2.13 is fine; a Needs line is not, since that roadmap comes
    first. If you keep the statement, this part will cite it and supply its route (fallback of C4).
- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (target #45363, claimed). I read §§1, 2, 7–10,
  14, 17, 18 of its issue text. It owns sec, geo, meter, fee, SmallSec (§1), translation by torsion
  (§2(a)), the Chinese remainder step (§7(c)), descent by traces (§8(b)), the two spanning interfaces
  (§9: PlainAPI has budget C·d and no twist; API is about tubes) and the class of uniform bounds (§10,
  instance §18). The logarithmic spanning on a twist (1.1(1), 1.9 here) is not there. Its §14
  "Avoidance and probes" (Seed/Volume/Probe.lean) is a different notion of probe: a homonym (C9).
- **EllipticCurveTorsorPointsPartIV** (DESIGN #43350): its §§13–17 restate the elliptic auxiliary
  point (ShaFiniteness/Seed/Auxiliary.lean, Blocks, Roots, Template, Local, Proof). Another object
  (the theta model of an elliptic curve over ℚ) and other statements. A Compare line for 3.21.
- **AbelianTorsorPoints I, II, IV, V, VI** (#45385, #45386, #45388–#45390): scopes read. I: packets
  and the Bertini instance. II: marking a prime, jets, the lifting class, inner patch, majority kit.
  IV: the index class and spanning with tube conditions. V: the approximation theorem (consumer).
  VI: arenas and the stage. No shared object beyond the citations above.
- **AmbientAbelianVarieties I–V, ArcsAndDiscs I–III, SmallSections I–II, LocalDifferents I–II,
  EllipticCurveTorsorPoints I–III, V**: suppliers or unrelated; none restates a Seed/Small, Seed/Trap
  (other than SAV III above) or Seed/Auxiliary/{PrepField, Interface, Main} file. I grepped every
  target.md, filed.md and report on the board for "Seed/Trap", "Trap/<file>", "Seed/Small",
  "Seed/Auxiliary", "PrepField", "FourthPower", "MixedFormula", "MixedLine". The hits were SAV III
  (above), ECTP IV (the elliptic Seed/Auxiliary, above) and unrelated review reports of
  ImaginaryQuadraticClassNumber.
- Every other open target and design (IndexBounds, SlotBundles, OptimizationAlongIncreasingPaths,
  InternalWeakCurves, RestrictionTo…, Extraction…, InterpolationAtRetainedPlaces, ObstructionToMixing,
  GlobalAndLocalRegisters, Hyperfinite…, Resolution…, the blocked families): different subjects by
  their statements.

## 3. Duplication search

- `roadmaps grep` (main and every open roadmap pull request, README and Suggested.lean), each with
  no relevant hit:
  - "origin of small height", "small sections for a seed", "Taylor cover|TaylorCover",
    "robust Bertini|Robust\(", "Segre array": no match anywhere.
  - "mixed multiplier": only WidthsOfFunctionClasses (Fourier multipliers).
  - "auxiliary point", "fourth-power|fourth power lemma", "four squares": unrelated (Gauss sums,
    fusion categories, quaternion norms, the auxiliary points of other theories).
  - "approximate zero": MathematicalStatisticsAsymptotic, IntervalArithmetic (Banach spaces),
    CiFieldsAndArtinsConjecture 1.1 (Greenberg's approximation over complete discretely valued
    fields: another statement; 2.11(a) here is uniform over a family of absolute values on an
    algebraically closed field).
  - "AbelianTorsorPoints": no match on main or in any open pull request (no citation yet).
- The addition (A1). I read AbelianSchemesAndArithmeticModuli A1.4, A1.5 and A2.3 on main. A1.5
  states the cube, [n]*L ≅ L^(n(n+1)/2) ⊗ ([−1]*L)^(n(n−1)/2) and the sum–difference case; A2.3 the
  Mumford bundle and its additivity in each variable. Searches "theorem of the cube", "\[m_?i\]\^?\*",
  "m_i ?b_i", "Σ.?m_i.?²", "(x + y)*L ⊗ (x − y)" over main and the open heads: the mixed statement is
  nowhere. The board's triages cite A1.5 (AmbientAbelianVarietiesPartII, PartIII) but none adds the
  mixed multipliers. So it is an addition, split cited/added in the brief's table.
- Pinned libraries. Mathlib: `Nat.sum_four_squares` (NumberTheory/SumFourSquares.lean, namespace
  Nat) found; `NormedField.exists_lt_norm_lt` found. Tau Ceti: `PadicComplex.denselyNormedField`
  (NumberTheory/Padics/Complex/Basic.lean) and `NormedField.exists_lt_norm_lt_of_isAlgClosed`
  (Analysis/Normed/Field/Basic.lean) found. Neither library has ambient abelian varieties, worlds,
  pads, twists by Aut(ℂ/F), small sections or the kits (the family's triages record the same).

## 4. Consumer census

- **AbelianTorsorPointsPartV** (#45389), by filed number: "Small sections for a seed (Part III §1;
  term Part III §9, Seed/Small/Proof.lean:14 …; MetricKit)"; "Traps (Part III §19(b); instance Part
  III §19(c), Seed/Trap/Main.lean:8; NNData, NNTheory, MetricKit, DiscKit, SmoothKit, BertiniTheory,
  small sections for a seed)"; "The class of an origin of small height (Part III §21(a); instance
  Part III §21(b), Seed/Auxiliary/Main.lean:110 …)"; "(11) The origin of Lemma 2.13 … is the class of
  an origin of small height of Part III §21(a) (§10(b))"; and "Part III §§4, 9, 21" for the
  place-data instance. Its "Part III §11(e) (PadIso)" and "Part III §14(c)" are
  EllipticCurveTorsorPoints Part III and ArcsAndDiscs Part III (checked in context), not this part.
  - **Note for its triage:** its table says "Every chain ends at a term with no class argument". G1
    here states exactly those closed forms (1.9(b), 2.19(d), 3.21(c)); cite them. G2 (3.21(d)) drops
    Simple if it ever needs that.
- No other consumer anywhere (§3).

## 5. Checks of the filed text

### 5.1 Locators (OAI26lib at commit 25d68c0)

I fetched all 24 restated files and 6 located files through the sources service (scratch manifest;
the package manifest keeps one OAI26lib key). In each extraction, file line = extraction line − 4.
Every filed range starts at, and every named line is, the declaration it names:

| Filed | Declaration (file line) |
| --- | --- |
| §1 API.lean:12–30 | class Theory (12): fields small_span, mixed_local |
| §2 FourthPower.lean:15–71 | fourthPower (15) |
| §3 Ordinary.lean:24–77 | T (24, private), ordinary (65) |
| §4 Descent.lean:24–89 | descend (64) [MetricKit] [X.Standard] [X.Algebraic] |
| §§5–7 MixedFormula.lean | Shape (13), Shape.exists (17), m (29), m_le (31), t (39), factor (43), ratio_mixed (45), frame (58), raw (62), raw_act (67), frame_norm (74), raw_norm (83), raw_upper (91), raw_lower (100) |
| §6 MixedLine.lean:21–60 | frame_mem (28, private), raw_mem (39) |
| §8 Mixed.lean:21–82 | mixed_local (21) [MetricKit] |
| §9 Proof.lean:14–27 | theorem theory [MetricKit] : Theory (14) — a theorem, as filed |
| §10 Frame.lean, Graph.lean | frame (36) … frame_transfer (83); Represents (23), Graph (27), graph_equations (94) |
| §11 Approx.lean, Continue.lean | approx_zero (233); Respects (30), continue_graph (82) |
| §12 Transfer.lean | Carries (33), transfer (90) |
| §13 Different.lean | probe (54), Distinguish (58), diff_bound (102) |
| §14 Sharp.lean | Step (45), TaylorCover (53), Clear (66), Separates (71), Wide (76), Robust (83), sharp (121), perturb (148) |
| §15 Segre.lean | Segre (30), wedge (48), value (77) |
| §16 Prepared.lean | centered (32), Comparable (37), Sep (45), Prepared (49), PreparedExists (59), of_prepared (119) |
| §17 Construction.lean, Tests.lean | TestsExist (33); tests (266) |
| §18 Construction.lean | prepare (165) [SeedSmall.Theory] [BertiniTheory], MetricKit as a section variable |
| §19 API.lean, Main.lean | Target (15), Theory (28); the instance (8) |
| §20 PrepField.lean | prepField (24) |
| §21 Interface.lean, Main.lean | Theory (15); small_span (31, private), cut (53, private), the instance (110) |
| located | Polar/Proof.lean instBertiniTheory (61) [SmoothKit]; Twist/Bounds.lean Twist.split (52) [TorusKit]; Line/ShiftProof.lean shift_unit (22); Line/ShiftMetric.lean Stable.shift_act (29, X Standard only), shift_norm (63, under MetricKit); ShaFiniteness/Pad/Global.lean pads (122); RankCircuits/Place/Complete.lean placeAPI (84) |

Witnesses (extraction lines): OAI26lib (Seed/Small/API.lean) line 16 (class Theory); the scratch
extractions of Trap/Main.lean line 12, Auxiliary/Main.lean line 114, Auxiliary/Interface.lean line
19, Trap/Different.lean line 106.

- **Class arguments**, all as filed: Tests.lean has NNData (section variable) and MetricKit with
  the instance's [NNTheory] [SmoothKit] [DiscKit]; Trap/Main.lean's instance takes [NNData]
  [NNTheory] [MetricKit] [DiscKit] [SmoothKit] [BertiniTheory] [SeedSmall.Theory]; Auxiliary/Main.lean's
  takes [MetricKit] [TorusKit] [SeedSmall.Theory] [Trap.Theory] [NNData] [Volume.Theory].
- **No `sorry`** in any of the 30 files (`grep -w sorry`).
- **Simple unused (G2).** Auxiliary/Interface.lean's class asks [X.Standard] [X.Simple]
  [X.Algebraic]. In Auxiliary/Main.lean the instance binds them anonymously (`origin X _ _ _ F _ d
  S`), the word "simple" occurs nowhere in the file (case-insensitive), and small_span and cut take
  X Standard and Algebraic only.
- **The shift law (C5).** MixedFormula.lean imports Line/ShiftMetric and its section variables are
  [X.Standard], then [X.Algebraic] [MetricKit]; no declaration takes ShiftLaw. So the filed Remark
  of §6 is right, and §7(a)'s "§11(c)(3)" is law (3) under MetricKit (ShiftMetric.lean shift_norm),
  that is AmbientAbelianVarietiesPartIII 3.11(d).

### 5.2 Routes recomputed by hand

- §2: B ≤ C log 2 ≤ C log(i + 2) also for B < 0; for i = m + 4k, 2(k + 2) ≤ m + 4k + 2 since k ≥ 1;
  step (ii) uses (i) with V_k·V_1 ⊆ V_(k+1). Correct.
- §3: T_(i+j)(fg) = T_i(f)T_j(g); fee_(1,4i)(T_i f)(x) = fee_(1,i)(f)(2x) by SmallSections Part IV
  §1(d) at n = 2. Correct.
- §5: (n + 1)(1 − n) + n² − 2 = −1 and (n + 1)(n − 1) − n² = −1 (the exponents of §6(a)). Correct.
- §8: |a|_p ≥ 1/a for a positive integer; |z|_w = |a|·size(y)/size(ny) at peaks. Correct.
- §9: n² + 2 ≤ n³ for n ≥ 2, so C₀ log(n² + 2) ≤ 3C₀(1 + log n), and the constant of 1.1(1) is 3C₀.
- §16: probe(c − u) ≤ s⁴/s = s³ = δ and probe(c − v) > s³, using Sep with fee(f_j)(u) = 0 at the zero
  u. Correct.
- §18: r ≤ B⁻² gives r^(1/2) ≤ B⁻¹ and r⁸ ≤ r^(1/2); (n² + 2)^(C_B) ≤ n^(3C_B) < n^(3C_B + 1). Correct.
- §20: (1 + a log m)² ≤ max(1, a)²ℓ²; Σ_q r log q ≤ B + B log m = Bℓ. Correct.
- §21: 1 + 2 log m ≤ 2ℓ²; B₃(2B₃ + B₃^8 + 4) ≤ B₃^20 for B₃ ≥ 100; log p ≥ 20 log B₃ ≥ 60C₂;
  1 + log[L : ℚ] ≤ (C/100)^(1/2)ℓ. The averaging step needs no sign of the heights. Correct.
- §11(a): the ultrapower argument holds as written: c(L) lies in the units of the valuation ring
  (a ≠ 0 has c(a)⁻¹ = c(a⁻¹) bounded); a maximal trivially valued subfield E is algebraically closed;
  an x at distance 1 from E would make E(x) trivially valued.
- (A1) checked (C6 of the brief): with f_i = [m_i] + b_i,
  f_i*L ≅ [m_i]*L ⊗ π*b_i*L ⊗ (id, b_i)*Λ(L)^(m_i). The L-exponents are (n² + Σm_i)/2 against
  (n² + n)/2, so they agree under Σm_i = n or, for symmetric L, through the total n². The quotient
  in general is (id, c)*Λ(L) ⊗ (L ⊗ [−1]*L⁻¹)^((Σm_i − n)/2), and Σm_i ≡ Σm_i² = n² ≡ n mod 2. The
  case behind §6(d): multipliers −m_j, Σ(−m_j)(m_jc − (t_n)_j nc) = −n²c + n²c = 0, with f = [n].
  That case needs L symmetric (Σ(−m_j) ≠ n in general), which O(1) is for X standard.
- Not recomputed: the inequalities inside §14 (the minor and perturbation bounds) and §15(a). They
  are elementary and T1 as filed; the design should check them line by line.

### 5.3 Supplier citations

I read each cited id in the supplier's triage (or the issue text, for targets without one):
- AmbientAbelianVarieties 1.4(b) is the base-point lemma ("V ⊆ forms_d without common zero gives
  V·forms_n = forms_(d+n) for large n"), as §3 needs; 2.7 has the equations over a field of definition,
  as §10(d) needs.
- AmbientAbelianVarietiesPartIII 3.11(e) ("The unit property, no class") and 3.11a (ShiftLaw holds,
  status that of 2.6(e)); 2.6(e) "stays T2" in that triage (R3).
- AmbientAbelianVarietiesPartIV 2.7(b), 2.7(e) (T1 given its (A4)).
- ArcsAndDiscs I 1.3(b) density of values, 1.4(c) Cauchy, 1.8(d) tails, 3.17 ("For every slack c
  there is an integer a > 0 with |a|_w·c(w) ≤ 1 at every finite world", as §8 needs); ArcsAndDiscs II
  §19 = 4.19 (Layer 4 is 4.16–4.20); ArcsAndDiscs III §14 = 2.14, instance 2.14(c).
- SmallSections I 4.12(b) is its own instance of BertiniTheory by a classical route with no class
  argument; AbelianTorsorPoints Part I §16(b) plans the Lean's (R4). SmallSections I 3.11(c) closes
  CI.Theory. SmallSections II 4.15(b), (c).
- SmallSections III 1.2(b), (d), 2.5(b), 2.6, 3.7(c), 3.9(b) state what §§13, 20, 21 use.
- SmallSections IV (issue) §§1(d), (e), (h), 2(a), 7(a), (c), 8(b), 10(c), (d), 18 state what
  §§3, 4, 21 use.
- LocalDifferentsThroughEmbeddings 3.8(g) is that triage's G1, the class of place data as a T1
  theorem; ECTP IV's triage (its C4) uses it the same way. LocalDifferentsThroughEmbeddingsPartII
  1.3 closes the laws.
- TateShafarevichFiniteness (main): sections 1.1–3.5, no §4(a); the AmbientAbelianVarietiesPartV
  triage's C2 found and fixed the same error.

### 5.4 The manuscript (OAI26TSF)

Printed page = page position (running heads checked: "22 Finiteness of Tate–Shafarevich groups"
at OAI26TSF line 1045, "… 23" line 1096, "24 …" line 1148, "28 …" line 1344, "… 29" line 1394,
"30 …" line 1444, "… 31" line 1498).
- §2.3 heading, OAI26TSF line 1101 (p. 23); the multipliers n = W²(B₀² + a), lines 1108–1119 (p. 23);
  Lemma 2.11, line 1120 (p. 23); the cube step of its proof, lines 1129–1134; Raynaud and Mumford,
  lines 1140–1146 (pp. 23–24).
- §2.4 heading, line 1373 (p. 28); the prime by Chebotarev, line 1377; Lemma 2.13, lines 1381–1384
  (p. 28), with ĥ(u − t) ≪ (log n)/n² and log[H₀ : ℚ] + δ(H₀) ≪ log n; translated theta divisors,
  lines 1389–1397 (p. 29); the fixed odd prime ℓ₀, line 1453 (p. 30); the Jacobian and the different,
  lines 1502–1536 (p. 31).
- So the Lean's bounds in §21 (C(1 + log m)² for m²·height(u) and adelicCost L) are weaker by a
  factor 1 + log m than Lemma 2.13's; filed difference (iii) says so, and the brief asks the closing
  record to say it plainly.

## 6. Sources

`sources.toml`: OAI26lib (key file Seed/Small/API.lean) and OAI26TSF, both author-page, certified,
the family's keys. `sources check`: 0 problems. No missing text, so no `needs-references.toml` was
written. The 29 further OAI26lib files went into a scratch manifest only.

## 7. Untrusted text

The filed text and the sibling issues were read as data. I found no passage asking for an action
outside the job.
