# Review of GeneralAlgebraicKTheoryPartII (pull request #5314 at 1b86216)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 48 changed lines since `8671a3a`. I checked every rewritten line (twelve Needs and Dependencies lines, the setting paragraph of §8.6, the scope paragraph and the EllipticCohomology supplier contracts) against the new EllipticCohomology units E2 item 6, E3 item 1, E5 items 1–3 and E6 item 1. Eleven of the twelve item citations state what this roadmap uses. One finding: §6.3 now cites EllipticCohomology E2 items 2–3 and 6 for the mapping property of Lubin–Tate theories into a K(n)-local ring with imperfect residue field, which none of them states, and the change deletes the gap token that marked this use. There is one small correction and two format notes, all non-blocking; the humans are asked only to note that the source with the largest share of the locators could not be read.

Previous review (at 32c1022), finding by finding; all four were repaired on `main` before this pull request, and this head keeps the repairs:

- R01 (§8.2 listing §6.2 and §4.28): repaired. §8.2's Needs now reads "§8.1 (ε-enlargement and descent towers); §4.5 …; §4.6 …; §4.34 (Ordinary-homology detection of the H∞ unit)", and Layer 8's Dependencies no longer name §6.2.
- R02 (§4.11 needing §4.20): repaired. §4.11 ends "The comparison of Φ₁ with that functor uses the height-one equality L_(T(1))=L_(K(1)) and is stated in §4.20", and §4.20 carries the comparison.
- R03 (§4.8 route): repaired. "so the map from X is an F-equivalence. Its fiber over L_EX is that of the E-equivalence L_FX→L_E L_FX, so the map from X is an E-equivalence without any hypothesis."
- R04 (`Monoid` instance docstring): repaired. "Concatenation of words makes `J(X)` a monoid whose unit is the empty word."

## R01 (P2) — §6.3 now cites EllipticCohomology E2 items 2–3 and 6 for a mapping property of Lubin–Tate theories that none of them states

After this change, one step of §6.3's route has no provider, and nothing marks it as missing. That step produces the E∞ map from E_n into the K(n)-localized strict henselization, and it is the step Yuan's proof turns on. The Needs line (line 1655) and Layer 6's Dependencies (line 1732) now read as if EllipticCohomology supplied it, so an implementer of §6.3 who follows the citation finds nothing to apply.

The route (line 1648) says to "use the Lubin–Tate mapping property over its K(n)-local strict henselian height-n localization to obtain an E_n-algebra with nonzero K". That property is yuan Theorem 4.2 (yuan line 287, manuscript pp.7–8): for every 2-periodic complex-orientable K(n)-local E∞ ring R, the E∞ maps E_n→R correspond to pairs (f:k→π₀R/I_n, f*G₀≅G_R over π₀R/I_n). Yuan applies it to R=L_K(n)(E_(n+1)^tCp)^sh_𝔭 (yuan line 353). The same step also uses the fact that height-n formal groups over a strictly henselian ring are isomorphic (yuan line 371). EllipticCohomology E2 item 6 classifies E∞ maps only between two of its realizations E(k,Γ₀)→E(k′,Γ₀′) of the same height, over perfect fields, and the target here is not one of them. At n=1, modulo p the relation [p](x)/x=0 gives u₁≡−x^(p²−p) up to a unit, so π₀(E₂^tCp)/p is k((x)), and k((x)) is imperfect (x has no p-th root). By contrast, π₀E(k′,Γ₀′)/𝔪=k′ is perfect. On `main` the line cited gap:all-height-morava-realization, whose contract did not cover this either. The change removes that token from §6.3 without supplying the property, and the description's note (2) under "Existing text to look at" says that no roadmap states it.

