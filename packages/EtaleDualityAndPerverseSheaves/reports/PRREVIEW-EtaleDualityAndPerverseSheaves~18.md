# Review of EtaleDualityAndPerverseSheaves (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 70 lines changed since `382c87f`. Accepted, with no finding: the heart theorem has left `Suggested.lean`, §2.1 keeps its statement and names the eight Tau Ceti declarations that realise it (all found at the pin, each stating its clause), and the supplier contracts now give the pins of the manifest. One small correction (the duplicate graded definitions, untouched text) and three format notes remain, none blocking; one earlier correction about the description is deferred and still stands. One point stays with the human reviewers: the Deligne–Lusztig paper has no legal open copy.

## C01 — Untouched text: `Suggested.lean`, lines 109 and 116, defines `gradedEulerChar` and `gradedDelta` again beside the library's

§8.2 of the README (line 7712) records that the pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta`; `Suggested.lean` keeps its own definitions of the same two names, with the sign written `(−1)^i.toNat` where the library writes `Int.negOnePow`. On `0 ≤ i ≤ 2d` they agree (for `d = 1`, Betti numbers `1, 0, 1`: `1 − 0 + 1 = 2` both ways), so `poincareReciprocityExport` is unaffected, but a reader meets two objects of one name. In a later revision the theorem could be stated with the library's two definitions (an import of `TauCeti.LinearAlgebra.Graded.FrobeniusDuality`).

## N01 — The Check of the quotient formula has every term equal to zero, so it does not see the factor `|Π|⁻¹`

In the second Check of lefschetzDevissage in §7.6 (line 7497), `Lef(1, X/Π) = ½(Lef(1, X) + Lef(−1, X))` reads `0 = ½(0 + 0)`, which also holds without the `½`. A Check that would fail for the unnormalised sum: `Π = ℤ/2` exchanging the two points of `X`, where `X/Π` is a point and `1 = ½(2 + 0)`.

## N02 — The degree bound of §7.6 is cited to §F.3, and stands in §F.3.0

The opening of §7.6 (line 7406) says `H^i_c(X)` vanishes outside `[0, 2 dim X]` "(§F.3)". In EtaleCohomologyFoundations the bound is §F.3.0, a section of its own before §F.3; other sections of this README cite "F.3.0, F.3" side by side. Adding F.3.0 there would make the pointer exact.

## N03 — The name given for (iii) of §2.1 is a generated instance name

On the new `*In Tau Ceti:*` line of §2.1 (line 1274), `CategoryTheory.Triangulated.TStructure.instIsTriangulatedClosed₂Heart_tauCeti` exists at the pin (it has type `t.heart.IsTriangulatedClosed₂`), but it is the name Lean generates for an unnamed instance in `TauCeti/CategoryTheory/Triangulated/TStructure/Heart.lean`, so a reader who searches the library's source for it finds nothing. A clause would help: "(iii) the instance `t.heart.IsTriangulatedClosed₂` of that file".

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `382c87f`) was an acceptance with no finding; its small corrections and format notes are accounted for here.
- C01 — repaired: `heart_abelian` is gone from `Suggested.lean`; §2.1 reads "Name the resulting statement heartAbelianSubcategory." followed by an `*In Tau Ceti:*` line of eight declarations; the summary (line 21) and the module docstring no longer list the heart theorem as stated.
- C02 — repaired: "Use Mathlib at `9a422c5b…` and Tau Ceti at `f98bd9c3…`" (line 7866), the revisions of the manifest; the Mathlib permalink carries the same hash; neither former hash remains in the folder.
- C03 — not repaired: deferred (D01)
- C04 — not repaired: untouched text, written again as C01 above (not blocking).
- N01 — not repaired: written again as N01.
- N02 — not repaired: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §2.1 heart abelian, against `heartAbelian`, `instAbelianHeartFullSubcategory` | elaborated types at the pin | `Abelian H` for any `[t.Heart H]`, `Abelian t.heart.FullSubcategory`; hypotheses: pretriangulated, `IsTriangulated`, any `t` — those of §2.1 | declarations state the item | none |
| §2.1 (i), against `eq_zero_of_hom_ιHeart_obj_shift_neg` | `D(Ab)`, `A = B = ℤ`, `m = −1`; control `m = 0` | `Ext⁻¹(ℤ, ℤ) = 0`; `Hom(ℤ, ℤ) = ℤ ≠ 0`; library: `n < 0 → f = 0` | states (i); `n < 0` strict as needed | none |
| §2.1 (ii), against `shortExact_iff_exists_distTriang`, `mor₃_eq_of_distTriang` | `0 → ℤ → ℤ → ℤ/2 → 0` in `D(Ab)` | `δ` is the nonzero class of `Ext¹(ℤ/2, ℤ) = ℤ/2`; `δ = 0` gives `ℤ ⊕ ℤ/2`, not `ℤ`; uniqueness from `X ∈ t.le n`, `Z ∈ t.ge n` | iff and uniqueness both stated | none |
| §2.1 (iii), against the instance `t.heart.IsTriangulatedClosed₂` | `ℤ/2 → ℤ/4 → ℤ/2` | middle term in degree 0, in the heart; type at the pin `t.heart.IsTriangulatedClosed₂` | states (iii) | N03 |
| §2.1 (iv), against the kernel and cokernel declarations | `2 : ℤ → ℤ`; `ℤ → 0` | cone `ℤ/2[0]`: `τ_{<0} = 0 = ker[1]`, `τ_{≥0} = ℤ/2 = coker`; cone `ℤ[1]`: `τ_{<0} = ℤ[1] = ker[1]`, `τ_{≥0} = 0` | library `ker[1] ≅ τ_{<0}S` equals README `ker = τ_{≤0}(S[−1])` | none |
| `gradedEulerChar`, local against library | `d = 1`, `b = (1, 0, 1)`; `d = 0`, `b₀ = 1` | `(−1)^{i.toNat}`: `2`, `1`; `Int.negOnePow`: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C01 |

The rows for the untouched statements stand as in the previous review, of `382c87f`.

- The changed passages (the summary sentence, the `*In Tau Ceti:*` line of §2.1, the pins sentence of the supplier contracts, the module docstring) cite no other roadmap, so there is no supplier-citation row to add; the citations of the untouched sections stand as tabulated in the previous review.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 8, all in `TauCeti/CategoryTheory/Triangulated/TStructure/Heart.lean`, each with `#check` on a probe file importing that module; all elaborate.
- Seeded sample: none of the 15 targets (§§0.2, 0.3, 0.4, 1.1, 2.3, 2.5, 2.10, 3.3, 3.8, 4.2, 5.1, 5.5, 5.10, 6.4, 7.2) falls in a changed passage; no source locator changed. The README flags no locator as unverified.
- Record: against the merge base the folder has 0 headings removed, 1 added (§7.6); `Suggested.lean` has 3 theorems removed (the two of §0.1 and the heart theorem, all proved at the pin, their items keeping their statements with `*In Tau Ceti:*` lines), none added.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 4 `sorry` warnings, no error. No `set_option`, no sorried data.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed in the worker's run.
- Other open pull requests: the division of large layers into sections conflicts with this pull request in six other folders, not in this one; the marking of core roadmaps merges cleanly. No id this README cites is dropped, and this pull request drops none.
- Pull request text: title and description say nothing this head contradicts about this folder; what they leave unstated about its `Suggested.lean` is D01.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles, FourierDeligneTransform (and ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheavesPartII from the open list); the change touches no shared object; ownership stands as in the previous review (quotient isomorphism and equivariant perfectness owned by EtaleCohomologyFoundations §§F.2.5a, F.10.4a and cited here; Lefschetz numbers owned by §7.6); nothing else shared.

