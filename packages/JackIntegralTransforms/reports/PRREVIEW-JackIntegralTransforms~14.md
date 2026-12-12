# Review of JackIntegralTransforms (pull request #5473 at 28b2cd9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 95 changed lines since `d39b787`. The new §2.3 was read in full against Rösler 2020 (Theorem 3.6, Corollary 3.7) and Brennecken–Rösler (Theorems 3.3, 3.5 and 7.1 with its proof), and every formula in it was recomputed; the inversion formula, the Post–Widder limit and the finite-moment route are correct as stated. Changes are needed for one finding: injectivity and the inversion formula rest on the L¹ inversion theorem for the Dunkl transform, which the section says it owns but never states, defines or sources. There are three small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The L¹ inversion theorem for the Dunkl transform, on which both vertical-line injectivity and the inversion formula of 2.3 rest, is declared owned here but is not a target: the transform is not defined, the theorem has no statement, hypotheses or locator

Both results of the first half of 2.3 are one-line consequences of that theorem and of nothing else in the README, so an implementer has no statement to prove and no reader can tell which normalisation the `c_k²` comes from. The section says (line 302) "This consumes an actual type-A Dunkl L¹ Fourier-inversion theorem, whose construction or qualified supplier must be supplied here", and (line 306) "The cited de Jeu primary transform input has not been independently qualified"; but no layer defines a Dunkl transform on `L¹(ℝⁿ, ω_k dx)`, no sentence states the theorem, de Jeu's paper is cited nowhere in the README, and the *Needs:* line of 2.3 lists only §§1.1–1.2a and 2.2. No roadmap on main or open, and neither pinned library, states it (searched by object: "Dunkl transform", "Dunkl kernel"). What the README says a section is yet to supply is a gap in other words.

The smallest change is to state it in 2.3 as a target of its own, before the injectivity sentence: for `F ∈ L¹(ℝⁿ, ω_k dx)` define `F̂(y) = c_k⁻¹ ∫_ℝⁿ F(x) E_k(−iy, x) ω_k(x) dx`; if `F̂ ∈ L¹(ℝⁿ, ω_k dy)`, then `F(x) = c_k⁻¹ ∫_ℝⁿ F̂(y) E_k(iy, x) ω_k(y) dy` for almost every x, and the right side is continuous. This is the statement Rösler 2020 recalls in §2 (printed p. 5) and uses in the proof of Theorem 3.6, and the survey the README already lists states it as Theorem 2.41(3) (printed p. 16), without proof. With it, `F = e^(−sΣx_i)·f̃` gives `c_k² F(x) = ∫ L_k f(s·1+iy) E_k(iy,x) ω_k(y) dy`, which is the displayed formula (at n=1, `c_k² = 2π` and it is the Bromwich integral). Add the proof source to the references with its locator (Rösler's survey attributes the proof to Dunkl and to de Jeu, *The Dunkl transform*, Invent. Math. 113 (1993), 147–162; I did not read that paper), name a route or its inputs (at least the bound `|E_k(iy,x)| ≤ 1` from §1.2's positive measure, and whatever density or Gaussian-kernel step the chosen proof uses), and list the new target in the *Needs:* line.

## C01 — The scope paragraph on Rösler's survey still says the Dunkl-transform inversion theorem is not a proof input, which 2.3 now contradicts

In the paragraph on the survey (lines 405–408): "Its Theorem 2.41 (inversion/Plancherel) is stated without proof and refers to primary sources; those statements are supplementary context, not additional targets or proof inputs." After this change part (3) of that theorem is exactly the input 2.3 consumes. The paragraph is untouched text that the change affects; say there that the L¹ inversion of Theorem 2.41(3) is the input of 2.3, and keep "supplementary context" for parts (1) and (2).

## C02 — The value `c_k = (2π)^(n/2) d_n(k)` is the supplier's Mehta integral and should be cited by its section

