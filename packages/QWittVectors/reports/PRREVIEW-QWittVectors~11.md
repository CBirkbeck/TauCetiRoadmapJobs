# Review of QWittVectors (pull request #5319 at 1784841)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `fd8a500`, so this round reads the pull request's title and description against this head. Accepted, with no finding: the title's count of nine closed gaps, the six new units, the row for QWittVectors §1.10, the note on the pins and the seven big Witt declarations, and "Every cited roadmap is on `main`" all agree with the head. Two small corrections and one format note are carried from the previous review, all three on text this pull request does not change and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README Layer 1 and `Suggested.lean`, the pinned Tau Ceti now realises the big Witt layer

Not a remark on this change; carried from the previous review. At the Tau Ceti commit that "From Tau Ceti" names, `TauCeti.BigWitt.TruncationSet` and `ghostPolynomial` realise §1.1, `TauCeti.BigWitt.ghost_image` (in `TauCeti/RingTheory/WittVector/Big/Ghost.lean`) realises §1.2, `TauCeti.BigWittVector` with `restrict`, `frobenius` and `verschiebung` realises parts of §§1.3–1.4, and `wittVectorEquiv` and `truncatedWittVectorEquiv` realise §1.5. The headline `BigWitt.ghost_image` of `Suggested.lean` (line 82) restates the library's theorem, and the module docstring's sentence that the big Witt results "need its functorial ring carrier" no longer holds at the pin.

In a separate revision: give these items an *In Tau Ceti:* line each, keeping their statements; drop the `sorry`'d restatement of the ghost-image criterion and its two supporting definitions from `Suggested.lean`; correct the docstring.

## C02 — Untouched text: six supplier gaps remain from `main`

`gap:cyclotomic-contract`, `gap:ordinary-derham`, `gap:prismatic-frobenius`, `gap:pd-presentation`, `gap:dga-bockstein` and `gap:dga-quotient` are still declared (Exact supplier contracts, and the *Needs* and Dependencies lines that name them). This pull request adds and alters none of them, and its description does not claim to close them. Each is repaired as the cohomology-completion one was: state it in the supplier its contract names, as a new section at the end of the layer it extends, and cite that section; or state it in this roadmap where it is special to it.

## N01 — The DerivedModuleAlgebra import paragraph keeps a locator no reader can resolve

In "Import §1.10 for unbounded cochain completion …" (line 1382), "wagner lines 3198–3227" names lines of a private text extraction; "Wagner v5 Lemma 4.25 and proof, pp. 64–65", in the same parenthesis, is the locator. Drop the line numbers. The same pattern stands in untouched text elsewhere in the README, for instance in §1.5 (line 162), where Remark 2.7 and the printed page 11 suffice.

## Previous findings

The previous review had no finding (R-numbered); its small corrections and format note are accounted for here.

