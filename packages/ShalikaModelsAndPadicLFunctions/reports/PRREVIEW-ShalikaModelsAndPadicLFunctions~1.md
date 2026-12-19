# Review of ShalikaModelsAndPadicLFunctions (pull request #7238 at c7cf830)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all in how Layer 2 and the conventions are tied to their inputs. The non-Q-criticality notions of §2.1 are not those of the source, the archimedean factor and period of the interpolation formula of §2.4 rest on a period relation that no target states, the cited ray class tower is the wide one where the narrow one is needed, and §2.5 uses Galois-theoretic and analytic inputs that no `*Needs:*` line names. The formulas checked (both local factors at p, the slope bound, the growth, the degree t, the Manin relation) agree with the sources and with the classical GL₂ case. There are six small corrections and three format notes, none blocking; nothing is left for a human beyond the note below.

## R01 (P2) — §2.1 describes non-Q-criticality as a top-degree condition and strong non-Q-criticality as an all-degrees condition, which is not the pair of notions the cited theorems use

An implementer who defines the two notions from the sentence "Distinguish non-Q-criticality in top degree from strong non-Q-criticality in all degrees" (§2.1, line 242) gets hypotheses weaker than those under which §§2.5–2.6 are proved. In BDW Definition 3.14 (BDW lines 1079–1084) a refined representation is non-Q-critical at a level K when the specialisation map is an isomorphism on the generalised eigenspaces of compactly supported cohomology in every degree; it is strongly non-Q-critical when this holds for every admissible level K and also for cohomology without supports. So the README's "strong" notion (all degrees, one level, compact supports only) is the source's plain notion, and Theorem 7.6(a) ("for any K", BDW line 2691) and Theorem 8.11 are stated with the source's strong notion.

The smallest change: replace the sentence by the two definitions as the source has them (all degrees of `H_c` at the level K; all levels K and both `H_c` and `H`), and say in §2.4 that the lift used there is the one in degree t.

## R02 (P2) — The factor `e_∞` and the single period `Ω_π^ε` of the formula in §2.4 need the archimedean period relation across critical j, which no target states and nothing cites

The formula of §2.4 has one period `Ω_π^ε` for all critical j and the explicit factor `e_∞(π,χ,j) = i^(−jnd) L(π_∞⊗χ_∞, j+1/2)`. Layer 0 does not give this. §0.3 proves nonvanishing of the archimedean functional by Sun's theorem and the algebraicity formula of GR Theorem 7.1.2, in which the archimedean quantity `ω(Π_∞,m)` depends on the critical point m in an unspecified way (GR lines 1255–1266, 1476–1488). What turns this into `e_∞` is BDW Theorem 5.17 (BDW lines 1766–1787): after rescaling the generators at infinity, the archimedean zeta integral at j equals `i^(−jnd) L(π_∞⊗χ_∞, j+1/2)`. The source obtains it from Sun (Duke 2019, Thm. 5.5), Jiang–Sun–Tian (*Period relations for standard L-functions of symplectic type*, Thm. 3.12) and Geng (Thm. 8.6), together with the comparison of branching normalisations in BDW Proposition 5.14. None of these appears in the README, so §2.4 cannot be proved from its `*Needs:*` line.

The smallest change: add to §0.3 a target stating the relation (for each sign ε and all critical j, the archimedean zeta integral of the chosen generator is `i^(−jnd) L(π_∞⊗χ_∞, j+1/2)` up to one nonzero constant independent of j) with those locators, add the three works to the references, and say that `Ω_π^ε` in §2.4 is the period for the generator so normalised.

## R03 (P2) — ClassFieldTheory §13.2 builds the tower of ray class groups with trivial infinite part, so it does not supply the narrow tower `Γ_p = lim Cl_F⁺(p^β)` that the conventions, §1.2 and the supplier contracts take from it

