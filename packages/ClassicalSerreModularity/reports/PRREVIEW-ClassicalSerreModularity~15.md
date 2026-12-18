# Review of ClassicalSerreModularity (pull request #7222 at 032c14c)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 3 changed lines since `f50dae0`. Checked: the abelian-tower construction added to `I.1/residually-reducible-ordinary-lifting` and its new source line, against Skinner–Wiles (1999) §§3.4, 4.2 and 4.5–4.6 in the Numdam text; the target's supplier citations; the dependency check; and the elaboration. Two findings. Part (b) of the construction drops Theorem A's hypothesis that the splitting field of χ is abelian over ℚ, which the source needs because it applies Washington's theorem to `E_n(χ)` (R01). The construction also relies on the Deligne–Ribet congruences and on Waldschmidt's bound, but its *Needs:* line names no supplier for either, and Waldschmidt's bound is owned only by a roadmap later in the merge order (R02). There is one small correction, in untouched text, and no format notes. Nothing is left for a human to decide.

## R01 (P2) — Part (b) of the abelian-tower construction omits the hypothesis that the splitting field of χ is abelian over ℚ, which the source's route needs

A consumer that applies (b) to a field `F` abelian over `ℚ` with a character `χ` whose splitting field is not abelian gets a good pair that the source does not construct. The README's justification of (b), "`E/ℚ` is abelian, so Washington's theorem stabilises the `p`-parts of the class groups along `E_n` (4.13)" (line 334), covers only half of (4.13).

In [SW99] §4.6, p. 76, `r_n` is the `p`-rank of the `χ⁻¹`-isotypic part of the class group of `E_n(χ)`, and (4.13) bounds both `c_n`, which comes from the class group of `E_n`, and `r_n` by Washington's theorem. The bound on `r_n` enters the cohomology estimate (4.18) and the choice of `n₀` in (4.19), both on p. 77. Washington's theorem needs `E(χ) = E·F(χ)` to be abelian over `ℚ`. That is why Theorem A (p. 74) assumes that `F(χ₁/χ₂)` is abelian over `ℚ`, and why the remark after it (p. 75) says that dropping the abelian hypotheses on `F` and on `F(χ₁/χ₂)` would need an analogue of Washington's theorem.

An instance shows that the omitted hypothesis is not automatic. Take `F = ℚ(√2)`, `p = 5`, and `χ` the quadratic character of `K = F(√α)` with `α = −(3+√2)`.
- `α` is negative at both real places (−4.41 and −1.59), so `χ` is odd.
- `5` is inert in `F`, and `α` is a non-square in `𝔽₂₅` because its norm `7 ≡ 2` is a non-residue mod 5. So `5` is inert in `K` and `χ|D₅ ≠ 1`.
- `N(α) = 7` is not a square in `F`, so `K` is not Galois over `ℚ`.

So `F` is abelian over `ℚ`, `χ` meets every standing hypothesis of the datum, and `E_n(χ) ⊇ K` is not abelian over `ℚ`.

The smallest change has two parts. In (b), read "If moreover `F` and the splitting field `F(χ)` of `χ` are abelian over `ℚ`". In the construction, read "`E` and `E(χ)` are abelian over `ℚ`, so Washington's theorem bounds the `p`-parts of the class groups of `E_n` and of `E_n(χ)` (4.13)". The theorem over `ℚ` is unaffected, since `ℚ(χ)` is abelian for every character of `G_ℚ`. The pull request's description and the contract sentence of OrdinaryAutomorphicFormsAndModularityLifting (its line 970) both say "over a field abelian over ℚ, … forming a good pair", and would change with it.

## R02 (P2) — The construction rests on the congruences of Deligne–Ribet `p`-adic L-functions and on Waldschmidt's bound, and the target's *Needs:* line provides neither

