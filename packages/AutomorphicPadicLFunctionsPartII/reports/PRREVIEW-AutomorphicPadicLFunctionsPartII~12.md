# Review of AutomorphicPadicLFunctionsPartII (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review of the 90 lines changed since `a6f7a80`, together with the pull request's title and description. The change replaces eight of the roadmap's nine declared supplier gaps by citations of sections and library declarations that exist and state what is used, or by this roadmap's own targets (§§1.2, 3.1, 3.2, 4.3, 6.1, 8.4), and the description now sets this out correctly. No finding; one small correction and three format notes are carried over, none blocking; nothing is left for a human to decide.

## C01 — One supplier statement is still declared as a gap (inherited from `main`)

§5.9 (its hypothesis paragraph and *Needs:* line), the Layer 5 Dependencies and the PeriodsAndSpecialValues supplier contract still carry `gap:hecke-motive-periods`, so the rank-one Hecke motives with their realizations, norm pullback, restriction of scalars and finite-order and Tate-twist comparisons have no owner, and §5.9 stays conditional on them (the overview says so). The description gives the reason it stays (no roadmap on `main` has motives for absolute Hodge cycles). Not introduced here and not blocking; the repair, when a carrier exists, is the one applied to the other eight: state it in PeriodsAndSpecialValues as a new section at the end of Layer PS.0 and cite it.

## N01 — Repeated entries in two Dependencies lines

