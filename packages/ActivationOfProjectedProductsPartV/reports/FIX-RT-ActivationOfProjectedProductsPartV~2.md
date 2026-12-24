# FIX-RT-ActivationOfProjectedProductsPartV~2

Two red-team reviews, `RT-ActivationOfProjectedProductsPartV~2a` and `RT-ActivationOfProjectedProductsPartV~2b`. Both accept the roadmap and raise no finding.
- Pass a raises one format note.
- Pass b raises one small correction and two format notes.
- The two N01 notes are the same remark and are settled once below.

Every item was checked and applied. One witness of b/C01 is wrong, but its conclusion stands (see below). The "For the human reviewers" sections ask for no change, and none is made for them.

## RT-ActivationOfProjectedProductsPartV~2a/N01, RT-ActivationOfProjectedProductsPartV~2b/N01 (format note) — applied

Change: the 3.13 `*Needs:*` line gains §2.6, ActivationOfProjectedProducts 3.7, ActivationOfProjectedProductsPartII 2.6, ActivationOfProjectedProductsPartII 2.8 and ActivationOfProjectedProductsPartII 4.14. The clauses line under it and the Layer 3 Dependencies paragraph say the same.

Evidence. The statement of 3.13 uses notions defined in sections its line omitted:
- "the bits are typed", wire(bits) and prod(bits) are the typed families, wire and prod of 2.6 here.
- "each f(·)(r, i, x) typed on s_X(x)" and the domain Ω_E come from ActivationOfProjectedProductsPartII §2.6(b) and §2.6(a). In the Part II design (board branch `chris-x23/DESIGN-ActivationOfProjectedProductsPartII`, `design/README.md`), §2.6(a) defines studios and Ω_E, and §2.6(b) defines Typed(K, f).

The reviewers named these two. The same section has three more omissions of the same kind, so they are added too:
- "G is a foot" in (a) and (b) is a notion of ActivationOfProjectedProducts §3.7. Part I's filed §7 is "Limits, test values, valid tests and feet".
- In route (b), "agrees with" is the agreement ≡ of ActivationOfProjectedProductsPartII §2.8, "Realms, transparency and agreement".
- The problem of Â, with the range [a, b] that route (b) uses, comes from ActivationOfProjectedProductsPartII §4.14(a), which defines problems and ranges.

All five sections are reached through 3.11 and 3.12 already, so the build order does not change.

## RT-ActivationOfProjectedProductsPartV~2b/C01 (small correction) — applied

Change (Downstream consumers, last-but-one entry). Old: the collection's assemblies for the three roadmaps "reach this roadmap through SimultaneousArithmeticRealization". New: the three roadmaps state the Summary's three end results. The collection's assemblies reach those results and carry the inequality in SimultaneousArithmeticRealization's hosts. 3.14 serves the results through those assemblies, and the three roadmaps do not cite this roadmap.

Evidence. The conclusion holds:
- **RankAndOrderOfVanishing**, at the head of the open pull request that adds it: its README never mentions "activation", "SimultaneousArithmeticRealization", "ActivationOfProjectedProducts" or "hospitality". It states the rank equality in two exact forms.
- **ZerosOfEllipticLFunctions**, at the head of its open pull request: no match for any of those words either. It states that every zero of Λ(E, s) has real part 1, through tent sums.
- **Direction of supply.** RankAndOrderOfVanishing stands at line 61 of `merge-order/ORDER.txt`, before this roadmap (line 568). The filed text of SimultaneousArithmeticRealization lists "RankAndOrderOfVanishing §4.1", the effective count of primes, among its needs (`packages/SimultaneousArithmeticRealization/filed.md`). So that supply runs from RankAndOrderOfVanishing to SimultaneousArithmeticRealization.

One witness of the review is wrong. TateShafarevichFiniteness is on the content repository's main branch: `TauCetiRoadmap/TateShafarevichFiniteness/README.md` and `Suggested.lean`, added in commit 194b7d9. Its README:
- reduces the finiteness of Ш to a period bound, entered as a predicate;
- states finiteness for every number field and abelian variety as proposition (i) of its 2.1, proved equivalent to (ii)–(v) in its 2.2;
- says that the manuscript's last step lies outside it.

It mentions neither SimultaneousArithmeticRealization nor the activation inequality. So the corrected sentence is true of all three roadmaps.

The Summary already says the right thing: the assemblies carry the inequality, and SimultaneousArithmeticRealization builds the hosts that carry it. It is unchanged.

## RT-ActivationOfProjectedProductsPartV~2b/N02 (format note) — applied

