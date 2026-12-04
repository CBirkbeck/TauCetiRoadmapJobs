# Review of AbelianVarietiesOverFiniteFields (pull request #3391 at 95402ac)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the four lines changed since `f11fdd6`, all in one bullet of the supplier contracts, which now credits the trace-dual definition of Gorenstein orders to the Tau Ceti file that has it and no longer to GlobalNumberFields Layer 11; the new sentence is true at the pin and its "named above" resolves. The three small corrections of the previous review are repaired, and the pull request's title and description agree with this head in everything they say about this folder and about the size of the change. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- The previous review, of `f11fdd6`, had no finding (R01, …), so there is none to account for. Its three small corrections:
- C01 — repaired: the description now reads "It changes three `Suggested.lean` files", naming `LinearFormsInLogarithms`, `ExpanderGraphs` and `LocalVariationalFieldTheory`; the diff against the merge base changes exactly those three Lean files.
- C02 — repaired: the description now reads "a human should read the diff (21 files)"; the diff against the merge base is 21 files (18 READMEs, three `Suggested.lean`).
- C03 — repaired: README lines 2440–2441 now read "the Gorenstein orders of that layer, defined in Tau Ceti by invertibility of the trace dual (`Orders/Gorenstein.lean`, named above)". No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed bullet (README l.2439–2441): Gorenstein orders "defined in Tau Ceti by invertibility of the trace dual" | Pinned `TauCeti/NumberTheory/NumberField/Global/Orders/Gorenstein.lean`; archived GlobalNumberFields Layer 11 | Pin header: `IsGorenstein` = trace dual invertible; `traceDual` on `Submodule.traceDual ℤ ℚ 1`. Layer 11 names Gorenstein orders (its l.588, 626), no trace dual | sentence true; attribution now correct | none |
| "named above" in the same bullet | README "From Tau Ceti" contract | l.2326–2327 name `…/Orders/Gorenstein.lean` with `NumberFieldOrder.traceDual`, `NumberFieldOrder.IsGorenstein`; l.2331 the quadratic case | resolves | none |
| 8.4 definition the bullet cites (`IsGorenstein`, Suggested l.110), positive instance | `Λ = ℤ[√5]` in `ℚ(√5)` | Gram of `1, √5` is `diag(2,10)`; `Λ^∨ = ½ℤ + (√5/10)ℤ = (1/(2√5))Λ`, principal, invertible | Gorenstein, agrees with the quadratic theorem cited at l.2331 | none |
| Same definition, negative instance (tells trace-dual invertibility from "every order") | `Λ = ℤ + p𝓞_K`, `K` cubic, `𝔪 = p𝓞_K` | `Λ^∨ = {x ∈ p⁻¹𝓞^∨ : Tr x ∈ ℤ}`, index `p` in `p⁻¹𝓞^∨`; `𝓞Λ^∨ = p⁻¹𝓞^∨`, so `𝔪Λ^∨ = 𝓞^∨`; `[Λ^∨ : 𝔪Λ^∨] = p³/p = p²`, dimension 2 ≠ 1 | not Gorenstein, by 8.4's local criterion; consistent with Layer 11's non-Gorenstein cubic order | none |

The rows of the previous review for untouched statements stand as in that review, of `f11fdd6`.

- Source locators checked against the text: none; the changed passage is a supplier-contract bullet with no source locator, and no target of the seeded sample lies in it or cites it.
- Library declarations opened at the pin: Tau Ceti `NumberTheory/NumberField/Global/Orders/Gorenstein.lean` (header, `traceDual`, `IsGorenstein`, `isGorenstein_of_finrank_eq_two`).
- Cross-roadmap citations resolved: the bullet's link `../../Completed/GlobalNumberFields/README.md`, present at this head, Layer 11 with its Gorenstein text.
- Record: the folder's change against the merge base `e4921d5` is 3 insertions and 3 deletions in that one bullet; no heading, layer, item or Lean declaration removed, added or restated.
- Overlap check: read CurvesOverFiniteFields, QuaternionArithmetic, AbelianSchemesAndArithmeticModuliPartII; nothing shared beyond what the previous review recorded (orders of number fields and their `IsGorenstein`: owner GlobalNumberFields Layer 11 with its Tau Ceti realisation, cited here; Gorenstein orders in étale algebras: owner this roadmap 8.4; Gorenstein and Bass orders in quaternion algebras: owner QuaternionArithmetic, cited in this README's scope). No open pull request changes this roadmap and no id is dropped.
- Dependency check on this head: `depcheck: 22 roadmaps, 106 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: every check passed in the worker's run, including the targeted build. Elaboration with `lake env lean` at this head: four `declaration uses sorry` warnings (lines 38, 89, 115, 148) and nothing else. `Suggested.lean` is unchanged since `f11fdd6`, so no `#check` comparison or one-tactic probe was repeated.
- Pull request text: title and description read against the diff from the merge base (21 files, 139 insertions, 153 deletions). Confirmed: 18 READMEs; three `Suggested.lean` files with the changes it names (the restatement of §3.1 removed and `NumberField.one_le_norm_mul_house_pow` imported and pinned; one comment line; `realField_descent` and `realField_finrank` removed); 20 links moved to `Completed/`, distributed 3, 1, 1, 3, 1, 1, 1, 9 as its S7 row says; one link in this folder; the S7 sentence on this folder's Gorenstein bullet matches lines 2439–2441; nothing changed outside `TauCetiRoadmap/`. No sentence contradicted, no change of this folder unstated.

Source independence: changed passages only; 1 passage compared (the supplier-contract bullet, which names a library file and a supplier layer and carries no source wording or locator) with 0 sources, none shared; arrangement not compared (no layer added, removed or reordered); largest share of locators by the References list: `hnr2009` and the two Marseglia papers.

Research link: The headlines are Waterhouse's elliptic trace list (Waterhouse 1969) and the classification of isomorphism classes in an isogeny class by ideals of orders, via Deligne (1969), Centeleghe–Stix (2015) and Marseglia (2020, 2021), the invariants of the LMFDB section `av.fq`; rests on the README's Summary and References.

## Not verifiable

- No source text was re-read: no locator lies in or depends on the changed passage.
- The description's claims about the mathematics of other folders (for example the restated targets of `SatoTateGroups` §8.2 and `LocalVariationalFieldTheory` §4.1) were not checked here beyond the file and declaration counts; each of those folders has its own review. The description as quoted is cut after the start of its S5 item; what follows was not read.

## Source issues

- none

## For the human reviewers

- none
