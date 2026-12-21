# Review of AlgebraicFoliations (pull request #4690 at a37228b)
**Verdict:** needs changes

**Summary.** The roadmap leaves out results the filed specification asks for. The filed headline results on foliations by curves and the reduction theorem on surfaces appear only in a list of what a non-existent "second part" would contain, and so do about a dozen other filed statements. The exterior derivative, which the filed text takes from DerivedDeRhamCohomology, is cited from another roadmap that does not state the pullback compatibility 8.4 relies on. Every sampled locator, Check, Example and Lean statement tested agrees with its source or with a direct computation.

## R01 (P1) — The filed headline criteria for foliations by curves and the reduction theorem on surfaces are dropped to a second part that does not exist

The README puts these results outside itself: "The singularity theory that rests on Layers 4, 9 and 11 is outside this roadmap; a second part, *AlgebraicFoliations, Part II*, starting where this roadmap stops, would contain:". The repository README's rule is "Nothing is "optional", "deferred" or "for later"".

The filed text (board issue 26492) treats these results as headlines. Its Statement or topic gives Layer 5 as reduced singularities and Seidenberg's reduction theorem. Its "Why it matters" lists, among the classical theorems the roadmap supplies, the criteria relating terminal and log canonical points of foliations by curves to smooth and elementary singular points (filed 4.4 (a), (b)). It also lists the reduction theorems on surfaces: Seidenberg; Mattei–Moussu, analytic; McQuillan, Fact I.2.9 (filed 5.3).

The README does not state any of them, not even with the filed status ("over ℂ", "to be established", "not targets until the proofs are confirmed"). They appear only as names in that paragraph and in the first Downstream consumers bullet. No roadmap, filed target or open pull request is that second part, so the results are unowned.

The smallest change is to add a final layer that carries filed 4.4 (a)–(d), 4.5, 5.2 and 5.3 as filed, each with its filed status. It should own the prerequisite the design found missing: the formal intersection multiplicity of plane curve germs, with Noether's blow-up formula (Mattei–Moussu 1980, Appendice I, properties 1°–6°). Then delete the second-part paragraph and its consumer bullet.

## R02 (P2) — Other filed statements are dropped

These filed statements are absent, or only named in the second-part list:

- 1.5: completed formal differential forms.
- 0.6: the formal Frobenius theorem, "to be stated from its source". The README calls it out of scope.
- 2.7 (iii): Sing⁺ for ℚ-Gorenstein foliations by curves through index-one covers, and its equality with Sing F on klt X (Cascini–Spicer 2025, Lemma 2.1, Proposition 2.32).
- 2.9: the definition of a formal invariant branch, and the invariance of the components of Sing F (Druel 2021, Lemma 3.5).
- 4.3 (c), (d): Araujo–Druel Lemma 3.10 and Druel Lemma 5.9; finite covers (Cascini–Spicer 2025, Proposition 2.2 and Lemma 2.8).
- 4.4 (c), (d) and 4.5: McQuillan §§I.1–I.2.
- 5.2: the formal types of reduced points and their two formal invariant branches.

The filed rule is that no filed statement is dropped. One filed notion is used without being defined. Layer 9's Example says "the height-one primes `(x)` and `(y)` of `Ô` are invariant", which is exactly the filed formal invariant branch (Cascini–Spicer 2021, §2.2 and Definition 2.17, which I opened: an invariant formal hypersurface germ, called a formal separatrix at a singular point).

The smallest change is to carry each statement with its filed status where it belongs:

- the formal invariant branch definition in 9.6, with the Layer 9 Example as its Check;
- filed 2.7 (iii) and Druel Lemma 3.5 in 9.5, with the filed "over ℂ" statuses;
- 4.3 (c), (d) beside 11.3;
- 1.5 in Layer 4;
- the formal Frobenius theorem in Layer 3;
- the rest in the layer that R01 adds.

## R03 (P2) — The exterior derivative is re-pointed from DerivedDeRhamCohomology to DiophantineApproximationAndTranscendence §5.6, which lacks the pullback compatibility 8.4 uses

