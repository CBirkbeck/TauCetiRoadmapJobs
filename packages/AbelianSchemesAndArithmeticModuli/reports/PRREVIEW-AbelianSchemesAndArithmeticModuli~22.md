# Review of AbelianSchemesAndArithmeticModuli (pull request #5133 at 0bd3bce)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `d46e653`, and a check of the pull request's title and description against this head. The three changed passages are correct: the needs lines of A1.3a and A4.7a now cite A1.9 without creating a cycle, A1.9(6) now owns the product formula for `Ω¹` that its additivity route uses, and the new docstring paragraph of `Suggested.lean` names six Tau Ceti declarations that all exist at the pin with the stated content. The title and description agree with the head for this folder. No finding; two small corrections and two format notes are carried from the previous review, all about text this change did not touch, none blocking; one point of provenance is left for a human.

## C01 — A1.7 names `TauCeti.GroupScheme.isPullback_kernel_scheme`, which the pinned Tau Ceti does not have

Carried from the previous review; the text is untouched. A1.7 (line 496) says this declaration identifies the fibre product of `[n]` with the zero section with Tau Ceti's kernel, and A1.9(5) relies on A1.7 for `A[n]`. At the pin, `TauCeti/AlgebraicGeometry/GroupScheme/Kernel.lean` declares `isPullback_kernel`, `isPullback_kernel_hom` and `isPullback_kernel_left` in that namespace and no `isPullback_kernel_scheme`; the statement on underlying schemes is `isPullback_kernel_left`. Writing that name is the whole repair; it can go in a separate pull request.

## C02 — The Layer A1 and A3 headlines of `Suggested.lean` are still stated on a local copy of Tau Ceti's `AbelianScheme`

The new docstring paragraph (lines 28–35) now tells the reader that the local structure has the five fields of `TauCeti.AlgebraicGeometry.AbelianScheme` and that the Tau Ceti results A1.2 and A1.9 use live on Tau Ceti's type, so the reader is no longer misled about which type carries them. What remains from the earlier remark is that a theorem such as `AbelianScheme.isCommMonObj` in this file gives nothing on Tau Ceti's type, on which A1.9 builds its additive structure. For a separate pull request, as before: state those headlines on the Tau Ceti carrier and name it on an *In Tau Ceti:* line in A0.1, whose statement stays.

## N01 — A1.9's Tau Ceti names lack their `TauCeti.AlgebraicGeometry.` prefix

Carried. In A1.9 and its needs line (lines 615–711), `AbelianScheme.baseChangeFunctor`, `AbelianScheme.endBaseChange`, `AbelianScheme.identityIsTerminal`, `AbelianScheme.prod` and the others read, relative to this roadmap's namespace, as names of `Suggested.lean`, which declares none of them. The prose says "Tau Ceti's"; the full prefix, as written for `TauCeti.GroupScheme.torsion`, removes the ambiguity.

## N02 — "Its sections" at the opening of A6.39 points at the wrong sheaf

Carried. At line 3651 the sentence follows one about the dual `λ_H^∨`, so "Its" reads as the dual. "The sections of `λ_H^{⊗k}` form …" says what is meant.

## Previous findings

The previous report (of `d46e653`) had no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 (needs lines of A1.3a, A4.7a) — repaired: A1.3a now ends "A1.9(1) and (4) for the ring `End_S(A)` and its action on points"; A4.7a adds "A1.9(6) for the action on `Lie(A/S)`".
- C02 (product formula for `Ω¹`) — repaired: A1.9(6) now makes "additivity with the isomorphism `Ω¹_{X ×_S Y/S} ≅ pr₁^*Ω¹_{X/S} ⊕ pr₂^*Ω¹_{Y/S}`" part of the target.
- C03 (local `AbelianScheme` copy) — partly repaired: the docstring now says the local structure has Tau Ceti's five fields and names the Tau Ceti results; the headlines stay on the copy (C02 above).
- C04 (`isPullback_kernel_scheme`) — not repaired: line 496 unchanged (C01 above).
- N01 (prefixes) — not repaired (N01 above).
- N02 ("Its sections") — not repaired (N02 above).

