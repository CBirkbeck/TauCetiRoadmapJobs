# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #6711 at 4ea318e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 184 changed lines since `4600424`. I checked the five new sections (§§1.23–1.25, 2.4a and 3.2a) at every locator against Laszlo–Olsson II, Sun, Yun–Zhang I and II and Feng–Yun–Zhang, and recomputed every new Check; I also checked the new erratum E9 (it is correct), the edits to §§1.4, 2.5 and 5.7, the new supplier citations, the Mathlib and Tau Ceti names of §3.2a at the pin, and the pull request's text. There is no finding; one small correction asks Check 3 of §1.25 to add the boundedness condition that the Laszlo–Olsson endomorphism ring carries, there are no format notes, and nothing is left for a human to decide.

## C01 — Check 3 of §1.25 describes the endomorphisms in the Laszlo–Olsson category as every family with entries in one finite extension, but they must also be bounded

The Check at line 857 says that the 2-colimit formed on all of `⊔_{n≥1} Spec k` gives the constant sheaf "only the endomorphisms `Hom_{Q_ℓ}(Q_ℓ, Q_ℓ) ⊗_{Q_ℓ} Q̄_ℓ`, families whose entries all lie in one finite extension of Q_ℓ". The appositive reads as a description of that ring, and as a description it is too large. In the Verdier quotient of Laszlo–Olsson II, Remark 3.21, a map s into the constant sheaf whose cone lies in the torsion subcategory is dominated by multiplication by a single power ℓ^N, because H⁰ of the cone is killed by one power of ℓ. So `Hom_{Q_ℓ}(Q_ℓ, Q_ℓ) = (∏_n Z_ℓ)[1/ℓ]` and, after tensoring, one gets the bounded families with entries in a common finite E, that is `∪_E (∏_n O_E)[1/λ]`. For example the family (ℓ^{−n})_n, with all entries in Q_ℓ, is not an endomorphism there.

The Check's conclusion is unaffected. The repair is to describe the ring as "the bounded families `(∏_n O_E)[1/λ]` with entries in one finite extension E". The family (ℓ^{−n}) could then be named as a second endomorphism that the family category has and this category lacks. This is the same boundedness that the first Check of §1.24 (line 825) already handles by leaving E out.

## Verified sound

