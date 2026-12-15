# Review of ModularityAndLanglandsExtensions (pull request #4856 at 3c041af)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `a3c0f35`, together with a check of the pull request's title and description: accepted, with no finding. The six rewritten lines repair both small corrections of the previous review, and each new citation resolves to a section of its supplier that states what the needs line uses; no statement, proof route or Lean declaration changes. There is one small correction (the description does not mention the citation corrections made in this folder) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The description does not state the citation corrections this pull request makes in this folder

A reader of the description learns of three changes to this roadmap: the new §3.34, the sentence added to the theta interfaces of the supplier contracts, and the consumer line for LevelOneAutomorphicFormsForClassicalGroups. Against the base the folder also changes seven lines of citations: the needs lines of §§2.15 and 2.17 now name ArithmeticGaloisRepresentations §7.4 for symplectic induction where the base names GlobalGaloisDeformations; the needs line of §3.3 names AutomorphicSpectralTheory §2.1 for the meromorphic local intertwiners where the base names SmoothRepresentationsOfLocalGroups; §3.2 and the two sentences under "Trace formula and intertwining inputs" read "AutomorphicSpectralTheory Layer 6" where the base reads "AS.6"; and the body of §2.23 reads "ModularCurves §0.5 and §5.3" where the base reads "§0E and §5C". The description's sentence on corrected owners names EndoscopicTransferAndUnitaryTraceComparison and SmoothRepresentationsOfLocalGroups §SR.6.1 only.

A sentence after the one on the theta interfaces would cover it, for example: "Seven of its citations that on main name a supplier or an id that does not state the item are corrected (ArithmeticGaloisRepresentations §7.4 for symplectic induction in §§2.15 and 2.17, AutomorphicSpectralTheory §2.1 for the local intertwiners in §3.3 and Layer 6 for 'AS.6' in §3.2 and the contracts, ModularCurves §0.5 and §5.3 in §2.23), without changing what the sections state."

## N01 — The supplier contracts do not name the two sections the repaired needs lines now cite

The needs lines of §§2.15 and 2.17 (lines 748 and 783) cite ArithmeticGaloisRepresentations §7.4, and that of §3.3 (line 1374) cites AutomorphicSpectralTheory §2.1; the supplier contracts name ArithmeticGaloisRepresentations §7.10 only and AutomorphicSpectralTheory Layer 6 and §7.1. A line for each would match.

## N02 — Untouched text: the supplier contracts do not name LocalGaloisDeformationRings §3.4

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4, which the supplier contracts do not name. Carried from the previous review.

## N03 — Untouched text: the genus formula that §2.23 uses is ModularForms §10A, not §10B

The needs line of §2.23 (line 870) cites "ModularForms Layer 10B for the full-level genus calculation"; the Riemann–Hurwitz formula and the `Γ(N)` counts are in §10A. "ModularForms §§10A–10B" would name both. Carried from the previous review.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for.

