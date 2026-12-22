# FIX-RT-ArithmeticTensorProductFormulaPartVI~1: repair of red-team round 1 (passes a and b)

Two reviews: pass a (verdict needs_changes: one finding F01, small corrections C01–C03) and pass b (verdict accepted: small correction C01, format notes N01–N03). Only `packages/ArithmeticTensorProductFormulaPartVI/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-ArithmeticTensorProductFormulaPartVI~1a/F01 (P2) — applied

The finding holds. The filed text gives its §6 (the waist included) and its §10 (the short deck) "Status: T1". Its definition of T1 is the one the README keeps: a route complete from Mathlib, the cited roadmap sections and earlier sections. The routes of 2.5 and 5.2 are complete in that sense: they cite RegretMinimizationAndEquilibria §2.3 and ArithmeticTensorProductFormulaPartII §4.5.

Changes:
- 2.5 Status: "T1 given RegretMinimizationAndEquilibria §2.3." → "T1."
- 5.2 Status: "T1 given ArithmeticTensorProductFormulaPartII §4.5 (cited there from ArithmeticTensorProductFormulaPartIII §6.1(a), T2)." → "T1."
- Conventions: the sentence "A status "T1 given X" inherits the status of X." is deleted.

The supplier's own status is still recorded where the README already gave it: the contract of ArithmeticTensorProductFormulaPartII §4.5 says "status T2 there". So the T2 bullet of the Conventions stays.

Pattern search: `grep "given\|inherit"` finds no other conditional status. The two Status lines and the Conventions sentence were the only ones. The routes were recomputed (adversarial table below).

## RT-ArithmeticTensorProductFormulaPartVI~1a/C01 (small correction) — applied differently

The review asks for `RegretMinimizationAndEquilibria §2.3` on the *Needs:* line of 2.5. I tested that form, and the section check refuses it:

```text
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartVI/README.md:272: RegretMinimizationAndEquilibria §2.3: not in the README
sections: 1 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section overlay does not apply the package's additions, and RegretMinimizationAndEquilibria on main has no §2.3 until the unit is applied. So the *Needs:* line keeps the layer form "RegretMinimizationAndEquilibria Layer 2 (its section on multiplicative weights against best responses)", which gives 0 findings. Every other mention already cites the exact id: the route of 2.5, the Dependencies of Layer 2, Scope and ownership, and the contract.

The review itself notes that the line will read `RegretMinimizationAndEquilibria §2.3` once the unit is in the supplier. That substitution is the port's. This package cannot make it while the section check reads the supplier as it is on main.

## RT-ArithmeticTensorProductFormulaPartVI~1b/N03 (format note) — not actionable in this package: a package carries the supplier unit alone

The note is true. RegretMinimizationAndEquilibria's Downstream consumers will need an entry for this roadmap and §2.3 once the unit is applied. But a board package writes an addition as the unit alone: `additions/<slug>.md` holds the unit exactly as it goes into the supplier's README, and `additions.json` holds its record. Neither file can carry a line for the supplier's lists. The consumers' entry belongs to the change that applies the unit to `TauCetiRoadmap/RegretMinimizationAndEquilibria/`, where the brief allows exactly such a line in the supplier's list of consumers.

## Small corrections and format notes applied

- **RT-ArithmeticTensorProductFormulaPartVI~1a/C02, applied.** Changed the Remark of 7.4 and Scope and ownership.
  - The Remark of 7.4 now says that ArithmeticTensorProductFormulaPartV, the family's part on classes that exclude a cube, is to do three things:
    - define when a class excludes the n-cube (the distance |s Δ t|^(1/2) on the subsets of {1, …, n} is not a member);
    - build 𝒞-meshes for such classes;
    - show that 𝒞_ℚ excludes the n-cube exactly when there is no flat over ℚ in dimension n.
  - The Scope sentence says that Part V is to define the notion and construct 𝒞-meshes for such classes, and that this roadmap uses only the definition of a mesh.
  - Checked against Part V's filed text on the board: §1(a) gives "excludes the k-cube if the distance of Q_k is not a member", with Q_k defined in its notation paragraph; §1(vi) gives "ℝ^k lies in 𝒞_ℚ exactly when (F_k)"; §2(e) gives "𝒞 excludes the k-cube exactly when ℝ^k does not lie in 𝒞".
  - Part V stays prose: it is not in the merge order, and no *Needs:* line names it.
