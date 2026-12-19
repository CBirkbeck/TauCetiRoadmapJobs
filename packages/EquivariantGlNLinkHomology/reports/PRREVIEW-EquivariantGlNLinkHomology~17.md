# Review of EquivariantGlNLinkHomology (pull request #7172 at e2a5444)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `99921d7`. The change rewrites one clause of the triply graded homology item of "Outside this roadmap, with the reason"; it was checked against SoergelBimodules Layer 6 at this head (which defines and computes that homology), against Lewark's Theorems 1–3 and against every other mention of Lewark and of Soergel bimodules in the README, with the dependency check, the automatic checks and the elaboration rerun. Accepted with no findings, one small correction and one format note, neither blocking; both were raised by the previous review of this same head and stand. The small correction: the new reason covers the Soergel-bimodule construction only, not the matrix factorization theory the item names nor Lewark's results. Nothing is left for a human to decide.

## C01 — The new reason covers only the Soergel-bimodule construction, so the matrix factorization theory the item names and Lewark's results are left without a reason

The list's heading promises a reason for each exclusion, and a reader who follows the new pointer for Khovanov–Rozansky's triply graded homology or for Lewark's results does not find them in SoergelBimodules. The item (README lines 968–971) names *Matrix factorizations and link homology II*, a matrix factorization construction, and SoergelBimodules' own "Outside the roadmap" list excludes the Khovanov–Rozansky definition, its comparison with Layer 6 and Rasmussen's spectral sequences to `sl(N)` homology, because no roadmap owns graded matrix factorizations. Lewark's results rest on exactly those: his Theorem 2 (p. 2) is a filtration of Khovanov–Rozansky's complex `C_N(D)`, his Theorem 3 (p. 3) is proved from Theorem 2, Rasmussen's spectral sequences and the Lee–Gornik spectral sequences, and Theorem 1 is proved on the pretzel knots of Theorem 4, computed with Theorem 3 (Lew14 lines 57–60, 94–96, 118). The clause asserts nothing false; for these it says "not targets here" where a reason is promised.

A smallest repair replaces the text after the colon with, for example: "triply graded homology from Soergel bimodules is the SoergelBimodules roadmap's (its Layer 6); the Khovanov–Rozansky matrix factorization definition, Rasmussen's spectral sequences from it to `sl(N)` homology, and Lewark's results, which are proved with them, are outside that roadmap as well (its Scope and ownership), since no roadmap owns graded matrix factorizations, and are not targets here."

## N01 — Downstream consumers does not list SoergelBimodules, which this pull request makes a consumer of §1.5

SoergelBimodules cites §1.5 (Gaussian elimination) in its §§3.1, 4.4 and 6.3 and under its supplier contracts, while the Downstream consumers list (from README line 1000) has no entry for it: the README names SoergelBimodules only in the Outside item. One bullet would complete the record, for example: "The SoergelBimodules roadmap consumes §1.5 (Gaussian elimination) for the homotopy equivalences of its Layers 3, 4 and 6."

## Previous findings

