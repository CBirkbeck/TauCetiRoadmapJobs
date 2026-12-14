<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34373#issuecomment-7712339141 -->
Red team round 1 pass b (claude) of a815dee

Verdict: needs_changes

**Source independence:** 13 passages compared with 8 sources, none shared (longest common run about 11 words, a formula-bound phrase of the definition of `H¹_sc`); largest share kaletha-rigid, 33 of 119 locators; contents compared with kaletha-rigid: independent (its §§3.1, 3.2–3.3, 3.4–5.3 underlie §§1.6, 1.7, 1.8 in the order the *Needs* lines of §1.7 and §1.8 force; the eight layers do not follow its five sections).

**Research link:** The vocabulary is that of Kaletha (2016) on rigid inner forms and the refined local Langlands conjecture, of Hansen–Kaletha–Weinstein (2022) on the Kottwitz conjecture, of Gan–Gross–Prasad (2012), and of the classifications of Arthur (2013) and Mok (2015); README summary, downstream section and these sources as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §1.1 says the isomorphism `Ψ₀(G) ≅ Ψ₀(G')` induced by an inner twist is the same for equivalent inner twists, and it is not

   An implementer who proves §1.1 as written must show that two inner twists in the same class of
   ReductiveGroups §9D.10 induce the same isomorphism of based root data, hence the same identification
   `ᴸG = ᴸG'`; that statement is false, and a consumer who relies on it identifies a parameter of `G'`
   with the wrong parameter of `G`.

   The class of §9D.10 (the addition `additions/inner-twists-over-any-field.md`, first paragraph) allows
   an arbitrary F-isomorphism `f : G' → G''` with `ψ'⁻¹ ∘ f ∘ ψ` inner, and `G'' = G'` is permitted.
   Take `G = G' = G_m` over any F, `ψ = id` and `ψ' = (x ↦ x⁻¹)`. Both are defined over F, so
   `ψ⁻¹σ(ψ) = ψ'⁻¹σ(ψ') = 1`; they are equivalent through `f = ψ'`, because `ψ'⁻¹ ∘ f ∘ ψ = id`. On
   `X^*(G_m) = ℤ` the first induces `+1` and the second `−1`. The same happens for `GL₃` with
   `ψ' = (g ↦ ᵗg⁻¹)`: on `X^*(T) = ℤ³` the two isomorphisms are `(a,b,c) ↦ (a,b,c)` and
   `(a,b,c) ↦ (−c,−b,−a)`, and the two identifications of `ᴸG'` with `GL₃(ℂ) × W_F` differ by the outer
   automorphism, which sends a parameter to its dual. Both sentences are affected: the statement, in the
   first paragraph of §1.1 ("independent of ψ within its class", line 226), and its first bullet
   ("equivalent inner twists induce the same isomorphism", lines 229–230). What is true is weaker: the
   isomorphism is unchanged when ψ is composed with an inner automorphism of `G` or of `G'`, and an
   equivalence `f : (G', ψ) → (G'', ψ')` carries the isomorphism of ψ to that of `ψ'` through `Ψ₀(f)`.
   The later sections already use only this (§2.3 "depends … on the class of ψ" holds, because f sends
   F-parabolics to F-parabolics; §5.2 transports π by `f⁻¹`).

   Smallest repair: in the statement replace "independent of ψ within its class" by "unchanged when ψ
   is replaced by `ψ ∘ Ad(g)`, `g ∈ G_ad(F^sep)`, and compatible with equivalences: for an equivalence
   `f : (G', ψ) → (G'', ψ')` the isomorphism of `ψ'` is `Ψ₀(f)` composed with that of ψ"; and the bullet
   by "an inner automorphism acts trivially on the based root datum, so `ψ` and `ψ ∘ Ad(g)` induce the
   same isomorphism". On the witness: `id` and inversion of `G_m` do not differ by an inner
   automorphism, and `Ψ₀(f) = −1` carries one isomorphism to the other, as the repaired sentence says.
   The pair would also serve as a negative-control Check of §1.1.

One finding (P2), four small corrections and four format notes. The whole README (30 sections), the
whole `Suggested.lean` (a module docstring and an empty namespace), both supplier additions and
`additions.json` were read line by line.

