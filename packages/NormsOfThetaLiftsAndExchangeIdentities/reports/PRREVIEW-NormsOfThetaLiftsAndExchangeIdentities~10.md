# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 287 changed lines since `30bd232`. The folder is unchanged since the head the previous review read, so its two small corrections stand unrepaired; neither was a finding. Checked again from the text: every part of 8.1 and 8.2, recomputed on instances; the *In standard terms* paragraphs of 1.4, 2.3, 2.5 and 6.3; the notes on *denominator*, *algebraic part* and *integral measure*; the Conventions additions; each supplier section the change cites, at this head and on `main`; and the record of the README at the merge base. Accepted with no finding and three small corrections, none blocking: two suppliers named for one comparison, a sentence of the description that 8.2 contradicts, and a new supplier the description does not name. For the humans there remain the standing facts about the unpublished formal proof the roadmap follows.

## C01 — The Conventions and 2.2 name different suppliers for the comparison of class sums with Petersson products

Not repaired since the previous review. The paragraph *Class sums and Petersson products* (line 111) cites AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 (c) and says "this is the comparison that 2.2 uses", while the *Needs:* line of 2.2 (line 435) cites DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a for it. A reader who follows 2.2 to its supplier lands on another section, and AdelicUnitaryGroupsAndAlgebraicModularForms §6.4 itself says that §7.5a gives (c) only for the trivial character, whereas the forms of 2.2 carry the character of the level of `O_X`. Adding §6.4 (c) to the *Needs:* line of 2.2 makes the two agree; the supplier contracts already list it.

## C02 — The description says every comparison section rests on a general roadmap, but 8.2 rests on none

Not repaired since the previous review. The description says of the comparison sections: "Each has a proof route resting on the general roadmaps that own the standard object." The route of 8.2 uses only 2.3, 2.5, 6.1 and DeterminantsOfThetaLiftChains, and the supplier contracts (line 2086) say that no statement of this roadmap rests on AutomorphicPadicLFunctionsPartII §5.8 or §8.5. A sentence that would be right: "Each has a proof route; it rests on the general roadmap that owns the standard object where the comparison uses that object, and names that roadmap without using it where it records what is not compared."

## C03 — The description does not say that this roadmap gains PadicFamilies as a supplier

