# Review of AbelianSchemesAndArithmeticModuli (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 629 changed lines since `c50442c`. The previous review's one finding is repaired: A4.12 and the Grothendieck–Messing target of A4.CR.7.2 no longer need FiniteFlatGroupsAndIntegralPadicHodgeTheory, and the definitions they now state themselves (principal quasi-polarizations of a Barsotti–Tate group, `ω_G` and `Lie(G^∨)`) are correct and agree with that roadmap's §§R07.1.43–R07.1.44. The five new sections, the isotriviality criterion of A6.25 and the locally constant height of A4.5 were recomputed and hold. Accepted with no finding; two small corrections (one on the description, one on untouched text) and three format notes (two on untouched text), none blocking, and nothing is left for a human to decide.

## C01 — The description says FiniteFlat §R07.1.44 takes `ω_G` from A4.CR.7.2 and defines the Lie module as its dual; at this head it does the reverse

A reader of the description expects §R07.1.44 to rest on A4.CR.7.2 for `ω_G`. The sentence is "its §R07.1.44 takes ω_G from A4.CR.7.2 and defines the Lie module as its dual". At this head FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 defines `Lie(G)` itself, as the tangent module `t_{G_n}` on an open where `p^n = 0`, sets `ω_G = Lie(G)^∨`, and lists only §A4.5a of this roadmap among its needs; it then says the Hodge sequence of §A4.CR.7.2 "is formed with these modules". The two definitions give the same modules (both are `ω_{G[p^n]}` and its dual for `p^n = 0`), so no statement is affected. Text that would be right: "its §R07.1.44 defines the Lie module and `ω_G` on the same levels and states that the Hodge sequence of A4.CR.7.2 is formed with them". If instead §R07.1.44 is meant to cite A4.CR.7.2 for `ω_G`, that change belongs to that folder.

## C02 — Untouched text: A4.CR.7.2 twice gives Illusie's paper a title it does not have (lines 2085 and 2133)

The link at line 2085 and the locator at line 2133 call the paper "Grothendieck and the theory of crystals". The file they link to is titled "Grothendieck at Pisa: crystals and Barsotti–Tate groups", as the References entry, line 1719 and the new sentence at line 2111 have it, so the same paragraph now cites one paper under two titles. Using the References' title in both places would fix it, in a separate pull request.

## N01 — The new locator for `ω_G` in A4.CR.7.2 covers local freeness and the dual, not "the same for every `n ≥ N`"

Illusie §4.2, pp. 14–15, says that for `p^N O_S = 0` and a `BT_n` with `n ≥ N` the module `ω_G` is locally free, of rank the dimension of the formal Lie group when `G` is a level of a Barsotti–Tate group, and that `t_G` is its dual; it does not say in so many words that the modules for different `n` are identified. A clause would close it: the closed immersion `G[p^n] ⊆ G[p^{n+1}]` induces a surjection `ω_{G[p^{n+1}]} → ω_{G[p^n]}` of locally free modules of the same rank, hence an isomorphism (line 2109).

## N02 — Untouched text: A6.40's needs line (line 3932) omits what its route and second Check use

Carried from the two previous reports; the text is unchanged. The route uses A1.8 for the spreading step and the second Check forms a quotient by A3.3. Adding "A1.8, A3.3 (Check only)" to "A3.2, A3.4, A6.25" would fix it, in a separate pull request.

## N03 — Untouched text: in A6.40, "it is integral" (line 3925) can be read as referring to the cokernel

Carried from the two previous reports. Writing "`S` is integral" would fix it, in a separate pull request.

## Previous findings

