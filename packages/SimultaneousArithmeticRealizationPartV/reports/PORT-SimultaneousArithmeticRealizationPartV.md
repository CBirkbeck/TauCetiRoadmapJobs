# PORT-SimultaneousArithmeticRealizationPartV

## Branch and commit

- Branch: `roadmap/simultaneous-arithmetic-realization-part-v`, created from `44b9c41`.
- Head commit: `09c1f2f878c9253a7bafb65e5f6056e6c179fd0b`, "SimultaneousArithmeticRealizationPartV: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/SimultaneousArithmeticRealizationPartV/README.md`, `Suggested.lean`, `metadata.toml`. Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.SimultaneousArithmeticRealizationPartV.Suggested`:

    ✔ [1665/1666] Built TauCetiRoadmap.SimultaneousArithmeticRealizationPartV.Suggested (3.3s)
    Build completed successfully (1666 jobs).

Warnings: 0. The file declares nothing, so there is no `sorry` warning either.

## Gate

    gate SimultaneousArithmeticRealizationPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (after the edit and the commit):

    depcheck: 145 roadmaps, 753 edges, 0 problem(s)

There are no UPWARD, CYCLE or `moved:` lines.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
    sections: 0 finding(s) against 44b9c4184758 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These are the supplier heads at which the accepted review and the round before it read the citations of the Needs lines. `roadmaps list` shows all thirteen suppliers still open at those heads.

## Draft pull request body

This roadmap is the fifth and last part of SimultaneousArithmeticRealization. The programme it serves ends in three results that the source collection's formal assemblies reach from named inputs:

- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

One step of each assembly is the *realization theorem*. This part proves it on the vocabulary of SimultaneousArithmeticRealization and the tools of its Parts II–IV, by applying the two headline theorems of SimultaneousFeasibilityOfPrices. It builds:

- absorption at piles: hinges of a pile and their gain, steadiness, the squeeze that makes steady every near-winner of a receipt whose noise is steady, and the flatness of steady piles where the activation inequality holds;
- the tag calculus of mask entries: publishing, ink and drafts, seals, posters and glyphs;
- the supplier and cast of a play, with Quality and Meets;
- the trip of a play, the expedition the play defines, with a proof that the trip satisfies the sixteen clauses of readiness.

From quotes it derives Direct and Voice. With the wallet bank of a ready expedition and the inventory theorem it then states the realization theorem: under the world rules WAPI and the prism statement PrismAPI, every script whose theater has a house has a booking; since both hypotheses are theorems, this holds outright. Along the way it states, once, the composition that the SimultaneousFeasibilityOfPrices family leaves to it: every ready expedition has a contract for its extra laws. None of these headlines is statable at the pins, so `Suggested.lean` declares nothing, and its docstring names each headline with the carriers it lacks.

## Dependencies that are still pull requests

ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousArithmeticRealizationPartIV, SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV.

The parent SimultaneousArithmeticRealization is cited, but it is neither on main nor an open pull request (see Unresolved). No id this README cites is defined only by an open revision, and no open pull request drops an id it cites (overlap report).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, so it is kept byte for byte:

- one module docstring, "Simultaneous arithmetic realization, part V: target signatures";
- the namespace, and no declarations;
- the import `Mathlib.Basic.Real.Basic`, which exists at the pinned Mathlib (`Mathlib.Data.Real.Basic` is now a deprecated alias of it), the same import as Parts II–IV.

I rechecked the docstring's claim that nothing is statable. Neither the pinned Mathlib nor the pinned Tau Ceti has any of `structure Theater`, `structure Hinge`, `structure Pile`, `structure Palette`, `Expedition`, `class WAPI`, `PrismAPI`, `WalletBank` or `Audience` (0 files each). Every carrier belongs to a roadmap that is an open pull request or to the parent, and none of them can be imported.

`#check` comparison: there is no declaration, so the scratch `#check @name` file has nothing to elaborate.

## Supplier replacements and duplication removals

None. The sweep, by object, covered:

