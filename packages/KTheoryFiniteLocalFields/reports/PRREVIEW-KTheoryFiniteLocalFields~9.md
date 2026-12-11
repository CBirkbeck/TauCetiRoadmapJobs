# Review of KTheoryFiniteLocalFields (pull request #5313 at 405d8d2)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since `75279ac`, so the round read the pull request's title and description against the head, and the three commits since then that touch other folders of the pull request where they cite this roadmap. The title and description agree with the head. There is no finding; one small correction (the downstream-consumer line for §1.11 no longer names every section that cites it) and no format note. Nothing new is left for a human to decide; one licence question on untouched reference links is carried over.

## C01 — The consumer line for §1.11 names only §8.2 of SymplecticReidemeisterTorsionModSquares, while §8.1 now cites §1.11 as well

A reader of *Downstream consumers* who wants to know what depends on the definition of the slant components, as distinct from the Bockstein identity, is sent to §8.2 only. The line (`TauCetiRoadmap/KTheoryFiniteLocalFields/README.md`, line 1709) reads "SymplecticReidemeisterTorsionModSquares §8.2 uses §1.11 at ℓ = 2 over ℝ in weight two". At this head the Needs line of §8.1 in `TauCetiRoadmap/SymplecticReidemeisterTorsionModSquares/README.md` (line 1112) reads "KTheoryFiniteLocalFields §§1.8, 1.11", and the contract at line 1230 defines c₂₂ and c₃₁ as "the slant components of Section 1.11"; both were added after the consumer line was written. The line is not false, only incomplete.

The smallest change: "SymplecticReidemeisterTorsionModSquares §§8.1–8.2 use §1.11 at ℓ = 2 over ℝ in weight two …: §8.1 takes the slant components of c₂ on H₂(G;𝔽₂) and H₃(G;𝔽₂) from it, and §8.2 the identity", with the rest of the sentence as it stands.

## Previous findings

- none: the review of `75279ac` raised no finding, small correction or format note (it recorded the earlier R01, C01 and C02 as repaired), and the folder is unchanged since.

## Verified sound

| Statement | Instances | Left side (computed) | Right side (computed) | Result; change |
|---|---|---|---|---|
| §1.11 as cited by SymplecticReidemeisterTorsionModSquares §8.1 and its contract (ℓ=2, A=ℝ, i=2) | k=2 and k=3; Gal(ℂ/ℝ)=C₂, μ₂^⊗2=𝔽₂ constant | z∖c₂ lies in H^(4−k): H²(C₂;𝔽₂)=𝔽₂·t² for k=2, H¹(C₂;𝔽₂)=𝔽₂·t for k=3 | contract: values in H²_et(ℝ,μ₂^⊗2)=𝔽₂ and H¹_et(ℝ,μ₂^⊗2)=𝔽₂ | Agree; none |
| §1.11 identity at the consumer's instance | k=3, β_et = Bockstein of ℤ/2→ℤ/4→ℤ/2 on 𝔽₂[t] | β_et(t)=Sq¹t=t²≠0, bijective H¹→H² | (β_G z)∖c₂ ∈ H², so β_et(c₃₁(z))=c₂₂(β_G z) typechecks in 𝔽₂ | Consistent with §8.2's use; none |
| Contract's H²(G;𝔽₂)=Hom(H₂(G;𝔽₂),𝔽₂) | field coefficients 𝔽₂ | Ext¹_(𝔽₂)(H₁(G;𝔽₂),𝔽₂)=0 | universal coefficients over a field give the equality | True; none |
| Description: counts | diff of head against merge base `8671a3a` | 8 READMEs changed; new headings 0.26, 5.9, 1.11, 6.15, 5.17, 6.14, 4.5 = 7 units in 5 suppliers | gap tokens removed: flat-kunneth, homological-low-degree, least-r-period, perfect-homotopy-invariance, real-chern-bockstein-compatibility = 5; 3 consumers | "7 units", "5 gaps", "3 consumers", "README files only (8)" hold; none |
| Description: 24 requests | 5 closed + 2 stated with token kept + rows of the table | table has 17 rows | 5+2+17 = 24 | Holds; none |
| Description: this folder's row and hypotheses note | §1.11, §6.15 at head | §1.11: "ℓ a prime invertible in A", m∈{ℓ,ℓ²}, differential d∘f − (−1)^n f∘∂ | §6.15: separably closed with ℤ/n, ℤ_ℓ; perfect char p with ℤ/p^ν, ℤ_p | As described; none |

