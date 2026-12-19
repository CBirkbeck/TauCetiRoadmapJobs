# Review of ClassicalSerreModularity (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7bd4391`. Checked: the corrected choice of the auxiliary cyclic field `E′` in the abelian-tower construction of `I.1/residually-reducible-ordinary-lifting`, against Skinner–Wiles §4.6, p. 76 and Grunwald–Wang; the new supplier citation ArithmeticGaloisDuality §R02.4.6; the split of Layer I's Dependencies paragraph; the target's locators; the dependency and section checks; and the elaboration. The correction is right: no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert, and the corrected field exists by the cited section. There are no findings, one small correction (the departure from the source is not recorded, and the route over `ℚ` still points to the source's prescription) and one format note. Nothing is left for a human to decide.

## C01 — The corrected construction departs from [SW99] without saying so, and the route over ℚ still sends the reader to the source's prescription

A reader who checks the construction against the source finds inertness on p. 76 and no note on why the README asks for less. The route of the same target (line 333) still says to choose `F′/ℚ` "in which the primes of `Σ` behave as the proof of [SW99] Theorem A prescribes". That is the prescription the change removes because it can be impossible.

In [SW99] §4.6, p. 76, `E′` is real cyclic of sufficiently divisible degree, with `p` split and every prime `q ≠ p` below `Σ` inert. When `2` lies below `Σ` and `8 | [E′:ℚ]`, no such field exists. Being unramified at `2`, `E′` lies in `ℚ(ζ_N)` with `N` odd. A prime `ℓ | N` carrying a character of 2-power order `2^k ≥ 8` has `ℓ ≡ 1 (mod 8)`, so `2` is a square modulo `ℓ`. Hence the Frobenius at `2` lies in `2ℤ/2^k` on the 2-part and never generates it. Equivalently, in ArithmeticGaloisDuality §R02.4.6 the unramified order-8 character at `2` has obstruction `χ₂(16) = −1`.

The README's section "Corrections to the sources" (line 644) says that every target uses the corrected statement, and it records the analogous Grunwald–Wang correction to [KW-II], but not this one. The smallest repair has two parts. First, add a bullet there, for example: "[SW99], proof of Theorem A, §4.6, p. 76: the auxiliary field `E′` is taken with every prime `q ≠ p` below `Σ` inert; when `2` lies below `Σ` and `8 | [E′:ℚ]` no cyclic extension of `ℚ` has `2` inert (ArithmeticGaloisDuality §R02.4.6), so `I.1/residually-reducible-ordinary-lifting` asks for unramifiedness with sufficiently divisible residue degree." Second, in line 333 replace "as the proof of [SW99] Theorem A prescribes" with "as the abelian-tower construction below prescribes".

## N01 — The new need cites the whole of ArithmeticGaloisDuality §R02.4.6, which holds several units; naming the one used would help

