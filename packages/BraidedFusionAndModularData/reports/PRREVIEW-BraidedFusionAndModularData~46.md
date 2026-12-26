# Review of BraidedFusionAndModularData (pull request #6845 at 9958aa8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `99b4b78`. The change hands the rigid structure of the relative centre in 5.2 to OcneanuRigidity §1.9 and builds on the relative centre the pinned Tau Ceti already has; §1.9 exists only at the head of the open revision of OcneanuRigidity (#6725), where it states what 5.2 uses, and the description says that #6725 merges first. No finding. There are two small corrections and one format note, none blocking; one point of merge order is left for the human reviewers.

## C01 — The sentence of 5.5 that points to the Lean statement names it `D″ = D`, but in this section's letters the theorem is `E″ = E`

In 5.5 (line 294) the README still says "Suggested.lean states the nondegenerate case `D″ = D` as `Layer5.centralizer_centralizer`". In 5.5 the ambient category is `D` and the tensor full subcategory is `E`; the sentence above it reads "nondegenerate D gives E''=E", and the Lean theorem concludes `centralizer (centralizer E) = E`. In the README's lettering `D″ = D` is the trivial statement about the whole category. Write `E″ = E`.

## C02 — Section 5.2 calls the relative centre "native" without naming the declaration, so a reader cannot tell what the library supplies from what 5.2 still constructs

5.2 (line 275) says "use the native relative centre of the inclusion S→C", and its `*Needs:*` line and the paragraph "From Mathlib and Tau Ceti" name no relative-centre declaration. At the pin the object is `CategoryTheory.Functor.RelativeCenter` in `TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`, with its monoidal structure and the faithful monoidal `forget`; the same folder's `RelativeCenter.ofCenter F` is the functor `Z(S) → Z(F)` induced by `F`, not the restriction `Z(C) → Z(S;C)` that 5.2 constructs, and the pin has no dual on the relative centre. Naming `CategoryTheory.Functor.RelativeCenter` (Tau Ceti) on the `*Needs:*` line of 5.2 and in the supplier paragraph would settle it.

## N01 — The Lean pointer of 5.5 has no blank line before the `Source:` line

Lines 294–295 still render as one paragraph ("… `Layer5.IsTensorFull`. Source: S Theorem 4.9 …"); a blank line, or moving the pointer after the `*Needs:*` line, would keep the source line readable.

## Previous findings

- C01 — not repaired: "Suggested.lean states the nondegenerate case `D″ = D` as `Layer5.centralizer_centralizer`" (line 294); written again as C01.
- C02 — repaired: the description reads "conflicts textually with #6418, #6759, #6762 and #7707 in BraidedFusionAndModularData; whichever merges later is rebased on what merged before, and Layer 5 keeps its number".
- N01 — not repaired: the pointer sentence and the `Source:` line of 5.5 are still one paragraph; written again as N01.

