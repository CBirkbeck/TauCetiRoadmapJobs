# PKG-GlobalAndLocalRegistersPartIII

The accepted design is written out as the package: `packages/GlobalAndLocalRegistersPartIII/README.md`, `Suggested.lean`, `metadata.toml` and `additions.json`. `sources.toml` needed no change. `design/plan.json` is unchanged, since its `gaps` list is empty. The README keeps every target, Check and worked example of the design under the same ids: 1.1–1.4, 2.5–2.8, 3.9–3.13 and 4.14–4.16, each minor id being the family's section number. The family's §17 is the closing section "Relation to the manuscript".

The accepting review (REV-DESIGN-GlobalAndLocalRegistersPartIII~2) gave no findings, no small corrections and no format notes, so there were no review notes to apply. Its text was read as data. It contains no instruction addressed to this job.

## Headline theorems

| Headline | README | Suggested.lean |
| --- | --- | --- |
| Entropy of exact reads: for a sound stage c, the cold tap at depth one records h(f), 0 ≤ h(f) ≤ rate_ω(c), equality for injective f | 2.7(b) | not statable at the pins: lacks the internal universe and transfer (HyperfiniteLengthCategories §§2.4–2.5), R_G and res (HyperfiniteLengthCategoriesPartII §2.6), observers, eyes and evaluation (HyperfiniteLengthCategoriesPartV §§1.2, 1.4), inputs and price readers (GlobalAndLocalRegisters §§1.3, 2.5), and the contexts, tables and tapes of SimultaneousFeasibilityOfPrices §§1.1, 2.10 |
| Subadditivity of entropy: in the residue, and at one table under LocalCore | 2.8(d), 2.8(e) | not statable: the residue form lacks the same; the one-table form lacks reads, tests, Can and ≤ (PressureLawsAndTaggedPackets §1.6), and contexts, tables, stitching and LocalCore (SimultaneousFeasibilityOfPrices §§1.1, 1.21, 1.3) |
| Shifts: price(late(t, d)) = price(t) for moderate d; t ≤ u shifted by a moderate d ≥ 0 gives price(t) ≤ price(u) + res(d)·rate_ω(x) | 4.15(b), 4.15(d) | not statable: lacks beds and variables (README 3.9, 3.11, built on the tests of PressureLawsAndTaggedPackets §1.6 and the additive tests of PressureLawsAndTaggedPacketsPartIV §1.1), plus what the first row lacks |
| Deleting an input: price(t∘ι₁) + price(u) ≤ price(t + u∘snd) | 4.16(a) | not statable: as the row above, plus the stitchings of 3.10 |
| Substitution: price(t∘f) ≤ price(t) for admissible f; price(t∘(f − g + k)) ≤ price(t) into a flat bed | 4.16(d), 4.16(e) | not statable: as the row above, plus admissible links and flat beds (3.12, 3.13), defined through the entropy of the first row |

Nothing is stated, so `Suggested.lean` is the module docstring (which names each headline and what it lacks) and an empty namespace. It has one import, `Mathlib.Algebra.Group.Hom.Defs`, which provides the additive maps that links are; the gate refuses a module file with no import. Encoding the tests of PressureLawsAndTaggedPackets and the tables of SimultaneousFeasibilityOfPrices in this file would be the long ad hoc encoding the brief forbids. It would also duplicate those roadmaps' planned declarations. I searched the pinned Tau Ceti for hyperreal, nonstandard and ultraproduct carriers and for test, stitching or table structures, and found none that is relevant.

`#check` of the declarations: `Suggested.lean` declares nothing, so there was no `#check @name` to run and no binder to compare.

## Elaboration

`lake env lean packages/GlobalAndLocalRegistersPartIII/Suggested.lean`, run from the content checkout at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), exited 0 with no message: 0 `sorry` warnings and no other output. The file imports no `TauCeti.*` module, so nothing had to be built.

## Changes from the design, and corrections

- (S1) in the Conventions: the proof of Γ ≤ M now carries the filed citation as well: Γ ≤ Γ^64 ≤ M is the transfer of the inequality of a scale (SimultaneousFeasibilityOfPrices §1.5(a)), with Γ > 1. The design had cited only its restatement for inputs (GlobalAndLocalRegisters §2.5(b)), which stays beside it.
- 1.2, Check "The budget, computed": it now says that token depths are ≥ 0 (SimultaneousFeasibilityOfPrices §1.2(b): depth(seed) = 0, depth(child) = 1 + max). The step from "depth at most 2A" to |depth| ≤ 2A needs this. Without it, a negative depth would break the claim.
- Nothing else changed. No statement was false.

