# Review of AbelianSchemesAndArithmeticModuli (pull request #5133 at 1d14962)

**Verdict:** accepted

**Summary.** An incremental re-review of the 78 lines changed since `0bd3bce`, and a check of the pull request's title and description against this head. The change is correct: the headlines of `Suggested.lean` about abelian schemes over a base now stand on Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` with unchanged statements, the nineteen declarations of A0.1's new *In Tau Ceti:* line and the kernel square `isPullback_kernel_left` all exist at the pin with the content the text gives them, and the description says what this head does to the folder. No finding; two small corrections and two format notes, none blocking; one point of provenance is left for a human.

## C01 — A6.39 is added under the same id by another open pull request

This pull request adds A6.39 "Powers of the Hodge line and their sections"; #4811 adds A6.39 "Saturation of Hom under specialization" to the same README, and the two heads conflict there. The description already puts #4811 after this pull request in the folder's order, so the second to merge renumbers its addition and its citations; nothing is asked of this pull request beyond keeping that order.

## C02 — A3.1 and the supplier contracts still call Tau Ceti's isogeny predicate affine-only, and do not name the one on the carrier the headlines now use

A3.1 (line 1120) says `TauCeti.GroupScheme.IsIsogeny` "is stated for group schemes over `Spec R`", the docstring of `IsAbelianIsogeny` repeats it, and the contracts (line 4113), directly under the new paragraph on the carrier, place "the affine-base isogeny predicate" in `GroupScheme.CentralIsogeny.Basic`. At the pin `TauCeti.GroupScheme.IsIsogeny` is declared in `TauCeti/AlgebraicGeometry/GroupScheme/Isogeny/Basic.lean` on `Grp (Over X)` for every scheme `X` (finite, flat and surjective, `isIsogeny_iff`), and `TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny.lean` declares `TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny` on the very carrier the file now uses, with `isIsogeny_iff_isFinite_and_surjective`, composition and base change. A reader of A3.1 would take the arbitrary-base predicate to be missing from the library. The text is untouched by this change and no stated result is affected, so this does not block: correct the two sentences, and give A3.1 an *In Tau Ceti:* line naming those declarations (its statement stays). It can go in a separate pull request.

## N01 — A1.9's Tau Ceti names lack their `TauCeti.AlgebraicGeometry.` prefix

Carried; the text is untouched. In A1.9 and its needs line, `AbelianScheme.baseChangeFunctor`, `AbelianScheme.endBaseChange`, `AbelianScheme.identityIsTerminal`, `AbelianScheme.prod` and the others are written without the prefix that A0.1's new record line now uses for the same namespace. The full prefix would make the two agree.

## N02 — "Its sections" at the opening of A6.39 points at the wrong sheaf

Carried; the text is untouched. The sentence follows one about the dual `λ_H^∨`, so "Its" reads as the dual. "The sections of `λ_H^{⊗k}` form …" says what is meant.

## Previous findings

The previous report (of `0bd3bce`) had no finding (no R-numbered point). Its small corrections and format notes at this head:

- C01 (`isPullback_kernel_scheme`) — repaired: A1.7 and the contracts now name `TauCeti.GroupScheme.isPullback_kernel_left`, which the pin declares in `GroupScheme/Kernel.lean` as the kernel square on underlying schemes.
- C02 (headlines on a local copy of the carrier) — repaired: the local structure is gone, `open TauCeti.AlgebraicGeometry (AbelianScheme)` supplies the type, and A0.1 keeps its statement and gains the *In Tau Ceti:* line.
- N01 (prefixes in A1.9) — not repaired (N01 above).
- N02 ("Its sections") — not repaired (N02 above).

