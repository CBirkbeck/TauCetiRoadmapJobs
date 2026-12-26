# DESIGN-ObstructionToMixingPartII

## What the design covers

`packages/ObstructionToMixingPartII/design/README.md` and `design/plan.json`: 4 layers, 22 sections (21 targets and the comparison 4.22), 51 Checks, 0 gaps. The ids are the filed numbers (triage C1): §§1–7 → 1.1–1.7, §§8–10 → 2.8–2.10, §§11–15 → 3.11–3.15, §§16–21 → 4.16–4.21, §22 → 4.22; filed clause letters are kept, and the triage's G1 adds the general clause 4.17(a) beside the filed statement, now 4.17(b). The Conventions carry the table from every filed § to its id, for the citers' triages (ObstructionToMixingPartIII, InterpolationAtRetainedPlacesPartIII, VerticalFluxReductionPartII and PartIII).

- **Layer 1** (actions of a stock and panel activation): actions (1.1, with a small API); closure of scalars and signed cell tables (1.2); pieces, panels, packs (1.3); weights (1.4); frame boxes (1.5); panels at frames (1.6); the certificate of a pack and the first headline, panel activation 1.7(c).
- **Layer 2** (the finite stock of a stage): layers, nodes, shares, forks, batches, slots and their counts (2.8); tags and cells (2.9); light, flash and cable bricks, the stock of a stage and its fit 2.10(c).
- **Layer 3** (packed cable lines and ready gates): bobbins, lines and drum panels (3.11); bridges (3.12); masks, attics, halls (3.13); padded parades (3.14); the walk (3.15).
- **Layer 4** (stakes, switches and baskets): stakes (4.16); switches and diagonal masks, for every stock (4.17(a)) and on stock(p) (4.17(b)); baskets (4.18); stakes of scenes (4.19); clips, flags and heads (4.20); balance and the chosen suite (4.21); the comparison with the manuscript (4.22).

Design decisions:

- **The medium is a parameter.** The nodes of 2.8 carry a lane of a medium, so every object of Layers 2–4 depends on a medium of the stage. ObstructionToMixing §5.26 defines media by axioms, chooses one in §5.26(a) and proves §§5.26(b)–(d) and 5.27(c) for every medium (§§5.26(e), 5.27(d)). Layers 2–4 fix a medium with the stage and hold for each one; the library's chosen medium is an instance (triage C7). Every route was checked to use only the axioms and those clauses.
- **Up and Close are SimultaneousArithmeticRealization §1.3's**, as filed. ObstructionToMixing §0.28 states the same two notions; the Conventions say that cited results of ObstructionToMixing are read with them. The filed citation is not re-pointed.
- **Boards are written s**, as in ObstructionToMixing and in the filed text; the Conventions say how the board s and the constant s = exp(−n^40) are told apart. The certificate parameter s^(−100), which the filing also calls P, is written θ, so that P keeps naming the piece and the dial.
- **Signed citations** of every family member on the Needs lines (`SimultaneousArithmeticRealization §1.2`, `ObstructionToMixing §§1.1, 1.3 and 5.26`, `HyperfiniteLengthCategoriesPartIII §3.12`), never the bare form. The section check therefore lists the board-only members as UNRESOLVED (section "Section check" below).

## Suppliers and where they were read

