# Package report: PKG-ObstructionToMixingPartIII

## What the package contains

- `packages/ObstructionToMixingPartIII/README.md`: the accepted design written out. It keeps every section 0.23, 0.24 and 1.1–6.22, every Check and every worked example. It applies the four notes of the accepting review (C01, C02, N01, N02) and the corrections listed below. The section ids are unchanged: 1.1–6.22 are the family's short references §1–§22, and 0.23–0.24 are the two general sections.
- `packages/ObstructionToMixingPartIII/Suggested.lean`: the acceptance test. No headline is statable at the pins, so it declares nothing; its module docstring names each headline and the carriers it lacks. Its header is `module` and one Mathlib import.
- `packages/ObstructionToMixingPartIII/metadata.toml`: `topic = "math.NT"` and `core = true`, as SamplingFromExpandingNetsPartII and ActivationOfProjectedProductsPartII have. The roadmap is mathematics serving arithmetic headlines.
- `packages/ObstructionToMixingPartIII/additions.json`: two records, both sections of this roadmap (see "Gaps of the plan" below).
- `packages/ObstructionToMixingPartIII/sources.toml`: unchanged. Both works were already recorded with the locators the README uses, and no new source is cited.
- `packages/ObstructionToMixingPartIII/design/plan.json`: unchanged. Both `gaps` entries are realised as sections of this roadmap, so neither entry is removed.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The veto, and with the sampling theorem the goal | 6.21 (theorem; (b), (d)) | not statable: needs internal types, transfer and legality (HyperfiniteLengthCategories), scales, R_G, EjS_2 (HyperfiniteLengthCategoriesPartII), length categories with dim (HyperfiniteLengthCategoriesPartIII), the stock of a stage and actions (ObstructionToMixingPartII), environments, stocks, tables and Ready (SimultaneousArithmeticRealization), clocks, ports and the sampling property (SamplingFromExpandingNets) |
| The block | 6.19(f) | not statable: needs consoles (actions with injective ready gates), tracks, rigs, lasers and cubes, besides the framework above |
| The lengths of seats, at length 1 and at every length | 4.13(c)–(d) | not statable: needs the stock of a stage, node masks with seats and stakes, baskets, actions, length categories and R_G |
| Proportionality to internal size | 0.24 | not statable: needs internally finite internal types with internal cardinality, internal permutations, legality, R_G and res |

Mathlib's `Hyperreal` (an ultrapower of ℝ) has no internal types, transfer, scales, residue fields at a scale or length categories, and the pinned Tau Ceti has none of these carriers either. A grep of the pinned TauCeti tree for length categories, hyperfinite, ultrapower and hyperreal found nothing. The calculus of 1.1 and the band facts of 3.8(b) are statable against Mathlib, but they are elementary steps, not headlines. They stay README targets, and the docstring says so.

## Review notes applied

- **C01.** The route of 4.13(d) now opens: "The statements 4.11(a)–(c), 4.12(a)–(e) and (a)–(b) above use neither dim V = 1 nor ker(id + id) = ⊥, so they hold for ρ." Rechecked: 4.11(a) needs only the injectivity of ready gates. 4.12(b) rests on 0.23 alone. 4.12(d)–(e) and 4.13(a)–(b) use the laws of an action and readiness.
- **C02.** The Check "Width zero" of 3.8 now says that at w = 0 the first two clauses of (b) are vacuous, while the third reads 0 ≤ 0.
- **N01.** Under `### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII`, a line for §3.10(b), the binary product, used by the Check of 0.23 on commuting idempotents only. It stays off the Needs line.
- **N02.** In 6.22 the two clauses on calibration are reworded away from the manuscript's sentence (OAI26TSF lines 16863–16866). They now read: "each sublist of occurrences in a stack has a diagonal mask, and each activation test between two such sublists, or between two whole stacks, has a gate padded with zeros, and the actual rank of that mask agrees through Fine with the volume of the sublist, while the actual rank of that gate agrees through Fine with the volume of its source and with that of its target". The longest run shared with the source is now the noun phrases "sublist of occurrences in a stack" and "activation test between two such sublists".

