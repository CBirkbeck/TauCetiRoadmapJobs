# FIX-DESIGN-PressureLawsAndTaggedPacketsPartVI~2: repair report

One review, REV-DESIGN-PressureLawsAndTaggedPacketsPartVI (of 3fd8c8d). Its findings are numbered F01–F04 in the list and R01–R04 in its Summary; the ids below are F01–F04. Edited: `packages/PressureLawsAndTaggedPacketsPartVI/design/README.md`, `design/plan.json`. `sources.toml` is unchanged.

## F01 (P1) — not actionable in this package: the cited sections are those of PressureLawsAndTaggedPacketsPartV's design, which has now been submitted on the board but not accepted; whether Part V's design is accepted first, and where the two parts sit in the merge order, is for the intake and the maintainers to decide, not for an edit of this package

What changed: every citation was checked against Part V's design, and three places now match it. 1.2(c) cites PressureLawsAndTaggedPacketsPartV §2.3(e) for "cap(n, c) is a port", with the Scope and the contract changed to match. Slope_w notes "written Slope_e there". 3.11 and the §4.8(b) contract take modes over any field.

**What changed since the review.** When the review was written, Part V had only a filed text and a triage brief. Its design has since been submitted on the board: pull request #43559, head 0f9b958, `packages/PressureLawsAndTaggedPacketsPartV/design/README.md`. Its own review is REV-DESIGN-PressureLawsAndTaggedPacketsPartV (needs_changes, one P2 on a Check of its 4.8). That design carries exactly the ids this roadmap cites: 2.3 with clauses (a)–(f) and (f)(i)–(iv), 2.4 with (a)–(c), and 4.8 with (b). Its "Downstream consumers" says "PressureLawsAndTaggedPacketsPartVI uses 2.3, 2.4 and 4.8(b), and cites 2.3(f)". Its Scope leaves "the calculus on one stage … to PressureLawsAndTaggedPacketsPartVI, which cites 2.3(f)".

**Why nothing is restated here.** The review's other option was to state Part V's definitions here, in a section saying they belong to Part V. The brief allows that only for a statement the supplier does not state. Part V's design states every one of them, so a copy here would make a second owner of stages, ports, games and modes. The principles forbid that: "What another roadmap plans is imported by name and section, never planned again". So the citations stay, signed. The one change still needed is one of order: Part V's design accepted, and placed in the merge order, before this one. That is the intake's decision, and the review left it to the maintainers too.

**Evidence that every citation resolves against Part V's design.** A shared scratch clone of content (032b729) was made, with Part V's design README at 0f9b958 added as `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartV/README.md`. Against that clone, `gate --sections` on this README gives `sections: 0 finding(s) against 957476aa1bf1`. Against content alone it gives the same 15 UNRESOLVED lines as the review. Negative control: changing one cited id to `PressureLawsAndTaggedPacketsPartV §2.97` gives exactly `UNRESOLVED: …README.md:138: PressureLawsAndTaggedPacketsPartV §2.97: not in the README`.

**Clause-by-clause check** against Part V's design at 0f9b958:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | PartV §2.3(b) | yes | yes | actions over a commutative ring, with the identity, ∅, cut, intersection, unit, product and one-sided tandem laws; normals, sites, cut_n(c), below, ceiling; h_G horizontal |
| 1.1(a) | PartV §2.3(f)(i)–(iii) | yes | yes | split and idempotence; equal cuts of equivalent normals; commuting cuts, as stated in 1.1(a) |
| 1.1(d), first sentence | PartV §2.3(f)(iv) | yes | yes | compatibility of tilts; tilt_(−l)(t) ~ −tilt_l(−t); the two sites |
| Conventions | PartV §2.3(a), (c) | yes | yes | tripods datum on J, three rays, line apartments; lines, −l, compatible lines, tilt with vector (t, 1) |
| Conventions, 1.2–2.8 | PartV §2.3(d) | yes | yes | the stage laws agree clause by clause: Tot(0, 0), sums, uniqueness, products, the action; slices (Tot of slices, idempotent, commuting with cells, deciding every c ≠ 0); high cuts (commutations, split, ceiling (tilt_l(t), 0)) |
| 1.2, 1.3, 1.6 | PartV §2.3(e) | yes | yes, after the 1.2(c) change | ports, safe, All, ideal; **cap(n, c) and the claim that it is a port** (Part V owns that claim, so 1.2(c) now cites it); Ge, Le, rate, positive, point, lies on, Mark = cap(tilt_l(0), −a), Slope, rooted, hue |
| Layer 3, 3.9, 3.10, 3.13 | PartV §2.4(a)–(c) | yes | yes | watches whose values are positive and rooted; games, Win, Get; integer signals of size w; Slope_e (here Slope_w); the compact move Slope(l, −e^(32g), x) and the split move at t; the bind, pair, batch (n ≤ e^(a−b)) and summable-cost rules |
| 3.11, 3.12 | PartV §4.8(b) | yes | yes, with the note below | modes, admissibility (O_K, O_K[1/2]), active embeddings, Digits with the three clauses, "digitizes", DigitSupply (H ≥ 1, D ≥ 1, focus modes uniformly, wide with D′(K)) |

