# Review of LocalAnabelianGeometryPartIII (pull request #9705 at a5d5675)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. The class-two Artin–Schreier equation of 1.1 is paired with the wrong cocycle, so `ψ_M` does not take values in `G(𝓛_M)`; Layer 3 assumes P-continuity that hypothesis (b) of 4.1 and 4.5 (stated modulo `p` only) does not supply; Theorem 6 and 9.1 use a P-topology on `Γ^ab_E(p)/p^M` in characteristic `0` that the supplier defines only on a quotient; Prop. 7.4 is false for arbitrary field automorphisms and lacks the direction 9.3 uses; and 3.3 asserts that `δ(j)` always exists. There are four small corrections and three format notes. [Abrashkin 2003] could not be read, so eight sampled targets of Layers 0–4 were checked for internal consistency and against [Abrashkin 2004] only; the humans decide two points listed at the end.

## R01 (P2) — In 1.1 the equation `(id ⊗ σ)f_M ∘ (−f_M) = e_M` and the map `τ ↦ ((τ ⊗ id)f_M) ∘ (−f_M)` do not fit together: the values of `ψ_M` are not `σ`-invariant

An implementer who takes 1.1 as written gets a map that does not land in `G(𝓛_M)`, so the identification `Γ/Γ^{p^M}C₃(Γ) ≅ G(𝓛_M)` on which Layers 1, 3 and 4 rest is not the stated object.

The equation of the first bullet (line 183) says `σf = e ∘ f`. Then `σ(τf ∘ (−f)) = τ(e ∘ f) ∘ (−f) ∘ (−e) = e ∘ ψ_M(τ) ∘ (−e) = ψ_M(τ) + [e, ψ_M(τ)]` in class two. Modulo `C₂`, `e = Σ x_i ⊗ D_i` and `ψ_M(τ) = Σ ⟨τ, x_i⟩D_i` for dual bases, so for `τ` with image `D_1` the defect is `Σ_i x_i[D_i, D_1] ≠ 0`. The invariant combinations are `σf = f ∘ e` with `(τf) ∘ (−f)`, or `σf = e ∘ f` with `(−f) ∘ (τf)`. [Abrashkin 2004, §1.5 (a)–(b) and §5.1] uses the first (`σf = f ∘ e`, `ψ(g) = (gf) ∘ (−f)`), and so does LocalAnabelianGeometryPartII §7.2, which 1.1 says it follows.

The smallest change: write the equation as `(−f_M) ∘ (id ⊗ σ)f_M = e_M`. With the left action `ψ_M(τ₁τ₂) = ψ_M(τ₂) ∘ ψ_M(τ₁)`; LocalAnabelianGeometryPartII §7.2 writes `τ⁻¹f` for that reason, and 1.1 would say which of the two it means.

## R02 (P2) — Layer 3 assumes that `F^ab` is P-continuous, but hypothesis (b) of 4.1 and 4.5 gives P-continuity only on `Γ^ab_{E,1}`

The automorphism theorem is stated for a class of automorphisms on which the Layer 3 statements it applies have not been given their hypothesis.

Layer 3 opens (line 356) with `𝓛 = lim_M 𝓛_M` and an automorphism "whose abelianization `F^ab` is P-continuous", and 4.3 says of `F_E` that "`F_E^ab` is P-continuous". The only input is (b) of 4.1 (line 430) and of 4.5 (line 511), which is P-continuity of `Γ^ab_{E,1} → Γ^ab_{E',1}`, the quotient of period `p`. The P-topology on `Γ^ab(p)` is the inverse limit over `M` (HigherLocalFieldRamification §0.2), so continuity modulo `p` is strictly less. The arXiv version of [Abrashkin 2007, Thm. 5] has (b) "for all `M ≥ 1`", and its Remark after the theorem says only that standard fields and the maximal `p`-quotients are used, not `M = 1`.

Either state (b) of 4.1 and 4.5 for every `M ≥ 1`, as Theorem 5 of the source does (9.3.3 delivers every `M`), or state the hypothesis of Layer 3 and of `F_E` in 4.3 as P-continuity of `F^ab mod p` and say that Props. 4.1–4.9 involve only the `α_{j'jn} mod p`.

## R03 (P2) — Theorem 6 (b) and 9.1 speak of P-continuity on `Γ^ab_E(p)/p^M` in characteristic `0`, where the supplier defines the P-topology only on the quotient `Γ̃^ab_E(p)/p^M`

