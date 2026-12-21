# Repair report: FIX-RT-RankTestsAndBlockApproximation~1

Red-team round 1, passes a and b (both of a3b9097). Both passes accept the roadmap and raise no finding (no R or F item). Pass a has four small corrections (C01–C04) and two format notes (N01, N02). Pass b has three small corrections (C01–C03) and one format note (N01). Merged, they make six distinct corrections and two distinct notes. All are applied except RT-RankTestsAndBlockApproximation_r1a/N02, which is declined in the one section below. The human reviewers' sections (scope, licence) list no finding, and nothing was changed for them.

## RT-RankTestsAndBlockApproximation_r1a/N02 (format note) — disputed

The note asks for "(Check only)" beside two citations: SpectralPointsOfPlacedTensors §5.3 in the second Check of 4.1, and ElementarySubgroupsOfChevalleyGroups §0.3 in the third Check of 5.3. The note's facts are true, and the pass says both citations hold. The words would not make the text clearer. Each citation already stands inside a `**Checks.**` list. The README's form makes such a list a set of tests, never needs, and the sections check does not read them as needs (`sections: 0 finding(s)`). The 5.3 Check is a comparison: it ends "whose first Check has the transposed form". The 4.1 Check already says "(SpectralPointsOfPlacedTensors §§5.1 and 5.3, Checks)". No statement or route of 4.1 or 5.3 uses either section, so each needs line is complete as it stands. Nothing changed.

## Small corrections and format notes applied

- **a/C01** (price input in 6.1(d)). True: 6.1(d) bounds the excess on every strip, a strip contains a price system (5.1), and its route uses 4.4 and 5.2. How to read the build: "enters only in Layers 4–5 and 6.2(a)" → "enters only in Layers 4–5, 6.1(d) and 6.2(a)".
- **a/C02** (QuiverRepresentations §4.1). Checked on main (0cd4930): §4.1 of `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md` uses "the pinned arrow extension" and "the pinned classification of extensions with fixed end terms", in its text and on its needs line. It does not name the declarations; its `### From Tau Ceti` list does. So pass a (no names in §4.1) and pass b (§4.1 uses them) are both right. Scope and ownership: "QuiverRepresentations §4.1 cites them" → "QuiverRepresentations §4.1 uses them, while its list of Tau Ceti suppliers names them".
- **a/C03 = b/C01** (why Layers 4–5 and 6.1(d) are not in Lean). True. The excess of 5.1 runs from zone(r) to zone(l), and its four registers sit at (r, a), (r, b), (l, a), (l, b). 5.1 proves these points distinct: r − l = 3, and (a − b)²·bits B = 1000 forces a ≠ b. So no grouping is needed. Only a general layout of 4.2 can put two registers at one site.
  - README "Formal statements": these costs are now called steps towards the headline theorems. The paragraph says a general layout of 4.2 may need the grouping of SpectralPointsOfPlacedTensors §1.1, while the excess of 5.1 needs none.
  - The module docstring of `Suggested.lean` is changed the same way.
  - Grouping is still absent from both libraries: `TauCeti/LinearAlgebra/CoordTensor/Basic.lean` at the pin has no grouping or flattening of legs.
