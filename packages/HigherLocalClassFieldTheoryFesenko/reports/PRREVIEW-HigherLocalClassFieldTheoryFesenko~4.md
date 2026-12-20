# Review of HigherLocalClassFieldTheoryFesenko (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: no finding. All five small corrections and all three format notes of the previous review are repaired at this head, and the repairs introduce no new problem: the new route paragraph of 5.2 (every open subgroup of finite index containing `p^rK_n^top(F)` is an annihilator) was recomputed and closes without 5.4, and the new sentence of 1.2 on three-dimensional fields of mixed characteristic agrees with Zhukov's proof. There is one format note, not blocking. The question left for the human reviewers is unchanged: this roadmap and HigherLocalClassFieldTheoryKato each construct a reciprocity map for the same fields, with their comparison in no roadmap.

## N01 — In the route of 5.2, "in the order of the exponents" does not say which way the triangular system is solved

In the new paragraph of 5.2 (lines 848–849), the value of `t^{−j}` on the basis symbol of exponent `i` is nonzero only when `j = k·i` with `k ≥ 1`, so the coefficient of `t^{−i}` in `w` is determined after those of `t^{−ki}`, `k ≥ 2`: multiples first. For each `i` only finitely many multiples `ki` occur (the top nonzero coordinate of `i` is positive and bounded on the exponent set), and the support of `w` is the set of `−j` with some multiple of `j` in the exponent set, which is again the support of an element of `F`. A clause saying "starting from the multiples `ki`, of which finitely many occur for each `i`" would let an implementer see that the recursion is well founded.

## Previous findings

The previous review, of `4936ba9`, had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: the first Check of 2.1 now reads "principal units `1 + 𝔪` of the discrete valuation ring of `F` (for `F = ℚ_p((X))`, `1 + Xℚ_p[[X]]`)", which is uniquely divisible.
- C02 — repaired: the Conventions add "The first is the transpose of the norm-residue symbol of ClassicalArithmeticCompletion §1.14: `(a, α)_l = (α, a)_{F,l}`", which is the right orientation.
- C03 — repaired: 5.4 lists §3.1, 3.1 lists §2.5 and §2.7, 2.5 lists FunctionFieldArithmetic §§3.1, 4.3; the needs of the sections have no cycle.
- C04 — repaired: `metadata.toml` has `core = true`.
- C05 — repaired: the module docstring says no headline is statable at the pins and that the file states only a dimension-one sanity case, the first Check of 2.4.
- N01 — repaired: 1.2 says Zhukov's Property (3) is stated for `m ≥ 3` and that its proof covers `m = 2`, `n = 3`, citing §1.3.2 (3).
- N02 — repaired: the third Check of 5.2 reads "for `k` prime to `p` … the value `−k ≠ 0`".
- N03 — repaired: the ClassFieldTheory contract names only `artinMap` and `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer`.
- Question on 5.2 — answered: 5.2 now gives its own route through the basis of 2.7 and property (1) of 2.5, and says it does not use 5.4 (see the table below).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.2, converse for `r = 1` (new route) | `n = 2`; exponent set `I` of a continuous `χ`; `w = Σ c_j t^{−j}` | `P_1(t^{−j}, sym_i) ≠ 0` only for `j = ki`; `−I` not a support ⇒ some `t^i → 0` in `I`, contradicting open kernel; recursion finite for each `i` | closes; `Tr`-form in `θ` nondegenerate | N01 |
| 5.2, constant term | `a ∈ 𝔽_q` on `{1 + θt^i, …}` and on `{t_1, …, t_n}`; `t^{−j}`, `j ≠ 0`, on `{t_1, …, t_n}` | `v_F·Tr a = 0`; `Tr a`; residue `0` | the constant is independent of the rest | none |
| 5.2, `r > 1` | `χ : K/p^r → ℤ/p^r`; lift `w'` of `w_0` | `χ − P_r(w', ·)` has values in `pℤ/p^r`, kills `p^{r−1}K`; equals `P_r(Vw'', ·)` by `P_r(Vw, α) = V P_{r−1}(w, α)` | induction closes without 5.4 | none |
| 5.2, annihilators are open of finite index | `P_r(w, ·)` | sequentially continuous with values in `ℤ/p^r`: kernel open for the saturated topology, index `≤ p^r` | as stated | none |
| 5.2, third Check | `k = p`; `k` prime to `p` | `−p = 0`; `−k ≠ 0` in `𝔽_p` | restriction to `p ∤ k` is right | none |
| 1.2, `n = 3` mixed characteristic | `(1 + h(a)t_n)(1 + h(b)t_n²)` mod `P(4)`; `K_{n−1}` of dimension 2 | `t_n³`-coefficient `h(ab)` up to `P(1)`; `U_1U_2 = K_{n−1}` since `UU = K` for open subgroups when the dimension is `> 1` | Zhukov's argument applies; his `m` is `2` here (`m = n − 1` in mixed characteristic) | none |
| 2.1, first Check | `F = ℚ_p((X))` | `1 + Xℚ_p[[X]]` uniquely divisible (`exp`, `log`); `1 + p ∉` this group | true as rewritten | none |
| Conventions, transpose | `(a, α)_l` against `(x, y)_{F,n} = Art(x)(y^{1/n})/y^{1/n}` | `(a, α)_l = Ψ_F(α)(a^{1/l})/a^{1/l} = (α, a)_{F,l}`; tame: `(u, π)_ℓ` here is `(π, u)_{F,ℓ}` there | as stated | none |
| `iInf_openSubgroup_finiteIndex_units_eq_bot` | statement unchanged; docstring only | binders `Field`, `ValuativeRel`, `TopologicalSpace`, `IsNonarchimedeanLocalField` all in the elaborated type | docstring now matches the file | none |

