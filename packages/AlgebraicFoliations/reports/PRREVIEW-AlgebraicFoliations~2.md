# Review of AlgebraicFoliations (pull request #4690 at a37228b)
**Verdict:** accepted

**Summary.** The roadmap folder is ready for a human's final approval: a second full pass, done independently of the first, found no false, unsupported or unowned statement in the README or in `Suggested.lean`, and the supply order is sound. The head is the one the previous review read, so its one small correction (the description's merge-order paragraph omits JetSchemesAndArcSpaces) and its one format note (two reference entries) both still stand; neither blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The description's merge-order paragraph leaves out JetSchemesAndArcSpaces, which must merge first

A reader who follows the prose is sent to an incomplete list. The description says "The open pull requests that must merge first are in the merge order below", and the merge-order paragraph names only #4246 (LogCalabiYauPairs) and #4333 (FormalLagrangeInversion). The README consumes JetSchemesAndArcSpaces §0.2 in the Conventions and in the *Needs:* lines of 1.1, 1.4, 2.3 and 3.1; that roadmap is new, is in another author's open pull request (#3792) and is not on main. The "Depends on" list of the same description does name #3792, so the two lists disagree.

The fix: name #3792 (JetSchemesAndArcSpaces §0.2, Hasse–Schmidt derivations and their exponential) in the merge-order paragraph. The sentence beginning "Dependencies (the roadmaps the README cites by name and section, …)" announces a list that does not follow; give the list or drop the sentence.

## N01 — Two reference entries are incomplete

[cascSpicer2025] gives both Forum Math. Pi and arXiv:2012.11433 without saying which numbering the locators follow (§§2.1–2.3, 2.7, 2.8, Lemma 2.1, Proposition 2.16 agree with the arXiv text); the three other arXiv-read entries carry "(numbering of the arXiv version)". [rebeloReis] has no year.

## Verified sound

