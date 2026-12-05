# Review of CrystallineRepresentationsAndKisinModules (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1532 changed lines since `c5393aa`. Every added or changed passage was read in full and recomputed against the supplier sections on `main`: the definition of `N(L)` by Kisin's functor with its uniqueness (5.6 (a)), the new route of 5.7 (a) and the statement 5.7 (e), the rank formula 4.2 derived from the Bloch–Kato dimension formula, the fundamental sequence for `B_max` from the companion sequence (1.5 (c)), and the 24 statements moved out of the former Layer 7; no false statement was found. Changes are needed for one reason of record: the head removes Layer 7 and its sections 7.1–7.6, which the README on `main` has and which PadicPeriodRings on `main` cites (one finding, P1). There are two small corrections and two format notes, none blocking; whether the record rule should yield to the layering the description says the expert reviewers asked for is left to the human reviewers.

## R01 (P1) — The head removes Layer 7 and its sections 7.1–7.6, which the README on `main` has and which a roadmap on `main` cites

A layer of a roadmap on `main` keeps its id and its subject: the family's status file keys its coverage of this roadmap by "Layer 1" … "Layer 7", and other roadmaps cite the sections by number. At the merge base the README has `## Layer 7: Comparison with the standard theory` with sections 7.1–7.6 and 29 lettered statements (7, 7, 4, 5, 3, 3); the head has six layers and no heading 7.x. The pull request re-points the six roadmaps of the family that cited Layer 7, but PadicPeriodRings, which it does not touch, cites on `main` "ShortGRH/CrystallineRepresentationsAndKisinModules §§7.1(f), 7.2(a)" (§4.1, on the injectivity of Frobenius on `B_max`) and "ShortGRH/CrystallineRepresentationsAndKisinModules §7.2" (§4.1, on the `B_max` criterion); both citations point at nothing once this merges. The description says so itself ("its own pull request follows this one").

Of the 29 statements, 24 are still statements at the head (22 under new letters: 1.4 (f), (g), 1.5 (e), 2.1 (a), (b), 3.1 (a), (b), 3.4 (g)–(j), 3.5 (c)–(h), 3.7 (g), (h), 4.1 (e), (f), 4.2 (d); two merged into the bullets of 1.3). Five are now sentences of paragraphs headed *In standard terms* and no longer targets: 7.1 (b) (the de Rham presentation respects topology and filtration), 7.1 (g) (the fundamental sequence against that of `B_cris`), 7.4 (d) (the `β_{s,m}` determine the Weil–Deligne representation), 7.4 (e) (coefficients in `ℚ̄_p` for `β_{s,m}`), 7.6 (c) (the chart of a uniformiser is a Kummer chart for `G_K`).

The smallest repair that keeps the new arrangement of the proofs: restore `## Layer 7: Comparison with the standard theory` with 7.1–7.6 under their numbers and titles, each lettered statement with its statement; where the statement is now proved in an earlier section, its route in Layer 7 is one sentence naming that section ("this is 3.5 (c)"), and the five statements above stay statements there. No section of Layers 1–6 then needs Layer 7, the citations of PadicPeriodRings stay valid, and the family's roadmaps may cite either place.

## C01 — The description counts 33 lettered statements in the Layer 7 it dissolves; the README on `main` has 29

The description says the roadmap "had a Layer 7, "Comparison with the standard theory", with 33 lettered statements". At the merge base the layer has 29 (7.1: (a)–(g); 7.2: (a)–(g); 7.3: (a)–(d); 7.4: (a)–(e); 7.5: (a)–(c); 7.6: (a)–(c)), and the description's own account adds up to 29 (22 moved, two merged, five made remarks). The other four belong to an earlier head of this pull request, not to `main`. The sentence would be right as "with 29 lettered statements on `main` (33 at the earlier head of this pull request)", and the list of retitled sections would also name the title, Layer 5, 5.6, 5.8 and 5.9 ("value-field" replaced by "Breuil–Kisin"), which the head retitles as well as 1.4, 3.4, 3.5, 3.7 and 4.1.

## C02 — Untouched text: README, Conventions, the Hodge–Tate convention (line 77) names a roadmap that is not on `main`

