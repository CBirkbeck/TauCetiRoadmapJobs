# Review of UnipotentCharacterSheavesOverFiniteFields (pull request #6792 at 4da4f0b)

**Verdict:** needs changes

**Summary.** Needs changes: four findings, all about ownership of inputs, none about a false statement. The proofs of the packet partition, of the admissible-pair criterion and of the easy-group theorem rest on theorems of Boyarchenko's earlier paper on characters of unipotent groups that no section or supplier states; Lang's theorem and the finite-groupoid and Weil-category constructions are planned here although other roadmaps own them; and two supplier citations point at sections that do not state what is used. Every sampled statement agrees with Boyarchenko's text. There are six small corrections and three format notes; one question is left for the human reviewers.

## R01 (P2) — Three proof routes rest on theorems of Boyarchenko's "Characters of unipotent groups over finite fields" that no section, supplier or pinned declaration states

An implementer of §2.1, §3.1, §3.4 and §4.2 is stuck at the same point in each: the step that produces an admissible pair defined over `𝔽_q` from an irreducible representation of `G₀(𝔽_q)`. §2.1 says the criterion is established "by geometric exhaustion and finite-group positivity". Geometric exhaustion (UnipotentCharacterSheavesAndModularPackets §2.2) gives a pair over the algebraic closure only, and that roadmap's scope paragraph excludes finite-field structures and characters of `G(𝔽_q)`.

In [B] the step is a citation. The proof that the packets exhaust all irreducible characters (§A.3, the proof of Proposition 2.12) takes, for an irreducible `ρ` of `G₀(𝔽_q)`, an admissible pair `(H₀, L₀)` for `G₀` whose character `t_{L₀}` occurs in `ρ|H₀(𝔽_q)` from [Bo10, Theorem 7.1] (read: Boyarchenko, Selecta Math. 16 (2010), arXiv:0712.2614v4, Theorem 7.1, stated for possibly disconnected `G`). The implication "`t_{e₀} ≠ 0` ⟹ `e₀` comes from an admissible pair" of Proposition 2.20 (§A.6) uses the same argument, and Theorem 2.17(b) is deduced from that proposition, so the headline (b) depends on it. Two further uses: the last sentence of §3.1 compares with "the earlier admissible-pair definition of a packet", which is [Bo10, Definition 2.7] and is defined nowhere in the roadmap or its suppliers (the comparison uses [Bo10, Proposition 9.1(b), Theorem 2.14]); and in §4.2 the singleton packet comes from [Bo10, §9.4] and the integrality of `d_e` from [Bo10, Theorem 2.5] (every irreducible representation of an easy group has dimension a power of `q`). Without Theorem 2.5, `χ(1) = q^{d_e}` being an integer does not give `d_e ∈ ℤ` when `q` is a square.

The smallest repair: add [Bo10] to the references and state these inputs as targets of this roadmap, each with its locator — the reduction theorem [Bo10, Theorem 7.1] in a section before §2.1 (it is special to unipotent groups over finite fields, so it belongs here), the connected-case packet definition [Bo10, Definition 2.7] with its comparison in §3.1, and [Bo10, Theorem 2.5 and §9.4] in §4.2 — and list each in the `*Needs:*` lines of §§2.1, 3.1, 3.4, 4.2.

## R02 (P2) — Lang's theorem is planned here as a construction target although ReductiveGroupsPartII RG2.3.7 states it for every smooth connected group over a finite field

Two roadmaps would own one theorem. §4.1 says "For connected G₀ prove H¹(𝔽_q,G₀) is a singleton", §1.1 uses Lang's theorem with no citation, and the supplier contracts say the "required unipotent Lang and point-count arguments are explicit construction targets in §§1.1 and 1.4, not presumed consequences of an unrelated reductive-group result".

