# Review of QWittVectors (pull request #5319 at 6addf30)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `35182ab` (0 lines), so this round read the pull request's title and description against this head. Accepted, with no finding: every sentence of the description about QWittVectors agrees with the README, `Suggested.lean` and the repository's pins at this head. No small correction and one format note, carried from the previous review and not blocking. Nothing is left for a human to decide.

## N01 — Extraction line numbers remain as locators in the README

"wagner lines 3198–3227" still stands in the DerivedModuleAlgebra import paragraph (line 1424), and the same pattern in §1.2 (line 86), §1.4 (line 112), §1.4a (lines 140–154), §1.5 (line 174), §1.6 (line 194), §1.8 (line 212), §9.4 (line 1207) and elsewhere. A reader holding the paper cannot use them; the theorem numbers and printed pages beside them suffice, as §§7.1a and 9.2a already cite.

## Previous findings

The previous review, of `35182ab`, had no finding (R-numbered) and no small correction; its one format note is accounted for here.

- N01 (extraction line numbers as locators) — not repaired: the folder is unchanged; "wagner lines 3198–3227" stands at line 1424: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.10 (the unit the description's table lists for RefinedTraceMethodsPartII), its Checks | p=5, S={1,5,7}, R=𝔽₅; p=2, S={1,2,3,4}; p=2, S={1,3}, R=ℤ | #W_S(𝔽₅)=5³=125=25·5; lengths s(1)=3, s(3)=1, 3+1=#S; Φ=(x₁, x₁³+3x₃) misses (0,1) over ℤ, 3 a unit in ℤ_(2) | agrees |
| §1.10 *Needs:* against the description's "seven big Witt declarations" | the names at the Tau Ceti pin `f98bd9c` | `restrict`, `frobenius`, `frobenius_restrict`, `verschiebung`, `restrict_verschiebung`, `wittVectorEquiv`, `truncatedWittVectorEquiv`: 7, all under `TauCeti/RingTheory/WittVector/Big/` | agrees |
| `BigWitt.exists_powerSeriesEquiv` as the description words it | N=0; R=ℤ, N=1 | N=0: jet modulo X is 1 on both sides (W_∅=0); N=1: (1−a₁X)⁻¹=1+a₁X mod X² | agrees |
| `BigWitt.etale_map`, `BigWitt.isPushout_frobenius_map` as the description words them | signature at this head | `hf : f.Etale`, `hS : (S : Set ℕ).Finite`, `hn : 0 < n`; description: étale map, finite S, n > 0 | agrees |
| Description: pins named by the supplier contracts | the repository's manifest | Mathlib `9a422c5…` (README line 1403), Tau Ceti `f98bd9c…` (line 1418); manifest: the same two commits | agrees |
| Description: "six more gaps … none is left" | the diff against `main`; the head | removed tokens: cyclotomic-contract, ordinary-derham, prismatic-frobenius, pd-presentation, dga-quotient, dga-bockstein (6) and cohomology-completion (→ DerivedModuleAlgebra §1.10); tokens at head: 0 | agrees |
| Title "Close 15 declared supplier gaps" | the description's own counts | 6 citations + 3 stated by consumer = 9 of 13; 9 + 6 of QWittVectors = 15 | agrees |
| Description: Lean changes of the folder | declarations against `main` | removed `TruncationSet`, `ghostPolynomial`, `ghost_image`; added the three `BigWitt` theorems; kept `framedGamma_existsUnique`; headings added §§1.10, 7.1a, 9.2a, none removed | agrees |

Rows for the untouched statements stand as in the previous review, of `35182ab`.

The diff changes no section, so there is no changed section that cites another roadmap; the citation table of the previous review stands. The description's supplier claims were resolved again:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| DerivedModuleAlgebra contract (unchanged) | DerivedModuleAlgebra §1.10 | yes, at this head, in its Layer 3 between §1.9 and §1.11 | yes: completion of unbounded complexes with bounded torsion | as the description's table says |
| §7.1a, §9.2a (unchanged) | DGAInfinity Layer 1 | yes, at this head | yes, as in the previous review | the DGAInfinity contract points to both sections |

- Source locators checked against the text: none this round (no passage changed; the seeded sample falls in no changed passage, and the README flags no locator as unverified).
- Library declarations opened at the pin: the seven of §1.10 (`Big/Basic.lean`, `Big/Frobenius.lean`, `Big/Verschiebung.lean`, `Big/PTypical.lean`), `TauCeti.BigWitt.ghost_image`, `TauCeti.BigWitt.truncatedPowerSeriesEquiv` (`Big/PowerSeries.lean`), `TauCeti.WittVector.continuous_frobenius` and `continuous_frobeniusEquiv_symm` (`TauCeti/RingTheory/WittVector/Frobenius/Basic.lean`, as the description says).
- Cross-roadmap facts of the description resolved: RefinedTraceMethodsPartII still carries `gap:bigwitt-ptypical-decomposition` against QWittVectors ("token kept"); HabiroCyclotomicCompletions §§4.1 and 5.2, DerivedDeRhamCohomology §§2.1–2.21 and 3.4–3.6, CrystallineCohomology §CR.4.6 and PrismaticCohomologyPartII §§3.16, 5.13, 5.18–5.20 are cited as the description says; §§9.5a and 9.6a exist; §§1.1–1.5 (with 1.4a) each carry an *In Tau Ceti:* line.
- Pull request text against this head: "Ten README files" and four `Suggested.lean` files — the diff against `main` has 14 files in the ten folders, none outside them. What follows the cut of the quoted description was not read. No summary block opens the description.
- Elaboration of `Suggested.lean` at the pins: four `sorry` warnings (lines 76, 87, 97, 114), nothing else.
- Automatic checks: all pass; the bare `import Mathlib` is a note only.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: #5417 also changes this folder and merges cleanly; no cited id dropped by an open pull request, none dropped by this one.

Overlap check: read HabiroCohomologyFoundations, PrismaticCohomologyPartII, HabiroRings; nothing shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share of locators: wagner. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap builds Wagner's q-Witt vectors and q-Hodge complexes (Wagner 2024, 2025), after Scholze's canonical q-deformations (2016) and Bhatt–Scholze (2019). §1.10 is Hesselholt's decomposition (The big de Rham–Witt complex, Proposition 1.10), used by RefinedTraceMethodsPartII for K-theory of cusps and truncated polynomial algebras. Rests on the README's sources and on hesselholt.

## Not verifiable

- The part of the description after the cut of the quoted text (the end of the shared-folder list): not available to this review.

## Source issues

- none

## For the human reviewers

- none
