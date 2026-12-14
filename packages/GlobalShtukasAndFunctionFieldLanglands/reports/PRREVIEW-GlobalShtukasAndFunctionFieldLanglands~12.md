# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #6292 at 17bb72a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 181 changed lines since `c50442c`. Checked: the five new sections (1.23, 1.24, 1.25, 2.4a, 3.2a), the changed §§2.5 and 5.7, the new source correction E9, the bookkeeping lines, every source locator in the changed text, the affected sampled target §3.8, and every supplier citation the change adds; the new constructions and Checks were recomputed and hold. One finding blocks: §3.2a's primary part is Mathlib's `Ideal.primaryComponent`, and the section restates that definition and its basic lemmas instead of citing them. There is one small correction (a sentence of the description) and one format note; nothing is left for a human to decide.

## R01 (P2) — §3.2a restates Mathlib's `Ideal.primaryComponent` and its basic API instead of citing it

An implementer following §3.2a would build a second copy of a Mathlib definition and prove its lemmas again, and the Scope (line 2308) claims for this roadmap "primary parts … of modules over commutative rings", which Mathlib already has. At the pinned Mathlib, `Mathlib/Algebra/Module/Torsion/PrimaryComponent.lean` defines `Ideal.primaryComponent M I := ⨆ i : ℕ, torsionBySet A M ↑(I ^ i)` for every ideal `I` of a commutative ring. The same file proves `Ideal.primaryComponent_mem` (membership iff killed by some `I ^ n`), `Ideal.primaryComponent_map_mem` and `Ideal.primaryComponent.map` (linear maps preserve primary components), and `Ideal.primaryComponent.map_ker_eq` (compatibility with kernels). `Submodule.torsionBySet_le_torsionBySet_pow` gives monotonicity in `n`. The displayed definition of §3.2a (line 1243) is this definition: `(⨆ n, Submodule.torsionBySet A M ↑(𝔪 ^ n)) = Ideal.primaryComponent M 𝔪` elaborates by `rfl` at the pin. The first API bullet (line 1251) is exactly those lemmas. Yet the *Needs:* line (1259), the Layer 3 Dependencies (1504) and the From Mathlib contract (2341) name only the ingredients `Submodule.torsionBySet`, `localCohomology`, `ModuleCat.of` and `Module.End.maxGenEigenspace`.

The smallest repair keeps the section: say that M[𝔪^∞] is Mathlib's `Ideal.primaryComponent M 𝔪`. Replace the first API bullet by those four declarations, or mark it as supplied by them. Add `Ideal.primaryComponent` and its file to the *Needs:* line, Layer 3's Dependencies and the From Mathlib contract. Let the Scope clause claim the generalized χ-eigenspaces and weight spaces built on Mathlib's primary components. The local-cohomology and `maxGenEigenspace` comparisons, the finite-generation criterion, the χ-eigenspace with its scalar extension, the weight spaces and the three Checks stay as written.

## C01 — The description reports a Scope clause as dropped, but relative to `main` nothing was dropped

The description says: "A Scope clause naming the later SheafTheoreticSmithTheory was dropped (the order check read it as a need)." Against `main` the folder's diff removes no Scope clause. Both of main's Scope mentions of SheafTheoreticSmithTheory remain (lines 2295 and 2325). The clause that was dropped was one this pull request had added in an earlier commit. The name now appears in §1.24 (line 807), which describes SheafTheoreticSmithTheory §2.2 as a neighbouring construction and does not list it as a need. A sentence that would be right: "§1.24 names SheafTheoreticSmithTheory §2.2, later in the merge order, as a neighbouring construction; it is not a need."

## N01 — The new text writes sub- and superscripts with TeX braces outside code spans