ReductiveGroupsPartII RG2.3.7 (on main), "Lang's theorem and lifting", states for a smooth connected group `H` over `𝔽_q`, with no reductivity hypothesis: (a) surjectivity of the Lang map on `H(𝔽̄_q)`, (b) `H¹(𝔽_q, H) = 1`, (c) surjectivity of `H(𝔽_q) → H″(𝔽_q)` for an exact sequence with connected kernel. Statement (c) is exactly what §1.4's count `|G₀ᵅ(𝔽_q)| = q^dim G₀ · |π₀(G₀ᵅ)(𝔽_q)|` needs.

Repair: cite ReductiveGroupsPartII RG2.3.7 in the `*Needs:*` lines of §§1.1, 1.4 and 4.1 and in the contracts, replace the quoted contract sentence, and keep as targets here only what RG2.3.7 does not state: the passage to perfections and the count `q^dim` of rational points of a connected unipotent group.

## R03 (P2) — §§0.1–0.2 and the Hom comparison of §3.3 plan again what the same pull request adds to EtaleDualityAndPerverseSheaves §5.11 and CharacterTheory §3.9

The scope section says the generic finite-groupoid results "belong to RepresentationTheory/CharacterTheory" and the Weil derived-Hom results to EtaleDualityAndPerverseSheaves, but the layers state them as targets of this roadmap, so each object has two owners. §0.2 reads "Construct functions on its isomorphism classes, the inertia groupoid … functor representations and their characters. Prove the mass formula and ordinary-character orthogonality, including independence of representatives and equivalence of groupoids", and the formula `|H|⁻¹ Σ_h f(h)·conj(g(h))` for `[H]`; CharacterTheory §3.9 states the same constructions, the same orthonormal-basis theorem, the same invariance under equivalence and the same formula. §0.1 opens "Construct the equivariant Weil category of pairs (M, φ : F* M ≅ M), its forgetful functor"; EtaleDualityAndPerverseSheaves §5.11 constructs that category, its six functors and the caution about full faithfulness. §3.3's "Construct the Frobenius-aware derived Hom comparison" is §5.11's `RHom^Weil` paragraph.

Repair: in §0.1, §0.2 and §3.3 replace "Construct … Prove …" for these objects by a use of the cited section ("By EtaleDualityAndPerverseSheaves §5.11 …", "By CharacterTheory §3.9 …"), and keep as targets only what is special to this roadmap: the trace function on `X₀(𝔽_{qⁿ})` with its shift, twist and base-change rules, the identification of functions on `[G₀](𝔽_q)`, and the vanishing and one-dimensionality of the Hom spaces between character sheaves.

## R04 (P2) — Two supplier citations point at sections that do not state what is used

A reader who follows either citation finds another statement.

§1.3 cites `RepresentationTheory.InductionRestriction §0.1` for the induction of class functions in `t_{Nᵅ} = Σ Ind t_{Mᵝ}`. That section is "Induction in stages through an intermediate subgroup", an isomorphism of induction functors; the induced class function, as a sum over coset representatives, is defined in that roadmap's Layer 2, "induced characters and Frobenius reciprocity". Cite Layer 2 (and in the contracts, which name no section).

§3.3 uses "the ordinary scheme trace formula" and cites EtaleCohomologyFoundations §§F.10.1–F.10.3; the contracts say these "supply finite-field Frobenius comparison and alternating trace formulas on schemes". F.10.1 is rational points as Frobenius fixed points, F.10.2 the comparison of scheme and descent Frobenius, F.10.3 traces of endomorphisms of perfect complexes; none states the Grothendieck–Lefschetz formula for a constructible `ℚ̄_ℓ`-complex. It is InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3, "Rational constructible trace formula for all powers". Add that section to the `*Needs:*` line of §3.3 and to the contracts.

## C01 — The locators are TeX label names, which a reader of the arXiv PDF or of the journal cannot find

