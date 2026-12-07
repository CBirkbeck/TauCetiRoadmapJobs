# Review of AlgebraicFoliations (pull request #4690 at a37228b)
**Verdict:** accepted

**Summary.** The roadmap folder is ready for a human's final approval. Every statement I tested holds. The adversarial pass, the 15 sampled source targets, the nine `Suggested.lean` theorems, the cross-roadmap citations and the supply order turned up no false or unsupported result and no ownership or ordering defect. What remains is one small correction to the pull request's description, which leaves out a supplier that must merge first, and one format note on two reference entries, neither blocking. Nothing is left for a human to decide beyond the usual final approval.

## C01 — The description's dependency paragraph leaves out JetSchemesAndArcSpaces, which the README consumes and which must merge first

A reader who follows the description would merge this roadmap before the roadmap that supplies its higher derivations. The Conventions, 1.1, 1.4, 2.3, 3.1 and the supplier contracts all cite JetSchemesAndArcSpaces §0.2. That roadmap is new, it is in another author's open pull request (#3792), and it is not on main. Yet the description says "everything else named in the README is a consumer, not a prerequisite", and its merge-order paragraph names only LogCalabiYauPairs and FormalLagrangeInversion. The sentence beginning "Dependencies (the roadmaps the README cites by name and section, …)" also announces a list that never follows.

The fix: name JetSchemesAndArcSpaces (§0.2, Hasse–Schmidt derivations and their exponential) among the pull requests that must merge first, and either give the announced list or drop that sentence.

## N01 — Two reference entries are incomplete

[cascSpicer2025] cites both Forum Math. Pi and arXiv:2012.11433 but does not say which numbering its locators follow (Lemma 2.1, Lemma 2.9, §§2.7–2.8, Proposition 2.16). They agree with the arXiv text, and the three other arXiv-read papers carry "(numbering of the arXiv version)", so the same note would fit here. [rebeloReis] has no year.