The sentence gives the sign convention as "the convention of WachLatticesOverTheCyclotomicTower (Conventions)". No roadmap of that name is on `main` (it exists only in an open pull request), so a reader of the merged text cannot follow the pointer. The convention is already stated in full in the same sentence (`ℚ_p(1)` has the single jump `−1`); dropping the pointer, or pointing at the sign dictionary of PadicHodgeTheory §3.2 with the remark that its weights have the opposite sign (as 3.4 does), would do.

## N01 — Three `*Needs:*` lines do not match what their sections cite

3.1 (b) names ArithmeticGaloisRepresentations §1.5, and "Results taken from other roadmaps" lists it as used in 3.1, but the `*Needs:*` line of 3.1 (line 833) omits it. 3.4 (h) takes the label of `γ` from FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.2, which the `*Needs:*` line of 3.4 (line 1016) omits. The `*Needs:*` line of 5.6 (line 1801) lists §R07.4.15, which the text of 5.6 never cites.

## N02 — The paragraph *In standard terms* of 1.5 cites two roadmaps without their sections

"the lift of `ℚ̄_p` that PadicHodgeTheory supplies" and "of PadicPeriodRings" (lines 415–417) had the sections §0.3 and §4.3 in the text they come from; adding them back lets a reader find the statements.

## Previous findings

The previous review (of `c7633b6`) had no finding.

