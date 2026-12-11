# Review of CertifiedModularFunctionComputation (pull request #5005 at 377a676)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. §4.2 now states the coloured-count estimate `p_g(n)tⁿ ≤ exp(g·t/(1−t)²)` as its own target with a route that I recomputed, and takes the dimension comparison `a_n ≤ b·p_g(n)` as an explicit premise; the finite-dimensionality hypothesis and the real-part hand-over of §3.5 are also in place. Two small corrections and one format note remain, none blocking; five points are left to the human reviewers.

## C01 — The counting bound owned in §4.2 is also needed, with no owner named, by the open revision of the supplier it serves

A reader of both texts cannot tell where the estimate will live, and the supplier cannot cite this roadmap for it, since this roadmap consumes that one. §4.2 says "Own here the following elementary all-index counting bound" (line 649). The open revision of VertexOperatorAlgebrasAndTensorCategories, in its new unit 5.1e, lists "the explicit all-index colored-count lemma" among its needs, uses the same inequality "as the explicit arithmetic input", and derives the same `C_R=max(1,b exp(g R/(R−1)²))` and the summability that §4.2 derives; it names no section for the lemma. On main that roadmap has none of this, so this README is consistent with main as it stands.

The mathematics here needs no change. One sentence in the description would settle the order: that the counting bound is stated in this roadmap's §4.2, and that the supplier's revision either states the lemma itself (after which §4.2 cites it and keeps only the radius majorant) or takes it as a premise. Which of the two is the author's choice.

## C02 — The dependency paragraph still says the ordinary-module instance brings no "new growth theorem in this roadmap"

"It is not an input to Layers1–3 or a new growth theorem in this roadmap" (lines 1377–1378) was written when the count estimate was to be consumed. At this head §4.2 owns the estimate and the constant `C_R` that follows from it, and the forward edge displayed just above (lines 1376–1377) names only "explicit growth inputs", not the alternative route through the dimension comparison and the counting bound that the `*Needs:*` line of §4.2 now lists. Adding that alternative to the edge, and saying "no module-theoretic growth theorem" instead, would make the paragraph agree with §4.2.

## N01 — One more missing space

"Layers1–3" (line 1378) is the last of the run-together section references; the others are repaired.

## Previous findings

- R01 — repaired: "Assume fixed g,b∈ℕ with `a_n≤b p_g(n)` … This dimension comparison is an explicit premise here" and "Own here the following elementary all-index counting bound", with the route and both inputs in the `*Needs:*` line. See C01 for the supplier's open revision.
- C01 — repaired: "Assume each weight piece N_β is finite-dimensional over ℂ", repeated in the `*Needs:*` line.
- C02 — repaired: "set the consumer coefficient `a_j(F)=(Re(a_i(n;F)):ℂ)`. This real-valued coefficient, cast to ℂ, has error at most the original complex modulus error."
- N01 — repaired: the link for VertexOperatorAlgebrasAndTensorCategories §1.1 and §§5.1–5.2 now points at the path on main.
- N02 — repaired but for one space: the `qEvalAt` sentence and the paragraph on the external repository's state are gone from §4.2; "Section 4.2", "Layers 4–5", "weight 12", "commit 72b1…" are spaced; "Layers1–3" remains (N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.2 counting bound, first two inequalities | g=2, t=1/3, n=2 | `P₂=(1,2,5)`, `p₂(2)=8`; `8/9=0.889 ≤ 1+2/3+5/9=2.222 ≤ Π(1−3^(−m))^(−2)=3.187` | holds | none |
| 4.2 counting bound, exponential step | t=1/3, g=2; x=1/3 | `−log(2/3)=0.405 ≤ 0.5`; `Σtᵐ/(1−tᵐ)=0.682 ≤ 0.75`; `3.187 ≤ e^1.5=4.482` | holds | none |
| 4.2 counting bound, degenerate | g=0; n=0; t→1 | `p₀(n)=1`, `tⁿ ≤ 1 ≤ 1 ≤ e⁰`; `p_g(0)=1 ≤ 1`; right side unbounded | holds | none |
| 4.2 `C_R` and radius majorant | R=3, g=2, b=1, n=2; b=0; r=0 | `R/(R−1)²=3/4`, `C₃=4.482`, `a₂ ≤ 8 ≤ 40.3`; b=0: `C_R=1`, `a_n=0`; r=0: `a₀ ≤ b·p_g(0)=b` | holds | none |
| 4.2 dimension premise | ordinary module with an infinite-dimensional piece | `a_n` undefined without the new hypothesis; with it `a_n∈ℕ` | hypothesis now stated | none |
| 3.5 part 4 against FiniteLinearConstraintCertificates §3.4 part 1 | `a=1+10i`, centre `2+7i` | complex error `√10=3.16`; `|Re a − Re centre|=1 ≤ 3.16`; `Re((Re a):ℂ)=Re a` | fits | none |
| 4.2 evaluation start (text shortened only) | `χ=1` at 0 only | `E₀=1`, `E₁=0`, `B_(0,1)=1` | holds | none |