## Verified sound

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| Conventions: bracket, exponential, linear part | `[∂_x, x∂_x]` on `k[x]`; exp of `d/dx` on `ℚ[x]`; `y∂_x` | `[∂_x,x∂_x](x)=1`; `δ_2(x²)=1` vs `D²(x²)=2`; matrix of `D̄` is `Jᵀ` | holds | none |
| Conventions: codimension, `K_F` sign | `𝔽_p(s)[x]/(x^p−s)`; `ℙ¹`, `θ=∂_x=−u²∂_u` | `dim X=0`, `Der_k K` a line; `K_F=−2[∞]`, degree −2 | holds | none |
| 0.2 Extending derivations (sample) | `x↦y²`; `d/dx` to `k⟦x⟧`; Mathlib `tensorKaehlerEquivOfFormallyEtale`, Tau Ceti `extendOfIsLocalization`, `continuous_adic` opened | `D(y)=1/(2y)∉k[y]`; extension exists over `k[y,y⁻¹]`; formal derivative | holds | none |
| 2.2 Noetherian domains (sample) | Seidenberg 1966 §3 corollaries p. 169, §4, §5; cusp `k[t²,t³]`; `y^p=x^p+x^{p+1}` | conductor `t²k[t]=(t²,t³)A`; `(y/x)^p=1+x`, `D(y/x)=1/x` not integral | source and checks agree | none |
| 3.1 Splitting theorem (sample) | Brown–Kuan Thm 6 pp. 412–413; `τ(x)=x+t`, `τ(y)=y+t²` on `k⟦x,y⟧`; `k⟦y⟧`, `x=y^p` | `O_1=k⟦y+x²⟧`, `Σ τ_x(δ_i y)xⁱ=y+2x²≠y`; `O/xO=k[y]/(y^p)` non-reduced | README route correct beyond Noetherian | none |
| 4.2 Linear part (sample) | CS2025 §2.7, §2.8; `y∂_x`; `x∂_x+(2y+x²)∂_y` | `J(x,y)=1`, `D̄` entry at `(y,x)`; `D̄=diag(1,2)` | holds | none |
| 7.3 Birational form (sample) | CRS §0; McQuillan §I.1 p. 893; `K(x∂_x+y∂_y)` on `𝔸²` | `T_X∩K·θ=O·θ` (coprime coefficients); bracket identity checked both ways | holds | none |
| 7.4 Restriction, extension (sample) | CS2021 §2.3; Araujo–Druel Rem. 2.3; `O∂_x` on `𝔸²∖0` | unique saturated extension `O∂_x`; reflexivity argument as in Rem. 2.3 | holds | none |
| 7.5 finite type needed | toric surface, rays `(1,n)`, chart `u=x^{n+1}y⁻¹`, `v=x⁻ⁿy` | `dx∧dy=uⁿv^{n+1}du∧dv`; `ord_{V(u)}θ=−n` for every `n` | holds | none |
| 8.1 Integrability (sample) | Druel §3.1; `ω=dz−y dx`, `ω=x dy` | `ω∧dω=dz∧dx∧dy`, `[∂_y,∂_x+y∂_z]=∂_z`, `ω(∂_z)=1`; `dω(∂_x,∂_y)=1` | holds | none |
| 8.4 Pullback (sample) | Druel §3.2; CS2021 §2.3; `(x,y)↦x`; `t↦t^p` | `φ⁻¹0=O∂_y`; `d(t^p)=0` kills conormal | holds | none |
| 9.1 Invariant subschemes (sample) | Druel §3.4; CS2021 §2.2; CS2025 §2.3; McQ ε p. 894; cusp; `𝔽_p(s)` | `t·g·(t²f)′=t²(2gf+tgf′)`; `d/dx(x^p−s)=0` | holds | none |
| 9.3 Non-smooth locus (sample) | B–K Cor. of Thm 5 p. 411; Druel §3.4; cusp in char 0, 3, 2 | `D(J)=GJ−JB` mod `I`; `Fitt_1=(x²,y)`, `(y)`, `(x²)`; all stable | holds | none |
| 9.4 Blow-ups (sample) | Stacks 31.33.2; `x∂_x+y∂_y`, `∂_x` at `m_0` | lift `x∂_x`; `∂_x(y/x)=−t/x` not regular | holds | none |
| 9.5 Singular loci (sample) | Druel Def. 5.4, Ex. 5.5; A–D Def. 2.4–2.5, L. 2.7; McQ Def. I.1.4; CS2025 L. 2.1 | `x²∂_x+y∂_y`: Pfaff image `(x²,y)`, `Sing⁺` reduced origin | holds | none |
| 9.6 reduced notions | Cano p. 910; Mattei–Moussu IV §3 p. 498; `2x∂_x+3y∂_y` | ratio `2/3∈ℚ_{>0}`, `3/2∉ℕ`: MM-reduced, not Seidenberg-reduced | holds | none |
| 10.3 SNC (sample) | Cano §1.1 p. 918; LogCalabiYauPairs §1.2 at its head; AMAG §9.10; `V(xy)⊂𝔸³` | basis `x∂_x,y∂_y,∂_z`, det `xy` | holds | none |
| 11.2 Singularity classes (sample) | CS2021 Def. 2.2; McQ Def. I.1.2, I.1.5; radial, saddle, `T_{𝔸²}`, `(T,V(x))` | `a=−1=−ε`; `a=0,ε=0`; `a=1`; `a=1−1=0` | holds | none |
| 11.3 Birational behaviour (sample) | CS2021 L. 2.6; Druel L. 4.2; radial blow-up | `Γ=E`, `a(E,G,Γ)=−1=a(E,F,0)`; strict-transform variant gives 0 | holds | none |
| H: `stable_associatedPrimes_and_primaryDecomposition` | B–K Thm 1 pp. 402–403; `I=(x²,xy)`; `I=⊤`; `𝔽_p[x]`, `(x^p)` | Ass `{(x),(x,y)}` stable; `(x)∩(x,y)²` stable, `(x²,y)` not; `t=∅` for `⊤` | holds | none |
| H: `derivation_mem_completeIntegralClosure` | Seidenberg 1966 §3 Thm p. 168; char p curve | coefficient of `tⁿ` is `d²(Dα)ⁿ`; fails without `ℚ⊆A` | holds | none |
| H: `higherDerivation_mem_completeIntegralClosure` | Seidenberg 1966 §5 p. 173; route at step `i` | `d'·m∈A`, `τ(d'αᵃ)∈A⟦t⟧`; lowest coefficient `d'²(δ_iα)ⁿ` | holds | none |
| H: `exists_powerSeries_equiv_ker_derivation` | `(1+x)∂_y` on `k⟦x,y⟧`; B–K Ex. 2 in char `q` | `ker D=k⟦x⟧`; `a_0^q a_q=1` with `a_0∈m` | holds | none |
| H: `existsUnique_formalJordanDecomposition` | `x∂_x+(2y+x²)∂_y`; `O=k`; `k[x]/(x³)`, `x d/dx` | `D_N=x²∂_y`, block `[[2,0],[1,2]]`; `D=0`; `D²(x²)=4x²≠2x²` | holds | none |
| H: `exists_formalCoordinates_poincareDulac` | `μ=0` trivialisation; `n=0`; `λ=(1,−1)`, `(1,2)`, char p | resonance and nilpotent `J_N` force `μ`= eigenvalues; `x^{p+1}∂_x` resonant | non-vacuous, holds | none |
| H: `fittingIdeal_kaehlerDifferential_stable` | cusp over `ℚ`, char 3, char 2 | `∂(x²)=4x²`, `∂y=3y`; `D(y)=0`; `D(x)=0` | holds | none |
| H: `free_logDerivations_iff` | cusp; `xy`; char 2 perfect; `𝔽_p(s)`, `h=x^p−s` | det `−6h`; `xy`; `h∂_x,∂_y` det `h`; `h·d/dx` spans `h·Der` | holds; perfectness needed | none |
| H: birational form, integrability (not statable) | Mathlib, Tau Ceti, DiophantineApproximationAndTranscendence `Suggested.lean` | no saturation, no bracket on `T_X` sections, no de Rham `d` on `∧ᵖΩ` at the pins | docstring accurate | none |
| C01 description | README *Needs:* lines; the merge order; open pull requests | JetSchemesAndArcSpaces named 12 times, in four *Needs:* lines (1.1, 1.4, 2.3, 3.1); open, not on main, unlisted | small correction | C01 |