- C01 (the description omitted the new title of 7.6 and overstated what 5.6 cites) — repaired: the description is rewritten, section 7.6 is no longer in the head, and the sentence on what 5.6 cites is gone.
- N01 (the row for `ι` in the table of notation) — repaired: the row now reads "`ι, D_max(V)` | the inclusion of `B_cris` in `B_max`; `(B_max ⊗ V)^{G_K}` | 1.3, 3.5".
- N02 (`k` for the residue field and for a Kummer chart in 7.6 (d)) — repaired: 7.6 (d) is gone and the Conventions say "residue field `k` (outside Layer 5, where `k` is a Kummer chart)".

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| Layer 7 as a record (R01) | merge base against head | base: 7 layers, 7.1–7.6, 29 lettered statements | head: 6 layers; 24 statements kept, 5 as remarks; PadicPeriodRings cites §§7.1(f), 7.2(a), 7.2 | layer removed: R01 |
| 1.4 (g), `B_max^{G_K} = K_0` | any `K` | `K_0 ⊆ B_max^{G_K}`; `φ` injective, `σ`-semilinear into `K_0` | a `K_0`-space with a semilinear injection into `K_0` has dimension `≤ 1` | true |
| 1.5 (c) from the companion sequence | `a ∈ B_max`, `β ∈ B_dR` | target `(−φ(a), β + a)` gives `y'`; `y = y' − a` | `φ(y) − y = φ(a) − φ(a) + a = a`; `y − β = z ∈ B_dR⁺` | true |
| 1.5 (c), second statement | `y ∈ B_max ∩ B_dR⁺`, `φ(y) = y` | `y = φ(y) ∈ B_cris^{φ=1}`, image `0` in `B_dR/B_dR⁺` | kernel of the sequence of PadicPeriodRings §4.3 is `ℚ_p` | true |
| 1.6 (c), route | `S = Fil^m`, `S = 0`, `S = B_dR` | order `k ≠ 0`: leading coefficient in `ℂ_p(k)^{G} = 0`; `k = 0`: in `K_Γ` | after subtracting `a`, order `≥ 1` and `< m` is impossible | true |
| 2.5 (a), route | `a = c·b` | `φ(a)/φ(b) ∈ Frac(B_cris)^{G_L} = L_0`, equal to `σ(c)` | `φ(a − cb) = 0`, `φ` injective: `a = cb`, `p^n c ∈ W(k_L)` | true |
| 2.5 (b), `c ∈ Λ[1/p]` | chart belonging to `j` | `G_{K'} ⊆ j(Γ) = G_{K_Γ}`, so `K_Γ ⊆ K'` | residue field of `K_Γ` inside `𝔽_{p^f}`: `W(k_Γ) ⊆ Λ` | true |
| 2.2 (a) under the new definition of a chart (2.1) | `e = 0`; `e ≥ 1` | `e = 0`: `v = −p` is no unit, no data | `e ≥ 1`: `θ(z^e a + p) = 0`, valuation `1` in `O♭`: unit multiple of `ξ` | consistent |
| 3.4 (h), sign | `ℚ_p(1)` | jump `−1`; `jump(T, −1) = dim gr^{−1} D_dR = 1` (`t^{−1} ⊗ e`) | PadicHodgeTheory: weight `+1` counts `gr^{−1}` | agrees |
| 3.4 (j), `V` de Rham | crystalline over `L` | de Rham over `L` | `D_dR,L = L ⊗_K D_dR,K` (PadicHodgeTheory §3.3): `dim_K D_dR,K = dim V` | true |
| 3.5 (h), `D_pst` against `D_pcris` | `V` crystalline over `L` | `dim D_cris,L = dim V ≥ dim D_st,L ≥ dim D_cris,L` | `N = 0`; `D_pst = K_0^nr ⊗_{L_0} D_cris,L`; union of `D_cris,L'` | true |
| 3.7 (g), Weil pairs and `α` | `(s, m)`, `ℚ_p(1)` | `s` acts as `x ↦ x^{p^{−m}}`: `α(s) = −m`, `r_D(s) = s̄∘φ^m` | on `t^{−1} ⊗ e`: `p^{−m} = p^{α(s)}`; §F.6: `r(w) = w_D∘φ^{−f_K deg_K(w)}` | agrees |
| 3.7 (c) in standard terms | `σ = χ^{−d}ρ` | 3.2 (a) with `c = −d`: factor `p^{−mc} = p^{md}` | parameter of `ℚ_p(−d)` at `s`: `(p^{−m})^{−d} = p^{md}` | agrees |
| 4.1 (f), rank of `Z_f(T)` | `ℤ_p`; `ℤ_p(1)` | `rk T − h⁰ + h¹_f`: `1 − 1 + 1 = 1`; `1 − 0 + [K : ℚ_p]` | unramified homomorphisms: rank `1`; coboundaries `1` plus `H¹_f` of dimension `[K : ℚ_p]` | true |
| 4.2 (a) from Bloch–Kato | `ℤ_p`, `ℤ_p(1)`, `ℤ_p(−1)` | `rk T + n·#{u < 0}`: `1`, `1 + n`, `1` | `rk T − h⁰ + (n·dim D_dR/Fil⁰ + h⁰)`: `1`, `1 + n`, `1` | agrees |
| 4.2 (a), finite generation | torsion-free, separated, finite rank over `ℤ_p` | such a module is `ℤ_p^a ⊕ ℚ_p^b` | separated forces `b = 0` | true |
| 4.2 (c), `a = 0` | `y = y_1/f`, `σ(y_1) − y_1 = x` | `σ^f(y) − y = (f·x)/f = x` at the arithmetic Frobenius of `K` | `dim H¹_f(K, ℚ_p) = 1`: the unramified classes; `c` vanishes on inertia | true |
| 5.6 (a), `N(L)` is a Breuil–Kisin module | `N = φ^{−1}(c(𝔐 ⊗ 1))` | `φ^{−1}∘ι₁ = ι₀`: an `S`-module; `E^bφ(N) = φ^{−1}(ι₁(E)^bφ(X)) ⊆ N` | `T_D ⊆ (W(C♭) ⊗ L)^{φ=1} = L`, full rank and spanning: `T_D = L` | true |
| 5.6 (a), `ℤ_p(1)` | `ι₁` lattice `μ^{−1}` (§R07.4.16 Checks) | `N(L) = φ^{−1}(μ^{−1}) S e = τ^{−1} S e` | `M(L) = τ^{−1}A_inf e` (5.8, In standard terms) | agrees |
| 5.7 (a), new route | `α(x, y) = (x, y + h(x))` | `N(L ⊕ L') = N(L) ⊕ N(L')` by uniqueness; `α` preserves it | `α(n, 0) = (n, h(n))`: `h(n) ∈ N(L')` | true |
| 5.7 (e), dimension | `ℤ_p(1)`, `u = −1` | forms `e ↦ c·t`, in `Fil^1 = Fil^{−u}` | `D_dR(ℚ_p(−1)) = K'·t ⊗ e^∨`, `gr^1` of dimension `1 = jump(L, −1)` | agrees |
| 5.7 (e), extension of forms | `B_dR` over `A_inf` | `Hom_{A_inf}(M, B_dR) = Hom_F(F ⊗ M, B_dR)`, `F = Frac(A_inf)` | exact in `M`: `B_dR` is an injective `A_inf`-module | true |
| 5.8, step (1), `E^a N ⊆ S·φ(N)` | `x ∈ M(L)^𝒦` | `φ^{−1}(E^a x) ∈ M(L)`; `λ(E^a x) = E^aλ(x) ∈ 𝒦_0` | `(φ^1 M(L))^𝒦` is the `S`-span of `φ(N)` ((i)) | true |
| 5.8, In standard terms | `ℤ_p`, `ℤ_p(1)` | `φ(τ^{−1}e) = μ^{−1}e = ξ^{−1}·τ^{−1}e`; `ℤ_p`: `φ(M) = M` | `F` and `F^{−1}` over `A_inf[1/ξ] ∩ A_inf[1/φ(ξ)] = A_inf` iff `φ(M(L)) = M(L)` | true |
| 4.4, In standard terms | `ν` unramified | `β_{s,k}(y ⊗ e) = φ^k s(y) ⊗ ν(s)e = ν(s)·y ⊗ e` | PadicHodgeTheory §5.4: parameter `η₀|W` for `h = 0` | agrees |
| 6.2, In standard terms | sign | jumps in `[0, h]` | weights in `[−h, 0]` (3.4 (h)) | agrees |

