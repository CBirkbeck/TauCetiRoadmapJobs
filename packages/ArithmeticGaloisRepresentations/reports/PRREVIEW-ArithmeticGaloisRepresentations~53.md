# Review of ArithmeticGaloisRepresentations (pull request #6712 at 774c744)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 373 changed lines since `4600424`. Every added passage of §§1.18, 1.19, 2.8, 2.9, 2.10 and 5.13a, the §7.4 remark and the pointers added to §§1.2, 1.9, 2.2, the build guide, Scope and the supplier paragraphs was read, every statement and Check recomputed, every cited supplier section opened on `main`, and the source locators of the changed passages read; nothing false was found and no layer or item of `main` is lost. Accepted; four small corrections and three format notes, none blocking. The first correction matters for what happens next: the pull request that carried the same text (#6292) has merged, `main` already contains these sections word for word, and merging this pull request would now change nothing; whether to close it is for a human.

## C01 — The description says #6292 "stays open meanwhile"; it has merged, and `main` already carries the seven sections

A reader of the description expects this pull request to bring §§1.18, 1.19, 2.8, 2.9, 2.10 and 5.13a to `main`. They are there already: #6292 merged into `main` on 2026-12-16, and `TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md` and `TauCetiRoadmap/PadicHodgeTheory/README.md` at this head are identical to `main`'s (`git diff origin/main HEAD` on the two files is empty; a trial merge of this head into `main` gives `main`'s tree unchanged). The sentence "#6292 stays open meanwhile; once this part is merged and `main` is merged there, it no longer carries these files" describes an earlier state. The text that would be right: "#6292 has merged and `main` contains these sections; this pull request no longer changes either folder." The review below is of the text against the merge base, as it was written.

## C02 — For finite `Γ`, §1.19's decomposition map is the one RepresentationTheory/ModularCharactersAndBlocks §2.4 defines, and §1.19 does not say so

A reader of either roadmap finds two decomposition maps on the Grothendieck group of a finite group and no statement that they agree. ModularCharactersAndBlocks §2.4 defines the decomposition map of a `p`-modular system by reducing stable lattices; §1.19 (in "The decomposition map", lines 1156–1170) defines the same reduction for every profinite `Γ` over `E/ℚ_ℓ` finite, and for a finite discrete `Γ` the two have the same basis and the same value `d[T] = [Λ_T/ϖΛ_T]`. One sentence after the definition would do, mirroring the identification §1.19 already makes with ArtinRepresentations §1.6: for finite `Γ`, `d` is ModularCharactersAndBlocks §2.4's decomposition map for the modular system `(E, O_E, k_E)`.

## C03 — The *Needs:* line of §5.13a's function-field target (line 3846) cites only §5.13, though the target uses more

Its last clause identifies the `G`-valued notion with the linear one through a faithful representation, which rests on ReductiveGroups Layer 1 (faithful representations as closed immersions) and on §2.8's unramifiedness of a group-valued homomorphism; "the invariance statements of the number-field target" rests on the target above it. An implementer who reads the line alone sees none of these. Would "*Needs:* §§2.8 and 5.13; the number-field target above; ReductiveGroups Layer 1" serve?

## C04 — Untouched text: §7.4's locator "Calegari–Geraghty 2018, §8.4, pp. 80–81" (line 4736) uses the arXiv pagination, which the References entry (line 6443) does not say

In arXiv:1207.4224v2 the contents place §8.4 on p. 80; the Inventiones edition the entry names runs pp. 297–433, so a reader holding it cannot find p. 80. The entry for Khare–Wintenberger (I) already carries the clause "locators use the preprint pagination"; the same clause would do here. The new remark cites §8.4 without a page and needs no change. For a separate pull request.

## N01 — Names in code font that nothing declares under that form

`deRham_iff_potentiallySemistable` (§5.13a, its Dependencies line and the supplier paragraph) is a name NoncommutativeAndEquivariantIwasawa §F.6.3 proposes, not a declaration; in §1.18, `cyclotomicPow ℓ 1` and `tateTwist ℓ ρ m` (lines 1098–1102) are declared in that form neither in `Suggested.lean` nor in the pinned Tau Ceti. Prose ("the de Rham ⇔ potentially semistable theorem of §F.6.3") or italics, as §1.2 writes *cyclotomicPow*, would let a reader tell a proposal from a declaration.

