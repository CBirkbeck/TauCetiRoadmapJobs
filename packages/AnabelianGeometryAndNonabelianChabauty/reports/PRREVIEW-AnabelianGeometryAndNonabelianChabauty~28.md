# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 54 lines changed since `953bb29`. All of them come from merging `main` into the branch: one module name in the supplier contracts (`TauCeti.NumberTheory.LocalField.WildInertia.Basic`, which is where the pinned Tau Ceti now has the wild inertia subgroup) and the generated `STATUS.md` and `PROGRESS.md`, which are identical to `main`'s; the pull request's own change to the folder is still the 30 added lines of §2.14 and its contract. The description now lists the supplier §2.14 adds, so the previous small correction is repaired. No finding and no small correction; four format notes are carried, none blocking, and nothing is left for the human reviewers to decide.

## N01 — Layer 2's Dependencies paragraph does not list §2.14's inputs

The paragraph that collects the inputs of Layer 2 (line 5392) lacks §1.3, EtaleCohomologyFoundations §§F.3 and F.4.5 and CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3, all of which §2.14's *Needs:* line (line 5372) names.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

§1.3 already names the carrier, `continuousCohomology`; the same name here would let a reader find it.

## N03 — Untouched text: code spans in §4.6, the Layer 2 preamble and the supplier contracts take in prose words

The spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6), "`subgroup H⊆U`" and "`subgroup Z≅𝔾_a`" (Layer 2 preamble) and "`subgroup H¹_g`" (supplier contracts) include the words "subgroup" and "at". Moving the words outside the backticks fixes them. For a separate pull request.

## N04 — §2.14(b) does not say which cohomology of the pronilpotent Lie algebra `u_x` is meant

With the suppliers cited, `Hⁱ(u_x)` can only be the colimit of `Hⁱ(Lie U_i)` over the finite-type quotients `U_i` of `U_x` (continuous cohomology); for an infinite-dimensional `u_x` the cohomology of the abstract Lie algebra is a different object. A clause after "for the pronilpotent Lie algebra `u_x=Lie(U_x)`" saying so would fix the reading.

## Previous findings

The previous review, of `953bb29`, had no finding (R). Its small correction and format notes:

- C01 — repaired: the description's bullet on new dependencies now opens "AnabelianGeometryAndNonabelianChabauty §2.14 on CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3 and 3.3 (the rational cohomology of a pro-unipotent group as the colimit over its finite-type quotients, and Hochschild's comparison …)".
- N01 — not repaired: carried as N01.
- N02 — not repaired: carried as N02.
- N03 — not repaired (untouched text): carried as N03.
- N04 — not repaired: carried as N04.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier contract (line 8993), changed module name `TauCeti.NumberTheory.LocalField.WildInertia.Basic` | The pinned Tau Ceti tree under `NumberTheory/LocalField/` | `WildInertia/` is a directory holding `Basic.lean` and `Extension.lean`; no `WildInertia.lean`. `Basic.lean` defines `wildInertiaSubgroup` and proves `isProP_wildInertiaSubgroup`. Old name resolves to no module | The new name is the right one at the pin | none |
| Same paragraph: `tameQuotientEquiv` presents the tame quotient by σ, τ with `στσ⁻¹=τ^q`, σ an arithmetic Frobenius lift | `K=ℚ_2`, `n=7`, `L=K^ur(2^{1/7})`; the geometric convention as the wrong model | `σ(ζ)=ζ²`, `τ(2^{1/7})=ζ·2^{1/7}`: `στσ⁻¹(2^{1/7})=ζ²·2^{1/7}=τ²(2^{1/7})`. Geometric Frobenius: `τ⁴≠τ²`. Pin: relator `σ τ σ⁻¹ τ⁻ᵠ`, `IsArithFrobeniusLift` | README and library agree, arithmetic convention | none |
| Same paragraph: wild inertia pro-p; tame quotient `G_K/P_K`; two topological generators | `K=ℚ_2` (q=2); `K=ℚ_3` | Pin: `G_K ⧸ wildInertiaSubgroup K`; `IsProP p` under `CharP 𝓀[K] p`. Abelianisation `ℤ̂×ℤ/(q−1)`: q=2 gives `ℤ̂`, q=3 `ℤ̂×ℤ/2`; the group is non-abelian, rank 2 | Statements match the pinned declarations; `≤ 2` holds | none |
| Same paragraph: `tameInertiaHom` maps the prime-to-p Tate module isomorphically onto tame inertia | Pin signature and its two companion theorems | `PrimeToPTateModule (ringChar 𝓀[K]) _ →ₜ* tameQuotient K`; `tameInertiaHom_injective`; `range_tameInertiaHom = tameInertia K` | Injective with range tame inertia, as the README says | none |

