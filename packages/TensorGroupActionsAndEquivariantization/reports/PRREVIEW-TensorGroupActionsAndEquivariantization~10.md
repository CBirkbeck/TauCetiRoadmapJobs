# Review of TensorGroupActionsAndEquivariantization (pull request #4751 at 91bb53e)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of 9 changed lines since `49bd0f6`: no finding remains. The two small corrections and the format note of the previous review are repaired: 0.3 now asks only for a ℂ-linear semisimple abelian braided monoidal category with simple unit, which is what the hypotheses of [HKL] Theorem 3.2 give, and the statements of 0.3, 0.4, 1.1 and Layer 4 remain consistent without the two finiteness conditions. One small correction is new (the module docstring of `Suggested.lean` still says "finite-length"); it does not block. Two points are left for the human reviewers, as before.

## C01 — The module docstring of `Suggested.lean` still places 0.3 in a "semisimple finite-length" ambient category, which the README no longer assumes

The second paragraph of the module docstring (line 8) says the relative tensor product is built "in a semisimple finite-length braided ambient category without rigidity or finitely many simples". Section 0.3 of the README (lines 91–93) now reads "a ℂ-linear semisimple abelian braided monoidal category, with simple unit", and 1.1 (lines 180–181) says explicitly "without finiteness of simple classes or finite-length objects". A reader of the Lean file alone is told a hypothesis that the roadmap dropped. The smallest change: delete "finite-length" from that sentence of the docstring (or write "semisimple abelian braided ambient category with simple unit").

## Previous findings

- C01 — repaired: "Take C to be a ℂ-linear semisimple abelian braided monoidal category, with simple unit. There is no rigidity assumption or bound on the number of simple classes." The docstring residue is this report's C01.
- C02 — repaired: the description now reads "`Suggested.lean` states no target; its module docstring names the missing carriers of each headline theorem."
- N01 — repaired: the authorship paragraph ends "using the textbooks and papers cited in References as mathematical sources."; the sentence on subsequent revisions is gone.

(The previous report had no finding R01 of its own; its bullet on the earlier R01, "partly repaired", is closed by the repair of C01 above.)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.3 hypotheses against Layer 4 ([HKL] Thm 3.2) | hypotheses of Thm 3.2; Appendix Condition 1 | 3.2 gives: V simple, complete reducibility, weight conditions, `dim V(0)=1`; 0.3 now asks: semisimple abelian, braided, simple unit. Finite length only via finitely many irreducibles | 0.3 no longer asks more than Layer 4 supplies | none |
| 0.3 "tensoring is additive and hence exact" without finite length | coequalizer of f, g in semisimple abelian C | coequalizer = coker(f−g); every short exact sequence splits; additive `X⊗−` keeps split sequences, so keeps the cokernel; no length or Hom-dimension used | true | none |
| 0.3 haploid `dim Hom_C(1,A)=1` without finite-dimensional Hom | End(1) = D a division algebra over ℂ, A ≠ 0 | `Hom(1,A) ⊇ ι_A∘D`, so dim ≥ dim_ℂ D; haploid forces D = ℂ; the definition stays a property of A, satisfiable exactly when End(1)=ℂ | consistent; matches `dim A(0)=1` in Layer 4 | none |
| 1.1 extension "without finiteness of simple classes or finite-length objects" | C semisimple, simple unit, G finite, ℂ-linear | averaging by `1/|G|` splits every sequence in `C^G`; `End_(C^G)(1) = End_C(1)^G`, a division algebra; unit simple; so `(C^G)_(A,a)^loc` of 0.4 is in the setting of 0.3 | consistent; finiteness and FP-dimension claims keep "finite tensor C" | none |
| 0.3 rigid/ribbon endpoint after the change | "C rigid (fusion for a finite-simple endpoint)" | fusion brings back finite length and finite-dimensional Hom where [KO] Thm 1.15, 1.17, 3.3 use simple-object arguments; general paragraph does not | hypotheses stated where used | none |

The rows for untouched statements stand as in the previous review, of `49bd0f6`.

- Source locators checked against the text: 3. [HKL] Theorem 3.2 (HKL lines 334–345), [HKL] Appendix Condition 1 with its note on finite length (HKL lines 646–655), [KO] standing assumption of §1 on C (KO line 168). The seeded targets 0.3 and 1.1 lie in the changed text; the others are untouched.
- Library declarations opened at the pin: none new; the change names no declaration.
- Cross-roadmap citations resolved: none added or changed by the diff; none found unresolved.
- Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, including the targeted build. Elaboration of `Suggested.lean`: no message (no declaration, no `sorry`, no `set_option`); nothing to `#check` or to probe for padding. No change outside the folder.
- Headlines: unchanged; each lacks a carrier at the pins, as the module docstring says.
- Pull request text: title and description agree with this head (the hypotheses of 0.3 as stated there are those of the README; the sentence on `Suggested.lean` is now right; the conditional supplier is named).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorMoritaAndCentres, BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction (open heads) and PivotalSpherical, PresentationsOfMonoidalCategories, OcneanuRigidity (main), as in the previous review; the change adds no object: local modules and their equivariantization are owned here, the balanced and ribbon carriers by PivotalSpherical Layer 10, the vertex tensor category by VertexOperatorAlgebrasAndTensorCategories Layers 8–10.

Source independence: changed passages only; 3 passages compared with 2 sources (KO, HKL), none shared; largest share EGNO, 21 of about 48 locators; the diff adds, removes or reorders no layer, so the contents were not compared again (independent in the earlier full review).

Research link: Layer 2 is the Bruguières–Müger de-equivariantization as in Drinfeld–Gelaki–Nikshych–Ostrik 2010, Theorem 4.18; Layer 3 the Kirillov–Müger correspondence ([EGNO] Theorem 8.24.3); sections 0.3–0.4 and Layer 4 are the local modules of Kirillov–Ostrik 2002 and the extension theorems of Huang–Kirillov–Lepowsky 2014 (Theorems 3.2–3.5). Rests on EGNO, DGNO, KO, HKL, all read.

## Not verifiable

- The description's statements about hosted CI runs and about how the text was prepared: not opened; the worker's targeted build of this head passed.
- Agreement of the arXiv numbering of [KO] (v3) with the printed Adv. Math. version: the README cites the arXiv version it names.
- Whether "semisimple" in 0.3 is meant to allow infinite direct sums of simple objects (as complete reducibility of V-modules may): the README does not say; the checks above use only that every short exact sequence splits.

## Source issues

- **Gap** in KO at Theorem 3.3 and Lemma 3.4, §3: the source says a rigid algebra in a rigid category is semisimple, and proves the splitting by Lemma 1.14, whose hypothesis is trivial twist on the algebra; it should list that hypothesis or justify the lemma without it; affects the proof.

## For the human reviewers

- **Not tested.** `Suggested.lean` states no target: every headline lacks a carrier at the pins (its module docstring). The README's "Authorship and sources" paragraph (lines 26–29) says the draft was developed with "sol 6.1".
- **Scope.** The roadmap, titled for group actions and equivariantization, also holds local modules over commutative algebras (0.3–0.4) and a conditional comparison with vertex operator algebra extensions (Layer 4), whose subject is that of VertexOperatorAlgebrasAndTensorCategories (open).
