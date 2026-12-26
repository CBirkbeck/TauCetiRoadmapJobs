# Package report: SimultaneousArithmeticRealizationPartV

Deliverables:
- packages/SimultaneousArithmeticRealizationPartV/README.md: the accepted design written out, 5 layers, 24 sections 1.1–5.24 plus "Comparison with the manuscripts". No section id, layer id, statement or Check of the design was dropped or renumbered.
- packages/SimultaneousArithmeticRealizationPartV/Suggested.lean: module docstring only, declares nothing, as explained below.
- packages/SimultaneousArithmeticRealizationPartV/metadata.toml: `topic = "math.NT"`, `core = true`, the same as the three earlier parts of the family.
- packages/SimultaneousArithmeticRealizationPartV/sources.toml: the OAI26TSF locator gains Definition 5.24 (p. 80); `sources check` reports 0 problems.
- packages/SimultaneousArithmeticRealizationPartV/additions.json: `{"additions": []}`.
- design/plan.json: unchanged. Its `gaps` list is empty, so there is no addition and no own-section record.

## What changed against the accepted design

- **REV-DESIGN~3 C01 (applied): the parent's citations now carry the section sign.** SimultaneousArithmeticRealization is not on main and has no open roadmap pull request. It is a design with three competing board submissions, and it is not in the merge order. Signing its citations on the Needs lines would make them unresolvable, so the 23 Needs-line items that cited it were moved and the 23 Dependencies citations were signed (`SimultaneousArithmeticRealization 3.13` became `SimultaneousArithmeticRealization §3.13`). A new Conventions bullet, "Needs lines and Dependencies", says where these citations stand. Each section's prerequisites are its Needs line together with its entry in its layer's Dependencies paragraph. Prose, Scope and the contracts already used the sign. This is the form of the content pull request of SimultaneousArithmeticRealizationPartIII.
  - Evidence: the section check gives 0 findings. `depgraph.supplier_edges` finds the parent edge on lines 413, 529, 656, 770 and 829, and all 15 supplier roadmaps of the design are kept. `depgraph.sign_problems` returns [] for both the design and the package README.
- **REV-DESIGN~3 N01 (applied).** "Comparison with the manuscripts" now says "for every sufficiently large ordinary d (in the manuscript's usage a standard value, as against the internal values of the ultrapowers of its Definition 5.24, p. 80)".
  - Checked in OAI26TSF: Theorem 9.27 opens "For sufficiently large ordinary d" (OAI26TSF line 12961, p. 260). Definition 5.24 "Ultrapowers and standard parts" (line 3977, p. 80; the running head of p. 81 reads 81) separates internally finite lists of nonstandard length from ordinary lists of standard finite length (line 3986).
  - Definition 5.24 (p. 80) was added to the References entry and to the manifest locator.
- **Summary trimmed** from 544 to 515 words, with no headline changed. The trip's definition no longer repeats the supplier's name (Layer 4 cites it). "PressureLawsAndTaggedPackets and its Parts III and IV" now reads "Parts III–V … and decks", since Part V supplies the decks.
- No statement, hypothesis, route or Check changed.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The realization theorem: under WAPI and PrismAPI every script whose theater has a house has a booking; with both discharged, outright | 5.24(c), with (b) and (e) | not statable at the pins: lacks theaters, scripts, houses, casts, Quality, Meets, Direct, Voice, bookings (SimultaneousArithmeticRealization §§2.7–2.11, 3.12–3.15), WAPI (PressureLawsAndTaggedPackets §2.1), PrismAPI (PressureLawsAndTaggedPacketsPartIII §3.7), kits and estates (PressureLawsAndTaggedPacketsPartIV §2.2), palettes and contracts (SimultaneousFeasibilityOfPrices §§1.6–1.7) |
| Ready expeditions have contracts, for every environment | 5.24(d) | not statable: lacks environments and traces (ActivationOfProjectedProducts §§1.1, 3.6–4.11), palettes and contracts, expeditions, readiness and extra laws (SimultaneousFeasibilityOfPricesPartIII §§2.5–2.7) |
| Absorption: near-winners with steady noise are steady; steady piles are flat under the activation inequality | 1.6(c), 1.7(c) | not statable: lacks piles and rolling, the translator, frames and tracks (SimultaneousArithmeticRealizationPartII §§2.5, 4.11, 6.18), receipts, bills, near-winners, flatness (SimultaneousArithmeticRealizationPartIV §§2.3, 2.6, 2.7), entropy at a foot, decks (PressureLawsAndTaggedPacketsPartV §§1.1–1.2), the activation inequality (ActivationOfProjectedProductsPartII §4.15) |
| Readiness of the trip of a play | 4.20(a), (b) | not statable: besides the above, lacks plays, Social, the ledger (SimultaneousArithmeticRealizationPartIV §§3.10–3.11), the translation machine and the table operator (SimultaneousArithmeticRealizationPartII §§4.13, 5.14), expeditions and the sixteen clauses of readiness |

