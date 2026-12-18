# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of the 79 lines changed since `3c041af`. The pull request's own change is one sentence of §2.16 and the three list lines that follow it: over a totally real field, §2.16 now cites PadicFamilies §5.15, which `main` has gained, for the dyadic Hilbert Hida families and their control when the level of the weight-one form is the conductor of its character, and keeps as its own target only the other levels prime to 2 and the passage of a 2-stabilization onto a family. The citation was read against §5.15 and its supplier and holds; §6.16 and the progress report came in with the merge of `main`. Accepted: no finding, no small correction, no format note. The deferred point on a section of PadicFamilies for every tame level stands and does not count here; nothing is left for a human to decide.

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: line 425 still reads "Let `r_f : G_F → GL₂(ℂ)` be a continuous representation, unramified at every finite place `v ∤ 𝔫`, whose characteristic polynomial at a geometric Frobenius element at `v` is the Hecke polynomial".
- C01 — repaired: line 425 still says "the base change `π′` of `π` is cuspidal and ordinary", and the *Needs:* line still cites GL2AutomorphicRepresentationsAndTransfer R17.4.5 and R17.4.11.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.16, "PadicFamilies §5.15 gives the dyadic Hilbert Hida families and their ordinary control in every parallel weight `k ≥ 2` when `𝔫` is the conductor of `χ_f`" | `p = 2`, `χ = χ_f`, conductor `𝔫` prime to 2 | `𝔣_p = 1`, `𝔠_2 = 4O_F`; §5.15 takes `χ` of conductor `𝔫𝔣_p`, tame level `𝔫`; weight-`k` level `𝔫·lcm(1, 4) = 4𝔫`, character `χ_fω^{1−k}`; control at every `k ≥ 2` | holds | none |
| §2.16, `χ_f` meets §5.15's "totally odd" | parallel weight one; `F = ℚ`, `χ_f = χ₋₇` | sign of `χ_f` at each real place `(−1)¹ = −1`; `χ₋₇(−1) = −1` | hypothesis met | none |
| §2.16, weight-two member against "`det r_π = ε⁻¹ψ`, `ψ` totally even" | `k = 2`, `F = ℚ`, `χ_f = χ₋₇` | character `χ_fω⁻¹`: `(−1)(−1) = +1` at each real place; `χ₋₇ω = χ₂₈`, even, conductor `28 = 7·4` | agrees | none |
| §2.16, weight one inside the family | `k = 1` | `ν_1(T) = u⁰ − 1 = 0`; §5.10 does not require `ν_1` classical, so the passage of `f` onto a family is not in §5.15 | README keeps it as its own target: consistent | none |
| §2.16, "as in the source" | BCGP25, proof of Lemma 8.3.1, printed p. 185 | the source puts the ordinary weight-one form in a Hida family and specializes to weight 0 (parallel weight two) at `p = 2`, with no condition on level against conductor | agrees | none |
| Description: "#5277, on main, added §6.16 … and a sentence to the two lines this pull request appends to" | folder against the merge base `5cf9e1b` | 21 lines added, 4 changed; §6.16 is not in the difference; consumers line and PadicFamilies contract line each keep both sentences | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `3c041af`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.16 | PadicFamilies §0.18 | yes, `main` ("Dyadic ordinary control on the full tower") | yes, over `ℚ` | unchanged |
| §2.16 | PadicFamilies §5.15 | yes, `main` ("Hida families at `p = 2` and for characters ramified above `p`") | yes: families of tame level the prime-to-`p` conductor, with the presentation of §5.10, whose control NoncommutativeAndEquivariantIwasawa §F.9 supplies at every `k ≥ 2` | new citation; other levels stay §2.16's target (D01) |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.5 | yes, this head ("Supplied cuspidality criterion at rank two") | yes, as in the previous review | unchanged |
| §2.16 | GL2AutomorphicRepresentationsAndTransfer R17.4.11 | yes, this head ("Base change with prescribed local splitting") | yes, as in the previous review | unchanged |
| §2.16 | AutomorphicGaloisRepresentations §§3.11–3.14 | yes, `main` (four headings 3.11–3.14) | yes, as in the previous review | unchanged |
| §6.16 | PadicFamilies §5.15 | yes, `main` ("Hida families at `p = 2` and for characters ramified above `p`") | yes: eigenfamilies `H_i` with `L_{H_i}`, `𝔪_{H_i}`, `c(𝔩, H_i) ≡ 1` for `𝔩 ∣ 𝔫p`, under the reducedness hypotheses §6.16 repeats | §6.16 is as on `main`, not in this pull request's difference; cited by the changed consumers and contract lines |
| §6.16 | ClassFieldTheory Layers 7, 11 and 12 | yes, `main` ("Layer 7: the absolute local Artin map, its normalizations, and conductors"; "Layer 11: the global class formation and global Artin reciprocity"; "Layer 12: … the global correspondence") | yes: local Artin map sending a uniformizer to arithmetic Frobenius, `geometricArtinMap` for `rec`, ray class characters as Galois characters | §6.16 is as on `main`, not in this pull request's difference |

