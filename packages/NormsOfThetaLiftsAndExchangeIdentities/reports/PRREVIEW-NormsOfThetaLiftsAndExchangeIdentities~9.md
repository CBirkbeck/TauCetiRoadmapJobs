# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 287 changed lines since `30bd232`. Checked: the new Layer 8, with each part of 8.1 and 8.2 computed on instances; the *In standard terms* paragraphs of 1.4, 2.3, 2.5 and 6.3; the notes on *denominator*, *algebraic part* and *integral measure*; the Conventions additions; every cross-roadmap section the change cites, on `main`, at this head and at the head of the open revision of PadicFamilies; and the record of the README at the merge base, whose layers and items all survive. Accepted with no finding and two small corrections, neither blocking: one comparison has two different suppliers named for it, and one sentence of the description is contradicted by this head. For the humans there remain the standing facts about the unpublished formal proof the roadmap follows.

## C01 — The Conventions and 2.2 name different suppliers for the comparison of class sums with Petersson products

The new paragraph *Class sums and Petersson products* (line 111) cites AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (c) and adds "this is the comparison that 2.2 uses". But the *Needs:* line of 2.2 (line 435) cites DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a for that comparison. A reader who follows 2.2 to its supplier therefore lands on a different section. AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 itself says that §7.5a gives (c) only for the trivial character. The forms of 2.2, however, carry the character of the level of `O_X`, which is nontrivial when there are twist places. Adding §6.4 (c) to the *Needs:* line of 2.2 would make the two agree; the supplier contracts already list it.

## C02 — The description says every comparison section rests on a general roadmap, but 8.2 rests on none