All locators of [B] are labels of its TeX source (`t:main`, `p:heis`, `ss:proof-t:main-d`); the conventions say this "avoids relying on rendered counters". All 52 distinct labels exist in the v3 source, but the PDF shows only numbers. The rendered numbers in arXiv v3 are: `t:main-connected` = Theorem 1.8, `ex:exponent-2` = Example 1.10, `r:uniqueness-basis` = Remark 1.12, `t:main-easy` = Theorem 1.13, `r:sum-of-squares-of-dimensions` = Remark 1.14, `t:main` = Theorem 2.17, `rems:t:main` = Remarks 2.19, `p:induction-sheaves-functions` = Proposition 4.12, `p:transport-duality` = 4.16, `p:transport-weights` = 4.17, `p:equivariant-sheaves-point` = 4.18, `p:implies-main-b` = 6.2, `p:hom-1-to-min-idemp` = 6.3, `l:dual-complex-conjugate` = Lemma 6.5, `p:geometric-Mackey` = 6.9, `p:heis` = 6.11, `p:homog` = 6.14, `c:homog` = Corollary 6.21, `p:implies-main-d` = 6.22, `l:aux-easy` = Lemma 6.26, `p:equivalence-def-L-packet-characters` = 2.12, `p:when-min-idemp-comes-from-adm-pair` = 2.20; the proof subsections are §§6.1–6.10 and the appendix. Give the numbers (the labels may stay beside them).

The paper is published: Amer. J. Math. 135 (2013), 663–719. The reference entry would name it and say that the numbering cited is that of arXiv v3.

## C02 — The exponent `r` in the cyclotomic bounds of §§2.3, 2.4 and 3.4 is never defined, and §2.2 uses the same letter for another group

§2.4 asks for traces in `ℤ[μ_{p^(2r)},p⁻¹]` and §2.3 says "For exponent pʳ" without naming the group; in §2.2, `pʳ` is the exponent of the stabilizer's component group. In [B] Theorem 2.17(c), `pʳ` is the exponent of `G₀` (`r ≥ 1` minimal with `g^{pʳ} = 1` on `G₀(𝔽̄_q)`). Say so once in the Conventions, and use another letter in §2.2.

## C03 — In §4.2, applying the easy condition to the identity does not give connectedness

"Prove this implies connectedness by applying it to the identity": the centralizer of `1` is `G`, so the condition at `1` says `1 ∈ G°`, which always holds. The implication is true by applying the condition to an arbitrary geometric point: `g ∈ Z_G(g)° ⊂ G°`, so `G = G°`. Replace "the identity" by "every point".

## C04 — The identity `t_{e₀}(1) = q^{−n_e}` for connected `G₀`, on which §4.2 and §4.3 both rest, is stated nowhere

§4.3 says "Compare the value at the identity of the actual central projector with the geometric functional-dimension formula", and §4.2 lists `l:aux-easy` among its sources; that lemma (Lemma 6.26 of [B], in §6.9) is the statement that for connected `G₀` and geometrically minimal `e₀`, `1*e₀ ≅ ℚ̄_ℓ[2n_e](n_e)`, hence `t_{e₀}(1) = q^{−n_e}`. With it, `Σ χ(1)² = q^{dim G − n_e} = q^{2d_e}` and `q^{dim G − d_e}·q^{−n_e} = q^{d_e}`, as the README states. State the identity in §4.1 or §4.3. Its proof uses Theorem 2.17(b) and the arithmetic form `D⁻e₀ ≅ e₀[−2n_e](−n_e)` of the duality line for a pair defined over `𝔽_q`, so §4.3's `*Needs:*` line would gain §2.1.

## C05 — The three theorems of `Suggested.lean` hold by unfolding the definition and state none of the roadmap's results

Each closes with one `simp` call on a copy of the file: `connected_scaled_mass` by `simp [rationalGroupMassPairing, hcard, hq.ne']`, `phase_pairing` by `simp [rationalGroupMassPairing, Finset.mul_sum, mul_assoc, mul_left_comm]`, `shift_one_pairing` by `simp [rationalGroupMassPairing]`. They are identities about an arbitrary finite type `H` and functions `H → ℂ`; `connected_scaled_mass` also holds without `hq` (for `q = 0 < d` the type is empty and both sides are `0`). As targets they ask an implementer for nothing. The headline theorems (Theorem 2.17(d),(e), Theorem 1.13) need equivariant constructible derived categories and character sheaves, which the pins lack, so a file whose docstring names those theorems and the missing carriers, and states nothing, is correct. If the three statements are kept, mark them as sanity checks of the normalization, or move them to the README as Checks of §§0.2, 3.4 and 4.1.

