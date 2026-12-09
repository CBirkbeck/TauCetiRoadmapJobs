# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at 5c207e7)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of 0 changed lines since `5c207e7`, whose subject is the pull request's title and description: no finding remains, and the title and description agree with this head sentence by sentence. There are no small corrections and no format notes. Two points are left for the human reviewers, as before.

## Previous findings

- none: the previous report, of `5c207e7`, had no finding, no small correction and no format note; the folder is unchanged since.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Description, paragraph 2 (ambient hypotheses of the local relative tensor, braiding, balancing) against README 0.3 | clause by clause; A = 1 | README 0.3: ℂ-linear, semisimple, abelian, braided, simple unit, no rigidity, no bound on simple classes; description: the same seven clauses. A = 1: `c_(1,X) c_(X,1) = id`, every module local, `C_1^loc = C` | agree | none |
| Description: "Retain θ_A=id in the KO semisimplicity proof and put Figure 11's 1/dim(A) on coevaluation" | [KO] Figure 11; proof of Theorem 3.3 | Figure 11 carries `1/dim A` on the map `ĩ_V` (coevaluation), none on `ẽ_V`; the proof of 3.3 invokes Lemma 1.14; README 0.3 says both | agree | none |
| Description, paragraph 3 ([HKL] 3.2/3.4 general, 3.5 adds rigidity, finitely many irreducibles, A simple) against README Layer 4 and the source | hypotheses listed on each side | [HKL] 3.2: V simple, complete reducibility, weights ≥ 0 real, W(0) ≠ 0 only for V, dim V(0) = 1; 3.5 adds exactly the three named. README Layer 4: the same five and the same three | agree | none |
| Description: "Layer 4 adds one conditional supplier … Layers 8–10"; "Sections 0.1–3.2 and 0.3–0.4 do not depend on it" | supplier's README at its open head; `*Needs:*` lines of 0.1–3.2 | supplier has Layer 8 (analytic suppliers and transport), 9 (braided coherence), 10 (rigidity, ribbon); no `*Needs:*` line of 0.1–3.2 names it; Layer 4 names it for the conditional application only | agree | none |
| Description: "The full PR adds README.md, Suggested.lean and metadata.toml"; "`Suggested.lean` states no target"; "changes only the initial native module comment" | diff against the base; diff of the last commit; the file | three files added, 479 insertions, nothing outside the folder; last commit: 1 line of the module docstring; the file has an empty namespace and no declaration | agree | none |
| 0.4 compatibility equation `u_g T_g(ρ_X) J_g(X,A) = ρ_X (u_g ⊗ a_g)` (cited by the description's first paragraph) | G trivial; A = 1 | G = 1: `u_e`, `a_e` are the unit comparisons, both sides ρ_X. A = 1, `a_g` the unit comparison of T_g: both sides `u_g` up to unitors, so `(C^G)_1^loc = C^G` as the first worked example says | consistent | none |

The rows for untouched statements stand as in the previous review, of `5c207e7`.

- Source locators checked against the text: 4, for the description's claims: [HKL] Theorem 3.2 (HKL lines 334–345), Theorem 3.5 (HKL lines 528–532), [KO] Figure 11 (KO lines 449–453), the use of Lemma 1.14 in the proof of Theorem 3.3 (KO lines 643–644). No folder passage changed, so no seeded target falls in changed text.
- Library declarations opened at the pin: none; the file declares nothing and the description names none.
- Cross-roadmap citations resolved: VertexOperatorAlgebrasAndTensorCategories Layers 8–10 at its open head; the five open suppliers of the generated dependency block are open pull requests that each add a new roadmap; none found unresolved at main or at the open heads.
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`, no `set_option`); nothing to `#check` or to probe for padding. No change outside the folder.
- Headlines: unchanged; each lacks a carrier at the pins, as the module docstring says.
- Pull request text: the title names the roadmap; the description states that the pull request adds the three files of a new roadmap, the scope of sections 0.3–0.4 and Layer 4, the conditional supplier, and that `Suggested.lean` states no target. No sentence is contradicted by the head; no removed section, declaration or supplier is left unstated (the pull request removes none).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main), as in the previous review; nothing changed: local modules and their equivariantization are owned here, the balanced and ribbon carriers by PivotalSpherical Layer 10, the vertex tensor category by VertexOperatorAlgebrasAndTensorCategories Layers 8–10.

Source independence: changed passages only; the folder has none, and 4 passages of the description were compared with 2 sources (KO, HKL), none shared; largest share EGNO, 21 of about 48 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the earlier full review).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3); sections 0.3–0.4 and Layer 4 are the local modules of Kirillov–Ostrik 2002 and the extension theorems of Huang–Kirillov–Lepowsky 2014 (Theorems 3.2–3.5). Rests on EGNO, DGNO, KO, HKL, all read.

## Not verifiable

- The description's statements about hosted CI runs, about an earlier head's build and about how the text was prepared: not opened; the worker's targeted build of this head passed.
- Agreement of the arXiv numbering of [KO] (v3) with the printed Adv. Math. version: the README cites the arXiv version it names.
- Whether "semisimple" in 0.3 is meant to allow infinite direct sums of simple objects (as complete reducibility of V-modules may): the README does not say; the earlier checks use only that every short exact sequence splits.

## Source issues

- **Gap** in KO at Theorem 3.3 and Lemma 3.4, §3: the source says a rigid algebra in a rigid category is semisimple, and proves the splitting by Lemma 1.14, whose hypothesis is trivial twist on the algebra; it should list that hypothesis or justify the lemma without it; affects the proof.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 26–29) says the draft was developed with "sol 6.1".
- **Scope.** The roadmap, titled for group actions and equivariantization, also holds local modules over commutative algebras (0.3–0.4) and a conditional comparison with vertex operator algebra extensions (Layer 4), whose subject is that of VertexOperatorAlgebrasAndTensorCategories (open).
