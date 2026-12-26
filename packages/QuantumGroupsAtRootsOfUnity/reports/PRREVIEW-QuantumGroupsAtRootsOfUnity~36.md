# Review of QuantumGroupsAtRootsOfUnity (pull request #8023 at a5bf1cb)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since the previous review of `a5bf1cb`, and this round reads the pull request's title and description against the change. Every sentence of the description about this roadmap holds at this head: (G1) and (W) are cited at KacMoodyPartII 5.6, as that roadmap's Downstream consumers label them; Layer 7 cites 5.5 and 6.4; the Needs lines of 1.1, 1.8 and 7.1 carry `§§` signs; no statement changes. The description now states the signing of those three Needs lines, which the previous review asked for. Accepted, with one small correction, on text the pull request does not touch, and no format notes; nothing is left for a human to decide.

## C01 — Untouched text: the Dependencies of Layer 1 and the Needs line of 1.7 still cite QuantumEnvelopingAlgebras sections as bare lists, and this roadmap's own section numbers shadow eight of them

This is about `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`, in text the pull request does not change:

- the Needs line of 1.7 (line 457): "QuantumEnvelopingAlgebras 0.1 (maps of data), 5.3 (the presentation of `U̇_A`)";
- Layer 1's Dependencies (line 535): "QuantumEnvelopingAlgebras 0.1, 2.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.3, 7.1".

The ids after the first carry no sign of their own, and this roadmap has sections 2.1, 2.3, 3.1, 4.1, 4.2, 5.3 and 7.1. The content repository's reader (`drop_ambiguous` in `.github/scripts/gen_umbrella.py`) drops an unsigned id of a list after a bare opener whenever the citing README defines that id itself, so `5.3` on line 457 and `2.1`, `2.3`, `3.1`, `4.1`, `4.2`, `5.3`, `7.1` on line 535 are lost as supplier edges, without a warning. In a separate pull request the two lines would read `QuantumEnvelopingAlgebras §0.1 (maps of data) and QuantumEnvelopingAlgebras §5.3 (the presentation of U̇_A)` and `QuantumEnvelopingAlgebras §§0.1, 2.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.3, 7.1`.

## Previous findings

- none: the previous report, of `a5bf1cb`, has no finding (no R01). Its two small corrections: C01 (bare lists on two untouched lines), not repaired and not the pull request's text, written again above as C01; C02 (the description omitted the `§§` signs of three Needs lines), repaired: the description now says "the Needs lines of 1.1, 1.8 and 7.1 write their QuantumEnvelopingAlgebras sections with § signs".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4, contract (G1), cited at KacMoodyPartII §5.6 (the description's claim for this roadmap) | rank one, `n = 2` | `r(θ²) ∋ [2]·v·θ⊗θ = (v²+1)θ⊗θ`, so `(θ²,θ²)_L = (v²+1)(1−v⁻²)⁻²`, leading term `v²`; `(θ^(2),θ^(2))_L = ((1−v⁻²)(1−v⁻⁴))⁻¹ = 1 + v⁻² + …`; ratio `[2]²` | holds; the characterization picks `θ^(2)`, and §5.6 states it | none |
| 5.5, contract (W), cited at KacMoodyPartII §§5.6, 6.4 | `sl₂`, `λ = 2ω` | nonzero `F^(m)v_λ` for `m = 0, 1, 2`: 3 vectors; rank of `V_A(2ω)` is 3; kernel spanned by `F^(m)`, `m ≥ 3` | holds; §5.6's transport states basis, kernel, `ψ_λ` | none |

The rows of the previous review, of `a5bf1cb`, stand for every other statement: no statement changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | KacMoodyPartII §5.6 | yes | yes | read again at this head: `ψ`-invariant `A`-basis of `U⁻_A`, homogeneous, contains `Fᵢ^(n)`, characterization |
| 5.5 | KacMoodyPartII §§5.6, 6.4 | yes | yes | read again: basis of `V_A(λ)`, kernel, `ψ_λ`-invariance |
| 7.1 | KacMoodyPartII §§5.5, 6.4 | yes | yes | read again: `A`-basis for every symmetrizable datum, string property, extremal vectors |

No section changed since `a5bf1cb`; the full table of the previous review stands for the other citations.

- The pull request's text against the head: title and five statements about this roadmap checked, none contradicted. KacMoodyPartII's Downstream consumers label (G1) "5.6", (W) "5.6 and 6.4", (P) and (G2) "6.3" (its lines 1378–1390), as the description says; Layer 7's Needs and Dependencies and the Scope entry read "5.5, 6.4"; lines 341, 515 and 1038 carry `§§`. The integrality the description refers to is on `main` in KacMoodyPartII §§5.5–5.6 for every symmetrizable datum. The statements about the three sibling folders agree with their diffs. No change of this folder is left unstated: no heading, layer, Lean declaration or supplier is added or removed.
- Cross-roadmap citations resolved again at this head: KacMoodyPartII §§5.5, 5.6, 6.3, 6.4 and its Downstream consumers paragraph.
- Automatic checks: all passed. Dependency check: `depcheck: 159 roadmaps, 830 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check: passed. No change outside the pull request's own four folders and its record file.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 19 warnings, all `declaration uses sorry`.
- Fingerprints: the 72 units of this folder are recorded `editorial` and read so; the change against `main` alters supplier citation ids, `§` signs and Needs and Dependencies lists only, so the kinds are right, as in the previous review.
- Record against the merge base: 11 layers, none removed, retitled or added; no heading and no Lean declaration removed. `metadata.toml`: `topic = "math.QA"`, `core = true`.
- Overlaps: six other open pull requests change this roadmap and each merges cleanly with this one; no cited id is dropped by an open pull request, and this pull request drops none.
- Filed text: none found.

Overlap check: read KacMoodyPartII, TemperleyLieb, SpidersAndWebs. The integrality and characterization of the global basis, with (G1) and (W), are owned by KacMoodyPartII §§5.5–5.6 and cited here; `ψ` on `U_A`, the transport of `𝐁` to `U⁺` and the Demazure-module theorem are owned here, as KacMoodyPartII's Scope says. The Temperley–Lieb envelope and quotients are owned by TemperleyLieb and cited; SpidersAndWebs consumes this roadmap. Nothing is shared.

Source independence: changed passages only; 0 passages changed since `a5bf1cb`, so none compared, with 0 sources; the previous review compared the 9 passages of the pull request's change with 1 source (Ryom-Hansen), none shared; largest share and arrangement not compared again: no layer added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound; Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
