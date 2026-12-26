# Review of DeligneWeightsAndPurity (pull request #9167 at e7d3cee)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `7a5aaec`. The change adds §0.20 at the end of Layer DWP.0, one entry under `### From Mathlib and Tau Ceti` and one entry in `## References`; I checked the three clauses, the two Checks and the route of §0.20 by computation, its 15 library names at the pins, its four Stacks tags against the text, and both added list lines. Both remarks of the previous review are repaired and no finding remains: accepted, with one small correction and one format note, neither blocking. One question is left for the maintainers: clauses (vi) and (vii) have no consumer in this pull request.

## C01 — GlobalAndLocalRegisters still describes §0.20(v) as the dense-subset bound, which §0.20 no longer states

This lies in `TauCetiRoadmap/GlobalAndLocalRegisters/README.md`, not in this folder, and concerns what that README says of this section. Clause (v) at this head is only `#ℂ_p = 𝔠`, cited from the pinned libraries. The consumer's supplier entry (line 679) still says clause (v) is "that #Y ≤ (#D)^ℵ₀ for every dense subset D of a first-countable Hausdorff space Y"; its scope paragraph (line 601) gives §0.20 "the cardinality of a space with a dense subset"; line 605 calls PerfectoidSpaces §P6.2 "the case of DeligneWeightsAndPurity §0.20(v) for a completion"; and its reference to Scholze's Remark 4.3 (line 687) is "cited for DeligneWeightsAndPurity §0.20", which no longer cites it.

