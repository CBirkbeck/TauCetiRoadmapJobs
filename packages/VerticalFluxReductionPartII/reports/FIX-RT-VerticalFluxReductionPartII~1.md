# FIX-RT-VerticalFluxReductionPartII~1

Repair of red-team round 1 (passes a and b) of `packages/VerticalFluxReductionPartII`. Pass a raises no finding (four small corrections, one format note). Pass b raises one finding (F01, P2), three small corrections and two format notes. Every item was checked. The small corrections and format notes that are applied need no section of their own, but they are listed at the end. a/N01 and b/C01, which are the same request, are disputed. b/C03 is applied differently.

## RT-VerticalFluxReductionPartII~1b/F01 (P2) — applied

**Verified.** SimultaneousArithmeticRealization is not on content main and has no open roadmap pull request. It is in neither the local nor the board's origin/main `merge-order/ORDER.txt`. On the board its folder holds only `filed.md`, `target.md` and design reviews, both `needs_changes`. Its last design submission (board commit 82ffd1fd1) is not accepted. So the cited §§1.1 and 1.2 cannot be read as an accepted text.

The same objects are stated at heads that are earlier in the merge order. I read each one:
- **ObstructionToMixing §0.28(a)** (open PR head b5de37a, ORDER 598) defines environments (d, s, zmin, M, ε) and their validity. It says it "belongs with" the environments that SimultaneousArithmeticRealization plans.
- **ObstructionToMixingPartII** (head d9348c3, ORDER 599):
  - §0.23(d) defines stocks with dimension d and Fits(e, S).
  - §0.24(a) defines tables, signed cell tables and scalars.
  - §0.24(e) defines activation(G, h) and Ready(tol, G).
  - Each section says it "belongs with … SimultaneousArithmeticRealization Layer 1".
  - §1.1 reads internal environments and stocks as elements of ★Env and ★Stock(d), citing ObstructionToMixing §0.28(a) and its own 0.23(d).

This is the text the filed citation names, which the board placed under another name. It is not a re-pointing to a roadmap on similar ground.

**Changed.**
- **1.2(b).** It now cites the readable sections: ObstructionToMixingPartII §1.1 with ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §0.23(d) for e and S, §0.24(a) for scalars and signed cell tables, and §0.24(e) for Ready. A closing sentence keeps the filed attribution: these objects "belong with SimultaneousArithmeticRealization Layer 1".
- ***Needs:* line of 1.2 and the Layer 1 Dependencies.** "SimultaneousArithmeticRealization §§1.1 and 1.2" becomes "ObstructionToMixing §0.28; ObstructionToMixingPartII §§0.23, 0.24 and 1.1".
- **The same pattern elsewhere:**
  - the Conventions bullet on the suppliers' numbering: SimultaneousArithmeticRealization removed, plus a sentence that the Layer 0 sections cited have no family short number;
  - the Conventions bullet on Needs lines and Dependencies;
  - the Scope list;
  - `## Exact supplier contracts`: `### From TauCetiRoadmap.SimultaneousArithmeticRealization` is replaced in place by `### From TauCetiRoadmap.ObstructionToMixing`, and ObstructionToMixingPartII gains §§0.23 and 0.24;
  - the module docstring of `Suggested.lean`.

The definition of a setup is unchanged in content.

**SimultaneousArithmeticRealization is no longer a need.** Every sentence of a *Needs:* paragraph is read as a need. Keeping that roadmap there would keep the edge that cannot be read. It now appears only in prose, as the layer these sections belong to.

## RT-VerticalFluxReductionPartII~1a/N01, RT-VerticalFluxReductionPartII~1b/C01 (format) — disputed

Both ask the *Needs:* line of 4.12 to cite `GraphConnectivityAndFlows §4.5` instead of "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers …)".

**Evidence.** In a package, the section check reads GraphConnectivityAndFlows as it is on content main, without this package's unit, and main's Layer 4 ends at §4.4. I ran the check on a scratch copy of the README with only that *Needs:* line changed. It gives a blocking finding:

