# Review of Forcing (pull request #7280 at 10d2611)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 115 lines changed since `dea87c1` found nothing blocking. The change puts a numbered heading (`### 0.1` … `### 9.5`, 62 in all) over each existing list item and names the Tau Ceti declaration for Δ₀ absoluteness in Scope and ownership; no statement, hypothesis or Lean declaration changes. The 62 titles describe their items, the declaration exists at the pin under the name given, and the locators behind six sampled sections agree with their sources. There are two small corrections (the pull request's description does not mention the new sections; two items still name no Tau Ceti declaration) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description does not say that this pull request divides every layer of Forcing into numbered sections

The description speaks of Forcing twice: the table row ("1 blocking, 1 small") and the bullet "the scope paragraph gave all of absoluteness to `TransitiveModelsAndAbsoluteness`, which assigns the Δ₀ fragment back to this roadmap". Both are true of the head. But most of the folder's change (114 of the 122 added lines against `main`) is something else: each of the ten layers now carries `### k.n` headings over its list items, 62 in all, from `### 0.1 Compatibility, density, predensity, and dense-open sets` to `### 9.5 Two-step preservation of ccc`. A reader of the description expects one rewritten paragraph and finds a README with 62 new section ids, and a fingerprint record that classes nine of the units (0.6, 1.5, 2.5, 3.6, 4.7, 5.6, 6.6, 7.6, 9.5) as strengthened.

A sentence such as the following would cover it: "In `Forcing`, each numbered item of a layer now stands under a titled heading `k.n` (62 headings; in Layer 8 the Cohen, collapse and random items are 8.1–8.4, 8.5–8.6 and 8.7–8.10); no sentence of a layer changes. The last section of each of Layers 0–7 and 9 now also holds the layer's closing Checks, and is recorded as strengthened for that reason."

## C02 — Items 3.3 and 4.1 still name no Tau Ceti declaration, although the pin realises parts of them

Carried from the previous review (its C03), in text this change did not touch apart from the two new headings. The scope paragraph now names `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`, but a reader who follows its pointers to "Layer 4 item 1" and "Layer 3 item 3" (now 4.1 and 3.3, lines 273–278 and 231–238) still finds statements with no declarations. At the pin:

- 4.1: `FirstOrder.Language.set`, the ten sentences with `FirstOrder.Language.Theory.zfc`, and `ZFSet.instStructureCoe` (`TauCeti/ModelTheory/SetTheory/ZFC.lean`, `ZFSet.lean`).
- 3.3: `FirstOrder.Language.BoundedFormula.IsDeltaZero` (`TauCeti/ModelTheory/SetTheory/DeltaZero.lean`) and `TauCeti.Forcing.BName.truth_eq_ite_of_isDeltaZero` (`TauCeti/SetTheory/Forcing/BName/DeltaZero.lean`).

An `*In Tau Ceti:*` line after each statement would record them.

## N01 — None of the 62 new sections has a `*Needs:*` line

Each layer keeps one `**Dependencies:**` line, so the sections can now be cited but are still scheduled as a block: 8.5 (collapse to ℕ), which needs Layers 1 and 4–5, waits behind the same line as 8.10 (the random real), which needs Layers 2–7 and VonNeumannAlgebras. A `*Needs:*` line per section, or one "needs nothing beyond the layer's Dependencies", would let them be scheduled apart.

## N02 — The closing paragraphs of a layer now read as part of its last section

The layer-wide `**Checks.**` paragraphs, and the closing remarks of Layers 3, 5 and 8, follow the last `### k.n` heading with no heading of their own, so the Checks of all of Layer 0 belong to 0.6, and so on. In Layer 8 the group headings `### Cohen forcing`, `### Collapse forcing` and `### Measure algebra and random forcing` stand at the level of the sections they group and hold no text. A heading such as `### Checks` before each closing paragraph would separate them, if the author wishes.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 (previous) — repaired: "the absoluteness of Δ₀ formulas between a transitive set and the universe of sets, which Tau Ceti proves as `FirstOrder.Language.BoundedFormula.IsDeltaZero.realize_val_comp`; these remain here".
- C02 (previous) — not repaired: deferred (D01). TransitiveModelsAndAbsoluteness still reads "belong to Forcing, Layer 4, item 1".
- C03 (previous) — not repaired: items 3.3 and 4.1 carry no `*In Tau Ceti:*` line; written again as C02.
- N01 (previous) — repaired: every layer item now stands under a heading `### k.n <title>`.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.7 (new heading; text unchanged) | VonNeumannAlgebras Layer 2 | yes, on `main`: the paragraph after V2.RectangularL2, "For finite measures develop the measure algebra" | yes: measurable sets modulo null sets with metric `μ(A △ B)` | the only cross-roadmap citation under a new heading |
| Scope and ownership (changed sentence) | TransitiveModelsAndAbsoluteness (which builds on 4.1 and 3.3) | yes | yes, as in the previous review | its own pointer to "Layer 4, item 1" is D01 |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Scope: Δ₀ absoluteness is `IsDeltaZero.realize_val_comp` | `M = {0, 1}`, `x = 1`: `∃ y ∈ x, y = y`; `∃ y, x ∈ y`. `M = {{∅}}`, `x = {∅}` | Δ₀: true in `M`, true in `V`. Unbounded: false in `M`, true in `V` (`y = 2`). Non-transitive `M`: false in `M`, true in `V` | declaration assumes `M.IsTransitive` and `φ.IsDeltaZero`, in namespace `FirstOrder.Language.BoundedFormula`; name exact | none |
| 2.1 title "regular elements of a frame" | lower sets of the one-point order; of empty `P` | frame `{∅, {*}}`: 2 regular elements; frame `{∅}`: 1 | agrees with the Layer 2 Checks (two-element, one-element algebra) | none |
| 7.4 converse needs separativity | `ℕ`, larger stronger, tails `Dₙ = {m ≥ n}` | each `Dₙ` dense open; `⋂ Dₙ = ∅`; all conditions compatible, separative quotient has 1 point, no new sets | converse fails without separativity; Eskew 2.7 assumes it | none |
| 9.1 separate vs mutual genericity | atomless `P`, `G × G` | `{(p, q) | p ⊥ q}` dense in `P × P`; `G × G` misses it (members of `G` compatible) | Layer 9 Check true; Karagila Cor. 5.4 | none |
| 8.5 title "Collapsing an ordinal to ℕ" | `Fn(ℕ, λ)`, `p` finite, `α < λ` | pick `n ∉ dom p`; `p ∪ {(n, α)} ≤ p` has `α` in its range | range requirements dense; generic union maps `ℕ` onto `λ` | none |
| 0.4 title "transport of filters" | atoms of the power set of `{0, 1}` included in it; filter `{⊤}` | preimage of `{⊤}` is `∅` | Layer 0 Check ("empty preimage") true; reverse transport needs the range condition | none |

