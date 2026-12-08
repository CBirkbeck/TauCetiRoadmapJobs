# Review of GenericQuantumGroupTensorCategories (pull request #4750 at 331255c)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding. The roadmap still restricts every statement to characteristic zero and to semisimple data, although each supplier it consumes and each argument it gives holds over any field with `q` not a root of unity and for every root datum of finite type, so the library would be left without `O_q` over `𝔽_p(t)` and for `GL_n`. Of the four earlier findings, three are repaired (the ambient dual, the locators, the Lean file) and this one is repaired in part (algebraic closure is gone). The conventions, the six sections and the worked examples were recomputed and are correct. There are four small corrections and three format notes; two points are left for the human reviewers.

## R01 (P2) — The restriction to characteristic zero and semisimple data is used by no argument and is narrower than every supplier

A reader who needs `O_q(GL_n)`, or `O_q(SL₂)` over a field of positive characteristic with transcendental `q`, finds them excluded by the Conventions ("`k` is a field of characteristic zero", line 41; "positive characteristic and reductive central tori are not additional obligations of this proposal", lines 45–46) and by the scope ("Only characteristic-zero semisimple generic q is in this roadmap", lines 239–240). A roadmap states the general result; here the general result needs no new argument.

How I know. Each input is already general: QuantumGroupsAtRootsOfUnity states its Layers 1–2 for any field and any root datum of finite type (its Conventions give `GL_n` with the trace form on `X^W`), and its Layer 3 is headed "`q` not a root of unity" with no condition on the characteristic; KacMoodyPartII 1.2–1.3 give simplicity, the one-dimensional highest-weight line and complete reducibility "over every `(k, q)` of the Conventions, in every characteristic"; QuantumEnvelopingAlgebras states Layers 1–2 over an arbitrary field. Each argument of this README is characteristic-free: in 0.1 the denominators `q^s − q^{−s}` and the quantum factorials are units exactly when `q` has infinite order; in 2.1 `End_U(V(λ)) = k` comes from the highest-weight line, and Jacobson density and the matrix-coalgebra classification of 2.2 hold over any field. The one place where the supplier itself says characteristic zero (its 1.1: every `U_k`-linear map is graded) is immediate here in every characteristic, because `μ ↦ (q^{⟨μ,y⟩})_y` is injective when `q` has infinite order. Instances the text excludes and on which every statement of Layers 0–2 holds: `k = 𝔽_p(t)`, `q = t²`, type `A₁`, `X = P` (twist `t³` on `V(ω)`, braiding eigenvalues `t` and `−t⁻³`); and `GL₂` with the trace form, `X = ℤ²`, `X⁺ = {(a,b) : a ≥ b}`, where `O_q = ⊕_{X⁺} V(λ)* ⊗ V(λ)` is the quantum coordinate algebra of `GL₂`.

Smallest change: in the Conventions let `k` be any field and `q ∈ k×` of infinite order, and let the datum be any root datum of finite type with the supplier's chosen form on `X^W`; replace `Q ⊂ X ⊂ P` by "any `X`"; add to 0.1 the sentence that weights are separated by the `K_y`-eigenvalues, so every module map is graded; change the summary and the scope sentence to match. "Not fusion" stays true for every nonzero `X` (a torus included). Nothing else in the layers changes.

## C01 — The source cited for "the general proof" in 2.1 and 2.2 is stated over an algebraically closed field

In the Source lines of 2.1 (lines 184–186) and 2.2 (lines 210–211) EGNO Theorem 5.4.1 and §1.10 are given as the general proof. EGNO's Chapter 1 opens with the standing assumption that all fields are algebraically closed (EGNO line 573), and `O_q(G)` is introduced there for simply connected `G` with the decomposition asserted, not proved (EGNO lines 5461–5466). The README works over a non-closed `k`, and its actual route is its own: density for split simples and matrix coalgebras. Say so: cite NonsymmetricTannakaReconstruction 1.1 and 3.2 (stated over any field) as the reconstruction input, and EGNO as the source of the definition and of the algebraically closed, simply connected case.

## C02 — `D` names two things, and its relation to the supplier's `L` and `s` is not stated

The Conventions choose any `D > 0` with `D(λ,μ) ∈ ℤ` and `t^D = q` (lines 49–51), while 1.1 says "`D` acts by `b(λ,μ)`" for the Cartan operator of `c = τDΘ` (line 113). The supplier fixes `L` as the least such integer and `s^L = q`, and the contract says "Use its … fractional-power choice" (line 247). The two agree only through `L ∣ D` and `s = t^(D/L)`, which gives `b(λ,μ) = s^(L(λ,μ))`; an implementer has to find this. State it in the Conventions, and give the integer another letter.

