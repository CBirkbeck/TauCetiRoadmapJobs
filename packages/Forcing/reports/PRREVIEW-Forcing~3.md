# Review of Forcing (pull request #7225 at c77810d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 7 changed lines since `f50dae0`. These are one new paragraph in Scope and ownership, checked against the TransitiveModelsAndAbsoluteness README it points to, against the pinned Tau Ceti and against the README at the merge base. One finding: the paragraph gives "absoluteness" to TransitiveModelsAndAbsoluteness, and that roadmap gives bounded formulas and their absoluteness for transitive sets back to Layer 4 item 1, which does not state them. Read together, the two READMEs leave the Δ₀ fragment that Layers 3–5 use with no owner. There is also one small correction and one format note, both on untouched text, and nothing is left for a human to decide.

## R01 (P2) — The new paragraph gives absoluteness to TransitiveModelsAndAbsoluteness, which gives bounded formulas and their absoluteness for transitive sets back to Layer 4 item 1, an item that does not state them

Layers 3–5 use the Δ₀ fragment and the absoluteness of Δ₀ formulas between a transitive set and the universe. Layer 3 item 3 uses them for canonical names, Layer 4 item 2 for the order assertions of genericity, and Layer 5 item 1 for the equal ordinals and the basic absoluteness lemmas. Forcing is on `main` and cannot take them from a roadmap that itself builds on Layer 4 item 1. As the two texts stand, each points at the other for them.

The paragraph (Scope and ownership, lines 601–606) gives TransitiveModelsAndAbsoluteness "the Lévy hierarchy and absoluteness". It keeps here only "the language of set theory, the ZFC sentences and the inherited structure of Layer 4 item 1". The scope of TransitiveModelsAndAbsoluteness (its README, lines 859–861) says that "bounded formulas and their absoluteness for transitive sets belong to Forcing, Layer 4, item 1". But Layer 4 item 1 (lines 233–237) states the structure, the ten axiom sentences and the coding, and no bounded formula. The Δ₀ fragment and its closure rules are in Layer 3 item 3 (lines 198–204). The pinned Tau Ceti implements them as this roadmap's work, and its `TauCeti/ModelTheory/SetTheory/DeltaZero.lean` docstring credits the Forcing name `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero`:

- `FirstOrder.Language.BoundedFormula.IsDeltaZero` with its closure rules (`TauCeti/ModelTheory/SetTheory/DeltaZero.lean`);
- `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`, absoluteness for a transitive set (`TauCeti/ModelTheory/SetTheory/ZFSet.lean`);
- `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero` (`TauCeti/SetTheory/Forcing/BName/DeltaZero.lean`).

The smallest repair is to name them among what stays here. For instance, the last sentence could read: "That roadmap builds on the language of set theory, the ZFC sentences and the inherited structure of Layer 4 item 1, and on the Δ₀ fragment of Layer 3 item 3 with the absoluteness of Δ₀ formulas between a transitive set and the universe that Layers 4 and 5 use; these remain here." The first sentence could then say "the Lévy hierarchy above Δ₀ and the absoluteness of further notions and of recursion". The matching pointer in TransitiveModelsAndAbsoluteness (Layer 3 item 3, not Layer 4 item 1, for bounded formulas) belongs to that folder's review.

## C01 — Untouched text: Layer 3 item 3 and Layer 4 item 1 (README lines 198–204 and 233–237) name no Tau Ceti declaration, although the pin implements parts of them

A reader looking for the owner of the language, the ZFC sentences and the Δ₀ fragment finds statements but no declarations. The new paragraph and the pointer from TransitiveModelsAndAbsoluteness both rely on these items. At the pin:

- for Layer 4 item 1: `FirstOrder.Language.set` (`TauCeti/ModelTheory/SetTheory.lean`), the sentences `set.extensionality` … `set.replacement` with `FirstOrder.Language.Theory.zfc` (`TauCeti/ModelTheory/SetTheory/ZFC.lean`), and `ZFSet.instStructureCoe`;
- for Layer 3 item 3: `FirstOrder.Language.BoundedFormula.IsDeltaZero` with its closure rules, and `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero`.

