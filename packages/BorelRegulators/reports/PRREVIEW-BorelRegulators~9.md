# Review of BorelRegulators (pull request #4856 at 7213758)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `dcd4f41`, together with the pull request's title and description. The change names ClassicalArithmeticCompletion §§7.26 and 7.44 in the *Needs:* lines of §§3.4 and 3.6 and in the Layer 3 dependencies, which repairs the previous small correction; both sections are on `main` and state what the lines say of them. There is no finding. One small correction (the description does not say that ClassicalArithmeticCompletion is a supplier this roadmap did not have) and three format notes (two carried from the previous review) remain, none blocking; the manifest question of the previous review is still left for the human reviewers.

## C01 — The description does not say that ClassicalArithmeticCompletion is a new supplier of BorelRegulators

The description says of this roadmap: "the cited sections are ClassicalArithmeticCompletion §§7.26 and 7.44 … the *Needs:* lines of §§3.4 and 3.6 and the Layer 3 dependencies name them". A reader learns the citation but not that it adds a supplier: the README on `main` does not mention ClassicalArithmeticCompletion anywhere (no occurrence in the README at the merge base; four at this head, lines 277, 321, 329 and 793). For the other consumers that gain a supplier the description says so in a sentence ("ModularityAndLanglandsExtensions is a new supplier of that roadmap", "TwistedAutomorphicDescents is a new supplier of that roadmap").

Adding one sentence after "and the contract keeps absolute almost simplicity." would settle it: "ClassicalArithmeticCompletion, on `main`, is a new supplier of that roadmap."

## N01 — The Layer 3 Dependencies paragraph (line 329) and the first sentence of the AdelicAlgebraicGroups contract (line 791) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 (line 300) names §1.2; the paragraph, which this change edits again, lists §§1.4, 2.2–2.5, 2.8, 3.4 and 4.2. Adding §1.2 to both would make them agree with the items.

## N02 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies is said in the last sentence of the gap:inner-type-a-structure paragraph under "From TauCetiRoadmap.AdelicAlgebraicGroups" (line 793), so a reader who scans the `### From …` headings for the list of suppliers does not find it. A short "From TauCetiRoadmap.ClassicalArithmeticCompletion" subsection naming §§7.26 and 7.44 would make the list complete.

## N03 — Untouched text: locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references, for example "borel1977 line 196–236" in the locator of §3.6 (line 303). A reader holding the published paper cannot resolve them; the section, proposition and printed page each locator already gives suffice.

## Previous findings

The previous review (of `dcd4f41`) had no finding (no R item). Its other remarks:

- C01 (provider of simple connectedness) — repaired: lines 277 and 321 now read "ClassicalArithmeticCompletion §§7.26,7.44 (simple connectedness); gap:inner-type-a-structure", and line 329 lists the two sections. No new problem: both sections exist on `main` with that content.
- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 329 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N01.
- N02 (extraction line numbers in locators) — not repaired, untouched text. Written again as N03.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §3.4, τ(SL₁(D))=1 (*Needs:* changed) | D=(−1,3)/ℚ, a=2; Hilbert symbols at 2, 3, ∞ | −1, −1, +1; product +1, so division and split at ∞ | SL₁(D)⊗ℚ̄≅SL₂, simply connected; character lattice 0; τ=1 | true; simple connectedness is what ClassicalArithmeticCompletion §7.44 states for degree d>1 |
| §3.4, simple connectedness needed | norm-one torus of ℚ(i)/ℚ; PGL₂ | τ(R¹G_m)=2 (cyclic of degree 2); τ(PGL₂)=2 | 1 claimed only for SL₁(D), a≥2 | hypothesis used and now has a named provider; torus excluded by the Check at line 275 |
| §3.4, degree 1 | D=F, SL₁(F)={1} | §7.44 assumes d>1; trivial group not absolutely almost simple | README excludes a=1 (line 274) | consistent on both sides |
| §3.6, exact identity (*Needs:* changed; sampled) | U′⊂U of index 3 | m_f(U′)=m_f(U)/3; vol∞(H∞/Γ_U′)=3·vol∞(H∞/Γ_U) | product (1/3)·3·1=1=τ(H) | true; borel1977 Prop. 2.4, p.619 uses strong approximation, hence simple connectedness |
| §3.6, noncompactness at ∞ | Hamilton quaternions over ℚ | H∞=SU(2), compact; H(𝔸_f)≠H(ℚ)U in general | excluded: D split at every infinite place | hypothesis in scope; §7.44 names the same excluded case |
| ClassicalArithmeticCompletion §7.26 as cited | central division D of degree d | §7.26: SL₁(D) equals the norm-one group of AdelicAlgebraicGroups AA.3.4; SL_d after a splitting field | line 793 says the same | citation accurate |
| Layer 3 Dependencies (changed) | union of ClassicalArithmeticCompletion sections in the *Needs:* of §§3.1–3.6 | §§7.26, 7.44 (from §§3.4, 3.6) | paragraph: §§7.26, 7.44 | agree; AdelicAlgebraicGroups §1.2 still missing (N01) |

