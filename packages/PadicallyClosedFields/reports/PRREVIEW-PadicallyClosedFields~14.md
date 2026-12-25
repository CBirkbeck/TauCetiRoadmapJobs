# Review of PadicallyClosedFields (pull request #7662 at 304a896)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `d4f4a66`, whose review accepted it with no finding, so this round reads the pull request's title and description against the head and re-runs the checks. The description agrees with the head sentence by sentence, including its account of the source's proof of Proposition 2.34 (`K(β)/K` is Galois, and equals the splitting field of `g`), which I recomputed. Accepted: no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The review of `d4f4a66` had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 7 route step `G_{K₀} ≅ G_F` by LocalFieldsRamificationPartII §4.6 (cited by the changed text of the pull request; untouched since `d4f4a66`) | hypotheses of §4.6 on `K₀`; control `ℚ` at `7` | §3.3: `K₀` finite over `ℚʰ`, henselian, height one, completion `F`. §4.6 at this head: restriction `G_K̂ → G_K` iso. Control: `3² = 9 ≡ 2 (7)`, so `√2 ∈ ℚ_7 \ ℚ`; `ℚ_7ˣ/squares` has order 4, three quadratic extensions | hypotheses met, direction agrees | none |
| Description: "`K(β)/K` is Galois … degree at most `n`" (the note §4.6's route rests on) | `L` = splitting field of `g` over `K`, `F = K̂(β)` Galois of degree `n` | `L ⊆ F`, `L/K` Galois, `L ∩ K̂ = K` (separably closed), so `[L:K] = [L·K̂ : K̂] = [F:K̂] = n = [K(β):K]`; hence `L = K(β)` | description and README note true | none |

The rows for the untouched statements stand as in the previous review, of `d4f4a66`.

Citations of other roadmaps in the passages the pull request changes:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7 (route, Dependencies) | LocalFieldsRamificationPartII §4.6 | yes, at this head (README heading "4.6 The absolute Galois group of the completion", last unit of Layer 4) | yes: `K` henselian of height one ⇒ restriction `G_K̂ → G_K` is an isomorphism of profinite groups | `K₀` meets the hypotheses by §3.3 |
| Layer 7 (Dependencies) | Completed/LocalGaloisGroups | yes, on main | unchanged | — |

- Change since `d4f4a66`: 0 lines in the folder; outside it, 12 lines of `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md` (a scope bullet naming DefectOfValuedFields §4.1 and the reworded note on Proposition 2.34); neither alters §4.6's statement, which Layer 7 cites.
- Pull request text against the head, 14 claims checked: §4.6 is the last unit of Layer 4, §§4.1–4.5 keep their ids; its statement, route, *Needs* line and four Checks are as described; the two Lean declarations named exist in `TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean` with the hypotheses described; the *Completion in height one* bullet is gone from GaloisCharacterizationOfPadicallyClosedFields and its `Suggested.lean` is unchanged; this folder's four changed passages are as described; `core = true` in all three; the fingerprint record's kinds are as described; the scope section of LocalFieldsRamificationPartII names DefectOfValuedFields §4.1 (found on main, "Completion, henselianity and Krasner's lemma"). No sentence is contradicted and no change of this folder is unstated. The title names the supplier that gains the section; the description states the two consumer changes.
- Library declarations opened at the pin: `IsKrasner.of_completeSpace` (Mathlib/Analysis/Normed/Field/Krasner.lean), named by the description and by §4.6.
- Record at the merge base against the head: 8 layers, none removed, retitled or added; no heading and no Lean declaration changed (14 changed lines in `README.md`, all in Layer 7's route, its Dependencies, the scope boundary and the supplier contract).
- Fingerprints: `PadicallyClosedFields.Layer7` recorded `editorial` and read so; Layer 7's statement is the same at both ends, only the route's citation moves from §4.1 to §4.6. The kind is right.
- Automatic checks: all passed at this head. Rerun here: dependency check `depcheck: 133 roadmaps, 637 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8c9484b1fba1`; `lake env lean` on `TauCetiRoadmap/PadicallyClosedFields/Suggested.lean`: 13 `sorry` warnings, nothing else. No change outside the three roadmap folders and the fingerprint record.
- Seeded sample (0.1–3.4): none of it lies in a changed or affected passage except §3.3, as in the previous review.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII and GaloisCharacterizationOfPadicallyClosedFields at this head, AxKochenErshov and SaturationAndQuantifierElimination on main (scope lines, untouched); shared object: the comparison `G_K ≅ G_K̂` for henselian `K` of height one, owner LocalFieldsRamificationPartII §4.6, cited by both consumers. Two other open pull requests change this folder (one adding CiFieldsAndArtinsConjecture, one on circuit fault-tolerance suppliers); both merge cleanly with this head.

Source independence: changed passages only; no passage of the folder changed since `d4f4a66`, so nothing new was compared (the previous review compared 4 passages with 1 source, none shared); largest share Prestel–Roquette, about 66 of about 72 locators, text not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction that Efrat 1995 and Koenigsmann 1995 reverse, the easy half of the Galois characterisation in Gitin–Koenigsmann–Stock 2026. Rests on the README's references and on that preprint's abstract and §2, read.

Scope: mainstream mathematics — the change adds no section, target or source to this roadmap. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (venue as an earlier review verified by its DOI record); Efrat, Israel J. Math. 91 (1995), as the README gives it, not verified.

## Filed text

Filed text: none found.

## Not verifiable

- Prestel–Roquette, proof of Thm. 5.2, pp. 87–88 (§3.3, the facts about `K₀` and `F` that Layer 7's step rests on): no legal copy readable; the text is untouched since `d4f4a66`.
- Efrat, Rem. 4.4 (Layer 7's statement, untouched): not read; paywalled.
- "Follow-up agreed in #7245" (description, first sentence): the discussion it refers to was not read; nothing in the folder depends on it.

## Source issues

- **Gap** in Gitin–Koenigsmann–Stock (arXiv:2602.08095v2) at Proposition 2.34, proof, p. 19: the source says the Galois extension of the base matching a finite Galois extension of the completion is the field generated by the approximating root, without showing it is Galois; it should be justified: that field equals the splitting field of the approximating polynomial, by linear disjointness; affects the proof.

## For the human reviewers

- none
