# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #9939 at a19e192)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `9839cf0`. The one supplier addition, §RD.6.100 (Dwork's trace formula for Laurent polynomials on windows, at the end of Layer RD.6), is correct: I checked its statement, clauses (a) and (b), its hypotheses and its four Checks on computed instances, and it gives FunctionFieldLeadingTermsPartIII §2.6(a) every clause that section takes from it. Accepted, with one small correction (the *Needs:* line lists §RD.6.6, which the section does not use) and two format notes, none blocking; one question of fact about sourcing is left for the human reviewers.

## C01 — The *Needs:* line of §RD.6.100 lists §RD.6.6, which neither the statement nor the proof uses

Sections are scheduled from their *Needs:* lines. This one puts an elementary identity of Laurent polynomials over an arbitrary ring, and FunctionFieldLeadingTermsPartIII §2.6 through it, behind §RD.6.6, and so behind everything §RD.6.6 rests on: §RD.0.42, AdicSpacesPartIV §§F1.2–F1.3, and §RD.6.5 with CompactOperators §§1.2, 1.4 and LocallyAnalyticDistributions §0.0. Steps 1–4 of the proof sketch use only arithmetic of monomials in `R[T, T⁻¹]` and traces of matrices. In the statement, §RD.6.6 appears only as a comparison ("satisfies the identity that defines a Dwork operator"). The definition there is for finite modules over a dagger algebra over `K`, which `R[T, T⁻¹]^I` over an arbitrary `R` is not (the *Needs:* line of §RD.6.100, line 13406).

One fix: drop §RD.6.6 from the *Needs:* line, and keep the comparison as a sentence after the theorem ("compare the defining identity of §RD.6.6"). Another: leave the line as it is if the author wants the scheduling edge.

## N01 — `## Downstream consumers` does not name the new consumer

The list names each consumer and the sections it uses, including the consumer of the previous addition to this layer (KloostermanSheavesAndBesselIsocrystals for §RD.6.99, line 14072). The supplier-addition rule allows an entry such as: "**FunctionFieldLeadingTermsPartIII** uses Dwork's trace formula on windows §RD.6.100 in its §2.6."

## N02 — The section is named after Dwork but has no *Sources.* line

Optional. Dwork, *On the zeta function of a hypersurface*, Publ. Math. IHÉS 12 (1962), §2, pp. 19–20, is already in this README's References and cited with that locator in the consumer's README. That is where Dwork restricts `ψ∘H` to a finite stable space of monomials. A *Sources.* line citing it would credit him for the window idea. The proof in the section is complete without it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §RD.6.100, identity `θ(σ(a)w) = aθ(w)` | `q = 2`, `a = T`, `f = T^k`, `k = 1, 2` | `ψ(T³) = 0 = T·ψ(T)`; `ψ(T⁴) = T² = T·ψ(T²)` | holds | none |
| §RD.6.100(a), window stability | `n = 1`, `q = 2`, `U = T`, `M = 2`; boundary `c = (q−1)M = 1`, `M = 1` | `T↦T`, `T⁻¹↦1`, `1↦0`, all in `{−1,0,1}`; at `M = 1`, `θ(1) = 0 ∈ W_1` (statement only claims `c < (q−1)M`) | holds | none |
| §RD.6.100(b), `d = 2`, nonconstant `U` | `n = 1`, `q = 2`, `U = 1 + T`, `M = 2`, family `1, ω, ω²` | `θ`: `e₋₁→e₀`, `e₀→e₀`, `e₁→e₁`; LHS `3·tr θ² = 3·2 = 6`; RHS `Σ(1+u²)(1+u) = 3+0+0+3 = 6` | holds | none |
| §RD.6.100(b), `q = 3`, `d = 1` | `U = 1 + T + T⁻¹`, `c = 1`, `M = 1`, family `{1, −1}` in ℤ | `θ(1) = ψ(U) = 1`, LHS `2·1 = 2`; RHS `U(1) + U(−1) = 3 + (−1) = 2` | holds | none |
| §RD.6.100(b), `q = 3`, `d = 2` | `U = T²`, `c = 2 < 4 = (q−1)M`, `M = 2`, 8th roots of unity | only `T` fixed, `tr θ² = 1`, LHS `8`; RHS `Σ u⁶·u² = Σ u⁸ = 8` | holds | none |
| §RD.6.100(b), two variables | `q = 2`, `d = 1`, `U = T₁T₂⁻¹`, `M = 2`, family `(1,1)` | unique fixed monomial `T^(1,−1)`, LHS `1`; RHS `U(1,1) = 1` | holds | none |
| §RD.6.100, degenerate cases | `I = ∅`; zero ring; `n = 0` | both sides `0`; trivial; `n = 0`: `tr U^d = #s·tr U^d` with `#s = 1` in `R` | holds (`n ≥ 1` harmless) | none |
| Hypotheses: rank of `W_M` | `#I = 1`, `n = 2`, `M = 2` | `{−1,0,1}²` has `9 = 1·3²` monomials | holds | none |
| Hypotheses: tuples of a one-variable family | `n = 2`, `(t_j) = {1, −1}`, `q^d − 1 = 2` | sum over pairs `= (Σt^k₁)(Σt^k₂) = 4` if both even, else `0`; `(q^d−1)² = 4` | holds | none |
| Check 1 | `n = 1`, `q = 2`, `d = 2`, `U = T`, `M = 2` | `tr θ² = 1`; RHS `Σ u³ = 3 = (4−1)·1` | true | none |
| Check 2 (sharpness) | `q = 2`, `d = 1`, `U = T`, `M = c = 1` | `W_1 = R·1`, `θ(1) = ψ(T) = 0`, LHS `0`; RHS `tr U(1) = 1`; general `U = T^c`, `c = (q−1)M` also fails | true | none |
| Check 3 | `n = 2`, `q = 2`, `U = 1` | `ψ(T^a) = T^a` iff `a = 0`, trace `1`; RHS `1` | true | none |
| Check 4 | `p = 2`, `d = 2`: lifts `1, [ω], [ω²]` in `W(𝔽₄)` | `j`-th power sum `3` if `3 ∣ j`, else `0` (domain, cyclic group of order 3) | true | none |
| Consumer FunctionFieldLeadingTermsPartIII §2.6(a) via §RD.6.100 | `U_ij(T) = f(V_ji)(T⁻¹)`, `u_s = t_s⁻¹`, `n = 1` | `θ` entry `U_ij(qa−b) = f(V_ji(b−qa)) = A_((j,b),(i,a))`, so `Θ = Aᵀ`; products transposed; `c < M ≤ (q−1)M` | provided | none |
| C01: *Needs:* §RD.6.6 | proof steps 1–4 against §RD.6.6's definition | proof uses monomials and `Matrix.trace` only; §RD.6.6 is about dagger-algebra modules over `K` | listed but unused | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RD.6.100 | §RD.6.6 (this roadmap) | yes, line 11177 | only as a comparison | C01 |
| RD.6.100 | Mathlib `AddMonoidAlgebra` | `Mathlib/Algebra/MonoidAlgebra/Defs.lean` | yes (Laurent polynomials in `n` variables) | — |
| RD.6.100 | Mathlib `Matrix.trace` | `Mathlib/LinearAlgebra/Matrix/Trace.lean` | yes | no other roadmap is cited |

