# Review of UnipotentCharacterSheavesOverFiniteFields (pull request #6792 at 8728263)

**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the identity `t_(e₀)(1)=q^(−n_e)` of §4.1, on which the degree formulas of §§4.2–4.3 rest, takes as "supplied" an arithmetic form of the duality line that the geometric supplier does not state and no section here states. The four findings of the earlier review are repaired, and every sampled statement agrees with Boyarchenko's two papers at the cited places. There are three small corrections and two format notes; one question on a credit line is left for the human reviewers.

## R01 (P2) — §4.1 uses an arithmetic duality isomorphism `D⁻e₀≅e₀[−2n_e](−n_e)` as supplied, but the cited supplier section gives it only over the algebraic closure and with an untrivialized line

An implementer of §4.1 cannot obtain `t_(e₀)(1)=q^(−n_e)` from the inputs listed: the value depends on how Frobenius acts on the duality line, and nothing cited fixes that. §4.3's sum `Σχ(1)²=q^(2d_e)` and §4.2's degree `q^(d_e)` both use this value.

§4.1 (line 446) says "use §2.1 and the supplied arithmetic duality line D⁻e₀≅e₀[−2n_e](−n_e)", and the supplier contracts say UnipotentCharacterSheavesAndModularPackets "§3.1 supplies the duality line, n_e and functional dimension". At its open head, that §3.1 works over an algebraically closed field, states `D_G⁻e ≅ e[−2nₑ](−nₑ)⊗Lₑ` with a one-dimensional space `Lₑ` it tells the reader not to trivialize canonically, and constructs only a choice-dependent trivialization for a chosen admissible pair; its scope paragraph puts finite-field Frobenius structures and arithmetic descent outside that roadmap. If Frobenius acted on `Lₑ` by a scalar `c`, the same computation would give `t_(e₀)(1)=c·q^(−n_e)`. In [B] the arithmetic statement is a step inside the proof of Lemma 6.26 (p. 38): for `e₀` coming from an admissible pair defined over `𝔽_q` (Theorem 2.17(b), `G₀` connected), the proof of [BD] Proposition 1.46 is said to run over `𝔽_q` and to give `D⁻_(G₀)e₀≅e₀[−2n_e](−n_e)`. No section of this roadmap states that step (§1.2 extends the transport comparisons to Weil objects, §0.1 the equivariance adapter; neither mentions the duality line).

The smallest change: in §4.1 replace "the supplied arithmetic duality line" by a target of this roadmap, for instance "for `e₀` defined by an admissible pair over `𝔽_q`, prove `D⁻e₀≅e₀[−2n_e](−n_e)` as arithmetic objects by carrying the Frobenius structure through the supplier's §3.1 trivialization for that pair ([B] proof of Lemma 6.26; [BD] Proposition 1.46)", and reword the contract sentence so that §3.1 is said to supply the geometric line only.

## C01 — Two page locators of [B] point at the wrong pages

In §1.1 the source line gives "§§4.1–4.2, pp. 19–20"; in arXiv v3 these subsections run from p. 18 to p. 19 (§4.3 begins on p. 20). In §1.3 it gives "§A.10, pp. 46–47"; §A.10, the proof of Proposition 4.12, is on p. 48 (pp. 46–47 hold §§A.7–A.9). The numbers of the statements are right in both lines; only the pages need changing.

## C02 — The journal data of [Bo10] in the references are not those of the paper

The entry reads "Selecta Math. (N.S.) 16 (2010), no. 1, 1–74". The publisher's record (DOI 10.1007/s00029-010-0036-9) is Selecta Math. 16 (2010), no. 4, 857–933. The locators are unaffected, since they refer to arXiv v4.

## C03 — The section this pull request adds as EtaleDualityAndPerverseSheaves §7.6 has the same number as a section another open pull request adds

The pull request for DeligneLusztigTheory also adds a §7.6 to EtaleDualityAndPerverseSheaves; the second of the two to merge renumbers its addition and its citations. The description lists §§5.11–5.12 of that roadmap among the additions and does not mention §7.6, "Lefschetz numbers of finite-order automorphisms"; it would name it.

## N01 — A Check of §3.4 can be read as saying that `1/q` is irrational

"has trace at 0 of norm squared 1/q, which cannot be a rational value" (line 429): what fails to be rational is the trace, since no rational `λ` has `λ²=1/q` for `q` an odd power of 2. Would read better as "so the trace is not rational".

## N02 — Two phrases that a reader cannot resolve