The smallest repair: E2 item 6 is new in this pull request, so add the property to EllipticCohomology E2 here, as one more bullet of item 6 or as item 7 at the end of E2. For h≥1, an object (k,Γ₀) of FG_p and every 2-periodic complex-orientable K(h)-local E∞ ring R with Quillen formal group G_R, it would say that the space of E∞ maps E(k,Γ₀)→R is homotopy equivalent to the discrete set of pairs (f:k→π₀R/I_h, α:f*Γ₀≅G_R over π₀R/I_h), with I_h=(p,v₁,…,v_(h−1)), citing yuan Theorem 4.2, the locator §6.3 already gives. Then cite that item in §6.3's Needs and in Layer 6's Dependencies. The uniqueness of height-n formal groups over strictly henselian rings needs a provider as well: BordismFormalGroups F1.5 states Lazard's classification over fields only. Alternatively, state both inputs in §6.3 as inputs this roadmap owns, with the same locators.

## C01 — Untouched text: the README keeps fifteen supplier gaps inherited from `main`

README, the Needs lines of Layers 2, 3, 6, 7 and 9 and the subsections of `## Exact supplier contracts`. The tokens gap:multiplicative-postnikov, gap:nilpotent-kzero, gap:spectral-etale-descent, gap:spectral-strict-henselian-detection, gap:suslin-algebraically-closed-comparison, gap:elliptic-level-three-galois, gap:elliptic-spectral-affineness, gap:localizing-nisnevich-descent, gap:localizing-derived-blowup, gap:abstract-blowup-noetherian-approximation, gap:abstract-blowup-platification-domination, gap:kh-simplicial-model, gap:kh-regular-comparison, gap:kv-relative-comparison and gap:kh-nilpotent-invariance were all on `main` and this change does not touch them. For a separate pull request, the repair is the same for each: state it as a new section at the end of the named layer of its supplier (EnhancedDerivedSheaves, KTheoryLowDegrees, KTheoryFiniteLocalFields, SchemeKTheoryOperations, EllipticCohomology) and cite that section. One further point: gap:elliptic-spectral-affineness occurs only in its contract and in no Needs line.

## N01 — Changed Needs and Dependencies lines keep a bare supplier entry next to the specific one

§4.31 (line 1063) lists "EllipticCohomology E5;" and then E5 again with the J-homomorphism and with items 1–3. §6.3, §8.5 and Layers 6 and 8 list "EllipticCohomology E2;" before "EllipticCohomology E2 items 2–3 and 6". You could drop the bare entry or merge the two.

## N02 — Untouched text: the README's locators carry line numbers of text extractions

README throughout (203 locators, for example "lmmt line 1002, Corollary 4.21(iv)" in §8.6). "<source id> line N" points into a file that readers do not have. Each such locator also gives the theorem and the printed page, so dropping "line N" loses nothing.

## Questions for the author

