# Review of ModularForms (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `8679e99`. The previous review had no finding; this head repairs its three small corrections and one of its two format notes (a locator in §7.2 and an ownership clause in §10E, a supplier-contract subsection for ComplexKahlerGeometry, the removal of the nonexistent EllipticPeriods, §9.1's formulas in Unicode), and the repairs were recomputed and introduce no false statement. Accepted, with two small corrections (one about untouched text in another roadmap), one format note carried over and one question carried over, none blocking; nothing is left for the human reviewers to decide.

## C01 — The new contract credits ComplexKahlerGeometry §4.1 with tensor products, duals and the canonical bundle, which that section takes from ComplexManifolds

In the new subsection "From TauCetiRoadmap.ComplexKahlerGeometry" (line 1819) the README says that Section 4.1 "supplies holomorphic vector bundles of a fixed finite rank, their tensor products, duals and canonical bundle". ComplexKahlerGeometry §4.1 on `main` opens by consuming exactly these from ComplexManifolds Milestone 7 (the holomorphic-transition mixin, cocycle gluing, the tensor, dual and exterior operations and the canonical bundle); what §4.1 itself builds is the `Hom(E,F) ≃ E*⊗F` comparison, the structure sheaf, the sheaf of holomorphic sections and the section/reconstruction equivalence. A reader looking in §4.1 for the construction of `E⊗𝒪(nD)` or `K_C` finds a citation, not a target, and ModularForms names ComplexManifolds nowhere.

The smallest change is one clause: "Section 4.1 supplies, on the bundle operations and canonical bundle of ComplexManifolds Milestone 7 that it consumes, holomorphic vector bundles of a fixed finite rank and their sheaves of holomorphic sections". The other three sentences of the subsection agree with §§4.4, 2.5 and 5.10 as they stand on `main`.

## C02 — Untouched text, in another roadmap: the lattice–modular comparison of §10D now has no named consumer, while EllipticCurvePeriodsAndModularParametrizations §1.1 proves the same identities itself

The change rightly drops EllipticPeriods, which is no roadmap. The comparison `g₂ = (4π⁴/3)E₄`, `g₃ = (8π⁶/27)E₆` that the dropped clause concerned is, however, also stated and proved by EllipticCurvePeriodsAndModularParametrizations §1.1 on `main` (in the form `g₂ = ω₁⁻⁴(4π⁴/3)E₄`, `g₃ = ω₁⁻⁶(8π⁶/27)E₆`, with a Milne locator), whose *Needs:* line cites only ModularCurvesPartII §§1.1–1.4 for it. So the statement has two owners. Nothing in this folder is wrong; in a separate pull request, §1.1 of that roadmap would cite ModularForms §10D for the comparison, and Downstream consumers here would then name it.

## N01 — Layer 7's title and the Dependencies paragraphs of Layers 7 and 10 describe only the earlier units

Not repaired (the text is unchanged). Layer 7 is titled "sharp L-series convergence", and its Examples and Dependencies (lines 623–630) speak only of §7.1; Layer 10's Dependencies (lines 1430–1438) mention neither §10E nor ComplexKahlerGeometry. A sentence for each new unit in its layer's Dependencies would do. If Layer 7 is retitled, it keeps its old anchor.

## Questions for the author

- §10E forms `E⊗𝒪(nD)` with `𝒪(nD)` "built on each component as in §10B". §10B builds the divisor sheaf over its own holomorphic structure sheaf; ComplexKahlerGeometry §4.1 rebuilds a bundle only from a locally free module over its structure sheaf R. Is §10B's structure sheaf meant to be that R, so that §4.1's reconstruction turns `𝒪(nD)` into a bundle, or is a comparison needed that no unit states? The new contract names §4.1's section sheaves but not this identification. What stopped me: §10B does not say which carrier its line bundles live on, and I did not trace FuchsianOrbifolds Layers 4–5 for it.

## Previous findings

- The previous report (of `8679e99`) had no finding R01, R02, …: it accepted with small corrections C01–C03, format notes N01–N02 and one question. Their state at this head:
- C01 (no locator in §7.2 and §10E) — repaired: §7.2, line 595, "1−aₚ(f)X when p∣N (Diamond–Shurman §5.9)"; §10E, line 1402, "In this roadmap's own proof, Serre duality …".
- C02 (no contract for ComplexKahlerGeometry) — repaired: line 1815, "### From TauCetiRoadmap.ComplexKahlerGeometry", naming §§4.1, 4.4, 2.5 and 5.10; one clause of it is C01 above.
- C03 (EllipticPeriods) — repaired: the name no longer occurs; lines 1516 and 1618–1627 name ModularCurvesPartII alone ("so it takes … from §10D, and nothing of it is cited here").
- N01 (Layer 7 title, Dependencies of Layers 7 and 10) — not repaired: written again above.
- N02 (TeX in §9.1) — repaired: lines 885–912 read "f^ρ(z)=conj(f(−z̄))", "qₕ=exp(2πiz/h)", "0≤n≤⌊max(0,kd)/12⌋"; no dollar delimiter remains in the README.

