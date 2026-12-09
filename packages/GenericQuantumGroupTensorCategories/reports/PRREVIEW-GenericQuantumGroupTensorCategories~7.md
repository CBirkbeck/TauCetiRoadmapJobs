# Review of GenericQuantumGroupTensorCategories (pull request #4750 at 4cf915f)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of 0 changed lines since `4cf915f`; the roadmap's files are as the previous review accepted them, and this round read the title and description against the head. Two small corrections, both about the description (it does not say that the pull request adds a new roadmap of three files, and one build link is attached to the wrong head); neither blocks. The point left for the human reviewers is unchanged: Jantzen, Lusztig and Kassel could not be read.

## C01 — The description never says that the pull request adds a new roadmap, and its file list omits `metadata.toml`

A reader of the description alone cannot tell a new roadmap from a revision of one on main: the title is "Roadmap: GenericQuantumGroupTensorCategories", and the only sentence about the change reads "This revision changes README.md and Suggested.lean in `TauCetiRoadmap/GenericQuantumGroupTensorCategories/` only". Against the base the pull request adds the folder, which main does not have, with three files: `README.md` (330 lines), `Suggested.lean` (23 lines) and `metadata.toml` (one line, `topic = "math.QA"`).

A sentence that would be right: "This pull request adds the new roadmap folder `TauCetiRoadmap/GenericQuantumGroupTensorCategories/` (README.md, Suggested.lean and metadata.toml) and changes nothing outside it."

## C02 — The build link in the follow-up paragraph for `e6bd923` is the build of `4cf915f`

The paragraph "Review #7531658687 follow-up at `e6bd923…`" says "current-head [CI] passed" and links workflow run 48174239594. That run's head is `4cf915f5d83de1148a3b5c6ae7cf0dc3afb17a91` (read from the run's record on GitHub; conclusion: success), the same run the two later paragraphs cite, correctly, for `4cf915f`. As written, the paragraph claims a passed build for `e6bd923` that the link does not show. Either drop the link from that paragraph or say there that the build cited is the one of the later head `4cf915f`.

## Previous findings

The previous report (of `4cf915f`, the same head) had no finding, no small correction and no format note, so there is nothing to account for. The folder is byte-for-byte as that review read it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 twist `θ_{V(λ)}=b(λ,λ+2ρ)` with 1.1 normalisation `b(λ,μ)`, as the worked examples (cited by the description's "completed R/pivotal transport") use them | `A₁`, `X=P`, `λ=ω`; `k=𝔽_p(t)`, `q=t²`, `M=2`; balancing on `V(ω)⊗V(ω)=V(2ω)⊕V(0)` | `(ω,ω)=1/2`, `(ω,2ρ)=1`: `θ=q^{3/2}=t³`; `θ_{2ω}=q⁴`, `θ_0=1`; `c²=q⁴/q³=q` and `1/q³`, matching eigenvalues `t`, `−t⁻³` squared (`t²`, `t⁻⁶`) | consistent | none |

The rows for the untouched statements stand as in the previous review, of `4cf915f`.

- The diff since the previous review: empty (0 lines in the folder, nothing outside it). `git diff --stat origin/main...HEAD` outside the folder: empty.
- Seeded sample (0.1, 0.2, 1.1, 1.2, 2.1, 2.2): no changed passage falls in any of them; the README flags no locator as unverified; no source was reopened.
- Cross-roadmap citations resolved again at the suppliers as they are now: QuantumGroupsAtRootsOfUnity (open; headings 0.4, 1.1, 1.2, 1.7, 2.1–2.3, 3.1–3.3 present), NonsymmetricTannakaReconstruction (open; 1.1–1.3, 2.1–2.4, 3.1–3.3 present), HopfBraidingAndDoubles (open; 1.1–1.3, 2.1–2.2 present), QuantumEnvelopingAlgebras (main; 1.1–1.5, 2.3, 3.1–3.2 present), KacMoodyPartII (main; 1.2–1.3 present), RepresentationTheory/SemisimpleAlgebras (main; Layer 3, the double-centralizer theorem). None unresolved.
- Dependency check: `depcheck: 48 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap stands directly after QuantumGroupsAtRootsOfUnity in the merge order.
- Automatic checks at this head: all passed (the bare `import Mathlib` is a note about form only).
- Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning. The file declares nothing, so there is no signature to compare with `#check` and no one-tactic probe to run; the headlines (0.1, 2.1, 2.2) are named in the module docstring as not statable at the pins.
- The pull request's text, sentence by sentence against the head: the scope sentence (any field, `q` of infinite order, every finite-type datum including `GL_n` and tori), the list of suppliers (QuantumGroupsAtRootsOfUnity and NonsymmetricTannakaReconstruction open; QuantumEnvelopingAlgebras, KacMoodyPartII and RepresentationTheory/SemisimpleAlgebras on main), the note that HopfBraidingAndDoubles (open) is a convention comparison only, "Suggested.lean … declares no mathematical targets" (0 declarations), the pins (Lean `v4.36.0-rc2`, Tau Ceti `2fd255d`, Mathlib `1b1ccf4`: equal to `lean-toolchain` and `lake-manifest.json`), and the build of `919e04c` (run 48143513070: head `919e04c`, success) and of `4cf915f` (run 48174239594: head `4cf915f`, success) all agree with the head. The two slips are C01 and C02.
- Overlap check: read HopfBraidingAndDoubles, QuantumGroupsAtRootsOfUnity and NonsymmetricTannakaReconstruction (headings and cited sections) this round; QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories, TensorFibreFunctorsAndReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories and KacMoodyPartII stand as read in the earlier reviews (no change here since); shared: coend reconstruction and the R-form of a braided fiber functor are owned by NonsymmetricTannakaReconstruction (cited); the completed R-matrix, ribbon structure and generic semisimplicity by QuantumGroupsAtRootsOfUnity (cited); the double-centralizer theorem by RepresentationTheory/SemisimpleAlgebras (cited); `O_q` of a general datum, its decomposition and comodule equivalence are owned here only.

Source independence: changed passages only; 0 changed passages, so no passage was put beside a source text this round; largest share EGNO, 13 of 13 claim-level locators, and contents compared with EGNO: independent, both as in the earlier reviews (no layer added, removed or reordered). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015 (Definition 5.8.5) with the coquasitriangular structure of their Definition 8.3.19, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993 and Jantzen 1996 as the README cites them; rests on the README and on EGNO as read in an earlier review.

## Not verifiable

- Kassel, *Quantum Groups*, Proposition XV.2.2, pp. 371–372; Jantzen, *Lectures on Quantum Groups*, Introduction pp. 2–3 and Chapters 5, 7, 8, 8A; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6: no legal open copy was found (earlier review); they stand in the References only.
- The description's "Prior GitHub build passed for `331255c…`", its statements about an "OD" validation and the "Native SHA256" value: no record was available to check them against; they describe earlier heads or the author's own process.

## Source issues

- none

(No source was reopened this round; the three EGNO items of an earlier review stand as recorded there.)

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel could not be read; wording and arrangement were compared with EGNO only (earlier review), which carries all 13 claim-level locators of the README.
- **Licence.** EGNO and its corrections were read from the first author's own page (the publisher-permitted final version); the README's References give the corrections' URL there.
