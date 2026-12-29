# Review of AdmissibleSets (pull request #6756 at 64693e6)

**Verdict:** accepted

**Summary.** Accepted: the five changed lines repair the small correction and the format note of the previous review, both in §2.4, and introduce nothing false. The limit case of the witness bound now claims `W(γ) ∈ L_{γ+n}` for a fixed finite `n`, which a rank count bears out, and the gloss of `≺_{Σ₁}` now says "preserves and reflects", as the cited supplier section and the Lean statement do. There is no finding, no small correction and no format note. The two points left for the human reviewers are unchanged: the host of Jensen's manuscript, and Barwise's book, which could not be read.

## Previous findings

The previous review had no finding; its small correction and its format note are accounted for here.

- C01 (§2.4, limit case, `W(γ) ∈ L_{γ+2}` too low) — repaired: "they lie in `L_{γ+1}`, and `W(γ) ∈ L_{γ+n}` for a fixed finite `n`." The sentence after the induction uses `L_{max(γ, ω)+n}`, which for a limit `γ > ω` is the same `L_{γ+n}`.
- N01 (§2.4, "preserves" reads as one direction) — repaired: "the inclusion preserves and reflects formulas `∃ y₁ ⋯ ∃ yₖ ψ` with `ψ` in `Δ₀` and parameters from `X`."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 witness bound, limit case | `γ` a limit `≥ ω·2`; rank of `⟨L_ν : ν ≤ γ⟩`; the sequences below `γ` | `{γ, L_γ} ∈ L_{γ+2}`, pair `(γ, L_γ) ∈ L_{γ+3}`, sequence of rank `γ + 3`, in `L_{γ+4}`; `⟨L_ν : ν < γ⟩` and satisfaction relations in `L_{γ+1}`; finite tuple of these in `L_{γ+n}`, `n ≤ 8` | true; agrees with `L_{max(γ, ω)+n}` since `max(γ, ω) = γ` | none |
| §2.4 induction after the repair | successor above a limit; `α = ω·2`, `γ = ω + m` | `W(δ+1) ∈ L_{δ+n+k}` from `W(δ) ∈ L_{δ+n}`; `ω + n + mk < ω·2`; `γ + n < α` for limit `α > γ` | `L_{max(γ, ω)+n} ⊆ L_α` holds | none |
| §2.4 gloss of `≺_{Σ₁}` | `X = {∅, {∅}, {{∅}}}` in `L_ω`; `X = L_α` | `∃ z, z = {∅, {∅}}` true in `L_ω`, false in `X`: preserved upward (trivially), not reflected, so `X` is excluded; identity: both directions | "preserves and reflects" is the `↔` of the supplier's §1.2 and of the Lean hypothesis `helem` | none |
| §2.4 condensation, Lean (cited by the changed gloss) | hypothesis `helem` read against the new sentence | `φ.exs.Realize v ↔ φ.exs.Realize (v into L α)` for `φ.IsDeltaZero`, all `n`, `m`; binders `hα`, `hω`, `hX` present | README and Lean agree | none |

The rows for the untouched statements stand as in the previous review, of `84ead1c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 | TransitiveModelsAndAbsoluteness §1.2 | yes, main | yes | "`Σ_n`-elementary maps": defined by `φ.Realize (f ∘ v) ↔ φ.Realize v` for every `Σ_n` formula, so preservation and reflection, as the changed sentence now says |

- Previous points checked: 2 (one small correction, one format note); both repaired, neither repair introduces a new problem.
- Source locators checked against the text: 0; the change touches no locator.
- Library declarations opened at the pin: none new; the Lean statement of condensation (`exists_equiv_constructible_of_sigmaOne_elementary`) read against the changed gloss.
- Cross-roadmap citations resolved: 1 (the row above), on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` gives 42 `declaration uses sorry` warnings and nothing else; no `set_option`; `Suggested.lean` is unchanged since `84ead1c`; nothing changed outside the folder.
- The description against the head: it says the witnesses are bounded by `L_{max(γ, ω)+ω}` (true of the README's `L_{max(γ, ω)+n}`), names Lévy `Σ₁`-elementarity for condensation, counts 42 admitted targets and puts both suppliers on main; no sentence is contradicted by the change. `metadata.toml` has `core = true`, right for a roadmap in logic.

Overlap check: read HigherRecursionTheory, TransitiveModelsAndAbsoluteness, InfinitaryLogic (main), ConstructibleUniverse, FineStructureOfL (open), as in the previous review; the changed passages add no object. `Σ_n`-elementary maps: owner TransitiveModelsAndAbsoluteness, cited by §2.4. Condensation: owner AdmissibleSets. Nothing else shared by the changed passages.

Filed text: none found.

Source independence: changed passages only; 2 passages compared (the gloss of `≺_{Σ₁}` and the limit-case index of §2.4), each a phrase of under a dozen words in the roadmap's own route, with no source opened anew; none shared. Largest share Jensen, 29 of about 60 locators, and contents independent, as in the previous review; no layer added, removed or reordered. Barwise's text and table of contents, Devlin and Marks's notes could not be read.

Research link: Layers 4–6 are Barwise's completeness and compactness theorems and Jensen's solid-model lemma (Jensen 2012, Chapter 2), giving Sacks's theorem (Sacks 1976). Layer 7 is Nadel's bound (Nadel 1974), as stated by Marker (2013) and Montalbán (2025). Rests on the README's sources and the three texts read.

Scope: mainstream mathematics — mathematical logic. Headlines are in Barwise, Admissible Sets and Structures (Springer 1975) and Nadel, Ann. Math. Logic 7 (1974), both read in Marker's bibliography; Jensen's manuscript carries a World Scientific book head; Sacks, Adv. Math. 20 (1976), from the README alone. No cited author is the pull request's author.

## Not verifiable

- Barwise, *Admissible Sets and Structures*, §III.7, cited for admissible boundedness in §6.5: the book resolves only to a paywalled page.
- Devlin, *Constructibility*, Chapter II, §5, for the form of condensation in §2.4: not open; the description says it was not checked either.
- The items of the earlier reviews (Barwise's other sections, Marks's notes, Nadel 1974, Sacks 1976, Jensen's published chapter) stand.

## Source issues

- none

## For the human reviewers

- **Licence.** Jensen's manuscript, the source of 29 locators, is hosted under another person's account at the University of Bonn (the URL in the README's References). Whether that page is a legal place is yours to decide.
- **Not tested.** Barwise's book, the second most cited source (19 section locators, §III.7 among them), could not be read: its sections and its table of contents were not compared with the roadmap.
