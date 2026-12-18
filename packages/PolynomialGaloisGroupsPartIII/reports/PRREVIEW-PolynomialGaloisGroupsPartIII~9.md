# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at f5d3c16)
**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `a2d7ead`: accepted, with no findings. The change touches only citations of Escofier (a page range and an exercise in a Check of 5.2, the qualifier "over `ℚ`" in 6.3 and 6.4, the References entry, two docstrings); no statement changes, the mathematics of the Check it annotates was recomputed and holds, and the file elaborates with its 13 `sorry` warnings only. Two small corrections and two format notes remain, none blocking. The new Escofier locators could not be read (the book is paywalled), which is left to the human reviewers with the earlier points.

## C01 — The description's account of what is unchanged in the carried sections no longer covers the head

The description says: "The text of every carried section, apart from its id, the citations between the carried sections, and two Tau Ceti names now written with their namespace". At this head the carried sections 5.2, 6.3 and 6.4 also differ from their originals in their citations of Escofier: the Check of 5.2 gains "pp. 184–186" and the sentence on Exercise 7.3(2), p. 114, with its solution, pp. 116–117; 6.3 and 6.4 gain "over `ℚ`", and 6.4 now attaches "in characteristic `0`" to Stewart alone; the References entry gains the exercise. A reader who relies on the description's fidelity claim (77 differing hunks, each an id, a cited id, a name or a reworded sentence) would not expect these. One added sentence would make it right, for example: "Citations of Escofier in 5.2, 6.3, 6.4 and the References were made more exact (page ranges, Exercise 7.3(2), and that his §12.5.4 is over `ℚ`)."

## C02 — Untouched text: the pinned Tau Ceti realises 1.1, 1.2 and the degree-six rows of 1.3, but those items name no declaration, and `Suggested.lean` defines a second `TransitiveSubgroupClass`

Carried from the previous report, where it was C01; nothing in the 20 changed lines bears on it. `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Classes.lean` has `TauCeti.TransitiveSubgroupClass α` with the API of 1.1, `Descent.lean` has `TauCeti.exists_map_conj_mem_of_isPretransitive` (1.2), and `Basic.lean` has `numTransitiveGroups_six`. It lies outside what the pull request changes and is for a separate one: an `*In Tau Ceti:*` line under 1.1, 1.2 and 1.3, every statement kept, and `card_transitiveSubgroupClass` stated on the library's carrier in place of the local definition.

## N01 — Besides its targets, the added part of `Suggested.lean` has seventeen proved API statements

As in the previous report (for example `lagrangeResolvent_apply`, which unfolds the definition). They are true and came over unchanged with the carried sections; the README already describes them as API.

## N02 — Some locators name lines of a text extraction or of a library file, which a reader cannot resolve

As in the previous report: the Tau Ceti contract gives "`Primitive.lean`, line 114", "`Solvable.lean`, line 142" and "`Parity.lean`, line 37" (README lines 1596–1599), and untouched text gives places such as "`milne-fields` line 3409" beside the theorem and page. The declaration's name and file, and the theorem number and printed page, suffice.

## Previous findings

- none: the previous report (of `a2d7ead`) raised no finding. Its small correction C01 (untouched text of Layer 1) is not repaired and is written again as C02; its format notes N01 and N02 stand under the same numbers.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.2, Check on `X³ − 3X + 1` (annotated by the new citation) | `α = 2cos θ`, `cos 3θ = −1/2`; resolvent `(ω, α)` | `α² − 2 = 2cos 2θ`, `2cos 6θ = 2(2·¼ − 1) = −1`, so `α² − 2` is a root; `p = −3, q = 1`: `u³, v³` roots of `t² + t + 1`; `(ω, α)³ = 27ω` or `27ω²`, nonzero, in `ℚ(ω)` | holds | none |
| 6.4 Abel–Ruffini (citation qualified) | README against the Lean docstring and signature | README "holds over every field", sources qualified (Stewart char. `0`, Escofier over `ℚ`); Lean: `[Field F]`, `5 ≤ n`, no characteristic hypothesis; `S₅` non-solvable in every characteristic | README and Lean agree; no statement changed | none |
| 6.3 fixed field (citation qualified) | `n = 2` | `[F(t₁,t₂) : F(t₁+t₂, t₁t₂)] = 2 = 2!`; statement over every `F`, Escofier cited as the special case `ℚ` | consistent | none |

