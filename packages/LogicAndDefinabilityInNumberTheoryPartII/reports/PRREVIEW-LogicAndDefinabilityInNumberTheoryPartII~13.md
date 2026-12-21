# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** Accepted: the supplier-list repair preserves the mathematical statements, and the added contract agrees with its suppliers. No blocking finding remains; one inherited small correction and one format note remain. Dependency checks, section checks and Lean builds pass. Nothing additional requires a human decision.

## C01 — Three inherited supplier requests remain, although the surface-fibration theorem is already supplied

The requests in `TauCetiRoadmap/LogicAndDefinabilityInNumberTheoryPartII/README.md`, lines 1514, 1528 and 1530, still send implementers to gaps. LefschetzPencilsAndVanishingCycles §3.10, lines 2574–2579 of its README, supplies every clause of the last request, with `B = ℙ¹_k`. Cite it in §5.4, line 1021, the Layer 5 dependencies, line 1100, the ownership paragraph, line 1458, and the contract at line 1530.

The other requests are Kerz–Saito's Bertini theorem over the base and embedded resolution in arbitrary regular excellent ambient schemes for closed subschemes of dimension at most two. LefschetzPencilsAndVanishingCycles §3.5 supplies pencils after a finite extension; AdicCoefficientsAndComparisonsPartII §0.12 consumes embedded resolution in its threefold argument without stating the requested general result. State these as additions at the ends of the respective supplier layers, or here if special to this roadmap, and replace the requests by citations. All three requests predate this pull request and remain nonblocking.

## N01 — The Merkurjev–Suslin reference remains uncited

In `TauCetiRoadmap/LogicAndDefinabilityInNumberTheoryPartII/README.md`, line 1633, the `merkurjev_suslin` entry remains without a citation in the text. Retaining its attribution alongside the supplier citation in §1.6(b) would connect it to its use.

## Previous findings

- No R-series finding was present at `1580e81`.
- C01 — repaired: §1.6 and Layer 1 now cite KTheoryFiniteLocalFields §3.0; the ownership list and contract headings name both new suppliers; the new contract specifies SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5 and 3.4.
- C02 — not repaired: the requests at lines 1514, 1528 and 1530 remain; LefschetzPencilsAndVanishingCycles §3.10 still supplies the last. Carried as C01 above.
- N01 — not repaired: the reference at line 1633 remains uncited. Carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| New contract, cyclic-algebra class and splitting criterion | `ℝ`, `m = 2`, `a = b = −1`; `a = 1` | First: cup class `[ℍ] ≠ 0`, algebra nonsplit, norms `ℝ_{>0}`. Second: cup `0`, algebra `M₂(ℝ)`, extension `ℝ/ℝ`, norm identity. | Both directions agree, including trivial extension | none |
| New contract, norm from the root field for composite `m` | `𝔽₅`, `m = 4`, `a = 4`, `b = 2`; `α² = 2` | `α⁴ = 4`, root-field degree `2`; `N(α) = 3`, `N(α³) = 2`; `Br(𝔽₅) = 0`, symbol `0`. | Does not require root-field degree `m` | none |
| New contract, reduced norms and triple symbols | `A = ℍ/ℝ`, `c = −2, 1`; `A = M₃(𝔽₇)`, `c = 3` | `Nrd(ℍ×) = ℝ_{>0}`: `−2` excluded, triple symbol nonzero; `1` included, symbol zero. Split case: `det diag(3,1,1) = 3`, cup zero. | Division and split cases agree | none |
| Norm-residue input cited by the repaired dependency list | `F = 𝔽₇`, `m = 3`, degrees `0,1` | Degree zero: `ℤ/3 → ℤ/3`, `1 ↦ 1`. Degree one: `C₆/3C₆ = C₃ = H¹(F,μ₃)`. | Supplier covers invertible prime coefficients | none |

