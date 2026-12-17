# Review of BorelRegulators (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 50 lines changed since `05a3627`, all of them in the generated STATUS.md and PROGRESS.md that came in with the merge of main; the README and `Suggested.lean` are as the previous review read them, and the pull request's own change to this folder is still the 14 README lines that turn one supplier contract into a citation of AdelicAlgebraicGroups §2.8. There is no finding. Two small corrections record that the pinned Tau Ceti already proves two things the text still treats as open (the leading-term theorem of §1.3 and the divisibility asked of SemisimpleAlgebras); four format notes are carried, none blocking. One question on the title's count and the manifest question for the human reviewers remain.

## C01 — The pinned Tau Ceti proves the leading-term theorem of §1.3, which `Suggested.lean` still states with `sorry`

An implementer reading the file takes the first declaration for open work. At the pin, `TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm` (TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.lean) has the same hypotheses (Z analytic off 1, equal to the Dedekind series on Re s > 1, n ≥ 2) and the same five conclusions: order exactly d, a real nonzero coefficient, the punctured limit, and the nonzero rational multiple of `√|disc|·π^(d−Nn)·ζ_F(n)`. It writes d as the dimension of the embedding Tate space in twist n−1, which `TauCeti.NumberField.finrank_tateEmbeddingSpace_of_even` and `_of_odd` identify with the r₂ / r₁+r₂ case split used here. The text is as on main and this pull request does not touch it, so this is for whenever the folder is next revised: §1.3 (README line 89) keeps its statement and gains a line `*In Tau Ceti:*` naming that declaration, and the restatement leaves `Suggested.lean` (line 51), its module docstring saying so.

## C02 — The contract gap:splitting-degree-index says the library does not state a divisibility that the pin proves

In the SemisimpleAlgebras contract (README line 805) the sentence that Layer 6 and `TauCeti.Algebra.CentralSimple.Index` "do not state divisibility of every finite splitting degree by the index" is out of date at the pin: `TauCeti.Algebra.IsSplittingField.index_dvd_finrank` (TauCeti/Algebra/CentralSimple/Index.lean) gives `index K A ∣ finrank K L` for every field extension L splitting A, with no finiteness or separability hypothesis, on the native index and splitting-field carriers the contract names. The contract can be replaced by that declaration's name in the *Needs:* line of §3.1 (line 213), the Layer 3 Dependencies (line 329) and the contract paragraph. Untouched by this pull request and as on main; not blocking.

## N01 — The Layer 3 Dependencies paragraph (line 329) and the first sentence of the AdelicAlgebraicGroups contract (line 791) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 names §1.2; adding it to both would make them agree with the items.

## N02 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies (§§7.26, 7.44) is said inside the gap:inner-type-a-structure paragraph under "From TauCetiRoadmap.AdelicAlgebraicGroups" (line 793); a short "From TauCetiRoadmap.ClassicalArithmeticCompletion" subsection would make the list of suppliers complete.

## N03 — Locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references (for example "proof at poonen2017 line 1435–1444"). A reader holding the book cannot resolve them; the theorem number and printed page suffice.

## N04 — Seven contracts on other roadmaps remain declared, all as on `main`

gap:integral-chern-calibration, gap:splitting-degree-index (see C02), gap:inner-type-a-structure, gap:graded-indecomposable-api, gap:multiplicative-serre-comparison, gap:universal-deligne and gap:infinitesimal-classifying-comparison. None is introduced by this pull request. Each would be closed the same way: state it in the supplier named in the contract as a new section at the end of its layer and cite that section, or state it in this roadmap where it is special to it.

## Questions for the author

- The title and the opening paragraph count 182 closed declarations (135 + 47). Against the merge base, the 51 READMEs lose 187 "must provide" contract paragraphs, in 28 READMEs; the description names three as not counted (two of CountingBundlesAndHallAlgebrasOfCurves and gross-volume-rationality), which leaves 184. Which two further removed paragraphs are outside the 182? The quoted description is cut before its table, so I could not reconcile the last two; nothing here bears on this folder, whose one closed contract is counted either way.

## Previous findings

The previous review (of `05a3627`) had no finding (no R item) and no small correction. Its format notes:

- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 329 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N01.
- N02 (no supplier subsection for ClassicalArithmeticCompletion) — not repaired: no `### From …` heading names it. Written again as N02.
- N03 (extraction line numbers in locators) — not repaired: 50 lines. Written again as N03.
- N04 (generated status page names the closed contract) — repaired: the regenerated STATUS.md no longer names gap:cyclic-local-degrees; its frontier now opens with §3.2 and reports §3.1 as done.
- N05 (seven contracts inherited from `main`) — not repaired: the same seven are declared. Written again as N04.

## Verified sound

