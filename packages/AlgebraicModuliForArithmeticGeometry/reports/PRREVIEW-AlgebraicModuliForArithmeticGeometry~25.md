# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at ccdc014)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 69 changed lines since `cc01c42`. The change is the supplier addition §7.10.3 (a rational point of a quasi-separated algebraic stack over a field lifts to a rational point of a smooth affine chart) and the new §7.10.4 (quasi-separated algebraic spaces are decent; étale neighbourhoods with the same residue field), with four list lines; both statements, the route of §7.10.3, all four Checks, the six Stacks locators, the Kisin–Zhou locator, every SchemeAndStackFoundations section cited and the consumer's use were checked, and the previous review's finding is repaired. Accepted with no finding; one small correction (where §7.10.4 is placed) and one format note on untouched text, neither blocking, and nothing is left for a human to decide.

## C01 — §7.10.4 says it belongs in SchemeAndStackFoundations Layer 1, and another roadmap on `main` asks that layer for the same definition

§7.10.4 defines decent algebraic spaces and their residue fields at the end of Layer 7 of a moduli roadmap and closes with "This belongs with the points of algebraic spaces of SchemeAndStackFoundations §1.7 (Layer 1), which does not state it" (lines 9502–9503). SchemeAndStackFoundations is an active roadmap on `main`, and StackPointsAndResidualGerbes on `main` (later in the merge order than this roadmap) already asks its §1.7 for the definition of decency, for "quasi-separated implies decent" and for Stacks Lemma 11.1 (its README, lines 2129–2132, and the *Needs:* of its §§5.1–5.3). A reader looking for decent spaces will look there, and whoever answers that request in SchemeAndStackFoundations will state the definition a second time.

Nothing stated is wrong, and §7.10.3 is fully supplied as the text stands. Two ways to settle the ownership: move the unit to the end of SchemeAndStackFoundations Layer 1 in this pull request, with the next free id there, and cite it from §7.10.3 and the Layer 7 Dependencies; or keep it here and drop the closing sentence, so that this roadmap plainly owns the statement and StackPointsAndResidualGerbes can cite §7.10.4 for that part of its request.

## N01 — Untouched text: README.md, §7.6a, line 9333: `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## Previous review

