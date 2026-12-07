# Review of SelmerLengthBoundsAndLocalLifting (pull request #4656 at a7a9df2)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SelmerLengthBoundsAndLocalLifting/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `ffd6ddd`. The change renumbers this roadmap's nine citations of PadicPeriodRings to that roadmap's new layers; I resolved every new section number against PadicPeriodRings at this head, compared each with the section it replaces at the merge base, and recomputed the Tate-theoretic statements the cited sections supply to 4.9c, 4.9d, 4.10c, 4.10e and 4.10f. No finding remains, so the folder is accepted, with three small corrections, none blocking: the surjectivity of `φ − 1` is attributed to PadicPeriodRings sections that do not state it, the supplier contract and the *Needs:* lines give different section ranges for the same dependency, and the description does not say how this change is ordered against the other open pull request that edits the same lines. Nothing is left for a human to decide.

## C01 — The surjectivity of `φ − 1` on `Fil⁰` is attributed to PadicPeriodRings §§5.1–5.6, 7.1–7.4, which do not state it

An implementer of the route of 4.10f (b) who looks for this input where the README points finds only half of it. In 4.10f (b) (line 1787) and in the supplier contract (line 1955) the "basic properties of `B_cris`" are said to include "the fundamental exact sequence and the surjectivity of `φ − 1` on `Fil⁰`". PadicPeriodRings §7.4 at this head states the sequence `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ B_dR → 0` and nothing about `φ − 1`: no section of that README contains `φ − 1` or `1 − φ`. The surjectivity of `1 − φ` is carried by the companion sequence `0 → ℚ_p → B_cris ⊕ B_dR^+ → B_cris ⊕ B_dR → 0` with last map `((1−φ)x, x−y)`, which NoncommutativeAndEquivariantIwasawa §F.6 owns on `main` (PadicPeriodRings' scope section says so). The attribution is older than this change (at the merge base it read §§4.1–4.3, whose §4.3 had the same single sequence), but the change now names the sections exactly.

The statement itself is true: given `a ∈ B_cris`, the companion gives `x` with `(1 − φ)x = a`, and §7.4 gives `x′ ∈ B_cris^{φ=1}` with `x + x′ ∈ B_dR^+`. The smallest repair is to cite, in both places, PadicPeriodRings §7.4 for the fundamental exact sequence and NoncommutativeAndEquivariantIwasawa §F.6 (the companion sequence) for the surjectivity, and to add the latter to the *Needs:* line of 4.10f and to the supplier contracts.

## C02 — The supplier contract and the *Needs:* lines give different PadicPeriodRings sections for the same dependency

A reader cannot tell which sections 4.9c and 4.9d consume. Their *Needs:* lines (lines 896 and 966), the sentence "Tate's theorems, which are PadicPeriodRings §§1.3–1.9" (line 965) and the layer's Dependencies (line 1868) say §§1.3–1.9, 3.1–3.3; the supplier contract (line 1955) says §§1.6–1.9, 3.1–3.3. Likewise for `B_cris`: the *Needs:* lines of 4.10c, 4.10e and 4.10f say §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, the contract §§5.1–5.6, 7.1–7.4.

For the first, the contract is the accurate one. The route of 4.9d (3)–(4) uses the decomposition `K̂_∞ = K_n ⊕ X_n` with the bounded inverse of `γ_n − 1` (PadicPeriodRings §1.6), the almost vanishing on `Gal(K̄/K_∞)` (§1.8) and `H⁰(G_K, ℂ_p(j)) = 0` for `j ≠ 0` (§1.9); §§1.3–1.5 there (unit-filtration reciprocity, trace ideals, algebraic descent) are prerequisites internal to PadicPeriodRings, which the old §1.3 contained and the new numbering separates. Writing §§1.6–1.9 in the four places would agree with the contract; for `B_cris`, either range would do once the two agree.

## C03 — The description does not say how this change is ordered against pull request #3027, which edits the same lines with the old numbers

Pull request #3027 changes this README as well, and at its head the nine citations still read `PadicPeriodRings §§1.3–1.5`, `§§1.3–1.4` and `§§4.1–4.3`; the two heads conflict in this file. Whichever merges second must carry the other's text, and if #3027 merges second with its side of the conflict, the citations point at sections that no longer have those subjects (§1.5 becomes algebraic descent, §§4.1–4.3 the divided-power envelope). The description lists #4172, #4355, #4396, #4628 and #4629 as overlapping and not included, and does not name #3027. One sentence would do: "#3027 also edits SelmerLengthBoundsAndLocalLifting; whichever merges second is rebased on the other and keeps the PadicPeriodRings numbers of this pull request."

## Previous findings

- The previous review (of pull request #3027 at `3bddf73`) raised no finding. Its three small corrections and two format notes concern the `*Origin:*` and `*Method of the formal proof:*` labels of that pull request, which this head does not contain (0 occurrences of `*Origin:*`); they do not apply here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.9d (3): `v_p(χ(g)^{−i} − χ(g)^{−u}) = m + v_p(u − i)` (cites PadicPeriodRings §§1.3–1.9) | `p = 3, m = 1, k = 3`; `p = 2, m = 2, k = 2`; `p = 2, m = 1, k = 2` | `4³ − 1 = 63`, `v₃ = 2 = 1 + 1`; `5² − 1 = 24`, `v₂ = 3 = 2 + 1`; `3² − 1 = 8`, `v₂ = 3 ≠ 2`, excluded by `m ≥ 2` | holds | none |
| 4.9d (3): Tate's decomposition and bounded inverse of `g − 1` | PadicPeriodRings §1.6 at head; unramified tower | §1.6: `K̂_∞ = K_n ⊕ X_n`, `γ_n − 1` invertible on `X_n`, uniform bound; unramified: `R_n` has norm `p^{m−n}`, so §1.6 is the cyclotomic statement needed | supplied by §1.6 | C02 |
| 4.9d (4): `H⁰(G_{K₀(μ_{p^m})}, ℂ_p(j)) = 0`, `j ≠ 0` | `j = 0`, `j = 1` | §1.9: `H⁰ = K` for `i = 0`, `0` for `i ≠ 0`; base is a finite extension of `ℚ_p` only when `k` is finite, as §1.9 requires | supplied by §1.9 | none |
| 4.9c *Needs:* `B_dR^+` | old §1.5 against new §§3.1–3.3 | old §1.5 "topological de Rham period rings"; new §3.1 completion and action, §3.2 topology, §3.3 `t`, `gr^i ≅ C_K(i)` | same content | none |
| 4.10c, 4.10e, 4.10f *Needs:* `B_cris` | old §§4.1–4.3 against new §§5.1–5.6, 6.1–6.3, 7.1–7.4 | old §4.1 carriers → §§5.1–5.6 (de Rham part → §§3.1–3.3); §4.2 functors → §§6.1–6.3; §4.3 fixed fields, regularity, sequence → §§7.1–7.4 | same content | none |
| 4.10f (b): fundamental exact sequence | element `1`; element `t` | `1 ∈ B_cris^{φ=1} ∩ B_dR^+`, kernel `ℚ_p`; `φ(t) = pt ≠ t`, so `t` is not in the source; §7.4 states exactly this sequence | supplied by §7.4 | none |
| 4.10f (b): surjectivity of `φ − 1` on `Fil⁰` | search of PadicPeriodRings at head and base; derivation | 0 occurrences of `φ − 1`, `1 − φ` in either; companion `((1−φ)x, x−y)` in NoncommutativeAndEquivariantIwasawa §F.6; `x + x′ ∈ B_dR^+` by §7.4 | true, other owner | C01 |
| Contract line against *Needs:* lines | the four ranges | `§§1.6–1.9` against `§§1.3–1.9`; `§§5.1–5.6, 7.1–7.4` against `§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4` | disagree | C02 |

- Cross-roadmap citations resolved at this head: all nine changed citations; the 25 section numbers they name (1.3–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4) each have a heading in `TauCetiRoadmap/PadicPeriodRings/README.md`; the old sections 1.3, 1.4, 1.5, 4.1, 4.2, 4.3 were read at the merge base.
- Record: 0 headings removed or added in this folder; `Suggested.lean` unchanged; the family's index files are unchanged by the pull request; no file changed outside the folders the pull request owns.
- Dependency check: `depcheck: 52 roadmaps, 237 edges, 0 problem(s)`; the change adds no supplier (PadicPeriodRings was one at the merge base).
- Automatic checks: every check passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output; the file imports only Mathlib and declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Source locators: the diff adds or changes none; the seeded sample falls in no changed or affected passage (3.22–3.26, 4.9a, 4.9b, 4.10a, 4.10b, 4.10d, 4.10g are untouched; in 4.10c, 4.10e, 4.10f only the PadicPeriodRings numbers changed).
- Description: "eight layers with 42 numbered sections" agrees with the head (6 + 9 + 8 + 3 + 3 + 6 + 3 + 4 = 42); "updates the affected citations across the roadmaps" covers this folder's change; see C03 for what it leaves out.
- Downstream use: not rerun (a review of a change; the change alters no statement).

Overlap check: read WachLatticesOverTheCyclotomicTower, CongruenceModulesOfThetaLifts and LengthBoundsInPadicFamilies (main); nothing shared. The change adds no object. The open copies of these three in pull requests #3027 and #4629 were not available as files; #3027's text of this roadmap was read through the roadmap index (C03).

Source independence: changed passages only; 9 passages compared with 0 sources (the changed text is section numbers of another roadmap and cites no source), none shared; largest share FormalProof (not opened; no changed passage cites it); arrangement not compared (no layer added, removed or reordered).

Research link: Layers 3 and 4 are the Selmer-theoretic and `p`-adic Hodge inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions, building on Bloch–Kato 1990, Bertolini–Darmon 1994, Fontaine–Laffaille 1982 and Wach lattices and prismatic `F`-crystals (Pham 2023, Abhinandan 2024b). Rests on the README's statement of purpose and References.

## Not verifiable

- Whether the formal proof's files use the surjectivity of `φ − 1` in the form C01 quotes: the repository was not opened in this round; C01 rests on the README's own sentence and on the two supplier READMEs.

## Source issues

- none

## For the human reviewers

- none
