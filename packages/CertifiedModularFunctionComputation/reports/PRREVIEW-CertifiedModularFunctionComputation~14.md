# Review of CertifiedModularFunctionComputation (pull request #5005 at 0a41a95)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and this round read the pull request's title and description against it. Every mathematical sentence of the description agrees with the README and the Lean file at this head, and the sentence the previous review corrected is gone. There is one small correction (the description never says that the pull request adds a new roadmap, and its wording reads as a revision) and no format note; five points are left to the human reviewers.

## C01 — The description never says that the pull request adds the roadmap, and reads as a revision of an existing one

A reader of the description alone cannot tell that this pull request creates the folder. It says "This revision changes README and the module documentation only, with no mathematical signature or executable Lean change", and speaks of routes and filters that are "retained"; these describe the last commit against earlier heads of the same pull request. Against the base, the roadmap is not on main: the pull request adds `TauCetiRoadmap/CertifiedModularFunctionComputation/` whole, with `README.md` (Layers 1–4), `Suggested.lean` (the definition `finiteEulerDenominator` and the two theorems `natural_coefficients_of_colored_euler_product` and `natural_coefficients_of_positive_geometric_denominator`) and `metadata.toml`.

An opening sentence such as "Adds the new roadmap CertifiedModularFunctionComputation: a README of four layers and a `Suggested.lean` stating two formal power-series headlines of Layer 4" would make the text right, with the quoted sentence reworded to "The latest commit changes the README and the module docstring only".

## Previous findings

- C01 — repaired: the sentence "Suggested.lean and metadata are unchanged." is no longer in the description; the remaining sentence on the last commit is taken up in C01 above for a different reason.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.2 full-sum bridge, as the description summarises it (divide at real `q≠0`, tail `≤ q·` fixed majorant, `n=0` included) | differences `d_k=a_k−c_k`, `d_k=0` for `k<n`, `0<q≤r₀` | `d_n=−Σ_(k>n)d_k q^(k−n)`; `q^(k−n)≤q r₀^(k−n−1)` gives `|d_n|≤q r₀^(−n−1)M`; `n=0`: `|d_0|≤qM/r₀→0` | holds | none |
| 4.2 signed labels `α=λ+L`, `b_n=a^λ(L+n)` | `F=1, λ=0, L=−1` | `α=−1`, `G=exp(2πiτ)·1=q`, so `b_0=0, b_1=1=a^0(0)` at `n=−L=1` | holds | none |
| 4.6 interval `S≤t≤floor((κ−6ε)/12)` in the description | `κ=2`; `κ=−10`; `κ=12, S=0` | `ε=1`: `floor(−4/12)=−1`, empty for `S=0`; `ε=1`: `floor(−16/12)=−2`; `ε=0`: `t=0,1`, dimension 2 | holds | none |
| 4.6 nonunit determinant exception | basis `(E₄³,Δ)`, coefficients at `q⁰,q²` | `E₄³=1+720q+179280q²`, `Δ=q−24q²`: `A=[[1,0],[179280,−24]]`, det `−24`; `Δ/24` gives `(0,−1)` with `q¹` coefficient `1/24` | holds | none |
| 4.6 `j` and the constant 744 | `j=E₄³/Δ` | `(1+720q)(1+24q)/q=q⁻¹+744+⋯`; ordinary series `1+744X+⋯` at lower label `−1` | holds | none |
| `natural_coefficients_of_colored_euler_product`, `natural_coefficients_of_positive_geometric_denominator` (description: no signature change) | `b=0`; `A=B=0`; `A=1, B=X` | denominators all 1, hypothesis forces `C=1`; `C=0`; `C=Σ Xⁿ`, coefficients 1 | holds | none |

The rows for the untouched statements stand as in the previous review, of `0a41a95`.

No section changed, so there is no new supplier citation to tabulate; the four rows of the previous review (ComputationalNumberTheory §§3.1, 3.3a) stand.

- Description sentences checked against the head: all eight paragraphs of prose; README passages opened for them: §4.2 (bridge and gauge labels), §4.6 (polynomial specialization, lattice keys, even-weight specialization), §4.7, §4.8–4.9, the dependency section and the sources section.
- Library declarations opened at the pin for the description's claim on the weight-zero principle: `exists_natDegree_le_and_aeval_j_eq`, `exists_aeval_j_eq_iff`, `laurentQExpansion_coeff_mem_of_coeff_mem` in `TauCeti/NumberTheory/ModularForms/LevelOne/WeaklyHolomorphic.lean`: present.
- Source locators checked against the text: 0 new (no passage changed).
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: `sorry` on the two theorems is the only warning; the three elaborated signatures are as the previous review compared them.
- Automatic checks: all pass except two hits of a word scanner, set aside below.

Overlap check: no passage changed; owners as the previous review recorded after reading ComputationalNumberTheory Layer 3 (level-one integral lattice and pivot basis: owner ComputationalNumberTheory §§3.1, 3.3a, cited), CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, VectorValuedModularFunctions; ModularRepresentationCertificates was not read beyond its title. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages changed, so none compared this round (the previous review compared 4 passages with 2 sources, none shared); largest share BMR2022, 2 of 2 numbered locators; no layer added, removed or reordered, so the arrangement was not compared again.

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
- **Scope.** §4.6 carries about 200 lines on integrality of scalar level-one weak forms (`README.md` lines 789–990), described as commentary on other roadmaps' theorems; no statement of Layers 1–3 uses it. Whether it belongs here is yours to decide.
- **Merge order.** The description's generated list of open suppliers names FiniteLinearConstraintCertificates, which the description's prose, this README (§3.5 part 5, §4.8) and that roadmap's "Downstream instances" section all treat as the consumer, not a supplier.
- **Attribution.** The README ends (line 1270) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
