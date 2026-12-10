# Review of CertifiedModularFunctionComputation (pull request #5005 at 0a41a95)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The scalar level-one part of §4.6 now takes the integral `q`-expansion lattice and its pivot basis from ComputationalNumberTheory §§3.1 and 3.3a, which state what is used, and keeps as its own only the transport through `Δ^m`; the values of the changed passages were recomputed and hold. There is one small correction (a sentence of the description that the head contradicts) and no format note; five points are left to the human reviewers.

## C01 — The description still says "Suggested.lean and metadata are unchanged"

The fourth paragraph of the description ends "Suggested.lean and metadata are unchanged." This pull request adds the roadmap, so both files are new, and this head adds five lines to the module docstring of `Suggested.lean` (the sentences on the scalar specializations of §4.6). The description's own later sentence is the right one: "This revision changes README and the module documentation only, with no mathematical signature or executable Lean change". Deleting the earlier sentence, or replacing it by "The three Lean declarations are unchanged", would make the text agree with the head.

## Previous findings

- R01 — repaired: "Consume ComputationalNumberTheory §§3.1 and 3.3a for the actual integral q-expansion lattice of M_K, its full integral pivot basis … No second holomorphic integral lattice or pivot-basis theorem is assigned here"; both `*Needs:*` lines cite it.
- C01 — repaired: §4.9 and the module docstring now say the scalar specializations of §4.6 "are commentary … not separate scalar headline targets in `Suggested.lean`".
- N01 — repaired: the three status phrases are gone; the text reads "are hypotheses of this scalar commentary, not additional headline declarations".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.6 monomials are a unit-triangular basis of the cited lattice | `K=12`; `K=14`; `K=2`; `K=0,6,10,26` | `E₄³=1+720q+⋯`, `Δ=q−24q²`: prefix matrix `[[1,0],[720,1]]`, det 1; ComputationalNumberTheory's `E₄³−720Δ, Δ` differs by `[[1,−720],[0,1]]`; `K=14`: `E₆E₄²=1−24q`, one member; `K=2`: `4a+12b=−4`, empty | holds | none |
| 4.6 dimension `max(0,floor((K−6ε)/12)+1)` | `K=0,2,6,10,12,14,26` | `1,0,1,1,2,1,2` against `dim M_K=1,0,1,1,2,1,2` | holds | none |
| 4.6 pivot criterion taken from the supplier | basis `b_i` with `a_(n_i)(b_j)=δ_ij`, `f=Σc_jb_j` | `a_(n_i)(f)=c_i`, so pivot coefficients integral ⇔ `f` in the lattice ⇔ all coefficients integral | holds | none |
| 4.6 transport through `Δ^m` | `κ=2,S=−1,m=1`; `κ=−10,S=−2`; `κ=2,S=0` | `K=14`, `floor(8/12)=0=T_ε+m` with `T_ε=−1`; `E₆E₄²/Δ=q⁻¹+(−24+24)+⋯`; `T_ε=floor(−16/12)=−2`, `E₄` exponent `(−16+24)/4=2`; interval `[0,−1]` empty | holds | none |
| 4.6 `4∣κ` basis with the added citation | `κ=0,S=−N`; `κ=12,S=0` | `G_t=Δ^t E₄^(−3t)·E₄^0`, `t=−N..0`: `N+1` members; `floor(12/12)−0+1=2` | holds | none |
| 4.9 statement that the scalar part needs no new carrier | supplier's declarations | `integralModularLattice (k:ℤ) : Submodule ℤ (ModularForm 𝒮ℒ k)`; `exists_integralModularBasis (k:ℕ)`; cleared weight `K≥0` is a natural number | holds | none |

The rows for the untouched statements stand as in the previous review, of `802f354`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.6 native-basis specialization (`4∣κ`) | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | lattice for integer weight; basis with pivots `≤⌊k/12⌋`, identity pivot matrix, every `k∈ℕ` |
| 4.6 all-even-weight specialization | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | used at the cleared weight `K≥0` only |
| 4.6 closing `*Needs:*` | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | same |
| 4.9, dependency paragraph | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | ownership sentence agrees with the supplier |

- Source locators checked against the text: 0 new; the changed passages carry none (they derive from the cited supplier sections and pinned declarations). The three locators of the previous review are untouched.
- Library declarations opened: none new at the pins; the supplier's `integralModularLattice` and `exists_integralModularBasis` were read in `TauCetiRoadmap/ComputationalNumberTheory/Suggested.lean` on main.
- Cross-roadmap citations resolved: 4 rows, one supplier (ComputationalNumberTheory, on main and earlier in the merge order); no open pull request drops or renumbers the two sections.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: `sorry` on the two theorems is the only warning. The diff changes the module docstring only; the three signatures are as the previous review compared them, and its one-tactic probe stands.
- Automatic checks: all pass except two hits of a word scanner, set aside below.

Overlap check: read ComputationalNumberTheory Layer 3 (§§3.1, 3.3, 3.3a) for the changed passages; level-one integral lattice and pivot basis: owner ComputationalNumberTheory §§3.1, 3.3a, now cited. For CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, VectorValuedModularFunctions and IntervalArithmeticAndVerifiedEnclosures the owners are as the previous review recorded; the change touches none of the shared objects. ModularRepresentationCertificates was not read beyond its title.

Source independence: changed passages only; 4 passages compared with 2 sources (the two rewritten paragraphs of the all-even-weight text, the new paragraph of §4.9, the new docstring sentences), none shared, and neither source treats integral bases; largest share BMR2022, 2 of 2 numbered locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the truncation choice non-rigorous; Magnusson–Raum (2022, Theorem A) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- Whether the published versions of the two papers keep the arXiv numbering read: the published texts were not read.
- The description's statement that hosted CI passed for this head: not checked; the local elaboration above was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary mathematical prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Scope.** The bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites (`README.md` sources section: "not asserted as that paper's certified theorem"); both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Scope.** §4.6 carries about 200 lines on integrality of scalar level-one weak forms (`README.md` lines 789–990), now described as commentary on other roadmaps' theorems; no statement of Layers 1–3 uses it. Whether it belongs here is yours to decide.
- **Merge order.** The description's generated list of open suppliers names FiniteLinearConstraintCertificates, which this README (§3.5 part 5, §4.8) and that roadmap's "Downstream instances" section both treat as the consumer, not a supplier.
- **Attribution.** The README ends (line 1270) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
