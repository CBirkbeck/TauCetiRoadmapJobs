# Review of AbelianSurfacesModularity (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `6844336`, together with the pull request's title and description. The four changed *Needs:* lines now cite PotentialAutomorphyInfrastructurePartII by the ids its headings carry (§§0.9, 5.2 and 5.4), and each cited section exists and states what is used; the folder is accepted with no finding. There is no small correction and there are two format notes (line-number locators, carried from the previous review, and the old `PL.0`/`PL.4` labels that remain beside the new ids), neither blocking; one scope fact is left for the human reviewers.

## N01 — README, line-number locators in Layers 7 to 9, the library contracts and the References

Twenty-nine lines still cite a line of a text extraction ("BCGP25 §10.1, pp. 209–210, line 9714") or give a line number after a library file. A reader holding the arXiv version cannot resolve the first kind and the second drifts with the next commit. Dropping the line numbers and keeping the theorem, section, page, declaration and file fixes both.

## N02 — The same three supplier sections are cited under two numberings

The *Needs:* lines of §§2.3, 2.5, 3.1 and 3.2 now cite PotentialAutomorphyInfrastructurePartII §§5.2, 5.4 and 0.9, while the statement of §2.3 (line 283), the route and the parenthesis of §2.5 (lines 317 and 329), Scope and ownership (line 1086) and the supplier contract (line 1167) still say `PL.4`, `PL.4/relaxed-adequacy` and `PL.0` for the same sections. The old labels resolve only through that roadmap's table of former numbering. Writing §5.2, §5.4 and §0.9 there too would give one name each. The title cited with §0.9, "Soluble base change and descent of automorphy", is "… descent of polarized automorphy" in the supplier's heading.

## Previous findings

The previous report has no finding (R). Its one remark:

- N01 (line-number locators) — not repaired: the same kind of locator stands on 29 lines, none of them changed since; written again as N01 above.

## Supplier citations of the changed sections

The change replaces four citations of PotentialAutomorphyInfrastructurePartII (the first three rows, and §0.9 twice); the other citations of the four *Needs:* lines are untouched, and their headings were resolved again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | PotentialAutomorphyInfrastructurePartII §5.2 | yes, on `main` and at this head: "5.2 Strong residual oddness at a real place (`p = 2`)" | yes | `k` perfect of characteristic 2, `n` even, `F` imaginary CM, `ρ̄` absolutely irreducible: covers `k` finite, `n = 4`. Former label PL.4/strongly-residually-odd maps to §5.2 in the supplier's table. |
| §2.3 | PotentialAutomorphyInfrastructurePartII §5.10 | yes | yes | the diagonal test: `r̄(c_v) = (ψ(c_v)J⁻¹, 1)j`, odd iff `ψ(c_v)J⁻¹` is not alternating; unchanged citation. |
| §2.5 | PotentialAutomorphyInfrastructurePartII §5.4 | yes: "5.4 Adequacy relaxed to the vanishing of `H¹(H, ad)`" | yes | defines relaxed-adequate for finite `H ⊂ GL_n(k)`, `k` containing the eigenvalues, and proves adequate ⇒ relaxed-adequate: the two things §2.5 and the contract consume. PL.4/relaxed-adequacy maps to §5.4. |
| §2.5 | OrdinaryAutomorphicFormsAndModularityLiftingPartII §1.3 | yes: "1.3 Weak adequacy with the full adjoint, and near adequacy" | yes, as read in the earlier reviews | unchanged citation. |
| §2.5 | ArithmeticGaloisRepresentations §7.9 | yes: "7.9 Adequate subgroups" | yes, as read in the earlier reviews | unchanged citation. |
| §§3.1, 3.2 | PotentialAutomorphyInfrastructurePartII §0.9 | yes: "0.9 Soluble base change and descent of polarized automorphy" | yes | `M/F` soluble Galois, `M` CM or totally real, `r|G_M` irreducible: automorphy of `(r, µ)` iff that of the restriction. Image `A₅(b)` on `G_E` is absolutely irreducible, so the hypothesis holds. PL.0/soluble-descent maps to §0.9. |
| §§3.1, 3.2 | GL2ModularityLifting §1.7 | yes: "1.7 Soluble extensions with prescribed completions" | yes, as read in the earlier reviews | unchanged citation. |
| §3.1 | GL2AutomorphicRepresentationsAndTransfer R17.5.4 and R17.5.11 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.1 | ModularityAndLanglandsExtensions §§1.9, 1.11, 1.13 and "Automorphic induction and its cuspidality criterion" | yes (the last a titled unit without an id) | yes, as read in the earlier reviews | unchanged. |
| §3.1 | OrdinaryAutomorphicFormsAndModularityLifting §2.16 | yes: "2.16 Dyadic Hida families through parallel weight one" (added by this pull request) | yes, as read in the earlier reviews | unchanged. |
| §3.1 | AutomorphicGaloisRepresentationsPartII AG2.2 and AG2.5 | yes (layers) | yes, as read in the earlier reviews | unchanged. |
| §3.1 | ArithmeticGaloisRepresentations §§7.3, 7.6, 7.9–7.11 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.2 | GSp4NonregularModularityLifting §§2.5–2.6 and 11.2–11.6 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.2 | ArithmeticGaloisRepresentations §7.13 | yes: "7.13 Integral enormousness for `GSp₄`" | yes, as read in the earlier reviews | unchanged. |
| §3.2 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.2 | SatoTateGroups §§9.1–9.4 and 9.10 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.2 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.2 | ModularityAndLanglandsExtensions §3.26 | yes | yes, as read in the earlier reviews | unchanged. |
| §3.2 | AbelianSchemesAndArithmeticModuli A3.11 and A6.34 | yes | yes, as read in the earlier reviews | unchanged. |

