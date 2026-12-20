# Review of ClassicalSerreModularity (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `7bd4391`. Checked: the corrected choice of the auxiliary cyclic field `E′` in the abelian-tower construction of `I.1/residually-reducible-ordinary-lifting`, against Skinner–Wiles §4.6, p. 76 and the Grunwald–Wang statement of ArithmeticGaloisDuality §R02.4.6; the new citation of that section and the other citations of the changed `*Needs:*` line; the split of Layer I's Dependencies paragraph; the dependency and section checks; and the elaboration. The correction is right: no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert, and the field now asked for exists by the cited section. The head is the one the previous review read; that review had no findings, and its small correction and format note are not yet taken up and are repeated here. No findings, one small correction and one format note, none blocking; nothing is left for a human to decide.

## C01 — The corrected construction departs from [SW99] without saying so, and the route over ℚ still sends the reader to the source's prescription

A reader who checks the construction against the source finds inertness on p. 76 and no note on why the README asks for less. The route of the same target (line 333) still says to choose `F′/ℚ` "in which the primes of `Σ` behave as the proof of [SW99] Theorem A prescribes", which is the prescription the change removes because it can be impossible.

In [SW99] §4.6, p. 76, `E′` is real cyclic of sufficiently divisible degree, with `p` split and every prime `q ≠ p` below `Σ` inert. If `2` lies below `Σ` and `8 | n = [E′:ℚ]`, inertness makes the local character at `2` unramified of order `n`; in ArithmeticGaloisDuality §R02.4.6 (`s = 2`, `S_ℚ = {2}`, `a = 2^{n/2}`) its obstruction is `χ₂(2)^{n/2} = −1`, since `χ₂(2)` has order `n`, so no such field exists. The README's section "Corrections to the sources" (line 644) says every target uses the corrected statement and records the analogous correction to [KW-II], but not this one. The smallest repair has two parts. Add a bullet there, for example: "[SW99], proof of Theorem A, §4.6, p. 76: the auxiliary field `E′` is taken with every prime `q ≠ p` below `Σ` inert; when `2` lies below `Σ` and `8 | [E′:ℚ]` no cyclic extension of `ℚ` has `2` inert (ArithmeticGaloisDuality §R02.4.6), so `I.1/residually-reducible-ordinary-lifting` asks for unramifiedness with sufficiently divisible residue degree." And in line 333 replace "as the proof of [SW99] Theorem A prescribes" with "as the abelian-tower construction below prescribes".

## N01 — The new need cites the whole of ArithmeticGaloisDuality §R02.4.6, which holds several units; naming the one used would help

§R02.4.6 holds the all-place Sha duality, Grunwald–Wang with its exact dyadic obstruction, character roots and more; the construction uses only the Grunwald–Wang unit, including its order-`2n` alternative. The supplier itself cites that unit by title ("§R02.4.6 *Grunwald–Wang with its exact dyadic obstruction*"); the same form here would take an implementer straight to it.

## Verified sound