## N02 — §1.18 ("the Lean carries `ψ` with the hypothesis …", line 1098) and §2.8 ("on `G_K` the Lean reads them as …", line 2232) describe Lean forms that `Suggested.lean` does not contain

"A formal statement would carry …" says what is meant.

## N03 — Untouched text: the References entry for Neukirch (line 6517) lists only Ch. VII, §§7–8

§2.1 also cites Neukirch Ch. I and Ch. II. For a separate pull request.

## Previous findings

The previous review read this same head and had no finding. Its small corrections C01–C03 are C02–C04 above and its format notes N01–N03 are N01–N03 above; none is repaired, since the head has not changed. C01 above is new: #6292 merged after that review.

## Verified sound

| Statement | Instances tried, values computed | Result |
| --- | --- | --- |
| §1.18 twist laws | `ψ^{2m} = χ_ℓ^m`; `ψ^kψ^{k'} = ψ^{k+k'}`; dual gives `ψ^{−k}`; rank `r`: `det M·ψ^{kr}`; `η = ψ'ψ⁻¹`, `η² = 1` | Holds |
| §1.18 canonical root | odd `ℓ`: `ℓ⁻¹ < 1`; `ℓ = 2`: `(1+4x)² = 1+8(x+2x²)`, `1/8 < 1/4`; `−1 ∉ U_ℓ`, so squaring injective | Holds |
| §1.18 Checks | `ψ(c)² = 1 ≠ −1` unless `2 = 0`; `4² = 16 ≡ 7`, `5² = 25 ≡ 7 mod 9`, `5 ≡ 2 mod 3`; `𝔽_q`: `±α`, geometric Frobenius `α⁻¹` | Hold |
| §1.19 `P_x = 1` iff `x = 0` | `det(1−Xρ(g))` has degree `dim` (ρ(g) invertible); equal reversed charpolys, equal dims, then Brauer–Nesbitt | Holds |
| §1.19 `d[V] = [Λ/ϖΛ]` | `Λ/(Λ∩V')` torsion-free: `ϖx ∈ V'` gives `x ∈ V'`; free over a DVR, so the sequence stays exact mod `ϖ` | Holds |
| §1.19 Checks | `ζ_ℓ ≡ 1`: `(1−ζX)/(1−X) ↦ 1`; basis `e₁, ℓe₂`: matrix `(1 ℓa; 0 1) ↦ 1`; `𝔽_3`: traces `∓3 = 0`, `(1+X)³ = 1+X³ ≠ 1−X³` | Hold |
| §2.8 statements | `I_L = I_K ∩ G_L`; unramified `L`: `I_K ⊆ G_L`; `I_K·Φ^ℤ` dense; `W_K/I_K ≅ ℤ` free, so `ρ(Φ)` arbitrary | Holds |
| §2.8 Checks | `Ẑ/ℤ`: `nx = m ∈ ℤ` gives `m ∈ nẐ∩ℤ = nℤ`; `Ẑ = ℤ + nẐ`; `Φ ↦ 1 ↦ 0`; `ℓ ∉ ℤ_ℓ^×` | Hold |
| §2.9 cocycle, conjugation | `(h,1)(φ̂,w̄)(h⁻¹,1) = (hφ̂w̄(h)⁻¹, w̄)`; `σw = wσ'` gives `σ̄(φ̂(w)) = φ̂(w)`; `hσ̄(h)⁻¹ = 1` forces `h` fixed | Holds |
| §2.9 Checks | norm-one torus: `2·(2⁻¹)⁻¹ = 4`; `{x = x⁻¹} = {±1}`; `h s Φ̄(h)⁻¹ = s` for `h = ±1`: two classes | Hold |
| §2.10, `v ∤ ℓ` and restriction | `ρ(σ) = r(σ)exp(t(σ)N')`, `r(σ)` semisimple part; `dim D_st,L' ≥ dim D_st,L = dim V`, bounded by `dim V` | Holds |
| §2.10 locality route | eigenvalue `α`: `α^{q^m} = α`, root of unity; `v_ℓ(α−1) ≥ 2`; `v_ℓ(ζ_{ℓ^k}−1) = 1/(ℓ^{k−1}(ℓ−1)) ≤ 1`, prime-to-`ℓ` order: `0` | Holds |
| §2.10 Checks | `η(I_2) = ±1`, trivial on `G_{ℚ(i)}`; 11a1 split multiplicative at 11; `ℓ = 2`: `−1 ∈ 1+2ℤ_2`, `∉ 1+4ℤ_2` | Hold |
| §5.13a geometric iff finitely ramified and pst | de Rham ⇔ pst at `v ∣ ℓ` (§F.6.3); §2.10 locality removes `v ∤ ℓ`; KW (I) §5.1 asks pst above `ℓ` only | Holds |
| §5.13a Checks | `D_cris(ℚ_ℓ(n))` spanned by `t^{−n}`, dim 1; `χ^{ℓ−1} = ⟨χ⟩^{ℓ−1}`, power `⟨χ⟩^{(ℓ−1)(s+i)}`, `s+i ≠ 0`: infinite on inertia | Hold |
| §5.13a function fields | `I_w = I_v` where `K'/K_C` unramified (cofinitely many places); faithful `r` injective on `E`-points | Holds |
| §7.4 trace form vs balance | `d = a−b ≡ n mod 2`, `|d| ≤ n`; `n` even, `ℓ ≤ n+1`: `d = ℓ−1`; `n` odd, `ℓ ≤ n`: `d = ℓ`; `ℓ = n+1`: only `d = ±n` | Holds |
| §7.4 vs GlobalGaloisDeformationsPartII §0.2 | `(n²+d²)/2 − 1 = n(n−1)/2` gives `d² = 2−n`; complex: `n²+n−2 = 0`, `n = 1`; `n = 2`: `d = 0` | Holds |
| Seeded §1.2 (changed line) | DDT §2.1 on p. 50; KW (I) §1.5 on p. 4 (contents); pointer to §1.18: even `k` gives `χ_ℓ^{k/2}` | Holds |
| Seeded §1.9 (changed line) | DS 6.12 on p. 523; BHKT Def. 4.9 on p. 17; independence of the lattice is what §1.19 uses | Holds |
| Seeded §1.18 | no source locator; derived from §1.2 and Hensel as computed above | Holds |
| Seeded §2.10 | no source locator; PadicPeriodRings §§7.2–7.3 give injectivity for any linear action, predicates for any `ℚ_p`-space, scalar extension | Holds |

