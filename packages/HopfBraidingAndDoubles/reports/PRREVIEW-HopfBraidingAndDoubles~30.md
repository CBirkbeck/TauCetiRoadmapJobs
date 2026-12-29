# Review of HopfBraidingAndDoubles (pull request #5469 at d99c949)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 365 changed lines since `0497947`. The six new sections §§3.3–3.8 were read in full and recomputed: the basis, R-matrix, monodromy and ribbon formulas of the group double, the block decomposition, the S/T operators on commuting pairs, the trace comparison, the rank bound, and the ranks and S-separation of the 33 models; all hold, and every locator into [CGR] and [EGNO], every library name and every supplier section was resolved. The previous review had no finding, and its remarks are settled by the move of the group catalogue to FiniteGroupConjugacyAndCentralizers, the numbering of the sections and the `editorial` record. Accepted, with two small corrections and one format note, none blocking; one point is left for the human reviewers.

## C01 — The module docstring of `Suggested.lean` does not name the new finite-group headlines as not statable

The Summary now announces three results for a finite group G: the simple modules of the double of ℂG are the centralizer-induced modules, the CGR matrices agree with the categorical trace and twist, and only finitely many groups have a double with at most R simple modules. None is stated in `Suggested.lean`, rightly: each is about modules over D(ℂG), and the docstring already says the double has no carrier at the pin. But the docstring names only "The double D(H) and its braided centre equivalence", so a reader cannot tell whether the finite-group results were considered. One sentence would do: the finite-group results of §§3.3–3.8 are not statable for the same reason, the missing double carrier.

## C02 — The description does not say how this change is ordered against the open revision that adds Layer 4

