<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34286#issuecomment-7702779468 -->
Review (claude) of 973f70b

Verdict: needs_changes

**Source independence:** 12 passages compared with 7 sources (Kaletha 2016 §§3.1, 3.2, 5.1, 5.4; Kaletha 2018 §4; Haines §4; Gross–Reeder §2.1; Kottwitz §2.3; Mok §2.3; Arthur 1989 §§4, 6), none shared beyond formulas and standard names; largest share `kaletha-rigid`, about 25 of about 110 source mentions; contents compared with `kaletha-rigid` (its §§1–5): independent — only §§1.6–1.8 of one layer run parallel to its §§3–4, an order the *Needs:* lines force (1.7 needs 1.6, 1.8 needs 1.7).

**Research link:** Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) and Hansen–Kaletha–Weinstein (2022) state the refined local Langlands and Kottwitz conjectures; Layer 7 is that of Arthur (2013), Mok (2015) and Jiang–Zhang (2020). Rests on the README's Downstream consumers and on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) With isomorphisms taken in `G(F^nr)`, extended pure inner twists are not classified by `B(G)_basic`

   In §1.3 (definition at lines 261–266, third bullet at lines 272–273) the element b and the conjugating element g both lie in `G(F^nr)`, and the bullet asserts a bijection between isomorphism classes and `B(G)_basic`. An implementer who formalises the definition as written cannot prove the bullet, and §§1.9, 5.2 and 5.3 index packets by these classes.

   The instance: `F = ℚ₃`, `G = G_m`, `ψ = id`, `b₁ = 1`, `b₂ = 4`. Both are basic, lie in `G(F)`, and have the same class in `B(G_m) = ℤ` (valuation 0), since over the completion `F̆` Lang's theorem gives `4 = g σ(g)⁻¹` with `g ∈ O_F̆ˣ`. An isomorphism in the sense of §1.3 needs such a g in `F^nrˣ`, hence in some unramified `F_n`; taking `N_{F_n/F}` of `4 = g σ(g)⁻¹` gives `4ⁿ = 1`, which is false. So the two triples are distinct classes over one element of `B(G)_basic`. The supplier agrees that the completion is needed: BunGAndNewtonStrata, Conventions and §0.6, define `B(G)` on `G(L)` with `L = Ĕ` the completion, and both sources do the same (`kaletha-rigid-isocrystals` line 200–202; `hkw-kottwitz` line 326). Hansen–Kaletha–Weinstein §2.2 put b in `G(F^nr)` only after choosing it decent (line 357), and do not conjugate by `G(F^nr)`.

   The smallest change: let g range over `G(F̆)` in the definition of an isomorphism (b and ψ may stay over `F^nr`, or move to `F̆` as in BunGAndNewtonStrata §0.6; the map f is still defined over F because `F̆^σ = F`). On the instance, `g ∈ O_F̆ˣ` with `g/σ(g) = 4` now identifies the two triples. The alternative, requiring b decent of a fixed period, also works but changes more text. The same sentence in the second bullet ("`g ∈ J_b(F)`") is then consistent with BunGAndNewtonStrata §1.13. The instance would make a good negative Check.

2. **F02** (P2) The pairing of §1.8 does not have trivial left kernel over `ℝ`, and `H¹_sc(u → W)` is used without being defined

   The first bullet of §1.8 (line 414) says the left kernel of `H¹(u → W, Z → G) × π₀(Z(Ĝ̄)⁺) → ℚ/ℤ` is trivial. For `F = ℝ`, `G = SU(2)`, `Z = 1`: `H¹(ℝ, SU(2))` has two elements (the source itself uses this, `kaletha-rigid` lines 733–735), while `Ĝ = PGL₂(ℂ)` has trivial centre, so `π₀(Z(Ĝ)^Γ) = 1` and both classes pair trivially: the left kernel has two elements. The next bullet of the same section identifies the case `Z = 1` with Kottwitz's pairing of EndoscopicTransferAndUnitaryTraceComparison §1.11, and that section states that over `ℝ` the fibre of `α_G` over 0 is the image of `H¹(ℝ, G_sc)` and that `α_G` is not bijective; so the README contradicts its own supplier. The sentence is taken from Kaletha's Corollary 5.4, which is in error at this point (see Source issues): the pairing is built through the quotient `H¹ → H¹_sc` of his §3.4 and Theorem 4.11, which is bijective only when `H¹(F, G_sc)` and its twists vanish.

   The statement of §1.8 (line 408) also proves an isomorphism `Ȳ_{+,tor} → H¹_sc(u → W)`, but `H¹_sc` is defined nowhere in the README; a reader cannot tell it from `H¹` of §1.7, and over `ℝ` the two differ (for `SL₂` over `ℝ` with `Z = μ₂` the Check of §1.7 gives three classes in `H¹`, while `H¹_sc ≅ (ℤ/4)/(ℤ/2)` has two).

   The smallest change: define `H¹_sc(u → W, Z → G)` in §1.7 or §1.8 (the quotient of `H¹` identifying two classes when their difference, in the twisted group, comes from `Z¹(Γ, G_sc)`; Kaletha §3.4, pp. 15–16; equal to `H¹` when F is p-adic or G is a torus), and replace the bullet by: the pairing factors through `H¹_sc`, on which its left kernel is trivial; on `H¹` the left kernel is trivial when F is p-adic or G is a torus, and for `F = ℝ` it is the fibre of `H¹ → H¹_sc` over the base point (two elements for `SU(2)`, `Z = 1`). In the Summary (lines 18–19) "the components of the centre of the dual of `G/Z`" should read "the components of the preimage in that centre of `Z(Ĝ)^Γ`": for `U(1)` over `ℝ` with `Z = 1` the centre `ℂˣ` is connected while `Z(Ĝ)^Γ = {±1}` has the two components that `H¹(ℝ, U(1)) = ℤ/2` needs.