Change: "§8.6.1 (p. 206)" becomes "§8.6.1 (pp. 205–206, the depths on p. 206)" in three places: 3.15 item 2, the Locators line of 3.15 and the References entry. In `sources.toml`, "Section 8.6.1 (p. 206)" becomes "Section 8.6.1 (pp. 205–206, the depths on p. 206)".

Evidence:
- The running head "205" stands at OAI26TSF line 10188, and §8.6.1 opens at line 10204, so the section opens on printed p. 205.
- The running head "206" stands at line 10237, and the depths (k − i)/(1 − b) that item 2 cites are at line 10250, on p. 206.

The version note of `sources.toml` records that the printed page numbers equal the page positions. `design/README.md` keeps the old form, because this lane does not edit the design.

## Pattern search

The N01 notes are the third round in a row with a `*Needs:*` omission of this kind. So I scanned every section at the level of notions, not only of ids. The script is in the job's scratch tools. For each section, it looks in the text before the Needs line, without the Checks and Locators, for the defined notions of the family and of this roadmap:
- problems and ranges, studios and typed signals, realms and agreement, Light;
- roots, traces, feet, start traces, H_τ, costs and mass;
- cap, crowds, Call, wire and prod, Tray, packs and digits.

It reports each notion whose defining section is missing from the line. I read every hit.