There are 196 occurrences, all in added lines of §§1.23–1.25 and §2.4a: for example `D^{≤0}` (line 779), `⊔_{n∈N}` and `H^{−2i}_c` (lines 825–826), and `c^{(i)}_{x′}` throughout §2.4a. The rest of the README puts such expressions in code spans. Put them in backticks or write them without braces.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.23 Check 1, B C₂ over F̄_q, ℓ = 2 | E and O_E/λ coefficients | E: sign ≠ trivial since −1 ≠ 1; O_E/λ, ℓ = 2: −1 = 1, characters coincide | holds | none |
| 1.23 Check 2, Λ = O_E on Spec k | O_E/λ ⊗ᴸ O_E/λⁿ, n ≥ 1 | complex O_E/λ →(λⁿ = 0) O_E/λ: H⁻¹ = H⁰ = O_E/λ | holds | none |
| 1.23 Hom under scalar extension | d = [E′:E] | Hom_{E′}(K⊗E′, L⊗E′) = Hom_E(K, L^{⊕d}) = Hom_E(K,L)⊗E′ | holds, any 𝒳 | none |
| 1.24 definition, finite type of f_𝒰 | 𝒰 qc, 𝒴 qs and qc | qc source to qs target is qc; locally finite type, so finite type; Noetherian underlying space gives qc intersections | holds | none |
| 1.24 Check 1 | ⊔_ℕ Spec k, Λ = O_E/λˢ, O_E | H⁰_c = colim Λᵐ = ⊕_ℕ Λ; H⁰ = ∏_ℕ Λ; Hⁱ_c = 0, i ≠ 0 | holds | none |
| 1.24 Check 2 | B G_m; quotient by O(a)^ℤ, q = 3, a = 2 | H^{−2i}_c = Q_ℓ(i), traces q^{−i}; a/(q−1) = 1 = 2·(1/2) | holds | none |
| 1.25 Check 2 | n-th copy, Frobenius 1 + ℓ^{1/n} | unit; x^n − ℓ Eisenstein, degree n unbounded; on qc opens finitely many E | holds | none |
| 1.25 Check 3 | constant sheaf on ⊔_{n≥1} Spec k | End = ∏ Q̄_ℓ ∋ (ℓ^{1/n}); global 2-colimit gives (∏ℤ_ℓ⊗ℚ)⊗Q̄_ℓ, entries in one finite extension | holds | none |
| 1.25 Remark vs LO-II Rem. 3.21 | O_E/λⁿ on n-th copy | no single λ-power kills it, so nonzero globally; zero on each finite union | holds | none |
| 2.4a Check 1, degree | rank n, line bundle 𝓛 | deg F = −deg F + 2n deg 𝓛, so n deg 𝓛; ω_X: n(2g−2); step −1 then +1 | holds | none |
| 2.4a Check 2, n = 1 | F_i = F_{i−1}(Γ_{σx′} − Γ_{x′}) | σ^*Γ_{σx′} = Γ_{x′}, twists cancel in F_i ⊗ σ^*F_i | holds | none |
| 2.4a Check 3, X′ = X ⊔ X | legs on copy 1 / copy 2 | degree of F^{(1)} changes −1 / +1, so equal counts, r even; FYZ Lemma 6.7, §12.3 agree | holds | none |
| 2.4a Check 4 | X = P¹/F₃, X′ = P¹/F₉, r = 0 | g₁ = g₂³, g₂ = g₁³ gives F₉^× (8); mod F₃^× gives 4 = T(F₃) | holds | none |
| 2.4a Check 5, E9 | Σ_∞ = ∅, r = 2, μ = (1,1) | parity holds; Σμ_i = 2 ≠ 0 = deg D′, so empty; YZ Rem. 4.5 fails | holds | none |
| 2.4a Check 6 | prolonged chain, s points | L_{r+s} = L_r(−D′_c) ≅ τL_0; matches YZ §4.1.5 with signs (μ, −μ_∞) | holds | none |
| 2.4a construction, inert twists | σ∘x′^{(i)}, Kummer step | a ↦ s(a^{q^{deg x}})^{q^{i−1}} = x′^{(i+deg x)}; u ↦ u·v^{q−1} | holds | none |
| 3.2a definition vs Mathlib | any ideal 𝔪 | displayed supremum = `Ideal.primaryComponent M 𝔪` by `rfl`, elaborated | duplicate | R01 |
| 3.2a API, finite generation | 𝔪 = (b₁,…,b_k), b_i^{n_i}v = 0 | 𝔪^{Σ(n_i−1)+1} v = 0; scalar extension E′ ⊂ E″ by an E′-basis, coordinatewise | holds | none |
| 3.2a Check 1 | A = M = E[t], 𝔪 = (t) | domain: M[𝔪^∞] = 0; E[t]_(t) ≠ 0 | holds | none |
| 3.2a Check 2 | t_i^{i+1}, t_it_j in J | each t_i nilpotent on 1; t_n^n ∈ 𝔪^n, not in monomial ideal J | holds | none |
| 3.2a Check 3 | translation on ℤ → E, char 0 | (z−c)^m(c^k p) = c^{k+m}Δ^m p; k c^k: (z−c) gives c^{k+1} ≠ 0, (z−c)² gives 0 | holds | none |
| 2.5 identification with 1.24 | HN truncations | increasing open exhaustion, so cofinal among qc opens; colim_μ equals 1.24's colimit | holds | none |
| 5.7 character spaces via 3.2a | B finite-dimensional, split by E′ | M⊗E′ = ⊕_χ (M⊗E′)[𝔪_χ^∞] | holds | none |
| 3.8 (sampled, cites 2.5) | VL Prop. 8.23, Lemmas 8.24–8.25 | pp. 117–119; split place, K_v = G(O_v) as stated | holds | none |
| Headline theorems | Suggested.lean | no declaration; docstring names non-statable headlines; change adds none; elaborates | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §§1.1, 1.15–1.16, 1.18–1.21 | yes | yes: descent, torsors and contracted products, algebraic and Deligne–Mumford stacks, inertia, quotient stacks | Needs line unchanged; the change adds a remark |
| 1.4 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7 | yes | yes: constructible coefficients, Tate twists, derived categories, base change, compact support, Künneth, for schemes | |
| 1.4 | EtaleCohomologyFoundations §§F.10.1–F.10.5 | yes | yes: finite-field descent, Frobenius comparison, perfect-complex traces, torsor descent | |
| 1.4 | EtaleDualityAndPerverseSheaves §0.5 | yes | yes: global Verdier duality, relative and geometric forms, torsion coefficients | |
| 1.4 | EtaleDualityAndPerverseSheaves §§2.4, 2.10, 2.12 | yes | yes: middle perverse t-structure (stated in §2.4), intersection complexes, small and semismall maps | §2.4 is titled for Noetherian torsion coefficients |
| 1.4 | DeligneWeightsAndPurity §8.24 | yes | yes: rational cohomology of finite-type DM stacks over F_q by atlas descent, with refinement, pullback, Frobenius, finiteness | |
| 2.5 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7 | yes | yes, as for 1.4: compact support, base change, Künneth | clause unchanged in a changed Needs line |
| 2.5 | EtaleDualityAndPerverseSheaves §§2.4, 2.10, 2.12 | yes | yes, as for 1.4: perverse t-structure, intersection complexes, small maps | clause unchanged |
| 5.7 | FunctionFieldArithmetic §6.4 | yes, on main and at this head | yes: C_cusp(G,U,Ξ;R) finitely generated for Noetherian R with p invertible; R = E qualifies | this pull request also revises FunctionFieldArithmetic and keeps §6.4 |
| 1.24 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes: stacks, the underlying space, quasi-compact and finite-type morphisms, locally Noetherian stacks | open substacks via that space |
| 1.24 (prose) | WeilConjectures §1.8 | yes | yes: compact supports of separated finite-type DM stacks, finite E | comparison, not a need |
| 1.24 (prose) | DeligneWeightsAndPurity §8.24 | yes | yes: rational DM coefficient descent | comparison |
| 1.24 (prose) | SheafTheoreticSmithTheory §2.2 | yes | yes: Rf_! as colimit over qc opens, schemes over a separably closed field | later in the order; not a need |
| 1.25 | EtaleCohomologyFoundations §F.4.3 | yes | yes: `ℚ̄_ℓ,X` locally valued in finite extensions, lisse and constructible module objects | |
| 1.25 | EtaleCohomologyFoundations §F.4.5 | yes | yes: D^b_c(X, ℚ̄_ℓ) as 2-colimit, topologically Noetherian X | |
| 1.25 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | |
| 2.4a | SchemeAndStackFoundations §1.1, §§1.18–1.21 | yes | yes: descent, stackification (§1.18), quotient stacks (§1.21) | |
| 2.4a | SchemeAndStackFoundations §§3.3–3.4, 3.7 | yes | yes: degrees on curves, Picard groupoids, Picard stack as G_m-gerbe | |
| 2.4a | AlgebraicVectorBundles §§1.2, 2.2 | yes | yes: strong monoidal pullback; base change of internal Hom | contracts list it via labels L0A–L0B |
| Scope | WeilConjectures §1.8 | yes | yes | |

