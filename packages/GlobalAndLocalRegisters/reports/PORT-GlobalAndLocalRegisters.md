# PORT-GlobalAndLocalRegisters

Port of the accepted package `packages/GlobalAndLocalRegisters` into `TauCetiRoadmap/GlobalAndLocalRegisters/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/global-and-local-registers`, from `df51e30`. That commit is the worker's application of the supplier addition DeligneWeightsAndPurity §0.20, which this port leaves untouched.
- **Head commit:** `53ac7d23c` "GlobalAndLocalRegisters: roadmap (README, Suggested.lean, metadata)". It changes only the three files of the folder.

## Build

`lake build TauCetiRoadmap.GlobalAndLocalRegisters.Suggested`:

    Build completed successfully (2016 jobs).

There are 4 warnings, all `declaration uses 'sorry'`, at lines 61, 69, 86 and 93. There is no other warning and no error.

## Gate

    gate GlobalAndLocalRegisters: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

## Draft pull request body

Adds the roadmap GlobalAndLocalRegisters, the first of five parts. Its end goal is three results that the main assemblies of a machine-written source collection reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

The collection is OpenAI's manuscript on Tate–Shafarevich groups and its formal library. One step of each assembly uses a *delivery*. GlobalAndLocalRegistersPartV constructs one, with no hypothesis, from the models of GlobalAndLocalRegistersPartII and the markets of GlobalAndLocalRegistersPartIV. This first part defines the class of deliveries and the vocabulary it needs, and proves none of the three results. It works in the bounded internal universe of HyperfiniteLengthCategories, at a scale G with residue field R_G, over the palettes and inventory contract of SimultaneousFeasibilityOfPrices. It builds:
- levels of cardinality, with their calculus for every infinite cardinal and its case κ = ℶ_n;
- price readers, which exist whenever the inventory contract holds;
- inputs, and the evaluation of bounded readers against good worlds;
- registers, which form a signature at G, with bundles, namings and commands;
- lattice programs and compilers on length categories;
- the delivery class itself: mills, plants, yields, zooms, chutes and deliveries.

It is the formal counterpart of the manuscript's Theorem 10.14, "Categories of global and local registers", and the README closes with a comparison against that theorem. `Suggested.lean` states the levels-of-cardinality headline: the closure of types with at most κ elements under dependent sums, the 2^κ bound for function types, and their level forms. The README says why the other three headlines are not statable at the pins.

## Roadmaps this one depends on that are still pull requests

- SimultaneousFeasibilityOfPrices.
- PressureLawsAndTaggedPackets.
- PressureLawsAndTaggedPacketsPartIV.
- RestrictionSpacesOfStations.

HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartV are suppliers too, but they are neither on main nor in an open pull request. They are board packages, earlier in the merge order. DeligneWeightsAndPurity is on main.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file unchanged: `HasLevel`, plus four theorems.
- `mk_sigma_le_of_aleph0_le` and `mk_arrow_le_two_power_of_aleph0_le` are the general form 1.1(d).
- `HasLevel.sigma` and `HasLevel.arrow` are its case κ = ℶ_n in 1.1(b).

The red-team rounds had already deleted the package's padding theorems `HasLevel.set`, `HasLevel.list` and `hasLevel_padicComplex`, and their statements stay in README 1.1.

I re-checked the import with `#min_imports` (appended temporarily, then removed). It reported "Imports are minimal" for the one import `Mathlib.SetTheory.Cardinal.Aleph`.

**Signatures, checked mechanically.** I appended `#check @name` for all five declarations, elaborated the file once with the build command, and restored it:
- `mk_sigma_le_of_aleph0_le : ∀ {α : Type u_1} {β : α → Type u_2} {κ : Cardinal.{max u_1 u_2}}, ℵ₀ ≤ κ → lift #α ≤ κ → (∀ a, lift #(β a) ≤ κ) → #(Σ a, β a) ≤ κ`;
- `mk_arrow_le_two_power_of_aleph0_le : … ℵ₀ ≤ κ → lift #α ≤ κ → lift #β ≤ κ → #(α → β) ≤ 2 ^ κ`;
- `HasLevel : Type u_1 → ℕ → Prop`;
- `HasLevel.sigma : HasLevel α n → (∀ a, HasLevel (β a) n) → HasLevel (Σ a, β a) n`;
- `HasLevel.arrow : HasLevel α n → HasLevel β n → HasLevel (α → β) (n + 1)`.

