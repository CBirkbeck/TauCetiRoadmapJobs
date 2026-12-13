# Review of GenericQuantumGroupTensorCategories (pull request #5598 at 560d63d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `2285da3`. Accepted: no finding; one small correction and two format notes, none blocking. The change rewrites the second half of 2.2 of the README (the well-definedness of the R-form on `O_q`, the weight-projection formula for submodules, the convolution inverse and the comodule braiding); each step was recomputed (the descent through the cyclic submodule in both variables, the projection formula, the dual-basis identities for `R⁻¹`, both leg identities and `τR`) and agrees with the conventions of the supplier sections it cites. For the humans: Jantzen's book, which carries the largest share of the README's locators, is still unreadable here, though the change adds no locator into it.

## C01 — In 2.2, `Ω` is introduced as "0.1's finite weight support", but 0.1 defines no such set and the sentence does not say which module's weights are meant

A reader cannot tell on which module the operators `P_λ` act (line 329: "use 0.1's finite weight support Ω and perfect lattice duality"). Section 0.1 has only the sentence that distinct weights have distinct families of `K_y`-eigenvalues; it names no support. The argument needs `Ω` to be the set of weights of the ambient finite-dimensional module (`D=⊕_l V_l` in the first variable, the corresponding sum in the second): with that choice `P_λ` is `1` on the `λ`-weight space and `0` on every other weight space of `D`, which is what makes `U_q·v ⊂ D` a sum of its weight spaces. With `Ω` the support of `U_q·v` itself the argument would be circular. Writing "let Ω be the finite set of weights of D; by 0.1 and perfect duality distinct weights are separated by some y" would settle it.

## N01 — The `*Needs:*` line of 2.2 does not list 0.1

The new route uses 0.1 directly (the separation of weights by `K_y`-eigenvalues, and that inclusions of submodules are morphisms of the category of 0.1), but the line (352) lists "2.1, 1.1–1.2" and the reconstruction supplier only; 0.1 is reached only through 2.1 and 1.1. Adding "0.1" would make the edge visible.

## N02 — The displayed formula for `P_λ` is plain running text

Lines 333–335 stand as an ordinary paragraph, so the three lines are joined when rendered; an indented code block (or one code span) would keep the display, as the house style asks for display formulas. The same holds for the unbackticked `c_(f_l,v_l)`, `U_q·v`, `(U_q·v)⊗W` and `v⊗w↦Σ w₀⊗v₀ r(v₁,w₁)` in the surrounding paragraphs.

## Previous findings

