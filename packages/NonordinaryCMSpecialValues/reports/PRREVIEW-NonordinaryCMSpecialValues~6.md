# Review of NonordinaryCMSpecialValues (pull request #4172 at 1218a13)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. I checked the two edited citations of DiophantineApproximationAndTranscendence (the §6.1 proof route and *Needs:*, and the Layer 6 Dependencies) against that supplier as this pull request leaves it, and the untouched passages that cite the supplier. I also re-read the rest of the edited proof route against Rohrlich 1984 §3 and Jia §4, and read the pull request's text. The edited lines are correct, but the supplier contract still cites the supplier's §2.1 for the Subspace theorem, which this pull request moves to §2.9: one P2 finding, with a one-word repair. There are no small corrections or format notes, and nothing new is left for a human to decide.

## R01 (P2) — The supplier contract still cites DiophantineApproximationAndTranscendence §2.1 for the Subspace theorem, which this pull request moves to §2.9

An implementer of §6.1 who looks up the supplier contracts is sent to a section that no longer states what the contract says it supplies. The contract also now disagrees with the edited §6.1 *Needs:* line and with the Layer 6 Dependencies, which both cite §§2.3, 2.9. This is an untouched line, but the change contradicts it. It is the bullet under "From TauCetiRoadmap.DiophantineApproximationAndTranscendence" in `## Exact supplier contracts` (README.md, line 919): "§2.1: the subspace theorem with finitely many places; in two variables, solutions of the product inequality lie on finitely many lines."

At this head, DiophantineApproximationAndTranscendence §2.1 is "Linear forms and exceptional subspaces". It covers general position, the inverse-form bound, extensions of absolute values, Lemma 8.11 and Lemma 7.6, and states no Subspace theorem. `subspace_theorem`, `padic_subspace_theorem` (any `n ≥ 2`, so two variables included) and `finite_two_forms_strict` are now in the new §2.9, "Subspace theorems and their first consequences". At `f141f54` they were in §2.1. The same pull request makes this renumbering in SubspaceTheorem Layers 6–7, and its description says of these READMEs that "a citation follows the material it uses to its new number".