The headline theorem in characteristic `0` cannot be written down: one clause of its hypothesis has no definition behind it.

HigherLocalFieldRamification §0.3 gives the P-topology on `Γ̃_K^ab(p)/p^M`, the quotient by the annihilator of `(1 + p𝒪_K)^×`, and nothing on `Γ_K^ab(p)/p^M` itself; [Abrashkin 2007, §8.2] says the full structure is not needed and does the same. Hypothesis (b) of 9.3 (line 823) and the second bullet of 9.1 are about `Γ^ab_E(p)/p^M → Γ^ab_{E'}(p)/p^M`. The two readings are different objects: a filtered `ι` need not carry the annihilator of `(1 + p𝒪_E)^×` to that of `(1 + p𝒪_{E'})^×`, so it need not induce a map of the quotients, and 9.3.3 uses the topology only in the limit along a tower, where 8.1 identifies the two.

State in 9.3 which is meant: either define the P-topology on all of `Γ^ab_E(p)/p^M` by the annihilators of the sequentially compact subsets of `E^×/E^{×p^M}` (a section here, or an addition to HigherLocalFieldRamification §0.3) and say in 8.1 that its limit along the tower is the one used; or state (b) for the groups `Γ^ab_ℰ̂(p)/p^M` of 8.1.

## R04 (P2) — Prop. 7.4 (a) is false for arbitrary field automorphisms: `f ↦ f_R` is defined only for automorphisms preserving `𝒪_{C(N)_p}`

As stated (line 741), `Aut C(N)_p` is identified with a subgroup of `Aut R_0(N)`. A field automorphism of `C(N)_p` that does not preserve the valuation ring induces nothing on `R(N) = lim 𝒪_{C(N)_p}/p`. Such automorphisms exist: take a transcendence basis of `C(N)_p` over `ℚ` containing some `x` with `v^1(x) > 0`, and extend `x ↦ x⁻¹` to the algebraically closed field. In the other direction an automorphism `g` of the field `R_0(N)` with `g(ε) = ε^a` need not preserve `R(N)`, and `W(g)` is then not defined on `W(R(N))`. [Abrashkin 2007, §7.3] has the same wording.

Restrict both sides: automorphisms of `C(N)_p` preserving `𝒪_{C(N)_p}`, and automorphisms of `R_0(N)` preserving `R(N)` and `ε^{ℤ_p}`. Sequentially P-continuous automorphisms satisfy this (they preserve `{x : xⁿ → 0}`), so 9.3 is unaffected.

## R05 (P2) — Prop. 7.4 (b) passes continuity and compatibility from `f` to `f_R`, and Theorem 6 needs the converse

In 9.3.4 the automorphism `f` of `C(2)_p` is obtained from `f_R`, and Theorem 6 asserts that `f` is sequentially P-continuous and compatible with the F-structure. Nothing provides this: 7.2 (line 742) states only that these properties "pass from `f` to `f_R`". The Remark of [Abrashkin 2007, §7.3] states an equivalence.

State (b) as "if and only if".

## R06 (P2) — In 3.3, "the least `δ > (0, 0)` with `α_δ(j) ≠ 0` (it exists by Prop. 1.4)" is false: for `F = id` there is none

For `F = id`, which preserves the filtration and satisfies N1–N3, `α_{j'j0} = δ(j', j)` and so `α_δ(j) = 0` for every `δ > (0, 0)`. Alternative (a) of Prop. 4.5 is this case, and (b) takes `min{δ(j)}`, so the definition needs a value when the set is empty.

Write "`δ(j)` is the least such `δ` when one exists (the minimum is attained by Prop. 1.4 and its Corollary), and `∞` otherwise".

## C01 — Three supplier pointers name the wrong section

The contract for HigherLocalClassFieldTheoryFoundations gives §0.3 for "the classification `K ≅ k((t_N))⋯((t_1))`"; §0.3 is local parameters and the rank-`n` valuation, and the classification is §0.4, which 0.1 uses (its double series) and its `*Needs:*` line does not list. The contract for FieldOfNorms lists §1.1, while the Check of 7.1 uses the ring `A_K(L)` of §1.4. The Check of 9.3 cites HigherLocalFieldRamification §0.2 for the P-topology in characteristic `0`; that is §0.3.

## C02 — The sentence of 4.5 on what [Abrashkin 2007, §9.2] says does not match the arXiv version

