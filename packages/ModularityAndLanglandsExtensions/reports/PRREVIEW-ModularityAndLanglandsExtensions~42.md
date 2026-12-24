# Review of ModularityAndLanglandsExtensions (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 104 lines changed since `e08abbd`. All of them came in with the merge of `main` (new §§2.54 and 3.34, repointed supplier citations, the progress files, the `core` key); the pull request's own change to this folder is still the eleven citation lines that repoint AutomorphicGaloisRepresentationsPartII Layer AG2.6 to its §§AG2.6.11–AG2.6.13 and SerreModularityByCompatibleSystems Layer S7 to its §§S7.6–S7.7, and each still resolves and states what is used. There is no finding. Two small corrections remain, both on untouched text from `main` and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: §1.2 cites AutomorphicFormsOnReductiveGroups §5.8 and an anchor `#anemic-eigensystems` for the shared eigensystems, which are that roadmap's §5.8a

A reader who follows the link in the body of §1.2 (README line 172) or the needs item "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems" (line 205) reaches §5.8, "Residual and torsion Hecke eigenclasses", or no anchor at all: that README has no `anemic-eigensystems` anchor, and the anemic eigensystems with their agreement relation are defined in §5.8a, "Universal anemic presentation and eigensystems", with the Galois eigensystems in §5.8b. The smallest change is to cite §§5.8a–5.8b and link the heading of §5.8a. The pull request does not change this text, which is `main`'s; it is for a separate pull request.

## C02 — Untouched text: the needs lines of §§5.7 and 5.8 cite EnhancedDerivedSheaves E5 for stable categories and Ind-completion, which that roadmap states in §E0.4 and Layer E5:presentability

EnhancedDerivedSheaves has no layer called E5 alone: its layers are E5:abstract, E5:presentability, E5:descent and E5:spectra-comparison. Ind-completion and compact generation are its §E5:presentability.1 and stability is its §E0.4; the needs line of §5.9 already cites "E5:presentability and E5:abstract". The smallest change is "EnhancedDerivedSheaves E0 and E5:presentability" in the needs line of §5.7 (line 2719) and "EnhancedDerivedSheaves §E0.4 and E5:presentability" in that of §5.8 (line 2761). These clauses are `main`'s; the pull request edits other words of the same two lines.

## Previous findings

The previous review, of `e08abbd`, had no finding (no R item). Its small corrections and format note:

