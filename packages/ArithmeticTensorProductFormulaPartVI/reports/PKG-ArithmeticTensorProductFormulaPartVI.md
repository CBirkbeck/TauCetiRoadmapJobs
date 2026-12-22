# Package report: ArithmeticTensorProductFormulaPartVI

The package is in `packages/ArithmeticTensorProductFormulaPartVI/`:
- `README.md`, `Suggested.lean`, `metadata.toml` and `sources.toml`;
- `additions.json`, with one supplier addition: `additions/multiplicative-weights-against-best-responses.md` and `.lean`.

The README is the accepted design (eight layers, 39 sections), written out with the review's notes applied. No section, clause label, Check or worked example of the design was removed or renumbered.

## Headline theorems

| headline | README | Lean | status |
|---|---|---|---|
| Short deck: for n = h + k, some (n + l + 1)·2^k mixers have penalties summing to at most 4N(k + 1) at every nonzero character | 2.5(iii) | `exists_laneMixer_deck` | stated |
| Mixed repacking: a fabric on 𝔽₂^n × 𝔽₂^l, repacked by a mixer whose total bank is at most that of every deck member, is mixed | 2.7(v) | `isMixed_repack_of_bank_le` | stated |
| The waist, for every class of pseudometrics | 5.2(e) | `dist_le_of_far_pair` | stated |
| Certificates: the potential of an outcome, and soundness from a bill | 4.2(i), 4.3(ii) | — | not statable at the pins |
| Strategies from meshes, for every class | 7.4(iv) | — | not statable at the pins |
| The waist for dual-test prices; strategies for 𝒞_ℚ under (M) | 5.2(e′), 7.4(iv′) | — | not statable at the pins |

**Certificates and strategies** quantify over moves. A move is a market and a shape with a stencil, whose rule turns the window at a base into layouts, owner maps, and the frames, pulls and routes of two plans. The statements also need the validity of the pattern with its hosting maps, quotes against a pseudometric family, fair fees and outcomes (README Layer 3). Neither Mathlib nor Tau Ceti has these carriers. The library they come from (OAI26lib) needs about 350 lines for them (Pr/Pattern, Stencil, Fee, Technique). That is a long encoding, not a few simple definitions, so the module docstring names them as not statable.

**The family's case** needs a dual-test price (ArithmeticTensorPricesPartII §8.4). That is a function on placed tensors under the transaction law, which quantifies over asymptotic spans. These are not at the pins. ArithmeticTensorProductFormulaPartIII's package says the same in its Lean docstring.

Definitions added only so the three stated headlines can be stated:
- `dyadicHead`, `dyadicHeads`, `dyadicPacket`, `PortFrame` and `LaneFabric`;
- `LaneFabric.vol`, `.rate`, `.energy`, `.packetError`, `.loss`, `.IsMixed` and `.repack`;
- `laneCharacter`, `LaneMixer`, `LaneMixer.penalty`, `IsMixerDeck`, `packScore` and `LaneMixer.bank`;
- `IsBusemannConvex`, `SatisfiesCrossingInequality` and `IsPseudometricClass`. These restate ArithmeticTensorPricesPartII 6.1–6.2 (its `IsWireMetricClass`), which a roadmap file cannot import. They live in this roadmap's namespace, so no fully qualified name repeats one of that roadmap's.

Every Lean name appears in the README (Conventions "Lean", 1.1–1.5, 2.1, 2.3, 2.5, 2.7, 5.2). Every backticked name of this roadmap in the README is declared.

## Elaboration

Command: `lake env lean` on `packages/ArithmeticTensorProductFormulaPartVI/Suggested.lean`, run from the content checkout.
- Result: exit 0, with exactly **3** warnings `declaration uses 'sorry'` (lines of `exists_laneMixer_deck`, `isMixed_repack_of_bank_le` and `dist_le_of_far_pair`) and no other message.
- Header: `module`, then `public import Mathlib.Algebra.Field.ZMod`, `public import Mathlib.GroupTheory.Nilpotent` and `public import TauCeti.Analysis.Fourier.BooleanCube.Walsh`. These come from `#min_imports`, which was removed again afterwards. The Tau Ceti module was already built.
- No `set_option`, no sorry'd data, no `#eval`.