Line 515 says that §9.2 "states the isomorphism form as following along the same lines". In the arXiv version, §9.2 says that Theorem 5 was proved in the 2003 paper for `N = 2` and that general `N` goes along the same lines. If the published text reads the same, write that the source attributes the case `N = 2` to [Abrashkin 2003], which treats `K = K'`, and that the reduction is supplied here. The pull request's description has the same sentence in its first point.

## C03 — 5.5 uses `v̄^n` and `ū^n` without defining them, and `ū⁰` is already the index parameter of 5.3

Prop. 4.9 and Cor. 4.10 cannot be stated from the README. In the arXiv version `v^n_N = u⁰_N + n`, `v^n_r = m_r(v^n_{r+1} + 1)`, `ū^{n+1} = v̄^n + (1, …, 1)`, the tower is `K_{v̄⁰} ⊂ K_{ū¹} ⊂ K_{v̄¹} ⊂ ⋯`, and the `p`-th power maps `𝒪_{ū^{n+1}}` onto `𝒪_{v̄^n}`; 5.5 has `𝒪_{ū⁰} ⊂ 𝒪_{v̄¹} ⊂ 𝒪_{ū¹}` and `𝒪_{ū^n} → 𝒪_{v̄^n}`. Give the definitions in the indexing the README uses.

## C04 — In the uniqueness step of 9.3, `f_R = X_ℱ(f)` uses a functor that 7.1 defines only on morphisms trivial on `ℱ`

Here `f` is an automorphism of `ℱ` itself. What is used is that `f_R` carries the fields of `X(ℱ)` to fields of `X(f(ℱ)) = X(ℱ)` (the construction of `X` in 7.2). Say that.

## N01 — `\widetilde{LF}_R(N)` is a TeX command inside code spans (heading 6.3, 6.3–6.5, 7.1, 9.1–9.3, the scope); `L̃F_R(N)` or a named category would read in plain text.

## N02 — The module docstring of `Suggested.lean` lists the objects that are missing at the pins but not the headline theorems they block (the automorphism theorem of 4.4 and 4.5, Theorems 2–4, Theorem 6); naming them would say what the file's one statement, a lemma of 0.3 kept as a check on the index sets, stands beside.

## N03 — The README calls the Lean declarations `A2`, `B2`, `s`, `f2`; the names `indexA2`, `indexB2`, `sExp`, `reindexB2`, `bijOn_reindexB2` appear nowhere in it, so 0.3 cannot be matched to its formal statement by search.

## Questions for the author

