# Review of LocalAnabelianGeometryPartIII (pull request #9705 at d85e53f)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding (P2): the symbol `O_{C(N)_p}` stands for the rank-`N` valuation ring in Layers 5, 6 and 8 and for the first valuation ring in 7.2, and the argument of 7.2 that sequentially P-continuous automorphisms preserve it proves this for the first valuation ring only, while Prop. 7.4 (a) and 9.3 use it for the ring from which `R(N)` is built. The six findings of the previous review are repaired. There are three small corrections and one format note. [Abrashkin 2003] and the published text of [Abrashkin 2007] could still not be read; the humans decide the two points listed at the end.

## R01 (P2) — `O_{C(N)_p}` is the rank-`N` valuation ring where `R(N)` is defined and the first valuation ring in 7.2, and the criterion of 7.2 characterises only the latter

Prop. 7.4 (a) is stated for automorphisms with `f(O_{C(N)_p}) = O_{C(N)_p}` and `g(R(N)) = R(N)`, and 9.3 applies it to sequentially P-continuous automorphisms "so it preserves `R(2)` (7.2)". An implementer cannot tell which ring is meant, and for one of the two the supporting sentence is false.

The README never defines `O_{C(N)_p}`. The source it cites for `R(N)` in 6.1 defines it as `{o : v_K(o) ≥ 0̄_N}`, the rank-`N` ring ([Abrashkin 2007, §5.1], ab2007 line 978 of the arXiv version), and 8.1 writes `(1 + pO_{K_n})^×` for the group HigherLocalFieldRamification §0.3 calls `(1 + p𝒪_K)^×`, where `𝒪_K` is the rank-`N` ring by that roadmap's Conventions (`t_2^{−1} ∈ 𝒪_K^{(1)} \ 𝒪_K`). In 7.2 (lines 773 and 783–787) the same symbol is "the first valuation rings", and the criterion is "`x ∈ O_{C(N)_p}` if and only if `xy ∈ T` for every `n ≥ 1` and every `y` with `yⁿ = p`". Take `N = 2` and `x = t_2^{−1}`: `v^1(xy) = v^1(p)/n > 0`, so `(xy)^m → 0` and `xy ∈ T` for every such `y`, but `v(x) = (0, −1) < 0̄_2`, so `x` is not in the rank-two ring. The criterion describes `{v^1 ≥ 0}`. The two rings give different `R(N)` (with the same fraction field `R_0(N)`), so the two readings of Prop. 7.4 (a) are different statements.

The smallest change: say in the Conventions, or in 5.5 where the symbol first occurs, which ring `O_{C(N)_p}` and `O_K` denote. If the rank-`N` ring, as in the source, replace the last bullet of 7.2 by an argument for that ring (for instance through `{x : xT ⊆ T}`, once `T` is shown to be its maximal ideal) and drop "first" in line 773. If 7.2 is meant for the first valuation ring, state Prop. 7.4 (a) with `𝒪^{(1)}` and its tilt `lim 𝒪^{(1)}/p`, say that this ring contains `R(N)` strictly for `N ≥ 2`, and adjust "preserves `R(2)`" in 9.3. PerfectoidSpaces §P1.18 covers either ring of integral elements.

## C01 — In 0.3 the form (1.5) of `e_M` sums over `B(ω)` and so drops the term `α₀D_{(0,0)}`

The first formula (line 145) is `Σ α_rτ^{−j}t^{−i}D^{(r)}_{(i,j)} + α₀D_{(0,0)}`. The second (line 147) runs over `j ∈ B(ω) = f⁻¹(A(ω))`, which excludes `(0, 0)`; term by term `τ^{−bp^s}t^{−ap^s}D_{js} = Σ_r α_rτ^{−j}t^{−i}D^{(r)}_{(i,j)}`, so the two agree only if the sum runs over `B0(ω)`, where `j = (0, 0)` gives `D_{(0,0),0} = α₀D_{(0,0)}`. The left side should also read `e_M(ω)`.

