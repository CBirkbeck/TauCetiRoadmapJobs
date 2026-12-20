# Review of HigherLocalClassFieldTheoryFoundations (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs are correct. The relation `ρ_m(0, ω) = (−1)^{q+1} m^{−1} ρ_m(dω, 0)` and the two `p`-th power congruences of 2.1 were recomputed and read against Bloch–Kato (4.4), (4.5)(ii), (4.7) and the proof of (5.1); the two added Lean statements (finite extensions, `K_{n+1}(F)/p ≠ 0`) elaborate, say what 0.5 and 2.2 say, and neither closes in one tactic. The four small corrections and the format note of that review are applied. One format note, not blocking; one point stays with the human reviewers.

## N01 — Three code spans of Layer 2 now break across a line

After the reflow, the lift formula of the depth-zero bullet of 2.1 (lines 320–321), `ν_k(q − 1)` in the same bullet (lines 324–325) and `Ω^n_k = 0` in the first paragraph of 2.2 (lines 344–345) each start on one line and end on the next. They render correctly, but a tool that reads the README line by line sees the subscripts and exponents after the break as text outside a code span. Rejoining each span on one line avoids it.

## Previous findings

- R01 — repaired: "its restriction to the first summand is already onto, and `ρ_m(0, ω) = (−1)^{q+1} m^{−1} ρ_m(dω, 0)`, so `ρ_m` kills the pairs `(dω, (−1)^q m ω)` [(4.5)(ii), (4.7) with `s = 0`]" (2.1, lines 311–314).
- R02 — repaired: "`(1 + π^m x)^p ≡ 1 + π^{mp} x^p` modulo `π^{mp+1}` when `m(p − 1) < e` [(4.4)], and, for `e/(p − 1)` an integer, `(1 + π^{e/(p−1)} x)^p ≡ 1 + (a x + x^p) π^{e'}`" (2.1, lines 306–309).
- R03 — repaired: `exists_valuativeRel_isHigherLocalField_of_finiteDimensional` and `exists_mem_degree_forall_ne_nsmul` are stated, named in 0.5 and 2.2, and the docstring says what each remaining headline lacks.
- C01 — repaired: the conventions say "for a prime `ℓ ≠ p`"; the Check of 0.5 says that `ℓ = p` gives a purely inseparable extension.
- C02 — repaired: "the fraction field of the completion, along the curve, of the localization at the curve of the completed local ring at the point".
- C03 — repaired: the depth-zero bullet, its `*Needs:*` line and the supplier list name `Valuation.serreMap_eq_zero_iff_of_mem_degree` and `TauCeti.MilnorK.dlog`.
- C04 — repaired: `metadata.toml` has `core = true`.
- N01 — repaired: 0.1 now says that a finite field carries only the trivial valuative relation.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 below the top, `p ∤ m` | general `q`, `ω = x·dlog y_1 ∧ ⋯ ∧ dlog y_{q−2}`; `ℚ_p{{t}}`, `q = 2`, `m = 1`, `ω = t`; `p = 2` | `m{1+π^m x, π} ≡ −{1+π^m x, x}`; moving `π` past `q−2` slots gives sign `(−1)^{q+1} m⁻¹`; `ρ_1(0,t) = −ρ_1(dt,0)`; `{1+π^m x, −1} ∈ U^{m+e}` | true; pair `(dω, (−1)^q mω)` sums to `0` | none |
| 2.1 congruences | `m(p−1) < e`; `m = e/(p−1)`; `ℚ_p(μ_p)`, `m = 1` | `v(pπ^m x) = e + m > mp` iff `e > m(p−1)`; at equality `mp = e + m = e'`, coefficient `a x + x^p` | true; agrees with (4.4) and proof of (5.1) | none |
| 2.1 depth zero, pinned kernel | index `n + 1 = q` | pinned statement: `d_t x = 0 ⇔ x ∈ U¹·K_n(F)` for `x ∈ K_{n+1}(F)`; README: kernel on `K_q(K)` is `U^1·K_{q−1}(K)` | agree | none |
| 0.5 `exists_valuativeRel_isHigherLocalField_of_finiteDimensional` | `n = 0`; `n + 1`; `ℓ = p` example | `n = 0`: `F`, `L` finite, both relations trivial, extension holds; `n + 1`: unique prolongation, residue extension finite, induction; `𝔽_p((t₁^{1/p}))((t₂))` degree `p`, `e_1 = p` | true; one-tactic probe fails | none |
| 2.2 `exists_mem_degree_forall_ne_nsmul` | `n = 0`; `n = 1`, `ℚ_p(μ_p)`; `ℚ_2` | `n = 0`: `CharZero` on a finite field, vacuous; `K_2(F)/p = μ(F)/p = ℤ/p`; `{−1,−1} ≠ 0` in `K_2(ℚ_2)/2` | true; hypotheses equal "mixed characteristic" of the conventions (`char F = 0`, `char K_{n−1} = p`); probe fails | none |
| conventions and 0.5 Check, `t₁^{1/ℓ}` | `ℓ ≠ p`; `ℓ = p` | `ℓ ≠ p`: residue extension tame, separable, top unramified, `f = 1`; `ℓ = p`: purely inseparable of degree `p` | true | none |

