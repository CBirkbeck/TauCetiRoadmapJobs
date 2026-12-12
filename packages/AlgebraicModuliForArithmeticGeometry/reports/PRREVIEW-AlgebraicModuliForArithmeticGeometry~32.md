# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at 06d96a8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `463f53a`. The previous review had no finding; its three small corrections on §7.10.3 are repaired (the Picard space is assumed quasi-separated, the route produces the section it uses, and the quotient is made an algebraic space by Artin's bootstrap, now cited), and the repairs hold. The other changed lines come from the merge of `main` and follow the supplier's present numbering (Artin's bootstrap is SchemeAndStackFoundations §1.14a, the flatness criterion is under AdicSpacesPartIII R2.1); every changed citation resolves. The folder is accepted, with one small correction on the pull request's description and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that this roadmap gains DeformationAndDerivedPatchingAlgebra as a supplier

A reader of the description learns that §7.10.3 is added for EnriquesSurfacesAndIntegralNonexistence (the table row and the bullet on citations in consumer roadmaps), but not that the new unit makes AlgebraicModuliForArithmeticGeometry cite a roadmap it did not cite before: the README on `main` does not name DeformationAndDerivedPatchingAlgebra at all, and at this head §7.10.3, the Layer 7 Dependencies and the supplier contracts cite its §§1.10, 2.5 and 3.3. The edge is sound (that roadmap is on `main` and does not cite this one; the dependency check reports no problem), so only the text is short. One sentence would do: "AlgebraicModuliForArithmeticGeometry §7.10.3 cites DeformationAndDerivedPatchingAlgebra §§1.10, 2.5 and 3.3, a supplier new to that roadmap."

## N01 — Another open pull request (#4856) adds a different unit under the id §7.10.3 ("Smooth charts through rational points") at the end of Layer 7; the second to merge renumbers its addition and its citations (here: EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 and the three list sentences). The description at this head does not mention it; a line saying so would help whoever merges second.

## N02 — Untouched text: README.md, §7.6a *Needs:* line (line 9333): Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes" would say what is used.

## Previous findings

The previous report (of `463f53a`) had no finding R01, R02, …; its small corrections and format notes are accounted for here.

- C01 there (algebraicity of the quotient uncited) — repaired: "the projection of `Pic_{X/S}` onto the quotient is representable by algebraic spaces …, flat, locally of finite presentation and surjective; Artin's bootstrap then makes the quotient an algebraic space"; *Needs:* cites SchemeAndStackFoundations §1.14a.
- C02 there (quasi-separatedness for the neutral component of §7.9) — repaired: "the relative Picard sheaf `Pic_{X/S}` of §7.6.1 is a quasi-separated algebraic space locally of finite presentation over S".
- C03 there (where the section comes from) — repaired: "the fibre `X_k` is nonempty … so it has a k-point; through an étale chart, smoothness of f lifts that point to a section of X over the base"; *Needs:* cites SchemeAndStackFoundations §4.1.
- N01 there (two adders of §7.10.3) — not repaired, and not for this pull request alone to repair: carried as N01.
- N02 there (untouched text) — not repaired: carried as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3, quasi-separated hypothesis | `G_a/ℤ` over ℚ; `Pic_{X_s̄}` | first is not quasi-separated, now excluded; second quasi-separated by base change, so §7.9's neutral component is defined | Holds; repaired |
| §7.10.3, consumer still covered | Enriques family, EnriquesSurfacesAndIntegralNonexistence §2.2 | its statement gives Pic "quasi-separated algebraic space locally of finite presentation" (ComplexComparisonPartII C3.2d.2) | Hypothesis supplied; none |
| Route: `X_k` nonempty with a k-point | A Artinian local, k algebraically closed | `H⁰(X_k,O)=k≠0` ⇒ `X_k≠∅`; étale chart of finite type over k has a k-point | Holds; none |
| Route: lifting to a section | k-point u of chart U, U smooth over A | `Spec k→Spec A` nilpotent thickening of an affine; formal smoothness (§4.1) lifts u to `Spec A→U→X`; base change gives sections over every B | Holds; none |
| Route: points of Pic as sheaves | B Artinian local over A, residue field k | section exists ⇒ `Pic_{X/A}(B)=Pic(X_B)/Pic(B)`, `Pic(B)=0` | Holds; none |
| Route: projection onto Q representable | `T→Q`, T a scheme | `Pic×_Q T` is a `Pic^τ_T`-torsor, fppf-locally `≅Pic^τ_{T′}`, an algebraic space by fppf descent (§1.14a, Stacks 04SK) | Holds; none |
| Route: Q an algebraic space | X=P¹_S; Enriques | `Pic→Q` flat, lfp, fppf-surjective, so §1.14a `artinBootstrap` applies; Q=ℤ_S, resp. fibre ℤ¹⁰ | Holds; none |
| Route: Q étale | fibre G/H, H open | Q flat and lfp (descends along the fppf torsor); G/H discrete, unramified; flat+unramified+lfp ⇒ étale | Holds; none |
| Statement vs source | EHS12 Proposition 4.2 (EHS12 lines 1369–1398) | source: smooth proper, `h²=h¹−b₁/2` ⇒ Pic flat; quotient via open `Pic^τ`, printed pp. 31–32 | Matches; none |
| Renumbered citations from `main` (§§3.4, 3.5, Layer 3 Dependencies, 5.3, 7.1, 7.3) | SchemeAndStackFoundations at this head | §1.14a "Artin's bootstrap and fppf descent of algebraic spaces" holds `artinBootstrap` and `spaceFppfDescent`; §1.17 is now quotients | Citations resolve; none |
| AdicSpacesPartIII R2.1 | README at this head | *adic-local-flatness-criterion* stands under the R2.1 heading; R2.10 is "section domains and Hasse domains" | Citation now right; none |