- R01 (A4.12 and A4.CR.7.2 needed FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.43–R07.1.44, which need A4.5a): **repaired**. The needs lines now read "*Needs:* A3.5, A4.5, A4.5a, A4.CR.7.2, A4.8, A4.9." and "A4.7 (*Grothendieck–Messing for abelian schemes*)." A4.12 defines the notion itself ("an isomorphism `λ : H → H^∨` onto BarsottiTate.dual H with `λ^∨ ∘ κ_H = −λ`") and A4.CR.7.2 defines `ω_G` and `Lie(G^∨)` on the levels. The remaining mention, "FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 extends these notions to quasi-isogenies with multipliers", is a pointer to a consumer and is true of that section.
- C01 (A3.9's pointer overstated A6.43): **repaired**. It now reads "the adjoint `Hom_D(A, B) → Hom_D(B, A)` of two `D`-polarizations (A6.27), to coefficients in a localization `ℤ ⊆ D ⊆ ℚ` over any base".
- N01 (Checks using unlisted sections): **repaired**. A0.4 lists "A1.2, A1.6, A1.9 (Checks only)", A1.6a "A1.6 (Checks only)", A6.41 "A6.10, A6.11, A6.34 (Checks only)", A6.42 "A5.1 (Checks only)".
- N02 (two lists numbered (1)–(4) in A6.25): **repaired**. The isotriviality conditions are (i)–(iv), and the citations "A6.25(1)", "A6.25(2)" at lines 646, 3920 and 3925 again have one reading.
- N03, N04 (A6.40, untouched text): not repaired, as expected; carried as N02 and N03.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A4.12 principal quasi-polarization of `A₀[p^∞]` (new) | symmetric `λ`, `E(x,y)=e_n(x,λy)` with A3.5's naturality and exchange law | `e^A(x,λy)=e^{A^∨}(λx,κy)=e^A(y,λx)^{-1}`, so `E(x,y)=E(y,x)^{-1}`, i.e. `λ_n^∨=−λ_n` | holds; same sign as FiniteFlat §R07.1.43 | none |
| A4.12 levels and `n = 1` | `λ : H ≅ H^∨`, `λ^∨κ=−λ` restricted to `H[p^n]` | level `λ_n` is a Cartier self-duality with `λ_n^∨=−λ_n`; `n=1` is the earlier definition; A3.5 gives `e_n` for all `n≠0`, including `n=p` in char `p` | holds | none |
| A4.CR.7.2 `ω_G`, `Lie(G^∨)` (new; sample: Grothendieck–Messing) | `ℚ_p/ℤ_p`, `μ_{p^∞}`; Illusie §4.2 pp. 14–15, 17–18; de Jong §3.1, Prop. 3.2.1 | étale: `ω=0`, rank 0 of 1; `μ_{p^∞}`: rank 1 of 1; Illusie line 564–567, 588, 684–694; de Jong printed pp. 28 and 32 | holds; locators hold | N01, C02 |
| A3.9 pointer to A6.43 | `⨿ Spec ℂ`, `λ_E×nλ_E`, `α=[[0,1],[0,0]]` | `α^†=diag(1,1/n)·[[0,0],[1,0]]·diag(1,n)=[[0,0],[1/n,0]]`; unbounded denominators, so only `D`-polarizations admit `†` | pointer now matches | none |
| A0.4 Checks | `k[ε]/(ε²)`; `y²+y=x³−x` | `I²=0` so levels `n≥1` equal `Spec A`; `b₄=−2`, `b₆=1`, `Δ=−8b₄³−27b₆²=64−27=37` | holds | none |
| A1.6a Checks | `y²=x³+t` over `𝔾_m`; Legendre; `E₁⊔E₂` | `Δ=−432t²`; `t=s⁶` gives `Y²=X³+1`; `v_t(t)=1∉6ℤ`; `j=256(t²−t+1)³/(t²(t−1)²)∉k`; `j(E₁)=j(B)=j(E₂)` contradiction | holds | none |
| A4.5 locally constant height | `Eⁿ` on component `n` of `⨿ Spec k` | rank `A[p^r]=p^{2nr}`, height `2n`, unbounded | holds | none |
| A6.25 isIsotrivial_iff_genericFibre (sample) | char 2, 3; Legendre family; (iv)⇒(iii) with inseparable `S″` | `n=3`, or `4` in char 3, invertible and `≥3` as A6.20 needs; `Δ=16λ²(λ−1)²`; residue field finite over `K` embeds in `K̄` | holds; (i)–(iv) consistent in statement, proof and Check | none |
| A6.41 Check 2 | `y²=x³−x`, `2y²=x³−x` over `𝔽₅` | `1+1+2+2+1+1=8`; `3+0+0+1=4`; `8+4=12=2q+2`; `2` nonsquare mod 5 | holds | none |
| A6.42 (1), (2) and Checks | `E₁×E₂`; `E⁸`; `ℚ(i)(√(1+i))`; supersingular `E` | `Σ[F_j:ℚ_ℓ]≤2g`; dim `4=2g`, no quartic field; `1+16=17>16`; min. poly `x⁴−2x²+2`, `N(1+i)=2` not a square; `d=2,e=1,de=2=2g` | holds | none |
| A6.43 `D`-polarization criterion | `μλ=[n]`; inverse `ν/n`; kernel of rank `d²` | `(λμ−[n])λ=0` so `λμ=[n]`; `νλ−[n]` torsion in torsion-free End, so zero; killed by `d²` (Deligne); "degree `n`" of `λ_E×nλ_E` is kernel rank `n²` | holds | none |
| A6.37 needs A6.42 | simple CM factor over `ℂ` | CM field of degree `2 dim B` by A6.42 (1)–(2) | holds | none |
| Headline theorems | `Suggested.lean` | unchanged: 0 declarations added, removed or restated | n/a | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A0.4 | SchemeAndStackFoundations §4.7 | yes (main) | yes: `AdicThickeningSystem` with thickening transitions, `ofScheme`, level-preserving `Hom` | |
| A0.4 | SchemeAndStackFoundations §4.8 | yes (main) | yes: `Scheme.formalCompletion X I` for `I : X.IdealSheafData` | |
| A1.6a | ShimuraCompactifications §7.33; ArakelovGeometryAndAbelianHeights §5.0b | yes (this head) | yes: both cite A1.6a for "constant after a finite étale cover" | comparison, not a need |
| A1.6a | EllipticSurfacesAndUniruledness Convention 10 | yes (main) | yes: `j = c₄³/Δ`, Mathlib's convention | comparison, not a need |
| A3.9 | JacobianChallenge Layer E | yes (main) | yes: dual, Poincaré bundle, polarizations | citation unchanged |
| A4.CR.7.2 (crystal) | CrystallineCohomology Layer CR.1 (*Small and big crystalline sites*; *Quasi-coherent and finite locally free crystals*) | yes (this head) | yes: big site with objects `(U, T)`, finite locally free crystals | matches the changed evaluation sentence |
| A4.CR.7.2 (crystal; variance) | CrystallineCohomology §CR.7.1 | yes (this head) | yes: finite projective crystalline coefficients | unchanged citation |
| A4.12 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes (this head) | yes: quasi-isogenies `λ` with `λ^D∘κ=−λ`, multipliers `c` | pointer to a consumer, not a need |
| A6.43 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes (this head) | yes: Rosati involution and adjoint of quasi-polarised groups; relative duality | pointer, not a need |
| A6.25 (isotriviality) | SchemeAndStackFoundations §0.9 | yes (main) | yes: `finite_presentation_limits`, generic point as a limit | |
| A6.25 (isotriviality) | EtaleCohomologyFoundations §F.0.2 | yes (main) | yes: Galois category of a connected scheme, Galois objects through Mathlib's API | |
| A6.25 (relativeHom) | AlgebraicModuliForArithmeticGeometry §§2.1, 3.4 | yes (main) | yes: Hilbert families and graphs; relative Hom | paragraph untouched |
| A6.42 | ComplexMultiplicationAndExplicitReciprocity §1.2; ShimuraVarieties §5.3; EllipticCurves §1.3 | yes (main) | yes: `O_L`-action; full CM action by an algebra `E` of dimension `2g`; `WeierstrassCurve.HasGeometricCM` | comparisons, not needs |

- Source locators checked against the text: 5 (Illusie §4.2 pp. 14–15, §4.2(iv) pp. 16–17, §4.2(v) pp. 17–18; de Jong 1995 §3.1 p. 28, Proposition 3.2.1 p. 32 with its use of Messing V 1.6 at de Jong line 1027).
- Library declarations opened at the pins: 8. Tau Ceti `finrank_le_deg` (`Algebra/CentralSimple/Subfield`), `deg_matrix` (`Algebra/CentralSimple/Degree`), `exists_subalgebra_isField_isSeparable_finrank_eq_deg` (`Algebra/CentralSimple/MaximalSubfield/Separable`), `pow_eq_one_of_finrank_of_mono` (`AlgebraicGeometry/GroupScheme/KilledByRank`); Mathlib `WeierstrassCurve.ofJ`, `ofJ_j`, `variableChange_j`, `exists_variableChange_of_j_eq` (under `[IsSepClosed F]`, as the Check uses it).
- Cross-roadmap citations resolved: 17 (table above); the citation resolver reports no cross-roadmap citation found nowhere.
- Record: README at `c50442c` against this head: 7 layers kept with their titles, 0 headings removed, 5 added; the removed lines are reflows around insertions and every base statement stands.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form. Dependency check output: `depcheck: 26 roadmaps, 114 edges, 0 problem(s)`, no UPWARD or CYCLE line. Read by hand as well: no changed needs line names FiniteFlatGroupsAndIntegralPadicHodgeTheory, so the two-way supply of the previous report is gone.
- Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`. The file is unchanged since the merge base; the one flagged binder, `[StarModule ℝ E]` on `IsRosatiPositive`, is not needed by its body.
- The downstream-use check belongs to a full review and was not repeated.

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, PELModuli; nothing shared beyond the formal abelian quotient NeronModels consumes through A4.8, owned here (its §1.8 range reads "A0.1–A0.3, A1.1–A1.2" at this head). Outside the three lists: `ω_G` and the principal quasi-polarizations of a Barsotti–Tate group are stated here (A4.CR.7.2, A4.12), the earlier roadmap, and again with their general theory in FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.44 and R07.1.43; the definitions agree (C01). The two other open pull requests changing this folder (the pin bump and the core-roadmaps marking) merge cleanly with this one.

Source independence: changed passages only; 3 passages compared with 2 sources (the new `ω_G` sentence with Illusie §4.2, pp. 14–15; the Grothendieck–Messing sentence with Illusie §4.2(v), pp. 17–18, and with de Jong 1995, Proposition 3.2.1), none shared beyond standard terms ("locally direct summand", "locally free"); the five new sections cite no source; largest share in the changed hunks Illusie, 3 of 6 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: A1.6a with A6.25 gives the isotriviality used by ShimuraCompactifications §7.33 and ArakelovGeometryAndAbelianHeights §5.0b (after Faltings–Chai, Chapter V); A6.42 supplies the CM property behind A6.37, which cites Tsimerman's André–Oort proof (2018, §2.2); A4.CR.7.2 is Messing's 1972 deformation theorem as used by de Jong 1995. Rests on the README and those sections.

## Not verifiable

- Thirteen of the fifteen seeded-sample targets lie in text this change does not touch (the Serre tensor and Weil extension paragraphs, the evaluation convention of A3.5, the variance and comparison paragraphs of A4.CR.7.2, the Rosati and real division algebra paragraphs, the ample cone, and the finite étale paragraph of A6.25); a review of the change does not re-read them.
- Messing, Lecture Notes in Math. 264, Chapter V, Theorem 1.6, and Berthelot–Breen–Messing, Lecture Notes in Math. 930, 3.3.6 and 3.3.10: paywalled Springer volumes, checked only as de Jong cites them.
- Katz, *Serre–Tate local moduli*, §§1.1–1.2 (A4.5), Tsimerman §2.2 (A6.37) and Milne 2008 §14 (A3.9): cited in rewrapped text with unchanged content; not opened this round.

## Source issues

- none

## For the human reviewers

- none