| statement | instances tried | values computed (README side / source or computation side) | result |
|---|---|---|---|
| 1.23 standard heart of D_c(𝒳,Λ) | LO-II Def. 3.1 and p. 6; Sun Rem. 2.2.1(i) | heart = constructible Λ-sheaves / LO: λ-modules mod almost-zero; Sun: Λ-adic sheaves (finite type) | agrees |
| 1.23 Hom formula for E ⊂ E′ | [E′:E]=d, adjunction | Hom(K⊗E′, L⊗E′) / Hom_E(K, L^{⊕d}) = Hom_E(K,L)⊗_E E′ | agrees |
| 1.23 Check 1, B C₂ | E vs O_E/λ, ℓ=2 | sign ≇ trivial over E (−1≠1) / equal over O_E/λ (−1=1) | true |
| 1.23 Check 2 | O_E/λ ⊗^L O_E/λ^n, resolve by λ^n | H^{−1}=O_E/λ, H⁰=O_E/λ, n≥1 / same | true |
| 1.24 definition, f_𝒰 finite type | 𝒰 qc, 𝒴 qs | f_𝒰 qc, locally finite type / Stacks: qc source to qs target is qc | sound |
| 1.24 localization, cofinality | 𝒰∩𝒵, 𝒰∩𝒪 | qc since \|𝒰\| Noetherian / atlas image of Noetherian affine; cofinal both sides | sound |
| 1.24 Check 1 | ⊔_ℕ Spec k̄ | H⁰_c=⊕Λ, H⁰=∏Λ for O_E/λ^s, O_E / colimit vs limit; E correctly excluded | true |
| 1.24 Check 2 | 𝒫_{P¹}, quotient by ⟨O(a)⟩ | H^{−2i}_c(BG_m)=Q_ℓ(i) by duality, dim −1 / Σ_{i≥1} a q^{−i}=a/(q−1)= a·#BG_m(F_q) | true |
| 1.25 quasi-compact 2-colimit | Sun §2.3, LO-II Rem. 3.21 | Hom = Hom_E⊗Q̄_ℓ / Sun 2-colim over E_λ | agrees |
| 1.25 Remark, non-locality | O_E/λ^n on copy n | nonzero in LO quotient (no single λ^N kills) / 0 on each qc open; LO say "not local" | true |
| 1.25 Check 2 | Frobenius 1+ℓ^{1/n} | unit, degree n by Eisenstein x^n−ℓ / no finite E contains all traces | true |
| 1.25 Check 3 | ⊔ Spec k̄, ℓ^{1/n} | family ring ∏Q̄_ℓ; LO ring bounded families in one E / conclusion true; gloss too wide (C01) | C01 |
| 1.25 ⊔ decomposition | qc open meets finitely many 𝒳_α | product of families / common field of definition for finitely many objects | true |
| 2.4a hermitian degree | 𝓛=O, ω_X; trivial cover | deg 𝓕 = n·deg 𝓛 = n(2g−2) for ω / from 𝓕 ≅ σ*𝓕^∨⊗ν*𝓛 | true |
| 2.4a form convention | FYZ §1.3, Def. 6.1 | 𝓛=ω_X, O-dual / FYZ dual Hom(𝓕,ω_{X′}); ν*ω_X=ω_{X′} étale | agrees |
| 2.4a step determined by lower half | 𝓕^♯/𝓕^♭ length 2 | parts on disjoint Γ_{x′}, Γ_{σx′} / FYZ Lemma 6.9 proof, P^{n−1}-fibres | sound |
| 2.4a Check n=1 | twist Γ_{σx′}−Γ_{x′} | 𝓕_i⊗σ*𝓕_i unchanged (σ*Γ_{σx′}=Γ_{x′}) / form extends | true |
| 2.4a Check trivial cover | X′=X⊔X | legs balanced, r even / FYZ §12.3: Sht^μ_{GL_n}, Σμ_i=0; Lemma 6.7 | true |
| 2.4a torus Check, P¹/F₃ | F₉/F₃, r=0 | Aut(chain)=F₉^× (u=v³,v=u³), 8 / quotient F₉^×/F₃^× order 4; by Z alone order 8 | true |
| 2.4a balance | Σ′_∞ empty, single leg | Σμ_i=Σc; r≡#Σ_∞ mod 2 for YZ types / YZ (4.1), (3.18) | true |
| 2.4a Check, extra legs | c^{(1)}=ε | L_{r+s}→τL_0, signs (μ,−ε) / YZ §4.1.5, ~μ=(μ,−μ_∞) | agrees |
| 2.4a type change by a^{(i)}_x | Lang on Pic⁰, unit u·v^{q−1} | A deg 0, ν*A = Σa(Γ_{x′(i)}+Γ_{x′(i+deg x)}) / YZ Lemma 4.1 | sound |
| 3.2a definition | Mathlib PrimaryComponent.lean | ⨆ n, torsionBySet A M ↑(I^n) / README same, n=0 term is 0 | agrees |
| 3.2a Check 1 | E[t], 𝔪=(t) | M[𝔪^∞]=0 / localization E[t]_(t) ≠ 0 | true |
| 3.2a Check 2 | E[t₁,t₂,…]/J | t_n^n ∈ 𝔪^n, ∉ J (monomial ideal) / 1 ∉ M[𝔪^∞], yet each t_i nilpotent | true |
| 3.2a Check 3 | shift on E^ℤ, char 0 | (z−c)^m g = c^{k+m}Δ^m p / k c^k killed by (z−c)², not z−c | true |
| 3.2a base change E′ ⊂ E″ | free E″ over E′, componentwise | M″[𝔪″^n] = M′[𝔪′^n]⊗E″ / holds for all M, no finiteness | true |
| 2.5 identification with 1.24 | HN truncations | qc exhaustion ⇒ cofinal / §2.2: increasing open exhaustion, qc members | sound |
| 5.7 B-character spaces | finite-dim commutative B | generalized χ-eigenspace of 3.2a / VL Notation 10.5 decomposition | consistent |
| E9 (YZ Rem. 4.5) | Σ_∞=∅, r=2, μ=(1,1) | 𝒟′_∞=0, (4.1) needs Σμ_i=0, fails / parity r≡0 holds | erratum correct |
| 1.4 (sampled, remark added) | LO-II Thms 7.5, 7.7, 11.4, 12.1, §9; Sun Thm 1.1, 4.2, §5 | pp. 20, 23, 30, 31, 25; 2, 29, 37 / texts at those pages | locators correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.24 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | stacks, `Stacks.points`, quasi-compactness, locally Noetherian atlas |
| 1.24, 1.25 | Mathlib `CategoryTheory.Ind` | yes | yes | `Mathlib/CategoryTheory/Limits/Indization/Category.lean` |
| 1.25 | EtaleCohomologyFoundations §F.4.3 | yes | yes | `ℚ̄_ℓ,X` locally valued in finite E; lisse and constructible module objects |
| 1.25 | EtaleCohomologyFoundations §F.4.5 | yes | yes | D^b_c(X,Q̄_ℓ) = 2-colimit over E for topologically Noetherian X |
| 1.25 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | open substacks, quasi-compactness |
| 2.4a | SchemeAndStackFoundations §1.1 | yes | yes | descent of quasi-coherent modules |
| 2.4a | SchemeAndStackFoundations §§1.18–1.21 | yes | yes | stackification, quotient stacks |
| 2.4a | SchemeAndStackFoundations §§3.3–3.4, 3.7 | yes | yes | degrees on curves, Picard groupoids, Picard stack, `aut_eq_units`, `isGerbe` |
| 2.4a | AlgebraicVectorBundles §1.2 | yes | yes | strong monoidal pullback; label L0A in the contract resolves to Layer 1 |
| 2.4a | AlgebraicVectorBundles §2.2 | yes | yes | base change of internal Hom |
| 1.24, Scope | WeilConjectures §1.8 | yes | yes | compact supports of separated finite-type DM stacks, finite E/Q_ℓ |
| 1.24, Scope | DeligneWeightsAndPurity §8.24 | yes | yes | stack clause: rational DM coefficient descent |
| 1.24 | SheafTheoreticSmithTheory §2.2 | yes | yes | colimit over qc opens, separably closed F, own coefficients (comparison only) |
| 1.4 | DeligneWeightsAndPurity §8.24 | yes | yes | stack clause: rational constructible étale coefficients on finite-type DM stacks over F_q, with atlas descent, refinement, pullback, Frobenius, finiteness; BC₂ Check agrees |
| 1.4 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7, F.10.1–F.10.5 | yes | yes | torsion scheme theory: constructible sheaves, Tate twists, derived categories, base change, Rf_!, Künneth, Frobenius descent, traces; adic passage is §1.4's own |
| 1.4 | EtaleDualityAndPerverseSheaves §0.5; §§2.4, 2.10, 2.12 | yes | yes | global Verdier duality; §2.4 (headed torsion coefficients and descent) holds the middle perverse t-structure, étale local; IC complexes; semismall pushforward |
| 1.4 | SchemeAndStackFoundations §§1.1, 1.15–1.16, 1.18–1.21 | yes | yes | descent, torsors, contracted products, stacks in groupoids, algebraic and DM stacks, inertia, quotient stacks |
| 2.5 | EtaleCohomologyFoundations §§F.0.1, F.0.3, F.1, F.2.1–F.2.7 | yes | yes | constructible coefficients and base change for f_! on atlas charts, compact support; the item is unchanged by this pull request |
| 2.5 | EtaleDualityAndPerverseSheaves §§2.4, 2.10, 2.12 | yes | yes | perverse t-structure and intersection complexes for the relative-perverse normalization; semismall pushforward |
| 5.7 | FunctionFieldArithmetic §6.4 | yes | yes | C_cusp(G,U,Ξ;R) finite-dimensional over a field, every connected reductive G and compact open U; gives finite-dimensionality of B |
| 3.2a, Layer 3 | Mathlib `Ideal.primaryComponent`, `_mem`, `_map_mem`, `.map`, `.map_ker_eq`, `Submodule.torsionBySet_le_torsionBySet_pow`, `localCohomology`, `ModuleCat.of`, `Module.End.maxGenEigenspace` | yes | yes | all at the pin, files as stated |
| 3.2a, Layer 3 | Tau Ceti `localCohomology.degreeZeroToModule`, `_naturality`, `_injective`, `range_hom_degreeZeroToModule`, `Ideal.mem_primaryComponent_span_iff` | yes | yes | image is `Ideal.primaryComponent M J`; span criterion for a finite set |