**Mismatches found and settled.**
- Part V's 2.3(e) states that cap(n, c) is a port, and its Scope claims that as its own. 1.2(c) stated it too. It now cites §2.3(e) for that claim and keeps only scalarity, products, safety and All. The Scope's owned and cited bullets, and the §2.3(e) contract entry, changed to match. Route (c) of 1.2 now says it proves the port laws for under(n, c), and that K-linearity of the cuts makes both ports scalar.
- Part V writes Slope_e for a watch (R, e), where this roadmap writes Slope_w. The Layer 3 preamble now says "(written Slope_e there, for the watch w = (R, e))".
- Part V's design writes modes "of a number field K". The filed §11 of this roadmap ("Let K be a field, z a mode (Part V §8(b))") does not, and neither does the library: OAI26lib Sharp/Zoom.lean declares `Zoom (K) [Field K]`, with `Half` and `Digits` for any field. Mathlib's `NumberField.RingOfIntegers` is `integralClosure ℤ K` for any field (`Mathlib/NumberTheory/NumberField/Basic.lean:106`, under `variable (K L : Type*) [Field K] [Field L]`). Part V's filed §8(b) does not ask for a number field either. 3.11 now says that this roadmap takes those definitions for any field K, and the §4.8(b) contract records the same assumption. Neither sentence describes Part V's current wording, so both stay true whatever Part V's repair does.
- The review's question: Part V's design does not name Bound. Sharp/Zoom.lean's `Zoom.Bound` appears only in its locator list. 3.11 keeps the name.

## F02 (P2) — applied

Old → new: the false 2.7 Check "The threshold uses g_j" → "The tolerance is needed": hi(r) ≤ a cannot be weakened to t·r ≤ a, since at a = t·r the difference is (1 − t)·r·(g_j − g_(j+1)) < 0 for every k, j. Plan test changed to match.

The finding is right. With r = a + b, (1 − t)r − b = a − tr, so for the variant threshold the difference is (a − tr)(g_k + g_(j+1)) > 0. The second inequality also survives the variant: t·g_k·r − g_(k+1)·a ≥ (3/4)ηr·g_k and g_j·b − (1 − t)g_(j+1)·r ≥ g_j·ηr(1 − (1 − t)/4). So (a) does not pin the second index of the threshold, and the design report's sentence "the threshold's g_j is essential" is withdrawn. The new Check is stronger than the one the review proposed: the g_k terms cancel, so it fails for every k and j, not only k = j. No other place in the README or the plan claimed the variant fails (searched for "g_(j+1)" and "essential").

## F03 (P2) — applied

Old → new: 3.9 "2 has size 1 but not size 0" → stated for characteristic 0 or at least 5; in characteristics 3 and 2, 2 has size 0. 3.11 "Sums" → stated when some embedding is active in z; with no ring map K → ℂ, 2 has every width. Plan tests likewise.

Both Checks now carry their negative instance. Other occurrences: every other Check of Layer 3 was searched for a sharpness claim that needs characteristic 0 or an active embedding. 3.11 "Modes differ" and "A digit expansion" are already stated for a number field. 3.10, 3.12 and 3.13 make no such claim. The theorems 3.9(a) and 3.11(a) are upper bounds and stand.

## F04 (P2) — applied