The previous review read this same head and had no findings. Its small correction (C01) and its format note (N01) are not repaired, the head being unchanged; both are raised again above after being checked afresh.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Changed clause: SoergelBimodules Layer 6 holds triply graded homology from Soergel bimodules | trivial braid in `B_1` (its §§6.1, 6.2) | `HH^0 = k[x]`: `1/(1−q²)`; `HH^1 = k[x]θ*`: `q⁻²a/(1−q²)`; sum `(1+q⁻²a)/(1−q²) = U` | Layer 6 defines and computes `HHH` | none |
| Same, unknot as closure of `σ₁ ∈ B_2` | `ch F^H(σ₁) = 1 − q b_s` | `χ = U² − q·U(q+q⁻³a)/(1−q²) = U(1+q⁻²a−q²−q⁻²a)/(1−q²) = U` | agrees with its §6.4 Check | none |
| Same, unknot as closure of `σ₁⁻¹` | `ch = 1 − q⁻¹ b_s`, `w = −1`, `n = 2` | `χ = U(1+q⁻²a−1−q⁻⁴a)/(1−q²) = −q⁻⁴aU`; `χ̂ = ν⁻³q⁶·(−a)q⁻⁴U = q²ν⁻¹U = C` (`ν² = −a`) | same normalized value as from `σ₁` and from `B_1` | none |
| Changed clause: Lewark's Theorems 1–3 "are not targets here" | every Lewark mention in the README (lines 16, 821, 969–971, 1116) | Summary names him; §6.2 cites him for the spectral sequence only; no layer states Theorems 1–3 | true | none |
| Item's subject (KR II, Lewark) against the new pointer | SoergelBimodules "Outside the roadmap"; Lewark Theorems 2, 3 | KR definition, Krasner's comparison, Rasmussen's sequences excluded there; Thm 2 on KR's `C_N(D)`; Thm 3 via Rasmussen and Lee–Gornik | pointer covers the Soergel construction only | C01 |
| Removed reason "they rest on Soergel bimodules" | Lewark Theorem 2 (p. 2) | stated for KR's matrix factorization complex; no Soergel bimodule in the statement | dropping it loses nothing true | none |
| No supply edge back to the new roadmap | SoergelBimodules cites §1.5 here; this README names SoergelBimodules only in the Outside list | depcheck: 47 roadmaps, 160 edges, 0 problems | no cycle | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Outside this roadmap, triply graded item (lines 968–971) | SoergelBimodules Layer 6 | yes, at this head ("Layer 6: triply graded link homology", §§6.1–6.5) | yes: `HHH` of braids, invariance, Euler characteristic, normalization; its "Owned here" lists triply graded homology from Soergel bimodules (Layer 6) | an ownership pointer, not a *Needs:* item; SoergelBimodules is this pull request's own roadmap and its Consumers paragraph refers back to this item |

- Change set: one clause of one item rewritten; no heading, layer, item, Check or Lean declaration removed, retitled or renumbered; `Suggested.lean` unchanged since the merge base; the only files changed outside the folder are those of SoergelBimodules, this pull request's own roadmap.
- Source locators checked: Lewark (arXiv:1310.3100v3), Theorems 1–4 and the paragraph before Theorem 3 (pp. 1–3), read; journal reference Adv. Math. 260 (2014) read from the arXiv record.
- Cross-roadmap citations resolved: 1 (SoergelBimodules Layer 6, at this head), plus SoergelBimodules' citation of §1.5 here (the section exists, "1.5 Complexes over the foam disk categories").
- Dependency check: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: rerun; every count zero except the outside-folder one (set aside below); the bare `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 48, 80) and nothing else; the 8 declarations are unchanged and none lost a section binder.
- Pull request text: the description's sentence on this folder ("adjusts the triply graded homology bullet in the EquivariantGlNLinkHomology roadmap's "Outside" list to point here") matches the head. The two other open pull requests that change this folder carry the old clause on a line they do not touch, and are reported to merge cleanly with this one.
- Seeded sample and downstream-use check: the sampled sections lie in untouched text the change does not affect, and the change alters no target; neither was reopened.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology (open), Foams and TwoKacMoodyAlgebras (main), searched for triply graded or HOMFLYPT homology; nothing shared. AnnularKhovanovHomology's triply graded theory is the annular one and it excludes annular HOMFLYPT homology; the only owner of triply graded homology from Soergel bimodules is SoergelBimodules Layer 6.

Source independence: changed passages only. 1 passage compared (the rewritten clause) with 1 source (Lewark, arXiv:1310.3100v3) and with SoergelBimodules' scope text; none shared beyond the standard names. Largest share of locators unchanged since the merge base (Ehrig–Tubbenhauer–Wedrich); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019), which feed the `sl(N)` slice-genus bounds and slice-torus invariants (Lewark 2014); Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). Rests on the README and its sources.

Scope: mainstream mathematics — headline targets carried by Ehrig–Tubbenhauer–Wedrich, Proc. London Math. Soc. 117 (2018); Rose–Wedrich, Geom. Topol. 20 (2016); Lewark–Lobb, Proc. London Math. Soc. 112 (2016), venues read from the arXiv journal references; no cited author is the pull request's author; the change adds no target or source.

## Not verifiable

- Khovanov–Rozansky, *Matrix factorizations and link homology II* (Geom. Topol. 12, 2008): not opened; the changed clause gives no locator in it and the item cites the paper as a whole.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review other than supplier additions, run by hand on this folder alone, reports the three files of the SoergelBimodules folder (README, Lean file, metadata); that folder is this pull request's own new roadmap with a review of its own, and the worker's run, which counts it so, passed.

## Source issues

- none

## For the human reviewers

- none