- **a/C04 = b/C03** (`Coding.Theorem`). True. The class is in namespace `OAI.AlgebraicGeometry.FunctionFieldBSD.Coding` (OAI26lib line 33). At OAI26lib lines 130–139 it quantifies over every algebraically closed field of prime characteristic, takes `[Nonempty I]`, and has `∃ n ≥ n₀` after C and D. 8.7(b) fixes n before C and D (n depends only on dim C and #Col) and allows I empty. So the class follows from 8.7(b), field by field.
  - Conventions, "Reading the library": "is the conclusion of 8.7(b)" → "asserts, for every algebraically closed field of prime characteristic, the conclusion of 8.7(b) for a nonempty I and with n chosen after C and the test D; 8.7(b) gives that assertion over each such field that has the recipe exclusion".
  - Downstream consumers: "whose class Coding.Theorem is the conclusion of 8.7(b)" → "whose class Coding.Theorem follows from 8.7(b) over every algebraically closed field of prime characteristic that has the recipe exclusion (Conventions, "Reading the library")".
- **b/C02** (`exists_forall_not_works_of_charZero_or`). True, and checked in Lean. With the CharZero disjunct, Mathlib's instance `CharZero (AlgebraicClosure k)` (`Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:205`) gives `recipeExclusion_of_charZero`. With the other disjunct, the instance `Infinite K` for algebraically closed K (`Mathlib/FieldTheory/IsAlgClosed/Basic.lean:393`) gives `recipeExclusion_of_hasEuclideanPriceSystem`. Either way, `exists_forall_not_works` finishes. A scratch copy of `Suggested.lean` proves the old statement by one `rcases` and these two `exact`s, with no `sorry` of its own. The declaration is deleted from `Suggested.lean` and 8.7(c) stays in the README.
  - 8.7 "Lean:" line: "… for (b) and `exists_forall_not_works_of_charZero_or` for (c)" → "… for (b); (c) is (b) with 6.2(a) and 6.2(c)".
  - "Formal statements": "8.7(a)–(c)" → "8.7(a) and 8.7(b)", with one clause saying 8.7(c) follows from them.
  - Module docstring: the name is removed from the list, with one sentence saying why 8.7(c) is not restated.
- **a/N01 = b/N01** (section signs). Conventions, "Prices": "(Conventions, 1.2, 1.3, 4.1, 5.1)" → "(its Conventions and §§1.2, 1.3, 4.1 and 5.1)". The five docstrings of `Suggested.lean` that pass a lists now carry the sign: SpectralPointsOfPlacedTensors §1.2, §1.1, §4.1 and §5.1, and ArithmeticTensorPricesPartII §9.3(b), with "README 6.2(a)" in the same docstring. In the module docstring, "SpectralPointsOfPlacedTensors 1.1" → "§1.1". A search of the README and the Lean file for another roadmap's name followed by a bare number found no other case.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| "price input enters only in Layers 4–5, 6.1(d) and 6.2(a)" | each section after Layer 5 | 6.1(a)–(c): stage identities, no strip. 6.1(d): strips (5.1) and 4.4. 6.2(a): strips and 5.4. 6.2(b): `Matrix.rank_map`. 6.2(c): §9.3(b), then (a). 6.3, 7.3 and 8.7: hypothesis RecipeExclusion only. | true, and the list is complete (6.2(c) gets the price system through 6.2(a)) | applied |
| excess of 5.1 needs no grouping | r − l = 3; (a − b)²·bits B = 1000 with bits B ≥ 1000 | r ≠ l and a ≠ b, so the four points are distinct: one leg per site, a `CoordTensor` on a 4-element `Finset`; with legs A, B, A, B its dimensions are #A, #B, #A, #B | true | applied |
| a general layout of 4.2 may need grouping | pair(s, s) in the second Check of 4.2; leg_p carrying A × B in the route of 5.2(ii) | two registers at one site; a `CoordTensor` has one `Fin` index per site, so a product index has to be encoded | true; neither library groups legs (no such declaration in `CoordTensor/Basic.lean`) | applied |
| 8.7(c) = 8.7(b) with 6.2(a), (c) | k = ℚ; k = 𝔽_p with Euc(𝔽̄_p) | ℚ: CharZero ℚ̄, then 6.2(c) and 8.7(b). 𝔽_p: 𝔽̄_p is infinite, then 6.2(a) and 8.7(b) | true; checked in Lean (above) | applied |
| `Coding.Theorem` follows from 8.7(b) field by field | k algebraically closed of characteristic p with RecipeExclusion k; I empty; n depending on C and D | 8.7(b) wants RecipeExclusion(k̄). Here k̄ ≅ k, and 6.2(b) applies in both directions along the isomorphism. Its n depends on (q, #Col, dim C, δ, K₀, n₀) only, so it serves the class's ∃ n after C, D. The class's [Nonempty I] case is part of 8.7(b)'s all-I conclusion | the implication holds; the converse fails (the class is weaker: n after D, I nonempty) | applied |
| QuiverRepresentations §4.1 uses the arrow extension | §4.1 text and needs line on main | "the pinned arrow extension with corner c" and "the pinned classification of extensions with fixed end terms" in the text, and "also the pinned arrow extensions, their classification with fixed end terms" on its needs line; the declaration names appear only in its `### From Tau Ceti` list | true | applied |

The changed text makes no new mathematical claim beyond these rows. No Check or worked example uses an object whose definition changed: no definition changed.

## Checks

- **Elaboration.** `lake env lean` on `packages/RankTestsAndBlockApproximation/Suggested.lean`, run from the content checkout: exit 0. The only output is the nine `declaration uses 'sorry'` warnings, for the nine remaining theorems at lines 224, 232, 367, 372, 378, 392, 436, 607 and 621. No `TauCeti.*` module had to be built.
- **Signatures.** I put `#check @name` for all 59 remaining declarations into one scratch copy of the file and elaborated it once (exit 0). I compared each elaborated type with the worker's list of elaborated signatures. All 59 agree exactly; only `exists_forall_not_works_of_charZero_or` is gone. No binder was lost or changed, since no remaining declaration was edited beyond its docstring.
- **Dependency check:** `depcheck: 63 roadmaps, 226 edges, 0 problem(s)` (no UPWARD, no CYCLE).
- **Sections check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)`
  - `sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Citations (`roadmaps resolve`).** No cross-roadmap citation is unresolved. The three leads in the job's list (`Tuple.ofMatrices`, `Tuple.withOps`, `Vault.Corrects`) are declarations of this roadmap's `Suggested.lean`, confirmed by `#check` above.

## For the maintainer

- `exists_forall_not_works_of_charZero_or` no longer exists. No roadmap on main, no open roadmap pull request and no other board package cites it (`roadmaps grep --fixed`: no match). The package's earlier reports still mention it; they are records and were not edited.
- No section number, layer or other Lean name changed.
- No supplier addition was needed or made; `additions.json` stays `{"additions": []}` and `plan.json` is unchanged.
- No source was fetched and nothing was added to `needs-references.toml`. The two sources already in the manifest (OAI26lib, OAI26TCD) were enough; only OAI26lib's `Theorem.lean` (lines 33 and 130–139) was reread.
- Ownership: the repair states no new construction. The supplier texts used, SpectralPointsOfPlacedTensors §1.1 at its open head and QuiverRepresentations §4.1 on main, were read at those copies.
- No passage of the reviews or of the files read was suspicious.
