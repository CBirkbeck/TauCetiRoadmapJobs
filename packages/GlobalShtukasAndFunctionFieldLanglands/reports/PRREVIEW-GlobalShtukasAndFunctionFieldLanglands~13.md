# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #6292 at 068d180)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 184 changed lines since `c50442c`. Checked: whether this head repairs the previous review's finding, small correction and format note (all three are repaired); the rewritten §3.2a and its bookkeeping lines against Mathlib and Tau Ceti at the pins, by elaboration; the Checks of the five new sections (1.23, 1.24, 1.25, 2.4a, 3.2a), recomputed; the changed §§2.5 and 5.7; the sampled §2.11, which cites §2.5; every supplier citation of the changed sections; and the description. No finding, no small correction and no format note; nothing is left for a human to decide.

## Verified sound

Earlier remarks:

- R01 of the previous review (§3.2a restated Mathlib's `Ideal.primaryComponent`): repaired. §3.2a now reads "the 𝔪-primary part of M is Mathlib's `Ideal.primaryComponent M 𝔪`"; its first API bullets attribute the membership criterion, functoriality and kernels to Mathlib and the local-cohomology comparison and the description by generators to Tau Ceti; the *Needs:* line, Layer 3's Dependencies, the From Mathlib and From Tau Ceti contracts name the declarations; the Scope claims "generalized eigenspaces and generalized weight spaces … (built on Mathlib's primary components)". All twelve declarations elaborate at the pins with the statements the README gives them.
- C01 (the description's sentence on a dropped Scope clause): repaired. The description now says that §1.24 names SheafTheoreticSmithTheory §2.2 as a neighbouring construction and not a need, which is what the head shows.
- N01 (sub- and superscripts with braces outside code spans): repaired. With the backticks removed, the README at this head differs from the one previously read only in §3.2a, Layer 3's Dependencies, one Scope clause and the two library contracts.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2a definition vs Mathlib | any ideal 𝔪, any module | `(⨆ n, torsionBySet A M ↑(𝔪^n)) = Ideal.primaryComponent M 𝔪` elaborates by `rfl` | cited, not restated | none |
| 3.2a API, Mathlib bullet | signatures at the pin | `primaryComponent_mem`: ∃ n, x ∈ torsionBySet (I^n); `map_ker_eq`: ker of the restricted map = primary component of ker | as stated | none |
| 3.2a API, local cohomology | `M : ModuleCat.{u} R`, `R : Type u` | `range_hom_degreeZeroToModule`: range = `Ideal.primaryComponent M J`; injective; natural | as stated, universe restriction real | none |
| 3.2a API, generators | `G : Finset R` | `mem_primaryComponent_span_iff`: y ∈ component of span G ↔ ∀ g ∈ G, ∃ n, gⁿ • y = 0; 𝔪_χ = (a_i − χ(a_i)) since A/(a_i − χ(a_i)) = E | holds, finite G only | none |
| 3.2a Check 1 | A = M = E[t], 𝔪 = (t) | tⁿ v = 0 forces v = 0 in a domain; E[t]_(t) ≠ 0 | holds | none |
| 3.2a Check 2 | J = (t_i^(i+1), t_i t_j) | J monomial; t_n^n divisible by no generator, so t_n^n·1 ≠ 0 with t_n^n ∈ 𝔪^n | holds | none |
| 3.2a Check 3 | g(k) = k c^k | (z − c)g = (k+1)c^(k+1) − k c^(k+1) = c^(k+1) ≠ 0; (z − c)² g = c^(k+2) − c^(k+2) = 0 | holds | none |
| 1.23 Check 2 | O_E/λ ⊗ᴸ O_E/λⁿ | O_E/λ → O_E/λ by λⁿ = 0: H⁻¹ = H⁰ = O_E/λ | holds | none |
| 1.23 Check 1 | C₂, ℓ = 2 | over E: −1 ≠ 1; over O_E/λ: −1 = 1 | holds | none |
| 1.24 Check 1 | ⊔_ℕ Spec k | finite unions: Λ^m; colimit ⊕_ℕ Λ, limit ∏_ℕ Λ | holds | none |
| 1.24 Check 2 | quotient of Pic of P¹ by O(a)^ℤ | a copies of B G_m; Σ_{i≥1} a q^(−i) = a/(q − 1) = a · #B G_m(F_q) | holds | none |
| 1.25 Checks 2–3 | 1 + ℓ^(1/n) on the n-th copy | xⁿ − ℓ Eisenstein, degree n unbounded; End = ∏ Q̄_ℓ ∋ (ℓ^(1/n)), not in (∏ over one E) ⊗ Q̄_ℓ | holds | none |
| 2.4a Check 1 | rank n, 𝓛 on X | 2 deg 𝓕 = n · deg ν^∗𝓛 = 2n deg 𝓛; ω_X: n(2g − 2); step −1 then +1 | holds | none |
| 2.4a Check 4 | P¹ over F₃ and F₉, r = 0 | Aut = F₉^× (8); modulo F₃^× (2) gives 4 = #(Res G_m/G_m)(F₃) = (9 − 1)/(3 − 1) | holds | none |
| 2.4a Check 5, E9 | Σ_∞ = ∅, r = 2, μ = (1,1) | parity r ≡ 0 holds; Σμ_i = 2 ≠ 0 | holds | none |
| 2.5 identification with 1.24 | HN truncations | increasing exhaustion by quasi-compact opens, so every quasi-compact open lies in one; cofinal family of 1.24's API | holds | none |
| 5.7 character spaces via 3.2a | B finite-dimensional, split over E′ | B ⊗ E′ = ∏ local Artinian; M ⊗ E′ = ⊕_χ of 𝔪_χ-primary parts | holds | none |
| 2.11 (sampled, cites 2.5) | VL Construction 2.20, §4.4, Corollary 6.5 | printed pp. 61, 67, 75; Corollary 6.5 is the extension of T(f), as the section says | holds | none |
| Headline theorems | Suggested.lean | no declaration added or removed; elaborates with no output | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §§1.1, 1.15–1.16, 1.18–1.21 | yes | yes | Needs line unchanged; the change adds a remark |
| 1.4 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7, F.10.1–F.10.5 | yes | yes | scheme statements |
| 1.4 | EtaleDualityAndPerverseSheaves §§0.5, 2.4, 2.10, 2.12 | yes | yes | |
| 1.4 | DeligneWeightsAndPurity §8.24 | yes | yes: the stack clause, rational coefficients on DM stacks | |
| 1.24 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | |
| 1.24 (prose) | WeilConjectures §1.8 | yes | yes: compact supports of finite-type stacks | comparison, not a need |
| 1.24 (prose) | SheafTheoreticSmithTheory §2.2 | yes | yes: Rf_! from quasi-compact opens, for equivariant schemes | later in the order; neighbouring construction, not a need; the dependency check counts no edge |
| 1.25 | EtaleCohomologyFoundations §§F.4.3, F.4.5 | yes | yes | |
| 1.25 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | |
| 2.4a | SchemeAndStackFoundations §1.1, §§1.18–1.21, §§3.3–3.4, 3.7 | yes | yes: descent, quotient stacks, degrees, Picard groupoids and stack | |
| 2.4a | AlgebraicVectorBundles §§1.2, 2.2 | yes | yes: monoidal pullback, base change of internal Hom | |
| 2.5 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7 | yes | yes | clause unchanged in a changed Needs line |
| 2.5 | EtaleDualityAndPerverseSheaves §§2.4, 2.10, 2.12 | yes | yes | clause unchanged |
| 5.7 | FunctionFieldArithmetic §6.4 | yes, on main and at this head | yes: finiteness of the fixed-level cusp module | this pull request keeps §6.4 |

- Source locators checked this round: 6 (VL Construction 2.20, p. 61; §4.4, p. 67; Corollary 6.5, p. 75; YZ-I §7.5, pp. 69–70; YZ Theorem 1.1, p. 3, and §7.3.1, p. 81). The other locators of the changed text stand in passages identical, apart from code spans, to those the previous review read at their locators.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, the commits the contract header names and the lake manifest records): `Ideal.primaryComponent`, `Ideal.primaryComponent_mem`, `Ideal.primaryComponent_map_mem`, `Ideal.primaryComponent.map`, `Ideal.primaryComponent.map_ker_eq` (`Mathlib/Algebra/Module/Torsion/PrimaryComponent.lean`); `Submodule.torsionBySet_le_torsionBySet_pow` (`Mathlib/Algebra/Module/Torsion/Basic.lean`); `Module.End.maxGenEigenspace`; `localCohomology.degreeZeroToModule`, `…_naturality`, `…_injective`, `localCohomology.range_hom_degreeZeroToModule` (`TauCeti/Algebra/Homology/LocalCohomology/DegreeZero.lean`); `Ideal.mem_primaryComponent_span_iff` (`TauCeti/Algebra/Module/Torsion/PrimaryComponent.lean`). All twelve were elaborated in one probe file (`#check` for eleven, the `rfl` comparison for the definition). The other names under the re-pinned contract header (`AlgebraicGeometry.Scheme`, `Pseudofunctor.DescentData`, `Pseudofunctor.IsStack`, `IsSerreClass`, `isoModSerre`, `LinearMap.aeval_self_charpoly`, the two `iSup…maxGenEigenspace` theorems, `CategoryTheory.Ind`, `TauCeti.FGPointRepresentationCat`, `TauCeti.fgPointRepresentationCategoryEquivalence`) were found in the pinned sources.
- Cross-roadmap citations resolved: 14 rows above, each heading present on main and at this head; none of the cited folders changed since the head previously read.
- Record: no heading, layer or item of the README at the merge base is removed, retitled or renumbered; five sections are added.
- Dependency check: `depcheck: 27 roadmaps, 132 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` finishes with no output (the file has no named declaration, so there is no `#check @name` comparison to make).
- Automatic checks re-run on this head: all pass for this folder except the one set aside below.
- Downstream use: not run (review of a change; no headline statement is added or changed).

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII, GeometricSatakeAndFusion; nothing shared. SheafTheoreticSmithTheory §2.2 (compact supports for equivariant schemes locally of finite type) is a different object from §1.24 (stacks, ℓ-adic coefficients) and is named there as a neighbour. The other open pull request that changes this roadmap, #5417, merges cleanly with this head.

Source independence: changed passages only; 3 passages rewritten since the previous reading (§3.2a's definition, its API and its contracts) compared with 2 sources (YZ-I §7.5, YZ §1.1), none shared: they describe library declarations. The remaining changed passages are identical, apart from code spans, to those compared earlier with LO-II, Sun, YZ-I, YZ and FYZ (longest shared run 7 words, forced). Largest share of locators in the changed text: YZ, 6 of 18. Arrangement not compared: no layer added, removed or reordered.

Research link: §§1.24, 2.4a and 3.2a supply the compact-support cohomology, the torus and hermitian shtukas and the generalized Hecke eigenspaces of Yun–Zhang's higher Gross–Zagier formulas (YZ-I 2017, YZ 2019) and Feng–Yun–Zhang's higher Siegel–Weil formula (FYZ 2024); Layer 5 is V. Lafforgue's global parametrization (VL). Rests on the README's summary and References and on YZ-I, YZ.

## Not verifiable

- Sampled targets 0.8, 0.10, 1.1, 1.3, 1.7, 1.9, 2.1, 2.3, 3.10, 3.13, 4.13, 5.6, 7.3 and 7.6 lie in untouched text that the change does not affect and cite none of the changed sections; they were not re-checked in this review of the change. §2.11, which cites the changed §2.5, was.
- FYZ is not among the texts held for this roadmap; its locators in §2.4a were not reopened this round and stand in a passage that changed only by code spans since they were last read.

Automatic checks set aside as false positives: the check of changes outside the roadmap folder flags the other roadmap folders that this pull request revises; they are the pull request's own, and each has a review of its own.

## Source issues

- **Error** in YZ at Remark 4.5, p. 43 (arXiv v2): the source says that under r ≡ #Σ_∞ mod 2 every pair (μ, μ_∞) admits a divisor meeting Definition 4.4, the balance (4.1) included; it should be: this holds for nonempty Σ_∞, while for empty Σ_∞ only μ with Σμ_i = 0 occur (r = 2, μ = (1,1) fails); affects a stated result.

## For the human reviewers

- none
