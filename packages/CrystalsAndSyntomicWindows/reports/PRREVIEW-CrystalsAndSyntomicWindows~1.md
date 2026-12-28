# Review of CrystalsAndSyntomicWindows (pull request #9840 at fb184d9)
**Verdict:** needs changes

**Summary.** Possibly out of scope: headline 3.7, the sequence over an arbitrary base, is in neither the OpenAI formal development nor any refereed source I found. The mathematics holds up under the computations I ran; the one finding is that 2.3(g) and the supplier contracts cite a tangent-module section at the end of SchemeAndStackFoundations Layer 3, which the AbelianDualityAndLifting pull request has since removed, though replacements exist on main. There are five small corrections and one format note, none blocking. The humans decide the scope of 3.7, and should note that this roadmap cannot merge before AbelianDualityAndLiftingPartII, which is not yet a pull request.

## R01 (P2) — 2.3(g) and the supplier contracts cite a tangent-module section of SchemeAndStackFoundations Layer 3 that no longer exists

Anyone implementing 2.3(g) who follows this citation finds nothing, and once both pull requests merge the README points at a missing section. The README cites "the section on tangent modules of a group scheme over a base at the end of SchemeAndStackFoundations Layer 3". It does so in the Conventions (lines 99–100), in the route of 2.3(g) (lines 951–953) and its *Needs:* line (lines 965–966), in the Layer 2 Dependencies (line 1029), in Scope and ownership (lines 1403–1404), and in the supplier contracts (lines 1519–1520 and 1571–1573). The AbelianDualityAndLifting pull request (#9810) added that section as SchemeAndStackFoundations §3.15. Its current head (commit f3fbafb, later than this head) removes it, with the reason that JetSchemesAndArcSpaces §5.2 and FunctorOfPoints §5.1 already own it. SchemeAndStackFoundations Layer 3 now ends at §3.8, both at that head and on main.

What 2.3(g) uses is on main. FunctorOfPoints §5.1 (its comparison with the sheaf of differentials) identifies the tangent space at a point with the dual of the pulled-back differentials. JetSchemesAndArcSpaces §5.2 identifies the kernel of `J_1 G → G` with the vector group of `ω_G`. NeronModelsAndSemistableAbelianVarieties §1.13 gives local freeness and base change of `Lie(G)`. Smallest change: in the places listed, cite FunctorOfPoints §5.1 and JetSchemesAndArcSpaces §5.2 instead of the Layer 3 section. Alternatively, cite AbelianDualityAndLifting §1.1(g) alone once that roadmap points at them; at its current head it still names the removed §3.15.

## C01 — The description says every roadmap named in the README that is not on main is a consumer, which is false for AbelianDualityAndLiftingPartII

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." AbelianDualityAndLiftingPartII is cited throughout as a supplier: its §§1.1(a)–(c), 1.2(a)–(c), 2.3(a) and 3.5(d), and the sections it adds at the end of AdicSpacesPartIV Layer F1 and of PadicDifferentialEquationsAndRigidCohomology Layer RD.3. It is neither on main nor an open pull request, and the merge-order paragraph does not name it. Text that would be right: "The roadmap also rests on AbelianDualityAndLiftingPartII, which is earlier in the merge order and not yet a pull request, and on the sections it adds to AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3; it merges after that roadmap."

## C02 — Three *Needs:* lines cite a whole layer of another roadmap where one section is used and its id is known

The *Needs:* lines of 1.2(i) (line 677) and 1.2(j) (line 703) cite "SchemeAndStackFoundations Layer 4 (its section on Jouanolou's device)". This pull request numbers that section §4.27, and the Layer 1 Dependencies (line 821) already cite it that way. The *Needs:* line of 2.3(g) (lines 967–968) cites "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle…)", which is §1.13 at the head that adds it. Work is scheduled from *Needs:* lines, so these clauses wait for the whole cited layer; SchemeAndStackFoundations Layer 4 includes de Jong's alterations. Writing "SchemeAndStackFoundations §4.27" and "NeronModelsAndSemistableAbelianVarieties §1.13" fixes it.

## C03 — The *Needs:* lines name AbelianDualityAndLiftingPartII without section ids

The convention at lines 94–97 sends the reader of each *Needs:* line to the layer's Dependencies paragraph for that roadmap's ids. An example is 1.1(c), lines 214–216: "the section of AbelianDualityAndLiftingPartII that the Dependencies of this layer list for this clause". A *Needs:* line is read as the section's prerequisites. In this form the section-level supply from that roadmap is invisible to the tools that read those lines, and the automatic section check passes without having resolved any of these citations. Would write the signed ids on each *Needs:* line, as the Dependencies paragraphs already do (for 1.1(c), "AbelianDualityAndLiftingPartII §§1.1(a) and 1.1(b)"). The check will then hold the pull request until that roadmap is opened, which is the order the merge order intends.

## C04 — One page locator into OAI26TCD is off by one

At line 1215, "(Section 13.2.2, in the proof of Lemma 13.7, p. 67)" locates the use of Lang's theorem on a connected unipotent group. In the December 19 edition that sentence is on p. 66. Page 67 carries Lang's theorem [45, Theorem 1] on the trace, which the same sentence attributes to Definition 13.3, p. 63. Write "p. 66".

## C05 — Another open pull request adds a different §4.27 to SchemeAndStackFoundations

The SchemeAndStackFoundations revision #7915 adds its own §4.27 (connectedness of zero schemes of regular sections of ample line bundles) at the end of Layer 4, beside this pull request's §4.27 (Jouanolou's device). The second to merge renumbers its addition and its citations.

## N01 — The addition to SchemeAndStackFoundations adds no lines to that roadmap's lists

§4.27 rests on §§0.1, 0.2, 2.3 and 2.6, but the Layer 4 Dependencies paragraph does not record this. SchemeAndStackFoundations' downstream consumers also have no entry for CrystalsAndSyntomicWindows (or for CrystalsAndSyntomicWindowsPartIII, which cites §4.27 too). Would add both.

## Questions for the author

- Is there a published source for the sequence of 3.7 over an arbitrary base: a closed immersion `ṽ` of `A^(p)` onto the kernel of a smooth surjection `E(A) → V(F_S^* ω_{A^∨})`? The formal library has only the coordinate form (3.4). MilneADT III Theorem 5.1 is the height-one sequence that 3.7's last Check recovers on the vector part. I found nothing that states 3.7 itself. Its route is complete from the cited suppliers, so this bears on its locator and on scope, not on its truth.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| 1.1(a) `φ = a⁻¹` | `p = 2`, `𝔽_8 = 𝔽_2[α]/(α³+α+1)` | `a(α) = α²`; `φ(α) = α⁴ = α²+α`; `a(α²+α) = α⁴+α² = α` | holds; reading `φ = a` gives `α²` |
| 1.1(c) `δσ = pσδ` | `T⁻¹`, `p = 2`; wrong derivation `d/dT` | `δ(T⁻²) = −2T⁻² = 2σ(−T⁻¹)`; `d/dT`: `pT^(p−1)` against `p` | holds; `d/dT` excluded |
| 1.1(d), (j) coefficients and support | `1/(1−pT)` | `c_i = p^i` (`i ≥ 0`); mod `p²`: `1+pT`; support 1; at `n = 2`, coefficient of `T` is `p ≠ 0`, so not support 0 | holds |
| 1.1(e) `ev_u` | `R = 𝔽_p`, `u = 1`, `p = 2` | `ev_1(1/(1−2T)) = 1/(1−2) = −1` in `ℤ_2` | holds |
| 1.1(f)(vi) `m ≥ 1` | `p = 2`, `m = 0`; `p` odd, `m = 0` | `1+1 = 2` is not a unit at `p = 2`, `a_W(x)` is; at odd `p`, 2 is a unit (route for every unit `λ`) | hypothesis needed only at `p = 2`, as stated |
| 1.1(h) sign `ε_∞ = −1` | `ι_∞(δT)` against `δ_∞(ι_∞T)` | `ι_∞(T) = T⁻¹`; `δ_∞(T⁻¹) = (−1)(−1)T⁻¹ = T⁻¹`; with `ε_∞ = 1`, `−T⁻¹` | holds |
| 1.1(k)(iii) window rule | `p = 2`, `n = 1`, `b = T`, `j = 2`, `x = (1, 0)` | LHS = projection of `(T, 0)` = `(0,0,1)`; RHS: only `k = 0` survives, giving `c_i(T) = (0,0,1)`; bound `\|i−pk\| > (p−1)j ≥ c·n` | holds; matches Window.lean `proj_mul_σ` |
| 1.1(k)(ii) `j > 0` | `j = 0`, `n = 1`, `g = 1` | both `ι_v(1)` lie in the tail of order 0, and `g ≠ 0` | hypothesis needed |
| 1.1(l) regularity | `ℤ/9`, `p = 3` | `D(3,0) = (9,0) = 0` | injectivity needs regular `p` |
| 1.2(c) interpolation | `A = 𝔽_p` | `S = 𝔽_p[X]` (p-adic completion trivial), `ker δ = (X²)`, `ψ` evaluation at `a` | holds; divisibility route traced through (b) |
| 1.2(e) jets | `m = 0, 1`; `A = ℤ[x]/(2x)` | `0`, `R`; `A/(x)² = ℤ ⊕ (ℤ/2)x`, not projective | formal smoothness needed |
| 1.2(g) domain hypothesis | `A = R×R`, `ε(x) = 0`, `R = ℤ_p` | `(x)^m = (x)`, `A† = A`, `x ≠ 0` dies in every `A/(x)^m` | hypothesis needed |
| 1.2(j) henselian pairs | `𝔾_m` over `ℤ`; pairs `(ℤ_5,(5))`, `(ℤ,(5))` | units lift to `ℤ_5`; `2 ∈ 𝔽_5^×` has no lift from `ℤ^× = {±1}` (they reduce to 1 and 4) | holds; Jouanolou route traced |
| 1.5 box algebra (headline) | `p = 1`; `R = ℤ/4`, `a = 0`; `I = ∅`; `R = 0`; `a = [[0,1],[1,0]]` | `p = 1`: `ℤ[x]` not rank 1; maps `{0, 2}`; rank `1 = p⁰`; zero module; rank 4, four maps to `𝔽_4` | holds; S-polynomial identity `x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j` checked |
| 1.6 derivations | `A = ℤ[T,T⁻¹]`, `C = ℤ`, `d = T d/dT`; `p = 0` | `Σ p^m T^m ↦ Σ m p^m T^m = pT/(1−pT)²`; at `p = 0` the weak completion is `A` | holds; existence matches Weak.lean `weakD` |
| 2.3(b) Fr, V | `𝔾_a`, `𝔾_m` over `𝔽_p` | `V = 0` and `V∘Fr = 0 = p`; `V = id`, `V∘Fr = x^p` | holds |
| 2.3(g) tangent modules (R01) | cited SchemeAndStackFoundations Layer 3 section | absent at #9810 head f3fbafb (§3.15 removed) and on main; FunctorOfPoints §5.1 and JetSchemesAndArcSpaces §5.2 present | citation broken |
| 2.3(h) totality | `n = 1`, `M = 0`, `R = 𝔽_p`; `R = S = 𝔽̄_p[w]/(w^p)` | over fields only `w = 0`, so `v = 1` survives; local `S`: `w·v = 0 ⇒ v = 0`; `v = w^(p−1)` needs `S[u]/(u^p)` | local rings needed, as stated |
| 3.4 headline | `R = 𝔽_p`; `n = 0`; formal library's `AS` | `\|im pc\| = pⁿ\|A(s)\|/\|A(s)\| = pⁿ`, onto though not strictly henselian; all maps zero; fields match (1)–(4) | holds |
| 3.4(a) dimension count | `A = 0`, `B = 𝔾_a`, `C = 𝔾_a²`, `g = (id, 0)` | fibre conditions hold; `2 + 0 ≠ 1`; `g` a closed immersion, not smooth | hypothesis needed |
| 3.4(d) exponent bound | `R = K[w]/(w^p)` (`α_p`) | `1, …, w^(p−1)` independent, `w^p = 0 = 0·w`, `K(0) ≅ R` | holds |
| 3.7 headline | `g = 0`; `y² = x³+x` over `𝔽_5` | `0→S→S→S→0`; `#C(𝔽_5) = 4`, trace 2 (ordinary), `ker V(𝔽_5) = C(𝔽_5)[5] = 0`; `t⁵ = mt` has only root 0 iff `m ≠ 1` | consistent with route and Checks |
| 3.7 against MilneADT III 5.1 | `N = ker F_{A^∨}` | `N^D = ker V_A` (AbelianDualityAndLifting §3.5(d)), `ω_N = ω_{A^∨}`, Milne's `φ = φ₀ − φ₁`, so the sign is opposite | "up to sign" correct |
| SchemeAndStackFoundations §4.27 (addition) | `Spec A`, `m = 0`; `ℙ^m`; `ℙ¹` with one section | `X̃ = X`; `Σλ_j x_j = 1`; `π = 𝔸¹ ↪ ℙ¹` not onto; `Σ f_j = 1` meets `isAffine_of_isAffineOpen_basicOpen` (`span s = ⊤`) | holds |
| 3.4(h)(3) and 3.7 surjectivity | strictly henselian `R` | `denseRange_rationalSections` needs `IsSepClosed` and `Smooth`; `comp_surjective_of_smooth` needs `HenselianLocalRing` and `Algebra.Smooth` | hypotheses met |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a) | NeronModelsAndHeights §1.1 (a) | yes, #9780 head | yes | Laurent rings, end maps |
| 1.1(b) | NeronModelsAndHeights §1.1 (a) | yes | yes | injectivity, square with coefficient maps |
| 1.1(c), (e), 1.2(a)–(d), (g), (i), 1.6 | AdicSpacesPartIV Layer F1 (section on weak completeness relative to a subring) | only in AbelianDualityAndLiftingPartII's board design (Addition 5) | yes | added by a roadmap not yet in a pull request |
| 1.1(c), (e), (j), 1.2(a)–(d), (g), (h), 1.6 | AbelianDualityAndLiftingPartII §1.1 (a) | board design | yes | via Dependencies only (C03) |
| 1.1(f)–(i), (l) | AbelianDualityAndLiftingPartII §1.1 (b) | board design | yes | reductions |
| 1.2(i) | AbelianDualityAndLiftingPartII §§1.2 (c), 2.3 (a), 3.5 (d) | board design | yes | 3.5(d) second statement |
| 1.2(i), (j) | SchemeAndStackFoundations §4.27 | yes, this pull request | yes | cited by layer on *Needs:* (C02) |
| 1.2(j) | SchemeAndStackFoundations §0.14 | yes, main | yes | *henselian_smooth_lifting* |
| 2.3(a) | AbelianDualityAndLifting §1.1 (g) | yes, #9810 | yes | it still names the removed §3.15 |
| 2.3(a)–(c) | AbelianDualityAndLiftingPartII §1.1 (c) | board design | yes | |
| 2.3(b), (c), (i) | AbelianDualityAndLifting §3.5 (a) | yes | yes | uniqueness clause gives naturality |
| 2.3(d), (e), (g), (i) | AbelianDualityAndLiftingPartII §1.2 (b), (c) | board design | yes | Comparison of §1.2 present |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, #8589 | yes | Lie algebras |
| 2.3(g) | SchemeAndStackFoundations Layer 3 (tangent modules section) | no | — | R01 |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle section) | yes, §1.13 at #9780 | yes | C02 |
| 3.4(a), headline | AbelianDualityAndLifting §1.1 (a) | yes | yes | (a3) projective abelian schemes |
| 3.4(b) | AbelianDualityAndLifting §2.3 | yes | yes | |
| 3.4(g), headline, 3.7 | AbelianDualityAndLifting §3.5 (c) | yes | yes | (c′) covers bases |
| 3.4(h) | SchemeAndStackFoundations §2.9 | yes | yes | `Ga S` |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A4.2 | yes, main | yes | A4.2 over any base, no projectivity |
| SchemeAndStackFoundations §4.27 | SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 | yes | yes | torsor class, affine vanishing |