Untouched adversarial rows stand as in the previous review of `1580e81`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6; Layer 1 | KTheoryFiniteLocalFields §3.0 | yes | yes | Milnor symbols, residues and norms; obsolete §3.0a reference removed |
| 1.6; new contract; Layer 1 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 | yes | yes | Root-of-unity contraction, cyclic algebra class, field/étale-algebra norm criterion |
| 1.6; new contract; Layer 1 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.4 | yes | yes | Every central simple algebra of prime degree invertible in the field |
| 1.6; Layer 1 | ClassFieldTheory Layer 10 | yes | yes | Number-field Brauer sequence, including archimedean places |
| 1.6; Layer 1 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | Global-function-field Brauer sequence |
| Layer 1; supplier contract | NormResidueIsomorphism §7.3 | yes | yes | Every field, invertible modulus, all degrees; residue compatibility |
| Layer 1 | QuadraticFormInvariantsPartII §§3.1, 3.8, 3.9, 6.3 | yes | yes | Coefficients, naturality, invariant-zero criterion, Jannsen principle |
| Layer 1 | LocalFieldsRamificationPartII §§1.1, 1.3 | yes | yes | Prolongations and henselization of valued fields |
| Layer 1 | AdicCoefficientsAndComparisonsPartII §§PA.0.11, PA.6.8 | yes, §§0.11, 6.8 | yes | Surface resolution and prime-to-ℓ alterations |
| Layer 1 | AdicCoefficientsAndComparisonsPartII §PA.0.12 | yes, §0.12 | partly | Threefold resolution supplied; inherited general embedded-resolution request is C01 |
| Layer 1; supplier heading | DeligneWeightsAndPurity §§7.12, 7.15 | yes | yes | Weight bounds and smooth proper purity |
| Layer 1 | LefschetzPencilsAndVanishingCycles §0.10 | yes | yes | Absolute purity with invertible coefficients |
| Layer 1 | LefschetzPencilsAndVanishingCycles §3.5 | yes | partly | Pencils after finite extension; inherited Bertini-over-base request is C01 |
| Layer 1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | yes | Katz–Messing for smooth projective varieties |
| Layer 1 | PurityForFlatCohomology §8.4 | yes | yes | Coniveau spectral sequence on finite-dimensional Noetherian schemes |
| Layer 1 | SchemeAndStackFoundations §§2.15, 4.13 | yes | yes | Étale comparisons, regularity and Bertini |
| Layer 1 | CrystallineCohomology §§CR.4.7–CR.4.8 | yes | yes | Crystalline comparison, slopes and logarithmic Hodge–Witt coefficients |
| Layer 1 | EtaleCohomologyFoundations §F.5 | yes | yes | Exceptional inverse image, including excellent-trait duality |

- Sources reopened: pop_eei2 §2C(1)–(3), pp. 2097–2098, and kerz_saito Lemma 7.3, pp. 34–35; the changed lists preserve the inputs used there.
- Pinned library declaration opened: `TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass`, `TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/SymbolAlgebra.lean:76`; its nonzero-symbol and primitive-root hypotheses match the supplier.
- Supplier checks: the table resolves the changed section and dependency paragraph; LefschetzPencilsAndVanishingCycles §3.10 was reopened for C01.
- Automatic checks: all worker checks passed, with no false positives set aside. Independent output: `depcheck: 55 roadmaps, 207 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration and targeted module build both passed with nine `declaration uses sorry` warnings only; all 11 declarations are unchanged, so signature and padding probes were not repeated.
- All ten fingerprint classifications for this folder are editorial: comparison with main changes supplier locations, not hypotheses or conclusions; all nine layers and their numbered targets remain.
- The 13-line incremental change adds no target or source; `core = true` fits number theory. No PR-owned change lies outside the authorized folders and record. The title and description match this folder's revision; the seeded targets' mathematical statements are unchanged.

Overlap check: reread the scopes of QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII and LogicAndDefinabilityInNumberTheory; the changed inputs are owned by NormResidueIsomorphism §7.3 and SeveriBrauerVarietiesAndMerkurjevSuslin §§1.5, 3.4. QuadraticFormInvariantsPartII §6.3 also cites the former at this head. No new construction is claimed here.

Source independence: changed passages only. Four substantive passages (the needs line, dependency list, ownership list and new contract) compared with two sources, kerz_saito and pop_eei2, and the cited supplier statements; no copied expression or reused source material found. Largest locator share remains dittmann_pop, as at `1580e81`; no layer was added, removed or reordered, so arrangement was not rechecked.

Research link: Layers 7–8 are Dittmann–Pop's single-sentence characterization of finitely generated fields (2023, Theorem 1.2), the strong form of Pop's elementary-equivalence problem (2002, 2017). The changed Layer 1 inputs are the norm residue theorem inside Kerz–Saito's Hasse principle (2012, Lemma 7.3) and Merkurjev–Suslin's reduced norm criterion as Pop uses it (2017, §2C(2)). Rests on the README and on kerz_saito and pop_eei2.

Scope: mainstream mathematics — the change re-cites two inputs and adds no section, target or source, so it passes as a correction. Headline sources: Dittmann–Pop, Annals of Mathematics 198 (2023), verified on the journal's page; Pop, Algebra & Number Theory 11 (2017), verified from the msp.org copy.

## Not verifiable

- merkurjev_suslin, Theorem 12.2: settled as uncertified; the supplier statement and Pop 2017 §2C(2) were checked.
- kato_hasse, moret_bailly and lenstra_cm: settled as uncertified; untouched by this incremental change.

## Source issues

- none

## For the human reviewers

- none