- main and all open roadmap pull requests, through `roadmaps grep` against the full index: hinges, `Steady(`, loot, duo decks, `Chorus(`, Marked/Manuscript/Ink/Draft, "steady at dust", the trip of a play, bookings and "ready expedition";
- the pinned Mathlib and Tau Ceti.

Results:

- Hinges, steadiness, loot, duo decks, choruses, tags and the trip match nowhere else.
- "Ready expedition" and "has a booking" match only consumer and chain sentences in SimultaneousFeasibilityOfPricesPartII, PartIII and PartIV and in SimultaneousArithmeticRealizationPartII, PartIII and PartIV.
- SimultaneousFeasibilityOfPricesPartIV (Scope and ownership) says in so many words that the composition "every ready expedition has a contract for its extra laws" is done in SimultaneousArithmeticRealizationPartV. So 5.24(d) is owned here and stated once.
- 3.14(g) (under WAPI an estate gives Rolling(t)) composes PressureLawsAndTaggedPacketsPartIV §2.3(a) with SimultaneousArithmeticRealizationPartIV §4.13(g). No supplier states the composite, so it stays.
- Part IV §4.13 states nothing about steadiness, so 1.1 duplicates nothing.

The Mathlib names the README uses exist at the pin:

- `convexHull_mono` at `Mathlib/Analysis/Convex/Hull.lean` line 72 (the root declaration; `Convexity.convexHull_mono` in `Mathlib/Geometry/Convex/Hull.lean` is a different one);
- `ZMod.valMinAbs` at `Mathlib/Data/ZMod/ValMinAbs.lean` line 27;
- `Finset.expect` in `Mathlib/Algebra/BigOperators/Expect.lean`.

Ownership against open work was checked with the tool's full index of open roadmap pull requests, which includes the 146 sibling checkouts.

## Fixes made in the port

- **(D4), Conventions, Scales.** The README gave a reason only for 2M/s ≤ M². It now gives one for M² ≤ 1/ε as well: the dial has M^(100000·d) ≤ 1/ε with d ≥ 10^6. These are the dial's inequalities as the parent's filed text states them (its §7, "Dials"), which the README cites as SimultaneousArithmeticRealization §2.7. Computed: M² ≤ M^(10^11) ≤ M^(100000·d) ≤ 1/ε. The edit touches no statement and no filed section.

Otherwise the README is the package README unchanged. It was already in the shape the brief asks for, with sections in this order:

1. `**Summary.**`, whose first two sentences give the end goal (the three results and their roadmaps) and the chain to it;
2. `## How to read the build`;
3. `## Conventions`;
4. Layers 1–5, each ending with Examples and Dependencies;
5. Comparison with the manuscripts;
6. Downstream consumers;
7. Scope and ownership;
8. Exact supplier contracts;
9. References.

The accepted review (REV-PKG~2) has one remark, C01. It asks the port to compare the parent's ids and move the 23 parent citations onto the Needs lines *once the parent has an accepted text placed in the merge order*. That has not happened: `packages/SimultaneousArithmeticRealization/` still holds only a filed text, a triage and two design reviews, and the merge order has no line for it. So C01 does not apply yet, and the Conventions bullet "Needs lines and Dependencies" stays as accepted. The review has no format notes.

`metadata.toml`: `topic = "math.NT"`, `core = true`. This matches the family (Parts II–IV and SimultaneousFeasibilityOfPricesPartIV have the same) and what the roadmap builds: number-theoretic programme mathematics, in a core area.

## Unresolved

- **The parent SimultaneousArithmeticRealization has no roadmap text.** It is not on main, not an open pull request and not in the merge order; its board folder has no README. The 23 ids of it cited in the Dependencies paragraphs (§§1.1, 1.2, 1.6, 2.7–2.11, 3.12–3.15, and §§4.16–4.17 in Scope) cannot be checked. The resolver reports it ("SimultaneousArithmeticRealization §2.7: no roadmap … on main or in an open pull request"). The depcheck and the section check do not read it, and the parent's own `*Needs:*` ids are kept off the Needs lines by the Conventions bullet. The finding was settled as F01 ("not actionable in this package"), and the accepted review lists it for the human reviewers. It needs a board decision: admit the parent, place it before SimultaneousArithmeticRealizationPartII, and then apply C01.
- The consumers InterpolationAtRetainedPlaces (Parts I–V) and RestrictionToSynchronizedIntervalsPartVIII exist only as board packages. The README calls them "planned roadmaps", as the accepted review approved.

