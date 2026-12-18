# Review of BorelRegulators (pull request #4856 at ec6dfd8)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 51 lines changed since `07d4593`, which repair both small corrections of the previous review. §1.3 keeps its statement and names the pinned Tau Ceti theorem that proves it, `Suggested.lean` drops the restatement, and the contract on SemisimpleAlgebras for the divisibility of splitting degrees by the index is replaced by a citation of the pinned `TauCeti.Algebra.IsSplittingField.index_dvd_finrank`; each was checked at the pin and is correct. There is no finding. Two small corrections (a count in the description that disagrees with itself, and a Tau Ceti baseline commit that predates the declarations now cited) and five format notes, none blocking; the manifest question for the human reviewers remains.

## C01 — The description counts the citations of existing material as 33 in one sentence and as 32 in another

The second bullet of the description says "140 gap declarations become ordinary citations: 107 of the new units and 33 of what main or the pins had", and the paragraph on CountingBundlesAndHallAlgebrasOfCurves then says "Two contracts among the 32 above are derived". No 32 stands above it, so a reader cannot tell which total is meant. This folder is one place where the count moved: since the last reviewed head its contract on SemisimpleAlgebras became a citation of a pinned declaration. "Two contracts among the 33 above" would agree with the bullet, if 33 is the count intended.

## C02 — The Tau Ceti contracts give a baseline commit at which the declarations now cited do not exist

The paragraph under "From Tau Ceti" opens "The baseline is Tau Ceti commit 2fd255d997f47c0b5d834ee416c7015d55444ce5" (README line 763), and the contract three paragraphs below it now cites `TauCeti.Algebra.IsSplittingField.index_dvd_finrank` "in the same file" (line 767), as §1.3 cites `TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm` and `TauCeti.NumberField.finrank_tateEmbeddingSpace_pred` (line 109). None of the three is in the library at commit `2fd255d`; all three are at the pinned commit `f98bd9c` (TauCeti/Algebra/CentralSimple/Index.lean, TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.lean, TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.lean). A reader who checks the citations at the stated baseline finds nothing. Naming the pinned commit in that sentence, or saying "at the pin" for the three declarations, would make it true.

## N01 — §1.3 now opens "The theorem applies to every Z" before any theorem is named

The words replaced a Lean name (README line 89). "The theorem of this section" or "The statement below" would give the sentence its subject.

## N02 — The Layer 3 Dependencies paragraph (line 331) and the first sentence of the AdelicAlgebraicGroups contract (line 793) still leave out AdelicAlgebraicGroups §1.2

The *Needs:* line of §3.5 names §1.2; adding it to both would make them agree with the items.

## N03 — ClassicalArithmeticCompletion has no subsection of its own under the supplier contracts

What it supplies (§§7.26, 7.44) is said inside the paragraph on gap:inner-type-a-structure under "From TauCetiRoadmap.AdelicAlgebraicGroups"; a short subsection of its own would make the list of suppliers complete.

## N04 — Locators throughout the README also give line numbers of a text extraction

Fifty lines carry such references (for example "poonen2017 line 1396–1446" in §3.1). A reader holding the book cannot resolve them; the theorem number and printed page suffice.

## N05 — Six contracts on other roadmaps remain declared, all as on `main`

gap:integral-chern-calibration, gap:inner-type-a-structure, gap:graded-indecomposable-api, gap:multiplicative-serre-comparison, gap:universal-deligne and gap:infinitesimal-classifying-comparison. None is introduced by this pull request. Each would be closed the same way: state it in the supplier named in the contract as a new section at the end of its layer and cite that section, or state it in this roadmap where it is special to it.

## Questions for the author

- The title and the opening paragraph count 187 closed declarations (140 + 47). Against the merge base, the READMEs lose 189 lines carrying a "must provide" contract, in 29 READMEs, and 183 distinct `gap:` labels in 28; the description names three as not counted. Neither count gives 187 exactly, and the quoted description is cut before its table, so I could not reconcile them. Is 187 still the count at this head, after the contracts closed since by pinned declarations?

## Previous findings

The previous review (of `07d4593`) had no finding (no R item). Its small corrections and format notes:

