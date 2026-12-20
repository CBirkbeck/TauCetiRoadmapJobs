# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #7292 at c2639da)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `ead5979`. The change removes the item "AdelicUnitaryGroupsAndAlgebraicModularForms §6.1" from the *Needs:* line of 2.3 and adds two sentences saying that 2.3 (d) follows from 2.3 (c); the derivation was recomputed and holds, 2.3 (d) is stated without any modular form space, and the removal is what keeps the sections acyclic now that §6.1 of the sibling roadmap needs 2.3 in this pull request. Accepted with no finding and no small correction; six format notes, five of them on untouched text, none blocking. Nothing new is left for a human to decide.

## N01 — In the two sentences added to 2.3, "Their invariance" has no clear subject

README, 2.3, lines 721–722: "Their invariance follows from (c)" reads as invariance of the matrices; what follows from (c) is the invariance of `⟨·,·⟩_G` under `ρ_{κ,e}((σ_τ(γ))_τ)`. "The invariance of the form under them follows from (c), since each `σ_τ` commutes with complex conjugation, so `σ_τ(γ)` is unitary" would say it, and it names the one fact about CM fields that the step uses.

## N02 — Untouched text: the Conventions say that the derivation of 1.3 (g) cites "only earlier sections and other roadmaps", but it cites library declarations

README, the *Labels* bullet, line 88. "other roadmaps and the library" would agree with the *Needs:* line of 1.3.

## N03 — Untouched text: in the standard-terms paragraph of 6.2, "the preimage of the upper triangular matrices" can be read as describing `I₁`

README, 6.2, line 1637: the phrase belongs to the Iwahori subgroup; `I₁` is the preimage of the upper unitriangular matrices (6.1 (a)).

## N04 — Untouched text: the Origin of 7.4 gives Carter's identity without a proposition or page

README, 7.4, line 2033: `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` is attributed to "Carter (1985)" with no number.

## N05 — Untouched text: three sentences describe Tau Ceti's main branch beyond the pin

README, lines 374, 714 and 1901 (in 1.2, 2.3 and 6.8): "On Tau Ceti's main branch, later than the revision pinned here". They become `*In Tau Ceti:*` lines once the pin has the declarations.

## N06 — Untouched text: the *Needs:* line of 5.3 omits 5.2, which the remark of 5.2 says the method of 5.3 uses

README, 5.3, line 1496: "5.2 (a) (method of the formal proof only)" would cover the method line, if that is meant.

## Previous findings

The previous report had no finding and no small correction. Its five format notes are not repaired and lie in text this change does not touch: "citing only earlier sections and other roadmaps" (line 88), "the preimage of the upper triangular matrices of `GL_N(𝓀)`" (line 1637), "(Carter (1985);" (line 2033), "On Tau Ceti's main branch, later than the revision pinned here" (three places), "*Needs:* 4.2, 4.3, 4.4; FiniteReductiveGroups §5.2 …" (line 1496). They are carried as N02–N06.

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result | Change |
|---|---|---|---|---|
| 2.3 (d), first sentence, by the added route "(c) after applying the embeddings": `c(γ)ᵀγ = 1` gives `σ_τ(γ)` unitary | `E = ℚ(i)`, `n = 1`, `γ = (3+4i)/5`; `n = 2`, `γ = [[3,4],[−4,3]]/5·diag(i,1)` | `c(γ)γ = 25/25 = 1` / `|σ(γ)|² = 1` for both embeddings; `σ(γ)*σ(γ) = 1₂` / (c) applies | holds | none |
| 2.3 (d): the CM hypothesis is what the route uses (negative control) | `E = ℚ(√2)`, `c(√2) = −√2`, `γ = 3 + 2√2` | `c(γ)γ = 9 − 8 = 1` / `|σ(γ)| = 5.83 ≠ 1`: not unitary | fails without CM, as it should | none |
| 2.3 (d), last sentence: `⟨σ(γ·u), σ(γ·v)⟩_G = ⟨σ(u), σ(v)⟩_G`, without a modular form space | `n = 1`, weight `(k, e)`, `γ = (3+4i)/5`, `σ` = conjugation and a ring endomorphism of `ℂ` in general | `σ(γ·u) = (στc(γ))^{k+e}σ(u)`, modulus-one scalar / `G` positive: both sides `G·σ(u)·conj σ(v)` | holds; `σ∘τ∘c` is a ring homomorphism `E → ℂ`, first sentence applies | none |
| 2.3 (c), which the added sentences cite: `ρ_{κ,e}(ū)` preserves the form | `n = 1`, `u = e^{iθ}` | `|ū^{k+e}|² = 1` / `1`; from (a) with `w = z = u`: `det(u*u)^d = 1`, `S_κ(u*u) = 1` | agrees | none |
| The removed need: does 2.3 use anything of AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | statement and method of 2.3 (a)–(d) read item by item | inputs used: 1.3 (`ρ_{κ,e}`, `S_κ`), 2.1 (a), (b), spectral theorem / §6.1 appears only as "as in … for the standard space" | no input from §6.1; the pointer is a comparison | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (d) (prose, not a need) | AdelicUnitaryGroupsAndAlgebraicModularForms §6.1 | yes, at this head (its README, 6.1, first bullet) | yes: `ρ(z) = ρ_{κ,e}(z̄)` and `γ ↦ ρ((x⁻¹γx)_∞)`, which for the standard space is `ρ_{κ,e}((τ(c(γ)))_τ)` | the *Needs:* line of 2.3 no longer cites another roadmap |

