# Review of DecompositionGroupsOfNumberFields (pull request #6839 at 54e744d)
**Verdict:** accepted

**Summary.** Accepted: the ten changed lines are correct. The Check of §4.2 now reports what Ishii's note proves, in the note's own terms and with the page of NSW it concerns, and the over-long docstring line is broken. No finding. One small correction is carried from the previous review (the uniqueness clause of the Lean form of Neukirch's theorem), and there is one format note; neither blocks. The questions for the humans are those of the previous review.

## C01 — In `existsUnique_le_stabilizer` the uniqueness is only among primes over `p` in whose decomposition group `H` has finite index; §3.2 states it among all primes `P` with `H ≤ G_P`

Unchanged at this head. The statement is `∃! P, H ≤ stabilizer P ∧ P over p ∧ finite index`, so its uniqueness half says only that a prime `Q` satisfying all three conjuncts equals `P`. §3.2 says "there is a unique `P ∈ Primes Ω` with `H ≤ G_P(Ω/k)`", and §§3.3 and 4.1 use that form. Nothing false is stated, and the stronger form follows from `stabilizer_inf_stabilizer_eq_bot`, but a reader matching the Lean to §3.2 does not get the sentence of §3.2.

A form that says it (elaborated on a copy of the file at the previous head; the declaration has not changed since): `∃ P, (H ≤ stabilizer P ∧ P over p ∧ finite index) ∧ ∀ Q, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) Q.1 → Q = P`.

## N01 — The new sentence of the Check of §4.2 uses `ψ`, `W` and `V` without saying what they are

In "its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`" (line 599) the three letters are the note's notation (`V` the wild inertia subgroup of `G_{ℚ_p}`, `W` the free pro-`p` operator group of rank two of NSW 7.5.14 mapping onto it, `ψ` the automorphism built from a central unit `ε ≠ 1`). A clause naming `V` and `W`, or "does not descend from the free operator group to `G_{ℚ_p}/V³`", would let the sentence be read without the note.

## Questions for the author

- Saïdi–Tamagawa, Lemma 1.8, was read in arXiv v2. Is the lemma numbered 1.8 in the journal version as well? (The journal text is not readable here.)

## Previous findings

The previous review, of `9e4db37`, had no finding. Its two other remarks:

- C01 — not repaired: `∃! P …, H ≤ MulAction.stabilizer (Ω ≃ₐ[k] Ω) P.1 ∧ P.1.val.under ℚ = Rat.AbsoluteValue.padic p ∧ (H.subgroupOf …).FiniteIndex`, as before; written again as C01 above.
- N01 — repaired: "Neukirch's recognition theorem with existence, uniqueness and finite index (3.2)," now ends its line; no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 second Check, sentence on NSW | Ishii's note, Theorem 1.3 (Ishii2026 lines 40–55); `ε = 1` | note: for a central unit `ε ≠ 1`, `ψ(r)` lies outside the kernel of `W/W³ → V/V³`; `ε = 1` gives `ψ = id`, kernel kept, excluded by the note; page 422 as the note cites | README sentence says what the note proves; `p` odd in the note, the Check claims nothing for `κ = ℚ_p` | N01 |
| Lean `existsUnique_le_stabilizer` | uniqueness clause unfolded | unique among `Q` with all three conjuncts; §3.2: among all `Q` with `H ≤ G_Q` | weaker than README, not false | C01 |

The diff changes no statement. The rows for the untouched statements stand as in the previous review, of `9e4db37`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, on main | yes | numerical invariants, cyclotomic character, inertia and wild inertia |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, on main | yes | the embedding `G_{F_v} → G_F` (bold label inside §2.1) |
| 4.2 | LocalGaloisGroups Layer 0 | yes, on main under `Completed/` | yes | `TauCeti.localCyclotomicCharacter`, declared at the pin |
| 4.2 | LocalFieldsRamification | yes, on main under `Completed/` | yes | `TauCeti.IsArithFrobeniusLift`, declared at the pin |

- Folder diff since `9e4db37`: 10 lines (README 5, `Suggested.lean` 5): one Check sentence of §4.2 and a line break in the module docstring. No section, layer, target or source added or removed. Changed outside the two roadmap folders of the pull request: nothing.
- Source locators checked against the text: 1 (Ishii's note, abstract, Theorem 1.3 and its reference to NSW p. 422, second paragraph; Ishii2026 lines 9–11, 40–55).
- Library declarations checked at the pin: `TauCeti.localCyclotomicCharacter` and `TauCeti.IsArithFrobeniusLift` occur in the pinned Tau Ceti.
- Cross-roadmap citations resolved: the 4 rows above, on main.
- Dependency check: `depcheck: 45 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems). The docstring change touches no declaration, so the elaborated signatures are those of the previous review.
- The pull request's title and description read against this head: nothing contradicted; the change is inside the folder the description names as the stacked supplier's.
- The branch merges with main without conflict.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, AnabelianGeometryAndNonabelianChabauty, NeukirchUchida; the trivial centre of `G_k` for a number field is shared with AnabelianGeometryAndNonabelianChabauty §3.9, owner that roadmap, as §1.3 and the scope section say; nothing else shared. The other open pull request that changes this folder is the one this branch is stacked on; the heads merge cleanly.

Source independence: changed passages only: 1 passage compared with 1 source (the Check of §4.2 with Ishii's note), none shared beyond the formula `W/W³ → V/V³` and the phrase "the kernel of"; largest share NSW, as in the previous review; its text and contents not readable. No layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), used by NeukirchUchida in this pull request and, per the README, by the m-step solvable forms of Saïdi–Tamagawa 2022; rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4 (Res. Number Theory 8): behind a paywall, no legal copy found; the existence of outer automorphisms for `p` odd and `κ/ℚ_p` quadratic, in the Check of §4.2, was not checked against it.
- NSW (all locators, VII §5 and its page 422 among them): no legal copy could be read; the page number was checked only against Ishii's citation of it.
- Saïdi–Tamagawa 2022, journal version; Jarden–Ritter 1979; Uchida 1977; the repository `adamtopaz/NeukirchUchida`: as in the previous reviews, not read.

## Source issues

- none

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- `Suggested.lean` of NeukirchUchida, in the same pull request, imports this folder's `Suggested` module for `IsSolvablyClosed`; whether a roadmap's Lean file may be imported by another is a project decision.
- The Check of §4.2 reports, on the authority of [Ishii 2026], that a construction in NSW VII §5, p. 422, does not work. That reference is a two-page unrefereed note on its author's page (read; its Theorem 1.3 is as described). No target rests on it.
