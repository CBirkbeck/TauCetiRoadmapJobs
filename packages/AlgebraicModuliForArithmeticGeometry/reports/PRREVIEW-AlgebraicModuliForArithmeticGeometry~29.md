# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `ccdc014`, together with a first reading of the title and description against this head. The one change removes the closing sentence of §7.10.4 that placed the unit in SchemeAndStackFoundations, which settles the previous small correction; nothing else in the folder moved and what the description says of this folder agrees with the head. Accepted with no finding; one small correction (the description does not say that another open pull request adds a different §7.10.3 to this roadmap) and one format note on untouched text, neither blocking, and nothing is left for a human to decide.

## C01 — The description does not say that #5289 also adds a §7.10.3 to this roadmap, on another subject

A reader of the description learns that this pull request adds §7.10.3 (smooth charts through rational points) and §7.10.4, and, from the shared-folders list, only that the folder is "Also changed by #5289". At its head #5289 appends, at the same place (after §7.10.2, before the Layer 7 Examples), a `### 7.10.3 Flatness of the Picard space when dim Pic = h¹(O) − h²(O)`, cited there by EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2; here §7.10.3 is cited by ShimuraVarietiesPartII §6.3, its Layer 6 Dependencies and its supplier contract. The two heads conflict in this README, and after either merges the id §7.10.3 names the other's section.

The second to merge renumbers its addition and its citations. A sentence among the description's notes on shared folders would say so, for example: "AlgebraicModuliForArithmeticGeometry is also edited by #5289, which adds a §7.10.3 on another subject (flatness of the Picard space) at the end of Layer 7; whichever of the two merges second takes the next free id for its unit and its citations follow."

## N01 — Untouched text: README.md, §7.6a, line 9333: `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## Previous findings

- C01 (§7.10.4 said it belongs in SchemeAndStackFoundations Layer 1) — repaired: the unit now ends "…the residue field of the point of `w` is `k`, so `u` is a `k`-point of `U` lying over `w`."; this roadmap plainly owns the statement.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01 above.
- The previous report had no finding (R-numbered) to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.4, `k`-point clause (the sentence the change now ends on) | decent `X/k`, `w∈X(k)` with point `x` | `w` factors through `Spec κ(x)→X`; `k→κ(x)→k` is the identity, `κ(x)→k` injective: `κ(x)=k`; `κ(u)≅κ(x)=k`, `k`-linearly | Holds; none |
| §7.10.4, same clause on the folded line | `L=𝔸¹_ℚ/(Δ⊔Γ)`, point `t²=2`, `U=Spec ℚ[s,s⁻¹]`, `s=t²` | `κ(x)=ℚ`; `u:s=2`, `κ(u)=ℚ`, one point over `x`; atlas point has `ℚ(√2)`, degree 2 | Holds; none |
| §7.10.4, ownership after the removal | SchemeAndStackFoundations on `main` and at three open heads | 0 occurrences of "decent" in each; §1.7 defines points only | Single owner (§7.10.4); none |
| §7.10.3, use of §7.10.4 | `W` quasi-separated algebraic space over `k`, `w∈W(k)` | quasi-separated ⇒ decent (Lemma 5.1); Lemma 11.4 gives affine étale `(Y,y)`, `κ(y)=k` | Route unaffected by the removal; none |

The rows of the previous review for the untouched statements (§7.10.3 and the rest of §7.10.4, their Checks and list lines) stand as in the previous review, of `ccdc014`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §1.3 | yes, on `main` | yes: étale atlases and the algebraic-space predicate | |
| §7.10.4 | SchemeAndStackFoundations §1.6 | yes, on `main` | yes: quotients by étale equivalence relations, presentations | |
| §7.10.4 | SchemeAndStackFoundations §1.7 | yes, on `main` | yes: points of an algebraic space; no residue field or decency, which §7.10.4 supplies | |
| §7.10.4 | SchemeAndStackFoundations §1.8 | yes, on `main` | yes: fibre products and étale-local properties | |
| §7.10.4 | SchemeAndStackFoundations §1.9 | yes, on `main` | yes: `QuasiSeparatedSpace` | |
| §7.10.4 (Checks) | SchemeAndStackFoundations §1.12 | yes, on `main` | yes: the folded line and `𝔸¹_ℚ/ℤ` | |

- **Changed passage.** One sentence removed at the end of the statement of §7.10.4 (README lines 9501–9502 at this head); no statement, *Needs:* line, Check, list line or Lean declaration changed. `Suggested.lean` is unchanged.
- **Seeded sample.** None of the fifteen sampled targets lies in the changed passage; the README flags no locator as unverified.
- **Source locators checked against the text:** 6 tags located in `stacks_decent_spaces` (Lemma 5.1 line 427, Definition 6.1 line 567, Example 6.2 line 587, Lemma 11.1 line 1214, Definition 11.2 line 1225, Lemma 11.4 line 1251); the change touches none of them.
- **Library declarations opened at the pin:** Mathlib `AlgebraicGeometry.Scheme.residueField` (`Mathlib/AlgebraicGeometry/ResidueField.lean`).
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 1.2, 1.3, 1.6–1.9, 1.12 on `main`; ShimuraVarietiesPartII §6.3 *Needs:* lines and contract at this head (cite §7.10.3); AlgebraicModuliForArithmeticGeometry at the head of #5289 (its own §7.10.3).
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record.** Against the merge base: 0 headings removed, 2 added (§§7.10.3–7.10.4), 9 layers kept under their ids, no Lean declaration added or removed.
- **The pull request's text.** Title and description read against this head for this folder: the row "AlgebraicModuliForArithmeticGeometry | §7.10.3, §7.10.4", the ShimuraVarietiesPartII paragraph (statement, route through SchemeAndStackFoundations §§0.8 and 1.2, §7.10.4 with Lemma 11.4, "does not state it" of SchemeAndStackFoundations) and the Sources note (the reference list gains Decent Algebraic Spaces) all agree with the head; the gap they replace reads on `main` as the description says (Layer 4, finite type over `F_q`). One omission: C01.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero and StackPointsAndResidualGerbes (on `main`) and SchemeAndStackFoundations at its open heads; nothing shared. Decent algebraic spaces are stated only in §7.10.4; StackPointsAndResidualGerbes states decent stacks and is later in the merge order. No open pull request drops an id this roadmap cites or cites an id it drops; #5289 adds another §7.10.3 to this roadmap (C01: the second to merge renumbers its addition and its citations).

Source independence: changed passages only; the change adds no text (one sentence removed), so 0 passages to compare; the remaining text of §7.10.4 stands as compared in the previous review (Decent Algebraic Spaces, 6 of the 7 locators of §§7.10.3–7.10.4, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3, the source Kisin–Zhou give for the step: a paywalled book, not read; §7.10.3 does not cite it.
- The description beyond the quoted cut was read only for what it says of this folder.

## Source issues

- none

## For the human reviewers

- none