- R01 (the route of §7.10.3 ended with an unowned theorem on decent spaces; the separable-point step cited nothing) — repaired. §7.10.4 now states the theorem with its Stacks locators, and the route reads "the quasi-sections of SchemeAndStackFoundations §0.8, applied to an étale chart of it by a scheme" and "§7.10.4 gives an affine scheme `Y` étale over `W` with a `k`-point `y` over `w`"; the *Needs:* line names §7.10.4 and §0.8. The repair states the theorem here, not in SchemeAndStackFoundations as suggested: see C01.
- C01 (*Needs:* named §7.8 and not the descent theorem) — repaired: "*Needs:* §7.10.4; SchemeAndStackFoundations §0.8 (`quasi_sections`), §1.2 (`spaceFppfDescent`), …"; §7.8 is gone.
- C02 (a Check that tested nothing) — repaired: the second Check now computes the two Galois actions on `P×P` (0 and 2 fixed pairs).
- C03 (unused "locally of finite type") — repaired: the statement reads "`𝒳` a quasi-separated algebraic stack over `k`".
- C04 (description silent on the addition) — repaired: the table of new units has the row "AlgebraicModuliForArithmeticGeometry | §7.10.3, §7.10.4" and the ShimuraVarietiesPartII paragraph describes both sections as they stand.
- N01 (line 9333) — not repaired; untouched and unaffected, carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3, main statement | `𝒳=B(ℤ/2)/F_q`, `x` = torsor `P=Spec F_{q²}`, `V=Spec F_q` | Fibre `P`: 0 `F_q`-points, 2 `F_{q²}`-points; `Γ=ℤ/2`; `P×P`: 4 points, 0 fixed untwisted, 2 fixed twisted | Holds; none |
| §7.10.3, fixed tuple | tuple `a_γ=γu`, action `(σa)_γ=σ·a_{σ⁻¹γ}` | `σ·a_{σ⁻¹γ}=σσ⁻¹γu=γu=a_γ` | Fixed; none |
| §7.10.3, `k` separably closed | `k=k^sep` | `Γ=1`, fibre power `=V`, `W=V`; point already rational | Holds; none |
| §7.10.3, `W` quasi-separated | `V` affine, `Δ_𝒳` quasi-compact and quasi-separated | `V×_𝒳V→V×_kV` is a base change of `Δ_𝒳`, target affine: source qcqs; descends along `Spec k′→Spec k` | Holds; none |
| §7.10.3, smoothness clause | `𝒳=B(ℤ/2)/F_q` | `Y→W` étale, `W→𝒳` smooth, `𝒳→F_q` étale: `Y/F_q` smooth | Holds; none |
| §7.10.3, Check 1 | trivial-torsor chart | Fibre `Isom(triv,P)=P`: 0 `F_q`-points; `x` itself étale chart with `y=id` | True; none |
| §7.10.3, Check 2 | `(a,b)↦(φa,φb)` vs `(φb,φa)` on `{u′,φu′}²` | First: 0 of 4 fixed. Second: `(u′,φu′)↦(φφu′,φu′)=(u′,φu′)`, 2 of 4 fixed | True, separates the actions; none |
| §7.10.4, decency definition | Stacks Definition 6.1 (03I8), p. 12 | Property (γ): points come from quasi-compact monomorphisms of spectra of fields | Matches; none |
| §7.10.4, quasi-separated ⇒ decent | Stacks Lemma 5.1 (03JX), pp. 9–10 | (η)⇒(ζ)⇒(ϵ)⇒(δ)⇒(γ) | Holds; none |
| §7.10.4, residue field and neighbourhood | Lemma 11.1 (03K4), Definition 11.2 (0EMW) p. 26; Lemma 11.4 (0BBP) p. 27 | Bijection for decent `X`; `U` affine, `u` unique over `x`, `κ(x)≅κ(u)` | Matches; none |
| §7.10.4, `k`-point clause | decent `X/k`, `w∈X(k)` | `k→κ(x)→k` is the identity and `κ(x)→k` injective, so `κ(x)=k`; `κ(u)=k` | Holds; none |
| §7.10.4, Check 1 | folded line over `ℚ`, point `t²=2` | Image of `𝔾_m`: `Spec ℚ[t²,t⁻²]`, residue field `ℚ`; atlas preimage: one point, residue field `ℚ(√2)`, degree 2 | True; none |
| §7.10.4, Check 2 | `𝔸¹_ℚ/ℤ`, generic point | Stacks Example 6.2 (03ID), p. 13: no monomorphism from a field; `Spec ℚ(t)×_X Spec ℚ(t)=⊔_ℤ Spec ℚ(t)` | True; none |
| Kisin–Zhou locator, "proof of Corollary 5.2.7, p.53" | arXiv v2 | Statement p. 52; the smooth chart with an `F_q`-point is on p. 53 | Holds; none |
| Downstream consumers line (10284) | ShimuraVarietiesPartII at this head | §6.3 *Needs:* and the Layer 6 Dependencies cite §7.10.3; contract line 1448 (with the stronger "locally of finite type") | True; none |
| Layer 7 Dependencies sentence (9526) | against both *Needs:* lines | Names §0.8, §1.2, §§1.3, 1.6–1.9, §§1.17–1.23: the union of the two lines | True; none |
| Reference lines (10571–10572) | sources cited by the new units | Kisin–Zhou cited in §7.10.3; Decent Algebraic Spaces cited in §7.10.4 | True; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes: `quasi_sections`, smooth surjective gives a section after étale surjective base change | |
| §7.10.3 | SchemeAndStackFoundations §1.2 | yes, on `main` | yes: `spaceFppfDescent`, descent of algebraic spaces along an fppf covering | |
| §7.10.3 | SchemeAndStackFoundations §§1.6–1.9 | yes, on `main` | yes: presentations, points, étale-local properties, `QuasiSeparatedSpace` | |
| §7.10.3 | SchemeAndStackFoundations §§1.17–1.23 | yes, on `main` | yes: 2-fibre products, atlas, quasi-separated stacks (§§1.18–1.20); §§1.21–1.23 unused, harmless in a range | |
| §7.10.4 | SchemeAndStackFoundations §1.3 | yes, on `main` | yes: étale atlases, `IsAlgebraicSpace` | |
| §7.10.4 | SchemeAndStackFoundations §1.6 | yes, on `main` | yes: `spacePresentation` | |
| §7.10.4 | SchemeAndStackFoundations §1.7 | yes, on `main` | yes: `points`; it defines no residue field or decency, which §7.10.4 supplies | |
| §7.10.4 | SchemeAndStackFoundations §1.8 | yes, on `main` | yes: fibre products of algebraic spaces | |
| §7.10.4 | SchemeAndStackFoundations §1.9 | yes, on `main` | yes: `QuasiSeparatedSpace` | |
| §7.10.4 (Checks) | SchemeAndStackFoundations §1.12 | yes, on `main` | yes: folded line (characteristic ≠ 2) and `𝔸¹_ℚ/ℤ`, not quasi-separated | |

