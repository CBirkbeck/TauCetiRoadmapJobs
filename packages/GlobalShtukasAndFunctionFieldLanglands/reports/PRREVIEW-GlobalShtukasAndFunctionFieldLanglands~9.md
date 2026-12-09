# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `b1afaa5`. I checked §1.22 against V. Lafforgue's Bull. SMF paper (Proposition 2.1, with Corollary 1.2 and Lemma 1.3). I checked §6.6 against §§6.1–6.2, L. Lafforgue's Theorem VII.6 and Chin's Theorem 4.6, and I recomputed every new Check. I also checked the two new consumer lines, the new reference and the pull request's text. Both statements are correct as written, so there is no finding. There are three small corrections and two format notes: an unnecessary hypothesis in §1.22, a missing p-integral Satake input for §1.22, and a scope line that omits §1.22. Nothing is left for a human to decide.

## Previous findings

- None: the previous review of this folder accepted it with no finding.

## C01 — §1.22 assumes a central character of finite order, but Lafforgue's Proposition 2.1 does not need one

The clause "that has a central character of finite order" (§1.22, line 759) makes the target look narrower than its source. The first Check (line 765) then presents the clause as the thing that excludes the degree character. In fact, VL-Est Proposition 2.1 (p. 461) assumes only that f is cuspidal modulo a central lattice and is a Hecke eigenvector at x. Its proof shows that every Hecke eigenvalue is an eigenvalue of an integer matrix indexed by the finite support of cuspidal functions. For a central cocharacter λ, the operators c_λ and c_{−λ} are inverse to each other, so χ(c_λ) is a unit. The central part of ν_v is therefore zero without any hypothesis on the central character.

Modulo Ξ, the centre acts on level-N functions through a finite group (§0.10: the central-degree quotient is finite). So any central character there already has finite order. The degree character a ↦ q^(deg a) is not a function modulo Ξ at all, because a generator of Ξ of degree d ≠ 0 multiplies it by q^d ≠ 1. The author could drop the clause; the consumer that checks it, KloostermanSheavesAndBesselIsocrystals §5.2, is not affected. Alternatively, keep the clause and say that it is automatic. Either way, the first Check would then say that the degree character is excluded because it is not Ξ-invariant.

## C02 — §1.22's only Satake supplier inverts q, but Lafforgue's estimate needs the Satake transform with p kept

An implementer who reads the *Needs* line of §1.22 (line 771) expects SmoothRepresentationsOfLocalGroups §SR.4.1 to supply the Satake input. SR.4.1 states the raw and normalized Satake isomorphisms over ℤ[q⁻¹], and says that both apply to coefficient rings in which q is a unit. In such rings p is invertible, so there is no p-adic information left to bound.

The proof of VL-Est Proposition 2.1 goes through Corollary 1.2. Corollary 1.2 rests on Gross's description of the image of the ℤ-valued spherical Hecke algebra (VL-Est Proposition 1.1): S(c_λ) is q^⟨λ,ρ⟩[V_λ] plus integer combinations of the q^⟨μ,ρ⟩[V_μ] for μ < λ. Lemma 1.3 then turns p-integrality into ν_v ≤ ρ. §1.12 does not cover this either, because its integral basis is over O_E with ℓ ≠ p.

A sentence of route in §1.22 would tell an implementer what is not supplied. For example: "Unnormalized Hecke operators act by integer matrices on the finite support of cuspidal functions (§0.14), so the eigencharacter is p-integral. Gross's p-integral description of the Satake image, together with Lafforgue's Lemma 1.3, is part of this target and turns p-integrality into ν_v ≤ ρ (VL-Est, Proposition 1.1, Corollary 1.2, Lemma 1.3)."

## C03 — The Layer 1 bullet of Scope and ownership does not list §1.22

The Layer 1 bullet (line 2157) ends with Satake's "comparison with spherical functions and the integral version (Layer 1)". It does not mention the p-adic bound, so a reader looking for the owner of that bound will not find it in the section that lists owned material. §6.6 is already covered by the Layer 6 bullet's "companions on curves". Adding "and V. Lafforgue's p-adic Newton bound for the Satake parameters of cuspidal Hecke eigenforms" to the Layer 1 bullet would fix this.

## N01 — The name `cuspidalSatake_newton_le_rho` is not declared anywhere

"Prove cuspidalSatake_newton_le_rho:" (§1.22, line 759) uses a Lean-style name. `Suggested.lean` does not declare it, and the text does not mark it as a proposed name. The fix is to write "Prove that ν_v ≤ ρ" or to call it a proposed name.

## N02 — The *Needs* line of §1.22 omits FunctionFieldArithmetic §6.6