- 4.1 cites "Remark (1) of §9.2" of the published [Abrashkin 2007] for the form of (b) with `M = 1`. Does the published Remark say `M = 1`? Only the arXiv version could be read (R02).
- 8.2 states Theorem 4 as a P-homeomorphism. In the arXiv version Theorem 4 asserts P-continuity only. Does the published theorem assert the inverse, or only mention it as an omitted verification? The published text is behind a paywall.
- 9.2: is `R(K̄) = R_0(2)` for every `K ∈ LF_R(2)`, or only for `K ∈ cl(𝒦)` (Prop. 6.7)? If only the latter, the `μ` of 4.5 is not a morphism of the category of 6.3 for general `K`, whose morphisms are automorphisms of `R_0(N)`, and the first sentence of 9.2 should be restricted to `cl(𝒦)`. I could not decide whether a closed two-dimensional subfield with a smaller completed algebraic closure exists.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 Liftings | `M = 1`; cross-read with [Abrashkin 2004, §1.4] | `O_1(E) = E`; source has `O_M(E) = W_M(σ^{M−1}E)[t, τ]`, flat, `Γ`- and `σ`-stable | agrees; [Abrashkin 2003, §1.1] not read | C01 (Needs) |
| 0.2 Checks | `(p,p)`, `(0,−1)`, `τ₀` | `gcd(p,p,p)=p`; `x^p − x = τ₀` for `x = −Στ₀^{p^n}` | true | none |
| 0.3 `f2` bijection (`bijOn_reindexB2`) | `(1/p,1)`, `(0,b)`, `(i,j)` with `p∣j`, `p∤i`; `p = 2` | `(1/p,1) ↦ (1,p)`; inverse `s = v_p(j)`, `(i/p^s, j/p^s)`; `gcd` condition forces `v_p(a) = −s` | true, any prime; [Abrashkin 2004, §4.1] states it | none |
| 1.1 `ψ_M` | class two, `τ ↦ D_1` | `σψ(τ) − ψ(τ) = [e, ψ(τ)] = Σ x_i[D_i, D_1] ≠ 0` | fails as written | R01 |
| 1.2 Theorem, Check mod `C₂` | `γ₂ = bp^m`; `γ₂ = 0` | linear term `bp^mD_{(a,b),m}`, none for `B1`; [Abrashkin 2004, Thm. 5.1] for all `j ∈ J` | agrees | none |
| 1.3 `Δ_{jn}` | substitute `D = Δ + b⁻¹(sum)` in 1.2 | terms with `n₁ ≥ m` absorbed; `v_p(p^{n₁}b₁ + p^{n₂}b₂) = m > n₁` forces `n₁ = n₂` | 1.3 follows from 1.2 | none |
| 1.4 triv/adm | compared with LocalAnabelianGeometryPartII §7.4 | same chain `adm ⊃ 𝓛(γ⁰) ⊃ triv ⊃ p·adm` | consistent; source not read | none |
| 2.1 Check | `t₀ ↦ t₀ + t₀^{1+1/p}`; `τ₀ ↦ τ₀ + t₀` | `b₁ = 1 + 1/p > 1`, not in `ℤ`; `γ'₀ = 1`, `ρ = 0` | true | none |
| 2.5 centralizer | exact sequence | kernel `Γ_{K_c}` by purely inseparable invariance | consistent; source not read | none |
| 3.1 N1, Prop. 4.1 | `F = id` | `α_{j'j0} = δ(j',j)`, `α(j) = 1`, multiplicative | holds | none |
| 3.3 `δ(j)` | `F = id` | set of `δ` empty | "it exists" false | R06 |
| 3.4, 3.5 | `F = id` | `B(F) = ∅`; Prop. 4.9 gives `ϕ' = ϕ`, as Prop. 2.2 | consistent; source not read | none |
| Layer 3 hypothesis / 4.1 (b) | topology on `Γ^ab(p)` | inverse limit over `M` against period `p` only | not supplied | R02 |
| 4.4 automorphism theorem | gluing domain | `⋃R_c(E)` is the separable closure of `R_c(K)`, dense in `R_c(K)^alg` | route consistent | none |
| 4.5 isomorphism form | steps 4–6 | `μ'xμ'⁻¹ = ι(τ)⁻¹ι(τxτ⁻¹)ι(τ) = ι(x)`; `τ(E_c) = E_c` | route holds given 4.1, 4.4 | C02 |
| 5.2 `B^a(N)` and Check | tower `E_n`, `r = 1`, `r ≥ 2` | `[E_{n+1}:E_n] = p^N`; jumps `p^n − 1` and `p^n`; `p^n − 1 ≥ p^n/2`, `< p^n` | matches source §4.2; Check true | none |
| 5.5 Prop. 4.9 | index conventions | arXiv: `𝒪_{ū^{n+1}} → 𝒪_{v̄^n}`; README: `𝒪_{ū^n} → 𝒪_{v̄^n}` | undefined vectors | C03 |
| 6.1 `R_0(N)` | `N = 1` | `R_0(1) = ℂ_p^♭`; `R_0(0) = 𝔽̄_p`; Prop. 5.1 (a), (b) as source §5.1 | agrees | none |
| 6.2 `X(𝒦)` | source §5.2 | `T_r ↦ τ^{(r)}`, parameters `τ^{(1)}, …, τ^{(N)}`, residue field `k` | agrees | none |
| 7.1 Theorem 2 | (a)–(c) against source §7.1 | same three clauses; `φ_𝒦 = φ_{𝒦̂/K_0}` | agrees | none |
| 7.2 Prop. 7.4 | `x ↦ x⁻¹` on a transcendence basis | does not preserve `𝒪`; `f_R` undefined | (a) false as stated; (b) one direction | R04, R05 |
| 8.2 Lemma 8.1 formula | sign | `exp(−pγ(σ⁻¹f) − ⋯ − p^Mγ(σ^{−M}f))` both sides | agrees with source §8.4.6 | none |
| 9.1 functoriality | source §§9.2–9.3 | both bullets as the first paragraphs | agrees; topology clause | R03 |
| 9.3 Theorem 6 | (b); uniqueness route | `Γ̃` against `Γ^ab`; `f` preserves `F_n = C(2)_p^{Γ_{F_n}}` | statement as source; clause undefined | R03, C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | topology, convergent sums |
| 0.1 | HigherLocalClassFieldTheoryFoundations §0.3 | yes | parameters yes | classification is §0.4 (C01) |
| 0.2 | HigherLocalFieldRamification §0.2 | yes | yes | |
| 0.2 | FunctionFieldArithmetic §3.1 | yes | yes | |
| 1.1 | LocalAnabelianGeometryPartII §§0.3, 1.1, 7.2 | yes | yes | convention of §7.2 differs (R01) |
| 1.1, 1.2 | HigherLocalFieldRamification §§2.3–2.4 | yes | yes | |
| 1.2 | LocalAnabelianGeometryPartII §7.3 | yes | yes | |
| 2.1 | HigherLocalFieldRamification §§2.1–2.2 | yes | yes | |
| 2.1 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | |
| 2.5 | LocalAnabelianGeometryPartII §§1.3, 7.1 | yes | yes | |
| 3.1 | HigherLocalFieldRamification §2.4 | yes | yes | first residue field |
| 4.1 | HigherLocalFieldRamification §§0.4, 2.2, 2.4 | yes | yes | |
| 4.2 | HigherLocalFieldRamification §§1.1, 2.2, 2.4 | yes | yes | property (c) |
| 4.3, 4.4 | HigherLocalFieldRamification §2.4 | yes | yes | |
| 4.3, 4.4, 4.5 | LocalAnabelianGeometryPartII §6.5 | yes | yes | both characteristics |
| 4.5 | HigherLocalFieldRamification §§0.4, 2.4 | yes | yes | |
| 4.5 | HigherLocalClassFieldTheoryFesenko §1.1 | yes | yes | finite extensions |
| 5.1 | HigherLocalFieldRamification §§2.1–2.2 | yes | yes | |
| 5.2 | HigherLocalFieldRamification §2.3 | yes | yes | |
| 5.3 | HigherLocalFieldRamification §§1.1, 1.3, 1.4 | yes | yes | Prop. 2.2 in §1.4 |
| 5.5 | HigherLocalFieldRamification §1.4 | yes | yes | Condition C |
| 6.1, 6.3 | HigherLocalFieldRamification §2.1 | yes | yes | |
| 6.1 | PerfectoidSpaces §P1.15 | yes | yes | |
| 6.5 | HigherLocalFieldRamification §§2.3–2.5 | yes | yes | |
| 7.2 | PerfectoidSpaces §§P1.16–P1.19 | yes | yes | |
| 8.1 | HigherLocalFieldRamification §§0.1, 0.3 | yes | yes | `Γ̃` |
| 8.2 | HigherLocalFieldRamification §§0.2–0.3 | yes | yes | |
| 8.2 | PerfectoidSpaces §P1.18 | yes | yes | |
| 9.1 | HigherLocalFieldRamification §§0.2–0.4, 2.4 | yes | §0.3 gives `Γ̃` only | R03 |
| 9.3 | HigherLocalFieldRamification §§1.3, 2.1, 2.4 | yes | yes | |
| 9.3 | LocalAnabelianGeometryPartII §6.5 | yes | yes | |