The rows of the previous review, of `a2d7ead`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | no other roadmap in its *Needs* (§5.1, Mathlib) | — | — | nothing to resolve |
| 6.3 | no other roadmap in its *Needs*; ReflectionInvariantTheory 2.4 named, not used | yes (`TauCetiRoadmap/ReflectionInvariantTheory/README.md`, heading 2.4) | yes | not a supplier |
| 6.4 | no other roadmap in its *Needs* (§6.1, §6.3, Mathlib, Tau Ceti); ArithmeticDynamics 5.59, 5.42 named, not used | yes (`TauCetiRoadmap/ArithmeticDynamics/README.md`, headings 5.42, 5.59) | yes | not a supplier |

- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean`: exit 0, 13 `declaration uses sorry` warnings and no other warning or error; no `set_option`. The Lean change is two docstrings; no signature changed, so the one-tactic probe and signature comparison of the previous review stand.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Source locators checked against the text: 0 of the 4 changed (all Escofier, not readable); the mathematics they annotate recomputed (table).
- Cross-roadmap mentions resolved for the changed sections: 3 (ReflectionInvariantTheory 2.4; ArithmeticDynamics 5.42, 5.59), all on main.
- The record: the diff adds, removes and renumbers no layer, section or item.
- Outside the folder since `a2d7ead`: only `TauCetiRoadmap/RulerAndCompassConstructions/` (README and `Suggested.lean`), a folder of this pull request with a review of its own. Against the base, the removal of the three files of SolvingPolynomialEquationsByRadicals is as the human reviewers decided.
- Overlaps: two other open pull requests change this README (a pin bump, a marking of core roadmaps); both merge cleanly with this head, the description states the order for the first, and no cited id is dropped.
- Pull request text against the head: the counts (13 warnings, 11 → 23 sections, the table of old and new sections) still hold; the one sentence the head outdates is C01.

Overlap check: read PolynomialGaloisGroups, NumberFieldArithmetic and SolvingPolynomialEquationsByRadicals (removed at this head by decision); the change adds no object; shared objects and owners as in the previous review (the general resolvent, ClassicalArithmeticCompletion 7.71; the level-one group `S_d`, ArithmeticDynamics 5.59; multiquadratic fields, Multiquadratic), each cited here.

Source independence: changed passages only; 4 changed citation passages, 1 source (Escofier), whose text and contents could not be read, so no wording was compared; the added words are locators and the qualifier "over `ℚ`", a sentence of bibliographic fact; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's theorem (Stevenhagen–Lenstra 1996, as the README's References give it); Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README Scope). Rests on the README.

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- Escofier, Exercise 7.3(2), p. 114, and its solution, pp. 116–117 (Check of 5.2); §10.7, pp. 184–186 (same Check); that §12.5.4, p. 211, works over `ℚ` (6.3, 6.4, two docstrings): paywalled (Springer); the sources service resolves the book only to the publisher's page.
- Stewart, Theorem 18.16, p. 211, as a statement in characteristic `0` (6.4): paywalled (CRC Press).
- The items of the previous report stand: Stevenhagen–Lenstra §3 (7.2); Escofier §10.5–10.8; Lang; Stewart; Pohst–Zassenhaus p. 130 and Prasolov p. 218.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the three deleted files of SolvingPolynomialEquationsByRadicals (its README, `Suggested.lean` and `metadata.toml`); the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided: its sections are carried with only ids and citations changed (this head changes citations of Escofier only), its 5.1 is cited in 6.4, its 5.4 is dropped, and the folder is removed.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README *Prior formalization*) is called Apache-2.0 there; its licence file was not read. `Suggested.lean` shares declaration names with it, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff` under invertibility of 2 and 3; 3.4 states factorizations instead.
- **Not tested.** Escofier, the only source of the changed locators, could not be read, neither its text nor its contents page: the new locators (Exercise 7.3(2), pp. 114, 116–117; "over `ℚ`" for §12.5.4) rest on the author's reading.
