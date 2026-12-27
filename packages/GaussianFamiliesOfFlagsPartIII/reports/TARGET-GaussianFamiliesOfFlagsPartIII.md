# Triage report: TARGET-GaussianFamiliesOfFlagsPartIII (board issue #46259)

**Verdict: `part-ii`**, name GaussianFamiliesOfFlagsPartIII (kept), base GaussianFamiliesOfFlags. The brief is
`packages/GaussianFamiliesOfFlagsPartIII/target.md`; the manifest is
`packages/GaussianFamiliesOfFlagsPartIII/sources.toml` (two entries, `sources check`: 0 problems). No
`needs-references.toml` was written: every cited text was read legally.

## What was read

- The whole filed text (`packages/GaussianFamiliesOfFlagsPartIII/filed.md`, §§1–7 with Needs, Source and
  Status lines, the four source paragraphs).
- The base: board issue #46258 (GaussianFamiliesOfFlags, Part I; label `state:claimed`, no file on the
  board), read with `gh issue view` (read-only). Its scope announces the same four groups; its §5 names
  what "the part on registers, Gaussian families and reading flags" uses: (P), (D), the head of §2,
  §2(a, c, h) and A1 for §2(a–c), and §§1(b)(6), 2(a, c, f, g, h), 3(c)(5) for §4(a, b). The filed
  citations of Part I in this target are exactly these (grep of `filed.md`: Part I §1(b)(6), §2(a)(1),
  (3)–(5), §2(c)(1), (3), §2(f)(3), (5), (6), §2(g)(8), (11), §2(h), §3(c)(5), notation, head of §2).
  "Part II" and "Part IV" occur in the filing only as parts of consumers (its §7).
- Board issues searched by title ("Gaussian families of flags"): only #46258 (Part I) and #46259 (this).
  The second and fourth groups of the roadmap are unfiled.

## Consolidation (step 0)

Compared with every open target and design of the board list by object. Matches for the objects in the
board's briefs (`*/target.md`, `*/design/README.md`):

- "Gaussian famil", "reading flag", "balanced reading", "chamber", "gate action": hits only in consumers
  (TensorizationAndEdgeCollisions I–II, PreparationAtComplexPlaces I–III, SwitchActivationAndDetection
  I–VI), which take these objects from "the roadmap of flags and Gaussian families" as named inputs, and
  in QuantitativeEquipartition (#47070), which names this part as a comparison only (finite bit strings,
  codes, entropy rates; its brief line 37). ConstructiveFieldTheoryPhi4 and building "chambers"
  (ReductiveGroups and dictionaries) are other objects.
- "register": GlobalAndLocalRegisters' registers are active shapes of a frame (its filed §7), another
  object (C7 of the brief).
- SimultaneousGaussianFrames I–III, InterpolationByReferenceFlags, OppositeLengthCategories: none plans
  bit strings, registers, balanced readings, reading flags or gate actions (0 hits each).