The description says of the new comparison sections: "Each has a proof route resting on the general roadmaps that own the standard object." The route of 8.2 uses only 2.3, 2.5, 6.1 and DeterminantsOfThetaLiftChains. The supplier contracts (line 2086) say that no statement of this roadmap rests on AutomorphicPadicLFunctionsPartII §5.8 or §8.5, the sections 8.2 names. A sentence that would be right: "Each has a proof route; it rests on the general roadmap that owns the standard object where the comparison uses that object, and names that roadmap without using it where it records what is not compared."

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 8.1 (a), isomorphism and Check | `𝔬_ι²`, `Z = ℂ(1,1)`, `ℓ = 2` and `ℓ = 3` | `pr_Z(𝔬²) = 𝔬(½,½)`, `𝔬² ∩ Z = 𝔬(1,1)`; quotient `𝔬/2𝔬`; `len = −log₂|2|₂ = 1`, `0` at `ℓ = 3`; `𝔬²/(𝔬(1,1) ⊕ 𝔬(1,−1)) ≅ 𝔬/2𝔬` | holds |
| 8.1 (a), freeness | `𝒜(O)_ι = 𝒜(O) ∩ 𝔬_ι^N` (values at representatives) | quotient by it embeds in `ℂ^N/𝒜(O)`: f.g. torsion-free, so free; summand of rank `dim 𝒜(O)`, since `Frac 𝔬_ι = ℂ` | holds |
| 8.1 (b) | same model, `𝒴 = 𝔬²`; `Z = 0`; `β < 0` | `Λ = λ` on `Z` keeps integrality iff `λ ∈ 2𝔬`: max `|ι det Λ| = ½ = 2^{−len}`. `Z = 0`: `det = 1`, `len = 0`. `β < 0`: both sides fail | holds both ways |
| 8.1 (c) | `dim Z = 1`, `ℓ = 2`, `n_O = 2`, `len(Den) = 1` | `Λ = 2·diag(2)`: `|ι det Λ| = 2^{−2} = ℓ^{−(1+1)}`; hypothesis `2 log 2 ≤ rβ` gives `≥ exp(−rβ)`; pairing clause by AdelicUnitary §6.6 (f) | holds |
| 8.1 (d) | `ℋ = 𝔬[T]`, `T` the swap on `𝔬²`, `aug(T) = 1` | `𝔭 = 𝔬(T−1)`, `Ann 𝔭 = 𝔬(1+T)`; `M[𝔭] = 𝔬(1,1)`, `M[Ann 𝔭] = 𝔬(1,−1)`; `Ψ = 𝔬/2𝔬 = Cong` | holds; agrees with PadicFamilies §1.7 Check |
| 8.1, level of a descent pair | ThetaLiftChains §2.16 against AdelicUnitary §3.9 (c) | `K_O` = reductions mod residue fields at distinct, non-conjugate places; `χ_O` of finite order | §6.6 (f) applies |
| 8.2 (a) | 2.3 (b) with `k = z`, `ρ = c − z`, `S = 𝒞 ∪ Q(ϑ)` | `‖φ_{p,ϑ}‖² = |v₀|^{4z}|π_Mt₀|^{2j}‖φ_X‖²`; dividing by `Nm Q(ϑ)^{2z−1}`, times `n_L`, gives `A_p·L`; no other factor depends on `ϑ` | holds |
| 8.2 (b) | `ϑ = 1` and a tame `ϑ`; ratio of Determinants §1.1 (b) | `n_L L^alg = Σ c_a ϑ(u_a)`, with `c_a` algebraic and `ϑ(u_a)` roots of unity; `ratio = |L^{𝒞∪Q}|/|L^𝒞|`, the quotient of two nonzero algebraic numbers | holds |
| 8.2, the transcendence step | `x` transcendental, any prime `l` | send `x` to a transcendental `y ∈ ℂ_l`, `|y| > 1`, via transcendence bases of cardinality `2^ℵ₀`, then extend to algebraic closures | holds |
| 1.4, *In standard terms* | `Z = 0`; `β < 0`, `Z ≠ 0` | `Z = 0`: `len 0 ≤ 0`, as in the Check of 1.4. `β < 0`: `len ≥ 0 > dim Z·rβ/log ℓ` and `|det Λ| ≤ 1 < exp(−dim Z·rβ)` | consistent |
| 6.3, *In standard terms* | `dim ℂφ = 1`, `r = 1`; `φ = 0` | `(len Den + v_ℓ n_O) log ℓ ≤ (len Cong + v_ℓ n_O) log ℓ = β`; `exp β·ℓ^{v(h_X)} = ℓ^{len+v(n_O)+v(h_X)}`; `φ = 0`: every `β` works | holds |
| 2.3, *In standard terms* | `n = 1`, `m = 2k`, SiegelWeil §7.2 (d), (e) | `d_v(s₀) = L_v(2s₀+1, η^{2k}) = ζ_{E⁺,v}(2k)`; `s₀ + ½ = k`; matches `C = vol·vol/ζ_{E⁺}(2k)` | holds |
| 2.5, note and *In standard terms* | 8.2 (a); AutomorphicPadicLFunctionsPartII §5.8 | `L^alg = (A_p/n_L)·L^{𝒞∪Q(ϑ)}(z,(νϑ)⁻¹)`, `A_p > 0` and free of `ϑ`; §5.8 divides by `(2πi)`-powers and CM periods | consistent |
| Conventions, class sums | AdelicUnitary §6.4 (c), `d = 1`, `K = K₀` | `S = d·[K₀:K]·⟨φ♮,φ′♮⟩`, matching "`[K°:J]·dim ρ`" | holds; supplier mismatch with 2.2, C01 |
| 3.1 Origin, summary on the exchange identity | Determinants §3.10 Origin; 4.2 Origin | nearest published: Kudla–Rallis (1994), first term identity; 4.2 adapted from the equal-rank inner product formula | consistent |
| 6.1, *integral measure* note | AutomorphicPadicLFunctionsPartII §8.5 | Katz: a bounded measure on `Gal(L(p^∞f)/L)`; 6.1 (a): finite sums at one `Q`, coefficients integral off `Nm Q` | consistent |
| Summary, "up to an explicit nonzero factor" | 2.3 (b) | factor `C·∏(q_w−1)·∏ρ!·dim ρ·(∏q_w)^{2k−1}`, not `1` in general; the old "is the squared norm" was false | corrected by the change |
| Layer 8 remark: (b) is the first clause of Determinants §1.3 (b) | `Z` = range of `Θ_{j,ϑ}`, `e = e₀` | §1.3 (b): `|ι det A| ≥ exp(−dim Z·rβ)`, `A(pr y)` integral for `y` integral and orthogonal to the false lifts for `e₀` | same condition |
| 1.5, 2.2 (d), 2.6 (a) (sample, untouched) | `Z = 0`; degree; `z = 1` | 1.5: `0 ≤ ‖y‖²_σ`. 2.2 (d): degree `#n`, as for `H_w`. 2.6 (a) at `z = 1`: `∏_{𝒞∪Q} q·|L^{𝒞∪Q}|²` on both sides | unchanged, consistent |
| 7.5 (d), headline (untouched) | Suggested.lean docstring | named as not statable (no theta kernels or algebraic forms at the pins); file unchanged by the pull request | unchanged |