## C02 — In 1.2 the leading term `bp^mD_{(a,b),m}`, `a = γ₁p^{−m}`, names a generator that 0.3 does not define when `a ∉ ℤ[1/p]`

`γ` ranges over `J2 ⊂ ℚ²`. For `p = 5` and `γ = (1/3, 1)` the term is `D_{(1/3,1),0}`, and `(1/3, 1) ∉ B2`. [Abrashkin 2004, §4.2] sets `D_{jn} = 0` for `j` outside the index set; one clause saying so in 1.2 (and "`γ' ∈ B2`, else the leading term is `0`" in 1.3) closes it.

## C03 — Cor. 5.6 in 6.4 writes `O_{K_{v̄(u)}}` on both sides of the identification

As written (lines 709–711) the same ring is reduced modulo `m^1_𝒦(p^uc^*_1)` and modulo `m^1_{K_u}(p^uc^*_1)`. In the proof of Prop. 5.5 of the arXiv version, the left side is the valuation ring of the characteristic-`p` field `K(σ^{u−u_{N−1}}K(N − 1))⋯(σ^{u−u_1}K(1)) ⊂ R_0(N)`, `K ∈ X(𝒦)`, modulo `m^1_{R,𝒦}(p^uc^*_1)` (the ideal of 6.1), and the right side is the ring of the tower field `K_{v̄(u)}` modulo `m^1_𝒦(c^*_1) = m^1_{K_u}(p^uc^*_1)`. Define the field on the left and use `m^1_{R,𝒦}` there.

## N01 — Two `*Needs:*` lines reach a section they name in their text only through another: 9.3 uses "the topology of 8.1" and the classes of 6.4 (line 911 lists 8.2 and 7.1), and 4.1 (b) is stated with HigherLocalFieldRamification §§0.2 and 2.3 (line 462 lists §§0.4, 2.2, 2.4).

## Questions for the author

- 3.1 states the Remark on N1 as an equivalence: `F^ab` satisfies N1 "if and only if it comes from an automorphism of `Γ` that induces the identity on the Galois group of the first residue field". N1 constrains only the `α_{j'j0} mod p` with `j, j' ∈ {(0, b)}`, and Layer 3 takes `F` to be any filtered automorphism of `𝓛`. Does [Abrashkin 2003, §4.1] state both directions, and for which `F`? 4.3 and 4.4 use only "if". The paper could not be read (Math-Net timed out four times).

## Earlier findings