- C01 (pinned Tau Ceti proves §1.3, still stated with `sorry`) — repaired: line 109 reads "*In Tau Ceti:* `TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm` (with dₙ written as the real dimension of `TauCeti.NumberField.tateEmbeddingSpace` in twist n−1)"; the Lean restatement is gone and the module docstring says so. The repair leaves C02 and N01 above.
- C02 (gap:splitting-degree-index asks for what the pin proves) — repaired: the contract paragraph is removed; the *Needs:* line of §3.1, the Layer 3 Dependencies, the proof route and the Tau Ceti contract name `TauCeti.Algebra.IsSplittingField.index_dvd_finrank`.
- N01 (§1.2 missing from the Layer 3 dependencies) — not repaired: line 331 reads "AdelicAlgebraicGroups §§1.4,2.2–2.5,2.8,3.4,4.2". Written again as N02.
- N02 (no supplier subsection for ClassicalArithmeticCompletion) — not repaired: no `### From …` heading names it. Written again as N03.
- N03 (extraction line numbers in locators) — not repaired: 50 lines. Written again as N04.
- N04 (seven contracts inherited from `main`) — partly repaired: six remain. Written again as N05.

## Verified sound

| Statement | Instances | Computed (left) | Computed (right) | Result |
|---|---|---|---|---|
| §1.3 leading term against the pinned theorem now named | F=ℚ, n=2; F=ℚ, n=3; F=ℚ(i), n=2 | d: README r₂=0; r₁+r₂=1; r₂=1. c: ζ(−1)=−1/12; ζ′(−2)=−ζ(3)/(4π²); ζ(−1)·L′(−1,χ₄)=−G/(6π) | pin: d=(if Even n then 0 else r₁)+r₂ = 0; 1; 1. q·√Δ·π^(d−Nn)·ζ_F(n): q/6; q·ζ(3)/π²; q·G/(3π) | q=−1/2; −1/4; −1/2, nonzero rationals; README and pinned statement agree on d, hypotheses and all five conclusions (pin adds ζ_F(n)>0, which the README also states) |
| `TauCeti.Algebra.IsSplittingField.index_dvd_finrank` as the changed contract describes it | ℍ over ℝ, L=ℂ; M₂(ℝ), L=ℝ; ℍ, L=ℝ; L infinite | index 2; 1; 2; any | finrank 2; 1; 1 (ℝ does not split ℍ, hypothesis fails); 0 | 2∣2, 1∣1, k∣0: holds with no finiteness or separability hypothesis, as the README now says; A is central simple and finite-dimensional in the file's variables |
| §3.1 proof route with the new citation | quaternion algebra over ℚ ramified at {2,∞}, L=ℚ(i) | invariants 1/2, 1/2: period lcm = 2; local degree at 2 is 2, ∞ complex, so L splits | index ∣ [L:ℚ]=2 (pinned theorem); denominator 2 ∣ index | period = index = 2 = a; the route's inequality chain closes with divisibility |
| `period_eq_index` (statement the changed *Needs:* line serves) | M_n(ℚ); Hamilton quaternions over ℚ | order 1; 2 | index 1; 2 | equal; statement unchanged, still not in the pinned library |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `07d4593`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | LFunctions Layer 3 | yes, on main ("Layer 3: Dedekind zeta") | yes: the continuation and completed functional equation of ζ_F | *Needs:* line unchanged |
| §3.1 | ClassFieldTheory Layers 5 and 10 | yes, on main ("Layer 5: local coefficients, the Brauer group, the local invariant, and duality"; "Layer 10: global carriers, the Brauer sequence, and the sum of local invariants") | yes: local invariants, the exact sequence, injectivity of localization | unchanged citation |
| §3.1 | SemisimpleAlgebras Layer 6 | yes, on main under RepresentationTheory ("Layer 6: the Brauer group and splitting fields") | yes: division factor and finite splitting fields; the divisibility is no longer asked of it | contract paragraph removed |
| §3.1 | ArithmeticGaloisDuality §§R02.4.6–R02.4.7 | yes, on main ("R02.4.6 All-place kernels, Grunwald–Wang and character roots"; "R02.4.7 Cyclic extensions with prescribed local degrees") | yes: cyclic degree-a extension with full local degree on S | unchanged citation |
| Layer 3 Dependencies | the same four, with ArithmeticGaloisDuality R02.4.5b | yes ("R02.4.5b Grunwald–Wang and its exceptional class") | yes | only the Tau Ceti item changed |