8.1 reads "Let `d` be the de Rham differential on `Ωᵖ_{K/k} = ∧ᵖ Ω_{K/k}` (DiophantineApproximationAndTranscendence §5.6)", and 8.4 argues "integrability is preserved since `d` commutes with `φ^*`".

The filed text cites DerivedDeRhamCohomology §2.7 (Layers 1 and 2), and §§2.7, 2.10, 2.12 under Consumed. It keeps §5.6 only for Cartan's formula in degree one. The README cites DerivedDeRhamCohomology nowhere: not in 8.1, not in the 8.4 or 10.1 Needs lines, not in Layers 8 and 10 Dependencies, Scope and ownership or the supplier contracts, and not in the `Suggested.lean` module docstring. A re-pointed citation is a departure.

There is also a gap on main. DiophantineApproximationAndTranscendence §5.6 constructs `d`, `d² = 0` and Leibniz, but no pullback. DerivedDeRhamCohomology §2.13 (`DeRham.pullback`) and §2.15 ("Pullback commutes with the differential", `DeRham.pullback_d`) state the pullback and its commutation with `d`. As written, the step in 8.4 has no supplier.

The smallest change is to cite DerivedDeRhamCohomology §§2.7, 2.10, 2.12 for `d` wherever §5.6 is cited for it, and §2.15 at 8.4. Add a "From TauCetiRoadmap.DerivedDeRhamCohomology" contract. Keep §5.6 for `lieDerivativeOneForm_eq_cartan` and `lieDerivativeOneForm_evaluate`, with one sentence noting that the two differentials agree: both are fixed by `d(a·db₁∧⋯∧db_r) = da∧db₁∧⋯∧db_r` on the same exterior powers.

## C01 — The description's Dependencies paragraph is out of date

It says the README consumes "two roadmaps that are not on main; each is added by another author's open pull request, and both must merge before this one". FormalLagrangeInversion and LogCalabiYauPairs are both on main now, with §§3.1–3.2 and §1.2. The `depends-on` block still lists #4246, #4333 and #3792. IntegralClosureOfIdealsAndReductions, described as "itself added by an open pull request", is also on main.

Move the two roadmaps into the "on main" list and regenerate the `depends-on` block. Drop the clause about IntegralClosureOfIdealsAndReductions.

## C02 — 9.1's third item reproves WeightedResolutionCharacteristicZero §1.1

The route builds `π, y_2, …, y_n` whose differentials form a basis at the generic point of `D`, together with the dual derivation `∂/∂π`. In characteristic zero, X is smooth at the generic point of `D`, since `O_{X,D}` is a discrete valuation ring over a perfect field. The first item of WeightedResolutionCharacteristicZero §1.1 (on main) states exactly this basis and its dual derivations at any point of a smooth `k`-scheme.

Cite it there, and keep only `∂/∂π(π) = 1 ∉ m_D`.

## C03 — Scope and ownership misstates what K3Surfaces §0.2 owns

The README says "The openwise bracket of vector fields on an arbitrary scheme and the restricted `p`-th power: K3Surfaces §0.2 and PCurvature §§0.2–0.3". K3Surfaces §0.2 defines the openwise bracket for "a scheme over a field of characteristic p>0". The supplier contract at the end of the README already says so correctly.

Write "on a scheme over a field of characteristic `p`".

## N01 — Two reference entries are incomplete