3. **F03** (P2) Two `GLₙ` Checks are false for the extended pure and rigid types

   The Check of §4.1 at lines 682–683 says that for `GLₙ` "all four groups are trivial or connected", and the Check of §5.3 at line 799 that "for `GLₙ` every enhancement is the trivial labelling". Both hold for types (a) and (b) only, and an implementer who uses them as tests of (c) and (d) would reject the correct definitions.

   For (d): `G = GL₂`, `Z = μ₂`, φ irreducible. Then `G/Z ≅ PGL₂ × G_m`, `Ĝ̄ = SL₂(ℂ) × ℂˣ → GL₂(ℂ)`, `(g, t) ↦ gt`, with kernel `±(1, 1)`; `S_φ = ℂˣ` and its preimage is `S⁺_φ = μ₂ × ℂˣ`, neither trivial nor connected, with `π₀(S⁺_φ) = μ₂`. This is as it must be: the two characters of `μ₂` label `GL₂` and `Dˣ`. For (c): the README's own Check of §1.9 (lines 450–451) computes `λ_b` for the slope-`1/2` class as the identity character of `Z(Ĝ)^Γ = ℂˣ`, so an enhancement of type (c) sends the member of the packet on `Dˣ` to a nontrivial character of `S♮_φ = ℂˣ`; the labelling is not trivial.

   The smallest change: in §4.1, "for `GLₙ` the groups (a) and (b) are trivial and `S♮_φ` is connected; `π₀(S⁺_φ)` is a quotient of `π₀(Z(Ĝ̄)⁺)`, equal to `μ₂` for `GL₂`, `Z = μ₂` and φ irreducible"; in §5.3, "for `GLₙ` an enhancement of type (a) or (b) is the trivial labelling; of type (c) or (d) it is the central character of §1.9 alone".

4. **F04** (P2) The section on types of parabolics planned for ReductiveGroups restates FlagVarieties §3.1

   §2.3 (lines 509–510) and the supplier contracts (lines 1057–1061) plan a new section at the end of ReductiveGroups Layer 7 that begins with "the type of a parabolic subgroup of `G_{F̄}` as a subset of the simple roots … its independence of the Borel", and the plan says ReductiveGroups §7.3 lacks the type map. A roadmap on main already owns that object: FlagVarieties, Summary headline 2 and §3.1 ("Define the type of a parabolic as its unique standard label", with invariance under conjugation, equal types imply conjugacy, and self-normalisation of `P_J`), over an algebraically closed field for a reductive G with fixed `B ⊃ T`. Two owners of the type would follow, and the proof route of §2.2 ("uniqueness of the type over `ℂ`", "self-normalization of parabolics of Ĝ") is exactly FlagVarieties §3.1 and headline 2, which the *Needs:* line of §2.2 does not cite.

   The smallest change: cite FlagVarieties §3.1 for the type and its conjugacy invariance in §§2.2 and 2.3 and in the supplier contracts, and narrow the planned section to what no roadmap states: the Galois equivariance `t(σP) = μ_G(σ) t(P)` over a field with its consequence for rational parabolics, and, for quasi-split G with an F-Borel B, exactly one F-parabolic containing B of each Galois-stable type. The `D^×` and `U(3)` Checks of §§2.2–2.3 are unaffected.

