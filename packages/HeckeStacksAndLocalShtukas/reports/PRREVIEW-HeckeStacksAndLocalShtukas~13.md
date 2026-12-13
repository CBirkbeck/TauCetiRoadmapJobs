# Review of HeckeStacksAndLocalShtukas (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the four lines changed since `6844336`: the folder is accepted, with no finding, no small correction and one format note. The change arrives with a merge of `main` and rewrites two citations of IgusaVarietiesAndTorsionConcentration from `§§IG.0.11 and IG.0.27` to `§0.11 and §0.27`, the ids that roadmap's headings carry; both sections exist and state what HS3.9 uses. Three other places of the README still write the old form. Nothing is left for a human to decide.

## N01 — Three places still cite the two IgusaVarietiesAndTorsionConcentration sections as IG.0.11 and IG.0.27

The *Needs:* line of HS3.9 (line 2145) and the Layer HS3 dependencies (line 2224) now write `§0.11 and §0.27`, as the headings of that roadmap do ("### 0.11 Unramified local PEL data of type (A) or (C)", "### 0.27 PEL Rapoport–Zink spaces"). Scope and ownership (lines 2588 and 2632) and the supplier-contract row (line 2706) still write `IG.0.11` and `IG.0.27`, a form that occurs nowhere in that roadmap. The three lines are as on `main`, so this is not this pull request's doing; writing `§0.11` and `§0.27` there too would make the README cite each section in one way.

## Deferred findings

- D01 — stands

## Previous findings

- none: the review of `6844336` raised no finding, small correction or format note. Its deferred point is accounted for above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS3.9, closing sentence: classical compact support has `δ=⟨2ρ,μ⟩`, equal to `d(n-d)` for `GL_n`; cited IgusaVarietiesAndTorsionConcentration §0.27 Checks | `(n,d)=(2,1),(3,1),(4,2),(n,0)` | `2ρ=(n−1,n−3,…,1−n)`, `μ=(1^d,0^{n−d})`: 1, 2, 3+1=4, 0; `d(n−d)`: 1, 2, 4, 0. §0.27: `Spf W(k)[[u₁,…,u_{n−1}]]`, dimension `n−1=d(n−d)` at `d=1` | as stated; the two roadmaps agree |
| HS3.9, unramified PEL input, against §0.11 | hypotheses on each side | HS3.9 general EL/PEL: connected `G`, minuscule `μ` of weights 0, 1, `[b]∈B(G,μ⁻¹)`; §0.11: `G` connected (type D excluded), weights 0 and 1, `[b]∈B(G,μ⁻¹)`, `p=2` allowed in the unramified case | hypotheses cover the use |

Every other statement of the folder stands as in the previous review, of `6844336`: the diff since then changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS3.9 | IgusaVarietiesAndTorsionConcentration §0.11 | yes | yes | unramified local PEL data of type (A) or (C), with framing object and `J_b(ℚ_p)` |
| HS3.9 | IgusaVarietiesAndTorsionConcentration §0.27 | yes | yes | PEL Rapoport–Zink functor, formal representability and smoothness, `J_b(ℚ_p)`-action, adic generic fibre |
| HS3.9 | EndoscopicTransferAndUnitaryTraceComparison §§12.1–12.8, §12.17 | yes | yes | 12.1 modification chart, 12.3 formal `O_E`-module tower, 12.8 completed tower limits, 12.17 classical tower versus the basic Hecke fibre |
| HS3.9 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1, R07.2 | yes | yes | layers "Finite flat group schemes and `p`-divisible groups", "Dieudonné theory" |
| HS3.9 | AInfCohomology AI.2 | yes | yes | Breuil–Kisin–Fargues modules, lattices and modifications |
| Layer HS3 dependencies | IgusaVarietiesAndTorsionConcentration §0.11, §0.27 | yes | yes | as above |
| Layer HS3 dependencies | VStackSheavesAndLisseCategories VS2–VS5 | yes | yes | four layer headings in place |
| Layer HS3 dependencies | SmoothRepresentationsOfLocalGroups SR.0d–SR.3, SR.6 | yes | yes | layer headings SR.0d, SR.3, SR.6 in place |
| Layer HS3 dependencies | ClassicalAdicEtaleCohomology §§8.1–8.6, 9.4–9.7 | yes | yes | end points 8.1, 8.6, 9.4, 9.7 in place |
| Layer HS3 dependencies | DiamondSixOperations S0–S5 | yes | yes | layers S0 and S5 in place |
| Layer HS3 dependencies | AdicCoefficientsAndComparisons L0 | yes | yes | "Layer L0: Adic coefficients" |
| Layer HS3 dependencies | EnhancedDerivedSheaves E5:abstract | yes | yes | "The monoidal stable categorical baseline" |
| Layer HS3 dependencies | GeometricSatakeAndFusion GS3–GS4 | yes | yes | layer headings in place |
| Layer HS3 dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1–R07.2; AInfCohomology AI.2; EndoscopicTransferAndUnitaryTraceComparison §§12.3–12.8, §12.17 | yes | yes | as above |
| Layer HS3 dependencies | AutomorphicGaloisRepresentationsPartII AG2.6, "Minuscule local Shimura spaces and their Hecke realization" | yes | yes | the title is that of AG2.6.14 |

