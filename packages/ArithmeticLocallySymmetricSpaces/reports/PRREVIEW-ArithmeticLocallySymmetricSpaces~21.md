# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `49e29ba`, with the title and description read against the head. The change repairs the earlier small correction: the four passages that cited a "Layer 4" of RepresentationTheory/LieHighestWeight now cite its Layers 5, 7 and 9 for what those layers state and the two Tau Ceti declarations for the highest-weight classification and complete reducibility, and the hypotheses the scope paragraph gives for them are those of the declarations at the pin. Accepted with no finding and no small correction; two format notes, neither blocking, and one question about the part of the description that could not be read. Nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (lines 5040–5041) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4825) and KTheoryLowDegrees §11.6 (`Γ → (k,+)`) say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## N02 — The three Tau Ceti declarations the layers now cite are not listed under *From Tau Ceti*

`TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, `TauCeti.exists_isCompl_of_isKilling` and `TauCeti.casimirElement` are named in the Needs lines, the two Dependencies lists, the scope paragraph and the LieHighestWeight entry of *From other roadmaps*, but the *From Tau Ceti* subsection (from line 4889) does not name them, so a reader who looks there for what is taken from the library does not find them. A line there naming the three, with the standing hypotheses the scope paragraph already gives, would complete it.

## Questions for the author

- The description's paragraph on this roadmap speaks only of the Cartan-involution predicate and `Suggested.lean`. Against `main` the folder also gains ALS.4.14, ALS.4.15 and ALS.6.5, a new supplier (KTheoryLowDegrees §11.6, used by ALS.6.5, with a new contract entry and scope paragraph), and the citation of Tau Ceti in place of LieHighestWeight "Layer 4" in four passages. Does the later part of the description (its table of new units) state these? The copy of the description read for this review is cut before that part, so this could not be checked; if it does not, one sentence in the paragraph on this roadmap would.

## Previous findings

The previous report (of `49e29ba`) had no finding.

- C01 — repaired: line 788 "Layers 5, 7 and 9; Tau Ceti (…)"; line 3767 "Layers 7 and 9; Tau Ceti (…, `TauCeti.casimirElement`)"; scope paragraph 4761–4767 and contract entry 4979–4986 give Layer 5 as duals of `L(λ)` and cite the two declarations.
- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`" (lines 5040–5041). Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Scope paragraph: Tau Ceti's complete reducibility "for a Lie algebra with nondegenerate Killing form over a field of characteristic zero" (`TauCeti.exists_isCompl_of_isKilling`) | `sl₂`, `L(1) ⊗ L(1)`; negative control: abelian `K` acting on `K²` by `[[0,1],[0,0]]` | `4 = 3 + 1`, `L(2) ⊕ L(0)`, complement exists; abelian case: line `K·e₁` invariant, no invariant complement, Killing form `0` | holds with the stated hypothesis and fails without it; declaration's context is `[Field K] [CharZero K] [IsKilling K L]`, no algebraic closure, as the sentence says |
| Scope paragraph: "over an algebraically closed such field, the unique dominant integral highest weight of a finite-dimensional irreducible module" | `sl₂`, `L(n)` | highest weight `λ(h) = n ∈ ℕ`, one highest-weight line; declaration: `∃! lam, IsDominantIntegral b lam ∧ ∃ v, IsHighestWeightVector b lam v` under `[CharZero K] [IsAlgClosed K] [IsKilling K L]` | sentence and declaration agree |
| Contract entry: LieHighestWeight Layer 5, "for `λ` dominant integral, the dual of `L(λ)` is `L(−w₀λ)`" (used by ALS.F.7 (i)) | `sl₂`, `λ = n`; `GL₂`, `λ = (k, 0)` | `−w₀ n = n`, `L(n)` self-dual; README `λ^∨ = (−λ₂, −λ₁) = (0, −k)`, supplier `−w₀λ = −(0, k) = (0, −k)` | equal; supplier §5.1 states it for dominant integral `λ` over an algebraically closed field |
| Layer ALS.4 Dependencies: `TauCeti.casimirElement` (used by ALS.4.5) | `sl₂`, `κ(h,h) = 8`, `κ(e,f) = 4` | `Ω = h²/8 + (ef+fe)/4` on `L(n)`: `n(n+2)/8`; `⟨λ+ρ,λ+ρ⟩ − ⟨ρ,ρ⟩ = ((n+1)² − 1)/8` | equal; the definition is `∑ xᵢ yᵢ` over a basis and its Killing-dual basis |

