# Review of EquivariantGlNLinkHomology (pull request #7172 at e2a5444)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `99921d7`. The rewritten clause is in the triply graded homology item of "Outside this roadmap, with the reason". It gives triply graded homology from Soergel bimodules to SoergelBimodules Layer 6, which at this head does define it (Hochschild cohomology of Rouquier complexes, invariance, normalization, Euler characteristic). It also says Lewark's Theorems 1–3 are not targets, and no layer states them. The dependency check, the automatic checks and the elaboration are clean. Accepted with no findings, one small correction and one format note. The small correction: the new reason covers only the Soergel construction, not the matrix factorization theory the item names or Lewark's results. Nothing is left for a human to decide.

## C01 — The new reason covers only the Soergel-bimodule construction, so the matrix factorization theory the item names and Lewark's results have no reason given

The heading of the list promises a reason for each exclusion. A reader who follows the new pointer for Khovanov–Rozansky's triply graded homology or for Lewark's results reaches SoergelBimodules. Its Scope and ownership ("Outside the roadmap", the matrix factorization bullet) also excludes the Khovanov–Rozansky matrix factorization definition, its comparison with Layer 6 and Rasmussen's spectral sequences to `sl(N)` homology, because they need graded matrix factorizations, which no roadmap owns. The item (README lines 968–971) names *Matrix factorizations and link homology II*, which is a matrix factorization construction. Lewark's results also rest on matrix factorizations: his Theorem 2 (p. 2) filters Khovanov–Rozansky's matrix factorization complex `C_N(D)`, his Theorem 3 (p. 3) is proved with Rasmussen's spectral sequences and the Lee–Gornik spectral sequence, and his Theorem 1 follows from Theorem 3 through the pretzel knots of his Theorem 4. The new clause states nothing false, but for these it gives "not targets here" in place of a reason.

A smaller change would replace the text after the colon with, for example: "triply graded homology from Soergel bimodules is the SoergelBimodules roadmap's (its Layer 6); the Khovanov–Rozansky matrix factorization definition, Rasmussen's spectral sequences from it to `sl(N)` homology, and Lewark's results, which use Khovanov–Rozansky's matrix factorization complexes, are outside that roadmap as well (its Scope and ownership), and are not targets here."

## N01 — Downstream consumers does not list SoergelBimodules, which this pull request adds as a consumer of §1.5

SoergelBimodules cites §1.5 (Gaussian elimination) in its §§3.1, 4.4 and 6.3 and lists it under its supplier contracts. The Downstream consumers list (from README line 1000) does not name it. One bullet would complete the record, for example: "The SoergelBimodules roadmap consumes §1.5 (Gaussian elimination in additive categories) for the homotopy equivalences of its Layers 3, 4 and 6."

## Previous findings

The previous AI review of this folder read another pull request's change (a pointer in the opening of Layer 7). It had no findings and no small corrections. Its one format note concerned that clause, which this head does not carry. There is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Changed clause: SoergelBimodules Layer 6 holds triply graded homology from Soergel bimodules | trivial braid in `B_1` (its §6.1 Check, §6.2) | `HH^0 = k[x]`: `1/(1−q²)`; `HH^1 = k[x]θ*`: `q⁻²a/(1−q²)`; sum `(1+q⁻²a)/(1−q²) = U = U^1` | Layer 6 defines and computes `HHH` | none |
| Same, Euler characteristic: unknot as closure of `σ₁ ∈ B_2` | `F^H(σ₁) = (B_1(−1) → R)`, `w = 1`, `n = 2` | `χ = U² − q·U(q+q⁻³a)/(1−q²) = U`; `χ̂ = (νq⁻²)⁻¹U = q²ν⁻¹U = C` | agrees with its §6.5 Check | none |
| Same, unknot as closure of `σ₁⁻¹` | `F^H(σ₁⁻¹) = (R → B_1(1))`, `w = −1` | `χ = U² − q⁻¹U(q+q⁻³a)/(1−q²) = −q⁻⁴aU`; `χ̂ = (νq⁻²)⁻³(−q⁻⁴aU) = q²ν⁻¹U = C` (`ν² = −a`) | same value as from `σ₁`, as invariance requires | none |
| Changed clause: Lewark's Theorems 1–3 "are not targets here" | every Lewark citation in the README | Summary line 16 (names only); §6.2 uses Propositions 2.3, 2.4; no layer states Theorems 1–3 | true | none |
| Item's subject (KR II, Lewark) against the new pointer | SoergelBimodules Scope and ownership; Lewark Theorems 2, 3 | KR definition, comparison (Krasner Claim 7), Rasmussen's sequences outside SoergelBimodules; Thm 2 on KR's `C_N(D)`; Thm 3 via Rasmussen | pointer covers the Soergel construction only | C01 |
| Removed reason "rest on Soergel bimodules" | Lewark Theorem 2 (p. 2) | stated for KR's matrix factorization complex `C_N(D)`; no Soergel bimodule appears | the old reason was inaccurate, and dropping it is right | none |
| No cycle with the new roadmap | SoergelBimodules §§3.1, 4.4, 6.3 cite §1.5 here; this README names SoergelBimodules only in the Outside list | depcheck 42 roadmaps, 142 edges, 0 problems | no supply edge back | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Outside this roadmap, triply graded item (lines 968–971) | SoergelBimodules Layer 6 | yes, at this head ("Layer 6: triply graded link homology", §§6.1–6.5) | yes: `HHH` of braids, conjugation and stabilization invariance, normalization, Euler characteristic; its Owned here lists "triply graded homology from Soergel bimodules … (Layer 6)" | ownership pointer, not a *Needs:* item; SoergelBimodules is this pull request's own roadmap, and its Consumers paragraph refers back to this item |