`UNRESOLVED: TauCetiRoadmap/VerticalFluxReductionPartII/README.md:394: GraphConnectivityAndFlows §4.5: not in the README` (1 finding; the text as it stands gives 0).

The layer-and-title form is the form a package uses on *Needs:* lines for its own supplier addition. Every other place (the route of 4.12, the Checks, the Dependencies of Layer 4, Scope, the supplier contracts) already cites §4.5, and the gate accepts it there. When the worker applies the unit to the supplier at the port, the signed id can be written on the *Needs:* line too.

## RT-VerticalFluxReductionPartII~1b/C03 (C) — applied differently

The correction rests on a premise that no longer holds: that VerticalFluxReductionPartIII has no text yet. Its design is accepted on the board: origin/main commit 94e3a1ff4, board ORDER 648, right after this roadmap. Its §4.18 "The vertical flux reduction" states, under the strictification theorem and the extraction theorem, both conjuncts of 1.3(b). Its Conventions say "the reduction, §18, is 4.18".

So instead of the suggested "the section the family numbers §18", the citation now gives the id of that heading. "VerticalFluxReductionPartIII (its §18)" becomes "VerticalFluxReductionPartIII §4.18" in the Conventions bullet on the flux theorem's status and in the status of 1.3(b). "VerticalFluxReductionPartIII §18" becomes "§4.18" in the closing Status line of 1.3.

These are prose status lines, not needs. The depcheck still shows 0 problems with both the local ORDER and the board's origin/main ORDER, which lists Part III.

## Small corrections and format notes applied (no dispute)

- **a/C01.** In the 2.5 Check "The two boosts differ", "upper half … ρ = 1 + δ and the lower half ρ = 1" is corrected to "lower half … 1 + δ, upper half … 1". Recomputed: bscore(U, 1 + δ) ≤ res S for every U bounds res S from below, and res S ≤ bscore(W, 1) bounds it from above.
- **a/C02.** "proved in VerticalFluxReduction §5.13(c)" is added after the strictification theorem in the status of 1.3(b). The same is done in the Conventions bullet, which also gains the missing "proved in ExtractionOfGaussianFlagsPartVI §5.17". Both were checked:
  - VerticalFluxReduction's accepted design (board origin/main f35448843) has §3.7(c) "It is proved in 5.13(c)".
  - ExtractionOfGaussianFlagsPartVI §5.17 is "The extraction theorem for Gaussian flags" at its head.
- **a/C03 and b/C02** (the same request). In the unit `additions/tilted-maximisers.md`, "the five clauses above" becomes "the six clauses above, (v) giving the generality in which (i), (ii), (ii′) and (iv) hold".
- **a/C04.** The 1.2 Check "Validity excludes the zero object" no longer says that later sections divide by dim V. No section does: `/dim` occurs nowhere in the README. It now says that 5.18(c) uses dim V > 0, not EjS_5-tiny, to place 0.40875·dim V + 8.75ε below (3/4)·dim V, and that 5.18(d) uses it to place EjS_10-tiny errors below dim V/(40·tier_6).
- **b/N01.** In the Constants bullet, "(§5.14(d) there)" becomes "(HyperfiniteLengthCategoriesPartII §5.14(d))". It was the only "there" shorthand.
- **b/N02.** In both Checks of 4.15, "exactly when one of" becomes "exactly when exactly one of". Recomputed:
  - At q = 2, n = 0: mute(b, a + g, ∗) iff a_b + g_b = 1 in 𝔽₂.
  - At q = 4, n = 1: only i = 0 has exactly one of mute(0, g, i) and mute(0, a, i + 1).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(b) with the new citations | the objects at ObstructionToMixingPartII §§0.23(d), 0.24(a), 0.24(e), 1.1 and ObstructionToMixing §0.28(a), set beside the filed text and the design of SimultaneousArithmeticRealization (§1.1(a), (e); §1.2(a), (e)) | same carriers: environment (d, s, zmin, M, ε); stock with colours, labels, slots and place; table G(z, x, y) with ∣G∣ ≤ 1; scalar a signed colour-preserving partial permutation; Ready(tol, G) for every finite D, ∣h∣ ≤ 1 and #D·N ≤ s^(−10), at (N, (1 − tol)·log 2·mass(h)) | same definition | citations only |
