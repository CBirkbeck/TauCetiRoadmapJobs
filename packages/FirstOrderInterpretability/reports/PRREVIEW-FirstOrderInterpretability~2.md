# Review of FirstOrderInterpretability (pull request #10625 at dca8b49)
**Verdict:** accepted

**Summary.** Accepted: the 72 changed lines repair the three small corrections of the previous review and introduce no false statement; the previous review had no findings and this one has none. `Suggested.lean` still elaborates with `sorry` as its only warning, and the supplier and section checks are clean with the new citation in §0.2. There are no small corrections and four format notes (three carried, one new), none blocking. The journal pagination of two Friedman–Visser locators and Friedman's lecture notes remain unverified, and the two licence questions stay with the human reviewers.

## N01 — Mathematics is written with `$…$` and `$$…$$` throughout

Unchanged since the previous review: about 700 inline and display TeX delimiters (from line 44 on), with `_{…}` and `\triangleright_{\rm loc}` in nine places. The house style is Unicode with ASCII in code spans, and displays as code spans or indented blocks.

## N02 — 68 of the 96 declarations of `Suggested.lean` have no docstring

Four were added at this head (the corollaries); the rest (for example `validAt_iff`, `works_iff`, `comp_works`, `uniform_withParams`, `mutual_not_bi`) still carry none. One line of mathematics on each lets the file be read against the README.

## N03 — The "Related Lean work" entry still links five open Mathlib pull requests by number

Lines 862–868. The new sentence "No section depends on any of these PRs landing" makes their status clear but keeps the numbers and adds a process word; "none of this roadmap's sections needs them" without the links would say the same and not date.

## N04 — "From Tau Ceti" names two commits by hash

Lines 756–759: "API names below refer to Tau Ceti at `301569e5`" and "The Roadmap dependency at `9843f4fa` predates these modules". Both are true today (the first commit is a descendant of the second, and has the three modules), but the second sentence becomes false at the next change of the dependency. The module names and the citation of LogicAndDefinabilityInNumberTheory §§0.1–0.2, which the paragraph already has, are enough; dropping the second sentence would keep the text true after the dependency moves.

## Previous findings

- none: the previous report (of `1131670`) had no finding. Its small corrections: C01 repaired (§0.2 *Needs:* now cites LogicAndDefinabilityInNumberTheory §0.1; both contract subsections say in words what each declaration provides); C02 repaired (four docstrings mark the corollaries); C03 repaired ([DM, §2.7] and [DM, §2.8, Theorem 1]; Lemma 10 on the composite, Lemma 9(1) on the unit laws, associativity uncited; [FV, pp. 972, 983]).

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `MutuallyInterpretable.trans`, docstring "corollary of `Interprets.trans` in the two directions" | term `⟨h.1.trans g.1, g.2.trans h.2⟩` on a copy | elaborates; U▷V▷W gives U▷W, W▷V▷U gives W▷U | docstring true | none |
| `BiWitness.entails_iff`, docstring "target-side comparison" | `Witness.entails_iff_of_recovery b.forth b.back b.target σ` | `b.target : UniformIso V V (back.comp forth) (identity K)` is the hypothesis with J=back, I=forth; `b.host` has type over U and does not fit | docstring true | none |
| `BiInterpretable.mutual`, `.symm` docstrings | `h.elim fun b => ⟨⟨b.forth⟩,⟨b.back⟩⟩`; `h.map BiWitness.symm` | both elaborate; copy has 52 `sorry` warnings against 56 | docstrings true | none |
| §0.2 quotient structure, new citation of LogicAndDefinabilityInNumberTheory §0.1 | two-point D, universal kernel, graph {both}; same with equality | universal: total, any two outputs related, so one-point quotient structure exists. Equality: outputs 0,1 unrelated, uniqueness fails; supplier's Check 3 is this instance | supplier states what is used | none |
| §3.2 unit laws "by deleting the singleton coordinate", [DM, Lemma 9(1)] | I = identity (d=1,k=0) with J of dimension e, l slots; J = identity (e=1,l=0) | `comp : Code L H (e*d) (k+l*d)`: e·1=e, 0+l·1=l; 1·d=d, k+0·d=k. DM Def. 20: dimΓ·dimΔ, same products | shapes agree after `Fin e × Fin 1 ≃ Fin e` | none |
| §3.2 composite with specified representatives, [DM, Lemma 10] | DM Lemma 10 i)–iv) | parameters (p̿, q̄) with p̿ a preimage of p̄ under μ_Δ; coordinate map μ_Γ∘μ_Δ blockwise: README's w ↦ ρ((πwᵢ)ᵢ) | source supports sentence | none |
| §1.2 locator [DM, §2.7] and [DM, §2.8, Theorem 1] | DM lines 833, 911, 934 | §2.7 "Translation for formulas"; §2.8 "Reduction Theorem"; Theorem 1 on printed p. 32 | locator correct | none |