Old → new: the three locator sentences are rewritten in the roadmap's own words, with the same locators. The new sentences:
- 2.8: "x is first divided according to the sign of its slope, and y into parts whose slope is negative on the line paired with each part of x; … only the part whose slope exceeds tX + (1 − t)Y is retained".
- 3.9: "the manuscript cuts it at every inner end of the interval of slopes and obtains each bin as the difference of the high parts at its two ends".
- 3.13: "formulas whose terms, added with signs, are products and projections, every input slot standing at exactly one leaf".

Checked against OAI26RHE lines 12546–12547, 12566 and 12855–12863: the longest run of words shared with the source is now three ("interval of slopes", "products and projections"), apart from the formula tX + (1 − t)Y. The other manuscript sentences in the README were compared too (1.3 "Frequency and slope on a fine grid", line 12504; 1.4 "the other two branches", lines 12555–12558; 1.5 "linear in each slot", line 12569; 3.12 "Reduction to bits", lines 12826–12829). None shares more than four consecutive words.

## Small corrections

- C01 applied: the 2.8 Check "The empty board" now says that a recipe at n = 0 forces every X_u and every Y_(u,v) to be 0, hence x = 0 and y = 0, and that (b) reads Cuts_d(0, 0, 0). The plan's test changed to match.
- C02 applied: 2.7 added to the `*Needs:*` line of 3.12, to its Dependencies sentence and to the plan's prerequisites (`target:2.7`). A mechanical scan of every section, comparing each own id used in its text with its `*Needs:*` line, found nothing else missing. The only other hits are "(b) as 1.5(f)" and "(d) As 1.5(f)" in 3.10 and 3.12, which point to a route and are not needs.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.7 Check, tolerance needed | a = tr, b = (1 − t)r, all k, j; knife (1/2, 1/4), r = 1, k = j = 0 | g_k·tr − g_(j+1)(1 − t)r − (t g_k − (1 − t)g_j)r = (1 − t)r(g_j − g_(j+1)); g_1 = e^(1/32) = 1.0317434; 0.5 − 0.5158717 = −0.0158717 | negative for every k, j | new Check |
| 2.7 variant threshold (old Check) | same knife, a = 3/4 | variant threshold −0.015872 < 0.492064; difference (a − tr)(g_k + g_(j+1)) = 0.25·2.0317 = 0.5079 > 0 | old Check false | removed |
| 2.7(a) second inequality at a = tr | same | g_(k+1)·tr − g_j(1 − t)r − threshold·r = tr(g_(k+1) − g_k) = 0.5·0.03174 > 0 | fails too, consistent with a ≤ lo(r) | none |
| 2.8 Check, empty board | n = 0 | board(0) = ∅; Range gives X_u = 0 and Y_(u,v) = 0; x = X_F + X_T = 0, y = Y_(u,F) + Y_(u,T) = 0; select_(N,p)(0, 0) = 0 | Cuts_d(0, 0, 0) | C01 |
| 3.9 Check, + 1 of a difference | char 0, 5, 7, 3, 2 | char 0: only 2 maps to 2, \|2\| > 1; char p ≥ 5: 2 + pm, minimum \|·\| = min(2, p − 2) = 2; char 3: −1 ↦ 2, \|−1\| = 1 ≤ e^0; char 2: 0 ↦ 2 = 0 | sharp for 0 and ≥ 5 only | hypothesis added |
| 3.11 Check, sums | focus(σ); wide on a number field; wide on 𝔽_p(T) | \|σ(2)\| = 2 > 1 at the active σ; Arch K ≠ ∅ for a number field; no ring map 𝔽_p(T) → ℂ (it would send p·1 = 0 to p ≠ 0), so the width condition is vacuous and 2 ∈ 𝓞 K has width 0 | sharp only with an active embedding | hypothesis added |
| 1.2(c), cap cited | c = d = 0; point stage | cap(n, 0)·cap(n, 0) ⊆ cap(n, 0); point stage: cap(n, c) = K for c ≥ 0, {0} for c < 0; products: c, d ≥ 0 give c + d ≥ 0; cx ∈ cap by K-linearity | holds | port claim cited from PartV §2.3(e) |
| 3.11, modes over any field | 𝔽_p(T); number field | Sharp/Zoom.lean: `variable {K : Type} [Field K]`, `Zoom (K) [Field K]`; 𝓞 K = integralClosure ℤ K for any field; with Arch K = ∅ the wide mode has no active embedding and every 3.11 law holds vacuously in its bound clause | consistent with filed §11 ("Let K be a field") | note added |