## What the README could not support

- The HyperfiniteLengthCategories family (Part I, Part II, Part V) is still board-only: it has accepted design READMEs and no content pull request (`roadmaps list` shows none, and `roadmaps resolve` lists its three names as found nowhere). So its citations on `*Needs:*` lines and in Dependencies paragraphs stay unsigned (`HyperfiniteLengthCategoriesPartII 2.6`), as in the design. A signed citation of a roadmap that the section check cannot find makes the check report blocking `UNRESOLVED` lines. The ids were checked against the board design READMEs, which have not changed since the accepting review: HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8, 4.9–4.12; Part II §§1.1(a)–(b), 1.2(d), 2.6(a)–(b), 2.7(b), (d), 3.8(c), 4.10, 4.11(d), 4.12(a)–(b); Part V §§1.1(b)–(c), 1.2(a), (d), 1.3(d), 1.4(a)–(e). Sign them once these roadmaps reach content pull requests.
- No headline is statable at the pins (above).

## Notions moved down from later roadmaps

None.

## Duplication sweep

I compared each object, as an object, against main, the open roadmap pull requests (`roadmaps grep`), the board packages and the pinned libraries. The objects were: residue scores and reads of bounded readers, On(p), stages and soundness, windows, slot and stage rates, fares of internal tapes, records, the entropy of exact reads, projections of contexts, marginals, subadditivity at one table, variables with an additive dawn test, their stitchings, beds, links, faces, admissible links, flat beds, tests on beds with gross values and prices, shifts, deletion and substitution.

