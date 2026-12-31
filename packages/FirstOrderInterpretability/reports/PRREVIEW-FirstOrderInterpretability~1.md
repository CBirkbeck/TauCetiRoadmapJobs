# Review of FirstOrderInterpretability (pull request #10625 at 1131670)
**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, missing a hypothesis or unsupported, the file elaborates with `sorry` as its only warning, and the supplier direction and section checks are clean. There are three small corrections (library names that the pinned Tau Ceti does not have yet, four Lean statements that follow in one term from other targets of the file, three locators) and three format notes, none blocking. Friedman's lecture notes, the direct source of the uniformization theorem of §4.4, could not be read from a place the project accepts, so its four locators are unverified; that and one licence question are left for a human.

## C01 — The Tau Ceti declarations named in §§0.2, 0.3, 1.3, 3.2 and in the supplier contracts are not in the pinned Tau Ceti

An implementer working at the pin looks for `Setoid.structureOfInvariantGraphs` (the *Needs:* line of §0.2, line 118), `Interpretation.ofDefinableGraphs` and `mapEquiv` (§0.3), `Interpretation.exists_formula` and `repTuple` (§1.3) and `Interpretation.compWithReps` (§3.2) and finds nothing: the pinned commit `9843f4f` has no `TauCeti/ModelTheory/Quotients.lean` and no `TauCeti/ModelTheory/Interpretation/` directory, although "From Tau Ceti" (lines 750–754) and "From LogicAndDefinabilityInNumberTheory" (lines 756–765) list them without qualification. They do exist in Tau Ceti at commit `301569e`, a descendant of the pin (`TauCeti/ModelTheory/Interpretation/Basic.lean`, `Semantics.lean`, `TauCeti/ModelTheory/Quotients.lean`), and the module docstring of `Suggested.lean` already says the pin lacks the type, so nothing is unowned; only the README is silent.

Smallest change: in §0.2 add `LogicAndDefinabilityInNumberTheory §0.1` to the *Needs:* line as the owner of the quotient structure (that section states "form the native setoid quotient and transport the structure"), and in the two contract subsections say in one clause what each named declaration provides in words (for example "any translation with the same truth value on representatives, as §0.2 of that roadmap states") so that §§0.3, 1.3 and 3.2 can be read without opening a library file the pin does not have.

## C02 — Four statements of `Suggested.lean` follow in one term from other targets of the same file

They ask an implementer for nothing beyond the targets they repeat. On a copy of the file each closed as written: `BiWitness.entails_iff` by `Witness.entails_iff_of_recovery b.forth b.back b.target σ`; `BiInterpretable.symm` by `h.map BiWitness.symm`; `BiInterpretable.mutual` by `h.elim fun b => ⟨⟨b.forth⟩, ⟨b.back⟩⟩`; `MutuallyInterpretable.trans` by `⟨h.1.trans g.1, g.2.trans h.2⟩`.

If they are kept as the public face of the definitions, mark them as corollaries in their docstrings; otherwise the README sentences of §§3.3 and 6.4 already carry them and the Lean file can keep `Witness.entails_iff_of_recovery`, `Interprets.trans` and `BiInterpretable.trans` alone.

## C03 — Three locators do not point where the text says

- §1.2 (line 195) cites "[DM, §2.7, Theorem 1]". In arXiv v2 the translation is §2.7 and Theorem 1 (the Reduction Theorem) is in §2.8, p. 32. Write "[DM, §2.7 and §2.8, Theorem 1]".
- §3.2 (line 344) closes its paragraph on unit **and associativity** laws with "[DM, Lemmas 9–10]". Lemma 9(1) gives the unit laws up to equivalence of codes and Lemma 10 the composite interpretation with representatives of the parameters; neither states associativity. Attach the citation to the unit law and the composite, and leave associativity as this roadmap's own statement.
- §6.5 (line 666) cites "[FV, pp. 2, 13]", which are pages of the arXiv text, while the reference entry gives the journal's pages 972 and 983 for the same two passages. Use one pagination (the journal's, as in the entry).

