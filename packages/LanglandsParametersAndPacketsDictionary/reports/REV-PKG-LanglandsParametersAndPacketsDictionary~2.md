<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34373#issuecomment-7711051477 -->
Review (claude) of a815dee

Verdict: accepted

**Source independence:** 13 passages compared with 10 sources, none shared beyond formulas and definitions that can be written in one way (the longest, the twist of G by the image of `z₁` in §1.8, about 11 words); largest share kaletha-rigid, 34 of about 96 locators; contents compared with kaletha-rigid: independent (§§1.6–1.8 follow its §§3–4 in the order their needs lines force, 1.7 on 1.6 and 1.8 on 1.7; the eight layers correspond to no run of its sections). Borel's text could not be read.

**Research link:** Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) states the refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture; Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015). Rests on the README's Summary and Downstream consumers and on the sources read (kaletha-rigid §5.4, hkw-kottwitz §2.1, mok-unitary §§2.3–2.5).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: both findings of the first round are repaired, the eight small corrections and two format notes are applied or settled, and the passages the repairs changed hold under recomputation and against the sources at their locators. The fifteen sampled targets agree with their sources, the Lean file elaborates with no output, and the dependency check reports no problem. There are four small corrections and one format note, none blocking.

## Repairs of the first round, finding by finding

