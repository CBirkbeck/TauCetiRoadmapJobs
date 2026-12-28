# Review of PivotalSpherical (pull request #6418 at 158e1d9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `ece7efb`. The change is the braided paragraph of 6.8, its `*Needs:*` line, one sentence of the Layer 6 Dependencies and the [EGNO] entry of the References; the mathematics of the paragraph was recomputed, its locators read in the source, its library names opened at the pin and its fingerprint record read against the text. Accepted: no finding, three small corrections (one a locator carried over from the previous review, one in untouched text, one on the merge order with another open pull request), none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The finite order of twists and double braidings is [EGNO] Corollary 8.18.2(i), not Theorem 8.18.1

The last sentence of the braided paragraph of 6.8 (line 421) cites "[EGNO] Theorem 8.18.1" for "proofs that twists and double braidings have finite order", and the References entry (line 1106) glosses the same theorem as "finite orders of twists and double braidings". Theorem 8.18.1 (printed p. 233, `egno` line 11711) is the Anderson–Moore–Vafa identity among the twist scalars and the fusion multiplicities; that some power of the twist is trivial is Corollary 8.18.2(i) (printed p. 234, `egno` line 11723), deduced from it. A reader who opens the cited theorem finds an identity and no finiteness statement. BraidedFusionAndModularData §4.1 at this head cites both.

Write "([EGNO] Theorem 8.18.1 and Corollary 8.18.2(i))" in line 421 and "Theorem 8.18.1 and Corollary 8.18.2(i) (the Anderson–Moore–Vafa equation and finite order of twists)" in the References entry.

## C02 — Untouched text: the Layer 2 supplier contract in `TauCetiRoadmap/PivotalSpherical/README.md` (line 1028) names `TauCeti.leftDim_ne_zero_of_simple`, which the pinned Tau Ceti does not declare

In the list of pivotal and trace declarations under the supplier contracts, the name given for nondegeneracy occurs nowhere in the pinned Tau Ceti, so a reader who searches for it finds nothing. The declaration with that content is `TauCeti.leftDim_ne_zero_of_surjective` in `TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean` (a nonzero object whose endomorphisms are scalars has nonzero left dimension), with `TauCeti.rightDim_ne_zero_of_surjective` beside it. This pull request did not write the line; the replacement of the name belongs in a separate pull request.

## C03 — The description states no order with the open pull request on Galois conjugates of fusion and modular categories, whose head conflicts with this one in the [EGNO] References entry

Pull request #7706 also revises this roadmap, and both change the same line of the [EGNO] entry of the References: this one appends the §8.23 and Theorem 8.18.1 locators after "Corollary 4.11.4, p. 80 (tensor subcategories)", the other inserts locators before "Definition 4.11.1" on that line and rewraps it. Git reports a content conflict in `TauCetiRoadmap/PivotalSpherical/README.md` when the two heads are merged; the other four hunks of that pull request do not touch 6.8. Whichever merges second must rebase and keep both sets of locators. The description names an integration order for three other pull requests but not this one; add a sentence saying which of the two is rebased on the other.

## Previous findings

The previous report (of `831061e`) had no finding; its two small corrections are accounted for here.

- C01 of the previous review — not repaired: line 421 still reads "braidings have finite order ([EGNO] Theorem 8.18.1)" and line 1106 "Theorem 8.18.1 (finite orders of twists and double braidings)". Raised again as C01.
- C02 of the previous review — not repaired: line 1028 still reads "`TauCeti.leftDim_ne_zero_of_simple`". It lies in text the change does not touch or affect: raised as C02, for a separate pull request.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.8 braided paragraph: braided double-dual functor ⇒ braiding of `C` is a morphism of the pivotalization | general `(X,f)`, `(Y,g)`; `Vec(C₃)` with `c(gᵃ,gᵇ) = ωᵃᵇ` | naturality gives `(g⊗f)β = β(f⊗g)`; what remains, `βᘁᘁ μ_{X,Y} = μ_{Y,X} β`, is the braided-functor axiom; pointed case: `β` scalar, commutes with `±1⊗±1` | true | none |
| 6.8: 10.1 applied to the pivotalization | the hypotheses of 10.1 one by one | braided (this paragraph); rigid, pivotal (instances at the pin); spherical, abelian `k`-linear, finite semisimple, Hom-finite, scalar simples (6.8 paragraphs 2–3); 10.1 asks no characteristic | all supplied; 10.1 needs Layer 2 only, no cycle | none |
| 6.8: ribbon twist on the cover | `Vec(C₃)`, `ω³ = 1`, `θ_(gᵃ,ε) = ε ω^{a²}` | `θ_(g²,+) = ω⁴ = ω`; `θθc²`: `ω·ω·ω² = ω`, and `(−ω)(−ω)ω² = ω`; duals: `θ_(g²,ε) = εω = θ_(g,ε)` | balanced and ribbon | none |
| 6.8: double braidings compared under forgetting | `(g,+)`, `(g,−)` over `Vec(C₃)` | upstairs `ω²`; downstairs `c(g,g)² = ω²` | equal | none |
| 6.8: locator [EGNO] Definition 8.23.6 and following paragraph, p. 251; §7.21, p. 180 | read at the locators | braided action defined, braiding extends to the equivariantization with braided forgetful functor (printed p. 251); the ℤ/2ℤ-action by the double dual (printed p. 180) | supports the paragraph | none |
| 6.8: cited use, [EGNO] Theorem 8.18.1 | read at the locator | the theorem is an identity `(T_iT_jT_mT_r)^N = ∏ T_p^{…}`; `T^N = 1` is Corollary 8.18.2(i) | locator one step short | C01 |
| 10.1 (cited by the changed passage; in the seeded sample) | [HPT] Proposition A.4 read | (1)–(3) equivalent and imply spherical; the converse under semisimplicity, via Lemma A.5; pages 45–46 | supports 10.1 as stated | none |
| Layer 6 Dependencies: "The braided paragraph of §6.8 additionally uses Layer 10" | against the `*Needs:*` line of 6.8 and of 10.1 | 6.8 names 10.1 and `TauCeti.balancedOfBraidedPivotal`; 10.1 needs Layer 2; no section of Layer 10 needs Layer 6 | true, acyclic | none |

