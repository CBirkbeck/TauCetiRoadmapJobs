# Review of GenericQuantumGroupTensorCategories (pull request #4750 at 919e04c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review (the restriction to characteristic zero and semisimple data) is repaired, as are its four small corrections and three format notes; the conventions, the six sections and the worked examples were recomputed over an arbitrary field with `q` of infinite order and for reductive and torus data, and agree with the suppliers as they are now. There are two small corrections and two format notes, none blocking. One point is left for the human reviewers: Jantzen, Lusztig and Kassel could not be read.

## C01 — The injectivity half of the algebra comparison in 0.1 uses a dimension count that its `*Needs:*` line does not list

An implementer who proves 0.1 from the listed inputs (QuantumEnvelopingAlgebras 1.1–1.3 and 3.1–3.2, QuantumGroupsAtRootsOfUnity 1.1 and 3.1, line 81) gets surjectivity of `U_q → k⊗_A U_A` and the triangular decompositions on both sides, but not injectivity on the positive and negative halves: that needs `dim f_γ` over `(k,q)` to equal the rank of `U_A^+` in degree `γ`, the Kostant partition number. QuantumEnvelopingAlgebras 3.2 gives the rank; the dimension over an arbitrary `(k,q)` is its 2.3 (the case `λ=0` of the character formula, "`dim f_γ=dim U(n⁻)_(−γ)`"), which 0.1 does not name (0.2 lists 2.3, for characters). Add QuantumEnvelopingAlgebras 2.3 to the `*Needs:*` line of 0.1, with a clause saying it is used for the graded dimension of the two halves.

## C02 — The description does not say that HopfBraidingAndDoubles is itself an open pull request

The description lists two open suppliers that merge first and says "HopfBraidingAndDoubles is a convention comparison only". The README cites that roadmap by section in the `*Needs:*` lines of 1.1 and 1.2 (§§1.1–1.3, 2.1–2.2, lines 127–128 and 147–148) and gives it a subsection under the supplier contracts; it is not on main and is open as #4747. The sections exist at its head and its conventions (`τ∘R`, twist the action of `v⁻¹`, `g=uv⁻¹`) are the ones the README states, so nothing is wrong in the mathematics; a reader of the description cannot tell that these section citations resolve only once #4747 merges. Add to the description: "HopfBraidingAndDoubles (#4747, open) is cited by section for conventions only; the conventions are restated in this README's Conventions, so no result waits on it."

## N01 — Two abbreviations are never introduced

"QEA" (lines 81, 253, 273) and "KMII" (line 275) stand for QuantumEnvelopingAlgebras and KacMoodyPartII; write the names, as the other citations do.

## N02 — One sentence of status, and one very long docstring line

