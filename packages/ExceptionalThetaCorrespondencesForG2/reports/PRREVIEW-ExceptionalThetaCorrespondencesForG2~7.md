# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `70e094a`, together with the pull request's title and description read against this head. The change deletes the sentence of Layer 10's Dependencies that pointed to supplier gaps on the Needs lines, which repairs the previous small correction; no Needs line of Layer 10 declares a gap. The title and description agree with the head on every count I recomputed (58 closed declarations in 26 READMEs, 55 new units in 12 suppliers, 37 README files and four Lean files, 7 contracts kept). Accepted, with no finding, no small correction and three format notes carried from the previous review; nothing is left for a human to decide.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

AutomorphicFormsOnReductiveGroups §2.18 calls its constant `C_G` (equal to 5 for both groups) and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The contract sentence for §2.18 (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, p. 25" is a locator a reader can follow.

## N03 — Untouched text: line-number locators throughout the README

Many source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## Previous findings

- The previous review (at `70e094a`) had no finding (no R01).
- C01 of that review — repaired: Layer 10's Dependencies (line 1648) now ends "The internal inputs are §2.2, §10.1, §2.4, §10.2, §10.3, §9.2, §9.1, §10.4, §8.4, §9.6, §6.6, §8.7, §0.6."; the sentence on supplier gaps is gone. The repair introduced no new problem.
- N01–N03 of that review — not repaired: the three passages are unchanged; repeated above as format notes.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 10 Dependencies (line 1648), after the deletion | gaps named in Layer 10 (lines 1560–1648) | occurrences of a gap token: 0; the deleted sentence claimed some on the Needs lines | the deletion makes the paragraph true | none |
| AutomorphicFormsOnReductiveGroups §2.18, which the changed paragraph cites, for §10.7 | C₃ (PGSp₆), G₂ | `C_G=max⟨ρ,α∨⟩` = height of the highest coroot = h−1: C₃ h=6, 5; G₂ h=6, 5. §2.18 states `C_G` and concludes discrete series | existence of C as §10.7 uses it | none |
| Description: "closes 58 of these declarations … in 26 consumer roadmaps" | gap tokens per README, merge base against head | 58 tokens dropped, in 26 READMEs | agrees | none |
| Description: "55 new units in 12 supplier roadmaps" | the New units table | 3+3+13+10+1+2+8+7+2+4+1+1 = 55, 12 rows | agrees | none |
| Description: "README files (37) and four Lean files" | diff against main | 41 files: 37 README.md, 4 Suggested.lean (ArithmeticLocallySymmetricSpaces, HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII, ShimuraVarietiesPartII) | agrees | none |
| Description: pins "Tau Ceti `f98bd9c`, Mathlib `9a422c5`" | lake-manifest.json | f98bd9c3…, 9a422c5b… | agrees | none |

The rows for the untouched statements stand as in the previous review, of `70e094a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 10 Dependencies | RepresentationTheory/LieHighestWeight Layer 8 | yes (on main) | yes: the exceptional Lie algebras | unchanged citation |
| Layer 10 Dependencies | ReductiveGroups Layer 9 | yes (on main) | yes: pinned Chevalley–Demazure group schemes | unchanged citation |
| Layer 10 Dependencies | AutomorphicFormsOnReductiveGroups §§3.1–3.5 | yes | yes: automorphic vectors, representations, Flath factorization | unchanged citation |
| Layer 10 Dependencies | AutomorphicFormsOnReductiveGroups §§4.1–4.2 and ALS.F.6 | yes; ALS.F.6 is named in its §§0.x and 3.1 Needs lines | yes: constant terms, cuspidal globalization | unchanged citation |
| Layer 10 Dependencies | AutomorphicFormsOnReductiveGroups §§2.1–2.7, 2.18, 5.4 | yes; §2.18 is added by this pull request | yes: §2.18 states the very-regular unitarity theorem with `C_G` | supplier addition, read at this head |
| Layer 10 Dependencies | AutomorphicSpectralTheory §§1.1–1.2, 2.4–2.6 | yes | yes: induced families, Eisenstein series, continuation, residues | unchanged citation |

- Source locators checked against the text: 0 new; the diff changes no locator, none of the 15 seeded-sample targets lies in a changed or affected passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.AlbertAlgebra` (TauCeti/Algebra/AlbertAlgebra/Basic.lean), named by the changed paragraph.
- Cross-roadmap citations resolved: 6 groups (the table above), all at this head.
- Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output, exit 0. The file declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Record: all 11 layers of the merge-base README kept with their titles; 0 headings and 0 Lean declarations removed. Against main the folder changes 8 lines of the README, all for §10.7's citation of §2.18.
- Files changed outside the folder against main: 36 README files and 4 Lean files, all in roadmap folders that are the pull request's own.
- The pull request's text: the title and the whole live description were read against the head. For this folder they say a gap declaration becomes a citation of a new unit (AutomorphicFormsOnReductiveGroups §2.18, in the New units table); the description names no section removed, no Lean declaration removed and no supplier added or dropped for this folder, and there is none. No other open pull request changes this folder.
- 12 supplier gaps are inherited from main (schematic-centralizers, quasisplit-whittaker, wavefront-all-residue, steinberg-unipotent, rank-one-plancherel, prime-degree-torus-distinction, local-division-characters, isotypic-parabolic, isotypic-compact, schwartz-ext, ramified-spin-factor, bg-spin-integral); the diff touches none, and the description does not claim to close them. Each can be closed by a new section at the end of the named supplier layer, or by a section of this roadmap.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and MetaplecticAutomorphicForms; the one object the changed passages share is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 1 changed passage (a deleted sentence; nothing added), changed passages only, compared with 0 sources since no text was added; largest share GS, as at the previous review (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.

## Source issues

- none

## For the human reviewers

- none