- **F01 (the refined conjecture over `ℝ`, §5.3): repaired.** The bullet now reads: for tempered φ the conjecture "asks for a bijective enhancement of type (b) over `ℝ` and over p-adic F … of type (d) over every local field of characteristic 0 … of type (c) over p-adic F … of type (a) it asks for a bijection over p-adic F and for an injection, which need not be surjective, over `ℝ`". I read each locator: Kaletha (1.1), p. 1, is for the quasi-split group alone, an injection, a bijection for p-adic F (`kaletha-rigid` line 38); diagram (1.2), p. 3, is "bijective both in the real and in the p-adic case" (lines 115–117); the top arrow of (5.7), p. 41, is a bijection (line 1995); `kaletha-rigid-isocrystals` §4, p. 13, asks for a bijection onto the `λ`-isotypic irreducible algebraic representations of `S♮_φ` (lines 582–584), and that paper works over p-adic fields (line 185), so restricting type (c) to p-adic F is right; Gan–Gross–Prasad §9, desideratum (2), p. 31 (`ggp` lines 1130–1132).
- **F02 (part (ii) of the unit AL.4.1.3): repaired.** Part (ii) now says that both partial Asai functions "continue meromorphically to ℂ and have no zero on the line `Re(s)=1`", takes this for `As⁺` from Flicker, p. 297, and derives `As⁻` by the twist by χ with `χ|_(𝔸_F^×)=ω_(E/F)`. I read Flicker at the locator (`flicker-twisted-tensors` lines 114–132): the paragraph after the Theorem identifies the twisted tensor representation (the swap acting by `x⊗y ↦ y⊗x`, the sign `+`) with the adjoint action on the unipotent radical of the Siegel parabolic of `GL(2n,ℂ) ⋊ Gal(E/F)`, and states continuation and the absence of zeros on `Re s = 1` for the partial product outside V. The twist identity and the removed factors are recomputed in the table. The README's supplier paragraph and References carry the same locator, as the rule on sources of additions asks.
- **C01: repaired** ("Kaletha, (3.5), p. 13"; `kaletha-rigid` line 599 follows the marker of p. 13).
- **C02: repaired** (type (a) is now a map "from the packet `Π_φ(G*)` of the quasi-split group to `Irr(S̄_φ)`").
- **C03: repaired.** The definition of `Ȳ_{+,tor}` now gives the torsion of `X_*(S/Z)/I·X_*(S)` for tori (Fact 4.1, p. 17) and, for reductive G, the limit over maximal tori along Lemma 4.2 of the colimit over E of the norm kernel on `X_*(S/Z)/X_*(S_sc)` modulo `I·(X_*(S)/X_*(S_sc))`; this is what `kaletha-rigid` lines 788–798 and 825–829 say.
- **C04: repaired** (the citations stand at the definition; the equivalence reads "Prove, by the route below").
- **C05: repaired** (§§7.1, 7.2 and the References say that §1.4 of the monograph is cited by locator alone).
- **C06: settled, not re-raised.** The unit carries the next free id of Layer 9D on main (the layer ends at 9D.9 and the supplier's README does not mention 9D.10). The open revision of ReductiveGroups still adds a different "9D.10 Unitary groups of Hermitian spaces" at its head: the second to merge renumbers its addition and its citations.
- **C07: repaired** ("as in Gross–Reeder and Haines"; both checked again, below).
- **C08: repaired** (the bullet of §1.8 now says that it departs from the wording of Corollary 5.4; `kaletha-rigid` lines 1601–1605).
- **N01, N02: applied.**

The repaired pattern of C08 (a statement of the README that contradicts a sentence of its source, without saying so) occurs once more, in §4.1: C03 below. The repaired pattern of C01 (a locator one passage off) occurs twice more: C01 below.

## C01 — Two locators point at the start of a section, not at the passage that carries the statement

In §0.2 the embedding `ι_F : w ↦ (w, d(w))` is cited to "Haines, §4, p. 9, and Remark 4.0.2, p. 10". Haines' §4 defines the Weil–Deligne group and the norm (p. 9) and the remark compares the two forms; the embedding with `diag(|w|^{1/2}, |w|^{−1/2})` stands in §5.1, p. 10 (`haines-stable-bernstein` lines 408–410). In §6.1 the local Arthur parameters, `Ψ⁺(G)` and `φ_ψ` are cited to "Mok, §2.2, p. 10", which is the page where §2.2 begins with L-parameters; the A-parameters and `Ψ⁺` are at (2.2.9), p. 14, and `φ_ψ` at (2.2.10), p. 15 (`mok-unitary` lines 547–579). A reader who opens the pages given finds neither formula. Write "Haines, §4, p. 9, and §5.1, p. 10" and "Mok, §2.2, (2.2.9)–(2.2.10), pp. 14–15", in the README and in the two locator fields of the manifest.

## C02 — §1.5 cites, for the archimedean definition, a paper that treats p-adic fields only

§1.5 defines extended pure inner twists over `ℝ` and `ℂ` and gives "(Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 12; Kottwitz, §2.6, p. 9)". Kaletha's paper fixes F to be a p-adic field throughout (its §2; `kaletha-rigid-isocrystals` line 185), and its p. 12 defines the pair `(ψ, x_iso)` for such F. The archimedean definition is the roadmap's own transposition, with Kottwitz's algebraic cocycles of `W_F` in place of the isocrystal gerbe, and it is correct (table). Say so: "the archimedean analogue of the definition of Kaletha, … §4, p. 12, with the algebraic 1-cocycles of Kottwitz, §§2.3–2.6", and adjust the manifest's `cited_for` entry for that work.

## C03 — The bullet of §4.1 that identifies the two forms of `S♮_φ` contradicts a remark of the source it cites, and does not say so

§4.1 proves that the image of `[S_φ ∩ Ĝ_sc]°` is `(S_φ ∩ Ĝ_der)°`, so that `S♮_φ = S_φ/(S_φ ∩ Ĝ_der)°`. The argument is right: on the identity component of the preimage B of `S_φ ∩ Ĝ_der` in `Ĝ_sc`, each map `x ↦ x⁻¹·Ad(φ(w))(x)` is continuous with values in the finite kernel and equals 1 at 1, so `B° ⊂` the fixed points, and `B → S_φ ∩ Ĝ_der` is onto with finite kernel, so it carries `B°` onto the identity component. I tested it on `SL₂` (Ĝ = `PGL₂`) with the Klein-four parameter (both identity components trivial), the trivial parameter (both `PGL₂`) and the image generated by `diag(1, −1)` (both the torus). But the page cited for (c), Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13, alerts the reader that for disconnected `Z(G)` the group is "slightly different" from `S_φ/[S_φ ∩ Ĝ_der]°` (`kaletha-rigid-isocrystals` lines 580–582). A reader who compares will think the README wrong. Add one clause, as §1.8 does for Corollary 5.4: the bullet departs from that remark, and the two quotients coincide by the argument given.

## C04 — The agreement Check of §7.2 with ModularityAndLanglandsExtensions §3.8 names a larger set than the discrete parameters

The Check says "The multiplicity-free self-dual parameters with the determinant condition are the discrete parameters of ModularityAndLanglandsExtensions §3.8". Read with §7.1's own words (self-dual means in `Ψ̃(N)`), this includes `μ ⊞ μ^∨` for a non-self-dual cuspidal μ of `GLₙ` and split `SO_{2n}` (multiplicity free, self-dual, determinant `ω_μ ω_μ⁻¹ = 1`), and `(χ ⊠ ν₁) ⊞ (χ' ⊠ ν₁)` for `SO₃`, which the Check two lines above excludes from `Ψ(G)`; neither is discrete in §3.8, which asks every constituent to be self-dual of the parity of Ĝ. What is meant is `Ψ₂(G)`, and for it the agreement holds: I compared the two definitions clause by clause (constituents self-dual, distinct, parity `type(μ)·(−1)^{b−1}` equal to that of Ĝ, determinant condition). Write "The parameters of `Ψ₂(G)` are the discrete parameters of …".

## N01 — In §4.2 "its image in `Ĝ_ad(ℂ)`" should name the `W_F`-coordinate

"Essentially tempered if its image in `Ĝ_ad(ℂ)` is relatively compact" is meant of the `Ĝ(ℂ)`-coordinate of `φ(W_F)`, as the Summary says; read of `φ(L_F)` it would exclude the principal parameter of `GLₙ`, which the last Check of the section calls tempered. Say "the image of that coordinate".

## Questions for the author

- The continuation and nonvanishing of part (ii) of AL.4.1.3 are attributed by Flicker (p. 297) and by Mok (§2.5, p. 36) to theorems of Shahidi that neither states with hypotheses; the repair report says that the paper they name treats split groups. I did not read Shahidi's papers. Is there a primary statement for the Siegel parabolic of the quasi-split unitary group that can be cited beside Flicker's?
- §§2.1–2.3 still rest, for the definitions of parabolic and Levi subgroups of the L-group, on Borel §3 alone, which is cited by locator. Arthur's 1989 article, §6, p. 37, defines a parabolic subset of the L-group as a normalizer of a parabolic of the identity component; would it serve as a second, readable locator for §2.1?

## Verified sound

**Elaboration.** `lake env lean` on `packages/LanglandsParametersAndPacketsDictionary/Suggested.lean` at the pins: exit code 0, no output. The file declares nothing, so there is no `sorry`, no warning, no declaration for the one-tactic probe or for the `#check` comparison, and no padding. Its three imports exist at the pins (`Mathlib/RepresentationTheory/Homological/ContCohomology/Basic.lean`, `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`, `TauCeti/Topology/Algebra/Group/Profinite/ZHat/Basic.lean`). No `set_option`, no sorry'd data.

**Headline theorems** (from the Summary): the Weil–Deligne form (§3.2), the cohomology of u (§1.6), essential temperedness (§4.2). Each is named in the module docstring as not statable with the carrier it lacks. The reasons hold at the pins: ReductiveGroupsPartII §§RG2.5.1–RG2.5.2 are README-only on main, and `TauCeti.NormTorus.diagonalRootsOfUnity` (`TauCeti/Algebra/AlgebraicGroup/NormTorus/Basic.lean`) is one level of u as an abstract subgroup, with no Galois action or transition maps. The `GLₙ` cases are declined as stand-ins, as the rule asks.