- Source locators checked: 1 (BCGP25, proof of Lemma 8.3.1, p. 185, `51d7eacc…` lines 8521–8540). The seeded sample falls in untouched text.
- Cross-roadmap citations resolved: 5 (the table), and AbelianSurfacesModularity §3.1, whose *Needs:* line cites §2.16 at this head. PadicFamilies and NoncommutativeAndEquivariantIwasawa are on `main`, earlier in the merge order, and unchanged by this pull request.
- Library declarations opened: none; `Suggested.lean` is unchanged since `3c041af`.
- The change since `3c041af`: the pull request's own part is the sentence of §2.16 on PadicFamilies, its *Needs:* line, the Layer 2 dependency sentence and the PadicFamilies contract sentence, which agree with one another. §6.16, the sentence on it in the consumers and contract lines, the Layer 6 dependency sentence and the progress report are `main`'s text; the folder against the merge base has one heading added (§2.16), none removed or retitled, no Lean declaration changed. The head merges with `main` without conflict.
- The pull request's text: the live description (66,077 characters, at the later head `e8feaff`, whose copy of this folder is identical) was read. On this roadmap it says that §2.16 is a new unit replacing AbelianSurfacesModularity's contract on the dyadic weight-one change, that `main` added §6.16 and a sentence on each of the two list lines, and that §2.16 cites §5.15 at conductor level and keeps the other levels and the passage onto a family as its own target. Each holds. 51 README files and fifteen Lean files agree with the file list at `e8feaff`. The description opens with no summary block.
- Automatic checks: all passed at this head (the one note, the bare `import Mathlib`, is no remark). Dependency check: `depcheck: 41 roadmaps, 152 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 39, 50, 75, 105) and nothing else.
- Overlap check: read ClassicalSerreModularity (main), GL2ModularityLifting (main) and PadicFamilies (main); one object shared: dyadic Hilbert Hida families, owned by PadicFamilies §5.15 at conductor level and cited so by §2.16; at the other levels prime to 2 §2.16 alone states the control (D01, deferred). The other open pull request that changes this roadmap merges cleanly with this head. The four ids two pull requests add concern other folders of this pull request.

Source independence: changed passages only; 1 passage (the changed sentence of §2.16) compared with 1 source, BCGP25 p. 185, none shared; no layer added, removed or reordered by this pull request, so the arrangement was not compared.

Research link: the README's headlines are Skinner–Wiles' conditional Theorem B, de Smit–Rubin–Schoof's criterion and Washington's theorem (README Summary). §2.16 is the dyadic Hida step in Boxer–Calegari–Gee–Pilloni (2025), proof of Lemma 8.3.1, used for their Theorem 8.3.2; rests on the README and BCGP25 p. 185.

Scope: mainstream mathematics — the added §2.16 is a step of Boxer–Calegari–Gee–Pilloni, arXiv:2502.20645v1 (2025 preprint, p. 185 read), on Hida families of Dasgupta–Kakde–Ventullo, Ann. of Math. 188 (2018); headline source Skinner–Wiles, Publ. Math. IHÉS 89 (1999); both title pages read; no author is the pull request author.

## Not verifiable

- The title's total of 183 closed declarations was not reproduced exactly: counting the distinct gap tokens each changed README loses against the merge base gives 182 or 186 at the description's head, according to where a token is taken to end. It concerns the other folders, not this one.
- The venues of de Smit–Rubin–Schoof and of Washington were not read from the publisher: the first was read only in an author's copy, the second is as the README's reference list gives it.

## Source issues

- none

## For the human reviewers

- none