- Sample: of the seeded labels, only the Theorem of §RD.6.100 falls in the changed text. It has no locator, so I checked its derivation in full. The change flags no locator as unverified.
- Record: the README at the merge base and at the head have the same 8 layers. There are 0 deleted lines and no id changed. `RD.6.100` was unused before (the next id after `RD.6.99`). No fingerprint changes.
- Duplication: no roadmap on main or at the 172 open heads states the finite Dwork trace formula besides the consumer's own one-variable target, which cites §RD.6.100. Neither pinned Mathlib nor Tau Ceti has a Dwork trace formula (Tau Ceti's `DworkDescent.lean` is Dwork's trick, unrelated). Open #9941 adds §RD.3.56 to this roadmap, so the ids do not collide.
- Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, PadicHodgeTheory, CrystallineCohomology; nothing shared.
- Dependency check: `depcheck: 168 roadmaps, 1173 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9839cf057eb4`. Every automatic check passed.
- Lean: `lake env lean` on `Suggested.lean` exits 0 with 14 warnings, all `declaration uses sorry`. The change adds no declaration. RD.6 sections carry no signatures, so none is owed. No `#check` rerun was needed (0 declarations changed; 0 lost binders reported).
- Downstream use: FunctionFieldLeadingTermsPartIII §2.6(a), 7 clauses: ring map `f`, `V` over `S` → `U = f(V)ᵀ(T⁻¹)` over `R` in §RD.6.100; `q > 1` → §RD.6.100; `c < M` → §RD.6.100(a) via `c < (q−1)M`; degree bound → exponents in `[−c, c]`; family `(t_s)` → `u_s = t_s⁻¹` in §RD.6.100(b); window matrix `A` → transpose of `θ` on `W_M` (proof step 2); product of `V(t_s^(q^r))` → transpose of the product in (b). In Lean it is the consumer's `dwork_trace_formula_window` on Mathlib `LaurentPolynomial.eval₂` and `Matrix.trace`.
- Filed text: none found.

Source independence: changed passages only. I compared 5 passages of §RD.6.100 (the statement, (a), the hypotheses, proof steps 3–4, the Checks) with 2 sources (Kedlaya-WeilII §5.1 on Dwork operators; Dwork 1962 §2, Lemmas 2.2 and 2.4 and p. 19): no wording shared. The change cites no locator, so no source has a share. No layer was added, removed or reordered, so contents were not compared.

Research link: the roadmap states Kedlaya's slope filtration, local monodromy, finiteness of rigid cohomology with coefficients and p-adic Weil II (Kedlaya 2001–2005). §RD.6.100 is the finite form of Dwork's trace formula (Dwork 1960; Dwork 1962 §2), which Layer RD.6 develops through nuclear traces. Rests on the README and on Dwork 1962, read on Numdam.

Scope: mainstream mathematics — roadmap on main; the added §RD.6.100 is Dwork's trace formula (Dwork, Amer. J. Math. 82 (1960), venue from Serre's bibliography, Publ. Math. IHÉS 12 (1962)) on a finite stable space, as Dwork restricts it in Publ. Math. IHÉS 12 (1962) §2, p. 19 (Numdam).

## Not verifiable

- Dwork, *On the rationality of the zeta function of an algebraic variety*, Amer. J. Math. 82 (1960): not opened. It is used only for the venue in the Scope line, which comes from Serre's bibliography; the section does not cite it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- §RD.6.100 has no source line. Dwork's trace formula is classical (Dwork 1960; Dwork 1962 §2, p. 19, restricts to finite stable spaces). But I found its exact form, with cube windows over an arbitrary commutative ring, in no source I read. Its full proof is given in the section.
