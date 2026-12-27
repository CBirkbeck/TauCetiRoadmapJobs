# Triage report: TARGET-PresentationsOfRampStatesPartIII (board issue #47658)

**Verdict: `part-ii`**, Name PresentationsOfRampStatesPartIII, Base PresentationsOfRampStates. The brief is
`packages/PresentationsOfRampStatesPartIII/target.md`; the manifest is `sources.toml` (two keys, both
certified); no `needs-references.toml` is written.

## 1. What was read

- The whole filed text (`filed.md`): §§1–12 with the Notation, the status paragraph and the sources
  paragraph.
- The family's earlier briefs on the board: `packages/PresentationsOfRampStates/target.md` (verdict
  `design`, ids 1.1–1.5 / 2.6–2.9, §10 → Relation) and `packages/PresentationsOfRampStatesPartII/target.md`
  (verdict `part-ii`, ids 1.1–1.4 / 2.5–2.10, §11 → Relation). Both list this target as their consumer,
  at exactly the filed ids it cites, and expect `part-ii` here.
- Every supplier's current text, from the board's main (fetched read-only) or the content checkout:
  - designs: HyperfiniteLengthCategories, its Parts II and VI (`design/README.md`);
  - packages: RestrictionToSynchronizedIntervals, its Part II, RestrictionSpacesOfStations, its Part
    II, EllipticCurveEnvironments, LocalDifferentsThroughEmbeddings (`README.md`);
  - triage briefs and filed texts: SimultaneousTranslatedFlags I, II, III, V, SmoothedRampStates II,
    III, SimultaneousVerticalRestriction, IndexBoundsOnSubquotientsPartII,
    EllipticCurveEnvironmentsPartVI, FrobeniusShearsOnGrids.
- The ten restated library files and Place/Complete, through the sources service (section 4).
- The manuscript M1 (OAI26BSD), for the items of filed §12 (section 5).

## 2. Consolidation and duplication

