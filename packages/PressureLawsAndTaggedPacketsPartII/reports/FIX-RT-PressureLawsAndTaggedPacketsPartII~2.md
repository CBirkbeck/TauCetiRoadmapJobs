# FIX-RT-PressureLawsAndTaggedPacketsPartII~2

There were two red-team reviews of round 2:
- RT-PressureLawsAndTaggedPacketsPartII~2a (file `RT-PressureLawsAndTaggedPacketsPartII_r2a.md`);
- RT-PressureLawsAndTaggedPacketsPartII~2b (file `_r2b.md`).

Both accepted the roadmap. Neither raised a finding (no R or F items) or a small correction. Between them they made five format notes: ~2a/N01–N02 and ~2b/N01–N03.

| Note | Outcome |
| --- | --- |
| ~2a/N01, ~2b/N01 (the same note) | applied, together with the same pattern in 3.12 |
| ~2b/N02 | applied, in the README and in `sources.toml` |
| ~2a/N02 | nothing to do before the port; recorded for the maintainer |
| ~2b/N03 | disputed; its section is below |

Both `## For the human reviewers` sections were read but not acted on, as the brief requires. So was ~2b's question for the author (below, under "For the maintainer").

## RT-PressureLawsAndTaggedPacketsPartII~2b/N03 (format note) — disputed

**The note.** It suggests writing the AmenableGroups unit §9.7 multiplicatively, with the additive form beside it. It says the change is "offered, not required".

**Why it is not applied.** The filed text fixes the additive form of this addition. The Needs paragraph of filed §4 states it as: every nonempty commutative semigroup M, *written additively*, has a mean on its bounded real functions invariant under every translation x ↦ x + a. The brief carries a filer's additions to other roadmaps as filed. The accepted plan's `gaps` entry also says "written additively". Recasting the statement in another form would depart from the filed text with no false statement to correct.

**The additive form is also the supplier's own usage for additive objects.** AmenableGroups §6.1 treats the additive group ℤ additively, with Mathlib's `IsAddFoelner` and `TauCeti.isAddFoelner_int_Icc`. It passes to `Multiplicative ℤ` only to reach the multiplicative class. The unit's route already makes that link to §6.3: for a commutative group, f ↦ f(g⁻¹ ·) is the translation by −g.

**Lean test of the alternative.** I tried the multiplicative form in scratch:
- `[CommSemigroup M]`, translations `x * a`;
- the supplier file with it elaborated (exit 0).

The consumer's additive use then needs `Multiplicative A`. Mathlib at the pin has no `Nonempty (Multiplicative A)` instance: elaboration failed with `failed to synthesize … Nonempty (Multiplicative A)`. It needs `‹Nonempty A›` passed by hand. That friction buys no generality: the two forms are equally general, as the note itself says.

The unit, its declaration and the README lines about it are unchanged.

## Notes applied, and the one with nothing to do

- **~2a/N01, ~2b/N01 (the Needs line of 3.11).** The 3.11 Needs line now lists 1.13:
  - old: `§§1.3, 1.5, 2.6, 2.7, 2.9 and 3.10; …`
  - new: `§§1.3, 1.5, 1.13, 2.6, 2.7, 2.9 and 3.10; …`

  In the Layer 3 Dependencies, "3.11 needs 1.3, 1.5, 1.13, 2.6, …", and "its clause (c) is the one that needs 1.13 and 2.9".

  **Same pattern elsewhere.** I scanned every section for ids of this roadmap that appear in its text outside Checks and are missing from its Needs line. One more turned up: item 2 of 3.12 names 3.11 ("builds one instance (3.11)"). The 3.12 Needs line now reads `§§1.3, 1.5, 2.7, 2.9 and 3.11`, and its Dependencies sentence matches.

  The other mentions the scan found are forward pointers in prose outside the Needs paragraphs. Round 1 already settled those (~1a/N02):
  - the 1.3 and 1.5 Status lines naming 3.10 and 3.11;
  - the opening of 1.13 naming 2.9;
  - the routes of 2.9 and 3.10 naming 3.11.
- **~2b/N02 (3.12, item 6).** "The free operations of Definition 3.56 (p. 177)" → "The free operations stated after Definition 3.56 (p. 177)".
  - Verified in the source: Definition 3.56 is the tap profile (OAI26RHE lines 9102–9104). The numbered free operations follow it (lines 9105–9130). The running head at line 9079 prints p. 177.
  - The same locator stands in `sources.toml`, which now reads "3.4.3 (p. 176) with Definition 3.56 and the free operations after it (p. 177)".