2.3 asserts `c_k=∫_Rⁿ exp(−||x||²/2)ω_k(x)dx=(2π)^(n/2)d_n(k)` and its *Needs:* line says only "existing Gamma/Mehta products" and "Generic scalar integrals remain with SpecialFunctionsGamma". SpecialFunctionsGamma §10.3 on main states exactly this (`(2π)^(−n/2) ∫ |Δ(t)|^(2c) ∏ e^(−t_k²/2) dt = ∏ Γ(1+kc)/Γ(1+c)ⁿ` for `Re c > −1/n`, which at c=k is `d_n(k)`; at n=2, k=1 both sides give 4π before normalisation). Write "SpecialFunctionsGamma §10.3 (Mehta's integral at c = k)" in the *Needs:* line, as 2.2 does for the Laguerre limit.

## C03 — "§1.1b's nonsymmetric operator identity" points at a formula that §1.1b does not display

The adapter paragraph (line 335) says the proof of the nonsymmetric transform "consumes §1.1b's nonsymmetric operator identity", but §1.1b only discusses the induction step of Brennecken–Rösler Theorem 3.3, and §2.2 displays the symmetric identity alone. A reader cannot tell what is consumed. Display it where it is used: for μ∈ℂ and nonzero coordinates, `E_η(D)Δ(x)^(−μ)=(−1)^|η|[μ]_(η⁺)^k E_η(1/x)Δ(x)^(−μ)` (Brennecken–Rösler Theorem 3.3(1)); and say once that the adapter keeps the hypotheses of 2.2 (k>0, `Re μ>μ₀`, `Re z_i>0`). With it the adapter follows as the README says: `L_k(E_η Δ^(μ−μ₀−1)) = E_η(−D) applied to Γ_n(k;μ·1)Δ(z)^(−μ)`, and `Γ_n(k;μ·1)[μ]_(η⁺)^k = Γ_n(k;η⁺+μ·1)`.

## N01 — Several sentences of 2.3 narrate the state of the submission rather than the mathematics

"has not been independently qualified in this submission" (line 307), "No uninspected Lévy theorem is marked proved by the source comparison" (line 359), and "Suggested.lean remains unchanged; all added native maps and proofs remain unimplemented and UNRUN" (lines 373–374) will mean nothing to a reader a year from now. They can go without loss; "This is a proposed direct proof of the same theorem, not a claim that the source paper used this finite-moment route" carries information and can stay as "The source proves it differently (below)".

## N02 — The reference entries do not carry the locators 2.3 uses

The entry for Rösler 2020 lists Lemmas 3.1, 3.3, 5.1 and Theorem 5.2, and the entry for Brennecken–Rösler lists Theorems 3.3 and 3.5 and Lemmas 6.1–6.2; 2.3 adds Theorem 3.6 and Corollary 3.7, and Theorem 7.1 with Lemma 7.2. Rösler–Voit 1998 (*Markov processes related with Dunkl operators*, Adv. Appl. Math. 21), named in 2.3, has no entry.

## N03 — Two places where a reader would look for the new targets do not mention them

The module docstring of `Suggested.lean` names Kadell's integral and the Jack–Laplace identity as not statable; the inversion and Post–Widder targets of 2.3 are not statable for the same reason (no carrier for `E_k` or `L_k`) and could be named in the same sentence. The n=1 remark in the Acceptance paragraph could name what the pinned Tau Ceti already has: `integral_gammaMeasure_eq_smul_iteratedDeriv` in `TauCeti/Analysis/LaplaceTransform/PostWidder.lean` is the one-variable identity `∫ f dm_ν = (−1)^ν (ν/ξ)^(ν+1)/ν! · (L f)^(ν)(ν/ξ)` with `m_ν` the Gamma law of shape ν+1 and rate ν/ξ.

## Previous findings