The description lists, roadmap by roadmap, the suppliers that eleven roadmaps gain, and this roadmap is not among them. Yet the *Needs:* line of 8.1 (line 1948) cites PadicFamilies §1.7, which the README at the merge base nowhere names, and the supplier contracts gain a subsection *From general roadmaps of the library*. A line that would be right: "NormsOfThetaLiftsAndExchangeIdentities gains one supplier, on main: PadicFamilies (§1.7), cited only by its 8.1 and the paragraph *In standard terms* of its 1.4; it names PadicFamilies §1.8 and AutomorphicPadicLFunctionsPartII §§5.8, 8.5 without using them."

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 8.1 (a), freeness and span | `𝒜(O)_ι = 𝒜(O) ∩ 𝔬_ι^N`, values at representatives integral above `ℓ` | `𝔬^N/(𝒜 ∩ 𝔬^N) ↪ ℂ^N/𝒜`: f.g. torsion-free, so free; sequence splits; rank `dim 𝒜` since `Frac 𝔬_ι = ℂ` | holds |
| 8.1 (a), isomorphism and Check | `𝔬_ι²`, `Z = ℂ(1,1)`, `ℓ = 2, 3` | kernel of `𝒜_ι → Cong` is `{y : pr y ∈ 𝒜_ι}`; `pr(𝔬²) = 𝔬(½,½)`, quotient `𝔬/2𝔬`, `len = 1` at `2`, `0` at `3` | holds |
| 8.1 (a), `𝒜_ι ∩ Z ⊆ 𝒴_ι(Z, e)` | 1.3 (a) with `Z^⊥` in the place of `Z` | false lifts for `(e, Z^⊥)` are `e𝒜 ∩ ker H_w ∩ Z^⊥ ⊆ Z^⊥`; forms of `Z` are orthogonal to them | holds |
| 8.1 (b) | bases `(φ_i)`, `(δ_iφ_i)`; `Z = 0`; `β < 0`, `Z ≠ 0` | `Λ(N) ⊆ M` forces `|ι det Λ| ≤ ∏|δ_i| = ℓ^{−len}`, attained by `diag(δ_i)`. `Z = 0`: `1 ≥ 1`, `0 ≤ 0`. `β < 0`: both sides fail | equivalence holds both ways |
| 8.1 (c) | `dim Z = 1`, `ℓ = 2`, `n_O = 2`, `len Den = 1` | `Λ = 2·2`: `|ι det Λ| = 2^{−2} = ℓ^{−(dim Z·v(n_O) + len)}`; pairing: `n_O⟨y′, φ⟩ ∈ 𝔬_ι` by AdelicUnitary §6.6 (f), `y′` integral at `ι∘conj` | holds |
| 8.1 (d) | `ℋ = 𝔬[T]`, `T` the swap on `𝔬²`, `aug(T) = 1`; general argument | `𝔭 = (T−1)`, `Ann 𝔭 = (1+T)`; `M[𝔭] = 𝔬(1,1)`, `M[Ann 𝔭] = 𝔬(1,−1)`; `Ψ = 𝔬/2𝔬`. General: `c·pr_Z ∈ Ann 𝔭`; `χ(h)h′y = 0` on `Z_χ` | holds; is `Ψ_λ(M)` of PadicFamilies §1.7 |
| 8.1 (d), `aug` occurs | `ℋ_ℂ` faithful on `𝒜(O)`, commutative, closed under adjoints | `ℋ_ℂ ≅ ∏ℂ` over the occurring characters, so every character occurs: `Z ≠ 0` | holds |
| 8.2 (a) | 2.3 (b) with `k = z`, `ρ(τ) = c(τ) − z`, `S = 𝒞 ∪ Q(ϑ)` | `‖φ_{p,ϑ}‖² = |v₀|^{4z}|π_Mt₀|^{2j}‖φ_X‖²`; divide by `Nm Q^{2z−1}`, times `n_L`: `A_p·L`; `L > 0` by conjugate Euler factors | holds |
| 8.2 (b) | `ϑ = 1`; tame `ϑ`; Determinants §1.1 (b) | `n_LL^alg = Σ c_aϑ(u_a)`, `c_a` integral at all `ℂ → ℂ_l`, `l ∤ Nm Q`, so algebraic; `ϑ(u_a)` roots of unity; ratio a quotient of two nonzero algebraic numbers | holds |
| 8.2, transcendence step | `x` transcendental, prime `l` | bases of `ℂ`, `ℂ_l` of cardinality `2^ℵ₀`; `x ↦ t·l^{−n}`, `t` transcendental, `|t l^{−n}| > 1`; extends to an isomorphism | holds |
| 1.4, *In standard terms* | `Z = 0`; `β < 0` | 8.1 (b): bound `len ≤ dim Z·rβ/log ℓ`; `Z = 0` gives `0 ≤ 0`, matching the Check of 1.4 | consistent |
| 6.3, *In standard terms* | `dim ℂφ = 1`, `r = 1`; `φ = 0` | 8.1 (c) with `β = (len Cong + v_ℓ n_O)log ℓ`: equality; `exp β·ℓ^{v(h_X)} = ℓ^{len + v(n_O) + v(h_X)}`; `φ = 0`: any `β` | holds |
| 2.3, *In standard terms* | pair `(U(1), U(2k))`, `k ≥ 2` | convergent range `2k > 2`; point `s₀ + ½ = k`, `s₀ = k − ½`; Siegel factor on `U(1,1)`: `L(2s₀+1, η^{2k}) = ζ_{E⁺}(2k)`, as in `C` | holds |
| 2.5 note and *In standard terms* | 8.2 (a), (b) | `L^alg = (A_p/n_L)·L^{𝒞∪Q(ϑ)}`, `A_p > 0`, free of `ϑ`; `L`-values algebraic multiples of `A_p⁻¹` | consistent |
| Conventions, class sums | AdelicUnitary §6.4 (c) | `S_{Γ_f,K} = d·[K₀:K]·⟨φ♮, φ′♮⟩`, matching `[K°:J]·dim ρ` | holds; see C01 |
| 3.1 Origin and Layer 8 introduction | Determinants §3.10 Origin; 4.2 Origin | nearest published: Kudla–Rallis first term identity; 4.2 adapted from equal-rank formula; no deduction stated in either | consistent |
| 6.1 note on *integral measure* | 6.1 (a); AutomorphicPadicLFunctionsPartII §8.5 heading | finite sums at one `Q`, coefficients integral off `Nm Q`; no compatibility in `Q` | consistent |
| Summary, "up to an explicit nonzero factor" | 2.3 (b) | factor `C·∏(q_w−1)·∏ρ!·dim ρ·(∏q_w)^{2k−1} ≠ 1` in general | corrects the sentence on `main` |
| Layer 8 remark on Determinants §1.3 (b) | `Z` = range of `Θ_{j,ϑ}`, `e = e₀` | §1.3 (b) first clause: `|ι det A| ≥ exp(−dim Z·rβ)`, `A(pr y)` integral; same as 8.1 (b) | same condition |
| 7.5 (d), headline (untouched) | Suggested.lean docstring | named as not statable; file declares nothing and is unchanged | unchanged |

