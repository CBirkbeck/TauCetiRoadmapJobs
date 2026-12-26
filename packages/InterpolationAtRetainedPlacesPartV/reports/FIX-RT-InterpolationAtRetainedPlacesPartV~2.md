# FIX-RT-InterpolationAtRetainedPlacesPartV~2: repair report

## RT-InterpolationAtRetainedPlacesPartV~2a/F01, RT-InterpolationAtRetainedPlacesPartV~2b/F01 (P2) — applied

The status sentence in the Conventions now names three more exceptions:
- the assertions of 1.1(b) after its first;
- raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p) in 3.16(c);
- the two identities of 5.26(a).

Their routes now derive each one: μ(cell) > 0 with lengths in 1.1; 3.14(b) and 3.15(c) at the integral lands in 3.16(c); the pocket identities, transferred, in 5.26(a).

### Evidence

Both reviews hold. The two findings name the same sentence, so they are settled together. Checked against the library at commit 25d68c0 (the sources cache holds every file of the five folders):

- **1.1(b).** Amb/Marina/Klaxon.lean declares `Port`, `scanTime`, `Tape`, `quay`, `charge`, `horn`, `quay_floor`, `klaxon`, `klaxon_eq`, `klaxon_pull`, `klaxon_shift`, `klaxon_additive`, `klaxon_bounded` and `alarmFee` (OAI26lib extraction, Klaxon.lean lines 22–87), and nothing else.
  - No file of Marina, Tide, Radio, Lighthouse, Foyer or Probe has a lemma whose name contains quay or charge, other than `quay_floor`, `quay_crates`, `quay_time`, `dial_charge` and `safe_charge`.
  - None of these states that quay(O^I, v) is the full panel, that charge ≥ 0, or that charge vanishes for Y ≤ X.
- **3.16(c).** Amb/Tide/Raft.lean (lines 55–78) has `raft_earth` for raft on a soil. For raft₂ it has only `raft₂_le` and `raft₂_dim`; no other file mentions raft₂ at the earth.
- **5.26(a).** In Amb/Foyer/Splice.lean (lines 77–81), resonate∘splice = id is a local `have` inside the proof of `resonate_trace`. The other composite is stated nowhere: `resonate` occurs only in Splice.lean and Autograph.lean.

The three statements are true, as both reviews say, so they stay as statements: they are listed as exceptions and given a complete route.

