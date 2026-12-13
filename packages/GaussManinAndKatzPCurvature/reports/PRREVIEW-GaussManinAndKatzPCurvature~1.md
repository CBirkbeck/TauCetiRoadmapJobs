# Review of GaussManinAndKatzPCurvature (pull request #5711 at b7fc82d)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons of ownership and form rather than of mathematics: §4.1(3) plans again Deligne's relative degeneration theorem, which ComplexComparisonPartII §C5.3 already owns for smooth proper morphisms; §0.4(1)–(2) state as targets two identities that the pinned Tau Ceti proves and PCurvature §§0.3 and 1.4 own; and the folder has no `Suggested.lean`, so nothing records which headline theorems are not statable. The statements themselves held up: Katz's formula with the universal minus sign, the Legendre and two-form Checks, the Čech formula for `∇_GM` and the `⌈N/p⌉` order transfer were recomputed and agree with the sources. There are four small corrections and one format note, none blocking, one question for the author, and three points for the human reviewers.

## R01 (P2) — §4.1(3) plans again the relative Hodge theorem that ComplexComparisonPartII §C5.3 owns

An implementer would prove Deligne's theorem twice, and two roadmaps would each claim it. In §4.1(3) (line 703) the README sets as its own target "the following specialization of [Del68, Théorème 5.5(i)(ii)]: for a smooth projective morphism over a `ℚ`-scheme, `(LFBS)` and `(HdR)` hold", with three bullets of reductions (descent to a subfield of `ℂ` and filtered GAGA, Artin local `ℂ`-algebras with the length inequalities (5.5.4)–(5.5.7), then approximation, completion and formal functions). Scope and ownership and the contracts repeat it ("§4.1's algebraic degeneration and reduction proof remains a target here").

ComplexComparisonPartII, on main and earlier in the merge order, states this in §C5.3 as `relativeHodgeBundles` (`TauCetiRoadmap/ComplexComparisonPartII/README.md`, line 2886): for `f : X → S` smooth and proper over an arbitrary `ℚ`-scheme, each `R^q f_*Ω^p_{X/S}` is finite locally free and commutes with every base change, the Hodge-to-de Rham spectral sequence degenerates at `E₁`, and the Hodge filtration is by local direct summands. Its route is the same one (Noetherian approximation, completion and formal functions, a subfield embedded in `ℂ`, `artinDeRhamBetti`, the length inequalities, `properPureHodge`), and it is stated for proper morphisms, which is more than the projective case planned here.

The smallest change: replace the three reduction bullets by a citation of ComplexComparisonPartII §C5.3 for `(LFBS)` and `(HdR)` over a `ℚ`-scheme, and keep as §4.1(3)'s target only the spreading-out statement over `R[1/a]`. In the *Needs* line of §4.1, §C5.3 then takes the place of ComplexKahlerGeometry §§6.3, 8.1 and ComplexComparisonPartII §§C1.9, C5.2; the sentences of *Scope and ownership* and of the contracts from DerivedDeRhamCohomology, SchemeAndStackFoundations, JacobianChallenge, ComplexKahlerGeometry and ComplexComparisonPartII that call the degeneration theorem a target of §4.1 change with it. The spreading-out statement could then be stated for smooth proper `π` if that is wanted.

## R02 (P2) — §0.4(1) and §0.4(2) are theorems of the pinned Tau Ceti and targets of PCurvature, restated without citation

§0.4 lists Jacobson's identity `(D + mul_g)^p = D^p + mul_{D^{p−1}(g)} + mul_{g^p}` and Deligne's identity `(gD)^p = g^pD^p + (gD)^{p−1}(g)D` as statements to prove, with *Needs:* Mathlib `Derivation`, `CharP` only. Both are already in the library at the pin: `Derivation.add_mulLeft_pow_char` in `TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean` is `(D + mulLeft a)^p = D.pPow p + mulLeft (a^p + D^[p−1] a)`, and `Derivation.pPow_smul` in `TauCeti/RingTheory/Derivation/PPow.lean` is `(a • D).pPow p = a^p • D.pPow p + ((a • D)^[p−1] a) • D`. They are also PCurvature's own items: §0.3 (`pPow_smul`, with a Check on the sign of Katz's display (5.3.0) that §0.4(2) repeats) and §1.4 (the rank-one operator identity). A new roadmap cites what the library has; it does not plan it again.