The rows of the previous review for untouched statements stand as in that review, of `dcd4f41`.

- Changed text: 3 lines (the *Needs:* lines of §§3.4 and 3.6, the Layer 3 Dependencies), each read against ClassicalArithmeticCompletion §§7.26 and 7.44 on `main` (that README is identical at this head and on `main`; it cites nothing of BorelRegulators, so no two-way citation arises).
- Source locators checked: 2 of the seeded sample fall in passages the change affects. §3.6: borel1977 §2.3 and Proposition 2.4, printed pp.618–619 (borel1977 lines 196–236): compactness, strong approximation, τ=vol·m(U). §3.4: the invocation of weil1961 Theorem 3.3.1 at borel1977 p.619 (borel1977 line 227). Both support the statements as written. The other 13 sampled targets are untouched and were not re-checked.
- Cross-roadmap citations resolved: ClassicalArithmeticCompletion §§7.26, 7.44 (on `main`); AdelicAlgebraicGroups §§2.8, 3.4, 4.2 at this head; the AdelicAlgebraicGroups consumers table lists BorelRegulators §3.5 against AA.2.8.
- Merge-base README against head: 6 layers, none removed, renumbered or retitled; no heading and no Lean declaration changed.
- Dependency check: `depcheck: 36 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass on the folder.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else. The file is unchanged against `main`; the four elaborated signatures lose no binder.
- Pull request text against this head: title holds for this folder (gap:adelic-rational-masses became a citation of AdelicAlgebraicGroups §2.8, listed among the new units). "the *Needs:* lines of §§3.4 and 3.6 and the Layer 3 dependencies name them, and the contract keeps absolute almost simplicity" holds (lines 277, 321, 329, 793). "README files only (37); no Lean file changes" holds: 37 files, all README.md. The sentence on #4867 holds at that pull request's present head (8bf3c9d): its Layer 3 dependencies line cites ArithmeticGaloisDuality R02.4.5b–R02.4.7, this one adds AdelicAlgebraicGroups §2.8 and ClassicalArithmeticCompletion §§7.26, 7.44, and the order is stated. One omission: C01.
- Outside the folder: 36 other files changed, all README files of the roadmap folders the pull request names as its own.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty), and ClassicalArithmeticCompletion §§7.26, 7.44 and AdelicAlgebraicGroups §§2.8, 4.2 for the objects the change cites; nothing shared. Simple connectedness of SL₁(C): owner ClassicalArithmeticCompletion §7.44, cited here. Strong approximation: owner AdelicAlgebraicGroups AA.4.2. The one other open pull request that changes this roadmap (#4867) conflicts on the Layer 3 dependencies line; the description states the order.

Source independence: changed passages only; 3 passages compared with 1 source (borel1977, §2.3 and Proposition 2.4) and with the two supplier sections they cite, none shared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

## Not verifiable

- The displayed formulas of borel1977 Proposition 2.4 (p.619) are missing from the extraction (images); the surrounding prose was read.
- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The end of the description as quoted for this review is cut; the sentence on #4867 was read in the pull request's body itself.

Automatic checks set aside as false positives: a local run of the checks counts the 36 other README files of this pull request as changes outside the folder; they are the roadmap folders the pull request names as its own.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
