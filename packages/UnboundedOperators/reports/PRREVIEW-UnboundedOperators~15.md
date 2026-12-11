# Review of UnboundedOperators (pull request #5316 at 46cf05c)
Folder: `TauCetiRoadmap/OperatorTheory/UnboundedOperators/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 87 changed lines since `d0f41ab`. It covers the three added sections (§1.9, the spectral measure of `id[P]` is `P`; §3.6, Weyl's criterion; §4.10, form cores and Rayleigh infima on reducing subspaces), the five added list lines, the sections they cite, and the supplier sections and pinned declarations they rely on. The three statements are correct at the generality stated, each route closes with the sections and declarations its *Needs:* line names, and Teschl's Lemma 6.17 says what §3.6 cites it for. This folder is unchanged since the previous review, whose two small corrections to the changed text therefore still stand; with them come three small corrections to untouched text for a separate pull request and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The new consumer paragraph omits SchrodingerOperatorsAndSpectralTypes' use of §4.10

The paragraph added to Downstream consumers (lines 1015–1019) names that roadmap's uses of §1.9 (its 1.1) and of §3.6 (its 3.10), but not its 2.1, which this pull request changes to cite UO-D08 for "`dom A` is a form core of the closed form" (its lines 753–754, and its supplier entry for UO-D08). A reader looking for the consumers of §4.10 finds only CongruenceSpectralGap. Append at the end of the paragraph: "and its 2.1 uses §4.10 for the infimum over the form domain."

## C02 — §3.6's *Needs:* line cites all of §3.2, although §3.2's Fredholm route uses the sequence that §3.6 states

§3.2 proves its Fredholm characterization "from (6.28) and Lemma 6.17", contradicting Fredholmness with "an orthonormal singular Weyl sequence" (line 361), and that sequence is what §3.6 now owns. §3.6's *Needs:* line (line 422) cites §3.2 without restriction, so the two read together look like a cycle. There is none: §3.6's route uses only §3.2's definition and its finite-rank-window characterization. Writing "§3.2 (the definition and the spectral-projection characterization)" on the *Needs:* line makes the order §3.2 windows → §3.6 → §3.2 Fredholm characterization explicit.

## C03 — Untouched text: `Suggested.lean`'s module docstring says `P_A` is not at the pins, but the pinned Tau Ceti has it

The docstring (lines 44–45) explains several unstated headlines by the spectral measure of a self-adjoint partial operator being "SelfAdjointSpectralTheory SA-E01 and not at the pins". The pinned Tau Ceti declares it as `LinearPMap.spectralPVM` (`Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean`), and §§1.9 and 4.10 of this change cite `IsSelfAdjoint.eq_spectralPVM_iff` and `IsSelfAdjoint.le_spectralBottom_iff_spectralPVM_proj_Iio_eq_zero`, which are about that measure. A separate pull request would correct the docstring and either state those headlines against `LinearPMap.spectralPVM` or give each one's actual obstacle.

## C04 — Untouched text: the pin proves two of this roadmap's items, and neither names its declaration

§4.7's representation theorem is Tau Ceti `ContinuousLinearMap.existsUnique_selfAdjoint_of_closed_form` (`Analysis/InnerProductSpace/LinearPMap/ClosedForm/Basic.lean`), which `Suggested.lean` restates with `sorry` (line 255). The converse of §1.2 (line 74, every self-adjoint A equals `id[P_A]`) is Tau Ceti `IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`. A separate pull request would name each on an `*In Tau Ceti:*` line, keeping the statements, and drop the `sorry` restatement or prove it by the library theorem.

## C05 — Untouched text: three library names in the README do not exist at the pin

`LinearPMap.exists_adjoint_apply_eq_of_inner_smul_sub_eq_zero` (lines 333 and 1461), `LinearPMap.HasCore.of_graph_subset_closure` (lines 790 and 1476) and `LinearPMap.dense_domain_of_surjective_add_I` (line 1466) occur nowhere in the pinned Mathlib or Tau Ceti. The pinned declarations with this content are `LinearPMap.forall_inner_smul_sub_eq_zero_iff_exists_adjoint_apply_eq` (`LinearPMap/SelfAdjoint.lean`), `LinearPMap.IsClosed.hasCore_iff_graph_subset_closure` (`Topology/Algebra/Module/LinearPMap/GraphCore.lean`) and `LinearPMap.IsFormalAdjoint.dense_domain_of_surjective_pairShift` (`LinearPMap/PairShift.lean`).

## N01 — §4.10 identifies A only through §4.7's headline, while every Tau Ceti lemma it cites is about `ContinuousLinearMap.closedFormOperator j hj hdense q`

One clause at line 736 saying that A is that operator would let an implementer apply `range_formSolutionOperator_shiftedForm` and `mul_norm_sq_le_re_inner_closedFormOperator` directly.

## N02 — §4.10 says "form core" in words, and the pin has `LinearPMap.IsFormCore` for a different model

Tau Ceti's `LinearPMap.IsFormCore` (`Analysis/InnerProductSpace/LinearPMap/FormCore.lean`) means density in the Friedrichs completion of a symmetric operator, where `LinearPMap.isFormCore_domain` holds by construction; §4.10's clause is density of `D` in a given form domain V, which that lemma does not give. A clause saying that §4.10's form core is density in V, not the library's predicate, would keep an implementer from closing the clause with the wrong lemma.

## Verified sound

**Previous review.** The previous review of this folder read the head before this one and raised no finding. The folder is byte-for-byte the same at this head (the head-to-head diff touches only `TauCetiRoadmap/QuasiregularMaps/README.md`), so its C01 and C02 are not repaired (quoted above as C01 and C02: lines 1015–1019 and line 422 are unchanged), and its C03–C05 and N01 lie in untouched text or are form and are carried as they were.

**Adversarial table.** Conventions: `R_A(z)=(zI−A)⁻¹`, `μˣ=P.diag x`, inner product conjugate-linear in the first slot.

| # | Statement | Instances | Values on each side | Result |
|---|---|---|---|---|
| 1 | §1.9 (i) domain bound | `P=δ₂·I` on ℂ, z=i | `∫s²dμ^(R_i x)=4·|x|²/5`; bound `(1+1)²|x|²=4|x|²` | holds |
| 2 | §1.9 (ii) sign | same | `(i−2)·(−2−i)/5=1`; kernel `(s−i)⁻¹` gives `(2+i)/5`, inverse of `2−i` | holds; Check 1 pins it; matches `IsResolventAt` (`lambda•R y − A(R y)=y`) |
| 3 | §1.9 (iii), `P_(A_P)=P` | same; wrong model `δ₁` | `⟪x,R_i x⟫=|x|²/(i−2)`; `δ₁` gives `|x|²/(i−1)` | holds; `eq_spectralPVM_iff` needs only `Im z>0`, statement gives `Im z≠0` |
| 4 | §1.9 route, sum-law domain | z=i, s=2; μˣ finite | `2/(i−2)=(−4−2i)/5=i/(i−2)−1`; `∫|z−s|²dμ<∞ ⇔ ∫s²dμ<∞` | domain equality justified, as §1.3 demands |
| 5 | §1.9 route, product law on a bare P | f=z−s, g=r_z | `dom(f[P]g[P])=H∩dom 1[P]=H`; reversed order gives `dom A_P` | uses the pinned PVM lemma, not §1.3's transport through `P_A`: no circle |
| 6 | §1.9 Check 2 | `f=(1+|s|)⁻¹` | `‖f‖²=2∫₀^∞(1+s)⁻²ds=2`; `s²f²→1`; `|s/(i−s)|≤1` | holds |
| 7 | §1.9, H=0 | zero space | one PVM, one operator | bijection holds |
| 8 | §3.6, nonreal λ | A=diag(0,1), λ=i, u=e₂ | `‖ie₂−e₂‖²=2=1·1+‖0·e₂−e₂‖²` | holds (`norm_smul_sub_sq`) |
| 9 | §3.6 ⇐, weak limit needed | A=0 on ℂ, u_n=1 | `‖Au_n‖=0`, `⟨1,u_n⟩=1`; `0∉σ_ess` | both sides false; Check 1 true |
| 10 | §3.6 ⇒, infinite eigenspace | A=0 on ℓ², λ=0 | `P_A(W_(1/n))=I` of infinite rank; e_n orthonormal, `Ae_n=0` | holds; full windows needed (punctured ones vanish) |
| 11 | §3.6 Check 3 | diag(1/n), λ=1/m | nearest eigenvalue at distance `1/m−1/(m+1)=1/(m(m+1))`; window rank 1 | `1/m∉σ_ess`, `0∈σ_ess` |
| 12 | §3.6 route, λ∉σ_ess | Q finite rank | `Qu_n→0`; `ε‖(I−Q)u_n‖≤‖λu_n−Au_n‖→0`; `1≤‖Qu_n‖+‖(I−Q)u_n‖→0` | contradiction as stated |
| 13 | §3.6, finite-dimensional H | H=ℂⁿ, H=0 | no weakly null unit sequence; σ_ess=∅ | both sides false |
| 14 | §4.10 form core | ℓ²(ℕ≥1), `q=Σn·conj(u_n)v_n`, `w=n^(−3/2)` | `‖w‖_V²=π²/6`; `Σn²w_n²=Σ1/n=∞`; tail `Σ_(n>N)n⁻²→0` | D dense, D≠V |
| 15 | §4.10, reducing needed | `K=ℂw` | `P_K e₁=w/ζ(3)∉dom A`; operator set ∅; form set `{(π²/6)/ζ(3)}≈{1.368}` | Check 2 true |
| 16 | §4.10 Rayleigh equality | K = even span; K=H | 2 on both sides at e₂; 1 on both at e₁ | equal |
| 17 | §4.10 route, cross terms | `x_n=P_K j(u_n)`, `y_n=j(u_n)−x_n` | `⟨Ax_n,y_n⟩=0=⟨Ay_n,x_n⟩`; `re⟨Ax_n,x_n⟩≤re q(u_n,u_n)−γ‖y_n‖²`, `y_n→0` | closes |
| 18 | §4.10 nonemptiness | K≠0 | `P_K(dom A)⊆dom A∩K` dense in K, so both sets nonempty | holds; K=0 excluded in the statement |
| 19 | §4.10 spectral form | K even, t=2, t=2.5 | `P_(A_K)((−∞,2))=0`; `P_(A_K)((−∞,2.5))≠0` | iff holds; `[Nontrivial]` is K≠0 |
| 20 | Added list lines | lines 34–36, 1015–1019 | UO-A09/C06/D08 are the new units; S 1.1 and 3.10 cite UO-A09, UO-C06; CongruenceSpectralGap 0.4 states this content as its contract on this roadmap | true; S 2.1 unnamed (C01) |

**Supplier citations of the changed sections** (SelfAdjointSpectralTheory on `main`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.9 | SelfAdjointSpectralTheory SA-B44 | yes | yes | bounded integral of a bounded Borel symbol |
| §1.9 | SelfAdjointSpectralTheory SA-B45 | yes | yes | matrix elements of the bounded integral |
| §1.9 | SelfAdjointSpectralTheory SA-E01 | yes | yes | `P_A` |
| §1.9 | SelfAdjointSpectralTheory SA-E05 | yes | yes | `IsSpectralMeasure A P`, for any P |
| §1.9 | SelfAdjointSpectralTheory SA-E44 | yes | yes | uniqueness among PVMs satisfying SA-E05 |
| §3.6 | SelfAdjointSpectralTheory SA-D18 | yes | yes | σ(A)⊆ℝ |
| §3.6 | SelfAdjointSpectralTheory SA-E07 | yes | yes | `P(B)` preserves `dom A` and commutes with A |

**Counts.**
- Source locators read: Teschl (6.27)–(6.28) and Lemma 6.17, printed p.145 (`teschl line 6261–6281`), and its proof, p.146 (`teschl line 6284–6302`); the statement of §3.6 is supported, and §3.6's route differs from the printed proof.
- Library declarations opened at the pins, all present and saying what is cited (18): `LinearPMap.IsResolventAt`; `LinearPMap.IsFormalAdjoint.norm_smul_sub_sq`; `LinearPMap.IsReducing`, `IsReducing.isSelfAdjoint_restrict`; `LinearPMap.spectralBottom`, `IsSelfAdjoint.bddBelow_realSpectrum_iff`, `isLeast_spectralBottom`, `isGLB_spectralBottom`, `le_spectralBottom_iff_spectralPVM_proj_Iio_eq_zero`; `IsSelfAdjoint.eq_spectralPVM_iff`; `TauCeti.ProjValMeasure.diag_integral`, `spectralIntegral_apply_spectralIntegral_apply`; `ContinuousLinearMap.range_formSolutionOperator_shiftedForm`, `mul_norm_sq_le_re_inner_closedFormOperator`, `existsUnique_selfAdjoint_of_closed_form`; `InnerProductSpace.denseRange_formSolutionMap`; `LinearPMap.IsFormCore`; Mathlib `Orthonormal.inner_products_summable`.
- Duplication by object: no pinned declaration states Weyl's criterion for operators or the density of `dom A` in a given form domain (`LinearPMap.IsFormCore` is the Friedrichs-completion notion, N02); on `main`, the operator Weyl criterion and the form-core statement appear only here and in the two consumers named below.
- Cross-roadmap references resolved (10): the 7 supplier ids above; S 1.1, S 3.10 and S 2.1 at this head; CongruenceSpectralGap 0.4 on `main`. Numbering of the existing units is untouched; 4.9 occurs in the README as Teschl's Lemma 4.9 and is skipped. No layer or item of the merge-base README is removed.
- Automatic checks: all pass; nothing changes outside the three folders the pull request owns. The dependency check prints `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 22 warnings, all "declaration uses `sorry`". The file is unchanged by the pull request, so no binder comparison was needed.
- Pull request text: title and description agree with the head for this folder (three units, ids skipped as described, README only).
- Overlap listing: seven open pull requests change this folder, all merging cleanly; the description gives the order. No dropped or doubly added id.

