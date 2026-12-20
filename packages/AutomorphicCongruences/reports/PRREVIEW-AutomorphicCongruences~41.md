# Review of AutomorphicCongruences (pull request #7284 at 79dc593)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7bd4391`. The five changed lines replace the citation of AutomorphicLFunctionsAndLocalFactors Layer AL.3 by its §§AL.3.1.2, AL.3.2.1, AL.3.2.2 and AL.3.2.3 in the *Needs:* lines of §§2.4 and 2.12, Layer 2's Dependencies, the scope table and the supplier contract; the four sections exist at this head and state what the unchanged parenthetical names, and no statement, section or declaration changes. Accepted: no findings; one small correction and one format note, both about untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/AutomorphicCongruences/README.md`, the supplier contracts, still carries nineteen statements that suppliers "must provide"

The roadmap had these on `main` and this change neither adds nor alters one, so it is a remark for a separate pull request. The *Needs:* lines of §§2.4 and 2.12 and Layer 2's Dependencies (lines 679, 850, 1099), which this change touches for another reason, cite two of them as `PadicFamilies (gap:hecke-l-values-mod-p)` and `PadicFamilies (gap:anticyclotomic-nonvanishing-mod-p)`: a reader of those lines is sent to a statement that no section of PadicFamilies makes. The repair is the same for each of the nineteen: state it in the named supplier as a new section at the end of the layer the contract names and cite that section, or state it in this roadmap where it is special to it.

## N01 — Untouched text: §3.5's hypothesis paragraph names PadicLocalLanglandsForGL2Qp §5.9, its *Needs:* line does not

Line 1212 takes the projective envelope and its removal from `Hom` from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Add §5.9 there, or say that the removal from `Hom` is used in §3.7 only.

## Previous findings

The previous review of this folder read another pull request's revision of it and had no findings and no small correction. Its format note on §3.5 is in text this head carries unchanged from `main`: not repaired, written again as N01. Its deferred remark on the inherited supplier statements stands as C01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.4 Check, enlarging Σ by the prime 2 (the section whose *Needs:* line changes) | Satake parameters (i, −i) for each of the three representations | ζ_2(2) = 4/3; triple products: four each of i, −i, so L_2(1/2) = (2/3)⁴ = 16/81; L_2(1,Ad) = (8/9)³ = 512/729; J_2 = (16/9)(16/81)(729/512) = 1/2 | agrees with the text | none |
| §2.12 archimedean constant (the other section whose *Needs:* line changes) | k = 2, k = 4 | 1/(k−1) = 1 and 1/3; both nonzero constants, so no ideal of R ⊗ ℚ changes | agrees | none |
| AutomorphicLFunctionsAndLocalFactors §AL.3.2.1, as cited: the local integrals | n = 2, m = 1, W = 2, W′ = 3, det = 4, s = 1; equal rank W = 2, W′ = 3, Φ = 5, det = 2, s = 1 | exponent s − 1/2: 2·3·4^(1/2) = 12 (24 with exponent s); equal rank 2·3·5·2 = 60 | the section states both integrals | none |
| AutomorphicLFunctionsAndLocalFactors §AL.3.2.3, as cited: the local L-factor | Satake roots (2,3), β = 5; quadratic χ of ℤ₃^× with χ(3) = 1 | denominator (1 − 10T)(1 − 15T); L(1, χ×χ) = (1 − 1/3)⁻¹ = 3/2 while L(s,χ)² = 1 | the section states the factor | none |
| The parenthetical kept on the three changed lines, "(Whittaker realizations, unequal-rank and equal-rank integrals)" | headings of the supplier at this head | "AL.3.1.2 The Whittaker realization"; group "AL.3.2 Unequal-rank and equal-rank integrals" = exactly AL.3.2.1, AL.3.2.2, AL.3.2.3 | the four ids cover what is named | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 | yes, "The Whittaker realization" | yes | Whittaker model of a generic representation with its equivariance; its own needs reach §AL.3.1.1 |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.1 | yes, "The local Rankin–Selberg integrals" | yes | unequal- and equal-rank integrals |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.2 | yes, "Local convergence and continuity" | yes | convergence in a right half-plane |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, "The Rankin–Selberg local L-factor" | yes | the unramified Euler factor; the contract says the triple-product factors are not among them and are §2.4's own |
| §2.4 | MetaplecticAutomorphicForms §3.3 | yes, "Unitary dual-pair splittings" | yes | splittings from characters χV, χW for a quadratic field or split étale E/F, local of characteristic ≠ 2; covers K imaginary quadratic at every place. Citation unchanged by this pull request, on a line it rewrites |
| §2.4 | MetaplecticAutomorphicForms §§6.12 and 6.13 | yes, "Factorization of theta pairings", "Rallis inner product formula" | yes | pure-tensor factorization into normalized local integrals; inner product as an L-value times Z* for cuspidal π with vanishing lower lifts. The weight-specific application is §2.4's own, as the contract says |
| §2.4 | MetaplecticAutomorphicForms §§6.17, 6.19 and 6.20 | yes, "Jacobi group", "Fourier–Jacobi extraction", "Jacobi theta decomposition interface" | yes | J(W) = H(W) ⋊ Mp(W), the coefficient of index m by integration over the compact centre, theta components in positive index; the unitary Jacobi group is the restriction named in the contract |
| §2.12 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | yes, the four headings above | yes | same use, through §2.4 |
| §2.12 | MetaplecticAutomorphicForms §§6.13, 6.17, 6.19 and 6.20 | yes, the four headings above | yes | same use, through §2.4. These headings stand at this head as on `main`: the pull request's changes to that README lie in other sections |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | yes | yes | the union of the two lines above |