ClassFieldTheory §13.2 says "every modulus in this section has trivial infinite part" and proves its statements for `Cl_(f p^n)` (README of that roadmap, line 2104). The roadmap needs the narrow groups: the evaluation of §1.2 lands in `𝒪[Cl_F⁺(p^β)]`, `χ_cyc` is a character of `Γ_p`, and the sign `ε = (χ χ_cyc^j η)_∞` separates the components. For F = ℚ the two towers differ: the wide limit is `ℤ_p^×/{±1}` and the narrow one `ℤ_p^×`; `χ_cyc(−1) = −1`, so `χ_cyc` is not defined on the wide limit, and odd and even characters are no longer distinguished.

The smallest change: state the narrow tower in this roadmap (the limit over β of the ray class groups of the moduli `p^β` times all real places, its Artin isomorphism and the unit exact sequence with totally positive units), citing ClassFieldTheory §13.1 for ray class fields of moduli with real places; or add that statement as a new section at the end of Layer 13 of ClassFieldTheory in this pull request and cite it.

## R04 (P2) — §2.5 uses Galois representations, local–global compatibility and a nonvanishing theorem that its `*Needs:*` line does not name, and §1.2 uses strong approximation without a supplier

§2.5 requires "absolute irreducibility of the attached Galois representation" and proves parts (d) of BDW Theorem 7.6, but lists only §§2.1–2.2, 2.4 and PadicFamilies. The source's proof of (d) (BDW §7.1.2 and §§7.5–7.6, lines 2681–2688 and 2970–3000) uses: the Galois representation of a regular algebraic cuspidal representation of GL₂ₙ over a totally real field; local–global compatibility at v ∤ p up to semisimplification, to equate the Whittaker conductor with the Artin conductor; and a pseudo-character over the family lifted to a representation. The regular-weight case of the nonvanishing hypothesis (BDW Lemma 7.4) uses the Jacquet–Shalika nonvanishing theorem on the edge of the critical strip. These are on main: AutomorphicGaloisRepresentationsPartII §AG2.4.1 (existence over totally real fields) and §AG2.5.2 (the semisimplified comparison), and AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 (nonvanishing on the boundary). In §1.2 the component computation uses strong approximation for SLₙ, which AdelicAlgebraicGroups §4.2 states, and it is not cited either.

The smallest change: add these sections to the `*Needs:*` lines of §2.5 and §1.2 and to the supplier contracts, after checking that each states the case used; state the pseudo-character over the family as a target of §2.5 or cite its owner.

## C01 — Five locators point to the wrong section of the right source

Each statement is in the source, at another place. In §0.1, the local uniqueness results are cited in GR Remark 3.8.2, not §3.2 (which only defines local models). In §0.3, the rational structure on the Shalika model is GR §§3.7–3.8 (Lemma 3.8.1), not §3.9, which chooses the compatible vector; and Sun's nonvanishing theorem is GR §6.6 (Theorem 6.6.2), not §6.4, which is Poincaré duality. In §2.1, BDW §3 has four subsections, so "§§3.1–3.5" should be §§3.1–3.4. In §2.5, the nonvanishing for regular weight is BDW Lemma 7.4 and Remark 7.7 in §7.1; §7.6 is the level-switching argument. The GR numbers are those of arXiv v5, which the BDW bibliography also uses.

## C02 — The reference BDGJW gives a journal that does not exist under that name