Overlap check: read SchrodingerOperatorsAndSpectralTypes (on `main` and at this head), SelfAdjointSpectralTheory, VariationalMethods; `P_(id[P])=P`, the form-domain infimum and Weyl's criterion are owned here (§1.9, §4.10, §3.6) and cited by SchrodingerOperatorsAndSpectralTypes as UO-A09, UO-D08, UO-C06; SA-E05 and SA-E44 are owned by SelfAdjointSpectralTheory and cited here; nothing shared with VariationalMethods.

Source independence: changed passages only; 5 passages compared with 1 source (teschl: §3.6's statement, route and Checks against Lemma 6.17, its proof and (6.29); §1.9's route against (3.23); §4.10's Rayleigh clause against the remark after Theorem 4.10), none shared beyond a forced four-word phrase; largest share teschl, about 46 of 67 page locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states Nelson's analytic-vector theorem (Nelson, 1959) and its integrability extension (Flato–Simon–Snellman–Sternheimer, 1972); §4.7 follows Eckhardt–Gesztesy–Nichols–Teschl (2012) for Krein's extremality; §4.10 is the form-domain input of CongruenceSpectralGap's first-eigenvalue bound. Rests on the README's references and that roadmap's text.

## Not verifiable

- Kato (1995), Nelson (1959) and Weidmann (1987) are settled as uncertified; no changed passage relies on them.
- The seeded sample's targets all lie in untouched text that the change does not affect, apart from §3.2 and §4.7, whose locators (Teschl (6.27)–(6.28), Lemma 6.17) were read where the new sections rely on them.

## Source issues

- **Misprint** in teschl at Lemma 6.17 (proof), printed p.146: the source says the spectral windows in both halves of the proof are centred at λ; it should be λ₀, the point under test; affects nothing.
- **Gap** in teschl at Lemma 6.17 (proof), printed p.146: the source says the punctured windows around λ₀ have nonzero projections along a subsequence; it should also treat an isolated eigenvalue of infinite multiplicity (A=0 on ℓ², λ₀=0), where all of them vanish and the eigenspace supplies the sequence; affects the proof.

## For the human reviewers

- none