- Source locators checked against the text: 7 sampled targets and Theorems 2–6 against the arXiv version of [Abrashkin 2007]; 1.2, 1.3 and 0.3 against [Abrashkin 2004] (Numdam); 8 sampled targets citing [Abrashkin 2003] not checked against it.
- Library declarations opened at the pin: `TruncatedWittVector` (Mathlib/RingTheory/WittVector/Truncated.lean), `WittVector.frobenius` (…/Frobenius.lean), `IsPurelyInseparable` (Mathlib/FieldTheory/PurelyInseparable/Basic.lean), `Valued` (Mathlib/Topology/Algebra/Valued/ValuationTopology.lean), `PowerSeries.exp` (Mathlib/RingTheory/PowerSeries/Exp.lean); no higher local field in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 31 rows above, all sections found, at this head for HigherLocalFieldRamification and LocalAnabelianGeometryPartII and on main for the others.
- Automatic checks: dependency check `depcheck: 179 roadmaps, 1067 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no supplier gap; no change outside the pull request's own folders.
- Elaboration: `Suggested.lean` elaborates with the one `sorry` warning; `#check @bijOn_reindexB2` gives `∀ (p : ℕ) [Fact (Nat.Prime p)], Set.BijOn (reindexB2 p) (indexB2 p) (indexA2 p)`, as README 0.3; the one-tactic probe (`simp` with the definitions, `rfl`, `exact?`) does not close it.
- Downstream use: automorphism theorem (4.4), 5 clauses: two-dimensional field with F-structure → HigherLocalFieldRamification §2.1; filtration → its §2.3; P-topology mod `p` → its §0.2 and 0.2 here; `Iso_P`, `R_c(K)` → 2.1; `Co` bijective → 4.1, 4.4 (hypothesis chain: R02).
- Downstream use: Theorem 6 (9.3), 6 clauses: `LF_0(2)` → HigherLocalFieldRamification §2.1; filtration → §2.3; P-continuity on `Γ^ab_E(p)/p^M` → no provider (R03); `f` on `C(2)_p` → 7.2 (R04); continuity of `f` → no provider (R05); uniqueness → 4.1, 7.1, 7.2.
- Downstream use: Theorem 2 (7.1), 4 clauses: `B^{fa}(N)` → 5.3; `cl(𝒦)` → 6.4; `ψ_𝒦` → 6.5; filtration with `φ_𝒦` → 5.2, 6.5. Not statable in Lean: no higher local field at the pins.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometryPartII, FieldOfNorms, HigherLocalClassFieldTheoryKato; nothing shared. LocalAnabelianGeometryPartII's scope hands higher-dimensional fields to this roadmap and to HigherLocalFieldRamification; FieldOfNorms owns dimension one, which this roadmap cites in a Check.

