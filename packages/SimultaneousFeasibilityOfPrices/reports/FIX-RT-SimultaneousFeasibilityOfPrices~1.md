# FIX-RT-SimultaneousFeasibilityOfPrices~1

Both passes returned `accepted` with no finding (P1 or P2). Pass a raised four small corrections and three format notes, and pass b three small corrections and three format notes. Four pairs overlap, and each pair is settled once below. I settled every item on the mathematics, against the README, the open head of SimultaneousFeasibilityOfPricesPartII, ConvexAnalysisAndDuality on main and the gates. Changed: `packages/SimultaneousFeasibilityOfPrices/README.md`, `Suggested.lean` (one binder and two docstrings) and `sources.toml` (one year). `additions.json`, the unit files, `metadata.toml` and `design/plan.json` are unchanged.

## RT-SimultaneousFeasibilityOfPrices~1a/C01, RT-SimultaneousFeasibilityOfPrices~1b/C01 (small correction) — applied differently

4.16 Needs line: "Layer 1 (its section on alternatives …)" → "Layer 1 (its section 1.5 on alternatives …, at the end of that layer)", which names the id. The section check refuses the asked `ConvexAnalysisAndDuality §1.5`: a scratch probe gave `UNRESOLVED: …README.md:495: ConvexAnalysisAndDuality §1.5: not in the README`. The form used gave 0 findings.

## RT-SimultaneousFeasibilityOfPrices~1a/C02, RT-SimultaneousFeasibilityOfPrices~1b/N01 (small correction) — not actionable in this package: it concerns which of two adders of ConvexAnalysisAndDuality §1.5 merges first and the pull request's description, neither of which this package's files decide