Another open pull request by the same author (#6892, "Specify native Lie representation tensor and restriction comparisons") changes the same README: it rewrites the Summary sentence "structures, and Layer 3 constructs and compares doubles." and inserts a Layer 4 directly after §3.2, the two places where this change inserts its Summary sentences and §§3.3–3.8. The two heads conflict there. The description of an earlier head stated which merges first; this one is silent. Add the sentence again (for instance "this change merges before the Layer 4 revision, which is then rebased onto it").

## N01 — In the list of §3.8 the bare section numbers are the supplier's

"S₃ (§3.1), A₄ (§3.2), S₄ and S₅ (§3.3) … (§3.7)" (lines 464–474) cite sections of FiniteGroupConjugacyAndCentralizers, but only the first bullet says "there"; this README has sections 1.1, 1.3, 2.1, 2.2, 3.1–3.4 and 3.7 of its own, on other subjects. Writing the supplier's name once per bullet, or a sentence before the list saying that all section numbers in it are the supplier's, would remove the ambiguity. The `*Needs:*` line is already in the full form.

## Previous findings

The previous review (at `a0ba99f`) had no finding. Its remarks at this head:

- C01, C02 (hedges on [VLnil85], [VLsocle86], [VLproperties86]): the passages are no longer in this folder; the "Source limitation" here says only "The tables of [VL85, VL86] were not read; they are cited only in the literature remark of §3.8, on which no target depends", which is accurate.
- C03 (thirteen units marked `strengthened`): repaired; the record now gives `kind = "editorial"` for the thirteen units, whose text is unchanged apart from the Summary.
- N01, N02 (narration, ASCII shorthand): the quoted passages are gone from this folder.
- N03 (sections without ids): repaired; "### 3.3 The finite-group double: basis and convention comparisons" to "### 3.8 The 33 explicit models: ranks and finite-list S-separation".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.3 monodromy tensors and Drinfeld maps | R = Σ d_x⊗t_x; R_rev = R₂₁⁻¹ | t_s d_t = e(sts⁻¹,s), d_s t_t = e(s,t); Q_rev = Σ e(x,y⁻¹)⊗e(x⁻¹yx,x⁻¹); inverse index maps (g,g⁻¹xg), (x⁻¹g⁻¹x,x⁻¹) | table rows hold | none |
| §3.3 J and the two R-matrices | [EGNO] R_E = Σ g⊗δ_g; J(δ_x) = d_(x⁻¹) | (J⊗J)R_E = Σ t_g⊗d_(g⁻¹) = R₂₁⁻¹; Δd_(x⁻¹) = (J⊗J)Δ^cop δ_x | holds | none |
| §3.3 u, v, twist | u = Σ S(t_x)d_x | t_(x⁻¹)d_x = e(x,x⁻¹); S(u) = Σ d_(x⁻¹)t_x = u; u_rev = Σ d_x t_x = u⁻¹; braiding v_x⊗w ↦ xw⊗v_x from τ∘R | holds | none |
| §3.4 block isomorphism | product e(x,g)e(x′,g′) | nonzero iff x′ = y; c″ = t_x⁻¹gg′t_(y′) = cc′; c fixes a; Σ(dim V_i)² = Σ_a \|K_a\|²\|C(a)\| = \|G\|² | holds | none |
| §3.4 induction adapter | Mathlib `Representation.ind_mk` | ind h₁[h₂⊗a] = [h₂h₁⁻¹⊗a]; [ch⊗cw] ↦ h⁻¹c⁻¹⊗cw = h⁻¹⊗w; action becomes g·h⁻¹ | holds | none |
| §3.5 σ, τ and SL₂(ℤ) | p_B∘p_A; C₃ in the character basis | first entry x^(rr′+st′)y^(tr′+ut′) = (AB)₁₁,(AB)₂₁; σ ↔ [[0,−1],[1,0]], τ ↔ [[1,1],[0,1]]; C₃ coefficient conjχ(b)conjψ(a)/3 = (2.12) | holds | none |
| §3.5 first row, ord T | a = 1; T^n = 1 | S_0j = ψ(1)/\|C(b)\| = dim V_j/\|G\|; T^n = 1 iff aⁿ acts trivially on every irreducible of C(a) iff aⁿ = 1 | holds | none |
| §3.6 trace comparison | general pair; C₃, i = (1,0), j = (0,1) | Tr M = Σ χ(t_x⁻¹yt_x)ψ(t_y⁻¹xt_y), conjugate of \|G\|·(2.13); C₃: ζ₃/3 against ζ₃⁻¹/3 | holds | none |
| §3.7 rank bound | k ≤ r ≤ R with the supplier's §0.1 | \|G\| ≤ k^(2^(k−1)) ≤ R^(2^(R−1)); trivial group 1 ≤ 1 | holds | none |
| §3.8 ranks of the 33 models | all 33, by counting conjugation orbits of commuting pairs | 1, 4, 9, 16, 16, 25, 36, 49; 8, 14, 21, 39, 22, 44; 16, 28, 22, 22, 46, 46, 46, 44; 22, 36, 25, 44, 32, 49, 44; 32, 32, 32, 42; maximum 49 | all ≤ 50; agree with the supplier's κ | none |
| §3.8 S-separation | equal order and rank: {C₄, C₂²}, {D₈, Q₈}, {D₁₆, Q₁₆, SD₁₆}, {D₁₈, C₃²⋊C₂}, {C₂×S₃, C₃⋊C₄} | tr S (σ-fixed orbits): 2, 4; 6, 2; 6, 2, 4; 4, 2; D₁₈ has diagonal entry 2cos(160°)/9 = −0.2088, C₃²⋊C₂ only 2/9, −1/9, χ(1)²/18, 1/2 | inequivalent; other pairs by order | none |
| §3.8 r ≤ 50 ⇒ k ≤ 9 | supplier's §0.3 at k = 10 | 2+3+4+4·5+2·6 = 41; 10+41 = 51 | holds | none |
| §3.8 literature remark | [CGR] Theorem 2 at the text | printed (18,43), (12,44), (21,32), (168,35); computed 44, 32, 25, 32 | remark accurate | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | HopfologicalAlgebra Layers 1–3 | yes, on main | yes | finite Hopf structure, Hopf modules, smash products |
| 3.3 | QuantumGroups §8.5 | yes, on main | yes | `TauCeti.FiniteHopfModuleCat`, tensor and duals |
| 3.4 | NoncommutativeFlatness §0.10 | yes, on main | yes | Morita equivalence of rings, `IsMoritaEquivalent.matrix` |
| 3.4 | FiniteTensorAndExactModuleCategories §0.1 | yes, on main | yes | k-linear refinement and finite-dimensional restriction of progenerator equivalences |
| 3.6 | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, on main | yes | trace and fusion identities, square identity, Verlinde for modular categories |
| 3.7 | FiniteGroupConjugacyAndCentralizers §0.1 | yes, in this pull request | yes | k(G) ≤ K ⇒ \|G\| ≤ K^(2^(K−1)) and finiteness |
| 3.8 | FiniteGroupConjugacyAndCentralizers §§0.3, 1.1, 1.3, 2.1, 2.2, 3.1–3.4, 3.7 | yes, in this pull request | yes | κ ≤ 50 ⇒ k ≤ 9; each of the 33 models found in the section named for it |

- Source locators checked against the text: [CGR] (2.12)–(2.15) (CGR lines 346–363), Proposition 1(b),(c) printed p. 10 (line 456), (2.25) printed p. 12, Theorem 2 and its S remark printed p. 13 (lines 593–607), (3.17) printed p. 19 (line 837), conclusion printed p. 35 (lines 1530–1532), reference [35] printed p. 38; [EGNO] Proposition 8.3.8 and Example 8.3.9, printed p. 199 (EGNO lines 9883–9897). All agree.
- Library declarations opened at the pin: `ModuleCat.toMatrixModCat`, `ModuleCat.matrixEquivalence`, `moritaEquivalenceMatrix`, `IsMoritaEquivalent.matrix` (`Mathlib/RingTheory/Morita/Matrix.lean`); `FDRep.char_orthonormal`; `Representation.ind`, `ind_mk`; the Maschke instance `IsSemisimpleModule k[G] V`; `TauCeti.basisIrreducibleCharacter`, `TauCeti.card_irreducibleCharacters`; `TauCeti.ClassFunction.basisOfIrreducibleCharacters`, `le_span_irreducibleCharacters`. All exist in the files named.
- Cross-roadmap citations resolved: 7 rows above; the scope paragraph's QuasiHopfAlgebrasAndTwists §§4.3–4.4 exist on main and at this head and consume, not supply.
- Record against the merge base: no layer or item removed, retitled or renumbered; 8 headings added; `Suggested.lean` and `metadata.toml` (`core = true`) unchanged; nothing changed outside the pull request's three folders and its fingerprint record. Fingerprint record: 13 units `editorial`, their text identical but for the Summary; kind correct.
- Dependency check: `depcheck: 170 roadmaps, 1172 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings, nothing else; the file is unchanged, so the one-tactic probes of the earlier reviews stand.
- Downstream use: "r(G) = κ(G), the 33 models have r ≤ 50 and pairwise inequivalent S, and r ≤ 50 forces k ≤ 9", 4 clauses: simple modules and r → §3.4 with `TauCeti.card_irreducibleCharacters`; S → §3.5; the models and κ → FiniteGroupConjugacyAndCentralizers §§1.1–3.7; k ≤ 9 → its §0.3. No clause without a provider.
- Filed text: none found. Pull request text against this head: title and description agree with it, except for C02.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData and FiniteGroupConjugacyAndCentralizers; the untwisted finite-group double is owned here, its extension to 3-cocycles by QuasiHopfAlgebrasAndTwists §§4.3–4.4, the explicit groups, κ and the class-number bounds by FiniteGroupConjugacyAndCentralizers, categorical fusion and Verlinde by BraidedFusionAndModularData; each side cites the other's owner and nothing is owned twice.

Source independence: changed passages only; 5 passages compared with 2 sources ([CGR] (2.12)–(2.15), Proposition 1, Theorem 2 and its remark, the pair model before (3.17); [EGNO] Example 8.3.9), none shared beyond formulas; largest share [CGR], 12 of the 14 added locators; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §§3.3–3.8 state the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), inside the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record, read at the earlier review) states the S/T formulas, the 33-group theorem and S-separation; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (imprint read in the text) states the double; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; cited only in the literature remark of §3.8, on which no target depends.
- The ribbon coproduct identity of §3.3 was checked through centrality of u, S(u) = u and v² = uS(u), not by expanding Δ(u) term by term.

## Source issues

- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, by its own formula (m²+7)/2 at m = 9; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says Z₂×S₃ has 44 primaries; it should be 32, the product 4·8; affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13: the source says the Frobenius group of order 21 has 32 primaries; it should be 25, the sum 5+7+7+3+3 of its formula (2.25); affects nothing.
- **Misprint** in CGR at Theorem 2, printed p. 13 and Proposition 1(g), printed p. 10: the source says PSL(2,7) has 35 primaries; it should be 32, the sum 6+5+3+4+7+7 of its formula (2.25); affects nothing.

## For the human reviewers

- Scope of §3.8: it makes the ranks and S-separation of 33 named groups targets of a roadmap on Hopf doubles, resting on a new group-catalogue roadmap added by the same pull request. Whether such finite lists belong here is yours to decide.