The smallest change: state in §0.4 only Hochschild's identity (3), which neither has, and cite the other two by declaration and by PCurvature §§0.3, 1.4 in the *Needs* lines of §0.4, §2.3 and §5.1 and in a `From Tau Ceti` contract. The rewriting of the coefficient as `−g D^{p−1}(g^{p−1})` can stay as a remark or a Check on the cited identity.

## R03 (P2) — The folder has no `Suggested.lean`, so no file says which headline theorems cannot be stated at the pins and why

The folder holds `README.md` and `metadata.toml` only, and the README embeds no Lean. A reader cannot tell whether Katz's formula (§5.2), the nilpotence bound (§4.3(4)), the Cartier isomorphism (§2.2(3)) or the Gauss–Manin connection (§3.2) were found not statable, or simply not attempted; that record is what later rounds test against.

As far as I can see none of the four is statable now: the pinned Tau Ceti has the sheaf `Ω_{X/R}` over an affine base and its cotangent sequence (`TauCeti/AlgebraicGeometry/Modules/Differentials/`), but no exterior de Rham differential on a scheme, no `π⁻¹𝒪_S`-linear hypercohomology and no relative Frobenius pushforward of the de Rham complex; Mathlib has none of these either. The smallest change is a `Suggested.lean` whose module docstring names each headline theorem and the carrier it lacks, stating nothing in their place. If Hochschild's identity (§0.4(3)) is kept as a formal statement it is statable with Mathlib's `Derivation`, but it is a supporting identity and need not be there.

## C01 — §3.4(1) defines again the Kodaira–Spencer class that PELModuli §M2.10 defines

*Scope and ownership* says that PELModuli §M2.10 "defines the same Kodaira–Spencer extension class of a smooth morphism", and §M2.10 indeed defines it for any smooth `X → S` over `U` as the class of `0 → f^*Ω¹_{S/U} → Ω¹_{X/U} → Ω¹_{X/S} → 0` (line 2223). Since the two are the same object and PELModuli is on main, §3.4(1) would take the class from §M2.10 (adding it to the *Needs* line) and keep as its own the map `KS_π`, the sign comparison and the cup-product statement.

## C02 — §2.1 and §0.3(1) read as targets where the pinned Tau Ceti already has the statement

§2.1 says "Form the Frobenius twist … Establish functoriality …, compatibility with arbitrary base change …, universal homeomorphism", and lists the étale cartesian square and the rank `p^d`. At the pin these are `Scheme.Hom.relativeFrobenius`, `isPullback_frobeniusTwistMap`, `isPullback_relativeFrobenius`, `isUniversalHomeomorphism_relativeFrobenius`, `isIso_relativeFrobenius` and `finrank_relativeFrobenius_of_smoothOfRelativeDimension` (`TauCeti/AlgebraicGeometry/Frobenius/`), as SchemeAndStackFoundations §0.29 records and the contract at the end says. Likewise the cotangent sequence of §0.3(1) is `TauCeti.AlgebraicGeometry.shortExact_cotangentMap` (`TauCeti/AlgebraicGeometry/Modules/Differentials/CotangentSequence.lean`) when `T` is affine. Saying in each section which items are the library's and which are new (the pullback of forms along `σ_{X/S}`, linearity of `d` over `𝒪_{X^{(p)}}`, the kernel of `d`, the rank of `F_{X/S,*}Ω^q`; a general base `T` and the tangent sequence) would keep an implementer from redoing them.

