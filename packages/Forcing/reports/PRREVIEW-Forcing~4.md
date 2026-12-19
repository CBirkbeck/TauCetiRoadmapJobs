# Review of Forcing (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7bd4391`. The change rewrites one paragraph of Scope and ownership. I checked it against the TransitiveModelsAndAbsoluteness README at this head, the pinned Tau Ceti, and the README at the merge base, and found nothing blocking. The previous round's finding is repaired: the Δ₀ fragment and Δ₀ absoluteness for transitive sets now stay with this roadmap, which TransitiveModelsAndAbsoluteness also says. There are three small corrections and one format note, none blocking: the theorem the paragraph keeps here is stated by no item, TransitiveModelsAndAbsoluteness still points at the wrong item, and two remarks concern untouched text. Nothing is left for a human to decide.

## C01 — Δ₀ absoluteness between a transitive set and the universe "remains here", but no item of the layers states it

The new paragraph gives an item for everything else it keeps: Layer 4 item 1, Layer 3 item 3 and Layer 4 item 5. For "the absoluteness of Δ₀ formulas between a transitive set and the universe of sets" (Scope and ownership, lines 607–608) it gives none, and none exists.

- Layer 3 item 3 (lines 198–204) defines the fragment, but states Δ₀ absoluteness only for canonical names in the Boolean-valued universe.
- Layer 4 item 2 (line 241) and Layer 5 item 1 (line 281) prove absoluteness only of particular assertions, "the elementary order assertions used by genericity" and "the basic absoluteness lemmas needed by the name constructions". Their Dependencies lines (230–231, 278) also exclude Layer 3, where the fragment is defined.

A reader of TransitiveModelsAndAbsoluteness, which builds on this theorem, therefore cannot find where this roadmap states it. The pinned Tau Ceti has it as `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp` (`TauCeti/ModelTheory/SetTheory/ZFSet.lean`), with `IsTransitive` as its only hypothesis on the set. Either of two repairs would do:

- add the statement to one item and cite that item in the sentence. Layer 4 item 1, beside the inherited structure it concerns, is where TransitiveModelsAndAbsoluteness already looks. Layer 4's Dependencies would then name the Δ₀ fragment of Layer 3 item 3, which is syntax only. An `*In Tau Ceti:*` line would name the declaration.
- name the declaration in the sentence itself.

## C02 — TransitiveModelsAndAbsoluteness still places bounded formulas in Forcing Layer 4 item 1, which the new paragraph contradicts

This change places the Δ₀ fragment in Layer 3 item 3. The scope of TransitiveModelsAndAbsoluteness (its README, lines 858–860) still says that "bounded formulas and their absoluteness for transitive sets belong to Forcing, Layer 4, item 1". Layer 4 item 1 (lines 233–237) states the structure, the ten axiom sentences and the coding, and no bounded formula. The two READMEs now agree on the owner but not on the item.

The text is in the TransitiveModelsAndAbsoluteness folder, which this pull request also changes, so the repair can go in the same pull request. It would read "Forcing, Layer 3, item 3" for bounded formulas, plus whichever item C01 settles on for their absoluteness.

## C03 — Untouched text: Layer 3 item 3 and Layer 4 item 1 (lines 198–204 and 233–237) name no Tau Ceti declaration, although the pin realises parts of them

This repeats the previous round's small correction. The new paragraph now cites both items as what TransitiveModelsAndAbsoluteness builds on, yet a reader still finds statements and no declarations. At the pin:

- Layer 4 item 1: `FirstOrder.Language.set`, the sentences `set.extensionality` … `set.replacement` with `FirstOrder.Language.Theory.zfc`, and `ZFSet.instStructureCoe`.
- Layer 3 item 3: `FirstOrder.Language.BoundedFormula.IsDeltaZero` with its closure rules, and `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero`.

An `*In Tau Ceti:*` line after each statement would record them.

## N01 — Untouched text: each layer gives its targets as numbered list items, not `### k.n` subsections

