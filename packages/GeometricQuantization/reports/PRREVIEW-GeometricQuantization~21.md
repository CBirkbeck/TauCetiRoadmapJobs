# Review of GeometricQuantization (pull request #4352 at ee83a0b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `22651bd`: accepted. The change is the merge of `main`, which brings this folder's generated progress and status files; the README and `Suggested.lean` are byte-identical to the head read before, the library pins did not move, and the title and description still describe the change. One small correction is carried over, on untouched mathematics that belongs in a separate pull request; there is no format note, and two points are left for a human (the terminology and one licence question).

## C01 — Untouched mathematics: in the last Check of §3.2 (README lines 464–465) the test `exp(2πiμ)=1` is the criterion only at ℏ=1, which the bullet does not say

The pull request changed only the nouns of this bullet. Section 3.2 states the criterion as `λ(exp(tξ))=exp(it μ₀(ξ)/ℏ)`, so on a point orbit of Circle the condition is `exp(2πiμ/ℏ)=1`: at ℏ=1/2 the momentum 1/2 gives `exp(2πi)=1` and the character z, and does not fail. The two Checks before it say "With ℏ=1" or "and ℏ=1"; this one would read correctly with the same words, or with μ/ℏ in the exponent. It does not block this rename and is better made in a separate pull request.

## Previous findings

- C01 (small correction) — not repaired, and not expected in this pull request: "momenta 0 and 1 give characters 1 and z, whereas momentum 1/2 fails exp(2πiμ)=1." Raised again as C01.

The previous report had no finding (R).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2 completeness counterexample, which the new progress entry reports as proved (indices 0 and ∞ for `iℏ∂_q` on `T*(0,∞)`; README lines 219–243) | `iℏu′=iu` and `iℏu′=−iu` on (0,∞), then tensored with L²(ℝ_p) | +i: u=exp(q/ℏ), not L², dimension 0. −i: u=exp(−q/ℏ), norm² ℏ/2, dimension 1; times g(p), g∈L²(ℝ): infinite | README, overview line 7 and the progress entry agree: (0, 1) on the half-line, (0, ∞) on the cotangent bundle | none |
| §3.2 last Check (touched by C01) | Circle point orbit, μ=0, 1, 1/2 at ℏ=1 and ℏ=1/2 | ℏ=1: exp(2πiμ)=1, 1, −1. ℏ=1/2: exp(2πiμ/ℏ)=1, 1, 1; μ=1/2 gives z | holds at ℏ=1 only | C01 |
| Description: "Every renamed heading keeps its old link anchor" | all headings the pull request retitles, at this head | 11 heading lines removed, 11 added, 11 anchor lines added; in this folder 1 and 1 (6.1, id `61-the-geometric-character-and-moment-map`) | holds | none |
| Description: "Only comments change in the Suggested.lean files" | the three Lean files in the diff against `main` | 0 changed lines without the renamed word; 0 changed lines opening a declaration or an import | holds | none |

The rows for untouched statements stand as in the previous review, of `22651bd`.

- Change since `22651bd`: `PROGRESS.md` (9 lines added, one generated report block) and `STATUS.md` (generated blocks) in the folder, both exactly as on `main`; `README.md`, `Suggested.lean` and `lake-manifest.json` unchanged. Against `main` the folder's diff is still `README.md` (98 lines) and `Suggested.lean` (8 lines) only.
- No changed section cites another roadmap, so there is no table of supplier citations this round.
- Outside the folder: the pull request's diff against `main` is 24 files, all in the sixteen roadmap folders and the SymplecticGeometry index it names; nothing under `Completed/`; no hyphenated "momentum-map" in the tree.
- Pull-request text against this head: title and description agree with it (a rename of roadmaps on `main`; 0 sections removed or renumbered, 0 Lean declarations changed, 0 suppliers added or dropped; the order against the eight conflicting open pull requests is stated, "they can go first"; a ninth open pull request touching this roadmap merges cleanly).
- Library declarations opened at the pin (unchanged), `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`: `IsMomentMap.momentCocycle_eq`, `IsMomentMap.momentCocycle_mem_twoCocycle` present as the README names them. `TauCeti/Analysis/InnerProductSpace/LinearPMap/CotangentMomentum.lean` holds the cotangent half-line declarations the progress entry links.
- Source locators checked against the text: 0 new (no cited passage changed).
- Record: 6 layers at the merge base, 6 at the head; 0 Lean declarations removed, added or restated.
- Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/GeometricQuantization/Suggested.lean`: one warning, `declaration uses sorry` at line 93; no `set_option`.

Overlap check: read HamiltonianReduction, ConvexityToric, SymplecticGeometry (index); the momentum map and its cocycle are Tau Ceti's, the group-level defect is HamiltonianReduction R1's, the norm-square flow and the Duistermaat–Heckman measure are ConvexityToric T3/T4's; this roadmap cites each and the change moves no ownership.

Source independence: changed passages only; the changed lines are generated progress and status blocks that cite no source, so 0 new passages compared (the earlier review compared 4 passages with 2 sources, Sjamaar1995 and Vergne, none shared); most-cited work Sjamaar1995, named 9 times in the README; contents not compared (no layer added, removed or reordered). Graham–Vogan could not be read.

Research link: Layer 6 states the torus multiplicity asymptotics and the regular-chamber case of quantization commuting with reduction, after Sjamaar (alg-geom/9304004), Meinrenken, Meinrenken–Sjamaar and Vergne (arXiv 1612.04651); Layer 3 uses Graham–Vogan's orbit data. Rests on the README's references and the two texts read.

## Not verifiable

- Graham–Vogan, Definition 6.4, p. 37 (cited in §3.2 beside the Check of C01): the README links a copy on a personal page that the sources service does not accept as shown to be an author's page; not read. The sentence carrying the locator is unchanged.
- The parallel-transport declarations that the new progress entry links (a file `Prequantization/Transport.lean`) are not in the pinned Tau Ceti, which is older than the commit range the entry reports on; the entry is generated on `main` and is not part of this pull request's change.

Automatic checks set aside as false positives: the scan for leftover HTML anchor tags flags the line before the heading of 6.1. It is the old anchor of a retitled heading, which is the permitted use; the scan allows it only when another roadmap is found linking to the old id, and none does yet, but the line protects outside links all the same.

## Source issues

- none

## For the human reviewers

- Terminology: the README's prose now says "momentum map" while the Tau Ceti declarations it names keep `IsMomentMap`, `momentCocycle` and `MomentMap.lean`; Sjamaar's text uses "momentum map", Vergne's "moment map". Whether the project adopts the term is a human's choice.
- Licence: the README's link for Graham–Vogan is `math.mit.edu/~dav/quant.pdf`, described there as an author manuscript; the sources service could not classify the host as an author's page.