## C03 — The scope section does not place the Gauss–Manin connection of AbelianSchemesAndArithmeticModuli §A4.3

§A4.3 on main gives `H¹_dR(A/S)` of an abelian scheme over `S` smooth over a field its integrable Gauss–Manin connection with Griffiths transversality; this is the case `m = 1` of §3.2 and §3.4(2). *Scope and ownership* names ComplexComparisonPartII §C5.2 and PELModuli §M2.10 but not §A4.3. One sentence saying that §A4.3 keeps the abelian-scheme case and that the two connections agree on it, as is done for §C5.2, would settle it.

## C04 — SchemeAndStackFoundations §2.18 is cited for exterior-power objects it does not contain

The contract says "Use §2.18 for quasi-coherent cotangent/exterior-power objects and projection/base-change operations". §2.18, *Derived categories of quasi-coherent complexes*, has `projectionFormula`, `torIndependent_baseChange` and the derived tensor, but no cotangent or exterior-power object; `Ω^q_{X/S}` is constructed by §0.1 itself. The sentence would say that §2.18 supplies the projection formula and Tor-independent base change only.

## N01 — The Provenance section carries process text

"adaptation is agreed with its maintainers first, and adapted code keeps its Apache-2.0 notices" is an instruction about how work is done, not mathematics; the three bullets mapping existing code to §2.2, §3.1 and §3.2 are the timeless part.

## Questions for the author