- Source locators checked: Rallis (1984b), introduction and §1, from the open Numdam text, against 2.3's new paragraph. [ShortProof], Katz (1978) and Li (1992) could not be read (see below).
- Cross-roadmap citations resolved (27): PadicFamilies §§1.7, 1.8 (on `main` and at the head of #3027); AutomorphicPadicLFunctionsPartII §§5.8, 8.5; AdelicUnitaryGroupsAndAlgebraicModularForms §§3.9 (c), 4.4 (b), 6.3 (a), 6.4 (c), 6.6 (a), (b), (f), 8.1 (b), 8.5 (c), 8.6 (a), (b), at this head; SiegelWeilAndRallisFormulasOnUnitaryGroups §§1.5 (c), 4.5, 7.2 (d), (e), at this head; DeterminantsOfThetaLiftChains, Conventions and §§1.1 (b), 1.3 (b), 3.10; ThetaLiftChainsAndTheSeesawIdentity §§1.5, 2.16; ThetaLiftsForDefiniteUnitaryGroups §3.2 (on `main` and at the head of #3027); DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a.
- Record against `30bd232`: all 7 layers keep their ids and titles, and no heading is removed. The 12 deleted lines are sentences rewritten in place: summary, Conventions, two rows of the symbol table, the Origins of 1.4 and 3.1, the end of 2.5 (a) and a supplier list.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`. The new suppliers PadicFamilies and AutomorphicPadicLFunctionsPartII are on `main`. Layers 1 to 7 cite no comparison section. The pull request changes nothing outside its 22 roadmap folders, and the family index is unchanged.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no output. The file is unchanged and declares nothing, so the `#check` pass over its declarations and the one-tactic padding probe were empty.
- Automatic checks: only the scanner for TeX-only syntax fired, with three hits on two lines; all are false positives (below).
- Seeded sample targets that the change neither edits nor affects (1.5, 2.1, 2.4, 2.6, 4.1, 4.5, 7.1) were not re-reviewed. 2.2 is affected only through C01.
- Ownership against open pull requests: checked through the open-roadmap index (#3027 revises PadicFamilies, ThetaLiftsForDefiniteUnitaryGroups and DiscreteSeriesCoefficientsAndAutomorphicMetrics). It drops no id this roadmap cites.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open, #3027), DeterminantsOfThetaLiftChains, ShortGRH, ThetaLiftChainsAndTheSeesawIdentity (main), and also CongruenceModulesOfThetaLifts and LengthBoundsInPadicFamilies. Two objects are shared. The squared norm of a lift from `U(1)` as a Hecke L-value is owned here (2.3); ThetaLiftsForDefiniteUnitaryGroups §§3.2, 5.2 give the general-rank formula, which this roadmap names but does not use as a supplier. The congruence module along an idempotent is owned by LengthBoundsInPadicFamilies §1.7a over a DVR and by PadicFamilies §1.7 in general. 8.1 owns only its form over the non-discrete ring `𝔬_ι`, for an arbitrary subspace `Z` and the route's denominator, which neither of those covers, and it cites PadicFamilies §1.7. Nothing else is shared.

Source independence: changed passages only. Two passages (2.3's new paragraph and the Layer 8 sentence on the Rallis formula) were compared with the one readable source, Rallis (1984b): no wording shared. Eight further changed passages were compared with the roadmap sections they paraphrase (PadicFamilies §1.7; AutomorphicPadicLFunctionsPartII §§5.8, 8.5; AdelicUnitaryGroupsAndAlgebraicModularForms §§6.4, 6.6, 8.6; SiegelWeilAndRallisFormulasOnUnitaryGroups §7.2; LengthBoundsInPadicFamilies §1.7a): none copied. The largest share of citations goes to [ShortProof], 49 of about 112, and its text was unreadable here. Contents: the added Layer 8 matches none of the [ShortProof] files the README names, so it is independent.

Research link: Layer 8 places the route's objects in the standard theory: 2.3 as a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992), 8.1 through congruence modules of augmentations (Hida 1981; Iyengar–Khare–Manning, through PadicFamilies §1.7), and 8.2 against Shimura–Katz algebraicity (Katz 1978). This rests on the README and on Rallis 1984, read.

## Not verifiable

- [ShortProof] (the repository grh-lean at commit `72fead1`): the pointer lines of 1.4, 2.5, 6.1 and 6.3, and 8.2's statement that it proves 2.3, 2.5 and 6.1 but states no comparison. The sources service puts neither github.com nor raw.githubusercontent.com in any licence class.
- Katz (1978), cited in the new note of 6.1: only a paywalled publisher copy, recorded as uncertified.
- J.-S. Li (1992), cited in the new paragraph of 2.3: only the publisher's landing page, on a host in no licence class.

Automatic checks set aside as false positives: the scanner for TeX-only syntax read two inline code spans that continue across a line break (Conventions, line 101; 4.6, line 1173) as text outside code. Both are inside code spans, and the change does not touch either line.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (References, line 2090), accounts for 49 of about 112 source citations and every pointer line.
- Not tested: the sources service could not read [ShortProof], the source with the largest share, because its host is in no licence class. The wording and arrangement checks were therefore not run against it.
