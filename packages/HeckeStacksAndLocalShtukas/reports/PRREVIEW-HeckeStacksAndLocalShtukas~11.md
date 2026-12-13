# Review of HeckeStacksAndLocalShtukas (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9a2c997`, and this round read the pull request's title and description against the head. The folder is accepted, with no finding, no small correction and no format note. Every sentence of the description that names this roadmap agrees with the folder's change against `main`, and the supplier sections that HS2.19–HS2.20 cite, in folders that merges of `main` changed since the last review, still exist and state what is used. Nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- none: the review of `9a2c997` raised no finding, small correction or format note. Its deferred point is accounted for above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS2.19(1) and its first Check, cited by the description's scope sentence | `G_m`, `μ(z)=z`, `b=p⁻¹` and `b=p` | `g⁻¹p⁻¹σ(g)=p⁻¹·(σ(g)/g)∈p⁻¹Z̆_p^×` for all `g`: reduction `Q̆_p^×/Z̆_p^×≅ℤ`; `b=p`: `p·unit∉p⁻¹Z̆_p^×`, empty | as stated |
| HS2.20, second Check | `PGL₂`, midpoint of an edge | `[[0,1],[p,0]]` swaps the two vertices, determinant valuation 1, nonzero in `π₁(PGL₂)=ℤ/2`; fixer/Iwahori of order 2 | as stated |
| Description: "names GeometricSatakeAndFusion §§0.32 and 4.17 as the owner of the v-sheaf local models" | Scope and ownership at the head | "The v-sheaf integral local models are **GeometricSatakeAndFusion**'s (§§0.32 and 4.17)"; HS2.19–HS2.20 compare "only through formal completions and local-model maps" | agrees |
| Description: new units `§HS2.19, §HS2.20` | headings added against `main` | 3 headings added: HS2.19, HS2.20, the DiamondsAndVStacksPartII contract subsection; 0 removed; 144 insertions, 2 deletions (the rewritten scope sentence) | agrees |
| Description: source exceptions of §HS2.19 | locators of HS2.19 against ShimuraVarietiesPartII's README | not in the consumer: PaRa26 Thm 4.5.1, Prop. 3.3.1, DvHKZ Cor. 3.3.9, GLX (0 hits each); the description lists these and Defs 2.1.1/2.1.3, Lemma 3.1.1, Remark 4.1.3; the remaining 12 locator numbers of HS2.19–HS2.20 each occur there | agrees |
| Description: DiamondsAndVStacksPartII cited for the first time, §§D9.6 and D9.8 | README on `main` and at the head | `main`: 0 occurrences; head: *Needs:* of HS2.19, Layer HS2 dependencies, new contract subsection | agrees |
| Description: PaRa24, PaRa26, DvHKZ added to the references; GLX already listed | references on `main` and at the head | `main`: GLX present, the three absent; head: three entries added | agrees |

Every statement of the folder stands as in the previous review, of `9a2c997`: the diff since then is empty.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS2.19 | ReductiveGroupsPartII §RG2.3.3 (*bruhat-tits-group-scheme*, *parahoric-group-scheme*) | yes | yes | supplier changed by a merge of `main`; heading and both labels in place |
| HS2.19 | ReductiveGroupsPartII §RG2.3.4 (*quasi-parahoric*) | yes | yes | label in place under "associated, quasi- and very special parahorics" |
| HS2.19 | DiamondsAndVStacksPartII §D9.6 | yes | yes | "Prekimberlites and their analytic locus" |
| HS2.19 | DiamondsAndVStacksPartII §D9.8 | yes | yes | formal neighbourhoods of locally closed subsets of the reduction |
| HS2.19 | GeometricSatakeAndFusion §§0.31, 0.32, 0.37 | yes | yes | headings unchanged; the merge touched only *Needs:* lines elsewhere |
| HS2.19 | GeometricSatakeAndFusion §4.17 | yes | yes | "Integral local models and admissible special fibres" |
| HS2.19 | PadicHodgeTheory Layer 7 | yes | yes | §7.2 lisse coefficients; rigidity is D01 |
| HS2.19 | BunGAndNewtonStrata Layer 1 (§1.23) | yes | yes | "Acceptable classes B(G,{μ})" |
| HS2.20 | ReductiveGroupsPartII §§RG2.3.3–RG2.3.4 | yes | yes | as above |
| HS2.20 | GeometricSatakeAndFusion §§0.32, 4.17 | yes | yes | as above |

