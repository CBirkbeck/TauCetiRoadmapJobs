# PORT-InterpolationAtRetainedPlacesPartV

## Result

- Branch: `roadmap/interpolation-at-retained-places-part-v`, from main at `98b8512`.
- Head commit: `8fe845a6f` "InterpolationAtRetainedPlacesPartV: roadmap (README, Suggested.lean, metadata)".
- Folder: `TauCetiRoadmap/InterpolationAtRetainedPlacesPartV/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changes.
- Build (`lake build TauCetiRoadmap.InterpolationAtRetainedPlacesPartV.Suggested`), rerun at the head commit: `Build completed successfully (986 jobs).`
  - Warnings: 0. The file declares nothing, so there is no `sorry` either.
- Push gate, at the head commit:
  `gate InterpolationAtRetainedPlacesPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  - The earlier run, before the commit, differed only in `dirty=1` (the folder was uncommitted).

## Draft pull request body

This roadmap serves three results that the OpenAI collection's formal assemblies reach from named inputs:
- for an elliptic curve over ℚ, every zero of the completed L-function lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- for an elliptic curve over ℚ, the rank equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The first two go through the production theorem of RestrictionToSynchronizedIntervalsPartVIII, which applies the conditional construction of interpolation data of the InterpolationAtRetainedPlaces family. The third repeats that construction with further data.

This fifth and last part of the family builds the hot realisation of the stations at a retained place. It proves the family's headline, the *performance*: under PrismAPI and WAPI, six hypotheses give Delivered. The six are the goal of the mixing obstruction, Audience, Hospitality, Uniform(K0) for some K0 ≥ 10^12, the readiness of the selection oracle and a delivery. The class arguments can be dropped, because PressureLawsAndTaggedPacketsPartIII proves both of them. On the way the roadmap builds:
- **alarm fees at a place:** the payment relation between tests and its rules, scans by a scanner panel, baffled signals that pay by the mass of their sector, and fresh chambers. These lead to the *sounding*, which bounds the alarm fee of a focused signal by the charges of a land;
- **the commands of a production:** earshot, fees and bonuses; sirens with their delays, relays and trials; crates of high depth clearing a focused alarm; and the weighing of a panel;
- **locks and rafts on a run**, with the *weight of a lock*: a lock is ⊥ at the floor, and its dimension at a land is, up to a tiny error, the number of strings times the land's volume above the floor;
- **sessions, trials, colours and the sonar**, coarsened to the deep filter, along which membership in a raft can be read off the colours;
- **the *fair boat*:** the fleet, the rafts and the deep filter are buoyant data whose boat satisfies the fairness hypothesis of RestrictionSpacesOfStationsPartVI, so every run satisfies Launch. Engagements, curtain calls and signatures then lead to Delivered through the premiere theorem of InterpolationAtRetainedPlacesPartIII.

`Suggested.lean` states nothing. None of the four headline theorems (the sounding, the weight of a lock, the fair boat and the performance) can be stated against the pinned Mathlib and Tau Ceti, and the module docstring names the carriers each one lacks.

## Dependencies that are still pull requests

**Open content pull requests** cited on the *Needs:* lines, all with the section sign. The section check read each of them at its head:
- PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV and PressureLawsAndTaggedPacketsPartV;
- ActivationOfProjectedProductsPartII;
- RestrictionSpacesOfStations and RestrictionSpacesOfStationsPartII, PartIII, PartIV, PartV and PartVI;
- GlobalAndLocalRegisters;
- InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII;
- ObstructionToMixingPartIII.

**Board-only suppliers** cited on the *Needs:* lines. None has a content pull request or a folder on main. They are cited in the bare form `Name id` (see Unresolved):
- InterpolationAtRetainedPlaces and InterpolationAtRetainedPlacesPartIV (accepted packages on the board);
- HyperfiniteLengthCategories and its Parts II, III and V (designs on the board);
- SimultaneousArithmeticRealization. It has only a filed text on the board and no line in the merge order.