- Source locators checked against the text: 86 (Seidenberg 1966: 4, Brown–Kuan: 11, Cascini–Spicer 2025: 11, Cascini–Spicer 2021: 7, Druel 2021: 14, Araujo–Druel: 7, McQuillan: 6, Martinet: 5, Saito: 8, Cano: 5, Stacks: 5, Cano–Roche–Spivakovsky, Rebelo–Reis, Mattei–Moussu: 1 each).
- Library declarations opened at the pins: 31 of Tau Ceti (`TauCeti.stableDerivations` … `TauCeti.IsRegularLocalRing.free_of_isReflexive`, `Derivation.liftQuotient` in `RingTheory/Derivation/Quotient.lean`, `SheafOfModules.dual` in `Sheaf/TensorProduct/Closed.lean`) and 20 of Mathlib; all exist under the names used.
- Cross-roadmap citations resolved: 29, on main (NashBlowups §§4.2–4.4, DiophantineApproximationAndTranscendence §§5.4, 5.6, FormalLaurentPuiseux §§1.4, 1.6, SchemeAndStackFoundations §§0.6, 0.30, 3.4, 4.17 also at both open heads, PurityForFlatCohomology §7.4, DynamicalDegreesOfRationalMaps §1.1, AMAG §9.10, CrystallineCohomology §CR.5.1, AMAG Part II §0.7, MultiplierIdealsOfPairsAndPointSeparation §9.10a, K3Surfaces §0.2, PCurvature §§0.2–0.3, VectorBundlesAndIsocrystals saturation, DifferentialGeometry Layer 4, GeometricTopology Layer 10, ResolutionOfSingularitiesCharacteristicZero Layers 5, 7, PadicDifferentialEquations RD.1) and at open heads (JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2, LogCalabiYauPairs §§1.2, 7.8, IntegralClosureOfIdealsAndReductions Layer 1).
- Automatic checks: all passed; dependency check output `depcheck: 50 roadmaps, 227 edges, 0 problem(s)`; no change outside the folder.
- Elaboration of `Suggested.lean`: nine `sorry` warnings, nothing else. `#check @` of all 12 declarations: every binder is in the signature, and the types match the README's generality.
- One-tactic probe (`rfl`, `infer_instance`, `simp`, `trivial`): 0 of 9 theorems close; the three definitions are each used by a stated theorem.