An `*In Tau Ceti:*` line after each item's statement would record them. The pin also has `TauCeti/SetTheory/Forcing/ChainCondition.lean`, `Distributive.lean` and `Homogeneous.lean`, which were not compared with their items here.

## N01 — Untouched text: each layer gives its targets as numbered list items, not `### k.n` subsections

The tools that count and sample targets find none, and an item has no linkable id. This repeats the one note of the previous round.

## Questions for the author

- Layer 4 item 5 builds "the internal recursion/coding needed for names and atomic forcing". The minimality theorem of Layer 5 item 1 computes valuations inside another transitive ZFC model. TransitiveModelsAndAbsoluteness §1.4 states recursion, and its absoluteness, in transitive models of ZF in general. Is §1.4 meant to be what these items build? If so, it would stay here, since Forcing comes first, and §1.4 would cite it. I did not compare the two statements clause by clause.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, lines 601–606 | TransitiveModelsAndAbsoluteness §1.1 (Lévy hierarchy) | yes | yes; `Σ₀ = Π₀ = Δ₀` is Tau Ceti's `IsDeltaZero` | Δ₀ base stays with Forcing (R01) |
| same | TransitiveModelsAndAbsoluteness §§0.1, 1.3, 1.4 (absoluteness) | yes | §0.1 states Δ₀ absoluteness for classes, but its scope hands the set case back to Forcing | R01 |
| same | TransitiveModelsAndAbsoluteness §§2.2, 2.3 (axioms in `V_λ`, `H_κ`) | yes | yes | Forcing uses neither |
| same | TransitiveModelsAndAbsoluteness §2.4 (inner models) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §3.1 (reflection) | yes | yes | |
| same | TransitiveModelsAndAbsoluteness §4.1 (collapse of a set-like well-founded relation) | yes | yes, at every universe | AdmissibleSets §1.6 (open) states the `u = 0` extensional case |
| same | TransitiveModelsAndAbsoluteness §§5.1–5.4 (embeddings, critical points) | yes | yes | |
| TransitiveModelsAndAbsoluteness scope, lines 859–861 | Forcing Layer 4 item 1 | yes | language, sentences, structure yes; bounded formulas no (Layer 3 item 3) | R01 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| New paragraph: absoluteness belongs to TransitiveModelsAndAbsoluteness; Layer 5 item 1 needs it | `M = 2 = {0, 1}`; Δ₀ `∃ y ∈ x, y = y` and Σ₁ `∃ y, x ∈ y` at `x = 1` | Δ₀: true in `M` (`y = 0`), true in `ZFSet`. Σ₁: false in `M` (`1 ∉ 0`, `1 ∉ 1`), true in `ZFSet` (`y = 2`) | Layers 3–5 need Δ₀ absoluteness for transitive sets; the paragraph gives it to a later roadmap | R01 |
| Pointer from TransitiveModelsAndAbsoluteness to Layer 4 item 1 | Layer 4 item 1 (lines 233–237) against Layer 3 item 3 (lines 198–204) | item 1: structure, 10 sentences, coding; Δ₀ fragment and closure rules only in Layer 3 item 3 | pointer names the wrong item | R01 |
| Layer 4 item 1, inherited structure (cited as what remains) | `ZFSet.instStructureCoe` on `M = 2` | `mem(0, 1)` true; `mem(1, 0)`, `mem(1, 1)` false: the membership of `ZFSet` | agrees with the item | none |
| Layer 4 item 1, ZFC sentences | Tau Ceti `set.*` sentences, `Theory.zfc` | 10 sentences (Ext, Empty, Pair, Union, Power, Inf, Sep, Repl, Found, Choice); `φ ∈ zfc ↔ φ = choice ∨ φ ∈ zf` | matches the item's list of ten | none |
| Paragraph: the collapse belongs to TransitiveModelsAndAbsoluteness | §4.1 on `(ℕ, <)`; empty relation on `ℕ` | `(ℕ, <) ↦ ω`; empty relation: every `n ↦ ∅`, not injective, not extensional | consistent with §4.1; Forcing states no Mostowski collapse | none |
| Paragraph: elementary embeddings with critical points | identity of a transitive class against §5.2 | identity moves no `x`; §5.2 requires `j x ≠ x` for some `x` | consistent; Forcing uses none | none |
| Lévy hierarchy, cited | §1.1 Check: `∃ y, 2 ∈ y` in `3` and in `ZFSet` | in `3 = {0, 1, 2}` false; in `ZFSet` true (`y = 3`) | Σ₁ not absolute; base level is Forcing's Δ₀ | R01 |
| Δ₀ absoluteness for classes, cited | class `{{∅}}`, `x = {∅}`, `∃ y ∈ x, y = y` | false in the class (`∅` not in it), true in `ZFSet` | transitivity needed, as `realize_val_comp` assumes `M.IsTransitive` | none |

