# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #9939 at a19e192)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `9839cf0`. The change is one supplier addition, §RD.6.100 (Dwork's trace formula for Laurent polynomials on windows, at the end of Layer RD.6). I rederived its statement, clauses (a) and (b) and its four Checks by hand, confirmed (b) on random matrices in one and two variables, and matched it clause by clause with FunctionFieldLeadingTermsPartIII §2.6(a), which cites it; it is correct and gives that section what it uses. The previous review of this head had no finding to repair. Accepted, with one small correction (the *Needs:* line lists §RD.6.6, which the section does not use) and two format notes, none blocking; one question of fact about sourcing is left for the human reviewers.

## C01 — The *Needs:* line of §RD.6.100 lists §RD.6.6, which neither the statement nor the proof rests on

Work is scheduled from the *Needs:* lines, so this one puts an identity of Laurent polynomials over an arbitrary commutative ring, and FunctionFieldLeadingTermsPartIII §2.6 through it, behind §RD.6.6 and everything that section needs (§RD.0.42, AdicSpacesPartIV §§F1.2–F1.3, §RD.6.5). The four steps of the proof sketch use only monomial arithmetic in `R[T, T⁻¹]` and traces of finite matrices. The statement mentions §RD.6.6 only to compare ("satisfies the identity that defines a Dwork operator"), and the definition there is for finitely generated modules over a dagger algebra over `K`, which `R[T, T⁻¹]^I` over an arbitrary `R` is not (the *Needs:* line of §RD.6.100, line 13406).

The smallest change: drop §RD.6.6 from the *Needs:* line and keep the comparison where it stands in the statement. If the scheduling edge is wanted, the line can stay as it is.

## N01 — `## Downstream consumers` does not name the roadmap that uses §RD.6.100

The list names the consumer of each earlier addition to this layer (KloostermanSheavesAndBesselIsocrystals for §RD.6.99). An entry in the same form would be: "**FunctionFieldLeadingTermsPartIII** uses Dwork's trace formula on windows §RD.6.100 in its §2.6."

## N02 — The section carries Dwork's name and no source

Optional. Dwork, *On the zeta function of a hypersurface*, Publ. Math. IHÉS 12 (1962), §2, is in this README's References and is cited with that locator by FunctionFieldLeadingTermsPartIII; Lemmas 2.2 and 2.3 there (pp. 18–19) work with the finite submatrices of the infinite matrix. A source line with that locator would credit the idea; the proof in the section is complete without it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §RD.6.100, `θ(σ(a)w) = aθ(w)` | `q = 3`, `a = T⁻¹`, `f = T^k`, `k = 3, 4` | `ψ(T⁰) = 1 = T⁻¹·ψ(T³)`; `ψ(T) = 0 = T⁻¹·ψ(T⁴)` | holds | none |
| §RD.6.100, matrix of `θ` (step 2) | general | `θ(T^b e_j) = Σ U_ij(k)ψ(T^(k+b)) e_i`, entry `U_ij(qa − b)` at `((i,a),(j,b))` | as stated | none |
| §RD.6.100(a) | bound `q·|a| ≤ c + M − 1`; `q = 2`, `c = 1`, `M = 2` | `c + M − 1 ≤ qM − 2 < qM`; instance: `T↦T`, `T⁻¹↦1`, `1↦0`, all in window | holds | none |
| §RD.6.100(b), telescoping (step 4) | general `d` | `Σ(q·a_r − a_(r+1))q^(d−1−r) = q^d·a_0 − a_d = (q^d − 1)a_0`; `|a_r| ≤ c/(q − 1) < M` | holds | none |
| §RD.6.100(b), random `2 × 2`, `n = 1` | `q = 2`, `d = 3`, `c = 2`, `M = 3`, 7th roots of unity | left `7·tr θ³ = 1281`; right `1281` | holds | none |
| §RD.6.100(b), random `2 × 2`, `n = 1` | `q = 3`, `d = 2`, `c = 3`, `M = 2`, 8th roots of unity | left `−248`; right `−248` | holds | none |
| §RD.6.100(b), random `2 × 2`, `n = 2` | `q = 2`, `d = 2`, `c = 1`, `M = 2`, pairs of cube roots of unity | left `9·tr θ² = 324`; right `324` | holds | none |
| Hypotheses: failure at `c = (q − 1)M` | random `1 × 1`, `q = 2`, `d = 2`, `c = M = 2` | left `18`; right `30` | fails there, as the README says | none |
| Hypotheses: "in particular every `M > c`"; rank | `q ≥ 2`; `#I = 1`, `n = 2`, `M = 2` | `c < M ≤ (q − 1)M`; `{−1,0,1}²` has `9 = (2M − 1)²` monomials | holds | none |
| Hypotheses: tuples of a one-variable family | `n = 2`, family `{1, −1}`, `q^d − 1 = 2` | sum over pairs `= (Σt^(k_1))(Σt^(k_2))`: `4` if both even, else `0` | holds | none |
| Check 1 | `q = 2`, `d = 2`, `U = T`, `M = 2` | `θ²`: `T↦T`, `T⁻¹↦0`, `1↦0`, trace `1`, left `3`; right `Σu³ = 3` | true | none |
| Check 2 | `q = 2`, `d = 1`, `U = T`, `M = c = 1` | left `1·0 = 0`; right `U(1) = 1`; `a_0 = 1 = M` | true | none |
| Check 3 | `n = 2`, `q = 2`, `d = 1`, `U = 1` | only `T⁰` fixed, trace `1`; right `1`; power sum `1 = (q − 1)²` | true | none |
| Check 4 | `p = 3`, `d = 1`: lifts `1, −1` in `ℤ_3` | `j`-th power sum `2` for even `j`, `0` for odd | true | none |
| Consumer: FunctionFieldLeadingTermsPartIII §2.6(a) | `U_ij(T) = f(V_ji)(T⁻¹)`, `u_s = t_s⁻¹` | transpose of `θ` at `((i,a),(j,b))` is `U_ji(qb − a) = f(V_ij(a − qb))`, the consumer's `A` | provided | none |
| C01: *Needs:* §RD.6.6 | proof steps 1–4 against the definition of §RD.6.6 | monomials and `Matrix.trace` only; §RD.6.6 is about modules over a dagger algebra over `K` | listed, not used | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RD.6.100 | §RD.6.6 (this roadmap) | yes | only as a comparison | C01 |
| RD.6.100 | Mathlib `AddMonoidAlgebra` | `Mathlib/Algebra/MonoidAlgebra/Defs.lean` | yes | no other roadmap is cited |
| RD.6.100 | Mathlib `Matrix.trace` | `Mathlib/LinearAlgebra/Matrix/Trace.lean` | yes | — |

