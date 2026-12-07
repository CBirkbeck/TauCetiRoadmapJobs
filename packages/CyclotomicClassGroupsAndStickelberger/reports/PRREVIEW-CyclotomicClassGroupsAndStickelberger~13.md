# Review of CyclotomicClassGroupsAndStickelberger (pull request #4687 at 35b48f9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `0a7d567`. The one changed line, the §4.4 *Needs:* line for schematic closures and quotients, now also cites ModularCurves §0.10. That section exists at this head (it is added by the same pull request) and is where the fppf quotient by a closed finite locally free subgroup and its exact sequence now live; the dependency check is clean and nothing in the record is removed or renumbered. Accepted with one small correction and no format notes: the prose of the same paragraph and the ModularCurves supplier contract still point only to Layer 0C (or 0B–0C) for that quotient. Nothing is left for a human to decide.

## C01 — Two passages that send the reader to ModularCurves for the finite flat quotient still name only Layer 0C (or 0B–0C), not §0.10

An implementer who follows the prose goes to ModularCurves §0.3 and does not find the group structure on the quotient `𝒢/𝒴` or the exact sequence `0 → 𝒴 → 𝒢 → 𝒢/𝒴 → 0`. The supplier contract also leaves out a section that the changed *Needs:* line now consumes. In §4.4, the paragraph on schematic subgroup closure (line 812) says "Use ModularCurves Layer 0C for the finite flat fppf quotient". The contract "From ModularForms, ModularCurves and the lower algebra roadmaps" (line 1317) says that Layers 0B–0C supply "affine finite-flat quotients". At this head, ModularCurves §0.2 states that the quotient by a closed finite locally free subgroup belongs to §0.10. §0.3 keeps the quotients by finite groups, the torsors and the affine equivalence-relation quotient. That last quotient gives representability in this case, because a finite flat group over a Dedekind domain is affine. In FiniteFlatGroupsAndIntegralPadicHodgeTheory the same pull request makes the matching edits to its prose and its supplier list.

The fix is "Use ModularCurves Layers 0C and 0.10 for the finite flat fppf quotient" at line 812. At line 1317 it would read "its Layers 0B–0C and 0.10 supply finite locally free group schemes, Cartier duality, affine finite-flat quotients and the fppf quotient by a closed finite locally free subgroup".

## Verified sound

