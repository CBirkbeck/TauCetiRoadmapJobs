# Review of ModularityAndLanglandsExtensionsPartII (pull request #5289 at 82c8fb4)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `e8a2a56`, so this round read the pull request's title and description against the folder's change (57 lines of the README against `main`: the gap for Artinian crystalline quotients in §§9.2 and 12.2 becomes a citation of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43, with PadicHodgeTheory §§3.1–3.2 cited for crystallinity and weights). Nothing in the title or the quoted description is contradicted by this head, and the two supplier sections still state what §§9.2 and 12.2 use. There are no findings, one small correction (three gaps the roadmap already had on `main`) and one format note, both carried from the previous review and neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: three supplier gaps that `main` already had are still declared

In the README's supplier contracts under GlobalGaloisDeformations, DeformationAndDerivedPatchingAlgebra and CompletedCohomologyAndLocalGlobalCompatibility (lines 2496, 2505 and 2635), and in the sections that use them (§6.9, §§9.5–9.7, §§12.3 and 12.6), three inputs are still described only as what a supplier "must provide": the Taylor–Wiles prime selection for the tensor product, the simultaneous patching with the formal torus action, and the Steinberg-detection inputs of §6.9. No roadmap states them, so an implementer of those sections has nothing to cite.

The repair is the one this pull request applies to the fourth gap: state each as a new section at the end of the layer its contract names (GlobalGaloisDeformations Layer G7, DeformationAndDerivedPatchingAlgebra Layer 6, and the layer of CompletedCohomologyAndLocalGlobalCompatibility that holds §0.7) and cite it, or state here whichever is special to this roadmap. The text predates this pull request; a separate one may do it.

## N01 — The proof sketches of 9.2 (line 272) and 12.2 (line 1189) still point to "FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4, supplier contracts" for the surjection `L ↠ A²`, while their *Needs:* lines name §R07.4.43. Naming §R07.4.43 at the claim would take the reader straight to the statement.

## Previous findings

The previous report, of `e8a2a56`, had no finding (no R-numbered remark). Its two non-blocking remarks:

- C01 — not repaired: lines 2496, 2505, 2635 still open "What … must provide (gap:tensor-taylor-wiles-primes / gap:formal-torus-patching / gap:drinfeld-steinberg-detection)". Written again as C01.
- N01 — not repaired: lines 272 and 1189 still read "(FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4, supplier contracts)". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.2 sketch: `L ↠ A²`, `L` crystalline of weights `{0, 1}`, cited to §R07.4.43 (statement the changed text cites) | `𝒢 = μ_p × ℤ/p` in `H = μ_{p^∞} × ℚ_p/ℤ_p`; `𝒢 = 0`; `p = 2` | `L = Hom(T_pH, ℤ_p) = ℤ_p(−1) ⊕ ℤ_p`: weights `{−1, 0}` for `HT(χ_cyc) = +1`, `{1, 0}` for `HT(ε) = −1` (README line 286); `0 ↠ 0`; supplier has no condition on `p` | true |
| §9.2: `Sym^{n−1} L` crystalline, weights in `[0, n − 1]`, cited to PadicHodgeTheory §§3.1–3.2 | `n = 1, 2, 3` | `{0}`; `{0,1}`; `{0,1,2}`; §3.1 gives admissibility of symmetric powers and quotients, §3.2 pairwise addition of weights | true |
| §12.2: tensor with a fixed semistable lattice, weights pairwise sums | `s` of weights `{0, 2}` | `{0,1} + {0,2} = {0,1,2,3}`; §R07.4.43(iii) with `M′ = L′` gives the surjection | true |
| Description: "Citations in 13 consumer roadmaps" | consumers named in its table of new units and its bullets | 13 counted, this roadmap among them with §R07.4.43 | agrees |
| Description: "32 + 2 + 2 + 5" against the title's 41 | sum | 41 | agrees |
| Description: "24 README files" | folders the pull request changes | 24, this one included; here only the README changes (34 insertions, 23 deletions), no Lean declaration | agrees |
| Description: "No existing statement of a supplier is moved or renumbered" (as it bears on this folder) | headings and layers, merge base against head | 0 headings removed or added; 6 layers on both sides | agrees |