- **Changed passages.** §7.10.3 (lines 9457–9490), §7.10.4 (9492–9518), the sentences appended to the Layer 7 Dependencies (9526) and to Downstream consumers (10284), two reference lines (10571–10572). `Suggested.lean` is unchanged since `cc01c42`.
- **Seeded sample.** Of the fifteen targets only §7.10.3 lies in the change; checked in full. The README flags no locator as unverified.
- **Source locators checked against the text:** 7 (Stacks, Decent Algebraic Spaces: Lemma 5.1, Definition 6.1, Example 6.2, Lemma 11.1, Definition 11.2, Lemma 11.4, with the note after Definition 11.5; Kisin–Zhou arXiv v2, Corollary 5.2.7 and its proof, pp. 52–53).
- **Library declarations opened at the pin:** Mathlib `AlgebraicGeometry.Scheme.residueField` (`Mathlib/AlgebraicGeometry/ResidueField.lean`); no decent spaces in Mathlib's `AlgebraicGeometry` or in Tau Ceti (its only "decent" is the decent basis of isocrystals).
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 1.2, 1.3, 1.6–1.9, 1.12, 1.17–1.24 on `main`; StackPointsAndResidualGerbes §§5.1–5.3 and its supplier contract on `main`; ShimuraVarietiesPartII §6.3, Layer 6 Dependencies and contract at this head.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record.** Against the merge base: 0 headings removed, 2 added (§§7.10.3–7.10.4 after §7.10.2, the layer's last unit); 9 layers kept under their ids; no old line changed except by a sentence at its end; no Lean declaration added or removed. Neither new section is a headline, and both need algebraic spaces or stacks beyond the pins, so nothing is owed in `Suggested.lean`. No record line on either new section.
- **Downstream use:** ShimuraVarietiesPartII §6.3, a rational point of a smooth chart over `x∈𝒳(F_q)`, 5 clauses: quasi-separated algebraic stack → SchemeAndStackFoundations §§1.19–1.20; smooth chart → §1.19; point over a separable extension → §0.8; Galois descent of the fibre power → §1.2; affine étale neighbourhood with residue field `k` → §7.10.4.

Overlap check: read SchemeAndStackFoundations, StackPointsAndResidualGerbes, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero (on `main`); none states §7.10.3 or §7.10.4. Decent algebraic spaces: stated only here (§7.10.4); StackPointsAndResidualGerbes requests them of SchemeAndStackFoundations §1.7 and states decent stacks itself (C01). No open pull request drops an id this roadmap cites, cites an id it drops, or adds §7.10.3 or §7.10.4 too; the other pull requests that change this pull request's folders conflict in other folders only.

Source independence: changed passages only; 8 passages compared with 2 sources (the statements, routes and Checks of §§7.10.3–7.10.4 against Kisin–Zhou p. 53 and Decent Algebraic Spaces at the six locators), none shared beyond what the statement of Lemma 11.4 forces (five consecutive words); largest share of the change's locators Decent Algebraic Spaces, 6 of 7; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3, the source Kisin–Zhou give for the step: a paywalled book, not read; §7.10.3 does not cite it.

## Source issues

- none

## For the human reviewers

- none