The rows for untouched statements stand as in the previous review, of `4936ba9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ClassicalArithmeticCompletion §1.14 | yes, on main | yes | `(a, b)_{F,n} = Art_F(a)(β)/β`, `β^n = b`; orientation pinned there |
| Conventions | FunctionFieldArithmetic §4.3 | yes | yes | `[℘y, b)_n = Art_K(b)(y) − y` |
| 2.1 | K2SymbolsBrauer §5.4 | yes, on main | yes | integral Milnor `K_m(F)` with its symbols, the group `λ_m` is a topology on; citation unchanged |
| 2.5 | HigherLocalClassFieldTheoryFoundations §0.4 | yes | yes | classification |
| 2.5 | FunctionFieldArithmetic §§3.1, 4.3 | yes | yes | §4.3 now listed for the dimension-one sentence |
| 2.5 | FormalLaurentPuiseux L2–L3 | yes | yes | unchanged |
| 3.1 | HigherLocalClassFieldTheoryFoundations §0.6 | yes | yes | purely unramified extensions |
| 5.2 | FunctionFieldArithmetic §§3.1, 4.3 | yes | yes | unchanged |
| 5.4 | FunctionFieldArithmetic §3.1 | yes | yes | unchanged |

- Source locators checked against the text: 3, in Zhukov 2000 (§1.4.2 Property (3) and its proof, Zhukov2000 lines 476–494; §1.3.2 (3), lines 281–284; the convention for `m`, lines 60–61).
- Library declarations opened: none new; the one Lean statement is unchanged.
- Cross-roadmap citations resolved: 9 rows above.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: the `sorry` warning only. The text scanners pass; the roadmap is not in the merge order yet and is checked as placed after its last supplier.
- Changes outside the folder: the pull request's own folders, and one file under `goals/fingerprint-changes/` that classifies its edits to LocalFieldsRamificationPartII and ProfiniteCohomology, as the repository's rule on changing a section requires.
- Pull request text: title and description read against this head; the Fesenko paragraph (layers, suppliers, the Lean sentence "a sanity case; no headline is statable at the pins") agrees with it.

Overlap check: read KTheoryFiniteLocalFields, FunctionFieldArithmetic, LocalAnabelianGeometryPartII, LocalFieldsRamification, NormResidueIsomorphism, SeveriBrauerVarietiesAndMerkurjevSuslin, ClassicalArithmeticCompletion and HigherLocalClassFieldTheoryKato as in the previous review; the change adds no object. The dimension-one Hilbert symbol is owned by ClassicalArithmeticCompletion §1.14, now cited; the reciprocity map of higher local fields is owned here on `K_n^top(F)` and by HigherLocalClassFieldTheoryKato on `K_n(F)` (see the human reviewers' section).

Source independence: changed passages only; 4 passages compared with 2 sources (Zhukov 2000 §§1.3.2, 1.4.2; Fesenko 2000a §6.4.3 as read in the previous review), none shared; largest share Fesenko 2000a, about 20 of 74 bracketed citations; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The headline theorems are the higher local class field theory of Parshin (1984), Kato (1979–1982) and Fesenko (1991–2001); Fesenko 2001 Remark 5 to §4.7 and Fesenko 2000c §10.5 state the kernel of the reciprocity map and the existence theorem as proved here. Rests on the sources read.

Scope: mainstream mathematics — *Invitation to higher local fields*, Geom. Topol. Monogr. 3 (2000), sections 1, 6, 7, 8, 10 (series, volume and pages printed on each arXiv copy); Fesenko, Algebra i Analiz 13 (2001) and St. Petersburg Math. J. 3 (1992), as the monograph's reference lists give them; no source is the pull request author's.

## Not verifiable

- Parshin 1984, Vostokov 1985, Fesenko 1991a and 1991b, Kurihara 1998, Beliaeva–Vostokov 1998, Serre's *Local Fields* XIV and Bloch–Kato Theorem (5.12): as in the previous review; no changed passage rests on them.
- The new sentence of 5.2 that Fesenko 2000a §6.4.3 and Fesenko 2000b §7.2 state nondegeneracy only, and that Fesenko 2000c §10.5 uses the case `r = 1` without proof, was not read again at this head; it agrees with what the previous review read there.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap's folder flagged the file under `goals/fingerprint-changes/` and the pull request's own five other folders; the first is the classification the repository requires for the edits to two roadmaps on main, the others are this pull request's own roadmaps and sections. The dependency check's remark that the roadmap is not in the merge order is no defect for a new roadmap.

## Source issues

- none

## For the human reviewers

- This roadmap (lines 979–981) and HigherLocalClassFieldTheoryKato (its lines 946–947) each construct a reciprocity map named `Ψ_F` and an existence theorem for the same fields; both say the comparison is in no roadmap. Whether that is acceptable is yours to decide.