## C03 — The dictionary of HopfBraidingAndDoubles is cited for an algebra to which its hypotheses do not apply

1.1 and 1.2 need HopfBraidingAndDoubles §§1.1–1.3 and 2.1–2.2 (lines 126–127, 143–144). That roadmap defines an R-matrix as a unit of `H ⊗ H` (its 1.1) and a ribbon element as a central unit of `H` (its 2.2), and its 1.2 warns that the argument does not apply to finite modules over an infinite-dimensional algebra whose braiding comes from a completed R-matrix. The README itself says `R` is not in `U_q ⊗ U_q`, so `u` and `v` are operators, not elements. What is used is the convention only (`c = τR`, `θ` the action of `v⁻¹ = u⁻¹g`); the leg identities on modules come from the hexagons of QuantumGroupsAtRootsOfUnity 2.1–2.2. Say that the supplier is cited for its conventions and that the operator-level identities are proved in 1.1 from the supplier's hexagons.

## C04 — RepresentationTheory/SemisimpleAlgebras is a supplier of 2.1 but is in neither list of suppliers

2.1 takes "the general double-centralizer/density refinement" from RepresentationTheory/SemisimpleAlgebras Layer 3 (lines 182–183); the section "Exact supplier contracts" has no entry for it and the description's supplier list omits it. Add it to both (it is on main, so no ordering changes). In the description, "admitted targets are not proven results" describes no declaration of this head: the Lean file states nothing.

## N01 — TeX-style sub- and superscripts stand outside code spans

Fifteen places, for example `q_i=q^{d_i}`, `K_i=K_{d_i h_i}` (line 35), `θ_{V⊗W}=…` (line 62), `g=K_{-y_{2ρ}}` (line 134), `q^{3/2}` (line 219). Put each formula in a code span.

## N02 — Sentences that narrate the drafting

In the README: the "Authorship and sources" paragraph ("author-side source/interface repairs"), "owner-selected scope … obligations of this proposal" (lines 44–46), "rather than attributed to an unspecified Kassel chapter" (line 148). In the Lean docstring: "OD elaboration status is recorded separately in the submission ledger", and the title "carrier audit" where "target signatures" is the house form. A reader a year from now cannot place these.

## N03 — Two unclear phrases

"Include the extensions needed for ρ … in the same rational lattice and denominator" (lines 53–54): only `2ρ ∈ X` is used, in `b(λ, λ+2ρ)`; say that. "`O_q` is an actual Hopf subalgebra of the full convolution algebra" (lines 167–168): `U*` is only an algebra; "a subalgebra of `U*` carrying a Hopf structure" is what is proved.

## Verified sound