5. **F05** (P2) The sign of a conjugate self-dual cuspidal representation rests on Asai L-functions that no cited section provides, and has no locator

   §7.2 (lines 903–906, *Needs:* at 917–918) defines the parity of a unitary constituent through a section planned for EndoscopicTransferAndUnitaryTraceComparison Layer 11: "exactly one of the two partial Asai L-functions has a pole at `s = 1`" (lines 1072–1075). The dichotomy is true, but as planned it cannot be derived from anything cited. No section of EndoscopicTransferAndUnitaryTraceComparison defines an Asai L-function (the word occurs only in §11.0h, for the weak Asai identification of Satake parameters on `GSpin₄`, and in the matching supplier line), AutomorphicLFunctionsAndLocalFactors does not mention it, and the README gives no source locator for the statement: its Mok citations are Definitions 2.4.3 and 2.4.5, which presuppose the sign. Meanwhile §11.0e of the supplier speaks of "the prescribed sign" of a constituent, so the definition is indeed wanted there.

   I read the argument in Mok, §2.5, the paragraph before Theorem 2.5.4 (pp. 35–36; `mok-unitary` lines 1479–1490): `L(s, μ × μ^c) = L(s, μ, Asai⁺) L(s, μ, Asai⁻)`, the left side has a simple pole at `s = 1` for conjugate self-dual μ (Jacquet–Piatetski-Shapiro–Shalika), and both Asai functions are nonzero at `s = 1` (Shahidi). The smallest change: give that locator in §7.2, and have the planned section (or §7.2 itself, if the statement is kept here) carry what it rests on: the definition of the partial Asai L-functions by their unramified Euler factors, the Rankin–Selberg pole criterion (AutomorphicLFunctionsAndLocalFactors, the pole of `Λ(s, π × π′∨)` at `s = 1` exactly when `π ≅ π′`), and the continuation to and nonvanishing at `s = 1` of each Asai function, which I found stated in no roadmap and which therefore has to be a stated target with its own locator. Mok's convention (conjugate orthogonal when `Asai⁺` has the pole, Theorem 2.5.4(a) and Remark 2.4.6: parity `δ(−1)^{m−1}`) agrees with the parity `(−1)^{N−1}κ` of §7.2; I recomputed it.

**Summary.** The design is a sound and well-organised dictionary whose conventions (arithmetic norm, Weil–Deligne relation, parities of Arthur parameters) I recomputed and found consistent with the sources, the suppliers and the pinned Tau Ceti. Changes are needed on five points: the classification of extended pure inner twists by `B(G)_basic` is false as the isomorphisms are defined (over `F^nr` instead of its completion); the duality of §1.8 asserts a trivial left kernel that fails over `ℝ` and uses an undefined set; two `GLₙ` Checks are false for the extended pure and rigid component groups; the planned section on types of parabolics restates what FlagVarieties owns on main; and the sign of a conjugate self-dual cuspidal representation rests on Asai L-functions that nothing provides. There are seven small corrections and two format notes, none blocking.

## C01 — "The unique 𝔴-generic member" in §5.3 presupposes what an assignment given as data need not satisfy

At lines 784–786 an enhancement is Whittaker-normalized if "the unique 𝔴-generic member … goes to the trivial representation". For an arbitrary assignment a tempered packet may contain no generic member or several. The two readings (existence and uniqueness are part of the condition; or every generic member goes to the trivial representation, vacuous when there is none) differ on an assignment with an empty generic set. Say which is meant; Kaletha (§5.4, p. 41) states existence and uniqueness as an expectation, which suggests making them part of the condition.

## C02 — The locator for Arthur's Ψ(G) without relevance is pp. 37–38

§6.1 (line 823) and §2.3 (line 511) cite Arthur, *Unipotent automorphic representations*, §6, p. 37. The definition begins at the foot of printed p. 37 and the clauses used here (boundedness of the projection, "not the relevance condition", and the parabolic form of relevance) are on p. 38 (`arthur-unipotent-conjectures` lines 942–960). Cite pp. 37–38.

## C03 — "Trivial on an open subgroup of inertia" in §3.2 cannot hold for a map into `ᴸG` over `W_F`

At line 587, `ρ : W_F → ᴸG` lies over `W_F`, so `ρ(w) = (g, w)` is never trivial for `w ≠ 1`. The cocycle (the `Ĝ(ℂ)`-coordinate) is what is trivial on an open subgroup of inertia, as in LanglandsParameterStacks §1.13. Say so.

## C04 — The first bullet of §5.2 holds by unfolding the definition

"Packets of distinct parameters are disjoint and the packets exhaust each `Irr(G_t(F))`" (line 762) says that the fibres of a function partition its domain, so as a target it asks nothing. Mark it as a sanity remark, or drop it from the API bullets.

## C05 — The Check of §7.1 for `N = 1` is the orthogonal–symplectic case only

"`Ψ̃(1)` its quadratic ones" (line 892) is right for `μ ↦ μ^∨`. For the unitary case of the same section, `Ψ̃(1)` consists of the characters of `𝔸_Eˣ/Eˣ` with `χ χ^c = 1`, which need not be quadratic. Add "in the self-dual case".

## C06 — The bijection `B(G)_basic ≅ π₁(G)_Γ` is in BunGAndNewtonStrata §1.11, not §1.18

