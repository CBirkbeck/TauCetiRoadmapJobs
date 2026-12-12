# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 5d06102)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding. The new §4.6a is mathematically correct, but its theorem (two weight-zero forms with the same strict polar part differ by an invariant constant) is the finite-image, full-group case of VectorValuedModularFunctions §§3.1–3.2 on main, which §4.6a neither cites nor uses, while claiming ownership; the Scope section still says that statement "is not duplicated or used here". There are two small corrections (unnamed suppliers in the Needs line of §4.6a; Whalen missing from the References) and one format note. The points for the human reviewers are those of the previous review.

## R01 (P2) — §4.6a states again, and claims to own, the finite-image case of VectorValuedModularFunctions §§3.1–3.2

An implementer would prove the same theorem twice by two routes, and the README now contradicts itself about who owns it. VectorValuedModularFunctions on main, §3.1, proves for every finite-index `Γ ≤ SL₂(ℤ)`, weight zero and a positive-definite invariant Hermitian form that a form with no negative actual exponent at any cusp is a constant in `V^Γ`; its §3.2 deduces that equal polar parts leave an invariant constant, removed by one exponent-zero coefficient. Its §1.3 supplies the invariant form whenever ρ has finite image (finite averaging). Taking `Γ = SL₂(ℤ)`, which has one cusp class, this is §4.6a's statement word for word: kernel of the strict polar map equal to `V^ρ`, equality after a constant normalization. I checked the hypotheses side by side: finite image ⟹ unitarizable; negative physical frequencies = negative actual exponents `n + r_j`; diagonal ρ(T) in both.

Yet the Needs line of §4.6a (line 1555) does not name VectorValuedModularFunctions and ends "this roadmap owns the same-function/strict-polar/invariant-constant comparison", and the Scope section (line 1645) still reads "VectorValuedModularFunctions §3.2 owns all-cusp polar-plus-zero uniqueness for unitary weight-zero forms … that statement is not duplicated or used here", which the new section makes false.

Smallest change: state the invariant-constant comparison of §4.6a as the specialization of VectorValuedModularFunctions §§3.1–3.2 (with its §1.3 for the Hermitian form) to the full group and a finite-image ρ, add those sections to the Needs line, and replace the ownership clause by what is new here: the dictionary between the strict physical polar part and the gauge band `n ≤ 0` of `P_λ`, and the Rademacher comparison paragraph. The descent through `ker ρ` may stay as an alternative route, said to be one. Change the Scope sentence to say that §4.6a consumes §§3.1–3.2. The description's first paragraph then needs the same attribution.

## C01 — The Needs line of §4.6a names its geometric suppliers only in words, and hedges about a case the supplier already covers

"FuchsianOrbifolds' finite-index elliptic/cusp descent and compactified quotient contracts, the scalar compact connected maximum principle, and the complete actual Laurent pole-removal criterion" (line 1556) gives no section, so a reader cannot tell what is supplied. All of it exists: FuchsianOrbifolds §1.5 (descent, no freeness assumed), §3.5 (bounded invariant function extends across the cusp), §§4.1–4.3 (compact connected quotient and atlas for every cofinite group), §5.4 (extension to the compactification); the constancy is Mathlib's `MDifferentiable.exists_eq_const_of_compactSpace` in `Mathlib/Geometry/Manifold/Complex.lean`; cofiniteness of the image of a finite-index subgroup is Tau Ceti's `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex`. Name these. The sentence "If available geometric suppliers cover only a congruence subgroup, mark that restricted branch and retain the arbitrary finite-index obligation" (line 1539) can then go or be made definite: FuchsianOrbifolds §4.2 is stated for every cofinite Fuchsian group, so no restricted branch arises. If R01 is repaired by citing VectorValuedModularFunctions §3.1, its Needs line already carries these.

## C02 — Whalen's paper is cited in §4.6a but is not in the References

"Whalen arXiv:1406.0571v2 Theorem 1's automorphic-integral construction" (line 1550) is the only mention; "References and source qualification" has no entry. The locator is right (Theorem 1 there: for weight `w ≤ 0` the Rademacher sum is an automorphic integral whose shadow is the dual Poincaré series). Add the entry: Daniel Whalen, *Vector-valued Rademacher sums and automorphic integrals*, arXiv:1406.0571v2, Definition 3 and Theorem 1.

## N01 — Wording in §4.6a

"No new native headline or proof owner is introduced, and native implementation remains unproved" (line 1560) describes the state of the work rather than the mathematics; it can be dropped. "Physical frequency" here and "actual exponent" in §3.3 name the same number `n + λ_j`; one term, or a clause identifying them, would help. The table of proposed modules has no row for §4.6a.

## Previous findings

