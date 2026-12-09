# Review of BorelRegulators (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 47 lines changed since `7213758`. The change is the merge of `main` into the branch; in the README it replaces the declared contract on cyclic extensions with full local degrees by a citation of ArithmeticGaloisDuality §R02.4.7, which is on `main` and states exactly what §3.1 uses, with the same hypotheses. There is no finding. One small correction (the description's sentence on #4867 still describes the merge of `main` as pending) and four format notes (three carried from the previous review) remain, none blocking; the manifest question of the previous review is still left for the human reviewers.

## C01 — The description's sentence on #4867 describes a merge of `main` that this head has already made

The description says: "#4867, on `main`, also edits seven of these READMEs, and a merge of `main` into this pull request conflicts in four of them", and ends "This pull request gets `main` merged in and keeps both edits in each of these places." At this head `main` is merged in (the merge base is the tip of `main`, `b1afaa5`), and for this roadmap both edits are present: the Layer 3 dependencies (line 329) read "ArithmeticGaloisDuality R02.4.5b–R02.4.7; AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2; ClassicalArithmeticCompletion §§7.26,7.44". A reader of the description expects a conflict that no longer exists.

The opening would be right as: "#4867, on `main`, also edits seven of these READMEs. `main` is merged into this pull request, and in the four places where both changed the same lines both edits are kept:", with the closing sentence dropped.

## N01 — The Layer 3 Dependencies paragraph (line 329) and the first sentence of the AdelicAlgebraicGroups contract (line 791) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 (line 300) names §1.2; the paragraph lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2, and line 791 lists §1.4, §§2.2–2.5, §3.4 and §4.2. Adding §1.2 to both would make them agree with the items.

## N02 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies is said in the last sentence of the gap:inner-type-a-structure paragraph under "From TauCetiRoadmap.AdelicAlgebraicGroups" (line 793), so a reader who scans the `### From …` headings for the list of suppliers does not find it. A short "From TauCetiRoadmap.ClassicalArithmeticCompletion" subsection naming §§7.26 and 7.44 would make the list complete.

## N03 — Locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references; the paragraph on ArithmeticGaloisDuality §R02.4.7 that this head brings in keeps one ("proof at poonen2017 line 1435–1444", line 815). A reader holding the book cannot resolve them; "Theorem 1.5.36(iii), p.26" and its proof on the same page suffice.

## N04 — The generated status page still names the closed contract

TauCetiRoadmap/BorelRegulators/STATUS.md, in the frontier entry on period equals index (line 38), says the cyclic splitting extension "is the roadmap's gap:cyclic-local-degrees"; the README no longer declares that contract and cites ArithmeticGaloisDuality §R02.4.7 instead. The file is generated and is the same on `main`, so this is for the tool's next run, not for this pull request.

## Previous findings

The previous review (of `7213758`) had no finding (no R item). Its other remarks:

- C01 (description silent on the new supplier) — repaired: the description now reads "ClassicalArithmeticCompletion, on `main`, is a new supplier of that roadmap."
- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 329 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N01.
- N02 (no supplier subsection for ClassicalArithmeticCompletion) — not repaired: the `### From …` headings (lines 740–859) have none. Written again as N02.
- N03 (extraction line numbers in locators) — not repaired: 50 lines, one of them in a changed paragraph. Written again as N03.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.1 supplier, ArithmeticGaloisDuality §R02.4.7 as cited (lines 213, 815) | hypotheses side by side | README: number field F, a≥1, finite S of finite places, real R, R=∅ for odd a; [L_w:F_v]=a on S, R complex | §R02.4.7: the same five clauses, local extensions not prescribed | citation accurate, nothing left to a contract |
| §3.1 Check, F=ℚ, a=8, S={2} | L=ℚ(ζ₃₂)⁺ | (ℤ/32)ˣ/{±1} cyclic of order 8; 2 totally ramified, local degree 8 | 31≡−1 mod 32 is trivial on L: local degree 1 at 31, outside S | true; agrees with the Check of §R02.4.7 (generator 5 there) |
| §3.1 Check, same F, a, S, R={∞} | fixed field of {1,15} in ℚ(ζ₃₂) | 15²=225≡1; 3²=9, 3⁴=81≡17∉{1,15}, 3⁸≡1: class of 3 has order 8, quotient cyclic | −1=31∉{1,15}: imaginary; local degree 8 at 2 | true |
| §3.1, degenerate a | a=1, S=R=∅; a odd with a real place | L=F, conditions empty | order-2 conjugation impossible in a group of odd order; §R02.4.7 requires R=∅ | consistent on both sides |
| §3.1, period = index through the supplier | invariants 1/3, −1/3 at two finite places; 1/2 at a finite and a real place | lcm 3, R=∅, a odd allowed; lcm 2, R={that real place}, a even | cyclic L of degree 3 resp. 2 with full local degree kills all invariants; index ∣ [L:F] | the R=∅ clause never bites: a real invariant 1/2 forces a even |
| §3.1, obstructed prescription (negative control) | unramified degree-8 extension of ℚ₂ over ℚ | unramified character of order 8 has value −1 at 16 (§R02.4.6) | README: "No assertion of arbitrary prescribed unramified dyadic extensions is made" | not claimed; §R02.4.7 varies the local character instead |
| Layer 3 Dependencies (line 329) | union of ArithmeticGaloisDuality sections in the *Needs:* of §§3.1–3.6 | §§R02.4.6–R02.4.7 (from §3.1) | paragraph: R02.4.5b–R02.4.7 | contains them; R02.4.5b is the route's input named at line 813 |

