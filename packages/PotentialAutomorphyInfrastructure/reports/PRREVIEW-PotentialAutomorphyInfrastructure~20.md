# Review of PotentialAutomorphyInfrastructure (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review with no finding. The 85 lines changed in the folder since `5ec944d` all come from a merge of `main` (the HomogeneousBorelWeilBott citations in §§0.4–0.5, the `AL.3.7.1` citation in Layer 2, the progress files); the pull request's own change is still the one row of the supplier contracts that the earlier reviews accepted, and its three cited sections of AutomorphicGaloisRepresentationsPartII are unchanged. The description now states everything the row does, so the previous small correction is repaired. Two format notes on untouched text are carried over and do not block; one question for the author and one licence point for the human reviewers remain.

## N01 — Untouched text: the README does not say that its code-font target names are proposed names

In `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Conventions: about 140 target names in code font (for example `siegel_coefficient_retract`) are declared nowhere, and `Suggested.lean` declares nothing. One sentence in Conventions would tell a reader that these are proposed names.

## N02 — Untouched text: Koshikawa and Caraiani–Newton are named but have no entry in References

§1.0 (line 428) names the Caraiani–Newton middle-degree export, and the IgusaVarietiesAndTorsionConcentration supplier row (line 2254) names Koshikawa's global vanishing. Neither work is in References. Either add them, or say once that they are cited as in IgusaVarietiesAndTorsionConcentration IG.7.14–IG.7.15.

## Questions for the author

- The row's unchanged middle clause says that `GL₂` supplies irreducibility and genericity (the (DGI) conclusion of ACC Lemma 7.1.10). AG2.6.35's target proves only weak ⇒ very weak compatibility, claims Lemma 7.1.10's conclusions by reference, and calls the lemma's rank-two argument "an arithmetic consumer in PA.1". Which section proves the (DGI) conclusion? What stopped me: "PA.1" is defined nowhere in AutomorphicGaloisRepresentationsPartII (its only occurrence is in AG2.6.35). The clause is as on main.

## Previous findings

The previous report (of `5ec944d`) had no finding; its small correction and two format notes are accounted for here.

- C01 — repaired: the description's entry now reads "cites §§AG2.6.34 and AG2.6.35 in place of Layer AG2.6 … pp. 1093–1094 … adds the hypothesis … also derives the oddness of the weight-zero `GL₂` system from AG2.6.34's formula … and AG2.0.14's good-place determinant".
- N01 — not repaired: untouched text; Conventions still has no sentence on proposed names. Carried as N01.
- N02 — not repaired: untouched text; lines 428 and 2254 still name the two works with no References entry. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Supplier row (line 2268), oddness: `μ_λ(c_v)=(−1)^{n−1+w}χ_v(−1)` at `n=2`, `w=0` | `χ_v(−1)=+1`; wrong model `χ_v(−1)=−1`; `n=3`, `w=0` | `(−1)^1·(+1)=−1`; wrong model gives `+1`, excluded by AG2.6.34's required sign `(−1)^{n+w}=+1`; `n=3`: required `χ_v(−1)=−1`, `(−1)^2·(−1)=−1` | holds; AG2.6.34 read again at this head |
| Row: `μ_λ=det r_λ` for `n=2` | good place `v` | `μ_λ=ε_ℓ^{1−n}r_χ=ε_ℓ⁻¹r_χ` at `n=2`; AG2.0.14 is the Hecke-eigensystem section carrying the good-place determinant | holds |
| Description: "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file counts of the change against `main` | 91 READMEs, 15 Lean files, 107 files in all = 91+15+1 | true |
| Description: "48 strengthened … the other eleven are marked **strengthened** below" | record file; marked entries | 48 `strengthened` entries in the record; 11 marked entries in the description | true |

Rows for the other statements stand as in the previous review, of `5ec944d`: the pull request changed no statement since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts row, line 2268, very weak compatibility | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | yes | weak ⇒ very weak |
| same row, `GL₂` irreducibility and genericity | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | by reference only | unchanged clause, as on main; question for the author |
| same row, multiplier sign | AutomorphicGaloisRepresentationsPartII AG2.6.34 | yes | yes | formula and required sign both stated |
| same row, good-place determinant | AutomorphicGaloisRepresentationsPartII AG2.0.14 | yes | yes | Hecke eigensystem determinant |
| 0.4 | HomogeneousBorelWeilBott §4.5 | yes | yes | `ind_{B⁻}^G μ` over `ℤ` free of finite rank, compatible with every base change; text brought in by `main` |
| 0.4 | HomogeneousBorelWeilBott §§7.1, 7.2 | yes | yes | simplicity for admissible weights over a field; Weyl-to-induced map an isomorphism over a base; text brought in by `main` |
| 0.4 | ReductiveGroups Layer 9 | yes | yes | pinned split group schemes over `ℤ` and their base change; Needs clause unchanged by the pull request |
| 0.4 | ReductiveGroups Layer 1 | yes | yes | representations as comodules; Needs clause unchanged by the pull request |
| 0.6 | HomogeneousBorelWeilBott §§7.1, 7.2 | yes | yes | `Δ(λ) ≅ ∇(λ)` absolutely simple for admissible `λ`; canonical map `Δ_S(λ) → ∇_S(λ)` an isomorphism; text brought in by `main` |
| 2.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | strong multiplicity one for cuspidal representations of `GL_n` over a number field; text brought in by `main` |

- Change since `5ec944d`: 85 lines in the folder (README 19, the two generated progress files 66), all brought in by a merge of `main`; against the merge base `47be388` the folder still differs by the one README row (1 insertion, 1 deletion). The diff of the pull request adds no section, target or source.
- Text brought in by `main` (not the pull request's): its new citations resolve in the tree, HomogeneousBorelWeilBott §§4.5, 7.1, 7.2 and AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 as headings of those READMEs.
- Source locators checked against the text this round: 0 (no locator of the pull request's row changed; ACC Lemmas 7.1.9–7.1.10 at pp. 1093–1094 stand as checked earlier).
- Cross-roadmap citations resolved: AG2.6.34, AG2.6.35, AG2.0.14 at this head; AutomorphicGaloisRepresentationsPartII's README is unchanged since `5ec944d`.
- Seeded sample: none of the fifteen targets lies in text the pull request changed or affected.
- Automatic checks: the worker's all passed at this head. `lake env lean` on `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: exit 0, no output (the file declares nothing; its docstring names the missing carriers, so no one-tactic probe or signature comparison applies). Dependency check, verbatim: `depcheck: 169 roadmaps, 1189 edges, 0 problem(s)`. My own run of the section check did not finish (see Not verifiable).
- Record: 6 layers at the merge base and at this head; no heading, item or declaration removed or retitled. `metadata.toml` has `core = true`, right for a number-theory roadmap. Changes outside the folder: all in the roadmap folders the pull request owns, plus its one fingerprint-change record.
- Filed text: none found.