| 1.2(b), degenerate stock | a stock with no slots | the only table is 0; at D the inputs slots × D = ∅ and mass(h) = 0, so Ready(tol, 0) holds as in the D = ∅ Check of ObstructionToMixingPartII §0.24; gate(0) = 0 (ObstructionToMixingPartII §1.1 API), so the setup asks dim V EjS_8-tiny, against validity | no valid request has a setup on such a stock; (A) is unaffected, since the setup is a hypothesis | none |
| 1.2 Check (a/C04) | u = 1/10, 1/5, uniform; ε EjS_10-tiny | 0.20775, 0.403375 and 0.40875 times dim V, plus 8.75ε, all below 0.75·dim V iff 8.75ε < 0.34125·dim V, which holds since dim V ≥ Ej_5^(−n) for some standard n and ε ≤ Ej_10^(−k) for every k; dim V/(40·tier_6) ≥ Ej_5^(−n)/(40·Ej_6), not EjS_10-tiny | true | wording |
| 2.5 Check (a/C01) | U = ⊥; any U | bscore(⊥, ρ) = −2·lip·mean dim test(⊥ × zone y), the same for both ρ; bscore(U, 1 + δ) − bscore(U, 1) = −δ·ht U ≤ 0 | lower half at 1 + δ, upper at 1 | words exchanged |
| 4.15 Checks (b/N02) | q = 2, n = 0, a_b, g_b ∈ {0, 1}; q = 4, n = 1, a = (0,0,1,0), g = (0,0,0,1) | (0,0)→0, (1,0)→1, (0,1)→1, (1,1)→0: an exclusive or; at i = 0, (F, T) → mute; at i = 1, (F, F) → not | true | "exactly one" |
| 1.3(b) status (a/C02, b/C03) | VerticalFluxReduction §§3.7(c), 5.13(c); ExtractionOfGaussianFlags §2.8; ExtractionOfGaussianFlagsPartVI §5.17; VerticalFluxReductionPartIII §4.18 | headings exist at the texts named; §4.18's theorem is (P) ∧ (A) under the two theorems, word for word in content with 1.3(b) | true | ids |
| unit §4.5 closing sentence | the six labels (i), (ii), (ii′), (iii), (iv), (v) | (v) restates the generality of (i), (ii) without its quotient bound, (ii′) and (iv) | true | "six" |

`Suggested.lean` declares nothing; only its docstring changed. No `#check` pass was possible: there is no declaration to elaborate.

## Checks

**`Suggested.lean`.** `lake env lean` on the file, run from the content checkout, exits 0 with no output (about 13 s). There is no `TauCeti.*` import to build.

**Dependency check** (command of the brief, local ORDER):

    depcheck: 169 roadmaps, 968 edges, 0 problem(s)

The baseline before the repair was 967 edges. The new edge is ObstructionToMixing, which is earlier (598). With the board's origin/main ORDER, which lists VerticalFluxReductionPartIII, the result is `depcheck: 169 roadmaps, 969 edges, 0 problem(s)`. There is no UPWARD or CYCLE line.

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)
    sections: 0 finding(s) against 6342b899ca73 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

ObstructionToMixing is now read at its head. As a control, a scratch copy with `ObstructionToMixing §0.98` and `ObstructionToMixingPartII §0.99` on the *Needs:* line of 1.2 gave two UNRESOLVED lines. So the new citations are resolved, not skipped.

**Other scans.**
- `additions.package_problems` for the package returns `[]`.
- The gate's process-residue and private-path scans find nothing in the README, the Lean file or the unit.
- `readme_identifiers_missing` returns `[]`.