## Spot-checked supplier citations (headline chain, at the heads above)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | "The wallet bank of a ready expedition" | yes | for every environment, palette and ready expedition, a wallet bank for its extra laws |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | "Redemption, the contradiction and the inventory theorem" | yes | (e): every wallet bank for (P, E) gives the contract of (P, E) |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | "The inventory contract" | yes | (c) Prices asks p ∈ convexHull(E(m)); (h) tickets and the contract, monotone in E as 5.24(a) uses |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | "The inventory theorem and simultaneous feasibility" | yes | recalls the theorem, proved in PartII §5.17(e) |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 2.7 | "Readiness: the sixteen hypotheses"; "Reads and quotes" | yes | headings and subjects |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | "Expeditions" | yes | spent, fresh lots, Pay; its Check on the empty list of coupons is the one 4.19 cites |
| 1.6, 1.7, 3.14 | SimultaneousArithmeticRealizationPartIV §§1.2, 2.3, 2.6, 3.10, 4.13 | headings as in Exact supplier contracts | yes | merit = score − dust^8·ramp; award(lift) ≤ award; e, ht halved and ramp(stretch x) ≤ ramp(x)/2; flatness δ(deck)/E ≤ dust^4 + vol/G^100; scope sizes; Social(t); Rolling ⇔ traffic (4.13(g)) |
| 3.14(g) | PressureLawsAndTaggedPacketsPartIV §2.3 | "The four classes for the setup of a kit with an estate" | yes | (a): under WAPI every kit with an estate has traffic |
| 5.24(e) | PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9 | "The prism statement holds"; "Branch kernels, the tag rule and WAPI" | yes | headings |
| Conventions (D1) | SimultaneousFeasibilityOfPrices §1.5 | "The tower of scales" | yes | 10^6 ≤ L, L^32 ≤ G, G^64 ≤ M, H = M^(J^4) |

## Adversarial pass