Previous review: no findings to repair. Its C01 (line 333 "as the proof of [SW99] Theorem A prescribes"; no bullet under "Corrections to the sources") and N01 are not repaired, the head being unchanged; both are in text the change wrote or affects and are repeated above.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Old choice of `E′` (removed): real cyclic, `p` split, every `q ≠ p` below `Σ` inert | `F = ℚ`, `2` below `Σ`, `n = 8` | local character at `2` unramified of order 8; `a = 16`; `χ₂(16) = ζ₈⁴ = −1`; supplier Check: no such degree-8 field | impossible | correctly removed |
| New choice: unramified at `q`, residue degree sufficiently divisible | same, `S = {2, p, ∞}`, order 8 at `2`, trivial at `p`, `∞` | obstruction `−1`, so a character of order 16 with these restrictions; real, `p` split, residue degree 8 at `2` | exists | none |
| New choice, `2` not below `Σ` | `S ∌ 2` | `S ⊉ S_ℚ = {2}`: not the special case; character of order `n` | exists | none |
| Permissibility of `E/F` and `p`-condition | `q` unramified in `E′`; `p` split in `E′` | `I_w = I_v`, so ramification of `ρ_c` kept; `D_w = D_v` at `w | p`, so `χ|D_w ≠ 1` kept | holds | none |
| `χ|D_w = 1` where `ρ_c` ramifies and `χ` does not | `χ(Frob_q)` of order 4; residue degree 8 against 2 | `χ(Frob_q)⁸ = 1`; `χ(Frob_q)² = −1` | divisibility needed and sufficient | none |
| (a)(ii) and "hence so is `F`" in (b) | `F = ℚ`; `F ⊂ F(χ)` | `[E′:ℚ]` even gives `[L:ℚ]` even; subfield of an abelian field is abelian | holds | none |
| Waldschmidt's bound `δ_L ≤ (d_L+1)/2` (same line) | `d = 1`, `d = 2` | `δ_ℚ = 1 = (1+1)/2`; `d = 2`: `δ ≤ 3/2`, so `δ ≤ 1 = d/2` | holds | none |
| Route over `ℚ`, line 333 (affected) | `2` below `Σ`, `8 | [F′:ℚ]` | source's prescription is inertness: impossible by row 1 | misleading pointer | C01 |
| Locator of the construction (sample target "Residually reducible ordinary lifting over ℚ") | [SW99] §4.6, printed p. 76 | `SW99` lines 2519–2530: `E = F·E′`, real cyclic, sufficiently divisible degree, `p` split, `q` inert | correct | none |
| Layer I Dependencies split (lines 484–486) | the moved sentence | names no section; the `*Needs:*` list is word for word the base's | holds | none |
| Headline theorems of `Suggested.lean` (unchanged) | elaboration at the pins | `sorry` warnings at lines 81 and 120 only | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `I.1/residually-reducible-ordinary-lifting` | ArithmeticGaloisDuality §R02.4.6 | main, "Grunwald–Wang with its exact dyadic obstruction" | yes: global character with prescribed local restrictions, of order `n` or `2n` | added by the change |
| `I.1/residually-reducible-ordinary-lifting` | `GL2AutomorphicRepresentationsAndTransfer:R17.4` | main, Layer R17.4 "Cyclic, solvable and cubic base change" | yes: soluble base change and descent | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | main: newform realisation; nearly ordinary data, construction, compatibility | yes | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3 | main: rank `r₂+1+δ`; logarithmic regulator; totally real special values; Deligne–Ribet | yes: `δ_L`, Leopoldt defect, (4.17) | unchanged |
| `I.1/residually-reducible-ordinary-lifting` | ClassFieldTheory Layer 13 | main, "norm theorems and class fields" | yes: `S_n`, `L_n` of (4.16) | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.9 and R18.3.22 | main: definite quaternionic class set through the definite Ihara degeneracy map; definite Jacquet–Langlands realization | headings match the use; text not re-read | unchanged Needs line of §I.1 |
| `I.1/nearly-ordinary-hecke-algebras` | AutomorphicGaloisRepresentations §§4.10–4.12 | main: nearly ordinary data, construction, compatibility | yes | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | IntegralHeckeAndGaloisDeterminants §0.5 | main, "Characteristic coefficients and trace comparisons" | heading matches the use; text not re-read | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | `GL2AutomorphicRepresentationsAndTransfer:R17.3` | main, Layer R17.3 "Global Jacquet–Langlands" | heading matches the use; text not re-read | unchanged |
| `I.1/nearly-ordinary-hecke-algebras` | ClassFieldTheory Layer 13 | main, "norm theorems and class fields" | yes | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | LocalGaloisDeformationRings §§F.2.11 and 6.2 | main: continuous pseudodeformation rings; nearly ordinary rings of a `p`-distinguished split residual representation | headings match the use; text not re-read | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | GlobalGaloisDeformations R04.3–R04.4 | main, Layers R04.3 "Local conditions and global presentations" and R04.4 "Restriction, twists and changes of problem" | headings match the use; text not re-read | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ArithmeticGaloisDuality §§R02.4.4 and R02.5 | main: finiteness, cohomological dimension and the Euler characteristic; Layer R02.5 "Selmer duality and dimension formulas" | headings match the use; text not re-read | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | DeformationAndDerivedPatchingAlgebra §§3.1–3.2, 4.3 and 5.2–5.6 | main: resolutions and depth, regular local comparisons; points through formally smooth maps; patching data through patching a ring and a module | headings match the use; text not re-read | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | IntegralHeckeAndGaloisDeterminants §0.5 | main, "Characteristic coefficients and trace comparisons" | heading matches the use; text not re-read | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | Chebotarev Layer 10 | main (completed roadmap), "Dirichlet-density Chebotarev" | heading matches the use; text not re-read | unchanged |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ClassFieldTheory Layer 13 | main, "norm theorems and class fields" | yes | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | LocalGaloisDeformationRings §§6.2–6.3 | main: nearly ordinary rings; ordinary deformations with fixed inertial characters on a full flag | headings match the use; text not re-read | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | GlobalGaloisDeformations R04.3 | main, Layer R04.3 "Local conditions and global presentations" | heading matches the use; text not re-read | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | ArithmeticGaloisDuality R02.5 | main, Layer R02.5 "Selmer duality and dimension formulas" | heading matches the use; text not re-read | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | SerreWeightAndLevelOptimisation §§3.1–3.6 and 4.7–4.8 | main: residual local forms through the companion criterion; weight two at level `Nℓ`, finite-flat weight-two optimisation | headings match the use; text not re-read | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | `GL2AutomorphicRepresentationsAndTransfer:R17.4` | main, Layer R17.4 "Cyclic, solvable and cubic base change" | yes | unchanged |
| `I.1/residually-irreducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | main: newform realisation; nearly ordinary data, construction, compatibility | yes | unchanged |
| `I.1/ordinary-exact-level` | SmallRamificationAndAbelianVarietyBaseCases §5.0e | main, "Ordinary modularity and exact level" | heading matches the use; text not re-read | unchanged |
| `I.1/ordinary-exact-level` | AlgebraicModularFormsAndSerreWeights §6.2 | main, "Classical eigenforms of weight at least two" | heading matches the use; text not re-read | unchanged |
| `I.1/ordinary-exact-level` | `GL2AutomorphicRepresentationsAndTransfer:R17.6` | main, Layer R17.6 "Characteristic two and residual modularity" | heading found; text not re-read | unchanged |
| `I.1/ordinary-exact-level` | LocalGaloisDeformationRings §0.3 | main, "Ordinary period comparisons and rank-two endpoints" | heading matches the use; text not re-read | unchanged |
| `I.1/ordinary-exact-level` | PadicHodgeTheory §6.4 | main, "Rank two, residual lifting and the Barsotti–Tate branch" | heading matches the use; text not re-read | unchanged |
| Layer I Dependencies | its unchanged supplier list | resolved by the section check (0 findings) | layer summary; list unchanged | sentence split off only |

- Source locators checked against the text: 1 changed passage ([SW99] §4.6, p. 76, the choice of `E′`); the other locators of the target are unchanged.
- Supplier sections opened on main: ArithmeticGaloisDuality §R02.4.6 (statement and its Check over `ℚ`), IntegralIwasawaTheory §§2.7a, 4.1, 6.3, GL2AutomorphicRepresentationsAndTransfer Layer R17.4, AutomorphicGaloisRepresentations §§1.5, 4.10–4.12, ClassFieldTheory Layer 13. None of these folders is changed by this pull request.
- Merge base against head: no layer, item, heading or id removed, retitled or renumbered; no Lean declaration changed.
- Dependency check: `depcheck: 53 roadmaps, 200 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ClassicalSerreModularity/Suggested.lean`: two `sorry` warnings, no other message; file unchanged, so no padding probe or binder check was needed.
- Pull request text: the sentence on this roadmap matches the head; ArithmeticGaloisDuality was already a supplier (Layer I Dependencies), so no supplier is added. Its merge-order block names the two other open pull requests that change this folder.
- `metadata.toml`: `math.NT`, `core = true`.
- Downstream use: not run (review of a change; the statements the roadmap exists for are unchanged).

Overlap check: read SerreModularityByCompatibleSystems, PotentialModularityAndCompatibleSystems, GL2ModularityLifting; nothing shared by the change. The abelian-tower construction is owned here (OrdinaryAutomorphicFormsAndModularityLifting cites ClassicalSerreModularity §I.1); Grunwald–Wang is owned by ArithmeticGaloisDuality §R02.4.6 and cited.

Source independence: 2 changed passages compared with 1 source (the choice of `E′` against [SW99] §4.6, p. 76; the moved Dependencies sentence cites none), none shared beyond the forced phrase "of sufficiently divisible degree" in the unchanged half of the sentence; largest share [KW-II], 20 of 121 locators (count of the previous review, text unchanged); contents not compared, since the diff adds, removes or reorders no layer; changed passages only.

Research link: Layer I states the Skinner–Wiles ordinary lifting theorems (1999), with the abelian-tower construction their proof uses, and Khare–Wintenberger's lifting inputs, which with SerreModularityByCompatibleSystems give Khare–Wintenberger's proof of Serre's conjecture (2009); rests on the README summary and [SW99] §4.6.

Scope: mainstream mathematics — the change is a correction and adds no section, target or source. Skinner–Wiles, Publ. Math. IHÉS 89 (1999), verified on Numdam with its printed pages; Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008), Numdam record; Khare–Wintenberger, Invent. Math. 178 (2009), as the README gives it.

## Not verifiable

- The venues of [KW-I] and [KW-II] were taken from the README, not opened; the changed passages do not cite them.

Automatic checks set aside as false positives: the citation scan's report that AlgebraicModularFormsAndSerreWeights has no R15.3; that roadmap's README maps R15.1–R15.5 to its Layers 1–5 and R15.6 to Layer 7, so the id resolves.

## Source issues

- **Error** in SW99 at proof of Theorem A, §4.6, p. 76: the source says one may take `E′` real cyclic over `ℚ` of sufficiently divisible degree with `p` split completely and every prime `q ≠ p` below `Σ` inert; it should be unramified at those `q` with sufficiently divisible residue degree, since no cyclic extension of `ℚ` of degree divisible by 8 has `2` inert (Grunwald–Wang); affects the proof.

## For the human reviewers

- none