Each matches its README statement (1.1(d) after lifting, and 1.1(b)). No binder was lost, and nothing changed.

## Supplier replacements and duplication removals

- **No restatement replaced.** The package already cites what Mathlib and Tau Ceti provide. I re-checked every library name the README cites at the pins, by file:
  - Mathlib: `Cardinal.beth`, `beth_zero` and `beth_add_one` (`SetTheory/Cardinal/Aleph.lean`); `mk_set`, `cantor`, `mk_le_of_injective`, `mk_le_of_surjective`, `power_le_power_left` and `sum_le_sum` (`Order.lean`); `mk_nat`, `mk_sigma` and `mk_arrow` (`Defs.lean`); `add_le_of_le`, `mul_le_of_le` and `mk_list_le_max` (`Arithmetic.lean`); `mk_le_aleph0` (`Basic.lean`); `continuum_power_aleph0` (`Continuum.lean`); `Cardinal.mk_real` (`Analysis/Real/Cardinality.lean`); `Function.graph_injective` (`Basic/Rel.lean`); `PadicComplex`; `Function.invFun` and `Function.invFun_eq`; and the ten `LinearMap` definitions.
  - Tau Ceti: the nine declarations of the contract, at the files the README names. One is an instance: `PadicComplex.separableSpace`, at `NumberTheory/Padics/Complex/Basic.lean`.
- **No Lean statement duplicates the pinned libraries.** Neither pin has either κ-form theorem, by name or by object (closest: `Cardinal.mk_sigma`, `Cardinal.sum_le_lift_mk_mul_iSup_lift` and `Cardinal.mk_arrow`, which are ingredients, not the statements).
- **Duplication sweep** (`roadmaps grep`, on main and at the open heads), by object:
  - *Levels of cardinality, iterated power sets, the κ-closure rules.* No match. HanfNumbers, TransitiveModelsAndAbsoluteness, DiamondsAndVStacks and SolidAnalyticRings use `Cardinal.beth`, but none of them states these closure rules.
  - *Price readers, depth completeness, compilers (cold, hot, pairing), the register signature, observation zones, namings, qualified tests, entropy readers, chutes, deliveries.* No match.
  - The closest roadmaps by vocabulary are all of this family: RestrictionSpacesOfStations, SimultaneousFeasibilityOfPrices and its Parts II–III, and RestrictionSpacesOfStationsPartIII. Their scope sections hand the objects named here to this roadmap or do not treat them.

  Nothing was removed. "Scope and ownership" is unchanged apart from the supplier contract line noted below.
- **Ownership against open pull requests:** checked against the 145 open roadmap pull requests listed in the brief, through `roadmaps grep`. No Lean name of `Suggested.lean` is the fully qualified name of a declaration in another roadmap.

## Changes made in the port

All in `README.md`. Each applies a review remark the package had not yet applied, or brings the text into the brief's form.

1. **Summary rewritten as the overview** (REV-PKG C03, rest).
   - The end goal and the chain stand in the first two sentences.
   - The first headline now gives its κ = ℶ_n form in the same sentence.
   - "ℂ_p has the cardinality of the continuum" is replaced by what 1.1(c) states, "ℂ_p has level 1". The exact cardinality is the supplier's statement.
   - "Capped heights" is replaced by "heights satisfying Cap". "Capped" means something else in 1.3(b).
   - The supplier paragraph is cut to five neighbours with one clause each, and the guide to the layers to one sentence. The overview is about 600 words, down from about 700; the roadmap has 15 sections in 5 layers.
   - No claim is added.