**Open targets and designs.** I compared the target with every open target and design of the board
list by object.
- Board issue search (open issues, body): each of "Dynamo/Reach", "Hearth/Play", "Hearth/Tag",
  "Carillon/Unison", "Harp/Fare", "Harp/Shield", "Dynamo", "Tr_p", "subharmonic for", "Profiled",
  "unison", "starting point with profile", "note matrices" finds only #47658. "reachability with a
  cap" and "proximal steps" find #47658 and the two family designs #48080, #48088, whose briefs
  mention this part as a consumer. "permitted" also finds SmoothedRampStatesPartVI (#47626: "permitted
  next updates" of histories in a binary forest, an unrelated notion) and GaugeChangeByExchangePartIII
  (#47618: "local matrices that are permitted", unrelated). "PresentationsOfRampStatesPartIII" finds
  only #47658: no open target cites this part.
- No other target restates Hearth/Fuel either; SmoothedRampStatesPartIII restates it (its §3), and
  this part cites it there.
- The SimultaneousTranslatedFlags family: Parts II (2.10(f), noteMat is Full) and III (1.2, 1.3,
  stamps and the clearing of a spectrum) are suppliers. The filed texts and briefs of Parts IV and VI
  on the board's main contain neither "noteMat", "note matri", "matrices of notes", "lines of notes"
  nor a Harp/Fare, Harp/Shield or price_note locator. Nothing in that family bounds the price of a
  note matrix.
- No merge: the earlier parts are separate roadmaps of the same family, and no other filing plans
  reachability, tags, permits, prices of note matrices or the profile laws.

**Roadmaps on main and at the open heads** (`roadmaps grep -i --fixed`, one phrase per call):
- "note matrix", "noteMat", "proximal step", "burn range", "clears play", "expected hitting time",
  "Hearth/", "Carillon/", "PresentationsOfRampStates": no match.
- "Dynamo/": only RestrictionToSynchronizedIntervals (Dynamo/Weights, the weights on Pin).
- "Harp/": 107 case-insensitive hits, all "sharp/", "CharP/" and the like; none contains "Harp/"
  with a capital H.
- "reachable with", "with a cap", "certified for": unrelated uses (winding numbers, capacities, Khovanov
  caps, certified computation).
- "subharmonic" (over 2000 hits, complex analysis), "maximum principle", "discrete maximum
  principle": FiniteDifferenceStabilityAndMethodOfLines §1.4 (five-point Laplacian, main),
  CotangentLaplacianOfPlanarTriangulations (excluded there); ElectricalNetworksAndRandomWalks §1.2
  (main, heading "The maximum principle and the Dirichlet problem", the filed comparison).
- "with defect", "averaging step": unrelated (blocks with defect, other averaging steps).
- "best point", "stable update": RestrictionToSynchronizedIntervals Layer 0 and 2.5 (suppliers).
- "unit line": trivial line bundles in ArakelovGeometryAndAbelianHeights,
  GeometryOfNumbersAndQuadraticArithmetic, KTheoryFiniteLocalFields (homonym; C4 of the brief).
- "integral at p", "IntegralAt": RestrictionSpacesOfStationsPartII §1.2(b) and its use in Part III
  of that roadmap; other roadmaps in unrelated senses.
- "permit": over 200 hits, all the ordinary verb.

**Pinned libraries.**
- Tau Ceti: "subharmonic" occurs in the Markov-chain files (MeanHittingTime/LinearSystem, Kernel/Matrix/
  Transition) and in complex and Riemannian geometry; "maximum principle" also in StableReduction
  (a weighted maximum principle for multiplicities). `ProbabilityTheory.Kernel.nonpos_of_forall_le_sum_measureReal_mul`
  is at Probability/Kernel/Matrix/Transition.lean, file line 207, exactly as filed. Nothing has caps,
  additive defects or certificates.
- Mathlib: no abstract reachability or maximum principle along weighted steps.

So nothing owns the target: not `duplicate`.

## 3. Why `part-ii`, and the ids

- The filing calls itself Part III and uses both earlier parts by filed id (Part I §§1, 3, 3(a), (b), (f),
  5, 6(a)–(c), 7(a), (b), 8(a), (b1), (b2), (c), (d), 9(a), (c), 10; Part II §§3(a), 6–9, 6(5), 6(b), 7,
  Definition (9), 7(b), 8, Definitions (1)–(3), 8(a), 9(a), (d), 11(6), (7)). It continues the family's
  second matter (losses → programs of proximal steps) and applies the base's identity on reachable
  points. Base = Part I's name, the family convention.
- The name PresentationsOfRampStatesPartIII is used by no roadmap on main or at an open head and by
  no other board package.
- Ids: the filed layer split (1: §§1–3, 2: §4, 3: §§5–7, 4: §§8–9, 5: §§10–11) gives 1.1–1.3, 2.4,
  3.5–3.7, 4.8–4.9, 5.10–5.11; §12 becomes Relation (1)–(7). Layer 0 = 0.13, 0.14 for G1, G2 (numbers
  after the last filed section, as Part II's 0.12–0.14). Dependencies were read from the routes: Layer 1
  is used by no later layer, 5.10 needs only suppliers, 4.8 needs 2.4, 3.5, 3.7, and 5.11 needs 4.8,
  5.10. The filed order respects them.

## 4. The collection's Lean files (OAI26lib, commit 25d68c0)

Fetched through the sources service (licence class author-page, authors OpenAI). A small declaration
lister (extraction label minus 4 = file line) listed every declaration and flagged sorry, admit,
native_decide and axiom: none in any of the eleven files.

| File | Filed locators | Result |
| --- | --- | --- |
| Harp/Fare | :19–:91 (15 names) | all at the named lines (play_clear 19, pitchRange 35, pitchRange_cost 38, tax 49, fare 52, Billed 57 … Shielded.mul 91) |
| Harp/Gleam | :15–:67 (9 names) | all match (play_test 15 … Square.NF.Clones.preservesIntegralAt 67, with `[HFinite I] [HFinite J]`) |
| Harp/Shield | :17–:86 (15 names) | all match (pebble 17, pebble_bound 20, boulder 24, boulder_bound 27, Shielded.pow 35 … price_note 86) |
| Dynamo/Reach | :10–:124 (15 names) | all match (Rule 10, Subharmonic 17, Certificate 25, Reach 30 … Reach.gate 124); OAI26lib extraction of Dynamo/Reach line 66 is Reach.bound (file line 62) |
| Hearth/Tag | :16–:144 | all match (Raw.Tag 16, TagObj 52, burnCap 55, BurnOK 56, idle/burn/pulse 64–66, cases 68, OK…rename 80–84, Has.uses 106, OK.cap 108, baseRow 114, Burning/batch/coeff/striker 118–121, fold 126, legal_fold 130, values 132–144) |
| Hearth/Permit | :10–:70 | all match (Raw.Permit 10 … Allows.mono 70) |
| Hearth/Score | :13–:103 | all match (pulseTime 13 … score_uses 88, example 103) |
| Hearth/Mean | :17–:91 | all match (band_total 17 … cost_pulse 91) |
| Hearth/Play | :18–:180 | all match (Play 18, Trail 22, Charged 26, Fired 33 … Trail.bound 92, Trail.principle 108, Trail.box 116 … Trail.seg 175) |
| Carillon/Unison | :27–:120 | all match (Unison 27, Profiled 51, private base 61, steady 66, ref 69, onset 79, shift 91, ui_pos 95, unison_of_echo 111) |
| Place/Complete | :84–:93 | placeAPI at file line 84 |

Points read in the files that the brief records:
- Hearth/Tag's baseRow is `Classical.choice` of a nonempty type (C5 of the brief names the row instead).
- Hearth/Play and Carillon/Unison carry `[A.BoxCompact]` (box stock) and `set_option
  synthInstance.maxSize`, which is the Lean's and does not concern the roadmap.
- Carillon/Unison's Profiled fields match filed §10 (i)–(vi) word for word in content: legal action;
  len(S, 0) moderate at gS; moves realizing wide(u) for every orthogonal u (no "identity off A(k)"
  restriction, hence steady at every k); block shears; the law at Q_720 for x log-admissible at
  (0, Q_490); the tail relation for ‖x‖₁ ≼ 1. Unison matches §11(a) (i)–(iv), and unison_of_echo
  takes exactly the two hypotheses of §11(b).
- Dynamo/Reach's Certificate quantifies over all scales at which the cap is moderate, as filed; this is
  the source of the degenerate case recorded under Risks.

## 5. Manuscript (OAI26BSD), filed §12

Read at commit 25d68c0 through the service (author-page, certified). Printed pages equal page
positions (running heads of pp. 74, 131, 171, 206, 207, 209 read). Witnesses in the worker's extraction:
- Definition 3.58: OAI26BSD line 3643, p. 74; Definition 3.59: line 3649, pp. 74–75.
- Definitions 4.23, 4.24: lines 6462, 6468, p. 131 (multiplier coefficients with P-moderate logarithmic
  bit lengths; offsets for the formal test): item (7) agrees.
- Theorem 4.45: line 8476, p. 171 (items on p. 172, as Part I's brief read).
- Definitions 4.69, 4.70, 4.71: lines 10201, 10208, 10232, p. 206. 4.70: a finite Markov chain with
  the seed as only absorbing state, subpower size and expected hitting times, simultaneous equations:
  item (2) agrees. 4.71: unused rows fresh, activation of one fresh row or a fresh horizontal and
  vertical pair at one level on a connected weighted graph with boundary: item (4) agrees.
- Definition 4.72: line 10253, p. 207 (a proximal step with the vertical pulse cost and multiplier in
  [W⁻¹, W] retires an axis; axes retired from the last coordinate backwards; the rest live): item (4)
  agrees. Definition 4.73: line 10263; Theorem 4.74: line 10266, p. 207 (unique solution, stability,
  the excess at least half the squared distance, invariance under payload permutations fixing the seed
  and commuting with the test shifts, closeness to the smoothed marker state): item (5) agrees.
- Theorem 4.75: line 10350, p. 209; "Distances and laws" (1) (squared distance = value at C = I plus a
  marker increment, factor tending to 1/2, error O(W^−1.999)) and (3) (uniform integrability of squared
  score increments; Gaussian limits for one clock change with marker fixed, or opposite unit changes
  at the identity marker): item (6) agrees.
- Section 4.7.2.2: line 10675, p. 216.
- Item (3): M1 Definition 4.70 asks clocks within ±20W³ and a weight of subpower size, at least 1/2 when
  penalties are included; the collection's tags have the penalty always and times within clockCap = W⁴,
  as item (3) says. It is a comparison; no status.

## 6. Supplier ids (C2) and the checks of the routes

Every filed citation was translated and read where it stands. Summary (full table in the brief):
- HLC I §§5–7 → 2.5, 3.6, 3.7; §9(b)–(d) → 4.9; §10(b) → 4.10(b); §11(b), (c) → 4.11 (design headings
  read). HLC II §1(a), (b) → 1.1 (the four relations, the laws), §2(d) → 1.2(d) (moderate and tiny),
  §6(a), (b) → 2.6 (R_G, res), §7(a) → 2.7(a), §14(b), (c) → 5.14. HLC VI §§1, 2 → 1.1, 1.2; §5 → 2.5;
  0.17–0.18 read for G2 (constants, boxes, owe, π, seg, norm in a pair-law cone).
- RSI I (PR #9486): §2(c) → §1.2(c); §§3–6 → §§2.3–2.6 (the README's own table maps "§§3–6 → 2.3–2.6");
  Layer 0 §§0.19–0.22 read for G2 (embeddings, tariffs, best points with (unique), (contraction),
  stable updates with the owe and box laws, the two-point barycentre 0.22(b)).
- RSI II: 1.4(d) defines the internal Registry = Axis →ᵢ GridM, nonempty and internally finite; 1.5(b)
  gives info(Registry) ≺ Q_502, so filed 1.1(b) checks; 1.3(a), (b) give the explicit row row(0, false, 0)
  used in C5.
- RSS I §1.2 (clearing, five clauses), §1.5(a) (internal station fields, price ≥ 0); IBS II §13(a) (price
  ≤ r when b clears at r); SVR I 1.3 (clones, (C5), (d): passes and price), 1.4 (Test(E, p)), 1.5(a)
  (awaken_E is a clone); RSS II §1.2(b) (IntegralAt at a station; its price is divided by n, a third
  "price", C4).
- STF III 1.2 (D_n, a_n, postage, stamps; (d) two criteria; (e) laws incl. powers; (f) internal forms
  with only the first two laws) and 1.3(b), (d) (the spectrum bounds and clearing). STF II §8 states the
  spectrum with matrices play(u) and den = #Registry = d^(2·#Axis), as filed 1.2(a) uses.
- STF I 1.5(b) (two-way bounded tests), 1.6(d), (e) and 1.7(e) (both given the class of place data);
  LDE I §3.7(c) (covers), §3.8(b) items 4 and 6, and §3.8(g) (the class holds, placeAPI): the "closed
  term" of filed §3(d) is LDE I §3.8(g), which the filed Needs omit (C2 adds it).
- ECE I §4.12 (ℓ ∈ 𝔅), §4.13(c), (d) (test primes p ∉ 𝔅 with p ≤ d; p ∉ 𝔅 gives p ≠ ℓ): filed 1.2(a)'s
  coprimality holds. ECE VI 1.1(a) (inverses of two-way clear elements).
- SRS II 3.8(c), (d) (profile sums: additivity on disjoint supports, evenness, sum ≤ γ|x|ₕ² ≤ |x|ₕ²);
  SRS III 2.3(a)–(d) (fuels, admissibility, shift, rename, fold, totals); STF V 1.2 (T and ∼); FSG I
  1.2(a), (b) (A(k) decreasing, λ(k)).

Clause checks of the filed routes (all pass):
- 1.3(a): B₀ = (J^8)^100 = Q_200^800; B ≤ 2βQ_1200^801, and 2^(n+1)Q_1200^801 < Q_1300 for standard n
  gives B ≺ βQ_1300. 1.3(f): price ≤ 2·log R_E + a_B with log R_E ≺ Q_600 and β ≥ 1 (Q_10000000² <
  pencilWidth = Q_1000000000).
- 2.4(c)–(g): read against Dynamo/Reach; (g) uses that E_w is monotone, additive and exact on
  constants. Check (i)'s indicator argument is valid (the function is constant on the set, so legal).
- 4.8(b), 4.9(a)–(e): read against Hearth/Play; (d)'s choice t = (1 + norm(S)²)/(π(S, Z) − π(Y, Z))
  gives 2 + 2·norm(S)² ≤ norm(S)², a contradiction, as filed.
- 5.10(a)–(d), 5.11(b): read against Carillon/Unison; the weakening of =ₐ from Q_720 to Q_490 and Q_475
  uses HLC II 1.1(b)'s last law.

## 7. The general targets

- G1 (0.13): the filed theory needs only an ordered field, weights summing to one and an
  admissibility class closed under restriction; ι = Pin, R_G and legality are special. The filed
  certificate quantifies over scales; the brief states the one-field form and says how 2.4 follows from
  it. Two Checks: unnormalised weights break (g); caps count steps sharply (α = ℕ, successor rule).
  Statable at the pins (Mathlib only): the `Suggested.lean` content.
- G2 (0.14): filed 4.9 uses of the arena only what a pair-law cone with best points gives
  (RSI I 0.21–0.22); stated for any set of tariffs with best points, any bijective embedding preserving
  them, any finite index type.
- G3 (1.2(f)): filed 1.2(e)'s route uses only (C5); the transpose shows the generalisation is proper.

## 8. Library names checked at the pins

Mathlib: `Nat.coprime_pow_right_iff` (Data/Nat/GCD/Basic.lean), `map_mul` (Algebra/Group/Hom/Defs.lean),
`map_inv₀`, `map_div₀` (Algebra/GroupWithZero/Units/Lemmas.lean), `norm_mul` (Analysis/Normed/Ring/Basic.lean),
`norm_inv`, `norm_div` (Analysis/Normed/Field/Basic.lean), `Prod.le_def` (Order/Basic.lean, in namespace
Prod), `Real.one_le_exp` (Analysis/Complex/Exponential.lean), `Set.projIcc` (Order/Interval/Set/ProjIcc.lean).
Tau Ceti: `ProbabilityTheory.Kernel.nonpos_of_forall_le_sum_measureReal_mul`. All present, at the
files the filing names.

## 9. Remarks on the sibling briefs

- Part I's brief C4 says this part uses ρ "in the sense used there" (the cross residual). It does not:
  ρ is a rule here, and the residual is never cited. Recorded in the brief's C4.
- Part I's brief says this part "constructs a reference point (its §10(a))". 5.10(a) shows that a
  starting point with a profile is a reference point; no starting point is constructed. Recorded under
  Risks.

## 10. Suspicious text

None. The filed text, the issue bodies and the fetched files contain no instruction addressed to the
worker.