- Source locators checked: 31. LO-II §3, Definition 3.1 and the following paragraph, pp. 5–6, and Remark 3.21, p. 16. Sun §2.1, p. 5, Remark 2.2.1(i), p. 6, and §2.3, pp. 5–6. YZ-I §5.1.2, §5.2.1, p. 30, §5.4, pp. 35–36, §7.1.3, p. 56, and §7.5, pp. 69–70. YZ (1.4)–(1.5), (3.18), Theorem 1.1, p. 3, §3.3.3, p. 28, §3.5, pp. 35–36, §§4.1.1–4.1.5 with Lemma 4.1, Definition 4.4 and Remark 4.5, pp. 41–43, and §7.3.1, p. 81. FYZ §1.3, p. 7, Definitions 6.1, 6.3, 6.5 and 6.6, Remark 6.4, Lemma 6.7, pp. 37–39, Lemma 6.9, pp. 39–40, and §12.3, pp. 77–78. VL Proposition 8.23 and Lemmas 8.24–8.25, pp. 117–119.
- FYZ was read from arXiv:2103.11514v4 (29 Nov 2023, 79 pages), matching the README's reference entry; the package's source manifest does not record it yet.
- Library declarations opened at the pin: `Ideal.primaryComponent`, `Ideal.primaryComponent_mem`, `Ideal.primaryComponent_map_mem`, `Ideal.primaryComponent.map`, `Ideal.primaryComponent.map_ker_eq` (`Mathlib/Algebra/Module/Torsion/PrimaryComponent.lean`, lines 47–77); `Submodule.torsionBySet` and `Submodule.torsionBySet_le_torsionBySet_pow` (`Mathlib/Algebra/Module/Torsion/Basic.lean`, lines 185, 285); `localCohomology` (`Mathlib/Algebra/Homology/LocalCohomology.lean`, line 175); `ModuleCat.of` (`Mathlib/Algebra/Category/ModuleCat/Basic.lean`, line 80); `Module.End.maxGenEigenspace` (`Mathlib/LinearAlgebra/Eigenspace/Basic.lean`, line 555); `CategoryTheory.Ind` (`Mathlib/CategoryTheory/Limits/Indization/Category.lean`, line 72). The `rfl` probe of R01 elaborated.
- Cross-roadmap citations resolved on main: 20 rows above. The section ids of the README at the merge base are all kept, with no layer removed, retitled or renumbered.
- Dependency check: `depcheck: 25 roadmaps, 119 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on Suggested.lean finishes with no output (no declarations, so no `#check @name` probe), 4 s.
- Automatic checks re-run: the only hits in this folder are the TeX-brace notation of N01, all in added lines. The other open pull request changing this roadmap, #5417, edits one *Needs:* line of Layer 5 and merges cleanly.
- Downstream use: not run (review of a change; no headline statement is added or changed).

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII and GeometricSatakeAndFusion (scope and ownership on main), FunctionFieldArithmeticPartII (consumes §1.4), and SheafTheoreticSmithTheory §2.2 (colimit of complexes for C_p-equivariant schemes with coefficients k = F̄_p or W(k), a different object from §1.24). No roadmap on main or in the checked-out open pull requests defines hermitian or torus shtukas, Q̄_ℓ-coefficients on stacks, or primary parts of modules. The one shared object is with Mathlib (R01).