**Named in prose only**, never on a *Needs:* line:
- the end-goal roadmaps: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (open pull requests) and TateShafarevichFiniteness (on main);
- RestrictionToSynchronizedIntervalsPartVIII and RestrictionToSynchronizedIntervalsPartII: board filed texts, named as consumers;
- the provers of the six hypotheses, in Scope and ownership: SamplingFromExpandingNetsPartII, SimultaneousArithmeticRealizationPartV, ArithmeticTensorProductFormulaPartX, SimultaneousNearMinimizers and GlobalAndLocalRegistersPartV;
- the homonyms in the Conventions.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the rule:
- one module docstring, "Interpolation at retained places, part V: target signatures";
- the namespace, with no declaration and no `set_option`;
- each of the four headlines named as not statable, with the carriers it lacks;
- the three Mathlib-only clauses 4.20(f), 4.21(d) and 4.21(e) named as README targets, not headlines.

It is kept unchanged. Its one import, `Mathlib.Order.Filter.AtTopBot.Defs`, exists at the pin, and the gate reports `imports=0`.

**Mechanical signature check:** not applicable. There is no declaration to run `#check @name` on.

## Supplier replacements and duplication removals

None. Nothing was replaced by a supplier citation and nothing was removed.

**Duplication sweep.** `roadmaps grep` searches main and every open roadmap pull request at its head. I searched for: stopMass, klaxon, alarm fee, Baffled, SpanIso / span isomorphism, sonar, deep filter / deep(p, o), raft / raft₂, Laden, the sounding, curtain call, resonate, Pays(, earshot and dialFee.
- Every term except three has no match outside this roadmap.
- The three exceptions:
  - "span isomorphism" matches finite correspondences in another roadmap, a different object;
  - "sonar" and "Laden" match only case-insensitively, as fragments of unrelated words. Searched case-sensitively, they match nothing.

**Shared objects are cited from their owners:**
- scanners, lands, crates and volumes: RestrictionSpacesOfStationsPartV;
- Fair, boats, buoyant data and Regatta: RestrictionSpacesOfStationsPartVI;
- commands, the zone of a bundle and the mute: GlobalAndLocalRegisters;
- runs, cables, axes, Starry, Colored, Launch, Ledger, Delivered, Premiere and Virtuosity: InterpolationAtRetainedPlacesPartIII.

**Mathlib names checked at the pin (`9a422c5`):** `Filter.atTop`, `Filter.bind`, `Filter.map`, `Filter.eventually_bind`, `Filter.eventually_map`, `Filter.eventually_congr`, `Filter.eventually_const` (needs `NeBot`), `Filter.atTop_neBot` (an instance), `Filter.inter_mem`, `IsDirectedOrder`, `MeasureTheory.measureReal_sdiff` and `Chebyshev.tendsto_theta_div_atTop`. All exist with the hypotheses the README gives.

**Tau Ceti (`f98bd9c`):** no PrismAPI, WAPI, soundstage, playhouse, klaxon or hyperfinite length category. The one "hyperfinite" hit concerns subfactors.

**Ownership against open work:** checked against main and the open roadmap pull requests with `roadmaps grep`, and against the family's board texts. The payment relation, radios, scans, scanner panels and the digit input are owned here. PressureLawsAndTaggedPacketsPartIV uses them only inline, in the route of its §3.7, which states the rebates. That roadmap is still a pull request, so the statements stay in this roadmap. The sentence at the end of 1.1 and the Scope say where they belong. No declaration of `Suggested.lean` borrows another roadmap's name, since there is none.

**Overlaps:** none.
- No open pull request changes this roadmap or drops an id it cites.
- The closest roadmap, InterpolationAtRetainedPlacesPartIII, owns what this roadmap cites from it and owns nothing this roadmap owns.
- The head of InterpolationAtRetainedPlacesPartIII moved between my standalone section check (`7305053`) and the gate run (`87c8d4d`). The gate's check against the newer head still resolves every cited id.

## Changes made at the port

1. **The remaining part of the accepted review's one small correction (C01).** The contract for HyperfiniteLengthCategoriesPartIII under `## Exact supplier contracts` read "§§2.5 and 2.7". It now reads "§§2.5–2.7 (pins, zones, the order on zones and their elements at a precision, dimension, …)". 5.23 and its Check use §2.6(a). The SimultaneousArithmeticRealization §2.7 half of C01 was already applied in the package.
2. **Section signs written where the supplier now has a content pull request.**
   - The package wrote ids of nine suppliers without the section sign on the *Needs:* lines and in the Dependencies paragraphs.
   - The first package review asked for the sign. The fix answered that those roadmaps had no content yet and the sign would be written when they did, and the accepted review agreed.
   - InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII and ObstructionToMixingPartIII now have content pull requests. Every id cited from them is a heading at their heads.
   - Several of those ids are also ids of this roadmap (InterpolationAtRetainedPlacesPartII 1.1, 1.2, 1.3, 1.5; InterpolationAtRetainedPlacesPartIII 4.16, 4.18, 4.19, 5.24, 5.25, 5.26). The content repository's tools would have read them as this roadmap's own and dropped the edges.
   - 166 items on the *Needs:* lines and in the Dependencies paragraphs now carry `§`, for example `InterpolationAtRetainedPlacesPartIII §5.21`. The Conventions bullet *Citation form* now lists only the six board-only suppliers as bare-cited.
   - The section check now reads those three roadmaps at their heads and reports 0 findings.
   - The sibling Part III port did the same.
3. **Reviewer's read of the whole README: no further change.** I recomputed every Check and witness (table below) and checked the cited supplier clauses that carry numbers:
   - PressureLawsAndTaggedPacketsPartIV §5.10, the interval mass 1/√2;
   - RestrictionSpacesOfStationsPartIV §2.9(b), the crate index q^(k·d·n_K);
   - RestrictionSpacesOfStationsPartV §§1.1, 1.2 and 1.6(h): k_A, beat(c), the floor, and vol(Fl, O^L) ≈ 2·bar³;
   - InterpolationAtRetainedPlaces §2.7: side, and the box count with u + 2;
   - HyperfiniteLengthCategoriesPartIII §2.6(a): zones other than ⊥ have nonzero elements;
   - InterpolationAtRetainedPlacesPartII §5.28; InterpolationAtRetainedPlacesPartIII §5.26; ObstructionToMixingPartIII §6.21.

   I found nothing wrong, vacuous or unsourced.

## Dependency check

```
depcheck: 164 roadmaps, 905 edges, 0 problem(s)
```

The output is the same before and after the edits. There is no UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 493e61a); InterpolationAtRetainedPlacesPartII (#9347 at cbf21e6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at e7d3cee); InterpolationAtRetainedPlacesPartIII (#9349 at 7305053); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); ObstructionToMixingPartIII (#9311 at d047899)
sections: 0 finding(s) against 98b851229486 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**The six board-only bare-cited suppliers**, checked against their board texts. Every cited id is a heading there:
- InterpolationAtRetainedPlaces: 2.7, 3.14, 5.16, 5.17;
- InterpolationAtRetainedPlacesPartIV: 1.3, 2.6, 2.11, 3.13, 4.15, 4.16, 4.17, 5.26;
- HyperfiniteLengthCategories: 2.5, 4.9, 4.10, 4.11;
- HyperfiniteLengthCategoriesPartII: 1.1, 2.6, 4.10, 5.14;
- HyperfiniteLengthCategoriesPartIII: 1.2, 2.4, 2.5, 2.6, 2.7;
- HyperfiniteLengthCategoriesPartV: 1.2.

SimultaneousArithmeticRealization cannot be checked this way (see Unresolved).

## Adversarial pass (recomputed at the port)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Witnesses (Conventions) | band (1, 2); interval [−1, 1] in Axis(1); bar = 3, n = 10^6; w = 1 | μ_b = 1 − 1/2 = 1/2; mass = ∫_(−1)^1 (1/2)(1 + x²)^(−3/2) dx = 1/√2 ≈ 0.707107 (as PressureLawsAndTaggedPacketsPartIV §5.10, Checks); scanTime = 6·10^6; side(1) = ⌈2.718282⌉ = 3, log 3 ≈ 1.098612 ≥ 1 | true | none |
| 1.1(a)–(b), charge | one stop [−1, 1], I a point, K = ℚ; T empty; bar = 0; bar > 0 with I nonempty | taper ≈ 0.707107; empty stopMass = 0, taper 0. At bar = 0: k_A = ⌈0⌉ = 0 and beat = 0, so Fl = crates_0 = O^I and the charge is 0. At bar > 0: index q_c^(#I·k_A·8·beat(c)·[K:ℚ]) > 1, by RestrictionSpacesOfStationsPartIV §2.9(b), so the charge is > 0 | true | none |
| 1.1(d), payment rules | Pays(t, 0, 0); Pays(t, t, 0); Pays(0, u, r) at y = 0 | t + y + 0 = t + y; t + y + t ≤ t + y; rate(u) ≤ r + rate(0) = r | true | none |
| 1.2 | band (1, 2), k = [−1, 1]; a_b = 0 | Λ(scope) = 0.5·0.707107 = 0.353553 (an equality, the boundary being null); at a_b = 0, 1/a_b is undefined and the slab has infinite Λ | true; negative control stands | none |
| 1.3(a) | m = 0 (truncated subtraction) | m − (m − 1) = 0 − 0 = 0, cost 0 ≤ mass(k)·μ_b·μ | true | none |
| 1.4 | w = 1; floor in place of ceiling; w = −1 | ent = 0.707107·1.098612 = 0.776836 ≥ 0.707107. With ⌊e⌋ = 2: 0.707107·0.693147 = 0.490129 < 0.707107, so the floor fails. side(−1) = ⌈0.367879⌉ = 1, ent 0 ≥ −0.707107 | true; the wrong variant is excluded | none |
| 1.5(a) | w = 0, one coordinate | sums in {−2, …, 2}: log 5 = 1.609438 ≤ 3; 2 ≤ e^1 = 2.718282; box count at u = w + 1 gives u + 2 = w + 3 | true | none |
| 1.6 | X = O^I; X = Fl; slack at w = 0 | charge(O^I, O^I) = 0, so fee = 0. At Fl the second bound is 0 ≤ scanTime·((w + 8)·taper − ent), and ent ≤ (w + 2)·taper. The route needs 3·taper and (w + 6)·taper; the bounds give 8 | true | none |
| 2.7 | [K:ℚ] = 2, a ≡ 1; p outside P | 2·(1/2)·1/Z = 1/Z (Σ_v wt_K = 1 over the [K:ℚ] embeddings into ℂ_p); earshot 0, fee = dialFee(rate(0)) = 0 under the flow laws | true | none |
| 2.8 | a = 0, d = 0 | 0 ≤ 0 in both directions; time(0) = id; Relay(id, a, a) | true | none |
| 2.9 | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 3·log 2 = 2.079442, and differences ≤ 2 < 8. Negative control: 3 > 2·log 2 = 1.386294, and −2 ≡ 2 mod 4 with |±2| ≤ e | true; negative control stands | none |
| 2.10(a) | [K:ℚ] = 2 | 2·(1/2)·2·bar·n·y/(E·n) = 2·bar·y/E; weighing by 1 instead gives 4·bar·y/E | true | none |
| 2.11(b) | ω = 0, k = 6 | 4 ≤ 6·log 2 = 4.158883; log(2e) = 1.693147 < 4.158883 | true | none |
| 3.12 | t = 0 | mute(0) = flood, meter ≈ 0, so (c) reads val 0 ≈ 0 | true | none |
| 3.13(b) | p = 2, w = 0; j = 3 and j = 2 | 3·log 2 = 2.079442 ≥ 2; 2·log 2 = 1.386294 < 2 | true at j = 3, not applicable at j = 2 | none |
| 3.14 | X = Fl; X = O^I | vol(Fl, Fl) = 0, matching lock(Fl) = ⊥; at O^I the lock dimension ≈ flood dimension, matching lock = flood | consistent | none |
| 3.15(e) | f = id; f killing a nonzero pin | SpanIso(X, id, X); dim image < dim X (rank–nullity), so not SpanIso | true | none |
| 3.16 | X = Fl; X = O^L; d = 0 | vol 0 and raft ⊥. vol(Fl, O^L) ≈ 2·bar·1·bar² = 2·bar³ (RestrictionSpacesOfStationsPartV §1.6(h)). ρ_0 = id, giving a tautology | true | none |
| 4.17–4.18 | b accessing itself; the command 0 | Relay(id, t, t); the earshot of 0 is the empty test, so the set of all specimens ∈ filter(b) | true | none |
| 4.19(a) | X the whole module; X = 0 | Same always; Same iff x = y | true | none |
| 4.20(f) | ι = ∅; ι = {a, b} an antichain; ι nonempty and directed | atTop = ⊥ (on an empty type ⊥ = ⊤), giving True ⟺ False. Ici a ∩ Ici b = ∅, so atTop = 𝓟 ∅ = ⊥, the same failure. Directed nonempty: `Filter.atTop_neBot`, then `Filter.eventually_const` | the hypotheses are needed; true with them | none |
| 4.21(d)–(e) | 𝒟 = ∅; 𝒟 = {∅}; ℓ = 1/2, t = 1/10, e = 1/100, μ(L) = 0.51, μ(L′) = 0.28 | no set, so not a filter; the family is F itself; 0.51 ≤ 0.51, 0.28 ≤ 0.28, μ(L ∖ L′) = 0.23 = 2t + 3e (`MeasureTheory.measureReal_sdiff` needs L′ measurable and μ(L) finite) | true, the bound attained | none |
| 4.22(b) | r = 1, e = 0; i = j = 0 | pen(U^(0)) = 1; 0 − 0 ∈ Y | true | none |
| 5.23 | germ ⊥; zero colouring | field (12) at Fl with a nonzero pin of the fleet: left side false (raft(Fl) = ⊥), right side true along ⊥; zero colours would force vol(Fl, O^L) ≈ 0, against ≈ 2·bar³ | both excluded | none |
| 5.24(a) | h = t | stitch(plates t, t) = t | true | none |
| 5.25(d) | big and solo racks | dim Π = res(Ej_12)·res x = unit·res x; solo: res(1)·res x = res x | true | none |
| 5.26(a) | solo rack | spliceEar = id gives pull(cable k) = pin(v, k) | true | none |
| 5.27, Delivered | swapped quantifiers; s.K0 = ★(10^12) + ε, ε infinitesimal; K0 = 10^12 | ★ is injective on ℝ, so with ∀s ∃K0 the hypothesis can always be falsified and the swapped form is empty; the K0 above is ★K for no real K; 10^12 ≤ 10^12 holds | the order ∃K0 ∀s is needed | none |
| Context (Lean) | the whole file | no declaration, so no `variable` can be lost | n/a | none |

## Unresolved

- **Six suppliers stay bare-cited** on the *Needs:* lines (`Name id`): InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartIV, SimultaneousArithmeticRealization, and HyperfiniteLengthCategories with its Parts II, III and V.
  - None has a content pull request or a folder on main, so a `§` citation could not be resolved by the section check.
  - Where a bare id is also an id of this roadmap, the tools may drop the edge: InterpolationAtRetainedPlaces 2.7, InterpolationAtRetainedPlacesPartIV 4.17, and SimultaneousArithmeticRealization 2.7 and 2.9.
  - The sign should be written when each gets a content pull request. The accepted review settled this as not actionable until then.
- **SimultaneousArithmeticRealization** has no accepted design on the board and no line in the merge order, only a filed text. The ids this roadmap cites (2.7, 2.8, 2.9, 3.15, 4.16, 4.17) are the filed §n written k.n by the family's convention: expectations that cannot be checked yet. The depcheck does not flag it.
- **The statuses "proved in the collection's Lean development"** were read from the library's files in earlier rounds. No round built the library or followed its import closure.
- **The Summary runs to about 640 words**, above the guide's "about 500 for a long one". I left it as the two package reviews accepted it: every sentence states a headline with its hypotheses or the chain to the end goal.

## Filed text

Board issue #41812. The port changes no filed statement and no filed status. Its two edits touch:
- the citation form of the *Needs:* lines and Dependencies paragraphs of most sections (InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII and ObstructionToMixingPartIII ids now carry `§`, naming the same section);
- one supplier contract (HyperfiniteLengthCategoriesPartIII §2.6).

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope (unnumbered) | Summary; Scope and ownership; 5.27 | reworded |
| Supplied to RestrictionSpacesOfStations | 5.23; Downstream consumers | reworded (the filed "RSS-VI §2" is RestrictionSpacesOfStationsPartVI §1.2) |
| Hypotheses of the headline and their proofs | 5.27(c); Scope and ownership (Boundaries) | reworded; the provers named in prose |
| Statuses | Conventions (*Sources and status*) | corrected: RT-InterpolationAtRetainedPlacesPartV~2a/F01, RT-InterpolationAtRetainedPlacesPartV~2b/F01. Filed: "Every theorem here has a declaration with a closed term at its Source line …". New: the same, with exceptions for clauses that are not library declarations (1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c), 5.27(d), the later assertions of 1.1(b), raft₂ at the integral land in 3.16(c), and two identities of 5.26(a)), each derived here |
| Owned elsewhere | Conventions; Scope and ownership | reworded; the ids re-pointed to the suppliers' own numbering |
| Notation | Conventions | reworded; the PrismAPI list kept |
| Why it matters (end goal) | first two sentences of the Summary | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 1.6 | reworded; (c) added |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; the three payment rules stated in 1.1(d) and cited in 2.9 (moved); the filed "(PL-IV §7(2))" carried as RestrictionSpacesOfStationsPartV §1.1, with its origin in PressureLawsAndTaggedPacketsPartIV §3.7 named beside it |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded; the span-isomorphism properties lettered (e) |
| §16 | 3.16 | corrected: RT-InterpolationAtRetainedPlacesPartV~2a/F01, for the status only. Filed: "raft(O^L) = fleet(p); for Fl ≤ X, val(dim raft(X)/unit) ≈ vol(Fl, X ⊓ O^L), and likewise for raft₂". The README reads "likewise" as including raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p), which the library does not declare, so it is excepted from the library status and derived here. The statement is unchanged |
| §17 | 4.17 | reworded; the filed "port" and "horn" written "register" and "naming" |
| §18 | 4.18 | reworded |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded; (f) added; (c) repeats Fl ≤ X for the raft and raft₂ clauses |
| §21 | 4.21 | reworded; (d) and (e) added |
| §22 | 4.22 | reworded |
| §23 | 5.23 | reworded; (a) and (b) as filed, under PrismAPI and WAPI (filed Notation); (c) added |
| §24 | 5.24 | reworded; (b) under PrismAPI and WAPI (filed Notation) |
| §25 | 5.25 | reworded |
| §26 | 5.26 | reworded |
| §27 | 5.27 | reworded; (a) and (b) under PrismAPI and WAPI (filed Notation); (d) added |

