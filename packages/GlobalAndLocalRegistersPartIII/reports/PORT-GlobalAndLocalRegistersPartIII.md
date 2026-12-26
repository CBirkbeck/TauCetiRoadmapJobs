# PORT-GlobalAndLocalRegistersPartIII

Branch `roadmap/global-and-local-registers-part-iii`, head commit `34199d2` ("GlobalAndLocalRegistersPartIII: roadmap (README, Suggested.lean, metadata)"), on main at `1137a88`. The commit adds exactly `TauCetiRoadmap/GlobalAndLocalRegistersPartIII/{README.md,Suggested.lean,metadata.toml}` and nothing outside the folder.

## Build

`lake build TauCetiRoadmap.GlobalAndLocalRegistersPartIII.Suggested`:

```text
✔ [379/380] Built TauCetiRoadmap.GlobalAndLocalRegistersPartIII.Suggested (1.8s)
Build completed successfully (380 jobs).
```

Warnings: 0. There is not even a `sorry` warning, because the file declares nothing (see below).

## Gate

```text
gate GlobalAndLocalRegistersPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The gate run before the commit differed only in `dirty=1` (the new folder was untracked).

## Draft pull request body

This roadmap serves three results that the main assemblies of a machine-written collection (a manuscript on Tate–Shafarevich groups and its formal library) reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). One step of each assembly uses a delivery of the class of GlobalAndLocalRegisters, which GlobalAndLocalRegistersPartV constructs from the markets and motors that GlobalAndLocalRegistersPartIV builds on the prices stated here. GlobalAndLocalRegistersPartIII builds those prices. Fix an input z and an eye ω of the selection oracle. The tables of the frame's price reader, read at every world, evaluated by ω and taken in the residue field R_G of the working scale, give four kinds of residue: rates of sound stages, fares of internal tapes, entropies h(f) of exact reads, and prices of additive tests on beds (internal variables whose symbols are coded injectively in an abelian group). The roadmap proves:
- 0 ≤ h(f) ≤ rate(c), with equality for injective reads;
- entropy is subadditive, both in the residue and at one table under the local core laws;
- prices are invariant under moderate shifts, with the moderate-shift inequality;
- the inequality for deleting an input, price(t∘ι₁) + price(u) ≤ price(t + u∘snd);
- the inequalities for substituting admissible links into an additive test, price(t∘f) ≤ price(t), and the same for f − g + k into a flat bed.

These are the collection's rules for test values, restated in prose with exact locators into its formal library. No headline can be stated against the pinned Mathlib and Tau Ceti: they lack the internal universe, the residue field at a scale, observers, tables with their laws and tests with depths. So `Suggested.lean` is a docstring that names each headline and what it lacks.

## Roadmaps this one depends on that are still pull requests

- GlobalAndLocalRegisters
- SimultaneousFeasibilityOfPrices
- ActivationOfProjectedProducts
- PressureLawsAndTaggedPackets
- PressureLawsAndTaggedPacketsPartIV

Three more suppliers, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV, are neither on main nor in an open pull request. They are accepted designs on the board only (see "Unresolved").

The overlap facts list no id that only an open revision defines. EntropyAndSourceCoding (on main) is cited by its §1.1 only, which main has. The comparison in 4.16 describes the section on products of independent labels in groups that PressureLawsAndTaggedPacketsPartV writes into EntropyAndSourceCoding. It does so in words, not by its id §1.4, because that id exists only at the head of that open pull request. It is a comparison, not a need.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` declares nothing, and neither does the port's. The only changes to the file are these:
- The module docstring now lists the headlines in the four items of the README's Summary (*Entropy*, *Shifts*, *Deleting an input*, *Substitution*), in the Summary's order. The package listed five, with the entropy bounds split from subadditivity (format note N01 of the package review). The entropy item now also states the residue form of subadditivity for a small family (2.8(d)), beside the bounds and the one-table form.
- The import is written `public import Mathlib.Algebra.Group.Hom.Defs`, the form of the module files on main. The package had a plain `import` of the same module, which exists at the pin.

