# Review of LocalAnabelianGeometry (pull request #6839 at f07ff0b)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 35 lines changed since `3681488`, with no finding. Both small corrections of the previous review are repaired: the paragraph **Frobenius lifts** of §2.2 now says only that no finite set of primes suffices, and the description names the change to LocalAnabelianGeometry §2.2. The one new sentence, which ties the criterion to the conjugation action on tame inertia and cites Hoshi 2021, Def. 3.8 and Prop. 3.9, was read against the source and recomputed; it holds. No small correction, no format note, and nothing for a human to decide.

## Previous findings

The previous review had no finding; its two small corrections are accounted for here.

- C01 — repaired: the description now reads "…and add the Frobenius-lift criterion to LocalAnabelianGeometry §2.2 (README, `Suggested.lean`, and its fingerprint record, `strengthened`)", and **Roadmaps touched** has a line for LocalAnabelianGeometry §2.2.
- C02 — repaired: §2.2 now reads "No finite set `S` of primes `ℓ ≠ p` suffices: for a prime `r ∉ S ∪ {p}`, …"; the claim that all `ℓ ≠ p` are needed is gone.
- The question on a refereed locator for the criterion is answered by the new citation of Hoshi 2021, Def. 3.8 and Prop. 3.9, verified below.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.2: "`I_K/P_K` is `∏_{ℓ ≠ p} ℤ_ℓ(1)`, this is the condition that `σ` acts on `I_K/P_K` by `q`" | conjugation by `σ` on the factor `ℤ_ℓ(1)`; `σ` an arithmetic Frobenius lift; `σ ∈ I_K` | factor `ℓ`: multiplication by `χ^{(ℓ)}(σ)`; so action is by `q` iff `χ^{(ℓ)}(σ) = q` for all `ℓ ≠ p`; Frobenius: `στσ⁻¹ = τ^q`; inertia: acts by `1 ≠ q` | equivalent to the criterion; arithmetic, not geometric (`q`, not `q⁻¹`) |
| §2.2: locator Hoshi 2021, Def. 3.8 and Prop. 3.9 | source text, printed p. 21 | Lem. 3.7(ii)/Def. 3.8: `Frob(G) ∈ G/I(G)` is the unique element acting on `I(G)/P(G)` by `p(G)^{f(G)}`; Prop. 3.9: `Frob_k = Frob(G_k)` | supports the sentence; `p^f = q` |
| §2.2: "No finite set `S` of primes `ℓ ≠ p` suffices" | `S` finite, `r ∉ S ∪ {p}`; `K = ℚ_5`, `S = {2}`, `r = 3` | `r`-part of `∏_{ℓ∈S} ℤ_ℓ^×` is the `r`-part of `∏ ℤ/(ℓ−1)` (or of `ℤ/2`): finite; kernel on `ℤ_r` open, nonzero; `ℤ_2^×` has trivial 3-part | true, and agrees with the Check on `ℚ_5` |
| Lean `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` (cited by the changed paragraph) | file unchanged since the previous head; elaborated again | eleven `declaration uses sorry` warnings, no error; statement `IsArithFrobeniusLift K σ ↔ ∀ ℓ [Fact ℓ.Prime], ℓ ≠ p → χ_ℓ(σ) = Nat.card 𝓀[K]` | equals the README statement |
| Fingerprint record | §2.2 `strengthened`; References `editorial` | §2.2 gains one theorem against `main` (the iff); the References entry of Hoshi 2021 gains two locators and no statement | both kinds right |

The rows for untouched statements stand as in the previous review, of `3681488`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ClassFieldTheory Layer 7 (`artinMap_congr`) | yes, on main ("Layer 7: the absolute local Artin map, its normalizations, and conductors") | yes | naturality of the Artin map in the field is stated there; `artinMap_congr` is in `TauCeti/NumberTheory/ClassFieldTheory/Local/ArtinMap.lean` at the pin |
| 2.2 | FilteredLocalGaloisGroups Layer 0 | yes, on main ("Layer 0: the closed derived series and solvable quotients") | yes | untouched item of the line; the changed sentences do not use it |

- Source locators checked against the text: 2 (Hoshi 2021, Def. 3.8 and Prop. 3.9, with Lem. 3.7 which they rest on; hoshi2021 lines 647–662, read from the Numdam copy of the published article). The seeded sample (0.2, 0.3, 0.5, 1.2, 1.3, 1.5, 2.3, 3.1, 4.2, 4.3, 4.6, 5.1, 5.2, 5.8, 6.3) does not fall in the changed passages.
- Library declarations opened at the pin: `isArithFrobeniusLift_iff` (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`), `IsArithFrobeniusLift.coe_localCyclotomicCharacter` (`.../Unramified/Inertia/Cyclotomic.lean`), `artinMap_congr`.
- Of the 35 lines changed since `3681488`, the rewritten example of Layer 6 and the three new References entries (Hoshi–Nishio 2022, the NSW errata, Ishii 2026) are the text of `main`, brought in by a merge: against `main` this pull request changes only §2.2, one scope clause, one contract entry, the Hoshi 2021 References entry and one Lean theorem. Those lines of `main` were not reviewed again here.
- Record against the merge base: no layer, section, item or Lean declaration removed, renumbered or retitled; one declaration added.
- Dependency check: `depcheck: 73 roadmaps, 262 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed; the pull request changes nothing outside its three roadmap folders and its fingerprint record.
- Cross-roadmap: DecompositionGroupsOfNumberFields (this pull request) cites LocalAnabelianGeometry §2.2 for the Frobenius lifts, which §2.2 states.
- Filed text: none found.

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms and the open DecompositionGroupsOfNumberFields; the Frobenius criterion is owned here alone; nothing shared. The other open pull request that changes this roadmap is the one this pull request is stacked on, and the two merge cleanly.

Source independence: changed passages only: 1 passage (the new sentence of §2.2) compared with 1 source (hoshi2021, Def. 3.8 and Prop. 3.9), none shared; largest share hyeon2025, 19 of the 45 named locators counted at the previous head, two Hoshi 2021 locators added since; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is Mochizuki 1997, Thm. 4.2, and Hyeon 2025, Thms. 1.4–1.5 (the `m`-step solvable local Grothendieck conjecture); the unfiltered invariants of Layer 2, with the new Frobenius criterion, are the local inputs of the Neukirch–Uchida theorem (Neukirch 1969, Uchida 1976). Rests on the README and hyeon2025 §1.

Scope: mainstream mathematics — headline targets are Mochizuki 1997, Thm. 4.2 (International Journal of Mathematics 8, 1997) and Hyeon 2025, Thms. 1.4–1.5 (Journal of the London Mathematical Society 112, 2025), venues as verified in the earlier reviews of this roadmap from publisher metadata; the added target is a repair a maintainer's review asked for.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