- The change: both changed lines are identical to `main`'s; the folder's difference from `main` is unchanged (144 insertions, 2 deletions, `Suggested.lean` identical to `main`'s).
- Cross-roadmap citations resolved at this head: the 15 rows above, and the supplier sections of HS2.19–HS2.20 again (ReductiveGroupsPartII §§RG2.3.3–RG2.3.4, DiamondsAndVStacksPartII D9.6 and D9.8, GeometricSatakeAndFusion §§0.31, 0.32, 0.37, 4.17, BunGAndNewtonStrata §1.23, PadicHodgeTheory §§7.1–7.6): all in place.
- Suppliers changed since `6844336`: ReductiveGroupsPartII gains RG2.0a.4 (Hermitian modules, unitary group schemes), PadicHodgeTheory two citation rewrites, IgusaVarietiesAndTorsionConcentration six citation rewrites; none touches a section this roadmap cites.
- D01: ReductiveGroupsPartII RG2.3 still ends with RG2.3.10 and states no étale exact sequence for `𝒢°→𝒢→i_*π₀(𝒢)`; PadicHodgeTheory Layer 7 (§§7.1–7.6) has no rigidity unit.
- Seeded sample: the targets in the changed lines (VStackSheavesAndLisseCategories, AutomorphicGaloisRepresentationsPartII AG2.6.14) are in the table; BunGAndNewtonStrata §1.23 was resolved again; the others lie in untouched passages and were not reopened. The README flags no locator as unverified.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing, so no signature or padding probe applies.
- Overlaps: no cited id is dropped by an open pull request; the two other open pull requests that touch roadmaps of this pull request do not conflict in this folder.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion; the v-sheaf local model and the admissible loci are GeometricSatakeAndFusion's (§§0.32, 0.37, 4.17), `B(G,μ)` is BunGAndNewtonStrata's (§1.23) and the unramified PEL Rapoport–Zink spaces are IgusaVarietiesAndTorsionConcentration's (§§0.11, 0.27), all cited here and not restated.

Source independence: changed passages only; the two changed lines are *Needs:* lines with no source wording, so 0 passages were compared in this round and the comparison of the earlier review stands (11 passages, 4 sources, none shared beyond formulas; largest share of the roadmap's locators FS). The arrangement was not compared, since no layer was added, removed or reordered.

Research link: HS2.19–HS2.20 state Scholze's integral local Shimura varieties at quasi-parahoric level, with the purity, completion and ad-isomorphism results of Pappas–Rapoport (2024, 2026) and the local-model functoriality of Daniels–van Hoften–Kim–Zhang (2026). ShimuraVarietiesPartII uses them for canonical integral models. This rests on the README (HS2.19–HS2.20, Downstream consumers) and on PaRa26 §1.

## Not verifiable

- The pull request's description was available to this round only in part (its first 22,000 characters or so); the title and every passage of that part that names this roadmap agree with the head, and the rest stands as the previous review read it, since the folder's change against `main` is the same.
- The journal data in the references (J. Inst. Math. Jussieu 25 (2026); Math. Ann. 395 (2026)): only the arXiv versions cited for numbering were read.
- The exact connectedness hypothesis of Liu–Zhu's rigidity theorem in HS2.19(3): the README cites it only through PaRa24 Prop. 4.1.2, and the paper was not opened.

Automatic checks set aside as false positives: the citation resolver's lead `dim.trg` is Scholze's dimension notation, defined in DiamondSixOperations, in untouched text.

## Source issues

- **Misprint** in DvHKZ at the proof of Corollary 3.3.9, p. 26: the source says the result follows from the exact sequence and Corollary 3.3.9 itself; it should be Corollary 3.3.8; affects nothing.

## For the human reviewers

- none