§R02.4.6 holds the all-place Sha duality, Grunwald–Wang with its exact dyadic obstruction, character roots and further units. The construction uses only the Grunwald–Wang unit, including its order-`2n` alternative. The supplier cites that unit by its title ("§R02.4.6 *Grunwald–Wang with its exact dyadic obstruction*"); the same form here would take an implementer straight to it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Old choice of `E′` (removed): real cyclic, `p` split, every `q ≠ p` below `Σ` inert | `F = ℚ`, `2` below `Σ`, `[E′:ℚ] = 8` | conductor odd; order-8 characters sit at `ℓ ≡ 1 (8)`, where `2` is a square; Frobenius at `2` lies in `2ℤ/8` | impossible | correctly removed |
| New choice: unramified at `q ≠ p` below `Σ`, residue degree sufficiently divisible | same, `n = 8`, `S = {2, p, ∞}` | §R02.4.6: `s = 2`, `S_ℚ = {2}`, `a = 16`, `χ₂(16) = ζ₈⁴ = −1`; order-16 character, trivial at `p`, `∞`; residue degree 8 at `2` | exists | none |
| New choice, no dyadic place below `Σ` | `S` without `2` | §R02.4.6 Check: `S ⊉ S_ℚ`, no obstruction; character of order `n` with full unramified local degree | exists | none |
| Permissibility of `E/F` ([SW99] §2.1, p. 10) | `q` unramified in `E′`; `p` split in `E′` | `I_w = I_v`, so `ρ_c|I_w ≠ 1` is kept; `D_w = D_v` for `w | p`, so `χ|D_w ≠ 1` | holds | none |
| `χ|D_w = 1` where `ρ_c` ramifies and `χ` does not | `F = ℚ`, `χ(Frob_q)` of order 4; `f′ = 8` against `f′ = 2` | `χ(Frob_q)⁸ = 1`; `χ(Frob_q)² = −1 ≠ 1`; general `F`: `f(w|v) = f′/gcd(f′, f_v)` | divisibility needed and sufficient | none |
| (a)(ii), and "hence so is `F`" in (b) | `F = ℚ`; `F ⊂ F(χ)` | `[E′:ℚ]` even gives `[L:ℚ]` even; a subfield of abelian `F(χ)/ℚ` is abelian Galois | holds | none |
| Waldschmidt's bound `δ_L ≤ (d_L+1)/2` (same line) | `L = ℚ`; `L` real quadratic | `δ_ℚ = 1 = (1+1)/2`; `d = 2`: `δ ≤ 3/2`, so `δ ≤ 1 = d/2`; defect `≤ (d−1)/2` gives the bound | holds | none |
| Route over `ℚ`, line 333 (affected) | `2` below `Σ`, `8 | [F′:ℚ]` | "as [SW99] prescribes" means `2` inert: impossible by row 1 | misleading pointer | C01 |
| Locators of `I.1/residually-reducible-ordinary-lifting` (sample) | [SW99] pp. 6, 74, 75–78, 76, 78; §2.1 p. 13; [Wal] Thm 1.1 | each read at its printed page: Introduction Theorem, Theorem A, proof, `E′`, (4.12)–(4.21), `δ_F`; Wal p. 1620 | correct | none |
| Layer I Dependencies split (lines 484–486) | the moved sentence | names no section; no need lost or added; section check 0 findings | holds | none |
| Headline theorems of `Suggested.lean` (unchanged) | elaboration at the pins | two `sorry` warnings (lines 81, 120), no other message | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `I.1/residually-reducible-ordinary-lifting` | ArithmeticGaloisDuality §R02.4.6 | main, "Grunwald–Wang with its exact dyadic obstruction" | yes: global character with prescribed local restrictions, order `n` or `2n` | added by the change |
| `I.1/residually-reducible-ordinary-lifting` | `GL2AutomorphicRepresentationsAndTransfer:R17.4` | main, Layer R17.4 "Cyclic, solvable and cubic base change" | yes: soluble base change and descent | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | main, newform realisation; nearly ordinary Hilbert data, construction, compatibility | yes | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3 | main; §2.7a gives rank `r₂+1+δ`, §4.1 the logarithmic regulator, §6.3 Deligne–Ribet | yes: `δ_L`, Leopoldt defect, (4.17) | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | ClassFieldTheory Layer 13 | main, "norm theorems and class fields" (on Layers 11–12) | yes: `S_n`, `L_n` of (4.16) | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.9 and R18.3.22 | main, Layer R18.3 part 1: definite class sets, algebraic forms, neat level, pairing, Hecke normalisation, Ihara; definite Jacquet–Langlands realisation | yes: integral forms on `D^× ∖ D_f^× / U` and their transfer | unchanged, same section I.1 |
| `I.1/nearly-ordinary-hecke-algebras` | AutomorphicGaloisRepresentations §§4.10–4.12 | main, nearly ordinary Hilbert data, construction, compatibility | yes: nearly ordinary attachments at arithmetic points | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | IntegralHeckeAndGaloisDeterminants §0.5 | main, "Characteristic coefficients and trace comparisons" | yes: trace of a determinant is a pseudocharacter; `d = 2`, `2` invertible | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | `GL2AutomorphicRepresentationsAndTransfer:R17.3` | main, Layer R17.3 "Global Jacquet–Langlands", §§R17.3.1–R17.3.13 | yes: quaternionic level forms, Hecke operators, transfer | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | ClassFieldTheory Layer 13 | main, "norm theorems and class fields" | yes: ray-class quotient in the weight algebra | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | LocalGaloisDeformationRings §§F.2.11 and 6.2 | main, "Continuous pseudodeformation rings"; "Nearly ordinary rings of a `p`-distinguished split residual representation" | yes: `R^{ps}` representability; local nearly ordinary rings at `χ ⊕ 1` (source SW99 §2.1) | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | GlobalGaloisDeformations R04.3–R04.4 | main, Layers R04.3 "Local conditions and global presentations", R04.4 "Restriction, twists and changes of problem" | yes: global presentation of `R_𝒟`, change of field | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ArithmeticGaloisDuality §§R02.4.4 and R02.5 | main, §R02.4.4 finiteness and Euler characteristic; Layer R02.5 Selmer duality, Greenberg–Wiles | yes: Selmer and dual Selmer counts of the presentation bound | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | DeformationAndDerivedPatchingAlgebra §§3.1–3.2, 4.3 and 5.2–5.6 | main, depth and regular local comparisons; points through smooth maps; patching data, cutoffs, limit presentation, balanced patching, patching a ring and module | yes: patching at nice primes | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | IntegralHeckeAndGaloisDeterminants §0.5 | main, as above | yes: determinants and pseudocharacters for `d = 2` | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | Chebotarev Layer 10 | Completed, "Dirichlet-density Chebotarev" | yes: auxiliary and nice primes of prescribed Frobenius | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ClassFieldTheory Layer 13 | main, as above | yes: class fields for the datum | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | LocalGaloisDeformationRings §§6.2–6.3 | main, §6.2 as above; §6.3 ordinary deformations with fixed inertial characters on a full flag | yes: nearly ordinary local condition, distinguished case | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | GlobalGaloisDeformations R04.3 | main, Layer R04.3 | yes: presentation of `R_𝒟` | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | ArithmeticGaloisDuality R02.5 | main, Layer R02.5 Selmer duality and dimension formulas | yes: Greenberg–Wiles count | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | SerreWeightAndLevelOptimisation §§3.1–3.6 and 4.7–4.8 | main, residual local forms, weight `p+1`, weight one, companions; weight two at level `Nℓ`, finite-flat weight-two optimisation | yes: ordinary residual shape and weight-two seed | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | `GL2AutomorphicRepresentationsAndTransfer:R17.4` | main, Layer R17.4 "Cyclic, solvable and cubic base change" | yes: soluble base change and descent | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | main, newform realisation; nearly ordinary Hilbert data | yes | unchanged |
| `I.1/ordinary-exact-level` | SmallRamificationAndAbelianVarietyBaseCases §5.0e | main, "Ordinary modularity and exact level" | yes: the five level-one instances | unchanged |
| `I.1/ordinary-exact-level` | AlgebraicModularFormsAndSerreWeights §6.2 | main, "Classical eigenforms of weight at least two" | yes: the attachment whose conductor is compared | unchanged |
| `I.1/ordinary-exact-level` | `GL2AutomorphicRepresentationsAndTransfer:R17.6` | main, Layer R17.6; §R17.6.4 "The conductor bound needed for exact residual level" | yes: local–global conductor comparison | unchanged |
| `I.1/ordinary-exact-level` | LocalGaloisDeformationRings §0.3 | main, "Ordinary period comparisons and rank-two endpoints" | yes: ordinary shape determines `D_pst`, crystalline or semistable | unchanged |
| `I.1/ordinary-exact-level` | PadicHodgeTheory §6.4 | main, "Rank two, residual lifting and the Barsotti–Tate branch" | yes: rank-two ordinary crystalline and semistable cases | unchanged |
| Layer I Dependencies | its unchanged list of 20 suppliers | resolved by the section check; AlgebraicModularFormsAndSerreWeights R15.3–R15.6 through its id table | layer summary, not re-read | split only |