- Pull request text: the title and the five passages of the description that name this roadmap were read in the description as it stands on the pull request (64,083 characters) and compared with the folder's change against `main`; none is contradicted and no change of the folder is left unstated.
- Cross-roadmap citations resolved at this head: the 10 rows above (12 section citations); the citations of HS2.19–HS2.20 in ShimuraVarietiesPartII (eight places, among them its scope list) still resolve.
- D01: ReductiveGroupsPartII RG2.3 now ends with §§RG2.3.9 (Kottwitz kernels of tori) and RG2.3.10 (stable lattices for full fixers); neither states the étale exact sequence, and PadicHodgeTheory Layer 7 (§§7.1–7.6) has no rigidity unit.
- Record: against the merge base no layer or heading is removed or retitled; `Suggested.lean` is identical to `main`'s and declares nothing, so no signature or padding probe applies.
- Automatic checks: a rerun gives every counter 0 except the changes-outside-the-folder counter (below). Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output.
- Seeded sample: its targets lie in passages unchanged since `9a2c997` and were not reopened; BunGAndNewtonStrata §1.23 is in the table above.
- Overlaps: three other open pull requests change roadmaps of this pull request; none conflicts in this folder, and the description's merge-order line names all three for this roadmap. No cited id is dropped by an open pull request.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion; the v-sheaf local model and the admissible loci are GeometricSatakeAndFusion's (§§0.32, 0.37, 4.17) and `B(G,μ)` is BunGAndNewtonStrata's (§1.23), both cited here and not restated; integral local Shimura varieties of quasi-parahoric models are stated only here.

Source independence: changed passages only; the folder has no changed passage since `9a2c997`, so 0 passages were compared in this round and the comparison of that review stands (11 passages, 4 sources, none shared beyond formulas; largest share of the roadmap's locators FS). The arrangement was not compared, since no layer was added, removed or reordered.

Research link: HS2.19–HS2.20 state Scholze's integral local Shimura varieties at quasi-parahoric level, with the purity, completion and ad-isomorphism results of Pappas–Rapoport (2024, 2026) and the local-model functoriality of Daniels–van Hoften–Kim–Zhang (2026). ShimuraVarietiesPartII uses them for canonical integral models. This rests on the README (HS2.19–HS2.20, Downstream consumers) and on PaRa26 §1.

## Not verifiable

- The journal data in the references (J. Inst. Math. Jussieu 25 (2026); Math. Ann. 395 (2026)): only the arXiv versions cited for numbering were read.
- The exact connectedness hypothesis of Liu–Zhu's rigidity theorem in HS2.19(3): the README cites it only through PaRa24 Prop. 4.1.2, and the paper was not opened.
- The parts of the description that concern the pull request's other roadmap folders were not checked here; each folder has its own review.

Automatic checks set aside as false positives: the changes-outside-the-folder check, rerun without this pull request's list of its own roadmap folders, counts the changed files of the other folders it revises, each of which has its own review; the citation resolver's lead `dim.trg` is Scholze's dimension notation, defined in DiamondSixOperations, in untouched text.

## Source issues

- **Misprint** in DvHKZ at the proof of Corollary 3.3.9, p. 26: the source says the result follows from the exact sequence and Corollary 3.3.9 itself; it should be Corollary 3.3.8; affects nothing.

## For the human reviewers

- none
