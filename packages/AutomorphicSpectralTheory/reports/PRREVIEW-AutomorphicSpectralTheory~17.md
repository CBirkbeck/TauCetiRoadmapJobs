# Review of AutomorphicSpectralTheory (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `6efc72c`. It checks the two new sections §4.21 (smooth kernels on compact quotients) and §4.22 (restriction to closed orbits), the new PseudodifferentialOperators supplier row and the new downstream-consumer sentence; the folder is identical to the head the previous review read, and every statement, route step and Check was recomputed and the four cited supplier sections read again on `main`. Accepted with no finding. There is one small correction (pull request #3027 adds a second PseudodifferentialOperators row to the same supplier table, and the description does not say so) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — Once pull request #3027 also merges, the supplier table has two PseudodifferentialOperators rows

Pull request #3027 also changes this README: at its head it adds a row "PseudodifferentialOperators | §6.1: properly supported parametrices …" for its §4.5a, placed before the AnalyticNumberTheoryPartII row. This pull request adds its own PseudodifferentialOperators row after the AnalyticNumberTheoryPartII row (line 3757). The two edits are separated by an unchanged row, so both survive the second merge and a reader of the contracts finds one supplier split across two rows. The description lists #4811, #4352 and #4629 as other pull requests editing its READMEs, but not #3027 for this one. The fix: add a sentence to the description, and whichever of the two merges second folds the rows into one ("§5.2 …; §5.3 …; §6.1 …; §6.2 …; §7.1 …"), keeping both clauses that say which section applies them.

## N01 — The orbit step in the route of §4.22 is a pinned Mathlib theorem that the route could name

The route (line 2553) obtains the homeomorphism `Γ_H\H→[H]` "by the Baire category theorem". That step is Mathlib's `isOpenMap_smul_of_sigmaCompact` (`Mathlib.Topology.Algebra.Group.OpenMapping`), applied to `H` acting transitively on the compact orbit through `h·x=xh⁻¹`. Naming it on the *Needs:* line (line 2561) would tell an implementer the step is already in the library.

## N02 — The Layer 4 Dependencies paragraph does not mention the elliptic theory that §§4.21–4.22 use

Line 2570 says only "Compact quotient kernels use the measurable kernel and trace API". A clause such as "the smooth-kernel expansion and closed-orbit restriction of §§4.21–4.22 use the Sobolev and elliptic theory of PseudodifferentialOperators §§5.2, 5.3, 6.2 and 7.1" would keep the paragraph in step with the new sections.

## Previous findings