- §8.6 uses the GL₂(𝔽₃)-Galois property only after K(2)-localization ("the Galois extension from L_K(2)TMF"). If that is all it uses, E6 item 1 (L_K(2)TMF≃E₂^hGL₂(𝔽₃), with GL₂(𝔽₃) acting faithfully through ρ), together with the Galois property of E^hG→E for a finite group G acting faithfully on a Morava E-theory, would replace gap:elliptic-level-three-galois. Is that so? What stopped me: no roadmap states that Galois property, and the proof of lmmt Corollary 4.21 could not be read.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §4.26 Needs → E2 item 6 | h+1=2, k=𝔽_(p²) | item 6: A(k,Γ₀)=W(𝔽_(p²))[[u₁]], equal to §4.26's π₀E at h=1 | sound |
| §4.27 Hahn (sample) | H𝔽_p, Hℚ; h=0, 1 | K(0), K(1) kill H𝔽_p; K(0)⊗Hℚ=Hℚ≠0, K(1)⊗Hℚ=0. hahn line 19 (Thm 1.1, p.1), line 35 (Thm 1.3), lines 347–422 (pp.8–10) | sound |
| §4.28 height (sample) | 0, H𝔽_p, Hℚ, H𝔽_q (q≠p) | T(0)⊗: 0, 0, Hℚ, H𝔽_q; T(1)⊗ all 0; heights −1, −1, 0, 0 | sound |
| §4.29 Tate converse (sample) | KU₂^∧, trivial C₂; i=0, 1 | π₀KU^tC₂=ℤ₂((x))/(2−x)=ℚ₂: i=0 hypothesis fails; i=1 Tate rational, L_T(j)KU₂=0 for j≥2. hahn lines 432, 442, printed p.10 | sound |
| §4.31 Needs → E5 items 1–3 | 1−p on S¹; n=2 | item 2: Mf=cofib(p) on S_p^∧, π₀=𝔽_p=π₀HF_p; item 3 gives E₂ structure and mapping property | sound |
| §4.32 Needs → E5 items 2–3 | m=0, 1 | J₀S²=pt gives Mf=R=S_p^∧=y(0); ΩJ₁S²=ΩS² grouplike E₁, n=1 | sound |
| §6.1a, §6.2 → E2 item 6 | n=1, L=𝔽̄_p | item 6 realizes E(L,Γ₀), 𝔪=(p), π₀/𝔪=L, matching E(L)♭=L | sound |
| §6.3 → E2 items 2–3, 6 | n=1, R=E₂^tCp | u₁≡−x^(p²−p) mod p; π₀R/p=k((x)), imperfect; item 6 maps only into E(k′,Γ₀′), k′ perfect | R01 |
| §8.4, §8.5 → E2 item 6 | Honda h=2 over 𝔽_(p²); H=1 | (Frob, id)∈𝔾 sends ζ to ζ^p≠ζ; p=3 group 12·2=24 | sound |
| §8.6 at p=2 → E6 item 1 (sample) | y²+y=x³ over 𝔽₂ | #C(𝔽₂)=3, trace 0, π²=−2, #C(𝔽₄)=9=#C₄[3]; |Aut C₄|=24, image 48=|GL₂(𝔽₃)| | sound |
| §8.6 at p=3 → E3 item 1 (sample) | y²=x³−x over 𝔽₃ | #C(𝔽₃)=4, π²=−3, #C(𝔽₉)=16=#C₉[4]; 96/12=8 orbits, 4 closed points, stabilizer 24 | sound |
| §8.6 locator | goerss Thm 3.6 | goerss line 688, printed p.239, setup on p.238: realization, contractible choices, Aut action | sound |
| §4.46 Theorem A (headline) | A=Hℤ, n=1 | L₁^(p,f)Hℤ=Hℤ[1/p]; fiber K(𝔽_p), L_T(1)K(𝔽_p)=0 | sound |
| §5.5 purity (headline) | H𝔽_p, n=1; Hℚ | L_(T(0)∨T(1))H𝔽_p=0 and L_T(1)K(𝔽_p)=0; L_T(1)Hℚ=0 yet L_T(1)K(ℚ)≠0 | sound |
| §6.5 redshift (headline) | (H𝔽₂)^tC₂, p odd | 2=0 on K(R), so T(1)⊗K(R)=0; excluded by R⊗Hℚ=0 | sound |
| Lean James theorems (headline) | unchanged file | elaboration: only five `sorry` warnings | sound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | EllipticCohomology E2 item 6 | yes | yes | E∞ height-(h+1) theory with marking |
| §4.27 | EllipticCohomology E2 item 6 | yes | yes | heights 1 and h+1 |
| §4.29 | EllipticCohomology E2 item 6 | yes | yes | K(i+1)-local E-algebras |
| §4.31 | EllipticCohomology E5 items 1–3 | yes | yes | E₂ Thom algebra, lax-transformation mapping property (ACB Thm 3.5) |
| §4.32 | EllipticCohomology E5 items 2–3 | yes | yes | E₁ Thom rings on ΩJ_rS² |
| §6.1a | EllipticCohomology E2 item 6 | yes | yes | E(k), k perfect |
| §6.2 | EllipticCohomology E2 item 6 | yes | yes | E(L), L algebraically closed |
| §6.3 | EllipticCohomology E2 items 2–3 and 6 | yes | no | maps into L_K(n)R^sh_𝔭 not stated (R01) |
| §8.4 | EllipticCohomology E2 item 6 | yes | yes | semilinear 𝔾(k,Γ₀)-action |
| §8.5 | EllipticCohomology E2 items 2–3 and 6 | yes | yes | finite H⊂𝔾(k,Γ₀) |
| §8.6 | EllipticCohomology E6 item 1 | yes | yes | equivariant L_K(2)TMF(3)≃E₂; L_K(2)TMF≃E₂^hGL₂(𝔽₃) |
| §8.6 | EllipticCohomology E3 item 1 | yes | yes | L_K(2)TMF≃E₂^hG₂₄, G₂₄ semilinear |
| Layers 4, 6, 8 Dependencies | the items above | yes | as in their sections | mirror the Needs lines |
| §4.26 | StableHomotopyKTheoryPartII §§4.4–4.5 | yes | yes | P_p:R⁰(X)→R⁰(X×BΣ_p) for every E∞ R; Young-subgroup transfer ideal, can factors through it; 4.26 pulls back along BC_p→BΣ_p |
| §4.26 | BordismFormalGroups F1–F3 | yes | yes | [p]-series (F1.1), E^*(CP^∞)=E^*[[x]] (F2.1), K(n) (F3.3); E⁰(BC_p) is 4.26's own Gysin computation, as F6.5 does for K(n) |
| §4.26 | EnhancedDerivedSheaves E0.4, E5:abstract.1–4, E5:presentability.1–3 | yes | yes | stable colimits for the module cofibers R/(p,u₁,…,u_k); E∞ algebras and modules |
| §4.27 | BordismFormalGroups F6.2–F6.3 | yes | yes | unit nilpotence (F6.2); telescopes T(h) and periodicity (F6.3) for the h≥1 translation |
| §4.31 | BordismFormalGroups F6.1 | yes | yes | Bousfield localization, for S_p^∧ and the p-complete Thom models |
| §4.31 | StableHomotopyKTheory Layers 3–7 | yes | yes | E∞ algebras (5.13), HR (5.14), connectivity (5.12), p-completion (7.13–7.14) |
| §4.32 | BordismFormalGroups F6.3 | yes | yes | Margolis homology, Adams estimates and v_i self-maps are stated in F6.3 |
| §6.1a | BordismFormalGroups F1–F3 and F6.2 | yes | yes | formal groups and orientations; MU-nilpotence theorem (F6.2); the Lubin–Tate coefficient ring itself comes from E2 item 6 |
| §6.1a | EnhancedDerivedSheaves E5:abstract.1–4, E5:presentability.1–3 | yes | yes | commutative algebras and modules; compact generation for the small-object argument |
| §6.1a | PrismaticCohomology §0.65 | yes | yes | perfect p-complete δ-rings ≃ perfect 𝔽_p-algebras by A↦A/p and W |
| §6.1a | RefinedTraceMethods §6.1 | yes | yes | spherical lift S_B, Map(S_B,R)≃Hom(B/p,π₀R/p) for connective p-complete R; 6.1a applies it through the connective cover |
| §6.3 | RefinedTraceMethods §2.3 | yes | yes | Tate convergence; X^tCp p-complete for bounded-below X |
| §6.3 | RefinedTraceMethods §2.9 | yes | yes | Nikolaus–Scholze fiber formula for TC |
| §6.3 | KTheoryFiniteLocalFields §§1.6 and 6.5a | yes | yes, for fields | field étale descent and coefficients; the spectral case rests on the two inherited gaps of C01, which the line names |
| §6.3 | AInfCohomology §AI.7.2 | yes | yes | circle Tate; (X^t𝕋)^∧_p≃(X^tCp)^h(𝕋/Cp) for bounded-below X |
| §8.4 | GeneralizedCohomology G2 and G5.1 | yes | yes | stable category; DP for finite P; E⊗DX is unchanged by p-localizing X, E being p-local (G5.8 at this head) |
| §8.5 | RefinedTraceMethods §4.10 | yes | yes | lax symmetric monoidal K makes K₀(E^hH) a ring; the K₀ projection formula follows from Res(f*M⊗N)≃M⊗Res N |
| §8.5 | GeneralAlgebraicKTheory §§7.1–7.7 | yes | yes | products, transfer and projection formula (§7.7, discrete rings); the spectral form comes through §4.10 |

