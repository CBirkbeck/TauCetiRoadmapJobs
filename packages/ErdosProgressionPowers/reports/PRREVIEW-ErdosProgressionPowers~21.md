# Review of ErdosProgressionPowers (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains, and the citation changes still resolve to the required supplier statements. The 40 intervening changed lines are generated reports inherited from main; two small corrections concern their descriptions of proofs and dependencies and belong in a separate follow-up. There are no format notes or outstanding questions for human reviewers.

## C01 — Untouched text: PROGRESS.md line 26 misidentifies the implemented Stirling proof

The phrase “derived from the native Stirling sequence by telescoping” sends readers to a proof the cited implementation does not use. At the report's library revision `42c2323`, `TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Envelope.lean`, lines 269–300, obtains the logarithmic bound from `TauCeti.log_Gamma_sub_lt_sum_stirlingTerm`, identifies the factorial using the Gamma recurrence, and exponentiates. In a separate update of the inherited report, replace “by telescoping” with “using the first upper bound for the log-Gamma remainder”. The inequality itself agrees with the implementation.

## C02 — Untouched text: STATUS.md line 41 omits the consecutive-product argument's arithmetic dependencies

The claim that §7.1 “is independent of Layers 0–6 apart from the prime estimates” understates the work its route uses. `TauCetiRoadmap/ErdosProgressionPowers/README.md`, lines 1214–1216, explicitly invokes §4.3; lines 1313–1316 invoke §4.4, and the layer Dependencies at line 1456 also include Layer 0. In a separate update of the inherited report, say that §7.1 uses the elementary progression arithmetic, deletion and factorial bounds, and prime estimates, while avoiding the Frey comparison and character-family endgame.

## Previous findings

The previous review at `5ec944d` had no findings, small corrections or format notes.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3 deletion and cardinal bound, cited by the added progress paragraph | n=d=1, k=5, J=range(5), A=(1,2,3,4,1) | Delete {2,3}; retain {0,1,4}; product 2 divides 24; retained size 3=5−2. | agrees | none |
| Least maximizer and distance divisibility | Same A; p=2, i=1; also empty J | Maximizer 3; 2^v₂(A₁)=2 divides distance 2; empty maximizer 0, retained product 1 divides 24. | agrees | none |
| Exact-size subset versus the deletion set | k=4, J=range(4), all Aᵢ=1 | Deletion retains 4; an extracted subset has 4−2=2 elements and product 1 dividing 6. | exact size belongs to the subset theorem | none |
| §4.4 factorial upper bound | m=1,2; excluded m=0 | 1≤1.002274449; 2≤2.000652048; at 0 the displayed Lean-totalized bound would be 1≤0. | positive-index hypothesis necessary | C01 concerns proof description only |
| Stirling-sequence upper bound | m=1 and m=0 | 1.922115514≤1.926487268; at 0, 0≤√π. | agrees with the native sequence | none |
| Regrouped Frey discriminant formulas in STATUS.md | n=d=1; triple (0,1,2); quadruple (0,1,2,3) | First Δ=64·1²·2²·3²=2304; second κ=−2, A=4, B=6 gives Δ=49152; both nonzero. | algebraic identities agree | none |
| Regrouped progression Fermat identities | Same terms, trivial coefficient factorization | 1−2·2+3=0; 1·4−2·3=−2=κd². | identities agree | none |
| §7.1, cited by the added frontier entry | n=1, k=2; boundary k=1, n=4 | Product 2 has v₂=1, incompatible with any exponent ≥2; excluded boundary product 4=2². | length hypothesis necessary | C02 concerns dependencies only |

Rows for untouched statements stand as in the previous review of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 and supplier contract | EllipticCurves §8.4 | yes, README line 2332 | yes: semistable algorithmic–Artin comparison | Same statement as previously reviewed; the other four references to this section agree. |
| From EllipticCurveModularity | EllipticCurveModularity §R29.3.5 | yes, README line 591 | yes: attached normalized weight-two newform at conductor level, trivial character, integral coefficients | Supplier passage unchanged since the previous review. |
| From EllipticCurveModularity | EllipticCurveModularity §R29.4.3 | yes, README line 744 | yes: every attached newform has level equal to the conductor | Supplier passage unchanged since the previous review. |

- Change scope: README and Suggested.lean unchanged since `5ec944d`; the 40 lines in PROGRESS.md and STATUS.md equal the merge-base text. The PR itself changes six citation lines, preserves all seven layers, and leaves `core = true` intact.
- Sources: §4.3's deletion argument and §4.4's bound compared with BS20, cached arXiv v1, §9 proof, lines 1253–1270; §4.3 is the only seeded target reached by the new report text. No source or target was added.
- Library evidence: six deletion definitions/theorems read in `TauCeti/NumberTheory/ProgressionPowers/ValuationDeletion.lean`, lines 46, 97, 126, 136, 152 and 203, and three Stirling theorems in `TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Envelope.lean`, lines 269–300, at the generated reports' revision `42c2323`; the normalization hypotheses of `TauCeti.isSemistable_freyCurve` checked at the pin in `TauCeti/AlgebraicGeometry/EllipticCurve/FreyCurve/Basic.lean`, line 322.
- Supplier citations: three sections re-resolved, as tabulated. The nearest-roadmap ownership passages were reread; no newly owned mathematical object is introduced.
- Pull request text agrees with this folder's citation-only revision; its totals of 91 READMEs and 15 Suggested.lean files match the diff. No change lies outside the declared folders and the PR's fingerprint record.
- Dependency check: `depcheck: 169 roadmaps, 1179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; independent `lake env lean` elaboration passed with eight `declaration uses sorry` warnings and no errors. No Lean signature changed, so no new padding or binder probe was needed.
- Filed text: none found.

Overlap check: read EllipticLegendreCharacterInterfaces, EllipticCurveModularityPartII and AnalyticNumberTheoryPartI, including their available open revisions; they own general Legendre interfaces, modular comparisons and analytic estimates respectively, while progression specializations and deletion remain here. No new overlap arises. The reported shared-folder change in #6810 merges cleanly; no cited id is dropped.

Source independence: changed passages only; two added mathematical paragraphs compared with BS20 and the two cited Tau Ceti files, with no copied expository passage found. BS20 remains the source with the largest share (71 key occurrences in the unchanged README); no layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layers 0–6 prove Bennett–Siksek (2020), Theorem 2, under explicit prime estimates, and fixed-length finiteness through Darmon–Granville (1995) and Faltings (1983); Layer 7 proves Erdős–Selfridge (1975). This rests on the README's summary and on BS20 as read.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020), 355–392 (verified on the journal's page); Erdős–Selfridge, Illinois J. Math. 19 (1975), and Darmon–Granville, Bull. LMS 27 (1995), as the README's references give them. No cited author matches the pull request's author.

## Not verifiable

- The fingerprint report for this head could not be made; classification kinds in the PR's record were not assessed.
- BS20's published page-384 locator was not independently certified: the available extraction is arXiv v1, where the corresponding deletion and Stirling passage was read in §9.

## Source issues

- none

## For the human reviewers

- none