[cascSpicer2025] gives the Forum Math. Pi version and arXiv:2012.11433 without saying which numbering the locators follow. The other arXiv-read entries say "(numbering of the arXiv version)". [rebeloReis] has no year (the filed text calls it Rebelo–Reis 2020), and 9.6 cites it as "Rebelo–Reis, §1".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 (sampled) | `k[x]→k[y]`, `x↦y²`; `k[x]`, `I=(x)` | `1=2y·D(y)` forces `D(y)=1/(2y)∉k[y]`; exists over `k[y,y⁻¹]`; `D̂` is the formal `d/dx` | holds | none |
| H 1.4 `stable_associatedPrimes_and_primaryDecomposition` | `k[x,y]`, `D=x∂_x+(x+y)∂_y`, `I=(x²,xy)` | `D(xy)=2xy+x²`; associated primes `(x)`, `(x,y)` stable; `(x²,y)` not (`D(y)=x+y`); `(x)∩(x,y)²` stable | holds | none |
| H 2.1 `derivation_mem_completeIntegralClosure` | cusp `k[t²,t³]`, `t·d/dt`; `y^p=x^p+x^{p+1}`, `D(y)=1` | `D(t)=t∈k[t]`; `(y/x)^p=1+x`, `D(y/x)=1/x` not integral: `ℚ⊆A` needed | holds | none |
| 2.2 (sampled) | cusp, char 0; char 2, `D(t)=t⁻²` | conductor `t²k[t]=(t²,t³)A`, `D(t²)=2t²` in it; char 2: `D(t²)=0`, `D(t³)=1`, `k[t]` not preserved | holds | none |
| H 2.3 `higherDerivation_mem_completeIntegralClosure` | the char-`p` curve of 2.2 | `D(y/x)=1/x∉A'`, so `D` is no first component of a stable higher derivation, as 2.3 predicts | holds | none |
| H 3.1 `exists_powerSeries_equiv_of_higherDerivation` (sampled) | exp of `∂_y`; `τ(x)=x+t`, `τ(y)=y+t²`; `k⟦y⟧`, `x=y^p`, Taylor | `τ_y(a)=a(x,0)`; `O_1=k⟦y+x²⟧`; `O/xO=k[y]/(y^p)` non-reduced, so no `O_1` | holds | none |
| H 3.2 `exists_powerSeries_equiv_ker_derivation` | `k⟦x,y⟧`, `D=(1+x)∂_y`, parameter `y` | `ker D=k⟦x⟧`; in char `p` also `y^p∈ker D` | holds | none |
| 4.2 (sampled) | `y∂_x`; `x∂_x+(2y+x²)∂_y` | `coefficientJacobian` entry at `(x,y)`, matrix of `D̄` at `(y,x)`; `D̄=diag(1,2)`, `x²` invisible | holds | none |
| H 4.4 `existsUnique_formalJordanDecomposition` | `(x+y)∂_x+y∂_y`; `x∂_x+(2y+x²)∂_y`; `x²∂_x` | `D_S=x∂_x+y∂_y`, `D_N=y∂_x`; `D_N=x²∂_y`, `[x∂_x+2y∂_y,x²∂_y]=0`; `D=D_N` | holds | none |
| H 5.2 `exists_formalCoordinates_poincareDulac` | `λ=(1,2)`, `(1,−1)`, `(1,1)`; char 0 and `p` | resonant `x²∂_y`; `(xy)^m x∂_x`; char `p` adds `x^{p+1}∂_x`; nilpotent linear part gives `μ=0`, `N=D` | holds, not padding | none |
| H 7.3 birational form (sampled) | `K·(x∂_x+y∂_y)` on `𝔸²`; cusp | `O·(x∂_x+y∂_y)`, no generator nonzero at 0; cusp `T_X(X)=t·k[t]·d/dt` | holds | none |
| 7.4 (sampled) | `O·∂_x` on `𝔸²∖{0}` | unique saturated extension `O·∂_x`; Araujo–Druel Remark 2.3 gives reflexivity | holds | none |
| H 8.1 integrability (sampled) | `x dy`; `dz−y dx` on `k(x,y,z)` | `dω(∂_x,∂_y)=1`; `ω∧dω=dz∧dx∧dy≠0`, `[∂_y,∂_x+y∂_z]=∂_z∉W^⊥`; `x dy` integrable | holds | none |
| 8.4 (sampled) | `(x,y)↦x`, `F=0`; `t↦t^p` | `φ⁻¹F=O·∂_y`; `d(t^p)=0`; "`d` commutes with `φ^*`" is `DeRham.pullback_d`, absent from §5.6 | holds; support mis-cited | R03 |
| 9.1 (sampled) | `O∂_x`; `𝔽_p(s)`, `x^p−s`; cusp | `{y=0}` invariant, `{x=0}` not; `d/dx(x^p−s)=0`; `t·g·(t²f)′=t²(2gf+tgf′)` | holds | C02 |
| H 9.3 `fittingIdeal_kaehlerDifferential_stable` (sampled) | cusp `y²=x³`, char 0, 3, 2 | `Fitt_1=(x²,y)`, `(y)`, `(x²)`; `∂(x²)=4x²`, `∂(y)=3y`; char 3 `D(y)=0`; char 2 `D(x)=0` | holds | none |
| 9.4 (sampled) | `x∂_x+y∂_y`, `I=m_0`; `∂_x` | chart `y=xt`: `∂(t)=0`, lift `x∂_x`; `∂_x(y/x)=−t/x` not regular | holds | none |
| 9.5 (sampled) | `x∂_x+y∂_y`; `x²∂_x+y∂_y`; `T_X` | `Sing F=V(x,y)=Sing⁺`; `V(x²,y)` versus the origin; `∅`; filed ℚ-Gorenstein and klt clauses absent | holds; filed clauses missing | R02 |
| 9.6 and Layer 9 Example | `x∂_x−y∂_y` at 0 | `(x)`, `(y)` invariant; `∂(x−y)=x+y∉(x−y)` off char 2; these are formal invariant branches, never defined | holds | R02 |
| H 10.2 `free_logDerivations_iff` | cusp; `V(xy)`; char 2 `y²−x³`; `𝔽_p(s)`, `x^p−s` | det `−6h`; `xy`; basis `h∂_x,∂_y`, det `h`; `h·d/dx` has det `h` but spans `h·logDerivations` | holds | none |
| 10.3 (sampled) | `V(xy)⊆𝔸³` | basis `x∂_x,y∂_y,∂_z`, det `xy`; Cano 2004 p. 918: basis `dx_i/x_i`, `dx_j` | holds | none |
| 11.2 (sampled) | radial; saddle; `T_{𝔸²}`; `(T_{𝔸²},V(x))` | `a=−1=−ε`; `a=0=ε`; `a=1`; `a=1−1=0`, while `(𝔸²,V(x))` is lc, not klt | holds | none |
| 11.3 (sampled) | first blow-up; saddle, radial | saddle `K_{p⁻¹F}=p^*K_F`; radial `Γ=E`, `a(E,G,Γ)=−1=a(E,F,0)`; filed 4.3 (c), (d) absent | holds; filed clauses missing | R02 |
| Scope and ownership, "a second part" | main, open pull requests, filed targets | no second part exists; filed 4.4 (a), (b) and 5.3 stated nowhere | unowned | R01 |

