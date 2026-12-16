# Review of EtaleDualityAndPerverseSheaves (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines that changed since `1fc077c`. They are the text `main` gained in the meantime: the new §1.4, which identifies the rationalized integral cycle class of §1.3 with the Chern-character cycle map of the étale Weil realization, and §8.2 stated on Tau Ceti's own Euler characteristic and alternating determinant. Both are sound: the route of §1.4 closes, its suppliers state what it uses, Milne's Theorem 23.4 is where the README says and is indeed printed without proof, and the Lean file elaborates. Accepted with no finding; three format notes, none blocking, and nothing is left for a human to decide.

## N01 — The label `contracting-hecke-trace-formula` after §AG2.1a.6 matches nothing in AutomorphicGaloisRepresentationsPartII

In the consumer bullet of §6.5 (README line 7015) the id §AG2.1a.6 resolves, but the slug after it is no heading, anchor or target name of that README; §AG2.1a.7 there glosses §AG2.1a.6 as "(contracting Hecke trace formula)". That gloss could replace the slug, or the slug could go.

## N02 — The same bullet stands under **Checks.** but checks nothing

It says which roadmaps use the formula. It would sit better in the prose of §6.5 or under `## Downstream consumers`.

## N03 — §8.2 still writes the two library definitions without their namespace in three places

The sentence that names the statement now says `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta`, but the two bullets that define `χ` and `Δ` (README lines 7509 and 7513) and the last Check of §8.2 (line 7593) keep the bare names, which read as names this roadmap declares. The qualified names would match. The same library file also proves two clauses of the statement, `Δ² = q^{dχ}` and the evenness of `dχ` (`TauCeti.GradedFrobeniusDuality.gradedDelta_sq`, `even_mul_gradedEulerChar`); §8.2 could name them on an *In Tau Ceti:* line.

## Previous findings

The previous report, of `1fc077c`, raised no finding (P1 or P2). Its other remarks at this head:

- C01 (local `gradedEulerChar`, `gradedDelta` beside the library's) — repaired: `Suggested.lean` imports `TauCeti.LinearAlgebra.Graded.FrobeniusDuality`, drops both definitions and states `poincareReciprocityExport` on the library's; §8.2 and the docstring say so. Residue: N03.
- N01 (the slug after §AG2.1a.6) — not repaired: "§AG2.1a.6 / contracting-hecke-trace-formula" stands at line 7015; carried as N01.
- N02 (a consumer note under **Checks.**) — not repaired; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4: rationalized `cl_X` equals the Chern-character cycle map, codimension 1 | hyperplane `H ⊂ P^n`, `k = k̄` | §1.3: `cl(H) = c₁(O(H)) = h`. §2.4 leading term, `r = 1`: `c₁([O_H]) = c₁(O) − c₁(O(−1)) = h` | agree | none |
| §1.4, codimension 2 (sign and factorial) | closed point of `P²` | §1.3: trace `1`. §2.4: `(−1)^{1}c₂([O_pt])/1! = −(−[pt]) = [pt]`, trace `1` | agree; the unnormalised `c₂` gives `−1` and is excluded | none |
| §1.4, `r = 0` and a class killed by `cl` | `[X]`; `[p] − [q]` on an elliptic curve | `1` and `1`; `0` in `H²` on both sides (`c₁(O(p − q))` has degree 0) | agree | none |
| §1.4, second Check: singular divisor | nodal cubic `C ⊂ P²` | smooth-locus class `3h`; `c₁(O(3)) = 3h` | agree | none |
| §1.4, route: `cl(c_i(E)) = c_i(E)` | `E = O(1) ⊕ O(1)` on `P²` | Chow `c(E) = 1 + 2H + H²`, `cl` gives `1 + 2h + h²`; étale Whitney (§1.2) gives `(1 + h)²` | agree; then `cl ∘ ch_CH = ch_H`, so `cl = ch_H ∘ ch_CH⁻¹` | none |
| §1.4, hypotheses | `k` perfect, `X` smooth projective, `ℓ` invertible | ring structure of §1.3 needs smooth quasi-projective over perfect `k`: covered; `L = O(D₁ − D₂)` needs projective: covered; flag bundles stay smooth projective | in scope | none |
| §8.2 on the library's definitions, `d = 1` | `P¹`: `b = (1,0,1)`, `F = (1, –, q)`; elliptic curve: `b = (1,2,1)`, `det F₁ = q` | `χ = 2`, `Δ = q`, `Δ² = q² = q^{dχ}`; `χ = 0`, `Δ = 1·q⁻¹·q = 1 = q⁰` | true; `dχ` even | none |
| §8.2, `d = 0` and the sign in odd degree | `H⁰` with a symmetric perfect form, `F` orthogonal; degree-one line with `det = a` | `Δ² = det² = 1 = q⁰`; `Int.negOnePow 1 = −1`, factor `a⁻¹`, as the last Check says | true | none |
| Library definitions against the README sentence | `TauCeti.gradedEulerChar`, `TauCeti.gradedDelta` at the pin | sum and unit-group product over `Finset.Icc 0 (2d)` in `ℤ`, sign `Int.negOnePow` | "over the integer interval `0 ≤ i ≤ 2d`": as stated | none |
| Locator: [Milne-LEC] Theorem 23.4, p. 142 | Milne-LEC lines 5454–5460 | printed p. 142; the theorem says the two cycle maps agree; its proof is one remark that a correct proof is long | exact; "stated there without proof" is right | none |

The rows of the previous review for untouched statements stand as in that review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 | MotivesAndAlgebraicCycles §2.4 | yes (`main`; unchanged by this pull request) | yes: `cycleClassFromChern` as `ch_H ∘ ch_CH⁻¹`, uniqueness from first Chern classes, leading-term formula, divisor class equals `c₁` | earlier in the merge order |
| §1.4 | MotivesAndAlgebraicCycles §2.7 | yes | yes: étale realization on `H^j(X_k̄, ℚ_ℓ)`, cycle map is §2.4's for the Kummer class | its consumer list names §1.4 |
| §1.4 | SchemeAndStackFoundations §5.4 | yes | yes: projective bundles and Chow Chern classes, for the splitting principle on the Chow side | the lines this pull request adds to that README are elsewhere |
| Layer 1 Dependencies, added sentence | MotivesAndAlgebraicCycles §§2.4, 2.7 | yes | yes | as above |
| Supplier contract "From MotivesAndAlgebraicCycles" | MotivesAndAlgebraicCycles §§2.4, 2.7 | yes | yes; the contract's description of both sections matches their text | none |
| §8.2 | DeligneWeightsAndPurity §0.16 | yes (`main`; that folder is unchanged by this pull request) | yes: for a perfect pairing with `⟨Fx, F′y⟩ = c⟨x, y⟩`, `c ∈ E^×`, `F′ ↔ c·(F⁻¹)^*` and `det(T − F′) = (−T)^d det(c/T − F)/det F`; no semisimplicity assumed | earlier in the merge order; with `c = q^d` it gives §8.2 (b), (c): `det(1 − tF′) = det(F)⁻¹ det(F − ct)`; on `E`, `F = 2`, `F′ = 3`, `c = 6` both sides are `1 − 3t` |

- Source locators checked against the text: 1 in the changed passages (Milne-LEC Theorem 23.4, p. 142; the section's standing hypotheses at Milne-LEC line 5296 give the algebraically closed field). The README flags no locator as unverified.
- Seeded sample: none of the 15 targets holds changed text. §1.3 was read in full because §1.4 rests on its interface (ring homomorphism for smooth quasi-projective `X`, flat pullback, Cartier divisors); §§5.4, 5.7, 5.10 and the others are untouched.
- Library declarations opened at the pin: `TauCeti.gradedEulerChar`, `TauCeti.gradedDelta`, `TauCeti.GradedFrobeniusDuality.gradedDelta_sq`, `even_mul_gradedEulerChar` (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`). No single declaration there is `poincareReciprocityExport`: the reciprocal-polynomial and middle-degree sign clauses for even `d` are not in it as one statement.
- Cross-roadmap citations resolved: 6 (the table above). MotivesAndAlgebraicCycles cites this roadmap only as a consumer of its §2.7, so there is no cycle.
- Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 7 `sorry` warnings, no error; no `set_option`, no sorried data. `poincareReciprocityExport` keeps `[Field E]`, `[CharZero E]`, the module and finite-dimension instances in its elaborated type; the two "lost binder" leads are the universe-annotated `Category` instance, which is present.
- Dependency check: `depcheck: 38 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed; the bare `import Mathlib` is form and not raised.
- Record: against `main` the folder differs by the one line of §6.5 reviewed before; 0 headings, 0 layers and 0 Lean declarations are removed or retitled. §1.4 and the Lean change are `main`'s own text, taken by merging it.
- The pull request's text: the description's sentence that citations naming a single section's object now name that section covers this folder's one line; "against `main` it changes 91 READMEs" matches the diff (91). Another open pull request (#6701) also changes this folder and is not in the description's generated list of shared folders; the two heads do not clash in this folder.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles, ClassicalAdicEtaleCohomology and, for the changed text, MotivesAndAlgebraicCycles. The étale Weil realization and its Chern-character cycle map are owned by MotivesAndAlgebraicCycles §§2.4 and 2.7; the integral cycle class with supports by this roadmap (§§1.1, 1.3); §1.4 owns only the comparison, and MotivesAndAlgebraicCycles hands it that by name. Nothing has two owners.

Source independence: changed passages only. 3 passages (the statement of §1.4, its route, the supplier contract) compared with 1 source, Milne-LEC §23; none shared (the route through Whitney and splitting is not Milne's text, which prints no proof). Largest share of locators: [BBD-1982], as before; the diff adds a section, not a layer, so the arrangement was not compared again.

Research link: §6.5's Fujiwara–Varshavsky formula (Varshavsky 2007, Theorem 2.3.2, generalising Fujiwara's proof of Deligne's conjecture) is what AutomorphicGaloisRepresentationsPartII §AG2.1a.6 and EndoscopicTransferAndUnitaryTraceComparison §7.10a apply to PEL and Igusa Hecke correspondences, after Shin. Rests on the README, those consumers' text and Varshavsky-LV-2007.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