Source independence: changed passages only. 4 changed passages (the summary sentence, the §2.1 naming line, the pins sentence, the docstring paragraph) compared with 0 sources: they cite none and consist of declaration names and revision hashes; none shared. The diff adds, removes or reorders no layer, so the contents were not compared. Deligne-Lusztig-1976 could not be read.

Research link: §7.6 is the Lefschetz-number calculus of Deligne–Lusztig 1976 §3 (as in Serre 1977 and Dudas–Michel 2015 §13) on which Deligne–Lusztig induction rests; the roadmap's headlines (decomposition theorem; Fujiwara–Varshavsky trace formula, Varshavsky 2023, Hansen–Kaletha–Weinstein 2022) serve geometric Satake and local Langlands. Rests on the README and the three sources read.

## Not verifiable

- Deligne-Lusztig-1976, Proposition 3.3, Theorem 3.2 with the first step of its proof, and Proposition 6.4: the paper has no legal open copy (JSTOR only); checked in the previous review through Illusie-Zheng-2013 and Serre-1977. Untouched by this change.

## Source issues

- none

## For the human reviewers

- Deligne-Lusztig-1976 (Ann. of Math. 103) has no legal open copy; its four locators in §7.6 of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md` were checked only through Serre-1977 and Illusie-Zheng-2013.
- The recorded decisions concern the RiemannHypothesisForDirichletLFunctions family; nothing in this folder falls under them, and none was applied here.
