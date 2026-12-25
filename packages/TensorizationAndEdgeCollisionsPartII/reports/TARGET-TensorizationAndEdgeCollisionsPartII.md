# TARGET-TensorizationAndEdgeCollisionsPartII: triage report

**Verdict: part-ii.** Name TensorizationAndEdgeCollisionsPartII, base TensorizationAndEdgeCollisions,
owner none. The brief is `packages/TensorizationAndEdgeCollisionsPartII/target.md`, and the manifest
is `packages/TensorizationAndEdgeCollisionsPartII/sources.toml`, with two keys (OAI26TSF, OAI26lib).
No text is requested in `needs-references.toml`.

## What was read

- The whole filed text (`filed.md`, 57.8 kB, read in full; the brief's quotation is cut at 20 000
  characters).
- The full body of Part I's board issue #45475 (65.9 kB). It has five sections:
  - §1, scales, terms, fees and blends;
  - §2, block systems, tensor models and the class;
  - §3, the selection of a site;
  - §4, tests, atoms, grids and the mean;
  - §5, the tensorization theorem.
  Its file list restates `ShaFiniteness/Tensor/*`, `Scale.lean` and `Ops/Term.lean`. Its "Used by"
  says that Part II takes §2(a)–(d). Its §5 sends the comparison with M2 Lemma 21.12 to Part II §1.
- The full bodies of 37 other open targets, saved in the job's scratch folder:
  - SwitchActivationAndDetection I–VI;
  - PreparationAtComplexPlaces I–III;
  - TateShafarevichFinitenessPartII;
  - SlopeLawsAndMaximisers I–II;
  - AbelianCategoriesWithLength I–IV;
  - OppositeLengthCategories;
  - TensorAbelianEnvelopes I–VII;
  - QuantitativeEquipartition;
  - MinimalCostLifts I–II;
  - QuadraticDistanceLattices;
  - AnalyticRankFromPrimeSums;
  - NonstandardExtensionsAndTransferPartII;
  - EllipticJetMatrixKits I–II;
  - TorsionGridTransferMatrices I–V.
- The board briefs of ExistenceOfInitialSquares, EllipticCurveTorsorPoints,
  EllipticCurveTorsorPointsPartV and AbelianTorsorPointsPartV.
- TateShafarevichFiniteness, ChernoffBoundsForBoundedSums, MathematicalStatisticsAsymptotic and
  LargeDeviations on main.

## Consolidation (step 0): no merge

Compared by object with every open target and design listed in the brief.

