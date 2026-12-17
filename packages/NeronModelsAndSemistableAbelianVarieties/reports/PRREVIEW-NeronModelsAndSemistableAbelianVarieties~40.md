# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 20 changed lines since `3c041af`. The ten changed lines each replace the range `A0.1–A1` of AbelianSchemesAndArithmeticModuli by `A0.1–A0.3, A1`; they came in with a merge of `main`, are word for word `main`'s lines, and every section they name exists and states what is used. The pull request's title and description agree with this head where they concern this folder. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous report (of `3c041af`) has no finding, no small correction and no format note, so nothing was there to repair.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 1.8, abelian schemes are Néron models (its changed *Needs:* line cites A0.1–A0.3, A1.1–A1.2, A1.8) | `S = Spec ℤ_p`, `𝒜` an elliptic curve with good reduction, test scheme `X = S`; control `𝔾_m` | `𝒜(ℤ_p) → A(ℚ_p)` bijective; for `𝔾_m`: `ℤ_p^× ⊊ ℚ_p^×`, so properness is used | A1.8 item 2: `Hom_S(X, A) → Hom_η(X_η, A_η)` bijective, `S` connected Dedekind, `X` smooth | holds; hypotheses of A1.8 cover the use |
| The range `A0.1–A0.3, A1` against the supplier's headings at this head | Layer A0 units; Layer A1 units | cited: A0.1, A0.2, A0.3 and Layer A1 | supplier has A0.1–A0.4 and A1.1–A1.9; A0.4 is formal abelian schemes, used by none of the ten passages | the narrowed range names exactly what is used |
| The folder against `main` | diff against the merge base and against `main`'s tip | 60 insertions, 2 deletions, README only, in both | the ten changed lines do not occur in the diff against `main`: they are `main`'s text | no change of this pull request's own in these lines |
| Description: "106 new units in 27 supplier roadmaps" | the list under "New units" | 27 list lines; units summed line by line: 106; this folder's line: §6.15 | folder diff: one heading added, `### 6.15` | agrees |
| Title "182"; "135 gap declarations become ordinary citations"; "47 declarations closed by statements of the consumer" | sum | 135 + 47 = 182 | title: 182 | agrees |
| Description: "changes 51 README files and thirteen Lean files" | file list against the merge base | 51 `README.md`, 13 `.lean`, no other file, none outside `TauCetiRoadmap/` | — | agrees |
| Description: new units replace `gap:local-neighbourhoods` (this roadmap's §6.15) | AbelianSurfacesModularity README at this head | 0 occurrences of the gap token; 9 lines cite §6.15 | this README's heading `### 6.15 Local constancy in p-adic families` | agrees |
| Headline theorems (`Suggested.lean`) | file unchanged since `3c041af` | elaborates; `sorry` warnings at lines 68, 83, 112, 124 only | no declaration added, removed or restated against `main` | unchanged |

The rows of the previous reviews for untouched statements stand as in the previous review, of `3c041af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes: `### A0.1`, `### A0.2`, `### A0.3`, `## Layer A1` | yes | the abelian-scheme structure over a base with its `GrpObj` on `Over S` (A0.1), the field carriers (A0.2) |
| 1.8 (statement) | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | smooth, proper, geometrically connected fibres are the three properties of A0.1 |
| 1.8 (*Needs:*) | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1.1–A1.2, A1.8 | yes: `### A1.1`, `### A1.2`, `### A1.8` | yes | A1.2 is rigidity for pointed morphisms; A1.8 item 2 is the Dedekind extension theorem |
| 1.9 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | carriers only |
| 1.9a | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | carriers only |
| 1.9a | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20 | yes: `### R07.1.20 Schematic closure of generic subgroups over a Dedekind base` | yes | its proof sketch is the contraction `V(J ∩ R)` argument with a torsion-free, hence flat, quotient over a Dedekind domain; cited as the same argument, the text being untouched by this change |
| 1.9a | AlgebraicModuliForArithmeticGeometry §5.4 | yes: `### 5.4 Closures and normalization`, at this head | yes | `ArithmeticModuli.DMSchematicClosure.stack` there defines the schematic image for locally Noetherian DM stacks and states that it commutes with flat base change; 1.9a uses the scheme case |
| Layer 1 Dependencies | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | copies the items above |
| 6.5 | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | A0.2 gives the elliptic boundary used for the smooth Weierstrass scheme |
| 6.5 | ModularCurves Layer 1 | yes: `## Layer 1: elliptic curves over a base scheme` | yes | §1.1 gives the projective Weierstrass model `WeierstrassCurve.projModel` over a ring, proper, and smooth of relative dimension one when `W.IsElliptic`; §1.4 its group law |
| 6.5 | EllipticCurves Layer 4 | yes: `### Layer 4: elliptic curves over local fields`, with `#### 4.1 The reduction predicates` | yes | 4.1 holds the equation-level reduction predicates that 6.5 compares with good reduction in the sense of 1.8 |
| Layer 6 Dependencies | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | copies the items above |
| Scope and ownership | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | abelian schemes over a base, rigidity, homomorphisms: A0.1, A1.2, A1.9 |
| Exact supplier contracts, From Tau Ceti | AbelianSchemesAndArithmeticModuli A0.1–A0.3, A1 | yes | yes | names the owner of the carriers beside the Tau Ceti ones |

- Source locators checked against the text: none; the changed lines carry no locator. The seeded sample (1.2, 2.2, 2.9, 3.5, 3.6, 4.11, 4.15, 5.0c, 5.3c, 5.7, 6.4b, 6.4c, 6.4d, 6.10, 6.11) falls in no changed passage.
- Library declarations opened at the pin: none; no changed line names one and no Lean statement is touched.
- Cross-roadmap citations resolved: the fourteen of the table: ten against AbelianSchemesAndArithmeticModuli at this head (headings A0.1–A0.4, A1.1–A1.9 read; A0.1, A0.2, A0.3, A1.1, A1.2 and A1.8 opened), and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.20, AlgebraicModuliForArithmeticGeometry §5.4, ModularCurves Layer 1 (§1.1) and EllipticCurves Layer 4 (4.1), each opened at this head.
- The folder against `main`: 60 insertions and 2 deletions, README only; all 6 layers kept, no heading removed, one added (§6.15); no gap token and no "must provide" contract.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not raised. Elaboration of `Suggested.lean`: `sorry` warnings only (lines 68, 83, 112, 124).
- Dependency check output: `depcheck: 39 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the roadmap folders the pull request owns: none (51 folders under `TauCetiRoadmap/`, nothing else).
- Pull-request text: the title, the opening counts, the list of new units and the bullet on AbelianSurfacesModularity were read in full (the description as it stands on the pull request) against this head; none is contradicted, and no change of this folder is left unstated (no section removed or renumbered, no Lean declaration changed, no supplier added or dropped).

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisRepresentations; nothing shared beyond what the earlier reviews record (AbelianSchemesAndArithmeticModuli owns the abelian-scheme carriers, Weil pairings and Serre–Tate coordinates that this roadmap cites). No open pull request drops an id this README cites and none defines one it cites. #5417, #6719 and #7026 also change this roadmap; each merges cleanly with this head. The four ids listed as added twice to a supplier are in other folders of this pull request, none cited by this README.

Source independence: changed passages only; the ten changed lines are section ids of another roadmap and hold no prose from a source, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so contents were not compared.

Research link: §6.15 supplies the local points at 2 and 3 used for the modularity of abelian surfaces (Boxer–Calegari–Gee–Pilloni 2025, as AbelianSurfacesModularity cites it), resting on Kisin's local constancy (1999, Theorem 5.1) and Serre–Tate coordinates (Katz 1981, Theorem 2.1, through A4.10). The line rests on this README and the consumer's README.

Scope: mainstream mathematics — the pull request adds one section to a roadmap on main, §6.15, whose headline input is Kisin, Math. Z. 230 (1999), 569–593 (Springer; venue verified from the DOI's registered metadata); the roadmap's base text is Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, 1990). No cited author matches the pull request's author.

## Not verifiable

- Kisin, *Local constancy in p-adic families of Galois representations*, Math. Z. 230 (1999), Theorem 5.1, at 6.15: paywalled and settled as cited by its locator alone; not read.
- The description beyond what concerns this folder and the counts above (the bullets on the other fifty folders) was not checked against those folders: each has a review of its own.

## Source issues

- none

## For the human reviewers

- none