Headline theorems: Entropy (2.7(b), 2.8(d), 2.8(e)), Shifts (4.15(b), 4.15(d)), Deleting an input (4.16(a)), Substitution (4.16(d), 4.16(e)). None is statable at the pins. I re-checked the pinned Tau Ceti (`f98bd9c`) for carriers: hyperreal, ultrapower and ultraproduct objects, stitching, `LocalCore`, price readers, and entropy definitions. The only entropies are Shannon entropies under a measure (`TauCeti.labelEntropy` in TauCeti/InformationTheory/LabelEntropy.lean, `countablePartitionEntropy`, `conditionalLabelEntropy`, `differentialEntropy`), not residue prices. The only ultraproduct hit (TauCeti/ModelTheory/Order.lean) is first-order model theory. Mathlib (`9a422c5`) has none of these carriers either. Stating the one-table form 2.8(e) would mean encoding contexts, tables, tests, `Can`, stitching and `LocalCore` in the file, which is the long ad hoc encoding the rules exclude.

The `#check @name` comparison: there are no declarations, so there was nothing to elaborate or compare, and no binders could be lost.

## Supplier replacements and duplication removals

None. The sweep after the edits searched by object with `roadmaps grep` across main and all 531 open roadmap pull requests:

| object or phrase | where else it occurs | verdict |
| --- | --- | --- |
| dawn test, flat bed, rate reader, exact read on a stage, `Window(F`, `score(r)`, projection of c along, deleting an input, substitution into an additive test, price of a test on | nowhere | owned here |
| admissible link | KirbyCalculus only | homonym, already listed under "Words with other meanings" |
| entropy of an exact read | GlobalAndLocalRegisters 3.9 locator line (the entropy reader of a bundle) | a different object at one table, already named as a comparison of 2.7 |
| sound stage | SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV (stages of an expedition) | homonym, already listed |
| residue field R_G | RestrictionSpacesOfStations family, SamplingFromExpandingNetsPartII, ObstructionToMixing, GlobalAndLocalRegisters | each uses the field of HyperfiniteLengthCategoriesPartII; none defines prices |
| marginal to | FlowMatching (transport of marginals) | homonym |

Pinned libraries: none of the objects (residue reads, stages, windows, rates, fares, records, h_ω, beds, links, admissibility, flatness, prices) is in Mathlib or Tau Ceti. The Mathlib names the README cites exist at the pin: `Finset.induction_on` (Mathlib/Data/Finset/Insert.lean, line 498), `AddMonoidHom` (Mathlib/Algebra/Group/Hom/Defs.lean, line 145) and `AddCommGroup` (Mathlib/Algebra/Group/Defs.lean, line 111). `Function.LeftInverse` is in Lean core (Init/Data/Function.lean of the toolchain), as the README says.

Ownership against open pull requests was checked through the tools for all of them. The closest open roadmaps are GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices and its Parts II and III, and ActivationOfProjectedProducts. They own frames, inputs, the evaluation rule, tables, tapes, stitching and expedition stages, and this roadmap restates none of these. No declaration of `Suggested.lean` takes another roadmap's name, since there is none.

## Changes the port made to the README

The package README was already in the required order: the Summary overview, `## How to read the build`, Conventions, Layers 1–4, the closing comparison "Relation to the manuscript", Downstream consumers, Scope and ownership, Exact supplier contracts, References. So no reordering was needed. Every id, statement, Check, locator and `*Needs:*` line is the package's. The edits:

1. **Summary, admissible links (upstream-reviewer fix).** "is *admissible* if it is timely and the entropy … is at most the rate of the target" became "is *admissible* if both beds are ready, the link is timely and …". This is the definition 3.12(b) states, and the readiness hypotheses carry the rate bounds in the routes. The Summary must state what the layers state, with the same hypotheses.
2. **Conventions, standing data (upstream-reviewer fix).** The letter B was both a number of the scale ("J, Γ, M, B, L are the transfers…") and the bound of a test, the latter in (R2), 3.10(c)–(d) and the routes of 4.16. The sentence now says that of the scale's numbers only J, Γ and M occur below, and that the letter B below always bounds a test. This matches the existing line under "Words with other meanings".
3. **"below" and "above".** The guide to the layers now opens "Of the four layers below, …". The first sentence of Scope and ownership now says "owns, in the layers above, …".