Downstream use: birational form 7.3, 6 clauses: `X` integral loc. finite type → Mathlib; `K` → Mathlib `functionField`; `T_X` → Tau Ceti `SheafOfModules.dual`/`relativeDifferentials`; saturated quasi-coherent submodule → Mathlib `SheafOfModules.Submodule`, 6.1; bracket and `(T_X)_η=Der_k(K)` → 7.1; `LieRinehartSubalgebra K (Derivation k K K)` → Mathlib.
Downstream use: discrepancy 11.1–11.2, 8 clauses: normal integral finite type `X` → Tau Ceti `IsNormalScheme`; foliation → 7.2; `K_F` → 7.5; `ℚ`-Weil `Δ`, `ℚ`-Cartier → AMAG Part II §0.7; proper birational `p` → Mathlib; transform → 8.4; `p^*` → MultiplierIdeals §9.10a; `ε(E)` → 9.1.
Downstream use: formal Jordan decomposition 4.4, 5 clauses: perfect `k` → Mathlib `PerfectField`; complete Noetherian local `O`, residue `k` → Mathlib `IsAdicComplete`, `ResidueField`; `D(m)⊆m` → 4.2; semisimple/nilpotent on `O/mʲ` → Mathlib `Module.End.IsSemisimple`, `Submodule.mapQ`; derivation parts → 4.3. Stated in Lean; elaborates.

Overlap check: read LogCalabiYauPairs, JetSchemesAndArcSpaces, NashBlowups (and VectorBundlesAndIsocrystals). Logarithmic forms along normal crossings → LogCalabiYauPairs §1.2 (cited; this roadmap owns Saito's sheaf for any reduced divisor). Hasse–Schmidt derivations → JetSchemesAndArcSpaces §0.2 (cited). Lie derivative and minimal primes for one derivation of a Noetherian `ℚ`-algebra → NashBlowups §§4.2–4.3 (cited; 1.2 is the higher-derivation form). Saturation on its curve → VectorBundlesAndIsocrystals (cited, 6.1 agrees). Nothing else is shared. Ownership against the open pull requests was checked with the full index.

Source independence: 14 passages compared with 9 sources, none shared beyond forced phrases (longest run 7 words, the hypothesis "zero locus has codimension at least two", Druel §3.1); largest share Druel 2021 and Cascini–Spicer 2025, 14 each of 126 locators; contents compared with Druel 2021 §§2–5 and Cascini–Spicer 2025 §2: independent (Layers 0–6 and 10 have no counterpart; 9.5 precedes 11 against Druel's §4/§5 order).

Research link: Layers 7–11 state the foliation, canonical-class, invariance and discrepancy language of the foliated MMP of McQuillan 2008, Cascini–Spicer 2021 and 2025 and Druel 2021; Layers 1–5 are the inputs (Brown–Kuan 1972, Seidenberg 1966, Martinet 1981) of Seidenberg 1968's reduction theorem, left to Part II. Rests on the README and those sources.

## Not verifiable

- zariski1965, Lemma 4 (3.2): uncertified, no text; Brown–Kuan's introduction attributes the same statement to it.
- seidenberg1967, Theorems 1 and 5 (1.4, 9.3): uncertified; Brown–Kuan (proof of Theorem 1, Corollary of Theorem 5) and Druel 2021 §3.4 cite them for the same statements.
- seidenberg1968 and matsumura1986, Theorem 30.1: uncertified; used only in Part II and the out-of-scope list.
- bogomolovMcQuillan2016, Lemmas I.1.3, I.2.1, and mcquillanPanazzolo2013, Facts I.ii.4, III.i.3, Corollary III.i.4: uncertified or waived; cited as Cascini–Spicer 2025 cites them (Lemma 2.9, Propositions 2.16–2.17, Lemma 2.6).
- The Forum Math. Pi numbering of cascSpicer2025: only the arXiv text was read.

## Source issues

- **Error** in brownKuan1972 at §II, Example 3, p. 414: the source says no subring `O_1` with `O_1⟦x⟧ = O` exists, deducing `a_i = 0` from `a_i² = 0` in the non-reduced `O_1`; it should be that `O_1 = 𝔽_2[x + y]` works, so the example is no counterexample; affects nothing.
- **Misprint** in cascSpicer2021 at §2.3, p. 8 (arXiv numbering): the source says the extended foliation `G` is the saturated subsheaf of `T_X`; it should be `T_Y`; affects nothing.
- **Misprint** in cascSpicer2021 at §2.3, p. 9 (arXiv numbering): the source writes the pulled-back foliation as `φ⁻¹G`; it should be `φ⁻¹F`; affects nothing.

## For the human reviewers

- none