The rows of the previous review for the untouched statements stand as in that review, of `e8a2a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.2 (sketch, *Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43 | yes, added by this pull request; unchanged since `e8a2a56` | yes | (i) embedding in `H[pⁿ]`; (ii) `L ↠ M`; (iii) symmetric powers and tensor with a fixed lattice |
| §9.2 (*Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 | yes | yes | as in the previous review |
| §§9.2, 12.2 (sketch, *Needs:*), Layers 9 and 12 Dependencies, supplier contracts | PadicHodgeTheory §§3.1–3.2 | yes, `main`; the two sections are unchanged since `e8a2a56` | yes | admissibility under tensor, symmetric powers, quotients; weights add |
| §12.2 (*Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.20, R07.4.43 | yes | yes | (iii) with `M′ = L′` |
| §§9.2, 12.2 (unchanged items) | ArithmeticGaloisRepresentations §7.1; LocalGaloisDeformationRings §§8.12, 8.14; PotentialAutomorphyInfrastructurePartII Layer 9 | yes | yes | as in the previous review |

- Change since `e8a2a56`: 0 lines in the folder. Of the suppliers the changed passages cite, FiniteFlatGroupsAndIntegralPadicHodgeTheory changed in §R07.4.15 and two reference passages, PadicHodgeTheory gained §§4.6 and 8.4 from `main`; §R07.4.43 and §§3.1–3.2 were read again at this head and are as before.
- Changes outside the pull request's own 24 folders, against `main`: none.
- Source locators: none of the 15 seeded targets lies in a changed or affected passage; none was read again this round.
- Dependency check: `depcheck: 36 roadmaps, 172 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: exit 0; the only warnings are `declaration uses sorry` at lines 103 and 123. Four elaborated signatures, none lost a binder.
- Automatic checks: all passed; the note on the bare `import Mathlib` is not a remark; the three inherited gaps are C01.
- Pull request text: title and quoted description read against this head; no sentence is contradicted. The visible part gives this roadmap §R07.4.43 in the table of new units; the added citations of PadicHodgeTheory §§3.1–3.2 are, by the previous review, in a later paragraph that lies past the cut.
- Overlaps: the other open pull requests touching this folder conflict with this one only in other folders or merge cleanly; no cited id is dropped; the id three pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3; the second to merge renumbers its addition and its citations) is not cited by this roadmap.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the objects the change touches (quotients of crystalline lattices onto finite flat torsion representations; crystallinity and weights of symmetric powers and tensor products) are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43 and PadicHodgeTheory §§3.1–3.2 and are stated in none of the three; nothing shared.

Source independence: changed passages only. No passage changed since `e8a2a56`, so none was compared this round; the previous review compared 4 passages with 2 sources (nt21b, nt26), none shared; largest share nt26, as on `main`; no layer is added, removed or reordered, so the contents were not compared again.

Research link: §§9.2 and 12.2 are Lemma 2.2 of Newton–Thorne (2021, part II) and Lemma 4.2 of Newton–Thorne (2026), inputs to the patching behind their symmetric power functoriality for holomorphic and Hilbert modular forms, which Layers 13–14 state. Rests on nt21b and nt26 as read.

## Not verifiable

- The description beyond the point where its quotation is cut: not read this round, so its later paragraphs (among them the one on citations added beyond a gap, and the merge order) were not checked against this head.
- bbm82 Théorème 3.1.1: settled as uncertified, cited by its locator alone.
- Whether the journal pagination of nt21b and nt26 agrees with the pages cited: only the cached texts were read, in the previous review.

## Source issues

- **Misprint** in nt26 at the proof of Lemma 4.2, printed p. 28: the source says the tensor with the restriction of `s` and the character lies in a lattice of a crystalline representation; it should be semistable, since hypothesis (12) lets `σ_v` be ramified Iwahori-spherical at `v ∣ p` outside `Σ_p`; affects nothing.

## For the human reviewers

- none
