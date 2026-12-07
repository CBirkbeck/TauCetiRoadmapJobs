# Review of JetSchemesAndArcSpaces (pull request #3792 at 9d3f8a6)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (6.3 now assumes `X` reduced; the jet formula of 7.6 has its missing terms and I recomputed it from 7.5; the infimum of 7.5 is attained only for a finite minimal log discrepancy), and so are its eight small corrections. There is one small correction (the reduction from an arbitrary base field to the sources' `ℂ` needs a descent step for very large fields) and two format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The passage from `ℂ` to an arbitrary `k` is justified only by going up to a larger field, which does not reach `ℂ` when `k` is larger than the continuum

The base-field paragraph of 7.4 (lines 971–974) says that the statements of the sources over `ℂ` "hold over every `k`, both sides of each being unchanged on passing to an uncountable algebraically closed extension of `k`". For the sources that assume only an uncountable field (Ein–Mustaţă 2009, §7; Ein–Ishii, §2) this is complete. For those that work over `ℂ` (Mustaţă 2002; Ein–Mustaţă–Yasuda; Ein–Mustaţă 2004; de Fernex–Docampo; Ishii 2013, as I confirmed in each) an extension of `k` is `ℂ` up to isomorphism only when `k` has at most continuum cardinality; for a larger `k` one must go down first. The invariance the paragraph proves already covers that direction: `X`, `𝔞` and `W` are defined over a countable algebraically closed subfield `k₀ ⊆ k`, which embeds in `ℂ`, and the invariance applies to `k₀ ⊆ k` and to `k₀ ⊆ ℂ`. Adding that sentence (and the same clause to the opening line of Layer 7, line 808) makes the reduction complete.

## N01 — 2.4 and 6.1 still carry no source locator, and 7.6 cites Ein–Lazarsfeld–Mustaţă 2004 for the codimension `a(F; A, 0) + 1` of a maximal divisorial set without a number (line 1064). The statement is their Theorem 2.1 with `ν` a basis vector (codimension `∑ νᵢ(kᵢ + 1)`), with Example 2.5 for the valuation; the term "maximal divisorial set" is de Fernex–Ein–Ishii's, not theirs.

## N02 — Lines 624 and 649 of the README (5.1, 5.2) run far past the width of the rest of the file after the last edit; rewrapping them would keep later diffs readable.

<details>
<summary>What was checked</summary>

Earlier findings, at this head:

- R01 (6.3 false for nonreduced `X`): repaired. "Let `X` be a reduced local complete intersection of pure dimension `n` over a perfect field `k` … so that its smooth locus is dense"; the Check with `ℚ[x]/(x²)` is added. I rechecked the four bullets under the new hypothesis, including the fibre bound of the last one at non-closed singular points.
- R02 (jet formula of 7.6): repaired. "the smaller of the two infima `inf_{l ≥ 0} ((l+1)n − dim π_{l,0}^{-1}(W))` … and `inf_{m,l ≥ 0} (…)`". Recomputed from 7.5 for the pair `(A, 𝔞̃^c I_X^e)`: contact orders `(0, l+1)` give the first infimum, `(m+1, l+1)` the second, order `0` along `I_X` is dominated since `W ⊆ X`, and for `W ⊆ Z` the term `(1, l+1)` is the term `(0, l+1)` minus `c`.
- R03 (infimum attained): repaired. "when `mld(W; Y, 𝔞^c)` is finite the infimum is attained".
- C01 (scope and inversion of adjunction): repaired; the scope now excludes Ein–Mustaţă 2004, Theorem 1.1, which I read (it requires `W ⊂ D`).
- C02 (exactness in 5.2): repaired. "exact on `T`-points for every affine `T` over `S`", with 2.3 in the *Needs:* line; this is what ElementarySubgroupsOfChevalleyGroups, Layer 4, uses.
- C03 (Gorenstein gloss): repaired. C04 (the divisor in Grauert–Riemenschneider): repaired, "the pullback `g^*(mA)` … which is nef and big".
- C05 (base field): repaired, up to C01 above. C06 (Nash blowup owner): repaired, NashBlowups §§2.1–2.2 in the *Needs:* line and the contracts. C07 (Vojta, Remark 1.5): repaired. C08 (description): repaired.
- N01 (locators): partly; 5.1 and 5.2 now have them, 2.4 and 6.1 do not (N01 above).