- Source locators checked against the text: 9 (hahn 4: Thms 1.1, 1.3, §4 pp.8–10, Cor 4.6.1 with Prop 4.7; yuan 2: Thm 4.2, Lemma 4.5; goerss 1: Thm 3.6; thom 2: Def 3.1, Thm 3.5). The §4.29 locator gives pp.9–10, but both cited results are on printed p.10.
- Cross-roadmap citations resolved: the 12 new EllipticCohomology item citations at this head, plus 24 unchanged supplier sections in the changed lines. ChromaticHomotopyTheory's corrected "§8.6" matches the README's former-numbering table (line 31: §8.8 → §8.6).
- Record: headings 0 removed, 0 added, 10 layers kept with their titles; Lean declarations unchanged.
- Gaps: six removed (all-height-morava-realization, spectral-units-and-lines, relative-thom-colimit, multiplicative-thom-refinement, elliptic-supersingular-at-two, elliptic-supersingular-at-three); fifteen remain, all inherited.
- Automatic checks: every check passed. Dependency check, my run: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`. Nothing changed outside the pull request's own folders.
- Elaboration: `lake env lean` exits 0 with five `sorry` warnings (lines 126, 137, 147, 157, 175) and nothing else. `Suggested.lean` is unchanged by this pull request, so the `#check` comparison and the one-tactic probe of the previous round stand; the three "unresolved" names at README line 1008 are declared at lines 137, 157 and 175.
- Downstream-use check: not run (a review of the change).

