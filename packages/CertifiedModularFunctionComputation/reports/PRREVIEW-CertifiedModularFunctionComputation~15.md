# Review of CertifiedModularFunctionComputation (pull request #5005 at 0a41a95)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the head the previous review accepted, and this round read the pull request's title and description, as they stand now, against it. The description now opens by saying that the pull request adds the roadmap and what its files contain, and every sentence of its prose agrees with the README and the Lean file at this head. There are no findings, no small corrections and no format notes; five points are left to the human reviewers.

## Previous findings

- C01 — repaired: the description now opens "Adds the new CertifiedModularFunctionComputation roadmap: its four-layer README, topic metadata and Suggested.lean defining finiteEulerDenominator and stating the two formal power-series headline targets", and says "The latest commit in this PR changes README and the module documentation only".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.2 full-sum bridge, as the description summarises it (divide at real `q≠0`, tail `≤ q·` fixed majorant, zero index included) | `d_k=a_k−c_k`, `d_k=0` for `k<n`, `0<q≤r₀` | `q^(k−n)≤q r₀^(k−n−1)` for `k>n` gives `|d_n|≤q r₀^(−n−1)M`; `n=0`: `|d_0|≤qM/r₀→0` | holds | none |
| 4.2 signed labels `α=λ+L`, `b_n=a^λ(L+n)` | `F=1, λ=0, L=−1` | `α=−1`, `G=q`, so `b_0=0`, `b_1=1=a^0(0)` at `n=−L=1` | holds | none |
| 4.6 interval `S≤t≤floor((κ−6ε)/12)` | `κ=2, ε=1`; `κ=12, ε=0, S=0` | `floor(−4/12)=−1`: empty for `S=0`, dimension `max(0,0)=0`; `floor(1)=1`: `t=0,1`, dimension 2 | holds | none |
| 4.6 `j=E₄³/Δ` and the constant 744 | first two terms | `E₄³=1+720q+⋯`, `1/Δ=q⁻¹(1+24q+⋯)`: constant `720+24=744`; ordinary series `1+744X+⋯` at lower label `−1` | holds | none |
| 4.6 nonunit determinant exception | basis `(E₄³,Δ)`, coefficients at `q⁰,q²` | `[[1,0],[179280,−24]]`, determinant `−24`; `Δ/24` has key `(0,−1)` and `q¹` coefficient `1/24` | holds | none |
| the two theorems of `Suggested.lean` (description: the last commit changes no signature) | diff of the last commit; `b=0`; `A=1, B=X` | diff adds five docstring lines only; denominators 1 force `C=1`; `C=Σ Xⁿ`, all coefficients 1 | holds | none |

The rows for the untouched statements stand as in the previous review, of `0a41a95`.

No section changed, so there is no new supplier citation to tabulate; the rows of the earlier review (ComputationalNumberTheory §§3.1, 3.3a) stand.

- Description sentences checked against the head: all nine paragraphs of prose and the title; README passages opened for them: the summary and conventions, §4.2 (bridge and gauge labels), §4.6 (polynomial specialization, lattice keys, even-weight specialization), §§4.8–4.9, the dependency section, the interface table and the sources section.
- The last commit of the pull request: `README.md` 82 lines and `Suggested.lean` 5 lines, the latter all inside the module docstring, as the description says.
- Source locators checked against the text: 0 new (no passage changed).
- Library declarations opened at the pin: 0 new (no passage changed).
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line; the roadmap is not in the merge order yet and is placed after its last supplier. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: `sorry` on the two theorems (lines 45 and 56) is the only warning; the three elaborated signatures are unchanged.
- Automatic checks: all pass except two hits of a word scanner, set aside below.

Overlap check: no passage changed; owners as the earlier review recorded after reading ComputationalNumberTheory Layer 3 (level-one integral lattice and pivot basis: owner ComputationalNumberTheory §§3.1, 3.3a, cited), CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, VectorValuedModularFunctions; ModularRepresentationCertificates was not read beyond its title. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages changed, so none compared this round (an earlier review compared 4 passages with 2 sources, none shared); largest share BMR2022, 2 of 2 numbered locators; no layer added, removed or reordered, so the arrangement was not compared again.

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
- **Merge order.** The description's generated list of open suppliers names FiniteLinearConstraintCertificates, which the description's prose, this README (§3.5 part 5, §4.8) and that roadmap treat as the consumer, not a supplier.
- **Attribution.** The README ends (line 1270) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
