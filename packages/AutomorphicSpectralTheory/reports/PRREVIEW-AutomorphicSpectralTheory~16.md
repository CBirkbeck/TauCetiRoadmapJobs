# Review of AutomorphicSpectralTheory (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `6efc72c`. It checks the two new sections §4.21 (smooth kernels on compact quotients) and §4.22 (restriction to closed orbits), the new PseudodifferentialOperators supplier row and the new downstream-consumer sentence. Every statement, route step and Check was recomputed, and the four supplier sections cited were read on `main`. Accepted with no finding. There is one small correction: pull request #3027 adds a second PseudodifferentialOperators row to the same supplier table. There are also two format notes, none blocking, and nothing is left for a human to decide.

## C01 — Once pull request #3027 also merges, the supplier table has two PseudodifferentialOperators rows

Pull request #3027 also changes this README. At its head it adds a row "PseudodifferentialOperators | §6.1: properly supported parametrices …" for its §4.5a, between the AnalyticNumberTheoryPartI and AnalyticNumberTheoryPartII rows. This pull request adds its own PseudodifferentialOperators row after the AnalyticNumberTheoryPartII row (line 3757). The two edits do not conflict textually, so both rows survive the second merge, and a reader of the contracts finds the supplier split across two rows. The description names #4811 for three other READMEs but does not mention #3027 for this one. The fix: whichever of the two merges second gets `main` merged in and folds the rows into one ("§5.2 …; §5.3 …; §6.1 …; §6.2 …; §7.1 …"), keeping both clauses that say which section applies them.

## N01 — The orbit step in the route of §4.22 is a pinned Mathlib theorem, which the route and its *Needs:* line could name

The route (line 2553) proves that `Γ_H\H→[H]` is a homeomorphism "by the Baire category theorem". This is Mathlib's `isOpenMap_smul_of_sigmaCompact` (in `Mathlib.Topology.Algebra.Group.OpenMapping`): for a σ-compact group acting continuously and transitively on a Baire space, the orbit map is open. It applies to `H` acting on the compact orbit through `h·x=xh⁻¹`. Naming it on the *Needs:* line (line 2561) would tell an implementer that the step is already in the library.

## N02 — The Layer 4 Dependencies paragraph does not mention the elliptic theory that §§4.21–4.22 use

Line 2570 says only that "Compact quotient kernels use the measurable kernel and trace API". A clause such as "the smooth-kernel expansion and closed-orbit restriction of §§4.21–4.22 use the Sobolev and elliptic theory of PseudodifferentialOperators" would keep the paragraph in step with the new sections.

## Previous findings