The rows for untouched statements stand as in the previous review, of `86097c1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.5 | FiniteLinearConstraintCertificates §3.4 part 1 | yes, main | yes | complex-norm bound against a real affine centre, with `Re(a_j(F)) ≥ 0`; the cast real part fits; downstream only |
| 4.2 | QSeriesPartitionsAndMockModularForms §8.1 | yes, main | yes | weakly holomorphic carrier with finite principal parts and the local Laurent expansion of the periodic gauge `exp(−2πiAτ/w)f(τ)`; covers the holomorphic use here |
| 4.2 | QSeriesPartitionsAndMockModularForms §8.4a | yes, main | yes | fixed-cusp Fourier expansion with general parabolic monodromy, coefficients recovered by integration over one period; 4.2 uses its holomorphic, diagonal `ρ(T)` case |
| 4.2 | VectorValuedModularFunctions §2.1 | yes, main | yes | semisimple `T^w`, exponents `0 ≤ Re(r_j) < 1`, Laurent sum of the periodic gauge determining the function; gives the coefficient uniqueness 4.2 invokes, with finite negative part |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes, main | yes | internal L(0)-eigenspace decomposition of ordinary modules; finite pieces now a hypothesis here |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §§5.1–5.2 | yes, main | yes | graded traces and the `q^(L(0)−c/24)` normalisation; the dimension comparison is a premise here, not consumed |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories Layers 4–5 | yes, main | yes | named as owner of C₂ and generation results; nothing consumed |

- Previous findings accounted for: 5 (1 finding, 2 small corrections, 2 format notes); 4 repaired, 1 repaired but for one space.
- Source locators checked against the text: 0 fall in the changed passages (the counting bound is elementary and carries its route, no source); the seeded sample's sections 3.5 and 4.2 were read where the diff touches them.
- Library at the pin: no declaration of the pinned Mathlib or Tau Ceti states the coloured-count estimate or the bound `t/(1−t)²` (searched by the expression and by "colored", "pcount"); `Nat.Partition.hasProd_genFun` is the one-colour product, already cited in §4.3.
- Cross-roadmap citations resolved: 7 rows above, all on main. The lead that only the open revision of VertexOperatorAlgebrasAndTensorCategories defines §1.1 and §5.1 is wrong: main states both as labelled units of Layers 1 and 5.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` is unchanged since `86097c1` and elaborates with `sorry` on its two theorems as the only warnings; the three elaborated types equal the README statements.
- Pull request text: the first paragraph describes this change and agrees with the head (counting bound owned in §4.2, premise, `*Needs:*`, finite-dimensional pieces, real-part cast, link on main); no sentence of the others is contradicted.
- Open work: no open pull request changes this roadmap or drops an id it cites; one shared object with an open revision, C01.

Overlap check: read VertexOperatorAlgebrasAndTensorCategories (main and its open revision), FiniteLinearConstraintCertificates, CertifiedFourierApproximation, PrincipalPartsOfVectorValuedModularForms; shared objects: ordinary-module weight spaces, graded traces and the dimension comparison `a_n ≤ b·p_g(n)` — owner VertexOperatorAlgebrasAndTensorCategories (cited; the comparison is in its open revision's 5.1e, a premise here); the coloured-count estimate — owner this roadmap's §4.2, used without an owner by that revision (C01); the radius majorant — owner this roadmap, as that revision also says; candidate boxes — owner FiniteLinearConstraintCertificates (consumer).

Source independence: changed passages only; 3 passages compared (the counting paragraph, the real-part sentence of §3.5, the finite-dimensionality hypothesis) with 2 sources, none shared (neither source treats coloured counts or module weight spaces); largest share BMR2022, 2 of 2 numbered locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where the truncation choice is called non-rigorous; Magnusson–Raum (2022, Theorem A) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- The files of the external repository named in the sources section: not read; no remark depends on them.
- Whether the published versions of the two papers keep the arXiv numbering: the published texts were not read.
- The description's statement that hosted CI passed for this head: not checked; the local elaboration was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Scope.** The bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites (`README.md` sources section: "not asserted as that paper's certified theorem"); both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Licence.** The sources section (`README.md` lines 1413–1435) names `jcguu95/Lean_VOA`, a fork of Fedor K. Popov's Lean_VOA under Apache 2.0, as proof material to adapt.
- **Merge order.** The description's dependency list names #5395, a revision of VertexOperatorAlgebrasAndTensorCategories; every section this README cites (§1.1, §§5.1–5.2) is already on main. FiniteLinearConstraintCertificates on main (README line 725) cites this roadmap.
- **Attribution.** The README ends (line 1471) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