- none: the previous report (of this folder, on the pull request that has since merged) had no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 (changed): a zero relation `Σ_l c_(f_l,v_l)=0` gives `c_(f,v)=0` on `D=⊕V_l`, so `f` kills `U_q·v` | general; `V₁=V₂=V(ω)` of `A₁`, `f=(e₊*,−e₊*)`, `v=(v₊,v₊)` | `c_(f,v)(x)=Σ f_l(x v_l)=0`; in the instance `U_q·v` is the diagonal copy and `f` vanishes on it | true | none |
| 2.2 (changed): `R(v⊗w)∈(U_q·v)⊗W`, so `(f⊗g)(R(v⊗w))=0` | inclusion `i:N=U_q·v→D`; `Θ` acts through `U⁻⊗U⁺`, `D` by `b(λ,μ)` on weights | `(i⊗1)R_(N,W)=R_(D,W)(i⊗1)`; `R_(D,W)(v⊗w)=Σ_l(ι_l⊗1)R(v_l⊗w)`, so the value is `Σ_l(f_l⊗g)(R(v_l⊗w))` | true once `N` is graded (next row); same in the second variable | none |
| 2.2 (changed): `P_λ=Π_(μ≠λ)(K_y−q^⟨μ,y⟩)/(q^⟨λ,y⟩−q^⟨μ,y⟩)` is the weight projection | weight `ν∈Ω`; `A₁`, `V(ω)`, `y=h`; `Ω` a singleton; characteristic `p` | on weight `ν`: `1` if `ν=λ`, factor `μ=ν` is `0` otherwise; `A₁`: `(K−q⁻¹)/(q−q⁻¹)` gives `1` on `v₊`, `0` on `v₋`; singleton: empty product `id` | true; denominators nonzero since `q` has infinite order and `⟨λ−μ,y⟩≠0` | C01 (which `Ω`) |
| 2.2 (changed): the step "uses no generic semisimplicity premise" | supplier's category: graded modules, graded maps | only `K_y`-stability of a submodule and the weight laws on `M_μ∩N` are used | true; consistent with 0.1 (every module map is graded for `q` of infinite order) | none |
| 2.2 (changed): convolution inverse from `R⁻¹` by dual-basis insertion | `a=c_(f,v)`, `b=c_(g,w)` | `Σ r(a₁,b₁)r̄(a₂,b₂)=(f⊗g)(R R⁻¹(v⊗w))=f(v)g(w)=ε(a)ε(b)` | true | none |
| 2.2 (changed): `v⊗w↦Σ w₀⊗v₀ r(v₁,w₁)` is `τR` | coaction `v↦Σ e_i⊗c_(e_i*,v)` of 2.2 | `Σ_(i,j) e'_j⊗e_i (e_i*⊗e'_j*)(R(v⊗w))=τ(R(v⊗w))`; supplier convention `c(m⊗n)=r(m₁,n₁)n₀⊗m₀` | true; transposed `r(w₁,v₁)` would give `τR₂₁` | none |
| 2.2 (changed): both leg identities | `(Δ⊗1)R=R₁₃R₂₃`, `(1⊗Δ)R=R₁₃R₁₂` | `r(ab,c)=Σ r(a,c₁)r(b,c₂)`; `r(a,bc)=Σ r(a₁,c)r(a₂,b)`; both equal EGNO Definition 8.3.19 and the supplier's multiplicativity axiom | true | none |
| 2.2 (changed): `r` agrees with the supplier's form on the coend | NonsymmetricTannakaReconstruction §3.2 | `(μ⊗λ)(ω(c)(v⊗w))` with `c=τR` is `(λ⊗μ)(R(v⊗w))` | same form | none |
| Worked example (cited by the change): `R` on two highest vectors of `V(ω)`, `A₁` | `b(ω,ω)=t^(M/2)` | `r(c_(e₊*,v₊),c_(e₊*,v₊))=q^(1/2)` | agrees with the example | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NonsymmetricTannakaReconstruction §§1.1–1.3 | yes, at its open head | yes | coend coalgebra and `Coend(forget)≅B`, functoriality, pro-finite dual; the description lists it as a supplier still open |
| 2.2 | NonsymmetricTannakaReconstruction §§2.1–2.4 | yes, at its open head | yes | bialgebra on the coend, monoidal equivalence, antipode from duals, bijective antipode |
| 2.2 | NonsymmetricTannakaReconstruction §§3.1–3.3 | yes, at its open head | yes | coquasitriangular structures and comodule braiding, braided reconstruction with the same order of arguments |
| 2.2 (through 1.1, 0.1) | QuantumGroupsAtRootsOfUnity §§1.1, 2.1–2.2 | yes, on main | yes | graded objects and morphisms; `Θ` in `U⁻⊗U⁺`, hexagons specialising to every `k`; lines unchanged |

- Source locators checked against the text: 5 (EGNO Theorem 5.4.1, printed p. 98, EGNO line 5099; Definition 8.3.19, Example 8.3.20 and Exercise 8.3.23, printed p. 201, EGNO lines 9968, 9981, 10000; the correction to the paragraph after Example 8.3.20 in the authors' list of corrections). The change adds no locator; of the seeded sample only 2.2 lies in changed or affected text.
- Library declarations opened at the pin: 0 (the change names none).
- Cross-roadmap citations resolved: 4 rows above, none unresolved.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe.
- The record: no heading, layer or Lean declaration added or removed since the merge base; every sentence the diff deletes from 2.2 (coend comparison, convolution inverse, leg identities, `τR`, the inverse/flip adapter) is kept in the new text; nothing changed outside the folder.
- The pull request's text against the head: a revision of a roadmap on main, README only (true); the title and both paragraphs describe the changed passage; the supplier it lists as open is the one 2.2 cites. No sentence contradicts the head.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction (main) and NonsymmetricTannakaReconstruction (open); shared objects: coend reconstruction and coquasitriangular structures are NonsymmetricTannakaReconstruction's (cited), generic braidings QuantumGroupsAtRootsOfUnity's (cited), the coefficient R-form on `O_q` this roadmap's; the weight-projection statement for submodules is stated in no other roadmap. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 3 changed paragraphs compared with 1 source (EGNO §8.3, Definition 8.3.19 to Example 8.3.20, and Theorem 5.4.1), none shared (the descent and projection arguments are not in it); largest share Jantzen, 16 of 32 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 2 is the quantum function algebra of Jantzen 1996 (Chapter 7) and Etingof–Gelaki–Nikshych–Ostrik 2015 (Definitions 5.8.5, 8.3.19) with its coquasitriangular form, extended to arbitrary fields and reductive data on the generic representation theory of Lusztig 1993; rests on the README's sources, EGNO read at these locators.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*: no legal open copy; its locators in 0.2, 1.1 and 2.1 are untouched by this change and were not re-read.
- The description's statement that the argument and interfaces "were independently reviewed": the author's own process; no record to check.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen's book carries the largest share of the README's locators (16 of 32) and could not be read; the changed passage cites nothing from it, and its wording was compared with EGNO only.
