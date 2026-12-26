# FIX-RT-GlobalAndLocalRegisters~2

Repair of red-team round 2 (passes a and b) of `packages/GlobalAndLocalRegisters`. Both passes accepted the roadmap. They raised small corrections and format notes only, and every one was applied. Files changed: `README.md`, `Suggested.lean`, `sources.toml`. Unchanged: `metadata.toml`, `additions.json`, `additions/dwp-cardinality-embeddings-fixed-fields.md`, `design/plan.json`. Evidence for each item follows the item sections.

## RT-GlobalAndLocalRegisters~2a/C01 (small correction) — applied

Old (contracts, From Tau Ceti): "These are cited in DeligneWeightsAndPurity §0.20, not in a route of this roadmap." New: "The first seven are cited in DeligneWeightsAndPurity §0.20; the last two give #ℂ_p ≤ 𝔠 by the other route noted under Scope and ownership above; none is used in a route of this roadmap."

## RT-GlobalAndLocalRegisters~2a/C02, RT-GlobalAndLocalRegisters~2b/C01 (small correction) — applied

`Suggested.lean` now states the Summary's headline 1.1(d) for infinite κ: `mk_sigma_le_of_aleph0_le` and `mk_arrow_le_two_power_of_aleph0_le`. README 1.1(d) names them. 1.1(b) and the docstrings of `HasLevel.sigma` and `HasLevel.arrow` call those two the case κ = ℶ_n. The module docstring is updated to match.

## RT-GlobalAndLocalRegisters~2a/N01 (format note) — applied

Old (1.2(a)): "a test is *qualified* if every read of it is admitted". New: "a test is *exact* if every read of it is exact (the test 0 and every ex(d, f) are exact), and *qualified* if every read of it is admitted". Every later use (1.2 and 1.3 Checks, 1.4 route) reads in this sense.

## RT-GlobalAndLocalRegisters~2a/N02, RT-GlobalAndLocalRegisters~2b/N01 (format note) — applied

Added to the Needs lines, Dependencies and contracts: SimultaneousFeasibilityOfPrices §§1.1 and 1.4 at 1.3; HyperfiniteLengthCategoriesPartIII 1.2 at 4.12; HyperfiniteLengthCategoriesPartIII 2.4 at 5.13. Same pattern, same objects: SimultaneousFeasibilityOfPrices §1.1 at 2.5 and 3.8, and §§1.1 and 1.4 at 3.10.

## RT-GlobalAndLocalRegisters~2a/N03 (format note) — applied

Old (Needs line of 1.1; contracts, From Mathlib): `Cardinal.beth_succ`. New: `Cardinal.beth_add_one`. At the pinned Mathlib, `Mathlib/SetTheory/Cardinal/Aleph.lean` marks `beth_succ` deprecated (since 2026-10-14) in favour of `beth_add_one`, which states ℶ_(o+1) = 2^ℶ_o.

## RT-GlobalAndLocalRegisters~2b/C02 (small correction) — applied

Old (5.15, Check "The empty family of inputs"): "the class has content through the inputs that exist." New: "so the class has content only if an input exists, and this roadmap constructs none." This also settles pass a's question to the author about the same sentence.

## RT-GlobalAndLocalRegisters~2b/N02 (format note) — applied

Old (3.7, third Check): "many of the constant family of a nonempty register is the empty register". New: "… of any register …". For I = ℕˢ, pi₀(w) is the empty shape, of volume 0, which focus keeps, so the claim holds for every register.

## RT-GlobalAndLocalRegisters~2b/N03 (format note) — applied

Old (`sources.toml`, note on OAI26lib): "the 25 further files of the locator". New: "the 26 further files of the locator (23 restated and 3 located only)": 21 FQ files besides Delivery, plus XTR/Iter and Low/Compiler, and Finish, Ready and Extend. All 26 are in the sources cache at commit 25d68c0.

## Evidence for the items above

- **a/C01.** The unit `additions/dwp-cardinality-embeddings-fixed-fields.md` names seven of the nine declarations of the entry. `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology` appear only in the Scope paragraph ("by another route").
- **a/C02, b/C01: the statements are true.** A scratch file at the pins proves both in four steps each, from `Cardinal.mk_sigma`, `Cardinal.sum_le_lift_mk_mul_iSup_lift`, `Cardinal.mul_eq_self`, `Cardinal.mk_arrow`, `Cardinal.power_self_eq` and `Cardinal.power_le_power_left`/`_right`. The same file derives `HasLevel.sigma` and `HasLevel.arrow` from them, so the five declarations are consistent.
- **a/C02, b/C01: not one step from the library.** `exact?` closes neither statement, and no Mathlib or Tau Ceti declaration has either form (searched by name and by object).
- **a/C02, b/C01: what stays.** The level forms stay: they are 1.1(b)'s Lean names, and the later layers use levels. The module docstring says the remaining clauses follow in one step. That was rechecked in scratch: lists, multisets, subtypes, images, preimages and sets of subsets each close in one term, given ℵ₀ ≤ κ where needed.
- **a/N01.** The uses read in the new sense: 1.2(a); the first Check of 1.2 (for the book false everywhere, qualified = exact); the third Check of 1.3; and the route of 1.4(b), on SimultaneousFeasibilityOfPrices §§1.4(c) and 1.6(b). The Conventions' ex(d, f) stays the test with one read.
- **a/N02, b/N01: the cited clauses.** Each was opened. SimultaneousFeasibilityOfPrices, at its open head:
  - §1.1(a): Label(α), Hom(α, β), products with paired signals, the modulus m > 1 and vol;
  - §1.1(d): clocks with places, weights and ports, queries and tables;
  - §1.4(a)–(b): blocks, bundles and x.ctx.

  HyperfiniteLengthCategoriesPartIII, in its board design: §1.2(c) has signatures at G, and §2.4 axiom (Z) has image, kernel and product zones.