- Source locators checked against the text: [EGNO] Definition 8.23.6 with the paragraph after it (`egno` lines 12597–12603, printed p. 251), the ℤ/2ℤ-action of §7.21 (`egno` lines 9010–9025, printed pp. 180–181), Theorem 8.18.1 and Corollary 8.18.2 (`egno` lines 11711–11727, printed pp. 233–234); [HPT] Proposition A.4 and Lemma A.5 (`hpt` lines 1692–1749). Of the seeded sample only 10.1 falls in changed or affected text.
- Library declarations opened at the pin: `TauCeti.doubleRightDualFunctor` and `TauCeti.doubleRightDualFunctorMonoidal` (`TauCeti/CategoryTheory/Monoidal/Rigid/DualFunctor.lean`); `TauCeti.balancedOfBraidedPivotal` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Balanced.lean`); `TauCeti.Pivotalization` with its monoidal structure (`TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.lean`); `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`); no `leftDim_ne_zero_of_simple` anywhere.
- Cross-roadmap citations: the changed section cites no other roadmap on its `*Needs:*` line, so there is no table of supplier citations. The consumer's citations of §6.8 (BraidedFusionAndModularData §§4.1–4.3 at this head) resolve to the section and its braided paragraph.
- Record against the merge base: no heading, layer, item or Lean declaration removed, added or retitled; `Suggested.lean` is unchanged.
- Fingerprint record: 6.8 `strengthened` (it gains the braided paragraph), correct; Layer 6 and 6.1–6.7, 6.9 `editorial`, correct: their only change is the sentence added to the layer's Dependencies, and each statement reads the same at the merge base and at this head.
- Changes outside the folder: only the nine other roadmap folders of this pull request and its fingerprint record.
- Pull request text: the sentences on PivotalSpherical (the conflict resolved in the [EGNO] entry, 6.8 `strengthened`, the §6.8 paragraph and its consumer) agree with this head; the missing order is C03.
- Automatic checks: all passed. Dependency check: `depcheck: 167 roadmaps, 1131 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else; it has no `set_option`.

Overlap check: read OcneanuRigidity, PresentationsOfMonoidalCategories, BraidedFusionAndModularData (on main and at this head); the pivotalization and its braiding are owned here and only cited there (BraidedFusionAndModularData §4.1 owns the finite-order theorem and consumes §6.8); of the four other open pull requests that change this folder, three merge cleanly with this head and one conflicts in the References (C03).

Source independence: changed passages only; 3 passages compared with 2 sources (egno, hpt), none shared; largest share egno; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layer 6 is the proof of Etingof–Nikshych–Ostrik (2005, Theorem 2.3) that the global dimension of a fusion category is nonzero in characteristic zero, through their Radford-type theorem (2004) and the pivotalization; the new paragraph is the braided equivariantization of EGNO (2015) §8.23. README summary and `eno`, `eno04`, `egno`.

Scope: mainstream mathematics — the added target is EGNO, Tensor Categories, AMS Math. Surveys and Monographs 205 (2015), Definition 8.23.6 with §7.21 (title page read), and DGNO, Selecta Math. 16 (2010), Remark 2.10 (venue from EGNO's bibliography); no cited author matches the pull request's author; it serves the Anderson–Moore–Vafa theorem.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