The tools that count and sample targets find none, and no item has a linkable id. This repeats the note of the previous two rounds.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, lines 601–610 | TransitiveModelsAndAbsoluteness §1.1 (`Σ_n`, `Π_n`) | yes | yes; `Σ₀ = Π₀ = IsDeltaZero` | built on this roadmap's fragment |
| same | TransitiveModelsAndAbsoluteness §0.1 (bounded formulas, transitive classes) | yes | yes; its Needs cite `realize_val_comp` for sets | class case extends the set case kept here |
| same | TransitiveModelsAndAbsoluteness §1.3 (standard absolute notions) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §1.4 (absoluteness of recursion) | yes | yes; ∈-recursion in transitive ZF classes | Layer 4 item 5 stays here, a different statement |
| same | TransitiveModelsAndAbsoluteness §§2.2, 2.3 (`V_λ`, `H_κ`) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §2.4 (inner models) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §3.1 (reflection) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §4.1 (collapse of a set-like well-founded relation) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §§5.1–5.3 (embeddings, critical points) | yes | yes | |
| TransitiveModelsAndAbsoluteness scope, lines 858–860 | Forcing Layer 4 item 1 (bounded formulas and their absoluteness) | yes | structure and sentences yes; Δ₀ fragment no (Layer 3 item 3) | C02 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Δ₀ fragment is Layer 3 item 3's | Tau Ceti `IsDeltaZero` constructors; `∃ y ∈ x, y = y`; `∃ y, x ∈ y` | constructors ⊥, atomic, imp, allMem; first is `exMem` (Δ₀); second uses unbounded `ex` (not Δ₀) | matches item 3's definition | none |
| Δ₀ absoluteness, transitive set vs universe, kept here | `M = 2 = {0, 1}`, `x = 1` | `∃ y ∈ x, y = y`: `M` true (`y = 0`), `ZFSet` true; `∃ y, x ∈ y`: `M` false (`1 ∉ 0, 1`), `ZFSet` true (`y = 2`) | Δ₀ absolute, Σ₁ not; no item states it | C01 |
| Same, transitivity needed | `M = {{∅}}`, `x = {∅}`, `∃ y ∈ x, y = y` | `M` false (`∅ ∉ M`), `ZFSet` true | `realize_val_comp` assumes `M.IsTransitive`, rightly | none |
| Bounded formulas for transitive classes → TransitiveModelsAndAbsoluteness §0.1 | class of ordinals, `x = 2`, `∃ y ∈ x, ∃ z ∈ y, z = z` | class: true (`y = 1`, `z = 0`); `ZFSet`: true | class case consistent with the set case kept here | none |
| Lévy hierarchy → §1.1 | `∃ y, 2 ∈ y` in `3 = {0, 1, 2}` and in `ZFSet` | false in `3`; true in `ZFSet` (`y = 3`) | Σ₁ not downward absolute; level 0 is this roadmap's Δ₀ | none |
| Standard absolute notions → §1.3 | countable transitive `C ∋ ω`, `y = P(ω) ∩ C ∈ C` | `C ⊨ y = P(ω)`; `y` countable, `P(ω)` of size `2^ℵ₀` | power set not absolute; §1.3 omits it | none |
| Absoluteness of recursion → §1.4; internal recursion of Layer 4 item 5 stays | rank in `M = V_κ`, `κ` inaccessible; atomic forcing `p ⊩ σ ∈ τ` | rank in `M` = true rank; atomic forcing recurses on the pair `(σ, τ)`, coded inside `M` | §1.4 is one-variable ∈-recursion between classes; two statements, no upward need | none |
| "absoluteness lemmas that Layers 3, 4, 5 and 8 state" | grep of every layer for absoluteness | L3 item 3 (l. 200), L4 item 2 (l. 241), L5 item 1 (l. 281), L8 random item 3 (ll. 512–513); Layers 0–2, 6, 7, 9: none | the list is exact | none |
| ZFC sentences of Layer 4 item 1, kept here | Tau Ceti `ZFC.lean` sentence definitions | 10: extensionality, emptySet, pairing, union, powerSet, infinity, foundation, choice, separation, replacement | matches the item's ten | none |
| Pointer from TransitiveModelsAndAbsoluteness to Layer 4 item 1 | Layer 4 item 1 (ll. 233–237) vs Layer 3 item 3 (ll. 198–204) | item 1: 0 mentions of Δ₀; item 3: fragment and closure rules | names the wrong item | C02 |