## C01 — §3.2 calls the bijection "compatible with relevance", and relevance of a pair `(ρ, N)` is defined nowhere

§2.4 defines relevance for a homomorphism of a group H into `ᴸG*`; a Weil–Deligne pair is not one, so
the last clause of the statement of §3.2 (line 661) has no meaning as written. The intended notion is
clear and the clause is then true: call `(ρ, N)` `G'`-relevant when every parabolic P of `ᴸG*` with a
Levi subgroup `ᴸM` such that `ρ(W_F) ⊂ ᴸM` and `N ∈ Lie(M̂)` is `G'`-relevant. If `φ(L_F) ⊂ ᴸM` then
`(ρ, N)` lies in `ᴸM`; conversely, if `(ρ, N)` lies in `ᴸM`, the bijection applied to `M` gives a φ'
in `ᴸM` with the same pair, φ' is `Ĝ(ℂ)`-conjugate to φ, and relevance of a parabolic is invariant
under conjugation. Add the one-sentence definition.

## C02 — The essential-temperedness headline in the docstring of `Suggested.lean` drops continuity

The third bullet of the module docstring (lines 22–24) is stated for "a homomorphism of `W_F` into
`ᴸG` over `W_F`", while README §4.2 states it for an L-parameter, which is continuous. Without
continuity it fails: for `G = GL₁` and `F = ℝ` every homomorphism is essentially tempered (`Ĝ_ad` is
trivial), but a homomorphism `φ : W_ℝ → ℂˣ` whose absolute value is a discontinuous homomorphism
`W_ℝ^ab ≅ ℝˣ → ℝ_{>0}` has no continuous a with `a·φ` bounded, since `|a| = |φ|` would be forced.
Write "a continuous homomorphism".

## C03 — The third bullet of §4.1 contradicts the remark of the source it cites, without saying so

§4.1 defines `S♮_φ` as Kaletha does (quotient by the image of `[S_φ ∩ Ĝ_sc]°`) and then proves that
this is `S_φ/(S_φ ∩ Ĝ_der)°` (lines 739–742). The argument is correct (I recomputed it: for `SL₂`
and φ through the torus of `PGL₂(ℂ)` with a character of order 2, the fixed points in `SL₂(ℂ)` are the
torus, the preimage of `S_φ ∩ Ĝ_der` is its normalizer, and the identity components agree). But the
cited page says the opposite: Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13
(kaletha-rigid-isocrystals lines 580–582) alerts the reader that the two groups differ slightly when
`Z(G)` is not connected. A reader who opens the locator finds the README at odds with it. Say, as
§1.8 does for Corollary 5.4, that this departs from the remark on that page and why.

## C04 — The definition of §1.3 allows elements b that belong to no extended pure inner twist; the source asks for decent b

§1.3 takes any basic `b ∈ G(F^nr)` (line 277), where Hansen–Kaletha–Weinstein, §2.2, p. 9 (hkw-kottwitz
lines 356–358) take a decent basic one. The difference is harmless for the stated results but a reader
should know it: for `G = GL₂` over `ℚ_p` and `b = [[1,1],[0,1]]`, b is basic (σ-conjugate to 1 by
Lang's theorem, as in the `G_m` Check), yet no pair `(G', ψ)` with `ψ⁻¹σ(ψ) = Ad(b)` exists, because
ψ is defined over some `F_n`, which forces `Ad(bⁿ) = 1`. The classification by `B(G)_basic` is
unaffected (every basic class has a decent representative, which the fourth bullet uses). A sentence
or a Check with this b would record that triples exist only for b whose norm to some `F_n` is central.

## N01 — ReductiveGroups §9D.10 has a second adder

An open revision of ReductiveGroups adds a different unit under the id 9D.10 (unitary groups of
Hermitian spaces). The second to merge renumbers its addition and its citations. The unit of this
package carries the next free id of Layer 9D on main (the layer ends at `### 9D.9`), in the form of
that layer's last unit; nothing else follows from this.

## N02 — "cited by locator alone" is a note about the sourcing, not about the mathematics

