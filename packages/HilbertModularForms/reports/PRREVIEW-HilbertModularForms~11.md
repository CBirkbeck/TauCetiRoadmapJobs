# Review of HilbertModularForms (pull request #5162 at e0866ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1229 changed lines since `d53a00b`. The previous review's one finding and its small corrections and format note about changed text are repaired at this head: §6.7 now identifies its cusps and constant terms at `K₁(𝔫)` with those of OrdinaryAutomorphicFormsAndModularityLifting §2.13 and cites that section, and the stated factor between the two normalisations recomputes correctly. No finding remains. There is one small correction, about untouched Layer 0 text and for a separate pull request, and no format note; one licence fact is left for the human reviewers.

## C01 — Untouched text: Layer 0 (§§0.1–0.3 of `TauCetiRoadmap/HilbertModularForms/README.md`) names none of the Tau Ceti declarations that now realise it

A reader of §§0.1–0.3 cannot tell that the domain, the group, holomorphy and the slash exist in the library, although the new §6.7 already uses `gl2Pos` as `GL₂⁺(F)`. At the pin, `TauCeti/NumberTheory/ModularForms/Hilbert/Domain.lean` has `TauCeti.HilbertModularForm.UpperHalfSpace` and `gl2Pos`, `Holomorphy.lean` has `IsHolomorphic`, `tracePairing` and `expTrace`, and `Slash.lean` has `Weight` and `slashFactor`. §§0.1–0.3 would each gain an *In Tau Ceti:* line naming them, in a separate pull request. This pull request did not write that text and is not asked to change it.

## Verified sound

Repair of the previous review's remarks (head `5556c3e`), each checked at this head:

- R01 (two owners of the `Γ₁(𝔫)`-level cusps): repaired. §6.7 gains the item *The level `K₁(𝔫)`* ("the cusps and constant terms at `U = K₁(𝔫)` are those of OrdinaryAutomorphicFormsAndModularityLifting §2.13 … used as they stand"), §2.13 is in §6.7's *Needs*, in Layer 6's Dependencies, under *Consumed, not redefined* and in a new *Exact supplier contracts* subsection. The comparison is recomputed in the table.
- C01 (§2.7's needs): repaired; the paragraph ends "finite-level comparison; §§5.2, 6.1–6.2." and the graph stays acyclic (table).
- C02 (integral lattice of §7.9 against §5.7's scope): repaired; §5.7 now assigns to the two suppliers "the integral lattices built with them" and says how `S_{𝒪_L}` differs. Both supplier descriptions match those READMEs (table).
- C03 (order against the eight conflicting pull requests): repaired in the description ("This pull request is the one rebased").
- C04 (description against the head): repaired; the list of new citations matches the *Needs* lines of §§2.8, 5.7, 6.5, 6.6, 6.7.
- C05 (Layer 0 without *In Tau Ceti* lines): untouched text, not repaired; it is C01 above.
- N01 (§3.6's Check): repaired by the sentence "The second Check below also uses §§1.4, 4.3, 5.2 and 7.2, for its example only."

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.7 `K₁(𝔫)`: groups | `𝔟 = t_λ𝔡`, `c = λ[𝔡]` | `Γ₁(𝔫)_𝔟`: `b ∈ 𝔟⁻¹`, `c ∈ 𝔫𝔟`, `d ≡ 1`, unit det ≫ 0; `Γ_{1,λ}(𝔫)`: `β ∈ (t_λ𝔡)⁻¹`, `γ ∈ t_λ𝔡𝔫`, `δ ≡ 1` | equal | none |
| §6.7 `K₁(𝔫)`: coefficient scaling | `𝔪 = (b)t_λ⁻¹` | §2.13: `a(b; f_λ)N(t_λ)^{−k/2}`; here: `[𝔪] = [rep(c)⁻¹𝔡] = λ⁻¹`, `μ = b`, coefficient of `N(𝔟)⁻¹H(·, g_c)`; equal for `f_λ = N(t_λ)^{k/2}N(𝔟)⁻¹H(·, g_c)` | holds | none |
| §6.7 `K₁(𝔫)`: `𝔦(A⁻¹g_c)` | `A = (α β; γ δ)` | bottom row of `A⁻¹g_c` is `det⁻¹(−γ, αt_c)`: ideal `(det A)⁻¹(γ𝒪 + α𝔟) = (det A)⁻¹𝔟𝔦_𝒜` | holds | none |
| §6.7 `K₁(𝔫)`: constant-term factor | general `A` | §2.13 side: `N(det A)N(𝔟)⁻¹N(𝔦_𝒜)^{−k}a_0`; this side: `(N(det A)/N(𝔟))^{1−k}·N(det A)^kN(𝔟)^{−k}N(𝔦_𝒜)^{−k}a_0`, the same | holds | none |
| §6.7 `K₁(𝔫)`: `B⁺` law against §2.13's sign law | `B = (u v; 0 w)`, `x ↦ B⁻¹x` | `ν_k(B) = N(det B)^{k−1}N(w)^{−k}`; times `N(det B)^{1−k}` and `∣N(w)∣^k` gives `sgn(N(w))^k` | agree | none |
| §6.7 new Check, `A = 1` | `x = g_c` | `∣det x∣_f = N(𝔟)⁻¹`, `𝔦(x) = 𝔟`: `N(𝔟)^{k−1−k} = N(𝔟)⁻¹`; without the first factor `N(𝔟)^{−k}` | holds | none |
| §6.7 new Check, `A ↦ 2A` | `x ↦ 2⁻¹x` | exponents of `2`: `n(k−2) + 2n(1−k) + nk = 0` | holds | none |
| §6.7 kernel statement at `K₁(𝔫)` | `S_k(𝔫)` against `S_k(K₁(𝔫))` | factor nonzero, and `A⁻¹g_c` meets every cusp; `c_𝒜 = 0` for all pairs iff `a_0(H, ·) = 0` | holds | none |
| §2.7 *Needs* (changed) | graph with §§6.1–6.2 | 6.1 → 1.2, 1.5; 6.2 → 0.3, 2.3, 2.5, 3.3, 6.1; 3.3 → 2.1, 2.4, 2.6; 5.2 → 2.3, 5.1; none reaches 2.7, 2.8 or 6.5 | no cycle | none |
| §5.7 *Scope* (changed) | the two suppliers' texts | §F.5: "coefficient valuation ring `O`", all-cusp lattice; §9.3: `groupRingHilbertCuspSpace` "over the actual character order"; §7.9: `k₀ ≥ 1`, any weight §7.5 covers | accurate | none |
| §5.7 `V_𝔮`, `T_𝔮` constants against source | `λ ↦ λ𝔮` as `c ↦ c[𝔮]` | source (92): `c_λ(0, f∣𝔮) = c_{λ𝔮}(0, f)`; display after (97): `c_{λ𝔮⁻¹} + ψ(𝔮)N𝔮^{k−1}c_{λ𝔮}`; README: `ξ₀(c[𝔮])`, `a_0(f_{c[𝔮]⁻¹}) + ψN𝔮^{k₀−1}a_0(f_{c[𝔮]})` | match | none |
| §5.7 Check, `E₂ ⋆ E₂` over `ℚ(√5)` | `𝔪 = 𝒪_F`, `(2)` | `2·120 = 240`; `2·600 + 120² = 15600 = 240·65` | holds | none |
| §3.6 added sentence | sections the Check uses | §1.4 (cusp count), §4.3 (`E₂`), §5.2, §7.2; none in the *Needs* line, all marked for the example only | accurate | none |
| `TauCeti.HilbertModular.cuspIdeal` (§6.7) | definition at the pin | `spanSingleton a + spanSingleton c * b⁻¹`; README: `y₁𝒪_F + y₂𝔟⁻¹`; `cuspIdeal_mul_mul` scales by `(x)` | as described | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | GL2AutomorphicRepresentationsAndTransfer R16.1, finite-level comparison | yes, on main | yes | citation unchanged |
| §2.8 | GlobalNumberFields Layers 1, 2, 7, 9 | yes (Completed) | yes: signs, moduli, ray class groups, characters | |
| §5.7 | NoncommutativeAndEquivariantIwasawa §F.5 | yes, on main | yes: `hilbertQExpansion`, Hecke operators, lattice over a valuation ring, `k ≥ 2` | comparison only |
| §5.7 | IntegralIwasawaTheory §9.3 | yes, on main | yes: lattice over the character order | named in *Scope* only |
| §6.5 | AdelicAlgebraicGroups §§4.2, 5.2, 5.4 | yes; §5.4 added in this pull request | yes: strong approximation, levels, `Γ_{g,U}`, components | |
| §6.5 | GlobalNumberFields Layers 1, 7 | yes | yes: sign surjectivity, `rayClassQuotient` | |
| §6.5 | GL2AutomorphicRepresentationsAndTransfer R16.1.6 | yes | yes: restriction isomorphism | |
| §6.6 | AdelicAlgebraicGroups §5.4 | yes | yes: level change at one prime | |
| §6.7 | AdelicAlgebraicGroups §§3.1, 3.6 | yes | yes: Iwasawa decomposition, finitely many cusps | |
| §6.7 | OrdinaryAutomorphicFormsAndModularityLifting §2.13 | yes, added in this pull request | yes: `Γ_{1,λ}(𝔫)`, `M_k(𝔫)`, `cusps(𝔫)`, `𝔦_𝒜`, `𝔪_𝒜`, count, admissibility, `c_𝒜(0, ·)`, every `k ≥ 1` | used for `k ≥ 2`, `F ≠ ℚ` |

- Source locators checked against the text: 4 in Dasgupta–Kakde, arXiv:2010.00657v3 ((90)–(91) p. 45, §7.2.6 p. 46, (92) p. 47, (97) with the display after it p. 48; `dk-bs` lines 1689–1695, 1715–1730, 1733–1742, 1796–1805). Of the seeded sample only §5.7 lies in changed text; §1.5 is cited by the new item and supports the choice `rep c = t_λ𝔡`; the others are untouched.
- Library declarations opened at the pin: 12 (`cuspIdeal`, `cuspIdeal_mul_mul`, `gl2Pos`, `slashFactor`, `Weight`, `IsHolomorphic`, `expTrace`, `map_det_level1`, `integralGL_diagGL_mem_level1`, `exists_raisesDegree_mul_integralGL`, `GL2Borel.stabilizer_infty`, `GL2Borel.quotientEquivOnePoint`); all exist and agree with the text.
- Cross-roadmap citations resolved: 10 rows above, all found.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularForms/Suggested.lean` gives eleven `declaration uses sorry` warnings and nothing else; the change touches no Lean file, so no signature or padding probe was needed.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 164 edges, 0 problem(s)`, no UPWARD or CYCLE line; OrdinaryAutomorphicFormsAndModularityLifting is earlier in the merge order and its README does not name HilbertModularForms. No file changes outside the three roadmap folders.
- Record: no layer or item of the README at the merge base is removed or retitled; the folder's one deleted line is the end of §2.7's needs paragraph. Added lines hold no hidden text, gap wording or pull-request number.
- Overlap check: read BianchiModularForms, SiegelModularForms, LFunctions (main), HilbertModularSurfaces, ModularForms (open); shared: the `Γ₁(𝔫)`-level cusps and normalised constants, owner OrdinaryAutomorphicFormsAndModularityLifting §2.13, cited by §6.7; integral lattices, owners NoncommutativeAndEquivariantIwasawa §F.5 and IntegralIwasawaTheory §9.3, with §7.9's lattice distinguished in §5.7. Eight open tree-wide pull requests add a different §6.5 here; the description says this one is rebased, and the second to merge renumbers its addition and its citations.
- Source independence: 7 passages compared with 3 sources (changed passages only: §§2.8, 5.7 and the new item of §6.7 against arXiv:2010.00657 §7.2, §6.7 against arXiv:2010.00650 §§2–3, the slash against Dembélé–Voight (7.10)), none shared beyond formulas; largest share dembele-voight; arrangement not compared, no layer added, removed or reordered.
- Research link: the new sections give the nebentypus signs, normalised expansions, level-raising and Hecke constant terms, cusps and integral Hecke duality that Dasgupta–Kakde (2020), *On the Brumer–Stark Conjecture*, §7.2, use for group-ring-valued Hilbert modular forms; rests on the README and that source.

## Not verifiable

- The description's statements about the outputs of `gen_umbrella.py`, `check_roadmap_topics.py` and `check_roadmap_areas.py`: runs of tools outside the head.
- Agreement of the numbering of arXiv:2010.00657v3 with the published version: only the arXiv text was read, and the README cites that version.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the list of sections came from a survey of an external Lean repository (liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12); this pull request adds no Lean, and the README names only Mathlib and Tau Ceti declarations.
