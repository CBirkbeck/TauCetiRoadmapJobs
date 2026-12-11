# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** An incremental re-review of the 132 lines that changed in this folder since `5eb64da`. All of them come from merging `main` into the branch: they are `main`'s §§2.13–2.15 with their list lines, line for line, and the pull request's own change to this roadmap is still §6.16 and its three list lines, unchanged since the previous review. §6.16 and its citations of PadicFamilies §5.15 still hold at this head, and the sampled §2.14 agrees with Dasgupta–Kakde's Theorem 4.5 at its locators. There is no finding. Accepted, with one small correction (the description does not say that #4856 conflicts with this pull request in this README) and four format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that #4856 conflicts with this pull request in this README

A reader of the description takes this README to be shared only with #5417, and is not told that one of the two pull requests must be rebased before the other merges. The `merge-order` block's line reads "`OrdinaryAutomorphicFormsAndModularityLifting`: **this pull request** and #5417, in no fixed order", and the paragraph "Other open pull requests that edit these READMEs" mentions #4856 only for SmoothRepresentationsOfLocalGroups §SR.5.4 (where, as it says, the second to merge renumbers its addition and its citations).

A trial merge of this head with the head of #4856 stops on a content conflict in `TauCetiRoadmap/OrdinaryAutomorphicFormsAndModularityLifting/README.md`. #4856 adds §2.16 (dyadic Hida families through parallel weight one), which does not collide, and appends one sentence each to the end of the same two lines this pull request appends to: the Downstream consumers sentence on §6.15 (line 918; "AbelianSurfacesModularity §3.1 uses the dyadic Hida families of §2.16") and the paragraph on §6.15 under the PadicFamilies contract (line 1016; "Section 2.16 uses §0.18 …"). The text that would be right: in the paragraph on other open pull requests, "#4856 also edits OrdinaryAutomorphicFormsAndModularityLifting (a new §2.16) and conflicts with this pull request there, since both append a sentence to the same two list lines; whichever merges second is rebased on the first and keeps both sentences", and #4856 named on this roadmap's line of the `merge-order` block.

## N01 — The ClassFieldTheory supplier entry could name §6.16

Carried. The ClassFieldTheory entry under "From roadmaps on main" (line 961) says those layers are used in §§3.38, 4.6a, 5.1a, 5.9 and 6.15; the needs line of §6.16 (line 913) cites ClassFieldTheory Layers 7, 11 and 12 too, so "and 6.16" could be appended.

## N02 — The second reducedness hypothesis of §6.16 holds automatically

Carried. The opening sentence of §6.16 (line 898) lists as a hypothesis "the prime-to-`p` part of the conductor of `χ` equal to the tame level `𝔫`", which holds by the choice of `χ` of conductor `𝔫𝔣_p`. PadicFamilies §5.15, third bullet, now says so as a remark ("the tame level `𝔫` being the prime-to-`p` part of the conductor of `χ`"); §6.16's parenthesis could say the same.

## N03 — Untouched text: §6.15 (line 883) writes `geometricArtinMap` without its namespace

Carried. The pinned declaration is `TauCeti.ClassFieldTheory.geometricArtinMap`, in `TauCeti/NumberTheory/ClassFieldTheory/Local/GeometricArtinMap.lean`.

## N04 — The guide to the layers still describes Layer 6 "for odd p" only

The last sentence of the guide (line 17) says the sixth layer "states, for odd p, the Galois representation of a Hilbert Hida eigenfamily congruent to an Eisenstein series". With §6.16 the layer states it at every prime and for characters ramified above `p`; "for odd p, and in §6.16 for every prime" would describe the head.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head; their only note is the bare `import Mathlib`, a point of form. `Suggested.lean` is the file on `main` and elaborates with four `sorry` warnings and no error. The check of the direction of supply read 141 citations among 28 roadmaps and found no upward citation and no cycle.

The 132 changed lines were compared with `main`: the README at this head differs from `main`'s only by the 21 added and 3 changed lines of §6.16 and its list lines, which are the same lines the previous review read. The merged §§2.13–2.15 are `main`'s text and were not reviewed again beyond the sampled §2.14 and the supplier citations of their needs lines, which all resolve.

The previous review raised no finding. Its three format notes are not taken up and are carried as N01–N03. The changes outside this folder against `main` lie only in the pull request's own roadmap folders.

Its question on Wiles 1988 (whether that paper covers `p = 2` and characters ramified above `p`) stands as asked; that paper is behind a paywall.

</details>

## Previous findings