The rows for the untouched statements stand as in the previous review, of `1131670`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | LogicAndDefinabilityInNumberTheory §0.1 | yes, on main | yes | "Form the native setoid quotient"; function graphs total on D and single valued modulo E |
| 3.2 | LogicAndDefinabilityInNumberTheory §0.2 | yes, on main | yes | composition whose parameter tuple includes representatives of the inner parameters (*Needs:* line unchanged) |

- Source locators read at the text: DM 4 of 4 changed (§2.7, §2.8 Theorem 1, Lemma 9(1), Lemma 10; DM lines 833–941, 1310–1348); FV passages on automorphisms located in the arXiv text (FV lines 75–79, 566–577), journal page numbers not read.
- Library declarations opened: in Tau Ceti at `301569e5` (a descendant of the pinned `9843f4fa`) `Setoid.structureOfInvariantGraphs`, `relMap_structureOfInvariantGraphs_mk`, `funMap_structureOfInvariantGraphs_mk_iff` (`TauCeti/ModelTheory/Quotients.lean`); `Interpretation`, `ofDefinableGraphs`, `mapEquiv`, `definable_domain`, `definable_kernelSet`, `definable_relGraph`, `definable_funGraph` (`Interpretation/Basic.lean`); `repTuple`, `exists_formula_term`, `exists_formula`, `exists_formula_of_params_nil`, `exists_sentence`, `compWithReps` (`Interpretation/Semantics.lean`): each does what the new contract sentences say.
- Elaboration: `Suggested.lean` exits 0 with 56 `sorry` warnings and nothing else; no `set_option`; the diff changes docstrings only, so no signature changed.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. The two checks on TeX delimiters fail and are real (N01). No file changed outside the folder; `metadata.toml` has `topic = "math.LO"`, `core = true`.
- Pull request text read against this head: no sentence contradicted (24 sections, 40 definitions, 56 targets, suppliers unchanged); the change adds no section, target or supplier that the description would have to state.
- The first Tarski lecture of 2007, "Interpretations, According to Tarski", was on April 9 (the Berkeley page the new link points to).
- Overlap check: read SequentCalculusAndCutElimination, SaturationAndQuantifierElimination, InfinitaryModelExistence and LogicAndDefinabilityInNumberTheory; structure-level interpretations and their quotient construction are LogicAndDefinabilityInNumberTheory's (§§0.1, 0.2) and are cited; nothing else shared.
- Filed text: none found.

Source independence: changed passages only: 5 passages compared with 2 sources (DM, FV), none shared; largest share FV, 11 of 33 locators; arrangement not compared again (no layer added, removed or reordered). F not read.

Research link: Layer 6 states bi-interpretability of theories as in Friedman–Visser (2025, §2.3.2) and Enayat (2016, Definition 1.3), the setting of their synonymy and solidity results; Layers 0–3 follow the code formalism of Daniyarova–Myasnikov (2026). Rests on the sources read and the README's Downstream consumers.

Scope: mainstream mathematics — Friedman–Visser, Review of Symbolic Logic 18(4), 2025, 971–990 (publisher's page read); Enayat, College Publications 2016 (arXiv header); Mycielski, JSL 42, 1977 (publisher's listing). §4.4's direct source is Friedman's unrefereed lecture notes; its method is FV Theorem A.1. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [FV] pp. 972 and 983 (§6.5 and the reference entry): the text read is the arXiv version, where the two passages are on its pp. 2 and 13; the publisher's page gives the range 971–990 but its text has no page breaks, so the two journal page numbers were not confirmed.
- [F] Friedman, *Interpretations, According to Tarski*: the linked copy is on a host that does not name the author, so it was not read; its four locators stay unchecked, as in the previous review.
- [DM] the journal publication: locators were checked in arXiv v2, which the README cites.
- PaperLib and Foundation files named under "Related Lean work" were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the README links Friedman's 2007 lecture notes on a university media host (References, [F]); the copy's status could not be classified, and the text is unpublished.
- Licence: `Suggested.lean` was not compared with the PaperLib and Foundation developments the README cites for comparison; the description says nothing is ported.
