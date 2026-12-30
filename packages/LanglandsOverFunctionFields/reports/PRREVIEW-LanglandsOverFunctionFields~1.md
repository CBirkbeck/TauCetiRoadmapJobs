# Review of LanglandsOverFunctionFields (pull request #10455 at 9616dba)
**Verdict:** accepted

**Summary.** Accepted: no statement, Check or supplier citation was found false, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning. There are three small corrections (proof fields left as `sorry` inside three definitions, two Lean statements that ask an implementer for nothing, and a paragraph that lists two suppliers as consumers) and two format notes, none blocking. The page references to Borel–Jacquet, Borel, Arthur and Mœglin–Waldspurger could not be checked against the texts, and one question in the description is left for the human reviewers.

## C01 — Three definitions of `Suggested.lean` carry `sorry` in their proof fields

`weilSubgroup` (line 35), `geometricSubgroup` (line 42) and `weilDegree` (line 78) give their carrier or map explicitly but leave `mul_mem'`, `inv_mem'`, `map_one'` and `map_mul'` as `sorry`. The data is real, so every later statement means what it says; but the `Group` instance and the topology on `WeilGroup`, and with them every theorem of the file, rest on unproved closure claims sitting inside definitions, which is where the project asks for no `sorry` at all.

The claims are true in the file's generality (any field `F` over a finite field `k`), and short. For `x` algebraic over `k`, `τ x` is again algebraic over `k`, so degrees `n` and `m` compose to `n + m` (in the mixed-sign case cancel a power of the injective `q`-power map), and inversion negates the degree because `σ` permutes the elements algebraic over `k`. `map_one'` and `map_mul'` then follow from `HasWeilDegree.unique`. Either prove the four fields, or state additivity and inversion of `HasWeilDegree` as theorems before the definitions and build the structures from them.

## C02 — Two statements of `Suggested.lean` ask an implementer for nothing

`mem_geometricSubgroup_iff` (line 59) holds by unfolding: `simp [geometricSubgroup, HasWeilDegree]` reduces it to membership in a set-builder. `isOpen_comap_fixingSubgroup` (line 118) closes with one term, `(IntermediateField.fixingSubgroup_isOpen M).preimage (continuous_fst.comp continuous_induced_dom)`, that is, Mathlib's openness of the fixing subgroup of a finite extension pulled back along the continuous inclusion.

If they are kept as sanity checks, say so in their docstrings. The content of that item of §1.1 that would test an implementation is the rest of it: that `W_M` carries the subspace topology of `W_F`, that the degree over `F` is `f` times the degree over `M`, or that `W_F/W_M → Γ_F/Γ_M` is bijective.

## C03 — "Downstream consumers" presents two suppliers of §4.6 as consumers

The paragraph beginning "Three roadmaps prove cases of reciprocity, and can state them with these definitions" (line 1076) names GlobalShtukasAndFunctionFieldLanglands and GlobalShtukasAndFunctionFieldLanglandsPartII. Both are suppliers here: §4.6 needs GlobalShtukasAndFunctionFieldLanglands §§1.12 and 5.10 and GlobalShtukasAndFunctionFieldLanglandsPartII §§2.1 and 7.3, and both are earlier in the merge order, as is AutomorphicLFunctionsAndLocalFactors. A reader who takes the sentence at its word and restates their theorems there with §§3.3 and 4.4 would create a supply in both directions.

Say instead that the comparison with those roadmaps is stated here, in §4.6, and that a statement of their theorems in terms of matching belongs in this roadmap or a later one.

## N01 — `[Fintype k]` beside `[Field k]`

The `variable` line of `Suggested.lean` (line 22) uses `[Fintype k]` and `Fintype.card k`; the house form is `[Finite k]` with `Nat.card k`, which also matches `Nat.card 𝓀[K]` in `hasWeilDegree_mapOfAlgebra`.

## N02 — The module docstring does not say what §§1.3 and 1.4 lack