The Layer 5 Dependencies (line 874) list "GlobalNumberFields Layers 9–10" and then "GlobalNumberFields Layers 2, 7 and 9"; the Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` more than once.

## N02 — AlgebraicTopology is cited by its former Stage numbering

The citations "AlgebraicTopology Stage 5/6/8", including the sentences this change adds in §2.3 and in the supplier contract, resolve through that roadmap's table of former anchors; the present names are §5.4 (torus homology), §6.2 (cap products with local coefficients) and Layer 8.

## N03 — Two locator slips in §6.1 and §7.3

§7.3 (line 1057): equations (5.5.9)–(5.5.11) of KS-v4 are all on p. 72. §6.1 (line 884): "Propositions 5.4–5.6" takes in 5.5, which is a Lemma.

## Previous findings

The previous report had no finding (no R-numbered remark); its other remarks are accounted for here.

- Earlier C01 (description silent on §5.7 dropping ClassFieldTheory) — repaired: the description now has "§5.7 and the Layer 5 Dependencies no longer cite ClassFieldTheory, since the complex integrality theorem uses ray classes only."
- Earlier C02 (nine declared gaps) — partly repaired: eight are replaced by citations or by this roadmap's own targets; `gap:hecke-motive-periods` stands. Carried as C01.
- Earlier N01 — not repaired: both repetitions stand. Carried as N01.
- Earlier N02 — not repaired: Stage numbering stands (9 citations). Carried as N02.
- Earlier N03 — not repaired: both locators stand. Carried as N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Milnor sequence as the Tau Ceti contract states it (used by §1.2) | tower ℤ/pⁿ in degree 0, surjective shifts; tower ℤ with shift ·p (not surjective) | first: H⁰(lim)=ℤ_p=lim H⁰, lim¹=0; second: lim C=0 but lim¹=ℤ_p/ℤ≠0 | Exact with surjective shifts, fails without; hypothesis is in the contract sentence; none |
| §2.3 route: covering sends [BΓ′] to m[BΓ] | Γ=ℤ², Γ′=2ℤ⊕3ℤ; Γ′=⟨(2,0),(1,1)⟩ | ⋀²diag(2,3)=6=index; det((2,1),(0,1))=2=index; swapped basis gives −2, excluded by "oriented bases" | Agrees with AlgebraicTopology §5.4 (⋀ᵏA on H_k); none |
| §2.3 projection formula | degree-m cover of circles, c constant | p_*(p^*c∩[S¹])=c∩m[S¹]=m·c | Agrees with the README Check (integral scales by m); none |
| §2.2: H₀(BΓ;M)=M_Γ | Γ=ℤ, M=ℤ trivial; M=ℤ with −1 | coinvariants ℤ; ℤ/(1−(−1))=ℤ/2, equal to twisted H₀ of the circle | Agrees with `groupHomology.H0Iso` composed with the classifying-space comparison; none |
| §§6.4, 7.1 against PadicMeasuresIwasawaAlgebras §2.13 | δ₂ on ℤ_p; δ_(2,3) on ℤ_p² | ∂=(1+T)d/dT: ∂²(1+T)²|₀=4=2², plain derivative 2; ∂₁∂₂(1+T₁)²(1+T₂)³|₀=6 | §6.4's Checks and §2.13's Checks give the same values; none |
| §8.4 Check and PadicMeasuresIwasawaAlgebras §3.1 | p⁻¹Σ_g δ_g on C_p; δ=units of ℤ, Q=ℚ | character values 1, 0 but indicator of identity ↦ 1/p; 1/2·(−2)=−1∈ℤ, 1/4·(−2)=−1/2∉ℤ | Characterwise integrality does not bound; §8.4 owns the uniform congruence; none |
| §5.9 with PS.0.4/PS.1.3 | L=K=ℚ(i), χ(λ)=λ⁻⁴, α=4, β=0 | Σ′λ⁻⁴=ϖ⁴/15≈3.151 (ϖ≈2.622), L_f(χ,0)=ϖ⁴/60; ratio to Ω₀⁴ with Ω₀=ϖ: 1/60 | Algebraic, nonzero; exponent |β₀|=0; none |

The diff changes no theorem statement; the rows for the untouched statements stand as in the previous review, of `a6f7a80`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | SchemeAndStackFoundations §2.23 | yes | yes | derived functor of invariant sections and the spectral sequence H^p(Γ,H^q)⇒H^(p+q)_Γ |
| §1.2 | Tau Ceti `TauCeti.ComplexTower.limOneToHomology_injective`, `exact_limOneToHomology_homologyToLim`, `homologyToLim_surjective` | yes, `TauCeti/Algebra/Category/ModuleCat/Tower/Milnor/Basic.lean` | yes | hypothesis: shift surjective in every degree |
| §2.2 | AlgebraicTopology Stages 5, 6, 8 | yes (§5.4, §6.2, Layer 8, via the former-anchor table) | yes | caps with pairings of local systems, same laws |
| §2.2 | Tau Ceti `TauCeti.classifyingSpaceTwistedHomologyIsoGroupHomology`; Mathlib `groupHomology.H0Iso` | yes, both at the pins | yes | every group, every representation; H₀ ≅ coinvariants |
| §2.3 | AlgebraicTopology Stage 5 item 4, Stage 6 | yes | yes | integer-matrix form: ⋀ᵏA on H_k(Tⁿ;R) |
| §3.1 | SchemeAndStackFoundations §2.23 | yes | yes | ringed space with discrete group action |
| §3.2 | ComplexComparisonPartII C1.1, C5.4 | yes | yes | local Dolbeault resolution; bundle tests and currents; the mixed-bidegree resolution is §3.2's own |
| §5.9 | PeriodsAndSpecialValues PS.0.4, PS.1.3 | yes | yes | plus period with its two hypotheses; critical integers |
| §6.1 | AbelianSchemesAndArithmeticModuli A3.5 | yes (on `main` already) | yes | perfect e_n, natural, compatible for n dividing m |
| §§6.4, 7.1 | PadicMeasuresIwasawaAlgebras §§2.1–2.2, 2.13 | yes (§2.13 added by this pull request) | yes | O of ℂ_p, any rank, basis change, invariant derivatives |
| §8.4 | PadicMeasuresIwasawaAlgebras §3.1 | yes | yes | pseudomeasures for any δ:G→R; boundedness is §8.4's own |

- Seeded sample: of the fifteen targets, §§1.2, 2.2, 2.3 and 7.1 fall in changed passages; the change touches their routes, hypothesis sentences and *Needs:* lines, no locator.
- Library declarations opened at the pins: 5 (three in `Milnor/Basic.lean`, one in `ClassifyingSpace/LocalCoefficients.lean`, `groupHomology.H0Iso` in `LowDegree.lean`), plus `PadicInt.mahlerEquiv` used by §2.13.
- Cross-roadmap citations resolved: 11 rows above, all suppliers on `main`.
- Revision against the base: 96 lines, 0 headings removed or added, 9 layers before and after, no Lean declaration changed.
- Elaboration of `Suggested.lean`: only the two `sorry` warnings (lines 67 and 91); no `set_option`, no `lemma`; file unchanged since `a6f7a80`.
- Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed on this head.
- Pull request text: the title's count agrees with the description's own (56+8+4+5+2+3=78). The paragraph on this roadmap names each of the eight replaced declarations with the section or declaration that replaces it, says that `gap:hecke-motive-periods` stays, and says that §5.7 no longer cites ClassFieldTheory; each sentence agrees with this head. The quoted description is cut after about 22,000 characters; what follows was not read this round.

Overlap check: read NonordinaryCMSpecialValues, ModularIwasawaMainConjecturesPartII, BeilinsonFlach (scopes as in the previous review); the multivariate Amice transform is owned by PadicMeasuresIwasawaAlgebras §2.13, the Weil pairings by AbelianSchemesAndArithmeticModuli A3.5, the ray-tower unit kernel by ClassFieldTheory §13.2; nothing else shared. Two open revisions that renumber citations and divide layers tree-wide conflict textually in this README; the order was stated in the description as read by the previous review.

Source independence: changed passages only; the changed passages are proof-route sentences, *Needs:* lines and supplier contracts written in the roadmap's own terms and add no source locator, so 0 passages were set beside a source (KS-v4 is cited by locator, its text not held); largest share KS-v4 (56 of 66 locators by the earlier count). No layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for ordinary CM types (Theorem 5.27), which the source relates to Colmez–Schneps 1992. Rests on the README's references and KS-v4 as read.

## Not verifiable

- KS-v4 is cited by locator (waived text); the sampled locators of §§1.2, 2.2, 2.3 and 7.1 were not re-read, and the change alters none of them.
- The part of the description after the cut of the quotation.
- The counts of the description that concern the whole pull request (27 suppliers, 28 consumers) were not recounted in this folder's review.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is, as for f=O_L); affects the proof.

## For the human reviewers

- none
