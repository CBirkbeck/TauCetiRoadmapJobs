# Review of GenericQuantumGroupTensorCategories (pull request #4750 at 4cf915f)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of 0 changed lines since `4cf915f`; the roadmap's files are as the previous review accepted them, and this round read the title and description as they now stand against the head. Both small corrections of the previous review are repaired in the description, and nothing in it contradicts the head: no small correction and no format note. The point left for the human reviewers is unchanged: Jantzen, Lusztig and Kassel could not be read.

## Previous findings

The previous report (of `4cf915f`, the same head) had no finding. Its two small corrections concerned the description:

- C01 — repaired: the description now says "This pull request adds the new roadmap folder `TauCetiRoadmap/GenericQuantumGroupTensorCategories/` (README.md, Suggested.lean and metadata.toml) and changes nothing outside it", which is what the change against the base shows (three files added, 354 lines).
- C02 — repaired: the paragraph for `e6bd923` now says the linked build "passed for the later head `4cf915f…`"; run 48174239594 has head `4cf915f5d83de1148a3b5c6ae7cf0dc3afb17a91`, conclusion success.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Worked examples for 1.1–1.2 (the description's "completed R/pivotal transport"): R on highest vectors `b(λ,μ)=q^{(λ,μ)}`, quantum dimension as trace of `K_{2ρ}`, twist `q^{(λ,λ+2ρ)}` | `A₁`, `X=P`, `λ=ω`; `k=𝔽_p(t)`, `q=t²`, `M=2` | `(ω,ω)=1/2`: R on `v⊗v` is `q^{1/2}=t`; `(ω,2ρ)=1`: dim `q+q⁻¹`; `θ_ω=q^{3/2}=t³`; `θ_{2ω}=q⁴`, so `c²=q` on `V(2ω)`, `q⁻³` on `V(0)`: eigenvalues `t`, `−t⁻³` | consistent with each other and with the README's values | none |

The rows for the untouched statements stand as in the previous review, of `4cf915f`.

- The diff since the previous review: empty (0 lines in the folder, nothing outside it). The pull request's change outside the folder against the base: none.
- Seeded sample (0.1, 0.2, 1.1, 1.2, 2.1, 2.2): no changed passage falls in any of them; the README flags no locator as unverified; no source was reopened (0 source locators checked this round).
- Cross-roadmap citations resolved again at the suppliers as they are now: QuantumGroupsAtRootsOfUnity (open; 1.1, 2.1–2.3, 3.1–3.3 present), NonsymmetricTannakaReconstruction (open; 1.1, 3.1–3.2 present), HopfBraidingAndDoubles (open; Layers 1–2 present), QuantumEnvelopingAlgebras, KacMoodyPartII and RepresentationTheory (folders on main). None unresolved.
- Dependency check: `depcheck: 48 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed (the bare `import Mathlib` is a note about form only).
- Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning. The file declares nothing, so there is no signature to compare with `#check` and no one-tactic probe to run; the headlines (0.1, 2.1, 2.2) are named in the module docstring as not statable at the pins.
- The pull request's text, sentence by sentence against the head: it adds a new roadmap of three files (true: the folder is not on main); scope (any field, `q` of infinite order, every finite-type datum including `GL_n` and tori: README Summary and Conventions); suppliers (QuantumGroupsAtRootsOfUnity and NonsymmetricTannakaReconstruction open; QuantumEnvelopingAlgebras, KacMoodyPartII, RepresentationTheory/SemisimpleAlgebras Layer 3 on main; HopfBraidingAndDoubles open, conventions only: README supplier contracts); "declares no mathematical targets" (0 declarations); pins (Lean `v4.36.0-rc2`, Tau Ceti `2fd255d`, Mathlib `1b1ccf4`: equal to `lean-toolchain` and `lake-manifest.json`); builds (run 48143513070: head `919e04c`, success; run 48174239594: head `4cf915f`, success); "Only README.md changes" for `e6bd923`→`4cf915f` (one line, a trailing space removed). All agree with the head.
- Overlap check: read HopfBraidingAndDoubles, QuantumGroupsAtRootsOfUnity and NonsymmetricTannakaReconstruction (headings and cited sections) this round; QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories, TensorFibreFunctorsAndReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories and KacMoodyPartII stand as read in the earlier reviews (no change here since); shared: coend reconstruction and the R-form of a braided fiber functor are owned by NonsymmetricTannakaReconstruction (cited); the completed R-matrix, ribbon structure and generic semisimplicity by QuantumGroupsAtRootsOfUnity (cited); the double-centralizer theorem by RepresentationTheory/SemisimpleAlgebras (cited); `O_q` of a general datum, its decomposition and comodule equivalence are owned here only.

Source independence: changed passages only; 0 changed passages, so no passage was put beside a source text this round; largest share EGNO, 13 of 13 claim-level locators, and contents compared with EGNO: independent, both as in the earlier reviews (no layer added, removed or reordered). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015 (Definition 5.8.5) with the coquasitriangular structure of their Definition 8.3.19, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993 and Jantzen 1996 as the README cites them; rests on the README and on EGNO as read in an earlier review.

## Not verifiable

- Kassel, *Quantum Groups*, Proposition XV.2.2, pp. 371–372; Jantzen, *Lectures on Quantum Groups*, Introduction pp. 2–3 and Chapters 5, 7, 8, 8A; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6: no legal open copy was found (earlier review); they stand in the References only.
- The description's "Prior GitHub build passed for `331255c…`", its statements about an "OD" validation and the "Native SHA256" value: no record was available to check them against; they describe earlier heads or the author's own process.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel could not be read; wording and arrangement were compared with EGNO only (earlier review), which carries all 13 claim-level locators of the README.
- **Licence.** EGNO and its corrections were read from the first author's own page (the publisher-permitted final version); the README's References give the corrections' URL there.