- Seeded sample: 15 targets, read at their locators in Seidenberg 1966, Brown–Kuan 1972, Cascini–Spicer 2021 and 2025, Druel 2021, Araujo–Druel 2013, McQuillan 2008, Cano–Roche–Spivakovsky 2014, Cano 2004 and Stacks (Divisors). Theorem numbers, pages and hypotheses agree, and the README flags no locator as unverified.
- Lean: `Suggested.lean` elaborates at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d) with nine `sorry` warnings and nothing else. Its three definitions have real bodies; there is no `set_option` and no sorry'd data. 43 Mathlib and 32 Tau Ceti names used in the README exist at the pins.
- Padding: no theorem closes by unfolding. 5.2 degenerates (`μ = 0`, `N = D`) only for a nilpotent linear part, as intended.
- Checks and Examples: every Check and Example in Layers 0–11 recomputed; none is wrong.
- Suppliers: the dependency check gives 0 problems over 67 roadmaps and 246 edges, with no upward or cyclic supply. The cited sections of all 21 other roadmaps exist on main.
- Wording: compared the passages of 2.1, 3.2, 7.3, 7.5, 8.3, 9.1, 9.5 (a), 10.3 and 11.3 with their source passages. All are paraphrased; the longest shared run is the `S_2` condition of 9.5 (a), a forced mathematical phrase.
- Filed text: 33 numbered sections and the Consumed and Not in scope paragraphs compared; departures: R01, R02, R03.