The diff since `05a3627` changes no statement of the README or of `Suggested.lean`; the rows are for the statements the changed generated text cites and for those the two small corrections touch.

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §1.3 leading term (C01; cited by STATUS.md) | F=ℚ, n=2; F=ℚ, n=3 | n=2: d=r₂=0, c=ζ(−1)=−1/12. n=3: d=r₁+r₂=1, ζ(−2)=0, simple zero | n=2: q·π⁻²·ζ(2)=q/6, so q=−1/2≠0. Pin's d = dim of twist-(n−1) Tate space: twist 1 odd → r₂=0; twist 2 even → 1 | README, Lean and pinned theorem agree on d and on a nonzero rational q |
| §3.1 `period_eq_index` (cited by STATUS.md and PROGRESS.md) | M_n(ℚ); Hamilton quaternions over ℚ; biquaternion algebra over ℚ(x,y) | orders 1; 2; 2 | indices 1; 2; 4 | holds on the two number-field instances; the third is excluded by `[NumberField F]`. Not at the pin in the CSA form (no `CSA.orderOf_mk_eq_index` there), so the `sorry` statement stands |
| Divisibility of gap:splitting-degree-index (C02) | ℍ over ℝ with L=ℂ; M₂(ℝ) with L=ℝ; L infinite | index 2; 1; any | finrank 2; 1; 0 | 2∣2, 1∣1, k∣0: the pinned statement holds, without finiteness or separability |
| §6.1 point model as PROGRESS.md describes it: z ↦ (z+(−1)^k z̄)/2 identifies ℂ/ℝ(k+1) with ℝ(k) | k=0; k=1 | k=0: z↦Re z, kernel iℝ. k=1: z↦i·Im z, kernel ℝ | ℝ(1)=2πi·ℝ=iℝ, image ℝ=ℝ(0); ℝ(2)=(2πi)²ℝ=ℝ, image iℝ=ℝ(1) | kernel and image as stated; with k=n−1 it is the README's ℂ/ℝ(n) → ℝ(n−1) |
| §3.5 Checks against AdelicAlgebraicGroups §2.8 | SL₂(ℤ₂), ω=2ω_std; index-3 subgroup | (1/2)(6/8)=3/8; (3/8)/3=1/8 | §2.8: positive element of ℤ[1/2]; index and scaling formulas | both positive and in ℤ[1/2] |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4, §3.6 | ClassicalArithmeticCompletion §§7.26, 7.44 | yes ("7.26 Norm-one groups of semisimple matrix components", "7.44 Inner forms meet the strong-approximation hypotheses") | yes: identification with the §3.4 carrier and simple connectedness, degree >1 | that folder is unchanged since `05a3627` |
| §3.5 | AdelicAlgebraicGroups §§1.2, 2.4, 2.8 | yes, at this head ("2.8 Rational masses of compact open subgroups", added by this pull request) | yes: positive mass in ℤ[1/p] for every nonempty compact open subset, index and scaling formulas, ω nonzero | that README is unchanged since `05a3627`; its consumer table has the row for BorelRegulators §3.5 |
| Layer 3 dependencies | ArithmeticGaloisDuality R02.4.5b–R02.4.7 | yes ("R02.4.5b Grunwald–Wang and its exceptional class", "R02.4.7 Cyclic extensions with prescribed local degrees"), as on main | yes | not changed by this pull request |

- Change since `05a3627`: STATUS.md and PROGRESS.md only (29 lines in, 21 out), both generated on main. Against the merge base the folder's change is 14 lines of the README, no heading, layer or Lean declaration removed or added; the six layers keep their ids and titles.
- Outside the folder, against the merge base: 64 files (51 README.md, 13 Suggested.lean) in 51 roadmap folders, each one named as the pull request's own; nothing else.
- Pull request text against this head (the quoted part; the description is cut before its table): "51 README files and thirteen Lean files" holds; "28 consumer roadmaps" holds (28 READMEs lose contract paragraphs); the count 182 is the question above. The quoted part says nothing of this folder that the head contradicts and opens with no generated summary block.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, unchanged since the previous review): `TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm`, `TauCeti.Algebra.IsSplittingField.index_dvd_finrank`, the two `finrank_tateEmbeddingSpace` dimension theorems named in TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.lean.
- Cross-roadmap citations resolved: 7 (AdelicAlgebraicGroups §§1.2, 2.4, 2.8; ArithmeticGaloisDuality §§R02.4.5b, R02.4.7; ClassicalArithmeticCompletion §§7.26, 7.44).
- Source locators checked: none; no passage of the README changed, and the seeded sample falls in no changed passage. Venues read from the texts for the scope line: borel1974 and borel1977 from their journal title pages.
- Dependency check: `depcheck: 40 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: four `declaration uses sorry` warnings (lines 51, 77, 89, 105), nothing else; the four elaborated signatures lose no binder.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty); nothing shared. Rational masses of compact open subgroups: owner AdelicAlgebraicGroups §2.8, cited here. #5417 also changes this roadmap and merges with this head without conflict; no open pull request drops an id it cites, and no other pull request adds AdelicAlgebraicGroups §2.8.

Source independence: changed passages only; no passage of the README or the Lean file changed, so 0 passages compared; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review (borel1977 18); contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

Scope: mainstream mathematics — number theory and algebraic K-theory; headlines stated in Borel, Ann. Sci. ENS (4) 7 (1974) and Ann. Scuola Norm. Sup. Pisa (4) 4 (1977), both read from the journal title pages, and Burgos Gil's monograph (2002; publisher as the README gives it). No cited author matches the pull request's author; Layer 1 is already in Tau Ceti.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The description past the point where its quotation is cut (the table of new units, and any sentence there on this roadmap) was not read; "106 new units in 27 supplier roadmaps" was not recounted.
- The series and publisher of burgos2002 (CRM Monograph Series 15) are not printed in the author's copy that was read; they are taken from the README's reference entry.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 380, 444, 473; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
