# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #6711 at 4ea318e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 184 changed lines since `4600424`. I recomputed every Check of the five new sections (§§1.23–1.25, 2.4a, 3.2a), reread the edits to §§1.4, 2.5 and 5.7 and the erratum E9, opened the cited Mathlib and Tau Ceti declarations at the pin, resolved every supplier citation of the changed sections on `main`, and checked the locators of the sampled sections 1.25, 2.5 and 3.2a and of §2.4a against Laszlo–Olsson II, Sun, Yun–Zhang I and II and Feng–Yun–Zhang. There is no finding. Two small corrections, neither blocking: the gloss in Check 3 of §1.25 (carried over from the previous review, which raised no finding; the head is unchanged), and the description, which predates the merge of #6292. One point is left to the human reviewers: `main` already carries this text, so the merge changes nothing in the folder.

## C01 — Check 3 of §1.25 glosses the endomorphism ring of the Laszlo–Olsson category as all families with entries in one finite extension; they are the bounded ones

In the third Check of §1.25 (line 857) the 2-colimit formed on all of `⊔_{n≥1} Spec k` is said to give the constant sheaf "only the endomorphisms `Hom_{Q_ℓ}(Q_ℓ, Q_ℓ) ⊗_{Q_ℓ} Q̄_ℓ`, families whose entries all lie in one finite extension of Q_ℓ". Read as a description of that ring, the apposition is too large. In the quotient of LO-II, Remark 3.21, a subobject of the constant Z_ℓ-sheaf with cokernel in the torsion subcategory contains ℓ^N times it for one N, so `Hom_{Q_ℓ}(Q_ℓ, Q_ℓ) = (∏_n Z_ℓ)[1/ℓ]`, and after the tensor product one gets `∪_E (∏_n O_E)[1/λ]`: the family (ℓ^{−n})_n has all entries in Q_ℓ and is not among them.

The conclusion of the Check (the family (ℓ^{1/n}) is missing) is unaffected. Writing "the bounded families `(∏_n O_E)[1/λ]` with entries in one finite extension E" makes the sentence exact; (ℓ^{−n})_n could be named as a second endomorphism the family category has and that one lacks.

## C02 — The description speaks of #6292 as still open, but #6292 has merged and `main` already has this README

