# Review of GaussManinAndKatzPCurvature (pull request #5711 at a6cab54)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason of ownership, not of mathematics: §3.4(1) defines again the Kodaira–Spencer class and map of a smooth morphism, which PELModuli §M2.10 on main already defines at the same generality. The three findings of the previous review are repaired (the relative Hodge theorem is now cited from ComplexComparisonPartII §C5.3, the Jacobson and Deligne identities are cited from Tau Ceti, and `Suggested.lean` exists and names the four headline theorems that cannot be stated). The statements were recomputed and agree with Katz 1970 and 1972, including the universal minus sign and the Legendre example. There are six small corrections and one format note, none blocking, and three points for the human reviewers.

## R01 (P2) — §3.4(1) defines again the Kodaira–Spencer class and map that PELModuli §M2.10 defines for every smooth morphism

Two roadmaps would each declare the same class, and an implementer of either cannot tell which declaration the other is to use. In §3.4(1) (line 638) the README sets as its own definition "the **Kodaira–Spencer class** `ρ_π ∈ Ext^1_{𝒪_X}(Ω^1_{X/S}, π^*Ω^1_{S/T})` … as the Yoneda extension class of `0 → π^*Ω^1_{S/T} → Ω^1_{X/T} → Ω^1_{X/S} → 0`", with the map `KS_π`, and its *Needs* line cites no other roadmap. *Scope and ownership* (line 999) says itself that PELModuli §M2.10 "defines the same Kodaira–Spencer extension class of a smooth morphism" and that "the two definitions are the same Yoneda class".

PELModuli is on main. Its §M2.10 (`TauCetiRoadmap/PELModuli/README.md`, line 2223) reads: define the Kodaira–Spencer class and map of a smooth morphism `X → S` over `U` as the extension class of `0 → f^*Ω¹_{S/U} → Ω¹_{X/U} → Ω¹_{X/S} → 0`. That is the same sequence with no abelian-scheme or moduli hypothesis, so §3.4(1) is not a wider variant of it (unlike §3.2 against the characteristic-zero `GaussManin` of ComplexComparisonPartII §C5.2, where the generality differs and the comparison is stated). The previous review listed this as a small correction; the text is unchanged.

The smallest change: in §3.4(1) take the class and the map from PELModuli §M2.10 ("the Kodaira–Spencer class `ρ_π` of PELModuli §M2.10"), add PELModuli §M2.10 to the *Needs* line of §3.4 and a `From PELModuli` entry to the supplier contracts, and reword the scope sentence to say that §M2.10 owns the class and §3.4 owns the sign comparison with the tangent sequence, the cup-product description of the connecting map and the identification with `gr ∇_GM`. Those three statements stay as they are.

## C01 — §2.1 still reads as a list of targets where the pinned Tau Ceti has the statements

§2.1 says "Form the **Frobenius twist** … Establish functoriality …, compatibility with arbitrary base change …, universal homeomorphism" and lists the étale cartesian square and the rank `p^d`. These are in the library (`Scheme.Hom.relativeFrobenius`, `isPullback_frobeniusTwistMap`, `isPullback_relativeFrobenius`, `isIso_relativeFrobenius`, `isPullback_relativeFrobenius_of_etale` in `TauCeti/AlgebraicGeometry/Frobenius/`), as SchemeAndStackFoundations §0.29 records and as the contract at the end says. §0.4 now separates "Cited from Tau Ceti (not targets here)" from its one target; the same split in §2.1 (new here: `σ_{X/S}^*Ω^q ≅ Ω^q_{X^{(p)}/S}`, linearity of `d` over `𝒪_{X^{(p)}}`, the kernel of `d`, the rank of `F_{X/S,*}Ω^q`) would keep an implementer from redoing the rest. Raised in the previous review; unchanged.

## C02 — The unit form of Hochschild's identity in §0.4(3) is in the pinned Tau Ceti, and the library gives the name "Hochschild's formula" to another identity

§0.4(3) ends "if `x ∈ B^×`, dividing by `x^p` yields `D^{p−1}(x^{−1} D(x)) − x^{−1} D^p(x) = −(x^{−1} D(x))^p`". At the pin this is `Derivation.pow_add_iterate_eq_of_unit` (`TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean`) with `a = −u⁻¹D(u)`, `b = −u⁻¹D^p(u)`, resting on `Derivation.sub_mulLeft_inv_mul_pow_expChar` (`TauCeti/RingTheory/Derivation/PPow.lean`); it is the last statement of PCurvature §1.4. Citing it beside the other two would leave the non-unit identity [Kat72, (3.5.2.6)] as the one target, which I did not find in the library.