The previous review of this folder (of the pull request that added it) had no findings; its one small correction concerned that pull request's description and was repaired there. Nothing carries over.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.3 transform identification `F̂ = L_k f(s·1+iy)/c_k` | general n; n=1 | `E_k(−(s·1+iy),x)=e^(−sΣx_i)E_k(−iy,x)` by §1.2's central shift; n=1: `(2π)^(−1/2)∫f e^(−sx)e^(−ixy)dx` | agrees with Roesler2020 line 505 |
| 2.3 `c_k=(2π)^(n/2)d_n(k)` | n=1; n=2, k=1 | n=1: `√(2π)`, `d₁=1`; n=2: `∫∫(x−y)²e^(−(x²+y²)/2)=4π`, formula `2π·Γ(2)Γ(3)/Γ(2)²=4π` | equal; Rösler 2020 (2.2); supplier §10.3 |
| 2.3 inversion formula with `c_k²` | n=1, `f=x e^(−x)`, s=0 | `L f(iy)=(1+iy)^(−2)∈L¹`; `(2π)^(−1)∫e^(iyx)(1+iy)^(−2)dy = x e^(−x)` for x>0, 0 for x<0 | equal; matches Theorem 3.6 proof (Roesler2020 lines 508–514); rests on R01 |
| 2.3 vertical-line injectivity | zero transform | `L f(s·1+iy)≡0` is in L¹, continuous representative `f₀=0` | follows from the inversion theorem only (R01); Corollary 3.7 hypotheses match |
| 2.3 `J_k` remark | general | `∫f(x)E(−z,σx)ω dx=∫f(σ⁻¹x)E(−z,x)ω dx`, so the `J_k`-transform of f is `L_k` of its `S_n`-average | true |
| 2.3 Post–Widder limit | n=1; n=1, f=1 | n=1: `Γ₁=Γ(ν+1)`, `μ₀=0`: `(−1)^ν(ν/ξ)^(ν+1)/ν!·(Lf)^(ν)(ν/ξ)`; f=1: `Lf=1/z`, value 1 for every ν | classical formula; equals Theorem 7.1 (BrenneckenRoesler2022 lines 1320–1329) |
| 2.3 sign `(−1)^(nν)` | p=Δ^ν | `Δ(−D)^ν=(−1)^(nν)Δ(D)^ν`; `∫f dm_ν=C_ν L_k(Δ^ν f)(z_ν)` | sign as displayed |
| 2.3 total mass of `m_ν` | §1.2a at `μ=μ_ν` | `∫E(−z_ν,x)Δ^ν ω=Γ_n(k;μ_ν·1)Δ(z_ν)^(−μ_ν)`; times `C_ν` gives 1; `μ_ν>μ₀`, `z_ν>0` | probability measure |
| 2.3 nonsymmetric adapter (Theorem 3.5(1)) | n=1, η=m | `∫e^(−zx)x^m x^(μ−1)dx=Γ(m+μ)z^(−m−μ)`; right side `Γ(m+μ)z^(−m)z^(−μ)` | equal; BrenneckenRoesler2022 line 590 |
| 2.3 moment formula and multiplier | general; n=2, `p₁` | `Γ_n(η⁺+μ)/Γ_n(μ)=[μ]_(η⁺)`, `E_η(ξ/ν)=ν^(−|η|)E_η(ξ)`; `p₁`: `ΣD_i=Σ∂_i` gives mean `μ_ν Σξ_i/ν`, product gives `1+(1+k)/ν` | equal; `μ₀−k(j−1)=k(n−j)`; limit 1 |
| 2.3 second-moment concentration | degree ≤ 2 | monic homogeneous `E_η`, `|η|≤2`, triangular, real for k>0: a basis; `∫‖x−ξ‖²dm_ν→‖ξ−ξ‖²=0` | route sound; no Lévy theorem needed |
| 2.3 Lévy-route index remark | n=1, `‖z‖ξ` an integer | index `⌈‖z‖ξ⌉=‖z‖ξ`: `∫e^((‖z‖−ν/ξ)x)x^ν dx=∫x^ν dx=∞` | the README's "strictly greater" is needed; source slip recorded below |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | SpecialFunctionsGamma (no section given; "Mehta products", "generic scalar integrals") | yes, §10.3 on main | yes | Mehta's integral for `Re c > −1/n`; at c=k it is `c_k=(2π)^(n/2)d_n(k)`; C02 asks for the section number |