- R01 (the pair in 1.1): repaired. Line 185 has `(id ⊗ σ)f_M = f_M ∘ e_M` with `ψ_M : τ ↦ ((τ⁻¹ ⊗ id)f_M) ∘ (−f_M)`; then `σψ(τ) = τ⁻¹f ∘ e ∘ (−e) ∘ (−f) = ψ(τ)` and `ψ(τ₁τ₂) = ψ(τ₁) ∘ ψ(τ₂)`.
- R02 (P-continuity modulo `p` only): repaired. 4.1 (b) and 4.5 (b) now read "and every `M ≥ 1`".
- R03 (the topology on `Γ^ab_E(p)/p^M` in characteristic `0`): repaired. HigherLocalFieldRamification §0.3 now defines it on the whole group, 9.3 (b) names it, and 8.1 has the comparison as a target.
- R04 (Prop. 7.4 (a) for arbitrary automorphisms): repaired in the statement, "with `f(O_{C(N)_p}) = O_{C(N)_p}`"; the ring is the subject of R01 above.
- R05 (the converse of Prop. 7.4 (b)): repaired, "if and only if `f_R` is", with a route.
- R06 (`δ(j)` for `F = id`): repaired, "and `δ(j) = +∞` otherwise, as for `F = id`".
- C01–C04 and N01–N03: all applied (0.1 and the contracts cite HigherLocalClassFieldTheoryFoundations §§0.3–0.4 and FieldOfNorms §1.4; 4.5 reports §9.2 as the arXiv text has it; 5.5 defines `v̄^n`, `ū^n`; 9.3 says what replaces `X_ℱ(f)`; `L̃F_R`; the docstring names the headlines; the Lean names are in the README).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.3 `e_M`, two forms | term at `j = (a, b)`, at `(0, 0)` | `D_{js} = Σ_r α_rD^{(r)}_{f(j)}`; `(0,0) ∉ B(ω)` | second form lacks `α₀D_{(0,0)}` | C01 |
| 0.3 `bijOn_reindexB2` | `(1/p, 1)`, `(0, b)`, `(i, j)` with `p ∣ j`, `p ∤ i` | `(1/p,1) ↦ (1,p)`; inverse `s = v_p(j)`, `(i/p^s, j/p^s)`, `v_p(a) = −s` | bijection, any prime | none |
| 1.1 `ψ_M` | class two | `σψ(τ) = τ⁻¹f ∘ e ∘ (−e) ∘ (−f)`; `τ₂⁻¹(ψ(τ₁) ∘ f) = ψ(τ₁) ∘ ψ(τ₂) ∘ f` | invariant homomorphism | none |
| 1.2 Theorem, `F_γ` | `γ = (1/3, 1)`, `p = 5`; mod `C₂` | `D_{(1/3,1),0}` undefined; mod `C₂`: `bp^mD_{(a,b),m}` or `0` | [Abrashkin 2004, Thm. 5.1] for all `j ∈ J`; convention missing | C02 |
| 1.4 triv/adm | against LocalAnabelianGeometryPartII §7.4 | same chain `adm ⊃ 𝓛(γ⁰) ⊃ triv ⊃ p·adm` | consistent; source not read | none |
| 3.1 N1, Prop. 4.1 | `F = id` | `α_{j'j0} = δ(j', j)`, `α(j) = 1` | holds; Remark as "iff" not checked | question |
| 3.2 Props. 4.2–4.3 | `F = id` | `α_{j',j,−n} = 0` for `n > 0`; `j' ≤ j` at `n = 0` | consistent; source not read | none |
| 3.3 `δ(j)` | `F = id`; `a(j) = 0` | no `δ`; for `a(j) = 0` every `j' < j` has `a' = 0`, killed by N1 | `+∞` in both | none |
| 4.3 Prop. 5.2 | inputs | first residue field: HigherLocalFieldRamification §2.4; `ψ_{11}`: LocalAnabelianGeometryPartII §6.5, every `p`, both characteristics | supplied; source not read | none |
| 4.4 automorphism theorem | gluing | `ψ_{EE'}` conjugates `Gal(E/K)` to `Gal(E'/K)`, so fixes `R_c(K)`; Prop. 2.5 gives `ψ|_{K_c} = ψ_c` | route consistent | none |
| 4.5 isomorphism form | source Thm. 5; `K = K'`, `ι` inner | source: `f(K(i)R(K(i−1))) = K'(i)R(K'(i−1))`, i.e. `μ(K_c) = K'_c`, `μ(R_c(K)) = R_c(K')`; no "unique" in source | statement agrees; uniqueness by 4.1 | none |
| 5.2 `B^a(N)`, Check | tower `E_n`, `r = 1`, `r ≥ 2` | `v(ζ_p − 1) = p^n`; jump `p^n − 1 ≥ p^n/2`, `< p^n`; `c^*/p ≤ v^1_𝒦(p)/(p − 1)` | as source §4.2; Check true | none |
| 5.4 Props. 4.7–4.8 | arXiv Props. 4.6–4.7 | same `m_r`; `m_r(u) ≥ u` reachable by the Remark | agrees | none |
| 5.5 Prop. 4.9, Cor. 4.10 | README index against arXiv | `v̄^n_README = v̄^{n−1}_arXiv`; `u¹_r ≤ v²_r` by strict monotonicity; ratio bound `c^*_1` from `v(τθ/θ − 1) ≥ j` | consistent with supplier's Condition C | none |
| 6.3 `LF_R(N)`, `L̃F_R(N)` | arXiv §5.3 | same `K ∼ L`, same morphisms | agrees | none |
| 6.4 `cl(𝒦)` | arXiv Prop. 5.5 and proof | left ring in `R_0(N)` modulo `m^1_{R,𝒦}(p^uc^*_1)`, right `O_ū` modulo `m^1_𝒦(c^*_1)` | Cor. 5.6 miswritten | C03 |
| 6.5 Cor. 6.6 | restriction property | `Γ_E^{(j)} = Γ_K^{(φ(j))} ∩ Γ_E` gives `Γ_{K_0}^{(φ_𝒦(j))} ∩ Γ_𝒦̂ = Γ_K^{(j)}` | README right; arXiv Cor. 6.7 has `φ` on the other side | source issue |
| 7.1 Theorem 2 | arXiv §7.1 | same (a)–(c) | agrees | none |
| 7.2 Prop. 7.4, last bullet | `x = t_2^{−1}`, `N = 2` | `v^1(xy) = v^1(p)/n > 0`, `xy ∈ T`; `v(x) = (0, −1) < 0` | criterion gives `{v^1 ≥ 0}`, not the rank-two ring | R01 |
| 7.3 Theorem 3 | arXiv §7.4 | same statement, `R(K) = X(𝒦)` | agrees | none |
| 8.2 Theorem 4 | arXiv §§8.4.1–8.4.6 | formula `exp(−pγ(σ⁻¹f) − ⋯ − p^Mγ(σ^{−M}f))` both sides; arXiv theorem: continuity only | inverse is the README's target, needed in 9.3.3 | none |
| 9.3 Theorem 6 | arXiv Thm. 6; `N = 1` | (a), (b) as source; uniqueness: `f_R ∈ Iso_P(F(1), F, F̄)`, `f_R^* = id`, 4.1 | statement agrees; `R(2)` step | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | convergent sums |
| 0.1 | HigherLocalClassFieldTheoryFoundations §§0.3–0.4 | yes | yes | parameters, classification |
| 0.2 | HigherLocalFieldRamification §0.2 | yes | yes | |
| 0.2 | FunctionFieldArithmetic §3.1 | yes | yes | |
| 1.1 | LocalAnabelianGeometryPartII §§0.3, 1.1, 7.2 | yes | yes | same pair as §7.2 |
| 1.1 | HigherLocalFieldRamification §2.3 | yes | yes | |
| 1.2 | LocalAnabelianGeometryPartII §7.3 | yes | yes | |
| 1.2 | HigherLocalFieldRamification §§2.3–2.4 | yes | yes | constants |
| 2.1 | HigherLocalFieldRamification §§2.1–2.2 | yes | yes | |
| 2.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | |
| 2.5 | LocalAnabelianGeometryPartII §§1.3, 7.1 | yes | yes | |
| 3.1 | HigherLocalFieldRamification §2.4 | yes | yes | first residue field |
| 4.1 | HigherLocalFieldRamification §§0.4, 2.2, 2.4 | yes | yes | §§0.2, 2.3 in text only (N01) |
| 4.2 | HigherLocalFieldRamification §§1.1, 2.2, 2.4 | yes | yes | property (c) |
| 4.3 | HigherLocalFieldRamification §2.4 | yes | yes | |
| 4.3 | LocalAnabelianGeometryPartII §6.5 | yes | yes | |
| 4.4 | HigherLocalFieldRamification §2.4 | yes | yes | |
| 4.4 | LocalAnabelianGeometryPartII §6.5 | yes | yes | |
| 4.5 | HigherLocalFieldRamification §§0.4, 2.4 | yes | yes | |
| 4.5 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | topology induced from finite extensions |
| 4.5 | LocalAnabelianGeometryPartII §6.5 | yes | yes | |
| 5.1 | HigherLocalFieldRamification §§2.1–2.2 | yes | yes | |
| 5.2 | HigherLocalFieldRamification §2.3 | yes | yes | composition property, `j(E/K)` |
| 5.3 | HigherLocalFieldRamification §§1.1, 1.3, 1.4 | yes | yes | Prop. 2.2 |
| 5.5 | HigherLocalFieldRamification §1.4 | yes | yes | Condition C, ratio form |
| 6.1 | HigherLocalFieldRamification §2.1 | yes | yes | |
| 6.1 | PerfectoidSpaces §P1.15 | yes | yes | |
| 6.3 | HigherLocalFieldRamification §2.1 | yes | yes | |
| 6.5 | HigherLocalFieldRamification §§2.3–2.5 | yes | yes | Cor. 3.5 |
| 7.2 | PerfectoidSpaces §§P1.16–P1.19 | yes | yes | generator `Σ_{i<p}[ε]^{i/p}` in §P1.18 |
| 8.1 | HigherLocalFieldRamification §§0.1, 0.3 | yes | yes | both topologies |
| 8.2 | HigherLocalFieldRamification §§0.2–0.3 | yes | yes | |
| 8.2 | PerfectoidSpaces §P1.18 | yes | yes | |
| 9.1 | HigherLocalFieldRamification §§0.2–0.4, 2.4 | yes | yes | |
| 9.3 | HigherLocalFieldRamification §§1.3, 2.1, 2.4 | yes | yes | |
| 9.3 | LocalAnabelianGeometryPartII §6.5 | yes | yes | |

