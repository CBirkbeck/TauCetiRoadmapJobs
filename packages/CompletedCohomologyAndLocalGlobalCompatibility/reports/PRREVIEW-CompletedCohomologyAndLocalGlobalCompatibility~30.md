# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `dee488e`: seven `*Needs:*` lines (§§2.5, 3.1, 3.2, 3.3, 3.8, 4.10, 5.7) now cite IntegralHeckeAndGaloisDeterminants by the ids its headings carry (`§3a.1`, `Layers 0–1`), a change that came with the merge of `main`. Each new citation resolves to a heading of that roadmap that states what the section uses, and the title and description agree with this head. No finding and no small correction; one carried format note, not blocking. Nothing is left for a human to decide.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2437, and the source line, line 2446), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `dee488e`) had no finding and no small correction. Its one remark:

- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "EP, Lemmas 2.3, 2.5, 2.6, 2.8 with its proof, 2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §2.5 `*Needs:*`: IntegralHeckeAndGaloisDeterminants §3a.1 (rank-two modular normalization), formerly "IHG.3" | the newform of level 11, `k = 2`, ω trivial, at `ℓ = 2` (`a_2 = −2`) and at the README's `ℓ = 5` (`a_5 = 1`) | §3a.1: `X² − a_ℓX + ω(ℓ)ℓ^{k−1}` = `X² + 2X + 2`; `X² − T_1X + ℓT_2` with `T_1 = −2`, `T_2 = ω(2)·2⁰ = 1` = `X² + 2X + 2`. At 5: `X² − X + 5`, the polynomial of the worked example of §2.5 | agree; the labelled statement is inside §3a.1 (before §3a.2) | none |
| §3.3 `*Needs:*`: IntegralHeckeAndGaloisDeterminants Layers 0–1, formerly "IHG.0–IHG.1"; statement (a) `φ_Σ(ℓ⁻¹ det ρ^u(Frob_ℓ)) = D_ℓ` | same form, `ℓ = 2` | `det ρ(Frob_2) = ω(2)·2^{k−1} = 2`; `ℓ⁻¹·2 = 1 = T_2 = D_2`; the wrong reading `det = D_ℓ` would give `1 ≠ 2` | agree with §3a.1's `ℓT_2` constant term | none |
| §§3.1, 3.2, 3.8, 4.10, 5.7 `*Needs:*`: "Layers 0–1" | headings of the cited roadmap at this head | Layer 0 "polynomial laws, determinants and invariant evaluations" (§§0.1–0.7); Layer 1 "Cayley–Hamilton algebras and reconstruction" (§§1.1–1.7); §3.2's gloss "laws and reconstruction" names exactly these two subjects | agree | none |
| Title: "Close 47 declared supplier gaps" | distinct gap tokens of each changed README at the new merge base that the head lacks | 12 + 2 + 13 + 3 + 3 + 4 + 8 + 2 = 47, in 8 READMEs | agree | none |
| Description: "#4355, #4396 and #4628 are on `main`, which is merged into this pull request" | the head's history; state of #4628 | the head is a merge of `main` at `66d1f26`, which contains #4628; #4628 merged | agree | none |
| Description: conflicts with #5337 and #4629 | trial merges of this head with each head | #5337: conflicts in EllipticCurveModularityPartII and KatoEulerSystems only (it changes this folder by 12 lines, without conflict); #4629: ComplexMultiplicationAndExplicitReciprocity only | agree with the description's sentences | none |
| Description: "README files (24) and four Lean files" | files changed against the new merge base | 28 files: 24 `README.md`, 4 `Suggested.lean`, all in the folders the pull request names as its own | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `dee488e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.5 | IntegralHeckeAndGaloisDeterminants §3a.1 | yes, on main | yes: the labelled statement "Rank-two classical modular-form normalization" for `k ≥ 2`, `ℓ ∤ Np` | citation changed this round |
| §2.5 | ModularCurvesPartII §§10.3–10.4, 14.5 | yes | yes (headings: compactified map comparison, Hecke normalization and descent, Hecke-equivariant weight-two Shimura isomorphism) | unchanged citation; heading resolved |
| §2.5 | AutomorphicGaloisRepresentations §§1.5, 4.3 | yes | yes (rank-two newform realisation; Hecke versus Langlands normalization) | unchanged citation; heading resolved |
| §3.1 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, on main | yes: determinant laws (Layer 0), Cayley–Hamilton reconstruction (Layer 1) | citation changed this round |
| §3.1 | CompletedCohomologyPartII §§8.10, 8.11, 8.12, 8.15 | yes | yes (completed derived Hecke algebra, semilocal product, residual projectors, residual labels) | unchanged; heading resolved |
| §3.1 | ModularCurvesPartII §§14.6, 14.7, 14.15 | yes | yes | unchanged; heading resolved |
| §3.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1, §4.2 | yes | yes: laws and reconstruction; §4.2 "Finite-quotient witnesses and interpolation" | Layers 0–1 changed this round |
| §3.2 | AutomorphicGaloisRepresentations §§6.8, 6.9, 6.10 | yes | yes | unchanged; heading resolved |
| §3.2 | ArithmeticGaloisRepresentations §5.10 | yes | yes (Carayol's lemma) | unchanged; heading resolved |
| §3.3 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes | yes | citation changed this round |
| §3.3 | LocalGaloisDeformationRings §§F.1.9–F.1.10, F.2.4–F.2.5, F.2.8, F.2.11 | yes, at this head | yes (determinant deformations, universal lift and ring, determinant map isomorphism, pseudodeformation rings) | unchanged; heading resolved |
| §3.3 | AutomorphicGaloisRepresentations §4.4 | yes | yes (all-Hilbert compatibility away from λ) | unchanged; heading resolved |
| §3.8 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes | yes | citation changed this round |
| §4.10 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes | yes | citation changed this round |
| §4.10 | PadicLocalLanglandsForGL2Qp §§2.2–2.3, 5.1, 5.6, 5.12 | yes | yes (blocks, block-centre map, Kisin rings from the classical correspondence) | unchanged; heading resolved |
| §5.7 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes | yes | citation changed this round |
| §5.7 | GL2ModularityLifting §10.1 | yes, at this head | yes (Pan's nice Hecke prime) | unchanged; heading resolved |
| §5.7 | LocalGaloisDeformationRings §8.5 | yes, at this head | yes | unchanged; heading resolved |
| §5.7 | DeformationAndDerivedPatchingAlgebra §§6.1, 6.4 | yes, at this head | yes (near faithfulness; descent from a patched module) | unchanged; heading resolved |
| §5.15 | ArithmeticGaloisDuality §D7.5 | yes, on main | yes | as in the previous review |
| §5.15 | LocalGaloisDeformationRings §§1.18, 3.4 | yes, at this head | yes | as in the previous review |

- Source locators checked against the text: 2. Of the fifteen sampled targets only §3.3 lies in a changed passage (its `*Needs:*` line); its source line was reread: trace generation of `R_{ρ̄,Σ}` after Remark 5.2.3 (EM11 line 2482, page 47) and diagram (5.2.6) (EM11 line 2519, page 48). The README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged and states no theorem with `sorry` that the change touches.
- Cross-roadmap citations resolved: 34 section ids and 2 layers in the seven changed `*Needs:*` lines, each a heading at this head; the cited supplier text was opened for the four changed citations.
- The seven changed lines are identical to `main`'s: against the new merge base the folder differs by the same 70 insertions and 5 deletions as before (§§5.13–5.15, two supplier-contract subsections, three sentences of §5.1). The proof routes of §§3.2 and 3.3 and the supplier table still write "IHG.0–IHG.1", as on `main`; the cited roadmap uses those names for its layers, so both forms resolve.
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled.
- Changes outside the folder against the merge base: 27 files in the 23 other folders the pull request names as its own; none elsewhere. The files changed since `dee488e` outside those folders are `main`'s, brought in by the merge.
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. A rerun for this folder alone reports only the pull request's other folders as changes outside it; they are the pull request's own. Elaboration of `Suggested.lean`: exit 0, no output. Pull request text: title and the description's prose read in full on the live text (34,914 characters); it has no summary block.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the change touches no statement; nothing shared. Determinant laws and the rank-two Hecke normalisation are owned by IntegralHeckeAndGaloisDeterminants and cited. #5337 also changes this folder and merges with this head here without conflict; the description names it. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups, and the description names it: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: the seven changed lines are citation lists of roadmap sections and hold no prose from a source, so no passage was compared with a source this round and no new source locator gives a share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one were not checked here beyond the counts and the conflicts above; each folder has its own review.
- The pull request's branch has moved past `3d2f4bb` since this review began; the description was read as it stands now and checked against `3d2f4bb` only.
- EP, CEGGPS, BIP, IYE, NAK14, PAN and GABRIEL62 were not reopened this round: the sampled targets other than §3.3 lie in text the earlier reviews read against them and that has not changed.

## Source issues

- **Misprint** in CEGGPS at §4.22, the paragraph before Corollary 4.26, p. 70: the source says Z acts by `ξ⁻¹` on the smooth category and by ξ on the compact one; it should be ξ on the smooth side and `ξ⁻¹` on the compact side for the group action, as its p. 67 implies; affects nothing.
- **Misprint** in EP at Lemmas 2.6 and 2.9, pp. 343–344: the source says that tensoring a capturing family with any finite-dimensional W preserves capture; it should require W ≠ 0, since the zero family captures no nonzero module; affects nothing.

## For the human reviewers

- none
