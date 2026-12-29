# Review of PotentialAutomorphyInfrastructure (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review with no finding. The folder has not changed since `ff00df2` (0 lines), and the pull request's own change to it is still the one row of the supplier contracts that the earlier reviews accepted; I checked that row again against AutomorphicGaloisRepresentationsPartII AG2.6.34, AG2.6.35 and AG2.0.14, which are unchanged. This round read the pull request's title and description against the head: one small correction (the entry for this roadmap understates what its row now says). Two format notes on untouched text are carried over; none of the three blocks. One question for the author and one licence point for the human reviewers remain.

## C01 — The description's entry for this roadmap names the pages and the hypothesis, but not the narrowed citation or the added derivation of oddness

The description lists this roadmap under "one correction each" as "pages and hypothesis of ACC Lemmas 7.1.9–7.1.10". The changed row of the supplier contracts does three things: it corrects the pages to 1093–1094 and adds the absolute-irreducibility hypothesis (both stated), it replaces the citation of the group `AG2.6` by the two sections `AG2.6.34` and `AG2.6.35`, and it adds a derivation of the oddness of the weight-zero `GL₂` system from AG2.6.34's sign formula and AG2.0.14's good-place determinant (`det r_λ(c_v)=−1`). A reader of the description would not expect the last two.

A text that would be right: "PotentialAutomorphyInfrastructure (pages and hypothesis of ACC Lemmas 7.1.9–7.1.10; the contract row cites AG2.6.34 and AG2.6.35 of AutomorphicGaloisRepresentationsPartII in place of AG2.6 and derives the oddness of the weight-zero `GL₂` system from AG2.6.34 and AG2.0.14)". The rest of the description that bears on this folder holds at this head: against `main` the pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file (107 files), and the eleven entries marked **strengthened** are eleven.

## N01 — Untouched text: the README does not say that its code-font target names are proposed names

In `TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, Conventions: about 140 target names in code font (for example `siegel_coefficient_retract`) are declared nowhere, and `Suggested.lean` declares nothing. One sentence in Conventions would tell a reader that these are proposed names.

## N02 — Untouched text: Koshikawa and Caraiani–Newton are named but have no entry in References

§1.0 (line 428) names the Caraiani–Newton middle-degree export, and the IgusaVarietiesAndTorsionConcentration supplier row (line 2251) names Koshikawa's global vanishing. Neither work is in References. Either add them, or say once that they are cited as in IgusaVarietiesAndTorsionConcentration IG.7.14–IG.7.15.

## Questions for the author

- The row's unchanged middle clause says that `GL₂` supplies irreducibility and genericity (the (DGI) conclusion of ACC Lemma 7.1.10). AG2.6.35's target proves only weak ⇒ very weak compatibility, claims Lemma 7.1.10's conclusions by reference, and calls the lemma's rank-two argument "an arithmetic consumer in PA.1". Which section proves the (DGI) conclusion? What stopped me: "PA.1" is defined nowhere in AutomorphicGaloisRepresentationsPartII (its only occurrence is in AG2.6.35, line 3351). The clause is as on main.

## Previous findings

The previous report (of `ff00df2`) had no finding; its two format notes are accounted for here.

- N01 — not repaired: untouched text; Conventions still has no sentence on proposed names. Carried as N01.
- N02 — not repaired: untouched text; lines 428 and 2251 still name the two works with no References entry. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Supplier row (line 2265), oddness: `μ_λ(c_v)=(−1)^{n−1+w}χ_v(−1)` at `n=2`, `w=0` | `χ_v(−1)=+1`; wrong model `χ_v(−1)=−1`; `n=3`, `w=0` | `(−1)^1·(+1)=−1`; wrong model `+1`, excluded by AG2.6.34's required sign `(−1)^{n+w}=+1`; `n=3`: `(−1)^2·(−1)=−1` with required `χ_v(−1)=−1` | holds; AG2.6.34 read again at line 3341 |
| Row: `μ_λ=det r_λ` for `n=2` | good place `v` | `μ_λ=ε_ℓ^{1−n}r_χ=ε_ℓ⁻¹r_χ` at `n=2`; AG2.0.14 has `t_{v,n}∈A^×` as determinant datum | holds |
| Description: "91 READMEs and 15 `Suggested.lean` files and adds the classification file" | file counts of the change against the merge base `b25317f` | 91 READMEs, 15 Lean files, 107 files in all = 91+15+1 | true |
| Description: "the other eleven are marked **strengthened** below" | count of the marked entries | 11 (VectorBundlesAndIsocrystals L5; AdmissiblePairs §§2.7, 4.2, 12.3; AutomorphicPadicLFunctionsPartII §5.9; DiamondsAndVStacksPartII D7.3; PadicHodgeTheory §4.4; ArithmeticStatisticsPartII §1.6; EuclideanJordanAlgebras §6.3; Igusa 3.0f; ModularIwasawa §8.7a); record file has 48 `strengthened` entries | true |

Rows for the other statements stand as in the previous review, of `ff00df2`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts row, line 2265, very weak compatibility | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes, line 3347 | yes | weak ⇒ very weak |
| same row, `GL₂` irreducibility and genericity | AutomorphicGaloisRepresentationsPartII AG2.6.35 | yes | by reference only | unchanged clause, as on main; question for the author |
| same row, multiplier sign | AutomorphicGaloisRepresentationsPartII AG2.6.34 | yes, line 3337 | yes | formula and required sign both stated |
| same row, good-place determinant | AutomorphicGaloisRepresentationsPartII AG2.0.14 | yes, line 629 | yes | Hecke eigensystem determinant |

- Change since `ff00df2`: none in the folder. The folder differs from the merge base by the one README row only (1 insertion, 1 deletion); the diff adds no section, target or source.
- Source locators checked against the text this round: 0 (no locator changed; ACC Lemmas 7.1.9–7.1.10 at pp. 1093–1094 stand as checked in the review of `ff00df2`).
- Cross-roadmap citations resolved: AG2.6.34, AG2.6.35, AG2.0.14 at this head; AutomorphicGaloisRepresentationsPartII's README is unchanged since `ff00df2` and equal to the merge base's.
- Seeded sample: none of the fifteen targets lies in changed or affected text.
- Automatic checks: all passed at this head. `lake env lean` on `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: exit 0, no output (the file declares nothing; its docstring names the missing carriers, so no one-tactic probe or signature comparison applies). Dependency check, verbatim: `depcheck: 168 roadmaps, 1173 edges, 0 problem(s)`. Section check, verbatim: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Record: 6 layers at the merge base and at this head; no heading, item or declaration removed or retitled. `metadata.toml` has `core = true`, right for a number-theory roadmap.
- Changes outside the folder: all in the roadmap folders the pull request owns, plus its one fingerprint-change record; nothing else.
- Filed text: none found.