The phrase stands in §7.1 (line 980), §7.2 (line 1022) and the References (line 1273). In the two
statements a reader needs only "Arthur, *The endoscopic classification*, §1.4"; the References entry
may keep the explanation of which text the page numbers refer to.

## N03 — "both copies of `SL₂(ℂ)`" in §6.1 presumes F nonarchimedean

For archimedean F, `L_F = W_F` and there is one copy (line 916). "algebraic on each `SL₂(ℂ)` factor"
covers both cases.

## N04 — A suggested Check for §1.1

The witness of R01 (`G_m` with the identity and inversion, or `GL₃` with transpose-inverse) is the
plausible wrong reading of "class" and would pin the convention.

## Questions for the author

- AL.4.1.3 (ii) rests on Flicker's paragraph after the Theorem on p. 297, which I read
  (flicker-twisted-tensors lines 113–134): it derives continuation and the absence of zeros on
  `Re(s) = 1` from Theorems 4.1 and 5.1 of a paper of Shahidi, in one sentence and without checking
  their hypotheses for the unitary group. I did not read Shahidi's paper, so I raise no finding. Are
  those two theorems stated for quasi-split groups that are not split? If they assume a split group,
  the unit's source line would be more secure with a primary locator for the quasi-split case beside
  Flicker's remark. The statement (ii) itself is the standard one and I have no doubt of its truth.
- §1.9 uses the map κ of BunGAndNewtonStrata §1.11 for `λ_b`, and §5.3 (c) compares with the
  characters `⟨[x_iso], −⟩` of Kaletha's duality (3.6). I could not determine from the texts whether
  the two normalizations agree or differ by inversion; the `GL₂` Check of §1.9 fixes this roadmap's
  own convention (`κ = 1`, identity character), which is enough for the definitions.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, norm | `ℚ₃`, `Art(3)`; `W_ℝ`: 2, j, 2j | `q^{deg}` = 3 vs `|3| = 1/3`; `|N|` = 4, 1, 4 | consistent with `weilDegreeAbelianization_weilArtinMap` (degree = normalized valuation) and Haines §4 (`val(Φ) = −1`, `|w| = q^{val}`) | none |
