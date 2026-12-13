# Review of QWittVectors (pull request #5319 at 35182ab)

**Verdict:** accepted

**Summary.** An incremental re-review of the 121 lines changed since `c13d719`, and of the pull request's title and description against this head. Accepted, with no finding: the two DG-algebra statements now stand as §7.1a and §9.2a and are cited by id, and `Suggested.lean` states the inverse-limit power-series comparison and the two halves of étale base change on Tau Ceti's big Witt carrier, each agreeing with Hesselholt's Proposition 1.14 and Theorem 1.25 and with the README. No small correction and one format note, not blocking. Nothing is left for a human to decide.

## N01 — Extraction line numbers remain as locators in text this change did not rewrite

"wagner lines 3198–3227" still stands in the DerivedModuleAlgebra import paragraph (line 1424), and the same pattern in §1.4a (lines 142 and 154), §1.6 (line 194), §7.2, §9.3 and the References (line 1491). The theorem numbers and printed pages beside them suffice; the new §§7.1a and 9.2a already cite that way.

## Previous findings

The previous review had no finding (R-numbered); its two small corrections and its format note are accounted for here.

- C01 (the two DG-algebra targets had no id and stood in the supplier contracts) — repaired: they are `### 7.1a` and `### 9.2a`, each with its own *Needs:* line; §§7.2 and 9.3, both Dependencies lists, the scope paragraph and the DGAInfinity contract cite them by id.
- C02 (two statable headlines unstated, the docstring giving no reason) — repaired: `BigWitt.exists_powerSeriesEquiv`, `BigWitt.etale_map` and `BigWitt.isPushout_frobenius_map` are stated; the docstring says so; §§1.4a and 1.6 name them.
- N01 (extraction line numbers as locators) — not repaired: "wagner lines 3198–3227" stands at line 1424, and the pattern in untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `BigWitt.exists_powerSeriesEquiv` against §1.4a and Hesselholt Proposition 1.14 | R=ℤ, N=1; the wrong model (1−a_d t^d) without inverse; R=0 | γ_∞(a) mod t² = 1+a₁t; pin: `truncatedPowerSeriesEquiv` gives (1−a₁X)⁻¹ = 1+a₁X mod X²; wrong model gives 1−a₁t, excluded; zero ring: both sides trivial | agrees |
| Same: the reductions fix γ | N ranges over all ℕ, `jet R (N+1)` | pin: `PowerSeries.eq_of_forall_jet_eq`, a series is determined by its jets; so the condition leaves one γ | holds |
| `BigWitt.etale_map` against §1.6 and Hesselholt Theorem 1.25 | S=∅; S=Div(p), ℤ→ℤ[1/p] | W_∅=0, 0→0 étale; ghost image {b₂≡b₁ mod p}→ℤ[1/p]², a localization at p; S finite in README, Lean and source | agrees |
| `BigWitt.isPushout_frobenius_map` | S=Div(p), n=p, ℤ→ℤ[1/p]; n=1; S/n=∅; n=0 | ℤ[1/p]²⊗ℤ along b₂ kills (p,0), a unit multiple of (1,0): ℤ[1/p]=W_Div(1)(ℤ[1/p]); F₁=id, trivial square; target 0 on both sides; n=0 excluded by `0 < n` | holds |
| Same: orientation of the square | `CategoryTheory.IsPushout f g inl inr` at the pin | f=W_S(f), g=F_n on R, inl=F_n on R′, inr=W_(S/n)(f); commutes by `BigWittVector.frobenius_map`; R, R′ in one universe as the docstring says | agrees |
| §7.1a, §9.2a (moved, text unchanged but one sentence each) | the moved paragraphs against the text of `c13d719` | statements, bullets, locators identical; added: "belongs at the end of DGAInfinity Layer 1, which does not state it"; DGAInfinity Layer 1 at this head ends at §1.4 | agrees |
| Description: Lean changes of the folder | diff against `main` | removed `TruncationSet`, `ghostPolynomial`, `ghost_image`; added the three `BigWitt` theorems; kept `framedGamma_existsUnique`; headings added §§1.10, 7.1a, 9.2a, none removed: all stated | agrees |
| Title "Close 15 declared supplier gaps" | as in the previous review | 9 + the six of QWittVectors = 15; unchanged by this head | agrees |