Automatic checks: all passed at this head (text checks, dependency check, targeted build). `Suggested.lean` elaborates with ten `sorry` warnings and nothing else.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 truncated polynomial rings | `m = 0`; `T[u]/(u³) → T[u]/(u²)`, `→ T` | `T`; kernel `T·u²`, square `0`; kernel `(u)`, `u·u = u² ≠ 0` | holds | none |
| 1.5 arc algebra | `R[x]`; `ℚ[x]/(x²)` | polynomial ring on `x⁽ᵏ⁾`; `γ(x)² = 0 ⇒ γ(x) = 0` over reduced `T`, `x⁽⁰⁾ ≠ 0` | holds; Vojta Def 1.3, Cor 1.8, (1.5.1) read | none |
| 2.1 `J_1 = Sym Ω` | `R[x]/(f)`; cusp at origin | `V(f, ∑ ∂ᵢf xᵢ⁽¹⁾)`; fibre `𝔸²`; Vojta (1.4) is `⨁ SᵈΩ` | holds | none |
| 2.3 fibres of truncation | cusp, zero 1-jet; node, jet `(u, u)` | lifts `k²`, `f⁽²⁾ ≡ 0`; `(u+au²)(u+bu²) ≡ u² ≠ 0` mod `u³`: empty | holds; Mustaţă Lemma 1.2 read | none |
| 2.4 `Δ_j` | `∑ a_k (u+ε)^k`; `𝔽_p` | coefficient of `u^l ε^j` is `C(l+j, j) a_{l+j}`; `Δ₁ᵖ = p!Δ_p = 0`, `Δ_p x⁽⁰⁾ = x⁽ᵖ⁾` | holds | N01 |
| 3.1 affine space (Lean) | `σ` arbitrary, `k ≤ m` | `xᵢ⁽ᵏ⁾ ↦ X (i, k)`; Vojta Prop 5.1: polynomial algebra on `d_j xᵢ` | holds | none |
| 3.2 formal smoothness | `𝔽_p[x]/(x^p)`, `m = 1`; kernel of fibre-product map | `𝔽_p[x0,x1]/(x0^p) ≠ A`; kernel `I·u^{m+1}`, square zero | holds; Vojta Lemma 3.3 read | none |
| 3.3 local triviality (Lean) | conic, `y ≠ 0`; `c` relations in `n` variables | `y1 = −x0x1/y0`; order-`(m+1)` equations linear with unit minor: `n − c = d` free | holds; Vojta 5.10, 5.11 read | none |
| 4.1 jet scheme | `ℙ¹`, `m = 1`; `𝔸^N` | two `𝔸²` glued: `𝒪(2)`; `𝔸^{N(m+1)}`; Vojta Thms 4.3, 4.5, Prop 4.6 read | holds | none |
| 5.2 kernels, exactness | `𝔾_m/𝔽₂`, `m = 2`; smooth `G`, affine `T` | `(1+u)² = 1+u²`: `ℤ/4`; `(u^{m+1})² = 0` in `T[u]/(u^{m+2})`, EGA IV 17.1.1 lifting | holds | none |
| 6.1 independent jets (Lean) | `r = 0`; `f = x²` at origin | empty list regular; `x0·2x0x1 ∈ (x0²)`, `x0 ∉ (x0²)`: not regular, `df = 0` | holds | N01 |
| 6.2 criterion (Lean iff) | node, `m = 1`; cusp, `m = 5`; `(xz, yz, z−1)` | three components of dim `2 = 2·1`; fibre dim `7 > 6`; point, regular where `z0` unit | holds | none |
| 6.3 dimension criteria | `ℚ[x]/(x²)`; `𝔽_p(t)[x]/(x^p − t)`; `A_1`; cubic cone | both excluded by hypotheses; fibre `3 < 4`; fibre `6 = 3·2` | holds with "reduced" | none |
| 7.1 cylinders | cusp, `ord s = 1` | `e = 3`, `m`-jets of `(s², s³)` depend on `s₁..s_{m−1}`: dim `m − 1`, codim `2` | holds; EM09 Prop 4.1 (`m ≥ e`), ELM §1, DL Lemma 4.1 read | none |
| 7.2 SNC contact loci | `ν = (1, 2)`; `{y = 0}`, `{y = x² − 1}` | codim `3`; two disjoint cylinders of codim `2` over `(±1, 0)` | holds; ELM §2 and Introduction read | none |
| 7.3 fibre lemma | nodal cubic normalization | `dx = 2t dt ≠ 0` at `t = ±1`: `e = 0`, fibre two points, `e′ ≥ m + 1` | holds; EM09 Thm 6.2 (`m ≥ max{2e, e+e′}`) | none |
| 7.4 discrepancies | cusp normalization; cone of degree `d` | `Fitt_0 = (t)`: `k̂ = 1`; `ord(2y, 3x²) = 3`; `a_MJ = −1`; `a = 2 − d` | holds; dFD Def 3.1, 4.1, 4.3, Rem 3.2, 4.2, 4.4, Props 3.3, 3.4 read | none |
| 7.4 base field | `|k| ≤ 2^ℵ0`; `|k| > 2^ℵ0` | extension of continuum size is `≅ ℂ`; no extension of `k` is `ℂ`, descent to countable `k₀` needed | statement true, argument incomplete | C01 |
| 7.5 mld and lct | `𝔸²`, `(x)`, `c = 2`; exact versus `≥` contact | `1 − m → −∞`; `inf_m (codim Cont^{≥m} − cm) = inf_w (codim Cont^w − cw)` | holds; EM09 Thm 7.4, Mustaţă 2002 Thm 0.1, Cor 0.2 read | none |
| 7.6 jet formula | `X = {y=0} ⊂ 𝔸²`, `𝔞̃ = (x−1)`, `W = 0`; cusp `m = 5` | first infimum `(l+1) − l = 1`, second `+∞`, left `1`; `6 − 7 = −1` | holds | none |
| 7.6 inversion of adjunction | `dim X = 1`, `e ≥ 1`; `e = 0` | dFD Rem 4.12: right side `−∞` when left negative, equal under the `−∞` convention; trivial | holds; dFD Thm 4.10, Claim 4.11, EI Prop 2.9, 2.13 read | none |
| 7.6 divisorial sets | `ν` a basis vector | ELM Thm 2.1: codim `∑ νᵢ(kᵢ+1) = k_F + 1` | holds; locator missing | N01 |
| 7.7 Mustaţă's theorem | `A_1`; cubic cone; nodal cubic | fibre `3 < 4`; `6 = 6`, `a = −1`; fibre `2 = 2·1` | holds; Mustaţă Thm 0.1, 3.3, Rem 2.2 read | none |
| Headline (1) | `𝔸^N`; conic | `𝔸^{N(m+1)}`; `d = 1`, trivialized by `x⁽ᵐ⁺¹⁾` | holds | none |
| Headline (2) | `x²`; `y² − x³`; `x^p` over `𝔽_p` | remainder `x1²`; `y1² − 3x0x1²`; `f⁽ᵖ⁾ = x1^p`, Jacobian term `0` | holds | none |
| Headline (3) | every `G`, square-zero `(u^{m+1})` | lifts of the unit jet: torsor under `Hom(e^*Ω_G ⊗ 𝒪_T, 𝒪_T)`, nonempty | holds | none |
| Headline (4) | `f = x − 1` at the zero jet | `f⁽⁰⁾` a unit: excluded by "lies on `J_m(V(f))`" | holds | none |
| Headlines (5), (6) | as 7.5–7.7 | as above; integrality: `inf_m` of positive integers is `≥ 1` | hold | none |
| Lean, one-tactic probe | `first | infer_instance | rfl | simp` on all ten theorems | none closes (ten errors on the probe copy) | no padding | none |