The previous review read pull request #3027 at `e47c8ec`, not this pull request. It had no finding. Its C01 was about #3027's description, and its N01 was about the wording "there is `k`" in §4.5a. §4.5a exists only at #3027's head: not on `main`, and not at this head, whose Layer 4 goes from §4.5 to §4.6. Neither remark therefore applies to this head, and neither is carried over.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.21 `laplacian` (new) | unimodular `G`, frame `X_j` | `Δ_LB f=−Σ X_j²f+(Σ∇_{X_j}X_j)f`; `⟪Σ∇_{X_j}X_j,Z⟫=tr ad Z=0`; `⟨Δf,f⟩=‖f‖²+Σ‖R(X_j)f‖²≥‖f‖²` | holds | none |
| §4.21 route: volume | `R_g` pulls back `X₁*∧…∧X_d*` by `det Ad(g^{−1})` | `|det Ad|=1` ⇒ right-invariant density, equal to a constant times the quotient measure on each component | holds | none |
| §4.21 `sobolev_sup` (new) | `d_X≥1`; `d_X=0` | `‖f‖_{C^m}≲‖f‖_{W^{m+d,1}}≲‖f‖_{H^{m+d}}≲‖Δ^N f‖` for `2N≥m+d` (PDO §5.2 case `r=n`, §5.3, §7.1); `d=0`: `X` finite, `𝔤=0` | holds | none |
| §4.21 `eigenvalue_count` (new) | `ℝ/ℤ`; `d_X=0` | `‖Δ^{−N}‖_HS²=Σμ_a^{−2N}≤vol·‖Δ^{−N}‖²_{L²→C}`; `Σ(1+4π²n²)^{−2}<∞`; `d=0`: sum `=#X` | holds | none |
| §4.21 `kernel_expansion` (new) | conjugate-first `⟪,⟫` (README line 44) | `c_ab=μ_a^{−N}μ_b^{−N}⟪e_a⊗ē_b,(Δ^N⊗Δ^N)k⟫`; `Σ|c_ab|‖e_a‖_{C^m}‖e_b‖_{C^m}≤CΣ(μ_aμ_b)^{N₀−N'}<∞` | holds | none |
| §4.21 `P_iT_kP_j` kernel | `T_k e_b=Σ_a c_ab e_a` | kernel `Σ_{a∈V_i,b∈V_j}c_ab e_a(x)ē_b(y)` | holds | none |
| §4.21 Check 1 | `ℝ/ℤ`, `X₁=d/dx` | `μ_n=1+4π²n²`; `Σμ_n^{−s}<∞⇔2s>1`; `2N≥1⇒N=1` | true | none |
| §4.21 Check 2 | `k=f(x−y)` | `T_k e_n=∫f(t)e^{2πin(x−t)}dt=f̂(n)e_n`; `k_ij=0`, `i≠j` | true | none |
| §4.21 Check 3 | `f=dist(t,ℤ)` | `f̂(n)=((−1)^n−1)/(2π²n²)=−1/(π²n²)`, odd `n`; `‖∂_xk_nn‖_∞=2π|n|/(π²n²)=2/(π|n|)`; `Σ` diverges, `Σ1/(π²n²)` converges | true | none |
| §4.21 Check 4 | one quotient, vol 1, `k≡1` | `T_k f=⟪1,f⟫1`; the trivial class has multiplicity 1 (transitive `G`), so exactly one `V_i` is the constants | true | none |
| §4.22 orbit, stabilizer (new) | `x₀h=x₀⇔g₀hg₀⁻¹∈Γ` | stabilizer `H∩g₀⁻¹Γg₀`, discrete; closed ⇒ compact ⇒ cocompact; lattice ⇒ `H` unimodular | holds | none |
| §4.22 Sobolev bound (new) | `D` a product of at most `m` of the `R_H(Y_j)` | `|D(f|_[H])|≤C‖f‖_{C^m}`; `L²([H])≤vol^{1/2}·sup`; then `sobolev_sup` | holds | none |
| §4.22 Check 1 | `ℝ²/ℤ²`, `H=ℝ(1,0)` | `‖f_B‖²=(2B+1)^{−1}(2B+1)=1`; restriction `=(2B+1)^{1/2}`; `‖Δf_B‖²∼B⁴≥2B+1` | true | none |
| §4.22 Check 2 | `H=ℝ(1,√2)` | `{t:(t,t√2)∈ℤ²}={0}`; `∫_ℝ1=∞` | true | none |
| §4.22 Checks 3–4 | `H=1`; `H=G` | point evaluation bounded on `H^{2N}`, `2N≥d`, not on `L²` for `d≥1`; `G`: identity via `g₀⁻¹Γg₀\G≅Γ\G` | true | none |
| Supplier row (line 3757) | PDO §§5.2, 5.3, 6.2, 7.1 on `main` | §5.2: `W^(k,1)→C^l` at `r=n`; §5.3: `H^(k,p)=W^(k,p)`, `1<p<∞`; §6.2: distributional regularity; §7.1: self-adjoint `1+∇*∇`, compact inverse, smooth eigenbasis, `L^{s/2}:H^t→H^{t−s}` | as stated | none |
| Downstream sentence (line 3722) | consumer README at this head | QuantitativeOrbitMethod §9.2 *Needs:* cites §4.21 and §4.22; its contracts paraphrase both | true | none |
| Headline theorems (unchanged) | `analytic_fredholm`, `green_kernel_continuation` | `Suggested.lean` unchanged; elaborates, two `sorry` warnings | unchanged | none |