`#check @name` was run for all 24 declarations in one scratch file, and each elaborated type was compared with its README statement.
- Every binder is explicit in its own signature: no section `variable` is used.
- The types match. One generality point: `isMixed_repack_of_bank_le` carries no hypothesis n = h + k, because a mixer exists only then. README 2.7(v) now says so.
- Nothing had to change after the comparison.

Kernel tests in the same scratch file passed (by `decide`):
- H_1 = {00, 01} in 𝔽₂²; P_1((0, 1)) = {(0, 1), (1, 1)}; P_1(0) = {0, e_0}; #H_1·2 = 4;
- P_0(x) = {x}; P_3(0) = 𝔽₂³;
- the score of a one-slot pack, 4.

`laneCharacter` is defined through Tau Ceti's `TauCeti.walsh`. Four proved scratch examples check that it equals (−1)^(w·x) at (11; 10) ↦ −1, (11; 11) ↦ 1, (01; 10) ↦ 1 and (01; 11) ↦ −1. They are not kept in the file.

The supplier addition was elaborated separately: RegretMinimizationAndEquilibria's `Suggested.lean` at main, with `additions/…lean` appended. Result: exit 0, 31 `sorry` warnings (29 old and 2 new), no other message.

## Supplier addition

**RegretMinimizationAndEquilibria §2.3, *Multiplicative weights against best responses***, at the end of its Layer 2 (two-player zero-sum matrix games). It realises the plan's `gaps` entry `multiplicative-weights-against-best-responses`. It states:
- **the multiplicative bound of Hedge** (`hedge_sum_le_mul_add`): for payoffs in [0, R], Hedge at η = ε/R with 0 < ε ≤ 1 gives Σ_t u_t(a) ≤ (1 + ε)·Σ_t ⟨p_t, u_t⟩ + (R/ε) log n;
- **rows against best responses** (`exists_rows_sum_le_of_bestResponse`): for N ≥ 1 with R log|κ| ≤ ε²vN, some N rows have column sums at most (1 + 2ε)vN.

Each is written in the supplier's style and notation (`hedge`, `OnlineAlgorithm.play`, `simplex`, `Matrix`, `⬝ᵥ`). The unit has Checks, its route derived from 1.2, and *Needs:* 1.1, 1.2 with Mathlib `Real.abs_exp_sub_one_sub_id_le` and `Real.add_one_le_exp`, both checked at the pin. It has no source line, since the derivation is visible in its route.

The supplier's `Suggested.lean` signs its sections, so the unit has a `.lean` with the two theorems. Their names are fully qualified, because the worker appends them after the namespace's `end`.

