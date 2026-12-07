# Review of GeometricQuantization (pull request #4352 at 89f0334)

**Verdict:** needs changes

**Summary.** An incremental re-review: since `cdf5b6b` the folder `TauCetiRoadmap/GeometricQuantization/` has not changed (the new head only merges `main`, which does not touch it), so the mathematics stands as last reviewed. Changes are still needed for the one non-mathematical reason of the previous review, which this head does not repair: the pull request edits `Completed/AnalyticToricGeometry/README.md`, a file outside every roadmap folder it is reviewed for. The three small corrections of the previous review also stand, there is no format note, and one point is left for a human (whether that out-of-folder line may stay).

## R01 (P2) — The pull request still edits a completed roadmap, `Completed/AnalyticToricGeometry/README.md`, which lies outside every folder this pull request is reviewed for

A change outside the reviewed roadmap folders is read by no folder's review, and here it touches the record of a completed roadmap. The diff of this head against its merge base with `main` (`109d9bc`) lists 22 files; 21 lie in the fourteen roadmap folders and the SymplecticGeometry index, and the remaining one is `Completed/AnalyticToricGeometry/README.md`, line 48, where "symplectic moment maps" becomes "symplectic momentum maps" in the sentence listing what that roadmap leaves out.

I read the line again at this head: it is the same rename in a scope sentence and changes no statement of that roadmap. The objection is to where it sits, not to what it says. The smallest change is to take that one line out of this pull request (`git checkout origin/main -- Completed/AnalyticToricGeometry/README.md`), propose it separately, and drop "and the completed AnalyticToricGeometry" from the description.

## C01 — Eight other open pull requests change this README and conflict with this one, and no order is stated

The heads of #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each still conflict with this head in `TauCetiRoadmap/GeometricQuantization/README.md`. This change is a mechanical substitution that is cheap to redo, while those re-cite or divide sections, so the natural order is that this one is rebased on whichever of them merges first and the substitution rerun on the result; one sentence in the description saying so would settle it.

## C02 — The heading of 6.1 changes its words, so its link anchor changes, and the old anchor is not kept

"### 6.1 The geometric character and momentum map" (README line 922) was "… and moment map" on `main`; the id 6.1 and the subject stay. The README at this head has no anchor line before it. A line `<a id="61-the-geometric-character-and-moment-map"></a>` before the heading keeps outside links valid, and one clause in the description ("the heading of GeometricQuantization 6.1 changes with it") would tell a reader that a heading of this roadmap is retitled.

## C03 — Untouched mathematics: in the last Check of §3.2 (README lines 464–465) the test `exp(2πiμ)=1` is the criterion only at ℏ=1, which the bullet does not say

The pull request changed only the nouns of this bullet. Section 3.2 states the criterion as `λ(exp(tξ))=exp(it μ₀(ξ)/ℏ)` (line 401), so on a point orbit of Circle the condition is `exp(2πiμ/ℏ)=1`: at ℏ=1/2 the momentum 1/2 gives `exp(2πi)=1` and the character z, and does not fail. The two Checks before it say "With ℏ=1" or "and ℏ=1"; this one would read correctly with the same words, or with μ/ℏ in the exponent. It belongs in a separate pull request, not in this rename.

## Previous findings

