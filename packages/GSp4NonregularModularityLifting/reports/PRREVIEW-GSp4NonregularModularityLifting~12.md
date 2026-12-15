# Review of GSp4NonregularModularityLifting (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a3c0f35`: the folder is byte-identical to the head the previous review accepted, so this round read the pull request's title and description against the folder's change from `main` and against this head. Every sentence they give to this roadmap is what the head shows (the new §2.9 and its list entries, three contracts turned into citations, 16 contracts still declared, source locators by theorem and printed page), and no change to the folder is left unstated. No finding; one small correction on untouched text is carried over (the 16 inherited contracts), not blocking, and there is no format note. Two earlier points stay deferred to AutomorphicGaloisRepresentationsPartII, and BCGP25's publication status is still for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — Untouched text: the 16 remaining "What … must provide" paragraphs of Exact supplier contracts are inherited from `main` and still declared

Sections of this README rest on them: the monodromy clause of §2.9 cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract)", which SR.4.5 does not state at this head, so that clause is as conditional as §2.6. In a separate change each contract would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited; for the pure-monodromy uniqueness of BCGP25 Remark 1.8.20, the end of ArithmeticGaloisRepresentations Layer 2, whose §2.6 defines purity of Weil–Deligne representations, is a natural place.

## Previous findings

- C01 (16 inherited contracts) — not repaired: the folder is unchanged; 16 paragraphs "What … must provide" remain in Exact supplier contracts; carried as C01 above (not blocking).
- The previous report had no finding (R-numbered); D01 and D02 are accounted for under Deferred findings.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Description: "three contracts become citations … Its other 16 contracts stay declared" | Count at merge base and at head | `main` has 19 "must provide" paragraphs, head has 16; the three "Consume §…" paragraphs replace exactly 3; 19−3=16 | description true | none |
| Description: §10.1 *Needs:* and Layer 10 dependencies cite ArithmeticGaloisRepresentations §7.13 "in place of §§7.10–7.11" | Both lines at head and at merge base | README lines 1205 (under §10.1) and 1338 (Layer 10 Dependencies) read §7.13; merge base reads §§7.10–7.11 on both; supplier heading "7.13 Integral enormousness for GSp₄" exists | description true | none |
| Description: "besides §2.9, its list entries and the three contracts above, source locators cite theorems and printed pages, not extraction line numbers" | Every −/+ pair of the folder's diff from `main`, locators stripped | 83 removed, 99 added lines; 70 pairs differ only by a removed line-number locator; the other 13 are §2.9's 3 list entries, 2 Needs/dependency lines, 3 contracts, 5 locator rewrites; 0 line-number locators left | description true; nothing unstated | none |
| §2.9, third Check (cited by the description as the new unit): the twist χ̃v is unit-valued | Valuations entry by entry; the inverse-absolute-value variant | χv: 0,−1,−1,−2; λv: 0,1,1,2; sum 0,0,0,0; ρ_Gν^(−3/2): 0,−1,−2,−3, cancelled by its absolute value (0,1,2,3). With the inverse absolute value: 0,−2,−4,−6 | Check true; excludes the inverse convention | none |
| §2.9, first Check: paired Frobenius products | a·(q_v/a), b·(q_v/b); arithmetic Frobenius | q_v and q_v on geometric Frobenius; q_v⁻¹ after inverting all four | agrees with multiplier ε⁻¹, ε(Frob)=q⁻¹ | none |

The rows for the untouched statements stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.1 (unchanged this round; cited by the description) | ArithmeticGaloisRepresentations §7.13 | yes, heading "7.13 Integral enormousness for `GSp₄`" at this head | yes, as read in full by the review of `a3c0f35`; heading re-resolved only | no section changed since `a3c0f35`, so no new citation to resolve |

- Source locators checked against the text this round: none new; no passage changed. The seeded sample falls in no changed passage.
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved this round: the 13 section headings of OrdinaryAutomorphicFormsAndModularityLiftingPartII that the two rewritten contracts name (§§1.3, 2.1–2.2, 3.1–3.2, 4.7–4.8, 5.2, 5.4–5.6, 6.3–6.4) and ArithmeticGaloisRepresentations §7.13, all present. A tool lead that "IntegralHeckeAndGaloisDeterminants Layers 3" is missing is a misreading of "Layers 3a–3b", which that README has.
- Record: 12 layers at the merge base, 12 at the head, none retitled; one heading added against `main` (§2.9), none removed; no Lean declaration added, removed or restated.
- Automatic checks: all passed at this head (16 supplier contracts inherited from `main`, C01). `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 31 roadmaps, 144 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Title and description, read in full: the title's "154 declared supplier gaps" is a count over the whole pull request and is not this folder's to check; "changes 51 README files and twelve Lean files" matches 51 and 12 files against the merge base, none outside the roadmap folders; "Also changed by #5417" agrees with the open heads, which merge cleanly.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AbelianSurfacesModularity, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII; nothing shared. No id this README cites is dropped by an open pull request and this pull request drops none; the two ids that two pull requests both add are in other folders and this README cites neither.
- Source independence: changed passages only; 0 passages compared with 0 sources, since no line of the folder changed since `a3c0f35`; largest share CG20, as in the previous review; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope/licence.** §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