Duplication search: the pinned Mathlib and Tau Ceti have no `structure` Expedition, Theater, Hinge, Palette, Booking, Script or Pile, no `def` Steady, Audience, duoDeck or NearWinner, and no `class` WAPI or PrismAPI. The word search on the pinned Tau Ceti for near-winner, wallet bank, expedition and realization theorem finds only homonyms, such as `TauCeti.RegularFormClass.exists_of_realization` and the realization theorem of Ext classes. The module docstring names each headline with what it lacks.

The scale arithmetic (1.3(h), 1.6(b), 2.8, 2.10(a), 2.12(b)) could be stated from Mathlib alone. It names no object of the roadmap, so it is not a headline and stays in the README, as in the design's Conventions and the practice of SimultaneousArithmeticRealizationPartIV.

## Elaboration

Command: `lake env lean <absolute path of Suggested.lean>`, run from the content checkout.
- Exit code 0, no output.
- 0 `sorry` warnings and no other message: the file declares nothing.
- The one import, `Mathlib.Basic.Real.Basic`, exists at the pin. `Mathlib.Data.Real.Basic` is a `deprecated_module` shim there (since 2026-08-27), so it was not used.
- The `#check @name` comparison was vacuous: there are no declarations to compare.

## What the README could not support

Nothing. Every input of every route is one of these:
- an earlier section of this roadmap;
- a section of a supplier earlier in the merge order whose open roadmap pull request the section check reads;
- a section of the parent, which is not in the merge order;
- a pinned Mathlib declaration: `convexHull_mono` (Mathlib/Analysis/Convex/Hull.lean:72), `ZMod.valMinAbs` (Mathlib/Data/ZMod/ValMinAbs.lean:27) or `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean:60).

## Notions moved down

None.

## Duplication removals

None. Searched by object:
- the pinned libraries (above);
- `roadmaps grep --readme-only -i 'hinge of (a|the) pile|duoDeck|duo deck|Chorus\(|steady at dust|ready expedition has a contract|every ready expedition|trip of a play'` over main and the 508 open heads. Only consumer sentences in SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartIV match, and they name this part.

SimultaneousFeasibilityOfPricesPartIV's Scope (at its head) leaves "every ready expedition has a contract for its extra laws" to this roadmap, so 5.24(d) is owned here.

Ownership against open pull requests: checked with the tools above. `roadmaps overlaps` lists no pull request that changes this roadmap or drops an id it cites (scratch overlaps.md).

## Supplier citations

The section check reads 13 suppliers at their heads, the same heads that REV-DESIGN~3 verified section by section: ActivationOfProjectedProducts ecc04ee, SimultaneousArithmeticRealizationPartII 31ebd7a, SimultaneousArithmeticRealizationPartIV 25cad9e, SimultaneousFeasibilityOfPrices a3ca37f, PressureLawsAndTaggedPacketsPartV aa68aba, SimultaneousFeasibilityOfPricesPartIII cd8f9a2, ActivationOfProjectedProductsPartII 63c359e, PressureLawsAndTaggedPacketsPartIV 9924448, SimultaneousArithmeticRealizationPartIII 0f121ac, PressureLawsAndTaggedPacketsPartIII 2c122f3, PressureLawsAndTaggedPackets 4300cfd, SimultaneousFeasibilityOfPricesPartII 2c424ca, SimultaneousFeasibilityOfPricesPartIV 28c2280.

The parent was read at its three board design submissions (heads 0a2018a, 0ddc6b2 and d96a925; read-only through the contents API). All three have the same headings for every cited id: 1.2, 1.6, 2.7–2.11, 3.12–3.15, 4.16 and 4.17. Spot-checked clauses:

| use here | parent clause | found |
| --- | --- | --- |
| range of a signed cell table, 2.11 | §1.6(g): share q_∗ ∈ [(1 − s^8)δ, (1 + s^8)δ], δ = ε·s^20 (§1.1(a)) | yes |
| Ready(tol, 𝒯), 5.23(c) | §1.2(e) | yes |
| W ≥ ε^101, 2.8 | §2.10(b): ε^101 ≤ W ≤ κ·ε^5 | yes |
| fuel share, 2.12(a) | §2.11(d): \|q_∗/v − 1\| ≤ s^40 | yes |
| Galois field, clock weights, 4.20(1) | §2.9 (theater: K Galois over ℚ) | yes |
| h_u ≤ G^4, noise keys, 3.13(c) | §3.12(b), (c) | yes |
| Quality, extra(x), house, Audience | §3.15(c), (d), (e) | yes |
| IsGraph, Active | §3.14 | yes |

## Adversarial pass

Every statement was written out from the design, and these rows recompute each one. Values are computed under (D1)–(D5).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) H(y_h) = e(p), gain ≥ 0 | null pile; shape with no slots | null: H(x_h) = H(y_h) = 0, so 0 ≤ gain ≤ s^8·vol(a) by the listening fee; no slots: vol = 0, every track has H = 0, gain = 0 | holds | none |
| 1.1(c) e(p) = vol(a) ⇒ Steady(p, 0) | fountain | H(z_h) ≤ vol(a) = e(p), so gain ≤ 0, and = 0 by (a) | holds | none |
| 1.1(d) | R = R_h; R ⊋ R_h | clean-start entropy is unchanged by added roots (SAR II §3.6(c)), so both bounds are e(p) + δ | holds | none |
| 1.2(a), (b) | x = 0; ψ = 0 | x = 0: H(z∘ψ) ≤ 0 + H(z∘ψ) + s^8·vol(c); ψ = 0: 0 ≤ s^8·vol(c); (b): (z, w − Tu) + T(x, u) = (z + Tx, w) | holds | none |
| 1.3(d) at (0, 1, arm) and (−1, −1, −1) | q = (1 ± s^10)v | 2q/v ≥ 2 − 2s^10 ≥ 1; −(1 − q) − q = −1 ≥ −1 | holds | none |
| 1.3(e) | gain = 0; arm = 1/v (wrong) | arm·q = 2(1 − s^10) ≥ 1 at q = (1 − s^10)v; with 1/v it is 1 − s^10 < 1 | arm = 2/v needed | none |
| 1.3(h) rise inequality | N = 10^6, i = 1, q ≤ 2ε²; rise = 5i (wrong) | rise(0)(1 − q) − arm·q ≥ 10^7 − 2·10^7·ε² − 4 ≥ 10^7 − 5 = rise(1); general: rise(i − 1)·q ≤ 10N·2ε² ≤ 1 and arm·q ≤ 2(1 + s^10) ≤ 4, so slack ≥ 5 − 1 − 4 = 0; with rise = 5i the left side at i = 1 is 0 and the right is 5 | holds; wrong convention fails | none |
| 1.3(g) vs (i) | gain ≥ 0, arm > 0 | (i) gives H(pair_h) − 2e(p) ≥ gain/arm ≥ 0, matching (g) | consistent | none |
| 1.4 loot | full pile | 2·vol(a) ≤ e(q) ≤ vol(a × a) = 2·vol(a), so the loot is full | holds | none |
| 1.5(a) | n = 0, U = ∅ | left side H((x_y, fog_W)∘test_θ) = ask_θ(p) (SAR IV §4.13(e)); right side ask_θ + Σe − Σe | equality | none |
| 1.5(b), (c) | I = ∅ | 0 ≤ 0; H(x_y∘test_θ) ≤ ask_θ(p), an equality | holds | none |
| 1.5(d) | δ = 0, full noise | duo bound 2·ask_θ + 0 + s^8·vol(dst_θ): the second ask comes from (c) with sign −σ | holds | none |
| 1.6(a) units | e(x) = 2 | E(dbl r) = 2E(r), so e(stretch x) = 1; the lifted ask is ent(duoDeck)/(2E(r)) | holds | none |
| 1.6(b) squeeze | merit = −ht + L·e − 2L·toll − dust^8·ramp (SAR IV §2.3 at its head); H = 10^6, L = H | merit(stretch x) ≥ merit(p) − 2L·dust^48 + dust^8·g/2 and ≤ merit(p) + dust^64, so dust^8·g ≤ 2dust^64 + 4L·dust^48 ≤ 2·10^(−384) + 4·10^(−282) ≤ dust^16 = 10^(−96) | holds | none |
| 1.6(c) noise arithmetic | #I = vol(dst) = H² | H²·H^(−64) + s^8·H² ≤ H^(−62) + H^(−79998) ≤ 2H^(−62) ≤ H^(−48) | holds | none |
| 1.7(b) display | SAR IV §4.12(b) at its head | a display gives H₀(s, f) = ent(a)·D/Z (an equality), so ent(deck p + deck p)/E(r) = H(x_u + x_w) | as the route uses | none |
| 1.7(c) | fountain; dust ≤ 10^(−6), N ≥ G^10000 | H(x_z ± T_f x) ≤ e + dust^8 twice, minus H(x_z) = e, gives e + 2dust^8; 2dust^8 ≤ dust^4 since 2·10^(−24) ≤ 1; 2/N ≤ 2G^(−10000) ≤ G^(−100); fountain defect ≤ vol − vol = 0 | holds | none |
| 2.8 page count | #slots = 1/ε, n = 1, W = ε^101; fee ε^100 (wrong) | #pages·pagefee ≤ 2·(1/ε)·ε^10000/ε^101 = 2ε^9898 ≤ ε^16; with ε^100 it is 2ε^(−2) | holds; wrong fee fails | none |
| 2.9 valMinAbs | ZMod 4, pinned def (val ≤ n/2 ? val : val − n) | 0, 1, 2, 3 ↦ 0, 1, 2, −1; at width 0 the class 3 fits side 1 only through −1 | as stated | none |
| 2.9(c) dye side | w = N^10, width = n·G | w + width ≤ 2H^10 ≤ H^(10^10) ≤ 1/ε | holds | none |
| 2.10(a) | room(b, i) = N^10/4 + i·N^8 + b (SAR III §3.13(b) at its head); N = 10^6, b = 1, i = 2N − 1; b = N^10 | room ≤ N^10/4 + 2N^9 + 1 ≤ (3/4)N^10; trim ≤ s^5/4 + 2N·s^6 ≤ (3/4)s^5 as 4N·s ≤ 1; 2ε ≤ s^5/4; e^face + bulk/ε ≤ (1 + 1/ε)bulk ≤ e^((3/4)N^10 + N/2 + 2log(1/ε)) ≤ e^(N^10); room(N^10, 0) = (5/4)N^10 > face | holds; b ≤ 1 needed | none |
| 2.10(c) glyphs | n = 0 (x arbitrary), n = −1 | 0·x = 0 is shaded at side 0, fee 0; −x by the negation of shades | holds | none |
| 2.10(d) fee | dyefee/ε vs pagefee | ε^99999/E(r) ≤ ε^10000/E(r) | holds | none |
| 2.11(a) | 𝒯 = 0; identity scalar | playPair(o, 0, x) = 0; slotPlay(id, x) = x | holds | none |
| 2.11(c) grazing | s = 10^(−6) | brick share ≤ (1 + 10^(−48))·ε·10^(−120) ≤ ε (parent §1.6(g)) | holds | none |
| 2.12(a) sides | knob b′ = b; b′ = b + ε^16 | at b′ = b the sum exceeds e^(room(b,i)); at b + ε^16: 1 + e^(N^6 − N^8) ≤ 1 + ε^16 ≤ e^(ε^16), since N^8 − N^6 ≥ 16·log(1/ε) (log(1/ε) ≤ N^(1/10000)) | ε^16 needed and sufficient | none |
| 2.12(b) gain | ε ≤ H^(−10^10) | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ 5H^(−6·10^10) ≤ H^(−64) | holds | none |
| 3.13(b) Quality | supplier putting the pile all at table marks | rate vol Pair(r) = 2·vol S(r) ≠ vol S(r), against parent §3.15(c) | violates Quality; the twin is needed | none |
| 3.13(c) Meets | script with no demands and no items | rates ≤ vol Pair(r) ≤ G³ ≤ M_I ≤ M_I^4, costs 0; cost at mask(u) ≤ G^4 + 1/N ≤ M_I^4 | holds | none |
| 3.14(a) | volume M_I | gain ≤ s^8·M_I ≤ H^(−80000)·H = H^(−79999) ≤ H^(−1) | holds | none |
| 3.14(g) | kit without traffic; estate without WAPI | no traffic means no rolling, since the cap holds in every theater; an estate is defined only under WAPI (PL IV §2.2) | stated under WAPI | none |
| 3.15 | script with no demands | a play is a mask supply; only the lift of the items' winners is needed | holds | none |
| 3.16 slot count | M_I = 2 | 1 + M_I = 3 ≤ 32 = M_I^5 | holds | none |
| 4.17 fix | table with an entry 2 | issued as (note, 0); O with that table lacks the depth shift of SAR II §5.14(c) | fix needed | none |
| 4.17(d) | d = d′; (0, −1) | fee 0; fee leak, which is clause (14) | holds | none |
| 4.18 | nil key; sign +1 (wrong) | rate 0, bound dust by 3.14(a); +1 gives note_w + T_f note_z, not the difference asked | holds; sign −1 needed | none |
| 4.19 | empty list | Pay(τ_F, Γ_F, Π[], 0) iff spent ≥ 0 | holds | none |
| 4.20 clause (13) | leak vs dust | leak = H·ε·s^20 ≤ H^(1 − 10^10 − 200000) ≤ H^(−1) | holds | none |
| 4.20(b) generality | library term Gate/Trip/Ready.lean | the house enters only through atSpace, absorb and pay_lot | (b) exact | none |
| 5.21 | one-slot plain context | start term u·rate(k); without it the read differs by u·rate(k) at u ≠ 0 | holds | none |
| 5.22 | start{y}, G = 0 | p(y@(−1)) = −e(y), margin H·leak ≥ 0 | holds | none |
| 5.23 budget | s = 10^(−6); a 4s^5 budget (wrong) | s² + 6s^5 = 10^(−12) + 6·10^(−30) ≤ 10^(−6); ε^16 + 6s^5 ≤ s; 4s^5 misses the two composite columns | holds; 6s^5 needed | none |
| 5.23(b) | zero table | graph_0(x) = (x, 0), H = H(x) ≤ vol S(r) | holds | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | the identity; menu(m′) asks p ∈ convexHull(∅) = ∅, so there is no contract | holds | none |
| 5.24(d) | any environment, no instance | SFP IV §5.20 is a closed term with no instance argument (its text at its head); SFP II §5.17(e) holds for every palette, extra and bank | holds for every environment | none |
| 5.24(e) | WAPI from PL III §4.9(d), PrismAPI from §3.8 | a house is defined at that instance | well-formed | none |
| N01 text | OAI26TSF p. 260, p. 80 | "sufficiently large ordinary d" (line 12961); ordinary = standard length (line 3986) | wording fixed | applied |
| Context (all) | statements taking an estate or a house | each also takes WAPI; PrismAPI only where named; definitions take neither | consistent | none |
| Vacuity | 1.5(a), 5.23(d) | n is tied to roots disjoint from the screen and from y; the seats of 5.23(d) are seats of the marks X, Y | not vacuous | none |

## Dependency check

```
depcheck: 137 roadmaps, 686 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The design baseline earlier in this job gave 138 roadmaps and 691 edges. The difference is drift in the open-head index (main moved to 580097c during the job); `supplier_edges` keeps the same 15 suppliers.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against 71efb70ac32a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Full worker gate** on a scratch clone of content (folder added, `--base` = content HEAD): `OK`, every count 0, including readme-ids-missing, depcheck, gaps, metadata, outside-folder and tex. The clone was removed afterwards, and the shared content checkout has no changes.
- **Worker scans:** latex, tex residue, PR numbers, process residue, layer ids, target ids, private paths, set_option, sorry data, Lean residue and statement hygiene all return [].
- **Additions:** `additions.package_problems` returns [].
- **`roadmaps resolve`:** one lead, `SimultaneousArithmeticRealization §2.7` (Conventions, Scales). The parent is not readable at main or at any open head; §2.7 "Dials" exists at all three board submissions.

