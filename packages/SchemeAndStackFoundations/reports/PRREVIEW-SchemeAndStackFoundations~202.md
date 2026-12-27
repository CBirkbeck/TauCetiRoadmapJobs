# Review of SchemeAndStackFoundations (pull request #9165 at 00fcf61)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings remain in this incremental re-review of an unchanged folder. The description now correctly records the three Lean signatures and their imports. One small correction remains for the shared section number at merge time, with no format notes and no additional question for human reviewers.

## C01 — Five other open pull requests assign different additions the same id 0.32

The additions would collide when merged. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, this pull request's §0.32 begins at line 2661; #7685, #7690, #7710 and #8268 have different §0.32 headings at line 2661, and #4629 has “0.32 G-rings under strict henselization” at line 2662. The second to merge renumbers its addition and its citations, including those in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md` (for example line 296). The description already records this; no immediate edit is needed.

## Previous findings

- R01 — repaired: `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean`, lines 544–569, retains all three signatures of §0.32. Their elaborated types retain the hypotheses, and the file elaborates successfully.
- C01 — not repaired: §0.32 still shares its number with five open additions; the acknowledged merge-time correction is carried above as C01.
- C02 — repaired: the description now explicitly lists the three §0.32 signatures, their placement at the end of Layer 0, and their three Mathlib imports.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.32(a), named in the corrected description | K = 𝔽₂, S = K[ε]/(ε²) | minpoly(a) = X−a; minpoly(a+ε) = (X−a)²; separable elements = {0,1} = K | exactly the scalar subalgebra | none |
| §0.32(b), named in the corrected description | Same K,S; T = K×K | S⊗T = S×S; idempotents = {(0,0),(0,1),(1,0),(1,1)}; E⊗T = K×K maps onto all four | image equality holds | none |
| §0.32(c), named in the corrected description | Same K,S,T; any extension field Ω/K | (a+bε)² = a²; idempotence forces b=0, a∈{0,1}; Ω[ε]/(ε²) has one prime; four tensor idempotents = 1⊗Idem(T) | geometric connectedness and both directions of the iff hold | none |

The rows for untouched statements stand as in the previous review, of `00fcf61`.

- Change checked: 0 lines since the previous review; against the merge base, 60 README lines and 34 Lean lines added, no deletion, no lost layer or declaration, no new supplier citation in this folder.
- Description checked: the title, prose and `roadmap-summary` block against this folder's delta; the supplier paragraph now names all three declarations and imports. Other generated blocks were excluded from the prose check.
- Seeded sample and sources: 0 sampled sections changed; no new source or locator; the previous source checks stand. The three existing signatures were compared with the supplied elaborated types; no binder loss.
- Automatic checks: all passed at this head, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Repeated checks: `depcheck: 165 roadmaps, 968 edges, 0 problem(s)`; `sections: 0 finding(s) against 8afd7be9a1db (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration: `lake env lean` on `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exited successfully, with 69 `sorry` warnings and no other diagnostics.
- Record and scope: no fingerprint transition; `core = true` present; no changes outside the six folders named as this pull request's own; worktree unchanged.
- Filed text: none found.

Overlap check: unchanged from the previous review, which read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII and found nothing shared; the five competing §0.32 headings were resolved again at their open heads (C01).

Source independence: changed passages only; 0 changed mathematical passages and 0 new sources to compare. The previous comparison stands: stacks-project has 3 of 3 locators in §0.32; arrangement not compared again because no layer changed.

Research link: the README supplies algebraic geometry for arithmetic roadmaps, including de Jong's alterations (1996). The added separable-constant criterion is used in the proof of Stacks, Varieties Lemma 33.7.17 (04PZ), and supplies ResolutionInPositiveCharacteristicPartVI §2.2. This line rests on the README, the consumer and the source proof.

Scope: mainstream mathematics — headlines include de Jong's alterations, Publ. Math. IHÉS 83 (1996) (venue from the README's Numdam link); the added §0.32 is commutative algebra, its parts stated in Stacks Algebra Lemmas 10.48.2, 10.48.6 and the proof of Varieties Lemma 33.7.17, read at stacks.math.columbia.edu; nothing rests on the author's own work.

## Filed text

Filed text: none found.

## Not verifiable

- none within this incremental review; the unchanged remainder was not reviewed again.

## Source issues

- none

## For the human reviewers

- none