The diff changes no statement; the rows of the previous review for the untouched statements stand as in the previous review, of `953bb29`.

- Source locators checked against the text: none; the changed passage cites no published source, and none of the seeded sample's targets lies in it.
- Library declarations opened at the pin: `wildInertiaSubgroup`, `isProP_wildInertiaSubgroup` (`TauCeti/NumberTheory/LocalField/WildInertia/Basic.lean`); `tameQuotient`, `tameInertiaHom`, `tameInertiaHom_injective`, `range_tameInertiaHom`, `topologicalGeneratorRankNat_tameQuotient_le_two` (`Tame/Quotient.lean`); `tameQuotientEquiv` and the module's statement of the relator (`Tame/Presentation.lean`). §§3.4 and 3.5, which the paragraph names as the consumers, exist under those numbers.
- Cross-roadmap citations resolved: CohomologyOfGroupSchemesAndCurrentAlgebras §1.3 and §3.3 still stand on `main` under those numbers (the pull request's copy is identical to `main`'s); that README does not name this roadmap.
- Dependency check: `depcheck: 34 roadmaps, 182 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed for the folder (the note on a bare `import Mathlib` is not raised). Elaboration of `Suggested.lean`: one warning, `declaration uses sorry` at 61:8. `Suggested.lean`, `STATUS.md` and `PROGRESS.md` are identical to `main`'s.
- Record: against the merge base (`29845f9`) the folder has 30 insertions and no deletion, all in the README; one heading added (§2.14); no layer, heading, item or Lean declaration removed, retitled or renumbered. The module-name line of the supplier contracts is `main`'s text, not a change of this pull request.
- Changes outside the folder: every file the pull request changes against `main` lies in one of the roadmap folders the pull request owns (46 files in 44 folders, this one included).
- Pull request text: the title; for this folder the table row "§2.14", "No existing statement of a supplier is moved or renumbered", "Units without a source line derive their statement from the sections named in their `*Needs:*` line" and the bullet on new dependencies hold at this head. Overlaps: no id this README cites is dropped or defined only by an open revision, this pull request drops none, and none of the listed conflicts with other open pull requests is in this folder.

Overlap check: read CohomologyOfGroupSchemesAndCurrentAlgebras for the objects §2.14 cites (the closest-roadmap lists name InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods; the list by results is empty; the change touches none of their objects). Owners: the tame local Galois theory of the changed paragraph, the pinned Tau Ceti (cited, not restated); the colimit description of rational cohomology and Hochschild's comparison, CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (cited); nothing shared.

Source independence: changed passages only: 1 passage (the supplier-contract paragraph on tame local Galois theory) compared with 0 published sources, since it cites none, and set beside the module docstring of the pinned `Tame/Presentation.lean`: own wording; largest share `kim2005`, 136 of 518 linked locators; arrangement not compared, the diff adding, removing or reordering no layer.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose and references and the consumer's §8.4.

## Not verifiable

- The description as supplied for this review breaks off inside the last bullet of its "Notes for review" (the paragraph on conflicts with other open pull requests); what follows that point was not read. Everything it says about this folder before that point was read.
- Whether the current heads of the other open pull requests conflict with this folder's lines was taken from the computed overlap list, which names no conflict in this folder; no trial merge was made.
- The generated `STATUS.md` and `PROGRESS.md` were not reviewed as mathematics: they are `main`'s files, unchanged by this pull request.

## Source issues

- none

## For the human reviewers

- none
