# Review of PivotalSpherical (pull request #6418 at 831061e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `55505f6`, all in the braided paragraph of 6.8, its `*Needs:*` line, the Dependencies paragraph of Layer 6 and the [EGNO] entry of the References. The four corrections and the format note of the previous review are applied and the applied text is correct: the braided double-dual functor is now the named first step, 10.1 is cited with exactly the hypotheses 6.8 establishes, and the construction carries its locator. Accepted: no finding, two small corrections, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The finite order of twists and double braidings is [EGNO] Corollary 8.18.2(i), not Theorem 8.18.1

The last sentence of the braided paragraph of 6.8 (line 418) cites "[EGNO] Theorem 8.18.1" for "proofs that twists and double braidings have finite order", and the References entry (line 936) glosses the same theorem as "finite orders of twists and double braidings". Theorem 8.18.1 (printed p. 233, `egno` line 11711) is the Anderson–Moore–Vafa equation among the twist scalars `T_i` and the fusion multiplicities; the statement that `T^N = 1` for some `N` is Corollary 8.18.2(i) (printed p. 234, `egno` line 11723), deduced from it. A reader who opens the cited theorem finds an identity, not a finiteness statement. BraidedFusionAndModularData §4.1 at this head cites both ("Theorem 8.18.1 and Corollary 8.18.2(i)").

Write "([EGNO] Theorem 8.18.1 and Corollary 8.18.2(i))" in line 418 and "Theorem 8.18.1 and Corollary 8.18.2(i) (the Anderson–Moore–Vafa equation and finite order of twists)" in the References entry.

## C02 — The Layer 2 supplier contract names `TauCeti.leftDim_ne_zero_of_simple`, which the pinned Tau Ceti does not declare