Those four sentences would be right if they said that clause (v) is `#ℂ_p = 𝔠`, cited from Tau Ceti and Mathlib, and dropped the comparison with PerfectoidSpaces §P6.2 and the Scholze entry (or kept the latter for the consumer's own use). Nothing in §0.20 needs to change.

## N01 — The isomorphism `ℂ ≅ ℂ_p` in the route uses that `ℂ_p` is algebraically closed, which is not named

In the route of §0.20 (line 430), "With (v), an embedding of a countable field into `ℂ` and an embedding of it into `ℂ_p` differ by a field isomorphism" applies (vi) with `M = ℂ_p`, so it needs Mathlib's `PadicComplex.isAlgClosed` beside (v). Naming it there, and in the §0.20 entry of the library list, would let a reader resolve it like the other fourteen names.

## Verified sound

Previous review (at 53ac7d2): R01 (clause (v) planned a dense-subset bound it never used, overlapping PerfectoidSpaces §P6.2) is repaired: (v) now reads "For every prime `p`, `#ℂ_p = 𝔠` … this is cited, from Tau Ceti `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology` with Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`"; the general bound, the sentence on PerfectoidSpaces and the two Checks on it are gone. N01 (sources and library names not in the lists) is repaired: line 3214 lists the declarations and line 3569 the Stacks project.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| (v) `#ℂ_p = 𝔠` | `p = 2, 3`; the cited term at the pins | separable metric ⇒ second countable ⇒ `≤ 𝔠`; complete nontrivially normed ⇒ `≥ 𝔠`; `le_antisymm` of the two cited terms elaborates | true, cited |
| (vi) isomorphism over `K` ⇔ equal transcendence degrees | `ℚ̄` vs closure of `ℚ(x)`; `𝔽̄_p`, `𝔽̄_p` over `𝔽_p`; `ℤ → ℂ`, `ℤ → ℂ_p` | degrees `0 ≠ 1`, no isomorphism; `0 = 0`, exists; `𝔠 = 𝔠`, exists | true; injectivity gives the faithful action the Tau Ceti theorem asks |
| (vi) `#L = #M = κ > max(#K, ℵ₀)` ⇒ both degrees `κ` | `K = ℚ`, `κ = 𝔠`; `K = ℂ`, `κ = 2^𝔠`; `K = 𝔽_p`; `κ = ℵ₀` | `κ = max(#K, #s, ℵ₀)` forces `#s = κ`; `s = ∅` gives `#L ≤ max(#K, ℵ₀) < κ`; at `κ = ℵ₀` degrees `0`, `1` both occur | true; strict inequality needed |
| (vii) `z` fixed ⇔ `z^q ∈ k` | `ℚ ⊂ ℂ`: `π`, `√2`; `𝔽_p(t)`: `t^(1/p)`; exponent `p = 1` | `π ↦ π + 1`; `√2 ↦ −√2`; `t^(1/p)` fixed, not in `k`; `q = 1`, so `z ∈ k` | true |
| (vii) fixed field `= k` ⇔ `k` perfect | `𝔽_p ⊂ 𝔽̄_p`; `𝔽_p(t)`; `k = L` | `𝔽_p`; contains `t^(1/p) ∉ k`; `L` | true in both directions |
| Check 1 | `K = ℚ` | both countable, degrees `0` and `1`, `κ = ℵ₀ ≯ ℵ₀` | true; tests strictness |
| Check 2 | `k = 𝔽_p(t)` | `(t^(1/p))^p = t ∈ k`; `t` not a `p`-th power in `k` | true; tests perfectness |
| Route: (vi) with countable field `K`, `M = ℂ`, `κ = 𝔠` is §0.5(ii) | §0.5(ii) as written | same hypotheses (`#E = 𝔠`, countable subfield, embedding into `ℂ`), same conclusion | agrees |
| Route: `ℂ ≅ ℂ_p` over two embeddings of a countable field | `K = ℚ(i)` | `#ℂ = #ℂ_p = 𝔠 > ℵ₀`; `ℂ_p` algebraically closed (`PadicComplex.isAlgClosed`) | true (N01) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.20 | §0.5 (this roadmap), clauses (ii) and (iii) | yes | yes: the extension to an isomorphism `E ≅ ℂ`; `#ℚ_ℓ = #ℚ̄_ℓ = 𝔠` | own section; §0.20 cites no other roadmap |

- Source locators checked against the text: 4. Stacks, chapter Fields: Tag 030F (Lemma 26.3, transcendence bases exist and have one cardinality; Stacks line 1619), 09GU (Lemma 10.5; line 525), 09GV (Lemma 10.6; line 540), 030M (Lemma 27.3; line 1758). Of the seeded sample only §0.20 lies in the changed or affected passages; no other passage of this README cites §0.20.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, the manifest's): all 14 of line 3214 and `Algebra.IsAlgebraic.cardinalMk_le_max` (already listed for §0.5) resolve by `#check`, each in the file its link names, and each description in the list line agrees with the elaborated type. Neither library states the cardinal clause of (vi) beyond a countable `K` or (vii) beyond a perfect `k`.
- Added list lines: line 3214 names only declarations §0.20 uses, with true descriptions, and carries no statement of this roadmap, instruction or change to an old entry; line 3569 is the one new source. Old text stands line for line; §0.20 follows §0.19 and precedes the layer's Examples; it carries no record line.
- Record: 0 layers or items removed, renumbered or retitled; 21 lines inserted, 0 deleted; no Lean declaration changes. The other open pull requests changing this folder (#6810, #7284) merge cleanly and no cited id is dropped.
- Dependency check: `depcheck: 162 roadmaps, 888 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7a5aaec87197 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: 5 warnings, all `declaration uses sorry`. Changes outside the folder are only to GlobalAndLocalRegisters, this pull request's own.
- Downstream use: `#ℂ_p = 𝔠` for every prime `p` (GlobalAndLocalRegisters 1.1(c), the use of §0.20), 3 clauses: `ℂ_p` → Mathlib `PadicComplex`; `≤ 𝔠` → Tau Ceti `PadicComplex.separableSpace` with `TauCeti.mk_le_continuum_of_secondCountableTopology`; `≥ 𝔠` → Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`.
- Pull request's text: the paragraph on the supplier addition (one section §0.20 at the end of Layer DWP.0, clause (v) cited from the pins, one library entry, one Stacks entry, nothing else) agrees with the head. Headline theorems and `Suggested.lean` are unchanged by this pull request and were not re-reviewed.
- Filed text: none found.

Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves, WeightsInEtaleCohomology; nothing shared. By object: PerfectoidSpaces §P6.2 (main) owns the completion cardinality bound, which §0.20 no longer states; BelyiMaps §10.5 (main) states the case `L = ℂ` of (vii), which Tau Ceti proves, so there is no second owner.

Source independence: changed passages only; 6 passages of §0.20 (three statements, the route, two Checks) compared with 1 source (Stacks, Fields Lemmas 10.5, 10.6, 26.3, 27.3), none shared; largest share in §0.20 Stacks, 4 of 4 locators. No layer was added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Deligne's Weil II purity and direct-image theorems (Deligne 1980), reached through Laumon's curve argument (Laumon 1987). The README cites Payne–Willwacher (2021) and Bergström–Faber–Payne (2022) on the cohomology of moduli spaces of curves for its weight spectral sequence (§8.24 onward). This rests on the README's sources and on WII.

Scope: mainstream mathematics — the headline targets are in Deligne, Publ. Math. IHÉS 43 (1974) and 52 (1980), and Laumon, Publ. Math. IHÉS 65 (1987), verified from the cached Numdam text of WII and the Numdam identifiers. §0.20 adds standard field-theory and topology facts. No source author matches the pull request's author.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Gap** in Stacks at Fields, Lemma 27.3 (Tag 030M): the source takes the fixed field of `Aut(E/F)` as the purely inseparable part of a normal extension and omits the proof; it should show that a separable element fixed by every automorphism lies in `F`; affects nothing.

## For the human reviewers

- §0.20(vi)–(vii) generalise §0.5(ii) and Tau Ceti's fixed-field theorem for perfect fields. No section of this roadmap cites them, and GlobalAndLocalRegisters uses only clause (v), which is cited from the pinned libraries.
