# Review of GlobalGaloisDeformationsPartII (pull request #7284 at 79dc593)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `7bd4391`. Accepted. The eight changed lines replace the citation of the whole layer AutomorphicLFunctionsAndLocalFactors §AL.3 by its section §AL.3.10.13, "Leveled shtukas and ramified rank induction", in the needs of §§9.1, 9.2, 9.4 and 9.5, in Layer 9's Dependencies, in the scope bullet and in the supplier contract. That section exists under this title on `main` and at this head and states both directions of the function-field GLₙ correspondence with finite-order central character and determinant, which is exactly what Layer 9 uses. There are no findings, one small correction and two format notes, all three on untouched text for a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: Exact supplier contracts (`TauCetiRoadmap/GlobalGaloisDeformationsPartII/README.md`, lines 1437–1617) keep 26 "What … must provide" contracts

These were on `main` before this pull request. The change introduces none; it only sharpens the section number inside one of them (the function-field Langlands lattice witness contract, line 1607, now "At §AL.3.10.13"). Each is a prerequisite that no supplier section states yet: for that one, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 constructs the correspondence over `Q̄_ℓ` and says nothing of a finite coefficient field, a chosen stable lattice or its residual representation, which §9.1 needs. They are listed once, for a pull request of their own, and do not block. The repair, contract by contract, is to state it in the named supplier as a new section at the end of the layer the contract names and cite that section, or, where the statement is special to this roadmap (the lattice witness of §9.1 is a candidate), to state it here.

## N01 — Untouched text: Scope and ownership, second bullet (README line 1396), "results below" points upward

"The Sha and relative-annihilation results below" refers to §§2.2–2.3 and §5.4, which stand before this section; "above" would be right.

## N02 — Untouched text: References (README lines 1637–1654) have no entry for Skinner–Wiles

Lines 1402, 1587 and 1595 cite "Skinner–Wiles (1999)", its introduction's theorem and its Theorem B, but the reference list has no entry for the paper (Publ. Math. IHÉS 89 (1999), 5–126). One line would serve all three.

## Verified sound

Earlier review of this folder: it read another revision of the folder (a different pull request), and it accepted with no finding. Its C01 concerned that pull request's description and does not apply here. Its C02 (inherited contracts), N02 ("results below") and N01 (no Skinner–Wiles entry) lie in text this change does not affect and are not repaired; they are C01, N01 and N02 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Lines 1256–1317, 1403, 1605: §AL.3.10.13 gives both directions for finite-order central character | AutomorphicLFunctionsAndLocalFactors README line 2093 at head and on main; rank 1, D arbitrary; D=0 | π ↦ irreducible local system off supp(D), finite-order determinant, weight 0; reverse via VI.11/B.13; rank 1 = modulus reciprocity; D=0 everywhere lisse | section states what Layer 9 uses; title quoted at 1403 and 1605 equals the heading | none |
| §9.1 definition (FKP22 §8, pp.37–38, line 1711–1727) | split vs unipotent reduction, p=3; determinant values | rank(g−I)=0 vs 1, trace 2 both; 𝔽₉× has order 8; (1+3)ⁿ≠1 for n≥1 | lattice reduction, not semisimplification, as the source defines; finite-order determinant matches the source's central-character hypothesis | none |
| §9.2 (FKP22 Theorem 8.1 and proof, p.38, line 1728–1740) | p=3 with n=2 and n=3 | d(xⁿ) at 1: 2 (unit) vs 3≡0; the source uses p∤n for the n-th root in 1+ϖO | hypotheses C1–C4 = Assumptions 3.1, 4.1, first part of 5.1; statement supported | none |
| §9.3 boundary (FKP22 Remark 8.2, p.38; FKP19 Corollary A.7, pp.63–64, line 2823–2825) | q≡−1 mod p, constant quadratic induction | κ̄ = ±1 by parity of constant degree, quadratic; occurs in ad of Ind; A.7 requires irreducibility over F̃(ζ_p) and [F̃(ζ_p):F̃]>a_G | hypotheses as in A.7; the failed uniform implication is correctly excluded | none |
| §9.4 (FKP22 Corollary 8.3, pp.38–39, line 1753–1787) | n₁=1, n₂=3; split case with both orientations failing | d=1, exponents 3, −1; on scalar c: c³·(c³)⁻¹=1; both failures give r₁≅r₁κ̄⁻², so κ̄^{2n₁}=1 | ψ∈{1,κ̄⁻¹} and the character χ as in the source | none |
| §9.5 (FKP22 Corollary 8.4, pp.39–40; Lemma A.9, p.46, line 2093) | κ̄, ψ independent of order 10; characters κ̄ψ², κ̄ψ, 1 | ker κ̄+ker(κ̄ψ) = whole group: degree 1; ker κ̄+ker(κ̄ψ²) has index 2: degree 2; residual degrees 10, 10, 5; compositum contains κ̄: joint degree 1 | Check true; joint condition implies the source's pairwise one, so the source supports the statement | none |
| Line 1607: lattice witness contract at §AL.3.10.13 | what the section states about coefficients | `Q̄_ℓ` local systems only; no finite E, lattice or residual embedding | contract still unstated in the supplier; inherited, only its locator changed | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes: line 2093 at head and on main | yes: both directions, finite-order central character and determinant | lattice retention is the inherited contract of C01 |
| §9.1 | ArithmeticGaloisRepresentations §§1.1–1.2, 1.6–1.11 | yes: lines 201, 302, 548, 807 | yes: continuous representations, lattices, integral models, uniqueness of lattices | unchanged clause |
| §9.2 | LocalGaloisDeformationRings §2.30 | yes: line 2281, "Local lifts at places of global function fields" | yes | unchanged clause |
| §9.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes | as above |
| §9.2 | ArithmeticGaloisDuality §R02.4.3 | yes: line 3060, Poitou–Tate duality | yes | function-field numerics is an inherited contract |
| §9.2 | FunctionFieldArithmetic §5.8 | yes: line 2154, quantitative Chebotarev in each degree | yes | unchanged clause |
| §9.4 | ArithmeticGaloisRepresentations §§7.2–7.7 | yes: lines 4520–5073 | yes: adjoint, finite-group cohomology | splitting statement is an inherited contract |
| §9.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes | as above |
| §9.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes | as above |
| Scope and ownership, line 1403 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes: "owns both directions" is what the section constructs | title quoted correctly |
| Scope and ownership, line 1403 | ModularityAndLanglandsExtensions §§2.28, 2.48, 4.2 | yes: lines 927, 1172, 2049 at this head | yes: residual potential automorphy, compatible system, ordinary lifting with several constituents | unchanged clause |
| Scope and ownership, line 1403 | AutomorphicSpectralTheory §7.1 | yes: line 3681 | yes: solvable GLₙ base change and descent | unchanged clause |
| Scope and ownership, line 1403 | PotentialAutomorphyInfrastructurePartII §§7.3, 7.4, 7.14 | yes: lines 1147, 1161, 1308 | yes: primitivity comparisons | unchanged clause |

