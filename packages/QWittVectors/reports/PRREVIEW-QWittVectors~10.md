# Review of QWittVectors (pull request #5319 at fd8a500)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `f451ded`, together with the pull request's title and description. Accepted, with no finding: the display of §1.10 now names the p-typical rings unambiguously, the two pin sentences give the commits of the repository's manifest, every library declaration the supplier contracts name was found at those commits in the file stated, and the title and description agree with this head. Two small corrections and one format note remain, all three on text this change does not touch and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README Layer 1 and `Suggested.lean`, the pinned Tau Ceti now realises the big Witt layer

Not a remark on this change; carried from the previous review. At the Tau Ceti commit that "From Tau Ceti" now names, `TauCeti.BigWitt.TruncationSet` and `ghostPolynomial` realise §1.1, `TauCeti.BigWitt.ghost_image` (in `TauCeti/RingTheory/WittVector/Big/Ghost.lean`) realises §1.2, `TauCeti.BigWittVector` with `restrict`, `frobenius` and `verschiebung` realises parts of §§1.3–1.4, and `wittVectorEquiv` and `truncatedWittVectorEquiv` realise §1.5. The headline `BigWitt.ghost_image` of `Suggested.lean` (line 82) restates the library's theorem, and the module docstring's sentence that the big Witt results "need its functorial ring carrier" no longer holds at the pin.

In a separate revision: give these items an *In Tau Ceti:* line each, keeping their statements; drop the `sorry`'d restatement of the ghost-image criterion and its two supporting definitions from `Suggested.lean`; correct the docstring.

## C02 — Untouched text: six supplier gaps remain from `main`

`gap:cyclotomic-contract`, `gap:ordinary-derham`, `gap:prismatic-frobenius`, `gap:pd-presentation`, `gap:dga-bockstein` and `gap:dga-quotient` are still declared (Exact supplier contracts, and the *Needs* and Dependencies lines that name them). This change adds and alters none of them. Each is repaired as this pull request repaired the cohomology-completion one: state it in the supplier its contract names, as a new section at the end of the layer it extends, and cite that section; or state it in this roadmap where it is special to it.

## N01 — The DerivedModuleAlgebra import paragraph keeps a locator no reader can resolve

In "Import §1.10 for unbounded cochain completion …" (line 1382), "wagner lines 3198–3227" names lines of a private text extraction; "Wagner v5 Lemma 4.25 and proof, pp. 64–65", in the same parenthesis, is the locator. Drop the line numbers. The same pattern stands in untouched text throughout the README, for instance in §1.5 (line 162), which the changed sentence of §1.10 cites: "wagner line 471, Remark 2.7, lines 471–473", where Remark 2.7 and the printed page 11 suffice.

## Previous findings

The previous review had no finding (R-numbered); its small corrections and format notes are accounted for here.

- C01 (W_s in the "p-typical lengths" display) — repaired: "`W_S(R) ≅ prod_{d in S ∩ J_p} TruncatedWittVector p s_S(d) R`, with the factor `WittVector p R` for each d with s_S(d) = ∞" (line 212).
- C02 (pin sentences and the seven big Witt names) — repaired: "The dependency pin is `f98bd9c…`" and Mathlib `9a422c5…`, both the manifest's; "From Tau Ceti" names the seven declarations with their four files; the Frobenius continuity file is now `Frobenius/Basic.lean`.
- C03 (Layer 1 realised by the pinned Tau Ceti) — not repaired; untouched text: C01 above.
- C04 (six gaps inherited from `main`) — not repaired; untouched text: C02 above.
- N01 (two TeX subscripts outside code spans) — repaired: `` `P_{S/p}(d)` `` (line 218) and `` `Phi_{S'}` `` (line 220) are code spans.
- N02 (extraction line numbers as a locator) — not repaired: "wagner lines 3198–3227" stands at line 1382: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §1.10 display "in p-typical lengths" (changed) | p=2, R=𝔽₂, S={1,2,3,4} | s(1)=3, s(3)=1: `TruncatedWittVector 2 3 𝔽₂` × `TruncatedWittVector 2 1 𝔽₂` = ℤ/8 × 𝔽₂, 16 elements; W_S(𝔽₂) has 2⁴ = 16 | holds; no longer readable as W_Div(3) × W_Div(1) = 𝔽₂³ |
| Same display, infinite factor | p=2, S=all positive integers | s(d)=∞ for every odd d: product of copies of `WittVector 2 R` over odd d | the added clause covers it |
| Same display, S=∅ | any R | empty product, zero ring; W_∅(R)=0 | holds |
| Same display against the sentence before it | s finite | P_S(d)=Div(p^(s−1)); `truncatedWittVectorEquiv` at a=s−1 gives length (s−1)+1=s | lengths agree |
| F_p bullet, `P_{S/p}(d)` = P_S(d)/p (re-typeset) | p=2, S={1,2,3,4}, d=1 | S/2={1,2}; P_(S/2)(1)={1,2}; P_S(1)/2={1,2,4}/2={1,2} | unchanged mathematics, holds |
| "From Tau Ceti": seven big Witt declarations with files | opened at `f98bd9c` | `restrict` (T ≤ S, ring map) in `Big/Basic.lean`; `frobenius` : W_S →+* W_(S/n), `frobenius_restrict` in `Big/Frobenius.lean`; `verschiebung` : W_(S/n) →+ W_S, `restrict_verschiebung` in `Big/Verschiebung.lean`; both equivalences in `Big/PTypical.lean` | names, files, directions and additivity as the README says |
| `truncatedWittVectorEquiv` as described | a ≥ 0 | `BigWittVector (divisors (p ^ a)) R ≃+* TruncatedWittVector p (a + 1) R` | as stated |
| `wittVectorEquiv` as described | — | `BigWittVector (powers p) R ≃+* WittVector p R` | as stated |
| Frobenius continuity file (changed path) | opened at `f98bd9c` | `continuous_frobenius`, `continuous_frobeniusEquiv_symm` (the latter with `PerfectRing R p`) in namespace `TauCeti.WittVector` of `TauCeti/RingTheory/WittVector/Frobenius/Basic.lean` | as stated |
| Mathlib pin sentence (changed) | 41 names of "From Mathlib" | all 41 elaborate under `#check` at `9a422c5`; the 13 files named exist | the list holds at the new pin |
| §1.5 (seeded; cited by the changed sentence) against wagner Remark 2.7 (printed p. 11; wagner line 471) | m=p^n | W_(p^n)(R) ≅ length n+1 truncated p-typical; F_p, V_p, Teichmüller agree | locator correct |