- §4.4(2) defines an `F`-zip with `C^•` a filtration of `F^*_{abs,S}ℳ` and says "The location of `C` on `F^*ℳ` is part of this definition ([Wed08, Definition 1.13])". As I recall Moonen–Wedhorn and Wedhorn, `C^•` is a filtration of `ℳ` itself and `φ_i : (gr^i_C)^{(p)} ≅ gr_i^D`; over a general base a filtration of `F^*ℳ` by direct summands need not come from one on `ℳ`, so the two give different categories. Ren's Definition 3.1 does place `C^•` on `σ^*M`. Is the convention Wedhorn's or Ren's? I could not read [Wed08]: the linked copy is on the volume editor's page and no other legal copy was found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1 de Rham DGA; non-example `𝔽_2[x][t]` | `d²(f t^m)`, `t²` | `d² = f''t^{m+2} = 0` in char 2; `t² ≠ 0`, `(dx)² = 0` | holds; excluded by odd-square axiom | none |
| §0.1 Künneth | `Y = S'` | agrees with Ren26 (2.18.1), sign `(−1)^a` | holds | none |
| §0.2 Cartan identities | `L_{bD}`, `P,Q` lifting one `D_A` | `d(bι_Dω)+bι_Ddω = bL_Dω + db∧ι_Dω`; `L_P−L_Q = dι_{P−Q}+ι_{P−Q}d` | holds | none |
| §0.3 cotangent sequence; non-example `x²=t` | char ≠ 2, char 2 | `dt ↦ 2x dx`, not split at `x=0`; `dt ↦ 0` in char 2 | holds | C02 |
| §0.4(2) Deligne identity | `p=2`; `p=3`, `g=x`, `D=∂_x` | `(xD)³ = xD`; `−xD²(x²)D = xD`; plus sign gives `−xD` | minus sign correct | R02 |
| §0.4(3) Hochschild | `p=2`; unit `x` | `D(xDx) − xD²x = (Dx)² = −(Dx)²` | holds, Kat72 (3.5.2.6) | none |
| §1.1 Checks | `∇(1)=y dx`; `B=𝔽_p[x]/(x^{p+1})` | `K=dy∧dx`, bracket `−1`; `dx⊗x^p ≠ 0` in `Ω¹⊗I ≅ 𝔽_p` | both true | none |
| §1.3 `Nilp^ν` | `ν=0`; tensor | empty product `= id`, so `ℰ=0`; `a+b=ν₁+ν₂−1` forces `a≥ν₁` or `b≥ν₂` | holds, Kat70 5.5–5.7 | none |
| §2.1 non-example `𝔽_p[x]/(x^p)` | `ker d`, `F^#` | `ker d = 𝔽_p`; `F^#(x)=0`, kernel `(x)`; `F_*B` killed by `x` | true | C02 |
| §2.2 Cartier; monomial claim | weights `w_k+[k∈I]` | summand acyclic unless every weight is `0` or `p`; `C[x^{p−1}dx]=dx′`, `C[dx]=0` | holds | none |
| §2.3 rank-one formula | `ω=x^{p−1}dx`, `D=∂_x` | Jacobson side `x^{p(p−1)}−1`; Cartier side `x^{p(p−1)}−1` | equal | none |
| §2.4 conjugate filtration; nonflat Check | `i≤0`, `i=m+1`; `A=𝔽_p[ε]/ε²` | `F^0=ℋ^m`, `F^{m+1}=0`; `F^*H⁰(K)=A → H⁰(F^*K)=A` is `1↦ε^p=0` | holds | none |
| §3.1 flat base change | `i=0`; `Ω^{≥N}=0` | descending induction as Ren26 2.18(1) | holds | none |
| §3.3 Čech formula | `ω∈C^{0,b}` | `C^{1,b}` and `C^{2,b−1}` parts of `[d_Tot,∇̃]` both `0` | commutes with `d_Tot = d+(−1)^bδ` | none |
| §4.1(3) char-0 degeneration | compare with §C5.3 | same hypotheses but projective; same route | duplicate | R01 |
| §4.2 `E_2`-degeneration | Kat72 2.3.2 hypotheses | proper, Hodge sheaves locally free with base change, `E_1`-degeneration | matches | none |
| §4.3(4) nilpotence bound | `h(m)=0`; `m≤d`, `m>d` | `ℋ^m=0`; count `m+1`, resp. `2d−m+1 ≤ d+1` | holds | none |
| §4.4 Hasse–Witt, ordinarity | rank count; supersingular `E` | `rk D_{i−1}+rk C^i = rk ℳ`; `HW_1=0` gives `F^1_Hdg=F^1_conj` | holds | question |
| §5.1 congruence, `b=2` Check | `𝔽_3[x,y]`, `P=∂_x`, `Q=0` | `L_P²ι_Pℱ(τ)=2y²dy`, `ℱ(ι_Pτ)=y²dy`, sum `0`; other sign leaves `y²dy` | true | none |
| §5.2 Katz's formula, sign | Kat72 (3.4.1.5), (3.4.1.10), (3.4.3.1) | `gr∇(D) = (−1)^b I∪`; `ψ = (−1)^{b+1}ℱ(I∪) = −C^{−1}F^*θ` | universal `−1` correct | none |
| §5.2 Legendre Check | `p=5`, `λ=2` | `G` rederived from `d(y/(x−λ))`; `G_5(2)=[[1,1],[4,4]]`; Hasse coefficient `13≡3`; `ψ(u)=v`, `1=−4^5` | true | none |
| §5.3(3) spreading criterion | density of `𝒫` | open image of `S∖Z` meets `𝒫`; `θ` vanishes at all points of reduced `S` | holds | none |
| §5.4(2) order transfer | leading form of degree `r`; `ε` over `𝔽_p[ε]/ε²` | `a^p ∉ ℐ^{pr+1}`, so `r ≥ ⌈N/p⌉`; `ε^p=0`, `ε∉ℐ_s` | holds; reducedness needed | none |
| §5.4(3) `p`-curvature estimate | `n<g(p)` | `R_n ⊂ R_𝔭`; exponent `g(p)−p ≤ 0` gives `𝒪_S` | matches Ren26 2.15 | none |

