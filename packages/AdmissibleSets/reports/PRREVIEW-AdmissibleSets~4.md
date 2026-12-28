# Review of AdmissibleSets (pull request #6756 at 84ead1c)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the three small corrections and the format note of the previous review, and the 126 changed lines introduce no false statement, no missing hypothesis and no supply defect. Condensation is now stated in `Suggested.lean` with Lévy `Σ₁`-elementarity, the README's §2.4 names the same class, and the file elaborates with 42 `sorry` warnings and nothing else. There is one small correction (an index in the new witness bound of §2.4 that a rank count does not bear out; the bound the route needs is unaffected) and one format note, neither blocking. The two points left for the human reviewers are unchanged: the host of Jensen's manuscript, and Barwise's book, which could not be read.

## C01 — In the limit case of the witness bound of §2.4, `W(γ) ∈ L_{γ+2}` is two or more levels too low for the witness as `Λ` is described

The route says `Λ(y, γ)` asserts a sequence `⟨L_ν : ν ≤ γ⟩`, and the limit case (line 424) concludes `W(γ) ∈ L_{γ+2}`. An implementer who formalises the induction with that index will find it fails. The sequence contains the pair `(γ, L_γ)`; with Kuratowski pairs `rank L_γ = γ`, `rank {γ, L_γ} = γ + 1`, the pair has rank `γ + 2` and the sequence rank `γ + 3`, while every element of `L_{γ+2}` has rank at most `γ + 1`. The sequence is in `L_{γ+4}`: `L_γ ∈ L_{γ+1}`, `{γ, L_γ} ∈ L_{γ+2}`, the pair in `L_{γ+3}`.

Nothing downstream depends on the value: the induction and the line after it use only `L_{max(γ, ω)+n}` for some finite `n`, and the successor case resumes from any finite `n`. The smallest change is "`W(γ) ∈ L_{γ+n}` for a fixed finite `n`", as the successor case already writes it with `k`.

## N01 — "The inclusion preserves formulas" in §2.4 reads as one direction

At line 398 the gloss of `≺_{Σ₁}` says the inclusion "preserves" the `∃`-prefixed `Δ₀` formulas. Read as truth in `X` implying truth in `L_α`, that is only `Δ₀`-elementarity, which the three-element `X` of the second Check has. The section it cites, TransitiveModelsAndAbsoluteness §1.2, defines the notion with `↔`, and so does the Lean statement, so the meaning is fixed; "preserves and reflects" would say it in the sentence itself.

## Previous findings

The previous review had no finding; its small corrections, format note and question are accounted for here.

- C01 (§2.4, `Σ` against Lévy `Σ₁`) — repaired: "`≺_{Σ₁}` is Lévy `Σ₁`-elementarity, TransitiveModelsAndAbsoluteness §1.2 … weaker than elementarity for the `Σ` formulas of §1.1 … all the route uses"; route and Checks rewritten to that class.
- C02 (condensation statable and absent) — repaired: `exists_equiv_constructible_of_sigmaOne_elementary` is stated; the docstring drops condensation from "Not stated" and says truncation is stated "for structures of `EpsLang A` (§6.1), not in the `set⁺` form of §1.6".
- C03 (three needs and dependency lines) — repaired: §6.3 needs "§§4.1–4.2, 4.5, 5.2–5.3, 6.1–6.2"; Layer 7 "Layers 0–1, 4 and §§2.1, 2.3, 3.3, 3.5"; Layer 5 adds "HigherRecursionTheory §§4.2, 9.1, 9.3 in §5.4".
- N01 (docstrings describing a stage of the work) — repaired: "definitions and target statements", "Not stated", "since this file cannot import HigherRecursionTheory".
- Question (Barwise §VII.3 or §III.7) — the README, the reference table and the docstring now cite §III.7; the section's text could not be read (below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 condensation, README | `X = {∅, {∅}, {{∅}}}`; `α = ω`; one-direction reading of "preserves" | `|L_2| = 2`, `|L_3| = 4`, `|X| = 3`; `∃ z, z = {∅, {∅}}` true in `L_ω`, false in `X`; `X` transitive, so `Δ₀`-elementary | true with `↔`, as the cited §1.2 defines it | N01 |
| §2.4 condensation, Lean | `X = ∅`; `X = L_α`; elaborated type against README | `n = 0`, `m = 1`, `x = x`: false in `∅`, true in `L_α`, so hypothesis fails; `β = α`, `e = id`; binders `hα`, `hω`, `hX`, `helem` all kept, `↔` on `φ.exs` | agrees with README | none |
| §2.4 route, steps 1–3 | formula class of each step | `∃ z, (z ∈ x ↔ z ∉ y)`: quantifier-free matrix; `∃ z, z = γ ∪ {γ}`: `Δ₀` matrix; `∃ y Λ`, `∃ γ ∃ y, Λ ∧ x ∈ y`: `∃` block over `Δ₀` | all Lévy `Σ₁` | none |
| §2.4 witness bound | `γ ≤ ω`; `γ = δ + 1`, `δ` limit and successor; `γ` limit; rank of `⟨L_ν : ν ≤ γ⟩` | `Sat(L_m)` infinite, in `L_{ω+1}`; finite sequences: in `L_δ` (limit), `L_{δ+3}` (successor); `max(ν, ω) + n < γ` for `γ ≥ ω·2`; rank `γ + 3` against `L_{γ+2}` | bound `max(γ, ω) + n` true; index `γ + 2` not | C01 |
| §2.4 third Check | `∅`, `{∅}` | `∀ z ∈ x, ⊥`; `∃ y ∈ x, (∀ z ∈ y, ⊥) ∧ ∀ y ∈ x, ∀ z ∈ y, ⊥`: `Δ₀`, unique solutions; witness in `X` is the set by `Δ₀`-elementarity | Check true | none |
| §1.6 core, smallness | `N : Type u`; `N` in a larger universe | core is a subtype of `N`, so `Small.{u}`; supplier §4.1 gives a `ZFSet.{u}` collapse only for `Small.{u}` | hypothesis needed and stated | none |
| §6.5 boundedness locator | `§III.7` in prose, table, docstring | three places agree; section text not read | consistent; unverified | none |