- **RT-ArithmeticTensorProductFormulaPartVI~1a/C03, applied.** The Conventions bullet on 𝒞_K now gives the four facts next to the route step, each with its owner:
  - closed: ArithmeticTensorPricesPartII §8.4(c), compactness;
  - stable under pull-backs and positive multiples: the API of PlanarPricesInPositiveCharacteristic §1.2;
  - insertion at every fraction: the extension of ArithmeticTensorPricesPartII §8.4(c) with the triangle inequality;
  - the two laws of ArithmeticTensorPricesPartII §6.1: ArithmeticTensorPricesPartII §8.4(a).

  The bullet still names step 1 of the route of PlanarPricesInPositiveCharacteristic §4.2, and adds step 5 of the route of ArithmeticTensorPricesPartII §8.4 for ℚ. Both steps were read at the open heads (#7654 at 031ad26, #6991 at 571f6d5).

  Pattern: 5.2(e′) uses that 𝒞_ℚ is a class, so 5.2's *Needs:* line and the Layer 5 Dependencies now also cite PlanarPricesInPositiveCharacteristic §1.2. Its contract now names the Conventions and 5.2 among its uses.
- **RT-ArithmeticTensorProductFormulaPartVI~1b/C01, applied with the pattern.**
  - The Conventions sentence now reads: "the declarations of `Suggested.lean` have names of this roadmap's own, and five of them, `LaneFabric.vol`, `LaneFabric.rate`, `LaneFabric.energy`, `LaneFabric.loss` and `LaneMixer.bank`, end in the word OAI26lib uses for the same quantity."
  - The review named four names. `LaneMixer.bank` is a fifth: OAI26lib Press/Score.lean declares `bank` for the same sum of scores.
  - I compared every last component of the 24 declarations with the declarations of Press/Net.lean, Score.lean and Lane.lean at 25d68c0. Only these five coincide; for example `IsMixed`/Mixed, `packetError`/err, `packScore`/score and `LaneMixer.penalty`/loss differ.
- **RT-ArithmeticTensorProductFormulaPartVI~1b/N01, applied with the pattern.** I checked mechanically every section's own ids against its *Needs:* line, and then every *Needs:* line against its layer's Dependencies.

  | section | added to *Needs:* and Dependencies | why |
  |---|---|---|
  | 2.7 | §§1.1, 2.3, 2.5 | heads and packets in the score, mixers, decks in (v) (as asked) |
  | 7.4 | §§5.5, 6.1, 6.5 | 6.1 because (iv) speaks of a batch; the review asked for 5.5 and 6.5 |
  | 5.5 | §4.2 | its sentence "Through 4.2 with r = 0 such a move gives …" |
  | 6.5 | §4.2 | the same sentence for r = 1 |
  | 6.3 | §§1.2, 1.3 | its route cites them in parentheses |

  What remains unmatched is prose, not a need:
  - forward pointers: 1.4 → 2.7, 3.8 → 7.4 and 6.1 → 6.5;
  - the Remark of 7.1, which names 3.8(f) and 7.4;
  - BooleanFunctionAnalysis's own section numbers in the route of 2.1.

  All added ids are earlier sections, and the section check reports no cycle.
- **RT-ArithmeticTensorProductFormulaPartVI~1b/N02, nothing to change.** The design of ArithmeticTensorProductFormulaPartIV plans a RegretMinimizationAndEquilibria §2.3 too. The second to merge renumbers its addition and its citations (maintainer note below).

## Checks

Elaboration (`lake env lean` on the package's `Suggested.lean`, run from the content checkout): the file elaborates. The only messages are three `declaration uses 'sorry'` warnings, at lines 172, 192 and 252: `exists_laneMixer_deck`, `isMixed_repack_of_bank_le` and `dist_le_of_far_pair`. `TauCeti.Analysis.Fourier.BooleanCube.Walsh` was already built.

Signatures: `#check @name` for all 24 declarations in one scratch copy of the file. The elaborated types are those of the worker's signature listing, and every binder sits in its own signature. Nothing changed, as the file is unchanged.

Dependency check:

```text
depcheck: 83 roadmaps, 328 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolve: one lead, "RegretMinimizationAndEquilibria §2.3: RegretMinimizationAndEquilibria has no 2.3 (checked main)". That is this package's own addition (`additions/multiplicative-weights-against-best-responses.md`, id 2.3). No Lean names were found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (𝒞_K) | ArithmeticTensorPricesPartII §8.4(c) | yes (#6991 head) | yes | compactness of {p : d_p ≤ D}; extension along i : S → T with left inverses f, g and q ≤ (1 − t)·p∘f + t·p∘g |
| Conventions (𝒞_K) | ArithmeticTensorPricesPartII §8.4(a) | yes (#6991 head) | yes | "The wire pseudometric d_p satisfies the two laws of 6.1" |
| Conventions (𝒞_K) | ArithmeticTensorPricesPartII §6.1 | yes (#6991 head) | yes | the two laws (Busemann convexity, the crossing inequality) |
| Conventions (𝒞_K) | ArithmeticTensorPricesPartII §8.4, route step 5 | yes (#6991 head) | yes | "the wire pseudometrics of dual-test prices over ℚ on finite sets of sites form a class as in 6.2" |
| Conventions (𝒞_K), 5.2 | PlanarPricesInPositiveCharacteristic §1.2 | yes (#7654 head) | yes | (a) pseudometric; API: x ↦ c·q(g_*x) is a dual-test price with wire pseudometric c·d_q(g(a), g(b)) |
| Conventions (𝒞_K), 5.2 | PlanarPricesInPositiveCharacteristic §4.2, route step 1 | yes (#7654 head) | yes | 𝒞_K is a class for every field K, from §8.4(a), (c) and 1.2's API |
| 2.5 (Status) | RegretMinimizationAndEquilibria §2.3 | this package's addition | yes | unchanged citation; only the Status line changed |
| 5.2 (Status) | ArithmeticTensorProductFormulaPartII §4.5 | yes (#7877 head) | yes | unchanged citation; clause (f) at t = 1/2 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.5 route, Status T1 | n = k = 10, h = l = 0; k = 0; n + l = 0 | R = (k + 1)2^k, v = k + 1; at ε = 1, R·ln #cols ≤ (k + 1)2^k·(n + l) ≤ v·N = (k + 1)(n + l + 1)2^k; bound 3vN ≤ 4N(k + 1); k = 0: 3(n + l + 1) ≤ 4(n + l + 1); n + l = 0: no column | holds with the cited sections only | Status "T1." |
| 5.2 route, Status T1 | d(a, b) = 0.999, d(a, c) = d(b, c) = 1/2, d ≤ 1 | 4d(m, c)² ≤ 2(1/4 + 1/4) − 0.998001 = 0.001999, d(m, c) ≤ 0.0224 ≤ 1/20; 4d(m, y)² ≤ 4 − 0.998001 = 3.001999, d(m, y) ≤ 0.8663 ≤ 9/10; sum 0.95 ≤ 0.99 | holds | Status "T1." |
| Conventions: 𝒞_K is a class, insertion | t = 0, t = 1/2, t = 1 | q(E_a∗) ≤ (1 − t)·d(a, a) + t·d(a, b) = t·d(a, b) and q(E_∗b) ≤ (1 − t)·d(a, b); the triangle inequality d(a, b) ≤ d(a, ∗) + d(∗, b) forces both equalities; t = 0 puts ∗ at a (d(a, ∗) = 0), t = 1 at b | holds | written out |
| Conventions: pull-backs and multiples | constant map g; c = 0 excluded (positive multiples) | constant g: every object has all legs at one site, so the price and wire pseudometric are 0, a member; c > 0: wire c·d_q∘g | holds | written out |
| Conventions: closedness | d_j → d on a finite S | prices in the compact set {d_p ≤ sup_j d_j}; a limit point has wire d, since evaluation at E_ab(2) is continuous | holds | written out |
| Remark 7.4: Part V's exclusion and the 𝒞_ℚ equivalence | n = 1; n = 2 | Q_1 is two points at distance 1, a positive multiple of any nonzero member, so 𝒞_ℚ excludes the 1-cube iff all members vanish; a flat on ℝ¹ exists (pull-back of the planar price, ArithmeticTensorPricesPartII §8.4(d)), so 𝒞_ℚ does not exclude it, consistent; Q_2 = unit square corners, the distance violating the four-point condition, a member by §8.4(d) | consistent with Part V filed §§1(a), 1(vi), 2(e) | reworded as Part V's |
| Conventions: five coinciding names | all 24 declarations against Net.lean, Score.lean, Lane.lean | vol, rate, energy, loss (Net.lean), bank (Score.lean) coincide; dyadicHead/top, dyadicHeads/heads, dyadicPacket/packet, IsMixed/Mixed, packetError/err, repack/pack, packScore/score, LaneMixer/Mix, penalty/loss, PortFrame/Frame, LaneFabric/Fabric differ | 5 coincide | sentence states 5 |
| Needs additions (2.7, 5.2, 5.5, 6.3, 6.5, 7.4) | order of ids | every added id precedes the section (1.1, 2.3, 2.5 < 2.7; 4.2 < 5.5, 6.5; 1.2, 1.3 < 6.3; 5.5, 6.1, 6.5 < 7.4) or is a supplier earlier in the order (PlanarPricesInPositiveCharacteristic) | no cycle; section check 0 findings | added |

## For the maintainer

- No Lean name changed and no section id changed. Nothing another roadmap cites moved.
- Two adders of one id: ArithmeticTensorProductFormulaPartIV's design plans a RegretMinimizationAndEquilibria §2.3 too. The second to merge renumbers its addition and its citations. Part IV could instead cite this package's §2.3 and add only its balanced splits.
- When the unit `multiplicative-weights-against-best-responses` is applied to RegretMinimizationAndEquilibria:
  - the 2.5 *Needs:* line can become `RegretMinimizationAndEquilibria §2.3`;
  - the supplier's Downstream consumers can take an entry for this roadmap (2.5).

## Filed text

| filed section | where it is | verdict |
|---|---|---|
| Scope and conventions paragraphs (statuses, 𝒞_ℚ) | Conventions | reworded: the filed T1 definition kept, and the sentence "T1 given X inherits the status of X", which the filed text does not have, removed; 𝒞_K's class properties listed with their owners. The filed text takes 𝒞_ℚ as a class from Part V §1(b), which the section check cannot resolve; since the design, that content is cited at ArithmeticTensorPricesPartII §§6.2, 8.4 and PlanarPricesInPositiveCharacteristic §4.2, now with PlanarPricesInPositiveCharacteristic §1.2 for pull-backs and multiples |
| §6(e) | 5.2 | same: Status "T1" as filed (the "T1 given …" form was a departure, RT-ArithmeticTensorProductFormulaPartVI~1a/F01); *Needs:* adds PlanarPricesInPositiveCharacteristic §1.2 |
| §6(j) | 5.5 | same; *Needs:* adds §4.2 (filed §5, within the filed "§§2–5") |
| §7(c), (iii) | 6.3 | same; *Needs:* adds §§1.2, 1.3 (filed §2, within the filed "§§2–5") |
| §7(vii) | 6.5 | same; *Needs:* adds §4.2 (within the filed "§§2–5") |
| §8(iv) and the paragraph on (M) | 7.4 and its Remark | same; *Needs:* adds §§5.5, 6.1, 6.5 (within the filed "§§4–7"); the Remark names Part V as the owner of cube exclusion and of the 𝒞_ℚ equivalence, which the filed paragraph on (M) takes from "Part V §§1(vi) and 2(e)" |
| §10(iii) | 2.5 | same: Status "T1" as filed (RT-ArithmeticTensorProductFormulaPartVI~1a/F01) |
| §11(v) | 2.7 | same; *Needs:* adds §§1.1, 2.3, 2.5 (the filed "§§2, 9, 10" covers them) |

## Beyond the filed text

The explicit list of the four class properties of 𝒞_K with their owners in the Conventions; the Conventions sentence naming the five declarations whose last component matches OAI26lib's identifier; the parenthetical definition of cube exclusion in the Remark of 7.4, attributed to ArithmeticTensorProductFormulaPartV.

## Doubts about the filed text

None new.