- Downstream use: 2.3 inversion, 5 clauses: `E_k`, `L_k` and holomorphy → §1.2; central shift → §1.2; `c_k` value → SpecialFunctionsGamma §10.3; Dunkl transform and its L¹ inversion → no provider (R01); continuity of the representative → same. Post–Widder, 5 clauses: `Δ(D)` on holomorphic functions → §1.1; `p(−D)L_k f=L_k(pf)` → §1.2; mass → §1.2a; moments → adapter in 2.3 with §1.1b; `Γ_n`, `μ₀` → Conventions.
- Source locators checked against the text: 7 (Rösler 2020 Theorem 3.6, Corollary 3.7, printed p. 10, (2.2), §2 p. 5; Brennecken–Rösler Theorem 7.1 and Lemma 7.2, printed pp. 25–27, Theorem 3.5(1), Theorem 3.3(1), (3.7)); Rösler's survey Theorem 2.41(3), printed p. 16.
- Library declarations opened at the pin: `TauCeti/Analysis/LaplaceTransform/PostWidder.lean` (`integral_gammaMeasure_eq_smul_iteratedDeriv`, `norm_smul_iteratedDeriv_sub_le_of_hasLaplace`): one variable, Lipschitz error bound; no Dunkl operator, kernel or transform in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 1 (table above).
- Record of the roadmap: the head keeps every line of the README at the merge base (95 insertions, 0 deletions); no layer or id removed or retitled; 2.3 follows 2.2 at the end of Layer 2 under the next free id; no section tag touched.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `Suggested.lean` (unchanged, byte-identical to main): three `sorry` warnings (lines 36, 41, 47), nothing else; no `set_option`, no sorry'd data.
- Pull request text: the title and description say the change adds one section to a roadmap on main, changes only the README and leaves `Suggested.lean` alone; the head agrees. No sentence is contradicted.
- Overlap check: read DoubleAffineHeckeAlgebras, MacdonaldPolynomials, FiniteGelfandPairsAndZonalPolynomials, SpecialFunctionsGamma; nothing shared (none mentions a Dunkl kernel, a Dunkl transform or a Laplace inversion; SpecialFunctionsGamma owns Mehta's integral, which 2.3 consumes). MacdonaldParkingFunctions was searched at its open head, not read: no hit. The one other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 2 sources (the inversion statement, injectivity, the Post–Widder statement, the adapter, the Lévy-route paragraph), none shared beyond formulas; the finite-moment route is not the source's; no layer added, removed or reordered, so the arrangement was not compared again (largest share BrenneckenRoesler2022).

Research link: 2.3 states the Cauchy-type inversion and injectivity of Rösler (2020, Theorem 3.6, Corollary 3.7) and the Post–Widder formula of Brennecken–Rösler (2022, Theorem 7.1) for the type-A Dunkl–Laplace transform, the analogue of Faraut–Gindikin's result on symmetric cones; 2.2 is Macdonald's Conjecture (C). Rests on the sources, which I read.

## Not verifiable

- de Jeu, *The Dunkl transform* (1993): not among the roadmap's recorded sources and not read; the README gives no locator in it. The statement of the L¹ inversion theorem was read in Rösler 2020 §2 and in Rösler's survey, Theorem 2.41(3), both without proof.
- Rösler–Voit 1998 (Lévy continuity, used only by the alternative route): not among the recorded sources and not read; checked only as quoted in Brennecken–Rösler Lemma 7.2.
- The description's account of an external cross-review, of rendered pages inspected and of the hosted build: nothing in the repository records them; the elaboration was repeated here.

## Source issues

- **Misprint** in BrenneckenRoesler2022 at proof of Theorem 7.1, printed p. 26 (coefficients `c_ν(η)`): the source says the ratio `[ν+μ₀+1]_(η⁺)/ν^|η|` equals a product of Pochhammer symbols of `1+(1+k(n−j))/ν` of length `λ_j`; it should be `∏_j∏_(a<λ_j)(1+(1+k(n−j)+a)/ν)` (at n=1, λ=2: `(1+1/ν)(1+2/ν)`, not `(1+1/ν)(2+1/ν)`); affects nothing.
- **Error** in BrenneckenRoesler2022 at proof of Theorem 7.1, printed p. 26 (after "This decays exponentially"): the source says (7.1) and its majorant hold for `ν ≥ ν(z)` with `ν(z)=max_i⌈‖z‖_∞ξ_i⌉`; it should be `ν > ν(z)` with the majorant taken at index `ν(z)+1`, since at `ν=ν(z)` with `‖z‖_∞ξ_i` an integer the dominating integral diverges (n=1: `∫x^ν dx`); affects the proof.

## For the human reviewers

- none
