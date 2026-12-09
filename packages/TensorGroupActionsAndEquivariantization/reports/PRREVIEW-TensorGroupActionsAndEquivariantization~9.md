# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at 49bd0f6)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of 87 changed lines since `b7b6210`: no finding remains. The previous finding is repaired in substance: 0.3 now builds local modules, the relative tensor product, the descended braiding and the balancing with neither rigidity nor finitely many simple classes, and the new statements (the balancing criterion for locality, the `1/dim_C(A)` factor on coevaluation, `θ_A=id` in the semisimplicity proof) agree with Kirillov–Ostrik and with the pinned `TauCeti.BalancedCategory`. There are two small corrections and one format note, none blocking; two points are left for the human reviewers.

## C01 — 0.3 assumes finite-length objects and finite-dimensional Hom spaces, which the hypotheses of Layer 4 for [HKL] Theorems 3.2 and 3.4 do not give

Layer 4 (lines 315–321) takes the module category of V under the five hypotheses of [HKL] Theorem 3.2 and refers to "its braided category of local modules from 0.3", but 0.3 (lines 92–93) asks for "finite-dimensional Hom spaces, finite-length objects". In [HKL] finite length is drawn from finitely many irreducible modules (Appendix, Condition 1, the parenthetical note, p. 19), and the proof of Theorem 3.5 uses that hypothesis to rule out an infinite direct sum of irreducibles (p. 17); neither is among the hypotheses of Theorem 3.2. So for a V with infinitely many irreducible modules the two finiteness conditions of 0.3 are not known from what Layer 4 assumes. Nothing in 0.3 uses them: the exactness of the tensor product (line 102–103) needs only that every short exact sequence splits, and the haploid condition is a hypothesis on A alone.