- C01 — not repaired: "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems" still stands at lines 172 and 205; untouched text, carried as C01.
- C02 — not repaired: "EnhancedDerivedSheaves E0 and E5" (line 2719) and "EnhancedDerivedSheaves E5, stable categories and Ind-completion" (line 2761) still stand; untouched clauses, carried as C02.
- N01 — repaired: the supplier contracts now have "From LocalGaloisDeformationRings, §§3.4, 3.10 and 6.8" (line 3091), which came with `main`'s §2.54.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.54 Check, `ρ̄=1⊕ω̄⁻¹` over `ℚ_p` | lift `1⊕ε⁻¹`, `HT(ε)=−1` | weights `0` and `−(−1)=1`, so `{0,1}`, distinct; sum of two crystalline characters | regular, diagonalizable, as stated | none |
| §2.54 route, twist with trivial reduction | units of `K_n`, residue field of size q | `ū^{q−1}=1`, so `∏σ(u)^{(q−1)m_σ}` reduces to 1; with `ε∘Art(u)=N(u)` (geometric Frobenius) the weight at σ moves by `−(q−1)m_σ` | sign agrees with the Conventions | none |
| §2.54 Check, weights `(b,b)` on `ℚ_{p²}` | `n=2`, `K=ℚ_p` | on units `(u·σ(u))^{−b}=N(u)^{−b}`; `p` is fixed by σ, so the character is σ-invariant and its induction is reducible | as stated | none |
| §3.34 first Check | `a=1,2,3`; `σ=±1` | `a=1`: `⌊1/2⌋=0`, `⌊−1/2⌋=−1`, values `1, −1`, i.e. σ; `a=2`: `(−1)^{±1}=−1` both; `a=3`: `1+(−2)=−1`, opposite values | as stated | none |
| §3.34 Check `g=k=2`, `ψ=1⊕δ₁⊠R[2]` | dimension, product | `1+2·2=5=2g+1`; value on `δ₁⊠R[2]` is `(−1)^δ=−1`; product 1 forces `−1` on `1` | as stated | none |
| §3.34 dimension count | cases (2), (3) | (2): `2g−2k+1+1+2a−1+2Σa_i=2g+1` gives `Σa_i=k−a`; (3): `Σa_i=k−a−1` | `σ′` as stated | none |
| §3.34 Check `g=k=1`, `ψ=1⊕sgn⊕sgn` | `(η₁,η₂)=(1,sgn)` and `(sgn,1)` | first: `ε₁ε₂=δ`, `ε₂ε₃=1`, product 1 gives `(1,δ,δ)`; second: `ε₂ε₃=σ′(−1)²=δ`, `ε₁ε₂=δ`, product 1 gives 1 on `1`, δ on both `sgn` | the two labellings agree | none |
| §§5.7–5.9, contracts ← AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13 (the pull request's lines) | headings at this head | AG2.6.11 "Relative Fargues–Fontaine curves and degree-one divisors", AG2.6.12 "Bundle strata, lisse categories and the geometric Hecke action", AG2.6.13 "The parameter stack and geometric spectral action": the three titles the lines quote | resolve | none |
| Boundary sentence ← SerreModularityByCompatibleSystems §§S7.6, S7.7 (the pull request's line) | headings at this head | S7.6 "Khare's weight-one descent"; S7.7 "Odd Artin representations come from weight one" | resolve | none |
| §1.2 ← AutomorphicFormsOnReductiveGroups §5.8 | headings and anchors | §5.8 is torsion eigenclasses; eigensystems are §5.8a; no `anemic-eigensystems` anchor | wrong pointer (untouched) | C01 |
| Headline §4.34 `satoTate_elliptic` (unchanged) | `f=1` | `(2/π)∫₀^π sin²θ dθ=(2/π)(π/2)=1` | probability measure; elaborates | none |

The rows of the previous review for untouched statements stand as in the previous review, of `e08abbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.15 | ArithmeticGaloisRepresentations §7.4 | yes, "Polarised representations, `𝒢_n` and oddness" | yes: the map `𝒢_n → GSp_{2n}` | from `main` |
| §2.15 | DeformationAndDerivedPatchingAlgebra Layers 7–9 | yes: "Finite complexes, signed duality and coefficient towers", "Simultaneous patching of complexes, rings and actions", "Codimension, canonical duality and support transport" | yes: the patching and support inputs of the ordinary lifting argument | untouched clause of a line `main` changed |
| §2.17 | ArithmeticGaloisRepresentations §7.4 | yes | yes | from `main` |
| §2.17 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | as in the previous review | untouched clause |
| §2.19 (higher-prime extension) | ModularCurves §§0.5, 5.3 | yes: "Effective descent and spreading out", "The twisted curve `Y(ρ)`" | yes | from `main` |
| §2.23 | EllipticCurveModularityImaginaryQuadratic §0.2 | yes, "Discriminants and coupling" | in part: its fixed-pairing twist is stated for p ∈ {3, 5}; the general q ≥ 3 curve is ModularCurvesPartII §§5.13–5.14 | untouched line |
| §2.23 | ModularCurvesPartII §§5.13–5.14, 4.10, 6.4–6.5 | yes: "The fixed-pairing compactified curve", "Compactified twisted curves `X(ρ)`", "Geometric connectedness of a fixed-pairing curve", "The analytic comparison for a symplectic twist", "Geometric irreducibility of the twisted curve" | yes: the paired compactification, its connectedness and the comparison | untouched line |
| §2.23 | ModularCurves §§0.5, 5.2–5.3 and Layer 10 | yes: "Effective descent and spreading out", "Full ordered bases and fixed pairing", "The twisted curve `Y(ρ)`", "compactified coarse curves over `ℤ[1/N]`, cusps, and the Shimura covering" | yes | untouched line |
| §2.23 | ModularForms Layer 10B | yes, "Compact-Riemann-surface cohomology" | yes: the genus and the Riemann–Hurwitz formula for `X(Γ) → X(1)`, which give 1 + 168/12 − 24/2 = 3 at q = 7 | untouched line |
| §2.54 | PadicHodgeTheory §§3.3–3.6 | yes | yes: Fontaine's functors, crystalline classification, labelled characters | from `main` |
| §2.54 | LocalGaloisDeformationRings §§3.4, 3.10, 6.8 | yes | yes: fixed-type rings, regular crystalline generic fibres, the connects relation | from `main` |
| §3.2 | AutomorphicSpectralTheory Layer 6 | yes, "Paley–Wiener theory and trace distributions" | yes: trace distributions | from `main` |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §§2.17, 11.0a–11.0c, 11.0d, 11.0g, 4.7, 4.10, 5.2, 6.18 | yes: "Twisted weighted orbital terms and weighted distributions", the weighted fundamental lemma and the two stabilizations, the unitary and the symplectic/orthogonal local classifications, smooth transfer, the twisted fundamental lemma, the Rankin–Selberg intertwiner normalization, Kottwitz's stabilization | yes | untouched clause |
| §3.3 | AutomorphicSpectralTheory §2.1 | yes, "Local standard intertwining operators" | yes | from `main` |
| §3.3 | AutomorphicLFunctionsAndLocalFactors Layers AL.4 and AL.3 | yes: "Parameters and local determinant comparisons" (AL.4.1, Satake factors), "Rankin–Selberg theory and function-field factors" (AL.3.6, poles and functional equations) | yes: the unramified Euler factors and the Rankin–Selberg continuation and poles | untouched clause of a line `main` changed |
| §3.34 | EndoscopicTransferAndUnitaryTraceComparison §§11.0g, 11.0h | yes | yes: local and global symplectic/orthogonal classification | from `main` |
| §3.34 | MetaplecticAutomorphicForms §§3.12, 5.6 | yes: "Kudla's Jacquet filtration", "Global theta lift" | yes | from `main` |
| §5.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes, as in the previous review | the pull request's |
| §5.7 | EnhancedDerivedSheaves E0 and E5 | E0 yes; no layer "E5" alone | Ind-completion is E5:presentability.1 | untouched clause: C02 |
| §5.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | the pull request's |
| §5.8 | EnhancedDerivedSheaves E5 | as above | no: C02 | untouched clause |
| §5.8 | LanglandsParameterStacks, SmoothRepresentationsOfLocalGroups, SchemeAndStackFoundations, ReductiveGroupsPartII, ClassFieldTheory items | yes | as in the previous review | untouched clauses |
| §5.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes | the pull request's |
| Downstream consumers | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§1.2, 5.2 | yes | §1.2 cites §2.54 for the lift | from `main` |
| Downstream consumers | LevelOneAutomorphicFormsForClassicalGroups §§1.8, 3.9, 3.11–3.12 | yes (3.11, 3.12 are bold labels) | yes | from `main` |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13; SerreModularityByCompatibleSystems §§S7.6, S7.7 | yes | yes | the pull request's |

- Scope of the change since `e08abbd`: 104 lines in `README.md`, `PROGRESS.md`, `STATUS.md` and `metadata.toml`, all brought by the merge of `main`. Against the merge base the pull request still changes 22 lines of the README only (eleven citations), no heading, statement, Check or Lean declaration; all 6 layers of the merge base are kept.
- Cross-roadmap citations resolved at this head: the 5 ids of the pull request's lines and 17 ids on the lines `main` changed (the table above).
- Source locators checked against the text: none new on the pull request's lines; the seeded sample (15 targets) lies outside the changed passages; the README flags no locator as unverified. The Checks of §§2.54 and 3.34 were recomputed (rows above).
- Library declarations opened: none; `Suggested.lean` is unchanged (3 declarations; the elaborated type of `satoTate_elliptic` carries `[E.IsElliptic]` and the non-CM hypothesis as §4.34 states them).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. Dependency check: `depcheck: 116 roadmaps, 566 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- The pull request's text: the sentence of **Citations** ("In the other changed READMEs only citations change") describes this folder's change; "91 READMEs and 15 `Suggested.lean` files" agrees with the diff against `main` at this head (91 and 15). `metadata.toml` has `core = true` (from `main`).
- Other open revisions of this README: one merges cleanly with this head; the other conflicts only in another folder (PeriodsAndSpecialValues), and the description's shared-folder list names it for this folder with the order rule.
- Filed text: none found.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. The relative curves, Hecke categories, parameter stack and spectral action that the pull request's lines cite are stated once, in AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13, and this roadmap owns only the comparisons of §§5.7–5.9.

Source independence: changed passages only. The pull request's 11 lines swap supplier ids and add no prose; no passage of a source to compare. No layer is added, removed or reordered, so the arrangement was not compared. The text of §§2.54 and 3.34 is `main`'s and was not compared with its sources in this round.

Research link: the headlines are Sato–Tate for non-CM elliptic curves over ℚ (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric powers to rank five (Newton–Thorne, 2020–2022) and Ramanujan for Bianchi forms (Boxer–Calegari–Gee–Newton–Thorne, 2023). The changed §§5.7–5.9 compare with Fargues–Scholze's geometrization. Rests on the README summary and its sources.

Scope: mainstream mathematics — number theory. Sato–Tate: Barnet-Lamb–Geraghty–Harris–Taylor, Publ. RIMS 47 (2011), verified on the publisher's page. Symmetric powers: Newton–Thorne, Publ. IHÉS 134 (2021), and Bianchi Ramanujan: Boxer–Calegari–Gee–Newton–Thorne, arXiv "accepted version"; venues as the README gives them, not opened. No cited work is the pull request author's. The pinned library already proves a conditional form of §4.34.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- The Mœglin–Renard and Emerton–Gee locators of §§3.34 and 2.54 (text from `main`) were not opened at their pages in this round; only the Checks were recomputed.
- The Khare–Wintenberger locator under "Field and weight boundaries" and the Fargues–Scholze locators of §§5.7–5.9: the texts are not in the sources cache, and the change does not touch these locators.
- The journal of Newton–Thorne II and of Boxer–Calegari–Gee–Newton–Thorne: the arXiv pages say "accepted version" without naming the journal.

## Source issues

- none

## For the human reviewers

- none