- Previous review: it had no finding; its small correction and two format notes stand at this unchanged head and are repeated above.
- Sample: of the seeded labels only the Theorem of §RD.6.100 lies in the changed text; it has no locator, so its derivation was checked in full. Source locators opened: 1 (Dwork 1962 §2, Lemmas 2.2–2.3, printed pp. 18–19).
- Record: 0 lines removed, 0 layers removed or retitled, numbering untouched; §RD.6.100 follows §RD.6.99 directly before the layer's `### Examples`; no record line on it; no fingerprint changes.
- Duplication: the pinned Mathlib has no Dwork trace formula; Tau Ceti's only Dwork file, `RepresentationTheory/PeriodRing/DworkDescent.lean`, is unrelated; at the open heads the only other statement of the finite formula is the one-variable target of FunctionFieldLeadingTermsPartIII §2.6(a), which cites §RD.6.100. §§RD.6.23 and RD.6.26 are the cohomological forms, not this statement.
- Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, PadicHodgeTheory, CrystallineCohomology; nothing shared.
- Dependency check: `depcheck: 170 roadmaps, 1191 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9839cf057eb4`. Every automatic check passed.
- Lean: `lake env lean` on `Suggested.lean` exits 0; the only warnings are `declaration uses sorry`. The change adds no declaration, and the sections of Layer RD.6 carry no signatures, so none is owed.
- Downstream use: FunctionFieldLeadingTermsPartIII §2.6(a), 7 clauses: ring map `f` and `V` over `S` → `U = f(V)ᵀ(T⁻¹)` over `R`; `q > 1` → §RD.6.100; `c < M` → `c < (q − 1)M`; degree bound → exponents in `[−c, c]`; family `(t_s)` → `u_s = t_s⁻¹` in (b); window matrix `A` → transpose of `θ` on `W_M`; ordered product → transpose of the product in (b).
- Filed text: none found.

Source independence: changed passages only: 5 passages of §RD.6.100 (statement, (a), hypotheses, proof steps 3–4, Checks) compared with 1 source (Dwork 1962 §2, Lemmas 2.1–2.3), none shared; the change cites no locator, so no source has a share; no layer added, removed or reordered, contents not compared.

Research link: the roadmap states Kedlaya's slope filtration, local monodromy, finiteness of rigid cohomology with coefficients and p-adic Weil II (Kedlaya 2001–2005). §RD.6.100 is the finite form of Dwork's trace formula (Dwork 1960; Dwork 1962 §2), which Layer RD.6 develops through nuclear traces. Rests on the README and on Dwork 1962, read on Numdam.

Scope: mainstream mathematics — roadmap on main; the added §RD.6.100 is Dwork's trace formula (Dwork, Amer. J. Math. 82 (1960), venue from Serre's bibliography, Publ. Math. IHÉS 12 (1962)) on a finite stable space, as Dwork restricts it in Publ. Math. IHÉS 12 (1962) §2, p. 19 (Numdam).

## Not verifiable

- Dwork, *On the rationality of the zeta function of an algebraic variety*, Amer. J. Math. 82 (1960): not opened; it is named only for the venue in the Scope line, and the section does not cite it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- §RD.6.100 has no source line. Dwork's trace formula is classical and Dwork 1962 §2 works with finite submatrices, but I found the exact form (cube windows, arbitrary commutative ring, `n` variables) in no refereed source I read; the section proves it in full.