Rows for the untouched statements stand as in the previous review, of `c13d719`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.1a | DGAInfinity Layer 1 | yes, at this head (§§1.1–1.4) | yes: §1.1 DG algebras and their maps | §7.1 there is the DG-category quotient |
| §9.2a | DGAInfinity Layer 1 | yes, at this head | yes: §1.1 DG algebras and the cohomology algebra | |
| §9.2a | AInfCohomology §AI.1.4 | yes, on main | yes: the Bockstein complex with termwise injective scalar | |
| §9.3 | DGAInfinity Layer 1; EnhancedDerivedSheaves §0.3 | yes, at this head; on main | yes, as in the previous review | only the in-folder item of the line changed |
| §1.6 (sentence added, *Needs:* unchanged) | SchemeAndStackFoundations §§0.23a, 0.29 | yes, on main | yes: étale topological invariance; scheme Frobenius | |

- Source locators checked against the text: 2 (Hesselholt Proposition 1.14, `hesselholt` line 589; Theorem 1.25, `hesselholt` line 811: étale, S finite, n positive, cocartesian square). Of the seeded targets, §§7.2 and 9.3 changed only in their *Needs:* lines; their locators stand as checked before.
- Library declarations opened at the pin: `TauCeti.BigWittVector.map`, `.frobenius`, `.restrict`, `.frobenius_map` (`TauCeti/RingTheory/WittVector/Big/`), `TauCeti.BigWitt.truncatedPowerSeriesEquiv` (`Big/PowerSeries.lean`), `PowerSeries.jet` (`TauCeti/RingTheory/PowerSeries/Jet.lean`), `RingHom.Etale`, `CategoryTheory.IsPushout`; the four files the contracts name exist.
- Duplication: no étale or pushout statement on `BigWittVector` and no inverse-limit series comparison in the pinned Tau Ceti; no other roadmap, open or on main, declares the three names.
- Elaboration of `Suggested.lean` at the pins: four `sorry` warnings (lines 76, 87, 97, 114), nothing else. Elaborated types compared with §§1.4a, 1.6 and 8.1: no binder lost.
- One-tactic probe of the three new theorems (`simp`, `infer_instance`, `exact?`): none closes.
- Automatic checks: all pass; the bare `import Mathlib` is a note only.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text against this head: title, the sentence on the `Suggested.lean` of QWittVectors, the table of new units and the notes on QWittVectors (pins, six other declarations as §§7.1a and 9.2a, three more headlines) agree with the head; what follows the cut of the quoted description was not read. Changes outside the pull request's ten folders: none. #5417 also changes this folder and merges cleanly.

Overlap check: read HabiroCohomologyFoundations, PrismaticCohomologyPartII, HabiroRings; nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (hesselholt), none shared; largest share of locators: wagner. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap builds Wagner's q-Witt vectors and q-Hodge complexes (Wagner 2024, 2025), after Scholze's canonical q-deformations (2016) and Bhatt–Scholze (2019). §1.10 is Hesselholt's decomposition (The big de Rham–Witt complex, Proposition 1.10), used by RefinedTraceMethodsPartII for K-theory of cusps and truncated polynomial algebras. Rests on the README's sources and on hesselholt.

## Not verifiable

- The printed page numbers of the Wagner locators in §§7.1a and 9.2a: the page markers of the text at hand do not follow the printed pages; the proposition and section numbers were checked in the previous review, and the pages are those the README had before.

## Source issues

- none

## For the human reviewers

- none