"admitted prototypes" at the end of the scope section describes a state of work rather than the roadmap. In the last supplier-contract paragraph, "§§1.1 and 1.4 supply the perfection adapter and connected unipotent point count" follows a sentence about ReductiveGroups; say that these are sections of this roadmap.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EtaleDualityAndPerverseSheaves §§5.1, 5.11 | yes | yes | §5.11: Weil pairs, six functors, perverse full faithfulness via §5.1; it leaves the equivariant adapter to this roadmap |
| 0.1 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes | `D_c` of a quotient stack is the equivariant category, for smooth affine `H`; perfect models via the geometric supplier |
| 0.1 | UnipotentCharacterSheavesAndModularPackets §0.1 | yes (open head) | yes | action-descent comparison for `G⁰` unipotent, perfection comparison |
| 0.1 | EtaleCohomologyFoundations §§F.10.1–F.10.3 | yes | yes | headings read; Frobenius comparison, perfect-complex traces |
| 0.1 | DeligneWeightsAndPurity §§5.2, 8.1–8.2 | yes | yes | headings read; Weil sheaves and descent, mixed and pure complexes |
| 0.1 | SchemeAndStackFoundations §§0.24, 0.29 | yes | yes | headings read; perfection, scheme Frobenius |
| 0.2 | WeilConjectures §1.7 | yes | yes | mass, independence of representatives, invariance under equivalence |
| 0.2 | RepresentationTheory.CharacterTheory §§0.1–0.2, 3.9 | yes | yes | §3.9: inertia characters orthonormal; `[H]` product `|H|⁻¹Σ f·conj(g)` |
| 0.3 | RepresentationTheory.CharacterTheory §§1.1, 2.2–2.3, 3.5, 4.2, 4.5 | yes | yes | headings read; projector convention as in the earlier review |
| 0.4 | UnipotentCharacterSheavesAndModularPackets §§0.1, 1.1–1.2 | yes (open head) | yes | §1.1: the three admissibility conditions with `(H∩Hᵍ)⁰`; §1.2: geometric Mackey |
| 0.4 | RepresentationTheory.InductionRestriction Layer 2 | yes | yes | induced characters and Frobenius reciprocity |
| 0.4 | GroupSchemesOverABase §§4.1, 4.6–4.8; ReductiveGroups Layer 5 | yes | yes | quotients, components; unipotent groups (Layer 5 has no numbered sections) |
| 1.1 | SchemeAndStackFoundations §§0.24, 1.15, 1.18, 1.21, 2.3 | yes | yes | headings read; torsors, quotient stacks, torsor classes |
| 1.1 | GroupSchemesOverABase §§4.1, 4.6–4.8 | yes | yes | headings read |
| 1.1 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (a) Lang map onto, (b) `H¹=1`, (c) lifting, for smooth connected `H`; no reductivity |
| 1.2 | EtaleDualityAndPerverseSheaves §5.11 | yes | yes | |
| 1.2 | UnipotentCharacterSheavesAndModularPackets §0.1 | yes (open head) | yes | convolution, `D_G⁻`; extension to `𝔽_q` is §1.2's own target |
| 1.2 | DeligneWeightsAndPurity §§8.1–8.2, 8.5 | yes | yes | headings read |
| 1.3 | UnipotentCharacterSheavesAndModularPackets §1.2 | yes (open head) | yes | unshifted `ind=av∘i_*` |
| 1.3 | EtaleCohomologyFoundations §§F.2.7, F.10.1–F.10.3 | yes | yes | headings read |
| 1.3 | RepresentationTheory.InductionRestriction Layer 2 | yes | yes | |
| 1.4 | RepresentationTheory.CharacterTheory §3.10 | yes | yes | `Σ Tr(ρ(γ)φ)/|C_Γ(γF)| = Tr(φ; V^Γ)` for any representation with an intertwiner |
| 1.4 | GroupSchemesOverABase §§4.6–4.8; ReductiveGroups Layer 5; ReductiveGroupsPartII §RG2.3.7 | yes | yes | central series with quotients in `𝔾_a`; RG2.3.7(c) gives the point count |
| 1.4 | UnipotentCharacterSheavesAndModularPackets §0.1; EtaleDualityAndPerverseSheaves §5.11 | yes | yes | |
| 2.1 | UnipotentCharacterSheavesAndModularPackets §§0.2, 1.1–1.2, 2.2, 3.1 | yes (open head) | yes | only the geometric `D⁻e≅e[−2n_e]` is used here; `Dᵇ(M^perv)≃fD_G(G)` gives the Hom line |
| 2.1 | EtaleDualityAndPerverseSheaves §§5.1, 5.11 | yes | yes | |
| 2.2 | EtaleDualityAndPerverseSheaves §5.11; GroupSchemesOverABase §§4.1, 4.6–4.8 | yes | yes | |
| 2.2 | RepresentationTheory.CharacterTheory §§3.10, 4.7 | yes | yes | §4.7: finite-image extension with values in `ℤ[μ_(pʳ),p⁻¹]` |
| 2.3 | UnipotentCharacterSheavesAndModularPackets §§1.1, 2.1 | yes (open head) | yes | §2.1: finite closed-orbit support, quasi-equivariant description |
| 2.3 | DeligneWeightsAndPurity §§0.15, 8.1–8.2, 8.5 | yes | yes | headings read |
| 2.4 | UnipotentCharacterSheavesAndModularPackets §§1.2, 2.2 | yes (open head) | yes | `ind(M)[d]` perverse; exhaustion |
| 2.4 | DeligneWeightsAndPurity §§8.1–8.2, 8.5, 8.8, 8.11 | yes | yes | headings read |
| 3.1 | UnipotentCharacterSheavesAndModularPackets §§0.2, 1.2, 2.2 | yes (open head) | yes | exhaustiveness now rests on §0.4 |
| 3.1 | RepresentationTheory.CharacterTheory §§2.3, 3.5 | yes | yes | headings read |
| 3.2 | UnipotentCharacterSheavesAndModularPackets §2.2 | yes (open head) | yes | semisimple packet, `Dᵇ(M_f^perv)≃fD_G(G)` |
| 3.3 | EtaleDualityAndPerverseSheaves §§5.11–5.12 | yes | yes | §5.12: `t_(DP₀)=conj(t_(P₀))` for pure perverse weight 0, all finite extensions |
| 3.3 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | rational constructible trace formula, every `r≥1` |
| 3.3 | UnipotentCharacterSheavesAndModularPackets §2.2; EtaleCohomologyFoundations §§F.10.1–F.10.3; CharacterTheory §§0.2, 3.9 | yes | yes | |
| 3.4 | RepresentationTheory.CharacterTheory §§4.2, 4.7; DeligneWeightsAndPurity §§0.15, 5.5 | yes | yes | §4.7 has `λ·conj(λ)=p` for `pʳ>2` |
| 4.1 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | |
| 4.1 | UnipotentCharacterSheavesAndModularPackets §3.1 | yes (open head) | no | geometric line `Lₑ` only, untrivialized; the arithmetic form is not stated (R01) |
| 4.2 | UnipotentCharacterSheavesAndModularPackets §3.1; GroupSchemesOverABase §§4.6–4.8; CharacterTheory §§2.2, 3.5 | yes | yes | `d_e=(dim G−n_e)/2` in ℚ |
| 4.3 | UnipotentCharacterSheavesAndModularPackets §3.1; CharacterTheory §§2.1, 3.5 | yes | yes | |

