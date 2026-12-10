# Review of UnboundedOperators (pull request #5316 at 9824995)
Folder: `TauCetiRoadmap/OperatorTheory/UnboundedOperators/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 87 changed lines since `d0f41ab`. It covers the three added sections, the five added list lines, the sections they cite and the supplier sections and pinned declarations they rely on. The added sections are §1.9 (the spectral measure of `id[P]` is `P`), §3.6 (Weyl's criterion) and §4.10 (form cores and Rayleigh infima on reducing subspaces). All three are correct at the generality stated, and every supplier section and pinned declaration they cite says what is used; §4.10's form-core clause follows in a few lines from the two Tau Ceti declarations it cites (proved in a Lean probe), and §3.6's route through full spectral windows also covers the case that Teschl's printed proof misses (see Source issues). Accepted with two small corrections to the changed text, three small corrections to untouched text for a separate pull request, and one format note, none blocking; nothing is left for a human to decide.

## C01 — The new consumer paragraph omits SchrodingerOperatorsAndSpectralTypes' use of §4.10

The paragraph added to Downstream consumers (lines 1015–1019) names SchrodingerOperatorsAndSpectralTypes' uses of §1.9 (its 1.1) and §3.6 (its 3.10). It does not name its 2.1, which this pull request changes to cite §4.10 (UO-D08) for "`dom A` is a form core of the closed form". A reader looking for the consumers of §4.10 therefore finds only CongruenceSpectralGap. Append at the end of the paragraph: "and its 2.1 uses §4.10 for the infimum over the form domain."

## C02 — §3.6's *Needs:* line cites all of §3.2, although §3.2's Fredholm route uses the Weyl sequence that §3.6 now states

§3.2 proves its Fredholm headline `notMem_essentialSpectrum_iff` "from (6.28) and Lemma 6.17", contradicting Fredholmness with "an orthonormal singular Weyl sequence" (line 361). That sequence is exactly what §3.6 now states, and §3.6's *Needs:* line (line 422) cites §3.2 without restriction, so the two lines read together suggest a cycle. §3.6's route uses only §3.2's definition and its finite-rank-window characterization (Teschl (6.28)), not the Fredholm headline. Writing "§3.2 (the definition and the spectral-projection characterization)" on the *Needs:* line would make the order §3.2 windows → §3.6 → §3.2 Fredholm characterization explicit.

## C03 — Untouched text: `Suggested.lean`'s module docstring says that `P_A` is not at the pins, but the pinned Tau Ceti has it

The docstring (line 44) explains several headlines it does not state by "the spectral measure `P_A` of a given self-adjoint partial operator, which is SelfAdjointSpectralTheory SA-E01 and not at the pins". The pinned Tau Ceti declares it as `LinearPMap.spectralPVM` (`Analysis/InnerProductSpace/LinearPMap/ProjValMeasure/Basic.lean`). §§1.9 and 4.10 of this change cite `IsSelfAdjoint.eq_spectralPVM_iff` and `IsSelfAdjoint.le_spectralBottom_iff_spectralPVM_proj_Iio_eq_zero`, both of which are about that measure. So the stated reason no longer holds for the headlines it covers, for example the spectral-projection form of §3.2. A separate pull request would correct the docstring, and then either state those headlines against `LinearPMap.spectralPVM` or give each one's actual obstacle.

## C04 — Untouched text: the pin now proves two of this roadmap's items, and neither names its declaration

§4.7's representation theorem is Tau Ceti `ContinuousLinearMap.existsUnique_selfAdjoint_of_closed_form`. It has the same binders and conclusion as `existsUnique_selfAdjoint_of_closed_form`, which `Suggested.lean` restates with `sorry` (line 255). The converse in §1.2 (line 74: "every self-adjoint partial operator A equals `id[P_A]`… This is not proved again here") is Tau Ceti `IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`. A separate pull request would name each on an `*In Tau Ceti:*` line, keeping the statements. It would also either drop the `sorry` restatement from `Suggested.lean` or prove it by the library theorem.

## C05 — Untouched text: three library names in the README do not exist at the pin

The names are `LinearPMap.exists_adjoint_apply_eq_of_inner_smul_sub_eq_zero` (lines 333 and 1461), `LinearPMap.HasCore.of_graph_subset_closure` (lines 790 and 1476) and `LinearPMap.dense_domain_of_surjective_add_I` (line 1466). None of them occurs in the pinned Mathlib or Tau Ceti. The pinned declarations with this content are:

- `LinearPMap.forall_inner_smul_sub_eq_zero_iff_exists_adjoint_apply_eq` (`LinearPMap/SelfAdjoint.lean`);
- `LinearPMap.IsClosed.hasCore_iff_graph_subset_closure` (`Topology/Algebra/Module/LinearPMap/GraphCore.lean`);
- `LinearPMap.IsFormalAdjoint.dense_domain_of_surjective_pairShift` (`LinearPMap/PairShift.lean`).

## N01 — §4.10 identifies A only through §4.7's headline, while every Tau Ceti lemma it cites is about `ContinuousLinearMap.closedFormOperator j hj hdense q`

One clause at line 736 saying that A is that operator would let an implementer apply the cited lemmas directly, for example `range_formSolutionOperator_shiftedForm` and `mul_norm_sq_le_re_inner_closedFormOperator`. `ContinuousLinearMap.existsUnique_selfAdjoint_of_closed_form` exhibits A as that operator.

## Verified sound

**Previous review.** The previous review of this folder was of another pull request. It left no open finding (its R01 was marked repaired), so there is nothing to carry over.

**Adversarial table.** The conventions are `R_A(z)=(zI−A)⁻¹` and `μˣ=P.diag x`, with the inner product conjugate-linear in its first slot.

| # | Statement | Instances | Values on each side | Result |
|---|---|---|---|---|
| 1 | §1.9 (i), domain bound | P=δ₂·I on ℂ, z=i | `∫s²dμ^(R_i x)=(4/5)|x|²`; bound `(1+1)²|x|²=4|x|²` | holds |
| 2 | §1.9 (ii), sign of the inverse | same | `(i−2)(−2−i)/5=1`; kernel `(s−i)⁻¹` gives `(2+i)/5`, the inverse of `2−i=A_P−iI` | holds; convention pinned by Check |
| 3 | §1.9 (iii), `P_(A_P)=P` | same; control P′=δ₁ | `⟪x,R_i x⟫=|x|²/(i−2)=∫(i−s)⁻¹d(|x|²δ₂)`; P′ gives `|x|²/(i−1)≠` | holds; control fails SA-E05 |
| 4 | §1.9 bijection | H=0 | one PVM (`0=I`) and one self-adjoint operator (0) | holds |
| 5 | §1.9 route identity `s/(z−s)=z/(z−s)−1` | z=i, s=2 | `2/(i−2)=(−4−2i)/5`; `i/(i−2)−1=(1−2i)/5−1=(−4−2i)/5`; modulus `2/√5≤2` | holds |
| 6 | §1.9 Check 2 | f=(1+|s|)⁻¹ in L²(ℝ) | `‖f‖²=2∫₀^∞(1+s)⁻²ds=2`; `s²f²→1`, so f∉dom; `|s/(i−s)|=|s|/√(1+s²)≤1` | holds |
| 7 | §3.6, nonreal λ | A=diag(0,1), λ=i, u=e₂ | `‖ie₂−e₂‖²=|i−1|²=2`; `(Im i)²·1+‖0·e₂−e₂‖²=1+1=2` | holds (`norm_smul_sub_sq`) |
| 8 | §3.6 ⇐, weak null needed | A=0 on ℂ, u_n=1 | `‖0·u_n−Au_n‖=0` but `⟨1,u_n⟩=1↛0`; σ_ess=∅ (0 isolated, rank 1) | both sides false; Check 1 holds |
| 9 | §3.6 ⇒, eigenvalue of infinite multiplicity | A=0 on ℓ², λ=0 | `P_A(W_(1/n))=I`, infinite rank; e_n orthonormal, `Ae_n=0`; punctured windows all 0 | holds; full windows needed |
| 10 | §3.6, non-eigenvalue | A=diag(1/n), λ=0 | `‖Ae_n‖=1/n→0`; `ran P_A(W_(1/3))=span{e_n:n≥4}`, infinite | 0∈σ_ess |
| 11 | §3.6, discrete point | same, λ=1/2, ε<1/6 | gaps `1/2−1/3=1/6`, `1−1/2=1/2`; window rank 1 | 1/2∉σ_ess; Check 3 holds |
| 12 | §3.6 Check 4 | λ=i, A self-adjoint | `‖iu−Au‖²=1+‖Au‖²≥1` on unit u | no sequence; matches σ_ess⊆ℝ |
| 13 | §4.10, form core | ℓ²(ℕ≥1), `q=Σn·ū_n v_n`, w=n^(−3/2) | `‖w‖_V²=π²/6≈1.645`; `Σn²w_n²=Σ1/n=∞`; tail `Σ_(n>N)n⁻²≈1/N→0` | D dense, D≠V |
| 14 | §4.10, reducing hypothesis needed | K=ℂw | `P_K e₁=w/ζ(3)∉dom A`; operator set ∅; form set `{1.645/1.202}={1.368}` | Check 2 holds |
| 15 | §4.10, Rayleigh equality | K=closed span of e_(2k) | operator infimum 2 at e₂; form infimum 2; `m(H)=1` at e₁ | equal; Check 3 holds |
| 16 | §4.10, lower bound γ | same model, γ=1, u=e₁+e₂ | `q(u,u)/‖u‖²=(1+2)/2=1.5≥1` | holds |
| 17 | §4.10, spectral form | K even, t=2 and t=2.5 | `P_(A_K)((−∞,2))=0`; `P_(A_K)((−∞,2.5))`=projection onto e₂≠0, and 2.5>m(K) | iff holds |
| 18 | §4.10, shifted-norm bounds | model with α=0, c=1 | `q_α(u,u)=‖u‖_V²`, `‖q‖=1`: `c‖u‖²=q_α(u,u)=(‖q‖+0)‖u‖²` | equality case |
| 19 | Added list lines | milestones; consumers | UO1–UO3 gain true ids; S 1.1→UO-A09, S 3.10→UO-C06, CSG 0.4 contract (its line 876) true; S 2.1→UO-D08 unnamed | C01 |
| 20 | §3.6 *Needs:* against §3.2's route | §3.2 Fredholm proof | uses a singular Weyl sequence; §3.6 uses only the definition and the (6.28) form | no real cycle; C02 |

**Supplier citations of the changed sections** (SelfAdjointSpectralTheory on `main`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.9 | SelfAdjointSpectralTheory SA-B44 | yes | yes: bounded integral of a bounded Borel symbol | gives `R_z` |
| §1.9 | SelfAdjointSpectralTheory SA-B45 | yes | yes: `⟪ξ,(∫f dP)ξ⟫=∫f dμ_ξ` | gives (iii) |
| §1.9 | SelfAdjointSpectralTheory SA-E01 | yes | yes: `P_A` | |
| §1.9 | SelfAdjointSpectralTheory SA-E05 | yes | yes: `IsSpectralMeasure A P` stated for any P | |
| §1.9 | SelfAdjointSpectralTheory SA-E44 | yes | yes: uniqueness among PVMs satisfying SA-E05 | Tau Ceti `IsSelfAdjoint.eq_spectralPVM_iff` |
| §3.6 | SelfAdjointSpectralTheory SA-D18 | yes | yes: σ(A)⊆ℝ | |
| §3.6 | SelfAdjointSpectralTheory SA-E07 | yes | yes: `P(B)` preserves `dom A` and commutes with A | |

**Counts.**
- **Source locators read** (6). Teschl (6.27)–(6.28) and Lemma 6.17 (printed p.145, `teschl line 6261–6281`) with its proof (p.146, line 6284–6302). For §1.2 (affected): Theorem 3.2 and (3.29), p.92 (line 3752–3758); Theorem 3.7, p.96 (line 3983); (3.23), p.91 (line 3715). For §4.7 (affected): Theorem 2.13, pp.71–72 (line 2960–2966); Theorem 2.12, p.70 (line 2914); Lemma 2.10, p.68 (line 2803); EGNT Theorem 12.1 and (12.8), p.54 (`eckhardt-gesztesy-nichols-teschl line 3310–3331`). All match.
- **Library declarations opened** (18, all present at the pins and saying what is cited). From Tau Ceti: `closedFormOperator`, `range_formSolutionOperator_shiftedForm`, `mul_norm_sq_le_re_inner_closedFormOperator`, `existsUnique_selfAdjoint_of_closed_form` (`ClosedForm/Basic.lean`); `denseRange_formSolutionMap` (`LaxMilgram.lean`); `IsReducing` and `IsReducing.isSelfAdjoint_restrict` (`Reducing.lean`); `spectralBottom`, `bddBelow_realSpectrum_iff`, `isLeast_spectralBottom`, `isGLB_spectralBottom` and `le_spectralBottom_iff_spectralPVM_proj_Iio_eq_zero` (`Spectral/Bottom.lean`); `diag_integral`; `spectralIntegral_apply_spectralIntegral_apply`; `spectralPVM` and `eq_spectralPVM_iff`; `IsResolventAt`; `IsFormalAdjoint.norm_smul_sub_sq`. From Mathlib: `Orthonormal.inner_products_summable`.
- **Lean probe.** A probe file states §1.9 (iii) against `LinearPMap.spectralPVM` and `isSelfAdjoint_spectralIntegral_ofReal`, §3.6 against the roadmap's `essentialSpectrum` and `LinearPMap.smulSub`, and §4.10's Rayleigh equality against `closedFormOperator` and `IsReducing`; all three elaborate. §4.10's form-core density is proved without `sorry` from `isUnit_continuousLinearMapOfBilin_shiftedForm`, `denseRange_formSolutionMap`, `domain_closedFormOperator` and `range_formSolutionOperator_shiftedForm`.
- **Cross-roadmap references resolved** (10): 7 supplier ids above, and the consumer references S 1.1, S 3.10 and CSG 0.4. The numbering of existing units is untouched; the skipped id 4.9 occurs in the README as Teschl's Lemma 4.9. No layer or item of the merge-base README is removed.
- **Automatic checks.** All automatic checks pass, and nothing outside the three folders this pull request owns (and the family index) changes. The dependency check prints `depcheck: 28 roadmaps, 126 edges, 0 problem(s)` (no UPWARD, CYCLE or `moved:` line).
- **Elaboration.** `lake env lean` on `Suggested.lean` gives 22 warnings, all "declaration uses `sorry`". The file is unchanged by this pull request, and no declaration was added, so no binder comparison was needed.
- **Overlap listing.** Seven open pull requests change this folder, all merging cleanly. The description's shared-folder order is this pull request, then #4355, then #4628. No dropped or doubly added id.

Overlap check: read SchrodingerOperatorsAndSpectralTypes (on `main` and at this head), SelfAdjointSpectralTheory, VariationalMethods, CongruenceSpectralGap and MarkovDiffusionOperators.
- **Shared objects and their owners:**
  - `P_(id[P])=P`: owner UnboundedOperators §1.9. SchrodingerOperatorsAndSpectralTypes 1.1 restates it while citing UO-A09; that restatement is for its own review to settle.
  - The form-domain infimum: owner §4.10, cited by S 2.1 as UO-D08.
  - Weyl's criterion: owner §3.6, cited by S 3.10.
  - SA-E05 and SA-E44: owner SelfAdjointSpectralTheory, cited here.
- **Nothing shared:**
  - VariationalMethods owns only the min–max for compact form pairs (its §§4.4 and 6.1).
  - MarkovDiffusionOperators names only form cores of its own Dirichlet forms.
- **Other roadmaps:** a search of `main` and all open heads finds no other statement of Weyl's criterion for operators or of the operator domain as a form core.

Source independence: changed passages only; 6 passages compared with 1 source (teschl), none shared beyond forced phrases ("can be chosen orthonormal", 4 words):
- §3.6 statement against Lemma 6.17;
- §3.6 route against the proof of Lemma 6.17;
- §3.6 Checks against (6.29);
- §1.9 route against the proof of Theorem 3.7 and against (3.23);
- §4.10 Rayleigh clause against the remark after Theorem 4.10, p.119.

Largest share: teschl, about 60 of 76 locators. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 states Nelson's analytic-vector theorem (Nelson, 1959) and its integrability extension (Flato–Simon–Snellman–Sternheimer, 1972). §4.7 proves Krein's extremality of the Friedrichs extension as in Eckhardt–Gesztesy–Nichols–Teschl (2012). §4.10 is the form-domain input of CongruenceSpectralGap's bound on the first nonzero eigenvalue of congruence quotients. This rests on the README's references and that roadmap's text.

## Not verifiable

- Kato (1995), Nelson (1959) and Weidmann (1987) are settled as uncertified. No changed passage relies on them.

## Source issues

- **Misprint** in teschl at Lemma 6.17 (proof), printed p.146: the source says the spectral windows in both halves of the proof are centred at λ; it should be λ₀, the point under test; affects nothing.
- **Gap** in teschl at Lemma 6.17 (proof), printed p.146: the source says the punctured windows around λ₀ have nonzero projections along a subsequence; it should treat an isolated eigenvalue of infinite multiplicity (A=0 on ℓ², λ₀=0), where all vanish and the eigenspace supplies the sequence; affects the proof.

## For the human reviewers

- none
