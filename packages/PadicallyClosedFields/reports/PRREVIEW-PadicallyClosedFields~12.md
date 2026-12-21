# Review of PadicallyClosedFields (pull request #7662 at d4f4a66)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `8c9484b`. The four changed passages (the second route bullet of Layer 7, Layer 7's Dependencies, the LocalFieldsRamificationPartII boundary in the scope, and its supplier contract) were checked against LocalFieldsRamificationPartII §4.6 at this head, against §3.3 of this roadmap, and against Gitin–Koenigsmann–Stock, Proposition 2.34; the new citation holds and its hypotheses cover the use. Accepted: no finding, no small correction and no format note; nothing is left for a human to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 7, route step `G_{K₀} ≅ G_F` by LocalFieldsRamificationPartII §4.6 (changed) | hypotheses of §4.6 on `K₀`: henselian; height one; completion is `F` | §3.3: `K₀` finite over `ℚʰ`, so henselian, value group inside `(1/e)ℤ`, height one; completion `F` of degree `d` over `ℚ_p`. §4.6: `K` henselian of height one ⇒ restriction `G_K̂ → G_K` isomorphism | hypotheses met; direction `G_F → G_{K₀}` equals §4.6's `G_K̂ → G_K` | none |
| same step, degenerate cases | `K = ℚ_p` (`d = 1`, `K₀ = H_p`); `K₀` complete impossible (countable); non-henselian control `ℚ` at `7` | `G_{H_p} ≅ G_{ℚ_p}` (§4.6 Check 3 and Layer 7 Check 1 agree); `ℚ`: infinitely many quadratic extensions against three for `ℚ_7`, so the hypothesis is used and `K₀` has it | consistent | none |
| same step against the source | Gitin–Koenigsmann–Stock, Prop. 2.34 (gks26 line 651) | source: henselian of rank 1 ⇒ `G_K̂ ≅ G_K`; README use: `K₀` henselian of height one | source supports the cited supplier statement at the generality used | none |
| Old citation, §4.1 (removed from Layer 7) | does §4.1 state a Galois comparison? | §4.1 at this head: Krasner over a henselian base, continuity of roots, descent of separable extensions of `Kʰ`; no `G_K ≅ G_K̂` | the replaced citation did not state what was used; the new one does | none |
| §3.3 use of §4.1 (untouched, cites the altered supplier layer) | Krasner's lemma for "`g` close to a minimal polynomial" | §4.1 still states Krasner's lemma over a henselian base, unchanged statement | still holds | none |
| Scope boundary and supplier contract for §4.6 (changed) | owner of `G_K ≅ G_K̂` | LocalFieldsRamificationPartII §4.6 states it; GaloisCharacterizationOfPadicallyClosedFields at this head cites §4.6 and no longer states it; pinned Mathlib and Tau Ceti: no comparison of `absoluteGaloisGroup` with a completion | one owner | none |
| Headline `exists_absoluteGaloisGroup_equiv` (Layer 7, Lean, untouched) | README: `G_K ≅ G_F`, `[F : ℚ_p] = d`; Lean: `∃ F`, `finrank ℚ_[p] F = d`, `Nonempty (G_K ≃ₜ* G_F)` | same hypotheses (`IsPadicallyClosed p d V`), same conclusion; statement unchanged by the diff | agrees | none |

Citations of other roadmaps in the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7 (route, Dependencies) | LocalFieldsRamificationPartII §4.6 | yes, at this head (added by this pull request at the end of its Layer 4) | yes: restriction `G_K̂ → G_K` is an isomorphism for `K` henselian of height one | `K₀` meets the hypotheses by §3.3 |
| Layer 7 (Dependencies) | Completed/LocalGaloisGroups | yes, on main | unchanged by the diff (line re-wrapped only) | — |
| Layer 7 (Dependencies) | Layer 3 (own) | yes | §3.3 gives `K₀`, `K₀ ≼ K` and `F` | — |

- Source locators checked against the text: 1 (Gitin–Koenigsmann–Stock, arXiv:2602.08095v2, Proposition 2.34 with its proof, printed pp. 18–19). The seeded sample (0.1–3.4) lies outside the changed and affected passages except §3.3, whose Prestel–Roquette locators could not be read (below).
- Library declarations opened at the pin: `Field.absoluteGaloisGroup` (Mathlib/FieldTheory/AbsoluteGaloisGroup.lean); a search of the pinned Mathlib and Tau Ceti for `absoluteGaloisGroup` with a completion finds no comparison theorem.
- Cross-roadmap citations resolved: 3 rows above; the README's other 7 citations of LocalFieldsRamificationPartII (§§1.3, 4.1, 5.1) still resolve at this head.
- Record at the merge base against the head: 8 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Fingerprints: `PadicallyClosedFields.Layer7` recorded `editorial` and read so; the statement of Layer 7 is the same at both ends and only the route's supplier citation moves from §4.1 to §4.6, so the kind is right.
- Automatic checks: all passed at this head. Rerun here: dependency check `depcheck: 69 roadmaps, 251 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8c9484b1fba1`; signs `0 problem(s)`; `lake env lean` on `TauCetiRoadmap/PadicallyClosedFields/Suggested.lean`: 13 `sorry` warnings, nothing else. No change outside the three roadmap folders and the fingerprint record.
- Pull request text: the description's paragraph on PadicallyClosedFields Layer 7 (citation, Dependencies, boundary, supplier contract, §3.3 unchanged) agrees with the diff sentence by sentence.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII and GaloisCharacterizationOfPadicallyClosedFields at this head, AxKochenErshov and SaturationAndQuantifierElimination on main (scope lines, untouched by the change); shared object: the comparison `G_K ≅ G_K̂` for henselian `K` of height one, owner LocalFieldsRamificationPartII §4.6, cited by both consumers. The open pull request adding CiFieldsAndArtinsConjecture also changes this folder and merges cleanly with this head.

Source independence: changed passages only; 4 passages compared with 1 source (Gitin–Koenigsmann–Stock, Prop. 2.34), none shared; largest share Prestel–Roquette, about 66 of about 72 locators, text not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction that Efrat 1995 and Koenigsmann 1995 reverse, the easy half of the Galois characterisation in Gitin–Koenigsmann–Stock 2026. Rests on the README's references and on that preprint's abstract and §2, read.

Scope: mainstream mathematics — the change adds no section, target or source to this roadmap. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (venue as an earlier review verified by its DOI record); Efrat, Israel J. Math. 91 (1995), as the README gives it, not verified.

## Filed text

Filed text: none found.

## Not verifiable

- Prestel–Roquette, proof of Thm. 5.2, pp. 87–88 (§3.3, the facts about `K₀` and `F` that the changed step rests on): no legal copy readable; the text is untouched by this change.
- Efrat, Rem. 4.4 (Layer 7's statement, untouched): not read; paywalled.

## Source issues

- **Gap** in Gitin–Koenigsmann–Stock (arXiv:2602.08095v2) at Proposition 2.34, proof, p. 19: the source says the preimage of the finite Galois extension of the completion is the field generated over the base by the approximating root; it should be the splitting field of the approximating polynomial, since the former need not be Galois; affects the proof.

## For the human reviewers

- none