## Verified sound

The diff changes no statement; the rows are for the statements the changed lines cite for.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3: oddness iff `A·J` has a non-zero diagonal entry, against §§5.2 and 5.10 of the supplier | the four involution representatives of §2.3, `J` antidiagonal identity in characteristic 2 | `A₁J` row 1 = e₁+e₄, entry (1,1) = 1, rank(A₁−1) = 1: odd. `A₂J` (1,1) = 1, rank 2: odd. `A₃` (two blocks): `A₃J` rows e₃+e₄, e₃, e₁+e₂, e₁, diagonal 0, rank 2: not odd. `1·J`: diagonal 0 | true | none |
| §2.3: `A₃` is symplectic | `A₃JᵗA₃` | rows e₄, e₃, e₂, e₁, equal to `J` | true | none |
| §2.5 against the supplier's §5.4: relaxed adequacy holds, adequacy fails | exact sequence `k → ad → ad/k` for `A₅` | `H¹(k) = 0`, `Hⁿ(ad) = 0` for n > 0 (ad projective), so `H¹(ad/k) ≅ H²(A₅, k) = Hom(C₂, k)`, dimension 1 | true; agrees with BCGP25 Lemma 8.2.2 and Remark 8.2.3 | none |
| §2.5: degenerate control | `H = 1` on `k²` | `H¹(1,k) = H¹(1,ad) = 0`; semisimple span `k·I` of dimension 1 < 4, trace condition fails on trace-zero lines (the supplier's own Check gives `tr W = 0`) | both conditions fail, as the Check says | none |
| §§3.1, 3.2 against the supplier's §0.9 | hypothesis `r|G_M` irreducible | `ρ̄(G_E) = A₅(b)`, order 60, acting absolutely irreducibly on the 4-dimensional module (Brauer character 4, −1, −1, 1), so every lift restricted to `G_E` is irreducible | hypothesis met | none |
| Title and description: the counts | merge base `66d1f26` against this head | 51 `README.md` and 7 Lean files changed, all in the pull request's roadmap folders; 139 gap slugs gone, in 27 folders, none added; 121 + 18 = 139; this folder 10 slugs → 0 | consistent | none |
| Description: the sentences on this roadmap and on the merge of `main` | the live description | the line-by-line merge sentence ("each of those lines has this pull request's text with main's citation") holds for the four changed lines: each keeps this pull request's citations and carries `main`'s §-ids | agrees | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `6844336`.

- Source locators checked against the text: 3, for the sampled §2.5, whose *Needs:* line changed. BCGP25 Definition 5.3.3 and Remark 5.3.4, p. 120 (BCGP25 lines 5426–5437); Lemma 8.2.2 and Remark 8.2.3, p. 182 (BCGP25 lines 8391–8406). The other sampled targets do not fall in the changed lines.
- Cross-roadmap citations resolved at this head: 19 rows above, in 13 suppliers; the supplier's table of former numbering was read for PL.0, PL.4 and their slugs.
- Record against the merge base: 10 layers, none removed, retitled or added; headings 0 removed, 3 added (§§1.6, 2.7, the supplier subsection for ArithmeticStatisticsPartVIII); no Lean declaration removed or added. Since `6844336`: four *Needs:* lines replaced, no heading touched.
- Supplier order: `depcheck: 35 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on this folder; the only note is the bare `import Mathlib`, which is form and not raised. Changes outside the pull request's own roadmap folders: none. Elaboration of `Suggested.lean`: exit 0, no output; the file has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies.
- Overlaps: #4629 conflicts with this pull request in two other READMEs, not this one; #5417 merges cleanly; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The ids several pull requests add to suppliers (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README: the second to merge renumbers its addition and its citations.
- Pull request text: the title ("Close 139 declared supplier gaps …") and the whole live description were read against this head, including the paragraphs on this roadmap and on the merges of `main`. The pull request's head has since moved two commits past `a3c0f35`; they change CountingBundlesAndHallAlgebrasOfCurves and GL2AutomorphicRepresentationsAndTransfer, not this folder. No correction.

Downstream use: not repeated; this is an incremental re-review and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; the four changed lines are lists of citations with no prose, so 0 passages compared; the statement of the sampled §2.5 was set beside BCGP25 Lemma 8.2.2 and Remark 8.2.3 (1 source), none shared beyond the three forced conditions. Largest share BCGP25, as in the previous review. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text.

## Source issues

- **Misprint** in BCGP25 at §10.1, condition (3), p. 209: the source says the excluded characteristic polynomial is x⁴ ± x³ + 2x² ± x + 1, both odd signs written alike; it should be x⁴ ± x³ + 2x² ∓ x + 1, the reductions of (x² ∓ x + 2)², since the multiplier is −1 modulo 3; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