No row is `NOT CARRIED`. The filed citations of other roadmaps are carried by name and section.
- The filed "Part n §m" of this family is written with the family's k.n ids: the minor id is the filed number.
- The six board-only suppliers stand on the dependency lines in the bare form `Name id`, which names the same roadmap and section.

## Beyond the filed text

Unchanged from the package:
- the vocabulary of scanner panels, radios and scans in 1.1;
- the clauses 1.6(c), 3.15(e), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d);
- the routes deriving the later assertions of 1.1(b), raft₂ at the integral land and the identities of 5.26(a);
- the Checks, the list of homonyms, Downstream consumers and the supplier contracts;
- the counterpart locators of 1.4, 2.8, 2.9, 5.23 and 5.27.

Added at the port: the subject "the order on zones and their elements at a precision" in the contract for HyperfiniteLengthCategoriesPartIII §2.6, which 5.23 and its Check already used. No mathematical statement was added.

## Doubts about the filed text

Carried from the package, still held:
- **Statuses.** The filing says every theorem is proved in the collection's Lean development.
  - Earlier rounds found the declarations at the locators, under the class arguments shown (for example `perform` with `[PrismAPI] [Spectrum.WAPI]` and the six hypotheses).
  - The import closures were not checked for `sorry`, and the library was not built. I did not open the library at this port.
  - The statuses stay as filed, except where a finding corrected them (rows Statuses and §16 above).
- **PrismAPI in §§23, 24(b), 26(b) and 27(a)–(b).** The filed statements say "Under WAPI". The filed Notation lists these sections among those that take PrismAPI. The README states them under both, following the Notation.
- **SimultaneousArithmeticRealization.** The filing cites its sections as §15(e), §16(a) and §17(a). With no accepted text, the README's k.n ids (3.15, 4.16, 4.17) are an expectation.

No plain slip was corrected.

## Untrusted text

No passage of the inputs, supplier texts or tool outputs asked for an action outside this job.


Pull request: #9376 (roadmap/interpolation-at-retained-places-part-v at 8fe845a)