The supplier contract (line 1080) attributes the bijection to §1.18. §1.18 defines basic classes and constructs the unique basic class of a given κ; the bijection is stated in §1.11, which the README also cites. Move the clause.

## C07 — The Check of §4.1 that discreteness equals finiteness of `S_φ/Z(Ĝ)^Γ` cites a source with a narrower hypothesis

Gross–Reeder, §3.2, p. 15, assume that the maximal torus of the centre of G is anisotropic and define discreteness by finiteness of the full centralizer `A_φ` (`gross-reeder` lines 512, 535–538). The statement at lines 668–670, modulo `Z(Ĝ)^Γ` and with no hypothesis on the centre, is the correct general form (for `GL₁`, `S_φ = Z(Ĝ)^Γ = ℂˣ` and every character is discrete), but it is the README's, not the source's: say "after Gross–Reeder, who assume the centre anisotropic".

## N01 — The planned supplier sections are cited by description ("added by this roadmap")

In the *Needs:* lines of §§1.1, 1.2, 1.7, 2.3, 7.2 and in the Dependencies of Layers 1, 2 and 7. Once the units have their ids in the suppliers, cite them as any supplier section (`ReductiveGroups §…`), without the clause.

## N02 — "`Suggested.lean` will declare" (line 44) is future tense about the package

Say what the file states, or drop the sentence, when the package is written.

## Questions for the author