The rows for the statements this change does not touch stand as in the previous review, of `463f53a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §1.14a | yes | yes: `artinBootstrap` (Stacks 04S6) and `spaceFppfDescent` (04SK) | |
| §7.10.3 | SchemeAndStackFoundations §4.1 | yes | yes: formally smooth lifting along thickenings, `FormallySmooth.of_smooth`, `IsThickening.factor_firstOrder` | |
| §7.10.3 | SchemeAndStackFoundations §4.4 | yes | yes: versality, hulls, Schlessinger | |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3 | yes (headings "Coefficient choices and residue extension", "Bounding equations of a hull", "Finite actions and flat fibres") | yes, as in the previous review; this pull request adds only its §1.17 | C01 (description) |
| §7.10.3 | AdicSpacesPartIII R2.1 (*adic-local-flatness-criterion*) | yes, under R2.1 | yes: flatness from flatness modulo Iⁿ, Noetherian local case stated | |
| Layer 7 Dependencies | the same sections | yes | as above | |
| Supplier contracts | DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3; AdicSpacesPartIII R2.1 | yes | as above | |
| §§3.4, 3.5, Layer 3 Dependencies, 5.3, 7.1, 7.3 (lines changed by the merge of `main`) | SchemeAndStackFoundations §1.14a | yes | yes: bootstrap and descent of algebraic spaces | text equal to `main` |
| §3.4 | ReductiveGroupsPartII RG2.0a.1 | yes (heading "RG2.0a.1 the functor and its representing algebra") | yes: the Weil restriction functor of an affine scheme for an arbitrary algebra `A'`, and its representing algebra for `k → k'` finite locally free | text equal to `main` |
| §3.5 | ReductiveGroupsPartII RG2.0a.1 (*weil-restriction-representing-algebra*, *weil-restriction-base-change*) | yes, both labels under RG2.0a.1 | yes: `Res A'` with its universal map and `homEquiv` for any `A'`; base change `l ⊗ Res A' ≅ Res(l' ⊗ A')` fixed by its effect on points | text equal to `main` |
| §3.5 | ModularCurves §§0C, 0E, 0F | yes: its table of former labels gives Layer 0C = Layer 0.3, 0E = 0.5, 0F = 0.6 | yes: §0.3 finite quotients and torsors; §0.5 descent of polarized projective relative curves, of finite locally free schemes, groups, subgroups and torsors; §0.6 the finite locally free affine Weil restriction | text equal to `main`; the former labels stay valid through that table |
| §3.5 | StableReduction Layer 2 | yes (§2.5 projective morphisms and relative Proj; §2.8 effective étale descent of polarized schemes) | yes: descent of the scheme, morphisms, sections and polarization along an étale cover, with cocycle and base-change coherence | text equal to `main` |
| §7.3 | StableReduction Layer 2 | yes (§§2.1–2.8, coherent curve theory, duality and positivity) | yes: cohomology in families and base change, used for the `O_S ≅ f_*O_X` clause of N* and for the section route | text equal to `main` |

- **Changed passages:** against the previous head, 19 lines: §7.10.3 (statement, route, *Needs:*), the §7.10.3 sentences of the Layer 7 Dependencies and of the supplier contracts, and 14 citation lines that the merge of `main` brought (identical to `main`). Against `main` the folder differs by 18 insertions and 3 deletions, all of them §7.10.3 and its list entries; `Suggested.lean` is unchanged.
- **Seeded sample and locators:** of the fifteen sampled targets only §7.10.3 lies in a changed passage (§7.3 is cited by it and was read for what it uses); 1 source locator checked against the text, EHS12 Proposition 4.2 and proof, printed pp. 31–32. The README flags no locator as unverified.
- **Library at the pins:** no library declaration is named by the change; `AlgebraicGeometry.Scheme.Pullback` (N02) is a namespace in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`.
- **Cross-roadmap citations resolved at this head (equal to `main` for these sections):** SchemeAndStackFoundations §§1.14a, 1.17, 4.1, 4.4; AdicSpacesPartIII R2.1, R2.10; DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3; EnriquesSurfacesAndIntegralNonexistence §§2.2, 2.3, 8.2.
- **Automatic checks and elaboration:** every automatic check passed (one note of form on `import Mathlib`). The dependency check prints `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record:** against the merge base no heading is removed, one is added (§7.10.3, after §7.10.2); all 9 layers keep their ids and titles. No file outside the pull request's own roadmap folders changes.
- **Pull request text:** the table row for §7.10.3 and the bullet on consumer citations agree with this head; the new supplier is unstated (C01), as is the second adder of the id (N01).

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero and DeformationAndDerivedPatchingAlgebra; nothing shared beyond what is cited (Artin's bootstrap and smooth lifting owned by SchemeAndStackFoundations §§1.14a, 4.1; the bound on the relations of a hull owned by DeformationAndDerivedPatchingAlgebra §2.5). No open pull request drops an id this roadmap cites; #4856 adds another §7.10.3 (N01).

Source independence: changed passages only. 3 passages (the new sentences on the section and on the quotient, and the changed hypothesis) compared with 1 source, EHS12 Proposition 4.2 and its proof (EHS12 lines 1369–1398); none shared, the source's proof has neither argument in this form. Largest share of the change's locators: EHS12, 1 of 1. Arrangement not compared: no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply in Corollary 4.3 to families of Enriques surfaces; EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward non-liftability of supersingular Enriques surfaces to W₂. Rests on the README and the EHS12 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