- Changed passages read: every hunk of the README (overview, Conventions and table, 1.3–1.6, 2.1, 2.3–2.5, 3.1–3.7, 4.1, 4.2, 4.4, 4.5, 5.1, 5.6–5.9, 6.2, 6.4, the three closing lists) and the module docstring of `Suggested.lean`; untouched 2.2 (a), 5.3 and 5.9 were read against the new definitions of a chart and of `N(L)`.
- Record: 29 statements of the former Layer 7 traced one by one (24 kept as statements, 5 as remarks); in Layers 1–6 no section and no lettered statement is removed; the former definitions of a chart and of `N(L)` stay as stated theorems (2.1, 5.6, 5.8); no roadmap links to an anchor of a retitled heading.
- Source locators checked: Caruso2019 Theorem 4.3.6 and the paragraph after it (lines 2663–2698, printed pages 54–55): crystalline iff `B_μ`-admissible for `μ ≥ 1`, `B_1 = B_max`, and `D_μ → D_max` bijective for crystalline `V`, as the Origin of 3.5 says; Proposition 3.3.1 (line 1931).
- Cross-roadmap citations resolved on `main` (29): PadicPeriodRings §§1.1–1.5, 3, 4.1–4.3; NoncommutativeAndEquivariantIwasawa §F.6 (companion sequence with last map `((1−φ)x, x−y)`, `D_pst`, `r(w)`); PadicHodgeRegulators §§1.1, 1.5; SelmerIwasawaCohomology §4.9; PadicHodgeTheory §§0.1, 3.1–3.3, 3.5, 5.3, 5.4; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.2, R07.4.5, R07.4.12, R07.4.15, R07.4.16, R07.P7.1, R07.P7.2; AInfCohomology §AI.2.2; ArithmeticGaloisRepresentations §1.5; ProfiniteCohomology §§6.2, 7.2; LocalGaloisDeformationRings §§3.5, 6.11. `tateSen_H0` is declared in the `Suggested.lean` of PadicPeriodRings, as the docstring says.
- Direction check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; every supplier is a roadmap on `main`. The automatic checks all passed. Outside the folder the pull request changes only roadmaps of the family and the family index, all its own; no roadmap of the family at this head cites Layer 7 or a section 7.x of this roadmap.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; one `import Mathlib`, no `set_option`, no declaration, so no signature comparison and no one-tactic probe apply. Headlines (1.6 (a), 1.5 (c), 2.4 (b), 4.2 (a), 5.4, 5.5, 5.8, 6.2 (c), 6.4, the identifications 3.5 (d), 3.7 (h), 4.1 (e)): none statable at the pins, each named in the docstring with what it lacks; the docstring's section numbers agree with the head.
- Downstream use: the first statement of 5.8 as SelmerBoundsForAnticyclotomicTwists cites it, 4 clauses: Kummer chart and `Γ'` → 2.1, 2.4; jump lattice, forms, `M(L)^𝒦` → 5.6; Breuil–Kisin module of `L` restricted to `Γ'` and `N(L)` → 5.6 with §§R07.4.1, R07.4.2, R07.4.5, R07.4.12, R07.4.16; properties (a)–(i) → 5.8.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory (`main`), WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts; the period rings and the crystalline predicate are owned by PadicPeriodRings, `D_pst` and Fontaine's recipe by NoncommutativeAndEquivariantIwasawa, the Bloch–Kato conditions by SelmerIwasawaCohomology and PadicHodgeRegulators, Kummer frames and Kisin's functor by FiniteFlatGroupsAndIntegralPadicHodgeTheory, Wach lattices by PhiGammaModulesAndIwasawaCohomology, all cited and listed under "Not owned here"; `B_max`-admissibility, `Z_f(T)`, charts with `S_B`, and the description of `N(L)` by forms are owned here; nothing owned twice.

