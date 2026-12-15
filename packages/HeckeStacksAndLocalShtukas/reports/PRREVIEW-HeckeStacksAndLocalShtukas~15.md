# Review of HeckeStacksAndLocalShtukas (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a3c0f35`, which read the pull request's title and whole description against this head: the folder is accepted, with no finding, one small correction and two format notes, none blocking. Everything the description says of this roadmap agrees with the head (the two new sections, the rewritten Scope sentence, the new supplier DiamondsAndVStacksPartII, the source locators, the new consumer), and its counts (154 gap declarations, 106 new units in 27 suppliers, 51 README files, twelve Lean files) were recomputed and hold. The one correction is to the sentence on #4629, which lists this roadmap and counts two conflicts where there are three. Nothing is left for a human to decide.

## C01 — The description says #4629 conflicts with this pull request in two READMEs; at the two heads it conflicts in three

The paragraph on #4629, which names HeckeStacksAndLocalShtukas among nine shared READMEs, says that #4629 "conflicts with this one in two of them, ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII". A trial merge of this head with #4629's head `c60dbbb` stops in a third, `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md`, in one hunk: the Layer 2 dependencies sentence on Section 2.1, where #4629's latest commit cites CompactGroupsPartII §2.1 in place of `gap:banach-gfinite-density` and this pull request rewrites the same paragraph. A reader who rebases by the description would not expect it. The nine shared READMEs are right, and this roadmap's README merges without conflict.

The text that would be right: "… and conflicts with this one in three of them, AutomorphicFormsOnReductiveGroups, ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII. In AutomorphicFormsOnReductiveGroups both change the Layer 2 dependencies sentence on Section 2.1; the second to merge keeps #4629's citation of CompactGroupsPartII §2.1 there."

## N01 — Three places still cite the two IgusaVarietiesAndTorsionConcentration sections as IG.0.11 and IG.0.27

Carried from the review of `a3c0f35`, the folder being unchanged. Scope and ownership (lines 2588 and 2632) and the supplier-contract row (line 2706) write `IG.0.11` and `IG.0.27`, while the *Needs:* line of HS3.9 and the Layer HS3 dependencies write `§0.11` and `§0.27`, the ids that roadmap's headings carry. The three lines are as on `main`; writing `§0.11` and `§0.27` there too would make the README cite each section in one way.

## N02 — Downstream consumers names one of the two roadmaps that now use HS2.19

Since `a3c0f35` this pull request makes HodgeClassesForJacquetLanglands cite HS2.19, item 3 (the one-point de Rham rigidity), in its §0.2 and in a new supplier-contract subsection, as the description says. The sentence this pull request adds to Downstream consumers (line 2572) names ShimuraVarietiesPartII only. It stays true; a clause naming HodgeClassesForJacquetLanglands and item 3 would let a reader of this roadmap see both uses.

## Deferred findings

- D01 — stands

## Previous findings

- none: the review of `a3c0f35` raised no finding and no small correction. Its format note N01 is not repaired (the folder did not change) and is written again above; its deferred point is accounted for above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| HS2.19 item 3, which the description quotes: a torsor de Rham at one classical point is de Rham; boundedness convention (Hodge type `μ⁻¹`, Hodge–Tate type `μ`) | `G=G_m`, `μ(z)=z`, bases of `ℤ_p(1)` | `D_dR(ℚ_p(1))=t⁻¹K`, jump at −1 = type `μ⁻¹`; `D_cris=(ℚ̆_p,p⁻¹σ)`, `κ(p⁻¹)=−1`, so `[b]∈B(G_m,μ⁻¹)` | the Check agrees with item 1's `B(G,μ⁻¹)` and the supplier row's `D_cris(ℚ_p(1))` |
| HS2.19 first Check: reduction `X_𝒢(b,μ⁻¹)` for `G_m` | `b=p⁻¹`, `b=p` | `g⁻¹bσ(g)=b·σ(g)/g`, `σ(g)/g∈Z̆_p^×`; `Adm(μ⁻¹)={p⁻¹}`: valuation −1 = −1 for all `g`, set `Q̆_p^×/Z̆_p^×≅ℤ`; valuation +1 ≠ −1, empty | as stated |
| HS2.19 third Check: `Π_𝒢≅ℤ/2` and two points against one | `Ω=(ℤ/2)²`, `σ` the swap, `π₀(𝒢)=diag` | `Ω^σ=diag`, `Ω_σ=Ω/diag`, both of order 2; `H¹(ℤ_p,𝒢)=diag_σ`, order 2, image 0 in `Ω/diag`; `(Ω/diag)^σ` has 2 points; `G(ℚ_p)→Ω^σ=diag`, so `G(ℚ_p)=𝒢(ℤ_p)`, 1 point | 2 = `|Π_𝒢|`·1, as item 1 requires |
| Description: 154 gap declarations closed | per README, gap slugs at the merge base `72435ad` that the head lacks | 27 READMEs lose slugs, sum 154 (largest: GanGrossPrasadUnitaryGroups 34, ShimuraVarietiesPartII 19); none gains one; 129 + 25 = 154 | the title's count holds |
| Description: 106 new units in 27 suppliers; 51 README files and twelve Lean files | its own list of new units; the files changed against `main` | list: 27 lines, 106 ids; files changed: 51 `README.md`, 12 `.lean`, in 51 folders | as stated |
| Description: #4629 conflicts in two READMEs | trial merge of `05a3627` with `c60dbbb` | 3 conflicting files; AutomorphicFormsOnReductiveGroups has 1 hunk (line 667 of the merged file); this roadmap's README has 0 | C01 |

