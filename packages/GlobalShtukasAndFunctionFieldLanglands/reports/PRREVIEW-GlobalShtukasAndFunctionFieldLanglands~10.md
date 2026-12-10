# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `b1afaa5`. I read §1.22 against V. Lafforgue's Proposition 2.1 (with Proposition 1.1, Corollary 1.2 and Lemma 1.3), read §6.6 against §§6.1–6.2, L. Lafforgue's Theorem VII.6 and Chin's Theorem 4.6, recomputed every new Check, and checked the two new consumer lines, the new reference and the pull request's text. Both statements are true as written and there is no finding. There are three small corrections (a hypothesis of §1.22 that its source does not need, a Satake input that the supplier cited by §1.22 does not give, and a scope bullet that omits §1.22) and two format notes; nothing is left for a human to decide.

## Previous findings

- None: the previous review read this same head and accepted it with no finding. Its three small corrections and two format notes still apply to the text and are given again below.

## C01 — §1.22 asks for a central character of finite order, which Lafforgue's Proposition 2.1 does not need

The clause "that has a central character of finite order" (§1.22, line 759) makes the target narrower than its source, and the first Check (line 765) presents the clause as what excludes the degree character. Proposition 2.1 of VL-Est (p. 461) assumes only a cuspidal function modulo a central lattice that is a Hecke eigenvector at x. Its proof shows that every eigenvalue χ(h), h in the ℤ-valued Hecke algebra, is an eigenvalue of an integer matrix indexed by the finite support of cuspidal functions; for a central cocharacter λ the operators c_λ and c_{−λ} are inverse, so χ(c_λ) is a unit and the central part of ν_v vanishes with no hypothesis on a central character.

The clause is also automatic when a central character exists: modulo Ξ the centre acts on level-N functions through the finite group of §0.10. And the character a ↦ q^(deg a) is not a function modulo Ξ at all, since a generator of Ξ of degree d ≠ 0 multiplies it by q^d ≠ 1. The clause could be dropped (KloostermanSheavesAndBesselIsocrystals §5.2, which verifies it, is unaffected), or kept with a remark that it is automatic; in either case the first Check would say that the degree character is excluded because it is not Ξ-invariant.

## C02 — The Satake supplier cited by §1.22 inverts p, while the estimate rests on the Satake transform with p kept

The *Needs* line of §1.22 (line 771) names SmoothRepresentationsOfLocalGroups §SR.4.1 as the Satake input. SR.4.1 states the raw and normalized transforms over a coefficient ring in which p is invertible, with values over ℤ[q⁻¹]; in such a ring nothing p-adic is left to bound. The proof of Proposition 2.1 goes through Corollary 1.2, which uses Gross's description of the image of the ℤ-valued spherical algebra (VL-Est Proposition 1.1: S(c_λ) is q^⟨λ,ρ⟩[V_λ] plus an integer combination of the q^⟨μ,ρ⟩[V_μ], μ < λ), and Lemma 1.3 turns p-integrality of the eigencharacter into ν_v ≤ ρ. §1.12's integral basis is over O_E with ℓ ≠ p and does not give this either.

An implementer therefore finds no owner for the p-integral statement. One sentence of route would settle it, for example: "The ℤ-valued Hecke operators act by integer matrices on the finite support of cuspidal functions (§0.14), so the eigencharacter is p-integral; Gross's description of the Satake image of the ℤ-valued algebra and Lafforgue's Lemma 1.3, both part of this target, give ν_v ≤ ρ (VL-Est, Proposition 1.1, Corollary 1.2, Lemma 1.3)."

## C03 — The Layer 1 bullet of Scope and ownership does not mention §1.22

