# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #7211 at 77ffc65)
**Verdict:** accepted

**Summary.** Accepted: since `5a4b330` this folder changed only in its generated `PROGRESS.md` and `STATUS.md`, which the merge of main brought in and which are identical to main's; `README.md` and `Suggested.lean` are unchanged, every supplier section the pull request's citations name still stands and states what is used, and the title and description still agree with the head. There is no finding and no small correction; the two format notes of the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — The Merkurjev–Suslin reference is cited nowhere in the text

The `merkurjev_suslin` entry of the References in `TauCetiRoadmap/LogicAndDefinabilityInNumberTheoryPartII/README.md` (line 1631) has no citation in the layers since 1.6(b), line 537, gives the reduced norm criterion by its supplier section alone. Adding the attribution there beside the supplier citation ("Merkurjev–Suslin, Theorem 12.2; SeveriBrauerVarietiesAndMerkurjevSuslin §3.4") would connect the entry to its use.

## N02 — The contract paragraph says the threefold section "uses the embedded resolution of §0.13", which its needs line does not cite

In the contract From AdicCoefficientsAndComparisonsPartII (line 1512), "§PA.0.12 … uses the embedded resolution of §0.13" reads as a dependency of the supplier's threefold section on its §0.13. That section applies Cossart–Jannsen–Saito's Corollary 0.4 directly and its needs line does not list §0.13; "uses the same embedded resolution that §0.13 states" would say what is the case. The same lines cite one supplier section with the prefix (`§PA.0.12`) and the next without (`§0.13`); one form throughout would read more easily.

## Previous findings

- No R-series finding and no small correction was present at `5a4b330`.
- N01 — not repaired: the reference at line 1631 is still cited nowhere in the text; line 537 is unchanged. Carried as N01 above.
- N02 — not repaired: line 1512 still reads "§PA.0.12 … uses the embedded resolution of §0.13". Carried as N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.6(d), anisotropy from a uniformizer (cited by the changed progress text as proved) | `ℚ₅`, `n = 2`, `π = 5`: `q = ⟨1, −2⟩` and `q = ⟨1, 1⟩` | `⟨1, −2⟩`: 2 is a nonsquare mod 5 (squares 1, 4), so `v(x² − 2y²)` is even, `v(5(z² − 2w²))` odd: no zero. `⟨1, 1⟩`: `2² + 1² + 5·i² + 5·0² = 5 − 5 = 0` with `i² = −1` in `ℚ₅`. | holds with the hypothesis on the reduction; fails without it, as the Check of 0.6 says | none |
| 0.2, residue bound `δ(residue field) ≤ δ(K) − 1` (cited by the changed progress text) | `ℚ` with the 5-adic valuation; `𝔽₅(t)` with the `t`-adic valuation; the trivial valuation on `ℚ` | `δ(ℚ) = 1`, `δ(𝔽₅) = 0 ≤ 0`. `δ(𝔽₅(t)) = 1`, residue `𝔽₅`, `0 ≤ 0`. Trivial: residue `ℚ`, `1 ≤ 0` false, excluded since the ring is not proper. | holds for proper valuation rings; equality in both cases, both prime divisors | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `5a4b330`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3; Layer 1 Dependencies | LefschetzPencilsAndVanishingCycles §3.11 | yes | yes | supplier README unchanged since `5a4b330` |
| 1.4; Layer 1 Dependencies | LefschetzPencilsAndVanishingCycles §3.11 | yes | yes | unchanged |
| 1.4; Layer 1 Dependencies | AdicCoefficientsAndComparisonsPartII §0.13 | yes | yes | supplier README unchanged since `5a4b330` |
| 1.4; 5.4; Layer 1 Dependencies | AdicCoefficientsAndComparisonsPartII §0.11 | yes | yes | unchanged |
| 1.3; Layer 1 Dependencies | AdicCoefficientsAndComparisonsPartII §6.8 | yes | yes | unchanged |
| 5.4; Layer 5 Dependencies | LefschetzPencilsAndVanishingCycles §3.10 | yes | yes | unchanged |
| 1.3; Layer 1 Dependencies | NormResidueIsomorphism §7.3 | yes | yes | supplier README unchanged since `5a4b330`; only its `metadata.toml` gained the core key |
| 1.6; Layer 1 Dependencies | SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5, 3.4 | yes | yes | supplier README unchanged since `5a4b330` |
| 1.3 | DeligneWeightsAndPurity §§7.12, 7.15 | yes | yes | main changed one consumer sentence of that README; the headings of 7.12 and 7.15 and their text stand |
| 1.3 | SchemeAndStackFoundations §2.15 | yes | yes | main appended sections to that README; the heading of 2.15 stands |
| 5.4 | AlgebraicCurves Layer 12 | yes | yes | README unchanged since `5a4b330` |