- Source locators checked against the text: 11 OAI26lib files (CrystallineCohomology/ASSpec, Box, VectorPC, Vtil; LaurentSeries/Defs, Weak, Bound, Window; WeakCompletion/Interpolation, LiftPoint; InfinitesimalLifting/UniversalLift), covering 1.1(a), (j), (k), 1.2(a)–(c), (i), 1.5, 1.6, 2.3(d), (h), (i) and 3.4. Also checked: MilneADT III Theorem 5.1 and Lemma 5.3 (printed p. 267); Asok09 Proposition 4.3 and Remark 4.4; OAI26TCD §1.2 (p. 2), Definition 13.3 (p. 63), the proof of Lemma 13.7 (pp. 65–67) and §13.3.1 (p. 69). One page is off (C04).
- Library declarations opened at the pins: 33 elaborated by `#check` (16 Mathlib, 17 Tau Ceti). Another 12 Tau Ceti declarations, whose modules have no object file, were read in source. All exist with the hypotheses the README states.
- Cross-roadmap citations resolved: 21 rows above. One is missing (R01). AbelianDualityAndLiftingPartII was read in its accepted design.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`. Section check rerun: `0 finding(s) against ece7efb6978e`; it read no AbelianDualityAndLiftingPartII citation.
- Elaboration: `lake env lean` on Suggested.lean exits 0; the only warning is `declaration uses sorry` at line 58. The `#check` types of the three declarations agree with README 1.5, and no binder is lost. The one-tactic probe (`simp`, `rfl`, `infer_instance`) leaves the goal. A downstream instance (arbitrary `R`, `I = Fin 2`, `p = 3`) elaborates.
- Filed text: 4 sections compared (§§1–4 of board issue 45401), with its paragraph on why it matters; departures: none. Statuses are carried, and two are raised to T1 with written routes (1.5, the vector formula of 2.3(h)). The Jouanolou citation follows the device into SchemeAndStackFoundations §4.27.
- Beyond the filed text: 1.2(j), 1.6 (the planned gap, stated here with its home named), 3.7, the addition SchemeAndStackFoundations §4.27, the comparisons (Amice ring, Lang map, `α_p`) and the extra Checks. All were reviewed above.
- Copyright and reuse: Suggested.lean's `boxIdeal`, `BoxAlgebra` and `exists_basis_boxMonomials` share no names, binders or statement form with Box.lean (`ideal`, `AlgebraK`, `basis`). The proof idea of §4.27 follows Asok's, in other words.