| 0.2 `Ad(d(w)) e = ‖w‖ e` | q = 3; opposite diagonal | `diag(√3,1/√3) e diag(1/√3,√3) = 3e`; opposite gives `e/3` | holds | none |
| 0.3 not a direct product | `U(1)` of `ℂ/ℝ` | `j z j⁻¹ = z⁻¹ ≠ z` | holds | none |
| 0.4 independence of K | `K ⊂ K'`, kernel `Gal(K'/K)` | unipotent part maps to 1, lies in a finite group, so is 1 | holds | none |
| 1.1 independence in the class | `G_m`: id, inversion; `GL₃`: id, transpose-inverse | `+1` vs `−1` on `X^*`; `(a,b,c)` vs `(−c,−b,−a)` | fails | R01 |
| 1.2 isomorphisms `(f, g)` | general | `σ(f) = ψ₂ Ad(z₂ σ(g) z₁⁻¹) ψ₁⁻¹ = f` iff `z₂ = g z₁ σ(g)⁻¹` mod centre | consistent | none |
| 1.2 Checks | `GL₂`, `SL₂`, `PGL₂` p-adic; `U(1)/ℝ` | `H¹` = 1, 1, ℤ/2; ℤ/2 | hold | none |
| 1.3 conjugators in `G(F̆)` | `G_m/ℚ₃`, b = 1, 4 | `N_{F_n/F}(gσ(g)⁻¹) = 1 ≠ 4ⁿ` | Check holds | none |
| 1.3 existence of ψ | `GL₂`, `b = [[1,1],[0,1]]` | basic, `bⁿ` never central | no triple; classification unaffected | C04 |
| 1.3 automorphisms | `(f, g)` | `σ(ψ(g)) = ψ(bσ(g)b⁻¹) = ψ(g)` | `ψ(g) ∈ G'(F)` | none |
| 1.4 algebraic cocycles | `G_m/ℝ`, `ν = z^m` | `x(j)σ(x(j)) = |x(j)|² > 0 = (−1)^m` forces m even; class μ has `ν = z^{2μ}` | matches `X_*(G_m)_Γ = ℤ` | none |
| 1.4 redundancy of the second condition | any `(ν, x)` | `x(w)σ(ν(z))x(w)⁻¹ = ν(σz)` follows from the cocycle law | harmless | none |
| 1.4 `GL₂/ℝ` class | `b = (zI, J)` | `J σ(J) = J² = −I = ν(−1)`; `J_b(ℝ) = {g : J ḡ J⁻¹ = g} = ℍˣ` | holds | none |
| 1.6 `H²(Γ, u_{E/F,n})` | p-adic | cokernel of `[E:F]` on `ℤ/n` = `ℤ/(n,[E:F])` | holds; limit `ℤ̂` | none |
| 1.6 `Hom(u, μ₂)^Γ` | p-adic, ℝ | norm = `[E:F]` = 0 on `ℤ/2` for even degree: `ℤ/2` | holds | none |
| 1.6 `F = ℂ` | `E = ℂ` | `u_{ℂ/ℂ,n} = μ_n/μ_n = 1`, `u = 1`, `H² = 0`, `W = u` | holds | none |
| 1.7 split torus | `Z = μ_n ⊂ G_m`, p-adic | `Hom(u,Z)^Γ = ℤ/n → H²(Γ,μ_n) → Br[n]` injective, `H¹(F,G_m) = 0`: trivial | holds (Proposition 3.5) | none |
| 1.7 `SL₂/ℝ`, `Z = μ₂` | fibres over `Hom(u,μ₂)^Γ = ℤ/2` | `H¹(ℝ,SL₂) = 1` and 2 classes over `SU(2)`: 3 classes | matches the Check of 1.8 | none |
| 1.7 `GL₂` p-adic, `Z = μ₂` | `Z(Ĝ̄)⁺ = μ₂ × ℂˣ` | 2 classes, onto `H¹(PGL₂ × G_m) = ℤ/2` | bijective, as Corollary 3.8 | none |
| 1.8 torsion = kernel of norm | `Ȳ/IY` | torsion y: `ky ∈ IY`, `N(ky) = 0`, Ȳ torsion-free; conversely `Ȳ^N/IȲ = Ĥ⁻¹`, `IȲ/IY` finite | holds (Fact 4.1) | none |
| 1.8 left kernel | `SU(2)`, `Z = 1`; `SL₂/ℝ`, `Z = μ₂`; `U(1)/ℝ` | 2 classes against trivial `Z(Ĝ)`; 3 classes onto 2 characters, norm `z² = 1`; `{±1}` against `ℤ/2` | README's reading holds; Corollary 5.4 as printed does not | source issue |
| 1.9 | `GL₂` slope 1/2; `PGL₂` | κ = sum of slopes = 1 (BunGAndNewtonStrata §1.11); `μ₂` | consistent | none |
| 2.2 | `GL₂`; quasi-split `U₃` | `(g,w) ∈ P` forces `wJ = J`; `P̂_{α₁}` not stable | holds | none |
| 2.3 λ-construction | Galois-stable J | orbit sum keeps `⟨α,λ⟩ = 0` on J, `> 0` off J | holds | none |
| 2.3/2.4 Checks | `D^×`, `GL₂` | only `ᴸG` relevant; torus parameter not relevant | hold | none |
| 3.1 Checks | `GL₁`; unipotent Frobenius; `logNormUnipotent` | characters; excluded; excluded | hold | none |
| 3.2 bijection | principal parameter of `GLₙ`; q = 3, n = 2 | exponents `(n−1)/2 − j`; twist of `special n` (`r e_i = ω^i e_i`, `N e_i = e_{i+1}`) by `ω^{−(n−1)/2}`; `Ad(ρ(Fr))N = 3N` | agrees with the pin and with Gross–Reeder Proposition 2.2 (geometric Fr, inverse diagonal) | none |
| 3.2 semisimplicity | φ(w), φ(d(w)) commute | product of commuting semisimples | equivalent conditions | none |
| 3.2 relevance clause | pairs `(ρ,N)` | undefined notion | true once defined | C01 |
| 3.2 comparison | ExceptionalThetaCorrespondencesForG2 §0.7; LanglandsParameterStacks §1.13 | `r_LP(Fr) = diag(√3,1/√3)`; geometric σ gives `q⁻¹N` | agree | none |
| 4.1 (c) | `SL₂`, order-2 torus parameter | fixed points torus, preimage normalizer, same identity component | README right | C03 |
| 4.1 Checks | Klein four in `PGL₂(ℂ)`; `GL₂`, `Z = μ₂`; `PGL₃`, `SL₃` | `(ℤ/2)²`, `Q₈`; `Ĝ̄ = SL₂ × ℂˣ → GL₂`, kernel `±(1,1)`, `S⁺ = μ₂ × ℂˣ`; `μ₃`, 1 | hold | none |
| 4.1 discreteness | torus; `χ₁ ⊕ χ₂` | `S_φ/Z = 1`; contains `T̂/ℂˣ` | holds | none |
| 4.2 theorem | `GL₁`; `U(1)/ℝ`; discontinuous character of `W_ℝ` | twist by `χ⁻¹`; all parameters `(z/z̄)^μ` bounded; no continuous twist | true for continuous φ, false without | C02 |
| 4.2 route | `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` | finite kernel, proper: preimage of a relatively compact set is relatively compact | sound | none |
| 5.1 | `SL₂` | `t²a`: `Fˣ/Fˣ²` = 4, 2, 1 | holds | none |
| 5.3 `GLₙ` surjectivity | `ρ ⊕ ρ'` in `GL₄` | `S_φ = (ℂˣ)²`, `(S_φ ∩ SL₄)° = {ab = 1}`, scalars map by `z²` onto `ℂˣ`; in general `μ_n → μ_g` onto | holds | none |
| 5.3 types over ℝ | `U(1,1)`, `PGL₂`, `U(2,1)` discrete series | pure: 4 = `|(ℤ/2)²|`, 2 = 2, 8 = 8; type (a): 3 of 4 | bijective (b), injective (a) | none |
| 6.1 | principal Arthur parameter | Weyl element of the second `SL₂` conjugates `d` to `d⁻¹` and commutes with `ψ(L_F)` | holds | none |
| 6.2 | split `SO₂` | χ vs `χ⁻¹`, equal iff `χ² = 1` | holds | none |
| 7.1 strings | exponents of one μ | largest e gives `b = 2e+1` | unique | none |
| 7.2 parity | `1 ⊠ ν_{2n}`; `(1 ⊠ ν_{2n−1}) ⊞ 1`; `SO₃`; split and quasi-split `SO₂`; `m = 1` unitary | `(+1)(−1)^{2n−1} = −1`; two orthogonal of multiplicity one; `2χ` in, `χ ⊞ χ'` out; `χ ⊞ χ⁻¹`, `2χ`, `1 ⊞ η`; `χ|_{𝔸_F} = 1` iff `As⁺` | hold; unitary rule equals Mok's `η = (−1)^{N−1}κ` | none |
| 7.3 split place | `v = ww̄` | `μ^c_w = μ_w̄`, so `ψ_w̄ ≅ ψ_w^∨` | holds | none |
| ReductiveGroups §9D.10 composition | ψ, η | `(ηψ)⁻¹σ(ηψ) = Ad(ψ⁻¹(c_η)) Ad(c_ψ)` | formula right | none |
| §9D.10 quasi-split uniqueness | fibre of `H¹(G*_ad) → H¹(Aut G*)` | image of `Out(G*)(F)`, trivial when `Aut(F) → Out(F)` is onto | sound | none |
| §9D.10 test | `SL_p`, `t ∉ F^p`, F separably closed | needs `s^p t = 1`, s purely inseparable, not in F | holds | none |
| §AL.4.1.3 (i) | inert, m = 1, 2, α = (2,3) | `(1−2X)(1−3X)(1−6X²)·(1+2X)(1+3X)(1−6X²) = (1−4X²)(1−6X²)²(1−9X²)`; block `[[0,±α_i],[±α_j,0]]` has `1 − α_iα_jX²` | holds | none |
| §AL.4.1.3 representation | `(1,w)(g,h)(1,w)⁻¹ = (h,g)` | `swap(g⊗h)swap = h⊗g`, `(±swap)² = 1` | a representation | none |
| §AL.4.1.3 twist | inert, split | `χ_w(ϖ_v) = −1` negates `α_i`, keeps `α_iα_j`; `χ_wχ_w̄(ϖ_v) = 1` | exchanges the signs | none |
| §AL.4.1.3 (iii) | bounds | `|α_i| < q_v`, `|α_iα_j| < q_v²`, `|a_ib_j| < q_v` | factors finite and nonzero at 1 | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ClassFieldTheory Layer 9 | yes | yes | the local Weil group |
| 0.3 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 | yes | yes | *langlands-dual-group*, *galois-action-on-dual-group* (`galoisActionOnPoints_finite`), *l-group* (`WeilLGroup`, finite form with coordinate algebra) |
| 0.4 | ReductiveGroups §4.1 | yes | yes | Jordan decomposition |
| 1.1 | ReductiveGroups §9D.10 | addition of this package | yes | not on main; see N01 |
| 1.1 | ReductiveGroups §7.2 | yes | yes | absolute root datum with Galois action |
| 1.1 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 | yes | yes | *dual-based-root-datum*, *l-group-change-of-pinning* |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | profinite Γ on a discrete group, twisting; no characteristic hypothesis |
| 1.2 | ReductiveGroups §9D.10 | addition | yes | |
| 1.3 | BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44 | yes | yes | both characteristics; §1.44 for connected centre |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | *steinberg-quasi-split* covers henselian L with algebraically closed residue field, so `F^nr` |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.2 | yes | yes | §1.2 is characteristic 0, enough for ℝ and ℂ |
| 1.4 | ReductiveGroupsPartII §RG2.1.5; ReductiveGroups §4.3 | yes | yes | `π₁(G)`; tori |
| 1.6 | ArithmeticGaloisDuality §R02.1.2, §R02.1.5, §R02.4.2 | yes | yes | Tate's inverse-limit theorem (countable towers; the index system of u has a cofinal sequence); Schreier classification with automorphisms by `Z¹`; archimedean local terms |
| 1.6 | ClassFieldTheory Layers 5, 8; ProfiniteCohomology Layer 7; ReductiveGroups §9D.1 | yes | yes | local duality, local existence, Shapiro, multiplicative type |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9, §1.11 | yes | yes | §1.9 (b): fundamental torus, characteristic 0 |
| 1.7 | ReductiveGroups §9D.10 | addition | yes | |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11 | yes | yes | |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | *Unbalanced cochain products* |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *dual-centre-and-fundamental-group*, *dual-isogenies-and-products* |
| 1.9 | BunGAndNewtonStrata §1.11, §1.18; EndoscopicTransferAndUnitaryTraceComparison §1.11; ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §9D.1 | yes | yes | `X^*(Z(Ĝ)^I) = π₁(G)_I` is stated in RG2.5.2 |
| 2.1 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §7.3 | yes | yes | `LLevi` |
| 2.2 | FlagVarieties §3.1, §3.2 | yes | yes | over an algebraically closed field, applied to Ĝ over ℂ |
| 2.2 | ReductiveGroups §7.3; ReductiveGroupsPartII §RG2.5.1 | yes | yes | |
| 2.3 | FlagVarieties §2.2, §3.1 | yes | yes | |
| 2.3 | ReductiveGroups §7.1, §7.2, §7.3 | yes | yes | §7.3: every parabolic k-subgroup is `P_G(λ)` |
| 2.3 | ModularCurves §0.5 | yes | yes | effective descent |
| 3.1 | LanglandsParameterStacks §0.1 | yes | yes | section equivalence |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | §2.1 Jacobson–Morozov in the group and conjugacy of triples, over ℂ |
| 3.3 | ReductiveGroupsPartII §RG2.5.2; LanglandsParameterStacks §0.1 | yes | yes | |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5; ReductiveGroupsPartII §RG2.5.2 | yes | yes | |
| 4.2 | ReductiveGroupsPartII §RG2.5.2; ReductiveGroups §4.3 | yes | yes | |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | *whittaker-functionals*, quasi-split G |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes | `HasWhittakerModel` on the globalizations, for a maximal unipotent of a real reductive group |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | yes | yes | relative root groups |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4; AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | `IrrAdmissible` |
| 6.2 | ReductiveGroups §9B.6 | yes | yes | orthogonal groups |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | yes | yes | |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4, §AL.3.7.2 | yes | yes | |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | yes | yes | type by the pole of `∧²` or `Sym²` |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | addition of this package | yes | not on main; AL.4.1 ends at `#### AL.4.1.2` |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | *classical-llc-normalization* owns `rec` |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | `recGL`, commutes with contragredients |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, §§11.0g–11.0h | yes | yes | |
| ReductiveGroups §9D.10 (addition) | ReductiveGroups §§9D.3–9D.5, 9D.8, Layer 7 | yes | yes | |
| ReductiveGroups §9D.10 (addition) | SchemeAndStackFoundations §§1.13–1.16; ModularCurves §0.5 | yes | yes | both already suppliers of §9D.8 |
| AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (addition) | §AL.4.1.1, §AL.4.1.2, §AL.3.3.8, §AL.3.6.1, §AL.3.6.3 | yes | yes | simple pole of the partial `L^S(s, π × π^∨)` is in AL.3.6.3 |
| AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 (addition) | ReductiveGroupsPartII §RG2.5.2 | yes | yes | already a supplier of AL.4.1.1 |

