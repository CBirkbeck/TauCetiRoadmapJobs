# Review of DeformationAndDerivedPatchingAlgebra (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `aa3a6a0`: seven citation lines that the merge of `main` brought in, each naming a supplier section by the id its heading now carries, and one naming the Tau Ceti tower declarations directly. Accepted with no finding: every one of the seven resolves to a section or a pinned declaration that states what is used, and the folder's change against `main` is what it was (§1.17, the §3.2 wording, three list lines). Both small corrections of the previous review are repaired in the description; one format note on untouched text is carried, and nothing is left for the human reviewers.

## N01 — Untouched text: §2.5's *Needs:* line (README line 433) says the SchemeAndStackFoundations §§4.3–4.4 contracts are "above"

They stand below it, in the SchemeAndStackFoundations entry of "Exact supplier contracts". "Below" would be accurate. The line is the same on `main`, so this can go in a separate pull request.

## Questions for the author

- HilbertModularVarietiesAndShimuraCurvesPartII on `main` (its README, lines 303 and 467) still declares `gap:power-series-cancellation` against this roadmap. Is §1.17 meant to answer it in a later change? Not settled here because the pull request does not edit that roadmap.

## Previous findings

- The previous review, of `aa3a6a0`, had no finding (no R01).
- C01 of that review — repaired: the description now reads "the two lines read word for word as in #5277 and #3027; #5277 also appends to the end of that README's References, so whichever … merges second keeps all three new entries there."
- C02 of that review — repaired: the description now reads "they take finitely many values at each cutoff, so the finite decorated choice of DeformationAndDerivedPatchingAlgebra §§5.2–5.3 applies to the enlarged data, and §9.6 proves that the actions pass to the limit."
- N01 of that review ("contracts above" in §2.5) — not repaired, untouched text: N01 above.
- Its question to the author is carried.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.13's input, Mittag–Leffler towers have `lim¹=0` (the changed *Needs:* line names `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler`) | `Z/pⁿ` with reductions; `Z←Z←…` with maps `p` | surjective tower: `1−shift` onto the product, `lim¹=0` | second tower is not Mittag–Leffler, `lim¹=Z_p/Z≠0` | hypothesis needed and carried by the declaration (`h : F.IsMittagLeffler`) |
| Cofinal comparison (`limSubsequenceEquiv`, `limOneSubsequenceEquiv`) | `Z/pⁿ`, `φ(m)=2m`; constant `φ` | `lim` over even levels `=Z_p`, `lim¹=0` on both | constant `φ` gives `Z/p^c≠Z_p` | cofinality `∀ n, ∃ m, n ≤ φ m` is in both signatures |
| Finite equal-dimensional regular flatness, cited in the Layer 3 Dependencies as ModularCurves §0.9 | `k[[t²]]→k[[t]]`; `k[[t²,t³]]→k[[t]]` | first: free on `1,t`, rank 2 | second: fibre `k[[t]]/(t²)` has length 2, generic rank 1, not flat; source not regular | regular base needed; §0.9 states it for regular local schemes of equal dimension |
| §1.1 associated graded, cited as GroebnerGeometry Layer 4 | `A=k[[x]]`, `I=(x)`; `I=A` | `I^n/I^(n+1)=k·x^n`, dimension 1 in each degree | `I=A`: every piece `A/A=0` | agrees with both Checks of §1.1 |

Rows for untouched statements stand as in the previous review, of `aa3a6a0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | GroebnerGeometry Layer 4 | yes, "Layer 4: Rees algebras and flat initial families" | yes: the associated graded carrier and its class and map API | former label G4 is in that README's table of former labels |
| §1.2 | GroebnerGeometry Layer 4 | yes | yes: generator, functoriality, coefficient change | same layer |
| §1.6 | SchemeAndStackFoundations Layer 4 | yes, "Layer 4: deformations, formal schemes, models and alterations" | yes: §4.2, the Artinian coefficient category `C_Λ` | — |
| §1.6 | ModularCurves §7.4 | yes, "7.4 Universal deformations of elliptic curves" | yes: complete local Noetherian `W(k)`-algebras with residue identification | former Layer 7D maps to 7.4 in that README's table |
| §1.13 | Tau Ceti module towers, three declarations | yes, in `TauCeti/Algebra/Category/ModuleCat/Tower/` (`MittagLeffler/Basic.lean`, `Subsequence.lean`, `Subsequence/LimOne.lean`), namespace `TauCeti.ModuleTower` | yes: `lim¹` vanishing and the two cofinal equivalences | DerivedModuleAlgebra says citations of its §1.T.1 resolve to these declarations, so lines 350 and 1958 agree |
| Layer 3 Dependencies | ModularCurves §0.9 | yes, "0.9 Henselisation, regularity, and flatness" | yes: miracle flatness for finite morphisms of regular local schemes of equal dimension | former Layer 4D maps to 0.9 and 3.6 |
| Layer 5 Dependencies | PadicMeasuresIwasawaAlgebras Layer 1 | yes, "Layer 1: completed group rings and convolution" | yes: finite quotients of the completed group ring | — |
| Layer 6 Dependencies | SchemeAndStackFoundations Layer 5 | yes, "Layer 5: intersection theory and Riemann–Roch" | yes: cycle carriers | — |

- Folder since the previous head: 7 lines replaced, all in `README.md`, all *Needs:* or Dependencies citations; each is identical to `main`'s line (the folder's diff against `main` is unchanged at 20 insertions and 2 deletions, one heading added, §1.17, no layer or Lean declaration removed or changed).
- Description against this head: 35 + 2 + 4 + 6 + 4 + 1 + 2 = 54, the title's number; the row "DeformationAndDerivedPatchingAlgebra | §1.17 | LocalGaloisDeformationRingsPartII" stands; the pull request changes 24 README files and 5 `Suggested.lean` files, nothing outside `TauCetiRoadmap/`. What it says of this folder (§3.2 and the PurityOfBranchLocus entry, §§5.2–5.3) is true of the files: "finite decorated choice" is the wording of §5.3.
- The two §3.2 lines compared with the heads of #5277 and #3027: byte for byte the same in both; #5277 ends its References with two further entries after Christensen–Iyengar, as the description says.
- Library declarations opened at the pin: 3 (the tower declarations above). Cross-roadmap citations resolved: 7, in 5 roadmaps, plus the consumer citations of §§5.2–5.4 in ModularityAndLanglandsExtensionsPartII.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check of this folder passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else. No declaration changed, so the one-tactic probe has nothing new to test; none of the 15 seeded targets lies in a changed passage, and the README flags no locator as unverified.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII and LocalGaloisDeformationRings; nothing shared with a changed passage (citation lines only). #5277 and #3027 also change this README; the description states the order for #5277, and #3027 merges cleanly in this file.

Source independence: changed passages only; the 7 changed lines are citation lists with no source wording, so 0 passages compared, and the comparison of the earlier review stands (2 passages with the Stacks project, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §1.17 serves LocalGaloisDeformationRingsPartII §6.3, the special fibres of tame-type deformation rings of Breuil–Herzig–Hu–Morra–Schraen (2023, Corollary 4.2.6). The roadmap is the commutative algebra of patching (Khare–Wintenberger 2009; Calegari–Geraghty 2018). Rests on the README's summary and References and the consumer's README.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
