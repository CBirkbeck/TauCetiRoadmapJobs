# Design report: DESIGN-ObstructionToMixingPartIII

## What the design covers

`packages/ObstructionToMixingPartIII/design/README.md` and `design/plan.json` plan the third and last part of the obstruction to mixing: 7 layers, 23 sections with statements (0.23, 0.24, 1.1–1.5, 2.6–2.7, 3.8–3.10, 4.11–4.13, 5.14–5.18, 6.19–6.21) and the comparison 6.22, which states nothing. plan.json has 23 targets and 56 Checks; the README carries the same Checks plus a few more, and the two supplier-owned general statements are recorded as the two gaps of plan.json, planned here.

- **Headline.** 6.21: NeedsSampling implies the goal; with SamplingFromExpandingNetsPartII §4.19(b) the goal holds (OAI26lib Geo/Relative.lean, relative). The veto is conditional on Active, and the README says so in the Summary, in 6.21 and in remark (ii).
- **Route.** Layers 1–3: finite calculus of one stage (phase shifts, recipe tables, the square and momentum laws, the activation test of a step, bands, the amplifier, tails). Layer 4: consoles, masks as subobjects, seat lengths. Layer 5: tracks, rigs, lasers, harness, synthesis of a running recipe. Layer 6: the cube of a running recipe refuted by ObstructionToMixing §2.12(c), the constants and the clock, realisation, the veto.
- **Ids.** The family scheme of the triage (C1): filed §k is section L.k. The Conventions carry the table. The triage's G1 and G2 became sections of their own in a Layer 0, with the ids 0.23 and 0.24, after the last filed number, as ObstructionToMixing does with 0.28 and 0.29. G3 is 4.13(d), the next free letter.
- **Suppliers.**
  - Open PRs, cited with the section sign on Needs lines: SamplingFromExpandingNets (#9158 head 095dbb5), SamplingFromExpandingNetsPartII (#9109 head e04776a), ActivationOfProjectedProductsPartII (#8982 head 63c359e).
  - Board-only, cited in the bare form (`Name id`) on Needs lines and in the Dependencies paragraphs: ObstructionToMixing, ObstructionToMixingPartII, SimultaneousArithmeticRealization, HyperfiniteLengthCategories I–III. This is the board's practice for such suppliers.
- **Formal statements.** The Conventions name what the acceptance test can state against the pins: 1.1(a)–(c) (Fin half, `Int.negOnePow`, options) and 3.8(b) (Euclidean division in ℕ). Everything else needs the stock of a stage, tables, internal types, R_G or length categories, which the pinned libraries lack.

### Departures from the triage (target.md), with reasons

- **G1 and G2 placement.** They are sections 0.23 and 0.24, not clauses §12(f) and §13(d). The brief asks a statement whose owner is not on main to be planned "in a section of its own that says where it belongs". Both sections say so: 0.23 belongs with HyperfiniteLengthCategoriesPartIII §§3.12–3.13, and 0.24 with HyperfiniteLengthCategoriesPartII §§4.12–4.13. A Layer 0 also keeps the order of dependence (4.12 and 4.13 apply them).
- **G2 hypotheses.**
  - Boundedness is kept. The triage asked whether legality gives it (HyperfiniteLengthCategoriesPartII §3.8(c)). It does not follow from the cited suppliers. §3.8(c) bounds legal ℝˢ-valued maps with moderate values. A legal R_G-valued map lifts to such a map only on a testable index type (§2.7(b), §3.8(f) there), and the internal predicates of A form a type of size 2^|A|ₕ, which need not be testable. The route needs a bound independent of n.
  - Nonemptiness of A is dropped. For A empty, ∅ is the only internal predicate and both sides are 0. The README states this case and the Checks name it.
- **G3 hypotheses.** 4.13(d) drops ker(id + id) = ⊥, which the triage listed. The route reads activity (injectivity of play(walk)), 4.12, 4.13(b) and 0.24, never 2-torsion. In the library, Attic.lean's size uses only the Console fields live and length, the second through hub_all.
- **C7 (statability).** The triage asked the acceptance test to state the theorem of §21, §19(f), §13(c), §18(e) and G1–G3. None of these is statable against the pinned Mathlib and Tau Ceti: the carriers live in board roadmaps, not in the pins. The design follows ObstructionToMixing's precedent: state what is statable (1.1, 3.8(b)) and keep the rest in the README.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) twist_half = −1 | half = 1, 2, 3; x = 0, half − 1 | ⌊(x + half)/half⌋ = 1 for 0 ≤ x < half, so twist = −1; half = 1: twist_a(0) = (−1)^a | holds | — |
| 1.1(a) cocycle | half = 2, a = −1, b = 1, x = 1 | floor: twist_0(1) = 1 = twist_(−1)(0)·twist_1(1) = (−1)(−1); truncation: carry_(−1)(0) = 0 gives 1·(−1) = −1 | holds with the floor; the truncated variant fails | Check added (floor, not truncation) |
| 1.1(a) period | x + 2·half·a = x + half·(2a) | carry = 2a, twist = 1, spin = x | holds | — |
| 1.1(b) shift law turn(w + a, x, spin_a y) | half = 3, w = a = 1, x = 2 | y = spin_1(2) = 0, turn(1, 2, 0) = −1; turn(2, 2, 1) = (−1)^⌊4/3⌋ = −1; twist_1(0)·(−1) = −1 | holds | Check added |
| 1.1(c) glue | w = none | glue(none, v) = none, turn(none, ·, ·) = 0: both sides 0 | holds | — |
| 1.1 classification | ℤ[X]/(X² + 1) | X·X = −1, spin_1(1) = 0, twist_1(1) = −1 | consistent; the cyclic variant (twist ≡ 1) fails twist_half = −1 | Check |
| 1.2(a) signed cell table | r = none; r = 0; a cable label | entries 0; entries in {0, 1}, one phase; cable entries 0 | holds | Checks |
| 1.3(a) rotor | half = 1 | roll = id, rotor_a = (−1)^a·identity, rotor_1 = −identity = rotor_half | holds | Check |
| 1.3(b) orientation | half = 2, a = 1, entry with jump 0 at phases (1, 1) | pre at x′ = x.set(0): 1·twist_1(0) = 1 = turn(1, 0, 1); twist at the target phase gives twist_1(1) = −1 | holds, and the order of pre is pinned | Check |
| 1.4 square law | two-step coefficient; no flash of the id of f | turn(b, m, z)·turn(a, x, m) = turn(a + b, x, z); both composites 0 | consistent with Vote | Checks |
| 1.5(b) strip estimate | a = 1 + ε/s, c = M², w = 1/M | \|x − c\| = w/2 + (ε/s)(M² + w/2) ≤ w/2 + 2M^(−7) (s ≥ M^(−1/1000), ε ≤ M^(−10)); with \|a − 1\| ≤ s: ≥ s·M² | holds; the variant fails | Check |
| 1.5(c) offset law | κ′ = κ + 1, ψ = true | table(solo(f, κ + 1)) = pre(table(solo(f, κ)), rotor_1) by 1.3(b) | consistent | Check |
| 2.6(b) farm count and weight | P false, P true; weight of one cell | 0 members; ν^d members; payload (total/ν)^d/level^(d+8) times ν^d·freq = freq·total^d/level^(d+8) | consistent with the cell widths | Check added |
| 2.6(c) normalisations | input coordinate a, multiplier d | normY(d) + normZ(a + d) = (a − level_s)/total = normX(a) using level_t = level_s + hop; with the opposite sign of normY: (a + 2d − level_s − 2hop)/total | holds; the variant fails | Check |
| 2.7(a) bare table | tones κ ≠ 0 | moves the phase by κ(y), against the one-strand star | only κ = 0 fits | Check |
| 3.8(b) Euclidean band facts | w = 3, k = 7, m = 3; w = 0 | ⌊7/3⌋ = 2, band(6, 3, 7), 7 < 9, 2 < 3, 9 ≤ 9; w = 0 vacuous | holds | Checks |
| 3.8 key | i = 5, j = 0, read = 6 | key = 0 + (6 − 5) = 1; truncated (0 − 5) + 6 = 6 | the order of subtraction matters | Check |
| 3.9(a) block form | C = 2, R = 3, c = 3, r = 6 | solo(f, λ(2, 1))(y, 1, 0); transposed indexing gives λ(1, 2) | holds | Check |
| 3.9(c) | cols = 1 | head = clip(f.s, C) = input | holds | Check |
| 3.10(d) | pack·(I − good) ≤ I | (I − good)/I ≤ n^(−130) | holds | Check |
| 0.23(b) commutation | ℚ², e(a, b) = (a, 0), f(a, b) = (a, a) | range e ⊓ range f = 0, range(e∘f) = ℚ(1, 0), f∘e = f ≠ e∘f | the hypothesis is needed | Check |
| 0.23(c) orthogonality | e(a, b) = (a, 0), f(a, b) = (0, a + b) | e∘f = 0, f∘e(a, b) = (0, a), (e + f)²(1, 0) = (1, 2) ≠ (1, 1) | both orthogonalities needed | Check |
| 0.23(a) | e = id, e = 0 | (⊤, ⊥), (⊥, ⊤); dims add to dim V | holds | Check |
| 0.24 | A = [2], μ(s) = [0 ∈ s]; A empty; \|A\|ₕ not moderate | μ({1}) = 0 vs res(1/2)·1 = 1/2; ∅ only, 0 = 0; μ({a}) = res(1/\|A\|ₕ)·μ(A) = 0 | invariance needed; empty case holds; res taken of the quotient, not res/res (0/0) | Checks; nonemptiness dropped |
| 0.24 route, the progression | c = δ(s) ≠ 0, \|F\| ≤ 2b | moderate n with res(n) ≥ 4b/\|c\| + 1 gives res(n)·\|c\| > 4b ≥ \|F(n) − F(0)\| = res(n)·\|c\| | contradiction as needed | — |
| 4.11 zeros | chip(0) | chip(0) = chip(0) + chip(0) in an abelian group | no 2-torsion needed | Check |
| 4.11 console | V = 0 | dim V = 0 ≠ 1 | no console on 0 | Check |
| 4.12(b) | stage vs hub slots; P = Q = all | dims add to 1; 1 ≠ 1 + 1 | additivity only for disjoint scopes | Checks |
| 4.13(c), (d) | m = all, m = ∅; disjoint m, m′ | dim V·res(1/2) = dim V/2, the stage view; 0 = 0; additivity matches 4.12(b) | consistent | Checks |
| 4.13(d) at dim V = 1 | Part II density #b/(2·#shares) | μ(b) = res(\|b\|/\|shares\|)·dim V/2 = dim V·res(density b) | gives (c) | — |
| 5.14(a) exponents | 128·500·64; 128·1500; 128·500·4000; 128·500·400; 128·200 | 4096000; 192000; 256000000; 25600000; 25600 | holds | Check |
| 5.14 track | half = 1 | N_c = 2 contradicts N_c = 2^(L·g³), g infinite | a track forces an infinite half | Check |
| 5.15(c) tolerance | s² ≤ 1/M_c | the s²-ball lies inside the 1/M_c-ball; the reverse inequality would not suffice | direction pinned | Check |
| 5.16(c) | Abar^(−63) vs gap(62) | res(Abar) = d_c^64000, gap(62) = d_c^(−3968000), Abar^(−63) ≤ Abar^(−62) | holds | Check |
| 5.16(d) loss | the lost stake | res(Abar^(−100)) = gap(100) ≤ gap(99) | holds | Check |
| 5.18(a) arithmetic | gaps | res(Abar)^64·gap(99) = gap(35); res(Abar)^33·gap(62) = gap(29); gap(35) + gap(29) + gap(50) ≤ 3·gap(29) ≤ gap(25) as res(Abar)^4 ≥ 3; b² = res(Abar)^66 ≥ res(Rows) = res(Abar)^64 | holds | Check |
| 5.18(c) margin | gap(24) − gap(25) | ≥ gap(25) = d_c^(−1600000), not ≺_(d_c) 1 | the ≤ₐ error is absorbed | Check |
| 5.18(d) | J a single point; I empty | F ≤ γ gives F ≤ res\|I\|·γ; vacuous | holds | Check |
| 5.18(e) parameters | Sampling's hypotheses | breadth = q^25600, tests = q^25600000 (powers of 2, ≼_q 1); reso = q^256000000 ≥ 2; gap(50) = d_c^(−3200000); a = 4096000 gives q^a = Rows; res(\|Steps\|ₕ)·gap(24) ≤ gap(21) ≤ gap(19) | holds | — |
| 6.19(a) streak | N ≥ 2^40 | (log 2)³/2 = 0.1665; coin·signal ≥ 0.1665·N^(−1540) ≥ N^(−2500) = A^(−5), as 0.1665 ≥ N^(−960) | holds | Check |
| 6.19(c) toll | exponents | res(Abar)^(−5)·res(Nbar)^(−200) = res(Nbar)^(−2700) ≥ res(Nbar)^(−9500) + res(Nbar)^(−15000) | holds | Check |
| 6.19(e) cube clauses | unit = res(prize), signal = res(mist), pop = res(Nbar) | (rough), (clear), (mist) are (a); (short) is (c) with signal/pop^200 = toll | consistent with ObstructionToMixing §2.9 | Check |
| 6.20(a) | 128·2^(idx^(K+1) − 20) | 2^7·2^(…−20) = 2^(…−13) | holds | — |
| 6.20(b) horizon | 11/2^20 vs 57/100000; 2^14 variant | 0.0000105 < 0.00057; 11/2^14 = 0.00067 > 0.00057 | holds; the variant fails | Check |
| 6.20(b) moderate | bit·idx³ ≤ Qbits_K² = Ejbits_1; (bit·idx)² ≤ Qbits_K³ = Ejbits_2 | period ≤ Ej_1, 2^((bit·idx)²) ≤ Ej_2 | holds | — |
| 6.20(d) | (N0^500)^10000 = n^640000000 | 611·2^20 = 640679936 ≥ 640000000 > 639631360 = 610·2^20 | holds, exponent sharp | Check |
| 6.20(e) | s² vs 1/M_c | exp(−2N0^40) ≤ 1/(2·exp N0) ≤ 1/(2·half) = 1/N_c ≤ 1/M_c | holds | — |
| 6.21 | Port sizes; activity; dim V = 2 | 2^50 ≤ h′ ≤ n nonempty (bit infinite); active gives injective play(walk); dim V = 2: dim store ≈ 2·res(prize), (rough) fails since res(mist)·res(Nbar)² ≈ 0.17·res(prize)·res(Nbar)^(−38) | the hypotheses do work | Checks |
| Conventions: post/pre order | play(post(u, g)) = chip(u)∘play(g) | matches OTM II §1.1 gate(post(u, a)) = scalar(u)∘gate(a) | consistent | — |
| Conventions: Square order | diamond (f, g, f′, g′) | F = table(r′, g′), G = table(r, f): f then g′; F′ = table(r, f′), G′ = table(r′, g): g then f′; matches f.t = g′.s, g.t = f′.s; library vote uses tally at (f, g′) | consistent | — |

Context (pass item 2): every Layer 4–6 statement names its standing hypotheses in its section (a console, a track, a meter that is fast). 4.13(d) is stated for a bare active action, with no dim V or 2-torsion hypothesis. Vacuity (item 6): the veto and Can quantify over actions of the stock S that the realisation produces. The cube of 6.19 is built from the console, the track and the recipe, never from arbitrary data. Duplication by object (item 9): idempotents in length categories, proportionality to internal size, negacyclic shifts, NeedsSampling, rotor and console were searched on main and at all open heads (below). Only homonyms turned up: a console of a desk in PressureLawsAndTaggedPacketsPartV, and a rotor in RestrictionSpacesOfStationsPartVI and in a comparison of SamplingFromExpandingNets. They are named under Words with other meanings.

## Notions moved down from later roadmaps

None. The two general sections 0.23 and 0.24 belong by subject to HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartII. Both are earlier in the merge order but exist only as board designs (neither on main nor in an open PR), and neither states them: `grep -i idempot` finds nothing in their accepted designs. They are planned here, each in a section that says where it belongs.

## Proposed Part IIs

None.

## Gaps

Two, both planned in this roadmap (supplier ObstructionToMixingPartIII), as the brief requires for owners not on main:

- `idempotents-in-length-categories`: section 0.23, needed by 4.12.
- `proportionality-to-internal-size`: section 0.24, needed by 4.13.

The README leaves no supplier gap: it has no gap tokens and no supplier-addition requests.

## Sources

- OAI26TSF and OAI26lib are both recorded in `sources.toml`, certified and author-page. Only the locators and cited_for were updated to the README ids.
- OAI26TSF printed pages were checked at the running heads (OAI26TSF line 16813 "338 …", line 16958 "… 341", line 17165 "… 345", line 17323 "348 …"). These are Theorem 12.9 (line 16847, p. 338), Lemma 12.12 (line 16908, p. 340), §12.4.2 (line 16979, p. 341), "Lengths of repeated copies" (line 17191, p. 345), "One matrix for all occurrences of a bit" (line 17222, p. 346), Theorem 12.3 (line 16396, p. 329), and Theorems 11.23–11.24 (lines 15722 and 15740, pp. 315–316). The paraphrase of Theorem 12.9 in 6.22 was checked against OAI26TSF lines 16847–16879.
- Library files opened in the worker's cache at commit 25d68c0: Geo/Relative (OAI26lib line 25ff., relative and NeedsSampling), Goal, Clock, Realize, Console, Reel, Window, Attic, Kine, Select, Sync, Assemble, Rotor, Glide, Cross.
- Library files not opened: Recipe, Loop, Overpass, Speed, Solo, Beam, Farm, Cast, Shine, Scenes, Parade, Strobe, Band, Mural, Parallel, Trail, Wiring, Cars, Dial, Lens, Aperture, Loupe, Harness, Codec, Rainbow, Avatar, Haze, Halt, Pocket, Base, Env. They are under the same manifest entry, but not in the cache, and fetching them would need new keys. Their statements are carried as filed; the triage report lists which of them it read.
- No text is missing and no `needs-references.toml` was written.
- Classical citations: the only classical fact stated (0.24's finite analogue) is given a complete route here and is not cited to any text. No fact is cited from memory.

## Supplier ids: where each was resolved

- **ObstructionToMixing.** The package at board commit 9ee11cf4f (PKG-ObstructionToMixing), whose ids are §1.1, §1.6, §2.8, §2.9, §2.12(c), §§3.13–3.15, 3.17, 3.18, §§4.19–4.22, §5.24, §5.26, §5.27. Its Downstream consumers already list this part's uses.
- **ObstructionToMixingPartII.** No design exists. The ids follow its triage's C1 (family scheme: 1.1–1.7, 2.8–2.10, 3.11–3.15, 4.16–4.21), and the contents were read from its filed text. The ids cited are 1.1, 1.3, 1.4, 2.8–2.10, 3.14, 3.15, 4.16–4.21. They need rechecking when its design exists.
- **SimultaneousArithmeticRealization.** Its design at board commit 82ffd1fd1 is not accepted (two needs_changes reviews). The ids cited, 1.1, 1.2 and 1.6, follow its Numbering table.
- **HyperfiniteLengthCategories I–III.** Their accepted designs at fb1bb0e0c, 18aea6d56 and 9c06a14ee.
- **SamplingFromExpandingNets.** Open PR #9158: §§1.1, 1.3–1.7, 4.21.
- **SamplingFromExpandingNetsPartII.** Open PR #9109: §4.19(b).
- **ActivationOfProjectedProductsPartII.** Open PR #8982: §4.14(a), (c), (e).
- **Mathlib names**, grepped at pin 9a422c5: `Int.ediv_emod_unique''` (Data/Int/Lemmas.lean:116), `Int.negOnePow` and `Int.negOnePow_add` (Algebra/Ring/NegOnePow.lean:31, 35), `Finset.exists_subset_card_eq` (Data/Finset/Card.lean:679), `Fintype.equivOfCardEq` (Data/Fintype/EquivFin.lean:142). `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul` and `Nat.div_mul_le_self` are Lean core declarations at the pinned toolchain (Init/Data/Nat/Div/Basic.lean:241, 314, 310). `Fin`, `Option.bind` and `Option.map` are core too. No elaboration was run, since this brief gives no Lean command.

## Ownership against open pull requests

Checked with `roadmaps grep` over main and all 524 open heads, for these objects:
- idempotents in a length category (both word orders): no match;
- "negacyclic": no match;
- "proportional to … cardinality/size": no match;
- NeedsSampling: only SamplingFromExpandingNetsPartII's consumer note naming this part;
- rotor and console: homonyms only, listed above.

The triage's consolidation (its report) found no overlap with the board's open targets and designs. The consumers' targets (InterpolationAtRetainedPlacesPartV, VerticalFluxReductionPartII–III, RestrictionToSynchronizedIntervalsPartVIII) cite §§20–21 and are listed under Downstream consumers. VerticalFluxReductionPartII's mention of "§§3, 13" and VerticalFluxReductionPartIII's "§12(c)" are homonym notes in those targets, not citations. No `scratch/overlaps.md` was provided.

## Dependency check

```
candidate: ObstructionToMixingPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNetsPartII (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 791 edges, 0 problem(s)
```

No UPWARD or CYCLE line. ObstructionToMixingPartII and SimultaneousArithmeticRealization are design-stage suppliers outside the merge order, as the family siblings already have them. SimultaneousArithmeticRealizationPartII–V cite SimultaneousArithmeticRealization in the same bare form. The intake places this roadmap after them when their designs are accepted.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 9366269e1950 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Section-sign probe.** A bogus signed id `SamplingFromExpandingNets §9.99` was refused on a probe copy, so the signed ids of the three open-PR suppliers are really read at their heads.
- **First draft.** The draft had 114 UNRESOLVED lines. Its Conventions bullet on citation form contained a literal "*Needs:*" followed by signed examples of the board-only names, which put those names in the reader's unknown set. Rewording the bullet without signs gave 0.
- **Other scans.**
  - `gates.scan_process_residue`: [].
  - `gates.scan_private_paths`: [].
  - `gates.scan_dropped_names` with `dropped-names.txt` and the never-cite list: [].
  - The citation resolver lists only the six board-only names, which exist only as board designs or targets.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (three parts, headline, statuses, owned elsewhere, notation) | Summary; How to read the build; Conventions (Numbering, Sources and statuses, Notation); Scope and ownership | reworded |
| What the statuses mean (T1, T2, closed terms) | Conventions, Sources and statuses; every section's Status line | same |
| §1 Phase shifts | 1.1 | reworded (classification added as a comparison line) |
| §2 Recipes and their tables | 1.2 | reworded (clauses lettered (a)–(c)) |
| §3 The rotor; offsets, filters, slices, tints | 1.3 | reworded (flash predicates ψ) |
| §4 The square law around a diamond | 1.4 | reworded (second recipe r′, cone exponent η, momenta μ, ξ, ξ′); status T2 |
| §5 Momentum; solo recipes | 1.5 | reworded (tones κ, nodes c, c′); statuses (a), (b) T2, (c), (d) T1 |
| §6 Beams and lamps | 2.6 | reworded; status T2 |
| §7 The parade and the test gate | 2.7 | reworded (designs τ < tests) |
| §8 Bands and ferries | 3.8 | reworded (boards u) |
| §9 The amplifier and the mural | 3.9 | reworded (stanzas λ, murals Λ) |
| §10 Band shifts intertwine; tails | 3.10 | reworded (switches π, π′) |
| §11 Consoles | 4.11 | reworded (action ρ; laws grouped (a)–(c)) |
| §12 Masks as subobjects; wiring | 4.12 | same clauses (a)–(e); route through 0.23 |
| §13 Switches and the sizes of seats | 4.13(a)–(c) | reworded (node masks m); the deficit argument is 0.24, which (c) applies |
| §14 Tracks; recipe operators and waves | 5.14 | reworded (bands → breadth; N → N_c) |
| §15 The rig of a step | 5.15 | reworded (node predicates l, l′) |
| §16 The laser of a step | 5.16 | same |
| §17 The harness and readout | 5.17 | reworded (choir Γ) |
| §18 Selection and synchronisation | 5.18 | reworded (menu 𝔐, murals Λ); (d) for every legal F ≥ 0 as filed |
| §19 The cube of a running recipe | 6.19 | same |
| §20 Constants, the clock, large hyperreals, the environment | 6.20 | reworded (phase → period; clock(h) → clock_G) |
| §21 The veto | 6.21 | same, with the four remarks (i)–(iv) |
| §22 What the manuscript states | 6.22 | reworded (printed pages instead of lines of build/main.tex; the nine differences one line each) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources; licence | References; sources.toml | same |

Citations as filed: every filed citation of a supplier §k is carried at the supplier's layered id (table above). No cited name was moved to another roadmap. The section check refused none of them in the bare form.

## Beyond the filed text

- Layer 0: 0.23 (idempotent endomorphisms in a length category) and 0.24 (proportionality of bounded legal additive invariant residue functions to internal size), the triage's G1 and G2. Each says where it belongs.
- 4.13(d): seat lengths for every active action on any object, the triage's G3, without the 2-torsion hypothesis.
- The negacyclic classification of 1.1 (comparison only), the Conventions with computed witnesses, the notation table, the Words-with-other-meanings note, and the Checks of every section.
- Downstream consumers, Scope and ownership, Exact supplier contracts, and the plan of the acceptance test (1.1(a)–(c), 3.8(b)).

## Doubts about the filed text

- No filed statement is believed false.
- Plain readings, not corrections:
  - "N_H" (§20) is HyperfiniteLengthCategoriesPartII's horizonN.
  - "the constant c = 57/100000" is written out, to avoid the clock letter.
  - "d_e" in §7(b) (θ_d(x) holds if and only if scan_d(d_e, x) ≠ none) is the stage's d = n^200, written d in 2.7(b).
- The named development's status was checked where the files were open: relative, Goal, Veto, Active, clock, Live and realize, Console, size, and the Reel calculus match the filed statements. The other files (Sources, above) were not opened; their statuses stay as filed.