- **~2a/N02.** Nothing to do before the port. At the port the 1.4 Needs line can read `AmenableGroups §§9.2 and 9.7`. Until the unit is on main, the section check refuses §9.7 on a Needs line, because it applies no unit. So the line keeps "AmenableGroups Layer 9 (its section on invariant means on commutative semigroups)". §9.7 is cited by id in the route, the Dependencies and the contracts. That is the form the package check requires and accepts (`package_problems` returned `[]`).

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.11 Needs gains 1.13 | the order of sections; clause (c) | 1.13 is in Layer 1 and needs §1.1 and suppliers only, so 1.13 < 3.11 and no edge comes back. Clause (c) uses "S has modular prices", defined in 1.13(e), and 2.9 needs 1.13 as well. | no cycle (section check: 0 findings) | line covers the statement |
| 3.12 Needs gains 3.11 | the order of sections; the item naming it | 3.11 < 3.12, and 3.11 does not cite 3.12. Item 2 compares the library's one instance (3.11) with the manuscript's construction. | no cycle | line covers the comparison |
| 3.12 item 6 locator | OAI26RHE pp. 177–178 | Definition 3.56 (line 9102) defines the profile of pairs as their pointwise maximum. The sentence "The following operations are free" (line 9105) opens items (1)–(4). Item (1) invokes "affine linear programming duality" (line 9109), and item (4) "the dual linear program" (line 9127). | the reworded locator points to the paragraph that holds the claim; the claim is unchanged | reworded |
| ~2b/N03 alternative (not applied) | `Multiplicative ℕ`; an additive `A` | `#check …exists_invariant_mean_of_commSemigroup (Multiplicative ℕ)` elaborates. For a general additive `A`, `Nonempty (Multiplicative A)` is not synthesised; with `‹Nonempty A›` passed explicitly it elaborates. The right-zero semigroup x·y = y is associative ((xy)z = z = x(yz)) and not commutative (uw = w ≠ u = wu); translates are constants, as in the additive Check. | equally general; filed form kept | none |

No statement, Lean declaration, Check or worked example changed, so no Check needed recomputing beyond the rows above.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | ArithmeticTensorProductFormulaPartII §§4.2, 4.4, 4.6, 6.1–6.5 and 9.1 | open head (section check read #7877 at 06f62f9) | yes, as in round 2: §4.2(b), §4.4(d), §4.6(c), §9.1(a), and the device calculus of §§6.1–6.5 | unchanged citation; only the own id 1.13 was added |
| 3.12 | none on its Needs line | — | — | only own ids (1.3, 1.5, 2.7, 2.9, 3.11) |

## Checks

- **Lean, `Suggested.lean`.** Unchanged in this round (`git diff` empty). `lake env lean packages/PressureLawsAndTaggedPacketsPartII/Suggested.lean`, run from the content checkout: exit 0. The only output is four warnings "declaration uses `sorry`" (lines 60, 71, 105, 122). No declaration changed, so the elaborated types are those of `signatures.md`.
- **Lean, the addition.** The supplier's `Suggested.lean` with the unit's declaration appended, as the worker's `_with_declarations` does it, elaborates: exit 0, sorry warnings only. `#check @TauCetiRoadmap.AmenableGroups.exists_add_invariant_mean_of_addCommSemigroup` prints the README's statement with its binders `[AddCommSemigroup M] [Nonempty M] [TopologicalSpace M] [DiscreteTopology M]`. `lean_addition_problems` and `lean_gate_problems` both returned `[]`.
- **Dependency check:** `depcheck: 101 roadmaps, 434 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. (An earlier run in this round read 98 roadmaps and 420 edges, also with 0 problems. The board's index grew between runs.)
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)`
  - `sections: 0 finding(s) against 8a1e8780ad77 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Package additions:** `package_problems` returned `[]`, and `apply_package` returned `[]`. The unit applies at the end of AmenableGroups Layer 9 as §9.7 with no renumbering. `additions.json`, `additions/` and `design/plan.json` are unchanged.
- **Citations (`roadmaps resolve`):** the only line is `AmenableGroups §9.7: AmenableGroups has no 9.7 (checked main)`, which is this package's own addition. No Lean names were found nowhere.
- **Gate failures listed in the brief:** none.

## For the maintainer

- **Names other roadmaps cite:** none changed. No section id, Lean name or heading changed.
- **At the port:** the 1.4 Needs line can become "AmenableGroups §§9.2 and 9.7" (~2a/N02, as ~1b/N01 of round 1).
- **~2b's question for the author** (not a finding; nothing was changed). It asks for a scene known to have modular prices, so that 2.9 and 3.11(c) are seen not to be vacuous.
  - The README does not claim one. It names two scenes without modular prices: the scene of linear functionals, and any scene with a non-injective apartment.
  - The natural candidate is the Euclidean scene of the 1.1 Checks. Its modular prices are the theorem planned for ArithmeticTensorProductFormulaPartX.
  - Whether to add such a scene is the author's call.
- **Ownership against open pull requests:** this round adds no statement, so nothing new is owned.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §11 Costs from a formula | 3.11 | Same. Statements unchanged; the Needs line and the Layer 3 Dependencies now name 1.13, whose notion clause (c) uses. |
| §12 What the manuscript states | 3.12 | Reworded. Item (6), filed as "Definition 3.56's free operations", now reads "the free operations stated after Definition 3.56 (p. 177)": a locator slip corrected (~2b/N02). The Needs line names 3.11, which item (2) names (the filed "§11"). |
| §4 Means (the filed addition to AmenableGroups) | 1.4 and the unit §9.7 | Same. The additive form is kept as filed (~2b/N03 disputed). |

## Beyond the filed text

- None. No statement, source or supplier was added. The two Needs lines gained only ids of this roadmap that their sections already name.

## Doubts about the filed text

- Filed §12, difference (6), places the free operations "in" Definition 3.56. In OAI26RHE, Definition 3.56 is the tap profile, and the free operations are the numbered list after it on p. 177. This is a plain locator slip and is corrected as above.