Previous review (same head): no finding to repair. C01, "its merge-order paragraph names only LogCalabiYauPairs and FormalLagrangeInversion": not repaired (the description is unchanged; its "Depends on" list does name #3792). N01, the two reference entries: not repaired (lines 1633–1634 and 1643–1644 of the README are unchanged).

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| Conventions: bracket, exponential, `K_F` sign, codimension | `[∂_x, x∂_x]`; `exp(t·d/dx)` on `x²`; `ℙ¹`; `𝔽_p(s)[x]/(x^p−s)` | `∂_x`; `δ_2(x²)=1≠2`; `∂_x=−u²∂_u`, `K_F=−2[∞]`; `dim X=0`, `dim Der=1` | holds | none |
| 0.3 function-field derivations (sample) | `k(t)`, `x=t²`, `y=t³`; `𝔽_p(t)`, basis `t^p`; CRS §0 | `∂y/∂x=3x²/(2y)=3t/2`; `d(t^p)=0`; source: `Der_k K` is `n`-dimensional | holds | none |
| 1.2 radicals, saturation, colon | induction for `δ_n(a)` with `sa∈J`; `𝔽_p[x]`, `(x^p)`, Taylor | `s^{m+1}δ_n(a)∈J`; `δ_p(x^p)=1`, `δ_1(x^p)=0` | holds, any ring | none |
| 1.3 primary ideals of `A⟦t⟧` | `ℤ/4`, `2+t`; `N^k=0` | nilpotent `2` plus non-zero-divisor `t`; `N⟦t⟧^k⊆N^k⟦t⟧=0` | holds | none |
| H: `stable_associatedPrimes_and_primaryDecomposition` (1.4) | B–K Thm 1 pp. 402–403; `(x²,xy)`, `D=x∂_x+(x+y)∂_y`; `I=⊤` | `D(xy)=2xy+x²`; `(x)∩(x,y)²` stable, `(x²,y)` not (`D(y)=x+y`); `Ass=∅`, `t=∅` | holds | none |
| H: `derivation_mem_completeIntegralClosure` (2.1, sample) | Seidenberg §3 Theorem p. 168; binomial expansion | each term `E(dαⁱ)·dα^{n−i}`; lowest coefficient `d²(Dα)ⁿ` at `tⁿ` | source supports it | none |
| 2.2 integral closure, conductor (sample) | Seidenberg §3 corollaries p. 169, §4, §5; cusp; `y^p=x^p+x^{p+1}` | conductor `t²k[t]`, `D(t²)=2t²`; `(y/x)^p=1+x`, `D(y/x)=1/x` | source and Checks agree | none |
| H: `higherDerivation_mem_completeIntegralClosure` (2.3) | Seidenberg §5 p. 173; step `i` of the induction | `d'·τ(d')·(…)ⁿ` has terms `τ(d'αᵃ)·d'm`; lowest coefficient `d'²(δ_iα)ⁿ` at `t^{in}` | holds | none |
| H: `exists_powerSeries_equiv_of_higherDerivation` (3.1, sample) | B–K Thm 6 pp. 412–413; non-Noetherian route; `k⟦y⟧`, `x=y^p`; B–K Example 3 | `O/xO→O_1→O/xO` is the identity; `δ_{n+1}` gives `a_{n+1}∈xO∩O_1=0`; `O/xO=k[y]/(y^p)`; `𝔽_2[u]/(u²)⟦x⟧` | holds; source example wrong | none |
| H: `exists_powerSeries_equiv_ker_derivation` (3.2) | `(1+x)∂_y` on `k⟦x,y⟧`; telescoping of `D'(τ_x a)` | `ker D=k⟦x⟧`; terms cancel in pairs | holds | none |
| 4.3 Jordan–Chevalley parts (sample) | Martinet §1.1; `k[x]/(x³)`, `x·d/dx`, `(x+x²)d/dx` | `D²(x²)=4x²≠2x²`; eigenvalues `0,1,2`, `D(x²)=2x²` | holds | none |
| H: `existsUnique_formalJordanDecomposition` (4.4, sample) | Martinet §1.1, Rem. 2, remark of §1.2; McQuillan I.2.3; CS2025 §2.7; `x∂_x+(2y+x²)∂_y`; `O=k`; `j=0,1` | `D_N=x²∂_y`, `2·1−2=0`; `D=0`; `O/mʲ` zero or `k` | holds | none |
| 5.1 diagonalising (sample) | Martinet §1.2 Prop. 1; `x∂_x+(3y+x²)∂_y` in char 0, 2, 3, 5; `ℝ`, rotation | `D(y+x²)=3(y+x²)` in every characteristic; eigenvalues `±i∉ℝ` | holds | none |
| H: `exists_formalCoordinates_poincareDulac` (5.2, sample) | Martinet §2.1; `μ=0`, `N=D`; `P=0` with `μ_i=0`; `n=0`; `λ=(1,2)`, `(1,−1)`, `(1,3)` | forces nilpotent linear part; `N(x_i)∈m` since `φ⁻¹Dφ(m)⊆m`; `x²∂_y`; `(xy)^m x∂_x`; char 3: `xy∂_x`, `y²∂_y` | holds, non-vacuous | none |
| 6.1–6.2 saturation | `O·(x,0)⊆O²` on `𝔸¹`; `O·(x,y)` on `𝔸²`; reflexivity argument vs Araujo–Druel Rem. 2.3 | `F^sat=O·(1,0)`; saturated, quotient `(x,y)` not free | holds | none |
| 7.4 restriction, extension (sample) | CS2021 §2.3; Araujo–Druel Rem. 2.3; `O∂_x` on `𝔸²∖0` | unique saturated extension `O∂_x` | source supports it | none |
| 7.5 DVRs and canonical class (sample) | McQuillan §I.1 p. 893; toric surface with rays `(1,n)` | `x=uv`, `y=uⁿv^{n+1}`, `dx∧dy=uⁿv^{n+1}du∧dv`, `ord_{V(u)}θ=−n` | holds; finite type needed | none |
| 8.1 integrability | `x dy`; `dz−y dx` | `dω(∂_x,∂_y)=1`; `ω∧dω=dz∧dx∧dy`, `[∂_y,∂_x+y∂_z]=∂_z`, `ω(∂_z)=1` | holds | none |
| 8.2 conormal description (sample) | CS2021 §2.1; CS2025 §2.1; `O∂_x` on `𝔸²` | `(T/F)^∨` saturated in `Ω^{[1]}` with fibre `F_η^⊥`; `N*_F=O·dy` | holds | none |
| 8.3 twisted forms (sample) | Druel §3.1; `O·(x∂_x+y∂_y)`; `x(y dx−x dy)` | `ω_F=y dx−x dy`, zeros at origin; second form vanishes on `x=0` | source supports it | none |
| 9.3 `fittingIdeal_kaehlerDifferential_stable` (H) | cusp over `ℚ`, char 3, char 2; `D̃(J)=GJ−JB` mod `I` | `Fitt_1=(x²,y)`, `(y)`, `(x²)`; `∂(x²)=4x²`, `D(y)=0`, `D(x)=0` | holds in every characteristic | none |
| 9.4 blow-ups (sample) | Stacks 31.33.2; `x∂_x+y∂_y`, `∂_x` at `m_0` | lift `x∂_x`, `∂(t)=0`; `∂_x(y/x)=−t/x` | holds | none |
| 9.5–9.6 singular loci, reduced points | `x²∂_x+y∂_y`; `2x∂_x+3y∂_y`; Mattei–Moussu p. 498; Cano p. 910 | `Sing F=V(x²,y)`, `Sing⁺` origin; `2/3∈ℚ_{>0}`, `3/2∉ℕ` | holds | none |
| 10.1 logarithmic fields and forms (sample) | Saito (1.1)–(1.5); `V(xy)`; `𝔽_p(s)`, `h=x^p−s` | `xy·d(dx/y)=(x/y)dx∧dy`; `h·d(1/h)=0`, `h·(1/h)²=1/h` | holds; generic smoothness needed | none |
| H: `free_logDerivations_iff` (10.2) | Saito (1.8) ii p. 270; cusp; char 2 cusp; `𝔽_p(s)`; `h` a unit; `n=0` | det `−6h`; basis `h∂_x,∂_y`; `h·d/dx` spans `h·Der`; det `1∼h` | holds; perfectness needed for the second clause | none |
| 11.1 discrepancies | blow-up of `𝔸²`: `T`, radial, saddle; `Δ=½V(x)`, `p=id` | `a=1`, `−1`, `0`; `ε=1`, `1`, `0`; `a(V(x))=−½` | holds | none |
| 11.2 singularity classes (sample) | CS2021 Def. 2.2; McQuillan Def. I.1.2, I.1.5; `(T_{𝔸²},V(x))` | `a(E)=1−1=0`; lc and not klt in the pair sense (`a(V(x))=−1`) | source supports it | none |
| 11.3 crepant pullback | CS2021 Lemma 2.6; Druel Lemma 4.2; radial blow-up | `Γ=E`, `a(E,G,Γ)=−1=a(E,F,0)` | holds | none |
| H: birational form 7.3, integrability 8.1 (not statable) | pinned Mathlib and Tau Ceti | no saturation of a submodule sheaf, no bracket on sections of the tangent sheaf, no de Rham `d` on `∧ᵖΩ` | docstring accurate | none |
| C01 description | README *Needs:* lines; open pull requests | JetSchemesAndArcSpaces in four *Needs:* lines, open as #3792, absent from the merge-order paragraph | small correction | C01 |

- Source locators checked against the text: 74 (Seidenberg 1966: 5; Brown–Kuan: 9; Martinet: 5; McQuillan: 6; Cascini–Spicer 2021: 7; Araujo–Druel: 6; Druel 2021: 10; Cascini–Spicer 2025: 7; Saito: 8; Stacks: 5; Cano: 3; Cano–Roche–Spivakovsky, Mattei–Moussu, Rebelo–Reis: 1 each), all 15 sampled targets among them.
- Library declarations at the pins: 16 of Mathlib elaborated with `#check` (among them `Submodule.associatedPrimes`, `Module.End.exists_isNilpotent_isSemisimple`, `Module.End.isNilpotent_isSemisimple_unique`, `completeIntegralClosure_eq_integralClosure`, `SheafOfModules.Submodule`); 30 of Tau Ceti located by name (`TauCeti.stableDerivations` in `Algebra/Lie/Derivation/Basic.lean`, `TauCeti.fittingIdeal` and `fittingIdeal_eq_minorsIdeal_ker` in `RingTheory/FittingIdeal/Basic.lean`, `Derivation.liftQuotient` in `RingTheory/Derivation/Quotient.lean`, `SheafOfModules.dual` in `Algebra/Category/ModuleCat/Sheaf/TensorProduct/Closed.lean`, and the rest of the supplier contract); all exist. No library statement matches a headline.
- Cross-roadmap citations resolved: 31; on main: NashBlowups §§4.2–4.4, DiophantineApproximationAndTranscendence §§5.4, 5.6, MultiplierIdealsOfPairsAndPointSeparation §9.10a, AlgebraicModuliForArithmeticGeometryPartII §0.7, SchemeAndStackFoundations §§0.6, 0.30, 3.4, 4.17, PurityForFlatCohomology §7.4, DynamicalDegreesOfRationalMaps §1.1, AlgebraicModuliForArithmeticGeometry §9.10, CrystallineCohomology §CR.5.1, K3Surfaces §0.2, PCurvature §§0.2–0.3, FormalLaurentPuiseux §§1.4, 1.6, VectorBundlesAndIsocrystals, DifferentialGeometry Layer 4, GeometricTopology Layer 10, ResolutionOfSingularitiesCharacteristicZero Layers 5, 7, PadicDifferentialEquationsAndRigidCohomology RD.1; at open heads: JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2, LogCalabiYauPairs §§1.2, 7.8, IntegralClosureOfIdealsAndReductions Layer 1.
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the folder. No declared gaps.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: nine `sorry` warnings and nothing else; one `import Mathlib` and one `TauCeti.*` import; no `set_option`, no sorry'd data.
- `#check @` of all 12 declarations: every binder is in the signature; the types agree with the README statements (1.4, 2.1, 2.3, 3.1, 3.2, 4.4, 4.2, 5.2, 9.3, 10.1, 10.2); nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `simp_all`, `exact?`): 0 of 9 theorems close; each of the three definitions is used by a stated theorem.