## C06 — `Suggested.lean` elaborates with a deprecation warning besides the three `sorry` warnings

`import Mathlib.Data.Complex.Basic` is a deprecated module at the pin; the pinned Mathlib asks for `import Mathlib.Basic.Complex.Basic`. With that line the only warnings are the `sorry`s.

## N01 — TeX subscripts and superscripts outside code spans

About thirty places write `𝔽_{qⁿ}`, `t_{Nᵅ}`, `μ_{p²ʳ}`, `q^{d_e}`, `δ_{M,N}` in running text (for example the displayed formulas of §§1.3, 1.4, 3.3). Put them in code spans or write them in Unicode.

## N02 — Process words in the README and the Lean docstring

"This supplier is currently the unmerged PR #6721. The arithmetic charter remains dependent on it." (supplier contracts), "Their exact additions are part of this same change" and "New §§3.9–3.10" describe the state of a pull request; the Lean docstring says "local Lean has not been run". Name the roadmap and its sections only.

## N03 — The Lean namespace and names

The namespace is `UnipotentCharacterSheavesOverFiniteFields` rather than `TauCetiRoadmap.UnipotentCharacterSheavesOverFiniteFields`, and none of the four Lean names appears in the README.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EtaleDualityAndPerverseSheaves §§5.1, 5.11 | yes | yes | §5.11 states what §0.1 plans again (R03) |
| 0.1 | EtaleCohomologyFoundations §§F.10.1–F.10.3 | yes | yes | Frobenius conventions, traces of perfect complexes |
| 0.1 | DeligneWeightsAndPurity §§5.2, 8.1–8.2 | yes | yes | Weil sheaves; scalar `b` descends iff `ℓ`-adic unit |
| 0.1 | SchemeAndStackFoundations §§0.24, 0.29 | yes | yes | perfect schemes, scheme Frobenius |
| 0.2 | RepresentationTheory.CharacterTheory §§0.1–0.2, 3.9 | yes | yes | §3.9 states what §0.2 plans again (R03) |
| 0.3 | RepresentationTheory.CharacterTheory §§1.1, 2.2–2.3, 3.5, 4.2, 4.5 | yes | yes | §3.5: `(χ(1)/|G|) Σ χ(g⁻¹) g`, same convention |
| 1.1 | SchemeAndStackFoundations §§0.24, 1.15, 1.18, 1.21, 2.3 | yes | yes | torsors, quotient stacks |
| 1.1 | GroupSchemesOverABase §§4.1, 4.6–4.8 | yes | yes | finite type over a field; perfection is this roadmap's |
| 1.2 | EtaleDualityAndPerverseSheaves §5.11 | yes | yes | |
| 1.2 | UnipotentCharacterSheavesAndModularPackets §0.1 | yes (open pull request) | yes | over algebraically closed `k`; extension to `𝔽_q` is §1.2's target |
| 1.2 | DeligneWeightsAndPurity §§8.1–8.2, 8.5 | yes | yes | |
| 1.3 | UnipotentCharacterSheavesAndModularPackets §1.2 | yes | yes | unshifted `ind = av ∘ i_*` |
| 1.3 | EtaleCohomologyFoundations §§F.2.7, F.10.1–F.10.3 | yes | yes | |
| 1.3 | RepresentationTheory.InductionRestriction §0.1 | yes | no | induction in stages; class functions are Layer 2 (R04) |
| 1.4 | RepresentationTheory.CharacterTheory §3.10 | yes | yes | `Σ Tr(ρ(γ)φ)/|C_Γ(γF)| = Tr(φ; V^Γ)` |
| 1.4 | GroupSchemesOverABase §§4.6–4.8; EtaleDualityAndPerverseSheaves §5.11 | yes | yes | Lang's theorem uncited (R02) |
| 2.1 | UnipotentCharacterSheavesAndModularPackets §§0.2, 1.1–1.2, 2.2, 3.1 | yes | partly | exhaustion over `k̄` only; [Bo10, Thm 7.1] unowned (R01) |
| 2.1 | EtaleDualityAndPerverseSheaves §§5.1, 5.11 | yes | yes | |
| 2.2 | EtaleDualityAndPerverseSheaves §5.11; CharacterTheory §§3.10, 4.7; GroupSchemesOverABase §§4.1, 4.6–4.8 | yes | yes | §4.7 gives `ℤ[μ_{pʳ},p⁻¹]` |
| 2.3 | UnipotentCharacterSheavesAndModularPackets §§1.1, 2.1 | yes | yes | finite closed-orbit support in §2.1 |
| 2.3 | DeligneWeightsAndPurity §§0.15, 8.1–8.2, 8.5 | yes | yes | |
| 2.4 | UnipotentCharacterSheavesAndModularPackets §§1.2, 2.2; DeligneWeightsAndPurity §§8.1–8.2, 8.5, 8.8, 8.11 | yes | yes | |
| 3.1 | UnipotentCharacterSheavesAndModularPackets §§0.2, 1.2, 2.2 | yes | partly | exhaustiveness needs [Bo10, Thm 7.1] (R01) |
| 3.1 | RepresentationTheory.CharacterTheory §§2.3, 3.5 | yes | yes | |
| 3.2 | UnipotentCharacterSheavesAndModularPackets §2.2 | yes | yes | semisimple packet, `Dᵇ(M_f^perv) ≃ fD_G(G)` |
| 3.3 | EtaleDualityAndPerverseSheaves §§5.11–5.12 | yes | yes | |
| 3.3 | EtaleCohomologyFoundations §§F.10.1–F.10.3 | yes | no | trace formula is InverseGalois… §IG.0.T3 (R04) |
| 3.3 | UnipotentCharacterSheavesAndModularPackets §2.2; CharacterTheory §§0.2, 3.9 | yes | yes | |
| 3.4 | RepresentationTheory.CharacterTheory §§4.2, 4.7; DeligneWeightsAndPurity §§0.15, 5.5 | yes | yes | |
| 4.2 | UnipotentCharacterSheavesAndModularPackets §3.1; GroupSchemesOverABase §§4.6–4.8; CharacterTheory §§2.2, 3.5 | yes | partly | [Bo10, Thm 2.5, §9.4] unowned (R01) |
| 4.3 | UnipotentCharacterSheavesAndModularPackets §3.1; CharacterTheory §§2.1, 3.5 | yes | yes | |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 trace conventions | point, scalar `a`; `[1]`; `(1)`; scalar `ℓ` | `aⁿ`; `−aⁿ`; `q⁻ⁿaⁿ`; `ℓ` not an `ℓ`-adic unit, no étale descent | agrees with [B] §§4.10, 5.1, 5.4 | none |
| 0.1 Check, arithmetic Ext¹ | `Spec 𝔽_q`, `ℚ̄_ℓ` | `Ext¹ = H¹(Ẑ, ℚ̄_ℓ) = ℚ̄_ℓ`; geometric `Hom¹ = 0` | true | none |
| 0.2 mass pairing | `BH`; `[H]`; `H = C₃`, `f = 1` | mass `1/|H|`; classes of mass `1/|C_H(h)|`; `(1/3)·3 = 1` | agrees with [B] Defs 2.1–2.5, Rem. 2.7 | R03 |
| 0.3 projector | trivial character; constant `1` | `|H|⁻¹`; `1*1 = |H|·1` | true | none |
| 1.1 torsors, `Xᴾ` | constant `Γ`; `Γ = C_p` | classes = conjugacy classes, group `C_Γ(x)`; `p` classes, all `C_p` | agrees with [B] §§2.1, 4.1, Def. 4.1, Rem. 2.9 | R02 |
| 1.2 transport | definition | `(ϖ*)⁻¹ ∘ π₂*`; action `(p,x)·g = (pg, g⁻¹x)` | agrees with [B] Def. 4.5, Lem. 4.8, Cor. 4.10, Props 4.16–4.17 | none |
| 1.3 induction and trace | `H₀` connected; `α` outside image | one lift (`H¹ = 1`); empty sum `0` | agrees with [B] Prop. 4.12, Lem. 4.15 | R04 |
| 1.4 point formula | `G₀ = Γ` constant, `V` trivial | LHS `Σ_classes 1/|C_Γ(x)| = 1`; RHS `Tr(F; V^Γ) = 1` | agrees with [B] Prop. 4.18 | R02 |
| 2.1 descent of `e` | uniqueness; nonvanishing | scalar `λ`: `Ẽ ≅ Ẽ ⊗ L_λ` forces `E ≅ Ẽ`; total cohomology of `(1*E₀)^G` is 1-dimensional | agrees with [B] §§6.1–6.2, Props 6.2–6.3 | R01 |
| 2.3 Heisenberg lifts | exponent bound | `exp Ũ ≤ pʳ·pˢ ≤ p²ʳ` | agrees with [B] Prop. 6.11, §6.10 | C02 |
| 2.4 general packets | twist by `λ`, `λλ̄ = p`, `q = pˢ` | weight of `L_λ^{−sd}` is `−d`; trace factor `(−1)ᵈ λ^{−nsd}`, `λ⁻¹ = λ̄/p` | agrees with [B] Thm 2.17(c), §6.6 | C02 |
| 3.1 packets | disjointness; exhaustiveness | `e₀*f₀ ≠ 0 ⟹ e ≅ f ⟹ e₀ ≅ f₀`; exhaustiveness via [Bo10, Thm 7.1] | statement agrees with [B] Prop. 2.12, §A.3; input unowned | R01 |
| 3.2 spanning | Frobenius cycle of summands | `T_{N″₀} = 0`; `T_{N₀} = Σ_M Tr(φ_M) T_{M₀}` | agrees with [B] Prop. 6.22, Lemma 6.25, §6.8 | none |
| 3.3 orthonormality | `M ≇ N`; `M = N`; rescaled characters | `RHom = 0`; line in degree 0, trivial Frobenius, trace 1; `⟨χ,χ⟩ = q^dim G` so `q^{−dim G/2}χ` orthonormal | agrees with [B] Thm 2.17(e), §6.4 | R03, R04 |
| 3.4 ambiguity, criterion | `G_a`, `q = 2^{2s+1}`; `L₀[1]`, `λλ̄ = q`; `e₀[−n_e]` | `|t(0)|² = 1/q`, not a rational square; `t = −λ⁻¹t_L`, `Σ|t|² = q⁻¹·q = 1`; weight `−n_e + n_e = 0`, factor `(−λ)^{n_e}` | agrees with [B] Rem. 1.12, Ex. 1.10, Prop. 2.20, §§A.4–A.6 | R01 |
| 4.1 connected basis | `G_a`; trivial group | additive character: `Σ|χ|² = q`; `q⁰ = 1` | agrees with [B] Thm 1.8, Rem. 2.19(a) | R02 |
| 4.2 easy groups | degree; easy ⟹ connected | `q^{dim G − d_e}·q^{−n_e} = q^{d_e}` with `n_e = dim G − 2d_e`; at `g = 1` the condition is `1 ∈ G°` (vacuous) | statement agrees with [B] Thm 1.13; route sentence wrong | C03, R01 |
| 4.3 degree sums | projector at `1` | `Σ χ(1)²/q^dim G = q^{−n_e}`, so `Σ χ(1)² = q^{2d_e}` | agrees with [B] Rem. 1.14 | C04 |
| `rationalGroupMassPairing` | `H` empty; `q = 0 < d` | `0⁻¹·0 = 0`; both sides `0` | definition as §0.2 | C05 |
| three Lean theorems | one-tactic probe | each closed by one `simp` | padding | C05 |