- R01 — not repaired: the diff against `main` still contains `Completed/AnalyticToricGeometry/README.md`, line 48, "intersection theory, symplectic momentum maps, and special deformation retractions are outside the roadmap." Raised again as R01.
- C01 (small correction) — not repaired: the same eight open pull requests conflict in this README, and the description states no order. Raised again as C01.
- C02 (small correction) — not repaired: line 922 reads "### 6.1 The geometric character and momentum map" with no anchor line before it. Raised again as C02.
- C03 (small correction) — not repaired, and not expected in this pull request: "momenta 0 and 1 give characters 1 and z, whereas momentum 1/2 fails exp(2πiμ)=1." Raised again as C03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.2 fixed-momentum character criterion and its last Check (touched by C03; the folder's diff since `cdf5b6b` is empty) | Circle point orbit, t=2π, μ=0, 1, 1/2 at ℏ=1 and ℏ=1/2 | ℏ=1: exp(2πiμ)=1, 1, −1 → characters 1, z, none. ℏ=1/2: exp(4πiμ)=1, 1, 1; μ=1/2 gives z | criterion holds; the Check holds at ℏ=1 only | C03 |
| `finrank_thetaSections` and the proved `example` beside it (the only sorried Lean statement; unchanged) | k=1, α=β=0 against Mathlib's `jacobiTheta₂` | Automorphy factor at τ-shift: file exp(−πiτ−2πiz); `jacobiTheta₂_add_left'` gives exp(−πi(τ+2z)); equal. Recursion: one free coefficient mod 1, rank 1 = k | holds | none |

The rows of the previous review for untouched statements (§2.3, §6.1, §6.4, §6.7, §6.10) stand as in the previous review, of `cdf5b6b`.

- Change since `cdf5b6b`: 0 lines in `TauCetiRoadmap/GeometricQuantization/`; `main` between the old and new merge base and its tip does not touch this folder or `Completed/AnalyticToricGeometry/` either.
- Source locators checked against the text: 0 new (no passage changed); the 4 of the previous review stand. The seeded sample falls in no changed passage.
- Library declarations opened: `jacobiTheta₂_add_left'` and `differentiableAt_jacobiTheta₂_fst`, as used by the proved `example`, which elaborates at the pin.
- Cross-roadmap citations: none changed; the citation resolver lists no cross-roadmap citation or Lean name of the README that is found nowhere on `main`, at the open heads or at the pins.
- Record: 6 layers at the merge base, 6 at the head, none removed, retitled or added; 0 Lean declarations removed, added or restated.
- Dependency check: `depcheck: 51 roadmaps, 234 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/GeometricQuantization/Suggested.lean`: one warning, `declaration uses sorry` at line 93; single `import Mathlib`, no `set_option`. Elaborated signature of `finrank_thetaSections` carries `0 < k`, `0 < τ.im`, α, β explicitly, as README §5.3 states it.
- Pull-request text against this head: title and description are unchanged and still describe the change; they name the AnalyticToricGeometry edit, so nothing is unstated beyond C01 and C02.

Overlap check: read HamiltonianReduction, ConvexityToric, SymplecticGeometry (index); the momentum map and its cocycle are Tau Ceti's, the group-level defect is HamiltonianReduction R1's, the norm-square flow and the Duistermaat–Heckman measure are ConvexityToric T3/T4's; this roadmap cites each and the change moves no ownership.

Source independence: changed passages only; no passage changed since `cdf5b6b`, so 0 new passages compared (the previous review compared 4 passages with 2 sources, Sjamaar1995 and Vergne, none shared); most-cited work Sjamaar1995, named 9 times in the README; contents not compared (no layer added, removed or reordered). Graham–Vogan could not be read.

Research link: Layer 6 states the torus multiplicity asymptotics and the regular-chamber case of quantization commuting with reduction, after Sjamaar (alg-geom/9304004), Meinrenken, Meinrenken–Sjamaar and Vergne (arXiv 1612.04651); Layer 3 uses Graham–Vogan's orbit data. Rests on the README's references and the two texts read.

## Not verifiable

- Graham–Vogan, Definition 6.4, p. 37 (cited in §3.2 beside the Check of C03): the README links a copy on a personal page that the sources service does not accept as shown to be an author's page; not read. The sentence carrying the locator is unchanged.
- The one-tactic probe of `finrank_thetaSections` was decided by reading, not by elaboration: the statement is unchanged from `main`, and a rank-k count of a function space defined by two functional equations is not closed by `simp`, `rfl` or one library lemma.

Automatic checks set aside as false positives: none. (A tool message about an unknown identifier `modulo` at line 112 comes from reading the word "modulo" in a docstring as a declaration; the file itself elaborates.)

## Source issues

- none

## For the human reviewers

- Scope of the pull request: the only blocker is the one-word edit at `Completed/AnalyticToricGeometry/README.md` line 48, outside the reviewed folders. The edit is the same rename and changes no statement; a human may allow it to stay.
- Terminology: the README's prose now says "momentum map" while the Tau Ceti declarations it names keep `IsMomentMap`, `momentCocycle` and `MomentMap.lean`; Sjamaar's text uses "momentum map", Vergne's "moment map". Whether the project adopts the term is a human's choice.
- Licence: the README's link for Graham–Vogan is `math.mit.edu/~dav/quant.pdf`, described there as an author manuscript; the sources service could not classify the host as an author's page.
