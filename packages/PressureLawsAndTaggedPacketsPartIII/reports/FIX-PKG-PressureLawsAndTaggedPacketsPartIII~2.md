# FIX-PKG-PressureLawsAndTaggedPacketsPartIII~2

Repair of the package after the review REV-PKG-PressureLawsAndTaggedPacketsPartIII (verdict needs_changes): one finding (F01, P2), two small corrections (C01, C02) and two format notes (N01, N02). Files changed: `packages/PressureLawsAndTaggedPacketsPartIII/README.md` (six lines) and `packages/PressureLawsAndTaggedPacketsPartIII/Suggested.lean` (three docstrings, no declaration changed). `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — disputed

The finding says that the bare form `PressureLawsAndTaggedPacketsPartII 1.1; PressureLawsAndTaggedPacketsPartII 1.2; …` on the Needs lines of 1.2 and 1.3 and in Layer 1's Dependencies hides the seven Part II edges from the tools: an id after the roadmap's name is "dropped or read as the roadmap's own". The checks below show that no tool loses an edge in the bare form. Signing the ids would make the package unsubmittable until Part II reaches the content repository. The bare form stays.

1. **The repository's reader keeps the ids.** I ran the worker's copy of the goal reader of `gen_umbrella.py` (`citereader.read_citations` with `drop_ambiguous`) with Part II among the names.
   - The bare copy yields all seven ids as Part II's sections at lines 127, 174 and 191, in form `bare`, none dropped. This holds even for 1.1, 1.2 and 1.3, which are also this roadmap's own section ids.
   - Both copies keep the same 27 supplier ids in statements of dependency.
   - `depgraph.sign_problems` returns `[]` for both.
   - The drop rule applies to an id *after the first* in a list after a bare opener (`Name 1.3, 7.1`). Here every id has its own opener (`Name 1.1; Name 1.2`), which is why the design used that form.
2. **The dependency check reads the edge.** `depgraph.supplier_edges` takes the Part II edge from lines 127, 174, 191 and 559 in both forms. A copy with the Part II ids removed from those three lines keeps only line 559, so the bare ids are what supplies them. `gate --depcheck` gives `depcheck: 97 roadmaps, 421 edges, 0 problem(s)` for both forms.
3. **The section check today.**
   - The bare form gives `sections: 0 finding(s)`.
   - The signed form (exactly the review's wording) gives 7 blocking lines `UNRESOLVED: …:127: PressureLawsAndTaggedPacketsPartII §1.1: no roadmap has that name` (likewise §1.2 and §1.3 at line 127, and §1.4, §1.5, §1.13 and §3.11 at line 174).
   - Part II is neither on main nor in an open roadmap pull request (`roadmaps list` lists no Part II; its text is a board package). The package lane's post-check runs this section check (`sections.check_overlay`) and refuses UNRESOLVED lines.
4. **The section check once Part II is in content.** I simulated it with a scratch clone of content at 32742ad91 with Part II's README (board package head 3dab7fe) committed:
   - bare form: 0 findings;
   - signed form: 0 findings;
   - bare `PressureLawsAndTaggedPacketsPartII 2.4` in place of `… 1.2` on line 127 (2.4 is this roadmap's own section and not Part II's): `UNRESOLVED: …:127: PressureLawsAndTaggedPacketsPartII §2.4: …`, 1 finding. The reader takes a bare id after the name as Part II's even where this roadmap has a section of that number; were it dropped or read as this roadmap's own, there would be no finding.
   So the bare form is read as Part II's as soon as the name exists, and it loses nothing at the port.
5. **The cited sections exist** in Part II's accepted design and at its package head, under the same ids: 1.1 Sites, steps and mixes; 1.2 Configurations; 1.3 The cost class; 1.4 Means; 1.5 Engines and chip agreement; 1.13 Modular comparison and modular prices of a scene; 3.11 Costs from a formula, with clause (c) as used. Part II's own Needs lines do not cite this roadmap (it names this roadmap only among its consumers), so there is no cycle.

The review's question about R01 is answered by the above: the form has no other reason, and it hides nothing. Once Part II is ported, the citations can be signed with no change of meaning.

## C01 (small correction) — applied differently

`*Needs:*` of 2.11: `PerfectoidQuotients Layer 0` → `PerfectoidQuotients Layer 0 (its section on the ghost map of Witt vectors of a tilt)`. The id form the note asks for, `PerfectoidQuotients §0.8`, gives a blocking `UNRESOLVED: …:269: PerfectoidQuotients §0.8: mentioned in the README, never defined`. The package's section check overlays the README on content main and applies no unit, and §0.8 is this package's own addition. The Needs line now names the one section used, in words. The route (line 264), Layer 2's Dependencies (line 286) and the supplier contract (line 602) keep `PerfectoidQuotients §0.8`. The worker's dependency graph reads §0.8 from line 286. No other Needs line cites a whole layer of another roadmap.

## C02 (small correction) — applied

Check of 2.4: "would make ξ = p − 1, a unit … (|ghost_0(p − 1)| = 1)" → "would make ghost_0(ξ) = p − 1, whatever p-th root of unity ghost_(−1)(ϖ) is, so ξ would be a unit … (|p − 1| = 1)". The review is right that ξ = p − 1 holds only for ϖ = 1. It is the only occurrence; the units in `additions/` have no such Check.

## N01 (format note) — applied

The Summary and the supplier heading now name the nested roadmap with its parent: `ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups`, and `### From TauCetiRoadmap.ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups`. This is the form main uses for nested suppliers (`### From TauCetiRoadmap.RepresentationTheory/LieGroups`). The Needs lines keep the leaf name, which the section check resolves (0 findings); main's Needs lines also cite nested roadmaps by their leaf name (SelfAdjointSpectralTheory).