"This supplier is on main." (line 299) describes the repository at one moment; drop it. The first paragraph of the module docstring of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean` is a single line of about 700 characters; wrap it.

## Verified sound

Previous review, finding by finding at this head. R01 (characteristic zero and semisimple only): repaired ("`k` is any field and `q∈k×` has infinite order", line 40; "semisimple, reductive and torus data are included", line 36; the weight-separation sentence in 0.1, lines 77–80; scope, lines 255–257). C01 (EGNO cited as the general proof): repaired ("the simply connected, algebraically closed example", lines 188–193; 217–220). C02 (`D` used twice, relation to `L`, `s`): repaired (`M`, `s=t^(M/L)`, lines 43–47). C03 (HopfBraidingAndDoubles hypotheses): repaired ("cited only for the conventions", lines 118–120; 288–293). C04 (SemisimpleAlgebras missing from the contracts): repaired (lines 295–299; description lists it). N01–N03: repaired (formulas in code spans; authorship paragraph rewritten; "Only `2ρ∈X`", line 48; "subalgebra of `U*` carrying its own Hopf structure", line 172).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `b`, `M`, `s` | `A₁`, `X=P`, `L=2`; `M=2`, `M=4` | `b(ω,ω)=t^{M/2}`; `s=t^{M/L}`, `s^L=t^M=q`; `t^{M(λ,μ)}=s^{L(λ,μ)}` | true | none |
| Conventions: `K_i` eigenvalue | weight `λ`, `K_i=K_{d_ih_i}` | `q^{d_i⟨λ,h_i⟩}=q_i^{⟨λ,h_i⟩}`; agrees with EGNO corrections p. 104 | true | none |
| 0.1 quantum factorials invertible | `q` of infinite order, characteristic 0, 2, `p` | `[n]_{q_i}=0` iff `q^{2d_in}=1`: never | true, every characteristic | none |
| 0.1 `U_q≅k⊗_A U_A` | `X=0`; torus; `A₁` | `X=0`: `k=k`; torus: `k[Y]` both sides; halves: surjective graded map, equal dimensions by QEA 2.3 and 3.2 | true | C01 |
| 0.1 every module map graded | `λ≠μ`, `y` with `⟨λ−μ,y⟩=n≠0` | `q^n≠1`, eigenvalue families differ; supplier 1.1 states this for characteristic 0 only | true, every characteristic | none |
| 0.2 `Δ(λ)=V(λ)`, dual `V(−w₀λ)` | `A₁`, `λ=nω`; torus | `dim=n+1` both; `−w₀λ=λ`; torus: dual of weight `λ` is `−λ`, `w₀=1` | true, consumed (supplier 3.1, 1.7) | none |
| 1.1 `c=τDΘ` on `V(ω)⊗V(ω)` | `A₁`, `t²=q` | `c(v₀⊗v₀)=t`; `F`-linearity: both sides `t⁻¹(v₁⊗v₀+q·v₀⊗v₁)`; block: trace `t⁻¹(q−q⁻¹)`, det `−t⁻²`, roots `t`, `−t⁻³` | equals supplier's `s`, `−s⁻³` | none |
| 1.1 highest vectors | `v_λ⊗v_μ` | `Θ_ν`, `ν>0`, applies `E` to `v_μ`: 0; scalar `b(λ,μ)` | true | none |
| 1.2 `θ=u⁻¹g`, `θ_{V(λ)}=b(λ,λ+2ρ)` | `A₁`: `ω`, `2ω`, `0` | `(ω,ω+α)=3/2`: `t³`; balancing on `V(2ω)`: `t²·t⁶=t⁸=q⁴=b(2ω,2ω+α)`; on `V(0)`: `t⁻⁶·t⁶=1` | true; HopfBraidingAndDoubles has twist `v⁻¹`, `g=uv⁻¹` | none |
| 1.2 quantum dimension | `V(ω)` | `tr K^{∓1}=q+q⁻¹` | true | none |
| 2.1 product, coproduct, counit, antipode | evaluate at `x`, `x⊗y` | `Σf(x₁v)g(x₂w)=(f⊗g)(x(v⊗w))`; `Σf(xe_i)e_i*(yv)=f(xyv)`; `Σf(S(x₁)e_i)e_i*(x₂v)=ε(x)f(v)` | true | none |
| 2.1 `O_q=⊕_{X⁺}V(λ)*⊗V(λ)` | `X=0`; torus `X=ℤ`; `GL₂`; `𝔽_p(t)`, `q=t²` | `k`; `k[X]` (characters `y↦q^{⟨λ,y⟩}` distinct); `X⁺={a≥b}`; `End=k` from the highest line, density onto `⊕End V(λ_i)` | true over any field | none |
| 2.2 coaction, tensor product | `v↦Σe_i⊗c_{e_i*,v}` | both iterates `Σe_i⊗c_{e_i*,e_j}⊗c_{e_j*,v}`; `c(φ⊗ψ,m⊗n)=c(φ,m)c(ψ,n)` as in NonsymmetricTannakaReconstruction Conventions | true | none |
| 2.2 `r(c_{f,v},c_{g,w})=(f⊗g)(R(v⊗w))` | supplier 3.2; EGNO Def. 8.3.19 | supplier: `(μ⊗λ)(τR(v⊗w))=(λ⊗μ)(R(v⊗w))`; `(Δ⊗1)R=R₁₃R₂₃` gives `r(ab,c)=Σr(a,c₁)r(b,c₂)`; braiding `Σe_j⊗e_i·r=τR` | directions agree | none |
| Headline: braided equivalence modules ↔ comodules | `X=0`; torus; `A₁`; `GL₂` | `Vec`, `c=τ`; graded spaces with bicharacter `b`; `X⁺=ℕω` infinite; `X⁺={a≥b}` | true | none |
| Worked examples | `A₁`: `n≥1`, `n=0`; `X=Q⊂P`; `𝔽_p(t)`, `M=2` | `2(n+1)=(n+2)+n`; `2=2`; `b_P(α,α)=s'⁴=q²=b_Q(α,α)` for `s=s'²`; `s=t`: twist `t³`, eigenvalues `t`, `−t⁻³` (distinct also for `p=2`) | true | none |

- Source locators checked against the text: 11 in EGNO (§1.10 with Theorem 1.10.1, EGNO lines 1163–1180; the standing algebraic closure, line 573; §5.4 and Theorem 5.4.1, lines 5080–5110; Definition 5.8.5 and Exercise 5.8.6, lines 5461–5473; Definition 8.3.19, Example 8.3.20, Exercise 8.3.23, lines 9968–10003; Definition 8.11.1, Proposition 8.11.2, lines 10974–10983) and 3 entries of the authors' corrections (pp. 104, 201, 221). All are where the README says and support the use made of them.
- Library declarations opened at the pin: `jacobson_density`, `Module.Finite.toModuleEnd_moduleEnd_surjective` (`Mathlib/RingTheory/SimpleModule/Basic.lean`); `TauCeti.FiniteHopfModuleCat` (`TauCeti/Algebra/Category/FiniteHopfModuleCat/Basic.lean`); `TauCeti.FGComoduleCat`; `TauCeti/QuantumGroups/UqSl2` (rank one only). No quantum enveloping algebra of a Cartan datum and no coquasitriangular structure at the pin.
- Cross-roadmap citations resolved: QuantumGroupsAtRootsOfUnity Conventions, 0.4, 1.1, 1.2, 1.7, 2.1–2.3, 3.1–3.3 (open head); QuantumEnvelopingAlgebras Conventions, 1.1–1.5, 2.3, 3.1–3.2 and KacMoodyPartII Conventions, 1.2–1.4 (main); NonsymmetricTannakaReconstruction Conventions, 1.1–1.3, 2.1–2.4, 3.1–3.3 (open head); HopfBraidingAndDoubles Conventions, 1.1–1.3, 2.1–2.2 (open head); RepresentationTheory/SemisimpleAlgebras Layer 3 (main). All exist and say what is consumed.
- Dependency check: `depcheck: 50 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folder: none.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning. It declares nothing, so there is no signature to compare with `#check` and no one-tactic probe to run.
- Headline theorems: the algebra comparison and tensor equivalence of models (0.1), the coalgebra decomposition of `O_q` (2.1), the braided comodule equivalence (2.2). None is statable at the pins (no `U_q` of a root datum); each is named in the module docstring with the missing carrier, and the docstring's reason is right. A rank-one statement on `TauCeti.UqSl2` would be a special case standing in for the headline and is rightly not written.
- Downstream use: braided tensor equivalence of finite type-1 `U_q`-modules with finite `O_q`-comodules, 7 clauses: datum, `k`, `q`, `t` → Conventions, QuantumEnvelopingAlgebras 0.1; `U_q` as a Hopf algebra → its 1.1–1.2; the module category with tensor and duals → QuantumGroupsAtRootsOfUnity 1.1, 0.1 here, `TauCeti.FiniteHopfModuleCat`; its braiding → supplier 2.1–2.2, 1.1 here; `O_q` → 2.1; comodule category and braiding from an R-form → `TauCeti.FGComoduleCat`, NonsymmetricTannakaReconstruction 3.1; the equivalence and its braidedness → 2.2 with that roadmap's 1.1, 2.2, 3.2.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories, NonsymmetricTannakaReconstruction, TensorFibreFunctorsAndReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, KacMoodyPartII, and QuantumGroupsAtRootsOfUnity and QuantumEnvelopingAlgebras; shared: coend reconstruction and the R-form of a braided fiber functor are owned by NonsymmetricTannakaReconstruction (cited); the completed R-matrix, ribbon structure and generic semisimplicity by QuantumGroupsAtRootsOfUnity (cited; HopfBraidingAndDoubles' scope says the same); `O_q` of a general datum inside `U*`, its decomposition and comodule equivalence are owned here and by no other roadmap (`O_q(SL₂)` by generators appears only as a Check in NonsymmetricTannakaReconstruction).

