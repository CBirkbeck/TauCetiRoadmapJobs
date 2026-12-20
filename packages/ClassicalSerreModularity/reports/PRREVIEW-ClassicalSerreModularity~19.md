# Review of ClassicalSerreModularity (pull request #7284 at 79dc593)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `7bd4391`. Checked: the one citation the change narrows, from the whole layer AutomorphicLFunctionsAndLocalFactors AL.3 to §AL.3.7.2, in the `*Needs:*` line of `R33.1/rank-two-unitary-irreducibility` and in its row of the supplier table, against the supplier's text at this head and the step of the proof that uses it; the other citations of that `*Needs:*` line; the [BLGGT] locators of the target; the dependency and section checks; and the elaboration. The new citation is the section the proof uses, and it states what is used. No findings and one small correction, on untouched text and not blocking; nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, `I.1/residually-reducible-ordinary-lifting`, the choice of `E′` in the abelian-tower construction can be impossible

This text is not part of the change and a repair of this review leaves it alone; it is recorded for a separate pull request (the open corrections pull request #7280 already rewrites this sentence, and the two heads merge cleanly).

The construction (line 334) takes `E′` real cyclic over `ℚ` "of sufficiently divisible degree, split completely at `p` and with every prime `q ≠ p` below `Σ` inert", as [SW99] §4.6, p. 76 does. When `2` lies below `Σ` and `8 | [E′:ℚ]` no such field exists: an inert `2` gives an unramified local character of order `n = [E′:ℚ]` at `2`, and the Grunwald–Wang obstruction of ArithmeticGaloisDuality §R02.4.6 at `a = 2^{n/2}` is `χ₂(2)^{n/2} = −1 ≠ 1` (for `n = 8`: no cyclic octic field has `2` inert). What the argument needs is that `E′` is unramified at those `q` with residue degree sufficiently divisible; a field of degree `n` or `2n` with that property exists by the same section. The route over `ℚ` in line 333 ("as the proof of [SW99] Theorem A prescribes") inherits the same prescription.

## Verified sound

Previous review: it read another pull request's head of this folder and had no findings. Its small correction and format note concern text that pull request writes; at this head the corresponding passage is `main`'s, untouched by this change, and is C01 above.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Rank-two irreducibility, the step citing §AL.3.7.2: `Π` cuspidal on `GL₂(𝔸_F)` equals `ψ₁′ ⊞ ψ₂′` | `n = 2`, `F` CM (a number field); `ψ₁ ≠ ψ₂` and `ψ₁ = ψ₂` | constituent multisets: `{Π}`, one of rank 2; `{ψ₁′, ψ₂′}`, two of rank 1 (multiplicity 2 when equal); sizes 1 ≠ 2 | contradiction as claimed | none |
| Same step, hypotheses of the cited section | supplier: `K` a number field, isobaric sums of AL.R.4, agreement of unramified components almost everywhere | use: imaginary CM `F`; a cuspidal `Π` is isobaric with one constituent; agreement at almost all places from Frobenius polynomials | covered | none |
| Old citation (whole layer AL.3) against new | the layer's sections | AL.3 runs AL.3.1–AL.3.7 (Whittaker models to finite-part rationality); the proof uses the conclusion of AL.3.7.2 only | narrowing correct | none |
| Dihedral control for the statement | `Π` induced from a Hecke character `θ` of a quadratic `E/F` | `θ ≠ θ^σ`: `Π` cuspidal, `Ind θ_ℓ` irreducible; `θ = θ^σ`: `Ind` splits, and `Π` is not cuspidal | consistent | none |
| Source line of the target (sample target, untouched) | [BLGGT] arXiv v4, §2.1 p. 32; Theorem 5.5.2 p. 81 | `BLGGT` line 1473 (page 32): extremely regular weight; line 3787 (page 81): CM, regular algebraic, polarizable, cuspidal, density-one set of `ℓ` | locators and paraphrase correct | none |
| Choice of `E′` (untouched, C01) | `2` below `Σ`, `n = 8` | unramified character of order 8 at `2`; `χ₂(16) = χ₂(2)⁴ = −1` | no such field | C01 |
| Headline theorems of `Suggested.lean` (unchanged) | elaboration at the pins | `sorry` warnings at lines 81 and 120 only | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `R33.1/rank-two-unitary-irreducibility` | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | this head and `main`, "Strong multiplicity one for isobaric sums" (the pull request does not alter the section) | yes: equal unramified components almost everywhere determine the multiset of cuspidal constituents with multiplicities and norm twists, over a number field | changed by this pull request |
| `R33.1/rank-two-unitary-irreducibility` | AutomorphicGaloisRepresentationsPartII AG2.0 | `main`, Layer AG2.0 "Algebraic weights, characters and good-place attachment" | yes: the normalization of good Frobenius polynomials (AG2.0.8) | unchanged |
| `R33.1/rank-two-unitary-irreducibility` | AutomorphicGaloisRepresentationsPartII AG2.3 | `main`, Layer AG2.3 "Definite families, patching and arbitrary regularity" | yes: conjugate-self-dual existence (AG2.3.1) | unchanged |
| `R33.1/rank-two-unitary-irreducibility` | AutomorphicGaloisRepresentationsPartII AG2.6 | `main`, Layer AG2.6; AG2.6.3 "Polarized admissibility at the coefficient prime" | heading matches the use; text not re-read | unchanged |
| `R33.1/rank-two-unitary-irreducibility` | AutomorphicGaloisRepresentations §3.13 | this head, "Geometric characters and algebraic Hecke characters" (the pull request's changes to that folder do not touch §3.13) | heading matches the use; text not re-read | unchanged |
| `R33.1/rank-two-unitary-irreducibility` | ArithmeticGaloisRepresentations Layer 5 | `main`, "recognition by Frobenius polynomials" | heading matches the use | unchanged |

- Source locators checked against the text: 2 ([BLGGT] §2.1, p. 32 and Theorem 5.5.2, p. 81, arXiv v4, the version the README cites); the change itself adds no locator.
- Supplier sections opened: AutomorphicLFunctionsAndLocalFactors §§AL.3.7.1–AL.3.7.2 at this head (statement, hypotheses, source and needs lines); headings of the five other citations of the changed line.
- Merge base against head: no layer, item, heading or id removed, retitled or renumbered; `Suggested.lean` and `metadata.toml` (`math.NT`, `core = true`) unchanged.
- Dependency check: `depcheck: 52 roadmaps, 196 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: two `sorry` warnings, no other message; the file is unchanged, so no padding probe or binder check was repeated.
- Pull request text: "Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses" describes this folder's change exactly; no supplier is added or dropped, no section or declaration removed. Files changed outside the folder all lie in the pull request's other roadmap folders.
- Overlaps: one other open pull request changes this folder and merges cleanly with this head; another conflicts with this pull request only in other folders. No id cited here is dropped by an open pull request.
- Downstream use: not run (review of a change; the statements the roadmap exists for are unchanged).

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, GL2ModularityLifting; nothing shared by the change. Strong multiplicity one for isobaric sums is owned by AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 and cited.

Source independence: 2 changed passages (a `*Needs:*` item and a table row; they cite no source) and the target's source line compared with 1 source ([BLGGT] §2.1 and Theorem 5.5.2), none shared; largest share [KW-II], 20 of 121 locators (count of an earlier review, text unchanged); contents not compared, since the diff adds, removes or reorders no layer; changed passages only.

Research link: Layer R33.1 supplies rank-two irreducibility and the unitary-tower inputs to the Khare–Wintenberger proof of Serre's conjecture (2009), beside Skinner–Wiles' ordinary lifting theorems (1999); the changed target rests on strong multiplicity one for isobaric sums (Jacquet–Shalika) and on Barnet-Lamb–Gee–Geraghty–Taylor (2014). Rests on the README summary and [BLGGT] Theorem 5.5.2.

Scope: mainstream mathematics — the change is a correction of a citation and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam by the earlier review; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Not verifiable

- The published pagination of [BLGGT] (Ann. of Math. 179) was not opened; the README cites the pages of arXiv v4, which is the version read.
- The texts of AutomorphicGaloisRepresentationsPartII AG2.6.3, AutomorphicGaloisRepresentations §3.13 and ArithmeticGaloisRepresentations Layer 5 were resolved by heading only; the change does not touch those citations.

Automatic checks set aside as false positives: the citation scan's lead that AlgebraicModularFormsAndSerreWeights has no R15.3; that roadmap's README says other roadmaps cite its Layers 1–5 as R15.1–R15.5, so the id resolves.

## Source issues

- **Error** in SW99 at proof of Theorem A, §4.6, p. 76: the source says one may take `E′` real cyclic over `ℚ` of sufficiently divisible degree with `p` split completely and every prime `q ≠ p` below `Σ` inert; it should be unramified at those `q` with sufficiently divisible residue degree, since no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert (Grunwald–Wang); affects the proof.

## For the human reviewers

- none