## N02 (format note) — applied

The Conventions bullet on Frobenius elements now says that `IsFrobeniusAt` and `frobeniusAt` use nothing of a number field, and that `Suggested.lean` states them for every field K, in any universe, with a ring map v : K → ℂ_p, every statement applying them to number fields. The docstrings say the same.
- **The same pattern elsewhere:** `Node` (`(K : Type) [Field K]`). 3.7 and its docstring now say that it is stated for every field K in the lowest universe.
- **Checked:** `K ≃ₐ[ℚ] K` elaborates for any field through Mathlib's `Rat.instDistribSMul`.
- **No other generality mismatch:** `Unram`, `diffLog`, `PrismData`, `Prism` and the four `PrismData` definitions (`ζ`, `eval`, `U`, `q`) carry `[NumberField K]`, and `Shift`, `ghostD` and `IsAinf` have no K.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.4 Check, ghost_0(ϖ) = 1 variant | p = 2, ϖ = 1; p = 2, ϖ Teichmüller with ghost_(−1)(ϖ) = −1; p = 3 | ghost_0(ξ) = 2 − 1 = 1, ghost_(−1)(ξ) = 2 − 1 = 1 or 2 − (−1) = 3, with \|3\|_2 = 1; at p = 3, ghost_0(ξ) = 2, \|2\|_3 = 1; ξ = p − ϖ ∈ A_inf (ϖ has D(ϖ) = 0 and entries of norm 1) | ξ is a unit by the last clause of (d), so it divides 1, while ghost_0(1) = 1 ≠ 0 contradicts "ξ ∣ x ⟺ ghost_0(x) = 0"; ξ = p − 1 only for ϖ = 1 | reworded (C02) |
| Conventions, `IsFrobeniusAt` for every field | K = ℚ(i), p = 2 (unchanged); K = 𝔽_2; K = ℚ_2 with its inclusion into ℂ_2, σ = id | 𝔽_2: no ring map 𝔽_2 → ℂ_2 (it would send 0 = 2 to 2 ≠ 0), so the definition asserts nothing; ℚ_2: x(1 − x) ∈ 2ℤ_2 for every x ∈ ℤ_2, so \|x − x²\|_2 ≤ 1/2 < 1 and the identity is a Frobenius at the inclusion (x = −1: \|−2\|_2 = 1/2) | the definition reads verbatim beyond number fields; no statement of the roadmap uses that | README and docstring note (N02) |
| `Node` for every field | K = ℚ, J = 0 | `Node ℚ 0` = {j ≤ 0} × Aut_ℚ(ℚ), one automorphism, so one node per shift, as the Check of 3.7 says | unchanged | README and docstring note |
| 2.11 Needs | id form vs words form | `§0.8`: 1 UNRESOLVED; words: 0 findings; Dependencies line 286 still gives the PerfectoidQuotients edge | the need is §0.8, as the route says | C01 |