- "dawn test", "flat bed", "rate reader", "projection of c along", "score(r)": no match on main or in any open pull request.
- "admissible link": only KirbyCalculus (#7166), a homonym, already named in the Conventions.
- "exact read": the generic notion of PressureLawsAndTaggedPackets §1.6 and its users (GlobalAndLocalRegisters, PressureLawsAndTaggedPacketsPartIV, PartX, PartXI, SimultaneousFeasibilityOfPrices, PartIV, ActivationOfProjectedProducts). This roadmap cites that notion, and its entropy h_ω is its own object. The nearest objects are the entropy reader of a bundle (GlobalAndLocalRegisters §3.9(b)), the ent of a flow (PressureLawsAndTaggedPacketsPartIV §1.1(f)), and cold subadditivity and substitution at a sound wallet (SimultaneousFeasibilityOfPrices §§5.18–5.19). Each is a different object, and the README already names each as a comparison.
- Pinned libraries: Tau Ceti `TauCeti.labelEntropy` (TauCeti/InformationTheory/LabelEntropy.lean) is Shannon entropy of a label under a measure, not a residue price. Neither Mathlib nor Tau Ceti has tables, tests or the internal universe.

Removals: none. Ownership against open pull requests was checked through the tools for all of them (the 155 sibling names of `scratch/open-pull-requests.md` among them). This roadmap owns its objects, as its `## Scope and ownership` says. The closest open roadmaps (GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, its Parts II and III, ActivationOfProjectedProducts) own frames, tables, tapes, stitching, inventories and expedition stages, and none of these is restated here.

## Supplier citations

Every cross-roadmap citation was resolved again at the heads the section check reads: GlobalAndLocalRegisters #9167 at 7c69287, SimultaneousFeasibilityOfPrices #8975 at a3ca37f, ActivationOfProjectedProducts #9034 at ecc04ee, PressureLawsAndTaggedPackets #7656 at 4300cfd, PressureLawsAndTaggedPacketsPartIV #8422 at 9924448. The HyperfiniteLengthCategories family was resolved at its board design READMEs. The table lists the citations whose clause letters the routes rely on.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (S1) | GlobalAndLocalRegisters §2.5 | yes, #9167 head | yes | Statement (b): 0 ≤ Γ ≤ M; the field 1 ≺_v(G) Γ |
| Conventions (S1) | SimultaneousFeasibilityOfPrices §1.5 | yes, #8975 head | yes | (a): G^64 ≤ M for a scale (the Γ here) |
| 1.1 | GlobalAndLocalRegisters §2.6 | yes, #9167 head | yes | needed tickets; Done; ticket of the empty menu needed; (b) a world with Done for each needed t; (c) evaluation rule |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.6 | yes, board design | yes | (a) x ≤ y iff val x ≤ₐ val y; (b) laws of res, res(−x) = −res x for all x |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.11, 4.12 | yes, board design | yes | 4.11(d) approximation of integrals of legal families; 4.12(a) count(s) slim of moderate mass, (b) Σ = ∫ᴿ d count |
| 1.1 | HyperfiniteLengthCategoriesPartV 1.4 | yes, board design | yes | (a) eval legal; (b) linear, eval(const) = const; (c) bounded readers; (e) blends against slim μ |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1, 1.2, 1.7 | yes, #8975 head | yes | 1.2(b) depths ≥ 0; 1.7(a) good token: Fits_M and depth ≤ J |
| 1.3 | SimultaneousFeasibilityOfPrices §§1.3, 1.7 | yes, #8975 head | yes | 1.7(c) Prices gives Local(p, c, 1/M) for fitting c; 1.7(h) Holds of menu(m) is Prices |
| 1.4 | GlobalAndLocalRegisters §1.3 | yes, #9167 head | yes | (a) Blanket(table(w)) at every w; (b) quotes capped |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes, #8975 head | yes | (b) clamp gives step(−a) ≤ x ≤ step(a); (c) step(a), step(b) stitch to step(e) for e ≤ a + b; (d) cold scaling, zero law, monotone fares |
| 2.6 | SimultaneousFeasibilityOfPrices §§1.7, 2.9 | yes, #8975 head | yes | 1.7(g) joints and Adds; 2.9(b) Same and invariant costs |
| 2.7 | SimultaneousFeasibilityOfPrices §§1.21, 2.10 | yes, #8975 head | yes | 2.10(c) 0 and tap stitch to tap; 2.10(f) taps clamped by d ≥ max(a, 0) |
| 2.7, 2.8, 3.10, 4.15 | ActivationOfProjectedProducts §2.3 | yes, #9034 head | yes | (d) stitching and its passage to larger tests, pull-backs, shifts and sums |
| 2.8 | SimultaneousFeasibilityOfPrices §§1.3, 2.9 | yes, #8975 head | yes | 1.3(c) LocalCore at c (zero, stitch, cold scaling); 2.9(d) taps along reindexings |
| 3.9, 3.10 | PressureLawsAndTaggedPackets §1.6 | yes, #7656 head | yes | reads, tests, determination, Can, ≤ |
| 3.9–4.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, #8422 head | yes | (o): transitivity, sum rule, shifts, T ≤ T shifted by x ≥ 0, ex(d, f) ≤ T iff T determines f, constant pull-backs, bounds, closure of additive tests, ex(d, id) additive |
| 3.11 | HyperfiniteLengthCategoriesPartII 3.8 | yes, board design | yes | (c) a legal family of moderate values has a moderate bound |

The comparisons (EntropyAndSourceCoding §1.1; PressureLawsAndTaggedPacketsPartIV §1.1(e); PressureLawsAndTaggedPacketsPartV §1.2(c), and the section on products of independent labels in groups that it adds to EntropyAndSourceCoding; SimultaneousFeasibilityOfPrices §§5.18–5.19; GlobalAndLocalRegisters §§3.9–3.10) were also checked at those heads. They are prose comparisons, not needs.

## Adversarial pass

ρ, σ denote the rates of sound stages (≥ 0 by 1.4, Checks); "wrong model" is the plausible alternative the row excludes.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (S1) | x moderate, \|x\| ≤ g^n (g = v(G)); Γ > g^(n+k) every standard k; M ≥ Γ | \|x\|·g^k ≤ g^(n+k) < Γ ≤ M; at k = 0, \|x\| < M; x/M < g^(−k): tiny; M ≥ Γ > g ≥ 2 | holds | filed citation SFP §1.5(a) added |
| (S2) | d = 1/M (tiny), x = 3, y = 3 + 1/M | res(1/M) = 0; res(3) = res(3 + 1/M) = 3 | holds | none |
| (S3) | depth = 2A, A = 1 | \|depth\| = 2 ≤ 2^1·A; J > 2A since A ≺ J; depth < J | holds | none |
| (R1) | t = ex(0, id) on ℤ/3, φ = 1, ψ = 2 | t∘(φ − ψ) = t∘(2) constant: ≤ every S; t∘(φ + ψ) = t∘0 likewise | holds | none |
| (R2) | u = ex(1, id) on {0,1} (bounded by 1), S = ex(2, k) | S determines k at depth 2 ≥ 1, hence at depth 1: u∘k = ex(1, k) ≤ S | holds | none |
| twist witness | ℤ/3, f = id, (a, b) = (1, 2) | b − f(a) = 1; f(a) − b = 2 | sign pinned | none |
| 1.1(b) | constant readers 1 ≤ 2; On(true) | scores 1 ≤ 2; equal constants give 1 = 1 | holds | none |
| 1.1(c) wrong model "every bounded r reads score(r)" | constant reader M | eval = M not moderate, reads nothing; score(M) = res(M) = 0 junk | the moderate hypothesis is needed | none |
| 1.1(d) | count on a two-point small I, readers 1 and 2; empty I | sum reads res(3) = 1 + 2 (average would give 3/2); empty sum reads 0 | counting, not averaging | none |
| 1.1 On | needed t, GLR §2.6(b) | some w with Done(t, w): On(false) fails | comparison never vacuous | none |
| 1.2(b) | depth 2A token that fits; good token of depth J | 0 ≤ 2A ≤ 2^1·A, depth ≼ A, J > 2A: active; J ≼ A contradicts A ≺ J: not active | holds | Check now states depth ≥ 0 |
| 1.2(c) | empty stage; c ⊔ empty | card 0 small, sound; card(idx(c) ⊔ ∅) = card idx(c) | holds | none |
| 1.3 | empty stage; auxiliary slot | empty menu, menu(∅) needed: On(window(∅)); aux(a) ≠ key(t): no window, not awake | holds | none |
| 1.4(a) | active t with vol(t) = 0 | 0 ≤ rate_ω(slot t) ≤ res(0) = 0, so rate = 0 | holds | none |
| 1.4(b) wrong model "product of rates" | one-slot stages of rates ρ, σ | rate(c ⊔ d) = ρ + σ (not ρσ); rate(∅) = 0 | holds | none |
| 2.5(a) | a = 0; err = 0; a = −1 with p = −1 on one-slot contexts, c two slots, err = 2 | \|fare(v, 0)\| ≤ 0; equality case fare = a·Σ rate; at a = −1: \|0 − 2\| = 2 ≤ 1·2 | holds; centre's sign not forced | none |
| 2.5(b) | sound c, a = −1, 0, 1, 2 | fares −ρ, 0, ρ, 2ρ at cold and hot | holds | none |
| 2.5(c) | reel clamped by a; a = 0 | step(0) ≤ x ≤ step(0): fare 0 | holds | none |
| 2.6(a) | two good reels, reader defect ε, \|ε\| ≤ 1/M | res(ε) = 0 by (S1)/(S2) | records add exactly | none |
| 2.6(c) wrong model "records add with max" | step(c, v, 1) records ρ, step(d, v, 2) records 2σ | x ⊔ y records ρ + 2σ, not max(ρ, 2σ) | holds | none |
| 2.6(c) stitching | q = step(e, cold, 0) records 0 | a ≤ b + 0 when reader(x) ≤ reader(y) on window(c) | holds | none |
| 2.7(b) | injective f at depths −1, 0, 1, 2; constant f | fares 0, 0, ρ, 2ρ (= res(max(a,0))·ρ); h(const) = 0; h(inj) = ρ | holds | none |
| 2.7(b) gap | injective f, (a, b) = (−1, 0) and (0, 1) | −ρ − 0 ≤ 0 − 0; −0 ≤ ρ − ρ | holds | none |
| 2.7 wrong model "depth 0" | tap(f, cold, 0) | reveals(0) determines every map at depth 0: fare 0 for every f | depth one is needed | none |
| 2.8(a) | two binary slots, d = slot 2, i(1) = 2, f(x) = x₂; constant map instead | e = slot 1, r(x₁, x₂) = ((x₂), (x₁)), first component f(x); constant map fails at x = (0, 1): needs 1, gives 0 | holds | none |
| 2.8(c) | (a, b) ↦ y(b) on c ⊔ d, along snd | h = h(y) + 0 | holds | none |
| 2.8(d) | empty family; y = z = x | h(x) ≤ 0, so h(x) = 0; h(x) ≤ 2h(x), strict when h(x) > 0 | holds | none |
| 2.8(e) | zero table; s = ∅; y = z = x | 0 ≤ 0 + 0; ent(const) ≤ 0; ent ≤ 2·ent gives ent ≥ 0 under LocalCore alone | holds | none |
| 3.9(a) | ℤ/4, code(b₁, b₂) = b₁ + 2b₂, starts (s₁, s₂) = (0,0), (1,0), (0,1) | additive, additive, not additive: (y, y′) = (1, 1), (0, 1) agree at depth ≥ 1 (high digits 0), y − y′ = 0, 3 have high digits 0, 1 | additivity constrains starts | none |
| 3.9 wrong model "peel additive" | same coding | peel(2) = (0, 1), peel(1) + peel(1) = (0, 0) in (ℤ/2)² | decoding need not be additive | none |
| 3.10(a) | one binary slot, start −1, H = 1 | ex(−1, id) ≤ reveals(s) holds; ex(1, id) ≤ reveals(s) fails (no read at depth ≥ 1) | sharp | none |
| 3.10(c), (d) | B = 2, H = 1, d = 3; K = 2, B = 3, H = 1, d = 4 | B = d − H = 2; max(K, B) − d = −1 = −H | boundary cases allowed | none |
| 3.11 | one-slot ready bed, start 0, shifted by Γ; empty bed | start Γ not moderate: not ready; empty bed ready before and after, rate 0 = 0 | holds | none |
| 3.12(b) wrong model "bound by rate(x ⊔ y)" | any timely link of ready beds | every read on stage(x ⊔ y) has h ≤ rate(x) + rate(y): all links would be admissible | target rate needed | none |
| 3.12(c) zero link | ready x, y | h(mix 0) = h(code_y) = rate(y): admissible with equality | holds | none |
| 3.12(c) face identity | f = 0, g = fst : y₁ ⊔ y₂ → y₁ | g∘mix(0)(a, (b₁, b₂)) = code(b₁) = mix(g∘0)(a, b₁): both entropies rate(y₁) | holds | none |
| 3.12(c) pairs | h₁ ≤ ρ₁, h₂ ≤ ρ₂ | h(mix pair) ≤ h₁ + h₂ ≤ ρ₁ + ρ₂ = rate(y₁ ⊔ y₂) | holds | none |
| 3.13 | empty product | stage ∅, rate 0, mix(id) constant, h = 0 ≤ 0: flat | holds | none |
| 4.14(b) | ready bed, identity coding, starts −1, t = ex(2, id) | gross(t) = 2ρ, gross(0) = −ρ, price = 3ρ ≥ 0; price(0) = 0 | baseline subtraction needed | none |
| 4.14(c) | t = s = 0 on beds with starts −1 | gross(0 on x ⊔ x) = −2ρ = (−ρ) + (−ρ) | holds | none |
| 4.15(b) | previous row shifted by d = 3 | starts 2, depth 5: gross 5ρ = 2ρ + 3ρ; baseline 2ρ; price 3ρ unchanged | holds | none |
| 4.15(d) | zero starts, u = ex(0, id), t = ex(1, id), d = 1; d = Γ | ρ ≤ 0 + ρ (equality); at Γ the junk res(Γ) = 0 would give ρ ≤ 0 | sharp; moderation needed | none |
| 4.15(c) | d tiny | res(d) = 0: (d) gives price(t) ≤ price(u) | holds | none |
| 4.16(a) | t = 0; t = s ⊠ 0 | price(u) ≤ price(0 ⊠ u) = price(u); price(s) ≤ price(s) + 0 | holds; "x ready" is implied by t good on x ⊔ y, kept as filed | none |
| 4.16(c) | f = 0 | t∘twist(0) = 0 ⊠ t: both sides price(t) | holds | none |
| 4.16(d) | f = 0 | t∘0 and 0 each ≤ the other: 0 ≤ price(t) | holds | none |
| 4.16(e) | f = 1, g = 2, k = 4 in ℤ/5; g = k | (f − g) − (0 − k) = 3 = f − g + k; g = k gives (d) | holds | none |

Context (step 2 of the pass): `Suggested.lean` declares nothing, so there is no `variable` block to check. In the README every statement carries its hypotheses in the sentence.

## Dependency check

```text
depcheck: 153 roadmaps, 796 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. GlobalAndLocalRegistersPartIII is in the merge order right after GlobalAndLocalRegisters.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against f8967527ce81 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations (`roadmaps resolve`)

Three leads: HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV are "found nowhere". Each is a board-only design, and its ids were checked against the board README (above). There are no Lean names found nowhere.

## Full gate (simulation)

I copied the package's README, Suggested.lean and metadata.toml into a throwaway clone of the content checkout at its head (f896752), with `origin/main` set to that head, committed them, and ran the full gate with `--supplier-gaps add`:

```text
gate GlobalAndLocalRegistersPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The clone was deleted afterwards.

## Sources

No new source was fetched and `sources.toml` is unchanged. OAI26TSF and OAI26lib are its only entries, and both belong to the same machine-written collection. I opened OAI26lib FP/Record.lean, FP/Tempo.lean and FP/Shear.lean in the worker's cache at commit 25d68c0 (extractions of the files keyed by their URLs):

- `Record` and the record lemmas take x and y at one mode v (OAI26lib Record.lean line 89), as README 2.6(c) says.
- `Song.tiny` uses only that d is moderate up to its last step, which sets res(d) = 0 (Tempo.lean lines 58–69). This gives README 4.15(d).
- `Song.triangle` assumes x ready (Shear.lean line 23).

What is new with that collection: every definition and theorem of Layers 1–4 (scores, stages, windows, rates, reels, records, the entropy h_ω, beds, links, admissibility, flatness, prices, and the shift, deletion and substitution inequalities) is the collection's own. The README cites the standard facts it relies on to roadmaps, not to the collection: the internal universe and residues to the HyperfiniteLengthCategories family, and tables and tests to SimultaneousFeasibilityOfPrices and the PressureLawsAndTaggedPackets roadmaps. The Shannon entropy laws it compares with are cited to EntropyAndSourceCoding §1.1. Neither OAI26TSF nor OAI26lib is cited alone for a classical fact. No `needs-references.toml` was written.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope, statuses, owned elsewhere | Summary; Conventions (Numbering, Suppliers' numbering, Sources and statuses); Scope and ownership; Exact supplier contracts | reworded; suppliers' family numbers translated to their section ids (Conventions table) |
| Notation and conventions, with (S1)–(S3) and the two rules on additive tests | Conventions ((S1)–(S3); (R1), (R2)) | reworded. (S1) carries the filed citation SimultaneousFeasibilityOfPrices §1.5(a) together with GlobalAndLocalRegisters §2.5(b) |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded. "Reels at the same mode v" makes explicit the filed "at v" of (a), as the library has it |
| §7 | 2.7 | reworded |
| §8 | 2.8(a)–(d) | reworded. (e) added beside it (below) |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 4.14 | reworded |
| §15 | 4.15(a)–(c) | reworded. (d) added beside it (below) |
| §16 | 4.16(a)–(e) | reworded. In (e) the third link is called k, since h is the entropy |
| §17 | Relation to the manuscript, items 1–8 | moved to the closing section, all eight differences kept |
| Why it matters (end goal) | Summary, first two sentences | reworded: the three end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), reached through GlobalAndLocalRegistersPartV and GlobalAndLocalRegistersPartIV |