Source independence: 8 passages compared with 2 sources (EGNO and its corrections), none shared; largest share EGNO, 13 of 13 claim-level locators; contents compared with EGNO: independent (Layer 0 has no counterpart; Layer 1 draws on §§8.3 and 8.11, Layer 2 on §§1.10, 5.4, 5.8 and 8.3, in neither its order nor its scope). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015 (Definition 5.8.5) with the coquasitriangular structure of their Definition 8.3.19, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993 and Jantzen 1996 as the README cites them; rests on the README and on EGNO as read.

## Not verifiable

- Kassel, *Quantum Groups*, Proposition XV.2.2, equations (2.1)–(2.5), pp. 371–372; Jantzen, *Lectures on Quantum Groups*, Introduction pp. 2–3 and Chapters 5, 7, 8, 8A; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6: no legal open copy was found. They stand in the References only, and no statement of the layers rests on them.
- HopfBraidingAndDoubles and the other closest open roadmaps were read through the search over open heads, not from a checkout.

## Source issues

- **Misprint** in EGNO at Proposition 8.11.2, printed page 221: the source says the balancing of a ribbon Hopf algebra is the action of the ribbon element `v`; it should be the action of `v⁻¹`, with Definition 8.11.1 unchanged; affects nothing; corrected in print at the authors' corrections, entry for p. 221.
- **Error** in EGNO at the paragraph after Example 8.3.20, printed page 201: the source says the braiding on left comodules is `R₁₃` applied after the two coactions; it should be `x⊗y ↦ R(y₋₁,x₋₁) y₀⊗x₀`, with the flip; affects nothing; corrected in print at the authors' corrections, entry for p. 201.
- **Misprint** in EGNO at Section 5.8, second paragraph, printed page 104: the source says `K_i` acts on a highest-weight vector by `q` to the power `⟨λ,α_i^∨⟩`; it should be `q_i` to that power; affects nothing; corrected in print at the authors' corrections, entry for p. 104.

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel could not be read; wording and arrangement were compared with EGNO only, which carries all 13 claim-level locators of the README.
- **Licence.** EGNO and its corrections were read from the first author's own page (the publisher-permitted final version); the README's References give the corrections' URL there.
