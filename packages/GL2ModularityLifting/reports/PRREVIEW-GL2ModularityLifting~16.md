# Review of GL2ModularityLifting (pull request #5277 at 17a0a45)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 3 lines changed since `e802326`, all in §5.20. The one finding of the previous review is repaired: the unramified character at a place of Σ above p is now fixed by the eigenvalue of a uniformiser of `D_v`, the localised modules are split into the two eigenspaces of that operator, and the case in which the residual representation does not separate them is stated and carried by a new Check; I recomputed each step. There are no small corrections and no format notes, and nothing is left for a human to decide beyond the two deferred findings already on record.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: §5.20 "determines `γ(Frob_v)` by the eigenvalue of the eigenform under right translation by a uniformiser `Π_v` of `D_v`"; the modules split into two eigenspaces, each over the ring of §5.22 "with `μ=γ_v`".
- C01 — repaired: the description's "Notes for review" now has a bullet "GL2ModularityLifting §§5.19–5.22", which states the five-adic hypothesis of §5.19 and what §§5.20–5.22 give.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.20: residual representation fixes γ unless `ρ̄_v` split and ω unramified of order two | roots γ, γη (η unramified quadratic); `ρ̄_v` nonsplit; ω=1; ω ramified; ω=η | `γ̄η` a quotient character forces `γ̄η∈{γ̄ω,γ̄}`, so η=ω; nonsplit: one quotient; ω=η split: both | true in both directions | none |
| §5.20: right translation by `Π_v` preserves level, commutes | `U_v=(𝒪_D)_v^×`, levels U and `U_{Q_n}` | `Π_v⁻¹U_vΠ_v=U_v` (normal in `D_v^×`); other places and `Δ_{Q_n}` commute with v | well defined | none |
| §5.20: square of the operator is a unit scalar | `Π_v²=ϖ_v u`, `u∈U_v`, σ trivial at v | `f(gΠ_v²)=f(gϖ_v)`, centre through ψ: scalar `ψ(ϖ_v)^{±1}`, a unit | true | none |
| §5.20: eigenspace decomposition, freeness, coinvariants | `T²=c`, c unit, p odd, `√c∈𝒪` after enlarging E | idempotents `(1±T/√c)/2`; summand of free over local `𝒪[Δ_{Q_n}]` is free; coinvariants commute with sums | true; fails at p=2, excluded | none |
| §5.20: γ constant on an eigenspace | eigenvalue `λ=±√c` | `γ(Frob_v)=λ`, `γ²(Frob_v)=c=ψ`; supplier §R18.3.32: "`γ_v(Frob_v)` equals the eigenvalue `λ_v` of `R_Π`" | agrees with the supplier's normalisation | none |
| §5.20 third Check | `F=ℚ(√3)`, p=3 | `√−3/√3=√−1`; `ℚ₃(√3)` totally ramified, residue field `𝔽₃` lacks `√−1`: unramified quadratic; reductions γ̄, `γ̄ω`; `det=γ̄²ω=ψ̄ω` | true; it is the third bullet | none |
| §5.19 route (cites §5.20, unchanged) | places of nonzero monodromy, `ρ̄` trivial there | split with ω trivial: not the exceptional case; `γ̄_v=1`, one eigenspace | still supported | none |
| §5.22 (sampled; cited by the changed text, unchanged) | kw2 lines 1429–1463, 1239 | §3.2.6 on printed p. 30: `|N|^{2+[F:ℚ_p]}`, torsor of rank `2+[F:ℚ_p]`, dimension `3+[F:ℚ_p]`; (*) on p. 26 | locators right; `μ=γ_v` has `μ²ε=ψε` | none |

The rows for the untouched statements stand as in the previous review, of `e802326`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.20 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.32 | yes | yes: §R18.3.32 gives `γ_v(Frob_v)` as the eigenvalue of right translation by Π with `ν_D(Π)=1`; its sign hypothesis above p is no longer relied on | none |
| §5.20 | AutomorphicGaloisRepresentations §4.6 | yes | yes: "No parallel-weight, unramified-base or finite discrete-series assumption is imposed" | none |
| §5.20 | GL2ModularityLifting §§5.6, 5.22 | yes | yes: `R^{st}_μ` for any finite `K/ℚ_p` and any μ with finite image on inertia; applied per eigenspace | none |
| §5.20 | GlobalGaloisDeformations §§5.1–5.2, 5.6 | yes | yes, as in the previous review (untouched use) | none |
| §5.20 | ArithmeticGaloisDuality R02.2; ArithmeticGaloisRepresentations Layer 4; DeformationAndDerivedPatchingAlgebra §§5.2–5.8 | yes | yes, as in the previous review (untouched use) | none |

- Source locators read at the text: 2 in 1 source (KW II §3.2.6, p. 30, and (*) in the proof of Lemma 3.7, p. 26), for the sampled §5.22.
- Seeded sample: of the fifteen targets only §5.22 is cited by the changed passage; it was checked as above. The other fourteen lie outside the change.
- Cross-roadmap citations resolved at this head: the 10 section references of §5.20's needs line in 7 roadmaps, and §R18.3.32 read in full.
- Library declarations: none is named by the changed text.
- Dependency check: `depcheck: 36 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The worker's automatic checks all pass on this head. `lake env lean` on `Suggested.lean`: one `sorry` warning (line 46) and nothing else; the file is unchanged and the change adds no headline.
- Record: no heading is added or removed since `e802326`; 13 layers at the merge base and at the head. No file outside the folder changed since `e802326`.
- Pull request text: the title, the table row (§§5.19–5.22) and the "Notes for review" bullet on these sections agree with this head; the description does not describe §5.20's treatment of `γ_v`, so the change makes no sentence of it wrong.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII as in the previous review; nothing shared with the changed passage. HilbertModularVarietiesAndShimuraCurves §R18.3.32 owns the common character for p unramified; §5.20 cites it for the normalisation and states the ramified case, saying how it differs. The other open pull requests that change this roadmap do not conflict in this folder.

Source independence: changed passages only: 2 passages compared with 2 sources (the new sentences of §5.20 with Kisin's Fontaine–Mazur paper (2.2.10), as read in the previous review, and with KW II §3.2.6); none shared. No layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §5.20) is an author DVI file that the sources service cannot read; the changed sentences do not rest on it.
- Whether both eigenspaces are nonzero in an actual localisation in the case of the third Check was not computed on an example; the Check claims only that the residual representation does not separate them, which was verified.

## Source issues

- none

## For the human reviewers

- none