- The Check of §7.3 (line 950) says `ψ_v = χ_v ∘ Art⁻¹` with the arithmetic Artin map of the Conventions. I could not find in SmoothRepresentationsOfLocalGroups SR.5.2 (*classical-llc-normalization*) which normalization `rec` has at `n = 1`. Does `rec` send a uniformizer to arithmetic Frobenius? If it is geometric, the Check should read `χ_v⁻¹ ∘ Art⁻¹`, or be stated with the Artin map that `rec` uses.
- §7.3 mixes `rec` at finite places (arithmetic, `‖Art(x)‖ = |x|⁻¹`) with `recGL` at infinite places (characters of `ℝˣ` through the norm, `‖z‖ = |z|_ℂ`). Is a global compatibility (a Hecke character localising to a family whose product over all places is trivial on `Fˣ`) intended as a Check? As written no statement depends on it.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `‖Fr_arith‖ = q`, `‖Art(x)‖ = |x|⁻¹` | `ℚ₃`, `x = 3` | pinned `weilDegreeAbelianization_weilArtinMap`: degree of `Art(3)` = 1; `‖Art(3)‖ = 3`, `|3| = 1/3` | holds | none |
| 0.1 norm on `W_ℝ` | `2`, `j`, `2j` | `N(2) = 4`, `N(j) = −1` (pinned `norm_j`), `‖j‖ = 1`, `‖2j‖ = 4` | holds | none |
| 0.2 `Ad(d(w)) e = ‖w‖ e` | `q = 3`; opposite diagonal | `diag(√3, 1/√3) e diag(1/√3, √3) = 3e`; opposite gives `e/3` | holds | none |
| 0.3 `ᴸG` for `U(1)` | `ℂ/ℝ` | `j` acts by `z ↦ z⁻¹`; kernel of `ᴸG_{K′} → ᴸG_K` is `Gal(K′/K)`, finite | holds | none |
| 0.4 semisimple elements | `(u, Fr)` in `GL₂`, `(1, w)` | unipotent part nontrivial; `(1, w)` of finite order in `ᴸG_K` | holds | none |
| 1.2 pure inner twists | `GL₂`, `SL₂`, `PGL₂`, `U(1)/ℝ` | `H¹ = 1, 1, ℤ/2, ℤ/2` | holds | none |
| 1.3 classes ↔ `B(G)_basic` | `G_m` over `ℚ₃`, `b = 1, 4` | same class in `B(G_m)`; `4ⁿ ≠ 1` so not conjugate in `F^nrˣ` | **fails** | R01 |
| 1.4 archimedean `B(F, G)` | `G_m/ℝ`, `U(1)`, `GL₂/ℝ`, `ℂ` | `x(j) x(j)‾ = |x(j)|² > 0 = (−1)^m` forces m even, `B = ℤ` with Newton `2k`; `X_*(T)_Γ = ℤ/2`; `J² = −I = ν(−1)`, `J_b(ℝ) = ℍˣ`; `B(ℂ, G)_bsc = X_*(C(G))` | holds; the condition `Ad(x(w)) σ(ν) = ν` follows from the cocycle law | none |
| 1.5 archimedean extended pure | `ℍˣ` | κ = 1 ∈ `π₁(GL₂)_Γ = ℤ`; Newton point 0 ⇔ pure | holds | none |
| 1.6 `H¹(Γ, u) = 0`, `H²(Γ, u)` | level `(E, n)`; `F = ℂ` | invariants of `ℤ/n[Γ_{E/F}]₀`: `c·Σg` with `[E:F] c = 0`, order `(n, [E:F])`; limit `ℤ̂`, `ℤ/2`; `u = 1` for `ℂ` | holds (Theorem 3.1 read) | none |
| 1.6 `Hom(u, μ₂)^Γ` | p-adic, `[E:F]` even | norm `= [E:F]·f = 0` on `Hom(μ_n, μ₂) = ℤ/2`; kernel `ℤ/2` | holds | none |
| 1.7 Corollary 3.8 and the real fibre | `GL₂`, `SL₂` p-adic; `SL₂/ℝ` | `GL₂/μ₂ ≅ PGL₂ × G_m`, `π₀(Z⁺) = μ₂`, two classes; `SL₂/ℝ`: `½ℤ/2ℤ = ℤ/4` on the compact torus, classes `{0,2}`, `{1}`, `{3}`: three, two over `SU(2)` | holds | none |
| 1.7 split torus | `μ_n ⊂ G_m` | `(X_*(S/Z)/I X_*(S))_tor = (ℤ)_tor = 0` | holds | none |
| 1.8 left kernel trivial | `SU(2)/ℝ`, `Z = 1`; `SL₂/ℝ`, `Z = μ₂` | 2 classes against `π₀ = 1`; 3 classes against 2 characters | **fails** over `ℝ` | R02 |
| 1.9 characters | `GL₂` slope ½; `PGL₂` | κ = 1 ↦ identity character of `ℂˣ`; `Z(Ĝ)^Γ = μ₂` | holds | none |
| 2.2 standard representatives | `GL₂`; `U(3)` | `{B̂, Ĝ}`; involution swaps `α₁, α₂`, stable subsets `∅`, `{α₁, α₂}` | holds | R04 (owner of the type) |
| 2.3–2.4 relevance | `Dˣ`, torus-valued and irreducible φ | no proper F-parabolic; only `ᴸG` relevant | holds | none |
| 3.1 L-parameters | `GL₁`; unipotent Frobenius; `logNormUnipotent` | characters of `W_F^ab`; excluded by semisimplicity | holds | none |
| 3.2 Weil–Deligne bijection (headline 1) | `n = 2`, `q = 3`; principal `GLₙ`; geometric Frobenius | `ρ(Fr) = diag(√3, 1/√3)`, `Ad(ρ(Fr)) E₁₂ = 3 E₁₂`; pinned `conj_N`: `r(w) N r(w)⁻¹ = q^{deg w} N`; `special n`: weights `ω^i`, `N e_i = e_{i+1}`, twist by `‖·‖^{−(n−1)/2}` gives the same multiset; Gross–Reeder: `N ∈ 𝔥(q⁻¹)` for geometric Fr, `ρ(Fr) = φ(Fr) φ(diag(q^{−1/2}, q^{1/2})) = φ(Fr, d(Fr))`; LanglandsParameterStacks §1.13 `q^{−deg_geom}` | holds | C03 |
| 3.3 coefficient-general parameters | `Λ = ℂ`, `ℚ_ℓ` | no small subgroups ⇒ finite inertia image; compact image bounded | holds | none |
| 4.1 component groups | `SL₂` Klein four; `PGL₃`, `SL₃` principal; `GL₂`, `Z = μ₂` | `(ℤ/2)²`, `Q₈`; `μ₃` and 1; `S⁺_φ = μ₂ × ℂˣ` | definitions hold; `GLₙ` Check **fails** | R03 |
| 4.2 essentially tempered ⇔ twist tempered (headline 3) | `GL₁`; `GL₂`, `χ‖·‖^{±s}` | `D(ℂ) = D_c × D_+`, Galois-stable; positive part lifts uniquely through `Z(Ĝ)° → Ĝ/Ĝ_der`; `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` finite kernel; `‖·‖^{2s}` unbounded in `PGL₂` | holds both directions | none |
| 5.1 Whittaker data | `SL₂` | `t²a`: `Fˣ/Fˣ²` of order 4 (p odd), 2 (`ℝ`), 1 (`ℂ`) | holds | none |
| 5.2 assignments and packets | `GLₙ`, `Dˣ` | fibres of a function; relevance empties torus packets of `Dˣ` | holds | C04 |
| 5.3 enhancements | `SL₂` Klein four; `GL₂` with `Dˣ` | 4 + 1; `λ_b` = identity character, not trivial | definition holds; `GLₙ` Check **fails** | R03, C01 |
| 6.1 `φ_ψ` | `GLₙ`, ψ = `ν_n` on the second `SL₂` | `⊕ ‖·‖^{(n−1)/2−j}`; opposite diagonal conjugate by the Weyl element | holds | C02 |
| 6.2 `s_ψ`, standard embedding | `SO₂`, `χ² ≠ 1` | `s_ψ` central (image of the centre of `SL₂`); `χ`, `χ⁻¹` distinct `Ĝ`-classes, one `O₂`-class | holds | none |
| 7.1 formal parameters | `N = 1`; `μ ⊞ μ^∨ ⊞ 1` | Hecke characters; involution swaps the first two, not elliptic | holds | C05 |
| 7.2 `Ψ(G)` | `SO_{2n+1}`: `1 ⊠ ν_{2n}`, `(1 ⊠ ν_{2n−1}) ⊞ 1`; `Sp_{2n}`; `SO₃`: `2χ`, `χ ⊞ χ′`; unitary parity | `(+)(−1)^{2n−1} = −` symplectic, in; two orthogonal of multiplicity 1, out; `det = ω_μ ω_μ⁻¹ = 1`; multiplicity 2 even, in, not discrete; Mok Remark 2.4.6: `δ(−1)^{m−1}(−1)^{b−1}` against `(−1)^{N−1}κ` | holds | R05 (owner of the sign) |
| 7.3 localization | unitary Hecke character; complementary series | `‖·‖^β ⊕ ‖·‖^{−β}` unbounded, in `Ψ⁺` | holds | question on `rec` |