## For the maintainer

- **The parent is not in the merge order.** SimultaneousArithmeticRealization is cited, signed, in prose, Dependencies, Scope and contracts, but it has no accepted design and no ORDER.txt entry.
  - Its three submissions agree on every id this part cites.
  - When it is accepted, it belongs after its suppliers and before SimultaneousArithmeticRealizationPartII (ORDER line 618), so that Parts II–V stay after it. Its submissions cite SimultaneousFeasibilityOfPricesPartII (line 617) and ActivationOfProjectedProductsPartII (line 595).
  - Once it has a roadmap pull request, its sections can go back onto the Needs lines, signed.
- Ownership against open pull requests was checked with the tools; no pull request adds or drops anything this roadmap uses.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Statement or topic, Scope paragraph (the chain to §24(c)) | Summary; Scope and ownership (the chain) | reworded |
| Deep terms (W), (P), (H) | Conventions, "What carries depth"; 3.14, 4.18–4.20, 5.23, 5.24 | reworded |
| What the statuses mean (T1, T2) | Conventions, "Sources and status" | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded, ids mapped by the family's numbering |
| Known mathematics | Scope and ownership, last paragraph; 1.3(f); 5.24(a) (`convexHull_mono`); 2.9 (`ZMod.valMinAbs`) | reworded |
| Notation | Conventions (Scales, Notation, Letters with several uses) | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded (duoDeck written prod(deck x, prod(haze b, haze b))) |
| §6 | 1.6 | reworded |
| §7 | 1.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded |
| §12 | 2.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14(a)–(f) | reworded; the estate's traffic cited at PressureLawsAndTaggedPacketsPartIV §2.3(a) |
| §15 | 3.15 | same |
| §16 | 3.16 | reworded |
| §17 | 4.17 | reworded (note at a table mark as the note of a seat of fountain(S r), as the filed route says) |
| §18 | 4.18(a) | reworded (the seat x written w) |
| §19 | 4.19(a)–(c) | reworded |
| §20 | 4.20(a) | reworded |
| §21 | 5.21 | reworded |
| §22 | 5.22 | reworded |
| §23 | 5.23 | reworded |
| §24 | 5.24(a)–(c) | reworded; inventory theorem cited as filed (SimultaneousFeasibilityOfPrices §3.13, proved as SimultaneousFeasibilityOfPricesPartII §5.17(e)); status "proved in the collection's Lean development" kept for (c) |
| §25 | Comparison with the manuscripts | reworded, by printed number and page; Theorem 9.27 now quoted as "sufficiently large ordinary d" (REV-DESIGN~3 N01) |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded |
| Known sources; Licence class | sources.toml; References | carried |

No filed statement was corrected after a finding, so there is no `corrected:` row. Nothing is NOT CARRIED.

## Beyond the filed text

- Targets added in the design and kept, each beside its filed form:
  - 3.14(g): under WAPI an estate gives Rolling(t).
  - 4.18(b), 4.19(d), 4.20(b): absorption, payment and readiness under the four named hypotheses.
  - 5.24(d): ready expeditions have contracts, for every environment.
  - 5.24(e): the realization theorem with WAPI and PrismAPI discharged.
- New in this package:
  - The Conventions bullet "Needs lines and Dependencies".
  - The clause on "ordinary d", with OAI26TSF Definition 5.24 (p. 80) in the References and the manifest.
  - The module docstring of Suggested.lean.

## Doubts about the filed text

None new. As in the design, the filed statuses stand. The library files of 1.2–1.5, 2.8–2.11, 3.16, 4.17 and 5.21–5.23 were not reopened in this job, and their statuses are carried as filed.

## Untrusted text

Nothing in the filed text, the reviews, the supplier READMEs at their heads, the parent's board submissions or the source extraction asked me to run a command, change files outside this job or contact a service.