The rows for the untouched statements stand as in the previous review, of `63ad0fa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | TransitiveModelsAndAbsoluteness §4.1 | yes, main | yes | `collapse r` for a well-founded set-like `r`; membership law, uniqueness, injectivity when extensional, transitive-set range when `X` is `Small.{u}` (which gives set-like) |
| §2.4 | TransitiveModelsAndAbsoluteness §1.2 | yes, main | yes | `Σ_n`-elementary map defined with `↔`; `Σ₁` of its §1.1 is an `∃` block over `Δ₀` |
| §5.4 (Layer 5 Dependencies) | HigherRecursionTheory §§4.2, 9.1, 9.3 | yes, main | yes | as in the previous review; the roadmap is now on main |
| §6.5 | InfinitaryModelExistence §2.3 | yes, main | yes | countable `A`-elementary substructure for a countable fragment, countable `X` and countably many function symbols: the downward Löwenheim–Skolem form the route uses |
| reference table, §3.1 | HigherRecursionTheory §§1.2–1.3, 2.4 | yes, main | yes | headings `Σ¹₁`, `Π¹₁` and `Δ¹₁`; halting trees and Kleene normal form; `ω₁ᶜᵏ` |

- Previous points checked: 5 (three small corrections, one format note, one question); all repaired or adopted.
- Source locators checked against the text: 0 new; the one changed locator (Barwise §III.7) could not be read.
- Library declarations opened at the pin: `BoundedFormula.exs` (Mathlib `ModelTheory/Syntax.lean`); the file's own `constructible`, `IsDeltaZero` uses.
- Cross-roadmap citations resolved: 5 rows above, 3 roadmaps, all on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 167 roadmaps, 1132 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` gives 42 `declaration uses sorry` warnings and nothing else; no `set_option`; nothing changed outside the folder.
- One-tactic probe of the new theorem with `rfl`, `trivial`, `simp`, `simp_all`, `infer_instance` and an `exact` with `le_rfl`: none closes. Its elaborated type was compared with §2.4: no binder lost.
- The description against the head: 42 admitted targets, condensation absent from its "Not stated in Lean" list, Lévy `Σ₁`-elementarity and the witness bound `L_{max(γ, ω)+ω}`, §III.7 "chosen from the section titles", both suppliers on main. All agree. `metadata.toml` has `core = true`, right for a roadmap in logic.

Overlap check: read HigherRecursionTheory, TransitiveModelsAndAbsoluteness, InfinitaryLogic (main), ConstructibleUniverse, FineStructureOfL (open). `Σ_n`-elementary maps: owner TransitiveModelsAndAbsoluteness, now cited by §2.4 and listed in the supplier contracts. Condensation: owner AdmissibleSets, as before. Nothing else shared by the changed passages.

Filed text: none found.

Source independence: changed passages only; 3 passages compared (the rewritten route of §2.4, the smallness clause of §1.6, the docstring of the condensation theorem) with 1 source (Jensen, Chapter 1); none shared; the route of §2.4 is the roadmap's own. Largest share Jensen, 29 of about 60 locators, and contents independent, as in the previous review; no layer added, removed or reordered. Barwise's text and table of contents, Devlin and Marks's notes could not be read.

Research link: Layers 4–6 are Barwise's completeness and compactness theorems and Jensen's solid-model lemma (Jensen 2012, Chapter 2), giving Sacks's theorem (Sacks 1976). Layer 7 is Nadel's bound (Nadel 1974), as stated by Marker (2013) and Montalbán (2025). Rests on the README's sources and the three texts read.

Scope: mainstream mathematics — mathematical logic. Headlines are in Barwise, Admissible Sets and Structures (Springer 1975) and Nadel, Ann. Math. Logic 7 (1974), both read in Marker's bibliography; Jensen's manuscript carries a World Scientific book head; Sacks, Adv. Math. 20 (1976), from the README alone. No cited author is the pull request's author.

## Not verifiable

- Barwise, *Admissible Sets and Structures*, §III.7, now cited for admissible boundedness in §6.5, and the README's remark that §VII.3 treats arbitrary fragments: the book resolves only to a paywalled page. The description says the section was chosen from the section titles.
- Devlin, *Constructibility*, Chapter II, §5, for the form of condensation in §2.4: not open; the description says it was not checked either.
- The items of the previous review (Barwise's other sections, Marks's notes, Nadel 1974, Sacks 1976, Jensen's published chapter) stand.

## Source issues

- none

## For the human reviewers

- **Licence.** Jensen's manuscript, the source of 29 locators, is hosted under another person's account at the University of Bonn (the URL in the README's References). Whether that page is a legal place is yours to decide.
- **Not tested.** Barwise's book, the second most cited source (19 section locators, §III.7 among them), could not be read: its sections and its table of contents were not compared with the roadmap.