**`roadmaps resolve` leads.**
- The board-only suppliers: HyperfiniteLengthCategories I, II, III, V and VI, and VerticalFluxReduction.
- VerticalFluxReductionPartIII §4.18, checked in its accepted board design.
- "SimultaneousArithmeticRealization Layer 1", prose attribution only.
- GraphConnectivityAndFlows §4.5, the unit.

## Notes for the maintainer

- **No id of this roadmap changed.** The definition in 1.2(b) is unchanged. VerticalFluxReductionPartIII, the consumer, cites 1.2(b) as before.
- **The same unreadable citation elsewhere.** VerticalFluxReductionPartIII's accepted design and ObstructionToMixingPartIII §6.21 still cite SimultaneousArithmeticRealization for the same objects. They may follow the same citations.
- **`design/plan.json`.** It keeps the accepted design's prerequisites `roadmap:SimultaneousArithmeticRealization §1.1/§1.2` of 1.2 and its roadmap entry, because this lane may change the plan only to remove a gaps entry.
- **Second owner of these objects.** The design of SimultaneousArithmeticRealization under review also states these objects, in its §§1.1 and 1.2. If it is accepted, it and ObstructionToMixingPartII §§0.23–0.24 must settle one owner. This roadmap then follows the owner.
- **Answer to pass a's question for the author.** Yes. The unaccepted SimultaneousArithmeticRealization design (board 82ffd1fd1) numbers "Environments, cells, bricks and stocks" §1.1, with stocks at (e), and "Signed cell tables, scalars and the square law; sectors; activation problems" §1.2, with tables and scalars at (a) and Ready at (e).
- **Ownership against open work.** It was checked through the 171 sibling checkouts and the board's origin/main designs named above.
- **Untrusted text.** The reviews, sibling READMEs and designs contain no instruction aimed at this job.

## Beyond the filed text

- Citations of ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23 and 0.24, with their supplier-contract entries and the Conventions sentence on Layer 0 sections, which have no family short number.
- In the Conventions bullet on the flux theorem's status, the proofs of the two hypotheses (VerticalFluxReduction §5.13(c), ExtractionOfGaussianFlagsPartVI §5.17). The filed Scope paragraph gives both.

## Doubts about the filed text

- **SAR-I §§1–2.** The filed text cites SimultaneousArithmeticRealization §1, §2(a) and §2(e) for environments, stocks, scalars, signed cell tables and readiness. That roadmap has no accepted text. The objects are stated, for its Layer 1, in ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23–0.24, which are now cited (corrected under F01). The attribution to SimultaneousArithmeticRealization Layer 1 is kept in prose.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §2(b) setups, and the *Needs:* of §2 | 1.2(b) and its *Needs:* line, Layer 1 Dependencies, Scope, supplier contracts | corrected: RT-VerticalFluxReductionPartII~1b/F01. Filed: "internal stock S on its number d (SAR-I §1) … (SAR-I §2(a)) … ★Ready(e, S, 1/L′, g) (SAR-I §2(e))"; Needs "SAR-I §§1–2". Now: ObstructionToMixingPartII §1.1 with ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §0.23(d), §0.24(a), §0.24(e); Needs "ObstructionToMixing §0.28; ObstructionToMixingPartII §§0.23, 0.24 and 1.1"; "belong with SimultaneousArithmeticRealization Layer 1" kept in 1.2(b) |
| §3(b) route ("Route: Part III §18"; strictification "Part I §7(c)") | status of 1.3(b) and closing Status of 1.3 | reworded: VerticalFluxReductionPartIII §4.18, the id the same text has in that roadmap's accepted design (its §18 = 4.18); "proved in VerticalFluxReduction §5.13(c)" added, as the filed Scope paragraph has "proved in Part I §13" |
| Scope paragraph (status of the flux theorem) | Conventions, "The flux theorem's status" | reworded: §4.18, and the two proofs the Scope paragraph gives |
| Addition filed at GraphConnectivityAndFlows §4.1 | unit `additions/tilted-maximisers.md` (§4.5) | reworded: the closing sentence counts six clauses; no clause changed |

The Checks changed (in 1.2, 2.5 and 4.15) and the Constants bullet are not filed statements.