The smallest repair is to write "§2.9:" for "§2.1:" at the start of that bullet. The §2.3 half of the bullet (Ridout's theorem) is correct as it stands. The repair also makes the description's sentence true for this README.

## Verified sound

| Statement | Instances tried | Computed, one side | Computed, other side | Result / change |
| --- | --- | --- | --- | --- |
| §6.1 route: `uβ_p − vα_p = (β_p + jα_p)(u − (v+ju)γ_p)` | `(α, β, j) = (5, 0, 1)`; `(1, 2, 0)` | `−5v`; `2u − v` | `5(u − (v+u)·1) = −5v`; `2(u − v/2) = 2u − v` | Holds; ROHRLICH84 line 802, JIA24 (4.6) |
| §6.1 route, part one: `c < 1/κ < 1/2` | `c = 2/5`, `κ = 11/5`; boundary `c = 1/2` | `κc = 22/25 < 1`; `q^{−1} > k₁q^{−22/25}` fails once `q^{3/25} > 1/k₁` | `c = 1/2`: no `κ > 2` has `1/κ > 1/2` | Strict `c < 1/2` needed; stated |
| §6.1 route, "§2.9 in two variables" | supplier `padic_subspace_theorem`, `n = 2`, `S = {∞} ∪ P`; forms `X, Y` at `∞`, `X − γ_pY, Y` at `p`; `κ = 5/2` | product `≤ |u||v|·∏_P|u − vγ_p|_p ≤ H²·H^{−5/2} = H^{−1/2}` | finitely many lines, two coprime pairs each; `u = 0`, `v = 0` add four | Valid route at this head |
| §6.1 route, "from §2.3" | `p = 5`, `γ = 0`; coprime `(u, v) = (5, 1)`, `(1, 5)` | `|5|_5 = 1/5`; `|1|_5 = 1` | `min(1, |5|_5) = 1/5`; `min(1, |1/5|_5) = min(1, 5) = 1` | Forms agree for `|γ_p|_p ≤ 1`; §2.3 states Ridout at head |
| §6.1 route, Jia's misprints | JIA24 lines 875, 936 against ROHRLICH84 lines 769, 816 | Jia: congruence mod `Z_p`; `max(|u|, |v|) ≤ q^{−1}` | Rohrlich: mod `qZ_p`; `≤ q^c`; Jia printed pp.18, 20 | README's description exact |
| Layer 6 Dependencies `§§2.3, 2.9` | supplier at head: §2.3 *Needs* §2.9; §2.9 *Needs* §§2.1, 2.8 | §2.1 reached through §2.9 | Layer 6 uses no extension of absolute values (`α_p, β_p ∈ Z_p`) | Correct |
| Contract, README line 919 (R01) | supplier §2.1 at head and at `f141f54` | head: general position, inverse-form bound, absolute-value extensions, Lemmas 8.11, 7.6; no Subspace theorem | `f141f54`: `subspace_theorem`, `padic_subspace_theorem`, `finite_two_forms_strict` | Stale: R01 |
| `rohrlichCount_eq_zero` (headline) | `P = {5}`, `α_5 = 5`, `β_5 = 0`, `c = 0`, box `{−1, 0, 1}²` | `q = 5`: `−5v ∈ 5Z_5`, `v ≠ 0`: six pairs `(u, ±1)` | `q = 25`: `5 ∤ ±1`: none | Eventual in `q`, as stated; unchanged |
| `rohrlichCount_lt` (headline) | `d = 11/20`, `s = 7/16` | `5d/2 − 1 = 55/40 − 1 = 3/8` | `3/8 < 7/16 < 1/2`; `1/2 < 11/20 < 3/5` | Admissible pair; unchanged |
| `centralValue_parity_dichotomy` (headline) | `K = Q(√−7)`, `p = 5`, `ν = 1`, `ε = +1` | `c = 3`: `(−1)³ = −ε`: forced zero | `c = 2`: `(−1)² = ε`: almost-all nonvanishing | Agrees with the §6.5 table; unchanged |
| Description: "a citation follows the material it uses to its new number" | the three citations of the supplier | README lines 751, 816: §2.9 | README line 919: §2.1 | Two of three: R01 |

- The previous review of this folder left no open finding, so there was nothing to re-check. The seeded sample has no target in the changed or affected text (the §6.1 proof route, the Layer 6 Dependencies, contract line 919).
- Source locators checked against the text: ROHRLICH84 §3, (62)–(63), pp.401–402 (lines 763–820); JIA24 §4, Proposition 5 and (4.1)–(4.9), pp.18–20 (lines 866–936).
- Cross-roadmap citations resolved: DiophantineApproximationAndTranscendence §§2.1, 2.3, 2.9, at this head and at `f141f54` (§2.9 is new in this pull request); the SubspaceTheorem citations of the same material, renumbered by this pull request.
- The change touches no library declaration. `Suggested.lean` has not changed since `f141f54`.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 51 roadmaps, 259 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the folders this pull request owns.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly three `sorry` warnings (lines 142, 152, 178) and nothing else. No declaration changed, so no signature needed rechecking.

Overlap check: read the scope of InertAnticyclotomicCMMainConjecture, AnticyclotomicLocalUnits, ModularIwasawaMainConjecturesPartII and SubspaceTheorem, and searched every roadmap on main and at the open heads for Rohrlich's count and Ridout's theorem. The change moves no object. Rohrlich's lattice-point count is owned here alone. Ridout's theorem over ℚ and the Subspace theorems are owned by DiophantineApproximationAndTranscendence (§§2.3, 2.9), and this roadmap consumes them without restating them. The other open pull requests that change this roadmap merge cleanly with this one and carry the same line 919.

Source independence: changed passages only. One passage (the §6.1 proof route) was compared with 2 sources (ROHRLICH84 §3, JIA24 §4); no wording is shared beyond forced formulas. The largest share is FINIS06, about 38 of 104 parenthesised locators counted by author. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layer 6 proves Jia 2024's correct-sign nonvanishing, which generalises Rohrlich 1984, through Rohrlich's lattice-point count from Ridout's theorem. Layers 2–5 reach the unit theorem of Burungale–Kobayashi–Ota 2021 (Rubin's conjecture at inert primes) through Kato 2004 and Finis 2006. This rests on the README summary and BKO21.

## Not verifiable

- KATO99, Theorem 4.3.1 (§2.5): recorded as uncertified; not in the change.
- BOXALL92, Théorème 1 (§4.5): recorded as waived; not in the change.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder under review (so that no edit elsewhere slips in unreviewed), when rerun by hand without the list of the other roadmap folders this pull request owns, flagged their 41 files as changes outside the folder; those folders are the pull request's own, each with a review of its own, and with them counted the rule is met.

## Source issues

- **Misprint** in JIA24 at §4, the definition of `M(q, t)` before Proposition 5, p.18: the source says the congruence on `uβ_p − vα_p` is modulo `Z_p`; it should say modulo `qZ_p`; affects a stated result.
- **Misprint** in JIA24 at §4, (4.9), p.20: the source says pairs in `M(q, q^c)` satisfy `max(|u|, |v|) ≤ q^{−1}`; it should say `≤ q^c`; affects the proof.

## For the human reviewers

- none