The other seeded targets (§§1.6, 1.8, 1.15, 1.17, 2.1a, 2.5a, 3.3, 3.4, 5.10, 6.1, 6.4a) lie in text the change neither touches nor affects and were not re-read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | EtaleCohomologyFoundations §F.4.0 | yes | yes: `TauCeti.ContinuousRep` with jointly continuous action; `ContinuousRep.baseChange` along a continuous coefficient map, built on `Representation.baseChange` | on main; carrier at the pin |
| §2.8 | ClassFieldTheory Layer 9 | yes | yes: `inertiaToWeil` an open embedding, `weilDegree` surjective with kernel inertia | on main |
| §2.8 | LocalFieldsRamification | yes (completed) | yes: unramified extensions, Frobenius, identification with `Ẑ` | on main |
| §2.9 | ReductiveGroupsPartII RG2.5.2 | yes | yes: finite, Galois and Weil forms, multiplication law `(g,γ)(g',γ') = (g μ̂(γ)g', γγ')`, projection, section | on main |
| §2.10 | PadicPeriodRings §7.2 | yes | yes: injective comparison maps for every linear action; dimension bounds for finite-dimensional continuous `V` | on main |
| §2.10 | PadicPeriodRings §7.3 | yes | yes: semistable predicate for every `ℚ_p`-space with linear action; scalar extension along any `E ⊆ E'`; trivial `ℚ̄_p` | on main |
| §2.10 (text) | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes | yes: assumes potential semistability with a finite Galois semistabilizing extension; `D_pst` | not a need |
| §5.13a | PadicPeriodRings §§7.2–7.3 | yes | yes: de Rham predicate; stable lines `a·t^i`, `a` algebraic over the completed unramified constants | on main |
| §5.13a | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes | yes: de Rham ⇔ potentially semistable for finite-dimensional continuous representations over every `p`-adic field, `p = 2` included | on main |
| §5.13a | ReductiveGroups Layer 1 | yes | yes: comodules; faithful representation ⇔ closed immersion into `GL_n` | on main |
| §1.18 Check | DeligneWeightsAndPurity §0.15 | yes | yes: half twist `V^{(q^{−1/2})}`, two choices differing by the twist by `−1` | comparison, downstream |
| §1.19 | ArtinRepresentations §1.6 | yes | yes: virtual Artin representations | comparison, downstream |
| §7.4 | IntegralHeckeAndGaloisDeterminants Layer 1 (§§1.2, 1.3, 1.7) | yes | yes: §1.2 semisimple realization over algebraically closed `k`, unique up to conjugacy; §1.3 henselian local `A`, residually absolutely irreducible, `ρ` unique up to conjugation; §1.7 `GL` reconstruction | on main; complete local is henselian |
| §7.4 | GlobalGaloisDeformationsPartII §0.2 | yes | yes: fixed dimension of `Lie(G^der)` equals the flag dimension at every infinite place | comparison |
| build guide, §§2.10, 5.13a | PadicHodgeTheory §3.8 | yes (this head and main) | yes: stability under sums, tensors, duals, subquotients; finite restriction; faithful test | downstream |