The Layer 1 bullet (line 2157) ends with "its comparison with spherical functions and the integral version (Layer 1)", so a reader who looks in the list of owned material for the owner of the p-adic bound does not find it. (§6.6 is covered by the Layer 6 bullet's companions on curves.) Adding "and V. Lafforgue's p-adic Newton bound for the Satake parameters of cuspidal Hecke eigenfunctions" to the bullet would repair it.

## N01 — `cuspidalSatake_newton_le_rho` is declared nowhere

"Prove cuspidalSatake_newton_le_rho:" (§1.22, line 759) reads as a declaration name, but `Suggested.lean` declares nothing. Write "Prove that ν_v ≤ ρ", or say that the name is proposed.

## N02 — The *Needs* line of §1.22 omits FunctionFieldArithmetic §6.6

The third Check (line 767) takes a_v = q_v + 1 from FunctionFieldArithmetic §6.6; the *Needs* line (line 771) and the Layer 1 Dependencies do not list it. Add "FunctionFieldArithmetic §6.6 (used by a Check only)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.22 against VL-Est Prop. 2.1, p. 461 | VL-Est lines 262–290 | Source: split G, cuspidal modulo central lattice, eigen at unramified x, v_p(q^deg x)=1, N_p(c)≤ρ. README: same over Q̄_p, plus finite-order central character. | Agrees; extra hypothesis (C01) |
| §1.22, ρ and the order | VL-Est lines 181–184, 80–82 | Source: 2ρ = sum of positive roots of G = positive coroots of Ĝ; μ≤λ iff λ−μ is a nonnegative combination of positive coroots of Ĝ. README: the same. | Agrees |
| §1.22, Q̄_p values against the source's Q̄ | VL-Est lines 282–290 | χ(h) is an eigenvalue of an integer matrix on the finite support, hence an algebraic integer in any field of characteristic 0. | Q̄_p form follows |
| §1.22, convention c against c⁻¹ and ±√q | s_v ↦ s_v⁻¹; √q ↦ −√q | ν ↦ −w₀ν, and −w₀ fixes ρ and permutes positive coroots; sign change multiplies s_v by a central element of valuation 0. | Bound independent of both |
| §1.22, first Check, G_m | finite-order χ; a ↦ q^(deg a) | ρ=0; roots of unity give ν=0; degree character gives q_v^(±1), ν=±1, infinite order, and a degree-d element of Ξ scales it by q^d≠1. | True; excluded already by Ξ (C01) |
| §1.22, second Check, GL₂ | T²−a_vT+c, val(c)=1 | val(a_v)≥1/2: roots (1/2,1/2). 0≤val(a_v)<1/2: roots (val a_v, 1−val a_v). val(a_v)<0: a root of negative valuation. So val α, val β ∈ [−1/2,1/2] ⇔ val(a_v)≥0. | Equivalence holds both ways |
| §1.22, third Check | q_v=3 | a_v=4; roots of T²−4T+3 are 3, 1; {α,β}={3^(1/2),3^(−1/2)}; ν=(1/2,−1/2)=ρ. diag(3,1/3): ν=(1,−1), ρ−ν=−ρ. | True |
| C02, Satake input | SR.4.1 at this head; VL-Est lines 185–245 | SR.4.1: coefficient ring with p invertible, values over ℤ[q⁻¹]. Cor. 1.2: image of the ℤ-algebra has ℤ-basis q^⟨λ,ρ⟩[V_λ]. | Input not supplied (C02) |
| §6.2 (cited by §6.6) against LL Thm VII.6, p. 198 | LL lines 11421–11443 | Smooth curve, irreducible, finite determinant: number field E⊂Q̄_ℓ; irreducible companion at each λ∤q, defined over a finite extension of E_λ. | Agrees |
| §6.6 hypothesis against Chin §2 and Thm 4.6, p. 15 | Chin lines 119, 559–572 | Plain = unit at every prime ≠p; irreducible plain lisse sheaf on a smooth curve lies in an E-compatible system. Eigenvalues of L = union over the L_i. | "Equivalently" holds |
| §6.6, proof | E=ℚ(i), ℓ′=5 | i ↦ ±√−1 ∈ ℤ_5 give the two places above 5; each ι|E_i picks a place and extends to the finite extension. ∏ι(P_x(L_i))^(m_i)=ι(P_x(L)). | Statement follows from §6.2 |
| §6.6, semisimplicity of the sum | irreducible over a finite K, extended to Q̄_ℓ′ | Scalar extension in characteristic 0 keeps semisimplicity; direct sum of semisimples is semisimple. | Holds |
| §6.6, first Check | ℓ=2, p=5, Frobenius 3 | 3∈ℤ_2^×, so n ↦ 3^n extends to Ẑ. val_3(3)=1 with 3≠5: not plain. A 3-adic character has unit values. | True |
| §6.6, second Check | d=1, 2 | P_x = T²−1 and (T−1)²; coefficients in ℚ; −1∈ℤ_ℓ′^× for every ℓ′. | True |
| §6.6, third and fourth Checks | L₁ of rank r₁ | L′₁⊕L′₁ has rank 2r₁ and polynomial ι(P_x(L₁))²; a compositum of finitely many finite extensions of ℚ_ℓ′ is finite. | True |
| Consumer lines 2149–2150 | KloostermanSheavesAndBesselIsocrystals §5.2, ShimuraVarietiesPartII §7.4 at this head | §5.2's route and *Needs* apply §1.22; §7.4's *Needs* lists §§6.1–6.2 and 6.6. | Both true; no statement or instruction in them |
| Reference line 2326 | VL-Est title page | Tome 139, fascicule 4, 2011, pages 455–477. | Matches |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.22 | SmoothRepresentationsOfLocalGroups §SR.4.1 | yes | yes for the definition of s_v through `h_{V,v}`; not the p-integral form the source's proof uses | C02 |
| §1.22 (Check) | FunctionFieldArithmetic §6.6 | yes | yes: the constant function has eigenvalue q_v + 1, parameters q_v^(±1/2) | not in *Needs* (N02) |

- Source locators checked against the text: 4 — VL-Est Proposition 2.1 with Proposition 1.1, Corollary 1.2, Lemma 1.3 (read from Numdam); LL Theorem VII.6; Chin §2 definition of plain and Theorem 4.6. Of the seeded sample, §1.22 is changed text and §6.2 is cited by the change; the other 13 targets lie in untouched text the change does not affect.
- The locator "Proposition 2.1" of [VL-Est] was already given by the consumer's README on `main` (KloostermanSheavesAndBesselIsocrystals, supplier contracts), as a new section's source must be.
- Cross-roadmap citations resolved at this head: 4 (SR.4.1, FunctionFieldArithmetic §6.6, Kloosterman §5.2, ShimuraVarietiesPartII §7.4). Ids 1.22 and 6.6 were unused at the merge base.
- Ownership: a search of the roadmaps on `main` and at the open heads for Lafforgue's estimate and for companions of semisimple sheaves found no other statement of either; the only other hits are the reference entry of KloostermanSheavesAndBesselIsocrystals.
- Automatic checks: the worker's run passed all of them. Dependency check rerun: `depcheck: 34 roadmaps, 173 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no output. The file is unchanged and declares nothing, so there is nothing to `#check` or probe; the two new statements are not statable at the pins for the reasons its docstring already gives (no cusp space, no lisse ℓ-adic sheaves).
- Record: one file changed, 34 insertions, 0 deletions; no layer or heading removed or retitled; no existing line altered.
- Pull request text against the head: the table row "§1.22, §6.6", the skipped ids, "README files only (23)", §1.22 listed among targets resting on a source, and "Every cited roadmap is on `main`" are not contradicted.

Downstream use: KloostermanSheavesAndBesselIsocrystals §5.2's bound, 5 clauses: split group → §1.22; nonzero cuspidal eigenfunction → §0.14; finite-order central character → the consumer's own argument; Satake class through `h_{V,v}` → §1.12; ν_v ≤ ρ → §1.22.

Downstream use: ShimuraVarietiesPartII §7.4's companion step, 4 clauses: smooth open curve and semisimple lisse sheaf → §6.6; eigenvalues algebraic and units away from p → the consumer's §7.3; embedding of the number field → §6.6; companion with matching polynomials → §6.6.

Overlap check: read GlobalShtukasAndFunctionFieldLanglandsPartII, HeckeStacksAndLocalShtukas, GeometricSatakeAndFusion; nothing shared. The open pull requests that also change files of this pull request conflict with it in other folders only.

Source independence: changed passages only; 3 passages compared with 3 sources (the §1.22 statement with VL-Est Proposition 2.1, in French; the §6.6 statement and proof with LL Theorem VII.6 and Chin Theorem 4.6), none shared; largest share VL, 54 of 92 source lines; the change adds, removes and reorders no layer, so the arrangement was not compared.

Research link: §1.22 is V. Lafforgue's p-adic estimate for Hecke eigenvalues (Bull. SMF 2011), used by KloostermanSheavesAndBesselIsocrystals for generic ordinarity of Bessel isocrystals; §6.6 extends the companions of L. Lafforgue (2002, Theorem VII.6) and Chin (Theorem 4.6) to semisimple sheaves, as Kisin–Zhou's ℓ-independence uses. Rests on the README and the sources read.

## Not verifiable

- None in the changed text. Del73 and Harder, cited by locator only, lie in text the change does not touch.

## Source issues

- none

## For the human reviewers

- none