These values were computed in this job. Rows the earlier rounds computed and that this job recomputed are marked "recomputed".

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (D4) | M = 10^6, 1/s = M^(1/1000) ≈ 1.014, d = 10^6 | 2M/s ≈ 2.03·10^6 ≤ 10^12 = M²; M² ≤ M^(10^11) ≤ M^(100000·d) ≤ 1/ε | holds | reason for M² ≤ 1/ε written in |
| (D3) | s = H^(−10^4) | ε ≤ s^(10^6) = H^(−10^10); s^k·H^j ≤ H^(j − 10^4·k) ≤ 1 for k ≥ j/10^4 | holds | none |
| 1.1(a), (c) | null pile; e = vol(a) | 0 ≤ H(z_h) ≤ 0 + H(x_h) + s^8·vol = s^8·vol; H(z_h) ≤ vol = e, so gain ≤ 0 ≤ gain | hold | none |
| 1.3(d) at the depths used | (0, 1, arm), (−1, −1, −1) | 2q/v ≥ 2 − 2s^10 ≥ 1; −1 ≤ −(1 − q) − q = −1; bid at (−1, −1, −1) = −2e − fuel | hold | none |
| 1.3(h) rise | N = 10^6, i = 1; rise(i) = 5i | 10^7(1 − q) − arm·q ≥ 10^7 − 2·10^7·ε² − 4 ≥ 10^7 − 5 = rise(1); with 5i: 5 ≤ 0 − arm·q fails | holds; wrong ramp excluded | none |
| 1.5(a) | n = 0; I = ∅ | H ≤ ask + Σe − Σe = ask (equality by PartIV §4.13(e)); empty product: 0 ≤ 0 | holds | none |
| 1.5(d) signs | 1.2(b) with x = x_h, u = fog_W, z = y_h, w = fog_W′, T = σ·T_motor | second term H((y_h, fog_W′ − σT fog_W)∘test) bounded by (c) at −σ, roots of right and motor off both screens | consistent | none |
| 1.6(b) squeeze (recomputed) | merit = score − dust^8·ramp; H = 10^6, L = H | merit(stretch x) ≥ merit(p) − 2L·dust^48 + dust^8·g/2 and ≤ merit(p) + dust^64, so dust^8·g ≤ 2·10^(−384) + 4·10^(−282) ≤ 10^(−96) = dust^16 | holds | none |
| 1.6(c) noise | #I = vol dst = H² = 10^12 | H^(−62) + H^(−79998) ≤ 2·10^(−372) ≤ 10^(−288) = dust^48 | holds | none |
| 1.7(c) triangle | X = −T x_u, Z = x_z, Y = T x_w | H(Tx_u + Tx_w) ≤ (e + dust^8) + (e + dust^8) − e, using 1.1(d) at σ = +1 and σ = −1; 2·10^(−48) ≤ 10^(−24); 2/N ≤ 1/G^100 as G^9900 ≥ 2 | holds | none |
| 2.8 page count (recomputed) | #slots = 1/ε, n = 1, W = ε^101, λ = 2; fee ε^100 | 2·ε^(−1)·ε^10000·ε^(−101) = 2ε^9898 ≤ ε^16; with ε^100: 2ε^(−2)/n ≥ 2ε^(−2)/H ≥ 2 | holds; wrong fee excluded | none |
| 2.9 Check | ℤ/4 | valMinAbs: 0, 1, 2, −1 | holds | none |
| 2.10(a) | N = 10^6, i = 2N − 1, b = 1; b = N^10 | room ≤ (1/4 + 2·10^(−6))·N^10 ≤ (3/4)·N^10; room(N^10, 0) = (5/4)·N^10 > face; 2N·s^6 ≤ s^5/2 as 4N·s ≤ 4H^(−9999); 2log(1/ε) + N/2 ≤ N^10/4 | holds | none |
| 2.12 knob (recomputed) | b′ = b; b′ = b + ε^16 | need 1 + e^(N^6 − N^8) ≤ e^(b′ − b): fails at b′ = b; at ε^16 it needs N^8 − N^6 ≥ 16·log(1/ε), true as N ≥ (log 1/ε)^10000 | holds | none |
| 2.12(b) gain | arm = 2/ε² | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ 5H^(−6·10^10) ≤ H^(−64) | holds | none |
| 3.13(c) | mask(u), win(j) | cost ≤ G^4 + 1/N ≤ M_I^4 (M_I ≥ G^64); vol Pair ≤ G³ ≤ M_I; \|award\| ≤ M_I³ ≤ M_I^5 | holds | none |
| 3.14(a) | vol = M_I | s^8·M_I ≤ H^(−80000)·H = H^(−79999) ≤ H^(−1) | holds | none |
| 3.14(d)–(f) | scope H²; demand bill of scope M_I | scope H² gives #I, vol dst, vol src ≤ H² (hypotheses of 1.6(c), 1.7(c)); M_I ≤ H², scope passes to larger sizes (PartIV §3.10(a)); steady at dust^64, dust^8 ≤ dust | holds | none |
| 3.16 slot count | M_I = 2 | 1 + 2 = 3 ≤ 32 | holds | none |
| 4.19 Check | l empty | Pay(τ_F, Γ_F, Π l, 0) iff spent(τ_F) ≥ 0 (PartIII §2.5 Checks), and spent ≥ ht of a matched pile ≥ 0 by (a) | holds | none |
| 4.20 (13) | \|d\| = 1 | leak ≤ H^(1 − 10^10 − 200000), dust = H^(−1): ratio ≥ H^(10^10) | holds | none |
| 5.23 budget | s = 10^(−6) | 10^(−12) + 6·10^(−30) ≤ 10^(−6); ε^16 ≤ s² | holds | none |
| 5.24(a) | E′ = E; E(m′) = ∅ | identity; convexHull(∅) = ∅, so no contract to enlarge | holds | none |
| 5.24(d) | quantifier match | PartIV §5.20: ∀ E, P, D over P ready ∃ bank for extra(D); PartII §5.17(e): ∀ P, E, W, contract(P, E) | composition of the two | none |
| 5.24(c), (e) | a script with no house; with a house | hypothesis empty; chain 3.15, 3.13, 3.14(b), 4.20(a), §5.20, §5.17(e), 5.24(a) | not vacuous: names scripts, houses, bookings | none |
| Summary headlines | compared with 1.6(c), 1.7(c), 4.20(b), 5.24(c)–(e) | same hypotheses: rolling, dust^64, H² bounds; activation inequality; WAPI, PrismAPI, a house | agree | none |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Statement or topic, Scope paragraph (the chain to §24(c)) | Summary; Scope and ownership (the chain) | reworded |
| Deep terms (W), (P), (H) | Conventions, "What carries depth"; 3.14, 4.18–4.20, 5.23, 5.24 | reworded |
| What the statuses mean | Conventions, "Sources and status" | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded, ids mapped by the family's numbering |
| Known mathematics | Scope and ownership, last paragraph; 1.3(f); 5.24(a); 2.9 | reworded |
| Notation | Conventions (Scales, Notation, Letters with several uses) | reworded; the port adds the reason for M² ≤ 1/ε to (D4), from the dial |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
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
| §17 | 4.17 | reworded |
| §18 | 4.18(a) | reworded |
| §19 | 4.19(a)–(c) | reworded |
| §20 | 4.20(a) | reworded |
| §21 | 5.21 | reworded |
| §22 | 5.22 | reworded |
| §23 | 5.23 | reworded |
| §24 | 5.24(a)–(c) | reworded; inventory theorem cited as filed (SimultaneousFeasibilityOfPrices §3.13, proved as SimultaneousFeasibilityOfPricesPartII §5.17(e)); status "proved in the collection's Lean development" kept for (c) |
| §25 | Comparison with the manuscripts | reworded, by printed number and page |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers; first paragraph of the pull-request body | reworded |
| Known sources; Licence class | References (and the package's sources manifest) | carried |

The filed citations of the parent ("Part I §…") are carried to SimultaneousArithmeticRealization by name. No package report has a `corrected:` row, so none here. Nothing is NOT CARRIED.

## Beyond the filed text

- Kept from the accepted design, each beside its filed form:
  - 3.14(g): under WAPI an estate gives Rolling(t);
  - 4.18(b), 4.19(d) and 4.20(b): absorption, payment and readiness under the four named hypotheses;
  - 5.24(d): ready expeditions have contracts, for every environment;
  - 5.24(e): the realization theorem with WAPI and PrismAPI discharged.
- Kept from the package:
  - the Conventions bullet "Needs lines and Dependencies";
  - the clause on "ordinary d", with OAI26TSF Definition 5.24 (p. 80);
  - the module docstring of `Suggested.lean`.
- Added in the port: the reason for M² ≤ 1/ε in (D4), the dial's M^(100000·d) ≤ 1/ε with d ≥ 10^6 (the parent's filed §7, cited as SimultaneousArithmeticRealization §2.7).

## Doubts about the filed text

- I did not open the formal library (openai/math, lean/OAI/NumberTheory/EllipticRank) in this job. The status "proved in the collection's Lean development" for 5.24(c), and the T2 statuses, are carried as filed. The accepted review read Gate/Curtain.lean and Gate/Audience.lean and records `fullAudience` as a closed term whose only arguments are the instances WAPI and PrismAPI.
- No filed statement is believed false.

## Untrusted text

Nothing in the filed text, the package reports, the supplier READMEs at their heads or the parent's board folder asked me to run a command, change files outside this job, or contact a service.


Pull request: #9168 (roadmap/simultaneous-arithmetic-realization-part-v at 09c1f2f)