- Source locators checked against the text this round: 59, in 11 sources (Vojta Def 1.3, Rem 1.5, (1.4), (1.5.1), Cor 1.8, Lemma 3.3, Thms 4.3, 4.5, Props 4.6, 5.1, 5.10, Cor 5.11; Mustaţă 2001 Lemma 1.2, Props 1.4–1.7, Rem 2.2, Thms 0.1, 3.3; Mustaţă 2002 Thm 0.1, Cor 0.2; EM09 Rem 2.8 (ii), Cor 2.11, Prop 4.1, Lemma 6.1, Thms 6.2, 7.4; EMY Def 1.1, Prop 1.3, §2; dFD Def 3.1, Rem 3.2, Props 3.3, 3.4, Cor 3.5, Defs 4.1, 4.3, Rems 4.2, 4.4, Prop 4.9, Thm 4.10, Claim 4.11, Rem 4.12; Ishii 2013 Def 3.1, 3.3, Rem 3.2, Props 2.13, 3.5, 3.7, 3.10, Cor 3.6; Ein–Ishii Defs 2.1, 2.3, 2.6, 2.7, Rems 2.4, 2.5, Props 2.9, 2.13, 3.1; EM04 Thms 1.1, 1.3, Cor 3.2; ELM §1, Introduction, Thm 2.1, Example 2.5; DL Lemmas 3.4, 4.1; EGA IV 17.1.1, 17.3.1), and the base-field convention of each Layer 7 source.
- Library declarations: `Suggested.lean` is unchanged since the head the previous review read, where 21 Tau Ceti and 22 Mathlib names were opened at the pins; it elaborates against the same pins with ten `sorry` warnings and no error. The elaborated types of its 20 declarations were compared with the README statements; `jetList` drops `[Fintype σ]`, which its type does not need; nothing else differs.
- Cross-roadmap citations resolved: 26, all found on main or at the open heads (new this round: NashBlowups §§2.1–2.2, whose setting, a reduced scheme locally of finite type over a field with `ν` proper, a modification and `ν^*Ω → L` locally free of rank `d`, covers varieties over `k`; MultiplierIdealsOfPairsAndPointSeparation §9.10a with its divisors over `X` "with no model among its arguments" and its item (b)).
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Headline theorems: (1) and (3) for non-affine schemes and (5), (6) are named in the module docstring as not statable (no jet scheme of a non-affine scheme, no discrepancies at the pins), which still holds at the pins; the affine forms of (1), (2), (4) are stated.
- Downstream use: Mustaţă's theorem (7.7), 8 clauses: algebraically closed field of characteristic zero → Mathlib; lci variety → 6.3 with Convention 8 (integral, hence reduced); `J_m(X)` → 4.1; irreducible → Mathlib `IrreducibleSpace`; normal → 6.3 fourth bullet; canonical → 7.4 on MultiplierIdealsOfPairsAndPointSeparation §9.10a; rational → 7.4 with SchemeAndStackFoundations §2.6; resolution → ResolutionOfSingularitiesCharacteristicZero §5.2. Not statable in Lean (docstring).
- Downstream use: smoothness of jets of a smooth morphism (4.3), 4 clauses: `f : X ⟶ S`, `SmoothOfRelativeDimension d f` → Mathlib; `J_m(X/S)` and its structure map → 4.1 (not statable, docstring); affine form → `jetAlgebra.isStandardSmoothOfRelativeDimension`, which elaborates.
- Downstream use: surjectivity of `G(R[u]/(u^{N+1})) → G(R[u]/(u^N))` for smooth `G` (ElementarySubgroupsOfChevalleyGroups, Layer 4), 3 clauses: `J_m G` and its points → 5.1; kernel → 5.2; surjectivity on `T`-points for affine `T` → 5.2 by 2.3 and EGA IV 17.1.1.

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (main), FunctorOfPoints (main), NashBlowups (main), and the open CohomologyOfGroupSchemesAndCurrentAlgebras and ElementarySubgroupsOfChevalleyGroups; discrepancies of divisorial pairs, klt and lc: MultiplierIdealsOfPairsAndPointSeparation §9.10a (cited); Weil restriction of functors and the tangent-bundle functor: FunctorOfPoints (cited); the Nash blowup: NashBlowups (cited); jet group schemes: this roadmap, consumed by ElementarySubgroupsOfChevalleyGroups; inversion of adjunction for klt and lc pairs along a divisor: the open revision of AlgebraicModuliForArithmeticGeometryPartII §6.4, a different statement from 7.6 and excluded by this roadmap's scope. Jet schemes, arc spaces, Hasse–Schmidt derivations, minimal log discrepancies and Mather discrepancies were searched by object across main and the open heads and found in no other roadmap. The open revisions of SchemeAndStackFoundations and LogCalabiYauPairs were searched by object, not read in full.

