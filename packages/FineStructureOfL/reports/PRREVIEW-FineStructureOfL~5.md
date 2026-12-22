# Review of FineStructureOfL (pull request #7262 at 0b303e2)
**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap's files are unchanged since the previous review, and the title and description, read sentence by sentence against this head, now agree with it; the solidity of every `J_α` is named. One small correction from the previous review remains, not blocking: the solidity target has no source locator. One point is left for the human reviewers, on how the wording was compared with the main source.

## C01 — The solidity of every `J_α` is stated without a locator

A reader of §5.1 (line 610) who wants to compare the solidity target with the literature finds no reference. Schindler–Zeman do not state it: their §9 has only Lemmas 9.1 and 9.2 (acceptable, sound), and the proof of Claim 1 of Theorem 9.5 puts the standard witnesses into the range of a hull without proving that they are elements (SchindlerZeman lines 1952–1953). The README says this correctly and gives its own route from §§1.4–1.5, 2.3–2.4, 2.6 and 3.1, so the target is supported.

A locator in a text that states the result would be enough, or a clause saying that the route given is the roadmap's own derivation.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — not repaired: §5.1 still gives the route and no locator; written again as C01.
- C02 — repaired: the description now reads "the acceptability, soundness and solidity of every `J_α`, `Σ_n` uniformization and `□_κ` under `V = L`".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 every `J_α` acceptable | `α = ω·2`; `α = ω·3` with `ξ = ω·2`, `τ = ω` | `ω·2`: subsets of `n < ω` lie in `V_ω`, vacuous; `ω·3`: `2n ↦ n`, `2n+1 ↦ ω+n` is definable over `J_{ω·2}`, so in `J_{ω·3}` | holds | none |
| 5.1 every `J_α` solid | `α = ω`; `α = ω₁` | `ρ_1 = α` for both, so `p_1 ⊆ [α, α) = ∅`: no `ν`, solid vacuously at `n = 1` | holds | C01 (locator) |
| 5.2 `Σ_n` uniformization | `n = 1`, `R(x, y)`: `x ∈ y` over `J_ω` | domain is `V_ω` since `x ∈ {x}`; `f(x)`, the `<`-least such `y`, is `Σ₁` | holds | none |
| 5.3 `□_κ`, `κ` uncountable | `κ = ω`; `κ = ω₁` | `ω`: true in ZFC with `ω`-sequences, no `V = L` needed; `ω₁`: order type at most `ω₁` allows `cf ν = ω₁` | consistent; description's `□_κ` matches the README | none |

The rows for the untouched statements stand as in the previous review, of `0b303e2`.

No section changed, so there is no new supplier citation to tabulate; the previous review's table stands.

- Description against the head: every sentence about the three roadmaps checked against their READMEs, supplier contracts and the imports and definitions of the three Lean files; none contradicted. The base has none of the three folders, so "adds three roadmaps" is right.
- Dependencies the description names: TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers and HanfNumbers are on main; AdmissibleSets is open, and its §§0.3 and 0.4 hold the ordinal of a set and `set⁺`, as the description says.
- FineStructureOfL's needs lines cite no AdmissibleSets section, as the description says.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 72 roadmaps, 261 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Every automatic check of the worker passed.
- Files changed outside this folder: only the two other roadmap folders of the pull request.
- Source locators: 1 Schindler–Zeman passage reopened (Theorem 9.5, Claim 1); no locator changed.
- Filed text: none found.

Overlap check: read the scope of TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, HanfNumbers (main), AdmissibleSets, Forcing (open). `set⁺` and the ordinal of a set are owned by AdmissibleSets, and restated here with that said; `Def`, `L_α` and their condensation are AdmissibleSets', cited here directly or through ConstructibleUniverse; Lévy hierarchy, `H_κ` and collapse are TransitiveModelsAndAbsoluteness, cited. AdmissibleSets excludes fine structure beyond condensation, and MeasurableCardinalsAndUltrapowers excludes extenders and fine ultrapowers.

Source independence: no changed passages in this round. In addition, README and Lean file were searched whole for runs of 7 or more consecutive words shared with 1 source (Schindler–Zeman): 35 runs in the README, all formulas, hypotheses, standard phrases or reference data, none a sentence of prose; none in the Lean file. Largest share Schindler–Zeman, about 94 of 100 numbered locators; arrangement as in the previous review: independent.

Research link: Layers 1–4 and §5.1 supply soundness of `J_α`, condensation, extension of embeddings and fine ultrapowers for the proof of Jensen's covering lemma (README Summary; ZeroSharpAndTheCoveringLemma §§3.1–3.3, after Mitchell). §§5.2–5.3 are Jensen's `Σ_n` uniformization and `□_κ` in `L` (Jensen 1972, as the README cites it).

Scope: mainstream mathematics — headline targets are in Jensen, Ann. Math. Logic 4 (1972) 229–308, and Schindler–Zeman, "Fine structure", Handbook of Set Theory (Springer, 2010), pp. 605–656; both venues read from the DOIs' Crossref records. No source author matches the pull request's author. Field: set theory.

## Filed text

Filed text: none found.

## Not verifiable

- Jensen 1972, Theorem 3.1 and §3 (§5.2): paywalled, no local copy.
- Whether the numbering of the published Schindler–Zeman chapter agrees with the draft of 11 September 2006: the published text is paywalled. The README says that the draft's numbering is the one cited.

## Source issues

- **Gap** in SchindlerZeman at Theorem 9.5, proof of Claim 1(b), draft p. 55: the source puts the standard witnesses of the reducts of `J_α` into the range of a hull, as elements of `J_α`; it should first prove that every `J_α` is solid; affects the proof.

## For the human reviewers

- Wording: Schindler–Zeman carries about 94 of 100 locators. A whole-text search for shared runs of 7 or more words found only formulas and hypotheses; close paraphrase was compared by eye only for the 8 passages of the previous review.