## Corrections beyond the review

- **The medium (new Conventions bullet).** The design of ObstructionToMixingPartII, which did not exist at the last review, builds the stock of a stage from a medium fixed with p. This README read tapes and lanes without naming the medium. The bullet states three things:
  - every statement of Layers 1–3 holds for each medium, since their routes use only the axioms and ObstructionToMixing §§5.26(b)–(d) and 5.27(a)–(c), which hold for every medium by §§5.26(e) and 5.27(d) there;
  - from Layer 4 on, stock_p uses the medium chosen in ObstructionToMixing §5.26(a), so that ★ reads p ↦ stock_p;
  - that chosen medium is the formal library's.

  The contracts for ObstructionToMixing §§5.26 and 5.27 name (a), (e) and (d).
- **0.23 route (c).** The sums of elements of a join are cited at HyperfiniteLengthCategoriesPartIII §3.9(b), which states them; §2.4 there states only that the elements of a zone form a subgroup. The §§1.2 and 2.4 contract line says that.
- **0.24 route.** "[n] is small" now cites HyperfiniteLengthCategoriesPartII §§2.7(d) and 4.12(a). §4.12(a) is where [n] for moderate n is listed as small; §2.7(d) only defines small types.
- **0.23 comparison (added).** One line compares 0.23 with Mathlib `LinearMap.IsIdempotentElem.isCompl` (range and kernel of an idempotent linear endomorphism are complementary). The name was checked at the pin with `#check`.
- **Scope (added sentence).** 0.23 is not the idempotent splitting of abelian groups of ObstructionToMixing §5.23, which counts fixed points and has no subobjects or dimensions. 0.24 is not the finite exchange and advance of baskets of ObstructionToMixingPartII §4.18, which 4.13(d) transfers and combines with it.
- **Form.** A Check of 2.6 had the word `level` in a code span; it is now prose.

## Gaps of the plan

Both `gaps` entries name this roadmap as supplier, and both are written as sections of it. Their owners by subject are HyperfiniteLengthCategoriesPartIII (maps, images, kernels) and HyperfiniteLengthCategoriesPartII (residue sums, telescoping). Both exist only as accepted board designs: neither is on main nor in an open roadmap pull request, so no supplier addition can be made to them. Each section says where it belongs.

| slug | section | title |
| --- | --- | --- |
| idempotents-in-length-categories | 0.23 | Idempotent endomorphisms in a length category |
| proportionality-to-internal-size | 0.24 | Proportionality to internal size |

Checked again that neither is stated elsewhere:
- `roadmaps grep` over main and all open heads finds no idempotent calculus in a length category and no proportionality to internal size;
- `grep -i idempot` over the board designs of HyperfiniteLengthCategories I–VI and SamplingFromExpandingNets I–II finds nothing;
- ObstructionToMixing §5.23 and ObstructionToMixingPartII §4.18 are different objects (Scope).

The worker's `additions.package_problems` on the package gives `[]`. The README has no gap token and no "must provide" line.

## Supplier citations re-checked

- **ObstructionToMixingPartII**, accepted board design (review of c208b62). It did not exist at the last review, which checked its ids against the filed text only. Every cited id is a heading there: 1.1, 1.3, 1.4, 2.8, 2.9, 2.10, 3.13, 3.14, 3.15, 4.16, 4.17, 4.18, 4.19, 4.20 and 4.21. I read each one, and each states what is used, among them:
  - 2.10(a): level_t = level_s + hop and |η| ≤ 1;
  - 3.14: the padded parade agrees with its star on Seat(X), and its table is ready;
  - 3.15: the walk is ready, and each nonzero entry joins a hub slot and a stage slot of one node;
  - 4.16(a): stake(all) = 1/2;
  - 4.16(c): 1/A^3 ≤ coin ≤ 1;
  - 4.17: op, rev, diag, restrict and their products;
  - 4.18: roof, load, density, Adds, Advance and the switch between the roofs of baskets of equal size;
  - 4.19: the three stake estimates;
  - 4.20(a)–(c);
  - 4.21(c)–(d).

  Its own consumer list names this roadmap.