- Source locators checked against the text: 24 (LO-II 3, Sun 3, YZ-I 4, YZ 9, FYZ 5) in the changed text, plus 8 locators of §1.4 (LO-II 5, Sun 3).
- Library declarations opened at the pin: 10 Mathlib (`Mathlib/Algebra/Module/Torsion/PrimaryComponent.lean`, `.../Torsion/Basic.lean`, `.../Homology/LocalCohomology.lean`, `.../ModuleCat/Basic.lean`, `.../Eigenspace/Basic.lean`, `.../Indization/Category.lean`) and 5 Tau Ceti (`TauCeti/Algebra/Homology/LocalCohomology/DegreeZero.lean`, `TauCeti/Algebra/Module/Torsion/PrimaryComponent.lean`). The pin line matches `lake-manifest.json`.
- Cross-roadmap citations resolved on main: 19, all found and all stating what is used.
- Dependency check: `depcheck: 37 roadmaps, 161 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file is unchanged and has no declarations, so there was nothing to `#check` or probe.
- The worker's automatic checks all passed, and nothing was changed outside the folder.
- Record: the head keeps every layer and item of the merge-base README with its id and subject, and no other roadmap cites the new ids. The README is byte-identical to its version at #6292. #5417 and #6292 both merge cleanly with this head.
- Downstream-use check: not run, as this review covers only the change. The new sections add no headline theorem, and `Suggested.lean`'s list of statements that cannot be stated is unchanged and still accurate.