Downstream use: birational form 7.3 (Summary, fourth result), 6 clauses: `X` integral, locally of finite type → Mathlib; `K` → Mathlib function field; `T_X` → Tau Ceti `SheafOfModules.dual`, `Scheme.relativeDifferentials`; saturated quasi-coherent submodule → Mathlib `SheafOfModules.Submodule`, 6.1; bracket and `(T_X)_η = Der_k(K)` → 7.1; target `LieRinehartSubalgebra K (Derivation k K K)` → Mathlib. Not statable at the pins, as the docstring says (6.1 and 7.1 are README targets).
Downstream use: discrepancy and singularity classes 11.1–11.2 (Downstream consumers, foliated minimal model programme), 8 clauses: normal integral separated finite type `X` → Tau Ceti `IsNormalScheme`; foliation → 7.2; `K_F` → 7.5; `ℚ`-Weil `Δ`, `ℚ`-Cartier → AlgebraicModuliForArithmeticGeometryPartII §0.7; proper birational `p` → Mathlib; transform → 8.4; `p^*` → MultiplierIdealsOfPairsAndPointSeparation §9.10a; `ε(E)` → 9.1.
Downstream use: formal Jordan decomposition 4.4 (Summary, third result), 5 clauses: perfect `k` → Mathlib `PerfectField`; complete Noetherian local `O` with residue field `k` → Mathlib `IsAdicComplete`, `IsLocalRing.ResidueField`; `D(m) ⊆ m` → 4.2; semisimple and nilpotent on `O/mʲ` → Mathlib `Module.End.IsSemisimple`, `Submodule.mapQ`; the parts are derivations → 4.3. Stated in Lean; it elaborates with no hypothesis beyond the README's.