The diff changes no statement; the rows of the previous review for the untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer ALS.F, Dependencies | LieHighestWeight (in RepresentationTheory), Layers 5, 7 and 9 | yes: `## Layer 5: opposition and invariant forms`, `## Layer 7`, `## Layer 9: reductive Lie algebras and gl_n` | yes: §5.1 dual of `L(λ)` equivalent to `L(−w₀λ)`; §7.1 centre and Harish-Chandra; §9.1 reductive irreducibles | agrees with the Needs line of ALS.F.7 |
| Layer ALS.4, Dependencies | LieHighestWeight, Layers 7 and 9 | yes | yes: dot action and central characters (Layer 7), reductive case (Layer 9) | agrees with the Needs line of ALS.4.5; Layer 5 no longer listed, and ALS.4.5 does not use it |
| Scope paragraph and contract entry | LieHighestWeight, Layers 5, 7 and 9 | yes | yes, as above; that roadmap's scope table gives its Layer 4 to the same two Tau Ceti declarations | "which LieHighestWeight also takes from Tau Ceti" is true of its scope table |

- Changed since `49e29ba`: 28 lines of the README in four passages (two Dependencies lists, the scope paragraph, the LieHighestWeight contract entry); `Suggested.lean` and the pins unchanged. No layer or item of the README at the merge base is removed or retitled; three headings added against it (ALS.4.14, ALS.4.15, ALS.6.5), none since `49e29ba`.
- Library declarations opened at the pin: 3, with their `variable` blocks. `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` (`TauCeti/Algebra/Lie/HighestWeight/Existence.lean`), `TauCeti.exists_isCompl_of_isKilling` (`TauCeti/Algebra/Lie/HighestWeight/CompleteReducibility.lean`, outside its algebraically closed section), `TauCeti.casimirElement` (`TauCeti/Algebra/Lie/UniversalEnveloping/Casimir.lean`). The seven Cartan-involution declarations the description's paragraph relies on were found at the pin as well.
- Source locators: none in the changed passages; no target of the seeded sample falls in them.
- Cross-roadmap citations resolved at this head: 3 rows above, and KTheoryLowDegrees §11.6 (on `main`, unchanged by this pull request) for N01.
- Title and description: the paragraph on this roadmap agrees with the head (`Suggested.lean` states `IsCartanInvolution.exists` and `IsCartanInvolution.conj` on `TauCeti.IsCartanInvolution` and defines no predicate; ALS.0.1 has its *In Tau Ceti:* line). The description is cut in the copy read; see the question.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses sorry` (lines 46 and 53).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`. The automatic checks all passed; the note on `import Mathlib` is not a remark.
- Overlap check: read PotentialAutomorphyInfrastructure, AutomorphicFormsOnReductiveGroups, AdelicAlgebraicGroups; nothing shared. No id of this roadmap is dropped by this or another open pull request; the other open revisions conflict with this pull request in other folders only.

Source independence: changed passages only; 0 source locators in them, 3 changed prose sentences read beside LieHighestWeight §5.1 and its scope table and the docstrings of the two Tau Ceti declarations, none shared; largest share ACC+23, 71 of 253 locators as counted at an earlier head; no layer added, removed or reordered since `49e29ba`, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961), used for boundary cohomology by Harder–Raghuram. Rests on the README's sources and on CG18, read.

## Not verifiable

- [Kos61]: no text was read; ALS.4.5 and ALS.4.14 cite it without a locator.
- The part of the description after the cut (its table of new units and whatever follows), and the description's counts over the whole pull request: not read, not recounted.

Automatic checks set aside as false positives: the citation search reports "IntegralHeckeAndGaloisDeterminants Layer 3" as found nowhere; the README writes "Layer 3a", which that roadmap has.

## Source issues

- none

## For the human reviewers

- none