A reader who searches the library for "Hochschild" finds `Derivation.pPow_smul`, which the library and PCurvature §0.3 call Hochschild's formula and §0.4(2) calls Deligne's identity. One clause in §0.4 saying so would prevent the confusion.

## C03 — The scope section does not place the Gauss–Manin connection of AbelianSchemesAndArithmeticModuli §A4.3

§A4.3 on main gives `H¹_dR(A/S)` of an abelian scheme, for `S` smooth over a field, "the integrable Gauss–Manin `k`-connection, for which the Hodge filtration satisfies Griffiths transversality" (line 1666). This is the case `m = 1` of §3.2 and §3.4(2). *Scope and ownership* places ComplexComparisonPartII §C5.2 and PELModuli §M2.10 but not §A4.3; one sentence, as for §C5.2, would say that the abelian-scheme case stays there and the two connections agree on it. Raised in the previous review; unchanged.

## C04 — SchemeAndStackFoundations §2.18 is cited for exterior-power objects it does not contain

The contract (line 1044) says "Use §2.18 for quasi-coherent cotangent/exterior-power objects and projection/base-change operations". §2.18, *Derived categories of quasi-coherent complexes*, has `projectionFormula` and the base-change statements but no cotangent or exterior-power object; `Ω^q_{X/S}` is built in §0.1. The sentence would name the projection formula and Tor-independent base change only. Raised in the previous review; unchanged.

## C05 — The description names Katz 1970, Theorem 5.10 as handed to this roadmap, which states Corollary 7.5 only

The description says the PCurvature change hands over "the nilpotence of Gauss–Manin `p`-curvature (Katz 1970, Theorem 5.10)", and the PCurvature text of this pull request says the same. Theorem 5.10 is the statement with coefficients: for `(ℰ, ∇)` in `Nilp^ν(X/T)`, the `E_1` terms of the Čech spectral sequence lie in `Nilp^ν(S/T)` and `ℋ^i(X/S; ℰ, ∇)` in `Nilp^{ν·τ(i)}` (Kat70 line 804). §4.3(4) states [Kat70, Corollary 7.5], the bound `h(m)` for trivial coefficients through the conjugate spectral sequence, and no section states the theorem with coefficients. Either the two texts would cite Corollary 7.5, or §4.3 would add Theorem 5.10 for the coefficients `ℋ^m_{dR}(X/S; 𝒱, ∇)` that §3.1(1) already defines.

## C06 — The description was written for the earlier head

Three sentences no longer describe the change. "`TauCetiRoadmap/GaussManinAndKatzPCurvature/` (new): `README.md`, `metadata.toml`" omits `Suggested.lean`. "`gen_goals.py --graph` resolves all 24 sections and 94 dependency edges" counts the vanishing-order section that the head drops: the head has 23 sections (0.0–0.4, 1.1–1.3, 2.1–2.4, 3.1–3.4, 4.1–4.4, 5.1–5.3). The *Boundaries* paragraph does not say that the relative Hodge degeneration theorem over `ℚ`-schemes is now taken from ComplexComparisonPartII §C5.3, a supplier section the first head did not use. The text that would be right: list the three files; give the count for 23 sections; add "the characteristic-zero degeneration theorem is cited from ComplexComparisonPartII §C5.3".

## N01 — The Provenance section still carries process text

"adaptation is agreed with its maintainers first, and adapted code keeps its Apache-2.0 notices" (line 960) says how work is to be done; the three bullets mapping existing code to §2.2, §3.1 and §3.2 are the timeless part.

## Verified sound

