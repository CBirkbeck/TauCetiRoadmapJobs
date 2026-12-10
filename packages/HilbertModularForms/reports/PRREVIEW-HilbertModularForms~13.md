# Review of HilbertModularForms (pull request #5162 at 1953052)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1462 changed lines since `8ee26d4`. The previous review had no finding; its small correction on Layer 0 is repaired (§§0.1–0.3 now name the Tau Ceti declarations, all found at the pin), and its small correction on the description's list of citations is withdrawn, since the README at the merge base already cites the layer in question. The text added since then (the Hecke comparison on ramified nebentypus spaces in §§2.7, 5.7, 6.3, 6.6, 9.1, 9.3, and the comparison with AutomorphicBundles §12.25 in §6.5) was recomputed line by line and read against the supplier sections it cites, and no finding arises there or in the nine new sections. Accepted; one small correction (in the pull request's description) and two format notes, none blocking; one licence fact is left for the human reviewers.

## C01 — The description quotes an ending of §2.7's needs paragraph that the head no longer has

The description says of §2.7: "The paragraph now ends "…finite-level comparison; §§5.2, 6.1–6.2."". At this head the paragraph ends "finite-level comparison, R16.4.4 and R16.6.7; §§5.2, 6.1–6.2." (README lines 684–685): the Hecke comparison added two sections of GL2AutomorphicRepresentationsAndTransfer to the needs of §2.7, and the later paragraph of the description on §§2.7, 6.3, 9.1 and 9.3 mentions the new need of §6.3 only. A reader comparing the description with the diff finds a changed needs line that the text does not account for.

The quotation would read "…finite-level comparison, R16.4.4 and R16.6.7; §§5.2, 6.1–6.2.", with a clause that R16.4.4 and R16.6.7 are cited by the new degree-one item of §2.7. No file needs a change.

## N01 — Three changed sections cite sections that their needs lines do not list, and Layer 5's Dependencies do not mention what §5.7 now needs

The new sentences of §2.7 (lines 648–663) use §§5.4, 6.3 and 6.6; those of §9.1 (lines 3057–3061) and §9.3 (lines 3148–3151) use §§6.3 and 6.6; the needs lines are "§§5.2, 6.1–6.2" for §2.7, "2.4, 7.3, 7.4" for §9.1 and "7.2, 7.5, 9.2" for §9.3. In §2.7 listing them would close a cycle, since §§6.3 and 6.6 need §2.7; the sentence after its needs line ("the adelic identification is proved in Layer 6") would take a clause saying that the Hecke comparison is stated and proved in §6.6 and only quoted here. Likewise the Dependencies of Layer 5 (line 1704, "Layers 0–3; …") would take a sentence that §5.7 uses §§6.5, 6.6 and 7.1 for its comparisons only.

## N02 — Two names in code font in §6.5 are proposed names of another roadmap's section, declared in no Lean file

`HilbertConstantTerm.levelGroup` and `HilbertConstantTerm.levelGroup_lowerRight` (line 1947) are item names of AutomorphicBundles §12.25, which says of itself that it is specified in its README only. A reader who searches the libraries for them finds nothing. "its items *levelGroup* and *levelGroup_lowerRight*" would say what they are.

## Previous findings