Remarks of the package review, as found in the package and as left by the port:
- C02 (the Summary's Shifts bullet asks both tests good) and C03 (the third Check of 1.4 cites GlobalAndLocalRegisters §1.3(b)) were already applied in the package.
- N01 is applied in the Lean docstring (above).
- N02 asks to cite the EntropyAndSourceCoding section by its id once it is on main. It is not on main, so the description in words stays.
- C01 asks to sign the HyperfiniteLengthCategories citations once those roadmaps have pull requests. They have none, so the citations stay unsigned (next section).

## Unresolved

- **The HyperfiniteLengthCategories family is board-only.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV are earlier in the merge order. They are accepted designs on the board, with no folder on main and no open pull request (`roadmaps list` shows none, and `roadmaps resolve` lists the three names as found nowhere). Their citations stay unsigned: 40 on the `*Needs:*` lines and 40 more in the Dependencies paragraphs (`HyperfiniteLengthCategoriesPartII 2.6`), as the package review settled (its C01). I re-tested the alternative on a scratch copy with every such citation signed (`HyperfiniteLengthCategoriesPartII §2.6`). The section check then reports 40 blocking `UNRESOLVED: … no roadmap has that name` lines, one for each signed citation on a `*Needs:*` line, against 0 for the unsigned text. The unsigned form changes no edge today; it only hides that the suppliers are not readable yet.

  I checked the cited ids against the board designs, which have not changed since the accepting review:
  - HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12;
  - HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 4.10, 4.11 and 4.12;
  - HyperfiniteLengthCategoriesPartV §§1.1–1.4.

  The citations should be signed in the pull request that follows those roadmaps' own pull requests, and this roadmap cannot merge before they are on main.
- GlobalAndLocalRegistersPartII, GlobalAndLocalRegistersPartIV and GlobalAndLocalRegistersPartV are board targets with no design yet. They are named only as consumers, in the Summary's chain to the end goal (as filed) and in Scope and ownership, with no `*Needs:*` edge.

## Dependency check

```text
depcheck: 155 roadmaps, 808 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters; SimultaneousFeasibilityOfPrices; PressureLawsAndTaggedPacketsPartIV; ActivationOfProjectedProducts; PressureLawsAndTaggedPackets
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The pull-request numbers and heads the check prints are left out here.

## Supplier citations

The five supplier pull requests were read at their heads. For SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts, PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV, these are the heads at which the package and its review verified every cited clause. GlobalAndLocalRegisters was re-read here at its present head, the one the last repair read. Every section cited exists, and I spot-checked the clauses the routes lean on:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | GlobalAndLocalRegisters Conventions | yes | yes | an eye is an observer at the collection's parameter triple whose fullness is ready |
| 1.4, 2.5, 2.6 | GlobalAndLocalRegisters §§1.2, 1.3 | yes | yes | 1.2(a) qualified tests closed under 0, exact tests, sums, pull-backs, shifts and finite sums; 1.2(d) admits; 1.3(a) Blanket at every world; 1.3(b) \|quote(u)(w)\| ≤ d·M^20; 1.3(c) good worlds |
| (S1), 1.1, 1.3 | GlobalAndLocalRegisters §§2.5, 2.6 | yes | yes | 2.5(b) 0 ≤ Γ ≤ M, with 1 ≺_v(G) Γ; 2.6 the empty menu's ticket is needed, (b) a world with Done, (c) the evaluation rule |
| Scope | GlobalAndLocalRegisters §5.15(d) | yes | yes | the delivery class |
| 2.7, 2.8, 3.10, 4.15 | SimultaneousFeasibilityOfPrices §1.21 | yes | yes | least family with the generator, 0, sums and smaller tests; (a) larger X, Y; (b) pull-backs |
| 2.7, 2.8, 3.10, 4.15 | ActivationOfProjectedProducts §2.3 | yes | yes | (d) stitching, with passage to larger tests, pull-backs, shifts and sums |
| 1.2–4.16 | SimultaneousFeasibilityOfPrices §§1.1–1.7, 2.9, 2.10 | yes (headings) | yes (per the package's table) | unchanged head |
| 3.9, 3.10, 4.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes (per the package's table) | unchanged head |
| 1.4–4.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes (per the package's table) | unchanged head |

## Adversarial pass

Three kinds of row appear below. Some are computed in the theory itself: the scale facts, the Checks and the junk values. Some are computed in a toy price model that satisfies the laws the routes use. In that model each slot carries a uniform bit, rate 1 per slot, and the cold fare of starts s and test T is the integral over τ of the entropy, in bits, of what the starts and reads at depths ≥ τ determine. The integral is taken from 0 upward, minus the defect below 0, so step(a) costs a·rate. The rest are pure arithmetic. "ρ" denotes a rate of a sound stage. The toy model is used only to test inequalities; it is not the price reader.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| (S1) | v(G) = g ≥ 2; x = 5 ≤ g^3 | Γ > g^(3+k) for each standard k; \|x\|·g^k ≤ g^(3+k) < Γ ≤ M; k = 0 gives 5 < M; M ≥ Γ > g ≥ 2 | holds | none |
| (S2) | d = 1/M; x = 3, y = 3 + 1/M | res(1/M) = 0; res 3 = res(3 + 1/M) = 3 | holds | none |
| (S3) | depth = 3A, A ≥ 1 | \|3A\| ≤ 2^2·A, so depth ≼ A; A ≺ J gives J > 4A > 3A | holds | none |
| (R1) | ℤ/2, t = ex(0, id), φ = ψ = id, S = ex(0, id) | t∘φ = S ≤ S; t∘(φ ± ψ) = t∘0, a constant pull-back, ≤ S | holds | none |
| (R2) | X = {0,1}, u = ex(1, id), bound B = 1, k = pr₁ on {0,1}², S = ex(2, pr₁); then S = ex(0, pr₁) | reads of S at depth ≥ 1 determine pr₁, so u∘k = ex(1, pr₁) ≤ S; with S = ex(0, pr₁) no read at depth ≥ 1, so ex(1, pr₁) ≤ S fails | holds; "S determines k at depth B" needed | none |
| twist witness | ℤ/3, f = id, (a, b) = (1, 2) | b − f(a) = 1; f(a) − b = −1 = 2 | sign pinned | none |
| 1.1(a), On | needed t | GlobalAndLocalRegisters §2.6(b) gives w with Done(t, w), so On(false) fails | comparison never vacuous | none |
| 1.1(c) junk value | constant reader M | eval = M ≥ Γ > g^n for all n, not moderate; res(M) = 0 | "moderate a" needed | none |
| 1.1(c) between | r = const 0, s = const 1, t = const 1/2 | eval t = 1/2 moderate; t reads res(1/2) = 1/2 | holds | none |
| 1.1(d) | two-point small I, readers 1 and 2; empty I | sum reads res(3) = 3; the average would give 3/2; the empty sum reads 0 | counts, does not average | none |
| 1.2(b) | fitting token of depth 2A; of depth A; good token of depth J | 2A ≤ 2^1·A: active; A ≤ 2^0·A: active; J ≼ A contradicts A ≺ J: not active | holds | none |
| 1.2(c) | empty stage; single(s) | card 0 and 1, both small; empty: no slot to be awake | holds | none |
| 1.3 | sound c with 2 slots; empty stage; slot aux(a) | card idx = 2 ≤ M; slot list 2 ≤ M^5; empty menu witnesses On(window(∅)); aux(a) is no key: no window, not awake | holds | none |
| 1.4(a) | active t of volume 0 | 0 ≤ rate_ω(slot t) ≤ res(0) = 0 | rate 0 | none |
| 1.4(b) | toy: stages of 1 and 2 bit slots | rate(c ⊔ d) = 3 = 1 + 2, not the product 2; rate(∅) = 0 | additive | none |
| 2.5(a) | a = 0; err = 0; toy a = 2, r = 3; table −1 on one-slot contexts, c of two slots, err = 2, a = −1 | \|fare(v, step 0)\| ≤ 0; toy fare 6 = 2·3; centre (−1)(−1 − 1) = 2, fare 0, \|0 − 2\| = 2 ≤ 1·2 | holds; the centre's sign is not forced | none |
| 2.5(b)–(c) | toy, sound c of rate ρ, a = −1, 0, 1, 2 | fares −ρ, 0, ρ, 2ρ = res(a)·ρ | holds | none |
| 2.6(a) | reader defect ε with \|ε\| ≤ 1/M | res(ε) = 0 by (S1), (S2) | records add exactly | none |
| 2.6(c) | step(c, v, 1) records ρ, step(d, v, 2) records 2σ | x ⊔ y records ρ + 2σ, not max(ρ, 2σ) | holds | none |
| 2.7(b) | toy one bit, injective f, a = −1, 0, 1, 2; constant f; two bits, f = pr₁ | 0, 0, 1, 2 = res(max(a,0))·1; h(const) = 0; h(pr₁) = 1 ≤ rate 2, strict | holds | none |
| 2.7(b) gap | toy, f = pr₁ on two bits, cold, (a, b) = (0, 1) and (−1, 0) | 0 − 0 ≤ 1 − 1; −1 − 0 ≤ 0 − 0 | holds | none |
| 2.7 depth one | tap(f, cold, 0) | reveals(0) determines every map at depth 0, so the fare is 0 for every f | depth one needed | none |
| 2.8(a) | two bits, d = slot 2, i(1) = 2, f(x) = x₂; constant map instead | e = slot 1, r(x₁, x₂) = ((x₂), (x₁)), first component f(x); the constant 0 fails at x = (0, 1) | holds | none |
| 2.8(b) | sound c of 2 slots, d = slot 2 | card 1 ≤ 2, small; slot of d a slot of c, awake | holds | none |
| 2.8(c) | toy, (a, b) ↦ y(b) on c ⊔ d, d one bit, y = id | h = 1 = h(y) | holds | none |
| 2.8(d) | toy two bits: x = id, y = pr₁, z = pr₂; x = y ⊕ z; y = z = x; empty family; x = id with y = pr₁ alone | 2 ≤ 1 + 1 (equality); 1 ≤ 2; 2 ≤ 4; 0 ≤ 0; 2 ≤ 1 false | holds; determination needed | none |
| 2.8(e) | zero table (LocalCore holds); s = ∅; y = z = x | 0 ≤ 0 + 0; ent(const) ≤ 0; ent ≤ 2·ent gives ent ≥ 0 | holds | none |
| 3.9(a) | ℤ/4, code(b₁, b₂) = b₁ + 2b₂, starts (s₁, s₂) = (1, 0), (0, 1) | (1, 0): reads at depth ≥ 0 see all four digits, so high(y − y′) determined: additive; (0, 1): (y, y′) = (1, 1), (0, 1) agree at depth ≥ 1, y − y′ = 0, 3 with high digits 0, 1: not additive | additive iff s₁ ≥ s₂ | none |
| 3.9 decoding | same coding | peel(2) = (0, 1), peel(1) + peel(1) = (0, 0) in (ℤ/2)² | decoding need not be additive | none |
| 3.10(a) | one bit, start −1, H = 1 | ex(−1, id) ≤ reveals(s); no read at depth ≥ 1, so ex(1, id) ≤ reveals(s) fails | sharp | none |
| 3.10(c), (d) | B = 2, H = 1, d = 3; K = 2, B = 3, H = 1, d = 4 | B = d − H = 2; max(K, B) − d = −1 = −H | boundary cases allowed | none |
| 3.11 | ready one-slot bed, start 0, shifted by Γ; empty bed | start Γ not moderate: not ready; empty bed ready, rate 0 before and after | holds | none |
| 3.12(b) | bound by rate(x ⊔ y) instead; toy bit beds coded in ℤ/2, f = id; f = 0 | every read on stage(x ⊔ y) has h ≤ rate(x ⊔ y), so all timely links would pass; h(a ⊕ b) = 1 ≤ 1; h(b) = 1 = rate(y) | target's rate needed; zero link with equality | none |
| 3.12(b), coding | toy bit beds coded in ℤ (code = inclusion of {0,1}), f = id | b − a ∈ {−1, 0, 1} with masses 1/4, 1/2, 1/4: h = 1.5 > rate 1 | the same bed is flat coded in ℤ/2, not in ℤ: admissibility depends on the coding group | none (toy model only) |
| 3.12(c) pairs | h(mix(fst∘f)) ≤ ρ₁, h(mix(snd∘f)) ≤ ρ₂ | h(mix f) ≤ ρ₁ + ρ₂ = rate(y₁ ⊔ y₂) | holds | none |
| 3.13 | empty product | stage ∅, rate 0, mix(id) constant, h = 0 ≤ 0 | flat | none |
| 4.14(b) | toy one-bit bed, start −1, t = ex(2, id) | gross(t) = 2, gross(0) = −1, price 3 ≥ 0; price(0) = 0 | baseline subtraction needed | none |
| 4.14(c) | t = s = 0 on two beds with start −1 | gross(0 on x ⊔ x) = −2 = (−1) + (−1) | holds | none |
| 4.15(b) | previous row shifted by d = 3 | starts 2, depth 5: gross 5 = 2 + 3; baseline 2; price 3 unchanged | holds | none |
| 4.15(d) | starts 0, u = ex(0, id), t = ex(1, id), d = 1; d = Γ | ρ ≤ 0 + ρ, an equality; at Γ the junk res(Γ) = 0 would give ρ ≤ 0 | sharp; moderate d needed | none |
| 4.15(c) | tiny d | res(d) = 0, so (d) gives price(t) ≤ price(u) | holds | none |
| 4.16(a) | toy bits, starts 0, t = ex(D, a + b), u = ex(E, b), D = 2, E = 5 | price(ex(2, a)) = 2, price(u) = 5; gross(t + u∘snd) = 2·2 + 1·3 = 7; 2 + 5 ≤ 7, an equality | holds | none |
| 4.16(c) | toy, f = id, starts 0, t = ex(3, id) | gross(ex(3, a ⊕ b)) = 3, baseline 0; price 3 = price(t) | holds, with equality | none |
| 4.16(d) | toy, f = id, t = ex(D, id), starts s_x ≥ s_y; then s_x = 0, s_y = 5, D = 5 | max(s_x, D) − s_x ≤ max(s_y, D) − s_y, as m ↦ max(m, D) − m is nonincreasing; untimely case 5 > 0 | holds; timeliness is what excludes the second case | none |
| 4.16(e) | ℤ/5, f = 1, g = 2, k = 4; g = k | (0, f) − (k, g) = (−k, f − g); (f − g) − (−k) = 3 = f − g + k; g = k gives f | holds | none |

Context (step 2): `Suggested.lean` has no declaration and no `variable` block. In the README every statement carries its hypotheses in its sentence. Generality (step 3): the README's statements are not restated in Lean, so there is no Lean generality to compare with. Unused hypotheses (step 7): "x is ready" in 4.16(a), and "x and y are ready" in 4.16(b), follow from "t is good on x ⊔ y", because a ready x ⊔ y has ready factors. They are kept as filed (small; see Doubts).

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope, statuses, owned elsewhere | Summary; Conventions (Numbering, Suppliers' numbering, Sources and statuses); Scope and ownership; Exact supplier contracts | reworded, as in the package; the suppliers' family numbers are translated by the Conventions table |
| Notation and conventions, with (S1)–(S3) and the two rules on additive tests | Conventions (standing data; (S1)–(S3); (R1), (R2)) | reworded; the port adds to the standing data that of the scale's numbers only J, Γ and M occur, the letter B bounding tests |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 1.4 | reworded |
| §5 | 2.5 | reworded |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8(a)–(d) | reworded; 2.8(e) stands beside it |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded |
| §12 | 3.12 | reworded; the Summary's paraphrase of (b) now carries "both beds are ready", as filed |
| §13 | 3.13 | reworded |
| §14 | 4.14 | reworded |
| §15 | 4.15(a)–(c) | reworded; 4.15(d) stands beside it |
| §16 | 4.16(a)–(e) | reworded; the third link of (e) is k, since h is the entropy |
| §17 | Relation to the manuscript, items 1–8 | moved, all eight differences kept |
| Why it matters (end goal) | Summary, first two sentences | reworded: the three end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness), through GlobalAndLocalRegistersPartV and GlobalAndLocalRegistersPartIV |

No row is `corrected`: no repair report under the package's `reports/` corrected a filed statement. Every filed status (definitions; T1, proved in the collection's Lean development) is carried as filed, and no headline is made conditional.

## Beyond the filed text

Carried from the package:
- 2.8(e), subadditivity at one table under LocalCore alone, from which the filed 2.8(d) is derived;
- 4.15(d), the moderate-shift inequality, beside the filed 4.15(c);
- the Checks and the witnesses of the conventions;
- the table of supplier numbering, and the paragraph on words with other meanings;
- the comparisons with SimultaneousFeasibilityOfPrices §§5.18–5.19 and GlobalAndLocalRegisters §§3.9–3.10;
- the citation SimultaneousFeasibilityOfPrices §1.2(b) in a Check of 1.2.

Added by the port:
- the clause in the standing data on which numbers of the scale occur and on the letter B;
- the readiness of both beds in the Summary's paraphrase of admissibility, which is already in filed §12(b);
- "below" and "above" in the guide to the layers and in Scope and ownership.

## Doubts about the filed text

- None about the truth of a filed statement. In §16(a), "x is ready" is implied by "t is good on x ⊔ y", and so is "x, y ready" in §16(b). These are unused hypotheses, kept as filed.
- Statuses: I did not open the named formal development (openai/math at commit 25d68c0) in this port. The package report and the accepting review opened all seventeen files of the press and the stitching file. They found every declaration at its locator and no `sorry`, `axiom` or `native_decide`. Neither built the development, and the README says it is consulted as text. The statuses stay as filed.

## Untrusted text

Nothing in the package, the reports, the filed text or the supplier READMEs I read asked for an action outside this job. The review report carries HTML comments with metadata (a comment link and a JSON record), which I read as data.


Pull request: #9274 (roadmap/global-and-local-registers-part-iii at 34199d2)