2. **1.1 `*Needs:*` cites the added supplier section by its id** (REV-PKG C01). "DeligneWeightsAndPurity Layer DWP.0 (its section on …, which this roadmap adds)" becomes "DeligneWeightsAndPurity §§0.5 and 0.20". The section is on main at `df51e30` as `### 0.20.`.
3. **Section signs** (REV-PKG N01).
   - The RestrictionSpacesOfStations citations on the Needs and Dependencies lines of 4.12, 5.13 and 5.14 now carry `§`/`§§`, and resolve against its open head.
   - The HyperfiniteLengthCategories, PartII, PartIII and PartV citations keep the bare form `HyperfiniteLengthCategories 2.4`. With the sign, the section check and the gate refused them (79 `UNRESOLVED: … no roadmap has that name`), because those roadmaps are board packages only. N01 itself asks for the sign "once those roadmaps can be read from the content repository", and the open RestrictionSpacesOfStations pull request writes them the same way.
   - See "Unresolved".
4. **"Input" disambiguated** (REV-PKG N02). The Conventions' "Words with other meanings" now says that the input of 2.5 is not the input of HyperfiniteLengthCategories §1.1(b). I verified in its board design that the latter is the quadruple from which a plane sample is built.
5. **Missing need for probes and testable index types** (REV-PKG N05, applied by pattern).
   - 5.13(iii) and 5.15(c) quantify over probes, and 3.7(c) over testable index types. All three are HyperfiniteLengthCategories §3.8(b), checked in its board design.
   - "HyperfiniteLengthCategories 3.8" is added to the Needs lines and Dependencies of 3.7, 5.13 and 5.15.
   - The contract line for §3.8 under "From TauCetiRoadmap.HyperfiniteLengthCategories" now lists 2.5, 3.7, 4.11, 4.12, 5.13 and 5.15.

REV-PKG C02, N03 and the red-team remarks were applied in the package already (FIX-RT~1, FIX-RT~2). N04 concerns the supplier unit, which the worker applied and this port does not touch.

## Reviewer's read

I read the whole README once more as an upstream reviewer.
- I found nothing false, vacuous or unsourced beyond the items above.
- The process-residue scan finds only "optional", in the manuscript's "optional scalar hypothesis".
- The Check of 5.15 already says that the delivery class has content only if an input exists. This roadmap constructs no input.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DeligneWeightsAndPurity §0.20 | main (`df51e30`) | yes | clause (v): #Y ≤ (#D)^ℵ₀ for a dense D in a first-countable Hausdorff Y, and #ℂ_p = 𝔠, used in 1.1(c), (f) |
| 1.1 | DeligneWeightsAndPurity §0.5 | main | yes | clause (iii), #ℚ̄_ℓ = 𝔠, on which §0.20 rests |
| 3.7 | HyperfiniteLengthCategories 3.8 | board design | yes | (b): testable internal types, used in 3.7(c) |
| 4.12 | RestrictionSpacesOfStations §2.8 | open head | yes | (a): rolling actions with push(U, t), pull(U, t, V), ρ_t = id for t ≤ 0 |
| 5.13 | HyperfiniteLengthCategories 3.8 | board design | yes | (b): probes, used in 5.13(iii) |
| 5.13 | RestrictionSpacesOfStations §5.17 | open head | yes | (a)–(b): reduction data and gauges with δ, lip, ht |
| 5.13 | RestrictionSpacesOfStations §5.19 | open head | yes | (a): ht(0) = 0, used in the third Check |
| 5.14 | RestrictionSpacesOfStations §§2.8 and 5.17 | open head | yes | pull in (vii); red_p and the gauge |
| 5.14 | RestrictionSpacesOfStations §5.18 | open head | yes | (c): red_p(U × V) = red_p U × red_p V, used in the third Check |
| 5.15 | HyperfiniteLengthCategories 3.8 | board design | yes | (b): probes, used in 5.15(c) |