The agreement Checks cite ExceptionalThetaCorrespondencesForG2 §§0.7–0.8, ModularityAndLanglandsExtensions
§§3.8, 3.13, LanglandsParameterStacks §§0.2, 1.13 and EndoscopicTransferAndUnitaryTraceComparison §11.0e;
each exists and says what the Check compares with (in particular `r_LP` of §0.7 is
`φ(w, diag(|w|^{−1/2}, |w|^{1/2}))` with `|w| = q^{−deg w}`, which is `φ(w, d(w))`).

Dependency check:

```
depcheck: 24 roadmaps, 108 edges, 0 problem(s)
```

## Verified sound

- Read: 30 README sections, the Conventions, scope and supplier contracts; the module docstring of
  `Suggested.lean` (0 declarations); 2 supplier additions and `additions.json`.
- Headline theorems (README Summary): the Weil–Deligne form (§3.2), the cohomology of u (§1.6),
  essential temperedness (§4.2). None is stated in `Suggested.lean`; the docstring names each and
  what it lacks. At the pins there is no dual group, L-group or group u (the pins have
  `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.WeilDeligneParameter`,
  `TauCeti.ClassFieldTheory.IsBoundedParameter`, `continuousCohomology`, `TauCeti.zHat`,
  `TauCeti.NormTorus.diagonalRootsOfUnity`, all opened), so nothing statable is missing; the `GLₙ`
  special cases would be stand-ins, as the docstring says. No padding: the file declares nothing.
