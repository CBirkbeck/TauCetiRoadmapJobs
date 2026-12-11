# Review of CertifiedModularFunctionComputation (pull request #5005 at 2b774ce)

**Verdict:** needs changes

**Summary.** Changes are needed: the one subsection added since the last review (§4.2, "Maintained actual graded-dimension specialization") takes its objects and its inputs from an external Lean repository that is neither a pinned library nor a roadmap, so every carrier in it is undefined here and unowned, although VertexOperatorAlgebrasAndTensorCategories on main owns exactly these objects. Its last paragraph also plans a theorem about generation of modules over a C₂-cofinite vertex operator algebra that belongs to that roadmap. The mathematics of the passage itself (the coefficient formula, the cancellation of the gauge, the radius majorants) checks out. Two findings, no small corrections, one format note; six points are left to the human reviewers.

## R01 (P1) — The new subsection of §4.2 rests on an external Lean repository, so its objects are defined nowhere a roadmap may draw on and its inputs have no owner

An implementer in Tau Ceti cannot state, let alone prove, anything in this subsection: "an ordinary module N over W", `N.weight`, `c_W`, `gradedDim`, `qEvalAt`, `SubexponentialCoeffs`, `C2Cofinite`, `HasConformalWeight`, `LWGenerated` and the filtration `Gfil` are introduced by the sentence "Use the maintained source jcguu95/Lean_VOA … This is a source-qualified supplier and adapter contract" (line 565) and nowhere else; W is not even said to be a vertex operator algebra. A roadmap consumes Mathlib and Tau Ceti at the pins and other roadmaps; a third-party repository at a commit is a reference, not a supplier. None of the eleven backticked names of the passage (for instance `qSummable_gradedDim`, `summable_of_subexponential`, `subexponentialCoeffs_of_C2Cofinite`, `Gfil_prepend`) occurs in the pinned Mathlib or Tau Ceti; the only pinned declaration cited is `DirectSum.sum_support_decompose` (Mathlib `Mathlib/Algebra/DirectSum/Decomposition.lean`). The `*Needs:*` line (lines 636–638) accordingly names "the named actual-source inputs" and no roadmap, and neither the dependency section nor the sources section mentions the repository.

The owner exists on main. VertexOperatorAlgebrasAndTensorCategories defines ordinary modules with their L(0)-eigenspace decomposition (§1.1), C₂-cofiniteness (§4.0), and in §5.1 "graded traces, formal block identities, all-state coefficient growth and analytic block inclusion, retaining complex weights and q^h", with the same normalisation `tr q^(L(0)−c/24)` in §5.2; that roadmap lists the upstream Lean_VOA under "Secondary provenance" as "proof material, not the specification".

The smallest repair: state the subsection in mathematics on that roadmap's carriers and cite them. Fix a vertex operator algebra V of central charge c and an ordinary V-module N (VertexOperatorAlgebrasAndTensorCategories §1.1); put `a_n = dim N_(α+n+c/24)`; assume, as an explicit hypothesis written out, that for every r>1 there is C with `a_n ≤ C rⁿ` for all n (or cite §5.1 for it where §5.1 gives it); conclude the complete sum identity and the majorants as now. Add that roadmap to the `*Needs:*` line, to the dependency section and to the supplier list, and move the repository link and the file paths to the sources section as provenance, with proposed names in prose rather than in code font.

## R02 (P2) — The paragraph "Growth suppliers and remaining adapter" plans a theorem of the theory of C₂-cofinite vertex operator algebras inside this roadmap, with no statement

Lines 613–631 describe a proof still to be written: from a finite lowest-weight generating set of an irreducible ordinary module, pass to a finite homogeneous generating family and deduce subexponential growth of the graded dimensions ("The required adapter decomposes its finitely many seeds into finitely many nonzero homogeneous components …"). That is a statement about modules over a C₂-cofinite vertex operator algebra; it has nothing to do with Fourier collocation, it is given here only as a route through a foreign library's lemmas (`Gfil_prepend`, `Gfil_antitone`, `mem_Gfil_of_mem_B`), and it has no hypotheses-and-conclusion statement an implementer could be held to. VertexOperatorAlgebrasAndTensorCategories owns the subject on main (Layer 4 for finite generation under C₂-cofiniteness, §5.1 for coefficient growth).