Source independence: changed passages only: 3 passages (3.5 (c), (d) with their route, and the remark of 1.3) compared with 1 source (Caruso2019 §§3.3, 4.3), none shared; 5 further changed passages (1.5 (c), 4.2, 5.6 (a), 5.7 (a), 5.7 (e)) set beside the supplier sections they cite, none shared; largest share of the README's source references is [ShortProof], whose text could not be read this round. The diff removes a layer and adds none; by the README's own file pointers Layers 2 and 5 both draw on the directory `Kisin` and Layers 1 and 2 on files of `Kisin` and `Crystalline`, so the layers do not map one to one onto that source's directories.

Research link: 5.6–5.8 identify the route's module with the Breuil–Kisin module of a crystalline lattice (Kisin 2006) and its Frobenius twist with the Breuil–Kisin–Fargues module (Bhatt–Morrow–Scholze 2018); Layers 3 and 4 tie the rest to Fontaine's crystalline representations, his Weil–Deligne recipe and the Bloch–Kato condition (Bloch–Kato 1990; Caruso 2019). Rests on the README's Origin lines and References.

## Not verifiable

- [ShortProof] pointers of the changed sections (`Kisin/FrameTheorem.lean`, `Kisin/Modules.lean`, `BlochKato.lean`): the sources service places the repository's host in no licence class, so the files were not read this round; the Method paragraphs were checked for consistency with the statements only.
- 1.3, "the kernel of `θ` on `B_cris⁺` is not `ξB_cris⁺`": no cached text states it at a locator (Caruso2019 Proposition 3.3.1 gives the principal kernel for `B_max⁺` only).
- Kisin 2006 and 2008, Bhatt–Morrow–Scholze 2018, Bloch–Kato 1990 at their locators: read only through the supplier sections, which this roadmap cites for the statements.
- The description's counts of umbrella items and roadmaps (3,008, 3,233, 3,022, "about 235") and its account of the independent readings: not reproducible from the files reviewed.

## Source issues

- none

## For the human reviewers

- The description says the expert reviewers asked on 5 December for identifications "in the section that introduces the object, not in a final layer"; the head removes Layer 7 for that reason, and the record rule makes the removal a finding (R01).
- The description says "It stays a draft", and announces the same dissolution for the comparison layers of 22 other roadmaps of the family.
- 5.6 (a), the route of 5.7 (a) and the first statement of 5.8 are not in the formal proof (README, 5.8, Method of the formal proof); they rest on the README's proof routes, recomputed in this review.
- Licence: [ShortProof], cited throughout, is a public repository whose host the sources service places in no licence class.
- Not tested: [ShortProof] has the largest share of the source references; its text and directory listing were not read this round.