Overlap check: read CrystallineLocalGlobalCompatibilityCM, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensions, PotentialModularityAndCompatibleSystems, AutomorphicGaloisRepresentationsPartII; the multiplier sign and very weak compatibility of `R_π` are owned by AutomorphicGaloisRepresentationsPartII AG2.6.34–AG2.6.35, as the row says; nothing else shared. The one other open pull request that changes this folder merges cleanly with this one; no cited id is dropped by an open pull request, and this pull request drops no id of this roadmap.

Source independence: changed passages only. No passage changed since `ff00df2`; the pull request's one row was compared with ACC Lemmas 7.1.9–7.1.10 in the review of `ff00df2` (1 passage, 1 source, none shared beyond standard terms). Largest share `acc`, about 182 of 215 parenthesised locators. Contents not compared again: the change adds, removes and reorders no layer.

Research link: Layers 1, 3 and 5 are the local–global compatibility and automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, Annals §§4–6); Layer 2's rank-two lemmas are those of ACC §7.1, BCGNT §6.1 and BCGP §9.1. Rests on the README's Summary and References and on `acc` §7.1.

Scope: mainstream mathematics — number theory; the headline lifting and compatibility theorems are those of Allen et al., Annals of Mathematics 197 (2023), 897–1113, venue read from the article's title page and running heads; BLGGT (Annals 179, 2014) and Qian (Inventiones 231, 2023) as the README's References give them. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- BCGP §9.1 was not opened: that oddness of the weight-zero `GL₂` system is the setting of BCGP Lemma 9.1.10 is taken from §§2.22–2.23.
- Whether AG2.6.35 delivers Lemma 7.1.10's (DGI) conclusion is a question about that supplier's route and was not settled (the question for the author).
- The venues of BLGGT and Qian were not read from the sources in this round.
- The description's counts of fingerprint changes (2469 sections in 86 roadmaps, 2421 editorial) were not recomputed; only the 48 `strengthened` entries of the record were counted.

## Source issues

- none

## For the human reviewers

- Licence: References link Geraghty's 2010 manuscript and Larsen's "Maximality of Galois actions for compatible systems" through web.archive.org snapshots of the authors' former pages (`TauCetiRoadmap/PotentialAutomorphyInfrastructure/README.md`, References, lines 2339 and 2345), not a live author page or the publisher.