The rows of the previous review for untouched statements stand as in that review, of `dea87c1`.

- The 62 new titles were each read against the item below them; none misdescribes its item, and item `n` of Layer `k` is section `k.n` in Layers 0–7 and 9 (in Layer 8, Cohen 1–4 are 8.1–8.4, collapse 1–2 are 8.5–8.6, random 1–4 are 8.7–8.10). The in-text references "Layer 4 item 1", "Layer 3 item 3", "Layer 2 item 3", "Layer 0 item 4", "item 3" still resolve, since the list numbers stay.
- Source locators checked against the text: 14, for the six sampled sections that have one. 5.4 and 5.5: Karagila Theorems 2.20, 2.22 with its Power Set and Replacement paragraphs (Karagila lines 373, 396, 414–422). 7.4: Karagila Definition 4.14, Theorem 4.16, Corollary 4.17 (lines 898–923) and Eskew Lemma 2.7 (Eskew lines 577–587, separativity used as the README says). 9.1: Karagila Theorem 5.3, Corollary 5.4, Definition 5.5, Theorem 5.6 (lines 1051–1065). 6.6: Hamkins–Seabold §8, Theorems 40, 41 (HamkinsSeabold lines 926–962). 8.9: Fremlin 562A–C (Fremlin56 lines 677–777). The other nine sampled sections (0.4, 2.1, 2.5, 3.3, 4.1, 7.6, 8.4, 8.5, 8.6) carry no locator in the README; 7.6 and the adapters are declared derived targets in References.
- Library declarations opened at the pin: `IsDeltaZero.realize_val_comp` and `ZFSet.instStructureCoe` (`TauCeti/ModelTheory/SetTheory/ZFSet.lean`), `IsDeltaZero` (`TauCeti/ModelTheory/SetTheory/DeltaZero.lean`), `truth_eq_ite_of_isDeltaZero` (`TauCeti/SetTheory/Forcing/BName/DeltaZero.lean`).
- Record: against the merge base the head removes no layer, item or heading; 62 headings added, 0 Lean declarations changed. Nothing outside the pull request's own roadmap folders and its fingerprint record is changed.
- Fingerprints: 62 transitions in this folder. The 53 called editorial (the ten layers and 43 sections) were compared with `main`: each gains a heading only, no sentence changes, and each id keeps its item. The 9 called strengthened are the last sections of Layers 0–7 and 9, which now hold the layer's Checks; not a pure rewording, so the kind is defensible.
- Dependency check: `depcheck: 64 roadmaps, 228 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`, with 62 non-blocking lines for sections without a needs line (N01).
- Elaboration of `TauCetiRoadmap/Forcing/Suggested.lean` (unchanged): 20 `sorry` warnings and nothing else. `metadata.toml`: `math.LO`, `core = true`.
- Pull request text: title and description read against the head; the Forcing row and bullet hold; the sectioning is unstated (C01). The sentence "No section id and no `*Needs:*` id is renumbered" holds for this folder.

Overlap check: read AdmissibleSets, ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma and BooleanAlgebrasAndStoneDuality (open), and TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers and InfinitaryLogic (main), as the previous review did; the change adds no object. The Δ₀ fragment and its absoluteness for transitive sets: owner Forcing. Nothing else shared; no open pull request changes this folder or cites an id it drops.

Source independence: changed passages only; 63 passages compared (62 headings and the scope sentence) with 4 sources (Karagila, Eskew, Hamkins–Seabold, Fremlin Chapter 56), none shared: the titles are standard topic names of at most ten words; largest share Karagila, 21 of about 43 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no target or source (its 62 headings title existing items). Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Not verifiable

- Fremlin Volume 3 (321–322) and Volume 5 Chapter 55 (551, 552A), Kunen, Jech and Bell were not opened: no sampled section's locator falls in them except through 8.9, checked in Chapter 56.

## Source issues

- **Gap** in Karagila at Theorem 4.16, printed page 22: the source says a forcing is κ-distributive exactly when it adds no short sequences of ground elements, with no hypothesis on the order; it should be assume separativity for the converse (the remark after Definition 1.2 only calls it a common assumption); affects a stated result.

## For the human reviewers

- none