- none: the previous report (of `46dbfa0`) had no finding.
- Its C01 (the description's list of citations omits GlobalNumberFields Layer 7): withdrawn. The README at the merge base already cites that layer, in §6.1 ("*Rests on:* 1.2, 1.5; Global Number Fields Layers 4 and 7"), so the description's sentence that Layer 1 is the new citation is right.
- Its C02 (untouched Layer 0 named no Tau Ceti declaration): repaired. §§0.1–0.3 each carry an *In Tau Ceti:* line (README lines 145, 178, 209); the 33 names were found at the pin, in `TauCeti/NumberTheory/ModularForms/Hilbert/Domain.lean`, `Holomorphy.lean`, `Slash.lean`, `TauCeti/NumberTheory/NumberField/InfinitePlace/Basic.lean` and `TauCeti/Analysis/Complex/UniformLimit.lean`, and the statements of the three sections are unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.7, the two laws agree on scalar finite units | `z ∈ 𝒪̂_F^×` scalar | central law `η(z)⁻¹`, `|z| = 1`; level law `∏_{v∣cond} η_v(z_v)⁻¹`; equal as `η` is unramified elsewhere | holds | none |
| §2.7, degree one: `χ_η(p) = η_p(p)⁻¹`, `χ_η(−1) = (−1)^k` | `p ∤ N`; `−1` | `1 = η(p) = 1·η_p(p)·χ_η(p)`; `1 = η(−1) = (−1)^k χ_η(−1)` | holds | none |
| §2.7 Check, order-three twist | `ζ = χ(u)` primitive cube root | right translation in the `χ²` space: `χ(u)⁻² = ζ⁻² = ζ`; inverse action `ζ²` | holds | none |
| §6.5, `ρ(ϖ⁻¹) = N𝔭^{k₀−2}⟨ϖ⟩` | definition of `⟨z⟩` at `z = ϖ` | `⟨ϖ⟩H = N𝔭^{−(k₀−2)} H(·, gϖ⁻¹)` | holds | none |
| §6.6, `A⁻ = η_𝔭(ϖ) N𝔭^{k₀−2} A⁺` | `N = 5`, `p = 2`, `k = 3`, `χ_η(2) = i` | `η_2(2) = −i`; `A⁻ = −2iA⁺`; `−i(a_{2n} + 4i a_{n/2}) = −i a_{2n} + 4a_{n/2}` | holds | none |
| §6.6, independence of `ϖ` | `ϖ = 5` and `10` at `p = 5` | `η_5(5) = 1`, `η_5(10) = i`; `A⁻` changes by `⟨2⟩ = i`, `5^{k−2}A⁺` does not | holds | none |
| §6.6, conductor of `ψ_Tr` and index `𝔪 = (y)𝔡` | `ℚ(√6)`, `𝔪 = 𝒪_F` | `(y) = 𝔡⁻¹`, `|y|_f = 24`; ideal `𝔡` would give `𝔪 = 𝔡² = (24)` | holds | none |
| §6.6, `a_W(𝔪, H_f) = ψ([𝔡𝔪⁻¹]) c(𝔪, f)` | general `𝔪`, `y = μt_c⁻¹` | left `|y|_f^{k₀−1} = N(rep c)^{k₀−1}N(μ)^{1−k₀}`; right `N(rep c)^{k₀−2}ψ(c)·N(rep c)N(μ)^{1−k₀}c(𝔪, f)` | holds | none |
| §6.6, action of `N𝔭^{k₀−2}A⁺` on `a_W` | `𝔭 ∤ 𝔫` and `𝔭 ∣ 𝔫` | `N𝔭·N𝔭^{1−k₀}a_W(𝔪𝔭) + η_𝔭(ϖ)⁻¹N𝔭^{2−k₀}N𝔭^{k₀−1}a_W(𝔪𝔭⁻¹)`, times `N𝔭^{k₀−2}` | holds | none |
| §6.6 against §5.4, `T_𝔭 = A⁻` on `c(𝔪, ·)` | unramified `ψ` | `ψ([𝔡⁻¹𝔪])[ψ(𝔭)ψ([𝔡𝔪⁻¹𝔭⁻¹])c(𝔪𝔭) + N𝔭^{k₀−1}ψ([𝔡𝔪⁻¹𝔭])c(𝔪𝔭⁻¹)]` gives §5.4 | holds | none |
| §6.6, Casselman comparison | `Δ`, `p = 2`, `k = 12` | `W° = −3/8`; `A⁺` on `π_unit`: `−3/4`; `2⁵·(−3/4) = −24`; `2¹⁰·2⁻⁵·(−3/4) = −24`; `2·(−12) = −24` | holds | none |
| §6.6, degree one `a_W((n), H) = a_n` | `y = n_f` | coefficient of `e(z)` in `n^{1−k}f(z/n)` is `n^{1−k}a_n`; `|y|_f^{k−1} = n^{1−k}` | holds | none |
| §6.6 Check, level 25 | `v_5(25) = 2`, conductor exponent `1` | R16.6.2: `a_p ≠ 0` iff `n = max(1, c)`; `2 ≠ 1`, so `a_5 = 0` | holds | none |
| §6.3, `π_f∨ = π_unit` and its data | degree one, `p ∤ N` | `π_f∨ = Π_Ψ ⊗ |det|^{−(k₀−2)/2}`; data `(a_p, χ_η(p)p^{k−1})`; `π_f`: `(χ_η(p)⁻¹a_p, χ_η(p)⁻¹p^{k−1})` | holds | none |
| Twist row, §§9.1, 9.3 | unramified `ψ` | `c(𝔪)/c(𝒪_F) = ψ(𝔪) a_W(𝔪)/a_W(𝒪_F)`; twist of `π_f` by `χ` twists `π_unit` by `χ⁻¹` | holds | none |
| §6.5, level-group eigen-submodules | `ℚ(√5)`, `7 ∣ 𝔫`, `k = (2, 2)` | `φ⁸ = φφ̄ = −1`, order `16`; `2¹⁶ ≡ 2 mod 7`, so `2 ∉ ⟨φ⟩`; `ρ(δ)H = η_7(2)⁻¹H = ζH = ϑ(2)H` | holds | none |
| §6.5, vanishing of `[ψ]` | `ε ∈ 𝒪_F^×` scalar | right translation `ϑ(ε)`; left invariance and §0.3 `N(ε)^{k₀}` | holds | none |
| §5.7, product `⋆` | `E₂` over `ℚ(√5)` | `2·120 = 240 = 240σ₃(𝒪_F)`; `1200 + 14400 = 15600 = 240·65` | holds | none |
| §5.7, `T_(2)` on `E₂` and *Double cosets* | `ψ = 1`, `k₀ = 2`; degree one | constant `1 + 4 = 5`, `c((2)) = 600`; `χ⁻¹(p) = η_p(p)⁻¹ = χ_η(p)` | holds | none |
| §7.8, `U_𝔭` on the old plane and stabilizations | `E₂`, `𝔭 = (2)`, roots `1, 4` | `U_𝔭f_α = aιf − αβV_𝔭f − βιf = αf_α`; `f_4`: `0`, `480`; `f_1`: `−3`, `120` | holds | none |
| §7.8, higher depth | `e = 3`, `𝔭 ∤ 𝔪` | `U_𝔭(x_0 − ax_1 + cx_2) = ax_0 − cx_1 − ax_0 + cx_1 = 0`; polynomial `X²(X² − aX + c)` | holds | none |
| §3.6, coefficient bound | `ℚ(√5)`, `𝔫 = (5w − 2)` | `dim M_2 = 1 + 2 = 3`; ideals of norm `≤ 3`: `𝒪_F`; `1 + 1 < 3`, so `B ≥ 4` | holds | none |
| §2.8 Check, `Cl_{(3)∞}` | `ℚ(√5)`, `𝔫 = (3)` | `8·2²/16 = 2`; `w` of order `8` in `𝔽₉^×`, `w^{8ℤ}` of index `16` in `±w^ℤ` | holds | none |
| §2.9 Check | `μ = w/√5` | conjugates `0.7236…`, `0.2764…`, trace `1` | holds | none |
| §6.7 Check, scaling of `A` | `A ↦ 2A` | `2^{n(k−2)}·4^{n(1−k)}·2^{nk} = 1` | holds | none |
| §7.9, pairing | weight `0`; `𝔫 = (5w − 2)(8)` | `⟨T, 1⟩ = 0`; minimal polynomial `X²(X² + 3X + 4)`, not reduced | holds | none |
| §§0.1–0.3, *In Tau Ceti* lines | 33 names | all declared at the pin; `slash_scalar` states `N(a)^{k₀−2}`, `slashFactor` the exponent `k_w + m_w − 1` | holds | none |
| Description, citations of GlobalNumberFields | needs of §§2.8, 6.5 against the merge base | base §6.1 cites Layers 4 and 7, and Layers 2, 9 elsewhere; Layer 1 at no place; description names Layer 1 as new | holds | none |
| Description, ending of §2.7's needs | README lines 684–685 | head: "finite-level comparison, R16.4.4 and R16.6.7; §§5.2, 6.1–6.2." | out of date | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | GL2AutomorphicRepresentationsAndTransfer R16.1 (R16.1.6), R16.4.4, R16.6.7 | yes, on main | yes | `Eig(f)`: `p s_p = χ(p)p^{k−1}`; R16.6.7: `K₀(N)` acts by `χ(d)⁻¹` |
| §2.7, §5.7 | NoncommutativeAndEquivariantIwasawa §F.5 | yes, on main | yes | parallel-weight spaces, coefficients, Hecke operators |
| §2.8 | GlobalNumberFields Layers 1, 2, 7, 9 | yes, Completed | yes | ray class groups, characters, conductors |
| §5.7 | GL2AutomorphicRepresentationsAndTransfer R16.6.7 | yes | yes | item 3, coefficients on the marked Tate curve |
| §5.7 (text) | IntegralIwasawaTheory §9.3 | yes | yes | named as owner of lattices, not used |
| §6.3 | GL2AutomorphicRepresentationsAndTransfer R16.4.4, R16.3 | yes | yes | unitary root scaling `q^{−(k−1)/2}` |
| §6.5 | AdelicAlgebraicGroups §§4.2, 5.2, 5.4 | yes, at this head | yes | §5.4 added by this pull request |
| §6.5 | AutomorphicBundles §12.25 (and §11.9 in the text) | §12.25 at the head of #5133 only; §11.9 on main | yes | description names #5133 as merging first; that head does not cite this roadmap |
| §6.5 | GlobalNumberFields Layers 1, 7 | yes | yes | sign map, `rayClassQuotient` |
| §6.5 | GL2AutomorphicRepresentationsAndTransfer R16.1.6 | yes | yes | restriction isomorphism |
| §6.6 | AdelicAlgebraicGroups §5.4 | yes, at this head | yes | *Changing the level at one prime* |
| §6.6 | GL2AutomorphicRepresentationsAndTransfer R16.4.2–R16.4.4, R16.5.4, R16.6.1–R16.6.2, R16.6.7 | yes | yes | `vol(F\𝔸) = 1`, trace character, `α_pβ_p = χ(p)`, `a_n = n^{k/2}W°_unit(diag(n_f, 1))` |
| §6.6 | AutomorphicLFunctionsAndLocalFactors AL.2.2.1, AL.2.2.3–AL.2.2.5 | yes | yes | lower-last-row `ω_π(d)` line; unramified twist `χ(det g)W` |
| §6.7 | AdelicAlgebraicGroups §§3.1, 3.6 | yes | yes | items *Adelic Iwasawa decomposition and integration formula*, *Finitely many cusps* |
| §6.7 | OrdinaryAutomorphicFormsAndModularityLifting §2.13 | yes, at this head | yes | `𝔦_𝒜`, `𝔪_𝒜`, `c_𝒜(0, ·)`, `Γ_{1,λ}(𝔫)` |

- Downstream use: the Hecke action on coefficients of a form with ramified nebentypus, 5 clauses: the space → §§2.7, 6.5; the coefficient `a_W` → §6.6 with R16.4.2; the operator → §6.6 *Hecke cosets*; the character value → §2.7 with §2.8; the degree-one comparison → R16.6.7.
- Source locators checked against the text: 8. Dembélé–Voight (7.10), p. 37, and (7.13)–(7.14), p. 38 (`dembele-voight` lines 1847–1918), for §§2.7 and 6.3; Dasgupta–Kakde, arXiv:2010.00657v3, (90)–(91), p. 45, §7.2.6, p. 46, (92), p. 47, (97) and the display after it, p. 48, for §§2.8 and 5.7.
- Library declarations opened at the pin: 53 (the 33 of Layer 0 and 20 named by §§2.8, 2.9, 6.5–6.7), each found with its file.
- Cross-roadmap citations resolved: 15 rows above; every roadmap cited is on main, one section (AutomorphicBundles §12.25) only at the head of #5133.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HilbertModularForms/Suggested.lean` gives eleven `declaration uses sorry` warnings and nothing else. The pull request changes no Lean file, so the binder comparison and the one-tactic probe of earlier reviews stand.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file changes outside the three roadmap folders.
- Record: 12 layers at the merge base, all kept with their titles; 0 headings removed, 11 added; the one removed sentence group (end of §2.7's API list) stands rewritten in place.
- Overlap check: read BianchiModularForms, SiegelModularForms, LFunctions (main), HilbertModularSurfaces, ModularForms (open); nothing shared beyond what the README cites: the `Γ₁(𝔫)`-level cusps and normalised constants, owner OrdinaryAutomorphicFormsAndModularityLifting §2.13; the level-group eigen-submodules, owner AutomorphicBundles §12.25; the degree-one normalized newvectors, owner GL2AutomorphicRepresentationsAndTransfer R16.6.7. Eight open tree-wide pull requests add their own §6.5 here; the description names them, and the second to merge renumbers its addition and its citations.
- Source independence: changed passages only: 5 passages compared with 2 sources (`dembele-voight`; Dasgupta–Kakde, arXiv:2010.00657v3), none shared beyond formulas; largest share `dembele-voight`, 11 of about 30 locators in the layers; arrangement not compared, no layer added, removed or reordered.
- Research link: the new sections state the nebentypus signs, normalised expansions, level raising, Hecke constant terms, cusps and Hecke duality that Dasgupta–Kakde (2020), *On the Brumer–Stark Conjecture*, §7.2, use for group-ring-valued Hilbert modular forms, and compare them with Casselman newvectors; rests on the README and that source.

## Not verifiable

- The description's statements about the outputs of `gen_umbrella.py`, `check_roadmap_topics.py` and `check_roadmap_areas.py`, and about numerical tests of OrdinaryAutomorphicFormsAndModularityLifting §2.14(d): runs of tools outside the head.
- Whether #3027 still edits AdelicAlgebraicGroups: its head was not among the files read.
- Agreement of the numbering of arXiv:2010.00657v3 with the published version: only the arXiv text was read, and the README cites that version.
- The seeded targets in untouched text (§§0.4, 1.4, 3.2, 3.4, 4.2, 5.1, 5.2, 5.5, 6.4, 7.1, 7.3, 7.6, 7.7) were not reopened: the change does not affect them.

## Source issues

- **Misprint** in dembele-voight at §7, the cocycle relation before (7.10), printed p. 37: the source says the relation for `j` holds for all `g, h` in the group, after writing it with `γ, δ`; it should be quantified over `γ, δ`; affects nothing.

## For the human reviewers

- **Licence.** The description says the list of sections came from a survey of an external Lean repository (liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12); this pull request adds no Lean, and the README names only Mathlib and Tau Ceti declarations.