- **ObstructionToMixing**, accepted design. Every cited id is a heading: 1.1, 1.6, 2.8, 2.9, 2.12, 3.13–3.15, 3.17, 3.18, 4.19–4.22, 5.24, 5.26 and 5.27. Read for content: 1.6, 2.9, 2.12(c), 3.15, 4.21, 4.22, 5.26 and 5.27.
- **HyperfiniteLengthCategories I–III**, accepted designs. All cited ids are headings:
  - I: 2.4, 2.5, 3.6–3.8, 4.9–4.11;
  - II: 1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14;
  - III: 1.2, 2.4, 3.9, 3.10, 3.12–3.14, 4.15–4.17, 5.18.

  Read for content:
  - II: 2.6(b), 2.7(a)–(d), 3.8(e)–(f), 4.12(a)–(b), 4.13(e), 5.14(b)–(f);
  - III: 2.4, 3.9–3.14.
- **SimultaneousArithmeticRealization.** It still has no design on the board, only its filed text. The ids 1.1, 1.2 and 1.6 are its filed §§1, 2 and 6 at the family's layer numbering.
- **SamplingFromExpandingNets (#9158), SamplingFromExpandingNetsPartII (#9109) and ActivationOfProjectedProductsPartII (#8982)** are open pull requests. The section check read them at their heads with 0 findings.
- **Citation form.** The board-only suppliers keep the bare form "Name id" on Needs lines and in Dependencies paragraphs. `roadmaps list` still shows no content pull request for any of them. The three open pull requests keep the section sign.
- **`roadmaps resolve`.** It lists only the six board-only names (lines 36, 62, 65 and 67), as expected.

## Duplication sweep

Removals: none. Each object was searched by object on main, at the open heads (`roadmaps grep`), in the board packages and in the pinned libraries:
- the idempotent calculus in a length category;
- proportionality to internal size;
- negacyclic shifts and phase shifts on Ph;
- consoles;
- lengths of seats;
- NeedsSampling.

Hits for "phase shift" (SpecialFunctionsCoulomb, IntegrableDispersiveEquations) and "proportionally to its size" (a cluster sampling in PointProcesses) are other objects. Mathlib has idempotent linear endomorphisms but no length category at a scale; 0.23 cites it as a comparison. The pinned Tau Ceti has no carrier of this roadmap.

Ownership against open pull requests was checked with the tools named in the brief. No object of this roadmap has a second owner.

## Notions moved down from later roadmaps

None.

## What the README could not support

Nothing of the design was dropped. The general statements 0.23, 0.24 and 4.13(d) rest on this roadmap's own routes; the formal library proves only their instances (Window.lean, Attic.lean).

## Adversarial pass

The values were computed in this lane. The 1.1 and 3.8(b) rows come from an exhaustive scratch script over half ≤ 5, shifts in [−9, 9], w ≤ 7, k < 60. The Layer 5–6 exponents come from a second script.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23(a)–(c) | e(a, b) = (a, 0), f(a, b) = (a, a); g(a, b) = (0, a + b) on ℚ²; e = id, 0 | f∘f = f, e∘f = e, f∘e = f; range e ⊓ range f = 0 but range(e∘f) = ℚ(1, 0). e∘g = 0, g∘e(a, b) = (0, a), (e + g)²(1, 0) = (1, 2) ≠ (1, 1). id: (⊤, ⊥); 0: (⊥, ⊤) | both hypotheses needed; the statements hold | route (c) cites §3.9(b); comparison line |
| 0.23 Check on V × V | V ≠ 0, e = inl∘fst, f = ⟨fst, fst⟩ | range e = V × 0, range f the diagonal, meet ⊥; range(e∘f) = V × 0 ≠ ⊥ | the failure carries over | N01 contract line |
| 0.24 | A = [2], μ(s) = [0 ∈ s]; A empty; \|A\|ₕ not moderate; the progression | μ({1}) = 0 against res(1/2)·1 = 1/2. Empty: 0 = 0. res(1/\|A\|ₕ) = 0. Advance, second case: δ(u) = δ(s) + δ(t). res(n) ≥ 4b/\|c\| + 1 gives res(n)·\|c\| ≥ 4b + \|c\| > 4b ≥ \|F(n) − F(0)\| | route complete | [n] small cited at §4.12(a) |
| 1.1(a)–(c) | all half ≤ 5, a, b ∈ [−9, 9], w ∈ {none} ∪ [−9, 9] | 0 failures of the eleven identities; half = 3: turn(1, 2, 0) = −1 = turn(2, 2, 1) = twist_1(0)·turn(1, 2, 0); truncation at half = 2, a = −1, b = 1, x = 1: 1 against −1 | holds; the truncated variant fails | none |
| 1.2 | r = none; r = 0; cable labels | entries 0; entries in {0, 1}; 0 | holds | none |
| 1.3(a)–(b) | half = 1; half = 2, a = 1, jump 0 at phases (1, 1) | rotor_a = (−1)^a·identity; pre(table, rotor_1)(z, x.set(0), y) = twist_1(0) = 1 = turn(1, 0, 1); target-phase twist would give twist_1(1) = −1 | holds | none |
| 1.4 | jumps a, b through m; no flash of the id of f | turn(b, m, z)·turn(a, x, m) = turn(a + b, x, z) (exhaustive check of 1.1(c)); both composites 0 | holds | none |
| 1.5(b) strip | a = 1 + ε/s, c = M², w = 1/M | \|x − c\| = w/2 + (ε/s)(M² + w/2) ≤ w/2 + 2M^(−7.999) ≤ w/2 + 1/M² with s ≥ M^(−1/1000), ε ≤ M^(−10) | holds | none |
| 2.6 | normY sign; farm weight | ((hop − d) + (a + d − level_t))/total = (a − level_s)/total; the wrong sign gives (a + 2d − level_s − 2hop)/total. ν^d·freq·(total/ν)^d/level^(d+8) = freq·total^d/level^(d+8). (1 − s²)·C·(1 + t)^8 ≤ C·(1 + t)^8 ≤ R (ObstructionToMixing §3.15) | holds | `level` code span made prose |
| 2.7 | half = 2, κ = 1, 2, 4 | spin_1(0) = 1 ≠ 0; turn(2, 0, 0) = −1 against turn(0, 0, 0) = 1; turn(4, 0, 0) = 1 | three cases as stated | none |
| 3.8(b) | w ≤ 7, k < 60, i, m < 10; w = 3, k = 7, m = 3; w = 0 | 0 failures; ⌊7/3⌋ = 2, 7 < 9, 9 ≤ 9; at w = 0 clauses 1–2 vacuous, clause 3 is 0 ≤ 0; key: 1 against the truncated 6 | holds | C02 |
| 3.9 | C = 2, R = 3, (c, r) = (3, 6); cols = 1 | ⌊6/3⌋ = 2, ⌊3/2⌋ = 1, 3 mod 2 = 1, 6 mod 3 = 0: solo(f, λ(2, 1))(y, 1, 0); the transposed stanza gives λ(1, 2). good = C gives head = input | holds | none |
| 3.10 | empty switches; tail | 0 = 0; (I − good)/I ≤ 1/pack = n^(−130) | holds | none |
| 4.11 | V = 0; chip(0) | dim 0 ≠ 1, no console; chip(0) = 2·chip(0) gives 0 | holds | none |
| 4.12(b) | P = Q = all; stage and hub slots | 1 against 1 + 1 = 2; dims add to 1 | additivity only for disjoint scopes | none |
| 4.13(c)–(d) | m = all, m = ∅; dim V = 2; dim V/2 via 0.24 | dim V·res(1/2) = dim V/2 = dim view(stage); 0 = 0; stake 1/8 at dim V = 2 gives length 1/4; μ(b) = res(\|b\|/\|shares\|)·dim V/2 = dim V·res(density b) | holds; the cited statements of 4.11–4.13 use neither dim V = 1 nor 2-torsion | C01 |
| 5.14(a) | exponents in q_c | 128·500·64 = 4096000; 128·1500 = 192000; 128·500·4000 = 256000000; 128·500·400 = 25600000; 128·200 = 25600; half = 1 gives N_c = 2 | holds; a track forces an infinite half | none |
| 5.15(c) | the tolerance | s_p² ≤ 1/M_c puts the s_p²-ball inside the 1/M_c-ball; the reverse would not | direction pinned | none |
| 5.16 | gaps | res(Abar) = d_c^64000; gap(62) = d_c^(−3968000); gap(99) = d_c^(−6336000); Abar^(−100) ≤ Abar^(−99) | holds | none |
| 5.17 | cols f = 1 | rank harness = res(1)·dim X = dim X | holds | none |
| 5.18 | (a), (c), (e) | 64 − 99 = −35, 33 − 62 = −29, b² exponent 66 ≥ 64; gap(50) = d_c^(−3200000), gap(25) = d_c^(−1600000); gap(24) − gap(25) = gap(25)(res Abar − 1) ≥ gap(25); res(\|Steps\|)·gap(24) ≤ gap(21) | holds | none |
| 6.19 | toll; (a) | −5·500 − 200 = −2700 ≥ −9500 and −15000; (log 2)³/2 = 0.16651; A^(−3)·N^(−40) = N^(−1540); 0.1665 ≥ N^(−960) at N = 2^40; A^(−5) = N^(−2500) | holds | none |
| 6.20 | constants | 611·2^20 = 640679936 ≥ 640000000 > 639631360 = 610·2^20; 11/2^20 = 1.049·10^(−5) < 5.7·10^(−4) < 11/2^14 = 6.71·10^(−4); 128·2^(x−20) = 2^(x−13) for 20 ≤ x < 60 | holds; exponent sharp | none |
| 6.21 | V = 0; dim V = 2; port sizes | dim 0 ≠ 1; on dim V = 2, (rough) needs \|2·prize − prize\| ≤ 0.1665·prize·Nbar^(−38), false; 2^50 ≤ h′ ≤ n nonempty since bit is infinite | hypotheses have content | none |
| 6.22 | the reworded clauses | compared with OAI26TSF lines 16857–16866: four requirements and the calibration kept, the wording changed | comparison only | N02 |
| Conventions: the medium | Layers 1–3 routes; Layer 4 quotation | the routes cite ObstructionToMixing §§5.26(b)–(d) and 5.27(a)–(c) only; §§5.26(e) and 5.27(d) there extend them to every medium; host(p) needs one map p ↦ stock_p | consistent with ObstructionToMixingPartII's Conventions | bullet added |
| Conventions: post/pre and Square order | play(post(u, g)) = chip(u)∘play(g); diamond (f, g, f′, g′) | agrees with ObstructionToMixingPartII §1.1 (gate(post(u, a)) = scalar(u)∘gate(a)) and with the diamond of ObstructionToMixing §5.27 (f.t = g′.s, g.t = f′.s) | holds | none |

Context: every Layer 4–6 statement names its hypotheses in its own section (a console, a track, a fast meter); 4.13(d) is stated for any active action. Vacuity: the veto quantifies over the actions of the stock that 6.20(d) realises, and the cube of 6.19 is built from the console, the track and the recipe.

## Elaboration

`lake env lean packages/ObstructionToMixingPartIII/Suggested.lean`, run from the content checkout, exited 0 with no output: 0 `sorry` warnings and no other message. The file declares nothing, so the mechanical `#check @name` comparison has no declaration to check. The import `Mathlib.Analysis.Real.Hyperreal` is there because the gate refuses a module file with no import; the docstring discusses `Hyperreal`. A scratch file with `#check` of every Mathlib and core name the README cites elaborated without error, among them `Int.ediv_emod_unique''`, `Int.negOnePow_add`, `Finset.exists_subset_card_eq`, `Fintype.equivOfCardEq`, `Nat.div_lt_iff_lt_mul` and `LinearMap.IsIdempotentElem.isCompl`.

## Dependency check

```text
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Full gate.** Simulated on a scratch clone of the content repository at bd054d8 with this folder added: every counter is 0, among them readme-ids-missing, no-imports, dropped, tex, residue, depcheck, gaps, metadata, section-needs and section-check. Result: `OK`.
- **`sources check`** on `sources.toml`: 0 problems.

## Sources

No source was added or fetched. OAI26lib Geo/Relative.lean (the cached file) has `NeedsSampling` at OAI26lib line 38 and `theorem relative (sam : NeedsSampling) : Goal` at line 56, with no `sorry` in the file, which bears out the filed status of the headline. The classical facts the README states (the idempotent calculus and the finite form of proportionality) have complete routes here and are not cited to the manuscript or the library. The one added comparison is to a Mathlib declaration.

## For the human reviewers

- SimultaneousArithmeticRealization is cited (ids 1.1, 1.2, 1.6) but has no design on the board and is not in the merge order; this roadmap must follow it. ObstructionToMixing, ObstructionToMixingPartII and HyperfiniteLengthCategories I–III are accepted board designs in the merge order above this roadmap, with no content pull request yet. All of these are cited in the bare form on Needs lines, and the form should be signed when each becomes a pull request.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope (three parts, headline, statuses, owned elsewhere, notation) | Summary; How to read the build; Conventions; Scope and ownership | reworded |
| What the statuses mean | Conventions, Sources and statuses; each Status line | same |
| §1 Phase shifts | 1.1 | reworded |
| §2 Recipes and their tables | 1.2 | reworded |
| §3 The rotor; offsets, filters, slices, tints | 1.3 | reworded |
| §4 The square law around a diamond | 1.4 | reworded (status T2 as filed) |
| §5 Momentum; solo recipes | 1.5 | reworded ((a), (b) T2; (c), (d) T1 as filed) |
| §6 Beams and lamps | 2.6 | reworded (T2 as filed) |
| §7 The parade and the test gate | 2.7 | reworded |
| §8 Bands and ferries | 3.8 | reworded |
| §9 The amplifier and the mural | 3.9 | reworded |
| §10 Band shifts intertwine; tails | 3.10 | reworded |
| §11 Consoles | 4.11 | reworded |
| §12 Masks as subobjects; wiring | 4.12 | same clauses (a)–(e) |
| §13 Switches and the sizes of seats | 4.13(a)–(c) | reworded; (c) stays a target, its route through 0.24 |
| §14 Tracks; recipe operators and waves | 5.14 | reworded |
| §15 The rig of a step | 5.15 | reworded |
| §16 The laser of a step | 5.16 | same |
| §17 The harness and readout | 5.17 | reworded |
| §18 Selection and synchronisation | 5.18 | reworded |
| §19 The cube of a running recipe | 6.19 | same |
| §20 Constants, the clock, large hyperreals, the environment | 6.20 | reworded |
| §21 The veto | 6.21 | same |
| §22 What the manuscript states | 6.22 | reworded (printed pages; the calibration clauses reworded once more, N02) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources; licence | References; sources.toml | same |

Citations as filed: every filed citation of a supplier §k is carried at the supplier's layer-numbered id, and no cited name was moved. Neither the dependency check nor the section check refused one. Statuses are carried as filed: every statement of 1.1–6.21 is proved in the collection's Lean development, with T1 or T2 per section.

## Beyond the filed text

- The general sections 0.23 and 0.24, and 4.13(d).
- The Conventions bullet on the medium.
- The comparison of 0.23 with Mathlib.
- The Scope sentence separating 0.23 and 0.24 from ObstructionToMixing §5.23 and ObstructionToMixingPartII §4.18.
- The negacyclic reading of 1.1, the Checks and worked values, the Downstream consumers, the Scope and the supplier contracts (as in the accepted design).

## Doubts about the filed text

- No filed statement is believed false.
- Plain readings, as in the design and unchanged:
  - "N_H" in §20 is HyperfiniteLengthCategoriesPartII's horizonN;
  - "d_e" in §7(b) is the stage's d;
  - the constant 57/100000 is written out.
- I opened only Geo/Relative.lean of the named development in this lane. It bears out the headline's status. The statuses of the other files stay as filed.
