# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #7292 at 3559791)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `c2639da`: the closing paragraph of 2.3 now says that each embedding of the CM field commutes with complex conjugation, so the image of a rational unitary matrix is unitary, and that the invariance of `⟨·,·⟩_G` under the resulting action follows from (c). The step was recomputed and holds; it repairs the previous format note on that paragraph and changes no statement. Accepted with no finding and no small correction; five format notes on untouched text are carried, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: the Conventions say that the derivation of 1.3 (g) cites "only earlier sections and other roadmaps", but it cites library declarations

README, the *Labels* bullet, line 88. "other roadmaps and the library" would agree with the *Needs:* line of 1.3.

## N02 — Untouched text: in the standard-terms paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

README, 6.2, line 1639: the phrase belongs to the Iwahori subgroup; `I₁` is the preimage of the upper unitriangular matrices (6.1 (a)).

## N03 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

README, 7.4, line 2035: `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` is attributed to "Carter (1985)" with no number.

## N04 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

README, lines 374, 714 and 1903 (in 1.2, 2.3 and 6.8): "On Tau Ceti's main branch, later than the revision pinned here". They become `*In Tau Ceti:*` lines once the pin has the declarations.

## N05 — Untouched text: the *Needs:* line of 5.3 omits 5.2, which the remark of 5.2 says the method of 5.3 uses

README, 5.3, line 1498: "5.2 (a) (method of the formal proof only)" would cover the method line, if that is meant.

## Previous findings

The previous report had no finding (no R-numbered remark) and no small correction. Of its six format notes:

- N01 (unclear subject of "Their invariance" in 2.3) — repaired: "The invariance of `⟨·,·⟩_G` under the resulting action follows from (c)", preceded by the sentence that each embedding commutes with complex conjugation. The repair introduces no new problem.
- N02–N06 — not repaired, in text this change does not touch; carried above as N01–N05 with the line numbers of this head.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|
| Added sentence: an embedding `σ` of a CM field satisfies `σ∘c = conj∘σ` | `E = ℚ(i)`, both embeddings `σ(i) = ±i` | `σ(c(i)) = ∓i` / `conj(σ(i)) = ∓i` | holds | none |
| Added sentence: `c(γ)ᵀγ = 1` gives `σ(γ)` unitary (2.3 (d), first sentence) | `E = ℚ(i)`, `n = 1`, `γ = (3+4i)/5`; `n = 2`, `γ = diag(i,1)·[[3,4],[−4,3]]/5` | `c(γ)γ = (9+16)/25 = 1` / `|σ(γ)|² = 1`; `σ(γ)*σ(γ) = σ(c(γ)ᵀγ) = 1₂` | holds | none |
| Negative control: the CM property is what the sentence uses | `E = ℚ(√2)`, `c(√2) = −√2`, `γ = 3 + 2√2` | `c(γ)γ = 9 − 8 = 1` / `|σ(γ)| = 5.83 ≠ 1` | fails without CM, as it should | none |
| Added sentence: invariance of `⟨·,·⟩_G` under `ρ_{κ,e}((σ_τ(γ))_τ)` from (c) | `n = 1`, weight `(k, e)`, `u = σ(γ)`, `|u| = 1` | `|u^{k+e}|²·G = G` / `G` | holds; (c) applies to `u` and to `ū`, both unitary | none |

The rows of the previous review for untouched statements stand as in that review, of `c2639da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (d) (prose, not a need; untouched, re-resolved because the cited section changed at this head) | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes, at this head (its README, 6.1, first bullet) | yes: `ρ(z) = ρ_{κ,e}(z̄)` and `γ ↦ ρ((x⁻¹γx)_∞)` are unchanged by the sibling's rewrite of its second bullet | the changed paragraph cites no other roadmap; the *Needs:* line of 2.3 cites none |

- Changed passages: one paragraph of 2.3 (three lines replacing one); `Suggested.lean` unchanged. The seeded sample (1.1, 1.2, 1.3, 2.2, 3.1, 4.2, 4.3, 4.4, 5.4, 6.4, 6.6, 6.7, 7.3, 7.6, 7.8) lies wholly in untouched text that neither cites nor depends on the changed paragraph; not re-read.
- Cross-roadmap citations resolved: 1 (the row above). In the other direction, §6.1 of AdelicUnitaryGroupsAndAlgebraicModularForms at this head still needs `IntegralRepresentationsOfGeneralLinearGroups §§1.1, 2.1, 2.3–2.4`; no cycle, since 2.3 needs only 1.3, 2.1 and Mathlib.
- Dependency check: `depcheck: 54 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base: 7 layers, none removed, retitled or added; no heading and no item removed.
- Fingerprint change of 2.3, recorded as editorial: clauses (a)–(d) are word for word those of the merge base; the change adds a derivation paragraph and removes one comparison item from the *Needs:* line. Nothing is required that was not before: editorial is right.
- Elaboration of `Suggested.lean`: exit 0, no output; it declares nothing (its docstring says why), so the `#check` comparison and the one-tactic probe have no object. Automatic checks: all passed.
- Files changed outside the folder: the README of AdelicUnitaryGroupsAndAlgebraicModularForms and the fingerprint-change record, both the pull request's own; nothing else.
- The pull request's text: the third bullet ("Derive invariance of the integral representation norm directly from the unitary matrix identity under the CM embeddings, removing the dependency on algebraic modular forms") agrees with 2.3 at this head; the title and the other bullets concern the sibling folder. Nothing a reader must know of this folder is left out.

Overlap check: read IntegralWeylModulesOfGeneralLinearGroups (main), FiniteReductiveGroups (main), DeligneLusztigTheory (main); nothing shared by the changed passage.

Source independence: changed passages only. 3 changed lines compared with 0 sources (they cite none; the Origin of 2.3 is untouched); nothing shared. Largest share of the literature locators: Green (1955), not readable. No layer added, removed or reordered, so the arrangement was not compared.
Research link: Layers 1–3 are the Weyl and dual Weyl modules of `GL_N` with their contravariant form (De Concini–Eisenbud–Procesi 1980; Akin–Buchsbaum–Weyman 1982; Jantzen 2003); Layers 4–7 tie to Green (1955), Shintani (1976), Casselman (1980) and Tadić (1986); it feeds the family's algebraic modular forms. Rests on the README's Summary and sources list.
Scope: mainstream mathematics — the change adds no section, target or source (a repair of a dependency), so it passes without more. Headline sources verified from their own first pages: Casselman, Compositio Math. 40 (1980); Tadić, Ann. Sci. ENS 19 (1986). Others (Green, Trans. AMS 80, 1955; Jantzen, 2003) as the README gives them.

## Not verifiable

- Jantzen (2003) II.8.17, Goodman and Wallach (2009) ch. 5, Howe (1995) (Origin of 2.3, untouched): no legal open copy in the worker's sources.
- Green (1955) and Carter (1985): no legal open copy; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