Worker checks (the worker's python):

| check | result |
|---|---|
| `additions.package_problems` | `[]` |
| `apply_package` | `[]` |
| `supplier_addition` | `[]`, ids `{}`: 2.3 accepted as is |
| `lean_addition_problems` | `[]` |

Full gate on a scratch clone with the addition applied and this folder added (`--base 30a09c9`):

```text
gate ArithmeticTensorProductFormulaPartVI: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

**Two adders of one id (review C04).** ArithmeticTensorProductFormulaPartIV's design (merge order 550, after this roadmap at 529) plans the same §2.3, with balanced splits as a further part. The second to merge renumbers its addition and its citations. Since this package states the general multiplicative bound, Part IV can cite it and add only its own part.

## The review's notes

- **C01 (2.5 *Needs:* line), applied differently.** The signed form `RegretMinimizationAndEquilibria §2.3` on the Needs line gives `UNRESOLVED: …README.md:272: RegretMinimizationAndEquilibria §2.3: not in the README`: the section overlay applies no additions. The layer form "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses)" gives 0 findings. So:
  - the Needs line keeps the layer form;
  - the exact `§2.3` stands in the route, the Status line, the Dependencies of Layer 2, Scope and ownership, and the supplier contract;
  - the full statement and route moved from the contract into the unit. The contract now holds only what 2.5 uses (rows against best responses at ε = 1).

  This departs from the brief's sign rule on that one line, and the reason is the gate line above. With the addition applied (scratch clone), the full gate passes, so the line can take `§2.3` once the unit is on main.
- **C02, applied.** Conventions now define T2 in the sense a cited roadmap of the family uses it.
- **C03, applied.** 3.6 now reads: "…the wire templates that ArithmeticTensorProductFormulaPartIV is to state; in OAI26lib the counter of the fee of a stamp ticket is the sum of its two error counters (Pr/Sale.lean, fee)". Pr/Sale.lean was read at commit 25d68c0 (fee = widths and `lo + hi`, `OAI26lib` line 42–43 of the fetched file), and the locator line, References and `sources.toml` now include it.
- **N01, applied.** 6.1 says "a nonempty finite set P", and the waist (5.2(e) and the Summary) says "a nonempty finite set S".
- **N02, applied.** The 2.2 locator line now reads: "OAI26lib has (a) as the penalty of a mixer (Pr/Greedy.lean, loss) and reaches 2.6(i) through the correlation identity instead of (c) (Pr/Discrepancy.lean, mass_corr, dispersion_eq)". Checked in the cached Discrepancy.lean (mass_corr, dispersion_eq) and Greedy.lean (loss).

## Other changes from the design

- Conventions:
  - the "Lean" bullet;
  - the class bullet names Busemann convexity, the crossing inequality and their Lean restatements;
  - OAI26lib identifiers are said to be unbackticked.
- Summary:
  - the clause "with a section on multiplicative weights that this roadmap adds" became "through multiplicative weights against best responses", which is timeless;
  - the sentence on Part I "not used directly" was dropped. It said what the roadmap does not use. The overview is now about 650 words.
- 1.3: one clause saying that every rate is the mean over the lanes of the volume of its role. This follows from the definitions (rate(b, ∗) = Σ_p mean(b, p) = mean of the load) and is how `LaneFabric.rate` is defined.
- `metadata.toml`: `topic = "math.CO"`, `core = true`. The roadmap builds port graphs, 𝔽₂-linear mixers and combinatorial moves certified by metric geometry, which is combinatorics.

## What the README could not support

Nothing of the design was dropped. Part IV and Part V stay named in prose only: they are not in the order before this roadmap. Part IV is at 550 and Part V has no design. This is as the design decided.

## Notions moved down

None beyond the design's: 𝒞-meshes are defined here (6.1). The multiplicative-weights statement is not moved down. It is added to its owner, RegretMinimizationAndEquilibria, as §2.3.

## Duplication sweep

| object | where else | decision |
|---|---|---|
| the Walsh character on 𝔽₂^n × 𝔽₂^l | Tau Ceti `TauCeti.walsh` (Analysis/Fourier/BooleanCube/Walsh.lean) | `laneCharacter` is defined as `TauCeti.walsh` of the support of w through `Equiv.sumArrowEquivProdArrow`, not restated. The design's README already identified them (2.1) |
| Walsh expansion, Plancherel, convolution; code orthogonality | BooleanFunctionAnalysis §§1.1–1.4; Tau Ceti `TauCeti.walshCoeff`, `TauCeti.sum_walshCoeff_mul_walsh`, `TauCeti.expect_mul_eq_sum_walshCoeff`, `Submodule.sum_addChar_dotProduct` | cited, as in the design (all names checked at Tau Ceti f98bd9c) |
| classes of pseudometrics and their two laws | ArithmeticTensorPricesPartII §§6.1–6.2 (open head 571f6d5) | cited in the README. Restated in Lean only (`IsPseudometricClass`), since roadmap files cannot import one another. This is the same practice as ArithmeticTensorProductFormulaPartIII's package |
| Busemann convexity | Tau Ceti has Busemann *functions* (Topology/MetricSpace/Busemann.lean), a different object | no overlap |
| the multiplicative regret bound | RegretMinimizationAndEquilibria has only the additive Hedge bound (§1.2); `roadmaps grep` finds no other owner | added there as §2.3 |
| fabrics, packets, mixers, decks, banks | not in Mathlib or Tau Ceti (grep for packet/mixer/deck objects); no roadmap on main or open head (design sweep, rechecked with `roadmaps grep -i --readme-only` for "Busemann conve", which finds only ArithmeticTensorPricesPartII and an unrelated clause of ContinuousRankLatticesAndFiltrationsPartII) | owned here |

No target was removed. Ownership against the open pull requests was checked through `roadmaps grep` and `roadmaps show` at their heads; overlaps lists none that change this roadmap or drop a cited id.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | RegretMinimizationAndEquilibria §2.3 | added by this package (unit in `additions/`); Layer 2 on main ends at §2.2 | yes | rows against best responses at ε = 1: entries in [0, R], R = (k + 1)·2^k by 2.3(i); a best row of mean ≤ v = k + 1 by 2.4; N = (n + l + 1)2^k ≥ (R/v)·ln #columns |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | additive Hedge bound, for the comparison only |
| §2.3 (addition) | RegretMinimizationAndEquilibria 1.1, 1.2 | yes (main) | yes | `simplex`, `hedge`, `OnlineAlgorithm.play` |
| 5.2 | ArithmeticTensorPricesPartII §§6.2, 8.4 | yes (open head 571f6d5) | yes | insertion at a fraction; (c) insertion for prices |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head 06f62f9) | yes | clause (f), the CN inequality for every class, status "cited" from ArithmeticTensorProductFormulaPartIII §6.1(a) |
| 5.2 | PlanarPricesInPositiveCharacteristic §4.2 | yes (new open head 031ad26) | yes | route step 1: 𝒞_K is a class |
| 6.1 | ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2 | yes (heads above) | yes | §1.2(a): d_p is a pseudometric; API: pull-backs and multiples |

PlanarPricesInPositiveCharacteristic moved from c4face1 (the review's head) to 031ad26. §1.2(a) and step 1 of the route of §4.2 were reread there and still state what is used.

## Checks

Dependency check:

```text
depcheck: 80 roadmaps, 296 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against 30a09c9fe6f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- `roadmaps resolve`: one citation found nowhere, `RegretMinimizationAndEquilibria §2.3` (line 263), which is the addition of this package. No Lean name is missing.
- `sources check`: 0 problems.

## Adversarial pass

Statements written or changed in this package. The rest of the README is the accepted design, whose rows were computed in the design report and the review. The numeric Checks of 1.4 and 2.7 and the dispersion identity were recomputed here with a Python model.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `dyadicHead`/`dyadicPacket` (1.1) | k = 2, u = 1; u = 0; u = k = 3 | H_1 = {00, 01}; P_1(01) = {01, 11}; P_1(0) = {0, e_0}; P_0(x) = {x}; P_3(0) = 𝔽₂³ (kernel `decide`). With the high coordinates cleared instead, P_1(0) would be {0, e_1} | as README | none |
| `laneCharacter` = (−1)^(w·x) | n = 1, l = 1; n = 2, l = 0 | (11;10) ↦ −1, (11;11) ↦ 1, (01;10) ↦ 1, (01;11) ↦ −1 (Lean proofs); a character on the first factor alone would give (11;10) ↦ −1 but (11;01) ↦ 1 | as README | defined through `TauCeti.walsh` |
| `LaneMixer.penalty`, `IsMixerDeck` | w = 0; k = 0; k = 1 identity | L(μ, 0) = 2^(k+1) − 1 = 7, 15, 3 (model); at k = 4, N·31 > 4N·5, so the deck condition must exclude w = 0, as it does; k = 0: L = 1, Σ = N ≤ 4N | holds | none |
| `exists_laneMixer_deck` (2.5(iii)) | n ≠ h + k; k = 0; n = h + k = 3, l = 0 | no mixer exists (cardinality 2^(h+l+k) ≠ 2^(n+l)), so the hypothesis is needed; any N mixers at k = 0; a random deck of 32 mixers of GL₃(𝔽₂) had max Σ_t L = 90 ≤ 512 | holds | none |
| dispersion identity 2.6(i) behind (v) | (h, k, l) = (0,2,0), (1,2,1), (0,3,1), (2,1,0), random mixers and integer f | #Γ·disp = Σ_w L·f̂²: 92 = 92, 13904 = 13904, 16960 = 16960, 608 = 608 | holds | none |
| `isMixed_repack_of_bank_le` (2.7(v)) | n = k = 3, l = h = 0, two bases, two directions, 30 random fabrics, μ = least-bank member; k = 0 | loss of the best repacking ≤ 663 against bounds 9920–19264 (all 30 mixed); worst member up to 1608. At k = 0 the loss is at most Σ vol² ≤ 2·energy ≤ 8·energy | holds | none |
| 1.4 and 2.7 Checks | k = 6, 7; repair at k = 7 | loss 6048 ≤ 7168; 24384 > 16384; energy 128, 256; repaired loss 192 (and 96 at k = 6) | Checks true | none |
| `LaneFabric.rate` = mean of vol | ρ = ∗; Y = ∅ | Σ_p total(b,p)/#X = (Σ_x load)/#X; #X = 0 gives 0/0 = 0 and an empty loss | agrees with 1.3 | 1.3 clause added |
| `LaneFabric.repack` | σ = id; the swap of 1 and 2 in ℤ/4 | widths unchanged; frame lanes pulled back by σ⁻¹ (the design's Check) | as 1.5 | none |
| `dist_le_of_far_pair` (5.2(e)) | a = b; zero class; Euclidean lens; ℓ∞ four points | d(a, a) = 0 < 0.999, so vacuous; zero class: hypothesis fails; lens: 0.866 ≤ 0.99; ℓ∞: d(c, y) = 1, excluded since the ℓ∞ points violate CN at o = c (design Check) | holds | "nonempty" added (N01) |
| `IsPseudometricClass` vs ArithmeticTensorPricesPartII §6.2 | field by field | pseudometric, two laws, closed, pull-back, positive multiples, insertion at t ∈ [0, 1] with d′(a, ∗) = t·d(a, b), d′(∗, b) = (1 − t)·d(a, b): the same seven clauses as its `IsWireMetricClass` | agrees | none |
| §2.3 multiplicative bound | n = 1; T = 0; ε = 1, y = 1; ε = 2, y = 2 | S ≤ (1 + ε)S; 0 ≤ (R/ε) log n; e = 2.718 ≤ 3; e² = 7.389 > 7, so ε ≤ 1 is used | holds | none |
| §2.3 rows against best responses | |κ| = 1; ι empty; R/v = 1024, |κ| = 1023 | log 1 = 0, one good row N times gives average ≤ v; ι empty makes the hypothesis false (the simplex is nonempty); N ≥ 1024·6.9305 ≈ 7097 against T ≥ 1024²·6.9305/8 ≈ 9.08·10⁵ for 1.2 | holds | none |
| 2.5 route through §2.3 | n = k = 10, h = l = 0 | R = 11·1024, v = 11, R/v = 1024, ln 1023 = 6.93, N = 11264 ≥ 7097; 2^(n+l) ≤ e^(n+l) as 2 ≤ e | holds | none |
| contract of RegretMinimizationAndEquilibria §2.3 | against the unit | same hypotheses (entries in [0, R], nonempty finite columns, 0 < ε ≤ 1, v > 0) and conclusion | agrees | nonempty added |
| 3.6 sentence (C03) | Pr/Sale.lean fee | fee = ⟨widths, lo + hi⟩ (`OAI26lib` lines 42–43 of the fetched file) | true | none |
| T2 (Conventions) | the two uses (5.2 Status, contract) | both cite ArithmeticTensorProductFormulaPartIII §6.1(a), "Status: T2" at its head | consistent | none |

## Sources

- **OAI26lib**: the locator list now includes Press/Sale. The file was fetched without `--manifest` at commit 25d68c0 (author-page, Apache-2.0); witness `OAI26lib` lines 42–43 of the extraction (fee). The entry's key, URL and hash are unchanged.
- **ATG, OAI26**: unchanged; Layer 8 only.
- **Rules on classical citations.** The roadmap is written from a formal library and two unrefereed manuscripts. Its objects (fabrics, mixers, bills, meshes) originate there. The Walsh calculus, Hedge and the CN inequality are cited to the roadmaps that own them, which carry the classical citations. The new supplier section is "proved here" from 1.2, with no new source. No text was requested; no `needs-references.toml` was written.

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Scope paragraph | Summary; Conventions; Scope and ownership | reworded, as in the design |
| What the statuses mean | Conventions ("Sources and status") | reworded; T2 is now defined, as a cited roadmap of the family uses it (review C02) |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded, as in the design; RME's addition is RegretMinimizationAndEquilibria §2.3, written by this package |
| Notation and conventions | Conventions; 1.1 | same |
| §1 (M) | 7.1 | same |
| §1 statement and route (2)–(4) | ArithmeticTensorProductFormulaPartVII (named in prose); the Remark of 7.1 | moved, as in the design |
| §2(a)–(c), (i)–(iii) | 1.2–1.4; 1.3(i), 1.3(ii), 1.1(iii) | reworded / same |
| §3(a)–(d) | 3.1–3.4 | reworded |
| §4(a)–(f) | 3.5–3.8 | reworded, for a pseudometric family with the filed form as 𝒞_ℚ; 3.6 gains the sentence on Part IV and Pr/Sale.lean (C03) |
| §5 | 4.1–4.3 | same |
| §6(a)–(j) | 5.1–5.5 | same; 5.2(e) "a nonempty finite set" (N01) |
| §7(a)–(vii), Check | 6.1–6.5 | same; 6.1 "a nonempty finite set P" (N01) |
| §8 and "On the hypothesis (M)" | 7.2–7.4 and the Remark of 7.4 | same |
| §9 and its Needs (a)–(c) | 2.1, 2.2 | same; 2.2 locator line reworded (N02) |
| §10(i), (ii) | 2.3, 2.4 | same |
| §10(iii) | 2.5(iii) | same. The filed "addition to RME after §2.2" is the new RegretMinimizationAndEquilibria §2.3 (`additions/`), with the same statement. The Needs line cites it by layer (gate evidence under C01) |
| §11 | 2.6, 1.5, 2.7 | same |
| §12(a), (b) | 8.1, 8.2 | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded, as in the design |
| Known sources | References; sources.toml | same keys; Press/Sale added to the OAI26lib locator |

## Beyond the filed text

- `Suggested.lean` with three headline theorems and their definitions.
- The supplier section RegretMinimizationAndEquilibria §2.3, stated generally:
  - the multiplicative Hedge bound for every payoff sequence in [0, R];
  - rows against best responses for every matrix, every 0 < ε ≤ 1 and every v > 0.
- Its four Checks.
- The T2 convention, the "Lean" convention bullet, and the 1.3 clause on rates as means of volumes.

## Doubts about the filed text

None new. The design's doubts stand: §1's status points to a later part; the OAI26lib statuses rest on reading, not building; and the waist inherits the status of the CN clause it cites.

## Untrusted text

Nothing in the reviews, the supplier READMEs, the open heads or the fetched Sale.lean asked for any action outside this job.