Earlier findings. R01 of the previous review (the relative Hodge theorem planned again): repaired, §4.1(3) now reads "`(LFBS)` and `(HdR)` hold by *ComplexComparisonPartII* §C5.3, `relativeHodgeBundles` … that theorem is cited here, not planned again", and the *Needs* line, scope and contracts follow. R02 (Jacobson and Deligne identities restated): repaired, §0.4 lists them under "Cited from Tau Ceti (not targets here)" with the two declarations, both found at the pin. R03 (no `Suggested.lean`): repaired, the file elaborates and its docstring names the Cartier isomorphism, the Gauss–Manin connection, the nilpotence bound and Katz's formula with the carrier each lacks. Of the earlier small corrections, C01 is R01 above and C02–C04 and N01 are open (C01, C03, C04, N01 above).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.0 base-linear `ℝπ_*`, filtered spectral sequences | Kat70 Prop. 3.3.1; SP 0FL6, 02KH | 3.3.1 is the filtered composite-functor statement; 02KH needs `g` flat, `f` qcqs, as §0.0(3) assumes | holds | none |
| §0.1 non-example `𝔽_2[x][t]` | `d²(f t^m)`, `t²` | `d² = f'' t^{m+2} = 0` in char 2; `t² ≠ 0` while `(dx)² = 0` | excluded by the odd-square axiom | none |
| §0.2(3) relative Lie derivative | `P, Q` lifting one `D_A` | `P − Q` is `A`-linear, so `L_P − L_Q = dι_{P−Q} + ι_{P−Q}d` | holds | none |
| §0.4(2) Deligne identity and Check | `p = 3`, `g = x`, `D = ∂_x` | `(xD)³ = xD` (eigenvalues `n³ = n`); `(xD)²(x)·D = xD`; `−xD²(x²)D = xD` | holds | none |
| §0.4(3) Hochschild | `p = 2`; `p = 3`, `x`, `∂_x` | `D(xDx) − xD²x = (Dx)² = −(Dx)²`; `D²(x²) = 2 = −1` | holds, Kat72 (3.5.2.6) | C02 |
| §1.1 Checks | `∇(1) = y dx`; `B = 𝔽_p[x]/(x^{p+1})` | `K = dy∧dx`, bracket `−1`; `Ω¹ ⊗ I ≅ 𝔽_p`, `dx ⊗ x^p ≠ 0` but `x·x^p = 0` | both true | none |
| §1.2(4) injectivity of `F^*F_*(ℰ^∇) → ℰ` | `ℰ_0 = ker ψ_p` | `ℰ_0` horizontal, `ψ = 0` on it, `ℰ_0^∇ = ℰ^∇`; Cartier gives `F^*(ℰ^∇) ≅ ℰ_0 ⊆ ℰ` | holds | none |
| §1.3 `Nilp^ν` | `ν = 0`; tensor | empty product is `id`, so `ℰ = 0`; Kat70 5.5–5.7 give `Nilp^n ⊗ Nilp^m ⊆ Nilp^{n+m−1}` | holds | none |
| §2.1 non-example `𝔽_p[x]/(x^p)` | `ker d`, `F^#` | `Ω¹ = B dx`, `ker d = 𝔽_p`; `F^#(x) = 0`, kernel `(x)` | true | C01 |
| §2.2(3) monomial claim | weights `u_k = w_k + [k ∈ I]` | one-variable factor acyclic for `0 < u_k < p`; exactly one monomial when all `u_k ∈ {0, p}` | holds; Kat70 pp. 201–202 | none |
| §2.3 rank-one formula | `ω = x^{p−1}dx`, `D = ∂_x` | Jacobson side `x^{p(p−1)} + (p−1)! = x^{p(p−1)} − 1`; Cartier side `F^*(x'^{p−1} − 1)` | equal; Kat72 (7.1.2.0) | none |
| §2.4 nonflat Check | `A = 𝔽_p[ε]/ε²`, `K = [A —ε→ A]` | `H⁰ = (ε) ≅ 𝔽_p`, `F^*H⁰ = A/(ε^p) = A`; map to `H⁰(F^*K) = A` sends `1 ↦ ε^p = 0` | true | none |
| §3.2 projection formula without flatness of `ℋ^m` | SP 0FMM | Stacks has `Ω^p ⊗^L Rf_*`; `g` smooth makes `Ω^r_{S/T}` finite locally free, so `⊗^L = ⊗` | holds | none |
| §3.3 Čech formula | `ω ∈ C^{a,b}` | `(a+1,b)`: `(−1)^b[(L_{D(i_1)} − L_{D(i_0)}) + L_{D(i_0)−D(i_1)}]ω = 0`; `(a+2,b−1)`: `ι` cocycle sum `0` | commutes with `d + (−1)^bδ` | none |
| §3.3 iterated expansion | `n = 2` | `(−1)^b[L_{D(i_0)}ι + ιL_{D(i_1)}]`, the sum over `k + ℓ = 1` | holds; Kat72 Lemma 3.4.2 | none |
| §3.4(1) Kodaira–Spencer class | compare with PELModuli §M2.10 | same sequence, same generality (any smooth `X → S` over `U`) | two owners | R01 |
| §4.1(1) degeneration Check | `K = [k —1→ k]`, stupid filtration | `E_1^{0,0} = E_1^{1,0} = k`, `d_1 = 1`; `H¹(F¹K) = k → H¹(K) = 0` | true | none |
| §4.1(2) base change without properness | finite Hodge filtration | `Lu^*` is an isomorphism on graded pieces by `(LFBS)`, hence on each `Rπ_*Ω^{≥ i}`; cohomology locally free by `(HdR)` | holds as stated | none |
| §4.1(3) spreading out | locus of local freeness | complement has constructible image missing the generic point of `Spec R`, so inside some `V(a)`; `d_r = 0` since `S` is `R`-flat | holds; Kat72 (5.0.0)–(5.0.1), projective | none |
| §4.2 `E_2`-degeneration | Kat72 2.3.2 | hypotheses there: proper, (2.3.2.1) local freeness, (2.3.2.2) degeneration; 2.3.2.16 base change | matches | none |
| §4.3(2) zero `p`-curvature on `conjE_2` without Frobenius flatness | `X^{(p)} = X' ×_{S'} S`, `S' = S ×_{T,F} T` | `F_{S/T}` finite locally free; forms from `X'` have `D`-constant coefficients, killed by `L_{D(i)}` | holds; Kat72 (3.1.1) has no extra hypothesis | none |
| §4.3(4) nilpotence bound | `h(m) = 0`; `π` proper of dimension `d` | `ℋ^m = 0 ∈ Nilp⁰`; `a ∈ [max(0, m−d), min(m, d)]`, count `≤ min(m, d) + 1` | holds | C05 |
| §4.4 Hasse–Witt | ranks; supersingular `E` | `rk F^{m−i}_conj = Σ_{b ≤ i} rk R^{m−b}π_*Ω^b = rk ℋ/F^{i+1}`; `HW_1 = 0` gives `F¹_conj = F¹_Hdg` | holds; Kat72 2.3.4.1.5, 2.3.4.1.7 | none |
| §4.4(2) ordinary `F`-zip over a field | `D_{i−1} = F^{m−i+1}_conj`, `C^i = F^*F^i_Hdg` | `F^*` faithfully flat on a field, so `F^*D_{i−1} ⊕ C^i = F^*ℳ` iff `D_{i−1} ⊕ F^i_Hdg = ℳ` | holds (perfectness not used) | none |
| §5.1 `b = 1` | `τ = dx` | `P^{p−1}(x^{p−1}Px) − x^{p−1}P^p x + (Px)^p = 0` by (3.5.2.6) | holds | none |
| §5.1 Check `b = 2` | `𝔽_3[x,y]`, `P = ∂_x`, `Q = 0` | `L_P²ι_Pℱ(τ) = ∂_x²(x²)·y²dy = 2y²dy`; `ℱ(ι_Pτ) = y²dy`; sum `0` | true | none |
| §5.2 sign | Kat72 (3.4.1.5), (3.4.2.4), (3.5.0.3) | `gr∇(D)[τ] = (−1)^b ι τ`; `ψ(D)ℱτ = (−1)^b·(−ℱ(ιτ)) = −ℱ(gr∇(D)τ)` | universal `−1`; LL25 Thm 4.2.1 prints `−gr ψ_p` | none |
| §5.2 Legendre Check | `p = 5`, `λ = 2`, series mod 5 | `G_5(2) = [[1,1],[4,4]]`; `θ` coefficient `4`; `−4⁵ = 1`; Hasse coefficient `13 ≡ 3`; `ψ(2ω) = 2ω + 3η`, `ψ(2ω+3η) = 0` | true; `(−1)^{b+1} = +1` would give `4` | none |
| §5.3(1) idempotents | `Fr ∘ P(χ)` | coefficients `c_γ^p = (deg/|G|)·tr χ^{(p)}(γ^{−1})` | `Fr ∘ P(χ) = P(χ^{(p)}) ∘ Fr`; Kat72 (3.3.1) | none |
| §5.3(2) | Kat72 3.3.2 | source assumes Frobenius of `𝒪_S` injective; `F^*θ = 0` on locally free sheaves over reduced `S` gives `θ = 0` | matches | none |
| §5.3(3) spreading criterion | `f ∈ ⋂ 𝔭A`, `A` a domain flat over `R` | image of `D(f)` open and nonempty in `Spec R`, so meets `𝒫`; contradiction | holds; integrality of `S` used | none |