An implementer of (a) needs the congruences that give (iv), and an implementer of (b) needs Waldschmidt's bound `δ_L ≤ [L:ℚ]/2`. Both appear only in prose: "the congruences of `p`-adic L-functions give (iv) for `L_n` (4.17)" and "by Waldschmidt's bound (4.20)", line 334. The *Needs:* line (line 336) cites:
- this roadmap's own targets: the two Skinner–Wiles targets and `I.0/soluble-totally-real-base-change`;
- GL2AutomorphicRepresentationsAndTransfer R17.4, for base change;
- AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12, for the newform and nearly ordinary Hilbert attachments;
- ClassFieldTheory Layer 13, for class fields.

None of these supplies either input. The README names Waldschmidt nowhere else in this target, and its references have no entry for him.

For the congruences, IntegralIwasawaTheory §6.0 provides what is needed. That roadmap is on main and earlier in the merge order, and §6.0 constructs the Deligne–Ribet pseudomeasure over every totally real base with its distribution congruences; its §6.3 gives the interpolation. Cite them, or state the congruence of (4.17) here if their form does not give it directly.

For Waldschmidt's bound, the only owner is OrdinaryAutomorphicFormsAndModularityLifting §3.38. That roadmap comes after this one in the merge order and itself cites this target, so citing it would create a cycle. State the bound for the fields used inside this roadmap instead, as `I.1/pseudo-deformation-rings-and-pro-modularity` already does for Washington's theorem (line 322), and add a references entry for Waldschmidt. That target also defines good pairs, whose degree inequality involves `δ_F`, so it would be a natural home.

## C01 — Untouched text: README, `I.1/residually-irreducible-ordinary-lifting` (line 338), also uses Waldschmidt's theorem with no provider

Its route uses the dihedral-locus bound of [SW01] Lemma 2.2, which it describes as proved "through Waldschmidt's theorem". Its *Needs:* line names no owner of that theorem either. A statement of the bound in `I.1/pseudo-deformation-rings-and-pro-modularity`, as suggested in R02, would serve this target as well, since its *Needs:* line already lists that target. This is for a separate change, and it does not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| (b): `F` abelian over `ℚ` | `F = ℚ(√2)`, `p = 5`, `χ` of `F(√−(3+√2))` | README: (b) applies. Source: (4.13) needs `E_n(χ) ⊇ K` abelian; `N(α) = 7` is a non-square in `F`, so `K/ℚ` is not Galois | hypothesis missing: R01 |
| (b) at `F = ℚ`, the use by the headline | `χ` a character of `G_ℚ` | `ℚ(χ)` abelian ⇒ `E(χ)` abelian ⇒ (4.13) holds; the added hypothesis is automatic | headline unaffected by the repair |
| (a): `F` any totally real field | non-Galois totally real cubic, discriminant 148; `χ` quadratic as in Theorem B | (4.12)–(4.17) use no abelianness; `[L_n:ℚ] = [E:ℚ]·ℓⁿ·[L_n:E_n]`, even since `[E:F]` is even | supported: pp. 76–77, and (4.21) p. 78 |
| (iv): twist `χω` | `χ(c) = −1`, `ω(c) = −1` | `χω(c) = +1`, so `L_p(·, s, χω)` is the nonzero Deligne–Ribet function; the variant with odd `χ` is `≡ 0`, a non-unit vacuously | matches §4.2 p. 62, (4.17) p. 77, (4.21) p. 78 |
| (v): only places `w ∤ p` | `w ∣ p`, `c` admissible | `c|D_w = 0` ⇒ `ρ_c|I_w = 1 ⊕ χ|I_w`; `ρ_c|I_w ≠ 1` ⇒ `χ|I_w ≠ 1` | restriction loses nothing; matches (4.21) |
| "For (a) any `n` serves" | `n = 1` against `n ≥ n₀` | (4.17) uses `S_n` with `e_n + c_n + 1` places, finite for every `n`; (4.12)–(4.13) enter only (4.19)–(4.20) | true |
| Source line, page numbers | running heads of the Numdam text; page images of pp. 76–78 | Theorem p. 6; Theorem A p. 74; §4.6 opens p. 75; (4.12)–(4.16) p. 76; (4.17)–(4.19) p. 77; (4.20), (4.21), end of proof p. 78 | all correct |
| Theorem over `ℚ`, its newly cited statement | `p = 3`, `χ = ω₃` | Theorem: `ρ̄^ss ≅ 1⊕χ`, `χ|D_p ≠ 1`, `ρ|I_p ≅ (∗ ∗; 0 1)`, `det = ψε^{k−1}`, `k ≥ 2`, odd; README the same; `ω₃` ramified ⇒ `ω₃|D₃ ≠ 1` | matches |
| `L_p` "of [SW99] §3.4" | §3.4, p. 46 | defines `L_p(F, s, χω)` after [Co], [D-R] | locator correct |
| Description: introduction Theorem p. 6, Theorem A p. 74, its proof pp. 75–78 | Numdam text | p. 6; p. 74; pp. 75–78 | true |