Source independence: changed passages only; the new and changed text was compared with 5 sources (LO-II, Sun, YZ-I, YZ, FYZ); the longest shared run is 7 words, forced phrases such as "bundle of rank n on X′ × S". Largest share of locators in the changed text: YZ, 6 of 18. Arrangement not compared, since no layer was added, removed or reordered.

Research link: §§1.24 and 2.4a supply the compact-support cohomology over truncations and the torus and hermitian shtukas used by Yun–Zhang's higher Gross–Zagier formulas (YZ-I 2017, YZ 2019) and Feng–Yun–Zhang's higher Siegel–Weil formula (FYZ 2024); Layer 5 is V. Lafforgue's global parametrization (VL). The line rests on the README's summary and References and on those sources.

## Not verifiable

- Sampled targets 0.10, 1.1, 1.10, 1.22, 3.3, 3.4, 3.6, 3.7, 3.13, 4.1, 5.12, 5.13, 7.3 and 7.9 lie in untouched text that the change does not affect. They were not re-checked in this review of the change; §3.8, which cites the changed §2.5, was.

Automatic checks set aside as false positives: the check of changes outside the roadmap folder flags the other roadmap folders that this pull request revises; each of those has a review of its own.

## Source issues

- **Error** in YZ at Remark 4.5, p. 43 (arXiv v2): the source says that under r ≡ #Σ_∞ mod 2 every pair (μ, μ_∞) admits a divisor meeting Definition 4.4, the balance (4.1) included; it should be: this holds for nonempty Σ_∞, while for empty Σ_∞ only μ with Σμ_i = 0 occur (r = 2, μ = (1,1) fails); affects a stated result.

## For the human reviewers

- none