In the list of pivotal and trace declarations under the supplier contracts (line 865, text this pull request does not change), "nondegeneracy `TauCeti.leftDim_ne_zero_of_simple`" points at a name that occurs nowhere in the pinned Tau Ceti. The declaration with that content is `TauCeti.leftDim_ne_zero_of_surjective` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean` (a nonzero object whose endomorphisms are scalars has nonzero left dimension, in a finite semisimple pivotal category), with `TauCeti.rightDim_ne_zero_of_surjective` beside it. Replace the name by `TauCeti.leftDim_ne_zero_of_surjective`.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: the `*Needs:*` line of 6.8 now ends "for the braided paragraph only, 10.1, Mathlib `BraidedCategory` and `Functor.Braided`, and `TauCeti.balancedOfBraidedPivotal`"; Layer 6 Dependencies add "The braided paragraph of §6.8 additionally uses Layer 10."
- C02 — repaired: the paragraph opens "([EGNO] Definition 8.23.6 and the paragraph after it, p. 251, applied to the ℤ/2ℤ-action of §7.21, p. 180.)"; §8.23 is in the References entry.
- C03 — repaired: "First prove that `TauCeti.doubleRightDualFunctor C` is braided for its double-dual tensorator. With naturality of the braiding, this makes the braiding of C intertwine the double-dual comparison maps"; the fourth-dual isomorphism is no longer named.
- C04 — repaired: the description now says "PivotalSpherical §6.8 explicitly constructs the braided double-dual functor and uses §10.1 to obtain the ribbon twist … BraidedFusionAndModularData §4.1 consumes that cover."
- N01 — repaired, with the locator slip of C01 above: "a finite spherical braided cover for proofs that twists and double braidings have finite order ([EGNO] Theorem 8.18.1)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.8 braided paragraph: `doubleRightDualFunctor C` braided ⇒ braiding of `C` is a morphism of the pivotalization | general `(X,f)`, `(Y,g)`; `Vec(C₃)`, `c(g,g) = ω` | general: naturality moves `g ⊗ f` across `β`; remaining equation `βᘁᘁ ∘ μ = μ ∘ β` is the braided-functor axiom; pointed: `β` is the scalar `ω`, commutes with `±1 ⊗ ±1` | true | none |
| 6.8: 10.1 applied to the pivotalization | hypotheses of 10.1 one by one | braided (this paragraph); rigid, pivotal (instances at the pin); spherical, abelian `k`-linear, finite semisimple, Hom-finite (6.8 paragraphs 2–3); simple lifts have `End ⊂ End(S) = k` | all eight hypotheses supplied; no cycle (10.1 needs Layer 2 only) | none |
| 6.8: ribbon twist and balancing upstairs | `Vec(C₃)`, `ω³ = 1`: `θ_(gᵃ,ε) = ε·ω^{a²}` | `θ_{(g²,+)} = ω⁴ = ω`; `θ_g θ_g c² = ω·ω·ω² = ω`; `θ_{(g²,ε)} = θ_{(g,ε)}` on duals | true | none |
| 6.8: double braidings compared under forgetting | `(g,+)`, `(g,−)` over `Vec(C₃)` | upstairs `ω²`, downstairs `c(g,g)² = ω²` | true | none |
| 6.8: cited use, [EGNO] Theorem 8.18.1 | read at the locator | theorem is the equation `(T_iT_jT_mT_r)^{N} = ∏ T_p^{…}` in a pre-modular category; finite order is Corollary 8.18.2(i) | locator one step short | C01 |
| 10.1 (cited by the changed passage; seeded sample) | [HPT] Proposition A.4 read | spherical ⇒ ribbon under semisimplicity, via Lemma A.5; printed pp. 45–46 | supports 10.1 as stated | none |

The rows of the previous review for untouched statements stand as in the previous review, of `55505f6`.

- Source locators checked against the text: [EGNO] Definition 8.23.6 and the following paragraph (printed p. 251, `egno` lines 12597–12603); [EGNO] Theorem 8.18.1 and Corollary 8.18.2 (printed pp. 233–234, `egno` lines 11711–11727); [HPT] Proposition A.4 (`hpt` lines 1692–1700, p. 45). Of the seeded sample only 10.1 is cited by changed text; the others lie in untouched passages.
- Library declarations opened at the pin: `TauCeti.doubleRightDualFunctor` and its `Monoidal` instance (`TauCeti/CategoryTheory/Monoidal/Rigid/DualFunctor.lean`); `TauCeti.balancedOfBraidedPivotal` (used in `TauCeti/CategoryTheory/Monoidal/Center/Ribbon.lean`); `RigidCategory` and `PivotalCategory` instances on `Pivotalization` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.lean`); Mathlib `CategoryTheory.Functor.Braided` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`); `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), no `leftDim_ne_zero_of_simple`.
- Cross-roadmap citations: the changed section cites no other roadmap on its `*Needs:*` line, so there is no table of supplier citations; the consumers' citations of §6.8 (BraidedFusionAndModularData §§4.1–4.3 at this head, GeometricBraidedFunctorsAndSemisimplicity at its open head) resolve to the section and its braided paragraph.
- Record: no heading, layer or Lean declaration removed, added or retitled against the merge base; `Suggested.lean` unchanged.
- Changes outside the folder: only the nine other roadmap folders of this pull request; the head merges with `main` without conflict.
- Pull request text: the paragraph on PivotalSpherical §6.8 agrees with this head.
- Automatic checks: all passed. Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`. `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else.

Overlap check: read OcneanuRigidity, PresentationsOfMonoidalCategories, BraidedFusionAndModularData (on main and at this head); the pivotalization and its braiding are owned here and only cited there (BraidedFusionAndModularData §4.1 owns the finite-order theorem and consumes §6.8); the two other open pull requests that change this folder merge cleanly with this head.

Source independence: changed passages only; 3 passages compared with 2 sources (egno, hpt), none shared; largest share egno; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 6 is the proof of Etingof–Nikshych–Ostrik (2005, Theorem 2.3) that the global dimension of a fusion category is nonzero in characteristic zero, through their Radford-type theorem (2004) and the pivotalization; the new paragraph is the braided equivariantization of EGNO (2015) §8.23. README summary and `eno`, `eno04`, `egno`.

Scope: mainstream mathematics — the added target is EGNO, Tensor Categories, AMS Math. Surveys and Monographs 205 (2015), Definition 8.23.6 with §7.21 (title page read), and DGNO, Selecta Math. 16 (2010), Remark 2.10 (venue from EGNO's bibliography); no cited author matches the pull request's author; it serves the Anderson–Moore–Vafa theorem.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