The third Check of §1.22 (line 767) takes a_v = q_v + 1 from FunctionFieldArithmetic §6.6, but the *Needs* line (line 771) does not list that section. Adding "FunctionFieldArithmetic §6.6 (used by a Check only)" would fix this.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.22 against VL-Est Prop. 2.1, p. 461 | VL-Est lines 274–281 | Source: cuspidal on G(F)\G(A)/K·a^Z, eigen at unramified x, v_p(q^deg x)=1, N_p(c)≤ρ. README: same, Q̄_p-valued, plus finite-order central character. | Agrees; extra hypothesis (C01) |
| §1.22, first Check, G = G_m | Finite-order χ; a ↦ q^(deg a) | ρ=0. Finite order gives roots of unity, ν=0. Degree character gives eigenvalue q_v^(±1), ν=±1, but Ξ-generator multiplies it by q^d≠1. | True; excluded already by Ξ (C01) |
| §1.22, second Check, GL₂ | q_v=3; roots of T²−a_vT+3αβ | val(3αβ)=1. val(a_v)≥0 ⇔ root valuations in [0,1] ⇔ val α,β∈[−1/2,1/2] ⇔ ν≤ρ=(1/2,−1/2). | Equivalence holds both ways |
| §1.22, third Check, constant function | q_v=3 | a_v=4=3+1; {α,β}={3^(1/2),3^(−1/2)}; ν=ρ (boundary). diag(3,1/3): ν=(1,−1)=2ρ, excluded. | True |
| §1.22 for GL₃ (own instance) | ν=(3/2,−1/2,−1) and (1/2,1/2,−1); ρ=(1,0,−1) | First: q_vα₁ has valuation −1/2, so T_(1,0,0)'s eigenvalue is not integral. Second: Newton polygon above Hodge (2,1,0), integral. | Integrality ⇔ ν≤ρ, as in Lemma 1.3 |
| §1.22, choice of √q in Q̄_p | √q ↦ −√q | s_v changes by the central element (2ρ)(−1), of order ≤2 and valuation 0; ν_v unchanged. | Independent of the choice |
| §1.22, Q̄_p values against the source's Q̄ | VL-Est lines 282–290 | χ(h) is an eigenvalue of an integer matrix on the finite support D, so it is an algebraic integer in any field of characteristic 0. | The Q̄_p form follows |
| C01, central directions | Central λ and −λ, both dominant | χ(c_λ)χ(c_{−λ})=1 with both algebraic integers, so they are units; central valuation 0. §0.10: centre acts through a finite group modulo Ξ. | Hypothesis redundant |
| C02, Satake input | SR.4.1 on main; VL-Est lines 185–245 | SR.4.1: isomorphisms over ℤ[q⁻¹], or rings where q is a unit. VL-Est Cor. 1.2: image of H_ℤ with p kept (Prop. 1.1). | Input not supplied (C02) |
| §6.6 against LL Thm VII.6, p. 198, and Chin Thm 4.6, p. 15 | LL lines 11421–11443; Chin lines 559–572 | LL: any smooth curve, finite determinant, number field E, companions at λ∤q over finite extensions of E_λ. Chin: plain irreducible sheaves by constant twist. | §6.6 follows constituent by constituent |
| §6.6, embeddings ι | E=ℚ(i), ℓ′=5 | The two embeddings ℚ(i)→Q̄_5 (i ↦ ±√−1 ∈ ℤ_5) give the two places above 5; each gives a companion. | Quantifying over ι is correct |
| §6.6, first Check | ℓ=2, p=5, Frobenius 3 | 3∈ℤ_2^×, so the sheaf is lisse. val_3(3)=1, so it is not plain. A continuous 3-adic character takes unit values, and 3 is not a unit. | True; hypothesis needed |
| §6.6, second Check | d=1 and d=2 | P_x is T²−1 for d=1 and (T−1)² for d=2. F_L=ℚ; −1∈ℤ_ℓ′^×, including ℓ′=2. | True |
| §6.6, third Check | L=L₁⊕L₁, L₁ of rank r₁ | The companion has rank 2r₁ and polynomial P_x(L₁)²; a single companion of L₁ has rank r₁. | True |
| §6.6, semisimplicity of ⊕L′_i^(m_i) | LL (v): companions irreducible over Q̄_ℓ′ | A direct sum of irreducibles is semisimple; ∏ι(P_x(L_i))^(m_i)=ι(P_x(L)). | Conclusion holds |
| New Downstream consumers lines | KloostermanSheavesAndBesselIsocrystals §5.2 and ShimuraVarietiesPartII §7.4 at this head | Kloosterman §5.2's route and *Needs* line apply §1.22. ShimuraVarietiesPartII §7.4's *Needs* line lists §6.6. | Both lines true |
| [VL-Est] reference | VL-Est title pages | Bull. SMF 139 (2011), no. 4, 455–477; Proposition 2.1 on p. 461. | Matches |

