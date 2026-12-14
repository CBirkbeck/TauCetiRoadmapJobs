# Review of LocalGaloisDeformationRings (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `3d2f4bb`: the folder is identical, and this round read the pull request's title and description against it. Every sentence of the description about this folder (the new §1.26, its consumer, its place at the end of Layer 1, the file counts) agrees with the head, and the mathematics of §1.26 was recomputed in three instances. No finding and no small correction: accepted, with two format notes carried from the previous review, neither blocking. Nothing is left for the human reviewers.

## N01 — Another open pull request adds a different §SR.5.4 to SmoothRepresentationsOfLocalGroups

This pull request's §SR.5.4 of SmoothRepresentationsOfLocalGroups, cited by the same consumer that cites §1.26, shares its id with the §SR.5.4 that #4856 adds there. The second to merge renumbers its addition and its citations. Nothing in LocalGaloisDeformationRings changes.

## N02 — One citation of IntegralHeckeAndGaloisDeterminants keeps the older spelling

In the paragraph on Tau Ceti's Kummer maps just before the supplier contracts (line 4220) the supplier's layers are written "Layers IHG.0–IHG.1", while the Needs lines (for example line 844) write "Layers 0–1" for the same two layers. Both resolve; one spelling would read better.

## Previous findings

The previous report had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 — not repaired (nothing to repair in this folder): #4856 and this pull request both still add a §SR.5.4 to SmoothRepresentationsOfLocalGroups; written again as N01.
- N02 — not repaired: line 4220 still reads "Layers IHG.0–IHG.1"; written again as N02.

## Verified sound

**Adversarial table.** The folder did not change since `3d2f4bb`; the row is for §1.26, the statement the pull request's description cites for this folder.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.26 (1), relative dimension `d²+d²[K:ℚ_p]` | `d=1`, `K=ℚ_p`, `p` odd; `d=2`, `K=ℚ_p` | `μ=1`, `R□=𝒪[[X,Y]]`: 2 = 1+1; `d=2`: Euler characteristic gives `d²−h⁰+h¹−h² = 4+4 = 8`, the formula's value | agrees | none |
| §1.26 (3), minimal primes ↔ characters of `μ`; product only after inverting `p` | `p=2`, `K=ℚ_2`, `d=1`, `E=ℚ_2` | `μ={±1}`, `R□=ℤ_2[T]/(T²−1)[[X,Y]]`: 2 minimal primes = `|μ|`; mod 2 `(T+1)²`, connected, so no product before inverting 2 | agrees; Check true | none |
| §1.26, hypothesis that `E` contains the `|μ|`-th roots of unity | `p` odd, `K=ℚ_p(ζ_p)`, `d=1`, `E=ℚ_p` | `ℚ_p[μ_p]≅ℚ_p×ℚ_p(ζ_p)`: 2 minimal primes, not `p`; variables `[K:ℚ_p]+1=p`; `ℤ_p[ζ_p]⊗ℤ_p[ζ_p]` has `p−1` minimal primes | hypothesis needed, as the Check says | none |

The rows for the untouched statements stand as in the previous review, of `3d2f4bb`.

No section changed since `3d2f4bb`, so there is no new supplier citation to tabulate; §1.26's Needs line cites only sections of this roadmap (1.1, 1.12, 1.16, 1.19, 1.24), all present.

- Pull request's text against the head, 7 statements checked: the folder is on main and revised (19 insertions, 1 deletion, README only); one new unit §1.26 at the end of Layer 1, after §1.25 and before the layer's Examples; no heading, layer or id removed or renumbered; the one changed old line is a sentence appended at the end of the last paragraph of Downstream consumers; the table of new units sums to 35 units in 16 suppliers and its row "LocalGaloisDeformationRings §1.26, CompletedCohomologyAndLocalGlobalCompatibilityPartII" is right; "README files (24) and eight Lean files" matches the diff against main (24 and 8); no Lean declaration of this folder changes. The title does not concern this folder. The description is quoted to the middle of its Notes for review; what follows was not read.
- Cross-roadmap citations resolved, 2: CompletedCohomologyAndLocalGlobalCompatibilityPartII cites §1.26 in its §§2.1, 4.1, 4.2 and 5.2 and in its supplier contracts, exactly the sections the consumer sentence names; SmoothRepresentationsOfLocalGroups §SR.5.4 exists at this head.
- Source locators: none lies in a changed passage (there is none); the locators of §1.26 stand as checked in the earlier reviews.
- Record: against the merge base no layer is removed, retitled or added.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems, PadicLocalLanglandsForGL2Qp, LocalGaloisDeformationRingsPartII as in the previous review; nothing shared, and nothing changed. The two other open pull requests that touch this pull request's folders do not conflict in this folder.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head for this folder; the pull request changes nothing outside the roadmap folders it owns. `lake env lean` on the unchanged `Suggested.lean`: exit 0, three `sorry` warnings only.

Source independence: changed passages only; no passage changed since `3d2f4bb`, so 0 passages compared with 0 sources. Largest share BIP23 for the pull request's own addition; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Böckle–Iyengar–Paškūnas's theorem (Forum Math. Pi, 2023) that framed local deformation rings at `p` are complete intersections whose components are indexed by characters of `μ_{p∞}(K)`; CompletedCohomologyAndLocalGlobalCompatibilityPartII uses it for density of crystalline points and faithfulness of patched modules. Rests on §1.26, BIP23 §1 and that roadmap's §§4.1–5.2.

## Not verifiable

- BIP23 corrigendum (Forum Math. Pi 12 (2024), e5): only arXiv v2 was readable in the earlier rounds, so whether it touches Corollaries 3.38, 4.19 or 4.21–4.22 was not checked; untouched by this change.
- The part of the pull request's description after the quoted portion (the end of its Notes for review) was not available to this check.

## Source issues

- none

## For the human reviewers

- none
