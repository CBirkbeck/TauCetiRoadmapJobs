# Review of IntegralHeckeAndGaloisDeterminants (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `e4921d5`. The one added sentence (Layer 1, §1.2, after the definition of `IsAbsolutelyIrreducible`) is true. ArithmeticGaloisRepresentations §1.7 defines absolute irreducibility in Burnside's form for a nonzero representation, gives its equivalence with irreducibility over `k̄`, and agrees with the matrix-family predicate on every representation I tested. I checked the sentence against §1.7 on main and against Chenevier Definition-Proposition 2.18 and Definition 2.19, ran the elaboration and the dependency check, and read the pull request's text. There are no findings. There is one small correction, which concerns untouched text, and one format note. Nothing is left for a human to decide.

## C01 — Untouched text: References, line 5483: the SemisimpleAlgebras Layer 0 link breaks when that roadmap's open revision merges

The link reference `semisimplealgebras0` points to the anchor `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion-supporting-api-optional`. It is used in the *Needs:* lines of §1.2 at lines 1509, 1514 and 1520. On main the heading is "Layer 0: the Jacobson radical and the semisimplicity criterion (supporting API, optional)" (`RepresentationTheory/SemisimpleAlgebras/README.md`, line 169). The open revision #989 of SemisimpleAlgebras drops the parenthesis and keeps no `<a id>` line for the old anchor, so once it merges the link resolves to the top of the file and no longer to Layer 0.

The cleaner repair is in #989: keep the old anchor as a line before the renamed heading. If #989 merges without it, retarget line 5483 to `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion`. This sentence was not written by this pull request, and nothing in it needs to change now.

## N01 — The new sentence sets `ContinuousRep.IsAbsolutelyIrreducible` in code font, but it is a proposed name and is declared nowhere

At the pins, neither Mathlib nor Tau Ceti has any `IsAbsolutelyIrreducible`. ArithmeticGaloisRepresentations writes the name in italics as a proposal (README line 627). Its `Suggested.lean` expresses the condition as `(ρ.baseChange (AlgebraicClosure k)).IsIrreducible` (line 139). A reader who searches for the backticked name finds nothing. It would be clearer to write it as that roadmap does, in italics, or as "the predicate ArithmeticGaloisRepresentations §1.7 proposes".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| New sentence (line 1714): `IsAbsolutelyIrreducible` (matrix family) is AGR §1.7's notion | `d = 0` | Here: `0 < 0` false. AGR: definition requires `V ≠ 0`, and its Check rejects the zero representation. | Agree | None |
| Same, dimension one | A character `χ : G → k^×` | Here: `L¹` has only `⊥, ⊤`, so true. AGR: the span contains `ρ(1) = 1`, so it is `End(k) = k`; true. | Agree; matches "every character is" | None |
| Same, repeated trivial character | `1 ⊕ 1` over `𝔽₂`, `d = 2` | Here: `W = L·e₁` stable, neither `⊥` nor `⊤`; false. AGR: span `= k·I`, dim 1 ≠ 4; false. | Agree; matches the README sentence | None |
| Same, irreducible but not absolutely | `ℤ/4` acting on `ℚ²` by `J = (0 −1; 1 0)` | Here: `J(1,−i) = (i,1) = i(1,−i)`, so a stable line over `ℂ`; false. AGR: span `ℚ[J]`, dim 2 ≠ 4; false. | Agree | None |
| Same, absolutely irreducible, non-abelian | Standard 2-dimensional representation of `S₃` over `ℚ` | Here: a 3-cycle and a transposition share no eigenline over `ℂ`; true. AGR: image spans `M₂(ℚ)`, dim 4; true. | Agree | None |
| Same, a family that is not a representation | `{E₁₂, E₂₁}` in `M₂(k)` | Here: stable lines `ke₁` and `ke₂` respectively, none common; true. Span: dim 2 ≠ 4, so Burnside fails. | The two agree only on representations; the sentence says "for a representation", and every use passes one | None |
| New sentence: "with its equivalence with irreducibility over the algebraic closure" | AGR §1.7 on main, lines 627–635 | It states the definition equivalent to `V ⊗_k k̄` irreducible; its API includes the comparison with `k̄ ⊗ V` | Present as stated | None |
| §1.2 residual absolute irreducibility (seeded sample), Chenevier Def.-Prop. 2.18(ii), p. 32 | `det` on `M₂(k)`; reduced norm of `ℍ` over `ℝ` | `(M₂ ⊗ k̄)/ker = M₂(k̄)`: absolutely irreducible. `ℍ ⊗ ℂ = M₂(ℂ)`: absolutely irreducible; `ℍ ≇ M₂(ℝ)`: not split | Locator supports the README; matches its Check | None |
| §1.2 splitness, Chenevier Def. 2.19, p. 33 | `N_{ℂ/ℝ}` on `R = ℂ`, `d = 2` | `det` of the regular representation is `a² + b² = N(z)`; but `R/ker D = ℂ` is not a product of `M_n(ℝ)` | Source's two forms disagree; the README uses the product form | Source issue |
| Headline `Determinant.exists_realization_of_henselian`, through `hIrr` | `A = ℤ_p`, `G = ℤ`, `d = 2`, `ρ₁ = 1 ⊕ 1`, `ρ₂(n) = (1 n; 0 1)` | Both give `D(Σ aₙ[n]) = (Σ aₙ)²`; `ρ₂` is not conjugate to the scalar `ρ₁`; `hIrr` fails (`W = L·e₁`), so nothing is claimed | Hypothesis needed and present | None |
| Same, dimension one | `A = ℤ_p`, `G` trivial, `d = 1`, `D = id` | `hIrr` holds; `ρ = id : A → M₁(A)`, unique | Consistent | None |