"J. Amer. Math. Res. 3 (2025)" should be *Journal of the Association for Mathematical Research* 3 (2025), 161–236 (Crossref, DOI 10.56994/jamr.003.002.002; BDW's own bibliography agrees).

## C03 — `Suggested.lean` states no result of the roadmap: its one declaration is a rewrite by a Mathlib lemma, and its docstring does not say which headline theorems are not statable

`shalikaBlock_mul` is proved in the file by `simp [Matrix.fromBlocks_multiply]`, so it asks an implementer for nothing. The headline theorems (the algebraicity formula, the ordinary measure, the finite-slope interpolation, the family) need cuspidal automorphic representations of GL₂ₙ and cohomology of arithmetic quotients, which the pins lack; the module docstring should say so, naming each and what it lacks. If the block identity is kept as a sanity check on the group law, mark it as one.

One target is statable now, should the author want the file to test something: local uniqueness of Shalika functionals (§0.1). Written in the form AutomorphicLFunctionsAndLocalFactors uses for Whittaker uniqueness, with `GL (Fin n ⊕ Fin n) F`, a continuous character `η : Fˣ →* ℂˣ`, `ψ : AddChar F Circle` and the condition `ℓ(π(g)v) = η(det a) ψ(tr X) ℓ(v)` for `g = fromBlocks a (a*X) 0 a`, it elaborates against Mathlib alone with `[IsNonarchimedeanLocalField F] [CharZero F]`.

## C04 — The headline statements are given by reference to the source's numbered conditions, and several of its terms are used without definition

A reader without BDW open cannot write the hypotheses of §§2.3–2.6: "Condition 2.8′", "the hypotheses of Theorem 6.23", "H-regularity", "a nonzero Deligne-critical value at p", "Shalika new vector" and "Shalika refinement" are never defined in the README. Each is one clause: at v | p, `π_v = Ind θ_v` is spherical with `θ_(v,i) θ_(v,n+i) = η_v` and `α_v = q_v^(n²/2) ∏_(i>n) θ_(v,i)(ϖ_v)` a simple eigenvalue (BDW Proposition 2.7, Conditions 2.8′); `λ_(σ,1) > … > λ_(σ,n)` and `λ_(σ,n+1) > … > λ_(σ,2n)` (Definition 7.5); `L(π⊗χ, j+1/2) ≠ 0` for some critical j and some χ ramified at every v | p (Definition 7.3). Stating them where first used would also let the summary give its three theorems with their hypotheses.

## C05 — The Gauss sum `τ(χ_f)` and the constant A of §2.4 are called "separately specified" but are specified nowhere

§1.1 extracts "the separately specified Gauss sum and different factors and the fixed measure constant", and §2.4 uses `τ(χ_f)^n` and A. The README never says which Gauss sum (the additive character, and whether it is the product of local sums at v | p) nor what A contains. BDW (6.23) gives `A = γ_(p𝔪) ∏_(v|p) q_v^n (q_v−1)^(−n) q_v^(−δ_v(n²+n)/2)`, with `γ_(p𝔪)` a volume, and normalises the local sum as in BDGJW §9.2. Say which, and cite AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 for the local Gauss sum if it is that one.

## C06 — The description's account of the checks is out of date, and it says two layers follow two papers

"The draft has not been built against the roadmap pin" no longer holds: the file elaborates at the pin. "Layer 1 follows Dimitrov–Januszewski–Raghuram … Layer 2 follows Barrera Salazar–Dimitrov–Williams" describes the plan as two papers' arrangement; the sections do not in fact map onto either paper's sections in order (§1.1 is DJR §3 and §4.2, §1.2 is DJR §§1–2; §2.2 draws on BDW §§4, 5.2 and 6.1–6.4, §2.3 on §5.4), so the text would be truer as "Layer 1 constructs the ordinary measure at a fixed representation; Layer 2 the finite-slope distribution and its variation in families".

## N01 — Layers 1 and 2 are titled by authors' initials

"DJR's construction at a fixed representation" and "BDW finite-slope distributions and families" would read better named by their mathematics, with the papers as sources in the text.

## N02 — Three works and one supplier are used but not listed

AdelicAlgebraicGroups §§2.2–2.3 is on the `*Needs:*` line of §0.2 but not in the supplier contracts. The classicality theorem of §2.1 is taken from "the proof … cited there", which is Barrera Salazar–Williams, *Parabolic eigenvarieties via overconvergent cohomology*, Math. Z. 299 (2021), Thm. 4.4 and Rem. 4.6; it is not in the references, nor are Nien and Jacquet–Rallis for local uniqueness.

## N03 — A Check at n = 1, F = ℚ would pin the normalisations of §§1.1, 2.1, 2.3 and 2.4

With `α = p^(1/2) θ_2(p)` the ramified factor is `p^(jβ) α^(−β)`, the unramified one is `(1 − χ(p)⁻¹ p^j/α)/(1 − α χ(p) p^(−j−1))`, the slope bound is `v_p(α°) < 1 + λ_1 − λ_2` and t = 1: these are the classical formulas for a modular form of weight `λ_1 − λ_2 + 2`, as in ModularSymbolsPadicLFunctions Layer 2. A wrong power of q (the one the source corrects) would fail it.

## Questions for the author

- §1.2 states the one-step identity "for β_v ≥ 1 and β′ = β + e_v". DJR Theorem 2.2 fixes β with every `β_p > 0`. Is the identity claimed when another place above p has exponent 0? I could not check the proof at that generality.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: t = d(n²+n−1) | n = 1; general n | n = 1: t = d, the cuspidal degree for GL₂/F. General: dim of H-cycle = d·n(n+1) − d; DJR (23) same | agrees | none |
| 0.1 Shalika character and Check | n = 1 | S = Z·N, character ω_π(z)ψ(x): Whittaker; ∧² = det, twist by η⁻¹ trivial, pole of ζ^S at 1 | agrees with GR Cor. 3.1.3 | none |
| 0.1 exterior-square criterion | GR Thm 3.1.1 | S any finite set ⊇ ramified and infinite places; pole at s = 1 | agrees | C01 (uniqueness locator) |
| 0.2 global and local integrals | GR Prop. 3.1.5, 3.3.1; BDW §2.6 | exponent s−1/2, η⁻¹(det h₂), local `W(diag(g,1))`; twist gives ηχ² (DJR line 1109) | agrees | none |
| 0.3 periods and twist law | GR Def./Prop. 4.2.1, Thm 5.2.1 | period up to ℚ(π,η)^×; twist by G(χ_f)^n | agrees | C01 |
| 0.3 branching criterion | n = 1, λ = (a,b) | weights of V_λ^∨ on T: (−b−k, −a+k); Hom ≠ 0 iff −a ≤ j ≤ −b, dimension 1; Crit(λ) = {−λ_1 ≤ j ≤ −λ_2} | agrees with BDW Lemma 5.2, (2.2) | none |
| 0.3 algebraicity; 2.4 `e_∞`, `Ω` | GR Thm 7.1.2 vs BDW Thm 5.17 | GR: ω(Π_∞,m) depends on m; BDW: i^(−jnd)L(π_∞⊗χ_∞,j+1/2) after JST/Geng | input missing | R02 |
| 1.1 ramified factor | n = 1 | `q^(jβ) α^(−β)`: Amice–Vélu factor p^(jβ)/α^β; DJR's uncorrected `q^(n(j+1)β)` gives p^((j+1)β) | README has the corrected power | none |
| 1.2 components, evaluation | DJR (22), (34)–(36) | π₀ = Cl⁺(p^β𝔪) × Cl⁺(𝔪); weight η₀(y); target 𝒪[Cl⁺(p^β)] | agrees | R03, R04 |
| 1.2 trace identity | n = 1 | cosets: M_n(𝒪/ϖ), q^(n²) = q for n = 1; DJR Thm 2.2 | agrees | question |
| 1.3 Manin relation and Check | DJR Thm 2.3, (39) | ε_cyc(μ_j) = μ_(j+1); ∫χ dμ_(j+1) = ∫χχ_cyc dμ_j; μ = ε_cyc^(−j) μ_j | direction agrees | none |
| 2.1 slope bound, weight space | n = 1; BDW Def. 3.15, 3.3 | `e_v v_p(α°) < 1+λ_n−λ_(n+1)`: n = 1 gives k−1; pure Q-weights dimension d+1 | agrees | C01 |
| 2.1 non-Q-critical vs strongly | BDW Def. 3.14 | source: all degrees at K vs all K and H, H_c; README: top degree vs all degrees | differs | R01 |
| 2.2 branching normalisation | BDW Prop. 5.12, Rem. 5.13 | sign (−1)^(dnj) needed for equality with DJR maps | agrees | none |
| 2.3 unramified factor | n = 1 | numerator 1 − χ⁻¹(p)p^j/α; denominator restores (1 − αχ(p)p^(−j−1)) of L^(p) | agrees with BDW (6.22) | none |
| 2.4 interpolation and growth | BDW Thm 6.23, Prop. 6.20, 6.25 | A τ^n N(𝔡)^(jn) ∏E_v e_∞ L^(p)/Ω; h_p = v_p(∏(α_v°)^(e_v)); uniqueness h_p < #Crit, Leopoldt for full group | agrees | R02, C05 |
| 2.5 family theorems | BDW Thm 7.6, Hyp. 8.6, Thm 8.11 | (c) H-regular, (d) irreducible ρ_π; 8.11: strongly non-Q-critical, Hyp. 8.6 at v ∈ S; S empty at tame level one | agrees | R01, R04 |
| 2.6 family L-function | BDW Thm 8.21 | `L_p^(C,ε)(y,−) = c_y^ε L_p^ε(π̃_y,−)`, c_y^ε ∈ L^× | agrees | none |
| `shalikaBlock_mul` | elaborated; one-tactic probe | (g b; 0 g)(h c; 0 h) = (gh, gc+bh; 0, gh); closes by `rw [Matrix.fromBlocks_multiply]; simp` | true, padding | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AutomorphicFormsOnReductiveGroups §§3.4, 4.2 | yes | yes | restricted tensor products; cuspidal occurrences |
| 0.1, 1.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | unramified factor for any representation of the L-group |
| 0.2 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.4.1 | yes | yes | standard local factor; global standard L-function |
| 0.2 | AdelicAlgebraicGroups §§2.2–2.3 | yes | yes | not in the supplier contracts (N02) |
| 0.3 | ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.5a.3, ALS.5b.5–ALS.5b.6 | yes | yes | orientation, pairings, cuspidal cohomology |
| 0.3 | PeriodsAndSpecialValues §§PS.0.3, PS.1.3 | yes | yes | period class; critical integers via Γ-factors |
| 1.1, 1.2 | ArithmeticLocallySymmetricSpaces §§ALS.3.5, ALS.3.8–ALS.3.9, ALS.1.4 | yes | yes | Hecke correspondences with supports |
| 1.2 | ClassFieldTheory §13.2 | yes | no | wide ray class tower only (R03) |
| 1.3, 2.2, 2.4, 2.6 | LocallyAnalyticDistributions §§1.3, 2.1–2.3, 3.1, 3.3 | yes | yes | order-r distributions, uniqueness, Mellin transform |
| 2.1, 2.2 | LocallyAnalyticDistributions §§4.1–4.2 | yes | yes | Banach modules, Fredholm determinants |
| 2.1 | ArithmeticLocallySymmetricSpaces §ALS.3.3 | yes | yes | derived Hecke action |
| 2.1 | CompactOperators §§3.4, 4.3 | yes | yes | Riesz decomposition, slope projectors |
| 2.1, 2.5 | PadicFamilies §§2a.8–2a.17 | yes | yes | eigenvariety from a compact operator on a complex |

- Source locators checked against the text: 46 (BDW 27, DJR 12, GR 7); 5 point to the wrong section (C01).
- Library declarations opened: `Matrix.fromBlocks_multiply` (Mathlib, Data/Matrix/Block); no automorphic or Shalika carrier in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved on main: 13 groups, 31 section ids, all present; one does not state what is used.
- Dependency check: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with no message; `#check`-level comparison of its one signature with §0.1: same statement, nothing lost. Scratch statement of local Shalika uniqueness elaborates with `sorry` the only warning.
- Automatic checks: all passed at this head.
- Downstream use: BDW Theorem 6.23 (§2.4), 11 clauses: π cuspidal cohomological with Shalika model → §0.1, AutomorphicFormsOnReductiveGroups §4.2; Shalika Q-refinement → §1.1 (by reference, C04); non-Q-critical → §2.1 (R01); `L_p(π̃)` → §§2.2, 2.4; `Γ_p`, `χ_cyc` → no provider (R03); `τ(χ_f)`, A → unspecified (C05); `E_v` → §§1.1, 2.3; `e_∞` → no provider (R02); `L^(p)` → AutomorphicLFunctionsAndLocalFactors §AL.2.4.1; `Ω_π^ε` → §0.3, normalisation missing (R02); growth → LocallyAnalyticDistributions §§2.1–2.3.
- Downstream use: BDW Theorems 8.11 and 8.21 (§§2.5–2.6), 7 clauses: eigenvariety → PadicFamilies §§2a.8–2a.17; strongly non-Q-critical → §2.1 (R01); H-regular, Deligne-critical value → by reference (C04); Hypothesis 8.6 → §2.5; `ρ_π` irreducible → no provider cited (R04); specialisation and `c_y^ε` → §2.6.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, ModularSymbolsPadicLFunctions, OverconvergentAutomorphicForms, PadicFamilies; nothing shared (the case n = 1, F = ℚ of §2.4 specialises to the small-slope theorem of ModularSymbolsPadicLFunctions, which stays its owner; no roadmap on main or open states Shalika models, Friedberg–Jacquet integrals or overconvergent cohomology with parahoric distributions).

Source independence: 9 passages compared with 3 sources (BDW, DJR, GR), none shared beyond formulas and standard names; largest share BDW, 31 of about 62 locators; contents compared with BDW: independent (§2.2 draws on BDW §§4, 5.2, 6.1–6.4, §2.3 on §5.4, §2.5 on §§7–8.3; the order is forced by the `*Needs:*` lines of §§2.2, 2.4, 2.5, 2.6). FJ and JS were not read.

Research link: the targets are the theorems of Grobner–Raghuram (2014), Dimitrov–Januszewski–Raghuram (2020) and Barrera Salazar–Dimitrov–Williams (2026) on critical values and p-adic L-functions for GL₂ₙ with Shalika models, a current line continued by Barrera Salazar–Dimitrov–Graham–Jorza–Williams (2025); from the sources read.

Scope: mainstream mathematics — number theory; headline targets in Amer. J. Math. 136 (2014), Compos. Math. 156 (2020) and Adv. Math. 486 (2026), the last verified through Crossref, the first two through BDW's bibliography; no cited author is the pull request's author; built on roadmaps on main.

## Not verifiable

- FJ (Friedberg–Jacquet, *Linear periods*): the EuDML record gives only the bibliographic data; Propositions 2.3, 3.1 and 3.2 were checked through their restatements in GR Propositions 3.1.5 and 3.3.1 and BDW §2.6.
- JS (Jacquet–Shalika, *Exterior square L-functions*), Theorem 1, p. 213: book chapter, not readable; checked through GR Theorem 3.1.1 and DJR Theorem 4.1.
- Chen–Sun, Sci. China Math. 63 (2020): not read; its use is confirmed by GR Remark 3.8.2 and DJR §4.1.
- Published page numbers of GR and DJR: only the arXiv versions were read.

## Source issues

- **Misprint** in BDW at Remarks 6.24, printed p. 46: the source says the theorem also holds under the weaker Conditions 2.8′ when every character is ramified; it should be Conditions 2.8, since 2.8′ is the stronger set under which the theorem is stated; affects nothing.
- **Misprint** in BDW at Proposition 5.20, printed p. 34: the source labels both parts of the proposition (i); it should be (i) and (ii), as its proof and later citations use; affects nothing.

## For the human reviewers

- The archimedean input of the interpolation formula (R02) is cited by BDW's bibliography as two preprints (Jiang–Sun–Tian, arXiv:1909.03476; Geng, arXiv:2501.11917); I did not check whether they have since been published.
