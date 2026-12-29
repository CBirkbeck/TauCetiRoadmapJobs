# Review of NeukirchUchidaWithRestrictedRamification (pull request #9839 at 19e7a24)
**Verdict:** needs changes

**Summary.** Changes are needed, but the earlier finding is repaired: Shimizu's theorems are now planned (Layers 6–9) and Theorem A, its proof and its sources check out. Six findings remain, all in the new material: the adapted proof of §7.5 has an unjustified step, the case `l = 2` of Layer 8 rests on sections stated for odd primes only, three sentences assert false mathematics (a Check of §8.1, an identity in §7.2, a clause of §9.1), and Theorem B is statable at the pins but absent from `Suggested.lean`. There are five small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — Step 6 of the proof of §7.5 claims a finite complement, but the excluded set `I''` may contain infinite classes

§7.5 proves Shimizu's Prop. 1.15 without the weak Leopoldt conjecture; no source proves that form, so the argument in the text is its only support, and Theorem B rests on it through §7.6. Step 4 (line 950) shows that only finitely many classes `T_i` have `J⁰ ∩ J'_{T_i} ≠ 0` and calls them `I''`; step 6 (line 958) then says of `⋃_{i ∉ I' ∪ I''} T_i`: "this is a set with finite complement in `S ∖ S_l`". `I'` is cut down to finite classes in step 3, `I''` is not: finitely many indices, each possibly an infinite `T_i`. Then the Frobenius elements that remain need not generate an open subgroup, and (F) cannot be applied in step 7.

The step can be closed. If `T_i` is infinite, `J'_{T_i} ≅ ∏_{T_i} Λ/a_i` is not finitely generated while `(J/M_J)[a_i]` is, so `J'_{T_i} ∩ M_J` is not finitely generated and is not contained in the finitely generated `J⁰`: it contains an `x_i ∉ J⁰`, whose image in `M` is nonzero and killed by `a_i`. So define `I''` as the indices with `J⁰ ∩ J'_{T_i} ≠ 0` **and** `T_i` finite, and in step 5 treat infinite `T_i` by this argument. (In step 4, for `l = 2` the `a_i` need not be prime; "the prime factors of the pairwise coprime `a_i`" is what the structure theorem counts.)

## R02 (P2) — For `l = 2`, §8.3 uses §0.4 and §8.2(i), which are stated for odd primes only, and Theorem B can force `l = 2`

§8.3 assumes "`l` odd or `μ_4 ⊆ K`" (line 1088), and its Lemma 3.4 (lines 1102–1105) excludes `𝔓 | l` by §0.4 and concludes by §8.2(i). §0.4 is stated for "`κ` a `p`-adic field, `p` odd" (line 264; `not_isOfDecompositionType` carries `hp : p ≠ 2`), and §8.2(i) begins "Let `p ∈ P_S` be odd" (line 1064). §8.1 extends only §0.2(i)–(iii), (v), (vi) and §0.3(a) to `2`-decomposition type. The case is needed: in §9.3 the prime `l` of hypothesis (c) is given, and in §9.4 `P_{S₁} ∩ P_{S₂}` may be `{2}` before the local correspondence is known. An implementer who follows the `*Needs:*` lines has nothing to apply at `l = 2`.

Both statements hold there, so the repair is to state them. In §8.1 add: §0.2(iv) for `2`-decomposition type; and "the absolute Galois group of a `2`-adic field has no closed subgroup of `2`-decomposition type" (the last step of §0.4 is immediate, since `μ_2 ⊆ F` gives `dim H¹(G_F, 𝔽_2) = 2 + [F : ℚ_2] ≥ 3`). State §8.2(i) for "`p` odd, or `p = 2` and `μ_4 ⊆ K`"; its proof through §8.1 is unchanged.

## R03 (P2) — The Check of §8.1 is false: for `ℓ ≡ 3 mod 4` the `2`-Sylow subgroup of `G_{ℚ_ℓ}` has no central `⟨y²⟩`

The Check (lines 1056–1058) says that over `ℚ_ℓ`, `ℓ ≡ 3 mod 4`, the group `ℤ_2(1) ⋊ ℤ_2` with `u = ℓ` "contains the central `⟨y²⟩` and the abelian open subgroup `⟨x, y²⟩ ≅ ℤ_2²` (§0.2, Checks), so its maximal normal procyclic subgroup is not unique". But `y²` acts on `x` by `u² = ℓ²`, and `ℓ² ≠ 1` in `ℤ_2^×` because `ℓ` is an integer other than `±1`. So `y²` is not central, `⟨x, y²⟩` is `ℤ_2 ⋊ ℤ_2` with `u² ∈ 1 + 8ℤ_2`, non-abelian, and the argument of §0.2(iii) (`[x, x^a y^b] = x^{1−u^b} ≠ 1`) shows `⟨x⟩` is the unique maximal closed normal procyclic subgroup. The group of the §0.2 Check has `u = −1`, of finite order; it is not a Sylow subgroup of any `G_κ`. Shimizu's own definition (arXiv:2303.02931, Def. 2.2: `ϕ` injective, at `l = 2` an image of order at least `3`) includes `u = ℓ ≡ 3 mod 4`.

So `μ_4 ⊆ K` is a convenience (it makes `isDemushkin_marked_of_q_ne_two` applicable), not a necessity. Replace the Check by a true one, for instance: "for `ℓ ≡ 3 mod 4` the `2`-Sylow subgroup of `G_{ℚ_ℓ}` has `q = 2` and `u = ℓ`; it is a faithful semidirect product, excluded here only because §8.1 uses the classification for `q ≠ 2`; the group with `u = −1` of §0.2's Check is the one for which (i) and (iii) fail."

## R04 (P2) — In §7.2 the identity `J[l^∞] = J^{cd}` is false when the `t_𝔭` are unbounded

The proof of §7.2 (line 852) says "`J[l^∞] = J^{cd} = ∏_{cd, μ_l ⊆ K_𝔭} Λ/l^{t_𝔭}`", and line 853 concludes that `J^{cd}` is finitely generated. An infinite product of modules `Λ/l^{t_𝔭}` is `l`-power torsion only if the `t_𝔭` are bounded. In the Check of §7.5 they are not: `K = ℚ(√−3)`, `l = 3`, the anticyclotomic extension, `S` all primes; a rational prime `p ≡ −1 mod 3^t` is inert, `pO_K` is completely decomposed, and `3^{t_𝔭}` is the `3`-part of `p² − 1`, so `t_𝔭 ≥ t`. Then `(1, 1, 1, …)` lies in `J^{cd}` and not in `J[l^∞]`.

The statement of §7.2 is unaffected. Write `J[l^∞] = (J^{cd})[l^∞] ⊇ ⊕_{cd, μ_l ⊆ K_𝔭} Λ/l^{t_𝔭}`: if `X_S[l^∞]` is finitely generated, so is `J[l^∞]` (its image, and its kernel inside `J⁰`), hence so is the direct sum, which is not when it has infinitely many nonzero summands. This is how the source argues (arXiv:2009.10431v4, proof of Lemma 1.3, p. 7–8).

## R05 (P2) — "`(⋆_l)` passes to `L_i` by Lemma 1.17" in §9.1 is false

The proof of §9.1 (line 1183) says "`(⋆_l)` passes to `L_i` by Lemma 1.17 (§7.6)". Lemma 1.17 gives (F) for the extensions `K_∞L/L`, not for every `ℤ_l`-extension of `L`. Take `K = ℚ`, `l = 3`, `S = {3} ∪ T` with `T` an infinite set of primes `≡ 2 mod 3`, and `L = ℚ(√−3) ⊆ ℚ_S`. Over `ℚ` there is only the cyclotomic `ℤ_3`-extension, so `(⋆_3)` holds (§7.7, Check). Over `L`, every prime `pO_L`, `p ∈ T`, is completely decomposed in the anticyclotomic extension (§7.5, Check), so the Frobenius elements at `S_L ∖ S_3` lie in a subgroup of rank one of `ℤ_3²`: (F) fails and `S_L` does not satisfy `(⋆_3)`.

Nothing uses the clause: the restriction to `U₁` needs only §8.2(ii) at level `L_i`, which holds because `P_{S_i(L_i)} = P_{S_i}`, and §2.1; the last sentence of the theorem of §7.6 follows from the statement over `K_i` by restricting `w`. Delete the clause.

## R06 (P2) — Theorem B is statable at the pins and is not in `Suggested.lean`, whose docstring does not mention it

The Summary names two headline theorems; `TauCetiRoadmap/NeukirchUchidaWithRestrictedRamification/Suggested.lean` states Theorem A only, and its "Not stated here" paragraph (lines 33–38) lists Layers 1–4 and says nothing of Layers 6–9. The symmetric form of Theorem B (§9.4) needs only `P_S`, complete splitting over `ℚ` and a positive upper density, and these exist at the pins. This elaborates against the pinned Mathlib and Tau Ceti with `sorry` as its only warning:

```lean
def PS (K : Type*) [Field K] [NumberField K] (S : Set (HeightOneSpectrum (𝓞 K))) (split : Bool) :
    Set (HeightOneSpectrum (𝓞 ℚ)) :=
  {w | ∀ v : HeightOneSpectrum (𝓞 K), w.asIdeal.map (algebraMap (𝓞 ℚ) (𝓞 K)) ≤ v.asIdeal →
    v ∈ S ∧ (split = true → Ideal.absNorm v.asIdeal = Ideal.absNorm w.asIdeal ∧
      ¬ w.asIdeal.map (algebraMap (𝓞 ℚ) (𝓞 K)) ≤ v.asIdeal ^ 2)}

theorem theoremB_symmetric {K₁ K₂ : Type*} [Field K₁] [NumberField K₁] [Field K₂] [NumberField K₂]
    {S₁ : Set (HeightOneSpectrum (𝓞 K₁))} {S₂ : Set (HeightOneSpectrum (𝓞 K₂))}
    (hne : (PS K₁ S₁ false ∩ PS K₂ S₂ false).Nonempty)
    (h₁ : ¬ NumberField.Set.IsUpperDirichletDensityBound (PS K₁ S₁ true) 0)
    (h₂ : ¬ NumberField.Set.IsUpperDirichletDensityBound (PS K₂ S₂ true) 0)
    (σ : galoisGroupS K₁ (AlgebraicClosure K₁) S₁ ≃ₜ* galoisGroupS K₂ (AlgebraicClosure K₂) S₂) :
    Nonempty (K₁ ≃+* K₂) := sorry
```

(with `TauCeti.NumberTheory.NumberField.DirichletDensityBounds` imported). State §9.4, in this or a better form, with `*Lean:*` lines in §§9.3–9.4, and say in the docstring which parts of Theorem B are not stated and why (`(⋆_l)` of §9.3 needs `ℤ_l`-extensions; §9.5 could be stated the same way).

## C01 — §4.1 assumes full decomposition groups where Shimizu's Prop. 3.3 assumes only the good local correspondence, and §0.5 has no consumer

§4.1 is headed "[Shimizu 2022, Prop. 3.3.]" but its hypothesis (a) (line 607) adds "with full decomposition groups". The source needs only goodness at level `K₁`: it gets `σ(Frob) = Frob` from its Lemma 2.4 (arXiv:2009.10431v4, p. 19). That lemma is §0.5 here, and no `*Needs:*` line cites §0.5. Both uses of §4.1 (§§5.1, 9.3) have fullness, so nothing is wrong; but the section is narrower than its source without saying so. Either say in §4.1 that the hypothesis is stronger than Shimizu's, or state it with goodness alone and route the Frobenius comparison through §§0.5 and 8.1.

## C02 — §9.6 says "has a nonzero Dirichlet density" where the source and the proof mean `δ_sup > 0`

In §9.6 (lines 1341–1342) "`T₀(K̃₁K̃₂)` has a nonzero Dirichlet density" reads as: the density exists and is nonzero. Shimizu's `δ(·) ≠ 0` means `δ_sup > 0` (Conventions, line 107), and the proof uses only that. Write `δ_sup(T₀(K̃₁K̃₂)) > 0` and `δ_sup(T₀(K_i)) > 0`.

## C03 — In §5.1, `M₁` and `M₂` name two different things

The statement of §5.1 takes "`M_i/K_i` finite Galois with `cs(M_i/K_i) ⊂~ S_i`"; step 2 of the proof (line 684) sets "`M₁ = L₁L₁'`" and lets `M₂` correspond under `σ`, and step 3 forms `M = M̃₁M̃₂` from the latter. §9.3 reuses the steps. Rename the fields of step 2.

## C04 — The Check of §8.2 says `#P_S ≥ 2` is used only in the last case

The proof of §8.2(ii) also takes `ℓ ∈ P_S ∖ {p}` when both primes lie over `p` (line 1072): with `P_S = {p}` and `𝔓, 𝔔` both over `p`, §8.1 applies with no prime. The example of the Check (`S = {2, 3}`) is right; change its first sentence to say that two primes of `P_S` are needed as soon as one of `𝔓, 𝔔` lies over a prime of `P_S`. In (i) of the same section, see R02.

## C05 — The infinite-`S` form of [NSW, Cor. 10.5.4] is planned inside the proof sketch of §7.1, with an undefined `⊕'`

Line 798 writes `H¹(N, ℚ_l/ℤ_l) ≅ ⊕'_{𝔭 ∈ (S ∖ S_l)(F)} H¹(I_𝔭(l), ℚ_l/ℤ_l)` and says it "is planned here"; `⊕'` is defined nowhere, and the statement has no place of its own that another section or roadmap could cite. No roadmap on main states it (StableSetsOfPrimes §4.1 needs a stable base set, which `S_l` is not). Give it a sentence of its own in §7.1 with its hypotheses (`S ⊇ S_l` arbitrary, the index space of ArithmeticGaloisDuality §R02.7.1) and say what `⊕'` is.

## N01 — "Shimizu's symbols for them are lost in the extraction used" (Layer 7, line 777)

This describes how the text was produced. The symbols are `(†)`, `(†′)` (Def. 1.4) and `(∗)` (Def. 1.12); say "(W), (W′) and (F) are Shimizu's `(†)`, `(†′)` and `(∗)`", noting that (W′) here drops the `H²` clause of `(†′)`.

## N02 — The headings of Layers 7 and 8 carry source locators

"(Shimizu 2022, §1)" and "(Ivanov 2014; Shimizu 2022, Prop. 2.1)" belong at the claims, where they already are; the layer titles name the mathematics without them.

## Questions for the author

- §§7.1–7.2 use `weakLeopoldt_iff` of IntegralIwasawaTheory §2.6 for an arbitrary `ℤ_l`-extension (the statements "`J⁰ = 0` when the weak Leopoldt conjecture holds for `K_∞/K`" and the converse in §7.2). That section is titled "Weak Leopoldt in every cyclotomic tower" and does not say which towers the equivalence is stated for. Is it the general one? Only the cyclotomic case is used downstream, so nothing depends on the answer except those two sentences.
- [NSW, Thm. 10.5.1 and Cor. 10.5.4]: are they stated there for finite `S` only? I did not open NSW in this round; if they already allow arbitrary `S ⊇ T ⊇ S_l`, C05 reduces to a citation.

## Previous findings

- R01 of the previous review (the published theorem unplanned) — repaired. The Summary now states "**Theorem B** [Shimizu 2022, Thm. 5.1, Cor. 5.2 and Thm. 5.8]", §§9.3–9.5 state them with their hypotheses, Layers 6–8 plan the cyclotomic-character recovery and Ivanov's criterion, and fullness over `ℚ` is cited from SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5. The totally real case stays outside, said so in Scope.
- C01 (Ivanov 2014 described as unread) — repaired: the description lists it under "Read" (arXiv:1309.2801v1, §§1–3).
- C02 ("decomposition type" on main) — repaired: the description now names PolynomialGaloisGroupsPartIII only, and lists DecompositionGroupsOfNumberFields §3.1.

## The pull request's text

Read against the head: the title, both theorem statements, the ten layer bullets, the `Suggested.lean` list, the thirteen supplier items, the exclusions, the five deviations and the source lists agree with the files. No remark.

## Verified sound

| statement | instances tried | values computed, each side | result | change |
|---|---|---|---|---|
| 0.3 Sylow subgroups | `κ = ℚ_2`, `p = 3`; `p = ℓ` | `⟨2⟩ = −2`, `m = 2`, `q = 3^{v_3(3)} = 3`; `dim H¹ = 1+1+(p−1) = p+1 ≥ 4` | Check true; matches arXiv:2303.02931 Lemma 2.3 | none |
| 0.2 structure, (iii) | `u = 4`, `p = 3`; `ℤ_p²`; `p = 2`, `u = −1` | `q = 3`, `⟨x⟩⋊⟨y³⟩`: `u = 64`, `q = 9`; `[x, x^a y^b] = x^{1−u^b}`; `b²` central | true | none |
| 1.1 Lemmas 3.2, 3.4 | `S` all primes | `(⋄_p)` gives sharp `p`-stability for `L^R_{S_L}/L`; image of `D_{𝔓₁,p}` surjects onto `Gal(L_{w₁}(p)/L_{w₁})`, infinite | matches Ivanov 2017, Lemmas 3.2, 3.4 | none |
| 1.2 localization of `H²` | single `w`; `H = D_𝔓` | finite sum reduces to one `w`; compactness gives one `V`; local term at `𝔓|M` is `H²(H)` | (i)–(iii) hold; Ivanov 2013 Lemma 2.13 is cited at arXiv:2303.02931, proof of Prop. 2.10 | none |
| 1.4 Cor. 3.6 | `S = cs(ℚ(i)/ℚ)`, `p = 3`, primes `5`, `13` | `⟨5⟩ = −5`, `v_3(−6) = 1`; `v_3(12) = 1`; (TC): index divisible by `[L^R_{V,S}(p) : L_V]`, `p^∞` by supplier §3.6 | true | none |
| 1.5 recovery | `p = 3, 5` | domains `S∖S_3`, `S∖S_5` cover `S`; persisting fields `M∩N`, `M∩N(μ_p)` give `(⋄_p)` | true | none |
| 2.1 local correspondence | `σ` inner | `σ_*𝔓 = g𝔓`; Def. 2.5's uniqueness equals distinct `D` on both sides | equivalent to Shimizu Def. 2.5 | none |
| 2.5 densities | `K₁ = ℚ(i)`, `K₂ = ℚ(√2)` | `δ(T₁(K₁K₂)) = 1`, formula would give `2`; `δ_sup > 1/2` forces `[K₁K₂ : K_i] = 1` | matches Lemma 4.2, Prop. 4.3 | none |
| 4.1 Frobenius comparison | `ℚ(i)`, `σ` conj. by `c̃` | `c̃ g c̃⁻¹ ≡ c̃⁻¹ g c̃` on `Γ`; `τ = 1` fails on anticyclotomic line (`−1`) | true; hypothesis stronger than source | C01 |
| 4.2 Lemma 3.4, Prop. 3.5 | `ℚ`, `ℚ(√2)`, `L = ℚ(√2)` | `r_l = 1` both; equal towers, fields differ; rank of intersection `= r_l(K₁∩K₂)` | complex place needed, as stated | none |
| 5.1 Theorem A | `S = ∅`; `ℚ` vs `ℚ(i)`; `S` all | `√5 < 2.24 < (π/4)·16/√24 = 2.565`; `P_{S₁} = P_{S₂}`, degrees `1 ≠ 2`; `L₁∩L₁' = K₁` from `Gal(L₀)×Gal(L₀')` | proof steps 1–4 hold | C03 |
| 5.2 agreement | `S` all primes, `M = K` | `K_S = K̄`; NeukirchUchida §3.4 first bullet | same statement | none |
| 6.1 fullness | `S = {2,3}`; `cs(ℚ(i)/ℚ)` | `D_Q(G_K) ⊆ D_Q(G_ℚ)`, `Gal(K̄/K_S) ⊆ Gal(ℚ̄/ℚ_{p,ℓ})`, intersection trivial | follows from supplier §7.5; CC Thm. 5.1 as stated | none |
| 7.2 completely decomposed | `ℚ(√−3)`, `l = 3`, anticyclotomic | `t_𝔭 = v_3(p²−1) ≥ t` for `p ≡ −1 mod 3^t`; `(1,1,…)` not torsion | identity false, statement true | R04 |
| 7.3 Lemma 1.6–1.7 | `γ` generator, `α = 1+l`, `λ = l` | `γ^l − α^l = α^l((γα⁻¹)^l − 1)`, divisible by `γ − α`; pair `(γ^l, α^l)` not primitive | true | none |
| 7.5 Prop. 1.15 | `T_i` infinite with `i ∈ I''` | `J'_{T_i} ∩ M_J` not f.g., `J⁰` f.g. | step 6 unsupported as written; repairable | R01 |
| 7.6 transport | restriction to `U₁` | `w_L = w_K|_{Γ_{L,0}}`; no `(⋆_l)` over `L` needed | true | none |
| 8.1 Lemma 2.3, Prop. 2.4 | `ℚ_ℓ`, `ℓ ≡ 3 mod 4`, `p = 2` | `u = ℓ`, `u² = ℓ² ≠ 1`; `⟨x, y²⟩` non-abelian | statements match Ivanov 2014; Check false | R03 |
| 8.3 at `l = 2` | `κ` `2`-adic | §0.4 needs `p` odd; `dim H¹(G_F, 𝔽_2) = 2+[F:ℚ_2] ≥ 3` | holds, not stated | R02 |
| 8.4 Dec stabilization | `U₀ ≤ Gal(K_S/K(μ_l̃))` | `χ^{naive} = χ_l` there; stable value equals true set | matches Shimizu Prop. 2.1 | none |
| 9.1 local correspondence | `ℚ`, `S = {3} ∪ T`, `L = ℚ(√−3)` | Frobenius at `pO_L` trivial on anticyclotomic line: rank `≤ 1` | statement true, one clause false | R05 |
| 9.2 Lemma 2.3, Prop. 2.8 | `l = 2`; `Ω₁ = κ̄₁` | index-2 subgroup contains `⟨x², y²⟩`, `u² ∈ 1+8ℤ_2`; `#H¹ = p^{n(d+1)}·#μ_{p^n}` | true | none |
| 9.3–9.4 Theorem B | `S₁ =` primes `≡ 2 mod 3`; Theorem A's sets | density `1/2`; `cs(M(√−3)/ℚ) ∩ S₁ = ∅`; (a)–(c) from §§2.4, 7.7 | matches Thm. 5.1, Cor. 5.2 | R06 |
| 9.5 Thm. 5.8 | `ℚ`, `cs(ℚ(i)/ℚ)` vs `ℚ(i)` | `1/2 + 1 = 3/2 = 2 − 1/2`: strict inequality fails | true | none |
| 9.6 `K_{i,0} = ℚ` | `N = K̃₁K̃₂` or `K_i` | `δ_sup(T₀(N)) = [N:ℚ] δ_sup(T₀ ∩ cs(N/ℚ))`, `cs(N/ℚ) ⊆ cs(K_i/ℚ)` | reduces to §9.3 | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DecompositionGroupsOfNumberFields §§0.3–0.4 | yes | yes | stabilizers, restriction, local groups |
| 0.1 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 0.1 | StableSetsOfPrimes §§3.1, 3.8 | yes | yes | §3.8 with `R = ∅` |
| 0.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 0.2 | ProfiniteProPGroups Layers 7 and 9 | yes | yes | `isDemushkin_marked_of_q_ne_two` at the pin |
| 0.2 | ProfiniteCohomology Layer 11 | yes | yes | heading read |
| 0.3 | LocalFieldsRamification | yes | yes | `tameQuotientEquiv` at the pin |
| 0.3 | ProfiniteProPGroups Layer 2 | yes | yes | |
| 0.4 | DecompositionGroupsOfNumberFields §§2.1–2.3 | yes | yes | |
| 0.4 | LocalGaloisGroups Layers 1, 2 and 4 | yes | yes | headings read |
| 0.5 | LocalFieldsRamification | yes | yes | |
| 1.1 | StableSetsOfPrimes §§1.3–1.4, 3.1, 3.7 | yes | yes | |
| 1.2 | DecompositionGroupsOfNumberFields §2.1 | yes | yes | |
| 1.2 | StableSetsOfPrimes §3.7 | yes | yes | |
| 1.2 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | |
| 1.2 | ProfiniteCohomology Layer 5 | yes | yes | heading read |
| 1.3 | StableSetsOfPrimes §4.3 | yes | yes | (ii), with both stability hypotheses |
| 1.3 | ProfiniteProPGroups Layer 2 | yes | yes | |
| 1.4 | StableSetsOfPrimes §§1.4, 3.6, 3.7 | yes | yes | |
| 1.4 | ProfiniteProPGroups Layer 2 | yes | yes | |
| 1.4 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | |
| 1.5 | StableSetsOfPrimes §§1.3, 1.5 | yes | yes | |
| 2.2 | DecompositionGroupsOfNumberFields §4.2 | yes | yes | |
| 2.2 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 2.4 | StableSetsOfPrimes §0.1 | yes | yes | |
| 2.5 | StableSetsOfPrimes §0.3 | yes | yes | |
| 3.1 | IntegralIwasawaTheory §§2.2, 2.7a | yes | yes | |
| 3.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 3.2 | IntegralIwasawaTheory §2.2 | yes | yes | |
| 3.3 | ProfiniteCohomology Layer 5 | yes | yes | |
| 4.1 | ArithmeticGaloisRepresentations §5.9 | yes | yes | closed sets: upper density `≤ μ(C)` |
| 4.3 | Chebotarev Layers 2 and 10 | yes | yes | headings read |
| 5.1 | StableSetsOfPrimes §0.3 | yes | yes | |
| 6.1 | SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5 | yes, in this pull request | yes | every `S ∋ p, ℓ` |
| 6.1 | ArithmeticGaloisDuality §R02.3.1 | yes | yes | |
| 6.1 | ArithmeticGaloisRepresentations §2.1 | yes | yes | |
| 7.1 | ArithmeticGaloisDuality §§R02.3.1, R02.4.4, R02.7.1–R02.7.2 | yes | yes | |
| 7.1 | IntegralIwasawaTheory §§2.3, 2.4a, 2.6 | yes | yes for the cyclotomic tower | general tower: question |
| 7.1 | PadicMeasuresIwasawaAlgebras §5.2 | yes | yes | |
| 7.1 | ClassFieldTheory Layer 13 | yes | yes | heading read |
| 7.2 | PadicMeasuresIwasawaAlgebras §4.3 | yes | yes | |
| 7.3 | PadicMeasuresIwasawaAlgebras §§4.2–4.3 | yes | yes | |
| 7.5 | PadicMeasuresIwasawaAlgebras §4.2 | yes | yes | |
| 7.7 | ArithmeticGaloisRepresentations §5.9 | yes | yes | |
| 8.1 | ProfiniteProPGroups Layer 9 | yes | yes | |
| 8.1 | ClassFieldTheory §13.1 | yes | yes | `isPrincipal_map_hilbertClassField` |
| 8.2 | DecompositionGroupsOfNumberFields §2.2 | yes | yes | the passage to a Sylow subgroup is its §2.3 |
| 8.3 | ArithmeticGaloisDuality §R02.4.3 | yes | yes | possibly infinite `S` |
| 8.3 | DecompositionGroupsOfNumberFields §§2.1, 4.2 | yes | yes | |
| 8.4 | ArithmeticGaloisDuality §R02.7.1 | yes | yes | |
| 9.2 | ClassFieldTheory Layer 7 | yes | yes | heading read |
| 9.2 | LocalFieldsRamification | yes | yes | |
| 9.3, 9.4, 9.5, 9.6 | StableSetsOfPrimes §0.3 | yes | yes | |

- Source locators checked against the text: 46 (Shimizu 2022 in arXiv:2009.10431v4, every numbered item the README cites in §§1–5; Ivanov 2017 in arXiv:1309.3046v1, Def. 3.1 to Rem. 3.11; Ivanov 2014 in arXiv:1309.2801v1, Thm. 1.1 to Lemma 3.9; Chenevier–Clozel in arXiv:0706.3336v2, Thm. 5.1 and Rem. 5.3; arXiv:2303.02931, Def. 2.2, Lemma 2.3, proof of Prop. 2.10).
- Library declarations opened at the pin: 14, among them `TauCeti.IsDemushkin` and `demushkinRank` (`Topology/Algebra/Group/Profinite/Demushkin/Basic.lean`), `NumberField.Chebotarev.frobeniusPrimeSet`, `NumberField.Set.IsUpperDirichletDensityBound`, `maxUnramifiedOutside`, `galoisGroupS`, `AbsoluteValue.Place.instMulAction`, `isDemushkin_marked_of_q_ne_two`, `FinitePadicExtension`.
- Cross-roadmap citations resolved: 53 rows above, on main or in this pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1131 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9e733795ea9b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` gives five `sorry` warnings and nothing else; each of the five theorems fails `simp`, `rfl`, `infer_instance`, `simp_all` and `exact?`; the eight elaborated types were compared with §§0.2–0.4, 1.5, 5.1 and no binder is lost.
- Downstream use: Theorem A, 8 clauses: number fields → Mathlib; `S_i` → `HeightOneSpectrum`; `M_i/K_i` finite Galois → Mathlib; `cs` → `frobeniusPrimeSet … 1`; `⊂~` → `AlmostSubset`; `G_{K,S}` → `galoisGroupS`; `≃ₜ*` → Mathlib; conclusion → §5.1, in Lean.
- Downstream use: Theorem B (symmetric form), 7 clauses: fields, `S_i`, `G_{K,S}` as above; `P_S` → Conventions; `cs(K_i/ℚ)` → Conventions and StableSetsOfPrimes; `δ_sup > 0` → `IsUpperDirichletDensityBound`; conclusion → §9.4; not in Lean (R06).
- Filed text: none found.

Overlap check: read StableSetsOfPrimes, DecompositionGroupsOfNumberFields, NeukirchUchida (main) and SelfDualAutomorphicRepresentationsWithPrescribedRamification, ArithmeticGaloisDuality (open); nothing shared. StableSetsOfPrimes hands the recognition of decomposition groups in `G_{K,S}` to "the anabelian roadmaps that consume this one"; fullness over `ℚ` is owned by the stacked supplier; `AlmostSubset` is restated in this roadmap's own namespace.

Source independence: 12 passages compared with 5 sources, none shared beyond formulas and standard phrases; largest share Shimizu 2022, 55 of 129 source citations; contents compared with Shimizu 2022: independent (its §1 is Layer 7, §3 is Layers 3–4, §§2, 4, 5 are divided among Layers 2 and 9; the order inside Layer 7 is forced by the needs of §§7.2–7.7).

Research link: Theorem B is Shimizu (2022), Thm. 5.1, Cor. 5.2, Thm. 5.8; Theorem A combines Ivanov (2017), Cor. 3.6, with Ivanov's (2016) stable sets; fullness is Chenevier–Clozel (2009), Thm. 5.1. It extends the Neukirch–Uchida theorem (NeukirchUchida on main). Rests on the sources read.

Scope: mainstream mathematics — Shimizu, J. reine angew. Math. 785 (2022); Ivanov, Mosc. Math. J. 17 (2017) and Manuscripta Math. 144 (2014); Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009). First two verified in Crossref in the earlier round, the others from Shimizu's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- NSW (every cited number), Labute 1967, Thm. 1, and Ivanov 2016 were not opened in this round; Ivanov's 2013 thesis is not available. The statements taken from them were checked only as far as the sources read quote them.
- Ivanov 2017 in arXiv:1309.3046v1 cites Lemma 2.8 and Prop. 2.6 of Ivanov 2016 where the README, through StableSetsOfPrimes, cites Lemma 2.7 and Prop. 2.8; the published numbering was not compared.
- Shimizu 2022 was read in arXiv:2009.10431v4 and Shimizu's preprint in arXiv:2303.02931v2 (the README names v1); the numbering agrees for every item cited, the published pages were not compared.

## Source issues

- **Gap** in Ivanov 2017 at Thm. 3.5, proof, p. 6 of arXiv:1309.3046v1: the source passes to an open subgroup of `H` over a finite extension without showing that it still satisfies the technical condition; it should derive that condition or assume stability at every finite level; affects the proof.
- **Gap** in Shimizu 2022 at Lemma 1.2, p. 7 of arXiv:2009.10431v4: the source says weak Leopoldt is equivalent to vanishing of `H²(Gal(K_S/K_∞), ℚ_l/ℤ_l)` for every `S` containing the primes above `l`; it should restrict the converse to finite `S`, since for `S` all primes the group always vanishes; affects the proof.
- **Error** in Ivanov 2014 at Def. 2.1 and the text after it, p. 4–5 of arXiv:1309.2801v1: the source says a non-abelian Demushkin group of rank two is `ℤ_p ⋊ ℤ_p` with injective character for every `p`; it should exclude, at `p = 2`, the group with inversion action; affects a stated result.

## For the human reviewers

- none