## Verified sound

| Statement | Instances tried | Values computed (statement / other side) | Result | Change |
|---|---|---|---|---|
| §7.2 removed Euler factor, clause now cited to Diamond–Shurman §5.9 | level 11 weight 2, p=11; Δ, p=2; level 27, p=3 | `a₁₁=1`, `χ(11)=0`: `P=1−X`, factor at s=1 is 10/11; good-prime form gives 1−1/11+11/121=1. Δ: `1+24X+2048X²`. Level 27: `P₃=1` | holds; agrees with the unit's Checks | none |
| §9.1 real Fourier expansions, after the rewrite in Unicode | `E₄`, `iE₄` (k=4, d=1); `iΔ` (k=12, d=1) | bound ⌊4/12⌋=0: constant terms 1 and i. ⌊12/12⌋=1: `a₀=0`, `a₁=i`; `(iΔ)^ρ=−iΔ≠iΔ` | holds; formulas equal the TeX they replace, symbol by symbol | none |
| §10E, Serre-duality step ("this roadmap's own proof") and the contract's `H^q(M;E)*≃H^(n−q)(M;E*⊗K_M)` | ℙ¹, D=P, E=𝒪(−3)⊕𝒪, n=1, 2; empty C | n=1: `h¹(𝒪(−2)⊕𝒪(1))=1`, `h⁰(𝒪⊕𝒪(−3))=1`. n=2: 0=0. Empty base: all groups 0, n₀=0 | holds; 5.10 covers rank zero and empty M | none |
| Contract for ComplexKahlerGeometry, clause by clause | §4.1, §4.4, §2.5, §5.10 on `main` | 4.4: varying rank, rank zero, empty base, ∂̄ on bundle-valued forms: present. 2.5: `H^q(M;𝒪(Ω^p⊗E))≃H^(p,q)(M;E)`: present. 4.1: operations consumed, not built | three clauses hold; one imprecise | C01 |
| `eichlerSelbergTrace` (its carrier is now written `TauCeti.cuspFormCharSpace`; the file equals `main`'s) | k=12, n=1 | t=0: −1·H(4)=−1/2; t=±1: 2·(−1)·(1/3); t=±2: 2·11·(−1/12). Sum −3; −½·(−3)−½·1=1 / dim S₁₂=1 | holds | none |

The rows for the untouched statements stand as in the previous review, of `8679e99`.

- Change since `8679e99`: 36 insertions, 27 deletions; `Suggested.lean` differs from the earlier head in one qualified name and is identical to `main`'s file. Against `main` the folder shows 105 insertions and 23 deletions in the README only; no layer, item, heading or anchor is removed or retitled; three headings are added (§7.2, §10E, the ComplexKahlerGeometry contract).
- Sample: of the seeded targets, §7.2 and §9.1 fall in the changed passages. §7.2's new locator is to an uncertified text (below); §9.1's locators (Rankin, Booker, Sturm, Stein–Shakarchi) are unchanged by the rewrite of its notation. Source locators checked against a text: 0.
- Library declarations opened: 1 (`cuspFormCharSpace`, `NumberTheory/ModularForms/DiamondOperators.lean` of the pinned Tau Ceti, in namespace `TauCeti`).
- Cross-roadmap citations resolved (6): ComplexKahlerGeometry §§2.5, 4.1, 4.4, 5.10 on `main`; ComplexManifolds Milestone 7 (for C01); EllipticCurvePeriodsAndModularParametrizations §1.1 (for C02). No README on `main` other than this roadmap's names EllipticPeriods.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` gives 11 `sorry` warnings and nothing else. Automatic checks: all passed.
- Pull request's text: for this folder it names §7.2, §10E, the new contract and supplier, the removal of EllipticPeriods and the Unicode rewrite of §9.1, which is what the head has; every file the pull request changes lies in a roadmap folder it owns.
- Overlap check: read HalfIntegralWeightModularForms, EisensteinIdealAndRationalTorsion, MaassForms; nothing shared with the change. The lattice–modular comparison of §10D is shared with EllipticCurvePeriodsAndModularParametrizations §1.1; owner ModularForms §10D (C02). The other open pull requests listed as conflicting with this one conflict in other folders, not in this one.

Source independence: 4 changed passages compared (changed passages only) with 0 sources: the one source they cite, Diamond–Shurman, could not be read, and the contract subsection was compared with ComplexKahlerGeometry's own sections, none shared; no layer was added, removed or reordered, so the contents were not compared.

Research link: per the README's References and Downstream consumers, the roadmap is the classical theory beneath Deligne–Serre 1974 (weight-one forms, §8.1), Atkin–Li 1978 (twists of newforms) and Popa–Zagier 2017 (the trace formula, §11.1). §7.2 supplies CMRankZeroConverse's central L-values.

## Not verifiable

- Diamond–Shurman §5.9 for the Euler factor at `p∣N` (§7.2, line 595): the book has no legal open copy and is recorded as cited by locator alone; the formula was checked by computation instead (first row of the table).

## Source issues

- none

## For the human reviewers

- none
