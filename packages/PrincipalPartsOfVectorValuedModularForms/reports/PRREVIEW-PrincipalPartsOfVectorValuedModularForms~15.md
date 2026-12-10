# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 8e694e0)

**Verdict:** accepted

**Summary.** Accepted: no finding. The 33 changed lines repair the two small corrections and three format notes of the previous review and introduce no new problem: the provider table and dependency paragraph of §4.3 now name the specialized finite kernels of §§4.4 and 4.6, the summary and the Lean docstring mention Layer 4, and the library files named in §4.4 exist at the pins with the declarations cited. One format note remains, not blocking; the questions left to the human reviewers are unchanged.

## N01 — Two spacing slips in the description

The description reads "Gannon Theorems3.2 and3.3" (spaces missing before the numbers) and "review7587519267". The README itself no longer has such slips.

## Previous findings

- none: the previous report, of `09cc951`, had no finding (R). Its other remarks at this head:
- C01 (previous) — repaired: the description opens "This pull request adds the roadmap PrincipalPartsOfVectorValuedModularForms: README, Suggested.lean with five principal headline targets … and metadata" and says "Layer 4 has no Lean statements in this PR".
- C02 (previous) — repaired: §4.3 has the row "Specialized finite kernel | This roadmap §4.4 when Γ(n)⊆kerρ; §4.6 when a normal finite-index H≤kerρ is supplied", and its dependency paragraph reads "finite kernel (general §2.1, or the independently qualified specializations of §§4.4/4.6)".
- N01 (previous) — repaired: the summary ends "Layer 4 gives auxiliary bounded-space parameterization and finite equality … it does not assume the general index formula"; the module docstring says the same and that these targets are not Lean statements.
- N02 (previous) — repaired: §4.5 reads "the general finite-kernel theorem of §2.1 or a fitted modular linear differential equation"; §4.4 reads "VectorValuedModularFunctions' headline `compare_via_scalar_sturm` is not a supplier"; `IndexBasic` now occurs only in and after the module table that introduces it.
- N03 (previous) — repaired: "Layers 1–3", "Section 4.6", "§§1.1, 4.1, 4.5"; the four library files of §4.4 carry their full paths.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §4.3 new row and paragraph: §§4.4/4.6 give a finite `ker P_λ` without §2.1 | trivial ρ, n=1 (H=SL₂(ℤ), w=1, I=1), m=1: k=0, λ=0; k=12, λ=0 | k=0: K=12, B=1; F=O(q) gives ΔF=O(q²), zero by the key; `M^1_0=0`. k=12: K=24, B=2; `{h∈M_24, h=O(q²)}=ℂΔ²`, so kernel `ℂΔ=M^1_12` | holds; finite kernel from the Sturm key alone, agreeing with §1.1 |
| Summary sentence "does not assume the general index formula" | same instances | only the native bound `floor(K·I/12)` and §1.1 were used above; no index or bijective exponent | holds |

The diff changes no statement; all other rows stand as in the previous review, of `09cc951`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 | VectorValuedModularFunctions, headline `compare_via_scalar_sturm` | yes, open head (`Suggested.lean`) | yes | cited only to say it is not a supplier; it is a theorem with omitted proof there |
| §4.3 (new row, paragraph) | this roadmap §§2.1, 4.4, 4.6 | yes | yes | §4.4 requires Γ(n)⊆ker ρ, §4.6 a normal finite-index H≤ker ρ, as the row says |
| Scope (respaced line) | VectorValuedModularFunctions §3.2 | yes, open head | yes | "Augmented principal part, including exponent zero" |

- Source locators checked: none in the changed passages (they add no source citation); the new row of §4.3 rests on §§4.4 and 4.6, verified in the previous review.
- Library declarations opened at the pins for the completed file paths: Mathlib `NumberTheory/ModularForms/Discriminant.lean` (`ModularForm.discriminant_ne_zero`, `CuspForm.discriminant`, `ModularForm.discriminant_qExpansion_coeff_one`); Tau Ceti `NumberTheory/ModularForms/WeakForm.lean` (`TauCeti.exists_modularForm_coe_eq_iff`), `MulDiscriminant.lean` (`ModularForm.discriminant_slash`), `QExpansion/Laurent.lean` (`laurentQExpansion_pnat_mul`, `_mul`, `_pow`), `SturmBound.lean` (`sturm_bound_finiteIndex_SL2Z`, `sturmCoeffsₗ_injective`, `finiteDimensional_modularForm_finiteIndex`). All exist in the files named.
- Cross-roadmap citations resolved in the changed passages: 2 (table above), both at the open head of VectorValuedModularFunctions.
- Dependency check: `depcheck: 30 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration of `Suggested.lean`: eight `sorry` warnings, no error; no `set_option`. The change to the file is three docstring lines; no signature changed.
- The pull request's text against the head: title and six paragraphs read; no sentence contradicted (one format note). The depends-on block lists both open suppliers.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open), ModularFormsPartII and NoncongruenceModularForms (main); nothing shared. The change adds no object; ownership stands as in the previous review, and no other open pull request changes this folder.

Source independence: changed passages only; 5 passages compared with 2 sources (the summary sentence, the new row and paragraph of §4.3, the reworded sentences of §§4.4–4.6, the docstring lines, against Gannon2013 and BantayGannon2007), none shared: neither source treats this material. Largest share Gannon2013, 26 of 27 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head instead, without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.4 and 4.6 as process residue; there the word means a finite list of integer candidates, a mathematical object, not the project's target catalogue.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p. 10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p. 22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Scope: Layer 4 (§§4.1–4.6, about a third of the README) states no source theorem; its targets are derived in the README from the native Sturm bound and linear algebra, with Gannon cited for inputs only.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the README consumes two roadmaps that are still open pull requests, VectorValuedModularFunctions and ModularCovariantDifferentialEquations; the description's depends-on block lists both.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