The rows of the previous review for untouched statements stand as in that review, of `7213758`.

- Changed text in the README: 4 lines (the *Needs:* line of §3.1, the Layer 3 Dependencies, the two paragraphs under "From TauCetiRoadmap.ArithmeticGaloisDuality"), each read against ArithmeticGaloisDuality §R02.4.7 and its downstream-consumers entry for BorelRegulators §3.1 (that README is identical at this head and on `main`). The README has no remaining occurrence of gap:cyclic-local-degrees. PROGRESS.md and STATUS.md are generated and identical to `main`.
- Source locators checked: 1 in the changed passages. poonen2017 Theorem 1.5.36(iii), printed p.26 (poonen2017 lines 1427, 1435–1445): the proof takes a cyclic extension of degree the period with local degree n at the finite places of the support and 2 at the real ones, then period ≤ index ≤ [L:k]; it supports the paragraph as written. None of the 15 sampled targets falls in a changed passage (§3.1 is not sampled); they were not re-checked.
- Cross-roadmap citations resolved: ArithmeticGaloisDuality §§R02.4.5b, R02.4.6, R02.4.7 (on `main`, earlier in the merge order).
- Merge-base README against head: 6 layers, none removed, renumbered or retitled; no heading and no Lean declaration changed. Against `main` the folder differs in the README only, by 14 lines, the ones the previous reviews read.
- Dependency check: `depcheck: 34 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass on the folder.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else. The file is unchanged against `main`; the four elaborated signatures lose no binder.
- Pull request text against this head: the title holds for this folder (gap:adelic-rational-masses became a citation of AdelicAlgebraicGroups §2.8). "README files (37) and two Lean files" holds: 39 files in 37 folders, the two Lean files in HodgeClassesForJacquetLanglands and ShimuraVarietiesPartII. The sentences on ClassicalArithmeticCompletion §§7.26 and 7.44 hold (lines 277, 321, 329, 793). The sentence on #4867: C01.
- Outside the folder: the pull request's own change against `main` touches only the roadmap folders it names as its own; the files the merge brought in are `main`'s.
- The board's plan still lists the slug cyclic-local-degrees among the declared contracts; the README on `main` and at this head cites §R02.4.7 instead, so nothing is conditional on it.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty), and ArithmeticGaloisDuality §§R02.4.5b–R02.4.7 for the object the change cites; nothing shared. Cyclic extensions with full local degrees: owner ArithmeticGaloisDuality §R02.4.7, cited here. No other open pull request changes this roadmap.

Source independence: changed passages only; 2 passages compared with 1 source (poonen2017, Theorem 1.5.36 and its proof) and with the supplier section they cite, none shared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- Milne's *Class Field Theory*, which ArithmeticGaloisDuality §R02.4.7 cites for its own statement, is that roadmap's source and was not opened here; the statement was checked on the instances of the table.
- The end of the description as quoted for this review is cut; the sentence on #4867 was read in the pull request's body itself.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