## Dependency check

    depcheck: 144 roadmaps, 725 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStations (#9131 at 6d21986)
    sections: 0 finding(s) against 7a5aaec87197 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Adversarial pass

These are the rows for the statements the port touched, and for the headline and Checks I recomputed. The package's own table (PKG report) and the four red-team passes cover the rest.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `mk_sigma_le_of_aleph0_le` | κ = ℵ₀, α = β a = ℕ; α empty; κ = 2, α = β a = Fin 2 | ℵ₀·ℵ₀ = ℵ₀ ≤ ℵ₀; 0 ≤ κ; #Σ = 4 > 2, so ℵ₀ ≤ κ is needed and present | true | none |
| `mk_arrow_le_two_power_of_aleph0_le` | κ = ℵ₀, α = β = ℕ; α empty; κ = 3, α = β = Fin 3 | ℵ₀^ℵ₀ = 𝔠 = 2^ℵ₀; 1 ≤ 2^κ; 27 > 8, so ℵ₀ ≤ κ is needed and present | true | none |
| `HasLevel`, `HasLevel.sigma`, `HasLevel.arrow` | n = 0, 1; ℕ, ℝ, Set ℝ, ℕ → ℝ | level 0 = countable; #ℝ = ℶ_1 > ℶ_0; #Set ℝ = ℶ_2; #(ℕ → ℝ) = 𝔠 = ℶ_1, below the bound ℶ_2 of the rule | consistent with 1.1 and its Checks | none |
| Summary, first headline | κ = ℶ_n; ℂ_p | 2^ℶ_n = ℶ_(n+1); #ℂ_p = 𝔠 = ℶ_1, so level 1 and every level ≥ 1 (1.1(a)) | matches 1.1(b)–(e) | Summary reworded (C03) |
| 1.1(c), (f), A_inf | ℤ → ℂ_p | #ℤ = ℵ₀ (level 0 ≤ 1), #ℂ_p level 1, so the arrow rule gives level 2; directly 𝔠^ℵ₀ = 𝔠, level 1 | both true; (c) not sharp, (f) sharp | none (filed) |
| 1.4, level count | auxiliaries of level n | codes n + 1, digests n + 2, sets of digests n + 3 ≤ 32 iff n ≤ 29; n = 6 gives 9 | matches the Check | none |
| 2.5(a)–(c) | J = l = L infinite, Γ not moderate | l ≥ J > 1 gives l ≤ l^32 ≤ L; Γ > 1 gives Γ ≤ Γ^64 ≤ M | true | none |
| 2.6(b), tininess of 1/M | M ≥ Γ > v(G)^n for every standard n | 1/M < v(G)^(−n); with G the scale of M instead, 1/M ≥ v(G)^(−n) for some n | true; the hypothesis 1 ≺_v(G) Γ is needed | none |
| 3.8, first Check | I = [2], p = {0} | subtotal_p(x_0, x_1) = x_0; codiag = x_0 + x_1; the wrong rule gives codiag = 0, against codiag∘single_0 = id | the Check separates the rules | none |
| 3.9, third Check | x fine, y not | count(y) = count(prod) − count(x); differences of moderate elements are moderate | true | none |
| 3.10, Checks | ℤ → ℤ/2 naming; wait(ex(0, id), −1) | code(1 + 1) = 0 ≠ 2; shift by +1 gives depth 1 > 0 | true | none |
| 4.11, cases | c ≡ true, c ≡ false | (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f; (f ⊓ ⊥) ⊔ (g ⊓ ⊤) = g | true | none |
| 5.13, mean of a constant | nonempty small Ω | res(\|Ω\|ₕ)·c / res(\|Ω\|ₕ) = c, with res(\|Ω\|ₕ) > 0 | true | none |
| 5.13(iii), 5.15(c), 3.7(c) needs | the objects quantified | probes and testable types are HyperfiniteLengthCategories §3.8(b) | need was missing | Needs added (N05 pattern) |

## Unresolved

- **Section signs for the HyperfiniteLengthCategories family.** These citations stay in the bare form (`HyperfiniteLengthCategoriesPartIII 2.4`), because the section check refuses the signed form while those four roadmaps are not on main or in an open pull request. With the bare form the content repository's tools may read some of the ids as this roadmap's own, and drop those whose number this roadmap also has (1.1, 2.5, 2.6, 2.7, 3.8, 3.9, 4.11, 4.12). The section-level edges to those suppliers are then not tracked; the roadmap-level edges are, and the dependency check sees them. Once those roadmaps are filed as pull requests, the citations should take `§`/`§§` (REV-PKG N01).
- **Suppliers not yet in the content repository.** These are HyperfiniteLengthCategories with its Parts II, III and V. They are earlier in the merge order, so they will be pull requests or on main before this one merges. I read their sections in their accepted board designs.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, "owned elsewhere", notation | Summary, Conventions, Scope and ownership | reworded, as in the package. The Summary is rewritten in this port, with no claim added. "DeligneWeightsAndPurity §0.5, with the addition written in §1" is carried as DeligneWeightsAndPurity §§0.5 and 0.20, now cited by id on the Needs line of 1.1 |
| §1 (levels of cardinality) | 1.1 | reworded, as in the package. (a)–(c) as filed; the filed addition (v)–(vii) is moved to DeligneWeightsAndPurity §0.20 and cited there; status T1 as filed |
| §2 (admitted reads, qualified tests, narrow codes) | 1.2 | reworded (the package's definition of an exact test) |
| §3 (price readers and frames) | 1.3 | reworded |
| §4 (existence of price readers) | 1.4 | reworded |
| §5 (inputs) | 2.5 | reworded; the Conventions now distinguish this input from that of HyperfiniteLengthCategories §1.1(b) |
| §6 (good worlds and evaluation) | 2.6 | reworded; filed Check kept; (e) added beside (b)–(d) |
| §7 (registers and arrows) | 3.7 | reworded; Needs line gains HyperfiniteLengthCategories 3.8 |
| §8 (the register signature) | 3.8 | reworded |
| §9 (bundles, capacity, cost, entropy readers) | 3.9 | reworded |
| §10 (namings, commands, clearness) | 3.10 | reworded |
| §11 (lattice programs, depth completeness) | 4.11 | reworded |
| §12 (compilers) | 4.12 | reworded |
| §13 (the mill) | 5.13 | reworded; Needs line gains HyperfiniteLengthCategories 3.8 |
| §14 (the plant) | 5.14 | reworded |
| §15 (yields, zooms, chutes, deliveries) | 5.15 | reworded; the headline "route: Part V §16(d)" is carried by naming GlobalAndLocalRegistersPartV as the owner of the construction; Needs line gains HyperfiniteLengthCategories 3.8 |
| §16 (what the manuscript states) | "Relation to the manuscript" | moved: a comparison, not a target |
| Why it matters (end goal) | Summary, first two sentences | reworded: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through GlobalAndLocalRegistersPartV (with Parts II and IV) |

Statuses are carried as filed: T1 for §§1, 2, 4–8, 3(b), 9(c), 10(i)–(iii), the statement of §11 and §15(b); definitions elsewhere. No filed statement is made conditional, and none is corrected by a finding.

## Beyond the filed text

- `Suggested.lean`: `HasLevel`, the κ-forms `mk_sigma_le_of_aleph0_le` and `mk_arrow_le_two_power_of_aleph0_le`, and their level forms `HasLevel.sigma` and `HasLevel.arrow`.
- 1.1(d), (e), (f) and 2.6(e); the definition of an exact test in 1.2(a).
- The general form of the supplier section DeligneWeightsAndPurity §0.20, and the second route to #ℂ_p ≤ 𝔠 through Tau Ceti's separability of ℂ_p.
- Every Check except the filed ones of §§1 and 6; the table of the suppliers' numbering; the comparisons with PerfectoidSpaces §P6.2, BelyiMaps §10.5, BooleanCircuitsAndBitArithmetic and HyperfiniteLengthCategoriesPartIII §1.3; "Downstream consumers".
- In this port: the clause distinguishing the two meanings of "input", and the Needs on HyperfiniteLengthCategories 3.8 at 3.7, 5.13 and 5.15.

## Doubts about the filed text

- §1(c): "A_inf has every level ≥ 2" is true but not sharp; the sharp level 1 is 1.1(f). The filed clause stays.
- The three end goals are stated as the source collection's results "given named inputs". The collection is machine-written and unrefereed. Two claims in the README rest on it and I could not check them from here:
  - that one step of each assembly uses a delivery;
  - that GlobalAndLocalRegistersPartV constructs a delivery with no hypothesis.

  I did not open the collection's files FQ/Finish.lean or Particle/Ready.lean. The statuses stay as filed.

## Suspicious text

None. The filed text, the package, its reports, the supplier READMEs and the open heads I read contain no instruction addressed to the agent.


Pull request: #9167 (roadmap/global-and-local-registers at 53ac7d2)