The rows of the previous review for the untouched statements (§1.11 and §6.15 with their Checks, the consumer lines, the headline row) stand as in the review of `75279ac`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SymplecticReidemeisterTorsionModSquares §8.1 (changed outside the folder) | KTheoryFiniteLocalFields §1.11 | yes | yes: slant product z∖cᵢ^(ℓ)(ρ) ∈ H^(2i−k)_et for every k ≥ 0, at ℓ=2, A=ℝ, i=2 | definition is in §1.11's statement |
| SymplecticReidemeisterTorsionModSquares §8.2 | KTheoryFiniteLocalFields §§1.8, 1.11 | yes | yes: β_et(z∖cᵢ)=(β_G z)∖cᵢ for k ≥ 1 | as in the previous review |

- Change since `75279ac`: 0 lines in the folder; three commits change `README.md` of RefinedTraceMethodsPartII, SchemeKTheoryOperations and SymplecticReidemeisterTorsionModSquares, all folders of this pull request with reviews of their own. Only the last cites this roadmap (rows above).
- Pull request text: title and every sentence about this folder checked against the head; also the counts, the list of skipped identifiers (1.10 and 6.14 here), the description of the changed `real-chern-bockstein` contract (line 1230 of the consumer) and "Every cited roadmap is on main" for the roadmaps the new sections cite (SchemeKTheoryOperations, GeneralAlgebraicKTheory; GeneralizedCohomology G3.2, G3.4, G3.6 and GeneralAlgebraicKTheory §5.9 exist on main). No sentence contradicted; no change of this folder left unstated.
- Record: merge base to head is still 38 insertions, 0 deletions in `README.md`; no layer or heading removed or retitled; `Suggested.lean` unchanged.
- Overlap check: read SchemeKTheoryOperations, ArithmeticKTheory, RefinedTraceMethods; as in the previous review, Chern classes and their K-level Bockstein compatibility are owned by SchemeKTheoryOperations §7.3a and cited; the slant identity (§1.11) and separably closed rigidity (§6.15) are owned here; nothing else shared. No cited id is dropped by an open pull request; nine open pull requests change this roadmap and all merge cleanly with this head.
- Automatic checks: all passed in the worker's run. Dependency output: `depcheck: 28 roadmaps, 138 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: 5 `sorry` warnings and nothing else.
- Cross-roadmap citations resolved: 2 into this roadmap (table), 4 section ids on main for the description. Library declarations opened: 0 (no changed statement). Source locators checked: 0 (the changed passages add none).
- Source independence: changed passages only; the folder has no changed passage, and the consumer's changed lines that cite it carry no source wording; as in the previous review, 2 texts compared (K-book, Abdurrahman–Venkatesh), none shared; largest share K-book, 76 lines of the README cite it; no layer added, removed or reordered, so the contents were not compared again.
- Research link: §6.15 is Suslin's rigidity theorem (Suslin 1983; K-book Theorem VI.1.3), used by MotivesAndAlgebraicCyclesPartII §7.6. §1.11 is the Bockstein compatibility of étale Chern classes that Abdurrahman–Venkatesh (2023, §1.3.3, (1.10)) use, as SymplecticReidemeisterTorsionModSquares §8.2 cites it. Rests on the READMEs and the texts read for the earlier review.

## Not verifiable

- None in the changed passages. The fifteen seeded targets lie in untouched text that no change since `75279ac` cites or alters; they were not re-read against their sources in this incremental round.

## Source issues

- none

## For the human reviewers

- Licence (untouched by this change): `TauCetiRoadmap/KTheoryFiniteLocalFields/README.md` lines 1807 and 1809 link web.archive.org copies and lines 1818–1819 ResearchGate uploads; whether these copies are author-authorised was not checked.