Citations of other roadmaps in the sections this pull request adds:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.0 | DerivedDeRhamCohomology §5.8 | yes | yes | `baseLinearSheafDerived`, `baseLinearFilteredDerived` |
| 0.0 | EnhancedDerivedSheaves §§0.1–0.3, §E1.4 | yes | yes | carriers, replacements, tensor and Hom, push and pull |
| 0.0 | SchemeAndStackFoundations §§2.1–2.2, 2.5–2.6 | yes | yes | |
| 0.1 | DerivedDeRhamCohomology §§2.12, 2.19–2.21 | yes | yes | |
| 0.1 | SchemeAndStackFoundations §2.18 | yes | partly | no exterior-power object there (C04) |
| 0.4, 2.3, 5.1 | PCurvature §§0.3, 1.4 | yes | yes | `pPow_smul`, `add_mulLeft_pow_char` at the pin; unit case also there (C02) |
| 1.1 | CrystallineCohomology §CR.1.3 | yes | yes | |
| 1.1 | FormalConnectionsOpers §§2.1–2.3 | yes | yes | |
| 1.2 | PCurvature §§1.1–1.3, 2.0–2.2 | yes | yes | affine statements |
| 1.3 | PCurvature §1.5 | yes | yes | |
| 2.1 | SchemeAndStackFoundations §§0.8, 0.29 | yes | yes | most of §2.1 is §0.29's (C01) |
| 2.2 | DerivedDeRhamCohomology §3.6 | yes | yes | |
| 3.1 | SchemeAndStackFoundations §§2.2, 2.6 | yes | yes | |
| 3.1 | JacobianChallenge §C.1 | yes | yes | |
| 3.2 | ComplexComparisonPartII §C5.2 | yes | yes | `GaussManin` over a characteristic-zero field |
| 4.1 | SchemeAndStackFoundations §§0.8–0.9, 2.6, 4.9, 4.12 | yes | yes | |
| 4.1 | JacobianChallenge §§C.1–C.2 | yes | yes | |
| 4.1 | ComplexComparisonPartII §C5.3 | yes | yes | smooth proper over any `ℚ`-scheme: local freeness, base change, `E_1`-degeneration |

