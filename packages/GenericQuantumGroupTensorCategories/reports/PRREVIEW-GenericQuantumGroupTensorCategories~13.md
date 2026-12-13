# Review of GenericQuantumGroupTensorCategories (pull request #5598 at 7a3984f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `560d63d`. Accepted: no finding, no small correction and no format note. The change answers the three remarks of the previous review, all in 2.2 of the README: `Ω` is now the finite set of weights of the ambient direct sum (in each variable), 0.1 is listed in the `*Needs:*` line, and the formula for `P_λ` is a display; the projection formula was recomputed with the new `Ω` and holds. For the humans: Jantzen's book, which carries the largest share of the README's locators, is still unreadable here, though the change adds no locator into it.

## Previous findings

- C01 — repaired: "let `Ω` be the finite set of weights of the ambient `D=⊕_l V_l`. In the second variable take `Ω` from the corresponding ambient direct sum. By 0.1 and perfect lattice duality, for each λ≠μ in `Ω` choose y_(λ,μ)".
- N01 — repaired: "*Needs:* 0.1, 2.1, 1.1–1.2 and NonsymmetricTannakaReconstruction §§1.1–1.3, 2.1–2.4, 3.1–3.3".
- N02 — repaired: the formula for `P_λ` is an indented code block (lines 255–257), and `Σ_l c_(f_l,v_l)=0`, `U_q·v`, `(U_q·v)⊗W` and the comodule map are code spans.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 (changed): with `Ω` the weights of `D`, `P_λ=Π_(μ∈Ω,μ≠λ)(K_y−q^⟨μ,y⟩)/(q^⟨λ,y⟩−q^⟨μ,y⟩)` is the weight projection of `D` | weight `ν∈Ω`; `A₁`, `D=V(ω)`, `y=h`; `Ω` a singleton; `D=V(ω)⊕V(0)` | on weight `ν`: each factor `1` if `ν=λ`; factor `μ=ν` is `0` otherwise. `A₁`: `(K−q⁻¹)/(q−q⁻¹)` is `1` on `v₊`, `0` on `v₋`. Singleton: empty product `id`. Three weights `ω,0,−ω`: `P_0` kills `v_±`, fixes `V(0)` | true; `K_y` has eigenvalue `q^⟨ν,y⟩` (Conventions), the `K_y` commute, denominators nonzero as `⟨λ−μ,y⟩≠0` and `q` has infinite order | none |
| 2.2 (changed): the choice of `Ω` is not circular | `N=U_q·v⊂D`; `x∈N`, `x=Σ_ν x_ν` in `D` | `P_λ x=x_λ` and `P_λ N⊂N` (polynomial in `K_y`), so `x_λ∈N` and `N=⊕_λ(N∩D_λ)`; `Ω` depends on `D` only | true; with `Ω` the support of `N` it would presuppose the grading | none (repairs C01) |
| 2.2 (changed): separation "by 0.1 and perfect lattice duality" | `λ≠μ` in `X` | perfect duality gives `y∈Y` with `⟨λ−μ,y⟩≠0`; 0.1 states that distinct weights have distinct families of `K_y`-eigenvalues | 0.1 states what is used | none |
| 2.2 (changed `*Needs:*`): the comodule map `v⊗w↦Σ w₀⊗v₀ r(v₁,w₁)` against the supplier's convention | NonsymmetricTannakaReconstruction, Conventions | supplier: `c(m⊗n)=r(m₁,n₁) n₀⊗m₀`; here the same order of arguments, giving `τR` | agree | none |

The rows for the untouched statements stand as in the previous review, of `560d63d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NonsymmetricTannakaReconstruction §§1.1–1.3 | yes, at its open head | yes | coend coalgebra and universal coaction, functoriality, pro-finite dual; the description lists it as a supplier still open |
| 2.2 | NonsymmetricTannakaReconstruction §§2.1–2.4 | yes, at its open head | yes | bialgebra on the coend, bialgebra reconstruction, antipode from duals, bijective antipode |
| 2.2 | NonsymmetricTannakaReconstruction §§3.1–3.3 | yes, at its open head | yes | coquasitriangular bialgebras, braided reconstruction, same order of arguments in the comodule braiding |

- Source locators checked against the text: 0 new (the change adds no locator and touches no cited sentence); of the seeded sample only 2.2 lies in the changed text, and 0.1 is read where 2.2 now cites it.
- Library declarations opened at the pin: 0 (the change names none).
- Cross-roadmap citations resolved: 3 rows above, none unresolved.
- Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe.
- The record: no heading, layer or Lean declaration added or removed since the merge base; nothing changed outside the folder.
- The pull request's text against the head: a revision of a roadmap on main, README only (true); the title and description still describe the change to 2.2, and the supplier listed as open is the one 2.2 cites. No sentence contradicts the head.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorFibreFunctorsAndReconstruction (main) and NonsymmetricTannakaReconstruction (open); shared objects: coend reconstruction and coquasitriangular structures are NonsymmetricTannakaReconstruction's (cited), generic braidings QuantumGroupsAtRootsOfUnity's (cited), the coefficient R-form on `O_q` this roadmap's. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 2 changed paragraphs compared with 1 source (EGNO §8.3 and Theorem 5.4.1, as in the previous review), none shared (the projection argument is not in it); largest share Jantzen, 16 of 32 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 2 is the quantum function algebra of Jantzen 1996 (Chapter 7) and Etingof–Gelaki–Nikshych–Ostrik 2015 (Definitions 5.8.5, 8.3.19) with its coquasitriangular form, extended to arbitrary fields and reductive data on the generic representation theory of Lusztig 1993; rests on the README's sources, EGNO read at these locators.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*: no legal open copy; its locators in 0.2, 1.1 and 2.1 are untouched by this change and were not re-read.
- The description's statements that the argument was "independently reviewed" and that a hosted build passed: the author's own process; no record was checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen's book carries the largest share of the README's locators (16 of 32) and could not be read; the changed passage cites nothing from it, and its wording was compared with EGNO only.