- none: the previous report, of `c15c476`, had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §4.6a: equal strict polar parts ⟹ `F−G` constant in `V^ρ` | trivial scalar ρ, `F=J+c`, `G=J`; finite-image ρ with no trivial summand; ρ(T) with repeated eigenvalue 1 | `F−G=c∈V^ρ=ℂ`; `V^ρ=0` so `F=G`; zero-frequency coefficient lies in `ker(ρ(T)−1) ⊇ V^ρ` | true; equals VVMF §§3.1–3.2 at Γ=SL₂(ℤ) (R01) |
| §4.6a converse: invariant constant has empty strict polar part | `v∈V^ρ`, frequencies `n+λ_j` | only frequency 0 occurs (`ρ(T)v=v`); no negative term | true |
| §4.6a: not the gauge band `n≤0` | trivial scalar, λ=−1: `P_λ(1)=0`; λ=0: `P_0(1)=1` | strict polar part of 1 is empty in both gauges | distinction stated correctly; agrees with §1.1 Check |
| §4.6a route: coordinates of `F−G` are `ker ρ`-invariant, bounded at every cusp | cusp `γ∞`: `(F−G)(γτ)=ρ(γ)(F−G)(τ)`, weight 0 | bounded as `Im τ→∞` since frequencies ≥ 0 and ρ(γ) fixed | extension by FuchsianOrbifolds §3.5; constant by Mathlib maximum principle |
| §4.6a: finite image ⟹ no logarithmic terms | ρ(T) of finite order N | diagonalisable, frequencies in `(1/N)ℤ` | consistent with the diagonal-T convention |
| §4.6a: automorphic integral with nonzero shadow is not a modular function | Whalen Definition 3, Theorem 1 | transformation law has a correction term given by the shadow; Theorem 1: shadow = dual Poincaré series | sentence true; locator right |
| Scope: "not duplicated or used here" | VVMF §3.2 against §4.6a | same statement at Γ=SL₂(ℤ), finite image | false at this head (R01) |

The rows for the untouched statements stand as in the previous review, of `c15c476`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.6a | FuchsianOrbifolds (no section; "finite-index elliptic/cusp descent") | §1.5 on main | yes: descent of invariant holomorphic functions, no freeness | section not named (C01) |
| §4.6a | FuchsianOrbifolds ("compactified quotient contracts") | §§4.1–4.3 on main | yes: compact, connected, atlas, for cofinite groups | section not named (C01) |
| §4.6a | FuchsianOrbifolds ("Laurent pole-removal criterion") | §3.5, §5.4 on main | yes: bounded invariant function extends holomorphically at the cusp | section not named (C01) |
| §4.6a | VectorValuedModularFunctions §§3.1–3.2 (not cited; owner of the statement) | on main | yes: unitary weight-zero constancy and polar-part uniqueness, any finite-index Γ | R01 |

- Source locators checked against the text: 2 (Whalen arXiv:1406.0571v2 Definition 3 and Theorem 1, `Whalen2014` lines 239–253).
- Library declarations opened at the pins: `MDifferentiable.exists_eq_const_of_compactSpace` (Mathlib/Geometry/Manifold/Complex.lean); `Subgroup.existsUnique_mdifferentiable_quotientMk` (Fuchsian/Descent.lean), `Subgroup.IsCofinite.compactSpace_compactifiedQuotient` (Fuchsian/DirichletDomain/Cofinite.lean), `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex` (Fuchsian/Covolume.lean).
- Cross-roadmap citations resolved: FuchsianOrbifolds §§1.5, 3.4–3.5, 4.1–4.3, 5.4 and VectorValuedModularFunctions §§1.3, 3.1–3.2, 4.1–4.2 read on main; VectorValuedModularFunctions §§3.1–3.2 also present at the head of its open revision. ModularCovariantDifferentialEquations §3.6 is still defined only at the head of its open revision, which the description names as merging first.
- Dependency check: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: eight `sorry` warnings, no error; the file is unchanged since the previous review.
- Automatic checks: one about wording flagged (set aside below); a bare `import Mathlib` noted, not raised. No file outside the folder changed.
- Seeded sample: the change touches none of its targets; they stand as previously read.
- The pull request's text against this head: its first paragraph describes §4.6a accurately; it will need the attribution of R01 once repaired.

Overlap check: read VectorValuedModularFunctions (main and its open revision), ModularCovariantDifferentialEquations and FuchsianOrbifolds; the weight-zero invariant-constant comparison of §4.6a is shared with VectorValuedModularFunctions §§3.1–3.2, whose owner is VectorValuedModularFunctions (on main); nothing else new is shared.

Source independence: changed passages only; 2 passages compared with 1 source (Whalen), none shared; largest share Gannon2013, 27 of 37 locators; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); §2.2a uses the free-module theorem of Candelori–Franc (2015), §1.2e the existence theorem of Knopp–Mason (2009). Gannon p. 23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the sources as read.

## Not verifiable

- Whalen, the proof of Theorem 1 and the convergence of the Rademacher sums: statement read, proof not checked.
- Candelori–Franc proofs, Röhrl, Bolibruch, Kimura, Levelt and Bantay–Gannon "in preparation": as in the previous review; the change does not touch what rests on them.
- The description's statement that the hosted build passed for this head: the linked run was not opened; the file was elaborated locally at this head without error.

Automatic checks set aside as false positives: the wording scanner flagged "finite integer catalogue" in §§4.2a, 4.4 and 4.6 as process residue; there the phrase means a finite list of integer candidates, a mathematical object.

## Source issues

- none

## For the human reviewers

- Merge order: §1.2e cites ModularCovariantDifferentialEquations §3.6, which main lacks; only that roadmap's open revision by the same author defines it (README lines 280, 314, 1574, 1601). The description names the revision as merging first.
- Scope: the open CertifiedModularFunctionComputation §§1.1–1.3 states the horocycle estimate that §2.1d here states in its no-retained-coefficient case; that roadmap consumes this one, so the citation would be added there.
- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so and plans the full proofs itself (§§2.1a–2.1c).
- Scope: Layer 4 and §§2.1d, 4.2a, 4.6a state no source theorem; they are derived in the README from the S-law, the native Sturm bound, quotient descent and linear algebra.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none read by this review; the README lists them as external proof obligations.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