- Source locators checked against the text: 52 (Kat72 31 in the GDZ scan, Kat70 14, Del71 2, LL25 1, Bar26 1, and Stacks tags 0FMA, 0FMK, 0FL6, 02KH, 0CC9, 0FW2 on the Stacks site); Ren26 Definitions 3.1–3.2 read for comparison.
- Library declarations opened at the pins: 15, among them `Derivation.pPow_smul`, `Derivation.sub_mulLeft_inv_mul_pow_expChar` (`TauCeti/RingTheory/Derivation/PPow.lean`), `Derivation.add_mulLeft_pow_char`, `Derivation.pow_add_iterate_eq_of_unit` (`…/PCurvature/RankOne.lean`), the Frobenius declarations of C01 and the seven filtered-complex declarations of §0.0; no de Rham complex of a scheme, Cartier map or Gauss–Manin declaration exists in either library.
- Cross-roadmap citations resolved on main: the 18 rows above, with PELModuli §M2.10, AbelianSchemesAndArithmeticModuli §A4.3 and ComplexKahlerGeometry §8.1 from the prose.
- Dependency check: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no upward or cyclic edge. The only change outside the folder is the PCurvature README, which is this pull request's own.
- Elaboration: `Suggested.lean` elaborates with no message; it declares nothing, so the one-tactic and `#check` passes had nothing to run on. Headline theorems: Katz's formula (§5.2), the nilpotence bound (§4.3(4)), the Cartier isomorphism (§2.2(3)), the Gauss–Manin connection (§3.2); none statable, each named in the docstring with its missing carrier.
- Downstream use: Katz's formula (§5.2, the README's headline and what PCurvature hands over), 12 clauses: `T` of characteristic `p` → Tau Ceti `Scheme.frobenius`; `g` smooth, `π` proper smooth → Mathlib; `(LFBS)`, `(HdR)` → Conventions 5; `ℋ^n_dR`, `F_Hdg` → §3.1; `gr_Hdg ≅ R^qπ_*Ω^j` → §4.1(2); `F_conj` → §2.4; `C^{−1}` on graded pieces → §4.2(2); `∇_GM` → §3.2; `θ^j` → §3.4(3); `ψ_p` → §1.2; `gr_conj ψ_p` → §4.3(3); Kodaira–Spencer class → §3.4(1), which should be PELModuli §M2.10 (R01). Downstream use: nilpotence of Gauss–Manin `p`-curvature, 5 clauses: `Nilp^ν(S/T)` → §1.3; `∇_GM` → §3.2; `conjE_2` → §2.4; zero `p`-curvature on `E_2` → §4.3(2); coefficients `(ℰ, ∇)` of Kat70 Theorem 5.10 → no section (C05).
- Overlap check: read PCurvature, ComplexComparisonPartII, CrystallineCohomology on main, and PELModuli, AbelianSchemesAndArithmeticModuli, SchemeAndStackFoundations for the shared objects; the Kodaira–Spencer class is PELModuli §M2.10's (R01); the relative Hodge theorem is ComplexComparisonPartII §C5.3's and is cited; the characteristic-zero `GaussManin` stays §C5.2's with §3.2 the general construction and a stated comparison; affine `p`-curvature and the `p`-th power identities are PCurvature's and are cited; `F`-zips have no other owner (IgusaVarietiesAndTorsionConcentration uses them without defining them). The open revisions of these roadmaps were not read; ownership against those open pull requests was not checked further.
- Source independence: 18 passages compared with 6 sources (Kat72, Kat70, Del71, LL25, Bar26, Ren26), none shared beyond formulas and hypothesis lists; largest share Kat72, 69 of 125 in-text citations; contents compared with Kat72: independent (Layer 1 is Kat70 §5, Layer 2 joins Kat72 §2.0–2.1 with §7.1, Layer 3 is Kat72 §1 placed after it, Layer 4 merges Kat72 §§2.2–2.3 with Kat70 §7); KO68, Wed08 and DI87 could not be read.
- Research link: Layer 5 is Katz's theorem (Katz 1972, Theorem 3.2) and its use in his proof of the Grothendieck conjecture for Picard–Fuchs equations (§5); Lam–Litt 2025 (Theorem 4.2.1) and Barz 2026 restate and extend it; Layer 4 gives Wedhorn's de Rham `F`-zips. Rests on the README and on Kat72, LL25, Bar26 as read.

