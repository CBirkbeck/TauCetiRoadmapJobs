# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at 5c207e7)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of 2 changed lines since `91bb53e`: no finding remains. The one small correction of the previous review is repaired: the module docstring of `Suggested.lean` now gives the ambient category of 0.3 as the README does, and the repair introduces no new problem. There are no small corrections and no format notes. Two points are left for the human reviewers, as before.

## Previous findings

- C01 — repaired: the module docstring now reads "in a semisimple abelian braided ambient category with simple unit, without rigidity or finitely many simples", which is the hypothesis of README 0.3 (lines 91–93).

(The previous report had no finding of its own, P1 or P2.)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Module docstring of `Suggested.lean`, second paragraph, against README 0.3 | clause by clause: semisimple, abelian, braided, simple unit, no rigidity, no bound on simples, finite length | README 0.3: "ℂ-linear semisimple abelian braided monoidal category, with simple unit", no rigidity, no bound on simple classes. Docstring: the same five clauses; "finite-length" gone | agree; the docstring omits only "ℂ-linear", a Conventions-level standing choice | none |
| Same sentence against README 1.1 and Layer 4 | "without … finite-length objects" (1.1, line 181); hypotheses of [HKL] Theorem 3.2 | 1.1 excludes finite length; Theorem 3.2 gives V simple, complete reducibility, `dim V(0)=1`, no finiteness of irreducibles. Docstring asks nothing beyond these | consistent | none |
| Docstring claim "rigid/ribbon refinements separately" after the edit | README 0.3 rigid endpoint; [KO] §1 standing assumption | [KO] assumes finite-dimensional Hom spaces throughout; the README keeps such finiteness to the rigid/fusion endpoint only; the docstring says the same | consistent | none |

The rows for untouched statements stand as in the previous review, of `91bb53e`.

- Source locators checked against the text: 2, both for the changed sentence: [HKL] Theorem 3.2 (HKL lines 334–345) and the standing assumption of [KO] §1 (KO lines 168–172). The diff changes no README passage, so no seeded target falls in the changed text.
- Library declarations opened at the pin: none; the change names no declaration, and the file has none.
- Cross-roadmap citations resolved: none added or changed by the diff; none found unresolved at main or at the open heads.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`, no `set_option`); nothing to `#check` or to probe for padding. No change outside the folder.
- Headlines: unchanged; each lacks a carrier at the pins, as the module docstring says.
- Pull request text: title and description agree with this head. The hypotheses of the second paragraph are those of README 0.3, and the closing paragraph states this change (the docstring's "finite-length" removed, no executable source changed), which is what the diff shows.

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main), as in the previous review; the change adds no object: local modules and their equivariantization are owned here, the balanced and ribbon carriers by PivotalSpherical Layer 10, the vertex tensor category by VertexOperatorAlgebrasAndTensorCategories Layers 8–10.

Source independence: changed passages only; 1 passage compared with 2 sources (KO, HKL), none shared; largest share EGNO, 21 of about 48 locators; the diff adds, removes or reorders no layer, so the contents were not compared again (independent in the earlier full review).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3); sections 0.3–0.4 and Layer 4 are the local modules of Kirillov–Ostrik 2002 and the extension theorems of Huang–Kirillov–Lepowsky 2014 (Theorems 3.2–3.5). Rests on EGNO, DGNO, KO, HKL, all read.

## Not verifiable

- The description's statements about hosted CI runs and about how the text was prepared: not opened; the worker's targeted build of this head passed.
- Agreement of the arXiv numbering of [KO] (v3) with the printed Adv. Math. version: the README cites the arXiv version it names.
- Whether "semisimple" in 0.3 is meant to allow infinite direct sums of simple objects (as complete reducibility of V-modules may): the README does not say; the earlier checks use only that every short exact sequence splits.

## Source issues

- **Gap** in KO at Theorem 3.3 and Lemma 3.4, §3: the source says a rigid algebra in a rigid category is semisimple, and proves the splitting by Lemma 1.14, whose hypothesis is trivial twist on the algebra; it should list that hypothesis or justify the lemma without it; affects the proof.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 26–29) says the draft was developed with "sol 6.1".
- **Scope.** The roadmap, titled for group actions and equivariantization, also holds local modules over commutative algebras (0.3–0.4) and a conditional comparison with vertex operator algebra extensions (Layer 4), whose subject is that of VertexOperatorAlgebrasAndTensorCategories (open).