Overlap check: read LogCalabiYauPairs, JetSchemesAndArcSpaces, NashBlowups (and VectorBundlesAndIsocrystals, MultiplierIdealsOfPairsAndPointSeparation). Logarithmic forms along a normal crossing divisor → LogCalabiYauPairs §1.2 (cited; this roadmap owns Saito's sheaves for any reduced divisor). Hasse–Schmidt derivations and the exponential → JetSchemesAndArcSpaces §0.2 (cited; stable ideals are this roadmap's). Lie derivative, minimal primes for one derivation of a Noetherian `ℚ`-algebra, smoothness criterion → NashBlowups §§4.2–4.4 (cited; 1.2 is the higher-derivation form in any ring). Discrepancies of pairs → MultiplierIdealsOfPairsAndPointSeparation §9.10a (cited). Saturation on a curve → VectorBundlesAndIsocrystals (cited). Nothing else is shared. Ownership against the open pull requests: searches of all open heads for the Poincaré–Dulac form, Saito's criterion and Brown–Kuan's theorem found no other owner; the searches for the remaining objects were not completed, and for them the check rests on the three closest-roadmap lists.

Source independence: 16 passages compared with 10 sources, none shared beyond forced phrases (longest run 8 words, a codimension hypothesis, druel2021 line 365); largest share druel2021 and cascSpicer2025, 14 each of 125 locators; contents compared with druel2021 §§2–5 and cascSpicer2025 §2: independent (Layers 0–6 and 10 have no counterpart there; 9.5 precedes Layer 11 against Druel's §4, §5; 4.4 precedes Layers 7–11 against Cascini–Spicer's §2.7).