- Record: the merge-base README and the head have the same 7 layers; no heading or item removed; each of the 12 deleted lines returns extended; no section tag touched.
- Source locators read against the text: 7 (Deligne 1973, 1.1 p. 507 and 2.3 p. 523; KW (I) §5.1 p. 7 and §1.5 p. 4; DS 6.12 p. 523; BHKT Def. 4.9 p. 17; Calegari–Geraghty arXiv v2, §8.4 p. 80 by its contents, trace condition at the statement before Theorem 5.16).
- Cross-roadmap citations resolved on `main`: 15, as in the table. `main` has moved since the merge base (ClassFieldTheory and ReductiveGroups READMEs grew); the cited layers were re-read at the present `main`.
- Dependency check: `depcheck: 39 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 20 `declaration uses sorry` warnings and nothing else. No declaration added or restated, so no `#check` comparison or one-tactic probe was called for. The lead that `isEnormous_symPower` lost `[Fintype n] [DecidableEq n]` is a false positive: those binders belong to a section type variable `n` that the theorem's own `n : ℕ` shadows.
- Pull-request text: title and prose checked against the head; all sentences about the content hold, and the one about #6292 does not (C01). No change outside the two folders the pull request owns.
- Downstream use: headline theorems and `Suggested.lean` unchanged; the new sections are definitions consumed by PadicHodgeTheory §3.8, each of whose cited sections (§§1.5, 2.2, 2.10, 5.13a) exists here with the predicate it names.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. ArtinRepresentations shares virtual classes over `ℂ`: the general ring is §1.19's, ArtinRepresentations is downstream, and §1.19 states the identification. The other two share nothing (the semistability of NeronModels is of abelian varieties). Finite-group decomposition maps are owned by RepresentationTheory/ModularCharactersAndBlocks §2.4 (C02). #6292, which carried the same text, is merged; #5417 also changes this folder and merges cleanly.

Source independence: changed passages only; 6 passages compared with 3 sources (Deligne 1973 ×3, Khare–Wintenberger (I) ×2, Calegari–Geraghty ×1), none shared beyond formulas; largest share of the changed passages' locators Deligne 1973, 2 of 4; arrangement not compared (no layer added, removed or reordered).

Research link: §5.13a is the "geometric" condition of Khare–Wintenberger 2009 (I) §5.1 in the proof of Serre's conjecture; §7.4's trace form is the oddness of Calegari–Geraghty 2018; §2.10 is global semistability in Fontaine's sense. Rests on the README and those two texts.

## Not verifiable

- Ribet 1976, §2, p. 154 (on §1.9's rewrapped line, unchanged since `main`): not in the sources cache; not needed by the change.
- Calegari–Geraghty, printed pages of the Inventiones edition: only the arXiv version was read (C04).

## Source issues

- **Error** in Calegari–Geraghty 2018 (arXiv:1207.4224v2) at §8.4, p. 81, and the sentence before Theorem 5.16: the source says that a trace in `{−1, 0, 1}` characterises oddness; it should be that the `±1`-eigenspace dimensions differ by at most one, since in characteristic `n + 1`, `n` even, the scalars `±1` have trace `∓1`; affects a stated result.

## For the human reviewers

- `main` already contains this pull request's two READMEs word for word (through #6292, merged 2026-12-16); a trial merge of this head into `main` changes no file. Whether to close this pull request is yours to decide.
