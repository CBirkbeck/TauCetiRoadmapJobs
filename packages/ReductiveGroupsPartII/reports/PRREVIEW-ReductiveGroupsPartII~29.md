# Review of ReductiveGroupsPartII (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `5d9c31d`. The change is the merge of `main`: in this folder only the generated `PROGRESS.md` and `STATUS.md` differ, both now identical to `main`'s, and `README.md` and `Suggested.lean` are unchanged, so every statement stands as reviewed. No finding remains apart from the deferred duplication with HermitianFormsAndLattices (D01); one small correction to the description and one format note carried over, neither blocking; nothing for a human to decide.

## C01 — The description counts nine changed Lean files; the head changes eight

The description says "The pull request changes 51 README files and nine Lean files." Against `main` this head changes 51 `README.md` files and eight `Suggested.lean` files: those of ArithmeticLocallySymmetricSpaces, CountingBundlesAndHallAlgebrasOfCurves, GeometricSatakeAndFusionPartII, HodgeClassesForJacquetLanglands, ReductiveGroupsPartII, ReductiveGroupsPartIII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower and ShimuraVarietiesPartII. The `Suggested.lean` of AutomorphicSpectralTheoryPartII, which the description says "drops their three theorems", is identical to `main`'s at this head. Would read "eight Lean files", with the AutomorphicSpectralTheoryPartII clause brought in line with the head. The description's sentences on this roadmap itself (the four restated Lean statements, the new §RG2.0a.4 and §RG2.3.10, the numbering after §§RG2.3.8–RG2.3.9 of `main`) agree with the head.

## N01 — The Dependencies sentence of RG2.0a names one of the section's two sources

The sentence at the end of the RG2.0a Dependencies (line 1187) says that RG2.0a.4 "cites [GGP]"; clause (3) of that section also cites [Scharlau]. Would read "cites [GGP] and [Scharlau]".

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: unchanged since `5d9c31d`: "every totally isotropic direct summand `X` of constant rank `r` has a totally isotropic direct summand `X'` of constant rank `r`".
- C01 — repaired: unchanged since `5d9c31d`: (1) cites [GGP] §2, p. 7; (4) and the split isomorphism p. 6; pure inner forms Lemma 2.1, p. 6; (3) cites [Scharlau], Chapter 7.
- N01 — not repaired: "RG2.0a.4 also uses ReductiveGroups layer 3 and cites [GGP]." Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| RG2.1, `ν : N/T ≃* W(Φ)` with `n U_a n⁻¹ = U_{ν(n)a}` (cited by the changed status text as still lacking `ker ν = T`) | `SL₂`, `n = [[0,1],[−1,0]]`, `u = [[1,x],[0,1]]` | `n u n⁻¹ = [[1,0],[−x,1]]`, so `ν(n) = s_a ≠ 1`; diagonal `t` fixes `U_a`; `N/T` has order 2 = `|W(A₁)|` | README statement true; status text consistent with it | none (statement untouched) |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `5d9c31d`.

No section of the README changed, so no changed section cites another roadmap and the table of supplier citations has no row.

- Change since `5d9c31d` in the folder: `PROGRESS.md` (+7) and `STATUS.md` (15 lines replaced), both generated and both identical to `main`'s; `README.md` and `Suggested.lean` have an empty diff against `5d9c31d`. The layer ids of the coverage block are the seven of the README (RG2.0, RG2.0a, RG2.1–RG2.5).
- Source locators checked against the text: 0 new; no target of the seeded sample lies in a changed passage, and the changed files cite no source.
- Library declarations opened at the pin: none new; the changed status text describes a Tau Ceti commit later than the pin and makes no claim of the README.
- Cross-roadmap citations resolved: the description's four citations of §RG2.3.10 and the consumers of §RG2.0a.4 name sections present at this head (README lines 1118, 5117, 7035, 7037).
- Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` gives 11 `sorry` warnings and no error.
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark. Every file the pull request changes against `main` is a `README.md` or `Suggested.lean` of a roadmap folder the pull request names as its own.
- Pull request text: read in full at this head; the sentences on this roadmap checked against the Lean diff (`[Finite F]`, `Nat.card F`, `[MeasurableSpace …] [BorelSpace …]` in four statements) and the two added headings; one count is off (C01).

Overlap check: read AdelicAlgebraicGroups, ReductiveGroupsPartIII, ReductiveGroups; nothing shared with those three. Shared with HermitianFormsAndLattices (on `main`): Hermitian modules over a quadratic étale algebra, Witt's theorem and the unitary group scheme, owner HermitianFormsAndLattices (D01, deferred). The two ids that two open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this roadmap; the open pull request that conflicts with this one does so in other folders only, and the description states the order of rebase for those.

Source independence: 0 passages compared with 0 sources (changed passages only: the change adds no prose of the roadmap and no source locator, only generated status text); largest share of the change's locators: none; contents not compared, as no layer is added, removed or reordered.

Research link: §RG2.3.10 gives the lattice that Kisin–Zhou (2021 preprint, §4.3.5) use to extend the Siegel map of integral models of abelian-type Shimura varieties at very special level; the layer's fixer and parahoric schemes are those of Bruhat–Tits (1984). Rests on the README's references and on Kisin–Zhou §4.3.5, read.

## Not verifiable

- [Scharlau], Chapter 7, cited for Witt's theorem in clause (3) of RG2.0a.4: the text is behind a paywall and recorded as uncertified, so the locator was not checked against it; the passage is unchanged.

## Source issues

- none

## For the human reviewers

- none