Earlier findings at this head: the ambient finite dual, repaired ("Define `O_q` as the span in the full linear dual `U*`", line 154; "no restricted-dual supplier is presumed", line 284); the standing hypotheses, partly ("Algebraic closure is unnecessary", line 42; characteristic zero and semisimple kept: R01); the locators, repaired (each of 1.1–2.2 has EGNO or supplier locators at the claim; see C01); the missing Lean file, repaired (present, elaborates). Earlier corrections: the duplication of the supplier's 3.1 and 1.7, repaired (0.2 now consumes them); the specialization map, repaired (0.1 constructs it); "Layers 1–3", repaired; `HopfModuleCat`, repaired; the description, repaired in the points raised.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `b`, `K_i` eigenvalue | `A₂` roots; weight `λ` | `b(α₁,α₂)=t^{−D}=q⁻¹`; `K_{d_ih_i}` acts by `q^{d_i⟨λ,h_i⟩}=q_i^{⟨λ,h_i⟩}` | true | C02 |
| Conventions: change of root `t→ζt` | `ζ^D=1`, `λ∈Q` | factor `ζ^{D(α_i,μ)}=ζ^{D d_i⟨μ,h_i⟩}`; trivial only if `D ∣ D(λ,μ)`; on `Q×X` exponent in `Dℤ`: unchanged | consistent with line 98 | none |
| 0.1 `U_q ≅ k⊗_A U_A` | `q` of infinite order, any characteristic | denominators `q^s−q^{−s}≠0`; localising `A` at them equates `A[Y]` and the toral integral form | true, char-free | R01 |
| 0.1 type-1 subcategory, morphisms | `q` infinite order, `μ≠μ'` | some `y`: `q^{⟨μ,y⟩}≠q^{⟨μ',y⟩}`; every module map graded | true, char-free | R01 |
| 0.2 `Δ(λ)≅V(λ)`, dual `V(−w₀λ)` | `A₁`, `λ=nω` | `dim=n+1` both sides; `−w₀λ=λ`; supplier 3.1 and 1.7 exist | true, consumed | none |
| 1.1 `c=τDΘ` on `V(ω)⊗V(ω)` | `A₁`, `X=P`, `t²=q` | `c(v₀⊗v₀)=t`; on the other block `(tx)²−(q−q⁻¹)(tx)−1=0`, so `x=t`, `−t⁻³`; `F`-linearity: both sides `t⁻¹(q·a+b)` | equals supplier's `s`, `−s⁻³` | none |
| 1.1 value on highest vectors | `v_λ⊗v_μ` | `Θ_ν` for `ν>0` has `E` on `v_μ`: zero; scalar `b(λ,μ)` | true | none |
| 1.2 `θ=u⁻¹g`, `θ_{V(λ)}=b(λ,λ+2ρ)` | `A₁`, `λ=ω`; lowest vector | `u=q^{−(λ,λ)}`, `g=q^{(λ,2ρ)}`; `(ω,ω+α)=3/2`, `θ=t³` | true; supplier Check `s³` | C03 |
| 1.2 quantum dimension | `V(ω)` | `tr K^{∓1}=q+q⁻¹` both traces | true | none |
| 2.1 product, coproduct, antipode on coefficients | evaluate at `x`, `x⊗y` | `Σf(x₁v)g(x₂w)=(f⊗g)(x(v⊗w))`; `Σf(xe_i)e_i*(yv)=f(xyv)`; `Σf(S(x₁)e_i)e_i*(x₂v)=ε(x)f(v)` | true | N03 |
| 2.1 `O_q=⊕V(λ)*⊗V(λ)`, `End=k` | `k=ℚ`, `q=2`; `k=𝔽_p(t)`, `q=t²` | highest line 1-dimensional, endomorphism scalar; density gives `U→⊕End V(λ_i)` onto | true over any field | R01, C01 |
| 2.2 right coaction and tensor | `v↦Σe_i⊗c_{e_i*,v}` | both iterates `Σe_i⊗c_{e_i*,e_j}⊗c_{e_j*,v}`; `ρ(v⊗w)` has coefficient `c_{e_i*,v}c_{e_j*,w}` | comodule, monoidal; matches supplier convention | none |
| 2.2 `r(c_{f,v},c_{g,w})=(f⊗g)(R(v⊗w))` | supplier 3.2; EGNO Def. 8.3.19 | supplier `(μ⊗λ)(τR(v⊗w))=(λ⊗μ)(R(v⊗w))`; `R₁₃R₂₃` gives `r(ab,c)=Σr(a,c₁)r(b,c₂)`; braiding `Σe_j⊗e_i r(·,·)=τR` | directions agree | none |
| Headline: braided equivalence modules ↔ comodules | `X=0`; `A₁`; `GL₂` | `X=0`: `Vec`, `c=τ`, `θ=1`; `A₁`: `X⁺=ℕω` infinite; `GL₂`: holds, excluded by text | true where stated | R01 |
| Worked examples | `A₁`: `n≥1`, `n=0`; `X=Q⊂P` | `2(n+1)=(n+2)+n`; `2·1=2`; `b_P(α,α)=t⁴=q²=b_Q(α,α)` | true | none |