The repairs introduced no new problem.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A1.9(6): `Ω¹_{X ×_S Y/S} ≅ pr₁^*Ω¹ ⊕ pr₂^*Ω¹`, now part of the target | `X = Y = 𝔸¹_S`; `Y = S`; `X = Y = Spec k[ε]` | `Ω¹ = O dx ⊕ O dy`, rank `1 + 1`; `Ω¹_{S/S} = 0`, gives `Ω¹_X`; generators `dε, dε′`, relations `2ε dε`, `2ε′ dε′` on both sides | holds for all `S`-schemes, no smoothness needed | none |
| A1.9(6): additivity from the formula | `μ(x, y) = x + y + …` near zero | `μ^*η = (η, η)`, so `(f + f′)^*η = (f, f′)^*μ^*η = f^*η + f′^*η` | holds; the route input now has an owner | none |
| A1.3a needs A1.9(1), (4) | `A = S`; `R = ℤ`, `M = ℤ²`; `a, b ∈ R` | `End_S(S) = 0`, `R → 0` unital; `M ⊗ A = A²`; `(ab)·x = ι(a)ι(b)x`, a left module, as A1.3a's "induced left `R`-action" | consistent | none |
| A4.7a needs A1.9(6) | `R = ℤ`, `M = ℤⁿ`; `a, b ∈ R` | `Lie(Aⁿ) = Lie(A)ⁿ`, rank `ng`; `Lie(ι(ab)) = Lie(ι(a))Lie(ι(b))`: left action, as A4.7a states | consistent | none |
| No cycle from the two new needs | needs chains of A1.9 | A1.9 → A0.1–A0.3, A1.1, A1.2, A1.3, A1.7; A1.7 → A1.5 → A0.3, A1.2, A1.4; none reaches A1.3a or A4.7a | acyclic | none |
| Docstring: "the five fields of Tau Ceti's" type | both field lists | both: `toOver, grpObj, isProper, smooth, geometricallyConnected` | true | none |
| Docstring: six Tau Ceti names | each at the pin | `toOverHom_baseChangeFunctor_map` (pullback of the map, `rfl`); `isCommMonObj_baseChange` (instance under `IsCommMonObj`); `endBaseChange_apply_asHom_hom_hom_hom`; `eq_of_baseChange_eq_on_connectedComponents` (`IsReduced S`); `injective_baseChange_map_of_field` (reduced, preconnected); `baseChangeFunctor_map_injective_of_isIso_app` (`Surjective i`) | all present, hypotheses as A1.9(3) describes | none |
| A1.7's kernel square (untouched) | the name at the pin | `isPullback_kernel`, `_hom`, `_left` present; `_scheme` absent | name not at the pin | C01 |

The rows for the untouched statements stand as in the previous review, of `d46e653`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.7a (needs line changed) | CrystallineCohomology CR.1 | yes, on main: Layer CR.1, crystalline sites, structure sheaves and crystals | yes: the site and crystals of the crystalline comparison | citation itself unchanged by the diff |
| A4.7a (needs line changed) | CrystallineCohomology CR.7.1 | yes, on main: CR.7.1, coefficients with Frobenius, filtration and monodromy | yes: the coefficient calculus | citation itself unchanged by the diff |

A1.3a's changed needs line and A1.9(6) cite no other roadmap.

- Source locators: the change adds none; the seeded-sample targets "The relative Serre tensor" and "Lie, Tate, de Rham and crystalline comparisons" fall in the changed sections, but only their needs lines changed, by internal citations; their source locators are untouched and were not re-read.
- Library declarations opened at the pin: 7 (the six of the docstring and the `AbelianScheme` structure), in `TauCeti/AlgebraicGeometry/AbelianScheme/{Basic,BaseChange,Rigidity,InfinitesimalRigidity}.lean`; plus `GroupScheme/Kernel.lean` for C01.
- Citations resolved: internal A1.9(1), (4), (6), A1.3, A1.3a, A1.7, A4.7a; cross-roadmap CrystallineCohomology CR.1, CR.7.1 on main.
- Record: 7 layers at the merge base, all kept; headings 0 removed, 2 added; the one deleted line of main is A1.3a's last needs line, changed only at its end.
- Dependency check: `depcheck: 34 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`; no error, no `set_option`; the diff changes the module docstring only, so no signature changed.
- Pull request text against the head: twelve added headings counted in the diff (2, 4, 4, 2), matching the table; "no Lean declaration changes" holds (0 removed, added or restated); the needs lines of A1.3a and A4.7a and the docstring paragraph are stated; the one new cross-roadmap citation of this folder (AlgebraicVectorBundles §3.2) is stated; nothing changes outside the four named folders. No sentence contradicted for this folder.

Overlap check: read PELModuli, FaltingsFinitenessAndIsogenyTheorems, FiniteFlatGroupsAndIntegralPadicHodgeTheory, NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII as in the previous review; the 18 changed lines add no object, so the result stands: ring maps `O → End_S(A)` (A1.9) and the Hodge line with its powers (A6.38–A6.39) are owned here and consumed elsewhere; nothing else shared. The eight open pull requests that also change this folder merge cleanly with this one; no id is dropped on either side.

Source independence: changed passages only; the three changed README passages and the docstring paragraph cite no source, so there was no source text to compare; the docstring paragraph was read beside the six Tau Ceti declarations it names and shares only their names. No layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's locators: Milne, *Abelian varieties*, none of them added.

Research link: A6.38–A6.39 give the Hodge line and its powers, the bundles whose sections on PEL and Hilbert moduli are modular forms (A6.38, Faltings–Chai I.6); A1.9's ring actions are the `O`-structures of PEL data (PELModuli, citing Lan). Rests on the README's summary and A6.38's locator.

## Not verifiable

- none (the change adds no source locator).

## Source issues

- none

## For the human reviewers

- The description says the list of sections came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull 12) and that nothing is ported. This folder's change adds no Lean declaration; its prose was not compared with that repository.
