# FIX-DESIGN-AdjointFunctorsAndLocalizations~2

Repair of the review REV-DESIGN-AdjointFunctorsAndLocalizations (1 finding, 3 small corrections, 5 format notes).
Files changed: `packages/AdjointFunctorsAndLocalizations/design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied

Repair (a). In "Scope and ownership", the opening sentence and "Boundary with GeneralizedCohomology §2.11" now say §2.11 owns each coinciding statement in its own form. Each bullet names the kept variant and its difference: §2.1.2 (units; bridge §3.1.1, §6.1.2), §6.2.2, §9.1.3 (at `W_F`, with converse), §8.2.5–§8.2.6 (filtered colimits). The Downstream bullet and plan consumer follow.

Evidence: main's GeneralizedCohomology §2.11 (paragraph "Using the preceding slice/join cone") plans these statements. The deleted clause "since GeneralizedCohomology §2.11 cites the family's Parts" was false on main, which never cites InfinityCategoryFoundations, CartesianFibrations or Kerodon. #5273's head cites those Parts, but not for adjunctions. No supplier edge is added: GeneralizedCohomology is compared, not consumed.

## C01 (small correction) — applied

§5.1.2: "HTT, Prop. 5.2.2.12, p. 345" → "in HTT it is the definition of an adjunction, Def. 5.2.2.1, read with … Rem. 5.2.1.6, p. 340". Prop. 5.2.2.12 is the homotopy-category criterion (HTT line 16373); Rem. 5.2.1.6 and Def. 5.2.2.1 are on printed p. 340 (lines 16131, 16140). Plan locator, References and `sources.toml` follow.

## C02 (small correction) — disputed

`SSet.relativeCellComplex` exists at the pinned Mathlib (9a422c5): `Mathlib/AlgebraicTopology/SimplicialSet/Skeleton.lean:448`, `noncomputable abbrev relativeCellComplex`, inside `namespace SSet` (lines 43–463, after `end relativeCellComplexOfMono` at 416). It is the cell structure of `⊥ ⟶ X` attaching `∂Δ[n] ⊆ Δ[n]` per nondegenerate simplex. That is the skeletal cell structure of a simplicial set that §12.1.3, §13.1.1 and §13.2.3 induct on, so no change was made.

## C03 (small correction) — applied

Layer 1 Examples, first bullet: "any other unit `x ≤ g′(x)` …" → for monotone `g′ : ℤ → ℝ` with `x ≤ g′(⌈x⌉)`, §1.2.1 (1) gives `β : ι ≤ g′`; these are a unit of `⌈−⌉ ⊣ g′` exactly when `g′ = ι`. Witness added: `g′(n) = n + 1` (fails at `x = 1/2`, `n = 0`).

## N01 (format note) — applied

§6.2.2 Check: deleted "(the filed form of this statement is false)", in the README and in the plan test `6.2.2 Check 1`.

## N02 (format note) — applied

§8.2.5 *Needs:*: "§5.2.3 (tags 01BP, 01BQ)" → "§5.2.3 (tag 01BQ)". At #5273's head, ICF §5.2.3 carries tag 01BQ and states the preservation of filtered colimits that the route uses. Tag 01BP is §5.2.2. §11.1.3 already cited "§5.2.3 (tag 01BQ)" only, so it was unchanged. The plan prerequisite of 8.2.5 follows.

## N03 (format note) — applied

`SSet.KanComplex` is Mathlib's (`Mathlib/AlgebraicTopology/SimplicialSet/KanComplex.lean:39`); Tau Ceti has no declaration of that name. It is moved to Mathlib in the *Needs:* lines of §3.1.1 and §6.2.2, from "From Tau Ceti" to "From Mathlib" (with its file), and in plan prerequisites 3.1.1 and 6.2.2 (`tauceti:` → `mathlib:`). A script swept every library attribution: no other misattribution.

## N04 (format note) — applied

§2.2.1 now carries "This is a headline of `Suggested.lean`." like the other eight headlines (README and plan statement; plan `headline` was already true). "Scope and ownership": deleted "at the generality of Kerodon chapter 6"; the mathematical description stands alone.

## N05 (format note) — applied

`sources.toml`: Kerodon `authors = "['Jacob Lurie']"` → `authors = ["Jacob Lurie"]`.

## Questions for the author (answered; not findings)

- ModelCategoryTheory, Part KanQuillen §2.2.2 and §2.2.3: the Part is at the head of #5440 (73d024a), not #4663. There §2.2.2 states that `exInfty.obj X` is a Kan complex, and §2.2.3 that `toExInfty.app X` is a monomorphism and a weak homotopy equivalence. This is what §4.4.1 and §8.1.4 use. No change was needed.
- §6.2.1, the passage to the pullback along the left fibration: the route now cites Part InfinityCategoryFoundations §12.1.8 (tag 046S, Kerodon Rem. 4.8.3.6) with §12.1.9 (tag 05P5, Kerodon Prop. 4.8.3.7). For an inner fibration, the strict pullback is fully faithful in the homotopy pullback, so the squares of morphism spaces are homotopy pullbacks. Tags checked: Kerodon lines 34780, 34801; ICF at #5273, lines 10567–10577. The *Needs:* line, Layer 6 Dependencies, "From TauCetiRoadmap.InfinityCategoryFoundations" and the plan prerequisites of 6.2.1 follow.

## Checks

Dependency check, unedited README and edited README (identical):

    candidate: AdjointFunctorsAndLocalizations is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. `roadmaps resolve` on the edited README found no cross-roadmap citation and no Lean name missing; it did not check Mathlib or Tau Ceti names on this host. I checked the changed names at the pins by hand: `SSet.KanComplex`, `SSet.relativeCellComplex`, `SSet.IsLocalization`, `SSet.equivalenceAttachment` and `SSet.exists_isLocalization`.

`validate_plan` (tool's own module) on `plan.json`: `[]` before and after. `plan.json` keeps its `json.dumps(indent=1)` form with no trailing newline (round-trip checked). `sources.toml` parses (tomllib).

This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` step ran.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 1 Example (C03) | `g′ = ι`; `g′(n) = n + 1`; `g′(n) = n − 1` | `ι`: `x ≤ ⌈x⌉` true and `⌈x⌉ ≤ n ⇔ x ≤ n`; `n + 1`: `x ≤ ⌈x⌉ + 1` true, `β : n ≤ n + 1` not invertible, at `x = 1/2, n = 0`: `⌈1/2⌉ = 1 ≤ 0` false, `1/2 ≤ 1` true; `n − 1`: `1/2 ≤ ⌈1/2⌉ − 1 = 0` false, outside the hypothesis | true as restated | witness added |
| F01 bridge, §6.1.2 (1) ⇔ (2) | `F = ⌈−⌉`, `G = ι`; `F = ⌈−⌉`, `G(n) = n + 1` with `η : x ≤ ⌈x⌉ + 1` | first: `Hom(⌈1/2⌉, 0) = ∅ → Hom(1/2, 0) = ∅` and `pt → pt` at `n = 1`, equivalences; second: `Hom(1, 0) = ∅ → Hom(1/2, 1) = pt`, not an equivalence, and `η` is no unit | bridge as stated | none |
| F01, §9.1.3 at `W_F` vs §2.11 at the unit maps | `⌈−⌉ : ℝ → ℤ` with `ι` | `F(η_x) = (⌈x⌉ ≤ ⌈⌈x⌉⌉)` is the identity, so `η_x ∈ W_F`; for `x ≤ y` with `⌈x⌉ = ⌈y⌉ = n`, `H` inverting `x ≤ n`, `y ≤ n` inverts `x ≤ y` (two out of three) | same functors inverted; "contains the unit maps" true | none |
| HTT Prop. 5.2.7.12 wording (F01) | HTT line 17500 | the source localizes at all `f` with `Lf` an equivalence (`W_F`); "inverting the unit maps" is §2.11's wording | clause attributes the unit-map form to §2.11 only | wording fixed |
| §5.1.2 locator (C01) | HTT lines 16124–16172 (page marker 358, running head 340) | Rem. 5.2.1.6 at line 16131, Def. 5.2.2.1 at 16140, Rem. 5.2.2.2 at 16146, all on printed p. 340; Prop. 5.2.2.12 at 16373 is the `hf`-criterion | locator corrected | as C01 |
| §6.2.1 route clause | `F = {1} : Δ[0] → Δ[1]`; Kerodon Prop. 4.8.3.7 | `A_F = pt ×_pt pt = pt`; homotopy pullback `pt ×^h_pt pt = pt`; the coslice projection is a left fibration, hence inner, as 4.8.3.7 requires | applies | citation added |
| §8.2.5 Needs (N02) | ICF §5.2.2, §5.2.3 at #5273 (lines 3920, 3937) | 01BP ↦ §5.2.2, 01BQ ↦ §5.2.3; §5.2.3 includes preservation of filtered colimits | one tag suffices | as N02 |
| `SSet.relativeCellComplex` (C02) | Skeleton.lean lines 43, 416, 444–451 | `abbrev` in `SSet`, cells `∂Δ[n].ι`, source `Subcomplex.ι ⊥` | exists, fits the use | disputed |

## For the maintainer

- GeneralizedCohomology §2.11 (main) is named as the owner of its own forms, and no gate edge is added. A later revision of GeneralizedCohomology could cite §3.1.1, §6.1.2 and §9.1.3 here as the comparison with Kerodon's forms. That is its decision and is not stated here.
- No name of this roadmap changed. Citations other roadmaps might use (§2.2.1, §5.1.2, §6.2.1, §6.2.2, §8.2.5, §9.1.3) keep their ids and statements.
- Ownership against open pull requests: I checked GeneralizedCohomology at #5273's head and the four Parts the README cites (#5273, #5440). Nothing new was introduced that another roadmap could own: the only addition is a citation of an existing supplier section.
- I found no suspicious instructions in the review text.
