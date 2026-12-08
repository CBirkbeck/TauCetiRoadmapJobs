# Review of TensorMoritaAndCentres (pull request #4743 at ad76ca0)

**Verdict:** accepted

**Summary.** Accepted: no finding, new or carried over. This is an incremental re-review of the one line changed since `b07963f`, the *Needs:* line of 0.1, which now also cites FiniteTensorAndExactModuleCategories §0.1 as the previous format note suggested; no mathematical statement changed. There is one format note, not blocking; three points are left for the human reviewers.

## N01 — The supplier's §0.1 is the finite-algebra model, not where coequalizers come from

The *Needs:* line of 0.1 (line 48) now reads "FiniteTensorAndExactModuleCategories §§0.1, 0.2, 1.2 for exact tensoring, coequalizers and algebra modules". The added citation resolves, and it does what the previous review asked; but read at the supplier's head, its §0.1 is the projective generator and the equivalence with modules over a finite-dimensional algebra, while the abelian structure is a standing convention of that roadmap, and coequalizers in an abelian category are already Mathlib's `CategoryTheory.Abelian.hasCoequalizers` (`Mathlib/CategoryTheory/Abelian/Basic.lean`). The earlier suggestion was therefore imprecise. The line is harmless as it stands; it would be more exact as "§§0.2, 1.2 for exact tensoring and algebra modules; coequalizers from the abelian structure (Mathlib `CategoryTheory.Abelian.hasCoequalizers`)", which would also keep 0.1 from waiting on the supplier's finite-algebra model.

## Previous findings

- N01 — repaired: "*Needs:* FiniteTensorAndExactModuleCategories §§0.1, 0.2, 1.2 for exact tensoring, coequalizers and algebra modules; [EGNO] §§7.8 and 7.11." Three items, three sections; the precision of the §0.1 pointer is this report's N01.

(The previous report had no finding and no small correction.)

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 *Needs:* line (changed): supplier §§0.1, 0.2, 1.2 "for exact tensoring, coequalizers and algebra modules" | supplier at its open head; pinned Mathlib and Tau Ceti | §0.2: exactness of left/right tensoring from rigid adjunctions; §1.2: right `A`-modules, free/forgetful adjunction; §0.1: projective generator, finite-algebra model. Coequalizers: Mathlib `Abelian.hasCoequalizers` | §§0.2, 1.2 state what they are cited for; §0.1 exists, coequalizers not stated there (N01) | none required |
| 0.1: `Bimod.monoidalCategory` hypotheses "derived from the finite abelian rigid setting" (cited by the changed line) | `C = Vec`, `R = k`; Tau Ceti file at the pin | instance needs `HasCoequalizers C` (variable block) and tensor preserving them; `Vec`: abelian gives coequalizers, `V ⊗ -` exact, `Bimod k k ≃ Vec` | consistent with the three suppliers on the line | none |

Rows for the untouched statements stand as in the previous review, of `b07963f`.

- Source locators checked against the text: [EGNO] §7.8 (algebras in multitensor categories, printed p. 141; EGNO line 7088) and §7.11 (categories of module functors, printed p. 154; EGNO line 7713), the two on the changed line.
- Seeded sample: 0.1 falls in the changed passage and was checked there; 0.2–3.3 are untouched and stand as in the previous reviews.
- Library declarations opened at the pins: `CategoryTheory.Abelian.hasCoequalizers` (`Mathlib/CategoryTheory/Abelian/Basic.lean`), `Bimod.monoidalCategory` (`TauCeti/CategoryTheory/Monoidal/Bimod.lean`).
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories §§0.1, 0.2, 0.3, 0.4, 0.5, 1.2, 2.2, 3.1, 3.2 all exist at its open head (a new folder; it names this roadmap only as a consumer of its §0.4).
- Dependency check output: `depcheck: 50 roadmaps, 193 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no message (no declaration, so no one-tactic probe and no `#check` comparison). Nothing changed outside the folder.
- Pull request text read against this head: the follow-up paragraph states the one change (§0.1 added to the *Needs:* line of 0.1, README only) and marks the earlier CI and approval statements as historical; supplier, sources and files agree with the head; nothing to correct.
- Overlap check: read FiniteTensorAndExactModuleCategories, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories; nothing shared: the finite Deligne product and Frobenius–Perron theory are owned by FiniteTensorAndExactModuleCategories and cited here; the other two consume this roadmap, as in the previous review (the change touches no ownership).
- Source independence: changed passages only; 1 passage compared with 1 source (EGNO), none shared; largest share EGNO as before; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 is the centre criterion of [EGNO] Theorem 8.12.3, whose converse is proved as in Ostrik–Utiralova (2026, Corollary 5.14) from the simple-algebra theorem of Coulembier–Stroiński–Zorman (2025); Layer 2.1 is the balanced product of Douglas–Schommer-Pries–Snyder (2014). Rests on the sources read.

## Not verifiable

- The description's account of earlier elaboration runs elsewhere ("OD jobs targets-01/targets-02") cannot be checked from the repository; the file was elaborated again here at the pins.

## Source issues

- **Error** in EGNO at the proof of Theorem 8.12.3, printed pp. 223–224: the source says the category of `L`-modules in `C` is exact because it is exact over `C ⊠ C^op`; it should not restrict exactness to one factor, which fails in general; affects the proof; corrected in print at the authors' list of corrections (entry for pp. 223–224), which refers to Ostrik–Utiralova, arXiv:2602.10519, Corollary 5.14 and Remark 5.15.
- **Misprint** in EGNO at the proof of Theorem 7.16.6, printed p. 168: the source says Proposition 7.16.5(i) gives the dimension of `I(1)`; it should be 7.16.5(ii); affects nothing; corrected in print at the authors' list of corrections (entry for p. 168).
- **Misprint** in OU at Corollary 5.14: the source says the algebra `Δ` in the unbraided category is indecomposable commutative exact; it should be an indecomposable exact algebra, as in Theorem 5.13; affects nothing.

## For the human reviewers

- [DSPS], [CSZ] and [OU] are cited in their arXiv versions only; [OU] (arXiv:2602.10519v2, 2026) is a preprint, and the converse of the headline criterion rests on it and on [CSZ].
- The README's opening (lines 17–20) and the description credit a named person and an AI drafting tool; whether such a paragraph belongs in a roadmap is yours to decide.
- `Suggested.lean` states no theorem: every headline needs the dual tensor category or the general Frobenius–Perron dimension, neither at the pins; the acceptance test is therefore empty until the supplier's and this roadmap's carriers exist.