- Previous round's R01 (P2: the paragraph gave absoluteness to a roadmap that hands bounded formulas back): repaired. The head keeps "the Δ₀ fragment of Layer 3 item 3, and … the absoluteness of Δ₀ formulas between a transitive set and the universe of sets; these remain here". What is left is C01 and C02. The previous C01 and N01 concern untouched text and are not repaired (C03, N01 here). Its question, whether TransitiveModelsAndAbsoluteness §1.4 is what Layer 4 item 5 builds, is answered by the new text: the internal recursion stays here.
- Record: the README at the merge base and at this head both have 10 layers. None is removed or retitled, and no item is removed. The diff is 9 insertions and 5 deletions in one paragraph, with no heading and no Lean declaration changed.
- Source locators checked against the text: 0. The change cites no source, the README flags no locator as unverified, and the seeded sample is empty because targets are list items.
- Library declarations opened at the pin:
  - `IsDeltaZero` and `IsDeltaZero.realize_embedding` (`TauCeti/ModelTheory/SetTheory/DeltaZero.lean`), whose module docstring credits `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero`;
  - `IsDeltaZero.realize_val_comp` and `IsDeltaZero.formula_realize_val_comp` (`ZFSet.lean`);
  - the ten sentences and `Theory.zf`, `Theory.zfc` (`ZFC.lean`);
  - `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero` (`TauCeti/SetTheory/Forcing/BName/DeltaZero.lean`).
- Cross-roadmap citations resolved: 10 (table above). No other roadmap cites a Forcing item by number except the TransitiveModelsAndAbsoluteness line of C02.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7`. The change adds no supplier and no dependency line.
- Elaboration of `TauCetiRoadmap/Forcing/Suggested.lean` (unchanged since the merge base): 20 `sorry` warnings and nothing else, with no `set_option`. `metadata.toml` has `math.LO` with `core = true`, which is correct for logic.
- Pull request text: the Forcing bullet and the table row agree with the head. No sentence of the description is contradicted for this folder.

Overlap check: I read AdmissibleSets, ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma and BooleanAlgebrasAndStoneDuality (open), and TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers and InfinitaryLogic (main). AdmissibleSets credits bounded formulas and their absoluteness to Tau Ceti (`realize_val_comp`), and its own Δ₀ formulas are for the language with a predicate. ConstructibleUniverse and FineStructureOfL build the Lévy classes on TransitiveModelsAndAbsoluteness §1.1, which is consistent with the new split. BooleanAlgebrasAndStoneDuality and InfinitaryLogic cite only Layer 2, which is untouched. Nothing else is shared; the Δ₀ fragment has one owner, Forcing.

Downstream use: not run (review of the change; no headline statement changed).

Source independence: changed passages only; 1 passage compared (the rewritten scope paragraph), which cites no source and lists standard topic names only; largest share Karagila, 21 of about 43 locators (References unchanged since the merge base); no layer added, removed or reordered, so the contents were not compared again.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Not verifiable

- No source locator was sampled: the seeded sample is empty because the layers give their targets as list items.

Automatic checks set aside as false positives: the leads that the valuation of poset names, the valuation of Boolean names and the relabelling lemma lost their preorder binder (their types use no order, by design), and the lead that the material truth lemma named in Scope and ownership is found nowhere (the README attributes it to the external repository it names, not to the pinned libraries).

## Source issues

- none

## For the human reviewers

- none
