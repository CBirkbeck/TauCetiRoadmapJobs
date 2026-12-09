# Review of GeometricQuantization (pull request #4352 at 22651bd)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2279c5e` (the head only merges `main`, which brings a newer Tau Ceti and Mathlib pin), and this round read the title and description against the head: accepted. Every sentence of the description that bears on this roadmap holds at this head, the Lean file elaborates at the new pins, and the cited Tau Ceti declarations are still there. One small correction is carried over, on untouched mathematics that belongs in a separate pull request; there is no format note, and two points are left for a human (the terminology and one licence question).

## C01 — Untouched mathematics: in the last Check of §3.2 (README lines 464–465) the test `exp(2πiμ)=1` is the criterion only at ℏ=1, which the bullet does not say

The pull request changed only the nouns of this bullet. Section 3.2 states the criterion as `λ(exp(tξ))=exp(it μ₀(ξ)/ℏ)`, so on a point orbit of Circle the condition is `exp(2πiμ/ℏ)=1`: at ℏ=1/2 the momentum 1/2 gives `exp(2πi)=1` and the character z, and does not fail. The two Checks before it say "With ℏ=1" or "and ℏ=1"; this one would read correctly with the same words, or with μ/ℏ in the exponent. It does not block this rename and is better made in a separate pull request.

## Previous findings

- C01 (small correction) — not repaired, and not expected in this pull request: "momenta 0 and 1 give characters 1 and z, whereas momentum 1/2 fails exp(2πiμ)=1." Raised again as C01.

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.3 theta sections, `finrank_thetaSections` (re-elaborated at the new pins; the only sorried theorem) | k=1, 2; recursion `c_(m+k)=exp(2πi(m+α)τ−2πiβ+πikτ)c_m` | Factor never 0, modulus `exp(−π(2(m+α)+k)Im τ)`→0 as m→+∞, and its inverse →0 as m→−∞: series converge; one free coefficient per class mod k: 1, 2 | dimension k | none |
| §3.2 last Check (touched by C01) | Circle point orbit, μ=0, 1, 1/2 at ℏ=1 and ℏ=1/2 | ℏ=1: exp(2πiμ)=1, 1, −1. ℏ=1/2: exp(2πiμ/ℏ)=1, 1, 1; μ=1/2 gives z | holds at ℏ=1 only | C01 |
| Description: "Every renamed heading keeps its old link anchor" | all headings the pull request retitles | 11 headings retitled in the diff against `main`, 11 anchor lines added, one before each; in this folder 1 and 1 (6.1, id `61-the-geometric-character-and-moment-map`) | holds | none |
| Description: "Only comments change in the Suggested.lean files" | the three Lean files in the diff | GeometricQuantization 4 changed lines, all in the module docstring; ConvexityToric and TensorProductCombinatorics: docstrings and one section comment only; 0 declarations changed | holds | none |

The rows for untouched statements stand as in the previous review, of `2279c5e`.

- Change since `2279c5e`: 0 lines in the folder; outside it only the merge of `main` (the diff of the pull request against `main` is 22 files, all in the sixteen roadmap folders and the SymplecticGeometry index the pull request names; nothing under `Completed/`).
- Pull-request text against this head: title and description agree with it. Checked: the 13 roadmaps named outside SymplecticGeometry are exactly the 13 other folders in the diff; completed roadmaps untouched; "momenta 0 and 1" at README line 464; no hyphenated "momentum-map" anywhere in the tree; the only remaining "moment" in this folder is in Lean identifiers, the file path `MomentMap.lean` and the kept anchor; the order against the eight conflicting open pull requests is stated ("they can go first"); it is a rename of roadmaps on `main` with 0 sections removed or renumbered, 0 Lean declarations changed, 0 suppliers added or dropped.
- Library declarations opened at the new pin (Tau Ceti `f98bd9c`), `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`: `SmoothTwoForm.momentCocycle`, `IsMomentMap.momentCocycle_eq` (with `[PreconnectedSpace M]` and closedness of σ), `IsMomentMap.momentCocycle_mem_twoCocycle`; `InfinitesimalAction` in `TauCeti/Geometry/Manifold/VectorField/InfinitesimalAction.lean`. All present, as the README names them.
- Source locators checked against the text: 0 new (no cited passage changed).
- Record: 6 layers at the merge base, 6 at the head; 0 Lean declarations removed, added or restated.
- Dependency check: `depcheck: 32 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/GeometricQuantization/Suggested.lean` at the new pins: one warning, `declaration uses sorry` at line 93; single `import Mathlib`, no `set_option`.

Overlap check: read HamiltonianReduction, ConvexityToric, SymplecticGeometry (index); the momentum map and its cocycle are Tau Ceti's, the group-level defect is HamiltonianReduction R1's, the norm-square flow and the Duistermaat–Heckman measure are ConvexityToric T3/T4's; this roadmap cites each and the change moves no ownership.

Source independence: changed passages only; nothing in the folder changed, so 0 new passages compared (the earlier review compared 4 passages with 2 sources, Sjamaar1995 and Vergne, none shared); most-cited work Sjamaar1995, named 9 times in the README; contents not compared (no layer added, removed or reordered). Graham–Vogan could not be read.

Research link: Layer 6 states the torus multiplicity asymptotics and the regular-chamber case of quantization commuting with reduction, after Sjamaar (alg-geom/9304004), Meinrenken, Meinrenken–Sjamaar and Vergne (arXiv 1612.04651); Layer 3 uses Graham–Vogan's orbit data. Rests on the README's references and the two texts read.

## Not verifiable

- Graham–Vogan, Definition 6.4, p. 37 (cited in §3.2 beside the Check of C01): the README links a copy on a personal page that the sources service does not accept as shown to be an author's page; not read. The sentence carrying the locator is unchanged.

Automatic checks set aside as false positives: the scan for leftover HTML anchor tags flags the line before the heading of 6.1. It is the old anchor of a retitled heading, which is the permitted use; the scan allows it only when another roadmap is found linking to the old id, and none does yet, but the line protects outside links all the same.

## Source issues

- none

## For the human reviewers

- Terminology: the README's prose now says "momentum map" while the Tau Ceti declarations it names keep `IsMomentMap`, `momentCocycle` and `MomentMap.lean`; Sjamaar's text uses "momentum map", Vergne's "moment map". Whether the project adopts the term is a human's choice.
- Licence: the README's link for Graham–Vogan is `math.mit.edu/~dav/quant.pdf`, described there as an author manuscript; the sources service could not classify the host as an author's page.