**Added** (each item is used in the section's statement or route):
- **2.6.**
  - ActivationOfProjectedProductsPartII 4.14: "A an activation problem on ι"; edge(x, y, z) in prod(f).
  - ActivationOfProjectedProducts 1.1: roots in (a) and roots(Γ).
  - ActivationOfProjectedProducts 3.6: "live … in every trace" in (b).
  - PressureLawsAndTaggedPacketsPartIV §5.10: mass(color(i)) in cap(E, A). The line now reads "§§5.10 and 5.11".
- **2.9.**
  - PressureLawsAndTaggedPacketsPartII §1.3: the costs H in Radar(H, v, C′), and "an arena of its costs" in (d).
  - PressureLawsAndTaggedPacketsPartIV §5.10: mass in route (c).
  - ActivationOfProjectedProducts 3.6: Bid_τ in (b).
  - ActivationOfProjectedProducts 4.9: Bid_start and the start trace in route (c).
  - ActivationOfProjectedProductsPartIV 3.9: Light(A, c) in route (d).
- **3.11.**
  - PressureLawsAndTaggedPacketsPartIV §5.10: mass in rate(i), and cones and p_∗ in route (c).
  - ActivationOfProjectedProductsPartII 4.14: "A a problem" and "A has range [a, 1 − a]" in (c).
- **3.12.**
  - ActivationOfProjectedProducts 1.1: roots in (f).
  - ActivationOfProjectedProducts 3.6: "τ a trace".
  - ActivationOfProjectedProductsPartII 2.8: realms in (a)–(c).
  - ActivationOfProjectedProductsPartII 4.14: the range [a, 1 − a] in (f).
- **3.14.**
  - PressureLawsAndTaggedPacketsPartII §1.3: "costs H over (S, F)" in (f). The line now reads "§§1.3 and 1.13".
  - ActivationOfProjectedProducts 1.1: roots in route (b).
  - ActivationOfProjectedProducts 3.6 and 3.7: "trace τ and foot G of τ" in (b).
  - ActivationOfProjectedProductsPartII 2.6: studios in (d)–(f).
  - ActivationOfProjectedProductsPartII 4.14: ranges in route (b).
  - ActivationOfProjectedProductsPartIV 3.9: Light(Â, …) in (a).

**Two qualifiers were wrong and are corrected:**
- **3.14.** The line marked "ActivationOfProjectedProducts 4.11 (for the second Check only)". The statement (b) itself uses H_τ, the entropy at a foot of Part I §4.11. The qualifier is dropped, and the clauses line reads "§§1.1, 3.6, 3.7, 3.8(d) and 4.11, its clause (c) in the second Check".
- **2.8.** The line marked "ActivationOfProjectedProductsPartII 4.14 (for the second Check only)". The statement uses the problem A of the beacon: e = (e_i) is indexed by its wires, and route (b) uses color(i). The qualifier is dropped, and the clauses line reads "§§1.1(a), (c), 1.2(a), 2.6(b) and 4.14(a), and §4.14(d) in the second Check". ActivationOfProjectedProductsPartIV 1.1 stays "for the second Check only": only that Check uses it.

For each changed section, the clauses line under the Needs line and the layer's Dependencies paragraph now list the same items. A second script compares every Dependencies paragraph with all Needs lines: all 16 sections agree, the Check-only items on both sides.

**Rejected hits:**
- "agree" in 1.1 and 1.4 is the ordinary word: coordinates agree, forms agree.
- The foot in 2.9's route (c) only describes what Part I §4.10(b) states, and 4.10 is on the line.
- The post in 3.11 is 2.6's definition, and 2.6 is on the line.
- "f is typed" in 3.12 is the typed family of 2.6, which is on the line.
- The terms of 3.15 describe the manuscript and the sections compared, which its line lists.

The status lines are unchanged: they name only the sections a route applies whole.

## Checks run

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartV/Suggested.lean`, run from the content checkout: exit 0, no output. The file is unchanged and declares nothing, so a `#check @name` comparison has nothing to compare.
- **Dependency check** (`gate --depcheck … --order merge-order/ORDER.txt --movable`):
  ```
  depcheck: 113 roadmaps, 511 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or moved line. The count is unchanged because every newly cited supplier (PressureLawsAndTaggedPacketsPartII and PartIV) was already a supplier of this roadmap. Edges are counted per roadmap.
- **Section check** (`gate --sections`):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
  sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Unchanged files:** `Suggested.lean`, `metadata.toml`, `additions.json` and `design/plan.json`. No gate failures were listed for this round.

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head 80c867c, "Slope sectors and their mass" | yes | mass(K) = angular(K), (b) 0 < mass(K) ≤ 1 |
| 2.6 | ActivationOfProjectedProducts 1.1 | filed §1 (no roadmap text yet) | yes | "Environments, roots, declarations and the symbol space" |
| 2.6 | ActivationOfProjectedProducts 3.6 | filed §6 | yes | "Clocks, traces, bills" |
| 2.6 | ActivationOfProjectedProductsPartII 4.14 | design §4.14(a) | yes | activation problems: X, Y, Z, sectors, edge |
| 2.8 | ActivationOfProjectedProductsPartII 4.14 | design §4.14(a) | yes | the problem whose wires index e; qualifier dropped |
| 2.9 | PressureLawsAndTaggedPacketsPartII §1.3 | open head b8bf580, "The cost class" | yes | costs C over (S, K) with flavours |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head 80c867c | yes | mass of a sector |
| 2.9 | ActivationOfProjectedProducts 3.6 | filed §6 | yes | traces |
| 2.9 | ActivationOfProjectedProducts 4.9 | filed §9 | yes | "Start traces, enlarging, independent parts" |
| 2.9 | ActivationOfProjectedProductsPartIV 3.9 | filed §9 | yes | Light (e), as the Conventions cite it |
| 3.11 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head 80c867c | yes | mass; (a) cones and p_∗ |
| 3.11 | ActivationOfProjectedProductsPartII 4.14 | design §4.14(a) | yes | problems and the range condition on q_∗ |
| 3.12 | ActivationOfProjectedProducts 1.1 | filed §1 | yes | roots |
| 3.12 | ActivationOfProjectedProducts 3.6 | filed §6 | yes | traces |
| 3.12 | ActivationOfProjectedProductsPartII 2.8 | design §2.8 | yes | a realm is a predicate Holds(x, P) with six rules |
| 3.12 | ActivationOfProjectedProductsPartII 4.14 | design §4.14(a) | yes | range [a, 1 − a] |
| 3.13 | ActivationOfProjectedProducts 3.7 | filed §7 | yes | feet |
| 3.13 | ActivationOfProjectedProductsPartII 2.6 | design §2.6(a), (b) | yes | Ω_E; Typed(K, f) |
| 3.13 | ActivationOfProjectedProductsPartII 2.8 | design §2.8 | yes | agreement |
| 3.13 | ActivationOfProjectedProductsPartII 4.14 | design §4.14(a) | yes | problems and ranges |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.3 | open head b8bf580 | yes | costs over (S, K) |
| 3.14 | ActivationOfProjectedProducts 1.1 | filed §1 | yes | roots |
| 3.14 | ActivationOfProjectedProducts 3.6 | filed §6 | yes | traces |
| 3.14 | ActivationOfProjectedProducts 3.7 | filed §7 | yes | feet |
| 3.14 | ActivationOfProjectedProducts 4.11 | filed §11 | yes | H_τ at a foot; qualifier dropped |
| 3.14 | ActivationOfProjectedProductsPartII 2.6 | design §2.6(a) | yes | studios |
| 3.14 | ActivationOfProjectedProductsPartII 4.14 | design §4.14(a) | yes | ranges |
| 3.14 | ActivationOfProjectedProductsPartIV 3.9 | filed §9 | yes | Light (e) |

The Part II design read is at the local board branch `chris-x23/DESIGN-ActivationOfProjectedProductsPartII` (commit 4f9344d); the reviewers read e5e36a7, which they cite for the same clauses. For Parts I and IV, the filed texts are under `packages/<Name>/filed.md`. Their minor ids are the filed numbers, as the Conventions say.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Downstream consumers entry: the three roadmaps do not cite this roadmap | the three READMEs, at the open heads and on main; searched for "activation", "SimultaneousArithmeticRealization", "ActivationOfProjectedProducts", "hospitality" | 0 hits in each of the three READMEs | true | sentence |
| The three roadmaps state the Summary's end results | ZerosOfEllipticLFunctions Summary; RankAndOrderOfVanishing Summary; TateShafarevichFiniteness 2.1(i), 2.2 | each states its result: zeros of Λ(E, s) on Re s = 1, rank = order at s = 1, Ш finite for all k and A | true | sentence |
| Merge order of the three | `merge-order/ORDER.txt` | RankAndOrderOfVanishing line 61, ZerosOfEllipticLFunctions line 584, this roadmap line 568; TateShafarevichFiniteness on main | the old "reach this roadmap through SimultaneousArithmeticRealization" is false for RankAndOrderOfVanishing | sentence |
| §8.6.1 pages | OAI26TSF running heads | "205" at line 10188 and the section start at line 10204; "206" at line 10237 and the depths at line 10250 | pp. 205–206, depths p. 206 | locator |
| 3.13 needs | the statement's typed, wire(bits), prod(bits), Ω_E, foot; route (b)'s agreement and range [a, b] | 2.6 here; Part II §2.6(a), (b); Part I filed §7; Part II §2.8; Part II §4.14(a) | each used; none later in the order than 3.13 (own 2.6 is in Layer 2) | needs line |
| 3.14(b) uses H_τ | (b): (1 − (b − a)·2k)·#R·#I·k·c·(D/Z) ≤ H_τ(G, output) + (2k + 1/a)(xCap + yCap − H_τ(G, (f, g))) | H_τ occurs twice in the statement; at a = b = 1/4, k = 2 the factor is 1 and the loss coefficient 8 | the statement needs Part I §4.11, so the "second Check only" qualifier was false | qualifier |
| 2.8 uses the problem | guard(d, e) with e indexed by the wires; route (b) −e_i·p_∗ ≤ 0 on dir(color(i)) | wires X ⊔ Y and color = s_X, s_Y of Part II §4.14(a) | used by the statement | qualifier |
| 2.9(d), 3.14(f) costs | "arena of its costs at v", "costs H over (S, F)" | PressureLawsAndTaggedPacketsPartII §1.3 Definition: costs C over (S, K) | used | needs line |
| Own-section order | new own edge 3.13 → 2.6 | 2.6 < 3.13 in build order; 3.11 and 3.12 already need 2.6 | no cycle; section check 0 | needs line |

## Beyond the filed text

- Needs, clauses lines and Dependencies of 2.6, 2.8, 2.9 and 3.11–3.14 now list the sections whose notions the text already uses. No statement changed.
- The last-but-one Downstream consumers entry now says how the three end-goal roadmaps relate to this one.

## For the maintainer

- **Names.** No section id, heading, statement or proposed name changed. 3.14, which SimultaneousArithmeticRealization cites, is unchanged.
- **Family citations.** The added citations of ActivationOfProjectedProducts and its Parts II and IV keep the bare form, one id per name, like the rest of the README (settled in FIX-PKG~2/F01). They take the section sign once those parts can be read by the checks.
- **TateShafarevichFiniteness** is on main. Pass b's statement that it has no text is not accurate. No change follows: the Summary names it, as the filed text does.
- **Ownership.** No new object, so ownership against open work is unchanged.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §6 | 2.6 | same statement; the `*Needs:*` line adds the sections of problems, roots, traces and mass |
| §8 | 2.8 | same statement; the `*Needs:*` line makes ActivationOfProjectedProductsPartII 4.14 a need of the statement, no longer of the second Check only |
| §9 | 2.9 | same statement; the `*Needs:*` line adds costs, mass, traces, start traces and Light |
| §11 | 3.11 | same statement; the `*Needs:*` line adds mass and cones, and problems with their ranges |
| §12 | 3.12 | same statement; the `*Needs:*` line adds roots, traces, realms and ranges |
| §13 | 3.13 | same statement; the `*Needs:*` line adds 2.6, feet, typed signals, agreement and ranges |
| §14 | 3.14 | same statement; the `*Needs:*` line adds costs, roots, traces, feet, studios, ranges and Light, and makes ActivationOfProjectedProducts 4.11 a need of the statement |
| §15 | 3.15 | same comparisons; the locator of §8.6.1 reads pp. 205–206 with the depths on p. 206 (the filed text cites it by line of the LaTeX source) |

The filed "Why it matters for the library" names the three end goals. The Summary carries them unchanged, and the corrected Downstream consumers entry agrees with it.