| Statement | Instances tried | Values computed (one side) | Values computed (other side) | Result / change |
|---|---|---|---|---|
| ModularCurves §0.10 (head), the quotient the changed line cites | `𝔾_m/μ_p` over `𝔽_p`; `(ℤ/p × μ_p)/graph(1↦ζ_p)` over `ℤ_p[ζ_p]` | `𝔽_p[t^{±1}]` free of rank p over `𝔽_p[t^{±p}]`, kernel `t^p=1` is `μ_p`; ranks p², p | quotient `≅ μ_p` via `(a,b) ↦ b·ζ_p^{−a}`, rank p = p²/p | Holds; affine case representable by §0.3 item 3 |
| §4.4 schematic closure of a generic subgroup is finite flat (Raynaud §2.1) | Y trivial; Y full; graph of `ℤ/p≅μ_p`; R a field | closure ranks 1, p², p; closure of graph = graph of the R-map `1↦ζ_p` | Raynaud: closure flat, finite if ambient finite, quotient finite over R | Holds; flatness via Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot` |
| §4.4 small-ramification uniqueness and full faithfulness (used by the changed line for scalar extension) | `ℤ_3`; `ℤ_p[ζ_p]`; p = 2; `ℚ_p(ζ_p)⁺` | e = 1 < 2; e = p−1: `ℤ/p`, `μ_p` generically isomorphic, special fibres étale vs connected | p = 2: e ≥ 1 = p−1, no instance; `e=(p−1)/2 < p−1` for p ≥ 3 | Holds; matches Raynaud 3.3.2 (2°, 3°), 3.3.3, 3.3.6 |
| §4.4 local splitting (consumer of the quotient) | p = 37, k = 32; p = 3 | `χ_p(I_L)` for `L=ℚ_37(ζ)⁺` is {±1}; `(−1)^31 = −1` | quotient line ramified, so not étale; p = 3: range `2≤k≤0` empty | Consistent with the paragraph and its Checks |
| `herbrand_ribet` (the headline §4.4 serves) | p = 5; p = 37 | p = 5: k = 2, `num(B_2)=num(1/6)=1`, 5 ∤ 1 | `h(ℚ(ζ_5)) = 1`, component zero; p = 37: `−31 ≡ 5 mod 36` | Both sides agree |
| C01 pointer "Layer 0C for the finite flat fppf quotient" | ModularCurves §§0.2, 0.3, 0.10 at head | §0.2: quotient by finite locally free subgroup is §0.10's | §0.3: group, torsor and affine equivalence-relation quotients only | Pointer incomplete → C01 |

- Source locators checked against the text: 4. These are Raynaud §2.1, pp.259–260 (raynaud lines 669–691), Proposition 3.3.2, p.267 (lines 944–955), Theorem 3.3.3 and Corollary 3.3.6, p.268 (lines 971–998), and Ribet §4, Proposition 4.3, p.161 (ribet lines 452–461). Each supports its statement as written. Raynaud works over a DVR. The README's Dedekind-domain form follows from torsion-free flatness, which it cites.
- Seeded sample: §4.4 checked, since it contains the change. The other 14 targets lie in untouched, unaffected text and fall outside a review of the change.
- Library declarations opened at the pins: Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot` (`Mathlib/RingTheory/Flat/TorsionFree.lean`). Tau Ceti `CommHopfAlgCat.fppfQuotientSheaf` and `fppfQuotientProjection` (`TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Basic.lean`), `isLocallySurjective_fppfQuotientProjection` (`…/Projection.lean`), `isLimitFppfQuotientKernel` (`…/Exact.lean`) and `isPullback_fppfQuotientTorsor` (`…/Torsor.lean`). Also `isKernelPair_affineCoequalizerπ` and `isColimitFppfYonedaAffineCoequalizerCofork` (`TauCeti/AlgebraicGeometry/Quotient/EquivalenceRelation.lean`).
- Cross-roadmap citations resolved: 5. These are ModularCurves §0.10 at this head, and Layers 0B, 0C and 7E PD-2 through its table of former labels (0B → 0.2, 0C → 0.3, 7E → 7.1 PD-1 to PD-3). The parallel §0.10 citations in FiniteFlatGroupsAndIntegralPadicHodgeTheory and LubinTateFormalModulesAndQuasiCanonicalLifts in the same pull request were also read.
- Record kept: 9 layers at the merge base, none removed, retitled or added; 0 headings removed; 0 Lean declarations changed.
- Dependency check: `depcheck: 50 roadmaps, 222 edges, 0 problem(s)`. There are no UPWARD or CYCLE lines. ModularCurves is on main, and §0.10 arrives in the same pull request.
- Automatic checks: all passed. Elaboration of `Suggested.lean` with `lake env lean` exits 0 with 21 `declaration uses sorry` warnings and nothing else. `Suggested.lean` is unchanged since the merge base, so the signatures were not compared again.
- Downstream use: the clause of `herbrand_ribet`'s converse that V̄ splits at p, 4 clauses. Local splitting → §4.4. Closure flatness → §4.4 with Mathlib `IsDedekindDomain.flat_iff_torsion_eq_bot`. Finite flat quotient → ModularCurves §0.10 (head), with representability from §0.3 item 3 (`Scheme.Hom.affineCoequalizerπ`). Model uniqueness → §4.4 (Raynaud 3.3.3).

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory and EulerSystemsCyclotomicMainConjecture (scope and ownership). None of them owns the finite flat fppf quotient or schematic closure that the change touches. The quotient's owner is ModularCurves §0.10. No open pull request drops an id this README cites. The nine other open pull requests that change this roadmap all merge cleanly with this head.

Source independence: changed passages only. The changed line names roadmap sections and contains no source wording. The affected §4.4 closure-and-quotient paragraph was compared with Raynaud §2.1, pp.259–260. The argument is the same (contract the ideal; torsion-free, hence flat), but no run of more than five words is shared, and the source is in French. The largest share of locators is sharifi, about 47 of roughly 106. No layer is added, removed or reordered, so the contents were not compared.

Research link: the headline Herbrand–Ribet converse is Ribet 1976 (Inventiones 34). Its local splitting at p, the §4.4 text touched here, rests on Raynaud 1974 and Tate 1967. The inverse-character vanishing of Layer 8 is the obstruction in Mazur 1977 that EisensteinIdealAndRationalTorsion consumes. This rests on the README's summary and references and on ribet §4, read here.

## Not verifiable

- Tate, "p-Divisible Groups", §1.4, pp.159–160, cited in the affected §4.4 paragraph for the finite connected–étale comparison. It is settled as uncertified (a paywalled Springer chapter), and no text is in the sources cache.

## Source issues

- none

## For the human reviewers

- none