Downstream use: MinimalModelProgramDictionary (open, #6482), §2.1 and its supplier list, takes `K_ℱ` of a foliation on a normal variety from §7.5. 7.5 defines `K_F` for `X` normal, integral and of finite type, with `O_X(−K_F) ≅ det F`, so the use matches.

Overlap check: read MinimalModelProgramDictionary, GeometricMotivicIntegration, MultiplierIdealsOfPairsAndPointSeparation, TwistedBundlesAndHermitianPencils, SchemeAndStackFoundations, NashBlowups, JetSchemesAndArcSpaces and WeightedResolutionCharacteristicZero. Owners of the shared objects:
- Hasse–Schmidt derivations: JetSchemesAndArcSpaces §0.2 (cited).
- Lie derivative, and radicals and minimal primes for one derivation: NashBlowups §§4.2–4.3 (cited).
- Discrepancies of pairs: MultiplierIdealsOfPairsAndPointSeparation §9.10a (cited).
- Coordinates and dual derivations at a point of a smooth scheme: WeightedResolutionCharacteristicZero §1.1 (reproved in 9.1, C02).
- `K_F`: this roadmap (7.5), consumed by MinimalModelProgramDictionary.

Nothing else is shared.

Source independence: locator counts in Layers 0–11 are Brown–Kuan 13, Saito 13, Druel 2021 12, Cascini–Spicer 2021 12, McQuillan 11, Cascini–Spicer 2025 10, Martinet 9, Stacks 8, Araujo–Druel 7 and Seidenberg 1966 6. Brown–Kuan's order (§I stable ideals, §II Zariski's lemma) shapes only Layers 1 and 3, and Saito's §1 only Layer 10. The layer order follows no single source.

Research link: Layers 7–11 state the foliation, canonical class, invariance and discrepancy language of the foliated minimal model programme (McQuillan 2008; Cascini–Spicer 2021, 2025; Druel 2021), which MinimalModelProgramDictionary consumes at 7.5.

Scope: mainstream mathematics — Brown–Kuan, Canad. J. Math. 1972; Seidenberg, Pacific J. Math. 1966; McQuillan, Pure Appl. Math. Q. 2008; Cascini–Spicer, Invent. Math. 2021; Druel, Duke Math. J. 2021; Saito, J. Fac. Sci. Univ. Tokyo 1980. First three venues from the printed first pages, others from references; no author is the pull request's author.

## Not verifiable

- Zariski 1965 (Lemma 4), Seidenberg 1967 (Theorem 5), Seidenberg 1968, Matsumura 1986 (Theorem 30.1), McQuillan–Panazzolo 2013 and Bogomolov–McQuillan 2016: no text held. They are cited for attributions, for 9.3's comparison and in the second-part list.

Automatic checks set aside as false positives: the section check — its seven unresolved citations (JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2, LogCalabiYauPairs §1.2) name roadmaps that are on main with those sections; the branch predates them.

## Source issues

- **Error** in brownKuan1972 at §II, Example 3, p. 414: the source says no subring `O_1` with `O_1⟦x⟧` the completed ring exists, inferring `a_i = 0` from `a_i² = 0`; it should be: `O_1 = 𝔽_2[u]/(u²)`, `u = x + y`, works, since the ring has nilpotents; affects nothing.

## For the human reviewers

- R01 asks for the filed headline results to be carried here. If maintainers would rather put them in a separate roadmap, that is a scope decision, and the second roadmap must then be filed and cited by name and section.
- The README owns two things the filed text planned as amendments of other roadmaps: saturation of subsheaves (Layer 6, filed against SchemeAndStackFoundations §0.6) and the bracket of vector fields on integral schemes (7.1, filed against K3Surfaces §0.2 extended to every characteristic). This pull request cannot amend those roadmaps, so whether ownership moves here is for maintainers to decide.