- Source locators checked against the text: 5.2, 5.4, 5.5, 6.3, 6.4, 6.5, 7.1, 8.2 and Theorems 2–6 against the arXiv version of [Abrashkin 2007]; 1.1 and the statement of Thm. 5.1 against [Abrashkin 2004] (Numdam); 1.4, 3.1, 3.2, 3.3, 4.3 (into [Abrashkin 2003]) not checked.
- Library declarations opened at the pin: `TruncatedWittVector` (Mathlib/RingTheory/WittVector/Truncated.lean), `WittVector.frobenius` (…/Frobenius.lean), `IsPurelyInseparable` (Mathlib/FieldTheory/PurelyInseparable/Basic.lean), `Valued` (Mathlib/Topology/Algebra/Valued/ValuationTopology.lean), `fontaineTheta` (Mathlib/RingTheory/Perfectoid/FontaineTheta.lean); no higher local field in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 36 rows above, all found, at this head for HigherLocalFieldRamification and LocalAnabelianGeometryPartII and on main for the others.
- Automatic checks: dependency check `depcheck: 161 roadmaps, 1036 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; sign check `signs: 0 problem(s)`; no supplier gap; no change outside the pull request's own folders.
- Elaboration: `Suggested.lean` elaborates with the one `sorry` warning; `#check @bijOn_reindexB2` gives `∀ (p : ℕ) [Fact (Nat.Prime p)], Set.BijOn (reindexB2 p) (indexB2 p) (indexA2 p)`, as README 0.3; `simp` with the definitions leaves the three `BijOn` components open.
- Downstream use: automorphism theorem (4.4) and its isomorphism form (4.5), 5 clauses: field with F-structure → HigherLocalFieldRamification §2.1; filtration → its §2.3; P-topology for every `M` → its §0.2; `Iso_P`, `R_c(K)` → 2.1; `Co` bijective, `μ` unique → 4.1, 4.4. Not statable in Lean: no higher local field at the pins.
- Downstream use: Theorem 6 (9.3), 6 clauses: `LF_0(2)` → HigherLocalFieldRamification §2.1; filtration → §2.3; P-continuity on `Γ^ab_E(p)/p^M` → §0.3; `f` on `C(2)_p` → 7.2 (ring: R01); continuity of `f` → 7.2 (b); uniqueness → 4.1, 7.2. Theorem 2 (7.1), 4 clauses: `B^{fa}(N)` → 5.3; `cl(𝒦)` → 6.4; `ψ_𝒦` → 6.5; filtration with `φ_𝒦` → 5.2, 6.5.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII, FieldOfNorms, HigherLocalClassFieldTheoryKato; nothing shared. LocalAnabelianGeometryPartII's scope hands higher-dimensional fields to this roadmap and to HigherLocalFieldRamification; FieldOfNorms owns dimension one, which this roadmap cites in a Check.