- Source locators checked against the text: 9 ([SW99] Introduction Theorem p. 6, §2.1 pp. 10 and 13, Theorem A p. 74, proof pp. 75–78 with `E′` on p. 76, (4.12)–(4.20), (4.21) p. 78; [Wal] Theorem 1.1 p. 1620).
- Library: no Grunwald–Wang in the pinned Mathlib or Tau Ceti (searched by name); no Lean declaration changed.
- Merge base against head: 4 layers each; no layer, item, heading or id removed, retitled or renumbered.
- Dependency check: `depcheck: 50 roadmaps, 192 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: two `sorry` warnings only; file unchanged, so no padding probe or binder check was needed for the change.
- Open pull request "Divide the remaining large layers into sections" changes this folder (R27.1 and R33.1 subsection headings). It does not conflict here and touches other targets, so neither need be rebased on the other.
- `metadata.toml`: `math.NT`, `core = true`.
- Downstream use: not run (review of a change; the statements the roadmap exists for are unchanged).

Overlap check: read the scope of SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, GL2ModularityLifting and OrdinaryAutomorphicFormsAndModularityLifting, and searched ModularityAndLanglandsExtensionsPartII and AutomorphicGaloisRepresentations for the objects the change touches. The abelian-tower construction is owned here and consumed by OrdinaryAutomorphicFormsAndModularityLifting §5.3; Grunwald–Wang is owned by ArithmeticGaloisDuality §R02.4.6 and cited. Nothing else is shared.

Source independence: 2 changed passages compared with 1 source (the choice of `E′` against [SW99] §4.6, p. 76; the moved Dependencies sentence cites none). No wording is shared beyond the forced phrase "of sufficiently divisible degree", already in the unchanged half of the sentence. Largest share [KW-II], 20 of 121 bracketed locators. Contents not compared, since the diff adds, removes or reorders no layer. Changed passages only.

Research link: Layer I states the Skinner–Wiles ordinary lifting theorems (Publ. Math. IHÉS 1999), with the abelian-tower construction their proof uses, and Khare–Wintenberger's lifting and finiteness inputs, which with SerreModularityByCompatibleSystems give Khare–Wintenberger's proof of Serre's conjecture (Invent. Math. 2009); rests on the README summary and [SW99] §1.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam with its printed pages; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Not verifiable

- The venues of [KW-I] and [KW-II] were taken from the README, not opened; the changed passages do not cite them.

Automatic checks set aside as false positives: the citation scan's report that AlgebraicModularFormsAndSerreWeights has no R15.3. That roadmap's scope section maps R15.1–R15.5 to its Layers 1–5 and R15.6 to Layer 7, so the id resolves.

## Source issues

- **Error** in SW99 at proof of Theorem A, §4.6, p. 76: the source says one may take `E′` real cyclic over `ℚ` of sufficiently divisible degree with `p` split completely and every prime `q ≠ p` below `Σ` inert; it should be unramified at those `q` with sufficiently divisible residue degree, since no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert (Grunwald–Wang); affects the proof.

## For the human reviewers

- none