No open target or design plans the same theory, so no merge. Part I (#46258) is the base of a different
group, not a merge partner.

## Ownership on main, in open roadmap PRs and in the libraries (step 1)

`roadmaps grep -i --readme-only` (main and every open roadmap PR at its head), patterns and results:

- `ArithmeticSystemsOnShiftedLattices` (fixed): no match on main or in any open roadmap PR. Not in
  `merge-order/ORDER.txt`, not a board package, and no board issue has it in its title (issue search
  lists only targets and designs that cite it). It stays in words (brief C3), as in
  TensorizationAndEdgeCollisions' brief (C3) and the AbelianCategoriesWithLength and SlopeLawsAndMaximisers
  briefs.
- `isonormal`: WienerChaosAndMalliavinCalculus (73 lines), MalliavinSteinAndFourthMoment,
  KPZUniversalityClassDictionary, GaussianMarkovRandomFieldsAndTheSPDELink, SecondOrderRandomFields,
  StochasticCalculus, ConstructiveQuantumFieldTheory: isonormal Gaussian processes into L² (Hilbert
  space). Comparison only.
- `Gaussian famil`: FreeProbability 8.3, GaussianComparisonInequalities, MathematicalStatisticsFoundations,
  StochasticCalculus, StochasticOrders, TypeCotype, ConstructiveFieldTheoryPhi4: families of Gaussian
  variables, not cone-valued families. No owner.
- `bit string`: CommunicationComplexity, SatisfiabilityComplexity, ControlledPermutationNetworks (8),
  ArithmeticTensorProductFormula IV/IX, ExtractionOfGaussianFlags I/III/V and others: only
  ControlledPermutationNetworks plans permutations of bit strings (its Layer 1, below).
- `balanced (reading|map|function)`: LogVolumesOfLabelledMatricesAndTheirModels (12),
  SamplingFromExpandingNets (9; its §1.2 cites LogVolumes 1.1 for balanced maps),
  ExtractionOfGaussianFlags III/IV (cite SamplingFromExpandingNets), others unrelated.
- `register`: 201 lines, none for coded coordinate projections of bit strings.
- `reading flag|chamber point`: ReductiveGroups, LieGroupsPartII, OrthogonalSpinGroups and a dictionary:
  building chambers. No owner.

Read in full where the objects meet:

- **ControlledPermutationNetworks** (board package and open PR #8661, order 591), `README.md` Layer 1:
  1.1 acts within I ((B1), (B2)), inverses, extension g ↦ ĝ with image P_I; 1.2 permutations of finite
  width FW(W), the directed union of the P_I; 1.3 copies e_*(g) along injections e : I → W, relabellings
  σ♯, the conjugation identity σ♯ e_*(g) σ♯⁻¹ = (σ∘e)_*(g); 1.4 descent. These are the filed
  "ControlledPermutationNetworks §1(b)–(d)" (filed (W): gates = permutations of finite width "§1(c)
  there", extensions "§1(b) there"), so §1(b), (c), (d) → 1.1, 1.2, 1.3. ExistenceOfInitialSquares'
  brief (C4) already routes its own §1 (bit strings, based on, gates) to ControlledPermutationNetworks
  1.1–1.2; ExistenceOfInitialSquares is a blocked board design, not in the merge order.
- **EntropyProfilesAndGaussianModels** (open PR #7099, order 573), Layers 1–2: binary alphabet,
  extension by zero (1.1), coordinate partitions and supports closed under intersection (1.2),
  renamings on I and the renaming group (2.1, 2.2, with 2.2(b) the isomorphism with Sym(Ω_I) and 2.2(c)
  local finiteness), conjugacy of maps with supported kernels and equal fibre counts (2.3), r_σ and the
  extension of an injection on a finite set (2.4). A renaming on I is a gate on I.
- **LogVolumesOfLabelledMatricesAndTheirModels** (open PR #7653, order 574), Layers 1–2: balanced maps
  (1.1, fibre criterion), variables on finitely many coordinates and renamings (1.2), relabelling
  renamings (1.3(d)), uniform variables (2.1: π∘(·)|_I with π balanced; conjugacy 2.1(c)),
  independence by counting (2.2, with fresh uniform variables 2.2(c)), and 2.6: uniform ⇔ finite
  dependence and uniform law under the product of the uniform laws (`MeasureTheory.Measure.infinitePi`),
  counting independence ⇔ `IndepFun` on alphabets with infinite size classes.

Consequence (brief Scope and C2): the filed §5(c) balanced readings are LogVolumes' uniform variables on
the binary alphabet (via 5.2(10) and LogVolumes 2.6(a), recorded as G3(d)); §5(c)(5) is
EntropyProfilesAndGaussianModels 2.3 read through 5.2(10); many routes of §§1, 3(b), 5(c) reprove these
suppliers' statements. The brief keeps the filed statements and ids (consumers cite them) and moves their
routes to citations. This is not a duplicate verdict: Gaussian families, the dial, chambers, transfer,
the probability of all bit events and reading flags are owned by no one. The two suppliers
ControlledPermutationNetworks 1.1–1.2 and EntropyProfilesAndGaussianModels 2.1–2.2 state one group twice
(brief N2).

- **ContinuousRankLatticesAndFiltrationsPartII** (open PR #7002, order 572), read via `roadmaps show`:
  4.1 cone structure, norm, pairing, (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩; 4.2 box sum, (a) ‖x ⊞ y‖² and
  ⟨x, x ⊞ y⟩ = ‖x‖² + ⟨x, y⟩, (d) dilation laws, (f) the criterion under ‖w‖ ≤ ‖x ⊞ y‖ and
  ‖x ⊞ y‖² ≤ ⟨w, x⟩ + ⟨w, y⟩; 4.4 flat sets. The filed (C) (the facts the filing attributes to
  "the addition to ArithmeticSystemsOnShiftedLattices §3 after the Conventions of
  TensorizationAndEdgeCollisions Part I") are these. The filed route of §2(c)(5) has both inequalities of
  4.2(f) with equality, so TensorizationAndEdgeCollisions' planned addition A1 is not needed; the
  midpoint identity in the route of §6(c)(10) is 4.2(a). (Brief C4.)

Pinned Mathlib (checked by grep at the pin): `DependsOn` (`Logic/Function/DependsOn.lean:67`),
`dependsOn_iff_exists_comp` (:75), `DependsOn.mono` (:87); no lemma for dependence on I ∩ J.
`WellFounded.has_min` (`Order/WellFounded.lean:95`), `Nat.dvd_prime_pow` (`Data/Nat/Prime/Basic.lean:233`),
`ProbabilityTheory.uniformOn` (`Probability/UniformOn.lean:60`), `Ultrafilter.of`
(`Order/Filter/Ultrafilter/Defs.lean:305`), `IsFoelner.mean` (`MeasureTheory/Group/FoelnerFilter.lean:132`),
`Equiv.ofFiberEquiv` (`Logic/Equiv/Basic.lean:195`), `Equiv.sigmaFiberEquiv` (`Logic/Equiv/Sum.lean:236`),
`Equiv.Perm.exists_extending_pair` (`Logic/Equiv/Fintype.lean:156`), `gaussianReal`
(`Probability/Distributions/Gaussian/Real.lean:222`), `integral_id_gaussianReal` (:537),
`isGaussian_of_map_eq_gaussianReal` (`Probability/Distributions/Gaussian/Basic.lean:84`, general E),
`HasGaussianLaw.indepFun_of_covariance_eq_zero` (`.../HasGaussianLaw/Independence.lean:369`) and, for the
finite-family statement G2, `HasGaussianLaw.iIndepFun_of_covariance_eq_zero` (same file, :261);
`MeasureTheory.Measure.infinitePi` and `infinitePi_map_restrict` (`Probability/ProductMeasure.lean:354,
373`) for G3. Pinned Tau Ceti: `IsFoelner.addContent`, `tendsto_addContent`, `addContent_univ`,
`addContent_smul` (`MeasureTheory/Group/Foelner/AddContent.lean:55–76`),
`TauCeti.countablePartitionEntropy_uniformOn_univ_id` (`InformationTheory/PartitionEntropy/Finite.lean:198`),
`TauCeti.IsCATZeroSpace` (`Topology/MetricSpace/CATZero.lean:70`). No declaration for cone structures, box
sums or flat sets in Tau Ceti (grep for `IsConeStructure`, `basedPairing`, `IsBoxSum`, `IsFlatSet`: none;
they live in ContinuousRankLatticesAndFiltrationsPartII's companion file). Neither library has registers,
gates of finite width on bit strings, a probability on all bit events, balanced readings or Gaussian
families of flags.

On main: AmenableGroups 2.2 (finitely additive probabilities on all subsets) and 5.3 (Følner content,
read); StandardDistributions 9.1 (finite uniform law, read); AxiomaticCharacterizationsOfEntropy
Conventions; CATZeroSpaces §2.1.

## Part II or new (step 2)

The target is the third group of one announced roadmap and cites only the first group's sections, in
the same direction (a supplier earlier in the order). Precedents for a `part-ii` on a base without a
content PR: QuaternionicHermitianMatricesPartII (base claimed concurrently), and the Part II triages of
two family roadmaps whose bases were board items only. The name
is the filed one and is already cited by four consumer briefs; there is no Part II on the board, which
the brief records (Scope, R5).

## Generality (step 3)

Five general statements, each beside the filed ones (brief G1–G5):

- G1: M2 Lemma 3.22's overlap formula for mutually independent balanced readings (p. 50) is stated by
  the manuscript and by no declaration of the filed files (the filing says so, its last paragraph);
  the filed 6.3(9) second clause and 6.3(10) are its cases (u constant; u = s, v = t, w constant). Route
  checked: three registers on disjoint bits and one gate, as in the filed route of 6.3(9). The first
  draft of its Check misapplied Example 3.23 (it took ⟨m.read(z, b), m.read(z, t)⟩, which is the norm
  2ρ·log 2 since the two readings have one fibre partition); corrected to the manuscript's two formulas,
  both recovered.
- G2: finite families at rate 1 (the manuscript's classicality for finite families, p. 50), with
  Mathlib's finite-family independence theorem; the filed 3.7 is n = 2. `Flags/DialIndep.lean` has pairs
  only (declarations at file lines 27, 37, 57 private; 65, 85, 93 public).
- G3: on local predicates prob is the product law (the filed prob is defined on all predicates through
  a chosen ultrafilter); every gate-invariant finitely additive probability agrees with it there
  (transitivity of the gates on each cube); prob is the Følner content along the same ultrafilter (the
  filing's §5(a) Comparison asserts no identity; both are limits of d_I along 𝔘); balanced = uniform
  variable of LogVolumes. Check: "infinitely many ones" separates prob from μ.
- G4: the metric part of the headline holds for a dial with (i), (ii), (iv), (v) on any CAT(0) metric
  space with a cone structure and a gate action by isometries commuting with scaling. The filing itself
  notes that 2.3(3)–(6) use only (i), (ii) and the action (its §2(e)). This is the statable form at the
  pins.
- G5: scaled readings at every scale c ≥ 0; the filed form is c = (log X(u))^(−1/2).

Kept as filed: the address set ℕ. M2 Definition 3.19 allows any finite or countable address set, but
every consumer, the dial's V and the Lean use ℕ, and the facts that hold on every address set are cited
from ControlledPermutationNetworks and EntropyProfilesAndGaussianModels at their generality.

## Checks of the filed mathematics

Read and checked: 2.4(0)–(4) (the partition hypotheses follow from (out) and (agree) for g and g⁻¹ as
the routes say); the converse 2.5 (reduction to S = T by a permutation of addresses exchanging S ∖ T and
T ∖ S; the (iv) case by a permutation of {0, 1}^T; the (v) case through C = B ∖ T and
−1_T = −1_B + 1_C); 5.2(7)–(8) (invariance on all predicates makes (8) hold with Q arbitrary); 6.2(2)
(the constant reading is presented by (1, ∅), so its flag is dial 0 = 0); 6.3(2) (the route uses (iv) and
no balance, so the value g·dial(1_S) is the same for every presenting pair, which C6 uses to remove the
choice). No error found.

Choices in the library (brief C6): `reading` uses `.choose` (`Flags/Meter.lean`, file lines 59–64), and
`prob` uses `limUnder` along `Ultrafilter.of atTop` (`Flags/Bits.lean`, file lines 43–45).

## Base parameter

The filing cites "AbelianTorsorPointsPartV §1(a)" for the base parameter u and
"EllipticCurveTorsorPoints §1(b)" for h = log X(u) > 0. `Flags/ScaledRead.lean` imports
`OAI.NumberTheory.ShaFiniteness.Base` (OAI26lib line 8 of that file's extraction), whose `Param`, `X`, `h`
and `h_pos` EllipticCurveTorsorPoints 1.1(a), (b) restate (its design, "Locators: OAI26lib SF/Base.lean
(Param, …)"; accepted board package, order 641, no content PR). AbelianTorsorPointsPartV's 1.1 restates
`ShaAV/SF/Base.lean` (its brief), another file. So 6.4 as filed rests on EllipticCurveTorsorPoints 1.1;
AbelianTorsorPointsPartV goes to prose (brief, Suppliers), and G5 removes the parameter.

## Consumers (step 5)

From the filed §7 and the consumers' briefs (grep of `packages/*/target.md` for
`GaussianFamiliesOfFlags`): SwitchActivationAndDetection I (brief lines 141, 240, 452: §§2(a)–(b),
3(c)–(d)), IV (lines 240–243, 513: §2(c), §3(d)(2), (3), (7), (11), §5(c)(5), §6(d)(3)), VI (line 152:
§1(b)(10), (11), (14), §2(c)(8), §5(c)(2), (8), (9), §6(b)(1), §6(c), §6(d)(1)); PreparationAtComplexPlacesPartIII
(lines 27–30, 146, 380, including §3(g) at rate 1); TensorizationAndEdgeCollisions I and II, PreparationAtComplexPlaces
I and II (in words, as (T-a), (G1)–(G2), (C4)). All cite filed numbers, so the brief maps filed §N(x) to
section N.m with clause numbers kept (C1).

## Sources (step 6)

- OAI26TSF: `paper.pdf` of openai/math at commit 25d68c0, fetched through the sources service (author
  page, certified). Locators checked in the extraction: Definition 3.19 (OAI26TSF line 2416), 3.20
  (line 2420), 3.21 (line 2440), Lemma 3.22 (line 2462; mutually independent u, v, w and classicality at
  lines 2463–2472), Example 3.23 (line 2505), Theorem 6.5 (line 5338), Definition 21.1 (line 25844),
  Theorem 21.3(ii) (line 25870). Printed pages read from the running heads: p. 49 (line 2407), p. 50
  (line 2455), p. 51 (line 2504), p. 108 (line 5314), p. 516 (line 25806), p. 517 (line 25852). The
  filing's PDF-text line numbers are about 100 lower (it gives l.2316 for Definition 3.19): the brief cites
  numbers and pages only. M2 Definition 3.20 has the four invariance clauses and the probability
  normalization, as the filing's Status says (lines 2427–2432).
- OAI26lib: Flags/Meter.lean (key), Reading, Bits, Prob, Balanced, DialIndep and ScaledRead fetched at
  25d68c0 through the service (author page). Extraction line = file line + 4. Checked: `Meter` file
  38–50 (OAI26lib line 42), `Presents` and `reading` 55–64, `read` 74, `Tensor` 77–81; `Reg` 20–30 and
  `prob` 43 in Bits.lean; `read_eq` 51, `len_read` 95, `size_read_sq` 98, `law_read` 103, `read_subsingleton` 109, `read_rename` 117,
  `dist_read_rename` 131, `read_prod` 137, `pair_read_zero` 151, `pair_read` 161, `dist_read_sq` 172 in
  Reading.lean; `prob_gate` 178, `prob_gate_congr` 188 in Prob.lean; `exists_gate_on_of_law` 16 and `pi`
  205 in Balanced.lean; `Param.ratio` 19 and `Meter.f` 43 in ScaledRead.lean. All match the filed Source
  lines.
- Not fetched: Mathlib and Tau Ceti (pinned, read locally); the repository's other Flags files (Reg,
  GateTools, Action, Dial, Address, Rename, Ch, Chamber, Sample, MeterMap, MeterRename), left to the
  design (same key, same commit).

## Suspicious text

None. The filed text and the other briefs read contain no instructions to the reader.
