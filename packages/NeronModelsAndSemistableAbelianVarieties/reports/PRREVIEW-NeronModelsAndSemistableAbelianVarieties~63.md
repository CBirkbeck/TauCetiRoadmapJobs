# Review of NeronModelsAndSemistableAbelianVarieties (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `37595dd`, so this round read the pull request's title and description against the change and the head, and confirmed that the sections §§5.8 and 5.9 cite are still what they were. The description now names the two added sections, the two list sentences and the consumer entry, which settles the one small correction of the previous review, and nothing it says of this folder is contradicted by the head. Accepted; no findings, no small corrections, no format notes, and nothing is left for a human to decide.

## Previous findings

- C01 (the description did not name the sections it adds to this roadmap) — repaired: the description now reads "NeronModelsAndSemistableAbelianVarieties adds §5.8 (torsion of a smooth commutative group over a henselian local ring) and §5.9 (the local Euler polynomial through the identity component) at the end of its Layer 5, with a sentence on the two in its Layer 5 Dependencies and in its SchemeAndStackFoundations contract, and names this roadmap among its downstream consumers".

The previous report had no finding (R-numbered) to account for.

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier, library or computation | Result |
|---|---|---|---|---|
| 5.9, good elliptic Check (cited by the description's sentence on §5.9) | `y² = x³ − x` over `𝔽_5` | `1 − aT + qT²` with `#E(k) = q + 1 − a` | points: `x = 0, 1, 4` one each, `x = 2, 3` two each (`6 ≡ 1`, `24 ≡ 4` squares), plus `∞`: 8; `a = −2`; `1 + 2T + 5T²`, value 8 at `T = 1` | agrees |
| 5.8, first Check (cited by the description's sentence on §5.8) | `𝔾_m` over `ℤ_3`, `n = 2` | `{±1} → {1, 2}` bijective | `−1 ≡ 2` mod 3; `𝔽_3^× = {1, 2}`, both of order dividing 2 | true |
| 5.8, non-henselian Check | `μ_4` over `ℤ_(5)` | 2 points against 4 | `μ_4(ℚ) = {±1}`; `𝔽_5^×` cyclic of order 4 (`2² = 4`, `2⁴ = 16 ≡ 1`) | true, tests |

The rows for the other statements stand as in the previous review, of `37595dd`: no statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.8 | SchemeAndStackFoundations §0.14 | yes, at this head | yes: section property `TauCeti.HenselianLocalRing.comp_bijective` | section untouched since `37595dd` |
| 5.8 | SchemeAndStackFoundations §3.8 | yes | yes: `invariant_differentials` for a group scheme over any base | untouched |
| 5.8 | SchemeAndStackFoundations §4.1 | yes | yes: `etale_iff_formallyEtale` for locally finitely presented morphisms | untouched |
| 5.8 | Tau Ceti `TauCeti.TateModule` | yes, at the pin | yes | `TauCeti/Algebra/Module/Torsion/TateModule.lean` |
| 5.9 | SchemeAndStackFoundations §0.9 | yes | yes: `finite_presentation_limits` | untouched |
| 5.9 | ArithmeticGaloisRepresentations §6.3 **Local Euler factors** | yes, on `main` | yes: `H¹_ℓ(A) = V_ℓA^∨` over a nonarchimedean local field | folder unchanged since `37595dd` |
| 5.9 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes: polarizations | untouched |
| 5.9 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes: projectivity over a normal base | untouched |
| 5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | yes: the integral Tate module and its pairings | untouched |

- Change since `37595dd` in the folder: 0 lines. The supplier folders SchemeAndStackFoundations and AbelianSchemesAndArithmeticModuli changed since then; none of the changed hunks lies in a section 5.8 or 5.9 cites (headings and hunk positions compared).
- Change against the merge base: README only, 88 insertions and 2 deletions (two list lines grown at their end); headings added 5.8 and 5.9 after 5.7; no layer or unit removed, retitled or renumbered; no Lean declaration changed.
- Description against the head: the sentence on this folder (two sections, the Layer 5 Dependencies sentence, the SchemeAndStackFoundations contract sentence, the consumers entry) matches the four hunks of the diff exactly; "the diff is confined to this roadmap, the five supplier READMEs … and the fingerprint-change record" matches the nine changed files; "39 existing units", all editorial, matches the record (21 of them in Layer 5 of this roadmap). The consumer entry's pointers hold: NeronModelsAndHeightsPartII §2.2 cites 5.8 and §2.7 cites 5.9.
- Fingerprint record: 21 units of this folder, all `editorial`, each read as editorial by the check; right, since only the Layer 5 Dependencies paragraph changed for them.
- Automatic checks: all passed at this head. Rerun: `depcheck: 170 roadmaps, 1182 edges, 0 problem(s)`; `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`. Elaboration of the unchanged `Suggested.lean`: `sorry` warnings at lines 68, 83, 112 and 124 only. No change outside the pull request's six folders and its fingerprint record. `metadata.toml` has `core = true`.
- Seeded sample: none of its targets lies in changed text (there is none); not re-read.
- Shared folder: the description fixes this folder's order among the pull requests whose heads conflict with it, and states the rule for the one with no fixed order; no remark.
- Filed text: none found.

Overlap check: read AbelianSchemesAndArithmeticModuli, FaltingsFinitenessAndIsogenyTheorems, ArithmeticGaloisRepresentations; nothing shared. ArithmeticGaloisRepresentations §6.3 owns the Euler factor that 5.9 computes and is cited; AbelianSchemesAndArithmeticModuli owns torsion of abelian schemes (A3.2, A4.1), not of smooth non-proper groups.

Source independence: changed passages only; the folder has no changed passage since `37595dd`, so 0 passages compared; no layer added, removed or reordered, so contents not compared.

Research link: Layers 1–5 are the Néron-model and reduction theory of Bosch–Lütkebohmert–Raynaud (1990), SGA 7 IX (1972) and Serre–Tate (1968). §§5.8–5.9 give the inertia invariants and the local Euler factor through the Néron identity fibre at every reduction type, for NeronModelsAndHeightsPartII §2.7 toward the function-field Birch–Swinnerton-Dyer formula. Rests on the README and the consumer's README.

Scope: mainstream mathematics — Bosch–Lütkebohmert–Raynaud, Néron Models (Springer, Ergebnisse 21, 1990); SGA 7 I (Springer LNM 288, 1972); Serre–Tate, Ann. of Math. 88 (1968), which the README cites for 5.0a, the abelian-scheme case that 5.8 generalises. Venues as the README's references give them; not re-read at the publishers. No cited author is the pull request's author.

## Not verifiable

- Serre–Tate 1968, §1: not re-read (Annals of Mathematics, paywalled); used only in the `Scope:` line.
- The description's generated blocks (dependencies, merge order, shared folders) are outside the check of the text and were not verified.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