- Source locators checked against the text: 2 (Chenevier lines 1346–1356, p. 32; lines 1377–1387, p. 33). The changed sentence carries no locator.
- Library declarations opened at the pins: `Suggested.lean:218` (`IsAbsolutelyIrreducible`, explicit binders `[Field k] {d}`). No `IsAbsolutelyIrreducible` exists in the pinned Mathlib or Tau Ceti. ArithmeticGaloisRepresentations `Suggested.lean:139` states the property through `baseChange … IsIrreducible`.
- Cross-roadmap citations resolved: ArithmeticGaloisRepresentations §1.7 (main line 588; unchanged by this pull request). NonabelianLevelStructures line 969 names it as the owner in Burnside's form. SemisimpleAlgebras Layer 0 checked on main (line 169) and at #989's head.
- Previous review: it had no open findings, so there was nothing to repair. Merge-base README against head: no layer, item or heading removed, retitled or added.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 335 edges, 0 problem(s)`; no UPWARD or CYCLE. The new sentence is a cross-reference, not a supplier edge.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, with exactly 20 `sorry` warnings and no other message.
- Lean: no declaration changed. Of the six binder leads, five list `HasDerivedCategory`, which is present in the elaborated types. The sixth, `[Algebra A R]`, is not needed by `cycleTerm`, which takes `R → A`. No change.
- Pull request text: the B2 row, "changes no `Suggested.lean`", "does not add, remove or restate any target", 18 READMEs and 60 insertions / 37 deletions all agree with the head. The 17 other folders are the pull request's own, and no other file is changed.

Overlap check: read ArithmeticGaloisRepresentations, SmallRamificationAndAbelianVarietyBaseCases, ArtinRepresentations, LocalGaloisDeformationRings, DeformationAndDerivedPatchingAlgebra, PadicFamilies, SmoothRepresentationsOfLocalGroups, LanglandsParameterStacks, DerivedModuleAlgebra, AmitsurLevitzki and EndoscopicTransferAndUnitaryTraceComparison. The touched object is absolute irreducibility. ArithmeticGaloisRepresentations §1.7 owns it for representations on vector spaces, in Burnside's form. This roadmap keeps the matrix-family predicate its Lean headlines need, and the new sentence records how the two relate. LocalGaloisDeformationRings consumes this roadmap's henselian reconstruction and defines no competing predicate. The rest of the list do not define the notion.

Source independence: changed passages only. 1 sentence compared with 2 texts (ArithmeticGaloisRepresentations §1.7 wording; Chenevier lines 1346–1387). Shared: "Burnside's form" only, a standard name. Largest share: Chenevier, 67 of 180 linked source citations. No layer was added, removed or reordered, so the arrangement was not reopened.

Research link: Layers 1 and 4–5 develop Chenevier's determinants (2014), the algebraic form of Scholze's Corollary 5.1.11 and Theorem 5.4.1 for torsion Hecke algebras. Layer 6 is the integral Ribet theorem of Dasgupta–Kakde–Silliman–Wang (2023). The henselian uniqueness argument follows Allen–Newton–Thorne (2020). This rests on the README's summary and its references.

## Not verifiable

- Nothing in the changed passage. The previous review's limitations (Jantzen; Fargues–Scholze VIII.3.4; the references behind DKSW Lemmas 4.11–4.12) concern untouched text and still apply.

## Source issues

- **Error** in Chenevier at Definition 2.19, p. 33: the source calls `D` split when it is the determinant of some representation `R → M_d(k)`, and says this is equivalent to `R/ker D` being a finite product of matrix algebras over `k`. The norm `ℂ → ℝ` satisfies the first but not the second. It should define split by the product condition, or require a representation whose irreducible constituents are absolutely irreducible over `k`. Affects nothing.

## For the human reviewers

- none