- Record: the README at the merge base and at this head have the same 10 layers, none removed or retitled; the diff is 7 inserted lines, with 0 headings and 0 Lean declarations changed.
- Source locators checked against the text: 0. The change cites no source, the README marks no locator as unverified, and the seeded sample is empty because the layers give their targets as list items.
- Library declarations opened at the pin: `IsDeltaZero`, `IsDeltaZero.realize_embedding` (`TauCeti/ModelTheory/SetTheory/DeltaZero.lean`); `IsDeltaZero.realize_val_comp`, `IsDeltaZero.formula_realize_val_comp`, `ZFSet.instStructureCoe` (`TauCeti/ModelTheory/SetTheory/ZFSet.lean`); `Theory.zf`, `Theory.zfc` (`ZFC.lean`); `Language.set` (`TauCeti/ModelTheory/SetTheory.lean`); `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero`.
- Cross-roadmap citations resolved: 8 (table above). Main was searched for other owners of the collapse, the Lévy hierarchy and reflection: none (the hits in InfinitaryModelExistence and HanfNumbers are Ehrenfeucht–Mostowski models).
- Dependency check: `depcheck: 44 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The change adds no `Needs` line and no supplier.
- Elaboration of `TauCetiRoadmap/Forcing/Suggested.lean` (unchanged since the merge base): 20 `sorry` warnings and nothing else; no `set_option`.
- Pull request text: the description says that Forcing gains one scope paragraph and that Layer 4 item 1 keeps the language, the axioms and the inherited structure, which agrees with the head. #5417 also changes this folder and merges cleanly with this head.
- Previous round: no finding; its one format note is N01 above, on untouched text.

Overlap check: read AdmissibleSets, BooleanAlgebrasAndStoneDuality, HigherRecursionTheory (open), and InfinitaryLogic, CountableStructureSpaces, RandomGraphs (main). AdmissibleSets credits bounded formulas and their absoluteness to Tau Ceti and states the `u = 0` collapse that TransitiveModelsAndAbsoluteness §4.1 generalises; that ownership is between those two roadmaps, not Forcing. BooleanAlgebrasAndStoneDuality cites Layer 2, which the change does not touch. Nothing else is shared.

Downstream use: not run (review of the change; no headline statement changed).

Source independence: changed passages only; 1 passage compared (the new scope paragraph), which cites no source and lists only standard topic names; largest share Karagila, 21 of about 43 locators, unchanged; no layer added, removed or reordered, so the contents were not compared again.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Not verifiable

- Whether TransitiveModelsAndAbsoluteness §1.4 and the internal recursion of Layer 4 item 5 are the same statement (question above).
- No source locator was sampled: the seeded sample is empty.

Automatic checks set aside as false positives: the leads that `PName.val`, `BName.val` and `PName.val_relabel` lost the `Preorder` binder (their types are order-free by design, as the previous round found), and the lead that `MaterialGround.truth_lemma_maximal` is found nowhere (the README attributes it to the external repository it names).

## Source issues

- none

## For the human reviewers

- none