Either cut the paragraph down to the hypothesis that R01's repair states ("general modules retain the explicit growth premise" is already the passage's own last sentence), or add the statement to VertexOperatorAlgebrasAndTensorCategories in this pull request as a new unit at the end of its Layer 5, in that roadmap's generality (for an irreducible ordinary module of conformal weight h over a nonnegatively graded C₂-cofinite V, the dimensions `dim N_(h+n)` grow subexponentially), and cite it from here.

## N01 — Status words in the new subsection

"remain UNRUN" (line 630), "requires its own receipt", "this source survey", "Incremental extraction retains …" (lines 640–643) and "Maintained" in the heading describe the state of a repository and of a workflow, not mathematics; a reader a year on cannot tell what they refer to. Once R01 is repaired the licence and attribution sentence belongs with the provenance entry in the sources section.

## Questions for the author

- The code-font prefixes `BuhlSpanningC2.`, `BuhlSpanningMain.` and `LiFiltration.` look like file names rather than namespaces: a fetch of the six files at the stated commit reported the declarations as `VOA.subexponentialCoeffs_adjoint_of_C2Cofinite`, `VOA.Huang.BuhlSpanning.exists_finite_lwGenerated_of_irreducibleLW` and `VOA.Gfil_prepend`. I read those files only through a fetching helper's report, not line by line, so this is a question: are the prefixes meant as paths?
- `exists_finite_lwGenerated_of_irreducibleLW` was reported to take a lowest-weight module with an irreducibility predicate of its own, not an irreducible ordinary module. Is "after exact lowest-weight packaging" (line 621) a proved comparison in that repository, or a further obligation? I could not tell from the statements alone.

## Previous findings