Downstream use: the 3.4 headline, 11 clauses: abelian scheme over `Spec k` → AbelianDualityAndLifting §1.1 (a3); universal vector extension with coordinates → AbelianDualityAndLiftingPartII §1.2 (b), (c); `p = 0` in `R`, `t = Frob∘s` → 2.3 conventions; `ṽ` → 2.3(i); `pc` → 2.3(h); injectivity and exactness → 3.4(a), (b), (g), (h); degree of `V` → AbelianDualityAndLifting §3.5 (c); strictly henselian → Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`; rational points → `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`; lifting → `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`; totality → 2.3(h) with 1.5. Not statable at the pins, as the docstring says (no universal vector extension and no Verschiebung over a base in either library).

Downstream use: 3.7, 9 clauses: abelian scheme → Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` with AbelianSchemesAndArithmeticModuli §A1.2(2); `E(A)` and base change → §A4.2; `V(F_S^*ω_{A^∨})` locally → Tau Ceti `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`; relative Frobenius → `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; Verschiebung → AbelianDualityAndLifting §3.5 (a); degree → §3.5 (c); rigidity → §A0.3(1); fibre criterion and kernel algebra → 3.4(a), (b); primitive elements → 3.4(d). Not statable (no `E(A)` at the pins).

Downstream use: 1.5, 5 clauses: `R` commutative ring, `I` finite, `p > 1`, `a` → Lean binders; `K(a)` → `BoxAlgebra`; basis → `exists_basis_boxMonomials`; route → Tau Ceti `MonomialOrder.IsGroebnerBasis.basisQuotient` and `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`. Independence of the `x_i`, used by 2.3(h), is the basis at `e = Pi.single i 1`.

Overlap check: read CrystalsAndSyntomicWindowsPartII, PartIII, PartIV, PartV and PartVI (open), and GroebnerGeometry and ComprehensiveGroebnerSystemsAndCovers (main); nothing shared. The later parts own their own objects and cite this roadmap. The Gröbner roadmaps own general Gröbner theory over fields and Noetherian rings, not the box algebra. Jouanolou's device is stated nowhere else.

Source independence: 14 passages compared with 4 sources, none shared beyond forced formulas and standard names. The largest share is OAI26lib, about 40 of 46 locator citations. Contents compared with OAI26lib's folder structure: independent. Layer 1 draws on LaurentSeries, WeakCompletion and CrystallineCohomology/Box, and Layer 2 on WeakCompletion, InfinitesimalLifting and CrystallineCohomology. The order rings → maps → sequence is forced by the *Needs:* lines.

Research link: 3.4 is the Artin–Schreier step of the OpenAI collection's formal proof of an input to the function-field Birch–Swinnerton-Dyer formula (OAI26lib, Assembly/BirchSwinnertonDyer.lean, `Crystal.AS.functionBSD`). The vector part of 3.7 is the height-one sequence of Artin–Milne 1976 (MilneADT III Theorem 5.1). This rests on the README and the sources read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the added headline 3.7 only. The sequence `0 → A^(p) → E(A) → V(F_S^*ω_{A^∨}) → 0` over an arbitrary base is not in the OpenAI formal development, which carries 3.4 and 1.5 (decision 1). I found it in no refereed source (web search; nearest text MilneADT III Theorem 5.1, Academic Press 1986, second edition BookSurge 2006, a different object). Field: arithmetic algebraic geometry. No author matches CBirkbeck. It serves the function-field BSD programme.

## Not verifiable

- Jou73, Lemme 1.5: recorded as uncertified (paywalled); cited by its locator only.
- AbelianDualityAndLiftingPartII as a package: its text at its board pull request was not readable here. Its sections were checked against its accepted design, and its latest package review asks for changes.
- The OAI26lib files outside the sample (for example PC.lean, HomTan.lean, ExactCriterion.lean, ASProof.lean): not opened.
- Twelve Tau Ceti declarations in modules without object files at the pin: read in source, not elaborated.

## Source issues

- none

## For the human reviewers

- Scope: the added headline 3.7 (README lines 1230–1309) is in neither the OpenAI development nor a refereed source found. Headlines 3.4 and 1.5 are carried by OAI26lib (CrystallineCohomology/ASSpec.lean, Box.lean), so decision 1 covers them.
- Order: the roadmap rests on AbelianDualityAndLiftingPartII and on the AdicSpacesPartIV and PadicDifferentialEquationsAndRigidCohomology sections it adds. That roadmap is a board package only (latest package review: changes requested) and is absent from the description's merge order.
