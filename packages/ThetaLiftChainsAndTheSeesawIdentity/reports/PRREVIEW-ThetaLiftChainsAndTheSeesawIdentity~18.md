# Review of ThetaLiftChainsAndTheSeesawIdentity (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/ThetaLiftChainsAndTheSeesawIdentity/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `14d8d67` (0 lines), so this round reads the title and description as they now stand against this head. Accepted, with no finding: the description's counts and its account of this folder agree with the diff against `main`. There is one small correction (the family index keeps, in a sentence this pull request rewrote, the wording the description says it corrected elsewhere) and two format notes on untouched text, none blocking; the human reviewers decide whether the title and the folder name keep "the seesaw identity".

## C01 — The family index still says the chain is applied to "the Poincaré series" of a source form, the wording the description reports as corrected

The description says that the Summary of CompositeThetaLiftsAndShortForms was corrected because it "said 'the Poincaré series' of the source form", whereas 3.20 is about the image of a ramified source form under the Poincaré map, which 4.2 (c) identifies as the orthogonal projection of a Poincaré series to the forms of principal level. The family index, `TauCetiRoadmap/ShortGRH/README.md` lines 134–135, in a sentence this pull request rewrote for the new name, still reads "the chain `Θ_ϑ` applied to the Poincaré series of a ramified source form". A reader of the index and of 3.20 (line 1775: `Θ_ϑ(𝒫_{g,t}φ) = c·comp_ϑ(Ψ)(φ)`, with `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))` at line 1986) finds two different objects under the chain.

The smallest change: in the index, "applied to the image of a ramified source form under the Poincaré map (the projection of a Poincaré series to the forms of principal level)"; or, if the index is meant to stay informal, say in the description that only the Summary of CompositeThetaLiftsAndShortForms was corrected and the index sentence was not.

## N01 — Untouched text: README, introduction of Layer 4 (lines 1800–1807): the layer "rests on" comparisons that none of its sections needs

The *Needs:* lines of 4.1–4.3 cite none of AdelicUnitaryGroupsAndAlgebraicModularForms §8.5, WeilRepresentationsOnBanachSpacesOfData §§10.2, 10.9 or HolomorphicDiscreteSeriesOfUnitaryGroups §8.2 (a), §9.9; the *In standard terms* paragraphs of 2.4, 2.7 and 2.15 and the Conventions use them. The sentence could read "The Conventions and the paragraphs *In standard terms* above rest on comparisons that other roadmaps state …".

## N02 — Untouched text: README, References: two entries do not list every section that cites them

Wang (2025), Theorem 4.5, is listed for 3.13 but is also cited in 4.1 (c) (line 1908). Li (1990) is listed for 2.3 and 2.17 but is also cited in the Conventions (line 219), in 2.4 (line 690) and in 2.15 (line 1064).

## Previous findings

The previous review (at `14d8d67`) had no finding (no R item) and no small correction; it had two format notes.

- N01 — not repaired; untouched text, written again above as N01.
- N02 — not repaired; untouched text, written again above as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.20 (cited by the description), size bound in its *Method* (line 1770): `B_M^{2m}·B_M^{2ϱ+2} = M^{3fmn_m²}` | `B_M = M^{f n_m²}` (line 1453), `ϱ = m/2 − 1`; `m = 2`, `m = 4` | `m = 2`: `ϱ = 0`, `B⁴·B² = B⁶ = M^{6fn²}`, right side `3·f·2·n² = 6fn²`. `m = 4`: `ϱ = 1`, `B⁸·B⁴ = B¹² = M^{12fn²}`, right side `12fn²` | agrees; also with the bound of 2.12 (line 954) | none |
| Description: 3.20 is about "the image of a ramified source form under the Poincaré map (2.19), which 4.2 (c) identifies as the orthogonal projection of a Poincaré series" | 3.20 statement (line 1775), 4.2 (c) (line 1986) | 3.20: `Θ_ϑ(𝒫_{g,t}φ)`, `φ ∈ 𝒮_X^{ram}`; 4.2 (c): `𝒫_{g,t}φ = pr_𝒜(Poin(𝔣_φ))` | description agrees; the index sentence does not (C01) | C01 |
| Description: table rows for this folder (Layer 3, 3.18, 3.19, 3.20, 4.1) | headings at merge base against head | 5 removed, 5 added, each a retitling under the same id; 4 layers at both, 0 lacking | agrees | none |
| Description: "Fifteen section headings are retitled", title of one roadmap, "five `Suggested.lean` files … only module docstrings", index "in four places" | diff of the pull request against `main` | 15 `##`/`###` headings retitled plus 2 title lines (README and Lean of one roadmap); 5 Lean files, docstring lines only, 0 declarations; index: 2 + 1 + 2 (title, description) passages in 3 hunks | agrees | none |
| Description: "'Seesaw' now stands only for the seesaw identity of the literature and for the two steps that … 4.1 states" | every line with "seesaw" in this folder | title lines (README 1, Lean 4), namespace, the literature's identity (lines 25–56, 1784–1911, 2077, 2104), [ShortProof] paths and names; no route notion under the word | agrees (the title is named as unchanged) | none |
| Description: last bullet, 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups gains the open-image hypothesis; "the last five bullets" are corrections | diff of that README against `main`; the bullets counted | removed: "A lattice in a class is potentially crystalline"; added: "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice in a class is potentially crystalline"; five correcting bullets | agrees | none |
| Description: the generated target list prints the former titles | `umbrellas/GRH-targets.md` at this head | line 2918: "§3.20 The seesaw identity"; line 2616: 7.3 with the former title | agrees | none |