The docstring names what Layers 2 to 4 need but not why the abelianization theorem of §1.3 and the finiteness theorem of §1.4 are absent. At the pins Tau Ceti has ideles of a function field (`TauCeti/FieldTheory/FunctionField/Idele/`) but no global reciprocity map for one, and no L-group; one sentence saying so would complete it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Weil group, degree, topology | geometric Frobenius; `M = F·𝔽_{q²}`; `σ∘Frob_q^n` on `k̄` | degree 1; `W_M` = even degrees, f = 2; `σ(x^{q^n}) = x`, identity on `k̄`; kernel forces n = 0 | holds | none |
| 1.1 Lean `HasWeilDegree`, `dense_weilSubgroup` | n ≥ 0, n < 0; `F = 𝔽_{q²}(t)` over `𝔽_q`; F infinite algebraic over k | `(σx)^{q^n} = x`; `σx = x^{q^{−n}}`; degrees even only without `hk`; Weil subgroup trivial, Galois group not | holds, `hk` needed | none |
| 1.2 local Weil maps | place of degree 2; `Γ_F = Γ_{F_v}·W_F` | image degrees `2ℤ`; in `Ẑ`: `ℤ + d_vẐ = Ẑ`, while `W_{F_v}·W_F = W_F` | holds | none |
| 1.2 Lean `hasWeilDegree_mapOfAlgebra` | local arithmetic degree n, residue field `q^d` | on `k̄`: `x ↦ x^{q^{dn}}`, so geometric degree `−dn`; matches `-(d * n)` | holds | none |
| 1.3 characters of `W_F` | `z^{deg}`, `z = q^{−1}`; z root of unity or not | value at `ϖ_v`: `q_v^{−1}` both sides; extends to `Γ_F` iff finite image iff z root of unity | holds | none |
| 1.4 complex L-homomorphisms | `ρ(w) = (!![1, deg w; 0, 1], w)`; Kummer cocycle over `ℚ̄_ℓ` | trivial on `Γ_F^geom`, `ρ(1,w)` unipotent, not admissible; `ℓ`-adic image on `Γ_F^geom` infinite | holds; `ℓ`-adic control fails as stated | none |
| 2.1 automorphic forms | trivial group; `GL₁` over `𝔽_q(t)`: deg, indicator of degree 0 | ℂ; span {1, deg} dimension 2; translates of indicator independent, infinite dimension at one level | holds | none |
| 2.2 centres and the criterion | `GL₁`, v of degree 2; norm-one torus; `PGL₂` point indicator | quotient order 2; A trivial, compact; `T_v^n δ_x` has growing support, not finite | holds | none |
| 2.2 cuspidal supports | deg on `A`; sum `Σ_a R_a f_d` | `λ(ϖ_v) ↦ (χ ↦ d_v⟨χ,λ⟩)` injective; at most one nonzero term per point | holds | none |
| 2.3 automorphic representations | `GL₁`; span {1, deg}; constant function on `GL₂` | continuous characters of `C_F`; two trivial constituents; constant term 1, not cuspidal | holds | none |
| 2.4 reductive models | `GL_n`; quaternion units; Steinberg of `GL₂` | `GL_n(O_v)`; S contains ramified places; fixed space 0 | holds | none |
| 2.6 moderate growth | `2^{(deg x)²}` on `GL₁`; `!![1, t^r; 0, 1]` | at `ϖ_v^n`: `2^{n²}` against `c q^{r\|n\|}`; height `q^r` against `‖γs‖ = 1` | holds | none |
| 3.1 Satake parameters | `GL₁`; trivial representation of `GL₂`; `PGL₂` sign character; inert `Res_{E/F} GL₁` | `χ_v(ϖ_v)`; `diag(q_v^{1/2}, q_v^{−1/2})`; `z_χ = −1`; `(z,1)`, `(1,z)` conjugate | holds | none |
| 3.1 inverse of `c_v^ar(π^∨)` | `(t ⋊ φ)^{−1}` for `t = t_χ^{−1}` | `φ^{−1}(t_χ) ⋊ Frob_v`, conjugate to `t_χ ⋊ Frob_v` by `(Frob(g), Frob) ~ (g, Frob)` | holds | none |
| 3.2 action on Satake classes | diagonal `GL₁ → GL₂`; nonadmissible ρ of 1.4 | `diag(z,z) ⋊ Frob_v`; `!![1, d_v; 0, 1] ⋊ Frob_v`, not semisimple | holds | none |
| 3.3 weak lifts | H trivial, `G = GL₁`; `det`; diagonal `GL₁ → GL₂` | `χ(Frob_v)` both sides; product of parameters = central character; `χ∘det` gives `χ_v(ϖ_v)q_v^{±1/2}`, not a lift | holds | none |
| 3.4 formal properties | twisting with `f(z) = z^e`; arithmetic form | `ρ_v(zc) = z^e ρ_v(c)`; inversion commutes with `ρ_v` | holds | none |
| 4.1 `ℓ`-adic parameters | `z^{deg}`; unipotent `GL₂`; `∏ u_i^{ℓ^i}`; `GL₁` characters | extends iff z unit; closure `𝔾_a`, not semisimple; valuation at `v_i` ≡ `ℓ^i` mod `ℓ^{i+1}`; trivial on finite and pro-p generators | holds | none |
| 4.2 Frobenius classes | unipotent parameter; `z^{deg}`; cyclotomic character | `1 ⋊ Frob_v`; `z^{d_v}`; geometric Frobenius gives `ζ ↦ ζ^{1/q}`, class `q_v^{−1}` | holds | none |
| 4.4 matching | `GL₁`; trivial representation of `GL₂`; induction of trivial character | ratio trivial on almost all `F_v^×`, trivial by weak approximation; `ι(s^{d_v}) = q_v^{1/2}`; matches `1 ⊕ 1` and unipotent | holds | none |
| 4.5 composition | pairs `(σ(w), ρ(1,w))`; `ρ_*χ` for diagonal map | `(f(b(w))a(w), w) = ρ(σ(w))`; second factor finite-by-cyclic semisimple, torus component; `χ ⊕ χ` | holds | none |
| 4.6 excursion comparison | `GL₁` standard character; `GL₂` standard representation; `F(√t)` over `𝔽₃(t)` | `χ_v(ϖ_v)`; `q_v^{−1/2}(q_v + 1) = q_v^{1/2} + q_v^{−1/2}`; ramified at 0 and ∞ | holds | none |
| Downstream: functoriality from the two halves | π matches σ, Π matches `ρ_*σ` | `ι(c_v(ρ_*σ)) = ρ_v(ι(c_v(σ))) = ρ_v(c_v(π))` | holds | none |
| C01 closure fields | degrees n, m of mixed sign; inverse | `((στx)^{q^{n+m}})^{q^{−m}} = x^{q^{−m}}`, cancel; degree `−n` | true, unproved in the file | C01 |
| C02 two Lean statements | `simp` with both definitions; one term from Mathlib | reduces to set-builder membership; elaborates with no error | close in one step | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DeligneWeightsAndPurity §5.1 | yes | yes | connected scheme over `𝔽_q`, geometric degree, open geometric kernel |
| 1.1 | AlgebraicCurves §0.2 | yes | yes | constant field |
| 1.1 | AlgebraicCurves §8.1 | yes | yes | constant-field extensions |
| 1.2 | ClassFieldTheory §9.1 | yes | yes | carrier and Weil topology in any characteristic |
| 1.2 | AlgebraicCurves §6.1 | yes | yes | |
| 1.2 | AlgebraicCurves §§7.1–7.2 | yes | yes | different, Dedekind's theorem |
| 1.2 | DeligneWeightsAndPurity §5.1 | yes | yes | |
| 1.2 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | `G_{F,S}` as quotient by inertia outside S, S finite nonempty |
| 1.3 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | class formation, norm groups, compact degree-zero classes |
| 1.3 | ClassFieldTheory §§7.1 and 9.1 | yes | yes | `artinMap` in either characteristic; the Weil-group isomorphism of §9.1 is characteristic zero only and is not what §1.3 uses |
| 1.4 | ReductiveGroupsPartII RG2.5.2 | yes | yes | |
| 1.4 | ReductiveGroupsPartII RG2.5.4 | yes | yes | any `W → Γ_K`, Hausdorff E, admissibility in characteristic zero |
| 2.1 | FunctionFieldArithmetic §§6.1–6.4 | yes | yes | Ξ with finite quotient, finiteness of cusp forms |
| 2.1 | SmoothRepresentationsOfLocalGroups SR.0.1–SR.0.4 | yes | yes | |
| 2.2 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | |
| 2.2 | FunctionFieldArithmetic §§6.1, 6.4 and 6.11 | yes | yes | §6.11 imposes no central or growth condition |
| 2.2 | ReductiveGroups §4.2 | yes | yes | |
| 2.2 | ReductiveGroups §7.3 | yes | yes | |
| 2.2 | ReductiveGroupsPartII RG2.4.4 | yes | yes | Iwasawa for an arbitrary parabolic |
| 2.2 | SmoothRepresentationsOfLocalGroups SR.1.3, SR.2.2, SR.2.3 | yes | yes | surjection on invariants in SR.2.3 |
| 2.3 | FunctionFieldArithmetic §6.11 | yes | yes | |
| 2.3 | FunctionFieldArithmetic §7.7 | yes | yes | standing `p ≠ 2`, as the Check says |
| 2.3 | SmoothRepresentationsOfLocalGroups SR.0.4 | yes | yes | |
| 2.3 | AutomorphicFormsOnReductiveGroups §3.4 | yes | yes | `finiteCornerFactorization` |
| 2.4 | FunctionFieldArithmetic §6.1 | yes | yes | |
| 2.4 | ReductiveGroups §9D.4 and §9D.6 | yes | yes | descent to a stage of a filtered colimit |
| 2.4 | ReductiveGroupsPartII RG2.3.1, RG2.5.1 | yes | yes | |
| 2.4 | SmoothRepresentationsOfLocalGroups SR.1.3, SR.4.1 | yes | yes | |
| 2.5 | AutomorphicSpectralTheory §0.50 | yes | yes | function-field case stated there |
| 2.5 | FunctionFieldArithmetic §6.1 | yes | yes | restricted product |
| 2.6 | FunctionFieldArithmetic §§6.1, 6.3, 6.4 and 6.11 | yes | yes | compact `N(K)∖N(𝔸)` in §6.3 |
| 2.6 | ReductiveGroups §7.3 | yes | yes | |
| 2.6 | SmoothRepresentationsOfLocalGroups SR.3.2 | yes | yes | finitely generated representations are admissible over the centre |
| 3.1 | ReductiveGroups §7.3 | yes | yes | |
| 3.1 | ReductiveGroupsPartII RG2.1.2 | yes | yes | covers `Res SL₂` and `Res SU₃` |
| 3.1 | ReductiveGroupsPartII RG2.4.4 | yes | yes | local Kneser–Tits and perfectness |
| 3.1 | ReductiveGroupsPartII RG2.5.1, RG2.5.2, RG2.5.4 | yes | yes | |
| 3.1 | SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.2, SR.3.1, SR.4.1, SR.4.2 | yes | yes | `i_P χ` has parameter `t_χ ⋊ Fr`; contragredient of induction in SR.2.2 |
| 3.2 | ReductiveGroupsPartII RG2.5.4 | yes | yes | |
| 3.3 | ReductiveGroups §6.1 | yes | yes | |
| 3.3 | ReductiveGroupsPartII RG2.5.4 | yes | yes | |
| 3.3 | GL2AutomorphicRepresentationsAndTransfer §R16.2.14 | yes | yes | either characteristic |
| 3.4 | ReductiveGroupsPartII RG2.5.4 | yes | yes | |
| 3.4 | SmoothRepresentationsOfLocalGroups SR.0.4 | yes | yes | |
| 4.1 | ReductiveGroupsPartII RG2.5.1, RG2.5.2, RG2.5.4 | yes | yes | |
| 4.1 | LanglandsParameterStacks §2.3 | yes | yes | |
| 4.1 | LanglandsParameterStacks §2.16 | yes | yes | reductive identity component, characteristic zero |
| 4.2 | ReductiveGroups §4.1 | yes | yes | |
| 4.2 | ReductiveGroupsPartII RG2.5.4 | yes | yes | |
| 4.2 | LanglandsParameterStacks §§2.3, 2.4 and 2.16 | yes | yes | closed orbits and Levi projection in §2.4 |
| 4.2 | SmoothRepresentationsOfLocalGroups SR.4.1 | yes | yes | |
| 4.3 | ReductiveGroups §4.1 | yes | yes | |
| 4.3 | ReductiveGroupsPartII RG2.5.4 | yes | yes | |
| 4.4 | AlgebraicCurves §0.5 | yes | yes | weak approximation |
| 4.4 | GL2AutomorphicRepresentationsAndTransfer §R16.2.14 | yes | yes | |
| 4.5 | ReductiveGroups §4.1 | yes | yes | |
| 4.5 | ReductiveGroupsPartII RG2.5.4 | yes | yes | |
| 4.6 | GlobalShtukasAndFunctionFieldLanglands §1.12 | yes | yes | `GL₂` normalization `q_v^{−1/2}` agrees |
| 4.6 | GlobalShtukasAndFunctionFieldLanglands §5.10 | yes | yes | scalar action by `Tr(σ(Frob_v)\|V)` |
| 4.6 | GlobalShtukasAndFunctionFieldLanglandsPartII §2.1 | yes | yes | embedding of invariants in the block |
| 4.6 | GlobalShtukasAndFunctionFieldLanglandsPartII §7.3 | yes | yes | Weil-valued, every place outside S |
| 4.6 | FunctionFieldArithmetic §6.6 | yes | yes | `T_h f(g) = ∫ h(x) f(gx) dx` |
| 4.6 | SmoothRepresentationsOfLocalGroups SR.4.1, SR.4.2 | yes | yes | |

