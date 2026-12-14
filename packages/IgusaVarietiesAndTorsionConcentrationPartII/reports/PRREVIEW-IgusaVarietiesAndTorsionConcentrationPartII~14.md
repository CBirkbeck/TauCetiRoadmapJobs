# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 61 lines changed since `e08abbd` found no finding. One README line changed, and it repairs the previous review's first small correction: the contract now cites §AG2.5.12 for «Temperedness of regular unitary-type cuspidal forms», and that section exists in the supplier under that title. The other changed lines are `PROGRESS.md` and `STATUS.md` as they are on `main`, brought in by the merge. One small correction (the four supplier gaps inherited from `main`) and two format notes remain, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Four supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for four statements instead of citing sections that state them:

- gap:division-algebra-unitary-base-change (AutomorphicGaloisRepresentationsPartII Layer AG2.2);
- gap:unitary-discrete-local-comparison (Layer AG2.7);
- gap:auxiliary-character-finite-avoidance (EndoscopicTransferAndUnitaryTraceComparison §6.3);
- gap:unitary-torus-igusa-trace (EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25).

Each occurs as often at this head as at the merge base (5, 8, 13 and 5 times), so the change introduces none and they do not block. The contract of the second (line 728) asks for its two statements "at §AG2.7.15 «Unitary discrete-parameter export»"; that section exists and states less, as the same line goes on to say.

The repair, here or in a later pull request, is the one for a new gap: state each as a new section at the end of its supplier's layer and cite that section, or state it in this roadmap where it is special to it. The other open pull request that changes this README (#4856) already replaces gap:auxiliary-character-finite-avoidance by a citation of EndoscopicTransferAndUnitaryTraceComparison §6.30.

## N01 — Four citations of a single section's object keep the layer id

"the same replacement of AG2.3 in its step 3" (§11.9, line 602) and "the representation … of AG2.3" (contract, line 728) mean §AG2.3.14; "AG2.7's weaker predicate" (Check of §11.9, line 609) means that of §AG2.7.5; "implies AG2.7's predicate" (Scope, line 654) means that of §AG2.7.9. All are true, since the layer holds the section; naming the sections would match the citations rewritten beside them.

## N02 — Untouched text: README locators carry line numbers of a text extraction

52 lines of the README cite sources with line numbers of a text extraction, for example "CS17 lines 3950–3966" in the contract for gap:unitary-discrete-local-comparison. A reader of the published papers cannot resolve them. Each stands beside the theorem, section or printed page, so the line numbers can be dropped in a separate pull request.

## Previous findings

The previous review (of this pull request at `e08abbd`) had no finding. Its remarks at this head:

- C01 — repaired: line 726 now reads "§AG2.5.3 «Caraiani’s full away-prime compatibility» and §AG2.5.12 «Temperedness of regular unitary-type cuspidal forms»"; both headings are in the supplier under these ids.
- C02 — not repaired (inherited gaps, counts 5, 8, 13, 5 unchanged); written again as C01.
- N01 — not repaired (layer ids at lines 602, 609, 654, 728); written again as N01.
- N02 — not repaired (extraction line numbers, untouched text); written again as N02.

## Verified sound

| Statement (changed citation) | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Contract line 726 → §AG2.5.12 «Temperedness…» | `n = 1`; `n = 2` unramified | `n = 1`: unitary character, weight `0 = n−1`. `n = 2`: `|α_i| = 1`, eigenvalues `q^{1/2}α_i` of `rec(π_v|det|^{−1/2})`, weight `1 = n−1` | supplier's "pure of weight `n−1`, geometric" agrees with the README's normalisation `rec(Π_v|det|^{(1−n)/2})` |
| Contract line 726 → §AG2.5.3 | supplier statement | `WD(r|_{G_{L_v}})^{F-ss} ≅ ι⁻¹rec(π_v|det|^{(1−n)/2})` with `N`, every `v ∤ ℓ`, CM `L`, regular algebraic CSD cuspidal: the README's "every place not above `ℓ`" | agrees |

The rows for the untouched statements stand as in the previous review, of `e08abbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts (line 726) | AutomorphicGaloisRepresentationsPartII §AG2.5.3 | yes (`### AG2.5.3 Caraiani’s full away-prime compatibility`) | yes | compatibility with monodromy at every `v ∤ ℓ` |
| Exact supplier contracts (line 726) | AutomorphicGaloisRepresentationsPartII §AG2.5.12 | yes (`### AG2.5.12 Temperedness of regular unitary-type cuspidal forms`) | yes | temperedness at all finite places, the purity input to §AG2.5.3; changed |

- Change read: 1 README line (the contract line above); `PROGRESS.md` (+9) and `STATUS.md` (+33, −17) are identical to `main`'s at this head; against `main` the folder still differs by the same 21 README lines, no heading, layer or Lean declaration removed or added.
- Supplier sections opened: 2 of AutomorphicGaloisRepresentationsPartII (§§AG2.5.3, AG2.5.12), statement and *Needs* line each; that README is identical to `main`'s at this head.
- Source locators: none in the changed line; the seeded sample does not fall in the changed passage.
- Dependency check: `depcheck: 24 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 89, 104), nothing else; the file is unchanged.
- Changes outside the folder against `main`: 91 files in 86 other roadmap folders, all named as the pull request's own; no other file.
- Overlaps: #4856 conflicts with this README and #5417 merges cleanly, as before; no open pull request drops an id this README cites, and none adds one it cites.
- Description against the head: "Citations elsewhere that name a single section's title or object now name that section" describes this folder's change, up to the four layer citations of N01.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. The change adds no object; temperedness and away-prime compatibility belong to AutomorphicGaloisRepresentationsPartII and are cited here.

Source independence: changed passages only; the one changed line differs from the previous head by a section id, so 0 passages needed comparing; largest share CS17; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is Proposition D.1.3 of Liu–Tian–Xiao–Zhang–Zhu 2022, used for Rankin–Selberg motives. Rests on the README's references and on CS17 and LTXZZ as read.

## Not verifiable

- The description's entries after the one for AutomorphicPadicLFunctionsPartII: the copy read was cut off there, so an entry for this roadmap, if there is one, was not compared with the head.
- The counts the description gives for its section checker: they concern the whole repository and were not recomputed.
- A name-resolution lead on `LocallySymmetric.FrankeInput` (contract line 769, untouched): cited as a hypothesis of ArithmeticLocallySymmetricSpaces ALS.5b.4, a roadmap name and not a library declaration; not pursued further.

## Source issues

- none

## For the human reviewers

- none