- none: the previous report, of `0a41a95`, had no finding, small correction or format note (its one earlier point, C01 on the description's opening, was recorded there as repaired and stands: the description still opens "Adds the new CertifiedModularFunctionComputation roadmap").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| New: `a_n=χ(α+n)=dim N_(α+n+c/24)`; at `α=h−c/24` it is `dim N_(h+n)` | rank-one Heisenberg, `c=1`, `N=V`, `h=0`; then `α=0` | `α=−1/24`: `a_n=p(n)=1,1,2,3,5`, `F=q^(−1/24)Σp(n)qⁿ=1/η`. `α=0`: weights `n+1/24` empty, `a_n=0`, `F=0` | holds | none |
| New: `HasSum (a_n qⁿ) (exp(−2πiτα)F_N)` from summability | `F_N=exp(2πiτα)·Σ' a_n qⁿ`, any τ∈ℍ | `exp(2πiτα)≠0`; `exp(−2πiτα)F_N=Σ' a_n qⁿ`; summable gives HasSum to the same value | holds | none |
| New: majorants `Σ|a_n|rⁿ<∞` for `0≤r<exp(−2πH)` from growth `a_n≤C sⁿ` for all `s>1` | `0<r<1`, `s=r^(−1/2)`; control `a_n=2ⁿ`, `r=1/2` | `a_n rⁿ≤C r^(n/2)`, geometric with ratio `√r<1`; `exp(−2πH)<1` for `H>0`. Control: terms `1`, diverges, and `2ⁿ≤C sⁿ` fails for `s<2` | holds | none |
| New: bridge gives `c_n=coeff_n C` for all n; a matching prefix does not | `F=1/η` against `F'=1/η+q^(B+1−1/24)` | coefficients agree for `n≤B`; at `B+1`: `p(B+1)` against `p(B+1)+1`; `F≠F'`, so the hypothesis `F=F_N` fails | holds | none |
| New: homogeneous-component adapter | seed `s=s₁+s₂`, `s_i∈N_(h+w_i)` | old seed lies in span of `{s₁,s₂}`; that the new family generates in the filtration sense needs the definition of `LWGenerated`, not readable at the pins | not decided | R01, R02 |
| The two theorems of `Suggested.lean` (unchanged by the diff) | elaborated at this head | `sorry` at lines 45 and 56 the only warnings; three signatures as before | holds | none |

The rows for the untouched statements stand as in the previous review, of `0a41a95`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, on main: "8.1 real-analytic modular spaces", "8.4a Fourier expansion with general parabolic monodromy" | yes | §8.1 gives the ordinary Laurent expansion of the periodic gauged holomorphic cusp slash; §8.4a its holomorphic specialization with unique modes. `*Needs:*` line unchanged since `0a41a95` |
| 4.2 | VectorValuedModularFunctions §2.1 | yes, on main: "2.1 Fixed cusp expansion" | yes | semisimple case: exponential gauge `exp(2πi r_j τ/w)` times a Laurent sum that determines the function; fractional powers are τ-exponentials, as §4.2 uses. Unchanged since `0a41a95` |
| §4.2, Maintained actual graded-dimension specialization | no roadmap; the repository `jcguu95/Lean_VOA` at a commit, and §4.2's own bridge | not a roadmap, not at the pins | no | R01; the owner on main is VertexOperatorAlgebrasAndTensorCategories §§1.1, 4.0, 5.1 |

- Source locators checked against the text: 0 (the changed passage cites neither paper; no target of the seeded sample falls in it).
- Library declarations opened at the pin: 1 (`DirectSum.sum_support_decompose`, `Mathlib/Algebra/DirectSum/Decomposition.lean`); 11 backticked names searched in the pinned Mathlib and Tau Ceti, none found.
- Cross-roadmap material resolved: VertexOperatorAlgebrasAndTensorCategories on main, §§1.1, 4.0, 5.1–5.3 and "Secondary provenance", read for ownership.
- External repository: six files at the stated commit were read through a fetching helper only; its report agrees with the README on the definition of `gradedDim`, on the hypotheses of the two growth theorems and on the generating set not being stated homogeneous.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes; since `0a41a95` only `README.md` changed, by 84 added lines.
- Elaboration of `Suggested.lean`: `sorry` on the two theorems is the only warning.
- Automatic checks: all pass except two hits of a word scanner, set aside below.
- Pull request text: title and all paragraphs of the description read against this head; the paragraphs on the follow-up describe the added subsection as it is; no sentence contradicted.

Overlap check: read VertexOperatorAlgebrasAndTensorCategories (ordinary modules, C₂-cofiniteness, graded traces and coefficient growth: owner VertexOperatorAlgebrasAndTensorCategories §§1.1, 4.0, 5.1, not cited by this roadmap, see R01 and R02); for the unchanged text the owners stand as the earlier review recorded after reading ComputationalNumberTheory, CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations and VectorValuedModularFunctions; ModularRepresentationCertificates was not read beyond its title. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the 84 added lines cite no paper, and the external Lean files they name were not read line by line, so 0 passages were compared directly (an earlier review compared 4 passages with 2 sources, none shared); largest share BMR2022, 2 of 2 numbered locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the truncation choice non-rigorous; Magnusson–Raum (2022, Theorem A) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- The contents of the six files of the external repository at the stated commit: read only through a fetching helper's report, not line by line; no finding depends on them.
- Whether the homogeneous-component family generates in the sense of `LWGenerated`: the definition is not at the pins.
- Whether the published versions of the two papers keep the arXiv numbering read: the published texts were not read.
- The description's statement that hosted CI passed for this head: not checked; the local elaboration above was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary mathematical prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Licence.** The new subsection (`README.md` lines 565–643) names `jcguu95/Lean_VOA`, a fork of Popov–Rastelli's Lean_VOA whose file headers were reported as "Copyright (c) 2026 Fedor K. Popov", Apache 2.0, and speaks of "incremental extraction" from it.
- **Scope.** The bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites (`README.md` sources section: "not asserted as that paper's certified theorem"); both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Scope.** §4.6 carries about 200 lines on integrality of scalar level-one weak forms (`README.md` lines 873–1074), described as commentary on other roadmaps' theorems; no statement of Layers 1–3 uses it. Whether it belongs here is yours to decide.
- **Merge order.** The description's generated list of open suppliers names FiniteLinearConstraintCertificates, which the description's prose, this README (§3.5 part 5, §4.8) and that roadmap treat as the consumer, not a supplier.
- **Attribution.** The README ends (line 1354) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