- Source locators checked against the text: 0 of 12 (see Not verifiable).
- Library declarations opened at the pin: 8. Mathlib `Field.absoluteGaloisGroup.mapOfAlgebra`, `IsKrasner.krasner` (`Mathlib/Analysis/Normed/Field/Krasner.lean`), `IsAlgClosed.ringEquiv_of_equiv_of_charZero`, `IntermediateField.fixingSubgroup_isOpen`, `PadicAlgCl`; Tau Ceti `ContinuousMonoidHom.isOpen_ker_of_compactSpace_of_totallyDisconnectedSpace` (`TauCeti/Analysis/Normed/Algebra/NoSmallSubgroups.lean`), `TauCeti.ClassFieldTheory.weilDegree`, `weilToAbsolute`.
- Cross-roadmap citations resolved on main: 63 rows above, plus the scope and consumer citations (ModularityAndLanglandsExtensions §§5.2 and 5.12, LanglandsParametersAndPacketsDictionary §3.3, AutomorphicLFunctionsAndLocalFactors §AL.3.10.13, AutomorphicFormsOnReductiveGroups §3.5, GlobalShtukasAndFunctionFieldLanglands §§4.3 and 5.9, GlobalShtukasAndFunctionFieldLanglandsPartII §§2.2 and 6.1); all exist.
- Dependency check: `depcheck: 165 roadmaps, 1151 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the roadmap folder. `metadata.toml`: `math.NT`, `core = true`.
- Elaboration: `Suggested.lean` elaborates at the pins; 15 warnings, all `declaration uses sorry`. Every declaration's elaborated type was read against §§1.1, 1.2 and 4.3; `geometricSubgroup` does not use `[Fintype k]` and loses nothing by it. Probes: `weilSubgroup_normal` not closed by `infer_instance`, `continuous_localWeilMap` not by `fun_prop`; the two that close are C02.
- Headline theorems: §1.4 finiteness and unramifiedness; §2.2 criterion, §2.6 moderate growth, §2.5 independence of the model; §4.1 finite extension, §4.2 semisimplification; §4.5 compatibility; §4.6 comparison. None is statable at the pins (no L-group, no reductive adelic carrier with Satake parameters); the docstring says so for Layers 2 to 4 (N02 for Layer 1).
- Downstream use: functoriality along ρ (README, Downstream consumers), 5 clauses: G quasi-split → ReductiveGroupsPartII RG2.1.1; automorphic representation of `H(𝔸)` → §2.3; admissible ρ → §1.4 and RG2.5.4; weak lift → §3.3; automorphic Π → §2.3. Downstream use: reciprocity, 4 clauses: automorphic π → §2.3; semisimple `ℓ`-adic parameter → §4.1; ι → §4.3; matches → §4.4. Not statable in Lean at the pins, as the docstring says.
- Overlap check: read GlobalShtukasAndFunctionFieldLanglandsPartII, LanglandsParametersAndPacketsDictionary, GaloisParametersForLAlgebraicRepresentations, SelfDualAutomorphicRepresentationsWithPrescribedRamification, GlobalShtukasAndFunctionFieldLanglands; nothing shared. Belonging to a parameter, compatible parameters and elliptic parameters stay with GlobalShtukasAndFunctionFieldLanglandsPartII; local Weil and global Galois parameters with LanglandsParametersAndPacketsDictionary; the number-field Weil group with GL2AutomorphicRepresentationsAndTransfer §R17.5.0.
- Filed text: none found.

Source independence: 0 passages compared with 4 sources, none of the texts could be read; largest share Borel–Jacquet, 5 of 12 locators, all in §2.2; contents not compared with it, and the four layers cite the four sources in §§2.2, 2.6 and 3.3 only.

Research link: Layers 3 and 4 define the relations in which functoriality (Borel 1979, Arthur 2003) and the function-field correspondence of V. Lafforgue are stated, the latter through GlobalShtukasAndFunctionFieldLanglands §5.10; this rests on the README's §§3.3 and 4.6 and that supplier's text, not on the sources themselves.

Scope: mainstream mathematics — Borel–Jacquet and Borel, Proc. Sympos. Pure Math. 33 (AMS, 1979); Arthur, Bull. Amer. Math. Soc. 40 (2003); Mœglin–Waldspurger, Cambridge Tracts 113 (CUP, 1995). Venues verified by DOI resolution to ams.org and cambridge.org only; none of the cited authors is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Borel–Jacquet] §5.8, p. 201, and Lemma 5.5, Theorem 5.6, Corollary 5.7, Proposition 5.9, pp. 199–201 (§2.2): the publisher's pages refused the fetch and no other legal copy was found.
- [Borel] §15.2, p. 55, and §17.1, pp. 56–57, and [Arthur] §4, p. 44 (§3.3): the same; an author's-page address tried for Arthur does not exist.
- [Mœglin–Waldspurger] §§I.2.2, I.2.7–I.2.8, I.2.17, I.3.6 with their pages (§2.6): the book is behind the publisher's paywall.
- Wording and arrangement against these four sources: not compared, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: Borel–Jacquet has the largest share of the locators (5 of 12, all in §2.2) and its text could not be read, so wording and arrangement were not compared with it, nor with the other three sources.
- The description asks whether functoriality and reciprocity should be defined here as named propositions without proofs; ModularityAndLanglandsExtensions §5.2 on main does this for number fields. The README states them only under "Downstream consumers".
- C01: three definitions of `Suggested.lean` have explicit data and `sorry` in proof fields only. This review counted that as a small correction, not as sorry'd data; a stricter reading of the rule would ask for changes.