## N01 — Mathematics is written with `$…$` and `$$…$$` throughout

About 700 inline and display TeX delimiters (from line 44 on), with `_{…}`, `\triangleright_{\rm loc}` and similar in nine places. The house style is Unicode with ASCII in code spans, and displays as code spans or indented blocks.

## N02 — Most declarations of `Suggested.lean` have no docstring

Roughly three quarters of the 96 declarations (for example `validAt_iff`, `works_iff`, `comp_works`, `uniform_withParams`, `mutual_not_bi`) carry none; a one-line statement of the mathematics on each would let the file be read against the README.

## N03 — The "Related Lean work" entry links five open Mathlib pull requests by number

Lines 842–847. They date the text and may be closed or renumbered; naming the Mathlib declarations the roadmap uses (already in "From Mathlib") is enough.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 code data, slot counts | d=2,k=1,e=3,ℓ=2 in `comp` | dimension e·d = 6; slots k+ℓ·d = 5; DM Def. 20 gives dim_par Γ·dim Δ + dim_par Δ = 2·2+1 = 5 | agree | none |
| 0.2 `ValidAt`, `validAt_iff`, `unique_iso` | two-point domain, universal kernel, constant graph {both}/{one}; actual equality | {both}+universal: total, unique mod E, invariant: valid. {both}+equality: two outputs, not E-related: invalid. {one}+universal: not invariant: invalid | Checks true | none |
| 1.2 `boundedAt`, `realize_boundedAt` | two-element host; singleton domain with equality; full domain with universal kernel; σ = "≥2 elements"; empty N | quotient has 1 class in both, σ false in N; translation false in both. Empty domain: ∀-clause vacuous both sides | agree | none |
| 2.1 `Works`, `works_iff_entails` | pure equality, 2 slots, guard ⊤, D(p,x): p₀=p₁; two-element host | p₀≠p₁ gives empty domain, so ∀p clause fails; p₀=p₁ gives full domain. Guard p₀=p₁ repairs | Check true | none |
| 2.2 `transfer`, `mono`, `works_iff_of_complete` | U inconsistent; ⊥∈V with U satisfiable; nullary P read as p₀=p₁ on two-element host | no models: vacuous. Presented N⊨⊥ impossible. [A]P^I false at p₀≠p₁, [A](¬P)^I false at p₀=p₁ | Checks true | none |
| 2.3 `transfer_lk`, `works_iff_lk` | pinned `models_iff_exists_cutRank_eq_zero` | pinned type: `T ⊨ᵇ φ ↔ ∃ T₀, ↑T₀ ⊆ T ∧ ∃ d, d.cutRank = 0`; statement is its instance at `conclusion σ` | agree | none |
| 3.1 `identity`, `comp`, `comp_guard` | q block outside D_I with inner guard true | middle conjunct ⋀ D_I(p,qᵢ) false, so composite guard false; right side needs ∃hq: false | agree | none |
| 3.2 `comp_presents`, unit and associativity | I identity, J two-coordinate code reading first coordinate | composite domain = arrays of legal blocks with image in D_J; τ(w)=ρ(πw); (a,b),(a,c) same class | agree | none |
| 3.3 `Interprets.trans`, `mutual_not_direct` | T₂, T₄ in pure equality; two-element host | square: 2²=4 ≥ 4; identity: ≥4 ⊨ ≥2; direct code on 2 elements presents 2 < 4 | true | none |
| 4.1 `exists_success`, `finite_support` | code of 2.1 Check; empty signature, V=∅ | success formula ⇔ ⊤ ∧ domain nonempty ⇔ p₀=p₁; obligations: 1 + |C| + |V| sentences, finite | agree | none |
| 4.3 `merge_cases`, padding | identity on 2 points padded 1→2; ι empty; overlap of two branches | 4 representatives, 2 classes; empty cover ⇒ U has no model ⇒ any code works; first-true branch selects one code for guard and all fields | true | none |
| 4.4 `uniform_fixed`, `uniform_withParams` | host "exactly 2 or exactly 4", target "exactly 4"; empty cover | 2^d=4 ⇒ d=2, 4^d=4 ⇒ d=1: no single full power; case-merged padded code works; k unchanged in fixed version, max of finitely many in the other (0 if none) | true | none |
| 5.2 `LocallyInterprets.trans`, `.satisfiable` | Γ⊆W finite, H finite | code for Γ has finitely many obligations ⇒ works over finite Δ⊆V; U▷Δ; compose. Without finite H the conditions set may be infinite: hypothesis used | true | none |
| 5.3 `no_infinite_target`, `local_not_global` | two-element host, fragment needing ≥9, d≤3; fragment bound b | 2³=8<9; power of dimension b+1 has ≥ b+1 ≥ b distinct tuples from two distinct elements | true | none |
| 6.1 `UniformIso`, `on_model` | identity vs two-coordinate code; graph x=y₁; order-reversing bijection on 2-chain | x=y₁: every (a,b) matched to a, f = first-coordinate iso. Unique-tuple demand fails: (a,b),(a,c). Reversal: a<b but f(a)>f(b) | Checks true | none |
| 6.2 `UniformIso.trans`, `.comp` | outer identity both sides, J two-coordinate; arrays (a,b),(a,c), b≠c | coordinatewise match gives only (a,b)~(a,b); saturated graph ∃w″ (F-matched ∧ E(w″,w′)) relates (a,b),(a,c) as required | true | none |
| 6.3 `entails_iff_of_recovery`, `mutual_nonfaithful` | U=T₄, V=T₂, I identity, σ="≥4" | T₄ ⊨ σ^I; two-element model of T₂ ⊭ σ: reflection fails, so no recovery of T₂ for this I. E Def. 1.3(e): recovered side is the retract: V | direction agrees with source | none |
| 6.4 `BiWitness`, `BiInterpretable.trans` | types of the two composites; U=V identity | `forth.comp back : Code L L`, `back.comp forth : Code K K`; (I;S);(R;J) ≃ I;(S;R);J ≃ I;J ≃ id uses 6.2 both constructions and reassociation | true | none |
| 6.5 `detects_aut`, `mutual_not_bi` | A two points, B=I(A), |B|≥4 | J(B)≅A has 2 points, Sym = 2 elements; 4 swaps of B distinct at first point must inject into 2 actions: 4 ≤ 2 false | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | LogicAndDefinabilityInNumberTheory §0.1 | yes, on main | yes | interpretation with parameter tuple, definable domain, kernel, symbol graphs |
| 1.3 | LogicAndDefinabilityInNumberTheory §0.2 | yes, on main | yes | translated formula with the same truth value on representatives |
| 3.2 | LogicAndDefinabilityInNumberTheory §0.2 | yes, on main | yes | composition whose parameters include representatives of the inner ones |
| 2.3 | SequentCalculusAndCutElimination §2.4 | yes, on main | yes | pinned `TauCeti.SequentCalculus.models_iff_exists_cutRank_eq_zero` |