- Earlier findings: the previous review of this folder (of another pull request, at `d6ad8f0`) raised no finding about this folder's text, so there was nothing to check for repair.
- Source locators checked: 11 in the changed lines, against [SW99] (the introduction Theorem, Theorem A, §§3.4, 4.2 and 4.6, (4.12)–(4.21)), in the Numdam text and the page images of pp. 76–78.
- Cross-roadmap citations resolved: the 4 on the target's *Needs:* line, and the 30 on the other *Needs:* lines of I.1, in untouched text, all found on main and before this roadmap in the merge order (table below). Also opened IntegralIwasawaTheory §§6.0–6.3 and OrdinaryAutomorphicFormsAndModularityLifting §§3.38, 5.1a, 5.3 and its line 970. SerreModularityByCompatibleSystems, GL2ModularityLifting and GlobalGaloisDeformationsPartII cite this target only for the theorem over `ℚ`.
- Dependency check: `depcheck: 44 roadmaps, 170 edges, 0 problem(s)`. Merge order: IntegralIwasawaTheory at position 34, this roadmap at 189, OrdinaryAutomorphicFormsAndModularityLifting at 191.
- Automatic checks: all pass. Their one note, on the bare `import Mathlib`, is about form and gets no remark.
- Elaboration: `Suggested.lean` is unchanged and gives two `sorry` warnings (lines 81 and 120), nothing else. No library declaration needed opening.
- Changes outside the folder: only the two other roadmap folders of this pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `I.1/nearly-ordinary-hecke-algebras` | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.9 | main, Layer R18.3 part 1 (definite class set, integral weights, fixed-central-character forms, split Hecke normalization, Ihara) | yes: definite quaternionic forms, their lattices and `T_v`, `S_v` | untouched text |
| `I.1/nearly-ordinary-hecke-algebras` | HilbertModularVarietiesAndShimuraCurves §R18.3.22 | main, definite Jacquet–Langlands realization | yes: eigensystems of definite forms as Hilbert cuspidal ones | untouched text |
| `I.1/nearly-ordinary-hecke-algebras` | AutomorphicGaloisRepresentations §§4.10–4.12 | main, nearly ordinary Hilbert data, construction and compatibility | yes: the attachments interpolated at arithmetic points | untouched text |
| `I.1/nearly-ordinary-hecke-algebras` | IntegralHeckeAndGaloisDeterminants §0.5 | main, characteristic coefficients and trace comparisons (trace of a determinant is a pseudocharacter; trace determines it when `d!` is a unit) | yes: the rank-two pseudo-representation into `T_𝔪`, `p` odd | untouched text |
| `I.1/nearly-ordinary-hecke-algebras` | GL2AutomorphicRepresentationsAndTransfer R17.3 | main, Layer R17.3, global Jacquet–Langlands (R17.3.1–R17.3.9) | yes: the Jacquet–Langlands identification of eigensystems | untouched text |
| `I.1/nearly-ordinary-hecke-algebras` | ClassFieldTheory Layer 13 | main, norm theorems and class fields | yes: the ray-class quotient in the weight algebra | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | LocalGaloisDeformationRings §F.2.11 | main, continuous pseudodeformation rings | yes: `R^{ps}_𝒟` | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | LocalGaloisDeformationRings §6.2 | main, nearly ordinary versal rings of a split distinguished `χ⊕1`, after [SW99] Lemma 2.2, Corollary 2.3 | yes: the local presentation above `p` | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | GlobalGaloisDeformations R04.3 | main, Layer R04.3 (§§3.3–3.8: global data, representability, adjoint Selmer tangent space, presentation over local rings) | yes: `R_𝒟` and its presentation bound | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | GlobalGaloisDeformations R04.4 | main, Layer R04.4 (§§4.1–4.7: restriction, enlarging `Σ`, twists) | yes: restriction to `L` and change of `Σ` in Proposition 4.2 | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ArithmeticGaloisDuality §R02.4.4 | main, finiteness, cohomological dimension and Euler characteristic | yes: the dimension count of the presentation | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ArithmeticGaloisDuality §R02.5 | main, Layer R02.5, Selmer duality and the Greenberg–Wiles formula | yes: Selmer against dual Selmer | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | DeformationAndDerivedPatchingAlgebra §§3.1–3.2 | main, finite resolutions and depth; regular local homological comparisons | yes: the depth inputs of the patching argument | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | DeformationAndDerivedPatchingAlgebra §4.3 | main, points through formally smooth maps | yes | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | DeformationAndDerivedPatchingAlgebra §§5.2–5.6 | main, decorated data, cofinal cutoffs, limit presentation, balanced patching, patching a ring and a free module | yes: the patching of [SW99] §5 | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | IntegralHeckeAndGaloisDeterminants §0.5 | main, as above | yes: `(1+χ, χ)` as a two-dimensional pseudocharacter | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | Chebotarev Layer 10 | main (completed), Dirichlet-density Chebotarev | yes: the auxiliary and nice primes of [SW99] §§7–8 | untouched text |
| `I.1/pseudo-deformation-rings-and-pro-modularity` | ClassFieldTheory Layer 13 | main, as above | yes | untouched text |
| `I.1/residually-reducible-ordinary-lifting` | GL2AutomorphicRepresentationsAndTransfer R17.4 | main, Layer R17.4 (cyclic and solvable base change, §§R17.4.8–R17.4.11 for towers and descent) | yes: base change and descent along the soluble tower | |
| `I.1/residually-reducible-ordinary-lifting` | AutomorphicGaloisRepresentations §1.5 | main, rank-two newform realisation | yes: the descended form over `ℚ` as a classical newform | |
| `I.1/residually-reducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§4.10–4.12 | main, nearly ordinary Hilbert data, construction and compatibility | yes: Galois representations of nearly ordinary Hilbert forms | |
| `I.1/residually-reducible-ordinary-lifting` | ClassFieldTheory Layer 13 | main, norm theorems and class fields | yes: the sets `S_n` and the extensions `L_n` of (4.16) | |
| `I.1/residually-reducible-ordinary-lifting` (prose) | Deligne–Ribet congruences, (4.17) | not on the *Needs:* line; IntegralIwasawaTheory §§6.0, 6.3 on main | not cited | R02 |
| `I.1/residually-reducible-ordinary-lifting` (prose) | Waldschmidt's bound, (4.20) | not on the *Needs:* line; only owner OrdinaryAutomorphicFormsAndModularityLifting §3.38, later in the order | cannot be cited from here | R02 |
| `I.1/residually-irreducible-ordinary-lifting` | LocalGaloisDeformationRings §§6.2–6.3 | main, split distinguished versal rings; ordinary full-flag deformations with fixed inertial characters | yes: the `p`-distinguished ordinary condition, split or not | untouched text |
| `I.1/residually-irreducible-ordinary-lifting` | GlobalGaloisDeformations R04.3 | main, as above | yes: `R_𝒟` and its presentation | untouched text |
| `I.1/residually-irreducible-ordinary-lifting` | ArithmeticGaloisDuality R02.5 | main, as above | yes | untouched text |
| `I.1/residually-irreducible-ordinary-lifting` | SerreWeightAndLevelOptimisation §§3.1–3.6 | main, residual local forms at `p` (ordinary, supersingular, weight `p+1`, weight one, Coleman–Voloch, companion) | yes: the ordinary local shape of the modular seed | untouched text |
| `I.1/residually-irreducible-ordinary-lifting` | SerreWeightAndLevelOptimisation §§4.7–4.8 | main, weight two at level `Nℓ`; finite-flat weight-two optimisation | yes: the weight-two seed | untouched text |
| `I.1/residually-irreducible-ordinary-lifting` | GL2AutomorphicRepresentationsAndTransfer R17.4 | main, as above | yes: base change and descent | untouched text |
| `I.1/residually-irreducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | main, as above | yes | untouched text |
| `I.1/ordinary-exact-level` | SmallRamificationAndAbelianVarietyBaseCases §5.0e | main, ordinary modularity and exact level | yes: the five level-one instances | untouched text |
| `I.1/ordinary-exact-level` | AlgebraicModularFormsAndSerreWeights §6.2 (also cited as R15.5A.2) | main, classical eigenforms of weight at least two; its line 1693 maps R15.5A.2 to §6.2 | yes: the attachment whose conductor is compared | untouched text |
| `I.1/ordinary-exact-level` | GL2AutomorphicRepresentationsAndTransfer R17.6 (§R17.6.4 in the text) | main, the conductor bound for exact residual level | yes away from `p`: conductor equals the prime-to-`ℓ` level; the part at `p` is the target's own | untouched text |
| `I.1/ordinary-exact-level` | LocalGaloisDeformationRings §0.3 | main, ordinary period comparisons and rank-two endpoints | yes: semistability from the ordinary shape | untouched text |
| `I.1/ordinary-exact-level` | PadicHodgeTheory §6.4 | main, rank two, residual lifting and the Barsotti–Tate branch | yes: crystalline against semistable ordinary branches at `p` | untouched text |

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; none states the construction, good pairs or Washington's theorem. OrdinaryAutomorphicFormsAndModularityLifting cites the construction from here (its §5.3). It states the first step (the field `E = F·E′`) for abelian `F` as its §5.1a, which this route carries itself and does not cite. Waldschmidt's bound is owned there only (R02).