## Supplier citations resolved

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.3, 1.1, 2.1, 3.3, 4.1 | ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*, *langlands-dual-group*, *galois-action-on-dual-group*) | yes | yes | `galoisActionOnPoints_finite`, `galoisAction_unitary` present |
| 0.3, 1.1, 1.8, 1.9, 2.1, 4.1, 4.2 | ReductiveGroupsPartII §RG2.5.2 (*l-group*, `WeilLGroup`, *l-group-change-of-pinning*, *dual-centre-and-fundamental-group*, *l-group-levi-subgroup* with `LLevi`, *dual-isogenies-and-products*) | yes | yes | |
| 1.3 | ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*) | yes | yes | stated for henselian L with algebraically closed residue field, so `F^nr` is covered |
| 1.4, 5.1 | ReductiveGroupsPartII §RG2.1.5, §RG2.1.2 | yes | yes | headings read |
| 0.4, 1.4, 2.x, 4.x, 6.2, 1.6 | ReductiveGroups §§3.1, 3.3, 3.5, 4.1, 4.3, 7.2, 7.3, 9B.6, 9D.1, 9D.8 | yes | yes | no inner twists, quasi-split forms or parabolic types in ReductiveGroups: the planned sections are not duplicates there |
| 2.2, 2.3 | (uncited) FlagVarieties §3.1 | yes | states the type | R04 |
| 1.2, 1.4, 1.7 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | yes | yes | profinite Γ on discrete groups, no characteristic hypothesis |
| 1.4, 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | yes | yes | characteristic 0, `ℝ` and `ℂ` included |
| scope | EndoscopicTransferAndUnitaryTraceComparison §1.6 | yes | yes | characteristic 0 only, as the README says |
| 1.7, 1.8 | EndoscopicTransferAndUnitaryTraceComparison §1.9, §1.11 | yes | yes | §1.11 states the non-injectivity over `ℝ` (R02) |
| 7.2, 7.3 | EndoscopicTransferAndUnitaryTraceComparison §§11.0d, 11.0e, 11.0g, 11.0h | yes | yes | §11.0e uses "the prescribed sign" undefined (R05) |
| 1.3, 1.9 | BunGAndNewtonStrata §§0.6, 1.11, 1.12, 1.13, 1.18, 1.44 | yes | yes | over the completion `L = Ĕ` (R01); bijection in §1.11 (C06) |
| 1.6, 1.8 | ArithmeticGaloisDuality §§R02.1.2, R02.1.5, R02.4.2 | yes | yes | Schreier classification and unbalanced products in R02.1.5; real and complex places in R02.4.2 |
| 0.1, 1.6 | ClassFieldTheory Layers 5, 8, 9 | yes | yes | layer titles read |
| 1.6 | ProfiniteCohomology Layer 7 | yes | yes | Shapiro's lemma |
| 3.1, 3.2, 3.3 | LanglandsParameterStacks §§0.1, 0.2, 1.13 | yes | yes | §1.13: `q^{−deg}` for the geometric degree, equal to `‖w‖` |
| 3.2 | NilpotentOrbits Layer 2 | yes | yes | §2.1 Jacobson–Morozov in the group |
| 5.1, 5.2, 7.3 | SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.3 (*whittaker-functionals*), SR.5.2 (`rec`) | yes | yes, except the normalization of `rec` at `n = 1` | question |
| 5.1, 5.2, 6.1, 7.1, 7.3 | AutomorphicFormsOnReductiveGroups §§2.4, 2.5, 2.6–2.7, 3.2, 4.2 | yes | yes | Check `|·|^{1/2} ⊕ |·|^{−1/2}` for the trivial module of `GL₂(ℝ)` present |
| 7.1 | AutomorphicLFunctionsAndLocalFactors Layer AL.3 | yes | yes | strong multiplicity one |
| 7.2, 4.1, 5.3 | ModularityAndLanglandsExtensions §§3.4, 3.8, 3.13 | yes | yes | `S_ϱ = π₀(Cent(ϱ)/Z(Ĝ°)^Γ)` |
| 3.1, 3.2, 4.1, 4.2, 5.3 | ExceptionalThetaCorrespondencesForG2 §§0.7, 0.8 | yes | yes | `r_LP(w) = φ(w, diag(|w|^{−1/2}, |w|^{1/2}))` with `|w| = q^{−deg w}` equals `φ(w, d(w))` |