Rows for untouched statements stand as in the previous review, of `f451ded`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 and "From Tau Ceti" (changed) | Tau Ceti, seven `TauCeti.BigWittVector` declarations | yes, at the commit the README now names | yes | no other roadmap is cited by a changed passage |

- Change since `f451ded`: README only, 5 insertions and 5 deletions (§1.10 display, two code spans, two pin sentences with the big Witt sentence and the corrected file path); no statement, layer or heading added or removed; `Suggested.lean` unchanged.
- Automatic checks: all pass; the bare `import Mathlib` is a note only; six gaps inherited from main (C02).
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): two `sorry` warnings (lines 82 and 102), nothing else. No theorem changed, so no one-tactic probe was rerun.
- Library declarations opened at the pin: 12 Tau Ceti (the seven of §1.10, the two continuity theorems, `WittVector.isAdicComplete_span_p_teichmuller`, `kaehlerBasisOfFormallyEtale` and its `_apply`), each in the file named; 41 Mathlib names by `#check`.
- Source locators checked against the text: 1 (wagner Remark 2.7). The other seeded targets (§§1.2, 2.1–2.3, 4.6, 7.1, 7.5, 7.6, 8.1, 9.1, 9.3, 9.5a, 10.1, 10.2) lie in untouched text the change does not affect.
- Pull request text against this head: title (5 gaps closed: QWittVectors, DirectSummandsAndBigCohenMacaulay, ProfiniteCohomologyPartII, K3SurfacesAndSymplecticBoundedness, BelyiMaps); "7 new units in 6 supplier roadmaps"; "Ten README files"; the row "QWittVectors | §1.10 | RefinedTraceMethodsPartII (token kept)" (the consumer on main still declares its token); the note "QWittVectors names the repository's pins", with the file `Frobenius/Basic.lean` and the seven declarations; "Every cited roadmap is on `main`". All agree with the head; the folder's change against the base (one heading added, none removed, no Lean declaration changed) is stated. No change lies outside the ten roadmap folders of the pull request.
- Another open pull request (#5417, marking core roadmaps) changes this folder and merges cleanly with this head; no order is needed.

Overlap check: read HabiroCohomologyFoundations, PrismaticCohomologyPartII, HabiroRings; nothing shared: the change since `f451ded` adds no object, and the prime-to-p decomposition stays owned here (§1.10).

Source independence: changed passages only; 2 passages compared with 2 sources (the display of §1.10 against hesselholt Proposition 1.10 and Example 1.11; §1.5 against wagner Remark 2.7), none shared beyond what the mathematics forces. Largest share of locators: wagner. No layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap builds Wagner's q-Witt vectors and q-Hodge complexes (Wagner 2024, 2025), after Scholze's canonical q-deformations (2016) and Bhatt–Scholze (2019). The new §1.10 is Hesselholt's decomposition (The big de Rham–Witt complex, Proposition 1.10), used by RefinedTraceMethodsPartII for K-theory of cusps and truncated polynomial algebras. Rests on the README's sources and on hesselholt.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