Downstream use: Theorem 2.17(e) of [B] (README summary and §3.3), 7 clauses: perfect unipotent `G₀/𝔽_q` → Conventions, SchemeAndStackFoundations §0.24; Frobenius-invariant character sheaves → UnipotentCharacterSheavesAndModularPackets §2.2 with §0.1; lifts `M₀` → §2.4; inner forms and transport → §§1.1–1.2; `T_{M₀}` → §§0.1, 1.2; `⟨ , ⟩` on `Fun([G₀](𝔽_q))` → §0.2, CharacterTheory §3.9; orthonormal basis → §§3.2–3.3.

Downstream use: Theorem 2.17(d) of [B] (§3.2), 4 clauses: packet of characters of `e₀` → §3.1; packets exhaust the irreducibles → §3.1, whose route has no provider for [Bo10, Theorem 7.1] (R01); span of `T_{M₀}` → §3.2; linear independence → §3.3. In Lean: not statable at the pins (no equivariant constructible derived category); the docstring says so.

- Source locators checked against the text: all 52 distinct labels resolved in the TeX source of arXiv:1006.2476v3; the 15 sampled sections read against it; [Bo10] Theorems 2.5 and 7.1 read in arXiv:0712.2614v4.
- Library declarations opened: `TauCeti.ClassFunction.characterPairing` (`TauCeti/RepresentationTheory/CharacterTable/Pairing.lean`), bilinear with `g⁻¹`, not the Hermitian pairing; `Mathlib/Data/Complex/Basic.lean` is a deprecated module.
- Cross-roadmap citations resolved: 8 roadmaps, every cited section found; 2 do not state what is used (R04).
- Dependency check: `depcheck: 41 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; warnings are three `sorry`s and one deprecated import. `#check` types compared with the README: no binder lost.
- Pull-request text: 18 sections, 8 supplier roadmaps, three admitted signatures, the supplier additions and the dependency on the geometric roadmap all agree with the head.