Source independence: 22 passages compared with 2 sources, none shared; largest share Abrashkin 2003, 40 of 85 locators, text and contents not read; contents compared with Abrashkin 2007: Layers 5–9 run in the order of its §§4–9, which the `*Needs:*` lines 5.1 → 5.5 → 6.2 → 6.4 → 6.5 → 7.1 → 7.3 → 8.2 → 9.3 force; Layer 6 merges §§5–6 and Layer 8 leaves §§8.1–8.2 to the supplier.

Research link: Layers 0–4 are the theorem of Abrashkin (2003) with its input from Abrashkin (2004); Layers 5–9 are the field-of-norms functor and Theorems 2–6 of Abrashkin (2007), continuing Abrashkin (2000) and Mochizuki in dimension one; README Summary and the two papers read.

Scope: mainstream mathematics — headline targets are in V. Abrashkin, J. Algebraic Geom. 16 (2007), 671–730 (publisher DOI record), J. Théor. Nombres Bordeaux 16 (2004), 293–333 (Numdam copy), and Trudy Mat. Inst. Steklova 241 (2003), 8–42 (Math-Net record); none by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Abrashkin 2003] (Trudy MIAN 241): not on arXiv; the Math-Net full text timed out four times. The locators of 0.1–0.4, 1.3, 1.4, Layers 2–3 and 4.1–4.4 into it were not checked, among them the sampled 1.4, 3.1, 3.2, 3.3 and 4.3.
- The published numbering and pages of [Abrashkin 2007]: only the arXiv version was readable, and its numbering differs (Props. 4.1–4.10, 5.1–5.6, 6.1–6.9; Lemma 8.1 is the surjectivity of `pr`; no Prop. 8.2). The README's numbers, its page numbers, the indexing `v^n_N = u⁰_N + n − 1` of 5.5 (the arXiv version has `u⁰_N + n`, `n ≥ 0`) and the sentence of §8.4.3 on the omitted inverse were not checked.
- The displayed formula for `F_γ` in [Abrashkin 2004, §4.2]: the scan's text has no displays and the page could not be rendered. 1.2 was checked against its own Check, 1.3 and LocalAnabelianGeometryPartII §7.3.