- Change read: §4.21 (statement, four API bullets, route, four Checks, *Needs:*), §4.22 (statement, route, four Checks, *Needs:*), the new supplier row, the new consumer sentence. The seeded sample (15 targets) falls entirely in untouched text the change does not affect. The README flags no locator as unverified. The new sections cite no external source; every step of their routes rests on a cited supplier section or is proved in the route.
- Supplier sections read on `main` (`dc82443`, equal to the merge base for this folder): PseudodifferentialOperators Conventions, §5.2, §5.3 (integer identification and embeddings), §6.2, §7.1.
- Library declarations opened at the pin: `isOpenMap_smul_of_sigmaCompact` in `Mathlib/Topology/Algebra/Group/OpenMapping.lean`. Mathlib has no unimodularity-from-a-lattice result; it is part of §4.22's own statement.
- Record: against the merge base the head removes no heading and adds two (§4.21, §4.22); 8 layers before and after; no id is renumbered; the ids 4.21 and 4.22 were unused.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`. PseudodifferentialOperators is on `main` and earlier in the merge order. Nothing in its §§5.2–7.1 *Needs:* lines leads back to this roadmap.
- `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42, 84), nothing else. The file is unchanged by this pull request. A scratch copy with `#check @analytic_fredholm` elaborates the same way.
- Automatic checks: all pass. A rerun without the pull request's folder list flags only changes outside the folder, namely the 36 other folders that are this pull request's own. `git diff` shows nothing outside them.
- Other open pull requests that change this roadmap: #3027 (C01). In this file its edits and this pull request's are separated by an unchanged row, so they do not conflict. No id cited here is dropped by an open pull request, and this change drops none.
- Downstream use (interface only; the change adds no headline): QuantitativeOrbitMethod §9.2 Parseval and weak Weyl bound. Kernel expansion on the fixed-level quotients, including finite unions → §4.21. Restriction to `[H]` with derivatives along `H` → §4.22. Polynomial count of constituents by infinitesimal character → the consumer's own declared `gap:polynomial-eigenvalue-count`, which `eigenvalue_count` (Laplace eigenvalues) does not claim to close.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison (main), plus SpectralManifolds §7.6 and NoncompactQuantumSymmetry M0 for the new objects. SpectralManifolds §7.6 is a leading Weyl law for Dirac-type operators, not the crude Laplace bound here. NoncompactQuantumSymmetry M0 owns essential self-adjointness of the Nelson operator in every unitary representation, while `laplacian` adds the compact inverse on `L²(X)` by another route. Nothing is shared: AutomorphicSpectralTheory owns §§4.21–4.22.

Source independence: changed passages only. §§4.21–4.22, the supplier row and the consumer sentence cite no source. Their wording was set beside PseudodifferentialOperators §§5.2–7.1 and the consumer's contracts (QuantitativeOrbitMethod README lines 1507–1511), which they paraphrase, not copy. The largest share is Yu22, with 67 of 363 bracketed source mentions. No layer was added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used for Yu's count of ℓ-adic local systems (Yu 2018). §§4.21–4.22 feed Nelson–Venkatesh's orbit-method period asymptotics through QuantitativeOrbitMethod §9.2. This rests on the README's overview and Downstream consumers and on the consumer's README.

## Not verifiable

- none

Automatic checks set aside as false positives: on my rerun, the check for changes outside the folder lists the 36 other roadmap folders this pull request carries as its own. The citation resolver reports six Lean names as found nowhere, all in untouched text: four declared in `Suggested.lean` inside nested namespaces, and two proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