- Change since `07d4593`: 12 lines in, 39 out, in README.md and Suggested.lean; no heading, layer or source added or removed; one Lean declaration removed (the §1.3 restatement), whose README item keeps its full statement. Against the merge base the six layers keep their ids and titles.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.LFunctions.dedekindZeta_continuation_leadingTerm` (TauCeti/NumberTheory/LFunctions/DedekindZeta/LeadingTerm.lean), `TauCeti.NumberField.finrank_tateEmbeddingSpace_pred` and `TauCeti.NumberField.tateEmbeddingSpace` (TauCeti/NumberTheory/NumberField/TateEmbedding/Basic.lean), `TauCeti.Algebra.IsSplittingField.index_dvd_finrank` (TauCeti/Algebra/CentralSimple/Index.lean); all exist under the names the README gives. None exists at commit `2fd255d` (C02).
- Source locators checked: 1, in the seeded sample where it falls in a changed passage: poonen2017, Theorem 1.5.36(iv) with the proof of (iii), printed page 26 (poonen2017 line 1396–1446), supports §3.1; the source closes with an inequality where the README's route uses the pinned divisibility.
- Cross-roadmap citations resolved: 6 (table above).
- Pull request text against this head (the quoted part): "51 README files and fifteen Lean files" holds (51 and 15 counted); "Citations in 29 consumer roadmaps" holds; "In HodgeClassesForJacquetLanglands and BorelRegulators, §1.3 keeps its statement and names the Tau Ceti declarations that realise it, and `Suggested.lean` drops its restatement" holds for this folder; the 33/32 disagreement is C01, the total is the question above. Outside the roadmap folders the pull request changes nothing.
- Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass.
- Elaboration of TauCetiRoadmap/BorelRegulators/Suggested.lean: three `declaration uses sorry` warnings (lines 50, 62, 78), nothing else; the three elaborated signatures lose no binder and are unchanged by the diff.

Overlap check: read Polylogarithms, MotivicEtaleKTheory, PeriodsAndSpecialValues (the vocabulary lists; the results list is empty); nothing shared. #5417 also changes this roadmap and merges with this head without conflict; no open pull request drops an id it cites.

Source independence: changed passages only; 5 changed passages compared with 1 source (poonen2017 for the §3.1 route), none shared, the others cite library declarations and restate no source; largest share burgos2002, 19 of 46 parenthesised locators as counted in the earlier full review; contents not compared: no layer added, removed or reordered.

Research link: the headline targets are Borel's regulator and zeta-covolume theorems (Borel 1974, 1977) and the Borel–Beilinson comparison (Burgos 2002; Beilinson 1985); Polylogarithms and PeriodsAndSpecialValues consume them. Rests on the README's summary and its Downstream consumers.

Scope: mainstream mathematics — number theory and algebraic K-theory; headlines stated in Borel, Ann. Sci. ENS (4) 7 (1974) and Ann. Scuola Norm. Sup. Pisa (4) 4 (1977), both read from the journal title pages, and Burgos Gil's monograph (2002; publisher as the README gives it). No cited author matches the pull request's author; Layer 1 is already in Tau Ceti.

## Not verifiable

- weil1961 (waived) and beilinson1985 (uncertified) are cited by locator only, as the manifest settles.
- The description past the point where its quotation is cut (the table of new units, and any sentence there naming this folder's two closed contracts, on AdelicAlgebraicGroups §2.8 and on the pinned divisibility theorem) was not read.

## Source issues

- none

## For the human reviewers

- **Licence.** borel1980 (Borel's Errata-Corrigé to borel1977) is cited in TauCetiRoadmap/BorelRegulators/README.md (lines 29, 382, 446, 475; reference list line 869) but has no entry in packages/BorelRegulators/sources.toml; this pull request carries no manifest.
