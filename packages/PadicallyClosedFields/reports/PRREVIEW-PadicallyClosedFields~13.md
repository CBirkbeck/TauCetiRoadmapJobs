# Review of PadicallyClosedFields (pull request #7234 at a2d48cc)
**Verdict:** accepted

**Summary.** Accepted: the three edits since `d21e07f` repair the earlier small corrections and the format note, and the new counterexample in the Checks of §1.5 (`K = L = ℚ_3`, `L' = ℚ_27`) was recomputed and is correct. There is no finding, no small correction and no format note. One point is left for the human reviewers: the main source, Prestel–Roquette, could not be read, so its locators stay uncertified.

## Previous findings

The previous review, of `d21e07f`, had no blocking finding; its three small corrections and one format note are accounted for here.

- C01 — repaired: §1.3 now reads “an Eisenstein polynomial over `K`, for the valuation of `K`”; for `ℚ_p ⊂ ℚ_p(√p)` the polynomial `X² − p` satisfies it.
- C02 — repaired: the second Check of §1.5 is replaced by `K = L = ℚ_3`, `L' = ℚ_27`, where the power intersections agree for every `n` and the fields are not isomorphic; recomputed below.
- C03 — repaired: the description now says the Galois-characterization roadmap “is on main and merged into this branch; neither README calls it or this roadmap planned”, and it lists the three corrections of this head.
- N01 — repaired: Layer 2 now reads “The proof uses that `L'` is p-adically closed only through its value group”.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.5 second Check: p-rank hypothesis of Cor. 3.11 is needed | `K = L = ℚ_3`, `L' = ℚ_27`; `a = 3^k ζ w = bⁿ`, `b = 3^j η v` | `k = nj`; `−1 ∈ μ_26ⁿ` iff `gcd(n,26)` odd iff `n` odd iff `−1 ∈ μ_2ⁿ`; `log w = n·log v`, `3ℤ_27 = 3ℤ_3 ⊕ M` torsion-free, so `log v ∈ 3ℤ_3`. | `K ∩ L'ⁿ = Kⁿ = K ∩ Lⁿ` for all `n`; degrees 1 and 3 | none |
| Same Check: p-rank of `ℚ_27` and convergence of the logarithm | `p = 3`, `e = 1`, `f = 3` | `dim_{𝔽_3} ℤ_27/3ℤ_27 = 3 ≠ 1`; `v(3) = 1 > e/(p−1) = 1/2`, so `log : 1 + 3ℤ_27 → 3ℤ_27` is bijective; `μ_3 ⊄ ℚ_27`. | p-rank 3; logarithm isomorphism holds | none |
| Same Check against Thm. 3.10 of the same section | `L = K = ℚ_3`, `L' = ℚ_27` | `K ∩ Lⁿ = Kⁿ ⊆ L'ⁿ`; `ℚ_3` embeds in `ℚ_27`. Roles swapped: `ℚ_27/ℚ_3` has p-rank 3, theorem not applicable. | no contradiction | none |
| §1.3 Eisenstein step | `ℚ_p ⊂ ℚ_p(√p)`; `ℚ ⊂ ℚ_p` | `√p` root of `X² − p`, `v_K(p) = 1`; `p` root of `X − p`, degree 1; in the second case `K` contains the prime `p`. | holds for the valuation of `K` | none |
| Layer 2 remark after Thm. 4.1 | value group `Γ_{L'} = ℤ` (that of `ℚ_p`) | `ℚ ⊗ ℤ = ℚ = ℚ + ℤ` with `|p| ↦ 1`; the condition is on the value group of the closed field `L'`. | wording now names closedness, not a closure | none |

Rows for untouched statements stand as in the previous review, of `d21e07f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 | SaturationAndQuantifierElimination Layer 0 | yes, main: “Layer 0: saturated structures”, `IsSaturated κ M` | yes: `κ`-saturation of a structure, as Thms. 4.1 and 4.3 use it | citation line unchanged by the diff |

- Source locators checked against source text: 0; the diff changes no locator, and Prestel–Roquette (Lem. 3.5, Cor. 3.11, Rem. 4.12 of the changed passages) could not be read.
- Library declarations opened: 0 new; no Lean statement changed (`Suggested.lean` is untouched since `d21e07f`).
- Cross-roadmap citations resolved: 1 (table above); none found nowhere.
- Fingerprints: 23 units of this folder, all recorded and read as editorial. The edits are a clarification in §1.3 of which valuation is meant (the other reading is false for `ℚ_p ⊂ ℚ_p(√p)`), a replaced Check and a reworded remark: no hypothesis or conclusion of a target changes.
- Dependency check: `depcheck: 80 roadmaps, 292 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, the targeted build and the supplier-gap check included. Elaboration of `TauCetiRoadmap/PadicallyClosedFields/Suggested.lean`: exit 0, thirteen `sorry` warnings only. Changes outside the pull request's own folders and record: none. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with this head; the description states the three corrections, the editorial record and that the counterexample is the author's own computation.
- Filed text: none found.

Overlap check: read GaloisCharacterizationOfPadicallyClosedFields, AxKochenErshov, SaturationAndQuantifierElimination; nothing shared beyond the ownership recorded in the previous review (this roadmap owns the easy Galois direction and the p-rank classification; the converse, the valued-field language and the general model theory belong to those three). The other open pull request changing this folder merges cleanly with this one.

Source independence: changed passages only; 3 changed README passages inspected, 0 compared with source texts (the new Check is the author's own computation, and the two rewordings are a dozen words each); largest share Prestel–Roquette, about 66 of about 72 locators as recorded previously, not readable. No layer added, removed or reordered; arrangement not compared again.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction Efrat 1995 and Jarden–Ritter 1979 study in reverse; 3.3 feeds Ax–Kochen's theorem on Artin's conjecture for p-adically closed fields. Rests on the README's references and on CiFieldsAndArtinsConjecture §2.4, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (verified by its DOI record: Springer, 1984); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Filed text

Filed text: none found.

## Not verifiable

- Prestel–Roquette, Lem. 3.5 (pp.39–44), Cor. 3.11 (p.57) and Rem. 4.12 (p.82), the locators of the changed passages: the text is paywalled and was not read; the edits were checked as mathematics, not against the source's wording of these statements.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