- Source locators checked: Rallis (1984b), introduction and §1 (Rallis1984b lines 70–72, 270–290), against the new paragraph of 2.3. The seeded sample's sections cite only [ShortProof], which could not be read (below).
- Cross-roadmap citations resolved (26): PadicFamilies §§1.7, 1.8 and AutomorphicPadicLFunctionsPartII §§5.8, 8.5 (same headings on `main` and at this head); AdelicUnitaryGroupsAndAlgebraicModularForms §§3.9 (c), 4.4 (b), 6.3 (a), 6.4 (c), 6.6 (a), (b), (f), 8.1 (b), 8.5 (c), 8.6 (a), (b); SiegelWeilAndRallisFormulasOnUnitaryGroups §§1.5 (c), 4.5, 7.2 (d), (e); DeterminantsOfThetaLiftChains, Conventions and §§1.1 (b), 1.3 (b), 3.10; ThetaLiftChainsAndTheSeesawIdentity §§1.5, 2.10, 2.16; ThetaLiftsForDefiniteUnitaryGroups §3.2; DiscreteSeriesCoefficientsAndAutomorphicMetrics §7.5a.
- The supplier sections this roadmap cites are untouched by the pull request's commits since the previous review (those commits change the summary, 8.1's *Needs:* line, 8.2 and 8.7 of AdelicUnitaryGroupsAndAlgebraicModularForms, none cited here for a statement).
- Record against `30bd232`: 7 layers keep ids and titles; no heading removed; the 12 deleted lines are sentences rewritten in place.
- Dependency check: `depcheck: 43 roadmaps, 363 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the pull request's 22 roadmap folders; the family index is unchanged.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no output. The file declares nothing, so the `#check` pass and the one-tactic probe were empty.
- Automatic checks: only the scanner for TeX-only syntax fired (three hits, two lines); false positives (below).
- Earlier remarks: the previous review had no finding; its C01 and C02 are not repaired and are repeated above.

Overlap check: read ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SeesawForThetaChains, ThetaKernelsForUnitaryDualPairs (open revision), DeterminantsOfThetaLiftChains, ShortGRH, ThetaLiftChainsAndTheSeesawIdentity (main). Two objects are shared. The squared norm of a lift from `U(1)` as a Hecke L-value: owned here (2.3) with its closed form; ThetaLiftsForDefiniteUnitaryGroups §§3.2, 5.2 own the general-rank formula and are named, not used. The congruence module of an augmentation: owned by PadicFamilies §1.7; 8.1 owns only its reading for a subspace over `𝔬_ι` and cites §1.7. Nothing else shared.

Source independence: changed passages only. 10 passages compared with 1 readable source (Rallis (1984b)) and with the roadmap sections they paraphrase (PadicFamilies §1.7, AdelicUnitaryGroupsAndAlgebraicModularForms §§6.4, 6.6, 8.6, SiegelWeilAndRallisFormulasOnUnitaryGroups §7.2), none shared; largest share [ShortProof], 48 of about 110 locators, its text not readable here; contents: the one added layer corresponds to no file of [ShortProof] the README names, so independent.

Research link: Layer 8 places the route's objects in the standard theory: 2.3 as a rank-one case of the Rallis inner product formula (Rallis 1984; Li 1992), 8.1 through congruence modules (Hida 1981; Iyengar–Khare–Manning, via PadicFamilies §1.7), 8.2 beside Shimura–Katz algebraicity (Katz 1978). Rests on the README and Rallis 1984, read.

## Not verifiable

- [ShortProof] (the repository named in the References, at its pinned commit): every pointer line of the seeded sample (1.2, 2.1, 2.2, 2.3, 2.7, 3.2, 3.3, 3.4, 3.6, 4.2, 4.3, 6.3, 7.1, 7.3) and 8.2's statement that it proves 2.3, 2.5 and 6.1 but states no comparison. The sources service finds no legal class for its host.
- Katz (1978), cited in the new note of 6.1, and J.-S. Li (1992), cited in the new paragraph of 2.3: not fetched; no open copy known to the sources manifest.

Automatic checks set aside as false positives: the scanner for TeX-only syntax read two inline code spans that continue across a line break (Conventions, line 101; 4.6, line 1173) as text outside code. Both are inside code spans, and the change touches neither line.

## Source issues

- none

## For the human reviewers

- Scope: [ShortProof], an unpublished formal development of a proof of the Riemann hypothesis for Dirichlet L-functions (References, line 2090), accounts for 48 of about 110 source citations and every pointer line.
- Not tested: [ShortProof], the source with the largest share, could not be read through the sources service (its host is in no licence class); wording and arrangement were not compared with it.