| Roadmap | State | Read at | Ids used | All cited ids present with the content used |
| --- | --- | --- | --- | --- |
| ObstructionToMixing | accepted board design, merge order line 597; package at board pull request 46134 (head 9ee11cf, review needs_changes) with the same headings | `packages/ObstructionToMixing/design/README.md` on board main, and the package README at 9ee11cf | §§1.1–1.3, 1.5–1.7, 2.8, 3.13–3.15, 3.17, 3.18, 4.19–4.21, 5.24, 5.26, 5.27 (and §0.28 in prose) | yes; its Downstream consumers list exactly these for this part |
| SimultaneousArithmeticRealization | three open board design submissions (pull requests 45010 at 82ffd1f, 45053 at 0a2018a, 45034 at d96a925), none accepted, not in the merge order | the README of 45010 at 82ffd1f; the other two compared heading by heading | §§1.1–1.6 | yes; identical Layer 1 headings in all three; its Downstream consumers name this part for 1.1–1.6 |
| ActivationOfProjectedProductsPartII | open roadmap pull request #8982 (head 63c359e), merge order line 596 | `roadmaps show` at that head | §4.14(a), (c), (e) | yes |
| PressureLawsAndTaggedPacketsPartIV | open roadmap pull request #8422 (head 9924448), merge order line 561 | `roadmaps show` at that head | §5.10 | yes |
| HyperfiniteLengthCategories | accepted board design, merge order line 528 | `packages/HyperfiniteLengthCategories/design/README.md` | §§2.4, 2.5, 4.9, 4.10 | yes (§5 → 2.5, §§9–10 → 4.9–4.10 by its numbering) |
| HyperfiniteLengthCategoriesPartII | accepted board design, line 526 | its design README | §1.2 (and §5.14(e) in prose) | yes (§2 → 1.2, §14(e) → 5.14(e)) |
| HyperfiniteLengthCategoriesPartIII | accepted board design, line 529 | its design README | §§1.2, 2.4, 3.9, 3.12 | yes (§2 → 1.2, §4 → 2.4, §9 → 3.9, §12 → 3.12); composition order of maps checked in the library: Hom.comp g f is g after f |

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Up/Close witness (Conventions) | (0, 2, 1), (log 2, 2, 1) | 2 ≤ e^0·1 false; 2 ≤ e^(log 2)·1 = 2 true | convention pinned | witness in Conventions |
| Product order (Conventions, 1.1) | two slots of one colour, a(1, 0) = 1, b = diag({0}) | mul(a, b)(1, 0) = a(1, 0)·b(0, 0) = 1, so mul(a, b) = a; mul(b, a)(z, x) = b(0, 0)·a(0, x) = 0 | order of 1.1's law pinned; library Hom.comp g f = g∘f | witness and Check |
| 1.1 actions | V = 0; gate ≡ 0; scalar ≡ id on V ≠ 0 | on V = 0 every map is 0 = id, all laws 0 = 0; gate ≡ 0 makes every gate law 0 = 0; additivity at a = b = 0 gives scalar(0) = 2·scalar(0), so scalar(0) = 0 ≠ id | definition does not force nonzero gates (activity is ObstructionToMixingPartIII's hypothesis) | API (scalar(0) = 0, negation, three-fold composite) and four Checks |
| 1.2 closure | identity + identity; v joining two colours; 0 and −u | diagonal entry 2 > 1; mul(identity, v) = v crosses colours; entries of −u keep absolute value and place | holds; identity, products and (d) already in SimultaneousArithmeticRealization §1.2's API | (c) in part and (d) cited there; two Checks |
| 1.3(d) packs | empty family; two pieces sharing input x with edges (x, y, z), (x, y′, z′); panel with I = ∅; K a point | empty union packed with table 0; the union's edge (x, y′, z′) is not an edge of the first piece; (cols) gives #{j : tile j = u} ≤ s^21000·0 = 0, so J = ∅ and (full) forces P_x = ∅ | holds; splitness necessary | three Checks |
| 1.4 weights | X = {x}, Y_1 = Y_2 = {x}; a stock with no slot | c < 2c; weight(all) = 0 without a slot | positivity needs Fits (in scope) | two Checks |
| 1.5 frames | z = 0; d = 1000, s = 10^(−6); t_a = 2 | radius(0) = 0 and dens(0) = κ/0 = 0, Close(s^498, 0, 0) true, radius(0) > 0 false; (d + 8)·s^500 = 1.008·10^(−2997) ≤ s^498 = 10^(−2988); abs(2·2 − 1) = 3 > ε·s^50 | holds under z > 0 and abs(t_a) = 1 | three Checks; (c)'s inequality (1 − s^4/4)(1 − s^100) ≥ 1 − s^4/2 checked: it reduces to s^4/4 ≥ s^100 − s^104/4 |
| 1.6 panels at frames | t = 10; t = s; H = ±1 | (1 + t)·z ≤ 11·M ≤ M/s^10 as 11 ≤ 10^60; t·z ≥ s·zmin ≥ s^10·zmin; abs(τ^H_0) = 1 ≤ s^(−3) | holds | two Checks |
| 1.7 certificate and panel activation | D = ∅; s = 10^(−6); t = 1/2; the empty piece | no lanes, claim 0 = mass; q = 10^(−12), h_e = ε·10^(−60) ≤ q, δ = ε·10^(−120) ≤ q·h_e = ε·10^(−72), θ = 10^600 ≥ 10^12, 7 axes; (3/2)^7·(3/2) = (3/2)^8 ≈ 25.63 for every exponent k; the zero table: every valid block with I, J nonempty has R nonempty (row clause) and members of E-related groups give an edge, so every valid certificate claims 0 < (1 − tol)·log 2·mass(h) | holds; the weight hypothesis is necessary (it fails for P_x = ∅) | four Checks; chain constants s^100 + s^498 + 2(d + 6)·s^4 ≤ 4·s^3.5 + 2·s^100 ≤ s², s^498 + s² ≤ s/4, 10^4·s² ≤ s/100 checked at s ≤ 10^(−6) |
| 2.8 layers and slots | L = 1/32 (not a stage); j = 1; the counts | H = 1 > 17/32; echo_1 = 65536 = 4^8; (s^480/2)·(3/5)·s^(−500) = 0.3·s^(−20) ≥ 1; ν ≤ (5/3)·s^(−500) + 1 ≤ s^(−10000); nodes ≤ zmin^4, shares ≤ zmin^13, forks ≤ zmin^321, batches ≤ zmin^450, slots ≤ zmin^420 + zmin^460 | holds for stages (L ≥ n^(5·10^6)) | counts written out (status T2 kept); three Checks |
| 2.9 tags and cells | base shape; layer 3; step along blue; full(blue) | paint(base) = (0, 1, w, 0, 0, 0); paint_3 = (0, 0, 1, 0, 0, 0); paint(t) = (0, 1, w, 1, 0, 0) = paint(base) + stripe(blue); 47·n^100 ≤ n^140 ≤ n^200 = d | holds | two Checks |
| 2.10 stock and fit | cable (x, x, a); the dummy; active tag 0 with shift at H | plug shifts 0 and widths (z/z − 1)·w = 0 < 1/M, not good, dummy used; dummy abs(σ_1) = 1, σ_0 = 0; with shift 1 at H the clause of Fits on H fails; labels ≤ 6·zmin^1000 + zmin^500 ≤ 7·zmin^1000 ≤ M; T_r ≤ 40400·K ≤ s^(−10000) | holds | T2 side conditions written out (statuses kept); three Checks |
| 3.11 lines | sl(X) = ∅; tag difference 0 | Close(s^10, 0, #sl(Z)) gives #sl(Z) ≤ e^(s^10)·0, so 0; abs(σ_a) = 0 | holds; the unit tag step is needed | two Checks |
| 3.12 bridges | the weight ratio; payloads without replicas | H/(H − 1) = 1 + 1/(H − 1) ≤ 1 + 1/(2L) ≤ e^(1/(2L)) since H − 1 ≥ 16L − 1 ≥ 2L; payload(hub cell j) = 4^(−8j)·payload(hub cell 0) | holds | two Checks |
| 3.13 attics and halls | the three level ratios | P ∈ [3/2, 5/2], 4/P ∈ [8/5, 8/3], 4 = P·(4/P); jumps 1/2–3/2, 3/5–5/3 and 3, all in [1/4, 10]; tag 1: 0 → 1 → 0 | holds | two Checks |
| 3.14 parades | X = Z = ∅; a star using a cable of down(j, u) | the march; the cable lies in two constituents, not split | holds; the clause on cables is necessary | two Checks (filed one kept) |
| 3.15 walk | the march | over(j) joins two empty attics; every entry joins a hub slot and a stage slot of one node | holds | one Check |
| 4.16 stakes | stake(all); the coin from below | #shares/(2·#shares) = 1/2; Σ_s stake ≤ A²·2·coin gives coin ≥ 1/(4A²), and 4A² ≤ A³ at A = 2^20000 | holds; normalisation sh/#shares would give 1 | two Checks |
| 4.17 switches | swap of two slots of one colour; swap across colours; empty switch | op(π)² = identity on {1, 2} = diag(src); op(π) joins two colours, not a scalar; op = 0 = diag(∅) | holds; the library states only the stage case | general clause 4.17(a) (triage G1); three Checks |
| 4.18 baskets | b = c = ∅; four shares, b = {1, 2}, c = {3} and b = {1, 2, 3}, c = {2, 3} | empty switch; a = {1, 2, 3}, #a = 3 = #b + #c; a = {3}, #a = 1 = #b + #c − 4 | holds; Advance adds sizes modulo #shares | two Checks (filed one kept) |
| 4.19 stakes of scenes | N = 2^40 | 2·10^7 ≤ 1.1·10^12; (log 2)^3 ≈ 0.3330 ≥ 2/N; the full-fog identity expanded both ways | holds | two Checks |
| 4.20 clips and flags | k = n with T true; k = 0 | stake(scene u)·1·1; 0 = 0; C_r/I_r ≤ 2/rows gives stake(input) ≤ 1/rows ≤ A/rows | holds (filed bound weaker than provable) | two Checks |
| 4.21 balance | the atlas range; the lost stake; a mean over an empty set | (3/5)·s^(−500) ≥ s^(−450) as 3/5 ≥ s^50; (1/2)·1·A^(−120) ≤ A^(−100); the mean of nothing is 0 and Close(a, 0, y) fails for y > 0 | holds; passes are nonempty (bypass ≥ 1) | three Checks; (d) as an existence statement in the Lean plan |
| 4.22 comparison | the seven lines against OAI26TSF | Definition 8.5 at OAI26TSF line 8346, 8.6 at line 8371, 8.7–8.9 at lines 8397–8421, Theorem 12.9 at line 16847 with its rank requirements at line 16863, §12.4.2 at line 16979 with the link tag at line 17004, "Lengths of repeated copies" at line 17191 | each difference holds at its page | printed numbers and pages only |

Context: 1.4, 1.6 and 1.7 need Valid and Fits and have them in their statements; 1.5 needs Valid; 1.2 and 1.3(d) need neither (the library's Closure.lean and Pack.lean carry no validity hypothesis). Layers 2–4 have p and its medium fixed by the Conventions. Generality: Layer 1 holds for every valid environment, stock, pack and tolerance; Layers 2–4 hold for every stage and medium (the library: the chosen medium); 4.17(a) for every stock. Duplication by object: no other owner of actions, pieces, panels, packs, bobbins, parades, stakes or baskets on main, in the 524 open roadmap pull requests (`roadmaps grep` for "packed piece", "bobbin", "parade", "panel activation", "drum panel", "action(s) of a stock": no match; "basket" and "partial bijection" match other objects of SimultaneousFeasibilityOfPrices, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormula and AmenableGroups), in the pinned Mathlib (only the carrier `PartialEquiv`) or in the pinned Tau Ceti (no partial-permutation matrices; `PartialEquiv` appears only in topology and model theory). The overlap with SimultaneousArithmeticRealization §1.2 is handled by citation (1.2(c), (d)).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

None. Two statements belong with SimultaneousArithmeticRealization §1.2 (the closure laws 1.2(a)–(c) not in its API, and the switch calculus 4.17(a)); that roadmap is a board design, neither on main nor in a pull request, so no supplier addition can be asked of it, and both are filed statements of this roadmap (4.17(a) by the triage's G1). They are stated here, and Scope and ownership says where they belong.

## Ownership against open pull requests

Checked against the 524 open roadmap pull requests with `roadmaps grep` (above) and `roadmaps list`: ActivationOfProjectedProductsPartII (#8982), PressureLawsAndTaggedPacketsPartIV (#8422), SamplingFromExpandingNets (#9158), SamplingFromExpandingNetsPartII (#9109) and SimultaneousArithmeticRealization Parts II–V are open; none states an object this roadmap owns. `roadmaps overlaps ObstructionToMixingPartII` answers that no such roadmap is on main or in a pull request yet, as expected at the design stage; no cited id is dropped by an open revision (APP-II and PL-IV are new roadmaps at their heads, and the ids cited were read there).

## Sources

- OAI26TSF (key kept): pp. 169–170, 338–345 read in the cached extraction; page markers equal printed pages there (running heads "Finiteness of Tate–Shafarevich groups 169" at line 8345 and "338" at line 16813).
- OAI26lib (key kept): the cached extraction is Housing/Activate.lean; the other files were found in the sources cache by their raw-URL header, and the fourteen not yet cached (Housing/Closure, Sums, Weight, Frame, PanelFrame, Canon, DeclareACT, Block, Cert; Geo/Population, Paint, Booth, Lights, Bobbin), with Geo/Inventory once more, were fetched through the sources service into scratch manifests, author-page, at commit 25d68c0. The 33 files named at the sections of the README were read (Geo/Sample for the hypotheses Atlas and regular only); none contains `sorry`, `admit` or an axiom. Geo/Relative.lean (relative, from NeedsSampling to Goal) and Production.lean (production, which applies Geo.relative to the sampling theorem) were opened for the Downstream consumers paragraph.
- Manifest: keys unchanged; cited_for moved to the README ids ("4.22" for OAI26TSF, 1.1–4.21 for OAI26lib), the library locator names the sections by id and adds Geo/Sample, and the version note of OAI26lib says that every named file was read. `gates.manifest_text_problems` returns [].
- Sources that could not be read: none. No `needs-references.toml` was written.
- **Statements new with the collection.** The README's References are the collection's two texts only. Every statement of 1.1–4.21 is new with the collection, as are the objects they are about; no classical theorem is used beyond finite sums, floors and ceilings, partial equivalences and finite cardinalities, which are Mathlib's, so no classical citation was looked for.

## Dependency check

```
candidate: ObstructionToMixingPartII is not in the merge order yet; checked as if placed after ObstructionToMixing (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 790 edges, 0 problem(s)
```

No UPWARD or CYCLE line. SimultaneousArithmeticRealization is in no merge-order line, so the check does not place it; once its design is accepted and inserted (after its own suppliers, among them ActivationOfProjectedProductsPartV and PressureLawsAndTaggedPacketsPartX, lines 600 and 605), this roadmap belongs after it.

## Section check

`gate --sections` against content main b32ad6460: 90 findings, all `UNRESOLVED: … no roadmap has that name`, for the five family members that are board designs: ObstructionToMixing (47 citations), SimultaneousArithmeticRealization (34), HyperfiniteLengthCategories (4), HyperfiniteLengthCategoriesPartII (1), HyperfiniteLengthCategoriesPartIII (4). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. ActivationOfProjectedProductsPartII and PressureLawsAndTaggedPacketsPartIV were read at the heads of #8982 and #8422 and resolve.

Simulation: a shared clone of content main with the five design READMEs added under `TauCetiRoadmap/<Name>/README.md` (ObstructionToMixing, the three HyperfiniteLengthCategories parts from board main, SimultaneousArithmeticRealization from pull request 45010 at 82ffd1f) gives `sections: 0 finding(s)`. Negative control on a scratch copy with two ids changed (`SimultaneousArithmeticRealization §1.92` on the Needs line of 1.2, `ObstructionToMixing §5.97` on that of 4.20): exactly those 2 findings, "not in the README". The 90 lines are therefore sequencing: they clear when those designs reach main or open pull requests, with no edit here. The bare form would hide them and lose the edges, so it is not used.

## Other checks

- `design.validate_plan`: [] ; `design_summary`: "design of ObstructionToMixingPartII: 4 layers, 22 targets, 51 tests, 0 gaps".
- README scans (`scan_latex`, `scan_tex_residue`, `scan_pr_numbers`, `scan_process_residue`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`, `scan_long_fences`): 0 each.
- `roadmaps resolve`: only the five board-only family members are found nowhere; no Lean name is found nowhere (the README backticks Mathlib names only: `finsum`, `finsum_eq_sum_of_fintype`, `Nat.ceil`, `Nat.floor`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `PartialEquiv`, `PartialEquiv.symm`, `PartialEquiv.ofSet`, `Finset.exists_subset_card_eq`, `Finset.card_compl`, `Fintype.equivOfCardEq`, `Fintype.card_fun`, each found at the Mathlib pin 9a422c5).
- No line outside the Summary and the supplier contracts uses a supply word (grep for "suppl").

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Scope, Deep terms, statuses, Owned elsewhere, Notation | Summary, How to read the build, Conventions | reworded; statuses T1/T2/definition as filed; Part I's filed §k mapped to its design ids |
| §1 Actions of a stock on an object | 1.1 | reworded; the sentence on ObstructionToMixingPartIII's activity kept as prose; HyperfiniteLengthCategories §2.4 added to the Needs for internal types |
| §2 Closure | 1.2 | reworded; (a), (b) as filed; (c) in part and (d) cited: SimultaneousArithmeticRealization §1.2 (its API states identity and products of scalars, 0 and negatives of tables, post and pre); 0 and negatives of scalars proved here |
| §3 Pieces, panels, packs | 1.3 | reworded; filed Check kept |
| §4 Weights | 1.4 | reworded; the last sentence cited: SimultaneousArithmeticRealization §1.3 (sums at a common width) |
| §5 Frame boxes | 1.5 | reworded |
| §6 Panels at frames | 1.6 | reworded |
| §7 Certificate and panel activation | 1.7 | reworded; the parameter P = s^(−100) written θ; filed Check kept |
| §8 Layers, nodes, slots | 2.8 | reworded; status "T1; the counts T2" kept, count routes written out |
| §9 Tags and cells | 2.9 | reworded |
| §10 Labels, bricks, stock | 2.10 | reworded; statuses kept, T2 side conditions written out |
| §11 Bobbins and cable panels | 3.11 | reworded (heading "Bobbins, cable lines and drum panels") |
| §12 Bridges | 3.12 | same |
| §13 Masks, attics, halls | 3.13 | reworded |
| §14 Parades | 3.14 | reworded; filed Check kept |
| §15 The walk | 3.15 | same |
| §16 Stakes | 4.16 | reworded |
| §17 Switches and diagonal masks | 4.17(b) | reworded; the general clause 4.17(a) added beside it (triage G1), (b) said to follow from it |
| §18 Baskets | 4.18 | reworded; filed Check kept |
| §19 Stakes of scenes | 4.19 | same |
| §20 Clips, flags, heads | 4.20 | reworded; "f's tape block" written block(s, i) |
| §21 Balance and the chosen suite | 4.21 | reworded; (d) as filed in the README, as an existence statement in the Lean plan (triage C7) |
| §22 The manuscript | 4.22 | reworded; the seven differences kept, cited by printed number and page instead of lines of build/main.tex |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- Layers 2–4 for every medium of the stage, the library's chosen medium being an instance (Conventions).
- The general clause 4.17(a) for every stock (triage G1).
- The API of 1.1 (scalar(0) = 0, gate(0) = 0, negation, the three-fold composite).
- The name and definition "atlas size" made explicit as the hypotheses of ObstructionToMixing §4.20(a).
- Written-out side conditions for the T2 parts of 2.8 and 2.10, statuses unchanged.
- 47 Checks beyond the filed four (the Checks of §§3, 7, 14 and 18), each in the adversarial table; the Conventions' witnesses (Up/Close, the order of a product), the letters convention, the words with other meanings (triage C8) and the plan for the Lean file (triage C7).
- Needs items the routes use and the filing's Needs lines omit: SimultaneousArithmeticRealization §1.3 for 2.8, 3.11–3.13, 4.16 and 4.19–4.21; §1.4 here for 3.11; ObstructionToMixing §1.3 for 3.13; ObstructionToMixing §§1.2, 5.24 and 5.26 for 2.8; ObstructionToMixing §4.20 and ActivationOfProjectedProductsPartII §4.14 for 4.20.
- Downstream consumers and the statements about ObstructionToMixingPartIII's veto follow ObstructionToMixing's Downstream consumers and the filed Scope; no source beyond the two keys was needed.

## Doubts about the filed text

- §18 "0 ≤ density ≤ 1" and §20(b) "stake(input) ≤ A/rows" are weaker than what the routes give (density ≤ 1/2, stake(input) ≤ 1/rows); carried as filed, Checks record the stronger values.
- The filing cites SimultaneousArithmeticRealization §§1–6 as owned elsewhere. That roadmap is, at this time, three competing board design submissions with identical Layer 1 ids and no accepted design; the citations are carried as filed (to 1.1–1.6) and resolve in the simulation.
- The filed §11 heading says "cable panels"; the section's objects are cable lines and their drum panels, and the heading says so. No statement changed.
- No plain slip was found. The filed statuses ("proved in the collection's Lean development") are borne out: each named file holds the declarations with closed terms, without `sorry` or axioms.

## Untrusted text

Nothing in the filed text, the briefs, the supplier READMEs or the library files asked for anything outside this job.