**Dependency check.** Output: `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. Every supplier named is on main and none is on the list of roadmaps never to be cited.

**Library declarations opened at the pin** (name and file): `TauCeti.ClassFieldTheory.WeilGroup`, `weilToAbsolute`, `weilDegree`, `weilDegree_eq_ofAdd_one_iff`, `ker_weilDegree` in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`; `weilArtinMap`, `weilDegreeAbelianization_weilArtinMap` in `.../WeilGroup/ArtinMap.lean`; `localWeilArtinEquiv` in `.../WeilGroup/Reciprocity.lean` (under `[CharZero K]`, as the README says); `WeilGroupReal`, `WeilGroupComplex`, `WeilGroupReal.j`, `includeComplex`, `normHom` in `.../WeilGroup/Archimedean/Basic.lean`; `IsBoundedParameter` (compact closure of the range in `GL (Fin n) ℂ`) and `WeilGroupReal.logNormUnipotent` in `.../WeilGroup/BoundedParameter.lean`; `TauCeti.WeilDeligneParameter` (fields `isOpen_ker` and `conj_N : r w * N * r w⁻¹ = q ^ deg w • N`) and `IsFrobeniusSemisimple` (elements of nonzero degree act semisimply; inertia acts through a finite group by `isOpen_ker`, so over `ℂ` this is the README's condition) in `TauCeti/RepresentationTheory/WeilDeligne/Basic.lean`; `LocalWeilDeligneParameter` in `.../WeilDeligne/Local/Basic.lean`; `WeilDeligneParameter.special` (`r(w)eᵢ = ω(w)^i eᵢ`, `N eᵢ = e_{i+1}`) in `.../WeilDeligne/Special.lean`; `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `pointsMulEquiv` in `TauCeti/Algebra/AlgebraicGroup/SpecialLinear/Basic.lean`; `HopfAlgebra.Point.jordanDecomposition`, `isSemisimple_isUnipotent_unique` in `TauCeti/Algebra/AlgebraicGroup/Representation/JordanDecomposition/Basic.lean`; `TauCeti.PointTopology.instTopologicalSpaceWithConv` in `TauCeti/Topology/Algebra/PointTopology/Basic.lean` and `isTopologicalGroup` (under `[IsTopologicalSemiring R]`) in `.../PointTopology/Group.lean`; `TauCeti.zHat` in `TauCeti/Topology/Algebra/Group/Profinite/ZHat/Basic.lean`. Mathlib: `SemidirectProduct`, `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom`, `TopologicalAbelianization`, `continuousCohomology`.

**Backticked names of the roadmap's own:** none; proposed names are in prose, and every backticked identifier is a library declaration or a name of another roadmap found where cited (`WeilLGroup`, `LLevi`, `galoisActionOnPoints_finite` in ReductiveGroupsPartII §§RG2.5.1–RG2.5.2; `recGL`, `IrrAdmissible`, `HasWhittakerModel` in AutomorphicFormsOnReductiveGroups §§2.4–2.6).

**Sampled sources** (the fifteen targets of the sample; what I read at the locator).

- 0.2: Haines §4, p. 9: geometric Frobenius has valuation −1, `|w| = q^{val w}`, `W_F ⋉ ℂ` with `wzw⁻¹ = |w|z`; Remark 4.0.2, p. 10. Agrees, including the sign. The embedding itself is in §5.1 (C01).
- 1.1: Kaletha p. 2: an inner twist identifies the L-groups (lines 57–61). Agrees.
- 1.3: Hansen–Kaletha–Weinstein §2.1–2.2, pp. 9–10: `ψ : G*_{F^nr} → G_{F^nr}` with `ψ⁻¹σ(ψ) = Ad(b*)`, b decent basic, `G_b(F)` as σ-centralizer in `G(F̆)`; Kaletha *isocrystals* §3.1, pp. 5–6, and §4, p. 12; Kottwitz §1.3.3, p. 3 (the kernel of the Newton map is the image of `H¹(F, G)`). Agree.
- 1.5: Kottwitz §2.6, p. 9 (`J_b`, and `J_b(F)` the stabilizer of b), §2.7 (classes with trivial Newton point are `H¹`). Agree. Kaletha's p. 12 is p-adic (C02).
- 1.8: Kaletha §3.4, pp. 15–16; §4.1, Fact 4.1, Lemma 4.2, pp. 16–18; Theorem 4.8, p. 24; Lemmas 4.9–4.10, pp. 25–26; Theorem 4.11, p. 26; Proposition 5.3, p. 33; Corollary 5.4, p. 34. Agree, with the departure the README now records.
- 2.3: Haines p. 9 (relevance as the third condition, automatic for quasi-split G); Arthur 1989, §6, printed pp. 37–38 (relevance when G is not quasi-split; no relevance for ψ). Agree. Borel §3 not readable.
- 2.4: Haines p. 9; Kaletha §5.5, p. 44, and p. 42 (the packet is empty exactly when φ is not relevant). Agree.
- 3.2: Gross–Reeder Lemma 2.1, p. 9 (`e = N ∈ 𝔥(q⁻¹)`), Proposition 2.2, p. 10 (`ρ(Fr) = φ(Fr)·φ(diag(q^{−1/2}, q^{1/2}))`, for a complex group with identity component `G°`, `G°`-conjugacy). Agrees with `ρ(w) = φ(w, d(w))` for their geometric Fr.
- 3.3: Fargues–Scholze Definition VIII.1.1, p. 278: sections of `Ĝ(Λ) ⋊ W_E → W_E` as condensed groups, with Λ relatively discrete. Agrees ("for the relatively discrete variant").
- 4.2: Arthur's outline §1, p. 3 (parameters of bounded image). Agrees for the definition; the equivalence is the roadmap's own (table).
- 5.2: Haines Conjecture 4.0.1 and the line after it, p. 9; Kaletha §5.4, pp. 41–42; Gan–Gross–Prasad §9, pp. 30–31. Agree.
- 6.1: Arthur 1989, §6, pp. 37–38; Arthur's outline §1, pp. 3–5 (`φ_ψ`, `Ψ⁺`); Mok (2.2.9)–(2.2.10), pp. 14–15. Agree (page of Mok: C01).
- 7.1: Mok §2.3, pp. 15–17 (simple, formal, conjugate self-dual, elliptic parameters), (2.3.6), p. 18. Agrees.
- 7.2: Mok (2.1.6), p. 8, (2.1.9), p. 9; Definitions 2.4.3, 2.4.5 and Remark 2.4.6, pp. 23–24 (parity `δ(−1)^{m−1}` of μ, `δ(−1)^{m+n}` of `μ ⊠ ν_n`, factorization through `ξ_{χ_κ}` when it equals `κ(−1)^{N−1}`); (2.5.9) and Theorem 2.5.4(a), pp. 35–36 (`η = (−1)^{N−1}κ`; conjugate orthogonal when `η = 1`). Agrees with the README's rule.
- 7.3: Mok §2.3, pp. 18–19 (localization into `Ψ⁺_v`; at a split place `ψ_w̄ = ψ_w^∨`); Arthur's outline §2, p. 6. Agree.

Also read: Kaletha (1.1), (1.2), pp. 1–3; Corollary 3.8 and its remark, p. 15; (5.7), p. 41; Kaletha *isocrystals* p. 13; Gross–Reeder §2.1; Gan–Gross–Prasad desiderata (1)–(3), p. 31; Flicker pp. 295–297; Kottwitz §§2.3–2.7, pp. 8–9.

**Adversarial table** (the sampled targets, the headlines, every passage a repair changed, and the targets the remarks touch).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, norm and characters | `ℚ₃`, `x = 3`; Haines (4.0.4) | `deg Art(3) = 1`, `‖Art(3)‖ = 3`, `\|3\|_F = 1/3`; arithmetic: `χ∘Art⁻¹(Fr_arith) = χ(ϖ) = z`; Haines: `φ_ξ(Φ_geom) = ξ(ϖ)`, so `z⁻¹` at `Fr_arith` | holds | none |
| 0.2 `Ad(η(d(w)))dη(e) = ‖w‖dη(e)` | `q = 3`; opposite d | `diag(√3, 1/√3)·e·diag(1/√3, √3) = 3e`; opposite `e/3` | holds | C01 (locator) |
| 1.1 identification of L-groups | `U(1)` vs `GL₁`; `GL₂` vs `D^×` | Γ acts by `−1` on `X^*(U(1))`, trivially on `X^*(GL₁)`: not inner; `σ(ψ) = ψ∘inner` gives the same map of `Ψ₀`, equivariant | holds | none |
| 1.3 conjugators in `G(F̆)` | `G_m/ℚ₃`, `b₁ = 1`, `b₂ = 4` | `v(4) = 0`, same class of `B(G_m) = ℤ`; in `F_n`: `N(gσ(g)⁻¹) = 1 ≠ 4ⁿ` | holds; control separates `F̆` from `F^nr` | none |
| 1.3 descent of f | `f = ψ₂Ad(g)ψ₁⁻¹` | `σ(f) = ψ₂Ad(b₂σ(g)b₁⁻¹)ψ₁⁻¹ = ψ₂Ad(g)ψ₁⁻¹` | holds | none |
| 1.4 / 1.5 archimedean cocycles | `G_m/ℝ`, `ν = z^m`; `GL₂/ℝ`, `x(j) = J`; `F = ℂ` | `x(j)σ(x(j)) = \|x(j)\|² > 0 = (−1)^m`: m even, class `m/2 ∈ ℤ`; `J·J̄ = −I = ν(−1)`, `x(jz) = J z̄ = x(z̄)x(j)`, stabilizer `{g : JḡJ⁻¹ = g} = ℍˣ`; over `ℂ`, `Ad(ν(z)) = id` forces ν central | holds | C02 (citation) |
| 1.5 pure = Newton point 0 | `U(1)/ℝ` | `X_*(T)_Γ = ℤ/2`, norm `1 + σ = 0`: Newton map 0, `B = H¹ = ℤ/2` | holds | none |
| 1.8 `Ȳ_{+,tor}` (repaired) | `SL₂` p-adic, `Z = μ₂`; `SU(2)/ℝ`, `Z = 1`; `U(1)/ℝ`, `Z = 1` | `X_*(S/μ₂)/X_*(S_sc) = ℤ/2`, 2 classes; `X_*(S)/X_*(S_sc) = 0`, `H¹_sc` a point; `Y = ℤ`, `IY = 2ℤ`, norm 0: `ℤ/2` | agrees with the Checks of §§1.7–1.8 | none |
| 1.8 left kernel (repaired clause) | `SU(2)/ℝ`, `Z = 1`; `SL₂/ℝ`, `Z = μ₂`; `U(1)/ℝ` | `\|H¹\| = 2`, `Z(PGL₂(ℂ)) = 1`: both classes pair trivially; 3 classes onto 2 characters of `μ₂` (norm `z·z = 1`); `Z(Ĝ̄)⁺ = {±1}`, norm image `z·z⁻¹ = 1`, perfect | README right, corollary's wording not | none |
| 2.3 relevance | `D^×`; quasi-split `U(3)`; cocharacter route | split rank mod centre 0: no proper F-parabolic; stable J are `∅` and `{α₁, α₂}`; with an F-Borel the naive Galois action preserves the simple roots, so the orbit sum of λ keeps `⟨α, λ⟩ = 0` on J and `> 0` off J | holds | none |
| 2.4 relevant homomorphisms | `D^×`: torus-valued φ; irreducible φ | `T̂ × W_F` is a Levi of `B̂ × W_F`, not relevant; only `ᴸG` has a Levi containing an irreducible image | holds | none |
| 3.2 bijection | Gross–Reeder's Fr geometric; `GLₙ` principal; `q = 3`, `n = 2` | `d(Fr_geom) = diag(q^{−1/2}, q^{1/2})`; `Ad(ρ(Fr_geom))N = q⁻¹N = ‖Fr_geom‖N`; exponents `{(n−1)/2 − j} = {i − (n−1)/2}`, and in `special n`, `r(w)Nr(w)⁻¹eᵢ = ω^{i+1}ω^{−i}e_{i+1}`; `Ad(diag(√3, 1/√3))E₁₂ = 3E₁₂` | holds | none |
| 3.3 coefficient-general parameters | `Λ = ℂ`; `Λ = ℚ_ℓ` tame unipotent; Λ finite over `ℚ_ℓ` | no small subgroups: finite on inertia; `[[1, t_ℓ],[0,1]]` infinite on inertia, `diag(q,1)`-conjugation gives `τ ↦ τ^q`; compact image lies in a lattice | holds | none |
| 4.1 `S♮_φ` two forms | `SL₂`: Klein four; trivial φ; image `⟨diag(1,−1)⟩` | identity components `1 = 1`; `PGL₂ = PGL₂`; torus = torus | holds; source remark differs | C03 |
| 4.2 equivalence (headline) | `GL₁`; `χ‖·‖^s ⊕ χ‖·‖^{−s}`; nonsplit torus; route | twist by `φ⁻¹`; ratio `‖·‖^{2s}` unbounded in `PGL₂`; `Ĝ_ad = 1`; positive part lifts through `X_*(Z°) ⊗ ℝ ≅ X_*(Ĝ/Ĝ_der) ⊗ ℝ` equivariantly, and `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` has finite kernel, so preimages of relatively compact sets are relatively compact | holds both ways | N01 |
| 5.2 packets | `SL₂` Klein four; `D^×` | sizes 4 and 1, so `LL(t, ·)` not injective; torus parameters not relevant, packets empty | holds | none |
| 5.3 bullet (repaired), types (a), (b) over `ℝ` | `U(1)` of `ℂ/ℝ`; quasi-split `U(2,1)`, discrete φ | 2 pure twists, `π₀(S_φ) = {±1}`: bijective; `S_φ = (ℤ/2)³`, `S̄_φ = (ℤ/2)²` with 4 characters against 3 discrete series: injective, not onto; over the four pure forms `1 + 3 + 3 + 1 = 8 = \|(ℤ/2)³\|` | (a) injection, (b) bijection, as stated | none |
| 5.3 type (a) source (repaired) | `SL₂` Klein four, `Z = μ₂` | `\|Π_φ\| = 5 > 4 = \|Irr(S̄_φ)\|`, `\|Π_φ(SL₂)\| = 4` | injection only from `Π_φ(G*)` | none |
| 6.1 `φ_ψ` | principal Arthur parameter of `GLₙ` | `⊕‖·‖^{(n−1)/2−j}`, stable under inversion of the exponents | holds | C01 (locator) |
| 7.1 strings | `μ ⊠ ν_b` | exponents `(b−1)/2 − j`, largest e, length `2e + 1 = b` | holds | none |
| 7.2 membership | `SO_{2n+1}`: `1 ⊠ ν_{2n}`, `(1 ⊠ ν_{2n−1}) ⊞ 1`; `Sp_{2n}`: `μ ⊞ μ^∨ ⊞ 1`; `SO₃`: `2(χ ⊠ ν₁)`, `(χ ⊠ ν₁) ⊞ (χ' ⊠ ν₁)` | `(+)(−1)^{2n−1} = −`: in; two orthogonal of multiplicity 1: out; determinant `ω_μω_μ⁻¹ = 1`: in, not elliptic; even multiplicity: in, not discrete; out | holds | none |
| 7.2 unitary parity (after N01) | μ from `U(m)` with sign δ, `μ ⊠ ν_n`, `N = mn` | `δ(−1)^{m−1}(−1)^{n−1}` must equal `κ(−1)^{N−1}`: `κ = δ(−1)^{N−m−n+1}`, Mok's (2.4.8) | agrees | none |
| 7.2 Check with §3.8 | `μ ⊞ μ^∨`, split `SO_{2n}` | multiplicity free, self-dual, determinant 1, in `Ψ(G)`; not elliptic, not in §3.8 | wording too wide | C04 |
| 7.3 localization | `ψ = χ`; complementary series `β ∈ (0, 1/2)` | `χ_v∘Art⁻¹`, uniformizer to arithmetic Frobenius as in SR.5.2; `‖·‖^β ⊕ ‖·‖^{−β}` unbounded, symmetric in the sign of β | holds | none |
| AL.4.1.3 inert factor | `e_i ⊗ e_j ↦ ±α_j e_j ⊗ e_i` | diagonal `1 ∓ α_iX`; block `[[0, ±α_i],[±α_j, 0]]`: `1 − α_iα_jX²`; product over both signs `∏_{i,j}(1 − α_iα_jX²)` | holds | none |
| AL.4.1.3 twist (repaired) | inert v, `α = (2, 3)`, `χ_w(ϖ_v) = −1`; split v | `As⁺(μ ⊗ χ)`: `(1 + 2X)(1 + 3X)(1 − 6X²)`, which is `As⁻(μ)`; split: `χ_w(ϖ)χ_w̄(ϖ) = ω(ϖ_v) = 1` | `L_v(μ ⊗ χ, As^±) = L_v(μ, As^∓)` | none |
| AL.4.1.3 removed factors (repaired) | inert, `\|α_i\| < q_v`; pairs `\|α_iα_j\| < q_v²`; split `\|a_ib_j\| < q_v` (AL.3.3.8 with `q_w = q_v²`) | `\|α_i q_v^{−s}\| < 1`, `\|α_iα_j q_v^{−2s}\| < 1`, `\|a_ib_j q_v^{−s}\| < 1` on `Re s ≥ 1`; a factor `1/P` has no zero | holomorphic and nonzero on `Re s ≥ 1` | none |
| AL.4.1.3 (iii) from (ii) | `m = 1`, `χ\|_{𝔸_F^×} = 1` | orders at 1: `ζ_F^S`: −1; `L^S(ω_{E/F})`: 0; sum −1, the order of `ζ_E^S` | exactly one simple pole | none |
| AL.4.1.3 Check 3 | `α = (2, 3)` | `(1−2X)(1−3X)(1−6X²)(1+2X)(1+3X)(1−6X²) = (1−4X²)(1−9X²)(1−6X²)²` | holds | none |
| 9D.10 composition; test in characteristic p | `c_{η∘ψ}(σ)`; `SL_p`, `diag(t, 1, …, 1)`, `t ∉ F^p` | `ψ⁻¹η⁻¹σ(η)σ(ψ) = ψ⁻¹(c_η(σ))·c_ψ(σ)`; a scalar s with `s^p t = 1` would give `t ∈ F^p` | holds | none |

For the targets no repair touched and outside the sample (§§0.1, 0.3, 0.4, 1.2, 1.6, 1.7, 1.9, 2.1, 2.2, 3.1, 5.1, 6.2) I rely on the first round's rows, each of which carries computed values; I recomputed those that a repair or a remark of this round touches.

**Supplier citations of the changed sections and of the two additions** (resolved on main at its present head).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | Tate–Nakayama for tori |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.9 | yes | yes | abelianization, fundamental torus |
| 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | yes | yes | read: over `ℝ` the fibre over 0 is the image of `H¹(ℝ, G_sc)` and the image is the annihilator of the norm |
| 1.8 | ArithmeticGaloisDuality §R02.1.5 | yes | yes | heading: continuous extensions and unbalanced products |
| 1.8 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *dual-centre-and-fundamental-group*, *dual-isogenies-and-products* found by label |
| 4.2 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | as above |
| 4.2 | ReductiveGroups §4.3 | yes | yes | heading: tori |
| 5.3 | (none outside this roadmap) | — | — | needs line cites §§4.1, 5.1, 5.2, 1.9 only |
| 7.1 | AutomorphicFormsOnReductiveGroups §§3.2, 4.2 | yes | yes | headings |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.R.4 | yes | yes | heading: `GLₙ` isobaric sums |
| 7.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | read: unramified components almost everywhere determine the cuspidal constituents with multiplicities and norm twists |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | yes | yes | read: exactly one of the two poles |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | in the package's addition | yes | (i)–(iii) as cited |
| AL.4.1.3 (addition) | AL.4.1.1 | yes | yes | read: Euler factor of a class in the Frobenius coset |
| AL.4.1.3 (addition) | AL.4.1.2 | yes | yes | read: convergence only, which is all that is taken from it |
| AL.4.1.3 (addition) | AL.3.3.8 | yes | yes | read: `q^{−1/2} < \|α_i\| < q^{1/2}` at unramified places |
| AL.4.1.3 (addition) | AL.3.6.1, AL.3.6.3 | yes | yes | read: simple pole of the partial `L^S(s, π × π^∨)` at 1; no zeros on `Re s ≥ 1` |
| AL.4.1.3 (addition) | ReductiveGroupsPartII RG2.5.2 | yes | yes | L-group of a restriction of scalars |
| 9D.10 (addition) | ReductiveGroups §§9D.3–9D.5, 9D.8, Layer 7 | yes | yes | headings on main; unit unchanged since the first round, which read them |
| 9D.10 (addition) | SchemeAndStackFoundations §§1.13–1.16 | yes | yes | headings: torsors, contracted products and twisting |
| 9D.10 (addition) | ModularCurves §0.5 | yes | yes | heading: effective descent |
| 0.1 | ClassFieldTheory Layer 9 | yes | yes | heading: the local Weil group |
| 0.3 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 | yes | yes | *langlands-dual-group*, *galois-action-on-dual-group*, *l-group* found by label; the Layer 0 example cites the check *galoisAction_unitary* of §RG2.5.1, found |
| 0.4 | ReductiveGroups §4.1 | yes | yes | heading: Jordan decomposition |
| 1.1 | ReductiveGroups §9D.10 | in the package's addition | yes | `### 9D.9` is the last unit of Layer 9D on main; the unit states inner twists over any field, their classes and the quasi-split inner form |
| 1.1 | ReductiveGroups §7.2 | yes | yes | read: root datum with Galois action for non-split groups |
| 1.1 | ReductiveGroupsPartII §RG2.5.1, §RG2.5.2 | yes | yes | *dual-based-root-datum*, *l-group-change-of-pinning* found by label |
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | heading: Galois cohomology with coefficients in a crossed module |
| 1.2 | ReductiveGroups §9D.10 | in the package's addition | yes | as for 1.1 |
| 1.3 | BunGAndNewtonStrata §§0.6, 1.11, 1.12, 1.13, 1.18, 1.44 | yes | yes | headings: `B(G)`, classification by both invariants, decent representatives, σ-centralizer, basic class, basic classes and adjoint torsors; §§1.13, 1.18, 1.44 read |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 | yes | yes | *steinberg-quasi-split* found by label |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.2 | yes | yes | headings; §1.2 is Tate–Nakayama for tori |
| 1.4 | ReductiveGroupsPartII §RG2.1.5 | yes | yes | read: `π₁(G) = X_*(T)/Q^∨` with its Galois action |
| 1.4 | ReductiveGroups §4.3 | yes | yes | heading: tori |
| 1.6 | ArithmeticGaloisDuality §§R02.1.2, R02.1.5, R02.4.2 | yes | yes | read: Tate's inverse-limit theorem in §R02.1.2; real and complex local terms in §R02.4.2; §R02.1.5 by heading |
| 1.6 | ClassFieldTheory Layers 5, 8 | yes | yes | headings: local invariant and duality; local existence |
| 1.6 | ProfiniteCohomology Layer 7 | yes | yes | heading: coinduced modules and Shapiro's lemma |
| 1.6 | ReductiveGroups §9D.1 | yes | yes | heading: groups of multiplicative type over a base |
| 1.7 | EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.9, 1.11 | yes | yes | headings; §1.9 holds the abelianization comparisons, §1.11 Kottwitz's map |
| 1.7 | ReductiveGroups §9D.10 | in the package's addition | yes | as for 1.1 |
| 1.9 | BunGAndNewtonStrata §§1.11, 1.18 | yes | yes | as for 1.3 |
| 1.9 | EndoscopicTransferAndUnitaryTraceComparison §1.11 | yes | yes | Kottwitz's map and the duality |
| 1.9 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *dual-centre-and-fundamental-group* found by label |
| 1.9 | ReductiveGroups §9D.1 | yes | yes | as for 1.6 |
| 2.1 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *l-group-levi-subgroup* found by label |
| 2.1 | ReductiveGroups §7.3 | yes | yes | heading: parabolic subgroup schemes and Levi decompositions |
| 2.2 | FlagVarieties §§3.1, 3.2 | yes | yes | read: existence and uniqueness of the standard representative; pointwise self-normalization |
| 2.2 | ReductiveGroups §7.3 | yes | yes | as for 2.1 |
| 2.2 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | *galois-action-on-dual-group* found by label |
| 2.3 | FlagVarieties §§2.2, 3.1 | yes | yes | read: the order isomorphism between subsets of simple roots and subgroups containing B (§2.2 itself rests on a gap token it has on main) |
| 2.3 | ReductiveGroups §§7.1, 7.2, 7.3 | yes | yes | headings; §7.2 as for 1.1 |
| 2.3 | ReductiveGroupsPartII §RG2.5.1 | yes | yes | the duality of simple roots and coroots, *dual-based-root-datum* |
| 2.3 | ModularCurves §0.5 | yes | yes | read: descent of closed subschemes along an affine, flat and surjective morphism |
| 3.1 | LanglandsParameterStacks §0.1 | yes | yes | read: crossed cocycles and lifts to the semidirect product |
| 3.1 | ExceptionalThetaCorrespondencesForG2 §0.7 | yes | yes | heading: complex local parameters; cited by the agreement Check only |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | heading: `sl₂`-triples |
| 3.2 | ExceptionalThetaCorrespondencesForG2 §0.7 | yes | yes | cited by the Check on the conversion only |
| 3.2 | LanglandsParameterStacks §1.13 | yes | yes | heading: Weil–Deligne parameters |
| 3.3 | LanglandsParameterStacks §§0.1, 0.2 | yes | yes | §0.1 read; §0.2 heading: condensed L-parameters |
| 3.3 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | *l-group* found by label |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | yes | yes | headings: closed subgroups, quotients, identity component and component group |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 | yes | yes | both labels found |
| 4.1 | ExceptionalThetaCorrespondencesForG2 §0.8 | yes | yes | heading: raw and fixed-split component groups; agreement Check only |
| 4.1 | ModularityAndLanglandsExtensions §3.13 | yes | yes | heading: extended parameters `(ϱ, χ_ϱ)`; agreement Check only |
| 4.2 | ExceptionalThetaCorrespondencesForG2 §0.7 | yes | yes | agreement Check only |
| 5.1 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes | read: *whittaker-functionals* |
| 5.1 | AutomorphicFormsOnReductiveGroups §§2.6–2.7 | yes | yes | read: `HasWhittakerModel` on the globalizations of §2.7 |
| 5.1 | ReductiveGroupsPartII §RG2.1.2 | yes | yes | read: root subgroups of a torus |
| 5.2 | SmoothRepresentationsOfLocalGroups SR.0.4 | yes | yes | heading: admissibility, characters, duals, coefficients and the centre |
| 5.2 | AutomorphicFormsOnReductiveGroups §2.4 | yes | yes | heading: temperedness, discrete series and Langlands quotients |
| 5.3 | ModularityAndLanglandsExtensions §3.13; ExceptionalThetaCorrespondencesForG2 §0.8 | yes | yes | agreement Checks only, as for 4.1 |
| 6.1 | SmoothRepresentationsOfLocalGroups SR.5.2; AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | read: SR.5.2 owns `rec` for `GLₙ`; §2.5 constructs `recGL` |
| 6.2 | ReductiveGroups §9B.6 | yes | yes | heading: orthogonal groups of a quadratic module |
| 7.2 | ModularityAndLanglandsExtensions §3.8; EndoscopicTransferAndUnitaryTraceComparison §11.0e | yes | yes | headings: discrete global Arthur parameters; quasi-split unitary global classification; agreement Check only |
| 7.3 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes | yes | as for 6.1 |
| 7.3 | AutomorphicFormsOnReductiveGroups §2.5 | yes | yes | as for 6.1 |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e, 11.0g–11.0h | yes | yes | read: the local and global classifications, unitary and symplectic or orthogonal |

The other cross-roadmap citations of the README were resolved again at their headings on main and all exist: ClassFieldTheory Layers 5, 8, 9; ProfiniteCohomology Layer 7; BunGAndNewtonStrata §§0.6, 1.11–1.13, 1.18, 1.44; FlagVarieties §§2.2, 3.1, 3.2; ReductiveGroups §§3.1, 3.3, 3.5, 4.1, 7.1–7.3, 9B.6, 9D.1; ReductiveGroupsPartII §§RG2.1.1, RG2.1.2, RG2.1.5, RG2.5.1; LanglandsParameterStacks §§0.1, 0.2, 1.13; NilpotentOrbits Layer 2; SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.3, SR.5.2; AutomorphicFormsOnReductiveGroups §§2.4–2.7; ExceptionalThetaCorrespondencesForG2 §§0.7–0.8; ModularityAndLanglandsExtensions §§3.8, 3.13; EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.6, 11.0d–11.0e, 11.0g–11.0h.

**The two additions as supplier sections.** Each carries the next free id of its layer or group on main (`### 9D.9` and `#### AL.4.1.2` are the last units; neither supplier's README mentions 9D.10 or AL.4.1.3), has the form of the last unit there, no record line and no gap. AL.4.1.3 cites its two sources with locators that the README of this roadmap gives in the same words (Flicker, the paragraph after the Theorem on p. 297; Mok §2.5, (2.5.9), pp. 35–36, Theorem 2.5.4(a)). No roadmap on main or at an open head states the Asai dichotomy or inner twists over an arbitrary field.

**Duplication audit by object.** Weil groups, Artin map, Weil–Deligne parameters of `GLₙ`, boundedness, Jordan decomposition and the point topology are Tau Ceti's and are cited, not restated. Dual group and L-group: ReductiveGroupsPartII. Nonabelian `H¹`, Tate–Nakayama and Kottwitz's map: EndoscopicTransferAndUnitaryTraceComparison. `B(G)` over nonarchimedean fields: BunGAndNewtonStrata. I searched main for the objects this roadmap owns: "rigid inner twist" is defined nowhere (three roadmaps cite Kaletha's paper for other statements); "extended pure inner twist" and `S♮` are used, undefined, in EndoscopicTransferAndUnitaryTraceComparison §11 and GanGrossPrasadUnitaryGroups, the latter with the derived-group form that §4.1 proves equal; the narrower forms in ExceptionalThetaCorrespondencesForG2 §§0.7–0.8 and ModularityAndLanglandsExtensions §§3.8, 3.13 are compared in Checks. The open pull requests whose files I was given are on other subjects; a search of their heads for rigid and extended pure inner twists and for AL.4.1.3 found no second owner. Two adders of one id: the open revision of ReductiveGroups and this package both add a 9D.10; the second to merge renumbers its addition and its citations.

Overlap check: read LocalLanglandsCorrespondenceForG2, ExcursionOperatorsAndSpectralActionPartII, EndoscopicTransferAndUnitaryTraceComparison, GanGrossPrasadUnitaryGroups; complex parameters of split groups over p-adic fields: ExceptionalThetaCorrespondencesForG2 §0.7 owns the split case and this roadmap the general one, with an agreement Check; inner twists in characteristic 0: EndoscopicTransferAndUnitaryTraceComparison §1.6, over any field: ReductiveGroups §9D.10; `B(G)` and `J_b`: BunGAndNewtonStrata; unitary packets and their pairings: EndoscopicTransferAndUnitaryTraceComparison §§11.2–11.4; nothing else shared.

**Completeness.** Eight layers, each with its dependencies; every target has a needs line and a locator or a route of its own; no layer is named after a source. No machine path, pull-request number or process word in the README, the Lean file or the additions.

Downstream use: the refined conjecture for a rigid inner twist (Kaletha's diagram (5.7), named in §5.3), 9 clauses: local field of characteristic 0 → Conventions; quasi-split `G*` and finite central Z → §1.7; Whittaker datum → §5.1; tempered φ → §§3.1, 4.2; `π₀(S⁺_φ)` → §4.1(d); rigid inner twists and their classes → §1.7; `Irr(G_t(F))` → SR.0.4, AutomorphicFormsOnReductiveGroups §2.4; central character → §§1.8–1.9; bijective Whittaker-normalized enhancement → §§5.2–5.3.

Downstream use: the datum of the Kottwitz conjecture (Hansen–Kaletha–Weinstein §2.1, named under Downstream consumers), 6 clauses: basic b → §1.3, BunGAndNewtonStrata §1.18; `G_b` → BunGAndNewtonStrata §1.13; discrete φ → §4.1; `S_φ` → §4.1; `λ_b` → §1.9; `Irr(S_φ, λ_b)` → §5.3(c) with `S♮_φ = S_φ`.

Downstream use: a discrete global Arthur parameter of a quasi-split unitary group with its localizations (Mok §§2.3–2.4, named in Layer 7), 6 clauses: formal parameters → §7.1; conjugate self-duality → §7.1; sign of a constituent → §7.2 with AutomorphicLFunctionsAndLocalFactors §AL.4.1.3; κ and the L-embedding → §7.2; ellipticity → §7.1; localization in `Ψ⁺` → §§7.3, 6.1. None of the three is statable in Lean at the pins, for the reason the docstring gives (no L-group carrier), so no trial statement was written.

Source independence: 13 passages compared with 10 sources, none shared beyond formulas and definitions that can be written in one way (the longest, the twist of G by the image of `z₁` in §1.8, about 11 words); largest share kaletha-rigid, 34 of about 96 locators; contents compared with kaletha-rigid: independent (§§1.6–1.8 follow its §§3–4 in the order their needs lines force, 1.7 on 1.6 and 1.8 on 1.7; the eight layers correspond to no run of its sections). Borel's text could not be read.

Research link: Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) states the refined local Langlands conjecture and Hansen–Kaletha–Weinstein (2022) the Kottwitz conjecture; Layer 7 is the parameter formalism of Arthur (2013) and Mok (2015). Rests on the README's Summary and Downstream consumers and on the sources read (kaletha-rigid §5.4, hkw-kottwitz §2.1, mok-unitary §§2.3–2.5).

## Not verifiable

- Borel, *Automorphic L-functions*, §§3, 8, 10: cited by locator alone (settled as waived). It is the only source of §2.2 and the first of §§0.4, 2.1, 2.3, 2.4, 3.1 and 4.2. Those statements were checked by computation and against Haines, Kaletha and Arthur where they overlap.
- Arthur's monograph, §1.4: cited by locator alone; the definitions of §§7.1–7.2 were checked against Mok §§2.3–2.4.
- Shahidi's theorems behind part (ii) of AL.4.1.3: not read; the statement was read in Flicker and in Mok (see the first question).
- Dillery, Lust–Stevens, Jiang–Zhang: cited for scope and downstream use only; not opened.
- Kottwitz, Definition 10.2, Proposition 10.4, §11.5, §13.4 (§1.4, outside the sample): not reread this round.

Automatic checks set aside as false positives: the lead that ReductiveGroups §9D.10 is defined only by an open revision, which would then have to merge first (the id cited is this package's own addition; the open revision's 9D.10 is a different section); the lead that AutomorphicLFunctionsAndLocalFactors has no AL.4.1.3 (it is the package's addition).

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the pairing of `H¹(u → W, Z → G)` with `π₀(Z(Ĝ̄)⁺)` has trivial left kernel for every local field; it should be trivial on `H¹_sc`, or for p-adic F or tori, since for `SU(2)` over `ℝ` both classes pair trivially; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of `S_φ` by the image of `[S_φ ∩ Ĝ_sc]°` differs from `S_φ/[S_φ ∩ Ĝ_der]°` when `Z(G)` is disconnected; it should say they coincide, the image being `(S_φ ∩ Ĝ_der)°`; affects nothing.
- **Gap** in mok-unitary at §2.5, p. 36: the source says both Asai functions are nonzero at `s = 1` by a theorem of Shahidi, without locator or statement of which partial or completed function is meant; it should give the theorem and its hypotheses; affects the proof.

## For the human reviewers

- Licence: the manifest gives a University of Toronto address for Arthur's outline (`arthur-endoscopic-classification`), while the cached text's header names the Clay Mathematics Institute's copy of his collected works; the entry is classed as an author's page.
- Not tested: Borel's Corvallis article (waived) is the sole source of the definitions of §§2.1–2.2; wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "a815dee9516527e8739216fac1ec71149bcca6cb", "job": "REV-PKG-LanglandsParametersAndPacketsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