## Filed text

Filed text: none found.

## Verified sound

Earlier findings, at this head: R01 of the earlier review (inputs from [Bo10] unowned) repaired: §0.4 states [Bo10] Theorem 7.1 as a target, §3.1 defines both earlier packet notions and names Proposition 9.1(b) and Theorem 2.14, §4.2 states Theorem 2.5 with the route of §9.4. R02 (Lang's theorem) repaired: §§1.1, 1.4, 4.1 cite ReductiveGroupsPartII §RG2.3.7. R03 (double ownership) repaired: §§0.1, 0.2, 3.3 open with "Use …" of the supplier sections and keep only the adapter and the trace function. R04 repaired: InductionRestriction Layer 2 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 are cited. C01 repaired except for two pages (C01 above); C02, C03, C05, C06 repaired; C04 stated in §4.1, with the input raised as R01.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 trace conventions | point with scalar `a`; `[1]`; `(1)` | `aⁿ`; `−aⁿ`; `q⁻ⁿaⁿ` | agrees with [B] §§5.1–5.4 | none |
| 0.2 mass pairing | `BH`; `[C₃]`, `f=1` | `1/|H|`; three classes of mass 1/3, norm 1 | agrees with [B] Defs 2.1–2.6, Rem. 2.7 | none |
| 0.3 convolution, projector | trivial character; constant 1 | `|H|⁻¹`; `1*1=|H|·1` | agrees with [B] Def. 2.10 | none |
| 0.4 admissible-pair reduction | `A₀={1}`; hypotheses against the source | trivial pair allowed; possibly disconnected `G`, nonzero `ρ`, normal connected `A`, invariant `N`: all five in the README | agrees with [Bo10] Thm 7.1, §§7.5–7.6 | none |
| 1.1 torsors | constant `Γ`; `C_p` | classes = conjugacy classes, group `C_Γ(x)`; `p` classes | agrees with [B] §2.1, Rem. 2.9, §4.1 | C01 (page) |
| 1.2 transport | `X=G₀` with conjugation | transported variety `G₁`; monoidal | agrees with [B] Lemma 4.8, Prop. 4.9, Cor. 4.10 | none |
| 1.3 induction and trace | `H₀` connected; `α` outside the image | one lift; empty sum 0 | agrees with [B] Prop. 4.12, Rem. 4.13 | C01 (page) |
| 1.4 point formula | `Γ` constant, `V` trivial; `G₀=𝔾_a` | `Σ 1/|C_Γ(x)|=1=Tr(F;V^Γ)`; `(q/q)·t=t` | agrees with [B] Prop. 4.18 | none |
| 2.1 descent of `e` | twist by `L_λ` | `E⊗L_λ` idempotent forces `λ²=λ`, `λ=1` | agrees with [B] Lemma 6.1, §§6.1–6.2, Prop. 6.3 | none |
| 2.2 homogeneous spaces | hypotheses of (a), (a′), (b) | weight 0, values in `ℤ[μ_(pˢ),p⁻¹]`, basis over all inner forms | agrees with [B] Prop. 6.14, Cor. 6.21 | none |
| 2.4 general packets | one `M₀` for all `n` and `α` | Theorem 2.17(c) quantifies `n` and `α` after `M₀` | agrees with [B] Thm 2.17(c) | none |
| 3.1 packets | disjointness; equivalence with the connected-case notion | `e₀*f₀≠0 ⟹ e₀≅f₀`; via [Bo10] Prop. 9.1(b), Thm 2.14 | agrees with [B] Prop. 2.12, §A.3 | none |
| 3.2 spanning | Frobenius cycle of summands | trace 0 at `𝔽_q` | agrees with [B] Prop. 6.22, Lemmas 6.24–6.25 | none |
| 3.3 orthonormality (headline) | `𝔾_a`, `M=N=ℚ̄_ℓ[1](1/2)`; scaled characters | `(q/q)·q·(1/q)=1`; `⟨χ,χ⟩=q^dim G` | agrees with [B] Thm 2.17(e), (6.3) | none |
| 3.4 ambiguity, criterion | `𝔾_a`, `q=2^(2s+1)`; `L₀[1]`, `λλ̄=q`; `e₀[−n_e]` | `|t(0)|²=1/q`; `Σ|λ⁻¹t_L|²=1`; factor `(−λ)^(n_e)` | agrees with [B] Ex. 1.10, Rem. 1.12, Prop. 2.20, §A.5 | N01 |
| 4.1 connected basis (headline) | `𝔾_a`; trivial group; `ℚ̄_ℓ[2n](n)` | additive character norm² `q`; `q⁰=1`; trace `q⁻ⁿ` | statement agrees with [B] Thm 1.8, Lemma 6.26; one input unowned | R01 |
| 4.2 easy groups (headline) | `𝔾_a`, `e=L_ψ[2](1)` | `n_e=1`, `d_e=0`, `q¹·q⁻¹ψ=ψ`, degree `q⁰` | agrees with [B] Thm 1.13, [Bo10] Thm 2.5, §9.4 | none |
| 4.3 degree sums | `𝔾_a`; `UL₃`, generic packet | `1=q⁰`; `n_e=1`, `d_e=1`, `q²` = one character of degree `q` | agrees with [B] Rem. 1.14, §A.1 | none |
| 3.2/3.3 packet spaces (headline, Thm 2.17(d)) | both inclusions | span by 3.2; independence by 3.3, not assumed | agrees with [B] Thm 2.17(d) | none |
| `rationalGroupMassPairing` and three checks | `H` empty | `0⁻¹·0=0` on both sides | proved in the file, marked as sanity checks | none |
| References [Bo10] | publisher's record | vol. 16 no. 4, 857–933 against "no. 1, 1–74" | wrong | C02 |

Downstream use: Theorem 2.17(e) of [B] (Summary, §3.3), 7 clauses: perfect unipotent `G₀/𝔽_q` → Conventions, SchemeAndStackFoundations §0.24; Frobenius-invariant character sheaves → UnipotentCharacterSheavesAndModularPackets §2.2; lifts `M₀` → §2.4; inner forms and transport → §§1.1–1.2; tuples `T_(M₀)` → §§0.1, 1.2; `⟨ , ⟩` → Conventions, §0.2, CharacterTheory §3.9; orthonormal basis → §§3.2–3.3.

Downstream use: Theorem 2.17(d) of [B] (Summary, §3.2), 4 clauses: packet of characters → §3.1; exhaustion → §3.1 with §0.4; span → §3.2; independence → §3.3. Not statable at the pins (no equivariant constructible derived category); the module docstring says so.

Downstream use: Theorem 1.13(c) of [B] (§4.2), 4 clauses: easy group → §4.2; `e₀` → §2.1; `d_e`, `n_e` → UnipotentCharacterSheavesAndModularPackets §3.1; `t_(e₀)(1)=q^(−n_e)` → §4.1, whose arithmetic duality input has no provider (R01).

- Source locators checked against the text: all 18 source lines against arXiv:1006.2476v3 and arXiv:0712.2614v4, statement numbers and printed pages; 2 pages wrong (C01).
- Library declarations opened: `TauCeti.groupoidMass` (`TauCeti/CategoryTheory/Groupoid/Mass.lean`), `FDRep.exists_nonempty_iso_indFDRep_ofLinearCharacter_of_isNilpotent` (`TauCeti/RepresentationTheory/Induction/Monomial.lean`); no perverse or character-sheaf carrier at the pin.
- Cross-roadmap citations resolved: 11 roadmaps, every cited section found; 1 does not state what is used (R01).
- Dependency check: `depcheck: 145 roadmaps, 756 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: 0 findings; citations of UnipotentCharacterSheavesAndModularPackets read at its open head.
- Elaboration: `Suggested.lean` elaborates with no warning and no `sorry`; elaborated types compared with §0.2, no binder lost.
- Changes outside the folder: none beyond the two supplier folders and the fingerprint record.

Overlap check: read UnipotentCharacterSheavesAndModularPackets, FourierDeligneTransform, FiniteReductiveGroups, DeligneLusztigTheory, NearbyCyclesAndCentralSheaves; convolution, admissible pairs, packets and the geometric duality line are owned by UnipotentCharacterSheavesAndModularPackets and cited; the trace function with finite coefficients is FourierDeligneTransform's, the trace function of Weil equivariant `ℚ̄_ℓ`-complexes is this roadmap's; nothing else shared.

Source independence: 18 passages compared with 2 sources, none shared beyond the forced wording of the definition of an easy group; largest share [B], 17 of the 18 source lines; contents compared with [B]: independent (Layer 0 ↔ §§2.2, 5 and [Bo10] §7; Layer 1 ↔ §4; Layer 2 ↔ §§6.1–6.2, 6.5–6.7, 6.10; Layer 3 ↔ §§2.4, 6.3–6.4, 6.8, A.3–A.6; Layer 4 ↔ §§1.4–1.5, 6.9; the source's order is not kept).

Research link: the roadmap is the main theorem of Boyarchenko (2013) relating Frobenius-invariant character sheaves on unipotent groups to characters of all pure inner forms, with inputs from Boyarchenko (2010) and Boyarchenko–Drinfeld; rests on the texts of [B] and [Bo10] read here and on the README's references.

Scope: mainstream mathematics — headline targets are Theorems 1.8, 1.13 and 2.17 of Boyarchenko, Amer. J. Math. 135 (2013), no. 3, 663–719, with Theorems 2.5 and 7.1 of Boyarchenko, Selecta Math. 16 (2010), no. 4, 857–933; both venues verified from the publishers' Crossref records; no cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the fingerprint report could not be made, since the head conflicts with the branch it merges into; the kinds in the pull request's record file were not checked.
- The published texts of [B] and [Bo10]: paywalled; whether their numbering equals that of the arXiv versions cited was not checked.
- [BD] and [De]: not opened; no statement of this roadmap carries a locator into them.

## Source issues

- none

## For the human reviewers

- The module docstring of `TauCetiRoadmap/UnipotentCharacterSheavesOverFiniteFields/Suggested.lean` carries a credit with the author's email address and two AI tools ("Author: …; aided by Muse Spark and Codex"); whether such a line belongs in a roadmap file is a policy question.