Confirmed: the head of SimultaneousFeasibilityOfPricesPartII (#8496) adds `### 1.5 Alternatives for convex sets` to ConvexAnalysisAndDuality, and main's Layer 1 still ends at `### 1.4 Linear alternatives`. Both remarks ask for no edit. The second adder to merge renumbers; see the maintainer notes.

## RT-SimultaneousFeasibilityOfPrices~1a/C03 (small correction) — applied

2.8 Check: "*The volume bound is attained.*" → "*… attained when some shape has volume M.*". Added: a colour of mass 1 gives M slots of volume M and a key of that shape (1.6(c)); with every mass 0 the bound is not attained. 2.8's Needs line and Dependencies now list 1.6.

## RT-SimultaneousFeasibilityOfPrices~1a/C04 (small correction) — applied differently

Conventions, Downstream consumers and Scope: "Part II states the same sections again …", with the clauses of 1.1 it repeats, → "Part II refers to the sections it uses by the ids 0.N of its Layer 0", owned here. I did not use the suggested "cites … as §N": in Part II, §N is its own section k.N (its Conventions).

## RT-SimultaneousFeasibilityOfPrices~1a/N01, RT-SimultaneousFeasibilityOfPrices~1b/N02 (format note) — applied

The Needs lines and Dependencies now list direct uses. As asked: 3.11 + 1.2, 1.5; 3.12 + 1.3, 1.5; 4.14 + 1.5; 5.19 + 1.6, 3.11, 3.12. The same pattern, found by a scan: the scale (1.5) in 2.8, 4.15, 4.17, 5.18 and 5.20; 1.6(c) in 5.18; and wr, we (3.11) in 5.20. There are no cycles.

## RT-SimultaneousFeasibilityOfPrices~1a/N02, RT-SimultaneousFeasibilityOfPrices~1b/N03 (format note) — applied

1.4 Check *Two occurrences in diff*: "(2.9(d))" → "(2.9(d), used by this Check only)". "5.19(b) gives" → "5.19(b) (used by this Check only) gives". Neither later section is added to 1.4's Needs line.

## RT-SimultaneousFeasibilityOfPrices~1a/N03 (format note) — applied

`sources.toml`, Tao10: `year = 2009` → `year = 2010`. This is the year of Combin. Probab. Comput. 19 (2010), which the entry's venue and the README's reference give, and it matches the Tao10 entries of the SimultaneousFeasibilityOfPricesPartIII and PressureLawsAndTaggedPacketsPartV packages. The key, DOI, arXiv id and fetch record are unchanged.

## RT-SimultaneousFeasibilityOfPrices~1b/C02 (small correction) — applied

1.1(f): "A_c a finite abelian group with at least two elements" → "A_c a finite set with a marked element 0 and at least two elements"; "(no additivity is asked)" → "(F is any map)". To match: the Summary, the Check "(f) needs two elements" (A_c = {0}), the Lean binder (`AddCommGroup` → `Zero`) and the docstrings.

## RT-SimultaneousFeasibilityOfPrices~1b/C03 (small correction) — applied

1.6 Check *Padding*: "for every t, test_t is the identity of α half the time on average" → "test_t is the first projection α × (empty shape) → α when β(t) = 1 and 0 when β(t) = 0; by fairness, 2·E_t g(test_t) = g(first projection) + g(0) for every real function g of the map".

## Checks run

- **Elaboration.** `lake env lean packages/SimultaneousFeasibilityOfPrices/Suggested.lean`, run from the content checkout, exits 0. The only messages are two `declaration uses 'sorry'` warnings, at lines 85 and 103. No `TauCeti.*` module is imported.
- **`#check @` comparison.** I put a scratch copy of the file, with `#check @` for all four declarations, in one file and elaborated it once. The changed declaration elaborates as `card_colour_le_of_injective : ∀ {C S S'} [DecidableEq C] [Finite S] [Finite S'] (col col') (A : C → Type) [∀ c, Zero (A c)] [∀ c, Finite (A c)] [∀ c, Nontrivial (A c)] (F) …`. This is the README's 1.1(f): C arbitrary, S and S′ finite, a finite alphabet with a zero and at least two elements. `Shape`, `Shape.card_cell_le_of_injective` and `colourProj` are unchanged, and each matches 1.1(a), 1.1(b) and e_c of 1.1(f). No binder is lost.
- **Dependency check:** `depcheck: 131 roadmaps, 623 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line. A paired run on the README as it stood before this round gives the same line, which is also the reviewers' count. An earlier single run on the repaired README printed `129 roadmaps, 619 edges, 0 problem(s)`, but rerun back to back with the original, both print 131 and 623.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)`
  - `sections: 0 finding(s) against e6b6527731b1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Needs scan.** A scratch script compares the own section ids each section's body names with its Needs line. After the edits, four kinds of id remain, and none is a need. 1.1 names 1.3 in its Comparison. 1.4's Check names 2.9 and 5.19, both marked "used by this Check only". 3.13 names 4.14 and 4.17 as steps of Part II's route, and 1.5 in the comparison. In 4.17 a false hit on "⌈1.5⌉" is now covered by the added 1.5.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.16 | ConvexAnalysisAndDuality Layer 1 (its section 1.5 on alternatives for convex sets, which this roadmap adds at the end of that layer) | Layer 1 on main (e6b6527) ends at `### 1.4 Linear alternatives`; the section is this package's unit `additions/convex-set-alternatives.md`, id 1.5 (`additions.json`) | yes: statement (1), with ι finite nonempty, s convex and no point with all coordinates negative, which are the hypotheses of 4.16 | the wording of the Needs line changed; the unit is unchanged |

The other changed sections (1.1, 1.4, 1.6, 2.8, 3.11, 3.12, 4.14, 4.15, 4.17, 5.18–5.20) had only own-section ids added to their Needs lines, or wording changed in a statement or a Check. Their citations of other roadmaps are unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(f) with pointed alphabets | A_c = {0, ⋆}, no group law; S one element of colour c, S′ two | image of e_c: 2^1 = 2 points in Sig_A(S), 2^2 = 4 in Sig_A(S′); F(x) = (x, 0) is injective and commutes with every e_c; 1 ≤ 2. In reverse, 4 > 2, so no injection exists | true without a group law | hypothesis weakened |
| 1.1(f), degenerate | A_c = {0}; colour c absent from S; C empty | 1^2 = 1^1, so the unique map is injective, yet 2 > 1 (the Check); a = 0 gives 1 ≤ 2^b; C empty forces S = S′ = ∅, and the statement is vacuous | "two elements" is needed; the other cases hold | Check reworded to A_c = {0} |
| 1.1(f), bijective clause | F bijective | F⁻¹(e_c y) = F⁻¹(e_c F(F⁻¹ y)) = F⁻¹(F(e_c F⁻¹ y)) = e_c(F⁻¹ y), so F⁻¹ commutes; a ≤ b and b ≤ a | holds | none |
| 1.1(b) as a case of (f) | A_c = ℤ/m, m = 2 | ℤ/2 has a zero and 2 elements; the indicator of c acts as e_c | case kept | none |
| 2.8 Check | a colour of mass 1 with M slots; all masses 0 | vol = M·1 = M ≤ M, so the key of 1.6(c) has volume M; its seed is good (depth 0 ≤ J); a lot of M copies has size M and Σ vol = M·M = M^2. All masses 0 give Σ vol = 0 < M^2 | true | title made conditional |
| 1.6 Padding Check | Ω = {0, 1}, β = id, g the indicator of pr₁ (α with one slot); α the empty shape | E_t g(test_t) = (0 + 1)/2, and 2·(1/2) = 1 = g(pr₁) + g(0) = 1 + 0; for the empty α, pr₁ = 0 and 2g(0) = g(0) + g(0) | true | reworded |
| Part II id mapping (C04) | the ids of Part II's Layer 0 at its head | 0.1–0.12, 0.14, 0.15, 0.17–0.21 (19 sections) ↔ 1.1–1.7, 1.21, 2.8–2.10, 3.11, 3.12, 4.14, 4.15, 4.17, 5.18–5.20 (19 sections); there is no 0.13 or 0.16 | the new sentences are true | three passages reworded |
| Needs additions | section graph | added ids: 2.8 ← 1.5, 1.6; 3.11 ← 1.2, 1.5; 3.12 ← 1.3, 1.5; 4.14, 4.15, 4.17 ← 1.5; 5.18 ← 1.5, 1.6; 5.19 ← 1.6, 3.11, 3.12; 5.20 ← 1.5, 3.11. Each precedes its section; 1.5 needs nothing, 1.6 needs 1.1, 1.4 and 1.5, and 1.3 needs 1.1 and 1.21 | acyclic; the section check reports 0 findings | Needs and Dependencies |
| 4.16 Needs forms | `§1.5` form; bare-id form | probe A: 1 UNRESOLVED; probe B: 0 findings | bare-id form kept | Needs line |

## For the maintainer

- **Two adders of ConvexAnalysisAndDuality §1.5.** The open pull request of SimultaneousFeasibilityOfPricesPartII (#8496) and this package both add `### 1.5 Alternatives for convex sets`, with the same two statements. If #8496 merges first, the port finds the same two statements at §1.5 on main. This package's unit then repeats them and should be dropped, and 4.16 and the supplier contract should cite main's §1.5. If this package merges first, #8496 renumbers or drops its copy.
- **Needs line of 4.16.** The line names the id 1.5 in the bare form, because the section check does not apply the package's addition. Once the unit is on main it can read `*Needs:* ConvexAnalysisAndDuality §1.5.`, as the Layer 4 Dependencies paragraph already does.
- **Lean name with a changed signature.** `card_colour_le_of_injective` now takes `[∀ c, Zero (A c)]` in place of `[∀ c, AddCommGroup (A c)]`. `roadmaps grep` finds it nowhere on main or at any open head, and no board package cites 1.1(f), so no consumer changes. No other name changed.
- **Ownership against open pull requests.** This round adds no object. The weakened 1.1(f) stays this roadmap's own statement.
- **Dependency-check counts.** The counts moved between single runs (129/619, then 131/623) with no change to the README. Back-to-back runs on the old and new README agree at 131/623, so the edits added and removed no cross-roadmap edge.

## Beyond the filed text

- 1.1(f) at the generality of pointed finite alphabets (it was not filed in either form), with the Summary's counting headline and `card_colour_le_of_injective` to match.
- The conditional title and the existence remark of the 2.8 Check, and the reworded Checks of 1.4 and 1.6.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | outcome |
| --- | --- | --- |
| §1 | 1.1 | same: clauses (a)–(e) are unchanged; only (f), beyond the filed text, is generalised, with one Check |
| §4 | 1.4 | same statements; one Check reworded |
| §6 | 1.6 | same statements; the padding coupon is as filed, and one Check is reworded |
| §8, Needs "§§1, 2, 7" | 2.8 | same statements; the Needs line also lists 1.5 and 1.6 (§§5, 6); one Check is reworded |
| §11, Needs "§§4, 6–8" | 3.11 | same statements; the Needs line also lists 1.2 and 1.5 (§§2, 5) |
| §12, Needs "§§4, 6, 7, 11" | 3.12 | same statements; the Needs line also lists 1.3 and 1.5 (§§3, 5) |
| §14, Needs "§§2, 7, 8" | 4.14 | same statements; the Needs line also lists 1.5 (§5) |
| §15, Needs "§§7–10, 14" | 4.15 | same statements; the Needs line also lists 1.5 (§5) |
| §16, Needs "the addition to ConvexAnalysisAndDuality §1" | 4.16 | same; the Needs line names the id 1.5 of that addition |
| §17, Needs "§§7, 8, 14–16" | 4.17 | same statements; the Needs line also lists 1.5 (§5) |
| §18, Needs "§§8–12" | 5.18 | same statements; the Needs line also lists 1.5 and 1.6 (§§5, 6) |
| §19, Needs "§§9, 10, 18" | 5.19 | same statements; the Needs line also lists 1.6, 3.11 and 3.12 (§§6, 11, 12) |
| §20 | 5.20 | same statements; the Needs line also lists 1.5 and 3.11 (§§5, 11) |