The previous review (at `34bb553`) had no finding. Its small correction C01 and its format notes N01 and N02 concern text this head leaves as it was (the folder is identical at both heads), so all three are not repaired and are carried above under the same numbers: the supplier row at line 3757 with no mention of #3027 in the description; "by the Baire category theorem" at line 2553; "Compact quotient kernels use the measurable kernel and trace API" at line 2570.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.21 `laplacian` | unimodular `G`, orthonormal frame `X_j` | `Δ_LB=−ΣX_j²+Σ∇_{X_j}X_j`; `⟪Σ∇_{X_j}X_j,Z⟫=±tr ad Z=0`; `⟪Δf,f⟫=‖f‖²+Σ‖R(X_j)f‖²≥‖f‖²` | holds | none |
| §4.21 `Δ` commutes with `P_i` | `ΣX_j²` not `Ad`-invariant | `P_i` commutes with each `R(Y)` on smooth vectors, so with `Δ`; then `Δ⁻¹P_if=P_iΔ⁻¹f` by density | holds | none |
| §4.21 `sobolev_sup` | `ℝ/ℤ`, `m=0`, `N=1`; `d_X=0` | `sup|f|≤Σ|f̂(n)|≤(Σμ_n^{−2})^{1/2}‖Δf‖`; chain `C^m←W^{m+d,1}←H^{m+d}←H^{2N}`; `d=0`: `X` finite, `𝔤=0`, `N=0` allowed | holds | none |
| §4.21 `eigenvalue_count` | `ℝ/ℤ`; `d_X=0` | `Σμ_a^{−2N}=‖Δ^{−N}‖_HS²≤vol·‖Δ^{−N}‖²_{L²→C}`; count `≤Λ^{2N}Σμ_a^{−2N}`; `Σ(1+4π²n²)^{−2}<∞`; `d=0`: sum `=#X` | holds | none |
| §4.21 `kernel_expansion` | conjugate-first pairing (line 44) | `T_ke_b=Σ_ac_abe_a`; `c_ab=(μ_aμ_b)^{−N}⟪e_a⊗ē_b,(Δ^N⊗Δ^N)k⟫`; `Σ|c_ab|‖e_a‖_{C^m}‖e_b‖_{C^m}≤CΣ(μ_aμ_b)^{N₀−N}<∞` for `2(N−N₀)≥d_X` | holds | none |
| §4.21 Check 1 | `ℝ/ℤ`, `X₁=d/dx` | `μ_n=1+4π²n²`; `Σμ_n^{−s}<∞⇔2s>1`; `2N≥1⇒N=1`, bound `Λ²` against true `Λ^{1/2}` | true | none |
| §4.21 Check 2 | `k=f(x−y)` | `T_ke_n(x)=e_n(x)∫f(t)e^{−2πint}dt`; `c_nm=f̂(n)δ_nm` | true | none |
| §4.21 Check 3 | `f=dist(t,ℤ)` | `f=1/4−(2/π²)Σ_{odd k>0}cos(2πkt)/k²`, so `f̂(n)=−1/(π²n²)`; `‖∂_xk_nn‖_∞=2π|n|/(π²n²)=2/(π|n|)`, sum diverges; `Σ1/(π²n²)` converges | true | none |
| §4.21 Check 4 | one quotient, vol 1, `k≡1` | `T_kf=⟪1,f⟫·1`; `G` transitive, so invariant functions are constants and the trivial class has multiplicity 1 | true | none |
| §4.22 stabilizer and orbit | `Γg₀h=Γg₀` | `⇔g₀hg₀⁻¹∈Γ⇔h∈H∩g₀⁻¹Γg₀`; `f(x₀γh)=f(x₀h)`; closed in compact ⇒ compact ⇒ cocompact lattice ⇒ `H` unimodular | holds | none |
| §4.22 Sobolev bound | `D` a product of at most `m` of the `R_H(Y_j)` | `D(f|_[H])=(R(Y_{j₁})…f)|_[H]`, sup `≤C‖f‖_{C^m}`; `L²([H])≤vol([H])^{1/2}·sup`; then `sobolev_sup` | holds | none |
| §4.22 Check 1 | `ℝ²/ℤ²`, `H=ℝ(1,0)` | `‖f_B‖²=(2B+1)^{−1}(2B+1)=1`; value at `y=0`: `(2B+1)^{−1/2}(2B+1)=(2B+1)^{1/2}→∞` | true | none |
| §4.22 Check 2 | `H=ℝ(1,√2)` | `(t,t√2)∈ℤ²⇒t=0`; `∫_ℝ1=∞` | true | none |
| §4.22 Checks 3–4 | `H=1`; `H=G` | evaluation bounded for `2N≥d_X` (`m=0`), unbounded on `L²` for `d_X≥1`; `H=G`: `g₀⁻¹Γg₀\G≅Γ\G` | true | none |
| Supplier row (line 3757) | PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 on `main` | §5.2: `W^(k,1)→C^l` at `r=k−l=n`, positive dimension; §5.3: `H^(k,p)=W^(k,p)`, `1<p<∞`; §6.2: `Pu∈H^s⇒u∈H^(s+m)`, smooth solutions; §7.1: self-adjoint `1+∇*∇`, compact inverse, smooth eigenbasis, powers on the Sobolev scale | as stated | none |
| Downstream sentence (line 3722) | consumer README at this head | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §9.2 *Needs:* cites §4.21 and §4.22; its contracts state both in agreement with the sections | true | none |
| Headline theorems (unchanged) | `analytic_fredholm`, `green_kernel_continuation` | `Suggested.lean` not in the diff; elaborates with two `sorry` warnings only | unchanged | none |

- Change read: §4.21 (statement, four API bullets, route, four Checks, *Needs:*), §4.22 (statement, route, four Checks, *Needs:*), the supplier row and the consumer sentence. The 15 seeded sample targets all lie in untouched text the change does not affect; the README flags no locator as unverified; the new sections cite no external source.
- Supplier sections read on `main` (`07aa0bd`; the PseudodifferentialOperators README there equals the one at the merge base): §5.2, §5.3, §6.2, §7.1. §5.2's embeddings are for positive-dimensional bases, and §4.21 treats `d_X=0` separately.
- Library declaration opened at the pin: `isOpenMap_smul_of_sigmaCompact` in `Mathlib/Topology/Algebra/Group/OpenMapping.lean`.
- Record: against the merge base the head removes no heading and adds two (§4.21, §4.22); 8 layers before and after; no id renumbered.
- Dependency check: `depcheck: 48 roadmaps, 193 edges, 0 problem(s)`. PseudodifferentialOperators is on `main`.
- `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else. The five elaborated signatures keep their binders. No padding probe was needed: no declaration is added or changed.
- Changes outside the folder: only the READMEs of the 36 other folders that are this pull request's own. No cited id is dropped by an open pull request; this change drops none.
- Downstream use (interface only; the change adds no headline): QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §9.2, 3 clauses: kernel expansion on fixed-level quotients, finite unions included → §4.21; restriction to `[H]` with derivatives along `H` → §4.22; polynomial count of constituents by infinitesimal character → the consumer's still-declared `gap:polynomial-eigenvalue-count`, which `eigenvalue_count` does not claim to close.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison (main); a search of every open head and of `main` finds `compact_quotient_kernel_expansion` and `closed_orbit_restriction` only in this pull request; nothing shared: AutomorphicSpectralTheory owns §§4.21–4.22.

Source independence: changed passages only; 4 passages (§4.21, §4.22, the supplier row, the consumer sentence) compared with 0 external sources, since they cite none, and with PseudodifferentialOperators §§5.2–7.1 and the consumer's contracts, which they paraphrase and do not copy; largest share Yu22, 67 of 421 bracketed source citations; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§4.21–4.22 feed Nelson–Venkatesh (2021) through the consumer's §9.2. Rests on the README's overview and the consumer's README.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
