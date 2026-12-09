# Review of ModularForms (pull request #4811 at 2defaf5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 73 changed lines since `7d85c93`. The folder is unchanged since the previous review, so its three small corrections and two format notes stand as they were; the two new units, §7.2 (conjugation and one removed Euler factor on the continued L-function of a newform) and §10E (vanishing of high twists of vector bundles on compact Riemann surfaces), and the new consumer line were recomputed statement by statement and Check by Check, and every Tau Ceti, Mathlib and ComplexKahlerGeometry input they name was reopened at the pins and on `main`. They are correct as written, nothing of the README on `main` is removed, and `Suggested.lean` is unchanged and elaborates. Accepted, with three small corrections (one about untouched text), two format notes (one about untouched text) and one question, none blocking; nothing is left for the human reviewers to decide.

## C01 — The two new units give no source locator for their statements

Not repaired since the previous review (the text is unchanged). §7.2 (lines 585–621) and §10E (lines 1389–1421) each state a standard theorem with its proof written out, but neither cites a source, unlike the other units of this README. A reader who wants to check the bad-prime form of the Euler factor or the vanishing theorem against the literature has nowhere to look. Nothing is unsupported: both statements hold (rows below), and every input of both proofs is named in its *Needs:* line. The pull request's description says that units without a source line derive their statement from the sections their *Needs:* line names; the README itself does not say so.

The smallest change would be one locator to a standard text in each unit (for §7.2, Diamond–Shurman §5.9, already cited by §7.1 for the L-series), or one clause in each saying that the argument given is this roadmap's own.

## C02 — The supplier contracts do not list ComplexKahlerGeometry, the one roadmap supplier the change adds

Not repaired since the previous review. The *Needs:* line of §10E (lines 1419–1421) adds ComplexKahlerGeometry §§2.5, 4.1, 4.4 and 5.10. But `## Exact supplier contracts` (from line 1633) has subsections only for AlgebraicCurves, FuchsianOrbifolds, ModularCurves and PolynomialGaloisGroups, and Scope and ownership does not name it either. A reader who takes the contracts as the list of suppliers misses it. I opened those four sections on `main`: they say what §10E uses.

Add a `### From TauCetiRoadmap.ComplexKahlerGeometry` subsection naming what is assumed:
- holomorphic vector bundles of locally constant finite rank, with tensor products and duals (4.1, 4.4);
- the bundle-valued Dolbeault comparison (2.5);
- finite-dimensionality and Serre duality on a compact base, with varying rank, several components and the empty base allowed (5.10).

## C03 — Untouched text: Downstream consumers and Scope and ownership name a roadmap EllipticPeriods that does not exist

Lines 1517, 1619 and 1626 of the README say that EllipticPeriods §2.4 consumes the lattice–modular comparison `g₂ = (4π⁴/3)E₄` of §10D. No roadmap of that name is on `main` or in an open pull request. In a separate pull request, name the roadmap that takes the comparison, or drop the clause.

## N01 — Layer 7's title and the Dependencies paragraphs of Layers 7 and 10 describe only the earlier units

Layer 7 is titled "sharp L-series convergence", and its Examples and Dependencies (lines 623–630) speak only of §7.1. Layer 10's Dependencies (lines 1430–1438) mention neither §10E nor ComplexKahlerGeometry. A sentence for each new unit in its layer's Dependencies would do. If Layer 7 is retitled, it keeps its old anchor.

## N02 — Untouched text: the subsection "Real Fourier expansions and self-duality of modular forms" of §9.1 is written in TeX

Lines 885–912 use dollar delimiters and macros (`\mathrm{GL}_2(\mathbb R)`, `f^\rho`) where the rest of the README uses Unicode, so the formulas do not render. These could be rewritten in Unicode in a separate pull request.

## Questions for the author

- §10E forms `E⊗𝒪(nD)` with `𝒪(nD)` "built on each component as in §10B". §10B builds the divisor sheaf over its own holomorphic structure sheaf. ComplexKahlerGeometry 4.1 forms tensor products of its native bundles, and rebuilds a bundle only from a locally free module over its structure sheaf R. Is §10B's structure sheaf meant to be that R, so that 4.1's reconstruction turns `𝒪(nD)` into a bundle? Or is a comparison needed that no unit states? What stopped me: §10B does not say which carrier its line bundles live on, and I did not trace FuchsianOrbifolds Layers 4–5 for it.

## Verified sound

