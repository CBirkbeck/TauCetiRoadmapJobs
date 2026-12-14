# Review of AbelianSchemesAndArithmeticModuli (pull request #6292 at 00ef3d5)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 625 changed lines since `c5d46a6`. The five new sections (A0.4, A1.6a, A6.41–A6.43), the isotriviality criterion added to A6.25 and the widened height of A4.5 are mathematically sound; every Check was recomputed and every cited library declaration and supplier section was found at the pins and heads. One finding blocks: A4.12 and the Grothendieck–Messing target of A4.CR.7.2 now need FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.43–R07.1.44, sections that themselves need A4.5a, so the two roadmaps now supply each other. There is one small correction and four format notes (two of them on untouched text), none blocking, and nothing is left for a human to decide.

## R01 (P2) — A4.12 and A4.CR.7.2 now depend on FiniteFlatGroupsAndIntegralPadicHodgeTheory, which is built on Layer A4, so the two roadmaps supply each other

Supply between the two roadmaps no longer runs one way. To implement A4.12 or the Grothendieck–Messing target you now need FiniteFlat Layer R07.1, and its new sections R07.1.43 and R07.1.44 in turn need A4.5a. The README's own Downstream consumers list FiniteFlat as the consumer of A4.5, A4.5a, A4.6 and A4.CR.7.2 (line 4170). The merge order agrees: this roadmap comes before FiniteFlat.

How I know: the needs line of the Grothendieck–Messing paragraph (line 2131) now ends "FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44", and A4.12's needs line (line 2311) ends "FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43". At this head, FiniteFlat §R07.1.43 needs "AbelianSchemesAndArithmeticModuli §A4.5a (`TruncatedBT` and its Cartier dual)". §R07.1.44 needs A4.5a too, and so do the R07.1.5, R07.1.6, R07.1.9 and R07.1.11 it rests on (some need A4.5). No section depends on itself, but the layers form a cycle: A4 → R07.1 → A4. FiniteFlat is not among this README's supplier contracts or Layer A4's Dependencies. The dependency check does not report the cycle.

R07.1.42–R07.1.44 are new in this pull request, so either repair is cheap:

- **(a) Keep ownership here.** Drop the two FiniteFlat entries from the needs lines. Define a principally quasi-polarized Barsotti–Tate group in A4.12 itself, in one sentence: an isomorphism `λ : H → H^D` onto `BarsottiTate.dual H` with `λ^D ∘ κ = −λ`, whose levels are the level-`n` principal quasi-polarizations of A4.5a. A4.CR.7.2 can take `ω_{G₀}` and `Lie(G₀^∨)` from the Hodge filtration it already builds from the universal vector extension. The two parenthetical references would then become pointers to a consumer, for example "FiniteFlat §R07.1.43 extends this to quasi-polarisations with multipliers".
- **(b) Move the material down.** Move the Barsotti–Tate part of R07.1.43 (quasi-polarizations and their restriction to levels) and the Lie module of R07.1.44 into Layer A4 as new sections, and have FiniteFlat cite them.

## C01 — A3.9's new pointer says A6.43 handles the adjoint of any two polarizations over any base, but A6.43 covers only `D`-polarizations

A reader of A3.9 would expect a Rosati involution on `End_ℚ(A)` for every polarization over any base. A6.43's own first Check refutes this: on `⨿_{n≥1} Spec ℂ` with `λ_E × nλ_E`, `α^† = [[0,0],[1/n,0]]` has unbounded denominators. The sentence at line 1539 reads "A6.43 extends the involution, and the adjoint `Hom⁰(A, B) → Hom⁰(B, A)` of two polarizations, to localized coefficients over any base". Writing "of two `D`-polarizations (A6.27), to localized coefficients over any base" would match A6.43.

## N01 — Several new Checks use sections their needs lines do not list

- A0.4's third Check uses A1.2(3) and the Hom groups of A1.9.
- A1.6a's first Check uses the Weierstrass models of A1.6.
- A6.41's second Check uses A6.10, A6.11 and A6.34.
- A6.42's second Check uses A5.1.

Adding them, marked "(Checks only)" where the reference points forward (A0.4 → A1.2), would let an implementer see what each Check rests on.

## N02 — A6.25 now holds two lists numbered (1)–(4), so "A6.25(2)" can be read two ways

Existing citations "A6.25(1)" and "A6.25(2)" mean the statements of relativeHom: A1.8 at line 645, A6.40 at lines 3912 and 3917, and FaltingsFinitenessAndIsogenyTheoremsPartII at line 1138. They can now also be read as the isotriviality conditions of isIsotrivial_iff_genericFibre. Numbering the new conditions (i)–(iv) would remove the ambiguity.