The smallest change is one of: drop "finite-dimensional Hom spaces, finite-length objects" from the general paragraph of 0.3 (keeping them where a simple-object argument needs them); or add to Layer 4 that the modules of V are assumed of finite length, which is automatic with finitely many irreducibles. (The previous report's suggested wording carried the Hom-finiteness condition; it was not needed.)

## C02 — The description speaks of goals containing `sorry`, and the file has none

"Native goals containing `sorry` remain unproved specifications": `Suggested.lean` at this head declares nothing, so there is no such goal. A sentence that would be right: "`Suggested.lean` states no target; its module docstring says which carriers each headline lacks."

## N01 — "Subsequent revisions use AI assistance and retain these source attributions" (lines 29–30) narrates the history of the text; a README is timeless, and the sentence could live in the description.

## Previous findings

- R01 — partly repaired: "Take C to be a ℂ-linear semisimple abelian braided monoidal category, with finite-dimensional Hom spaces, finite-length objects and simple unit. There is no rigidity assumption or bound on the number of simple classes." Rigidity and finiteness of simples are gone; the residue is C01.
- C01 — repaired: overview now ends "Sections 0.3–0.4 add local modules … Layer 4 compares vertex operator algebra extensions with local modules"; the three supplier entries were extended and a "From VertexOperatorAlgebrasAndTensorCategories (conditional)" entry added.
- C02 — repaired: "`CategoryTheory.BraidedCategory`; … BraidedFusionAndModularData §0.1 supplies the additional transparency criterion, not the ambient braiding"; "PivotalSpherical Layer 10 and its `TauCeti.BalancedCategory` / `TauCeti.RibbonCategory` carriers".
- C03 — repaired: the description reads "Layer 4 adds one conditional supplier, VertexOperatorAlgebrasAndTensorCategories …, its VOA/module definitions and Layers 8–10".
- N01 — repaired: "Layer 4: vertex operator algebra extensions and local modules".
- N02 — repaired: 2.1 lists "§§0.1–0.2, 1.1"; 3.1 lists "§§0.1–0.2 and Layer 1".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.3 "tensoring is additive and hence exact" | semisimple abelian C; coequalizer of f, g | coequalizer = coker(f−g); every short exact sequence splits; an additive functor keeps split sequences, so `X⊗−` keeps the cokernel | true | none |
| 0.3 locality ⇔ θ_X is an A-module map | pinned axiom `θ_(X⊗Y) = (θ_X⊗θ_Y) ≫ β_XY ≫ β_YX`; toric code, `A=1⊕e` | `θ_X ρ = ρ θ_(X⊗A) = ρ c_(A,X) c_(X,A)(θ_X⊗id)`; equals `ρ(θ_X⊗id)` iff ρ local. `m⊕f`: θ = diag(1,−1), not scalar, not local; `A`: θ = id, local | holds, no duals used; matches [KO] Thm 1.17(1) | none |
| 0.3 `1/dim_C(A)` on coevaluation | V = A in Rep A | `μ i_A = dim A · ι_A` ([KO] Lemma 1.14), so the unit `A → A⊗_A A ≅ A` needs `1/dim A`; evaluation descends to μ with factor 1 | as [KO] Figure 11 (`ĩ_V` carries the factor) | none |
| 0.3 `θ_A=id` kept for semisimplicity | [KO] Lemma 1.14, Lemma 3.4, Theorem 3.3 | 1.14 assumes rigid A and `θ_A=id`; 3.4 proves `μφ=id` from 1.14; 3.3 lists only rigid C, rigid A | README's sentence is right | none |
| 0.3 hypotheses against Layer 4 | [HKL] Thm 3.2 hypotheses; Appendix Condition 1 | 3.2: five hypotheses, none gives finite length; finite length derived from finitely many irreducibles; 0.3 asks finite length and finite-dimensional Hom | mismatch on infinitely many irreducibles | C01 |
| 1.1 extension to the setting of 0.3 | C semisimple over ℂ, G finite, unit simple | `End_(C^G)(1) = ℂ`; averaging splits since `|G|` invertible; `C^G` again semisimple with simple unit, so `(C^G)_(A,a)^loc` of 0.4 is defined | consistent | none |

The rows for untouched statements stand as in the previous review, of `b7b6210`.

- Source locators checked against the text: 6. [KO] Lemma 1.14 (KO line 419), Theorem 1.15 and Figure 11 (KO lines 423, 449–453), Theorem 1.17(1) and its proof (KO lines 496–503), Theorem 3.3 and Lemma 3.4 (KO lines 634–645); [HKL] Theorem 3.2 (HKL line 334), Appendix Condition 1 (HKL lines 646–655), proof of Theorem 3.5 (HKL lines 578–590). The seeded targets 0.3 and 1.1 lie in the changed text; the others are untouched.
- Library declarations opened at the pin: `TauCeti.BalancedCategory` with its field `twist_tensor` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced.lean`): a twist on a braided monoidal category, no duals required.
- Cross-roadmap citations resolved: TensorMoritaAndCentres §0.1 "Relative algebra tensor products", BraidedFusionAndModularData §0.1 "Centralizer structure", VertexOperatorAlgebrasAndTensorCategories Layers 1, 8, 9, 10 (open heads); PivotalSpherical Layer 10 "balanced, ribbon and the centre" (main).
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`, no `set_option`); nothing to `#check` or to probe for padding. No change outside the folder.
- Headlines: unchanged; each lacks a carrier at the pins, as the module docstring says.
- Pull request text: agrees with the head except the sentence of C02.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main), as in the previous review; the change adds no object: local modules and their equivariantization are owned here, the balanced and ribbon carriers by PivotalSpherical Layer 10, the vertex tensor category by VertexOperatorAlgebrasAndTensorCategories Layers 8–10.

Source independence: changed passages only; 5 passages compared with 2 sources (KO, HKL), none shared; largest share EGNO, 21 of about 48 locators; the diff adds, removes or reorders no layer, so the contents were not compared again (independent in the previous review).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3); sections 0.3–0.4 and Layer 4 are the local modules of Kirillov–Ostrik 2002 and the extension theorems of Huang–Kirillov–Lepowsky 2014 (Theorems 3.2–3.5). Rests on EGNO, DGNO, KO, HKL, all read.

## Not verifiable

- The description's statements about hosted CI runs and about how the text was prepared: not opened; the worker's targeted build of this head passed.
- Agreement of the arXiv numbering of [KO] (v3) with the printed Adv. Math. version: the README cites the arXiv version it names.
- Whether a vertex operator algebra with infinitely many irreducible modules satisfies all hypotheses of [HKL] Theorem 3.2: no example was looked for; C01 rests on the hypotheses as stated.

## Source issues

- **Gap** in KO at Theorem 3.3 and Lemma 3.4, §3: the source says a rigid algebra in a rigid category is semisimple, and proves the splitting by Lemma 1.14, whose hypothesis is trivial twist on the algebra; it should list that hypothesis or justify the lemma without it; affects the proof.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 26–30) says the draft was developed with "sol 6.1" and revised with AI assistance.
- **Scope.** The roadmap, titled for group actions and equivariantization, also holds local modules over commutative algebras (0.3–0.4) and a conditional comparison with vertex operator algebra extensions (Layer 4), whose subject is that of VertexOperatorAlgebrasAndTensorCategories (open).