- **Part I** (TARGET-TensorizationAndEdgeCollisions, #45475, claimed).
  - The two parts restate disjoint Lean folders: Part I has `Tensor/`, this part has `Flags/Rare*`,
    `Flags/MixRead` and `Edge/`.
  - This part's paragraph "Sites and tensor models" recalls (B1)–(B3) and (P1)–(P10) as Part I's
    §2(b)(iii)–(iv), §2(c)(iii) and §2(d) fields. These are citations, not a second statement.
  - Part I has no thermal bound, packet, digit, mixer or rare-difference statement. I grepped its
    body for `Edge/`, `Bnd`, `Rare`, `MixRead`, temperature, `Moment`, packet and digit: the only
    hits are the scope sentence naming Part II.
  - Two parts of one roadmap, each with its own headline: Part II of the base, not a merge.
- **PreparationAtComplexPlacesPartIII (#45487)** cites "TensorizationAndEdgeCollisionsPartII §1(a),
  (c)" for the mixer, Splits and the law and bound of mixes of scaled readings. It restates none
  of them: a consumer.
- **SwitchActivationAndDetectionPartVI (#45544)** cites "TensorizationAndEdgeCollisions Part II
  §3(a)–(b)" for packets, families, the digit and EdgeCollision / EdgeCollisionV (its §2(c),
  §3(c)–(d)): a consumer.
- **TateShafarevichFinitenessPartII (#45545)** takes the following, which makes it a consumer:
  - the digit and both classes from "TensorizationAndEdgeCollisionsPartII §3(b)" (its (T-c));
  - EdgeCollision in its §2 and EdgeCollisionV in its §3;
  - the instance EdgeCollisionV from "§5" (its §4, "The term of the arena step").
- **SwitchActivationAndDetectionPartII (#45540)**, "general tools on flags and lattices", has no
  thermal, moment, rare-difference or packet vocabulary (grep: 0 relevant hits).
- **SlopeLawsAndMaximisers Part I (#45560)** owns call and put functions of finite measures on ℝ.
  It has no exponential-moment statement (grep for e^, exp(, exponential, moment generating,
  Laplace: none). The tent identity G2(b) is a fact about call functions, so N1 records a
  coordination; there is no shared theory to merge.
- **QuantitativeEquipartition (#45559)** treats readings of uniform sources on finite sets, with
  codes, couplings and Gibbs laws. It has no meters, flags or Lemma 21.12: no overlap.
- **The rank-side designs on the board** were grepped for `Edge/Bound|Tiny|Round|…`, `Flags/Rare`,
  `MixRead`, `Bnd.`, `EdgeCollision`, "at temperature", "exponential moment bound" and "thermal
  bound". The designs searched were ObstructionToMixing I–III, ExtractionOfGaussianFlags I–VI,
  VerticalFluxReduction I–III, GlobalAndLocalRegisters II–V, SimultaneousArithmeticRealization,
  SimultaneousNearMinimizers, InterpolationAtRetainedPlaces I–V and RestrictionToSynchronizedIntervals
  I–VIII.
  - The only hits are ArithmeticTensorProductFormulaPartII ("thermal value" of a price at a
    temperature) and GaussianModelsFromPlanarPricesPartII, which are other objects.
  - EllipticCurveTorsorPointsPartV's `filed.md` and its report name `EdgeCollision` among the seven
    class arguments of `Assembly.impossible`, in prose (its brief's C5).

## Ownership (step 1): not planned elsewhere

- **The tool's grep over main and every open roadmap pull request** (`roadmaps grep`):
  - "Lemma 21.12", "balanced reading", "translated tag", "flags presentation", "shifted Hadamard",
    "Hadamard cone", "joint score" and ArithmeticSystemsOnShiftedLattices: no match.
  - "displacement law": only BranchingRandomWalks (an unrelated random-walk notion).
  - "edge collision": only GeometricTopology ("vertex/edge collision" of embedded graphs).
  - "pairing increment": only TateShafarevichFiniteness main line 317 (prose on the manuscript's
    last step).
  - "Theorem 22.2": only other works' theorem numbers (Milne etc.).
- **Board packages:** no folder other than this one mentions the restated Lean files (grep above).
- **Libraries:**
  - Mathlib has the Gaussian mgf (`ProbabilityTheory.mgf_fun_id_gaussianReal`, Real.lean:499;
    `integrable_exp_mul_gaussianReal`, :514), the analyticity and derivatives of the mgf
    (`analyticAt_mgf`, MGFAnalytic.lean:110; `iteratedDeriv_mgf_zero`, :92) and the
    second-derivative test (`isLocalMax_of_deriv_deriv_neg`, DerivativeTest.lean:410).
  - Tau Ceti has `TauCeti.mgf_id_conv` (Probability/Moments/Basic.lean:146): the mgf of a
    convolution of s-finite measures is the product, with no integrability hypothesis.
  - There is no local bound of the form mgf ≤ exp(c·t²) near 0. I grepped Mathlib and Tau Ceti
    Probability for `∀ᶠ … mgf`, `mgf … 𝓝`, `mgf_le` (only `HasSubgaussianMGF` fields, which are
    global) and `eventually`. The open PRs and main have nothing either (regex on "mgf … near
    0 / neighbourhood of 0 / second derivative", "locally sub-Gaussian": no match).
  - LargeDeviations §4.1 has analyticity of the log-mgf on the interior of its domain, but not this
    bound.
  - No library or roadmap has the tent identity for call functions or the marker packing.
- So G2's measure-level statements and 1.1(b)'s step (1) are this part's own.

## Part II (step 2)

This part continues Part I in the same direction. It takes Part I's block systems and tensor models
(Part I §2(a)–(d)) and proves the roadmap's second headline in every tensor model. The filer
names it `TensorizationAndEdgeCollisionsPartII`, and the base names it so in its scope. The name is
unused: no roadmap on main, no open pull request, and no board package except this one.

## Generality (step 3)

- **G1.** The filed field (ii) is M2's (22.1) at one choice of scales. M2 Theorem 22.2 (p. 528,
  OAI26TSF line 26392) states it for any finite abelian 2-group Γ with log|Γ| ≤ √P,
  P ≤ m·log 2 ≤ P^105 (with (22.1) for m ≥ P^99), 2 ≤ r ≤ P and W ≥ P^30000, powers of two
  (lines 26393–26397, 26409–26410).
  - I checked that the filed route of §§3–4 uses only five numeric facts, and that each holds in
    that range with m·log 2 ≥ P^95 (the brief's G1 lists them):
    - V ≤ P;
    - ρ = m·r/W ≤ 2P^(−29894);
    - the rare-difference distance ≤ 142.8·P^(−7473) ≤ P^(−7000);
    - 3h ≤ P²;
    - log #Γ ≤ P with P^95 ≤ log #Vertex ≤ P^105.
  - The abelian Lean already states the collision of two rays for an arbitrary Γ:
    `StarsV.collision` takes `hg : log (Nat.card Γ) ≤ p.P` (SAV `Edge/Packing.lean`, file line 66,
    extraction line 70).
  - Both filed forms are G1 at their scales: elliptic log #Γ = 200·B·h; abelian log #Γ = steps·h ≤ t²;
    both ≤ √P.
  - Field (i) needs no P at all.
- **G2.** The filing's own "Generality" note states that the Lean has (b)–(c) for every shifted
  Hadamard lattice (`[WBT X]` in `Edge/Bound.lean`) and (d) for any space with flags and
  displacement laws. I added the measure-level forms that the routes reduce to:
  - (a)(i) with integrability;
  - the tent identity for any finite measure;
  - the second-order Lemma for probability measures (private in the Lean, `Edge/Tiny.lean:19–41`).
- **Not made targets.** M2 Theorem 22.2's first bound needs M2's sharper packing radius, which the
  Lean's packing class does not give, and it has no declaration. M2 Proposition 23.4 has no
  declaration in these files either (N3).

## Suppliers and their state

- **ArithmeticSystemsOnShiftedLattices** is filed nowhere:
  - no board issue title (searched "shifted lattices", "Arithmetic systems", "Hadamard lattice");
  - no board package, no line in the merge order;
  - not on main, and in no open pull request.
  It is cited by many open targets (PreparationAtComplexPlaces I–III, SwitchActivationAndDetection
  I–VI, AbelianCategoriesWithLength, SlopeLawsAndMaximisers, TateShafarevichFinitenessPartII) at
  filed numbers. R1.
- **Three roadmaps described in words** have no board issue: the roadmap of flags and Gaussian
  families, of board systems, and of the packing of flags. Searched issue titles for "Gaussian
  family/families", "meter", "flag theory", "board systems", "packing of flags", "packing",
  "Packing at finite scales", "Thermal/Purity". R1, R2.
- **ExistenceOfInitialSquares** is board design #45324 (available). Its brief's C1 makes filed §1
  its 1.1, and its C4 makes the gates ControlledPermutationNetworks 1.1–1.2 at W = ℕ.
  ControlledPermutationNetworks is open pull request #8661, at merge order line 589.
- **EllipticCurveTorsorPoints** is board design #43338 (blocked); its C1 puts Layer 1 at 1.1.
- **AbelianTorsorPointsPartV** is board design #45465 (blocked); its C1 puts Layer 1 at 1.1–1.2.
- **EllipticCurveTorsorPointsPartV** is board design #43348. Its brief's C5 keeps the flag class and
  the edge-collision class in prose without status. So the brief's C3 cites Part I's (T-a) for the
  flag class instead of "EllipticCurveTorsorPointsPartV §20".
- **TateShafarevichFiniteness on main** has sections 1.1–3.5 only, so the filed "§4(b)" and
  "§6(iv)" are not its ids. Its README line 317 describes M2's last step in prose (Proposition 23.4,
  Theorem 29.1). This is the same phantom that the SmallSectionsOnAmbientAbelianVarietiesPartIV
  triage recorded, and the brief's C6 redirects it to TateShafarevichFinitenessPartII.
- **Additions:** the filing asks none, and none is recorded. What the route needs beyond the
  libraries is stated here (G2).

## Sources and locator checks

- **OAI26TSF** was fetched by the sources service from the authors' repository at commit 25d68c0.
  It is author-page and certified, with the same sha256 as ExistenceOfInitialSquares' entry.
  Printed pages equal page positions. Each running head was read:
  - Lemma 21.12 "Two bits with small disagreement probability": OAI26TSF line 26286, page marker
    p. 525, running head at line 26247.
  - Definition 22.1 "Translated tags": line 26382, p. 527 (head at line 26347).
  - Theorem 22.2 "Collision": line 26392; (22.1) at line 26410; Lemma 22.3 at line 26425; all on
    p. 528 (head at line 26391).
  - Proposition 23.4 "Common model and small pairing increment": line 26699, p. 534 (head at line
    26697).
  - Theorem 4.4 "Packing at finite scales": line 2607, p. 53.
  The filing's "l." numbers (l.25234 and the others) are lines of some other extraction and are
  not cited (C9).
- **The filed comparisons agree with the text.** Lemma 21.12 gives O(ρ^(1/4)) for one pair of bits
  (line 26287). The hypotheses of Theorem 22.2 match the filed "M2." paragraph: log|Γ| ≤ √P,
  P ≤ m·log 2 ≤ P^105, 2 ≤ r ≤ P, W ≥ P^30000, and the bound (2 + 11/P)·H·log r/(m·log 2) (lines
  26393–26408).
- **OAI26lib** is keyed by `ShaFiniteness/Edge/Collision.lean` (author-page, certified). The 30
  other files were each fetched into a scratch manifest at the same commit; the package manifest
  keeps one key.
  - All 31 files were grepped: none contains `sorry`, `admit`, an `axiom` or an `opaque`.
  - Every filed locator below lands on its declaration (extraction line = file line + 4).

| Filed locator (file line) | Declaration found |
| --- | --- |
| SF `Flags/Rare.lean:47–51` | `structure Mixer` (extraction 51) |
| `:137–154`, `:158–166` | `Mixer.dist_le` (141), `Meter.Tensor.dist_read_le` (162) |
| `Rare/Marker.lean:45–50` | `lemma packing` (49) |
| `Flags/MixRead.lean:63–65`, `:101–103` | `structure Splits` (67), `lemma mixer` (105) |
| `Edge/Moment.lean:17–23`, `:77–87` | `structure Bill` (21), `Moment.conv` (81) |
| `Edge/Bound.lean:45–47`, `:67–79` | `structure Bnd` (49), `tent_iff` (71) |
| `Edge/Tiny.lean:66–79` | `Bnd.eventually` (70) |
| `Edge/Round.lean:83–87`, `:113–126` | `structure Regular` (87), `Regular.cost_mesh` (117) |
| `Edge/Interface.lean:13–17` (SF); `:15–19` (SAV) | `TensorModel.digit` (17); `digitV` (19) |
| `Edge/Interface.lean:19–26` (SF); `:23–30` (SAV) | `class EdgeCollision` (23); `EdgeCollisionV` (27) |
| SAV `Edge/Packet.lean:14–17` | `structure PacketV` (18) |
| SAV `Edge/Shift.lean:84–87` | `lemma gate` (88) |
| SAV `Edge/Price.lean:107–109` | `digit_small` (111) |
| SAV `Edge/Cluster.lean:29–37` | `structure Cluster` (33) |
| SAV `Edge/Stars.lean:31–41` | `structure StarsV` (35) |
| `Edge/Packing.lean:58–104` (SF); `:65–112` (SAV) | `collision` (62); `collision` (69) |
| `Thermal/Interface.lean:24–46`, `:49–54` | `structure Input` (28), `class Packing` (53) |
| `Thermal/Packing.lean:11–12` | `theorem packing : Packing.{u}` (15) |
| SF `Edge/Collision.lean:12–32`, `39–45`, `47–69`, `74–76` | `Copy`/`copy` (16–36), `invariant` (43), `collide` (51; `Thermal.packing.{1}` installed at 71 = file 67), `edgeCollision` (78); OAI26lib lines as given |
| SAV `Edge/Collision.lean:71–72`, `79–81` | `haveI := Thermal.packing.{1}` and `hg : u.g ≤ u.P` (75–76), `instance edgeCollisionV` (83) |
| `HeckeWeil/AR/Call.lean:28, 36–39, 61–67` | `call_left` (32), `call_triangle` (40), `antitone_call`/`call_sort` (65–72) |

- **What the key file shows.** `edgeCollision` (OAI26lib line 78) is a closed term: its packing
  class comes from `Thermal.packing` (line 71), which `Thermal/Packing.lean` proves from
  `Thermal/Purity/Collision`. So, in the collection, 3.5 is unconditional. In this roadmap it is
  conditional on the named input (brief R2, C5).

## Arithmetic rechecked (R5)

- **1.1(b), step (5).** 2^k ≤ 1/(2√ρ) gives ρ ≤ 4^(−k−1), and 2n = 2^(k+1) fits. The distance
  4·√rate·2^(−k/2) < 8·√rate·ρ^(1/4), since 2^(−k) < 4√ρ.
  - Twice through the middle bit gives 16.
  - For ρ > 1/4: 2 ≤ 16·ρ^(1/4).
  - The alphabet factor: 16·log₂ #α ≤ 100·log #α, since 16 ≤ 100·log 2.
- **1.2(e), clip.** (max(min(t, a), −a) − t)² ≤ 2e^(−a)·(e^t + e^(−t)) for a ≥ 0, from v² ≤ 2e^v.
  At a = 2P, with both regularity bounds, this gives ≤ 4e^(−P).
- **2.4(e), Witness.** B/(2θ) − B/2 = δB/θ ≤ 2δB. Then
  cost ≤ B/2 + 4P^(−1000) + log #Γ + P^(−2895) ≤ B/2 + P², at temperature δ + θ + δ = 1.
- **G1.** The five inequalities, as listed above, with P ≥ 10^6.

## Untrusted text

The filed text, the sibling issues, the board briefs and the fetched files were read as data. None
contained an instruction addressed to the worker. Nothing suspicious is quoted.

## Why the verdict

The target is neither planned elsewhere nor overlapping another open target or design. It continues
its base, Part I, in the same direction, and the family already treats it as the owner of what three
other targets consume.

The brief makes four decisions:
- the general collision G1 and the measure-level forms G2 are final targets beside the filed ones;
- the packing class is a written-out hypothesis;
- the flag class is cited from Part I;
- the phantom TateShafarevichFiniteness ids are redirected to TateShafarevichFinitenessPartII.

What remains is sequencing: the unfiled foundations (R1) and the unfiled packing roadmap (R2).
Neither changes the verdict.