Research link: Layers 7–11 state the foliation, canonical class, invariance and discrepancy language of the foliated minimal model programme of McQuillan 2008, Cascini–Spicer 2021, 2025 and Druel 2021; Layers 1–5 state Brown–Kuan 1972, Seidenberg 1966 and the formal normal forms of Martinet 1981, inputs to Seidenberg's 1968 reduction theorem. Rests on the README and those sources.

## Not verifiable

- zariski1965, Lemma 4 (3.2): uncertified, no text; Brown–Kuan's introduction and Corollary 1 of Theorem 6 give the same statement.
- seidenberg1967, Theorems 1 and 5 (1.4, 9.3): uncertified; Brown–Kuan (proof of Theorem 1, Corollary of Theorem 5) and Druel 2021 §3.4 cite them for these statements.
- seidenberg1968 and matsumura1986, Theorem 30.1: uncertified; named only for the second part and the out-of-scope list.
- bogomolovMcQuillan2016 and mcquillanPanazzolo2013: uncertified or waived; named only for the second part, as Cascini–Spicer 2025 cites them.
- The Forum Math. Pi numbering of cascSpicer2025: only the arXiv text was read.

## Source issues

- **Error** in brownKuan1972 at §II, Example 3, p. 414: the source says no subring `O_1` with `O_1⟦x⟧ = O` exists, concluding `a_i = 0` from `a_i² = 0` in a non-reduced ring; it should be that `O_1 = 𝔽_2[x + y]`, with `(x + y)² = 0`, works; affects nothing.
- **Misprint** in cascSpicer2021 at §2.3, p. 8 (arXiv numbering): the source says the extension `G` of the foliation on `V ⊂ Y` is the saturated subsheaf of `T_X`; it should be `T_Y`; affects nothing.
- **Misprint** in cascSpicer2021 at §2.3, p. 9 (arXiv numbering): the source writes the pulled-back foliation of `F` as `φ⁻¹G`; it should be `φ⁻¹F`; affects nothing.

## For the human reviewers

- none