- Change since `5a4b330` in this folder: `PROGRESS.md` (+9) and `STATUS.md` (+18, −17), both generated and equal to main's copies; `README.md`, `Suggested.lean` and `metadata.toml` are byte-identical to `5a4b330`.
- Source locators checked against the text: 1 (poonen_uniform Lemma A.4, printed page 13, poonen_uniform line 603, against 0.6(d)). The seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: the eleven rows above.
- Automatic checks: every worker check passed; none set aside. Own runs: `depcheck: 169 roadmaps, 1187 edges, 0 problem(s)`; `sections: 0 finding(s) against 0e80dd520642 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at the pins of this head (the Tau Ceti pin moved with the merge of main): nine `declaration uses sorry` warnings and nothing else.
- Fingerprint changes: the entries of this folder (Layers 1 and 5 with their sections, and the contract paragraph) are recorded and read as editorial, as at `5a4b330`; the README they classify is unchanged.
- Record and outside changes: no layer or item of the README on main is removed or retitled; no file outside the pull request's own folders and its record changes; `core = true` is set.
- Pull request text: the title and the sentences of the description on this folder (NormResidueIsomorphism §7.3, SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4, and the three requests replaced by LefschetzPencilsAndVanishingCycles §§3.10 and 3.11 and AdicCoefficientsAndComparisonsPartII §0.13) agree with the head. Filed text: none found.

Overlap check: read QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, LogicAndDefinabilityInNumberTheory; nothing shared. One other open pull request changes this roadmap's folder and the two heads merge cleanly.

Source independence: changed passages only. The change adds no passage to the README or the Lean file; the one statement the changed progress text cites, 0.6(d), was compared with one source, poonen_uniform Lemma A.4, and shares nothing beyond what the hypotheses force. Largest locator share remains dittmann_pop, as at `5a4b330`; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 7–8 are Dittmann–Pop's single-sentence characterization of finitely generated fields (2023, Theorem 1.2), the strong form of Pop's elementary-equivalence problem (2002, 2017). The changed Layer 1 inputs are the norm residue theorem inside Kerz–Saito's Hasse principle (2012, Lemma 7.3) and Merkurjev–Suslin's reduced norm criterion as Pop uses it (2017, §2C(2)). Rests on the README and on kerz_saito and pop_eei2.

Scope: mainstream mathematics — the change re-cites two inputs and adds no section, target or source, so it passes as a correction. Headline sources: Dittmann–Pop, Annals of Mathematics 198 (2023), verified on the journal's page; Pop, Algebra & Number Theory 11 (2017), verified from the msp.org copy.

## Filed text

Filed text: none found.

## Not verifiable

- merkurjev_suslin, kato_hasse, moret_bailly and lenstra_cm: settled as uncertified; untouched by this change.

## Source issues

- **Error** in cossart_jannsen_saito at Corollary 0.4, printed page 5: the source says every reduced closed subscheme of dimension at most two of a regular excellent scheme has such a modification with divisorial preimage; it should be restricted to nowhere dense subschemes (for `X = Z = Spec k` the preimage has codimension zero); affects a stated result.

## For the human reviewers

- none
