# Review of DirectSummandsAndBigCohenMacaulay (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 README lines changed since `54e27d9`, together with the pull request's title and description. The three small corrections of the previous review are repaired: §6.5 now takes a regular system of parameters of B′, the Layer 6 and Layer 7 Dependencies and the SchemeAndStackFoundations contract follow the *Needs:* lines, and the description names both open pull requests that conflict in this README. The title and the description agree with the folder's change against `main` and with this head. There is no finding and no small correction; one format note remains, not blocking, and nothing is left for a human to decide.

## N01 — The README still cites sources by line numbers of a text extraction

For example "STACKS line 4671 in the commutative-algebra text" in the Conventions (line 33) and "ANDRE18B line 643" in §4.1 (line 611); there are about seventy such references. A reader holding the paper cannot resolve them; a printed locator stands beside each, so they could be dropped. §§6.5 and 7.9 cite by number and page only.

## Previous findings

The previous review raised no finding (R-numbered); its small corrections and format note are accounted for.

- C01 (§6.5, generators of the maximal ideal) — repaired: "let y₁, …, y_d be a regular system of parameters of B′" (line 1072).
- C02 (description silent on #4629) — repaired: the notes say that #4628 and #4629 "carry one and the same text of its README, and each conflicts with this pull request there in two places, the *Needs:* lines of §6.1 and §6.2".
- C03 (Dependencies and contract behind the *Needs:* lines) — repaired: Layer 7 lists "SchemeAndStackFoundations §§0.11, 2.6, 2.7, 2.18, 2.19, 4.11"; the contract says "Section 4.11 supplies modifications and strict transforms"; Layer 6 lists PerfectoidSpaces §P0.
- N01 (extraction line numbers) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.5, y a regular system of parameters of B′ | B′ = ℤ_p⟦T⟧; B′ = ℤ_p⟦T,U⟧/(T²−TU+p); old readings (T,T), (p,T,U) | ℤ_p⟦T⟧: dim 2, y = (p,T), d = 2. Ramified: p ∈ m², m = (T,U), d = 2. (T,T) and (p,T,U): not regular systems, now excluded | d = dim B′ forced; one tower up to the choice of y | none |
| §6.5 unramified B′ against the supplier tower | B′ = W(k)⟦T⟧, y = (p,T), stage j | adjoins `p^{1/p^j}` besides ζ and `T^{1/p^j}`: stage ring O_L⟦`T^{1/p^j}`⟧ with L = K₀(ζ, `p^{1/p^j}`), free over B′; mapping clause still needs β(T_i) among the h_s only | consistent with flatness | none |
| §7.9 *Needs:* against Layer 7 Dependencies and the contract | items of the *Needs:* line of §7.9 (line 1297) | *Needs:* AdicCoefficientsAndComparisonsPartII §0.6, SchemeAndStackFoundations §4.11; Dependencies list both; §4.12 remains only in the prose of §7.9 and in the contract, as the Noetherian case | lists agree | none |
| §6.5 *Needs:* against Layer 6 Dependencies | four items of line 1080 | normalized kummer tower, kummer almost faithful flatness, flat integral model (all §RA.5, listed as §RA.5 items) and PerfectoidSpaces §P0, now listed | lists agree | none |

The rows of the previous review, of `54e27d9`, and of the reviews before it, for untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies | PerfectoidSpaces §P0 (almost algebra lower shriek shriek) | yes, P0 unit *almost-algebra-lower-shriek-shriek* on main | yes: the left adjoint `B ↦ B_!!` of almostification on algebras, used by §6.5 | added to the list |
| Layer 7 Dependencies | SchemeAndStackFoundations §4.11 | yes, `### 4.11 Modifications and strict transforms` on main | yes: modifications and the strict transform along a modification with a chosen dense open | replaces §4.12 in the list |
| SchemeAndStackFoundations contract | SchemeAndStackFoundations §4.11, §4.12 | yes, `### 4.11`, `### 4.12` on main | yes: §4.11 as above; §4.12 generic flatness, flattening and domination (Noetherian) | clause on §4.11 added |

- Source locators checked at the text, 1: ANDRE18B Remarques 2.6.1(4), printed pp. 82–83 (ANDRE18B lines 575–586), for the changed sentence of §6.5; the remark names a ramified complete regular local ring with perfect residue field and fixes no generators, so the new wording contradicts nothing there. No target of the seeded sample lies in the changed passages.
- Cross-roadmap citations resolved, 3 (the table above), all on `main` at `4fc001a`; SchemeAndStackFoundations and PerfectoidSpaces are not changed by this pull request.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/Suggested.lean` gives ten `declaration uses sorry` warnings (lines 88, 99, 108, 115, 124, 131, 149, 166, 219, 228) and nothing else; the file is unchanged since `54e27d9`.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base `2c00ae5` the folder changes README.md only (59 insertions, 29 deletions); three headings added (§6.5, §7.9, the AdicCoefficientsAndComparisonsPartII contract), none removed or retitled; no layer added, removed or reordered. Outside the pull request's ten folders the diff against `main` is empty.
- The pull request's text against the head: main's README declared four gaps (ramified several-element Kummer flatness, common Cohen extension, parameter systems, modification domination over quasi-compact quasi-separated bases). The description accounts for all four: the table of new units gives DeformationAndDerivedPatchingAlgebraPartII §K0.8 for this roadmap (cited at head in §0.4 and §4.7), and "3 declarations stated by their consumer" names §6.1, §6.5 and §7.9 with their suppliers, none of which this pull request changes. "Ten README files" and "Every cited roadmap is on `main`" hold. A trial merge of this README with the live heads of #4628 (`f5fdcf5`) and #4629 (`1a9bcd5`) at their common base `8703658` gives two conflicts each, in the *Needs:* lines of §6.1 and §6.2, as the notes say. The title counts 15 closed declarations, 9 of the 13 in the area and 6 of QWittVectors, as the description sets out.
- Overlap check: read PerfectoidSpacesPartII, PerfectoidQuotientsPartII, DeformationAndDerivedPatchingAlgebra; nothing shared. As in the previous review: PerfectoidSpacesPartII Layer 5 owns the flatness theorem over W(k)⟦T⟧ with one g and §6.5 only the ramified several-element extension; SchemeAndStackFoundations §4.12 owns domination for Noetherian schemes and §7.9 only the quasi-compact quasi-separated case. No id this README cites is dropped by an open pull request, and this pull request drops none.
- Source independence: changed passages only; 1 passage (the changed sentence of §6.5) compared with 1 source (ANDRE18B), none shared; largest share ANDRE18B; no layer added, removed or reordered, so contents were not compared again.
- Research link: Layers 2–7 state André's direct summand and big Cohen–Macaulay existence theorems (André 2018), Bhatt's perfectoid proof and derived variant (Bhatt 2018), Heitmann–Ma weak functoriality (2018), and R⁺ results used by Bhatt–Ma–Patakfalvi–Schwede–Tucker–Waldron–Witaszek (2020); rests on the README's sources ANDRE18B, BHATT18, HEITMANNMA18, BMPSTWW.

## Not verifiable

- HH95, HH92 and BH93 are recorded as uncertified and cited by locator only; no changed passage cites them.
- The description was read as far as its quotation reaches (into the generated merge-order block); what follows the cut was not checked.

## Source issues

- none

## For the human reviewers

- none