Citations of other roadmaps in the sections this pull request adds:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.0 | DerivedDeRhamCohomology §5.8 | yes | yes | `baseLinearSheafDerived`, `baseLinearFilteredDerived` |
| 0.0 | EnhancedDerivedSheaves §§0.1–0.3, §E1.4 | yes | yes | carriers, replacements, tensor/Hom, push and pull |
| 0.0 | SchemeAndStackFoundations §§2.1–2.2, 2.5–2.6 | yes | yes | higher direct images, Leray and Čech, flasque, quasi-coherent cohomology |
| 0.1 | DerivedDeRhamCohomology §§2.12, 2.19–2.21 | yes | yes | Künneth of §2.20 is for polynomial algebras |
| 0.1 | SchemeAndStackFoundations §2.18 | yes | partly | projection formula and base change, no exterior powers (C04) |
| 1.1 | CrystallineCohomology §CR.1.3 | yes | yes | unit "Modules with integrable connection and their de Rham complexes" |
| 1.1 | FormalConnectionsOpers §§2.1–2.3 | yes | yes | |
| 1.2 | PCurvature §§1.1–1.3, 2.0–2.2 | yes | yes | affine statements |
| 1.3 | PCurvature §1.5 | yes | yes | |
| 2.1 | SchemeAndStackFoundations §§0.8, 0.29 | yes | yes | most of §2.1 is already §0.29's (C02) |
| 2.2 | DerivedDeRhamCohomology §3.6 | yes | yes | smooth algebra over any `𝔽_p`-algebra |
| 3.1 | SchemeAndStackFoundations §§2.2, 2.6 | yes | yes | |
| 3.1 | JacobianChallenge §C.1 | yes | yes | coherence under proper morphisms |
| 3.2 | ComplexComparisonPartII §C5.2 | yes | yes | `GaussManin` over a characteristic-zero field |
| 4.1 | SchemeAndStackFoundations §§0.8–0.9, 2.6, 4.9, 4.12 | yes | yes | |
| 4.1 | JacobianChallenge §§C.1–C.2 | yes | yes | |
| 4.1 | ComplexKahlerGeometry §§6.3, 8.1 | yes | yes | used only for the part R01 asks to cite |
| 4.1 | ComplexComparisonPartII §§C1.9, C5.2 | yes | yes | the theorem itself is §C5.3's (R01) |

- Source locators checked against the text: 58 (Kat72 31, Kat70 11, Ren26 12, Del68 5, LL25 3, Del71 2, Bar26 1, Bos01 1), and 9 Stacks tags on the Stacks site.
- Library declarations opened at the pins: 17, among them `Derivation.pPow_smul` (`TauCeti/RingTheory/Derivation/PPow.lean`), `Derivation.add_mulLeft_pow_char` and `Derivation.rankOne_pCurvature_eq` (`…/PCurvature/RankOne.lean`), `shortExact_cotangentMap`, the six Frobenius declarations of C02, and the seven filtered-complex declarations of §0.0.
- Cross-roadmap citations resolved: 18 rows above, plus PELModuli §M2.10 and AbelianSchemesAndArithmeticModuli §A4.3 from the scope section.
- Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: one failure, the missing `Suggested.lean` (R03). No elaboration was possible and the one-tactic and `#check` passes had nothing to run on.
- Downstream use: Katz's formula (§5.2, the README's headline), 12 clauses: `T` of characteristic `p` → Tau Ceti `Scheme.frobenius`; `g` smooth, `π` proper smooth → Mathlib; `(LFBS)`, `(HdR)` → Conventions 5; `ℋ^n_dR`, `F_Hdg` → §3.1; `gr_Hdg ≅ R^qπ_*Ω^j` → §4.1(2); `F_conj` → §2.4; `C^{−1}` on graded pieces → §4.2(2); `∇_GM` → §3.2; `θ^j` → §3.4(3); `ψ_p` → §1.2; `gr_conj ψ_p` → §4.3(3). Not statable in Lean at the pins (R03).
- Overlap check: read PCurvature, ComplexComparisonPartII, CrystallineCohomology on main; the `p`-th power identities are PCurvature's (R02); relative Hodge local freeness and degeneration over `ℚ` is ComplexComparisonPartII §C5.3's (R01); the characteristic-zero `GaussManin` stays §C5.2's, with §3.2 the general construction and a stated comparison; the affine connection carrier is CrystallineCohomology §CR.1.3's and is cited; the crystalline Gauss–Manin of §CR.7.3 is a different object. The open revisions of these three roadmaps were not read; ownership against those open pull requests was not checked further.
- Source independence: 16 passages compared with 4 sources (Kat72, Kat70, Ren26, LL25), none shared beyond statements the mathematics forces (the labels `(LFBS)` and `(HdR)` are Ren26's); largest share Kat72, 69 of 159 locators; contents compared with Kat72: independent (connections and Frobenius come before Gauss–Manin here, §7's rank-one results sit in Layer 2, Layer 4 merges Kat72 §§2.2–2.3 with Kat70 §7 and Wed08); KO68, Wed08 and DI87 could not be read.
- Research link: Layer 5 is Katz's theorem (Katz 1972, Theorem 3.2) with its consequences for Picard–Fuchs equations; §5.4 is the transfer Lam–Litt 2025 (Theorem 4.1.1) and Ren 2026 use for integrality and algebraicity of solutions; Layer 4 gives Wedhorn's de Rham `F`-zips. Rests on the README and on Kat72, LL25, Ren26 as read.

