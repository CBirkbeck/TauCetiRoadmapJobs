# Review of BorelRegulators (pull request #4856 at 146eab3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `cb1d41f`, whose subject is the pull request's title and description as they stand now. For this roadmap they agree with the head: the sentence on #4867 that the previous review corrected now says that `main` is merged in, and the file count ("README files (37) and four Lean files") holds. There is no finding and no small correction. Five format notes remain (four carried from the previous review, one on the seven contracts inherited from `main`), none blocking; the manifest question is still left for the human reviewers.

## N01 — The Layer 3 Dependencies paragraph (line 329) and the first sentence of the AdelicAlgebraicGroups contract (line 791) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 (line 300) names §1.2; the paragraph lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2, and line 791 lists §1.4, §§2.2–2.5, §3.4 and §4.2. Adding §1.2 to both would make them agree with the items.

## N02 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies is said in the last sentence of the gap:inner-type-a-structure paragraph under "From TauCetiRoadmap.AdelicAlgebraicGroups" (line 793), so a reader who scans the `### From …` headings for the list of suppliers does not find it. A short "From TauCetiRoadmap.ClassicalArithmeticCompletion" subsection naming §§7.26 and 7.44 would make the list complete.

## N03 — Locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references (for example "proof at poonen2017 line 1435–1444", line 815). A reader holding the book cannot resolve them; the theorem number and printed page suffice.

## N04 — The generated status page still names a contract the README no longer declares

TauCetiRoadmap/BorelRegulators/STATUS.md, in the frontier entry on period equals index (line 38), says the cyclic splitting extension "is the roadmap's gap:cyclic-local-degrees"; the README cites ArithmeticGaloisDuality §R02.4.7 instead. The file is generated and is the same on `main`, so this is for the tool's next run, not for this pull request.

## N05 — Seven contracts on other roadmaps remain declared, all as on `main`

The README still declares gap:integral-chern-calibration, gap:splitting-degree-index, gap:inner-type-a-structure, gap:graded-indecomposable-api, gap:multiplicative-serre-comparison, gap:universal-deligne and gap:infinitesimal-classifying-comparison. None is introduced by this pull request, which closes an eighth (gap:adelic-rational-masses, now AdelicAlgebraicGroups §2.8) and narrows inner-type-a-structure to absolute almost simplicity. Each would be closed the same way: state it in the supplier named in the contract as a new section at the end of its layer and cite that section, or state it in this roadmap where it is special to it.

## Previous findings

The previous review (of `cb1d41f`) had no finding (no R item). Its other remarks:

- C01 (the description's sentence on #4867 described the merge of `main` as pending) — repaired: the description now reads "#4867, on `main`, also edits seven of these READMEs. `main` is merged into this pull request, and in four of them, where both changed the same lines, both edits are kept".
- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 329 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N01.
- N02 (no supplier subsection for ClassicalArithmeticCompletion) — not repaired: the `### From …` headings (lines 740–859) have none. Written again as N02.
- N03 (extraction line numbers in locators) — not repaired: 50 lines. Written again as N03.
- N04 (generated status page names the closed contract) — not repaired: STATUS.md line 38 is unchanged. Written again as N04.

## Verified sound

The folder has no changed statement; the rows are for the statements the pull request's change to this folder cites, which the description describes.

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.5 Checks against AdelicAlgebraicGroups §2.8 (masses positive, in ℤ[1/p]) | SL₂(ℤ₂), ω=2ω_std; an index-3 subgroup | \|2\|₂·#SL₂(𝔽₂)/2³ = (1/2)(6/8) = 3/8; (3/8)/3 = 1/8 | §2.8: positive element of ℤ[1/2]; index formula \|ω\|(U)=[U:U′]\|ω\|(U′) | both in ℤ[1/2], positive; README's "ℚ_>0" is implied |
| §3.5 Check, q=2, SL₃ | smooth model mass | #SL₃(𝔽₂)/2⁸ = 168/256 = 21/32 | (1−2⁻²)(1−2⁻³) = (3/4)(7/8) = 21/32 | equal |
| §3.5, degenerate ω (negative control) | ω=0 | mass 0, not positive | §2.8 assumes ω nonzero | excluded by the supplier's hypothesis, as the Check says |
| Supplier contract for §2.8 (line 795) against §2.8 | hypotheses side by side | README: K nonarchimedean of characteristic 0, H smooth affine, ω nonzero K-rational invariant top form, vol(𝒪_K)=1, every compact open U | §2.8: the same, no connectedness or integral model; scaling \|cω\|=\|c\|_K\|ω\|; global form with one gauge | citation accurate |
| Description: "ClassicalArithmeticCompletion §§7.26 and 7.44 … identify SL₁(D) with the carrier of AdelicAlgebraicGroups §3.4 and state that it is simply connected" | sections opened on `main` | §7.26: SL₁(D) equals the norm-one group of AA.3.4 | §7.44: for central simple C of degree d>1, SL₁(C) connected, semisimple, simply connected | holds; d=1 excluded on both sides (SL₁(F) trivial) |

The rows of the previous reviews for untouched statements stand as in the previous review, of `cb1d41f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4, §3.6 | ClassicalArithmeticCompletion §§7.26, 7.44 | yes, on `main` | yes: identification with AA.3.4 and simple connectedness, degree >1 | unchanged since the previous review |
| §3.5 | AdelicAlgebraicGroups §§1.2, 2.4, 2.8 | yes, at this head (§2.8 added by this pull request) | yes: positive rational mass of every compact open subgroup | §2.8's consumer table names BorelRegulators §3.5 |

- Change since `cb1d41f`: none in the folder; AdelicAlgebraicGroups and ClassicalArithmeticCompletion are also unchanged since then and identical in these sections on `main`'s tip. The files changed outside the folder since `cb1d41f` are in roadmap folders the pull request names as its own.
- Pull request text against this head: the title holds for this folder (gap:adelic-rational-masses became a citation of AdelicAlgebraicGroups §2.8, one of the three new units of that supplier in the table). "55 new units in 12 supplier roadmaps": the table has 12 rows and 55 units. "README files (37) and four Lean files": 41 files, 37 READMEs, and the Lean files of ArithmeticLocallySymmetricSpaces, HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII and ShimuraVarietiesPartII. "7 contracts stay declared and gain one sentence": seven are listed, this roadmap's gap:inner-type-a-structure among them, and its sentences hold (lines 277, 321, 329, 793). The sentences on #4867 and on the BorelRegulators row of the AdelicAlgebraicGroups consumer table hold (line 329; that table's row "BorelRegulators, §3.5 | AA.2.8").
- Folder against the base: 14 lines of the README (7 in, 7 out), no heading and no Lean declaration removed or added, 6 layers kept with their ids and titles.
- Cross-roadmap citations resolved: 5 (AdelicAlgebraicGroups §§1.2, 2.4, 2.8 at this head; ClassicalArithmeticCompletion §§7.26, 7.44 on `main`).
- Source locators checked: none; no passage changed, and the seeded sample falls in no changed passage.
- Dependency check: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else; the four elaborated signatures lose no binder.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty); nothing shared. Rational masses of compact open subgroups: owner AdelicAlgebraicGroups §2.8, cited here. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; none changed, so 0 passages compared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The description's counts over the whole pull request (58 declarations closed, 26 consumer roadmaps) were not recounted; only what bears on this folder was checked.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