Automatic checks set aside as false positives: the scan for TeX syntax outside code spans flagged twelve places on lines of 0.3 and 2.4 that are inside code spans continuing over a line break.

## Source issues

- **Error** in ab2007 at §7.3, the lemma on `f ↦ f_R` (Lemma 7.4 of the arXiv version): the source says every field automorphism of `C(N)_p` induces one of `R_0(N)`, and identifies the two groups; it should be restricted to automorphisms preserving the valuation rings; affects a stated result.
- **Gap** in ab2007 at §9.3.3 (arXiv version): the source says Theorem 4 turns hypothesis (b) into P-continuity in characteristic `p`; it should also have the P-continuity of the inverse of `ι mod p^M`, which Theorem 4 there does not state; affects the proof.
- **Misprint** in ab2007 at Cor. 6.7 of the arXiv version: the source says `Γ^{(j)}_{K_0} ∩ Γ_𝒦̂` equals the group of `K` at `φ(j)`; it should be `Γ^{(φ(j))}_{K_0} ∩ Γ_𝒦̂ = Γ^{(j)}_K`, as in Theorem 2 (c); affects nothing.
- **Misprint** in ab2007 at the reference [Ab4] (arXiv version): the source says Int. J. Math. 11 (2000), no. 1, 3–43; it should be 133–175; affects nothing.

## For the human reviewers

- 4.5 (the isomorphism form for `N = 2`, with uniqueness), the inverse continuity in 8.2, the converse of Prop. 7.4 (b) and the uniqueness in 9.3 have statements from [Abrashkin 2007] and proof routes that are the pull request author's own, in no source.
- Not tested: the source with the largest share of locators, [Abrashkin 2003], could not be read, so wording and arrangement of Layers 0–4 were not compared with it. Sections 5.1–5.5 and 7.1–7.3 track the subsections of [Abrashkin 2007, §§4, 7] one for one, in an order the dependencies force.
