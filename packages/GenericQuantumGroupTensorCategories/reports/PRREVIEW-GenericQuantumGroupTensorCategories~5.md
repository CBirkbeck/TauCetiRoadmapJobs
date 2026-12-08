# Review of GenericQuantumGroupTensorCategories (pull request #4750 at e6bd923)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 25 lines changed since `919e04c`; the previous report had no finding, and its two small corrections and two format notes are all repaired. The new sentence on the quasi-R factor in 1.1 and the added supplier section in 0.1 were recomputed and are correct. There is one small correction (a stale sentence of the description) and one format note, neither blocking. The point left for the human reviewers is unchanged: Jantzen, Lusztig and Kassel could not be read.

## C01 — The description still calls `919e04c` the current head

The third paragraph of the description says "current head `919e04ccbfd2adc0efd368de5a91493a6cd5bc5c` [CI] passed", while the follow-up paragraph below it is written for `e6bd923` and says the CI of this head is pending; a reader who stops at the third paragraph takes the build result for one that covers the head. Replace "current head" by "previous head" there, or fold the sentence into the follow-up paragraph.

## N01 — Trailing blank

"coefficient consequence is proved here. " (supplier contract for RepresentationTheory/SemisimpleAlgebras, line 302) ends in a space left by the removed sentence.

## Previous findings

The previous report (of `919e04c`) had no finding (no R01); its small corrections and format notes, at this head:

- C01 — repaired: "*Needs:* QuantumEnvelopingAlgebras §§1.1–1.3, 2.3, 3.1–3.2; §2.3 supplies the graded dimensions of the positive and negative halves used for injectivity of the specialization comparison" (0.1, lines 81–83).
- C02 — repaired: the description now says "HopfBraidingAndDoubles (#4747, open) is cited by section for conventions only; those conventions are restated in this README, so no mathematical result waits on it."
- N01 — repaired: "QuantumEnvelopingAlgebras" and "KacMoodyPartII" are written out (lines 81, 256, 276, 278); no "QEA" or "KMII" remains.
- N02 — repaired: "This supplier is on main." is gone (line 302; see N01 above for the blank it left); the module docstring is wrapped to lines under 100 characters.

No repair introduced a new problem in the mathematics.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 injectivity of `U_q→k⊗_A U_A` on the halves, with QuantumEnvelopingAlgebras 2.3 now listed | `A₁`, `γ=mα`; `A₂`, `γ=α₁+α₂`; any `(k,q)` | `dim f_{mα}=1`, rank of `U_A^+` in that degree 1; `A₂`: 2 (`E₁E₂`, `E₂E₁`) against Kostant number 2; supplier 2.3 is stated for every `(k,q)` | surjective graded map between spaces of equal finite dimension: injective | none |
| 1.1 "quasi-R factor is invertible, with `Θ_0=1⊗1`; only its positive-degree part acts locally nilpotently" | `A₁`, `V(ω)⊗V(ω)` | `Θ=1+(q−q⁻¹)F⊗E`; `(Θ−1)²=0` since `E²=0`; `Θ` has eigenvalue 1, inverse `1−(q−q⁻¹)F⊗E`; `Θ` itself not nilpotent | true (the earlier "nilpotent factor" was loose) | none |
| 1.1 `Θ_{α_i}=(q_i−q_i⁻¹)F_i⊗E_i` (cited by the changed sentence) | `A₁`, coefficient `a` of `F⊗E`, coproduct of the Conventions | `Θ(E⊗1+K⊗E)=(K⁻¹⊗E+E⊗1)Θ` in degree 1: `a[F,E]=K⁻¹−K`, so `a=q−q⁻¹`; supplier Conventions give the same value | agrees with QuantumGroupsAtRootsOfUnity 2.1 | none |

The rows for the untouched statements stand as in the previous review, of `919e04c`.

- Seeded sample: of the six sampled sections, 0.1 and 1.1 contain changed passages; the changes add or alter no source locator, so there was no locator to recheck against a source text. The README flags no locator as unverified.
- Cross-roadmap citations resolved this round: QuantumEnvelopingAlgebras 2.3 on main (the `λ=0` case of the character formula gives `dim f_γ=dim U(n⁻)_(−γ)`, "for every symmetrizable datum and every `(k,q)` of the Conventions") and 3.2 (rank of `U_A^+`); QuantumGroupsAtRootsOfUnity Conventions and 2.1 at its open head (`Θ₀=1⊗1`, `Θ_(αᵢ)=(qᵢ−qᵢ⁻¹)Fᵢ⊗Eᵢ`, `c=τ∘D∘Θ`); HopfBraidingAndDoubles 1.1–1.3 and 2.1–2.2 at its open head (sections exist); RepresentationTheory/SemisimpleAlgebras on main. The citation search found no cross-roadmap citation and no Lean name unresolved.
- Dependency check: `depcheck: 50 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap stands directly after QuantumGroupsAtRootsOfUnity in the merge order.
- Automatic checks at this head: all passed (the bare `import Mathlib` is a note about form only). Changes outside the folder: none.
- Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning. The diff only rewraps the module docstring; the file declares nothing, so there is no signature to compare with `#check` and no one-tactic probe to run. The headline theorems (0.1, 2.1, 2.2) remain not statable at the pins and named in the docstring, as in the previous review.
- The pull request's text: read against this head; the title, the suppliers listed, the dependency block and the follow-up paragraph agree with the README; one stale sentence (C01).
- Overlap check: read HopfBraidingAndDoubles, QuantumGroupsAtRootsOfUnity and QuantumEnvelopingAlgebras again this round; the diff adds no object, and the other closest roadmaps (QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories, NonsymmetricTannakaReconstruction, TensorFibreFunctorsAndReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, KacMoodyPartII) stand as read in the previous review; shared: coend reconstruction and the R-form of a braided fiber functor are owned by NonsymmetricTannakaReconstruction (cited); the completed R-matrix, ribbon structure and generic semisimplicity by QuantumGroupsAtRootsOfUnity (cited); `O_q` of a general datum, its decomposition and comodule equivalence are owned here only.

Source independence: changed passages only; 3 changed prose passages read (the `*Needs:*` line of 0.1, the sentence on `Θ` in 1.1, the module docstring), none carries a source locator and none was put beside a source text this round; largest share EGNO, 13 of 13 claim-level locators, and contents compared with EGNO: independent, both as in the previous review (the diff adds, removes and reorders no layer). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015 (Definition 5.8.5) with the coquasitriangular structure of their Definition 8.3.19, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993 and Jantzen 1996 as the README cites them; rests on the README and on EGNO as read in the previous review.

## Not verifiable

- Kassel, *Quantum Groups*, Proposition XV.2.2, pp. 371–372; Jantzen, *Lectures on Quantum Groups*, Introduction pp. 2–3 and Chapters 5, 7, 8, 8A; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6: no legal open copy was found (previous review); they stand in the References only, and no changed passage rests on them.
- HopfBraidingAndDoubles was read through the search over open heads, not from a checkout.

## Source issues

- none

(No source was reopened this round; the three EGNO items of the previous review stand as recorded there.)

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel could not be read; wording and arrangement were compared with EGNO only (previous review), which carries all 13 claim-level locators of the README.
- **Licence.** EGNO and its corrections were read from the first author's own page (the publisher-permitted final version); the README's References give the corrections' URL there.
