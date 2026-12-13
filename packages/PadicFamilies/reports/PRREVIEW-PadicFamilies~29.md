# Review of PadicFamilies (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `7c3a59e`: accepted, no finding, no small correction and one format note. The change rewrites four supplier citations in the numbering the suppliers' headings carry (ModularForms §8.2, AlgebraicModularFormsAndSerreWeights Layer 5 and §6.2) and names IntegralIwasawaTheory before §§5.0 and 6.3; each resolves to the same section as before and that section states what is used. One question is left for the human reviewers.

## N01 — Two citations keep the older identifiers that the change replaced elsewhere

The Needs line of the section at line 943 still cites `ModularForms`, "Layers 4 and 8G", and the supplier contracts (line 2997) still say "Its R15.5", while the Dependencies of Layer 0 (line 975) and the Needs line at line 1183 now say §8.2 and Layer 5. Both older forms resolve (ModularForms maps Layer 8G to §8.2 in its guide to the build, and AlgebraicModularFormsAndSerreWeights names R15.5 as Layer 5), so nothing is wrong; one form throughout would spare a reader the lookup.

## Previous findings

- none: the previous review, of `7c3a59e`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 0 Dependencies (line 975): `ModularForms`, Layer 4 and §8.2 | old id "8G" against the supplier's guide; §8.2 against "full Hecke eigenproperties" | guide row: Layer 8G ↦ §8.2; Layer 4 = primitive associates and full eigen-ness; §8.2 = unique Galois conjugate newform, `aₙ(g)=σ(aₙ(f))`, `χ_g=σ∘χ_f` | same sections as before | none |
| Layer 0 Dependencies: IntegralIwasawaTheory §§5.0 and 6.3 | headings on `main` | §5.0 "The canonical Kubota–Leopoldt object"; §6.3 "Deligne–Ribet and Kubota–Leopoldt on the same arithmetic action"; §9.0 rational ordinary towers | "canonical analytic normalization" is what they give | none |
| Needs line at 1183: AlgebraicModularFormsAndSerreWeights, Layer 5 | R15.5 against the supplier's numbering note | note: R15.1–R15.5 = Layers 1–5; Layer 5 = Deligne–Serre eigenvalue lifting, §5.10 on a finite free module over a DVR, commuting family | same object | none |
| §3.0 (line 1962) and contracts (line 2996): AlgebraicModularFormsAndSerreWeights §6.2 | R15.5A.2 against the note; Eisenstein eigensystem; `ℓ ∣ N` | note: R15.5A.2 = §6.2; §6.2: weight `k ≥ 2`, semisimple `ρ_{f,λ}`, Frobenius polynomial `X²−λ_pX+ε(p)p^(k−1)`, Eisenstein case `ψ₁⊕ψ₂χ_cyc^(k−1)`, `ℓ ∣ N` permitted | covers the Eisenstein extension of §3.0 | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 0 Dependencies | ModularForms Layer 4 | yes, on `main` | yes: primitive associates, conductor, full eigen-ness | — |
| Layer 0 Dependencies | ModularForms §8.2 | yes, on `main` | yes: Galois stability and rational Hecke algebras | formerly "8G" |
| Layer 0 Dependencies | IntegralIwasawaTheory §§5.0, 6.3, 9.0 | yes, on `main` | yes: canonical Kubota–Leopoldt object; common arithmetic action; rational ordinary towers | roadmap name added before §§5.0 and 6.3 |
| 1.8a | AlgebraicModularFormsAndSerreWeights Layer 5 | yes, on `main` | yes: §5.10, Deligne–Serre eigenvalue lifting for commuting operators on a finite free module over a DVR | changed: formerly R15.5 |
| 1.8a | SerreWeightAndLevelOptimisation §§2.13, 3.1, 3.5–3.7 and Layer 4 | yes, on `main` | yes: §2.13 witness of prime-to-`ℓ` level exactly `N(ρ)` for odd `ℓ`, no prescribed nebentypus at 3; §3.1 ordinary local form with extension; §§3.5–3.7 companions and weight; Layer 4 removal of coefficient-prime level | unchanged citation; the ordered-quotient assertion is 1.8a's own target |
| 1.8a | ModularForms Layer 4 | yes, on `main` | yes: primitive associates and conductor of a good eigenform | unchanged citation |
| §3.0 | AlgebraicModularFormsAndSerreWeights §6.2 | yes, on `main` | yes: higher-weight attachment, Eisenstein case | formerly §R15.5A.2 |
| contracts | AlgebraicModularFormsAndSerreWeights §6.2 and R15.5 | yes, on `main` | yes, as the two rows above | — |
| contracts (unchanged; supplier changed) | KatoEulerSystems §§0.0, 3a.3–3a.4, 4.2b, 4.4–4.4a, 7.3a | yes, all seven headings at this head | yes: the supplier's changes since `7c3a59e` in §0.0 and §4.2b renumber its own citations (§5B to §5.2, §2A to §2.1) and reword one hypothesis by reference to its §2.1 | — |

- Source locators checked against the text: 0. The diff changes no locator and no seeded target lies in the changed passages, which cite supplier sections only.
- Library declarations opened: none; the change touches no Lean statement.
- Cross-roadmap citations resolved: 6 changed ones on `main`, the 2 unchanged ones of the 1.8a needs line on `main`, and 7 unchanged ones into KatoEulerSystems at this head (table above).
- Record: no layer or item removed, retitled or added since `7c3a59e`; against the merge base the only heading change remains the retitled §4.0, with the anchor of its former title kept.
- Dependency check output: `depcheck: 35 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else; no `set_option`; the file is unchanged since the previous review, so no probe was run.
- Changes outside the folder against `main`: only the other roadmap folders the pull request owns.
- The pull request's text read against this head: the change since `7c3a59e` is citation numbering only, covered by "Update the corresponding citations in `PadicFamilies`"; no sentence is contradicted.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared. Two other open pull requests conflict with this one in `TauCetiRoadmap/KatoEulerSystems/README.md` or `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`, none in this folder; the description states the order rule. No cited id is dropped by an open pull request.

Source independence: 4 passages compared with 0 sources (changed passages only: the four changed citations name supplier sections and no source text), none shared; largest share of linked citations Bellaïche, 39; contents not compared (no layer added, removed or reordered).

Research link: Layer 4 states Ochiai's (2005) Euler-system bound for Hida's nearly ordinary deformations, built on Kato's (2004) zeta elements and explicit reciprocity law; the regulator is that of Kings–Loeffler–Zerbes (2017). From the README's citations, with Ochiai §2 and KLZ §8.2 read.

## Not verifiable

- Kato's Astérisque article (Theorems 12.4–12.5, §§15.12–15.17, §§17.1–17.5, cited for the bound kept in §4.0.3) is not among the texts held; the citation is unchanged from `main`.

Automatic checks set aside as false positives: the anchor line before the retitled heading of §4.0 was read as process residue; it keeps the link target of the former title, which is what a retitled heading should carry.

## Source issues

- none

## For the human reviewers

- Record: §§4.0.1–4.0.3 keep their ids and titles, but their statements now stand in KatoEulerSystems §§0.0, 3a, 4.2b, 4.4–4.4a and 7.3a and the sections here are citations (`TauCetiRoadmap/PadicFamilies/README.md`, §4.0). Whether that keeps the record of this roadmap is yours to decide.