| Statement | Instances tried | Values computed (statement / other side) | Result | Change |
|---|---|---|---|---|
| §7.2 `L(f̄,s)=conj L(f,conj s)` | n=2 term, general s | LHS `conj(a₂)2^(−s)`; RHS `conj(a₂·2^(−conj s))=conj(a₂)2^(−s)`; naive `conj L(f,s)` gives `conj(a₂)2^(−conj s)` | holds; Check 4 true | none |
| §7.2 real s, central point | Δ, k=12, s=6 | f̄=Δ (`conj_eq_self_of_χ_eq_one`), so `L(Δ,6)=conj L(Δ,6)` is real | holds | none |
| §7.2 good-prime factor | Δ, p=2 | `P₂=1−(−24)X+2¹¹X²=1+24X+2048X²`; inverse `1−24X−1472X²+…`, τ(2),τ(4)=−24,−1472 | holds; Check 1 true | none |
| §7.2 bad prime p‖N | level 11, p=11, s=1 | `P₁₁(1/11)=10/11`; wrong `1−X+11X²` at 1/11 gives `1−1/11+11/121=1` | Check 2 true | none |
| §7.2 p²∣N, trivial χ | level 27, p=3 | a₃=0, `P₃=1`, `L^(3)=L` | Check 3 true | none |
| §7.2 half-plane Re s>k/2+1 | Hecke bound `aₙ≪n^(k/2)` | `Σn^(k/2−σ)` converges iff σ>k/2+1; Mathlib `CuspForm.hasSum_L` and Tau Ceti `L_eulerProduct_tprod` carry `k/2+1<s.re` | holds | none |
| §7.2 bad-prime recurrence | p∣N, so χ(p)=0 | `Σ aₚʳXʳ=(1−aₚX)⁻¹=P_p(X)⁻¹` since χ(p)=0 | holds | none |
| §7.2 continuation and nonvanishing | s₀ arbitrary | `L^(p)(s₀)=P_p(p^(−s₀))·L(f,s₀)`; a nonzero product forces `L(f,s₀)≠0` | holds | none |
| §10E vanishing, ℙ¹ | E=𝒪(−3)⊕𝒪, D=P | `h¹(E(nD))=max(0,2−n)+max(0,−n−1)`: n=0→2, n=1→1, n=2→0 | Check 1 true, n₀=2 | none |
| §10E line-bundle aside | L=𝒪(−3) on ℙ¹, g=0 | `−3+n>−2 ⇔ n≥2`, matching `h¹(𝒪(n−3))=0 ⇔ n≥2` | agrees | none |
| §10E Serre-duality step | ℙ¹ example, n=1 | `h⁰(E*⊗K(−D))=h⁰(𝒪⊕𝒪(−3))=1=h¹(E(D))` | agrees | none |
| §10E D meets every component | X₁⊔X₂ genus one, D=P on X₁ | `h¹(𝒪(nD))≥h¹(X₂,𝒪)=1` for all n | hypothesis needed; Check 2 true | none |
| §10E D=0; genus one with D=P | E=𝒪 | D=0: h¹=g≥1 for all n; D=P: h¹(𝒪)=1, h¹(𝒪(P))=0 | Check 3 true; n₀=1 | none |
| §10E degenerate | empty C; rank 0 | every group 0, n₀=0 | Check 4 true | none |
| Consumer line 1529 | CMRankZeroConverse, QSeriesPartitionsAndMockModularForms at this head | CMRankZeroConverse lines 250, 300, 334 cite §7.2; QSeries line 1293 cites §10E | true | none |
| C02 supplier contracts | `### From` subsections | four roadmap subsections; none for ComplexKahlerGeometry (the name occurs only at line 1419) | bookkeeping gap | add subsection |
| C03 EllipticPeriods | main, open heads | no roadmap of that name | broken pointer | separate pull request |

- Previous review: C01, C02, N01 not repaired (text unchanged); C03 and N02 lie in untouched text. No finding was open.
- Record: 73 insertions, 0 deletions; no layer, item, heading or anchor removed or retitled; ids 7.2 and 10E are new, and no other open pull request that cites or defines them was found.
- Sample: no seeded target falls in the changed or affected text (§7.1 is untouched, and §7.2 does not alter it); the change carries no source locator and the README flags none as unverified.
- Library declarations opened at the pins (7): Mathlib `ModularForm.L`, `CuspForm.differentiable_L`, `CuspForm.hasSum_L` (`Mathlib/NumberTheory/ModularForms/LFunction.lean`); Tau Ceti `HeckeRing.GL2.Newform.conj`, `qExpansion_conj`, `conj_eq_self_of_χ_eq_one` (`NumberTheory/ModularForms/Newforms/Conjugate.lean`), `L_eulerProduct_tprod` (`NumberTheory/ModularForms/LFunction/EulerProduct.lean`). Neither library states the §7.2 identities (the L-function files were searched).
- Cross-roadmap citations resolved (6): ComplexKahlerGeometry §§2.5, 4.1, 4.4, 5.10 on `main` (bundle-valued Dolbeault comparison; bundles, tensor and dual; componentwise varying rank; Serre duality with varying rank, rank zero and empty base); CMRankZeroConverse and QSeriesPartitionsAndMockModularForms at this head. ComplexKahlerGeometry does not cite this roadmap.
- Dependency check: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged and gives 11 `sorry` warnings and nothing else. The pull request's text agrees with the head for this folder (§7.2, §10E, the new dependency on ComplexKahlerGeometry).
- Overlap check: read HalfIntegralWeightModularForms, MaassForms, SiegelModularForms; nothing shared with the change.

Source independence: 3 changed passages compared (changed passages only) with 0 sources, since none of them cites a source; no layer was added, removed or reordered, so the contents were not compared.

Research link: per the README's References and Downstream consumers, the roadmap is the classical theory beneath Deligne–Serre 1974 (weight-one forms, §8.1), Atkin–Li 1978 (twists of newforms) and Popa–Zagier 2017 (the trace formula, §11.1). §7.2 supplies CMRankZeroConverse's central L-values.

## Not verifiable

- none: the change cites no source, and every library declaration and roadmap section it names was opened.

## Source issues

- none

## For the human reviewers

- none
