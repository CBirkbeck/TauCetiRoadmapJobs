<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34373#issuecomment-7713671710 -->
Red team round 2 pass a (claude) of c7040da

Verdict: needs_changes

**Source independence:** 7 passages compared with 5 sources this round (the definition of `S♮_φ` and the departure sentence of §4.1, the definition and the last Check of §1.3, the statement of §3.2, the parity rule of §7.2, the Asai factorization of the addition), none shared beyond formulas; largest share kaletha-rigid, about 33 of about 120 locators; contents compared with kaletha-rigid: independent (only §§1.6, 1.7, 1.8 run beside its §3.1, §§3.2–3.3, §§3.4–4, in the order the *Needs* lines of §1.7 and §1.8 force; the other layers have no counterpart there).

**Research link:** Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016, 2018) states the refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture; Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015). Rests on the README's sources as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The localization of §7.3 puts together a finite-place dictionary and an archimedean one that are not the components of one reciprocity map, so the family `(ψ_v)` is not the localization of the global parameter

   A consumer who states a local–global compatibility for a unitary group with this `ψ_v` (the member
   `π_v` lies in the packet of `ψ_v` at every place) gets, at the infinite places, the contragredient
   of the parameter that is coherent with the finite places.

   How I know. §7.3 takes `rec` at finite places and `recGL` at infinite places. `rec` sends a
   uniformizer to an arithmetic Frobenius (SmoothRepresentationsOfLocalGroups SR.5.2, "reciprocity
   sends a uniformizer to arithmetic Frobenius"), so a character `|·|_v^s` goes to `‖·‖^{−s}`, as the
   Conventions say (`‖Art(x)‖ = |x|_F⁻¹`). `recGL` pulls a character of `ℝˣ` back along
   `N : W_ℝ → ℝˣ` (AutomorphicFormsOnReductiveGroups §2.5, second Check: `|x|^s sgn(x)^ε` evaluates
   at z as `|z|^{2s}`), so `|·|_v^s` goes to `‖·‖^{+s}`; the Conventions ("the norm isomorphism of
   `W_ℝ^ab` with `ℝˣ`") and the last Check of §0.1 ("at the real place the dictionary goes the other
   way") say the same. The global reciprocity map in the arithmetic normalization is the inverse of
   the one in Tate's normalization at every place, the archimedean ones included; `N` at the real
   place belongs to Tate's normalization, in which a uniformizer goes to a geometric Frobenius.

   Instance 1: `ψ = |·|_𝔸^{it} ∈ Ψ(1)`, `t ≠ 0` real. §7.3 gives `ψ_v = ‖·‖^{−it}` at finite v and
   `‖·‖^{+it}` at real v. A continuous character of `W_F^ab ≅ 𝔸_Fˣ/Fˣ` is determined by its
   components at the finite places (weak approximation), and the one with components `‖·‖^{−it}`
   there has `‖·‖^{−it}` at the real places. Instance 2: E imaginary quadratic over `ℚ`, χ a Hecke
   character of E with `χχ^c = 1` and `χ_∞(z) = (z/z̄)^k`, `k ≠ 0`, and a split prime `p = ww̄` with
   `χ_w(p) = a`. §7.3 gives Frobenius value a at arithmetic Frobenius and `(z/z̄)^k` on `W_ℂ`; the
   character of the global Weil group with arithmetic value a has `(z/z̄)^{−k}` there, and the one
   with `(z/z̄)^k` has value `a⁻¹`. The README's pair is neither. For the self-dual parameters of
   symplectic and orthogonal groups the two choices give equivalent `ψ_v`, which is why no Check of
   Layer 7 sees it; for the conjugate self-dual ones `ψ_w^∨ ≅ ψ_w^c` is in general not `ψ_w`.

   Smallest change. In §7.3 take at an infinite place the parameter `recGL(μ_{i,v}^∨)`, the
   contragredient of `recGL(μ_{i,v})` (§2.5 states that `recGL` commutes with contragredients), and
   say in one sentence that this is the archimedean component of the arithmetic reciprocity map,
   under which `‖·‖` corresponds to `|·|⁻¹` at every place. Tested on the two instances: `‖·‖^{−it}`
   at the real place, and `(z/z̄)^{−k}` with arithmetic value a. The last Check of §0.1 would then
   say that the norm of `W_ℝ` is unchanged and that the global arithmetic map identifies `x ∈ ℝˣ`
   with the class on which N takes the value `x⁻¹`; its present last sentence presents the uniform
   rule as the wrong one. The alternative, `rec(μ_{i,v}^∨)` at the finite places, is equally
   coherent; either would do, and the author chooses. The local Layers 0–6 need no change: each is stated at one place.

One finding (P2), one small correction and one format note. The whole README (30 sections), the
whole `Suggested.lean` (a module docstring and an empty namespace), both supplier additions and
`additions.json` were read line by line. Every finding of round 1 is repaired at this head, and no
repair introduced an error.

## Round 1 findings at this head

| round 1 item | state | witness at this head |
|---|---|---|
| pass b F01 (P2), §1.1 independence of ψ within its class | repaired | the statement now reads "unchanged when ψ is replaced by `ψ ∘ Ad(g)` with `g ∈ G_ad(F^sep)`" and "for an equivalence `f : (G', ψ) → (G'', ψ')` …, `Ψ₀(ψ') = Ψ₀(f) ∘ Ψ₀(ψ)`"; recomputed on `G_m` (`−1 = (−1)·(+1)`) and on `GL₃` with transpose-inverse (`(a, b, c) ↦ (−c, −b, −a)`) |
| pass b N04, a Check for §1.1 | repaired | the third Check of §1.1 carries both witnesses |
| pass a C01, pass b C03, §4.1 against the remark on p. 13 | repaired | third bullet: "This departs from the remark of Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13, which calls the two quotients different when `Z(G)` is not connected"; the remark is at `kaletha-rigid-isocrystals` lines 580–582 and the argument holds (the map `x ↦ x⁻¹·Ad(φ(w))(x)` is continuous into a finite group and trivial at 1) |
| pass a C02, pass b C01, relevance of `(ρ, N)` in §3.2 | repaired | "call `(ρ, N)` `G'`-relevant when every parabolic P of `ᴸG*` with a Levi subgroup `N_P(M°)` … such that `ρ(W_F) ⊂ N_P(M°)` and `N ∈ Lie M°` is `G'`-relevant"; both directions of the new route recomputed (table below); the two new items of the *Needs* line exist |
| pass a C03, the Check of §1.6 for `F = ℂ` | repaired | "`u_{ℂ/ℂ,n} = μ_n/μ_n = 1`, so `u = 1` and `W = Γ = 1`" |
| pass b C02, continuity in the third headline | repaired | docstring of `Suggested.lean`: "a continuous homomorphism of `W_F` into `ᴸG` over `W_F`"; §4.2 likewise, with the discontinuous `|φ|` on `W_ℝ` as a negative control |
| pass b C04, non-decent b in §1.3 | repaired | last Check of §1.3: `b = [[1,1],[0,1]]`, `bⁿ = [[1,n],[0,1]]` not central; `hkw-kottwitz` line 357 has the decent basic b |
| pass a N01, Gross–Reeder page numbers | repaired | References: "the page numbers cited are those of the authors' preprint of 1 March 2010"; Proposition 2.2 stands on the page printed 10 (`gross-reeder` lines 362–366) |
| pass a N02, pass b N01, two adders of ReductiveGroups §9D.10 | settled (not actionable in this package) | the reason stands: `### 9D.9` is the last unit of Layer 9D on main, so the unit keeps the next free id; see N01 |
| pass b N02, "cited by locator alone" | repaired | the phrase is gone from §7.1 and §7.2 and stays in the References entry only |
| pass b N03, "both copies" in §6.1 | repaired | "algebraic on each `SL₂(ℂ)` factor" |

## C01 — In §4.2 "its image in `Ĝ_ad(ℂ)`" can be read as the image of all of `φ(L_F)`, and the equivalence then fails for the Steinberg parameter

The definition of essentially tempered follows the clause on `φ(W_F)`, but "its" can refer to φ.
On that reading the principal parameter of `GL₂` is tempered (the fourth Check) and not
essentially tempered, the image of `SL₂(ℂ)` in `PGL₂(ℂ)` being the whole group, although `a = 1`
makes it tempered. "if the image of `φ(W_F)` in `Ĝ_ad(ℂ)` is relatively compact" removes the
doubt; the headline in the docstring of `Suggested.lean` is stated for homomorphisms of `W_F` and
is unaffected.

## N01 — ReductiveGroups §9D.10 has a second adder

An open revision of ReductiveGroups adds another unit under the id 9D.10. The second to merge
renumbers its addition and its citations.

## Verified sound

Counts: 0 Lean declarations (the file has three imports, a module docstring and an empty
namespace); 30 README targets and 2 supplier additions read in full; 29 Checks blocks recomputed;
10 locators reopened in the texts this round (those of the repaired passages, of the Asai sign
and of Kaletha's Fact 3.4 and Proposition 3.5), the others of round 1 not reopened; 2 pinned Tau
Ceti declarations reopened (`WeilDeligneParameter` with its fields `isOpen_ker` and `conj_N`,
`IsBoundedParameter`), the others of round 1 not reopened; every cross-roadmap citation of every *Needs* line
opened in the supplier on main (table below), those of the two supplier additions included, and
the two `GLₙ` suppliers of §7.3 reread for S01.

**Declarations of `Suggested.lean`.** None; no section, variable or instance context. No
`#check @name` file was elaborated, because there is no name to check, and no Lean was run.

**Headline theorems.** (1) the Weil–Deligne form, §3.2; (2) the cohomology of u, §1.6; (3)
essential temperedness, §4.2. None is statable at the pins (no dual group with Galois action, no
system `u_{E/F,n}`); the docstring names each and what it lacks, and states nothing in their
place. No padding: there is no declaration.

**Dependency check** (output):

```
depcheck: 24 roadmaps, 108 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Additions.** `### 9D.9` is the last unit of Layer 9D of ReductiveGroups on main, before its
Examples, and `#### AL.4.1.2` the last unit of the group AL.4.1 of
AutomorphicLFunctionsAndLocalFactors; neither supplier on main has the new id. Both units were
recomputed (rows below); neither carries a gap or a record line.

**Ownership.** Nothing was added since round 1 except the relevance of a Weil–Deligne pair, which
extends this roadmap's §2.4. Of the 26 open roadmaps whose files are available none treats
L-parameters, inner twists or packets (their subjects are link homology, higher categories,
resolution of singularities and completed roadmaps under revision); the overlap list names no
second owner.

### Targets: instances and computed values

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 norm | `ℚ₃`; `W_ℝ` at 2, j | `‖Art(3)‖ = 3`, `|3| = 1/3`; `|N(2)| = 4`, `|N(j)| = 1` | holds per place; the two dictionaries are not one global map | S01 |
| 0.2 `ι_F` | `q = 3` | `Ad(diag(√3, 1/√3)) e = 3e` | holds | none |
| 0.3 `ᴸG`, finite forms | `K ⊂ K'` | kernel `{(1, γ) : γ ∈ Gal(K'/K)}`, finite | holds | none |
| 0.4 semisimple | `x = x_s x_u` in `ᴸG_{K'}` with semisimple image | `x_u` in the finite kernel, so `x_u = 1` | holds | none |
| 1.1 `Ψ₀` | `G_m` with inversion; `GL₃` | `−1 = (−1)(+1)`; `(a,b,c) ↦ (−c,−b,−a)` | holds | none |
| 1.2 pure | isomorphism `(f, g)` | `σ(f) = ψ₂ Ad(z₂ σ(g) z₁⁻¹) ψ₁⁻¹`, and `z₂ σ(g) z₁⁻¹ = g` | holds | none |
| 1.3 extended pure | `G_m/ℚ₃`, `b = 1, 4`; `b = [[1,1],[0,1]]`; slope ½ | `N(gσ(g)⁻¹) = 1 ≠ 4ⁿ`; `bⁿ` not central; `b² = ϖ` central | holds | none |
| 1.4 `B(F, G)` | `G_m/ℝ`; `GL₂/ℝ` | `|x(j)|² = (−1)^m` forces m even; `J² = −I = ν(−1)`, `J_b(ℝ) = ℍˣ` | holds | none |
| 1.5 | `F = ℂ` | ν central, `Ad(x) = 1`, classes `X_*(Z(G)°)` | holds | none |
| 1.6 u | `H²` of `u_{E/F,n}`; `ℂ/ℝ` | invariants of the augmentation kernel of `ℤ/n[Gal]`: `ℤ/(n, [E:F])`; over `ℝ`, `u_{ℂ/ℝ,n} ≅ μ_n` with trivial action, `μ_n/μ_n² = ℤ/(n, 2)` | holds | none |
| 1.7 rigid | split torus; `GL₂`, `Z = μ₂`; `SL₂/ℝ` | torsion of `X_*(S/Z)` is 0; at most 2 classes, onto `H¹(PGL₂) = ℤ/2`; `1 + 2 = 3` classes | holds | none |
| 1.7 Corollary 3.8, split case | `G/Z(G_der) = G_ad × G/G_der` | torsion of `X_*(T/Z)/X_*(T_sc)` is `π₁(G_ad)` | holds | none |
| 1.8 duality | torus; `SL₂/ℝ`; `U(1)` | `X^*(Ŝ̄⁺) = Ȳ/IY`, bijective for tori over every F; norm of `μ₂` trivial, 2 characters for 3 classes; `Z⁺ = {±1}` | holds | none |
| 1.9 | `GL₂`, `PGL₂` | `κ = 1`; `μ₂` | holds | none |
| 2.1–2.2 | `(g, w) ∈ P` | `g·w(P̂_J)·g⁻¹ = P̂_J` gives `wJ = J`, `g ∈ P̂_J` | holds | none |
| 2.3–2.4 | Galois-summed λ; `D^×` | `⟨α, λ⟩ = 0` on J and `> 0` off J are kept by the sum; only `ᴸG` relevant | holds | none |
| 3.1 | inertia | a continuous homomorphism from a profinite group to `Ĝ(ℂ)` has finite image | holds | none |
| 3.2 bijection | principal `GLₙ` | `special n` has `r N r⁻¹ e_i = ω N e_i`; twist by `‖·‖^{−(n−1)/2}` gives exponents `i − (n−1)/2` | holds | none |
| 3.2 relevance, both directions | P with Levi L | `φ(L_F) ⊂ L` gives `ρ(w) ∈ L`, `φ(SL₂) ⊂ L ∩ Ĝ = M°`; `(ρ, N)` in L gives `φ' = gφg⁻¹` in L, so `g⁻¹Lg ⊃ φ(L_F)` is a Levi of `g⁻¹Pg` | holds | none |
| 3.2 against the pin | `WeilDeligneParameter` | open kernel in `W_F` is triviality on an open subgroup of inertia; `conj_N` has `q^{deg w}` | holds | none |
| 3.3 | Λ finite over `ℚ_ℓ` | a compact image lies in a finitely generated `ℤ_ℓ`-module | holds | none |
| 4.1 | `GL₂`, `Z = μ₂`; `PGL₃`; discrete φ | dual isogeny `(diag(s, s⁻¹), t) ↦ diag(st, s⁻¹t)`, kernel `±(1,1)`, `S⁺ = μ₂ × ℂˣ`; `μ₃`; `(S_φ ∩ Ĝ_der)° ⊂ (Z(Ĝ)^Γ ∩ Ĝ_der)° = 1` | holds | none |
| 4.2 | route; Steinberg; discontinuous `|φ|` | `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` proper; whole image in `PGL₂` not compact; bounded subgroup of `ℝ_{>0}` trivial | holds on `φ(W_F)` | C01 |
| 5.1 | `SL₂` | `diag(t, t⁻¹)` sends a to `t²a`; `Fˣ/Fˣ²` of order 4, 2, 1 | holds | none |
| 5.2 | Klein four on `SL₁(D)` | commutant of dimension 4 as one constituent of multiplicity 2 | holds | none |
| 5.3 | `GLₙ`, types (c), (d) | `S_φ/(S_φ ∩ SLₙ)°` is a connected one-dimensional group, `Z(Ĝ)` maps onto it; `S⁺ = S⁺°·K` | holds | none |
| 6.1 | principal ψ of `GLₙ` | exponents `(n−1)/2 − j`, symmetric | holds | none |
| 6.2 | `s_ψ`; `Sp_{2n}` | `−1` central in `SL₂`; `O_{2n+1} = SO_{2n+1} × {±1}` | holds | none |
| 7.1 | strings | largest exponent e gives length `2e + 1` | holds | none |
| 7.2 | `SO_{2n+1}`; `SO₃`; unitary parity | `(+1)(−1)^{2n−1} = −1`; `2(χ ⊠ ν₁)` even; Mok: `κ_i(−1)^{N_i−1} = κ(−1)^{N−1}` (`mok-unitary` line 1026), trace of `w_c` on `Asai⁺` is `+dim` (line 525) | holds | none |
| 7.3 | `|·|^{it}`; χ with `χ_∞ = (z/z̄)^k` | `‖·‖^{−it}` finite, `‖·‖^{+it}` real; `(a, k)` against `(a, −k)` and `(a⁻¹, k)` | not one global parameter | S01 |
| addition 9D.10 | `SL_p`; quasi-split uniqueness | `λ^p t = 1` impossible; fibre of `H¹(G*_ad) → H¹(Aut G*)` is `Out(F)/Aut(F)`, a point | holds | none |
| addition AL.4.1.3 | inert block; `α = (2, 3)`; twist | `det(1 − [[0, ±α_i], [±α_j, 0]]X) = 1 − α_iα_jX²`; `(1−4X²)(1−6X²)²(1−9X²)`; `χ_w(ϖ_v) = −1` inert, product 1 split | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ClassFieldTheory Layer 9 | yes | yes | the local Weil group, to which the pinned declarations of the *Needs* line belong |
| 0.3 | ReductiveGroupsPartII §RG2.5.1 (*langlands-dual-group*, *galois-action-on-dual-group*) | yes | yes | Ĝ pinned over `ℤ`; the action factors through a finite quotient |
| 0.3 | ReductiveGroupsPartII §RG2.5.2 (*l-group*) | yes | yes | point-group functors with `Γ = Γ_K`, finite and Weil forms |
| 0.4 | ReductiveGroups §4.1 | yes | yes | Jordan decomposition |
| 1.1 | ReductiveGroups §9D.10 | addition of this package | yes | equivalence `f` with `ψ'⁻¹ ∘ f ∘ ψ` inner |
| 1.1 | ReductiveGroups §7.2 | yes | yes | root datum |
| 1.1 | ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*) | yes | yes |  |
| 1.1 | ReductiveGroupsPartII §RG2.5.2 (*l-group-change-of-pinning*) | yes | yes |  |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | `H¹(Γ, H)` for a profinite Γ on a discrete group and the twisting bijection `b ↦ ba`; these items carry no hypothesis on the characteristic |
| 1.2 | ReductiveGroups §9D.10 | addition of this package | yes | inner twists and `H¹(F, G_ad)` over any field |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44 | yes | yes | `B(G)`, injectivity of `(ν, κ)` and `B(G)_basic ≅ π₁(G)_Γ`, decent representatives, `J_b`, basic classes, connected-centre surjectivity; its E is a nonarchimedean local field of either characteristic |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*) | yes | yes | Steinberg's theorem over the completed maximal unramified extension |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | nonabelian `H¹` |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | part (a) is for local F of characteristic 0, `ℝ` and `ℂ` included, which is the archimedean use here |
| 1.4 | ReductiveGroupsPartII §RG2.1.5 | yes | yes | `π₁(G)` |
| 1.4 | ReductiveGroups §4.3 | yes | yes | tori |
| 1.6 | ArithmeticGaloisDuality §R02.1.2 | yes | yes | *Tate's inverse-limit theorem*, with its `lim¹` term |
| 1.6 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | *Continuous Schreier classification and automorphisms*, for G and abelian M profinite, as u is |
| 1.6 | ArithmeticGaloisDuality §R02.4.2 | yes | yes | local Tate pairing; real places by the complete Tate cup, complex places zero |
| 1.6 | ClassFieldTheory Layers 5 and 8 | yes | yes | local duality with the Brauer invariant; local existence |
| 1.6 | ProfiniteCohomology Layer 7 | yes | yes | Shapiro's lemma |
| 1.6 | ReductiveGroups §9D.1 | yes | yes | groups of multiplicative type |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9, §1.11 | yes | yes | all three in characteristic 0, as §1.7 is; §1.9 (b) gives `ab¹` bijective for nonarchimedean and surjective for archimedean F |
| 1.7 | ReductiveGroups §9D.10 | addition of this package | yes |  |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11 | yes | yes | Tate–Nakayama for tori and Kottwitz's map, characteristic 0, as §1.8 is |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | *Unbalanced cochain products*, for a surjection of finite groups |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | yes | yes |  |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18 | yes | yes | κ on basic classes, either characteristic |
| 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | yes | yes | Kottwitz's map, characteristic 0 only; §1.9 uses it only for its comparison in characteristic 0 |
| 1.9 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*) | yes | yes |  |
| 1.9 | ReductiveGroups §9D.1 | yes | yes |  |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | yes | yes | standard Levi subgroups on field-valued points |
| 2.1 | ReductiveGroups §7.3 | yes | yes | parabolic subgroup schemes and Levi decompositions |
| 2.2 | FlagVarieties §3.1, §3.2 | yes | yes | type of a parabolic, invariant under conjugation and unique; a point normalizing `P_J` lies in `P_J`; over an algebraically closed field, here `ℂ` |
| 2.2 | ReductiveGroups §7.3 | yes | yes | Levi complements |
| 2.2 | ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*) | yes | yes |  |
| 2.3 | FlagVarieties §2.2, §3.1 | yes | yes | order isomorphism between subsets of S and smooth closed subgroups containing B; applied over `F̄` |
| 2.3 | ReductiveGroups §7.1, §7.2, §7.3 | yes | yes | Borel pairs, root datum, parabolic subgroups |
| 2.3 | ModularCurves §0.5 | yes | yes | effective descent, closed subschemes among its cases |
| 3.1 | LanglandsParameterStacks §0.1 | yes | yes | lifts to `H ⋊ Q` over a fixed η as cocycles, gauge as conjugation, continuity |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | §2.1 Jacobson–Morozov in the group |
| 3.2 | ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*) | yes | yes | standard Levi subgroups on points |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 (*l-group*) | yes | yes | Galois and Weil forms |
| 3.3 | LanglandsParameterStacks §0.1 | yes | yes | section equivalence |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | yes | yes | closed subgroups, quotients, identity component and component group |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | yes | yes |  |
| 4.2 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*) | yes | yes |  |
| 4.2 | ReductiveGroups §4.3 | yes | yes | tori |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | *whittaker-functionals*, for quasi-split G |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes | `HasWhittakerModel` in §2.6; smooth Fréchet globalization in §2.7 |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | yes | yes | root subgroups |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4 | yes | yes | admissibility |
| 5.2 | AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | `IrrAdmissible(G)` |
| 6.2 | ReductiveGroups §9B.6 | yes | yes | orthogonal groups of a quadratic module |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | yes | yes | automorphic and cuspidal representations |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | yes | yes | isobaric sums over a number field; almost all unramified components determine the multiset of constituents with their norm twists |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | yes | yes | symplectic or orthogonal type by the pole of the exterior or symmetric square; exactly one occurs |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | addition of this package | yes | the only citation the resolver does not find on main; `#### AL.4.1.2` is the last unit of its group there |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | uniformizer to arithmetic Frobenius (S01) |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | pull-back along the norm; commutes with contragredients (S01) |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, §§11.0g–11.0h | yes | yes | local and global classifications, quasi-split unitary and symplectic–orthogonal |
| 9D.10 | SchemeAndStackFoundations §§1.13–1.16 | yes | yes | the addition to ReductiveGroups: §1.13 group spaces and actions, §1.15 torsors and torsor classes (for G flat and locally of finite presentation, as `G_ad` is), §1.16 contracted products, `innerForm`, `twistingBijection` and forms classified by `H¹` of the automorphism sheaf |
| 9D.10 | ModularCurves §0.5 | yes | yes | the addition to ReductiveGroups: effective descent of affine schemes and closed subschemes along an affine, flat and surjective morphism, here a finite Galois extension; ReductiveGroups on main already cites both roadmaps, so the unit adds no new edge |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | the addition to AutomorphicLFunctionsAndLocalFactors: the L-group of `Res_(E/F)GL_m`; its other needs (AL.4.1.1, AL.4.1.2, AL.3.3.8, AL.3.6.1, AL.3.6.3) are sections of the supplier itself, all present on main under those titles |