- C01 (Layer 1 realised by the pinned Tau Ceti) — not repaired; the folder is unchanged since `fd8a500`: C01 above.
- C02 (six gaps inherited from `main`) — not repaired; untouched text: C02 above.
- N01 (extraction line numbers as a locator) — not repaired: "wagner lines 3198–3227" stands at line 1382: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.10, the unit the description's table lists (unchanged) | p=3, R=𝔽₃, S={1,2,3,6} | S∩J₃={1,2}; P_S(1)=P_S(2)={1,3}, s=2 each; ℤ/9 × ℤ/9 has 81 elements; W_S(𝔽₃) has 3⁴=81 | holds |
| §1.10 against the contract RefinedTraceMethodsPartII still declares on main | R a ℤ_(p)-algebra, any truncation set S | contract: W_S(R) ≅ ∏ over d ∈ S∩J_p of W_{s_S(d)}(R), with restriction, F_n, V_n up to the unit n, F_p, V_p; §1.10: same, under "every element of S∩J_p a unit", which a ℤ_(p)-algebra satisfies | §1.10 covers the request; "token kept" is true (one token, contract line present on main) |
| Title "Close 9 declared supplier gaps" | tokens the diff against main removes, per folder | BelyiMaps 1, DirectSummandsAndBigCohenMacaulay 4, K3SurfacesAndSymplecticBoundedness 1, ProfiniteCohomologyPartII 2, QWittVectors 1 (`gap:cohomology-completion`): 9 | agrees |
| "6 gap declarations become ordinary citations … 3 stated by their consumer" | same diff | citations: DerivedModuleAlgebra §1.10, §K0.8, DGAInfinity §8.5, SporadicOrders §1.3 (new), and two of sections on main; stated by consumer: §6.1, §6.5, §7.9: 6+3=9 | agrees |
| "6 new units in 6 supplier roadmaps" and the table | headings the diff adds | §8.8, §8.5, §K0.8, DerivedModuleAlgebra §1.10, QWittVectors §1.10, SporadicOrders §1.3: six, one per supplier | agrees |
| "Ten README files", two Lean files | diffstat against main | 10 `README.md`; `Suggested.lean` of SporadicOrders (19 lines) and BelyiMaps (1 line); nothing outside the ten folders | agrees |
| "3 … keep their token"; one "not closed" | the consumers on main | `bigwitt-ptypical-decomposition`, `etale-order-discriminant`, `completed-unramified-inertia` and `normal-semigroup-cohen-macaulay` all still declared on main; 9+3+1=13 | agrees |
| Note "QWittVectors names the repository's pins" | manifest of the head | Tau Ceti `f98bd9c…`, Mathlib `9a422c5…`: the two commits the README's pin sentences give; `Frobenius/Basic.lean` and the seven big Witt names stand in "From Tau Ceti" | agrees |
| Note on DerivedModuleAlgebra §0.26 and §S.2 | main and head | §0.26 "Homological edge morphisms and the five-term sequence" is on main; the head has no §S.2 heading and adds only §1.10 there | agrees |

Rows for the statements of the folder stand as in the previous review, of `fd8a500`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.5, Layer 9 Dependencies, Scope and ownership, supplier contracts (changed by the pull request, not since `fd8a500`) | DerivedModuleAlgebra §1.10 | yes, at this head (added by this pull request, end of Layer 1) | yes: degreewise completion represents derived completion under degreewise bounded f-power torsion, the cohomology law, the three torsion conditions with a second element g; read with f=h, g=p | §1.10 there is unchanged since `fd8a500`; its consumer list names QWittVectors |

- Change since `fd8a500`: none in the folder (0 lines). The commits since then repair BelyiMaps, DirectSummandsAndBigCohenMacaulay and ProfiniteCohomologyPartII and merge main.
- Automatic checks: all pass for this folder; the bare `import Mathlib` is a note only; six gaps inherited from main (C02).
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: two `sorry` warnings (lines 82 and 102), nothing else. No theorem changed, so no one-tactic probe was rerun.
- Cross-roadmap citations resolved: 2 (DerivedModuleAlgebra §1.10 at this head; RefinedTraceMethodsPartII §§6.2 and 7.2 on main, which use the decomposition as the consumer line says).
- Source locators checked against the text: none this round; the seeded targets lie in text that has not changed since the review of `fd8a500` and earlier reviews read.
- Pull request text against this head: title, the four bullets of "What this does", the table of new units, the two tables on kept and unclosed declarations, and the notes that bear on QWittVectors (pins, §0.26) were each compared with the diff against main; the folder's change (one heading added, none removed, no Lean declaration changed, one gap token removed, one consumer line added) is stated. The generated dependency and merge-order blocks were not read as prose.
- Another open pull request (#5417) changes this folder and merges cleanly with this head; the description says no order is fixed between them.

Overlap check: read HabiroCohomologyFoundations, PrismaticCohomologyPartII, HabiroRings; nothing shared: the folder is unchanged since `fd8a500`, and the prime-to-p decomposition stays owned here (§1.10).

Source independence: changed passages only; no passage of the folder changed since `fd8a500`, so 0 passages compared this round; largest share of locators: wagner. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap builds Wagner's q-Witt vectors and q-Hodge complexes (Wagner 2024, 2025), after Scholze's canonical q-deformations (2016) and Bhatt–Scholze (2019). The new §1.10 is Hesselholt's decomposition (The big de Rham–Witt complex, Proposition 1.10), used by RefinedTraceMethodsPartII for K-theory of cusps and truncated polynomial algebras. Rests on the README's sources and on hesselholt.

## Not verifiable

- none

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the changes to BelyiMaps, DGAInfinity, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII and SporadicOrders as changes outside the folder that are not supplier additions; they are this pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