No statement, hypothesis, Check value or Lean signature changed beyond these rows.

## Checks

- **Elaboration:** `lake env lean packages/PressureLawsAndTaggedPacketsPartIII/Suggested.lean`, run from the content checkout, gives one message, `warning: declaration uses 'sorry'` at `prismAPI` (line 230), and nothing else.
- **`#check @name`:** run for all 16 declarations (`IsFrobeniusAt`, `frobeniusAt`, `Unram`, `diffLog`, `ghostD`, `IsAinf`, `Shift`, `Node`, `PrismData`, `PrismData.ζ`, `PrismData.eval`, `PrismData.U`, `PrismData.q`, `Prism`, `PrismAPI`, `prismAPI`) in one scratch copy, elaborated once.
  - The types are unchanged (only docstrings changed) and agree with the README: `IsFrobeniusAt : (p : ℕ) → [Fact (Nat.Prime p)] → {K : Type u_1} → [Field K] → (K →+* ℂ_[p]) → Gal(K/ℚ) → Prop`, `Node : (K : Type) → [Field K] → ℤ → Type`.
  - The rest carry `[NumberField K]` where the README has a number field.
  - No binder is lost (the file uses no section `variable`).
- **Dependency check** (the brief's command, on the final README):

  ```
  depcheck: 98 roadmaps, 428 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line. The totals move between runs with the shared board state, not with this change:
  - In one session, the README before the change (bare form), the signed copy and the README after C01 and N01 all gave `97 roadmaps, 421 edges`.
  - The last run, a few minutes later, gave the line above.
  - The new heading of N01 adds a graph edge to ShortGRH, which is on main and not in the merge order, so it is not counted.
- **Section check** (the brief's command, on the final README):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2)
  sections: 0 finding(s) against 32742ad91a26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Worker checks run locally:** `additions.package_problems` returns `[]`; `depgraph.sign_problems` returns `[]`, both for the whole README and for the changed lines.
- **Simulation, the probes of F01 (scratch clone of content with Part II's README committed):** bare form 0 findings; signed form 0 findings; bare fake `PressureLawsAndTaggedPacketsPartII 2.4` 1 UNRESOLVED (read as Part II's).

## For the maintainer

- **Signing the Part II citations later.** The Part II citations on lines 127, 174 and 191 can be signed (`PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3`; `§§1.4, 1.5, 1.13 and 3.11`) once PressureLawsAndTaggedPacketsPartII is on main or in an open roadmap pull request. Before then the signed form blocks the package's section check, and the bare form loses no edge (F01).
- **Sharpening the 2.11 Needs line.** Once the worker has applied the unit to PerfectoidQuotients at the port, the Needs line of 2.11 can read `PerfectoidQuotients §0.8` (C01).
- **The review's question on PressureLawsAndTaggedPackets.** It asks whether that roadmap's Scope paragraph, which says the formal library gives no instance of the world rules, is to be revised. That is the text of PressureLawsAndTaggedPackets itself, and this package changes nothing there. This roadmap states the instance (2.5, 4.9) and cites that roadmap's statements of the rules (its §2.1).
- **No renamed or removed names.** No name that other roadmaps cite changed. Section ids, Lean names and headings are unchanged, except the supplier heading of N01 (a list heading, not cited).

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Scope, statuses, notation and conventions | Summary (N01), Conventions bullet on Frobenius elements (N02) | reworded: the nested supplier is named with its parent; a sentence on the generality of the Lean definitions; no filed statement changed |
| §4 The ghost ring (the Check of 2.4; the comparison, 2.11) | 2.4 Checks, 2.11 *Needs:* | same: the wording of a Check (C02) and of a Needs line (C01); statements unchanged |
| §7 Prisms | 3.7, opening sentence (N02) | same: a sentence on the generality of `Node`; definition unchanged |

## Beyond the filed text

Nothing new: two sentences on the generality of the Lean definitions (N02), the parent name of a nested supplier (N01), and the reworded Check (C02).