**Policy.** No `set_option`, no `lemma`, no gap wording, no pull-request number, no machine path
and no process narrative in the README, the Lean file or the additions. The pull request changes
only the package folder.

Source independence: 7 passages compared with 5 sources this round (the definition of `S♮_φ` and
the departure sentence of §4.1, the definition and the last Check of §1.3, the statement of §3.2,
the parity rule of §7.2, the Asai factorization of the addition), none shared beyond formulas;
largest share kaletha-rigid, about 33 of about 120 locators; contents compared with kaletha-rigid:
independent (only §§1.6, 1.7, 1.8 run beside its §3.1, §§3.2–3.3, §§3.4–4, in the order the
*Needs* lines of §1.7 and §1.8 force; the other layers have no counterpart there).

Research link: Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016, 2018) states the
refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture;
Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015). Rests on the README's sources
as read.

## Not verifiable

- Borel, *Automorphic L-functions*, §§3, 8, 8.2, 10: waived, no text held.
- Arthur, *The endoscopic classification*, §1.4 of the monograph: cited by locator alone.
- The Langlands–Shahidi input of part (ii) of the addition AL.4.1.3 for the quasi-split unitary
  group: Mok's §2.5 states the non-vanishing of both Asai functions at `s = 1` with a reference to
  Shahidi (`mok-unitary` line 1488), and I did not read Shahidi's papers.
- Elaboration: no Lean was run; the file declares nothing.

## Source issues

- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of `S_φ` by the image of `[S_φ ∩ Ĝ_sc]°` differs from `S_φ/[S_φ ∩ Ĝ_der]°` when `Z(G)` is disconnected; it should say the two coincide, the image being `(S_φ ∩ Ĝ_der)°`; affects nothing.

## For the human reviewers

- Licence: `gross-reeder` was read as the preprint on the first author's page; the README cites the Duke article and gives the preprint's page numbers, as its References entry now says.
- Not tested: §1.4 of Arthur's monograph and Borel's Corvallis article are cited without text; the wording of §§2.1–2.4, 7.1 and 7.2 was not compared with them.
- Scope: the roadmap proves no correspondence; its targets are definitions with basic theorems, and its headlines are §§1.6, 3.2 and 4.2.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c7040dae97afad59b9db58a487c87435a04feea4", "job": "RT-LanglandsParametersAndPacketsDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