- Pinned declarations opened and compared with what the README says of them: 14
  (`weilArtinMap`, `weilDegreeAbelianization_weilArtinMap`, `localWeilArtinEquiv` with its `CharZero`
  variable, `WeilDeligneParameter` with `conj_N : r w * N * r w⁻¹ = q ^ deg w • N`,
  `IsFrobeniusSemisimple`, `LocalWeilDeligneParameter`, `special`, `IsBoundedParameter`,
  `logNormUnipotent`, `WeilGroupReal.normHom`, `PointTopology.instTopologicalSpaceWithConv`,
  `HopfAlgebra.Point.jordanDecomposition`, `zHat`, `NormTorus.diagonalRootsOfUnity`).
- Locators verified against the texts: 44 (kaletha-rigid 20, mok-unitary 7, kottwitz-bg-all-fields 6,
  haines-stable-bernstein 3, gross-reeder 2, kaletha-rigid-isocrystals 2, hkw-kottwitz 1,
  fargues-scholze 1, arthur-unipotent-conjectures 1, flicker-twisted-tensors 1).
- Checks tested: 47 (the table above); one statement fails (R01), no Check is false.
- Sibling citations checked: 47 rows above, all resolved on main or to an addition of this package.
- Ownership: no roadmap on main states inner twists over an arbitrary field (EndoscopicTransferAndUnitaryTraceComparison
  §1.6 is characteristic 0, and is cited as the special case), rigid inner twists, the archimedean
  Kottwitz set, Whittaker data as conjugacy classes, or the signed Asai pole dichotomy
  (TwistedAutomorphicDescents and GanGrossPrasadUnitaryGroups ask AutomorphicLFunctionsAndLocalFactors
  for it; none states it). This was checked by object on main. Of the open pull requests only the
  revision of ReductiveGroups named in N01 was read: ownership against the other open pull requests
  was not checked.