Source independence: changed passages only; 5 passages compared with 1 source, [SW99] (the Main Theorem p. 73, good pairs p. 62, the proof of Theorem A pp. 75–78, the proof of Theorem B p. 78, the introduction Theorem p. 6). The longest shared run is 8 words, in a list of hypotheses that the mathematics fixes. The largest share of bracketed source keys is [KW-II], 20 ([SW99] 13). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the changed target is Skinner–Wiles' residually reducible lifting theorem over ℚ (1999), with the base-change tower of their proofs of Theorems A and B. The README places it among the lifting inputs of Khare–Wintenberger's proof of Serre's conjecture (2009), proved in SerreModularityByCompatibleSystems. This rests on the README's summary and on SW99 §4.6.

Scope: mainstream mathematics — number theory; the change adds a construction from the proofs of Theorems A and B of Skinner–Wiles, Publ. Math. IHÉS 89 (1999), 5–126 (venue read on Numdam); other headlines rest on Khare–Wintenberger, Invent. Math. 178 and Ann. of Math. 169 (2009); no cited author is the pull request's.

## Not verifiable

- The downstream-use check was not run: this is a review of a change.
- Waldschmidt's Theorem 1.1, which R02 suggests as the locator for the bound, was not opened here. Its locator is taken from OrdinaryAutomorphicFormsAndModularityLifting §3.38.
- The heads of the other open pull requests that change this folder were not checked out. Their interaction with this README is taken from the overlap computation: both merge with it cleanly.

Automatic checks set aside as false positives: the citation resolver's lead that AlgebraicModularFormsAndSerreWeights has no R15.3 (README line 484). That roadmap has a sentence mapping the identifiers R15.1–R15.5 to its Layers 1–5.

## Source issues

- **Misprint** in SW99 at §4.6, proof of Theorem B, p. 78: the source labels the good-pair condition on `L` as (vi), in a list whose other items are (i)–(iii); it should be (iv); affects nothing.

## For the human reviewers

- none