## Not verifiable

- [KO68] (12 locators): Project Euclid returned a bot-block page; the Katz–Oda statements were checked only through Kat70 §3 and Kat72 §1.4.
- [Wed08] (3 locators): the linked copy is on the volume editor's page, a third party's; no other legal copy was found.
- [DI87, Theorem 1.2]: paywalled.
- [Kat70Err]: the author's page could not be fetched (its address shows only initials, so it was not accepted as an author's page); the corrected sign of (5.3.0) was verified by computation instead.
- The sign in the diagram of [LL25, Theorem 4.2.1]: the extraction garbles the diagram; Ren26 footnote 1 attests it.
- [Stx]: the repository was not opened.

## Source issues

- **Error** in Kat72 at Theorem 3.2, p. 40: the source says the lower arrow is `(−1)^{b+1}` times the Frobenius pullback of the Kodaira–Spencer cup product; it should be `−1` for every `b`, since by (3.4.1.5) and (1.4.1.7.2) the graded connection already carries `(−1)^b`; affects a stated result.
- **Error** in Kat70 at (5.3.0), p. 192: the source says the correction term of `(gD)^p` is `+g·(g^{p−1})^{(p−1)}·D`; it should be `−g·(g^{p−1})^{(p−1)}·D`, as `p = 3`, `g = x`, `D = d/dx` shows (`xD` against `−xD`); affects a stated result.
- **Error** in Ren26 at Lemma 2.23, p. 21: the source says the order transfer holds for `S` smooth over any ring `R` of characteristic `p`; it should assume `R` reduced (pull the Legendre family back along `λ ↦ 2 + ελ` over `𝔽_5[ε]/(ε²)`: `θ = ε·(unit)`, `F^*θ = 0`); affects a stated result.

## For the human reviewers

- **Licence.** The Provenance section (README lines 1030–1049) maps §2.2, §3.1 and §3.2 to AI-written code of AxiomMath's Apache-2.0 *Stacks Project in Lean*; the folder contains no Lean, so nothing is adapted yet.
- **Licence.** The link for [Wed08] (README line 1233) is a copy on the page of the volume's editor, not the author's; [Kat72] and [Kat70Err] link to the author's own page.
- **Scope.** [Ren26] (arXiv:2611.31120v1, an unrefereed preprint of November 2026) is the second most cited source, 24 of 159 locators, and the source of §5.4 and of the hypothesis labels; the headline theorems rest on Katz 1970 and 1972.