- **Source locators checked against the text: 5.**
  - VL-Est Proposition 2.1, Corollary 1.2, Lemma 1.3 and Proposition 1.1 (VL-Est lines 185–290). Read from Numdam through the sources service; the roadmap's source manifest does not record VL-Est yet.
  - VL Notation 8.22 and Proposition 8.23, p. 117 (VL lines 6283–6303). This is seeded target §0.14, which §1.22 relies on.
  - LL Theorem VII.6, p. 198 (LL lines 11421–11443). This is seeded target §6.2, which §6.6 relies on.
  - Chin Theorem 4.6, p. 15 (Chin lines 559–572).
  - KZ §5.3.1 (KZ lines 2353–2366).
  - The other 13 seeded targets fall in untouched text that the change does not affect.
- **Supplier sections opened:** SmoothRepresentationsOfLocalGroups §SR.4.1 (main); FunctionFieldArithmetic §§6.5–6.6 (main and head); KloostermanSheavesAndBesselIsocrystals §5.2 and its contract gap:cuspidal-newton-bound (main and head); ShimuraVarietiesPartII §7.4 and its §6.6 contract (head).
- **Cross-roadmap citations of the change resolved: 4.** The ids 1.22 and 6.6 are unused in the README at the merge base. No roadmap on main or at an open head cites them, except inside this pull request.
- **Ownership against main and the 412 open heads.** I searched the roadmap search tool for Lafforgue's estimate and for ℓ-adic companions of semisimple sheaves on curves, and found no other statement. PotentialAutomorphyDworkMotivesPartII has crystalline companions, which are a different object.
- **Automatic checks.** The worker's run passed every check. My rerun of the gate passed every check on this folder. Dependency check: `depcheck: 34 roadmaps, 173 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so no `#check` comparison or one-tactic probe applied.
- **Diff.** One file changed, 34 insertions and 0 deletions; no heading or layer removed or retitled; no change outside the pull request's own folders.
- **Pull request text, read against the head.** The table row "§1.22, §6.6", the skipped ids (1.15–1.21 and 6.4–6.5 are other roadmaps' sections or VL items), "README files only", "Every cited roadmap is on `main`" and the list of statements resting on a source: none is contradicted.

Downstream use: KloostermanSheavesAndBesselIsocrystals §5.2's use of the bound, 6 clauses: split group → §1.22's hypothesis; cuspidal eigenfunction → §0.14; finite-order central character → the consumer's own argument; Satake class via h_{V,v} → §1.12; ν ≤ ρ → §1.22; transport of the consumer's Q̄_ℓ-valued eigenfunction to Q̄_p values → FunctionFieldArithmetic §6.5 (number-field models).

Downstream use: ShimuraVarietiesPartII §7.4's companion step, 5 clauses: smooth open curve → §6.6; semisimple lisse sheaf → §6.6; algebraic eigenvalues that are units away from p → ShimuraVarietiesPartII §7.3; embeddings of a number field → §6.6; companion with matching polynomials → §6.6.

Overlap check: read GlobalShtukasAndFunctionFieldLanglandsPartII, HeckeStacksAndLocalShtukas and GeometricSatakeAndFusion, the closest roadmaps on main and the only open ones. None of them states the cuspidal p-adic Newton bound or ℓ-adic companions of semisimple sheaves on open curves, so nothing is shared. KloostermanSheavesAndBesselIsocrystals is a consumer of §1.22; its §5.2 states only the Bessel specialisation. The seven open pull requests that also change files of this pull request conflict with it only in other folders, not in this one.

Source independence: changed passages only. Three passages were compared with 3 sources: the §1.22 statement and Checks with VL-Est Proposition 2.1 and §1 (in French), and the §6.6 statement and proof with LL Theorem VII.6 and Chin Theorem 4.6. None is shared. The README defines ν through pairings with characters; the source defines N_p through v_p on the dual torus modulo W. The only shared clause, "ρ − ν is a nonnegative combination of positive coroots", is forced by the definition. VL has the largest share of locators in the README, 54 of 133. The change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: §1.22 is V. Lafforgue's p-adic Hecke-eigenvalue estimate (Bull. SMF 2011), the automorphic analogue of Katz–Mazur. KloostermanSheavesAndBesselIsocrystals §5.2 uses it for generic ordinarity of Bessel isocrystals. §6.6 extends L. Lafforgue's companions (Theorem VII.6) and Chin's Theorem 4.6 to semisimple sheaves on open curves, for Kisin–Zhou's ℓ-independence (KZ Proposition 5.3.5). This rests on the README and the VL-Est introduction.

## Not verifiable

- None for the changed text. Del73 and Harder, settled as uncertified, lie in text this change does not touch.
- Ownership against open pull requests that were not checked out for this review was checked only through the roadmap search tool at their heads.

Automatic checks set aside as false positives: the check that a pull request edits nothing outside its own roadmap folders, rerun on this folder alone without the pull request's list of folders, flagged the 22 other roadmap folders this pull request changes. Those folders are the pull request's own, and the same check run with that list did not flag them.

## Source issues

- none

## For the human reviewers

- none