- Source locators read at the text: FV 11 of 11 (§§2.2, 2.3.2, 2.3.3, 2.5, pp. 2 and 13 of the arXiv text, Appendix A.4 and Theorem A.1); DM 8 of 8 (§2.4, Definitions 9–11, Proposition 1, Remark 7, §§2.7–2.8, Definition 20, Lemmas 9–10); E 1 of 1 (Definition 1.3(e)–(f)).
- Library declarations opened at the pin: `models_iff_exists_cutRank_eq_zero` (`TauCeti/ModelTheory/SequentCalculus/Completeness.lean`), and in Mathlib `Formula.exClosure`, `Formula.realize_iAlls`, `Sentence.realize_cardGe`, `Theory.models_iff_finset_models`, `Theory.isSatisfiable_iff_isFinitelySatisfiable`, `Theory.IsComplete.realize_sentence_iff`, `Set.definable_iff_exists_formula_sum`, `Definable.preimage_comp`, `StrongHomClass.realize_formula`: all present.
- Elaboration: `Suggested.lean` exits 0 with 56 `sorry` warnings and nothing else; elaborated types compared with the README statements, no hypothesis lost (the one flagged binder, a structure instance on `Projects`, is not used by that definition).
- Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Only the two checks on TeX delimiters failed, and they are real (N01).
- Pull request text read against the head: 24 sections, 40 definitions and 56 targets as stated; no sentence contradicted.
- Downstream use: `Interprets U V` with transitivity, 4 clauses: theories → Mathlib `Theory`; code → §0.1; works → §2.1; composite → §§3.1–3.3. `BiInterpretable U V`, 4 clauses: two witnesses → §3.3; composites → §3.1; two comparisons with identity → §6.1; laws → §§6.2, 6.4. Uniformization, 3 clauses: finite signature and axioms → hypotheses of §4.4; per-model success → `Gives` §2.1; single witness → §§4.1–4.3. All in `Suggested.lean`; the comparisons with structure interpretations are named in its docstring as not statable at the pin, which the pin confirms.
- Overlap check: read SequentCalculusAndCutElimination, SaturationAndQuantifierElimination, InfinitaryModelExistence, and LogicAndDefinabilityInNumberTheory with its Part II; structure-level interpretations, homotopy and bi-interpretability of structures are LogicAndDefinabilityInNumberTheory's (§§0.1, 0.2, 0.5) and are cited, not restated; theory-level codes and comparisons have no other owner on main or in an open pull request.
- Filed text: none found.