The description says "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries this file", and presents the five sections as an addition to the roadmap. On `main` (commit `7c87638`, which merged #6292 on 2026-12-16) the folder's README already has §§1.23–1.25, 2.4a and 3.2a, and the folder at this head is byte-identical to the folder on `main` (`git diff origin/main HEAD` on the folder is empty; only the comparison with the merge base `4600424` shows the 184 lines). A reader of the description expects a change that the merge will not make.

The text that would be right: "#6292 has merged and `main` carries these five sections with the same text; against the present `main` this pull request changes nothing in the folder." The "Checks run" sentence ("the reader's graph gains the five sections") holds only against the merge base and would say so.

## Verified sound

| statement | instances tried | values computed (README side / source or computation side) | result |
|---|---|---|---|
| 1.23 Hom formula, E ⊂ E′ | [E′:E] = d, restriction of scalars | Hom(K⊗E′, L⊗E′) / Hom_E(K, L^{⊕d}) = Hom_E(K,L)⊗E′ | agrees |
| 1.23 Check, B C₂ | E; O_E/λ with ℓ = 2 | sign ≠ trivial (−1 ≠ 1 in E) / equal in characteristic 2 | true |
| 1.23 Check, O_E/λ | resolve O_E/λ^n by λ^n | Tor₁ = Tor₀ = O_E/λ for n ≥ 1 / same | true |
| 1.24 f_𝒰 of finite type | 𝒰 quasi-compact, 𝒴 quasi-separated | quasi-compact morphism, locally of finite type / finite type | sound |
| 1.24 localization, cofinality | 𝒰∩𝒵, 𝒰∩𝒪 | quasi-compact (\|𝒰\| Noetherian); a quasi-compact open of 𝒵 lies in finitely many 𝒰∩𝒵 | sound |
| 1.24 Check, ⊔_ℕ Spec k | Λ torsion or O_E | H⁰_c = ⊕Λ (colimit) / H⁰ = ∏Λ (limit); E rightly left out | true |
| 1.24 Check, Pic of P¹ | B G_m, dimension −1 | H_c^{−2i} = Q_ℓ(i), i ≥ 1; Σ a·q^{−i} = a/(q−1) / a·#B G_m(F_q) = a/(q−1) | true |
| 1.25 quasi-compact 2-colimit (sampled) | K, L over E | Hom_E(K,L)⊗Q̄_ℓ / LO-II Rem. 3.21 p. 16, Sun §2.3 p. 6; EtaleCohomologyFoundations §F.4.5 same 2-colimit | agrees |
| 1.25 Remark, non-locality | O_E/λ^n on copy n | no single λ^N kills it: nonzero / zero on each finite union; LO-II says the condition is not local | true |
| 1.25 Check 2 | Frobenius 1 + ℓ^{1/n} | unit; x^n − ℓ Eisenstein, degree n / unbounded degrees, no common E | true |
| 1.25 Check 3 | constant sheaf on ⊔ Spec k | family ring ∏Q̄_ℓ, H⁰_c = ⊕Q̄_ℓ / LO ring = bounded families in one E | conclusion true; gloss C01 |
| 2.4a degree of a hermitian bundle | 𝓛 = O, ω_X | deg 𝓕 = −deg 𝓕 + 2n·deg 𝓛 ⇒ n·deg 𝓛; n(2g−2) | true |
| 2.4a step | FYZ Def. 6.3, Rem. 6.4 | cokernels on Γ_{x′}, Γ_{σ(x′)} / FYZ line 1854: same sides | agrees |
| 2.4a Check, n = 1 | twist Γ_{σ(x′)} − Γ_{x′} | σ^∗Γ_{σ(x′)} = Γ_{x′}, so 𝓕_i ⊗ σ^∗𝓕_i unchanged | true |
| 2.4a Check, trivial cover | leg on copy 1 or 2 | 𝓕^{(1)} drops or rises by one; deg τ𝓕 = deg 𝓕 ⇒ equal counts, r even / FYZ Lemma 6.7 | true |
| 2.4a Check, P¹ over F₃ | r = 0, S = Spec F̄₃ | (u, v) with u = v³, v = u³: F₉^×, order 8 / quotient by F₃^×: order 4 = #T(F₃) | true |
| 2.4a inert points | σ on κ_{x′} | σ = Frob^{deg x}, so σ∘x′^{(i)} = x′^{(i+deg x)}; ν^∗A = Σ a(Γ_{x′^{(i)}} + Γ_{x′^{(i+deg x)}}) | true |
| 2.4a type change | two balanced types | 2Σa = 0 ⇒ deg A = 0; Lang on Pic⁰; ambiguity u ↦ u·v^{q−1} | sound |
| 2.4a Check, extra legs | c^{(1)} = ε | L_{r+s} = L_r(−D′_c) → τL_0, signs (μ, −ε) | true |
| E9 (YZ Rem. 4.5) | Σ_∞ = ∅, r = 2, μ = (1,1) | parity holds, balance needs Σμ_i = 0, fails / YZ line 2705 asserts existence always | erratum correct |
| 3.2a definition (sampled) | Mathlib `Ideal.primaryComponent` | `⨆ i, torsionBySet A M ↑(I ^ i)` / README the same; YZ-I intro: union of the M[𝔪^i] | agrees |
| 3.2a Check 2 | E[t₁, t₂, …]/J | t_n^n ∈ 𝔪^n, not in the monomial ideal J / each element nilpotent on 1 | true |
| 3.2a Check 3 | shift on E^ℤ | (z−c)g = c^{k+1}Δp; Δ^m p = 0 ⇔ p polynomial (char 0) | true |
| 3.2a base change E′ ⊂ E″ | basis of E″ over E′ | a·Σ m_j⊗e_j = 0 ⇔ every a·m_j = 0; no finiteness needed | true |
| 3.2a finite generation bullet | A = E[a₁..a_k], χ to E | ker χ = (a_i − χ(a_i)); Tau Ceti span criterion applies | true |
| 2.5 (sampled) identification with 1.24 | HN truncations | quasi-compact open exhaustion ⇒ cofinal; base quasi-compact | sound |
| 5.7 B-character spaces | B finite-dimensional, split | generalized χ-eigenspace of 3.2a = intersection of `maxGenEigenspace` | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §§1.1, 1.15–1.16, 1.18–1.21 | yes | yes | descent; torsors and contracted products; stacks, algebraic and Deligne–Mumford stacks, inertia, quotient stacks |
| 1.4 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7 | yes | yes | constructible coefficients, Tate twists, derived sheaves, base change, compact support, Künneth, on schemes |
| 1.4 | EtaleCohomologyFoundations §§F.10.1–F.10.5 | yes | yes | finite-field descent, Frobenius comparison, traces, on schemes |
| 1.4 | EtaleDualityAndPerverseSheaves §0.5 | yes | yes | global Verdier and Poincaré duality on schemes |
| 1.4 | EtaleDualityAndPerverseSheaves §§2.4, 2.10, 2.12 | yes | yes | §2.4 defines the middle perverse t-structure; intersection complexes; semismall and small maps |
| 1.4 | DeligneWeightsAndPurity §8.24 | yes | yes | stack clause: rational étale coefficients of finite-type DM stacks over F_q by descent, with atlas refinement, pullback, Frobenius, finiteness |
| 1.24 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | stacks, algebraic stacks, presentations, quotient stacks |
| 1.24 | WeilConjectures §1.8 | yes | yes | compact supports of separated finite-type DM stacks, by descent from §8.24 (comparison) |
| 1.24 | DeligneWeightsAndPurity §8.24 | yes | yes | stack clause: rational étale cohomology of DM stacks |
| 1.24 | SheafTheoreticSmithTheory §2.2 | yes | yes | colimit over quasi-compact opens with extension by zero (comparison) |
| 1.24, 1.25 | Mathlib `CategoryTheory.Ind` | yes | yes | `Mathlib/CategoryTheory/Limits/Indization/Category.lean` |
| 1.25 | EtaleCohomologyFoundations §F.4.3 | yes | yes | `ℚ̄_ℓ,X`, maps locally valued in a finite extension; lisse and constructible module objects |
| 1.25 | EtaleCohomologyFoundations §F.4.5 | yes | yes | D^b_c(X, Q̄_ℓ) as the 2-colimit, X topologically Noetherian |
| 1.25 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | as for 1.24 |
| 2.4a | SchemeAndStackFoundations §1.1, §§1.18–1.21 | yes | yes | descent; stackification, quotient stacks |
| 2.4a | SchemeAndStackFoundations §§3.3–3.4, 3.7 | yes | yes | degrees on curves, Picard groupoids, Picard stacks |
| 2.4a | AlgebraicVectorBundles §§1.2, 2.2 | yes | yes | strong monoidal pullback; base change of internal Hom |
| 2.5 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7; EtaleDualityAndPerverseSheaves §§2.4, 2.10, 2.12 | yes | yes | unchanged by this pull request |
| 5.7 | FunctionFieldArithmetic §6.4 | yes | yes | finiteness of the fixed-level cusp module; unchanged |
| 3.2a | Mathlib `Ideal.primaryComponent`, `_mem`, `_map_mem`, `.map`, `.map_ker_eq`, `Submodule.torsionBySet_le_torsionBySet_pow`, `localCohomology`, `Module.End.maxGenEigenspace` | yes | yes | files as the README states |
| 3.2a | Tau Ceti `localCohomology.degreeZeroToModule`, `_naturality`, `_injective`, `range_hom_degreeZeroToModule`, `Ideal.mem_primaryComponent_span_iff` | yes | yes | `TauCeti/Algebra/Homology/LocalCohomology/DegreeZero.lean`, `TauCeti/Algebra/Module/Torsion/PrimaryComponent.lean` |

- Source locators checked against the text: 11 (LO-II Rem. 3.21 p. 16, line 509; Sun §2.1 p. 5, Rem. 2.2.1 and §2.3 p. 6, lines 223–268; YZ §3.3.3 p. 28, Rem. 4.5 p. 43, §7.3.1 p. 81; YZ-I §7.1.3 p. 56, §7.5 pp. 69–70; FYZ Def. 6.3 and Rem. 6.4 p. 38, Lemmas 6.7 and 6.9 p. 39).
- Library declarations opened at the pin: 8 Mathlib and 5 Tau Ceti, all present under the names and files the README gives; the README's pin line equals the manifest's (`9a422c5…`, `f98bd9c…`).
- Cross-roadmap citations of the changed sections resolved on `main`: the rows above, all found.
- Dependency check: `depcheck: 39 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with no output; the file (34 lines, a docstring and no declaration) is unchanged, so there was nothing to `#check` or probe.
- The automatic checks all passed; nothing outside the folder differs from the merge base on this branch's own account, and the folder equals `main`'s.
- Record: no layer or item of the merge-base README is removed or retitled; the five new headings take new ids.
- Previous review: it raised no finding; its one small correction (C01 here) is not repaired, the head being the same.

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII and EndoscopicTransferAndUnitaryTraceComparison on main; nothing shared with the five new sections (hermitian and torus shtukas, compact supports on stacks locally of finite type and Q̄_ℓ-families on stacks are named in no other README on main; WeilConjectures §1.8 and SheafTheoreticSmithTheory §2.2 own different cases and are cited as such). The open pull request #5417 that touches this folder merges cleanly. Ownership against the other open pull requests was checked by a search of their heads for the new objects, which returned only copies of this folder.

Source independence: changed passages only; 6 passages compared with 5 sources (LO-II Rem. 3.21 against the Remark of §1.25, YZ Rem. 4.5 against E9, YZ-I §1 and §7.5 against §3.2a, FYZ Def. 6.3 against §2.4a, Mathlib's `primaryComponent` docstring against §3.2a), none shared beyond forced formulas; largest share VL, 54 of 147 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: §§1.23–1.25 supply the ℓ-adic formalism (compact supports over quasi-compact opens, Q̄_ℓ-coefficients) in which Yun–Zhang (2017, 2019) state shtuka cohomology; §2.4a defines the hermitian shtukas of Feng–Yun–Zhang (2024) and the torus shtukas of the Heegner–Drinfeld cycles of Yun–Zhang. Basis: the README's sources, read at the locators above.

## Not verifiable

- Nothing: every source the changed text cites was read.

## Source issues

- **Error** in YZ at Remark 4.5, p. 43 (arXiv v2): the source says that under the parity condition (3.18) a divisor satisfying Definition 4.4 exists for every (μ, μ_∞); it should be restricted to nonempty Σ_∞, since for Σ_∞ = ∅ the balance (4.1) forces Σμ_i = 0; affects a stated result.

## For the human reviewers

- `main` already contains this folder byte for byte (the five sections arrived with #6292, commit `7c87638`); merging this pull request changes nothing in the folder. Whether to close it instead is yours to decide.