- Source locators checked against the text: 10 in EGNO (§1.10 and Theorem 1.10.1, lines 1163–1180; Theorem 5.4.1, lines 5099–5110; Definition 5.8.5 and Exercise 5.8.6, lines 5461–5473; Definition 8.3.19, Example 8.3.20, Exercise 8.3.23, lines 9968–10003; Definition 8.11.1, Proposition 8.11.2, lines 10974–10983), and 2 entries of the authors' corrections (after Example 8.3.20; Proposition 8.11.2). All are where the README says.
- Library declarations opened at the pin: `jacobson_density`, `Module.Finite.toModuleEnd_moduleEnd_surjective` (`Mathlib/RingTheory/SimpleModule/Basic.lean`); `TauCeti.FiniteHopfModuleCat` (`TauCeti/Algebra/Category/FiniteHopfModuleCat`), `TauCeti.FGComoduleCat`, `TauCeti.UqSl2` (`TauCeti/QuantumGroups/UqSl2`, rank one only); no quantum enveloping algebra of a Cartan datum at the pin.
- Cross-roadmap citations resolved: QuantumGroupsAtRootsOfUnity 0.4, 1.1, 1.2, 1.7, 2.1–2.3, 3.1–3.3 (open head); QuantumEnvelopingAlgebras 1.1–1.5, 2.3, 3.1–3.2 and KacMoodyPartII 1.2–1.3 (main); NonsymmetricTannakaReconstruction 1.1–1.3, 2.1–2.4, 3.1–3.3 (open head); HopfBraidingAndDoubles 1.1–1.3, 2.1–2.2 (open head); RepresentationTheory/SemisimpleAlgebras Layer 3 (main); PivotalSpherical (main). All exist.
- Dependency check: `depcheck: 49 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none.
- Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning. It declares nothing, so there is no signature to compare and no one-tactic probe to run; the docstring's reason (no `U_q` of a root datum at the pin) is right, and a supplier's roadmap file cannot be imported.
- Headline theorems: the algebra comparison (0.1), the coalgebra decomposition (2.1), the braided comodule equivalence (2.2); none statable at the pins, each named in the docstring.
- Downstream use: braided equivalence of finite type-1 `U_q`-modules with finite `O_q`-comodules, 7 clauses: datum, `k`, `q`, `t` → Conventions, QuantumEnvelopingAlgebras 0.1; `U_q` as a Hopf algebra → its 1.1–1.2; the module category with tensor and duals → QuantumGroupsAtRootsOfUnity 1.1, 0.1 here, `TauCeti.FiniteHopfModuleCat`; braiding → its 2.2, 1.1 here; `O_q` → 2.1; comodule category and braiding from an R-form → `TauCeti.FGComoduleCat`, NonsymmetricTannakaReconstruction 3.1; the equivalence → 2.2 with that roadmap's 1.1, 2.2, 3.2.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, NonsymmetricTannakaReconstruction, PivotalSpherical, KacMoodyPartII, QuantumGroupsAtRootsOfUnity; shared: reconstruction of a coend and its R-form is owned by NonsymmetricTannakaReconstruction (cited); `O(SL_q(2))` by generators is its §2.6 example; `O_q` of a general datum inside `U*` and its decomposition are owned here and by nobody else.

Source independence: 8 passages compared with 2 sources (EGNO and its corrections), none shared; largest share EGNO, 13 of 13 claim-level locators; contents compared with EGNO: independent (Layer 0 has no counterpart, Layer 1 draws on §§8.3 and 8.11, Layer 2 on §§1.10, 5.4 and 5.8, in neither its order nor its scope). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015 (Definition 5.8.5) with the coquasitriangular structure of their Definition 8.3.19, built on the generic representation theory of Lusztig 1993 and Jantzen 1996 as the README cites them; rests on the README and on EGNO as read.

## Not verifiable

- Kassel, *Quantum Groups*, Proposition XV.2.2 and pp. 371–372; Jantzen, *Lectures on Quantum Groups*, Introduction pp. 2–3 and Chapters 5, 7, 8; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6: no legal open copy; they appear in the References only, and no statement of the layers rests on them.
- HopfBraidingAndDoubles and QuasiHopfAlgebrasAndTwists were read through the search over open heads, not from a checkout.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in EGNO at Proposition 8.11.2, printed page 221: the source says the balancing of a ribbon Hopf algebra is the action of the ribbon element `v`; it should be the action of `v⁻¹`, with Definition 8.11.1 unchanged; affects nothing; corrected in print at the authors' corrections, entry for p. 221.
- **Error** in EGNO at the paragraph after Example 8.3.20, printed page 201: the source says the braiding on left comodules is `R₁₃` applied after the two coactions; it should be `x⊗y ↦ R(y₋₁,x₋₁) y₀⊗x₀`, with the flip; affects nothing; corrected in print at the authors' corrections, entry for p. 201.

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel could not be read; wording and arrangement were compared with EGNO only, which carries all 13 claim-level locators.
- **Scope.** The README's "Authorship and sources" paragraph (lines 26–30) says the draft and its repairs were AI-assisted and "does not claim independent expert review"; the subject is in the refereed literature (EGNO §5.8, §8.3).
