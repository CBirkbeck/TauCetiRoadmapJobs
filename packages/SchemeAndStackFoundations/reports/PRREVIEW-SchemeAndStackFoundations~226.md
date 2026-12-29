# Review of SchemeAndStackFoundations (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** Accepted: the folder has no changes since `ff00df2`, and no blocking finding remains. The earlier source-locator correction and strict-henselization pointer note remain, giving one small correction and one format note, neither blocking. The title and description accurately account for this folder's additions and numbering conflicts; the automatic checks and elaboration pass. No additional scope or licence question is left for a human.

## C01 — The ascent argument cited for §0.34 (v) covers a narrower class of rings

The route in `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, lines 2737–2738, cites “AGLR, proof of Proposition 2.15” for ascent and descent under regular maps of arbitrary Noetherian rings. That proof invokes Manaresi for excellent rings; Kollár's remarks after Theorem 37 identify the earlier ascent result's N-1 restriction. An implementer following that citation alone does not obtain the stated generality.

The statement remains supported by Kollár, *Variants of normality for Noetherian schemes*, Propositions 38 and 11: ascent along regular maps and faithfully flat descent. Cite these for the step and add the reference. This carries forward the previous C01; it does not ask to narrow the theorem.

## N01 — The strict-henselization pointer would be clearer as §0.10

In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 2664, “the strict henselization of §0.12” would more directly point to §0.10, which introduces the carrier at line 1189; §0.12 gives its étale-local comparison. This carries forward the previous N01.

## Previous findings

- No R-numbered findings were raised at `ff00df2`.
- C01 — not repaired: §0.34 (v) still cites AGLR's Proposition 2.15 for the general ascent step; carried as C01.
- N01 — not repaired: §0.32 still points to §0.12 for the strict henselization; carried as N01.
- N02 — addressed in the description: the supplier-gap paragraph expressly requires renumbering the three additions and their consumer citations after taking `main`, and records the other open additions. No further note is needed.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.32, cited by the description and N01 | `R = 𝔽₄` | `R^sh = 𝔽̄₂`; maximal ideal `0`; completion `𝔽̄₂`; completion fibre `𝔽̄₂` | Both rings are G-rings; completion is the identity | none |
| §0.33, cited by the description | `t ↦ t²` over `ℂ`, fibre over `1` | `ℂ[t]/(t²−1) = ℂ × ℂ`; two points, `1` and `−1` | Closed-point hypothesis fails, as does universal injectivity | none |
| §0.34 (v), touched by C01 | `ℚ → ℚ[t]` | Both rings normal; every prime is a unit; both absolutely weakly normal; map smooth and faithfully flat | Ascent and descent agree | citation only, C01 |
| §0.34 (v), torsion-free negative control | `𝔽₃ → 𝔽₃[t]` | `3³t = 0³ = 0`; no polynomial `c` satisfies `c³ = t`; source absolutely weakly normal, target not | Torsion-free hypothesis excludes this smooth map | none |

The adversarial rows for untouched statements stand as in the previous review of `ff00df2`.

- Change verified: 0 lines since `ff00df2`; against the merge base, 104 insertions and no deletions, three new sections, no changed Lean declarations or layers. Library pins are unchanged.
- Previous correction checked against AGLR v2 Proposition 2.15 and its proof, and Kollár Propositions 11, 38 and the remarks after Theorem 37; no seeded-sample target is changed or affected.
- Ownership and citations: no changed supplier citation; no newly dropped cited id reported. The PR description covers §§0.32–0.34 and their consumer, and anticipates renumbering against `main`.
- Automatic checks: all passed, including the targeted build, dependency check, section check and supplier-gap check; no failure was set aside. All changed paths lie within the PR's named folders or its fingerprint-change record; `core = true` is present.
- Dependency rerun: `depcheck: 169 roadmaps, 1199 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration rerun: `Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`; no signature or padding change to probe.
- Filed text: none found.

Overlap check: the previous scope readings of PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII stand; no changed object ownership to re-audit. SchemeAndStackFoundations owns §§0.32–0.34; DiamondsAndVStacks D6.9 supplies seminormality. The description states how competing additions are renumbered.

Source independence: changed passages only; 0 changed roadmap passages, hence 0 new wording or reuse comparisons. The previous comparison stands (largest share of added locators: AGLR, 6 of 7); no layer was added, removed or reordered, so no new contents comparison applies.

Research link: §§0.32–0.34 are the commutative-algebra inputs of Anschütz–Gleason–Lourenço–Richarz (2022) §2.2, used for full faithfulness of `X ↦ X^♢` on absolutely weakly normal formal schemes and the uniqueness of local models; rests on README §0.34, AGLR v2 §2.2 and DiamondsAndVStacksPartII D10.11–D11.20.

Scope: mainstream mathematics — the added statements are the Stacks project's (07QR, 0EUL, 0EUS, read in its text) and those of Anschütz–Gleason–Lourenço–Richarz §2.2 (arXiv v2, read; a preprint, beside the Stacks statements of the same notions); the roadmap's subject is that of EGA IV (Publ. IHÉS 28, 1966), per its reference list. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the report could not be made because this head conflicts with the branch it merges into; the kinds in `goals/fingerprint-changes/section-remaining-layers.toml` were not assessed.
- Manaresi (1980), Proposition III.3 remains unread; its N-1 restriction is verified through Kollár's remarks after Theorem 37, as in the previous review.

## Source issues

- none

## For the human reviewers

- none