- C01 — repaired: §3.2 (line 1313), and the contracts' import sentence and needs line (lines 3117, 3119), read "AutomorphicSpectralTheory Layer 6"; no `AS.` id remains in the README.
- C02 — repaired: §§2.15 and 2.17 read "ArithmeticGaloisRepresentations §7.4, symplectic induction `𝒢_n → GSp_{2n}`"; §3.3 reads "SR, normalized induction; AutomorphicSpectralTheory §2.1, meromorphic local intertwiners". §7.4 is the right section: it defines the map `𝒢_n → GSp_{2n}` that BLGGT's proofs use, whereas §7.5, which the previous review suggested, is the quadratic induction into `GSp₄`.
- N01 — not repaired: untouched text; N02 above.
- N02 — not repaired: untouched text; N03 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.15 needs: ArithmeticGaloisRepresentations §7.4, symplectic induction `𝒢_n → GSp_{2n}` | supplier §7.4 at this head and on main; BLGGT §1.1 and the proof of Prop. 3.2.1 | §7.4 "The group `𝒢_n`" defines `𝒢_n → GSp_{2n}`; BLGGT defines `I : 𝒢_n → GSp_{2n}` (blggt-2014-v4 line 473) and uses `I_ψ(r̄)` into `GSp_{2n}(𝔽̄_l)` (line 2063) | the cited map is the one the route uses | none |
| §2.17 needs: same citation | BLGGT proof of Prop. 3.3.1 | `I_{ψ_i}(r̃_i)` valued in `GSp_{2n_i}` with multiplier `ε^{1−2n_i}` (line 2213); n = 1: `𝒢_1 → GSp_2 = GL_2`, an induction from index two | agrees | none |
| §3.3 needs: AutomorphicSpectralTheory §2.1, meromorphic local intertwiners | supplier §2.1 at this head and on main | defines `J_{Q|P}(π_λ)` for a characteristic-zero local field, Levi of connected reductive `G`; `K`-finite coefficients meromorphic, rational in `q^{−λ(α∨)}`; `GL₂` spherical value `(1−q⁻¹z)/(1−z)` | hypotheses cover §3.3 (completions of a number field, Levi of `GL`-type groups) | none |
| §3.2 and contracts: AutomorphicSpectralTheory Layer 6, invariant trace formula | layer headings at this head and on main | "Layer 6: Paley–Wiener theory and trace distributions"; §6.16 "Invariant trace formula" | resolves in both | none |
| Headline §4.34 `satoTate_elliptic` (file unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.15 | ArithmeticGaloisRepresentations §7.4 | yes | yes: defines `𝒢_n` and the map `𝒢_n → GSp_{2n}` | on main as well |
| §2.15 | GlobalGaloisDeformations (GGD), dimension inequality | yes | as in the previous review; no section named | untouched item |
| §2.15 | LocalGaloisDeformationRings (LGD), ordinary component rings | yes | as in the previous review; no section named | untouched item |
| §2.15 | DeformationAndDerivedPatchingAlgebra Layers 7–9 | yes | as in the previous review | untouched item |
| §2.17 | AutomorphicGaloisRepresentationsPartII Layer AG2.0 | yes | yes: "Algebraic weights, characters and good-place attachment" | untouched item |
| §2.17 | ArithmeticGaloisRepresentations §7.4 | yes | yes: the map `𝒢_n → GSp_{2n}` |  |
| §3.2 | AutomorphicSpectralTheory Layer 6 | yes | yes: "Paley–Wiener theory and trace distributions", §6.16 invariant trace formula |  |
| §3.2 | EndoscopicTransferAndUnitaryTraceComparison §§2.17, 4.7, 4.10, 5.2, 6.18, 11.0a–11.0c | yes | as in the previous review | untouched items |
| §3.3 | AutomorphicLFunctionsAndLocalFactors Layers AL.4, AL.3 | yes | as in the previous review | untouched items |
| §3.3 | SmoothRepresentationsOfLocalGroups, normalized induction | yes | yes: Layer SR.2 | no section named |
| §3.3 | AutomorphicSpectralTheory §2.1 | yes | yes: "Local standard intertwining operators", meromorphic continuation of matrix coefficients |  |
| §3.3 | AutomorphicSpectralTheory, Eisenstein-series functional equations | yes | yes: Layers 1–2 | no section named; untouched |
| contracts, "Trace formula and intertwining inputs" | AutomorphicSpectralTheory Layer 6; EndoscopicTransferAndUnitaryTraceComparison §§4.7, 4.10, 5.2, 6.18, 11.0a–11.0h, 11.2–11.4 | yes | yes: Layer 6 as above; the others as in the previous review |  |

- Scope of the change: 6 lines replaced in the README (needs lines of §§2.15, 2.17, 3.3; one sentence of §3.2; two lines of the supplier contracts). `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: the 3 new or altered citations (ArithmeticGaloisRepresentations §7.4, AutomorphicSpectralTheory §2.1 and Layer 6), each opened at its heading at this head and on main; 13 rows above.
- Source locators checked: BLGGT §1.1 and the proofs of Propositions 3.2.1 and 3.3.1, for the map the new citation names (3 places). None of the seeded sample's fifteen targets lies in a changed passage. The README flags no locator as unverified.
- Library declarations opened: none; no Lean statement changed.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. The dependency check printed `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Record: the 6 layers at the merge base are kept with their titles; one heading added (§3.34), none removed or renumbered.
- Changes outside the folder: 51 READMEs and 12 Lean files in all, every one in a roadmap folder the pull request names as its own.
- Pull request's text: title and full description (66 thousand characters) read against the folder's change. The sentences on §3.34, the theta-interfaces sentence, the consumer line, "51 README files and twelve Lean files" and the list of other pull requests changing this folder agree with the head; the citation corrections are unstated (C01).

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. No open pull request drops an id this README cites; the reported conflicts with two open pull requests lie in other READMEs, and the description names both.

Source independence: changed passages only; 6 passages compared with 1 source (blggt-2014-v4), none shared, the changed lines being citations of other roadmaps; largest share unchanged from the previous review; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §3.34 is Mœglin–Renard's Proposition 18.3 (2018, arXiv v4 2019), the archimedean packet characters that the consumer's source Chenevier–Taïbi (2020, §5.2.2) combines with Arthur's multiplicity formula to count level-one Siegel cusp forms. Rests on README §§3.22 and 3.34 and on moeglin-renard-2018, as read in the previous review.

## Not verifiable

- The works the route of §3.34 names through Mœglin–Renard (Rallis 1984, Mœglin–Waldspurger 1995, Mœglin 2006, Yamana 2014) were not read; their content is taken as Mœglin–Renard report it. Unchanged from the previous review.
- The case (3) formulas of §3.34 stand as in the previous reviews: checked against Mœglin–Renard's statement only.

## Source issues

- none

## For the human reviewers

- none