Overlap check: read CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII; the multiplier sign and very weak compatibility of `R_π` are owned by AutomorphicGaloisRepresentationsPartII AG2.6.34–AG2.6.35, as the row says; nothing else shared. The one other open pull request that changes this folder merges cleanly with this one; no cited id is dropped by an open pull request, and this pull request drops no id of this roadmap.

Source independence: changed passages only. The pull request changed no passage since `5ec944d`; its one row was compared with ACC Lemmas 7.1.9–7.1.10 in an earlier review (1 passage, 1 source, none shared beyond standard terms). Largest share `acc`, about 182 of 215 parenthesised locators. Contents not compared again: the change adds, removes and reorders no layer.

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6); Layer 2's rank-two lemmas are those of ACC §7.1, BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

Scope: mainstream mathematics — number theory; the headline lifting and compatibility theorems are those of Allen et al., Annals of Mathematics 197 (2023), 897–1113, venue read from the article's title page and running heads; BLGGT (Annals 179, 2014) and Qian (Inventiones 231, 2023) as the README's References give them. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The section check: the worker's run passed at this head; my own two runs did not finish within the tool's 300 seconds, so I give no output of it.
- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- BCGP §9.1 was not opened: that oddness of the weight-zero `GL₂` system is the setting of BCGP Lemma 9.1.10 is taken from §§2.22–2.23.
- Whether AG2.6.35 delivers Lemma 7.1.10's (DGI) conclusion is a question about that supplier's route and was not settled (the question for the author).
- The venues of BLGGT and Qian were not read from the sources in this round.
- The description's counts of fingerprint changes (2470 sections in 86 roadmaps, 2422 editorial) were not recomputed; only the 48 `strengthened` entries of the record were counted.

## Source issues

- none

## For the human reviewers

- Licence: References link Geraghty's 2010 manuscript and Larsen's "Maximality of Galois actions for compatible systems" through web.archive.org snapshots of the authors' former pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, References, lines 2342 and 2348), not a live author page or the publisher.
