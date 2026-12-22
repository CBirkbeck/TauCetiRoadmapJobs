# Review of LocalUniformization (pull request #7690 at 02752b8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `dfe5efa`, and of the pull request's title and description against this head. The change is one entry under `## Downstream consumers` naming ResolutionInPositiveCharacteristic as the user of §§0.5 and 2.6; it repairs the previous small correction, and what it says of that roadmap is true at this head. The title and description describe this folder's change correctly. Accepted with no finding, no small correction and two format notes carried from the previous review, neither blocking; nothing is left for a human to decide.

## N01 — §0.5 writes the local ring as `𝒪_{X,x}` where the rest of the README writes `O_{X,x}` (for example in §§3.2 and 3.4); one spelling would let a search find both.

## N02 — Untouched text: README §1.2 could record that `α ↦ val_{y,α}(f)` is continuous on `ℝ_{≥0}^d`.

Carried from the earlier reviews (Jonsson–Mustaţă, Proposition 3.1; it also follows from the formula of §1.2, a minimum of finitely many linear functions of `α`). For a separate pull request; it does not block.

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: "ResolutionInPositiveCharacteristic, which reduces log resolution by one blow-up over a perfect field to a graded affine statement, takes the points of its blow-ups … (§2.6), and reads an integral separated scheme … (§0.5)."
- N01 — not repaired: §0.5 still writes `𝒪_{X,x}`; carried as N01 above.
- N02 — not repaired (untouched text): carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.5 (b), cited by the new consumer entry | `X = 𝔸¹_k`, `T = k[x]_{(x)}`; candidates `(0)`, `(x)`, `(x−1)` | `(x)`: stalk `= T`, a centre; `(0)`: stalk `K`, `1/x ∉ T`; `(x−1)`: `1/x` in the stalk, not in `T`. One centre | holds | none |
| §2.6 (a), (b), (f), cited by the new consumer entry | `A = ℤ`, `M = 2ℤ ⊆ A`, `K = ℚ`; `R = ℤ_(3)`, `R = ℤ_(2)` | chart `ℤ[M/2] = ℤ`; points `ℤ_(p)`, `ℚ`. `ℤ_(3)·M = ℤ_(3)` and `ℤ_(3) = A_{(3)}`; `ℤ_(2)·M = 2ℤ_(2) ≠ ℤ_(2)`, still `A_{(2)}` as `M` is principal | holds | none |
| New entry: ResolutionInPositiveCharacteristic uses §§0.5 and 2.6 | its Conventions, §§3.3, 5.5, 5.6, 6.1–6.3, 7.1 and supplier contracts at this head | cites "LocalUniformization §0.5 (centres)" in §§6.1–6.3, 7.1; "LocalUniformization §2.6 (blow-up points)" in §§3.3, 5.5, 5.6, 6.3, 7.1; its Summary states GAR_k ⇒ (R)_k over perfect `k` | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `dfe5efa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (new entry) | ResolutionInPositiveCharacteristic (as a consumer, no section; not a supplier citation) | yes, added by this pull request | yes | the entry is no `*Needs:*` line and creates no supplier edge; the dependency check shows none |

- Change since `dfe5efa`: 4 inserted lines, 0 deleted, all in the list under `## Downstream consumers`; the entry carries no statement, proof, instruction, gap wording or hidden text. No section, target, source, layer or Lean declaration is added, removed or changed.
- Cross-roadmap citations resolved (1 roadmap, 2 ids): ResolutionInPositiveCharacteristic at this head cites LocalUniformization §§0.5 and 2.6 on its `*Needs:*` lines, in its Dependencies and in its supplier contracts; both ids are headings of this README.
- Dependency check: `depcheck: 83 roadmaps, 329 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/LocalUniformization/Suggested.lean`: `sorry` warnings only, no error. The file is unchanged since the merge base.
- The pull request's text against this head: the title names the roadmap the pull request adds; the description says of this folder "new sections at the end of a layer … in `LocalUniformization` also one entry under its downstream consumers naming this roadmap as the user of §§0.5 and 2.6 … nothing else in those folders changes", which is what the diff against the base shows (98 insertions, 0 deletions: §0.5 after §0.4, §2.6 after §2.5, the one entry). No heading or Lean declaration is removed or renumbered; no supplier is added to or dropped from this roadmap. The files changed outside the folder are the pull request's four other roadmap folders only.
- Overlaps: no other open pull request changes this folder; no id this README cites is dropped; the ids two pull requests add (SchemeAndStackFoundations §§0.32 and 4.26) are in another folder and are stated in the description.
- Fingerprints: no unit of the folder changes fingerprint.
- Filed text: none found.

Overlap check: read NormalizedLinksAndModelFunctions, AdicCoefficientsAndComparisonsPartII, WeakFactorizationOfBirationalMaps, DefectOfValuedFields; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only. 1 passage (the new consumer entry) compared with the Summary of ResolutionInPositiveCharacteristic and with no source, as it cites none; nothing shared; the change adds no locator, so the largest share stays with KK05; contents not compared again, no layer added, removed or reordered.

Research link: Layers 5 and 7 state Knaf–Kuhlmann (2005), Cutkosky (2022) and the height-one reductions of Novacoski–Spivakovsky (2014) and Temkin (2024), current approaches to local uniformization in positive characteristic; the added §§0.5 and 2.6 serve a positive-characteristic resolution roadmap. Rests on the README and on KK05, NS14 and T24.

Scope: mainstream mathematics — the roadmap on main states Knaf–Kuhlmann (Ann. Sci. ÉNS 38, 2005, verified on the article's first page) and Huneke–Swanson (Cambridge University Press, LMS LNS 336, 2006, title page); added §§0.5, 2.6 are standard facts on centres and blow-up charts (HS06 Definition 5.6.2; stacks Tags 0804, 0806).

## Not verifiable

- The description's sentence on AI assistance (the number of review and red-team rounds): not checked.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