- Additions: §9D.10 follows `### 9D.9` in form and id; §AL.4.1.3 follows `#### AL.4.1.2` in form
  (statement, hypotheses, Checks, source, needs) and id; neither carries a record line or a gap; each
  source it cites has its locator in this README.
- Policy: no `set_option`, no `lemma` declaration, no pull-request number, no machine path, every
  section has a locator.

## Not verifiable

- Borel's sections (§3, §8, §10): the source is waived; cited by locator only.
- Arthur's outline and monograph §1.4, Gan–Gross–Prasad's page numbers, Dillery §3 and §7.1,
  Hansen–Kaletha–Weinstein §2.3, p. 12, Kaletha §5.5–§5.6, Kottwitz Definition 10.2, p. 48: not opened
  in this pass (time), so no remark rests on them.
- Shahidi's theorems behind Flicker's paragraph (the first question above): text not read.
- The printed page numbers: for the arXiv sources the page markers of the extraction agree with the
  printed numbers where a running foot is visible (kaletha-rigid pp. 10, 15–18, 33–34, 41;
  mok-unitary p. 36; hkw-kottwitz p. 9; fargues-scholze p. 278); for arthur-unipotent-conjectures
  the journal numbering is offset by 11 from the markers and the README's pp. 24–26 agree with it.