The rows for the untouched statements stand as in the previous review, of `4936ba9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | K2SymbolsBrauer §5.4 | yes | yes | Milnor K-theory of a field |
| 2.1 | K2SymbolsBrauer §9.11 | yes | yes | `λ_t` and `∂_v` |
| 2.1 | KTheoryFiniteLocalFields §3.0 | yes | yes | differential symbol |
| 2.2 | LocalFieldsRamificationPartII §2.2 | yes | yes | paragraph reflowed only; `D/I ≅ G_κ` |
| 2.2 | KTheoryFiniteLocalFields §3.0 | yes | yes | `dlog : K_n^M(F)/p ≃ ν_F(n)`, `ν = ker(1 − C⁻¹)`, every field of characteristic `p` |
| 2.2 | KTheoryFiniteLocalFields §3.0a | yes | yes | `H^n(F, ℤ(n)) = K_n^M(F)` and `ℤ/m(i) ≃ τ≤i Rε_* μ_m^{⊗i}` for `m` invertible; `F_ur` has characteristic 0 |
| 2.2 | ArithmeticGaloisDuality §R02.2.1 | yes | yes | `E₂^{pq} = H^p(G/H, H^q(H, A))` for closed normal `H`, discrete `A` with jointly continuous action |
| 2.2 | K2SymbolsBrauer §10.24 | yes | yes | generator-independent norms of finite extensions; the colimit contract of §10.25 rests on it, the prose of 2.2 does not name it |
| 2.2 | K2SymbolsBrauer §10.25 | yes | yes | filtered-colimit compatibility: `colim K_*^M(F_i) ≃ K_*^M(F)`, with residues |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes | yes | a p-basis gives a basis `db_i` of `Ω¹_k`; possibly infinite p-bases covered |
| 2.2 | ProfiniteCohomology §11.9 | yes, at this pull request's head | yes | `cd_p G_K ≤ 1` for every field of characteristic `p` |

- Source locators checked against the text: 4, all in Bloch–Kato 1986 ((4.4), (4.5)(ii), (4.7), proof of (5.1); BlochKato1986 lines 579, 587–589, 606–607, 654).
- Library declarations opened at the pin: 4 (`Valuation.serreMap_eq_zero_iff_of_mem_degree` in `TauCeti/RingTheory/MilnorK/PrincipalUnits.lean`, `Valuation.serreMap` in `Residue.lean`, `TauCeti.MilnorK.degree` in `Basic.lean`, `TauCeti.MilnorK.dlog` in `DifferentialSymbol.lean`).
- Cross-roadmap citations of the changed sections resolved at this head: 11, all found (ProfiniteCohomology §11.9 in this pull request's own folder, the others on main).
- Dependency check: `depcheck: 52 roadmaps, 180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings only; the seven elaborated types agree with the README; the two new theorems do not close with `simp`, `rfl`, `infer_instance` or by unfolding `IsHigherLocalField`.
- Pull request text: the Foundations paragraph of the description (layers, suppliers, the Lean bullet naming finite extensions and §2.2) agrees with this head.

Overlap check: read QuadraticFormInvariantsPartII, LocalExplicitReciprocity, KTheoryFiniteLocalFields, NormResidueIsomorphism; nothing shared (unchanged from the previous review; the diff adds no section).

Source independence: changed passages only; 4 passages compared with 1 source (Bloch–Kato 1986), none shared (formulas only); largest share Zhukov 2000, 10 of 30 locators; arrangement not compared again, no layer added, removed or reordered.

Research link: Layers 0–1 are the setting of Fesenko's and Kato's higher local class field theory (Invitation to higher local fields, 2000, sections 1, 6, 10); Layer 2 is Bloch–Kato 1986, §§4–5, with the nonvanishing of Kato 1980. Rests on the README and the texts read.

Scope: mainstream mathematics — Bloch–Kato, Publ. Math. IHÉS 63 (1986), read at Numdam; Zhukov, Nakamura and Fesenko in Invitation to higher local fields, Geom. Topol. Monogr. 3 (2000), venue read from the chapters' headers. No cited work is the pull request author's. Lowest rung: Mathlib's valuative relations.

## Not verifiable

- Kato 1980 and Kato 1982: not readable legally from here; the README cites them only through Bloch–Kato and Nakamura.
- Serre, *Local Fields*, II §2, Proposition 3: no legal copy; the statement was checked as mathematics only.

Automatic checks set aside as false positives: the report of a change outside the pull request's folders (it is the file under `goals/fingerprint-changes/` that classifies the edits to LocalFieldsRamificationPartII and ProfiniteCohomology, which the repository requires in the same pull request).

## Source issues

- none

## For the human reviewers

- The proof route of 2.2 (README lines 342–403) is the roadmap's own and replaces Kato 1980, §1, Theorem 2, which nobody here could read; the statement is Kato's. Each step was checked as mathematics in the previous review; the route is unchanged.