## Checks

Plan validation (`validate_plan`, `design_summary`, the worker's own interpreter):

    []
    design of PressureLawsAndTaggedPacketsPartVI: 3 layers, 13 targets, 39 tests, 0 gaps

Dependency check (`gate --candidate … --only PressureLawsAndTaggedPacketsPartVI`):

    candidate: PressureLawsAndTaggedPacketsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
    depcheck: 91 roadmaps, 379 edges, 0 problem(s)

No UPWARD and no CYCLE line. An earlier run of the same command on this README gave 93 roadmaps, 388 edges, 0 problems: the counts drift as the index of open heads refreshes. The check places the roadmap after Part I because Part V, its real last supplier, is not in the merge order. It belongs right after Part V.

Section check (`gate --sections`, against content):

    UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVI/README.md:74: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
    (the same for README lines 101, 138, 169, 207, 229, 285, 323 and 476, §2.3; 365, 396, 449 and 476, §2.4; 418 and 449, §4.8)
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 15 finding(s) against 032b729a2552 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 15 lines have the one cause of F01: PressureLawsAndTaggedPacketsPartV is a board design, with no content pull request. Against a scratch clone carrying Part V's design README (F01, above), the same check gives `0 finding(s)`. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The citations were left signed on purpose. An unsigned form would hide 15 real prerequisites, and the design and the review both rejected it.

`roadmaps resolve`: one lead only (README line 37, Part V not on main or in a content pull request); no Lean name is found nowhere.

No gate failure was listed for this round.

## For the maintainer

- **Order.** This design should be accepted after PressureLawsAndTaggedPacketsPartV's design (board pull request #43559) and placed after it in the merge order. Every section cites Part V §§2.3, 2.4 or 4.8.
- **For Part V's design.** It writes modes, admissibility and Digits "of a number field K" (its 4.8(b)). Its filed §8(b), OAI26lib Sharp/Zoom.lean and this roadmap's filed §11 all take any field. Part V's repair should state 4.8(b) for any field K; DigitSupply stays a statement about number fields. If it keeps "number field", 3.11–3.13 rest on an extension of its definitions that it does not state, and the any-field assumption recorded in 3.11 and in the §4.8(b) contract here will need an owner.
- Part V's 2.3(e) owns "cap(n, c) is a port". This roadmap now cites it and owns only cap's scalarity, product, safety and All laws (1.2(c)).
- No name that other roadmaps cite changed. No section id changed.

## Beyond the filed text

- 3.11 and the §4.8(b) contract: a note that Part V's definitions of modes are taken for any field K.
- The Layer 3 preamble: the note on Slope_e.
- 1.2(c): the citation of PressureLawsAndTaggedPacketsPartV §2.3(e) for the port claim.
- The Checks changed by F02, F03 and C01. Checks are additions of the design, not filed text.
- 2.7 on the `*Needs:*` line of 3.12 (C02).

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §2 (admissible sums and ports), clause (c) | 1.2(c) | cited: PressureLawsAndTaggedPacketsPartV §2.3(e) for "cap(n, c) is a port"; "scalar" and "cap(n, c)·cap(n, d) ⊆ cap(n, c + d)" reworded, same content. Part V's §2.3(e) states the port claim as filed here. |
| §8 (recipes): its Check on the empty board is not filed; its classification sentence | 2.8 | the statement is unchanged; the manuscript comparison is rewritten in the roadmap's words (F04) |
| §9 (integer signals) | 3.9 | statement unchanged; the manuscript comparison is rewritten (F04); the Check is not filed text |
| §11 (widths and digits) | 3.11 | same ("Let K be a field" as filed); a note on the any-field reading of Part V's modes was added |
| §12 (fuel, the cut and the selector) | 3.12 | statement unchanged; Needs gains 2.7 (C02) beside the filed "§§8–11" |
| §13 (cut words), classification sentence | 3.13 | statement unchanged; the manuscript comparison is rewritten (F04) |