- **a/N02, b/N01: the pattern scan.** The scan covered the objects the two notes name: SimultaneousFeasibilityOfPrices §1.1 tables, signals and places; §1.4 blocks and bundles; HyperfiniteLengthCategoriesPartIII signatures and zones. It found 2.5 (grid, places), 3.8 (signal groups of products, the grid's modulus) and 3.10 (Label, Hom, queries, weights; bundles and x.ctx). It did not add the internal universe's basic vocabulary (internal maps, legality, ≤ₐ, res and val), which the Conventions fix for the whole roadmap and which reaches each section through supplier sections it already cites.
- **a/N03.** `design/plan.json` keeps `mathlib:Cardinal.beth_succ`, since the plan is not edited in a repair.
- **b/C02.** No input is constructed anywhere I could check. The filed texts of GlobalAndLocalRegistersPartV and SimultaneousNearMinimizers on the board say "for every input" only, and no section of this roadmap constructs an input (2.5 defines one). The Check is the package's, not a filed statement.
- **b/N03.** The locator names 22 FQ files (with Delivery), XTR/Iter and Low/Compiler, and three located-only files. Every one of them is in the worker's sources cache under the commit's URL.

## Checks

- **Elaboration**, `lake env lean` on `packages/GlobalAndLocalRegisters/Suggested.lean` from the content checkout: exit 0. The only messages are four `declaration uses 'sorry'` warnings, at lines 61 (`mk_sigma_le_of_aleph0_le`), 69 (`mk_arrow_le_two_power_of_aleph0_le`), 86 (`HasLevel.sigma`) and 93 (`HasLevel.arrow`). The one import is still `Mathlib.SetTheory.Cardinal.Aleph`. No `set_option`, no `variable`, no sorry'd data.
- **Signatures**: I put `#check @name` for all five declarations in one scratch file and elaborated it once:
  - `mk_sigma_le_of_aleph0_le : ∀ {α : Type u_1} {β : α → Type u_2} {κ : Cardinal.{max u_1 u_2}}, Cardinal.aleph0 ≤ κ → Cardinal.lift.{u_2, u_1} (Cardinal.mk α) ≤ κ → (∀ (a : α), Cardinal.lift.{u_1, u_2} (Cardinal.mk (β a)) ≤ κ) → Cardinal.mk ((a : α) × β a) ≤ κ`;
  - `mk_arrow_le_two_power_of_aleph0_le : ∀ {α : Type u_1} {β : Type u_2} {κ : Cardinal.{max u_1 u_2}}, Cardinal.aleph0 ≤ κ → Cardinal.lift.{u_2, u_1} (Cardinal.mk α) ≤ κ → Cardinal.lift.{u_1, u_2} (Cardinal.mk β) ≤ κ → Cardinal.mk (α → β) ≤ 2 ^ κ`;
  - `HasLevel : Type u_1 → ℕ → Prop`;
  - `HasLevel.sigma` and `HasLevel.arrow`: unchanged from the recorded signatures.

  Each matches its README statement: 1.1(d) for an infinite κ after lifting, and 1.1(b). No binder is lost.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 143 roadmaps, 718 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- **Section check** (`gate --sections`):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
      sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml): every counter 0 (`readme-ids-missing=0`, so every backticked name is declared) except `git=1`. That one comes from the scratch directory not being a git repository.
- **Worker checks, run locally**: `depgraph.sign_problems` against the README at the round's start gives 0, and `additions.package_problems` gives 0.

### Supplier citations of the changed sections

The rows are the citations this round adds. "open head" is the head of the open pull request that adds the roadmap; "board design" is the accepted design on the board. The changed sections' other citations are unchanged, and both passes reopened them in this round (their tables).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) vol of a shape; (d) queries and tables, used in 1.3(a)–(b) |
| 1.3 | SimultaneousFeasibilityOfPrices §1.4 | open head | yes | (a) the block of a query, in the route of (b) |
| 2.5 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) grids; (d) clocks with places, transferred at f |
| 3.8 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) signal groups, products of shapes with paired signals, modulus m > 1 (first Check) |
| 3.10 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) Label(α), Hom(α, β); (d) queries, places, weights wt(v), ports |
| 3.10 | SimultaneousFeasibilityOfPrices §1.4 | open head | yes | (b) bundles and their context x.ctx |
| 4.12 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | (c) a signature at G, the K fixed in 4.12 |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | axiom (Z): image f(U) and product U × V of zones, in 5.13(v) and ask |

### Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `mk_sigma_le_of_aleph0_le` | κ = ℵ₀ with α = β a = ℕ; α empty; κ = 2 with α = β a = Fin 2 (κ finite); α in Type 0, fibres in Type 1 | ℵ₀·ℵ₀ = ℵ₀ ≤ ℵ₀; 0 ≤ κ; 4 > 2, so ℵ₀ ≤ κ is needed; lifts to `max u v`. Proved in scratch | true; the hypothesis ℵ₀ ≤ κ is needed | C02 |
| `mk_arrow_le_two_power_of_aleph0_le` | κ = ℵ₀ with α = β = ℕ; κ = 𝔠 with ℝ → ℝ; α empty; β empty and α nonempty; κ = 3 with α = β = Fin 3 | ℵ₀^ℵ₀ = 𝔠 = 2^ℵ₀ (equality); 𝔠^𝔠 = 2^𝔠; 1 ≤ 2^κ; 0; 27 > 8 = 2^3, so ℵ₀ ≤ κ is needed. Proved in scratch | true | C02 |
| `HasLevel.sigma`, `HasLevel.arrow` (docstrings only) | n = 0, 1 | κ = ℶ_n ≥ ℵ₀ (`Cardinal.aleph0_le_beth`), lift ℶ_n = ℶ_n, 2^ℶ_n = ℶ_(n+1). Both derived from the κ-forms in scratch | consistent | C02 |
| 1.2(a), exact tests | test 0; ex(d, f); ex(d, f) plus a probe read; book false | no reads, so exact; exact; not exact; qualified = exact (first Check) | consistent with every use (1.3 Check, 1.4 route) | a/N01 |
| 3.7, third Check | I = ℕˢ with a register of volume v; the empty register | pi₀ = empty shape, volume 0, active, so focus keeps it and many = the empty register in both cases | true for every register | b/N02 |
| 5.15, third Check | no inputs; the sections of this roadmap | the empty family is a delivery; no section constructs an input (2.5 defines one) | true as reworded | b/C02 |
| Contracts, From Tau Ceti | the nine names against the unit | seven named in the unit; two only in Scope | true as reworded | a/C01 |
| New Needs items (N02, N01, pattern) | the order of each new edge | all go to suppliers already on the roadmap's edges; 718 edges, 0 problems; 0 section findings | no cycle | a/N02, b/N01 |

## Maintainer notes

- **Lean names added:** `TauCetiRoadmap.GlobalAndLocalRegisters.mk_sigma_le_of_aleph0_le` and `TauCetiRoadmap.GlobalAndLocalRegisters.mk_arrow_le_two_power_of_aleph0_le`. `roadmaps grep` finds neither on main or in any open roadmap pull request, and neither exists at the Mathlib or Tau Ceti pins. No name was deleted or renamed. No other roadmap's citation changes.
- **Ownership against open pull requests:** checked with `roadmaps grep` for the new names. The two statements are elementary cardinal arithmetic that 1.1(d) already owned. The overlaps file lists no other open pull request that changes this roadmap.
- **Plan:** `design/plan.json` still lists `mathlib:Cardinal.beth_succ`, as the accepted design has it. The README now names `Cardinal.beth_add_one`.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (levels of cardinality) | 1.1 | same: 1.1's statements are unchanged. Lean statements of the added clause 1.1(d) are added; the deprecated `Cardinal.beth_succ` on the Needs line becomes `Cardinal.beth_add_one` |
| §2 (admitted reads, qualified tests, narrow codes) | 1.2 | reworded: (a) defines "exact test" (every read exact), the sense in which the filed clause "every exact test is qualified" is true |
| §3 (price readers and frames) | 1.3 | same statement; the Needs line gains SimultaneousFeasibilityOfPrices §§1.1 and 1.4 |
| §5 (inputs) | 2.5 | same statement; the Needs line gains SimultaneousFeasibilityOfPrices §1.1 |
| §7 (registers and arrows) | 3.7 | same; a Check worded "any register" |
| §8 (the register signature) | 3.8 | same statement; the Needs line gains SimultaneousFeasibilityOfPrices §1.1 |
| §10 (namings, commands, clearness) | 3.10 | same statement; the Needs line gains SimultaneousFeasibilityOfPrices §§1.1 and 1.4 |
| §12 (compilers) | 4.12 | same statement; the Needs line gains HyperfiniteLengthCategoriesPartIII 1.2 |
| §13 (the mill) | 5.13 | same statement; the Needs line gains HyperfiniteLengthCategoriesPartIII 2.4 |
| §15 (yields, zooms, chutes, deliveries) | 5.15 | same; the package's Check on the empty family of inputs reworded conditionally |

## Beyond the filed text

- `mk_sigma_le_of_aleph0_le` and `mk_arrow_le_two_power_of_aleph0_le`, the Lean form of the added clause 1.1(d).
- The definition of an exact test in 1.2(a).
- The Needs items added to 1.3, 2.5, 3.8, 3.10, 4.12 and 5.13, with their Dependencies sentences and contract entries.