Source independence: 20 passages compared with 2 sources, none shared; largest share Abrashkin 2003, 37 of 84 locators, text and contents not read; contents compared with Abrashkin 2007: Layers 5–9 run in the order of its §§4–9, which the `*Needs:*` lines 5.1 → 5.5 → 6.2 → 6.4 → 6.5 → 7.1 → 7.3 → 8.2 → 9.3 force; Layer 6 merges §§5–6 and Layer 8 leaves §§8.1–8.2 to the supplier.

Research link: Layers 0–4 are the theorem of Abrashkin (2003) with its input from Abrashkin (2004); Layers 5–9 are the field-of-norms functor and Theorems 2–6 of Abrashkin (2007), continuing Abrashkin (2000) and Mochizuki in dimension one; README Summary and the two papers read.

Scope: mainstream mathematics — headline targets are in V. Abrashkin, J. Algebraic Geom. 16 (2007), 671–730 (Crossref record), J. Théor. Nombres Bordeaux 16 (2004), 293–333 (Numdam copy), and Proc. Steklov Inst. Math. 241 (2003), 2–34 (as cited in the 2004 abstract); none by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Abrashkin 2003] (Trudy MIAN 241): not on arXiv; the Math-Net.Ru page timed out twice. The locators of 0.1–0.4, 1.3, 1.4, Layer 2, Layer 3 and 4.1–4.4 into it were not checked.
- The published numbering and pages of [Abrashkin 2007]: only the arXiv version was readable, and its numbering differs (Props. 4.1–4.10, Lemma 7.4, Lemma 8.1 is the surjectivity of `pr`, no Prop. 8.2). The README's numbers Props. 4.5–4.11, 5.2–5.7, 6.1–6.7, 7.4, Lemma 8.1, Prop. 8.2, Cor. 8.3 and its page numbers were not checked.
- The inverse continuity in Theorem 4 (8.2) and its route: the arXiv version states continuity only.

Automatic checks set aside as false positives: the scan for TeX syntax outside code spans flagged fifteen places on lines of 0.3, 2.4 and 9.3 that are inside code spans continuing over a line break.

## Source issues

- **Error** in ab2007 at §7.3, the lemma on `f ↦ f_R` (Lemma 7.4 of the arXiv version): the source says every field automorphism of `C(N)_p` induces one of `R_0(N)`, and identifies the two groups; it should be restricted to automorphisms preserving the valuation rings; affects a stated result.
- **Misprint** in ab2007 at the reference [Ab4] (arXiv version): the source says Int. J. Math. 11 (2000), no. 1, 3–43; it should be 133–175; affects nothing.

## For the human reviewers

- 4.5 (the isomorphism form for `N = 2`, with uniqueness) is proved by a seven-step reduction that is the pull request author's own; the statement is [Abrashkin 2007, Thm. 5], the proof is in no source. The steps were checked here and hold given 4.1 and 4.4.
- Not tested: the source with the largest share of locators, [Abrashkin 2003], could not be read, so wording and arrangement of Layers 0–4 were not compared with it. Sections 5.1–5.5 and 7.1–7.3 track the subsections of [Abrashkin 2007, §§4, 7] one for one, in an order the dependencies force.