The rows of the previous reviews for untouched statements (3.19, 3.12, 3.18, 2.19, Layer 4, 4.1) stand as in the previous review, of `14d8d67`.

- Folder: 0 lines changed since `14d8d67`; against `main` 32 insertions and 32 deletions, names only.
- Source locators checked against the text: none this round (no changed passage); the seeded targets lie in untouched text and were not reread.
- Cross-roadmap citations resolved: the two citations of §3.20 in OneSidedPrimeSumBoundsAndAdmissibleData (lines 1005, 1052) use the new name; 13 READMEs name this roadmap, none cites a retitled section by its former title.
- Library declarations opened: none; `Suggested.lean` declares nothing, so there was no one-tactic probe and no `#check` comparison.
- Files changed outside the folder, against `main`: only the family's other roadmap folders and the family index (16 files, all under `TauCetiRoadmap/ShortGRH/`); nothing outside the family. The branch has merged `main` since the previous review; that merge changed no line of this folder.
- Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no message.

Overlap check: read SeesawForThetaChains, RowTowerAndRallisIdentities, ThetaLiftsForDefiniteUnitaryGroups, ThetaKernelsForUnitaryDualPairs, ThetaChainsOnDefiniteUnitaryGroups, WeilRepresentationsOnBanachSpacesOfData, DeterminantsOfThetaLiftChains, SiegelWeilAndRallisFormulasOnUnitaryGroups, CompositeThetaLiftsAndShortForms (as read for the earlier reviews; the folder is unchanged and the overlap report lists the same roadmaps); nothing shared beyond what is cited: the global seesaw identity belongs to MetaplecticAutomorphicForms §6.15, the Weil representation and the lifts in standard form to WeilRepresentationsOnBanachSpacesOfData Layer 10, and SeesawForThetaChains §6.14 is a separate identity of another proof. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 0 passages compared with 0 sources: the folder has no changed passage since `14d8d67`. Largest share [ShortProof], 55 pointer lines, more than all other sources together. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: 3.20 is a step of the upper bound in the formal proof of GRH for Dirichlet L-functions credited to Alpöge ([ShortProof], 2026, unpublished). Layer 4 places it beside the seesaw identity of the literature (MetaplecticAutomorphicForms §6.15), Li (1990), Godement (1958) and Wang (2025), Theorem 4.5. This rests on the README's summary and References.

## Not verifiable

- The description's account of the earlier pull request ("22 roadmaps", "three names") was not recomputed: it describes another change.
- The description's size of the generated target list ("102 areas, 149 roadmaps, 2,705 items") was not recomputed: the generator was not run.
- The seeded targets (1.2, 1.5, 1.7, 2.2, 2.7, 2.8, 2.13, 2.15, 2.19, 3.13, 3.14, 3.18, 4.1, 4.2, 4.3) lie in untouched text and were not reread against [ShortProof]: nothing in them changed.

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- none

## For the human reviewers

- Naming: the title and the folder name keep "the seesaw identity" (README line 1, `Suggested.lean` line 4, the family index entry), while the text calls 3.20 the chain identity and says it is not the literature's seesaw identity (lines 43–57, 1784). The description leaves the renaming to the reviewers.
- Scope: the main source [ShortProof] is an unpublished Lean repository, crediting the proof to Levent Alpöge. No refereed source states 3.20.
- Not tested: no file of [ShortProof] was read this round; earlier rounds read `SeesawIdentity.lean`, `GoodDatum.lean` and `PoincareMap.lean` only, so the wording of the other untouched passages was not compared with the source.