Dependency check: `candidate: LanglandsParametersAndPacketsDictionary is not in the merge order yet; checked as if placed after DiffeomorphismGroupsOfThreeManifolds (the intake inserts it when its design is accepted)`; `depcheck: 24 roadmaps, 108 edges, 0 problem(s)`. No UPWARD or CYCLE line. All suppliers are on main.

Overlap check: read LocalLanglandsCorrespondenceForG2, ExcursionOperatorsAndSpectralActionPartII, EndoscopicTransferAndUnitaryTraceComparison (and, by object, FlagVarieties, ExceptionalThetaCorrespondencesForG2, ModularityAndLanglandsExtensions, GanGrossPrasadUnitaryGroups, BunGAndNewtonStrata); the type of a parabolic over an algebraically closed field is shared with FlagVarieties, owner FlagVarieties §3.1 (R04); inner twists in characteristic 0 are EndoscopicTransferAndUnitaryTraceComparison §1.6 and the general-field form is new; extended pure inner twists, `S♮`, Whittaker data and Arthur parameters are used but not defined by the others, so this roadmap is their owner.

Source independence: 12 passages compared with 7 sources (Kaletha 2016 §§3.1, 3.2, 5.1, 5.4; Kaletha 2018 §4; Haines §4; Gross–Reeder §2.1; Kottwitz §2.3; Mok §2.3; Arthur 1989 §§4, 6), none shared beyond formulas and standard names; largest share `kaletha-rigid`, about 25 of about 110 source mentions; contents compared with `kaletha-rigid` (its §§1–5): independent — only §§1.6–1.8 of one layer run parallel to its §§3–4, an order the *Needs:* lines force (1.7 needs 1.6, 1.8 needs 1.7).

Research link: Layers 1, 4 and 5 are the vocabulary in which Kaletha (2016) and Hansen–Kaletha–Weinstein (2022) state the refined local Langlands and Kottwitz conjectures; Layer 7 is that of Arthur (2013), Mok (2015) and Jiang–Zhang (2020). Rests on the README's Downstream consumers and on the sources read.

## Verified sound