Every filed status (T1, definitions, proved in the collection's Lean development) is carried as filed. No headline is made conditional.

## Beyond the filed text

- 2.8(e): subadditivity at one table under LocalCore alone, for a finite family. The library proves it as private lemmas (Marginal.lean, local_pair and local_many). The filed 2.8(d) stays a target and is derived from it.
- 4.15(d): the moderate-shift inequality, which the library's proof of 4.15(c) establishes before it uses tininess. The filed 4.15(c) stays a target beside it.
- The Checks and the convention witnesses (twist sign, shifts, depth one, ι₁).
- The table translating the family's supplier numbers, and the paragraph on words with other meanings.
- Comparisons with SimultaneousFeasibilityOfPrices §§5.18–5.19 and GlobalAndLocalRegisters §§3.9–3.10. They are added to the filed comparisons with EntropyAndSourceCoding §1.1, PressureLawsAndTaggedPacketsPartIV §1.1(e) and PressureLawsAndTaggedPacketsPartV §1.2(c).
- This package adds the citation SimultaneousFeasibilityOfPrices §1.2(b) in a Check of 1.2.

## Doubts about the filed text

- None about the truth of a filed statement. The redundant hypothesis "x is ready" in §16(a), and "x, y ready" in §16(b), follows from "t is good on x ⊔ y", since readiness of x ⊔ y gives readiness of each factor. It is kept as filed: this is an unused hypothesis, not an error.
- Statuses: I opened three of the named files (Record, Tempo, Shear) at the recorded commit, and their declarations bear out the statuses at the README's locators. I did not rebuild the development, so the absence of sorry, axiom and native_decide in its files is taken as filed.