Overlap check: read HeckeStacksAndLocalShtukas (main and #4629, #4856, #5417), GlobalShtukasAndFunctionFieldLanglandsPartII (main and #5417) and EndoscopicTransferAndUnitaryTraceComparison (main and #4856). None of them shares an object with the new sections. Hermitian and torus shtukas, compact supports on stacks locally of finite type and Q̄_ℓ-families on stacks are owned only here. Searches of main and of the open heads found no other owner, and FunctionFieldArithmetic uses FYZ only for the analytic side. Ownership against open pull requests was checked with the roadmap search over every open head.

Source independence: 11 passages compared with 6 sources (LO-II p. 6 and Rem. 3.21, Sun §2.3, YZ-I §§5.2.1, 5.4, 7.1.3 and p. 70, YZ §4.1.3 and Rem. 4.5, FYZ Defs 6.1, 6.3, 6.6, Mathlib's `primaryComponent` docstring): none shared beyond forced formulas. The largest share is VL, with 54 of 147 bracketed citations. No layer was added, removed or reordered, so the contents were not compared. The changed passages cite LO-II, Sun, YZ-I and YZ three times each and FYZ once.

Research link: §§1.23–1.25 give the ℓ-adic formalism (compact supports over quasi-compact opens, Q̄_ℓ-coefficients) that Yun–Zhang (2017, 2019) and Feng–Yun–Zhang (2024) use for shtuka cohomology. §2.4a defines the hermitian shtukas of the higher Siegel–Weil formula (FYZ, 2024) and the torus shtukas of the Heegner–Drinfeld cycles (YZ, 2017, 2019). Basis: the README's sources and those texts.

## Not verifiable

- Nothing: every source the changed text cites is in the sources cache, FYZ arXiv:2103.11514v4 included.

## Source issues

- **Error** in YZ at Remark 4.5, p. 43 (arXiv v2): the source says that under the parity condition (3.18) a divisor meeting Definition 4.4 exists for every (μ, μ_∞); it should be restricted to nonempty Σ_∞, since for Σ_∞ = ∅ the balance (4.1) forces Σμ_i = 0; affects a stated result.

## For the human reviewers

- none