Every other statement of the folder stands as in the previous review, of `a3c0f35`: the folder did not change.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| HS2.19 | DiamondsAndVStacksPartII §D9.6, §D9.8 | yes | yes | "D9.6 Prekimberlites and their analytic locus", "D9.8 Formal neighbourhoods of locally closed subsets of the reduction" |
| HS2.19, HS2.20 | GeometricSatakeAndFusion §§0.31, 0.32, 0.37, 4.17 | yes | yes | the four headings are in place, with the titles the *Needs:* lines quote |
| HS2.19, HS2.20 | ReductiveGroupsPartII §§RG2.3.3–RG2.3.4 | yes | yes | "Bruhat–Tits and parahoric group schemes", "associated, quasi- and very special parahorics" |
| HS2.19 | PadicHodgeTheory Layer 7 | yes | yes | "Relative de Rham objects and period equivalences", §§7.1–7.6 |
| HS2.19 | BunGAndNewtonStrata Layer 1 | yes | yes | §1.23 "Acceptable classes B(G,{μ})" |
| HodgeClassesForJacquetLanglands §0.2 (consumer) | HS2.19, item 3 | yes | yes | applied to a `GL_N(ℤ_ℓ)`-torsor over a connected scheme smooth over `ℚ_ℓ`: within item 3's hypotheses |

- Description passages on this roadmap read against the head, in the whole description (the quoted copy is cut; the full text was read): 6, all agreeing (supplier-changes sentence; HodgeClassesForJacquetLanglands bullet; list of new units; Sources; roadmaps cited for the first time; the #4629 paragraph, for this folder).
- Sources sentence: the locators it does not list as exceptions (PaRa26 Definition 2.4.1, Propositions 3.2.1–3.2.2, Theorem 2.5.5, Proposition 5.3.1; PaRa24 Propositions 2.6.3 and 4.1.2, Theorem 2.7.7, Corollary 2.7.10, §4.9.1; DvHKZ Lemma 4.3.4, (4.3.1)) are all in ShimuraVarietiesPartII's README on `main`; [GLX] is in this README on `main`; DiamondsAndVStacksPartII is not named in it on `main`.
- Cross-roadmap citations resolved at this head: the 6 rows above, and AutomorphicGaloisRepresentationsPartII AG2.6.14 and IgusaVarietiesAndTorsionConcentration §§0.11, 0.27 again.
- Suppliers changed since `a3c0f35`: none of the cited sections; among the roadmaps that name this one, HodgeClassesForJacquetLanglands (new citations of HS2.19) and ShimuraVarietiesPartII (6 lines, none on HS2.19–HS2.20).
- D01: ReductiveGroupsPartII RG2.3 still ends with RG2.3.10 and states no sequence `𝒢°→𝒢→i_*π₀(𝒢)`; PadicHodgeTheory Layer 7 (§§7.1–7.6) has no rigidity unit.
- Seeded sample: no passage changed, so no target falls in a changed passage; BunGAndNewtonStrata §1.23, VStackSheavesAndLisseCategories (as in the previous review) and AG2.6.14 were resolved again. The README flags no locator as unverified.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 32 roadmaps, 139 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file (38 lines) declares nothing, so no signature or padding probe applies.

Overlap check: read IgusaVarietiesAndTorsionConcentration, BunGAndNewtonStrata, GeometricSatakeAndFusion; the v-sheaf local model and the admissible loci are GeometricSatakeAndFusion's (§§0.32, 0.37, 4.17), `B(G,μ)` is BunGAndNewtonStrata's (§1.23) and the unramified PEL Rapoport–Zink spaces are IgusaVarietiesAndTorsionConcentration's (§§0.11, 0.27), all cited here and not restated. No cited id is dropped by an open pull request; #4629 and #5417 also change this README and both merge with it without conflict.

Source independence: changed passages only; no passage of the folder changed, so 0 passages were compared in this round and the comparison of the earlier reviews stands (11 passages, 4 sources, none shared beyond formulas; largest share of the roadmap's locators FS). The arrangement was not compared, since no layer was added, removed or reordered.

Research link: HS2.19–HS2.20 state Scholze's integral local Shimura varieties at quasi-parahoric level, with the purity, completion and ad-isomorphism results of Pappas–Rapoport (2024, 2026) and the local-model functoriality of Daniels–van Hoften–Kim–Zhang (2026). ShimuraVarietiesPartII uses them for canonical integral models. This rests on the README (HS2.19–HS2.20, Downstream consumers) and on PaRa26 §1.

## Not verifiable

- The description's statements about the other fifty folders were checked only through its counts and the #4629 paragraph; each folder has a review of its own.
- The journal data in the references (J. Inst. Math. Jussieu 25 (2026); Math. Ann. 395 (2026)): only the arXiv versions cited for numbering were read.
- The exact connectedness hypothesis of Liu–Zhu's rigidity theorem in HS2.19(3): the README cites it only through PaRa24 Proposition 4.1.2, and the paper was not opened.

Automatic checks set aside as false positives: the citation resolver's lead `dim.trg` is Scholze's dimension notation, defined in DiamondSixOperations, in untouched text.

## Source issues

- **Misprint** in DvHKZ at the proof of Corollary 3.3.9, p. 26: the source says the result follows from the exact sequence and Corollary 3.3.9 itself; it should be Corollary 3.3.8; affects nothing.

## For the human reviewers

- none