The repairs introduced no new problem: every declaration elaborates on the new carrier, and the only textual change to a statement is `A.mulBy n` written as `mulBy A n`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Carrier swap: local structure → `TauCeti.AlgebraicGeometry.AbelianScheme` | both field lists; instance attributes | both `toOver, grpObj, isProper, smooth, geometricallyConnected`; Tau Ceti marks the same four fields as instances | same type up to name; all 11 relative declarations elaborate with it | none |
| `mulBy A n = 𝟙 ^ n` on the new carrier | `n = 0, 1, −1`; `A = identity S` | `𝟙^0 = toUnit ≫ η`; `𝟙^1 = 𝟙` (closed by `simp` in a probe); `𝟙^(−1) = ι`; on `S`: every `[n] = 𝟙` | the intended map | none |
| `relativeCube`, second clause | `n = 0, 1, −1, 2` | exponents `(n(n+1)/2, n(n−1)/2)`: `(0,0)` gives trivial class, as `[0]` factors through the rigidified zero section; `(1,0)` gives `c`; `(0,1)` gives `[−1]^*c`; `(3,1)` | holds; integer division exact | none |
| `torsionRestriction` | `n = 0`; `n = 1` | `A[0] = A`, `m = c`, exponents `0, 0, 0`: `1 = 1`; `A[1] = S`, `m` trivial by the rigidification | consistent with A1.7's "`A[0] = A` with exponent `0`" | none |
| `mulBy_isAbelianIsogeny` | `g = 0` (`A = identity S`), `n = 5`; `g = 1`, `n = 2` | rank `5^0 = 1`, `[5] = 𝟙`; rank `2^2 = 4`, as A3.1's Check | consistent | none |
| `torsionDivisibility` | `A = B = identity S`, `n = 2` | left side: every point is `1`, true; right: `h = 𝟙` unique, `h ≫ [2] = f` | both sides true | none |
| `isCommMonObj` not closed by the library on the new carrier | `infer_instance` on `IsCommMonObj A.toOver` | synthesis fails; Tau Ceti has it only as a hypothesis (`isCommMonObj_baseChange`) or for `AbelianVariety` | still a real target | none |
| A0.1 record line: 19 names | each in the pinned sources | all present in `AbelianScheme/{Basic,AbelianVariety,RelativeDimension}.lean` and `Morphisms/Smooth/GeometricallyIntegral.lean`; the adapters are inverse by `rfl`; `relativeDimension_baseChange` is `dim` at `f t` | names and content match A0.1's statement | none |
| A1.7 kernel square | `isPullback_kernel_left` at the pin | image of `isPullback_kernel_hom` under `Over.forget S`: the square on underlying schemes | as the text says | none |
| A3.1's claim on Tau Ceti's isogeny predicate (untouched) | `GroupScheme.IsIsogeny`, `AbelianScheme.IsIsogeny` at the pin | first on `Grp (Over X)`, any `X`; second on `AbelianScheme S`, iff finite and surjective | the "affine base" sentence is out of date | C02 |

The rows for the untouched statements stand as in the previous review, of `0bd3bce`.

The changed passages (A0.1's record line, one sentence of A1.7, the Tau Ceti contracts, the module docstring) cite no other roadmap, so there is no row for a table of cross-roadmap citations.

- Source locators: the change adds none; no target of the seeded sample falls in a changed passage.
- Library declarations opened at the pin: 19 of the record line, `isPullback_kernel`, `_hom`, `_left`, `kernelBaseChangeSchemeIso`, the `AbelianScheme` structure, `GroupScheme.IsIsogeny`, `AbelianScheme.IsIsogeny`, and the declaration lists of the eleven files of `AbelianScheme/`.
- Signatures: `#check @name` on the eleven declarations over a base; each elaborated type names `TauCeti.AlgebraicGeometry.AbelianScheme S` and agrees with its README statement; no binder lost.
- Record: 7 layers at the merge base, all kept; headings 0 removed, 2 added; the three README lines of main that the head deletes are A1.3a's last needs line (extended at its end) and the two lines naming the kernel square.
- Dependency check: `depcheck: 30 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 21 warnings, all `declaration uses sorry`; no error, no `set_option`.
- Pull request text against the head: six files changed, all in the four named folders; twelve added headings (2, 4, 4, 2) as in the table; "the local structure … is removed; no headline is added or dropped" holds (one declaration removed, none added or restated); A1, A3 and A6.25 are the layers with headlines over a base; the record line, the contracts paragraph and the renamed kernel square are stated. No sentence contradicted for this folder.

Overlap check: read PELModuli, FaltingsFinitenessAndIsogenyTheorems, FiniteFlatGroupsAndIntegralPadicHodgeTheory, JacobianChallengePartII as in the previous review; the change adds no object and removes a duplicate carrier, so the result stands: ring maps `O → End_S(A)` (A1.9) and the Hodge line with its powers (A6.38–A6.39) are owned here and consumed elsewhere; nothing else shared. Of the nine open pull requests that also change this folder, eight merge cleanly with this one; #4811 conflicts in the README and adds the same id A6.39 (C01), and the description fixes the order.

Source independence: changed passages only; the changed README passages and the docstring cite no source, so there was no source text to compare; they were read beside the Tau Ceti declarations they name and share only the names. No layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's locators: Milne, *Abelian varieties*, none of them added.

Research link: A6.38–A6.39 give the Hodge line and its powers, the bundles whose sections on PEL and Hilbert moduli are modular forms (A6.38, Faltings–Chai I.6); A1.9's ring actions are the `O`-structures of PEL data (PELModuli, citing Lan). Rests on the README's summary and A6.38's locator.

## Not verifiable

- none (the change adds no source locator).

## Source issues

- none

## For the human reviewers

- The description says the list of sections came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull 12) and that nothing is ported. This folder's change adds no Lean declaration; its prose was not compared with that repository.