Source independence: 13 passages compared with 8 sources, none shared (longest common run about 11 words, a formula-bound phrase of the definition of `H¹_sc`); largest share kaletha-rigid, 33 of 119 locators; contents compared with kaletha-rigid: independent (its §§3.1, 3.2–3.3, 3.4–5.3 underlie §§1.6, 1.7, 1.8 in the order the *Needs* lines of §1.7 and §1.8 force; the eight layers do not follow its five sections).

Research link: The vocabulary is that of Kaletha (2016) on rigid inner forms and the refined local Langlands conjecture, of Hansen–Kaletha–Weinstein (2022) on the Kottwitz conjecture, of Gan–Gross–Prasad (2012), and of the classifications of Arthur (2013) and Mok (2015); README summary, downstream section and these sources as read.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the pairing of `H¹(u → W, Z → G)` with `π₀(Z(Ĝ̄)⁺)` has trivial left kernel for every F; it should be trivial on `H¹_sc`, the left kernel on `H¹` being the image of `H¹(F, G_sc)`, nontrivial for `SU(2)` over ℝ; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of `S_φ` by the image of `[S_φ ∩ Ĝ_sc]°` differs slightly from `S_φ/[S_φ ∩ Ĝ_der]°` when `Z(G)` is disconnected; it should say they coincide, the preimage of `S_φ ∩ Ĝ_der` and the fixed points having the same identity component; affects nothing.

## For the human reviewers

- Scope: the subject is the standard vocabulary of the local and global Langlands programme, with refereed sources (kaletha-rigid, mok-unitary, ggp, gross-reeder, hkw-kottwitz); nothing to flag.
- Licence: gross-reeder and arthur-endoscopic-classification are read from their authors' pages (`sources.toml`); Arthur's page numbers are those of his outline, and monograph §1.4 is cited without its text.
- Not tested: borel-corvallis is waived and cited by section in eight statements (§§0.4, 2.1–2.4, 3.1, 4.2); they were checked mathematically, not against the text.
- The README corrects Kaletha's Corollary 5.4 (§1.8, lines 449–453) and, without saying so, his remark on `S♮_φ` (§4.1); I recomputed both, but a specialist may wish to confirm before the corrections are published.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a815dee9516527e8739216fac1ec71149bcca6cb", "job": "RT-LanglandsParametersAndPacketsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