- Change set: one clause of one item of "Outside this roadmap, with the reason" was rewritten. No heading, layer, item, Check or Lean declaration was removed or renumbered. `Suggested.lean` is unchanged, and main's copy of the folder equals the merge base's. The files changed outside the folder are SoergelBimodules', this pull request's own roadmap.
- Affected passages read: Summary line 16; §6.2 (Lewark Propositions 2.3–2.4); the comparison with the Soergel bimodule literature in §3.3 (it cites Liu–Mazel-Gee–Reutter–Stroppel–Wedrich, not SoergelBimodules, so it is unaffected); Owned elsewhere; Downstream consumers (N01). None contradicts the clause.
- Sources: Lewark (arXiv:1310.3100v3), Introduction, Theorems 1–4 (pp. 1–3), read. SoergelBimodules §§6.1–6.5 and its Scope and ownership, read at this head.
- Dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: the worker's run passed every check. A hand run reported only the SoergelBimodules files as outside the folder (set aside below). The bare `import Mathlib` note is not a remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 48, 80) and nothing else. The 8 declarations are unchanged since the merge base, with no lost section binder.
- Open pull requests: #7156 (same author) also changes this folder, in Layer 7's opening and not in this item. The two heads merge cleanly.
- Downstream-use check: not applicable to a review of a change that alters no target.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology and AnnularKhovanovHomology (open), and Foams and TwoKacMoodyAlgebras (main), for triply graded, HOMFLYPT or Soergel-bimodule homology. Nothing is shared. AnnularKhovanovHomology's triply graded theory is the annular one, and it excludes annular HOMFLYPT homology. Foams excludes the comparison with Soergel bimodules. The other two cite Lewark only for slice-torus invariants and Proposition 2.6. The only owner of triply graded homology is SoergelBimodules Layer 6.

Source independence: changed passages only. One passage compared (the rewritten clause, 20 words) with Lewark (arXiv:1310.3100v3) and SoergelBimodules' scope. Nothing is shared beyond the terms "triply graded homology" and "Soergel bimodules". Largest share of locators, unchanged since the merge base: Ehrig–Tubbenhauer–Wedrich, 16 distinct locators in the References list (Lewark–Lobb 2016 and Rose–Wedrich 12 each). No layer was added, removed or reordered, so the contents comparison stands: independent.

Research link: Layers 5–7 state the deformation and filtration results of Gornik (2004), Lobb (2009), Wu (2009, 2011), Rose–Wedrich (2016) and Lewark–Lobb (2016, 2019). These are inputs to the `sl(N)` slice-genus bounds and to slice-torus invariants (Lewark 2014). Layers 1–3 are the complexes of Ehrig–Tubbenhauer–Wedrich (2018). This rests on the README and its sources.

Scope: mainstream mathematics — headline targets carried by Ehrig–Tubbenhauer–Wedrich, Proc. London Math. Soc. 117 (2018); Rose–Wedrich, Geom. Topol. 20 (2016); Lewark–Lobb, Proc. London Math. Soc. 112 (2016), venues read from the arXiv journal references; no cited author is the pull request's author; the change adds no target or source.

## Not verifiable

- Khovanov–Rozansky, *Matrix factorizations and link homology II* (Geom. Topol. 12, 2008): not opened. The changed clause cites no locator in it, and the item's untouched citation is to the paper as a whole.
- The seeded sample (§§1.2–7.2) lies in untouched text that the change does not affect. It was checked when the roadmap was accepted and was not reopened.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, other than supplier additions (it protects other roadmaps from edits that no review of theirs sees), when run by hand on this folder alone, reports the three files of the SoergelBimodules folder (README, Suggested.lean, metadata) as such changes. That folder is this pull request's own new roadmap, with a review of its own, so its files are not changes outside the work; the worker's run, which counted that folder as the pull request's own, passed.

## Source issues

- none

## For the human reviewers

- none