- Sampled targets (15): 0.1, 0.2, 0.3, 1.2, 1.4, 1.5, 1.6, 1.7, 2.1, 2.2, 4.2, 5.2, 6.1, 7.2, 7.3, each read against its locators except those into Borel (waived). Locators confirmed: Kaletha 2016 (1.1) p. 1, pure inner twists p. 2, §2 p. 9, Theorem 3.1 and (3.3) pp. 10–11, the class of −1 p. 11, §3.2 p. 12, (3.5), Fact 3.4, Propositions 3.5–3.6 p. 13, Corollary 3.8 and the remark p. 15, §5.1 and Fact 5.1 p. 28, Proposition 5.3 p. 33, Corollary 5.4 p. 34, diagram (5.7) p. 41, the `SL₂` example p. 43; Haines §4 p. 9, Conjecture 4.0.1, (4.0.4), Remark 4.0.2 p. 10; Gross–Reeder §2 p. 6, Lemma 2.1 p. 9, Proposition 2.2 p. 10, §3.2 pp. 14–15; Kottwitz (1.3) p. 2, §1.3.3 p. 3, §§2.3–2.7 pp. 8–9, §10.2 p. 46, Definition 10.2 p. 48, Proposition 10.4 pp. 50–51, §11.5 p. 53, §13.4 p. 66; Kaletha 2018 §3.1 p. 5, §4 pp. 12–13; Hansen–Kaletha–Weinstein §§2.1–2.2 pp. 9–10, §2.3 p. 12; Mok §2.2 p. 10, §2.3 pp. 15–18, Definitions 2.4.3, 2.4.5 pp. 23–24; Arthur outline pp. 3–7, 10; Arthur 1989 §4 pp. 24–26 (§6: see C02); Gan–Gross–Prasad §8 p. 26, §9 pp. 30–31.
- Pinned Tau Ceti declarations opened: `TauCeti.ClassFieldTheory.weilDegree`, `weilDegree_eq_ofAdd_one_iff`, `weilArtinMap`, `weilDegreeAbelianization_weilArtinMap`, `localWeilArtinEquiv` (with `[CharZero K]`, as the README says), `WeilGroupReal`, `WeilGroupReal.j`, `WeilGroupReal.normHom`, `WeilGroupReal.includeComplex`, `WeilGroupReal.logNormUnipotent`, `WeilGroupComplex`, `IsBoundedParameter` (in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/`); `TauCeti.WeilDeligneParameter` with `conj_N`, `IsFrobeniusSemisimple`, `special` and `TauCeti.LocalWeilDeligneParameter` (in `TauCeti/RepresentationTheory/WeilDeligne/`); `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.isTopologicalGroup`; `TauCeti.HopfAlgebra.Point.isSemisimple_isUnipotent_unique`; the namespace `TauCeti.SpecialLinear`. No cited name was missing.
- Principles: no route-specific shortcut, no re-planned roadmap, single direction of supply, no algorithm, no copied passage; the three statements planned for suppliers are written as additions, not as gaps (two of them need the repairs of R04 and R05). No machine path, pull-request number or `set_option` in the text. The design stage has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated.
- Headline theorems (3): the Weil–Deligne bijection of §3.2, `H¹(Γ, u) = 0` and `H²(Γ, u)` of §1.6, and the criterion of §4.2; each is stated in its layer with the hypotheses of the Summary, and each holds on the instances of the table.
- Downstream use: Kaletha's refined correspondence for rigid inner twists (diagram (5.7)), 9 clauses: quasi-split `G*` → planned ReductiveGroups section; finite central Z, `H¹(u → W, Z → G)` → §1.7; Whittaker datum → §5.1; tempered φ → §§3.1, 4.2; `S⁺_φ` → §4.1(d); `Π_φ` → §5.2; `ι_𝔴` → §5.3(d); bottom arrow → §1.8 (R02); central character → §1.9.
- Downstream use: the Kottwitz conjecture of Hansen–Kaletha–Weinstein (objects of their §2.1), 6 clauses: basic `b ∈ G(F̆)` and `G_b` → §1.3 with BunGAndNewtonStrata §§1.13, 1.18 (R01: the README's `F^nr` does not match); `λ_b` → §1.9; discrete φ and `S_φ` → §4.1; `Irr(S_φ, λ)` → §5.3(c); `Π_φ(G)`, `Π_φ(G_b)` → §5.2; `δ_{π,ρ}` → theirs, not this roadmap's.
- Downstream use: Arthur parameters of cuspidal automorphic modules (Jiang–Zhang §3.1), 5 clauses: `Ψ₂(G)` → §7.2; simple constituents and types → §7.1, ModularityAndLanglandsExtensions §3.4, and the sign of R05; `ψ_v ∈ Ψ⁺` → §§7.3, 6.1; local `S_ψ`, `s_ψ` → §6.2; global packets and `ε_ψ` → EndoscopicTransferAndUnitaryTraceComparison §§11.0e, 11.0h.

## Not verifiable

- Borel, *Automorphic L-functions* (§§3, 8, 10): waived in the manifest; the statements of §§0.4, 2.1–2.4 and 4.2 that cite it were checked mathematically, not against the text.
- Arthur, *The endoscopic classification*, §1.4 of the monograph: cited by locator alone; the outline was read.
- Fargues–Scholze, Definition VIII.1.1, p. 278: I did not locate the definition in the extraction by its label; LanglandsParameterStacks §0.1 cites the same place.
- The normalization of `rec` at `n = 1` in SmoothRepresentationsOfLocalGroups SR.5.2 (see Questions).
- Ownership against open pull requests: searched by object with the roadmaps search for parabolic types, inner twists over a general field, rigid and extended pure inner twists, Whittaker data and relevance; nothing beyond main was found, and the closest open roadmaps are those on main named above.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing of `H¹(u → W, Z → G)` with `π₀(Z(Ĝ̄)⁺)` is trivial for all local fields of characteristic zero; it should be asserted on `H¹_sc`, or for p-adic F or tori only (over `ℝ`, `SU(2)` with `Z = 1` has two classes and a trivial dual group); affects a stated result.

## For the human reviewers

- **Licence.** `gross-reeder` is read from the first author's page and `arthur-endoscopic-classification` from the author's outline on his page; both are recorded as author pages in `packages/LanglandsParametersAndPacketsDictionary/sources.toml`.
- **Not tested.** `borel-corvallis` (waived) carries about 10 of the README's source mentions; wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "973f70b61b9ad186f3f0fe1940f2cb4f06cd3c99", "job": "REV-DESIGN-LanglandsParametersAndPacketsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