**Repair the pattern.** I compared every clause of 1.1–5.27 with the declaration list of the 92 cached library files (Ambient's five folders and Gallery, plus Probe). The clauses checked by hand at the declaration include:
- 1.1(d) against Pays.lean: `free`, `smaller`, `enlarge`, `add`, `sum`, `chain`, `attest`, `Checks.implies` and `Checks.probe`;
- 1.2(b) against `slice` (it takes a measurable j);
- 2.11(b) against `wind_spool`, the `cast_code` field of `bull`, and `horn_on`;
- 3.15(a) against `aboard` and `together`;
- 4.17(b) against `prod` and its instance;
- 5.25(d) against `axis`, `solo`, `soloEar`, `v_dim` and `chorus`.

No further clause lacks a declaration.

## Small corrections and format notes

All were applied; none is disputed.

- **2a/C01, 2b/C03 (one correction).** 4.20(c), second sentence: raft now reads "for lands X on L with Fl ≤ X" and raft₂ reads "for grounds X with Fl ≤ X". The library's `sonar_raft` and `sonar_raft₂` (Radio/DepthChart.lean lines 39–50) take `sea ≤ X`. 4.22(a) already carries the hypothesis.
- **2a/C02, 2b/N01 (one note).** Locators of 1.1 add Amb/Marina/Crosstalk.lean (taper_nonneg, scanTime_nonneg); Locators of 2.7 add Amb/Tide/Tonnage.lean (dial_add). The other sections' declarations stand in the files their Locators name; for example, 2.8(d)'s `sees_add` is in Reception.lean.
- **2b/C01.** The Check of 2.7 now says the fee is 0 outside the primes of P only under the flow laws (PressureLawsAndTaggedPackets §1.8, Q(v, s, 0) = 0); without them the fee is the constant dialFee(p, v ↦ rate(0)). The Bonus clause needs no law.
- **2b/C02.** New *Needs:* items, each mirrored in its Dependencies sentence:
  - InterpolationAtRetainedPlacesPartII 5.28 (OffBook) on 3.16, 4.18–4.22 and 5.23–5.26;
  - InterpolationAtRetainedPlacesPartIII 5.24 (Starry) on 3.16 and 4.20;
  - 3.13 on 3.15;
  - 3.15 on 4.19.
- **2b/C04.** The routes that use Laws on a run now say where it comes from:
  - 3.13(b), 3.16(d) and 4.18(b): the first clause of the Score that OffBook contains (InterpolationAtRetainedPlacesPartII §5.28; SimultaneousArithmeticRealization §4.17(a));
  - 3.13(c): the Score in the ★Privileges that the provisions give (InterpolationAtRetainedPlacesPartII §§2.13 and 2.15; Privileges is defined in §2.13, which is added to the *Needs:* of 3.13 and to the contracts).

  Same pattern, found in the library (Marina/Humming.lean line 73, `z.score` before `sing_le`): 2.11(a), which now names the Score of OffBook too. SimultaneousArithmeticRealization 4.17 is added to the *Needs:* of 2.11, 3.13, 3.16 and 4.18. The contract for that roadmap's §4.17 now names Score(P, K0), and so does the list of what this roadmap cites.
- **2a/N01.** The route of 3.16(d) says that wait(u, a), every u(v) shifted by −a (GlobalAndLocalRegisters §3.10(c)), is the transferred delay(u, a) of 2.8(b). GlobalAndLocalRegisters §3.10 is added to 3.16's *Needs:*.
- **2b/N02.** The Check of 5.23 now reads "let o be the top precision, and let i be a nonzero pin of fleet(p) at o".

## The adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Status sentence | each exception against the library; the 92 files' declaration lists | Klaxon.lean: 14 declarations, none on charge or on the full panel. Raft.lean: `raft_earth` (soil) only. Splice.lean: `resonate_trace`, with the composite only as a local `have` | exceptions now complete | 3 exceptions added |
| 1.1(b), charge ≥ 0 | mesh p = 2, N = 10, cell 0; Y ≤ X; I empty; bar = 0 | a_0 = 1, b_0 = 2^(1/10) ≈ 1.071773, μ = 1 − 0.933033 = 0.066967 > 0. Y ≤ X: ind = 1, len = μ_P·log 1/log q = 0. I empty: 0-modules, charge 0. bar = 0: Fl = O^I and charge(Fl, O^I) = 0 | true; route now complete | μ(cell) > 0 stated |
| 1.1(b), full panel | I a point, K = ℚ | trace of O^I = T, flat lattice R^(1 × 1) = R | true | flat lattice named |
| 3.16(c), raft₂ at O^(L ⊔ L) | Laden(masts, braces) on I = L ⊔ L | 3.14(b) gives lock = flood(p, masts); SpanIso(flood(masts), pull × pull, fleet × fleet) gives image = fleet × fleet. Dimension: val(dim/unit) ≈ vol(Fl, O^(L ⊔ L)) = 2·(2·bar³) = 4·bar³ (multiple(twin) = 2), and 2·val(dim fleet/unit) ≈ 2·2·bar³: they agree | true | route written |
| 5.26(a), the identities | solo rack, T = point; negative control: big rack | put(a) = (pt ↦ a), read(s) = s(pt): read∘put(a) = a and put∘read(s) = s (funext on a point). Big rack, diagonal put, s with pockets u ≠ u′: put(read_i s) has every pocket equal, so it is ≠ s | true at solo only, as stated | route written |
| 4.20(c) without Fl ≤ X | X the zero land, i = 0 | 0 ∈ raft(X) is true, while color(0) is fixed only modulo Fl, so "eventually color(0) ∈ 0" can fail | hypothesis needed | repeated |
| 2.7 Check | no flow laws, rate(0) = c = 1, Z = 1, K quadratic | fee = Σ_v wt_K·c/Z = 2·(1/2)·1/1 = 1 ≠ 0. With the laws, c = 0 and fee = 0. Bonus: 0 + y + 0 = y | Check now true | corrected |
| Laws on a run | 3.13(b), 3.16(d), 4.18(b); 3.13(c); 2.11(a) | OffBook ∋ ★Score(P, K0), and Score = Laws ∧ Harvest ∧ Packets. Library: `lock_digit`, `relay_sees`, `relay_free` and Swell use `z.score.laws`; `lock_meter` uses `g.privileges … score.laws`; `clear` uses `z.score` | true | named |
| wait = delay | a = 0; a < 0 | wait(t, 0) = t = delay(t, 0); §5.14(vii) needs d ≥ 0 moderate, and a₋, a₊ ≥ 0 are moderate (RestrictionSpacesOfStationsPartV §1.5(d)) | true | clause added |
| 5.23 Check | top precision o | a nonzero zone has a nonzero element at the top precision (HyperfiniteLengthCategoriesPartIII §2.6(a)); field (12) at Fl gives false ⟺ true along ⊥ | true | reworded |
| New *Needs:* edges | cycles | 3.15 uses no Layer 4, and 3.13 precedes 3.15. All new supplier ids are in roadmaps earlier in the order or on the board | no cycle (section check: 0) | added |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStationsPartV §1.1 | yes (open head) | yes | mesh cells a_i = e^(iδ) ≥ 1 < b_i = e^((i+1)δ) |
| 1.1 | RestrictionSpacesOfStationsPartIV §1.1 | yes (open head) | yes | (c): len ≥ 0, len(X, Y) = 0 if Y ≤ X |
| 2.11 | SimultaneousArithmeticRealization 4.17 | filed text only (board) | yes | filed §17(a): Score(P, K0) = Laws(P), Harvest(P), Packets(P, K0/10^8) |
| 2.11 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook contains ★Score(P, K0) |
| 3.13 | SimultaneousArithmeticRealization 4.17 | filed text only | yes | as above |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.13 | yes (board design) | yes | Privileges(s): Score(P, K0) for the setup of its desk kit, and a house |
| 3.13 | InterpolationAtRetainedPlacesPartII 2.15 | yes (board design) | yes | Provisions(P) gives ★Privileges |
| 3.15 | §3.13 (own) | yes | yes | lineups and Focus(x, f, w) |
| 3.16 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | (c): wait(t, d), every t(v) shifted by −d |
| 3.16 | SimultaneousArithmeticRealization 4.17 | filed text only | yes | Score |
| 3.16 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 3.16 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (b) Starry |
| 4.18 | SimultaneousArithmeticRealization 4.17 | filed text only | yes | Score |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 4.19 | §3.15 (own) | yes | yes | halyard and braces |
| 4.19 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 4.20 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 4.20 | InterpolationAtRetainedPlacesPartIII 5.24 | yes (board design) | yes | (b) Starry |
| 4.21 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 4.22 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.24 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.28 | yes (board design) | yes | OffBook |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | (a): Sock = Π_T Satchel; the single panel has T a point |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | (a): the solo panel is the single panel |
| 5.26 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | transfer of identities of standard maps |

Two citations are in a Check, not on a *Needs:* line, as the README's Checks cite elsewhere:
- the Check of 2.7 cites PressureLawsAndTaggedPackets §1.8, which states Q(v, s, 0) = 0;
- the Check of 5.23 cites HyperfiniteLengthCategoriesPartIII §§2.6 and 2.7.

## Checks run

- **Elaboration.** `lake env lean packages/InterpolationAtRetainedPlacesPartV/Suggested.lean`, run from the content checkout: exit 0, no output. `Suggested.lean` is unchanged and declares nothing, so there was no `#check @` to compare and no Lean name changed.
- **Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 164 roadmaps, 904 edges, 0 problem(s)
```

- **Section check** (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 493e61a); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at e7d3cee); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against ba42e0f26c35 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No gate failures were listed for this round.

## For the maintainer

- No Lean name or section id changed. `additions.json` stays empty, and `design/plan.json` and `sources.toml` are unchanged. No source was fetched.
- New *Needs:* edges, all to roadmaps earlier in the order or to board texts this roadmap already cites:
  - SimultaneousArithmeticRealization 4.17 on 2.11, 3.13, 3.16 and 4.18;
  - InterpolationAtRetainedPlacesPartII 2.13 on 3.13 (also added to the contracts and to the list of what this roadmap cites);
  - InterpolationAtRetainedPlacesPartII 5.28 on 3.16, 4.18–4.22 and 5.23–5.26;
  - InterpolationAtRetainedPlacesPartIII 5.24 on 3.16 and 4.20;
  - GlobalAndLocalRegisters §3.10 on 3.16;
  - 3.13 on 3.15, and 3.15 on 4.19.
- Ownership against open pull requests: the repair adds no object. It only names where existing hypotheses come from and derives three true statements from cited sections.

## Beyond the filed text

- The routes that derive the three statements newly excepted from the library status: 1.1(b) with μ(cell) > 0; 3.16(c) at the integral lands; 5.26(a) with the identities transferred.
- The sources of Laws on a run in the routes of 2.11(a), 3.13(b)–(c), 3.16(d) and 4.18(b).
- The identification of wait with the transferred delay in 3.16(d).
- The Check of 2.7 without the flow laws.
- The *Needs:* items listed above, and the contract for SimultaneousArithmeticRealization §4.17 (Score).

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Statuses paragraph | Conventions, *Sources and status* | corrected: RT-InterpolationAtRetainedPlacesPartV~2a/F01, RT-InterpolationAtRetainedPlacesPartV~2b/F01. Filed: "Every theorem here has a declaration with a closed term at its Source line …". New: the same, with three more exceptions. Of these, only raft₂ at the integral land reads a filed clause (below); the assertions of 1.1(b) and the identities of 5.26(a) are the README's own additions |
| §1 | 1.1 | same (route of (b) completed; Locators line adds Crosstalk.lean) |
| §7 | 2.7 | same (a Check corrected; Locators line adds Tonnage.lean) |
| §11 | 2.11 | same (route (a) names the Score of OffBook) |
| §13 | 3.13 | same (routes (b), (c) name the source of Laws) |
| §15 | 3.15 | same (*Needs:* adds 3.13) |
| §16 | 3.16 | corrected: RT-InterpolationAtRetainedPlacesPartV~2a/F01, for the status only. Filed: "raft(O^L) = fleet(p); for Fl ≤ X, val(dim raft(X)/unit) ≈ vol(Fl, X ⊓ O^L), and likewise for raft₂". The README reads "likewise" to include raft₂(O^(L ⊔ L)) = fleet(p) × fleet(p). The library has no declaration for that assertion, so it is excepted and derived here; the statement is unchanged |
| §18 | 4.18 | same (route (b) names the Score; *Needs:* items) |
| §19, §21, §22, §24, §25 | 4.19, 4.21, 4.22, 5.24, 5.25 | same (*Needs:* items only) |
| §20 | 4.20 | reworded: (c) repeats Fl ≤ X for the raft and raft₂ clauses of its second sentence (raft₂ on grounds); the filed text states it once, in the first sentence. No departure |
| §23 | 5.23 | same (the wording of a Check; *Needs:* item) |
| §26 | 5.26 | same (route (a) derives the README's identities; *Needs:* item) |