- The previous report (at `5eb64da`) has no finding R01, R02, …: nothing to account for. Its notes N01, N02 and N03 are not repaired and are carried above under the same numbers.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §6.16, determinant at `p = 2` (Check 1), reread at this head | `F = ℚ`, `χ = χ₋₇`, `𝔩 = 3`, `k = 2` | `χ₋₇(3) = −1`; `ω(3) = −1`, `⟨3⟩ = −3`; `(−1)(−3) = 3 = χ₂₈(3)·3` with `χ₂₈(3) = 1` | ✓ |
| §6.16 against PadicFamilies §5.15 at this head | `u`, `ν_k`, `χ` of conductor `𝔫𝔣_p`, `H_i`, `c(𝔩, H_i)` congruences | §5.15 bullets 3–4 give reducedness, `L ≅ ∏ L_{H_i}`, `c(𝔩,H_i) ≡ 1` for `𝔩 \| 𝔫p`; the conductor condition is now a remark there | ✓ (N02) |
| §2.14(c), weight one, Check at the cusp `0` | `F = ℚ`, `φ₁ = 1`, `φ₂ = χ₄`, `A = (0 −1; 1 0)` | formula: `½·2i·¼·(−1)·½ = −i/8`; directly: `Θ²(−1/z)z⁻¹/4 = (−iz/2)Θ²(z/4)z⁻¹/4 = −(i/8)Θ²(z/4)` | ✓ |
| §2.14(c), same Check at `∞` and `1/2` | `𝔟 = (4)`, `𝔠 = 0`, resp. `γ = 2` | `∞`: `2⁻¹L(0,χ₄) = 1/4`, constant of `Θ²/4`; `1/2`: `4 ∤ 2` and `(4)+(2) ≠ ℤ`, both terms `0` | ✓ |
| §2.14(c) against its source | DK-CT Definitions 4.1, 4.2, 4.4, Theorem 4.5, Remark 4.6 | `P_𝒜`, the readings at `γ = 0`, `α = 0`, `δ_{0}`, `δ_{∞}`, (32), (33), hypotheses (`χ₂` primitive; `k = 1`: `𝔞 + 𝔟 = 1`) agree; pp. 16–18 printed | ✓ |
| §2.14, `J_𝔢` and `J^c_𝔢` | DK-CT Definition 4.4, p. 17 | source prints the same condition for both sets; README: `𝔮 ∤ 𝔠_𝒜` for `J`, `𝔮 \| 𝔠_𝒜` for `J^c`, from the proof of 4.5(2) | ✓ (source misprint) |
| List lines 918, 921, 1016 | §6.16's needs line; IntegralIwasawaTheoryPartII Layer 4 Dependencies at head | "§6.16 also uses PadicFamilies §5.15"; consumer cites §6.16 "where `p = 2` or `𝔣_p ≠ 1`" | ✓ |

The rows of the previous review for the untouched statements of §6.16 stand as in that review, of `5eb64da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.16 | PadicFamilies §5.15 | yes, at this head (this pull request's addition) | yes: data, families, reducedness, eigenfamilies and congruences at every `p` | third bullet reworded since `5eb64da`; still covers the use |
| 6.16 | ClassFieldTheory Layers 7, 11, 12 | yes, on `main` | yes: local Artin map, global reciprocity | as §6.15 |
| 2.13 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes: `hilbertForms`, `hilbertCuspForms`, `hilbertQExpansion`, Hecke operators | `main`'s text |
| 2.14 | LFunctions §§5.1, 5.3 | yes, on `main` | yes: continuation of the presented series; `gaussSum K 𝔪₀ ρ y` | `main`'s text |
| 2.15 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes | `main`'s text |
| 2.15 | IntegralIwasawaTheory §9.3 | yes | yes: `hilbertCuspGeometry` is defined there | `main`'s text |
| Downstream consumers, line 918 | IntegralIwasawaTheoryPartII §4.1 | yes, at this head | consumer; its Layer 4 Dependencies cite §6.16 | |

- Source locators checked against the text: 5 (DK-CT Definition 4.1 p. 16; Definitions 4.2 and 4.4 p. 17; Theorem 4.5 and Remark 4.6 p. 18; DK-CT line 650 to line 718).
- Library declarations opened at the pin: 1, `TauCeti.ClassFieldTheory.geometricArtinMap`.
- Cross-roadmap citations resolved: 7 (table above), on `main` or at this head.
- Automatic checks: all passed. Elaboration: `declaration uses sorry` at lines 39, 50, 75, 105 of `Suggested.lean`, no error; the file is `main`'s, so no signature comparison or one-tactic probe was due.
- Dependency check output: `depcheck: 28 roadmaps, 141 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The record: six layers at the merge base and at this head, none removed or retitled; one heading added (§6.16, after §6.15, before Layer 6's Examples); the head's README is `main`'s plus 21 added and 3 extended lines.
- Seeded sample: §2.14 (in the merged text) checked against DK-CT; §§6.15–6.16 as in the previous review; the other twelve targets are untouched text.
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PadicFamilies; the Hilbert Hida families and eigenfamilies are PadicFamilies' (§§5.10–5.15), their Galois representations this roadmap's (§§6.15–6.16); nothing else shared. No id cited here is dropped by an open pull request; #4856 conflicts in this README (C01); #5417 merges cleanly.

Source independence: changed passages only; 5 passages compared with 1 source (DK-CT: Definitions 4.1, 4.2, 4.4, Theorem 4.5, Remark 4.6), none shared beyond the formulas and the hypotheses the theorem forces; largest share in the changed text DK-CT, all but one of the locators of §2.14 (the other is DK-BS §7.3); contents not compared, since the diff adds, removes or reorders no layer.

Research link: §§6.15–6.16 are the Hida–Wiles Λ-adic representations of Hilbert Hida eigenfamilies that Dasgupta–Kakde–Ventullo (Ann. of Math. 2018, Theorem 4.1) use for the Gross–Stark conjecture; Layers 4–5 are Skinner–Wiles's residually reducible and nearly ordinary lifting theorems (1999, 2001). Rests on the README and DKV16 §§1, 4.

## Not verifiable

- Wiles, *On ordinary λ-adic representations associated to modular forms*, Invent. Math. 94 (1988), Theorems 2 and 4, which DKV cite for Theorem 4.1: only a paywalled copy.

## Source issues

- **Misprint** in DK-CT (arXiv:2010.00650v1) at Definition 4.4, p. 17: the source says both `J_𝔪` and `J^c_𝔪` consist of the primes of `𝔪` whose cusp class lies in `C_0(𝔮, 𝔫)`; it should be the complement of `C_0(𝔮, 𝔫)` for `J^c_𝔪`, as the proof of Theorem 4.5(2) uses; affects nothing.

## For the human reviewers

- none