## N03 — Untouched text: A6.40's needs line (line 3924) omits what its route and second Check use

Carried from the previous report. The text is unchanged and the change does not touch it. The route uses A1.8 for the spreading step, and the second Check forms a quotient by A3.3. Adding "A1.8, A3.3 (Check only)" to "A3.2, A3.4, A6.25" would fix it, in a separate pull request.

## N04 — Untouched text: in A6.40, "it is integral" (line 3917) can be read as referring to the cokernel

Carried from the previous report. Writing "`S` is integral" would fix it, in a separate pull request.

## Previous findings

- The previous report (of another pull request's head) had no finding. Its format notes on A6.40, the needs line and "it is integral", lie in text this change does not touch, are not repaired, and are carried above as N03 and N04. Its small correction concerned that pull request's title and does not apply here.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A0.4 FormalAbelianScheme and Checks | `Spf(k[ε]/(ε²),(ε))`; `y²+y=x³−x` over `ℤ_p`; agreement at level zero | levels `n≥1` are `Spec A` since `I²=0`; `b₄=−2, b₆=1`, `Δ=−8b₄³−27b₆²=64−27=37`; `Spec Ω→S_n` factors through `(S_n)_red⊆S_0` | holds | none |
| A1.6a IsIsotrivial, Check 2 | `y²=x³+t` over `𝔾_m`, char 0 | `Δ=−432t²`; `t=s⁶`, `x=s²X`, `y=s³Y` gives `Y²=X³+1`; `t=u⁶c` impossible as `v_t(t)=1∉6ℤ` | holds | none |
| A1.6a Checks 1, 3; disconnected base | Legendre over `k(t)`; char 3; `E₁⊔E₂` | `j=256(t²−t+1)³/(t²(t−1)²)`, char 3: `(t+1)⁶/(t²(t−1)²)`, nonconstant; `j(E₁)=j(B)=j(E₂)` contradiction | holds | none |
| A1.6a Check 1 converse | Mathlib `exists_variableChange_of_j_eq` at the pin | requires `[IsSepClosed F]`, as the Check uses a separable closure; `ofJ_j`, `variableChange_j` exist | holds | none |
| A4.5 locally constant height | `⨿_{n≥1} Spec k`, `Eⁿ` on component `n`; 37a1 mod `p^{n+1}` | rank `A[p^r]=p^{2nr}`, height `2n` unbounded; `E_n[p]` rank `p²`; `Lie([p])=p` nilpotent, so `[p]` not étale | holds | none |
| A6.25 isIsotrivial_iff_genericFibre (sample) | char 2 and 3; Legendre over `k[λ,1/λ(λ−1)]`; Frobenius as `S″` | `n=3`, or 4 in char 3, invertible; `Δ=16λ²(λ−1)²`, `j∉k` so (3) fails; `κ(η″)=K^{1/p}↪K̄` gives (4)⇒(3) | holds | N02 |
| A6.41 isIsogenyFactor_iff, Check 2 | `y²=x³−x` and `2y²=x³−x` over `𝔽₅` | counts `1+1+2+2+1+1=8` and `3+1=4`; sum `12=2q+2`; `√2∈𝔽₂₅`, `y=y″/√2` identifies them | holds | N01 |
| A6.42 HasCM, Checks | `g=0`; `E₁×E₂`; `E⁸`; `ℚ(i)(√(1+i))` | `End⁰(0)=0`, dim `0=2g`; `ℚ(i)×ℚ(√−2)` dim 4, no quartic field; `1+16=17>16`; `2=−i(1+i)²`, `−i` not a square | holds | N01 |
| A6.42 (2) converse | simple `B`, `D` central over `Z`, `[D:Z]=d²` | `dim C=Σ[L_j:Z]e≤Σn_jde=nde`, so `2dim B≤de`; A6.12 gives `de∣2dim B`; equality | holds | none |
| A6.43 adjoint, Check 1 | `⨿ Spec ℂ`, `λ_E×nλ_E`, `α=[[0,1],[0,0]]` | `α^†=Λ⁻¹αᵀΛ=[[0,0],[1/n,0]]`, `Λ=diag(1,n)`; denominators unbounded, not in `ℚ⊗∏M₂(ℤ)` | holds | C01 |
| A6.43 `D`-polarization criterion, Check 3 | `ker λ⊆A[n]`; inverse `ν/n`; `E→Eⁿ` | `μλ=[n]`, `λμ=[n]` (λ epi); `νλ=[n]` in torsion-free End; `⟨x,y⟩=Σx_iy_i` | holds | none |
| A3.9 added pointer | A6.43's first Check | "of two polarizations … over any base" against no Rosati involution on `End_ℚ` there | unclear | C01 |
| A4.12, A4.CR.7.2 new needs | merge order; FiniteFlat needs at head | this roadmap before FiniteFlat; R07.1.43, R07.1.44 need A4.5a; layer cycle A4 → R07.1 → A4 | two-way supply | R01 |
| Crystal paragraph of A4.CR.7.2 (sample) | de Jong 1995 Def. 2.3.2, 2.3.3 | both on printed p. 21; crystal of finite locally free modules, BBM 3.3.6/3.3.10 construction | locators hold | none |
| Grothendieck–Messing paragraph (sample) | de Jong §3.1, Prop. 3.2.1; Illusie §4.2(iv)–(v) | §3.1 starts p. 28, 3.2.1 on p. 32; Illusie pp. 16–18: `p` locally nilpotent, nilpotent PD, lifts ↔ filtration lifts | locators hold | R01 (new need only) |
| A6.37 needs A6.42 | simple CM factor over `ℂ` | `End⁰(B)` a CM field of degree `2dim B` by A6.42's last paragraph, as A6.37 states | holds | none |
| Headline theorems | `Suggested.lean` | unchanged: 0 declarations added, removed or restated; summary headlines unchanged | n/a | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A0.4 | SchemeAndStackFoundations §4.7 | yes | yes: adic thickening systems with thickening transitions, `ofScheme`, level-preserving Hom, `Spf` | |
| A0.4 | SchemeAndStackFoundations §4.8 | yes | yes: `Scheme.formalCompletion X I` for `I : X.IdealSheafData` | |
| A1.6a | ShimuraCompactifications §7.33; ArakelovGeometryAndAbelianHeights §5.0b | yes | yes: smooth proper curve over algebraically closed field, "constant after a finite étale cover", citing A1.6a | comparison, not a need |
| A1.6a | EllipticSurfacesAndUniruledness Convention 10 | yes | yes: isotrivial means functional `j` constant | comparison, not a need |
| A3.9 | JacobianChallenge Layer E | yes (main) | yes: `A^∨` with normalized Poincaré bundle (E.3); `f^∨`, identity and composition laws, Poincaré naturality (E.4); polarizations `φ_L` (E.5) | rewrapped paragraph; citation unchanged |
| A4.CR.7.2 (Dieudonné crystal) | CrystallineCohomology Layer CR.1 (*Small and big crystalline sites*) | yes (main) | yes: base-compatible fppf site, big version with arbitrary `U → X`, small Zariski version with `U` open; `G_crys(U,T) = G(U)` | matches the changed evaluation sentence |
| A4.CR.7.2 (Dieudonné crystal) | CrystallineCohomology Layer CR.1 (*Quasi-coherent and finite locally free crystals*) | yes (main) | yes: crystals in finite locally free modules, evaluations `E_T`, comparison maps, duals | |
| A4.CR.7.2 (crystal; variance and twists) | CrystallineCohomology §CR.7.1 (*Finite projective crystalline coefficients*; *Filtered Frobenius coefficients on semistable models*) | yes (main) | yes: evaluation `F_T` with pullback isomorphisms `g*F_T ≅ F_T′`; `C(r)` scales `φ` by `p^{−r}`, as the variance paragraph uses | |
| A4.CR.7.2 (Grothendieck–Messing) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 | yes (this head) | yes: `Lie(G)`, `ω_G=Lie(G)^∨` over a `p`-nilpotent base | upward, two-way: R01 |
| A4.12 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes (this head) | yes: principal quasi-polarisations of BT and of level `n`, restriction to levels, multiplier 1 | upward, two-way: R01 |
| A6.25 (isotriviality) | SchemeAndStackFoundations §0.9 | yes | yes: `finite_presentation_limits`; generic point as limit of principal opens (`spreading_out_models` route) | |
| A6.25 (isotriviality) | EtaleCohomologyFoundations §F.0.2 | yes | yes: Galois category for connected `X`; Galois objects via Mathlib (`exists_galois_representative`) | |
| A6.25 (relativeHom) | AlgebraicModuliForArithmeticGeometry §2.1 | yes (main) | yes: `homAndIsomSchemes`, Hom open in the Hilbert scheme of graphs, a disjoint union over Hilbert polynomials, for projective flat source over locally Noetherian `S` | used by (3) on affine opens; paragraph untouched |
| A6.25 (relativeHom) | AlgebraicModuliForArithmeticGeometry §3.4 | yes (main) | yes: `ModuliDescent.relativeHom`, the functor `Mor_B(Z,X)` for a scheme-representable source, with restriction and the adjunction with `V ↦ V ×_B Z` | paragraph untouched |
| A6.42 | ComplexMultiplicationAndExplicitReciprocity §1.2; ShimuraVarieties §5.3 | yes | yes: `O_L`-action with `[L:ℚ]=2g`; full CM action by a CM algebra of dimension `2g` | comparison, not a need |
| A6.42 | EllipticCurves §1.3 | yes | yes: `WeierstrassCurve.HasGeometricCM`, geometric End larger than `ℤ` | comparison, not a need |

- Source locators checked against the text: 7. These are de Jong 1995 Def. 2.3.2, 2.3.3, §3.1 and Prop. 3.2.1; Illusie §4.2(iv) and (v); and Milne 2008 §14, p. 61.
- Library declarations opened at the pins: 15.
  - Tau Ceti: `TauCeti.Algebra.finrank_le_deg`, `TauCeti.Algebra.deg_matrix`, `TauCeti.Algebra.exists_subalgebra_isField_isSeparable_finrank_eq_deg`, `TauCeti.GroupScheme.pow_eq_one_of_finrank_of_mono` (constant rank `n` ⇒ killed by `n`), `TauCeti.AlgebraicGeometry.AbelianVariety` (dimension 0 allowed), `AbelianVariety.IsIsogeny` and `prod`.
  - Mathlib: `WeierstrassCurve.variableChange_j`, `ofJ`, `ofJ_j`, `exists_variableChange_of_j_eq`, `AlgebraicGeometry.Etale`, `IsFinite`, `Surjective` and `PreGaloisCategory.exists_galois_representative`.
- Cross-roadmap citations resolved: 19 (table above).
- Record: README at `c5d46a6` against this head: 7 layers kept with their titles, 0 headings removed, 5 added. A word diff shows that the removed words lie only at rewrap and insertion points (A3.9, A4.5, A6.37, the build guide, the scope paragraph and one contract bullet), and every base statement stands.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form. Dependency check output: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`, with no UPWARD or CYCLE line. It does not report the two-way supply of R01.
- Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`. The file is unchanged since the merge base, and the elaborated types of its 28 declarations were compared with the README. One section instance, `[StarModule ℝ E]`, is absent from `IsRosatiPositive`, whose body does not need it.
- Ownership: the five new objects were searched by object on main and at the open heads. GroupSchemesOverABase's `IsIsotrivial` is for tori. NeronModelsAndSemistableAbelianVarieties uses a formal abelian quotient as a compatible system without a second carrier. PELModuli states a Rosati condition, not an adjoint operator. No other owner was found.

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, PELModuli. The only shared object is the formal abelian quotient that NeronModels consumes through A4.8, which this roadmap owns; NeronModels §1.8's range now reads "A0.1–A0.3, A1.1–A1.2" at this head. The two other open pull requests that change this folder (the pin bump and the core-roadmaps marking) merge cleanly with this one.

Source independence: changed passages only. I compared 7 passages with 3 sources and found no shared wording beyond standard terms ("locally direct summand", "Hodge filtration"):

- the crystal evaluation sentence with de Jong 1995, 2.3.2–2.3.3;
- the Grothendieck–Messing sentence with Illusie §4.2(v) and with de Jong 2.5.5;
- A3.9 and the definition of the adjoint in A6.43 with Milne 2008 §14;
- the HasCM definition with Milne 2008, II §2;
- the multiplicity sentence of A6.41 with Milne 2008 §10.

The five new sections cite no source. The largest share of locators in the changed hunks is Milne 2008, 2 of 5. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: A1.6a with A6.25 gives the isotriviality of Faltings–Chai, Chapter V, Propositions 2.1–2.2, as used by ShimuraCompactifications §7.33 and ArakelovGeometryAndAbelianHeights §5.0b. A6.42 supplies the CM property behind A6.37's decomposition, which cites Tsimerman's André–Oort proof (2018, §2.2). This rests on the README (A6.37, Downstream consumers) and those consumers' sections.

## Not verifiable

- The other twelve seeded-sample targets (A1.3a, A1.8, A3.5, the variance paragraph of A4.CR.7.2, A6.15, the first paragraph of A6.25) lie in text this change does not touch. An incremental review does not re-read them.
- Messing, LNM 264, Chapter V, Theorem 1.6 and Berthelot–Breen–Messing, LNM 930, 3.3.6 and 3.3.10 are cited unchanged in the changed A4.CR.7.2 paragraphs. They are paywalled Springer volumes, so they were checked only as de Jong cites them.
- Katz, *Serre–Tate local moduli*, §§1.1–1.2 (A4.5), and Tsimerman, §2.2, p. 382 (A6.37), are rewrapped without change of content and were not opened.

## Source issues

- none

## For the human reviewers

- none