Source independence: 12 passages compared with 3 sources (FV, DM, E), none shared; largest share FV, 11 of 32 locators; contents compared with FV and DM: independent (Layers 2, 4 and 5 have no counterpart; the order of Layers 0, 1, 3 is forced by the *Needs:* lines of §§1.1, 2.1, 3.1). F not read.

Research link: Layer 6 states bi-interpretability of theories as in Friedman–Visser (2025, §2.3.2) and Enayat (2016, Definition 1.3), the setting of their synonymy and solidity results; Layers 0–3 follow the code formalism of Daniyarova–Myasnikov (2026). Rests on the sources read and the README's Downstream consumers.

Scope: mainstream mathematics — Friedman–Visser, Review of Symbolic Logic 18(4), 2025, 971–990 (publisher's page read); Enayat, College Publications 2016 (arXiv header); Mycielski, JSL 42, 1977 (publisher's listing). §4.4's direct source is Friedman's unrefereed lecture notes; its method is FV Theorem A.1. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [F] Friedman, *Interpretations, According to Tarski*: the linked copy is on a host that does not name the author, so it was not read; Proposition 1.1 (§2.2), §1 (§§3.3, 4.1) and Theorem 1.3, pp. 3–4 (§§4.2–4.4) are unchecked. The statements themselves were checked by their proofs.
- [DM] the journal publication (International Journal of Algebra and Computation, online 10 December 2026): the publisher's page refused the request; locators were checked in arXiv v2, which the README cites.
- [H] Chapter 6, [M] p. 297, [BB] §1 and Figure 2, [KW] §§3, 5–6, [V] slide 4: not opened (paywalled or on a host not classified); none carries a statement of a layer beyond a pointer.
- The journal pagination of [FV] (pp. 972, 983, 985–986) was not compared page by page; the arXiv text has the passages on its pp. 2, 13 and 15–17.
- PaperLib and Foundation files named under "Related Lean work" were not opened, so the declarations of `Suggested.lean` were not compared with them.

## Source issues

- none

## For the human reviewers

- Licence: the README links Friedman's 2007 lecture notes on a university media host (References, [F]); the copy's status could not be classified, and the text is unpublished.
- Licence: `Suggested.lean` was not compared with the PaperLib and Foundation developments the README cites for comparison; the description says nothing is ported.