Source independence: 17 passages compared with 10 sources (1.1, 2.3, 4.3, 5.1, 6.3, 7.1, 7.2, 7.3, the Mather and Mather–Jacobian definitions of 7.4, 7.5 mld, 7.5 lct, 7.6 Mather invariants, 7.6 inversion of adjunction, 7.6 jet formula, the scope's inversion of adjunction, and two Lean docstrings, against Vojta, Mustaţă 2001, Mustaţă 2002, Ein–Mustaţă 2009, de Fernex–Docampo, Ishii 2013, Ein–Ishii, Ein–Mustaţă 2004, Ein–Lazarsfeld–Mustaţă, Denef–Loeser), none shared beyond formulas and lists of hypotheses; largest share Vojta2007, 30 of 103 locators; contents compared with Vojta2007 (§§1–5): Layer 1 draws on its §§1, 3, 4 and 5 and Layers 2, 5, 6, 7 have no counterpart: independent.

Research link: Layer 7 states Mustaţă's theorem (Mustaţă 2001), the contact-locus formulas of Mustaţă 2002 and Ein–Mustaţă–Yasuda 2003, and inversion of adjunction for Mather–Jacobian discrepancies (de Fernex–Docampo 2014; Ishii 2013; Ein–Ishii 2015), on the jet schemes of Vojta 2007; this rests on the README's References and the texts read.

## Not verifiable

- Kollár–Mori 1998, Corollary 5.24: no legal open copy; read only as cited in Mustaţă 2001, Remark 2.2.
- Elkik 1978 and Grauert–Riemenschneider 1970: recorded as uncertified; 7.4's statements were checked against Mustaţă 2001, Remark 2.2, and by the route given.
- 2.4 and 6.1 cite no source: checked by computation only.
- Ownership against the open pull requests was checked by object search over their heads; of the open roadmaps only the five named in the overlap line were read in their scope sections.

## Source issues

- **Error** in EinIshii2015 at Proposition 2.13, p. 8–9 (arXiv v1): the source says the mixed jet formula is an infimum over `m, n ≥ 0` of terms on `L_m(Z)`, obtained by shifting both indices by one; it should keep the terms with no contact condition along `Z`, lost in the shift, needed unless `W ⊆ Z`; affects a stated result.
- **Misprint** in EinIshii2015 at Proposition 2.13, formula (2), p. 8 (arXiv v1): the source says the projection is from `L_m(X)` to `L_0(X)`; it should be from `L_n(X)`; affects nothing.
- **Misprint** in EinMustata2009 at Theorem 7.4, p. 29 (arXiv v2): the source says "where the minimum is over" for a quantity it has just written as an infimum and calls a minimum only when finite; it should be "where the infimum is over"; affects nothing.

## For the human reviewers

- none