Overlap check: read UnipotentCharacterSheavesAndModularPackets (the only roadmap on the three lists); convolution, admissible pairs, geometric packets and the duality line are owned there and cited here; nothing owned twice with it. Outside the lists: Lang's theorem is owned by ReductiveGroupsPartII RG2.3.7 (R02); finite-groupoid characters by CharacterTheory §3.9 and the Weil category by EtaleDualityAndPerverseSheaves §5.11 (R03).

Source independence: 20 passages compared with 1 source ([B]), none shared beyond the forced wording of definitions (longest run 8 words, the definition of an easy group); largest share [B], all of the locators; contents compared with [B]: independent (Layer 0 ↔ §§2.2, 4.10, 5; Layer 1 ↔ §4; Layer 2 ↔ §§6.1–6.2, 6.6–6.7, 6.10; Layer 3 ↔ §§2.4, 6.3–6.4, 6.8; Layer 4 ↔ §1).

Research link: the roadmap is the main theorem of Boyarchenko (2013) relating Frobenius-invariant character sheaves on unipotent groups to characters of all pure inner forms, built on Boyarchenko–Drinfeld (2014) and Boyarchenko (2010), in the programme Lusztig proposed in 2006; rests on [B]'s introduction and the README's references.

Scope: mainstream mathematics — headline targets are Theorems 1.8, 1.13, 2.17 of Boyarchenko, Amer. J. Math. 135 (2013), 663–719; suppliers' sources Boyarchenko–Drinfeld, Selecta Math. 20, 125–235, and Boyarchenko, Selecta Math. 16 (2010), 857–933; venues verified from Crossref metadata.

## Not verifiable

- The published text of [B] (Amer. J. Math. 135): paywalled; whether its numbering equals that of arXiv v3 was not checked.
- [BD] and [De], cited in the references for the geometric supplier: not opened; no statement of this roadmap is located in them.
- Fujiwara's Theorem 3 (Gabber's compatibility), used through EtaleDualityAndPerverseSheaves §5.12: not opened.

## Source issues

- none

## For the human reviewers

- The README's last line and the `Suggested.lean` docstring carry a credit naming the author's email address and two AI tools ("Prepared by …, aided by Muse Spark and Codex"); whether such a line belongs in a roadmap file is a policy question.