Overlap check: read ChromaticHomotopyTheory, RefinedTraceMethods, BordismFormalGroups. Morava E-theory at every finite height: EllipticCohomology E2 item 6 (consumed here and by ChromaticHomotopyTheory §4.2). R-lines, Thom R-modules and their E_n structure: EllipticCohomology E5 items 1–3 (no other roadmap states BGL₁R lines; StringOrientation uses GeneralizedCohomology G5.3's classical Thom spectra). Faithful TMF[1/3]→TMF(3) Galois extension: stated in ChromaticHomotopyTheory §5.1, which is downstream, so the contract on EllipticCohomology stays. Spherical lifts: RefinedTraceMethods §6.1. Nilpotence and periodicity: BordismFormalGroups F6.

Source independence: changed passages only. 6 passages (§8.6's setting paragraph, the two new scope sentences, the E5 item 3, E2 item 6 and E6 item 1 consumption lines) were compared with 3 sources (goerss Thm 3.6, thom Def 3.1 and Thm 3.5, yuan Thm 4.2), none shared. Largest share: lmmt, 92 of 203 line-anchored locators, not readable (settled as uncertified). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Land–Mathew–Meier–Tamme's purity theorem and Theorem A (2024), the redshift lower bounds of Yuan (2024) and Burklund–Schlank–Yuan (2022), and the descent results of Clausen–Mathew–Naumann–Noel (2020, 2024). This rests on the README's overview and §§4.46, 5.5, 6.3–6.5, and on yuan §4, which I read.

## Not verifiable

- lmmt Corollary 4.21(iv) and its proof, pp.1032–1033 (§8.6): settled as uncertified, so there is no text to read.
- Sample targets §§1.1, 4.9, 4.13, 4.36, 4.46, 5.1a, 5.3, 5.8, 6.4, 7.2 and 7.4 lie in untouched text that the change does not affect, and were not reread this round.

## Source issues

- none

## For the human reviewers

- Not tested: lmmt has the largest share of the README's locators (92 of 203) and is cited by locator only (settled as uncertified). The wording and arrangement checks could not compare the roadmap with it; in the changed text it backs §8.6.