- Changed passages: one *Needs:* line and two added sentences in 2.3; `Suggested.lean` unchanged. The seeded sample (1.2, 1.3, 2.1, 2.2, 2.5, 4.1, 4.3, 4.4, 6.5, 6.6, 7.1, 7.2, 7.4, 7.8, 7.9) lies wholly in untouched text that neither cites nor depends on 2.3 (d); not re-read.
- Cross-roadmap citations resolved: 1 (the row above). In the other direction, §6.1 of AdelicUnitaryGroupsAndAlgebraicModularForms at this head gains the line "*Needs:* … IntegralRepresentationsOfGeneralLinearGroups §§1.1, 2.1, 2.3–2.4"; with the merge base's need of §6.1 in 2.3 this would be a cycle of sections, which the change removes.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ead597911165 (CYCLE, UNRESOLVED and HELD block)`.
- Record against the merge base: 7 layers, none removed, retitled or added; no heading and no item removed.
- Elaboration of `Suggested.lean`: exit 0, no output; it declares nothing (its docstring says why), so the `#check` comparison and the one-tactic probe have no object. Automatic checks: all passed.
- Files changed outside the folder: only the README of AdelicUnitaryGroupsAndAlgebraicModularForms, the pull request's own; the family index is unchanged.
- The pull request's text: the fourth bullet ("Remove the reverse dependency from the integral representation norm calculation to algebraic modular forms. Unitary invariance there follows from the matrix identity …") agrees with the diff of 2.3; the title and the other bullets concern the sibling folder. Nothing a reader must know of this folder is left out.
- "Results taken from other roadmaps" still lists §6.1 "(in 2.3 and 6.1)" among the sections cited: true as written, since 2.3 (d) still cites §6.1 as a comparison.

Overlap check: read IntegralWeylModulesOfGeneralLinearGroups (main), FiniteReductiveGroups (main), DeligneLusztigTheory (main); nothing shared by the changed passage (the contravariant form's unitary invariance over `ℂ` for the family's Gram matrix is this roadmap's 2.3; the general objects remain cited as before).

Source independence: changed passages only. 2 added sentences compared with 0 sources (they cite none; the Origin of 2.3 is untouched); nothing shared. Largest share of the literature locators: Green (1955), not readable. No layer added, removed or reordered, so the arrangement was not compared.
Research link: Layers 1–3 are the Weyl and dual Weyl modules of `GL_N` with their contravariant form (De Concini–Eisenbud–Procesi 1980; Akin–Buchsbaum–Weyman 1982; Jantzen 2003); Layers 4–7 tie to Green (1955), Shintani (1976), Casselman (1980) and Tadić (1986); it feeds the family's algebraic modular forms. Rests on the README's Summary and sources list.
Scope: mainstream mathematics — the change adds no section, target or source (a repair of a dependency), so it passes without more. Headline sources verified from their own first pages: Casselman, Compositio Math. 40 (1980); Tadić, Ann. Sci. ENS 19 (1986). Others (Green, Trans. AMS 80, 1955; Jantzen, 2003) as the README gives them.

## Not verifiable

- Jantzen (2003) II.8.17, Goodman and Wallach (2009) ch. 5, Howe (1995) (Origin of 2.3, untouched): no legal open copy in the worker's sources.
- Green (1955) and Carter (1985): no legal open copy; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