## Not verifiable

- [KO68] (13 citations): Project Euclid's page offers no readable text; the Katz–Oda statements were checked only through Kat70 §3 and Kat72 §§1.4, 3.4.
- [Wed08] (5 citations, among them the `F`-zip definition and "ordinary" of §4.4(2)): no legal copy found; the linked copy is on the volume editor's page. Ren26 Definition 3.1, which was read, attributes the placement of `C^•` on `F^*ℳ` to Wed08.
- [DI87, Theorem 1.2]: paywalled.
- [Kat70Err]: not read; the sign of (5.3.0) was settled by computation.
- [Stx]: the repository was not opened.
- Stacks tags 0FKF, 02K4, 0FM6, 0FM7 were not reopened in this round.

Automatic checks set aside as false positives: the 463 reports of TeX-style subscripts and superscripts outside code are all inside inline code spans that wrap over a line end; with multi-line code spans removed, none remains.

## Source issues

- **Error** in Kat72 at Theorem 3.2, p. 40 (and Theorem 3.3, p. 44): the source says the lower arrow is `(−1)^{b+1}` times the Kodaira–Spencer cup product; it should be `−1` times the graded Gauss–Manin map for every `b`, as (3.4.1.5), (3.4.2.4) and (3.5.0.3) give; affects a stated result.
- **Error** in Kat70 at (5.3.0) and (5.4.0), p. 192: the source says the correction term of `(gD)^p` is `+g·D^{p−1}(g^{p−1})·D`; it should carry a minus sign, as `p = 3`, `g = x`, `D = d/dx` shows (`xD` against `−xD`); affects a stated result.

## For the human reviewers

- **Licence.** The `F`-zip definition, the definition of "ordinary" and the de Rham `F`-zip of §4.4(2) (README lines 805–825) agree formula for formula with Ren26 Definitions 3.1–3.2 and Example 3.3; the head no longer cites Ren26 and attributes them to Wed08, which could not be read.
- **Licence.** The link for [Wed08] (README line 1156) is a copy on the page of the volume's editor, not the author's; the links for [Kat72] and [Kat70Err] are on a page whose address shows only the author's initials (Kat72 was read from the GDZ scan instead).
- **Licence.** The Provenance section (README lines 953–972) maps §2.2, §3.1 and §3.2 to AI-written code of AxiomMath's Apache-2.0 *Stacks Project in Lean*; `Suggested.lean` declares nothing, so nothing is adapted.