The previous report had no finding (R).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.2, rigid structure of `Z(S;C)` taken from OcneanuRigidity §1.9 (at the head of #6725) | `S = C`; `S` = sums of `𝟙`; trivial reps inside `Rep(C₂)`, sign character | `Z(C;C) ≃ Z(C)` by the pinned `centerEquiv`, duals with mated half-braidings. Half-braidings against `𝟙` forced by the unit law: `Z(S;C) ≃ C`, rigid as `C`. Dual of sign is sign, pairing the ordinary one | §1.9's hypotheses (rigid `A`, monoidal `B` stable under both dualities) hold for a tensor full `S ⊆ C` | none |
| §1.9 mate for the right dual `R = Xᘁ`, convention `β U : X ⊗ F U ≅ F U ⊗ X` | types of the chain | `R⊗Y → R⊗Y⊗X⊗R` (η of `X,R`), `→ R⊗X⊗Y⊗R` (σ_Y⁻¹ : `Y⊗X → X⊗Y`), `→ Y⊗R` (ε : `R⊗X → 𝟙`) | composable; direction agrees with the pinned `RelativeHalfBraiding` | none |
| 5.2, `FPdim Z(S;C) = FPdim(S)FPdim(C)` (unchanged, depends on the changed carrier) | `S = Vec`; `S = C`; `Rep(ℤ/p)` in characteristic `p`, `S = C` | `1·FPdim(C)` and `Z(Vec;C) ≃ C`; `FPdim(C)²` and `Z(C)`; `p·p` | holds on each | none |
| 5.2, "construct the restriction Z(C)→Z(S;C)" against the pin | pinned `RelativeCenter.ofCenter F` for `F : S → C` | source `Center S`, target `Z(F)`: it is `Z(S) → Z(S;C)`, not the restriction | restriction is not at the pin; constructing it here duplicates nothing | none (C02 asks for the name) |

The rows for the other statements stand as in the previous review, of `99b4b78`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | OcneanuRigidity §1.9 | at the head of #6725 only (main has 1.1–1.8) | yes | left and right duals, evaluations and coevaluations on the relative centre of a rigid inclusion, by mates; no fusion, linearity or finiteness assumed; the description declares the order |
| 5.2 | FiniteTensorAndExactModuleCategories §§0.3–0.5, 2.1–2.2 | yes, on main | yes | unchanged; headings 0.3, 0.4, 0.5, 2.1, 2.2 present under their ids |
| 5.2 | TensorMoritaAndCentres §§1.1–1.2, 2.2, 3.1 | yes, on main | yes | unchanged; headings 1.1, 1.2, 2.2, 3.1 present under their ids |

- Source locators: the change adds none; [EGNO] Theorem 7.17.4, on the changed `Source:`-adjacent passage of 5.2, is at its number (EGNO line 8549). The seeded sample falls in the change only at 5.2, whose locators are unchanged.
- Library declarations opened at the pin: `CategoryTheory.Functor.RelativeHalfBraiding`, `RelativeCenter`, its `MonoidalCategory` instance and `forget` (`TauCeti/CategoryTheory/Monoidal/Center/Relative/Basic.lean`); `RelativeCenter.ofCenter`, `centerEquiv` (`.../Relative/Functoriality.lean`); no exact pairing or rigid instance on the relative centre in that folder.
- Cross-roadmap citations resolved: 3 (table above). OcneanuRigidity, on main and at the head of #6725, cites no section of this roadmap: no cycle.
- Automatic checks: the dependency check gives `depcheck: 154 roadmaps, 796 edges, 0 problem(s)`. The section check gives `UNRESOLVED: TauCetiRoadmap/BraidedFusionAndModularData/README.md:277: OcneanuRigidity §1.9: not in the README` and `sections: 1 finding(s) against bca30b5814e4 (CYCLE, UNRESOLVED and HELD block)`; see the line on checks set aside. No change outside the pull request's two roadmap folders and its fingerprint record.
- Elaboration: `Suggested.lean` (unchanged since `99b4b78`) elaborates with `sorry` as its only warning (16).
- Fingerprints: 14 units recorded `editorial`; the change since the merge base still touches no line of Layers 0–3, so the kind is right for each.
- Pull request text: title and description agree with this head (seven Layer 5 targets, arbitrary characteristic, the §5.5 Lean statement, §5.2's use of OcneanuRigidity §1.9 and the order after #6725, the four conflicting pull requests).
- Overlap check: read PivotalSpherical, ConcreteFusionCategories, TensorMoritaAndCentres, and OcneanuRigidity at the head of #6725; the duals on the relative centre are owned by OcneanuRigidity §1.9 and cited here, nothing else shared.
- Filed text: none found.

Source independence: 3 passages compared (changed passages only: the Summary sentence, the opening of 5.2, the paragraph "From OcneanuRigidity"), with the text of OcneanuRigidity §1.9 and [EGNO] Theorem 7.17.4; none shared; the change adds no locator; largest share S, 17 of 27 Layer 5 locators, as before; arrangement not compared again (no layer added, removed or reordered).

Research link: Layer 5 states the nonsemisimple factorizability and double-centralizer theorems of Shimizu (2019) and the modular decomposition theorems of Laugwitz–Walton (2022), which the latter use to build non-semisimple modular categories from relative centres; rests on the README's sources, both read.

Scope: mainstream mathematics — the added targets are stated in K. Shimizu, Adv. Math. 355 (2019) 106778, and R. Laugwitz, C. Walton, Int. Math. Res. Not. 2022 (20), 15826–15868 (both venues verified in Crossref metadata), with EGNO, AMS Math. Surveys Monogr. 205 (2015), for the fusion case.

## Filed text

Filed text: none found.

## Not verifiable

- Shimizu's Lemmas 2.2, 2.3 and 4.5–4.7, cited on the unchanged `Source:` line of 5.2, were not read again in this round; they stand as checked in the previous review.

Automatic checks set aside as false positives: the section check — it reports the citation of OcneanuRigidity §1.9 on the needs line of 5.2 as unresolved because it reads OcneanuRigidity as main has it (sections 1.1–1.8); section 1.9 exists at the head of the open revision of OcneanuRigidity in #6725, I read it there and it states the duals 5.2 uses, and the description of this pull request declares that #6725 merges first.

## Source issues

- none

## For the human reviewers

- Merge order: 5.2 (README line 277) cites OcneanuRigidity §1.9, which only the open revision #6725 defines (main has 1.1–1.8). This pull request must not merge before #6725; until then the citation resolves nowhere on main.
