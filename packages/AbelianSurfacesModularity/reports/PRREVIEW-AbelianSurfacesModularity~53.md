# Review of AbelianSurfacesModularity (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review found no blocking point. The 66 lines changed in the folder since 5ec944d all come from the merge of `main` (section-level citations of AutomorphicLFunctionsAndLocalFactors, and the generated progress and status files); the pull request's own change is still the two citation refinements in §7.1, and the cited supplier sections state what is used. There are no small corrections and two continuing format notes, neither blocking. The publication status of the main source remains for a human to weigh.

## N01 — §7.1 still mixes the precise section citation with its layer citation

In TauCetiRoadmap/AbelianSurfacesModularity/README.md, the paragraph of §7.1 at line 872 first cites AutomorphicGaloisRepresentationsPartII §AG2.0.4 and later says “AG2.0 matches”. Both resolve, and the matching at places not above p is stated in §AG2.0.4 itself; writing §AG2.0.4 there too would make the paragraph agree with its *Needs:* line.

## N02 — Untouched text: line-number locators in README.md Layers 7–9, supplier contracts and References

TauCetiRoadmap/AbelianSurfacesModularity/README.md keeps 21 locators by line of a text extraction (for example “line 9896” at line 866) and line numbers of library files (for example “(line 95)” at line 1102). A reader of the cited editions cannot find the former, and the latter drift with the library; a separate change could keep the source's own theorem or section number and the declaration's name and file alone.

## Previous findings

The review of 5ec944d had no R-numbered findings.

- N01 — not repaired: §7.1, line 872, still reads “AG2.0 matches” after §AG2.0.4; kept as the format note above.
- N02 — not repaired: the extraction-line and library-line locators remain (lines 866, 889, 1102); the text is unchanged from `main`, and the note above is for a separate change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 uniqueness of the normalized isobaric sum, by AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | r=1 cuspidal Π on GL₄ against r=2, π₁, π₂ on GL₂ | constituent multisets {Π} (size 1) and {π₁\|det\|^(−1/2), π₂\|det\|^(−1/2)} (size 2); shift (1−2)/2=−1/2 as §AL.4.2.3 states | multisets differ, so no r≥2 witness; agrees | none |
| §7.1 parity and parallel weight, by AutomorphicGaloisRepresentationsPartII §AG2.0.4 | K totally real quartic, ψ=‖·‖⁻²; K quartic CM with exponents 0, 1 | totally real: a_τ=2 at four embeddings, 2a_τ=4=wt, even; CM: 0+1=1=wt, nonparallel | agrees with the supplier's `a_τ+a_τ′=wt` with c=id | none |

The rows for the untouched statements stand as in the previous review, of 5ec944d.

- Changes since 5ec944d: 66 lines in three files, all brought by the merge of `main`: 9 README lines turn layer citations of AutomorphicLFunctionsAndLocalFactors into §AL.2.4.1, §AL.3.7.2, §AL.4.2.1 and §AL.4.2.3; the progress and status files are generated. Against the merge base 47be388 the folder differs by 2 insertions and 2 deletions, both in §7.1. No layer, section, target, declaration, source or supplier added or removed.
- Source locators newly checked: 0; none of the 15 seeded targets lies in a changed passage, and no source citation changed.
- Supplier sections opened at this head: AutomorphicGaloisRepresentationsPartII §§AG2.0.4 and AG2.P.2; AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.7.2, AL.4.2.1 and AL.4.2.3 (all six headings exist and state what is used).
- Library declarations newly opened: 0; Suggested.lean declares nothing (45 lines, a docstring naming the headlines that are not statable), so the signature and one-tactic probes have no subject.
- Automatic checks: every check passed, the targeted build, the dependency check, the section check and the supplier-gap check included; none set aside. Direct elaboration of Suggested.lean: no output, no error.
- Pull request text: “In the other changed READMEs only citations change” describes this folder; the stated totals, 91 READMEs, 15 Suggested.lean files and the classification file, match the diff against `main` at this head; nothing else outside `TauCetiRoadmap/` changes.
- Overlaps: the other open pull request that changes this roadmap merges cleanly with this one; no cited id is dropped or defined only by an open revision. The two supplier ids added twice (AdicSpacesPartII R0.23, ReductiveGroups 3A.8) are not cited by this roadmap, and the description states that the second to merge renumbers.
- Filed text: none found.

Dependency check, run again:

```text
depcheck: 169 roadmaps, 1197 edges, 0 problem(s)
```

Section check, run again:

```text
sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)
```

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | `a_τ+a_τ′=wt` with c=id for totally real F₀, wt even; local matching at v∤l; de Rham with stated Hodge–Tate numbers. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes | yes | Finite-extension comparison and commuting idempotent images give de Rham for the character summand. |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | Almost-everywhere equality determines the multiset of cuspidal constituents with multiplicities and norm twists. |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.3 | yes | yes | Exterior-power factor after an established transfer; shifts (1−n_i)/2 on each constituent. |
| §0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes | Transport of local factor comparisons through duals, Frobenius conventions and normalization shifts. |
| §0.3 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | Global Godement–Jacquet integrals, continuation and functional equation for unitary cuspidal π on GLₙ. |
| §7.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | As for §0.1. |
| §0.1 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | yes | yes | §5.6 defines the Euler polynomial on inertia invariants of H¹ with geometric Frobenius; §6.10 gives the strictly compatible system of Hⁱ = ΛⁱH¹ over a number field. |
| §0.1 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes | Layer R28.4 (R28.4.5–R28.4.7): semisimplicity, Tate conjecture and the isogeny criterion, behind isogeny invariance of the notion. |
| §0.1 | AbelianSchemesAndArithmeticModuli A5.7 | yes | yes | Degree-one realization conventions: H¹_ét = V_ℓ(A)^*, cohomological multiplier χ_ℓ⁻¹. |
| §0.1 | EllipticCurveModularity R29.6 | yes | yes | Layer R29.6: modularity and analytic continuation for elliptic curves over ℚ, the witnesses π_(E_i) of the product example. |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | yes | Constructs Kim's exterior-square transfer GL₄→GL₆ and the rank-four transfers for unitary cuspidal inputs over a number field. |
| §0.1 | ModularityAndLanglandsExtensions §1.11 | yes | yes | Ramakrishnan's isobaric π⊠π′ on GL₄ with Rankin–Selberg factors at every finite place. |
| §0.3 | GSp4NonregularModularityLifting §§2.5, 2.6 and 2.9 | yes | yes | §2.5 attaches ρ_π to ordinary weight-two π, multiplier ε⁻¹; §2.6 keeps monodromy for pure general type; §2.9 is the comparison at v above p. |
| §0.3 | EndoscopicTransferAndUnitaryTraceComparison §11.1 | yes | yes | General-type transfer between GSp₄ and GL₄ over a number field, with the pole alternative. |
| §0.3 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | yes | yes | As for §0.1; §6.10's strict compatibility carries the comparison to every ℓ. |
| §0.3 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes | Layer R28.4 gives semisimplicity of V_ℓ(A); the route of 0.3 does not name it, the Needs line lists it. |
| §0.3 | AutomorphicFormsOnReductiveGroups §§2.3–2.7 | yes | yes | Real induction, discrete series, archimedean parameters and explicit GL₂ modules: the archimedean parameter that gives Γ_ℂ(s)². |
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 | yes | yes | §3.28 covers k_v = l_v = 2 (condition k_v ≥ l_v ≥ 2) over totally real F; §§3.9, 3.26 give the GL₄ transfer matching rec_GT at every finite place. |
| §0.3 | ArithmeticGaloisRepresentations §5.3 | yes | yes | Recognition of continuous representations from a dense subset, used for the semisimple ρ_(π,p). |
| §7.3 | SatoTateGroups §§8.7, 9.7, 9.8 and 9.10 | yes | yes | §8.7 Galois endomorphism type; §9.7 the 52-group dictionary in dimension 2; §9.8 the 34 types over ℚ; §9.10 supplies the hypotheses of §9.7 for g ≤ 3. |
| §7.3 | SerreModularityByCompatibleSystems `S7/regular-compatible-systems` | yes | yes | Odd, irreducible, regular rank-two compatible systems of G_ℚ come, after a twist, from a newform; weights {0,1} are regular. |
| §7.3 | AutomorphicGaloisRepresentations §§3.7 and 3.11 | yes | yes | Carayol's Theorem B and the representation dictionary: local factors of the newform's representation at finite places. |
| §7.3 | NeronModelsAndSemistableAbelianVarieties §6.10 | yes | yes | Strictly compatible system of H¹ at every finite place. |
| §7.3 | EllipticCurveModularity R29.6 | yes | yes | Layer R29.6: modularity of the elliptic factors over ℚ. |
| §7.3 | EllipticCurveModularityPartIIGL2TypeAbelianVarieties §3.6 | yes | yes | Every ℚ-simple GL₂-type A is a quotient of some A_f, f a weight-two newform on Γ₁(N_f). |
| §7.3 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes | Layer R28.4: End ⊗ ℚ_ℓ is the commutant of Galois, so endomorphism idempotents cut the rank-four system as §7.2 says. |
| §7.3 | ModularityAndLanglandsExtensions §§1.9 and 1.11, and “Automorphic induction and its cuspidality criterion” | yes | yes | §1.11 and the automorphic-induction heading serve type E[D_n]; §1.9 (odd Artin over totally real fields) exists, and the route of 7.3 does not name it. |

Overlap check: read the scope of GSp4NonregularModularityLifting (nonregular attachment and lifting), OrdinaryAutomorphicFormsAndModularityLiftingPartII (ordinary R=T and reasonableness), ModularityAndLanglandsExtensionsPartII (symmetric powers) and EllipticCurveModularityImaginaryQuadratic (elliptic modularity); AbelianSurfacesModularity keeps the 2–3 switch and the surface applications; nothing shared.

Source independence: changed passages only; 0 passages with source wording changed, 0 sources newly compared. Largest locator share remains BCGP25 as the earlier full review recorded; no layer was added, removed or reordered, so the contents were not compared again.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as an earlier review read it.

Scope: mainstream mathematics — number theory. Headlines: Boxer–Calegari–Gee–Pilloni, arXiv:2502.20645v1 (2025), a preprint, counted with refereed literature stating its notions: the same authors' potential modularity paper (arXiv listing: to appear in Publ. Math. IHÉS, 2021) and Thorne, Math. Z. 285 (2017). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- No fingerprint report was available for this head; the kinds given in the pull request's fingerprint-change record and the description's fingerprint totals were not verified.
- KIS99, THORNE17 and FC90 are settled as uncertified; no changed passage rests on their texts.

## Source issues

- none

## For the human reviewers

- BCGP25, the source with the largest share of the locators and the carrier of the headline theorems, is cited as arXiv v1 (2025); the README's References (line 1259) give no journal reference for it.