- Source locators checked against the text: 0. None of the fifteen seeded targets has a changed line (§§2.4 and 2.12 are not among them), the change adds no locator, and the README flags none as unverified.
- Library declarations opened at the pin: 0; the change names none.
- Cross-roadmap citations resolved: 4 section headings of AutomorphicLFunctionsAndLocalFactors, at this head (lines 1313, 1376, 1408, 1418 of its README) and unchanged from `main` (this pull request changes other lines of that README only). No `Layer AL.` citation remains in this folder.
- Dependency check: `depcheck: 52 roadmaps, 207 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits with no message. The file declares nothing (its docstring names each headline and the carrier it lacks), so there is no signature to compare and no one-tactic probe to run; the change does not touch it.
- The record: 0 headings removed or added, 9 layers at the merge base and at the head, no id dropped. `metadata.toml` unchanged (`math.NT`, `core = true`).
- Changes outside the folder: 25 READMEs, each in a roadmap folder that is this pull request's own and has its review; no changed file lies outside `TauCetiRoadmap/`.
- Pull request text: the title and the first bullet ("Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses") describe this folder's change; no sentence is contradicted by the head, and the change removes no section, headline or declaration and adds or drops no supplier. Overlap: the other open pull request that changes this README merges with this head without conflict in this folder (trial merge); no cited id is dropped by an open pull request and this one drops none.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the Skinner–Urban and Fouquet–Wan divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). The change touches none of them.

Source independence: changed passages only; 0 passages compared with 0 sources, since the five changed lines are lists of section ids with no prose; largest share FW, 44 of 178 linked locators (as counted by an earlier review); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README's statement of purpose and its sources.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Number theory (Iwasawa main conjectures for GL₂): Skinner–Urban, Invent. Math. 195 (2014); Kato, Astérisque 295 (2004); Wan, Forum Math. Sigma 3 (2015), as the README gives them; venues not re-verified this round.

## Not verifiable

- What §§2.4 and 2.12 take from the four cited sections is not spelled out in their text beyond the parenthetical on the *Needs:* line; the narrowing was checked against that parenthetical and the supplier's headings, not against a step of the proofs.

## Source issues

- none

## For the human reviewers

- none