- Source locators checked against the text: 7 (FKP22 §8 pp.37–38, Theorem 8.1 p.38, Remark 8.2 p.38, Corollary 8.3 pp.38–39, Corollary 8.4 pp.39–40, Lemma A.9 p.46; FKP19 Corollary A.7 p.63), all printed page numbers read from the pages. Of the seeded sample, §9.1 and §9.3 fall in changed or affected text and are in the table; the other thirteen sections cite neither §AL.3 nor anything the change alters and were not read again. The README flags no locator as unverified.
- The README as a record: 11 layers at the merge base, none removed, retitled or added; no heading and no Lean declaration changed.
- Cross-roadmap citations resolved: the 13 rows above, at this head and on main (2c403a8); every supplier named is on main. No coarse "§AL.3" citation remains in the README (8 occurrences, all now §AL.3.10.13).
- Dependency check: `depcheck: 52 roadmaps, 193 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalGaloisDeformationsPartII/Suggested.lean` succeeds; the only messages are `declaration uses sorry` at 128:8 and 147:8. The file is unchanged since the merge base, so no probe was repeated.
- Automatic checks: all passed. The files changed outside the folder are the other roadmap folders of this pull request, each with a review of its own; nothing else is changed. The head merges cleanly with main. `metadata.toml` has `core = true`.
- The pull request's text: the title and the first bullet ("Replace whole-layer and multi-layer citations … with the specific results each roadmap uses") describe this folder's change; no section, declaration or supplier is added or dropped here.

Overlap check: read PotentialAutomorphyInfrastructurePartII, GL2ModularityLifting and PotentialModularityAndCompatibleSystems on main; the object the change touches, the function-field GLₙ correspondence, is owned by AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 and only consumed here; nothing shared. No other open pull request changes this folder.

Source independence: changed passages only: 8 changed lines compared with 1 source (FKP22 §8, pp.37–40) and with the supplier heading they quote; they add a section number and nothing else, none shared. The change adds no locator, so the largest share is as the earlier review counted it, FKP22, 95 of 181; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the lifting and automorphy theorems of Fakhruddin–Khare–Patrikis (2022), built on their relative deformation theory (2021); Layer 9, which the change touches, is their §8, combining the lifting theorem with L. Lafforgue's correspondence for GLₙ over function fields. Rests on FKP22 as read and the README's references.

Scope: mainstream mathematics — the change adds no section, target or source, only a sharper supplier citation; the headline targets are FKP22 (Invent. Math. 228, 2022, per the README's reference; arXiv v5 read) and FKP19 (Duke Math. J. 170, 2021, per the README's reference; arXiv v5 read).

## Not verifiable

- The journal venues of FKP22 and FKP19 were taken from the README's reference entries; the arXiv texts that were read do not state them.
- Gur99, NSW08 and BC14 are cited by locator without the text; the change does not touch them.
- Lafforgue's text behind §AL.3.10.13 was not opened: the check was that the supplier section states what is used, not that its own locators hold (that folder has a review of its own).

## Source issues

- none

## For the human reviewers

- none
