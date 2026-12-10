# Review of AbelianSurfacesModularity (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `cc01c42`. The changed passages were checked in full: the deduction in §0.3 that a weight-two representation with absolutely irreducible Galois representation is of general type, its *Needs:* line, the Scope and ownership sentence and the three supplier contracts, each against the cited supplier sections and against BCGP21 and BCGP25 at their locators. The deduction is sound and every cited section states what is used. Accepted: no finding, two small corrections (the description still treats #5059 as open; nine supplier gaps inherited from `main`) and one format note on untouched text, none blocking. One scope fact is left for the human reviewers.

## C01 — The description still describes #5059 as an open pull request whose head merges with this one

A reader deciding the merge order is told to expect a second merge that has already happened. The description says "#5059 (Close 26 declared supplier gaps of the Shimura variety, modular curve and function-field roadmaps) also edits four of these READMEs. In AbelianSurfacesModularity and ShimuraVarietiesPartII the two heads change different lines and merge without conflict", and, of ExoticMonoidalStructuresAndAbstractAutomorphicity, "four of them on FunctionFieldArithmetic, which #5059 replaces by citations". #5059 merged on 2026-12-10 under the title "Close 31 declared supplier gaps, mostly of the Shimura variety, modular curve and function-field roadmaps", and this head contains it: its last commit merges `main`, and the folder's difference from `main` is now only this pull request's 14 lines.

The text that would be right: replace the #5059 bullet by one sentence, for example "#5059 has merged; this branch has `main` merged in, with ExcursionOperatorsAndSpectralActionPartII and ExoticMonoidalStructuresAndAbstractAutomorphicity keeping both sides' citations on the lines both changed", and in the ExoticMonoidalStructuresAndAbstractAutomorphicity bullet give the number of contracts that stay declared at this head rather than "which #5059 replaces".

## C02 — Untouched text: README, nine supplier gaps inherited from `main`

The README still declares nine supplier gaps that it had on `main`, each as a "What … must provide" contract under `## Exact supplier contracts`: surface-residual-endomorphisms, dyadic-weight-one-change, local-neighbourhoods, genus-two-level-three-monodromy, ordinary-spherical-attachment, all-place-exterior-transfers, dyadic-selfdual-polarized-lift, ordinary-polarized-three-model and all-place-surface-comparison. The route of §0.3 still relies on the last one ("the all-place surface-comparison contract"). This pull request introduces none of them and closes a tenth. The repair for each, in a separate pull request, is the same as for the one closed here: state it in the supplier as a new section at the end of the layer named in the contract and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: README, Layers 7 and 9, the Mathlib and Tau Ceti contracts and the References, line-number locators

Some source parentheses still cite a line of a text extraction (for example "BCGP25 Theorem 10.2.1 and proof, §10.2, pp. 211–212, line 9790", "ZARHIN00 Theorem 4.1 … (p.5, line 186)"), which a reader holding the arXiv version cannot resolve, and the library contracts give line numbers after declaration names ("`Mathlib/RepresentationTheory/Basic.lean` (line 48)"), which drift with the next commit. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both. The parentheses of §0.3 no longer carry them.

## Previous findings

The previous report has no finding (R). Its two remarks:

- C01 (the description did not name #5059) — repaired, then overtaken: the description now has a bullet "#5059 (Close 26 declared supplier gaps …) also edits four of these READMEs", but #5059 has since merged and this head contains it; see C01 above.
- N01 (line-number locators) — partly repaired: the parentheses of §0.3 now read "BCGP25 Remark 1.8.26, §1.8.24, p. 16" with no line number; 22 lines of the README still carry one. Untouched text; written again as N01 above.

## Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | GSp4NonregularModularityLifting §2.5 | yes, "2.5 Ordinary weight-two Galois representation" | yes | semisimple ρ_π for ordinary weight-two π, p completely split (F⁺ = ℚ); away from p, WD^ss = rec_GT(π_v ⊗ \|ν\|^(−3/2))^ss |
| §0.3 | GSp4NonregularModularityLifting §§2.5–2.6 | yes, "2.6 Pure general-type monodromy upgrade" | yes | needs general type and purity; §0.3 proves the first and H¹(A) gives the second |
| §0.3 | ModularityAndLanglandsExtensions §3.28 | yes | yes | discrete, totally real, infinitesimal character of φ_(2;k−1,l−2), k ≡ l mod 2, k ≥ l ≥ 2, not general type ⇒ reducible compatible system with the same normalization \|ν\|^(−3/2) |
| §0.3 | ModularityAndLanglandsExtensions §3.9 | yes | yes | six types; general type has a cuspidal transfer with multiplier ω_π and parameters matched at every place, unitary normalization |
| §0.3 | ModularityAndLanglandsExtensions §3.26 | yes | yes | classification for totally real F; transfer matches rec_GT at every finite place |
| §0.3 | ArithmeticGaloisRepresentations §5.3 | yes, "5.3 Recognition on a dense subset" | yes | Γ = G_K, both unramified with equal Frobenius polynomials on a set of density one ⇒ isomorphic semisimplifications |
| §0.3 | EndoscopicTransferAndUnitaryTraceComparison §11.1 | yes | yes | general-type transfer, unitary Π and χ; imported by ModularityAndLanglandsExtensions §3.9 |
| §0.3 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | yes (5.0a, 5.6, 6.10 headings present) | yes | local Euler polynomial at bad places; compatible system of an abelian variety; unchanged from `main` |
| §0.3 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes (layer) | yes | semisimplicity and isogeny criterion; unchanged from `main` |
| §0.3 | AutomorphicLFunctionsAndLocalFactors AL.2, Global Godement–Jacquet theory | yes, AL.2.4 | yes | entire continuation and functional equation for unitary cuspidal GL_n |
| §0.3 | AutomorphicFormsOnReductiveGroups §§2.3–2.7 | yes (2.3–2.7 headings present) | yes | archimedean parameters (2.5) for Γ_ℂ(s)²; ids unchanged by this pull request's additions to that README |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 route: weight two is the case k_v = l_v = 2 of ModularityAndLanglandsExtensions §3.28 | k = l = 2 in φ_(2;k−1,l−2); BCGP21 Hodge–Tate weights formula | 2 ≡ 2, 2 ≥ 2 ≥ 2; φ_(2;1,0); weights ((k+l)/2−1, (k−l)/2+1, −(k−l)/2, 2−(k+l)/2) = (1,1,0,0), those of H¹ of a surface | true | none |
| §0.3 route: not general type ⇒ ρ_(A,p) reducible | Yoshida-type sum r₁ ⊕ r₂ (two rank-2 pieces); semisimple versus non-semisimple side | equal Frobenius polynomials on density 1 ⇒ ρ_π^ss ≅ (r₁⊕r₂)^ss; ρ_π semisimple, so ρ_π has ≥ 2 constituents; contradicts absolute irreducibility | true | none |
| §0.3 route: Π ⊗ \|det\|⁻¹ is the transfer of π ⊗ \|ν\|⁻¹, trivial central character | twist by χ∘ν with χ = \|·\|⁻¹ on centre z ↦ ν(z) = z² | ω = \|·\|² · \|·\|^(−2) = 1; transfer twists by χ∘det; multiplier of Π⊗\|det\|⁻¹ trivial, so unitary self-dual | true | none |
| §0.3 (3): Λ(s) = ±Λ(2 − s), shift by 1/2 | unitary centre s = 1/2 of Π⊗\|det\|⁻¹ | L(s, Π⊗\|det\|^(−3/2)) = L(s − 1/2, Π⊗\|det\|⁻¹); 1/2 + 1/2 = 1, fixed by s ↦ 2 − s; exponent (1−4)/2 = −3/2 | true | none |
| ModularityAndLanglandsExtensions contract: "Consume §3.28: …" | hypotheses listed in the contract against §3.28 | discrete, totally real, φ_(2;k_v−1,l_v−2), k_v ≡ l_v mod 2, k_v ≥ l_v ≥ 2, rec_GT,p(π_v ⊗ \|ν\|^(−3/2)) after semisimplification: all six agree | true | none |
| Description: "closes 67", "26 consumer roadmaps", "README files (38) and four Lean files" | `gap:` slugs per README, merge base against this head | 67 slugs gone in 26 READMEs, 0 added; 38 READMEs and 4 `Suggested.lean` files changed, nothing outside `TauCetiRoadmap/` | true | none |
| Description: "A gap closed by a deduction" (this roadmap) | folder diff against the merge base | 6 insertions, 8 deletions; contract paragraph for the forward singular spin transfer gone; *Needs:* gains §§3.9, 3.28 and §5.3; 9 gap slugs remain | true | none |

- Source locators checked against the text: 5. BCGP21 §2.6, p. 33 (definition of weight and parallel weight 2, BCGP21 line 1660); BCGP21 Lemma 2.9.1, p. 38 (line 1909: totally real, discrete, the infinitesimal-character hypothesis, all but finitely many places); BCGP21 proof of Lemma 8.3.2, p. 247 (line 11864: irreducible ⇒ general type); BCGP25 Definition 1.8.16, p. 13 (line 636) and §1.8.22, p. 15 (line 704).
- Cross-roadmap citations resolved at this head: 11 (the table above). None of ModularityAndLanglandsExtensions, ArithmeticGaloisRepresentations, GSp4NonregularModularityLifting, NeronModelsAndSemistableAbelianVarieties and FaltingsFinitenessAndIsogenyTheorems differs from the merge base.
- Record against the merge base: 10 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Supplier order: `depcheck: 33 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. ModularityAndLanglandsExtensions and ArithmeticGaloisRepresentations are on `main`.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaboration of `Suggested.lean`: exit 0, no output; the file (45 lines) has no declaration, no `sorry` and no `set_option`, so no signature comparison and no one-tactic probe applies. Its docstring names the headlines that are not statable; the change touches none.
- Overlaps: this head merges with `main` without conflict (`main` has since changed only the generated status and progress files of the folder). #4628 and #4629 conflict with this pull request in other folders only, and the description states those orders. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids. The two ids added by several pull requests (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17) are not cited by this README: the second to merge renumbers its addition and its citations.
- Duplication: the deduction "absolutely irreducible ⇒ general type" at weight two was searched for in every roadmap on `main` and at the open heads; only this README states it. ModularityAndLanglandsExtensions §3.28 states the contrapositive input without the ordinary attachment, so §0.3 is its owner.
- Pull request text: read from the live body (38,042 characters; the quoted copy is cut short). The live branch is three commits past this head; they change AutomorphicSpectralTheory, SmoothRepresentationsOfLocalGroups, ExcursionOperatorsAndSpectralActionPartII and ExoticMonoidalStructuresAndAbstractAutomorphicity, not this folder. Seeded sample: no sampled section lies in a changed or affected passage.

Downstream use: not repeated; this is a review of a change and §0.3's statement is unchanged (only its route and *Needs:* line are).

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared.

Source independence: changed passages only; 4 passages compared with 2 sources (the §0.3 route with BCGP21 Lemma 2.9.1 and the proof of Lemma 8.3.2 and with BCGP25 §1.8.22; the three contract passages have no source counterpart), none shared. Largest share BCGP25, 172 of 203 source-key mentions. No layer added, removed or reordered, so the contents were not compared again.

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, as the cited BCGP21 Lemma 2.9.1 states and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 172 of 203 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
