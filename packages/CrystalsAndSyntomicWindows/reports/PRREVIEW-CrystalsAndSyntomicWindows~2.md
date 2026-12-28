# Review of CrystalsAndSyntomicWindows (pull request #9840 at 6a693d6)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 3.7, the sequence over an arbitrary base, is in neither the OpenAI formal development nor any refereed source I found. The mathematics holds up under the computations I ran, and the one finding of the previous review is repaired: 2.3(g) now takes the tangent-module identification from FunctorOfPoints §5.1 and JetSchemesAndArcSpaces §5.2, which state it on main. Accepted, with two small corrections and no format note, none blocking. The humans decide the scope of 3.7, and should note that the roadmap still rests on AbelianDualityAndLiftingPartII, which is not yet a pull request.

## C01 — The locator of 1.1(k) places the window `win` in a file that does not define it

A reader who opens the cited file to find the definition of the window finds only its uses. The locator of 1.1(k) (README line 446) reads "LaurentSeries/Window.lean: win, project, project_ι, …". At commit 25d68c0 the declaration `win` (the open interval of integers between `−j` and `j`) is in LaurentSeries/WDefs.lean; Window.lean uses it from its first declaration, `project`, and defines the other fourteen names listed. Would move `win` to a clause "LaurentSeries/WDefs.lean: win" in that locator. The other 71 file locators into the formal library name files that exist at that commit, and every other declaration they list is in the file named.

## C02 — The description's Validation paragraph says the diff has no path outside the roadmap folder

The Validation paragraph ends by saying that the diff outside the roadmap folder has 0 paths, while the paragraph before it names a supplier addition: the pull request changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, where it adds §4.27. Text that would be right: "outside the roadmap's folder the diff changes only `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, where it adds §4.27 at the end of Layer 4."

## Deferred findings

- D01 — stands
- D02 — stands

## Earlier findings

- R01 — repaired. 2.3(g) now reads "FunctorOfPoints §5.1, its comparison with the sheaf of differentials at the zero point over `s`, gives the `R`-linear identification; JetSchemesAndArcSpaces §5.2 with `m = 0` … gives it naturally in the base", and the Conventions, the *Needs:* line, the Layer 2 Dependencies, Scope and ownership and the supplier contracts follow. Both sections are on main and state what is used (table below); no citation of a SchemeAndStackFoundations Layer 3 section remains.
- C01 — repaired. The description now says "The roadmap also rests on AbelianDualityAndLiftingPartII, which is earlier in the merge order and not yet a pull request, … this pull request merges after that roadmap."
- C02 — partly repaired, and not raised again. 1.2(i) and 1.2(j) now cite "SchemeAndStackFoundations §4.27" on their *Needs:* lines. The *Needs:* line of 2.3(g) keeps "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group scheme)"; the Conventions now give the id §1.13, and so do the route and the Dependencies. I tried §1.13 on that line in a copy: the section check does not resolve it while that section exists only at the head of the NeronModelsAndHeights pull request, so the line as it stands is the one that can be written at this head.
- C03 — not repaired, and not raised again. The *Needs:* lines still send the reader to the Dependencies paragraphs for the ids of AbelianDualityAndLiftingPartII. The Conventions state this as the roadmap's rule, the Dependencies paragraphs carry every id, and an id of that roadmap on a *Needs:* line could not resolve before it is a pull request.
- C04 — not repaired, and withdrawn: the locator is right as it stands. Printed p. 67 of OAI26TCD carries both the citation "[45, Theorem 1]" for the trace and the sentence on the connected unipotent group with zero coinvariants by Lang's theorem (OAI26TCD lines 3321 and 3327–3328); p. 66 has an earlier mention of the same fact, which the previous review took for the cited one.
- C05 — not repaired: deferred (D01)
- N01 — not repaired: deferred (D02)

## Questions for the author

- Is there a published source for 3.7, at least over a field: an abelian subvariety `A^(p)` of `E(A)`, embedded by a lift of Verschiebung, with quotient the vector group of `F^*ω_{A^∨}`? Brion's work on anti-affine groups (around 2009) treats the largest anti-affine subgroup of `E(A)` in characteristic `p` and may state the field case; I did not open it, and a search found no text stating the sequence. The route of 3.7 is complete from the cited suppliers, so this bears on its locator and on scope, not on its truth.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| 1.1(c) `δσ = pσδ` | `T^i`, all `i`; `T⁻¹`, `p = 2`; wrong `d/dT` | `δ(T^(pi)) = pi·T^(pi) = p·σ(i·T^i)`; `−2T⁻²` both sides; `pT^(p−1)` against `p` | holds; `d/dT` excluded |
| 1.1(d), (j) coefficients, support | `1/(1−pT)` | reduction mod `pⁿ` is `Σ_{m<n} p^m T^m`, zero for `i ≥ n`; at `n = 2`, `c_1 ≡ p ≠ 0` with `1 > 0·2` | support 1, not 0 |
| 1.1(f)(ii), (v) | identities in `a`, `φ = a⁻¹` | `−φ^d(1 − a^d) = −φ^d + 1`; `φ_W(a_W x − x) = x − φ_W x` | hold |
| 1.1(j) order bound | truncation at `n` | terms `k < n` have at most `k + 1 ≤ n` multiplications, each losing at most `c` | bound `−c·n`; matches `order_bound` |
| 1.1(k)(iii) window rule | coefficient at `i` for `v = 0`; at `−i` for `v = ∞` | `Σ_k c_(i−pk)(b)·a(x_{0,k})`; `Σ_k c_(i+pk)(b)·a(x_{∞,k})`, i.e. `k ↦ −k`; `\|i−pk\| ≥ p\|k\| − \|i\| > (p−1)j ≥ cn` | holds; matches `proj_mul_σ` |
| 1.2(c) interpolation | `f = id`, `g = i∘(X ↦ 0)` on `A[X]†`, `π : S → S/(u)` | `π f(X) = 0 = π g(X)`, equal on `A`; so `x ≡ i(x(0))` mod `u`, twice | divisibility by `u²` follows from (b) |
| 1.2(e) jets | `A = ℤ[x]/(2x)`, `ε(x) = 0` | `A/(x)² = ℤ[x]/(2x, x²) = ℤ ⊕ (ℤ/2)x` | torsion; formal smoothness needed |
| 1.2(g) domain hypothesis | `A = R[x]/(x² − x)`, `ε(x) = 0` | `x² = x`, so `(x)^m = (x)`; `x ≠ 0` dies in every `A/(x)^m` | hypothesis needed |
| 1.5 box algebra (headline) | S-polynomial; `p = 1`; `ℤ/4`, `a = 0`; `I = ∅`; `a = [[0,1],[1,0]]` | `x_j^p g_i − x_i^p g_j = x_i^p L_j − x_j^p L_i = L_j g_i − L_i g_j`; `x`-degree `≥ p` against `≤ 1`; `ℤ[x]` not of rank 1; `{0, 2}`; rank 1; `x₁⁴ = x₁`, rank 4 | holds; `p > 1` needed |
| 1.6 derivations | Leibniz on `c·s₁⋯s_r`, `r ≤ m+1`; `Σ p^m T^m` | sum of `C`-multiples of products of `≤ m+1` elements of `s ∪ d(s)`; `Σ m p^m T^m = pT/(1−pT)²` | holds; matches `growth_derivation`, `weakD` |
| 2.3(g) tangent modules (R01 of the previous review) | zero point `x = e∘Spec(s)`; `m = 0` | `x^*Ω_{G/k} = s^*ω_G`, so FunctorOfPoints §5.1 gives `Hom_R(s^*ω_G, R)`; `V_1 = ker(J_1 G → G) ≅ 𝕍(ω_G)` | citations hold on main |
| 2.3(h) vector formula, totality | `E(Frob)(iv) − F̃r(iv)`; `n = 1`, `M = 0`; `m ≠ 0` | `i(v^(p)) − i(Mv)`; `w^p = 0` over a field gives only `0`; `w^p = mw` has `p` roots in `𝔽̄_p` | holds; matches `pc_i_bc`, `totality` |
| 3.4 headline | `R = 𝔽_p` | `t = s`; `\|E(s)\| = pⁿ\|A(s)\|`; image of `pc` has `pⁿ\|A(s)\|/\|A(t)\| = pⁿ` elements | `pc` onto; fields of `AS` match (1)–(4) |
| 3.4(a) dimension count | `A = 0`, `B = 𝔾_a`, `C = 𝔾_a²`, `g = (id, 0)`; `T = K[ε]` | `2 + 0 ≠ 1`, `g` not smooth; exactness on `K[ε]`-points gives `Lie A = ker(Lie B → Lie C)` | hypothesis needed; matches `smooth_isKernel_of_fibre` |
| 3.4(d) primitive elements | `R = K[w]/(w^p)` | `(w⊗1 + 1⊗w)^p = 0`; `1, …, w^(p−1)` independent, `w^p = 0 = 0·w`, `dim = p` | `K(0) ≅ R`; matches `primitive_equiv` |
| 3.7 headline | rigidity; sign in (b); independence; `g = 0` | `f(z+v+z′) − f(z+v) − f(z′)` unchanged; `D(z+v) = D(z) − u_V(v)`; two writings differ by `ṽ(n)`, `λ·w(n) = 0`; `0→S→S→S→0` | route closes; `g + g = 2g` |
| 3.7 Check, `y² = x³ + x` over `𝔽_5` | `x = 0, …, 4` | values `0, 2, 0, 0, 3`: 3 affine points and `∞`, so 4 points, trace `5 + 1 − 4 = 2`, `C(𝔽_5)[5] = 0` | ordinary, `ker V` has no rational point, `m ≠ 1` |
| 3.7 against MilneADT III 5.1 | `N = ker F_{A^∨}` | Milne's last map is `φ₀ − φ₁` (Verschiebung minus Frobenius); here Frobenius minus `M` | "up to sign" correct |
| SchemeAndStackFoundations §4.27 (addition) | `Spec A`, `m = 0`; `ℙ^m` | rank of `F` is `(m+1) − 1 = m`; `X̃ = X`; pairs `(x̃, λ)` with `λ·x̃ = 1` modulo scaling, the complement of the incidence divisor | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), (b) | NeronModelsAndHeights §1.1 | yes, #9780 at 5ba7b08 | yes | clause (a): end maps, injectivity, coefficient maps |
| 1.1(c), (e), 1.2(a)–(d), (g), (i), 1.6 | AdicSpacesPartIV Layer F1 (section on weak completeness relative to a subring) | only in the accepted design of AbelianDualityAndLiftingPartII (its Addition 5) | yes | clause (a) there has the quotients, extension property, regularity, units `1 − pa`, integral clause |
| 1.1(c), (e)–(j), (l), 1.2(a)–(d), (g), (h), 1.6 | AbelianDualityAndLiftingPartII §1.1 | accepted design | yes | clauses (a)(i)–(v), (b); ids in the Dependencies only |
| 1.2(i) | AbelianDualityAndLiftingPartII §§1.2, 2.3, 3.5 | accepted design | yes | clauses (c), (a), (d) |
| 1.2(i), (j) | SchemeAndStackFoundations §4.27 | yes, this pull request | yes | lifting of affine schemes to `X̃` |
| 1.2(j) | SchemeAndStackFoundations §0.14 | yes, main | yes | *henselian_smooth_lifting* |
| 2.3(a), (g) | AbelianDualityAndLifting §1.1 | yes, #9810 at f3fbafb | yes | clause (g); its comparison with FunctorOfPoints §5.1 is stated there |
| 2.3(a)–(c), 3.4(b), (h) | AbelianDualityAndLiftingPartII §1.1 | accepted design | yes | clause (c) |
| 2.3(b), (c), (i) | AbelianDualityAndLifting §3.5 | yes | yes | clause (a), with uniqueness |
| 2.3(d)–(g), (i), 3.4 headline | AbelianDualityAndLiftingPartII §1.2 | accepted design | yes | clauses (b), (c) and the Comparison |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, #8589 at b7db0ce | yes | Lie algebras |
| 2.3(g) | FunctorOfPoints §5.1 | yes, main | yes | `tangentSpace ≃ₗ[A] Hom_A(x^*Ω_{X/R}, A)` |
| 2.3(g) | JetSchemesAndArcSpaces §5.2 | yes, main | yes | `V_{m+1} ≅ 𝕍(ω_G)` for every `m ≥ 0`, on points |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle section) | yes, §1.13 at #9780 | yes | `ω_G`, `Lie(G/S)` locally free, base change |
| 3.4(a), headline | AbelianDualityAndLifting §1.1 | yes | yes | clauses (a), (a3) |
| 3.4(b) | AbelianDualityAndLifting §2.3 | yes | yes | isogenies and degrees |
| 3.4(g), headline, 3.7 | AbelianDualityAndLifting §3.5 | yes | yes | clauses (c), (c′) |
| 3.4(h) | SchemeAndStackFoundations §2.9 | yes, main | yes | `𝔾_a` on the big site |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A4.2 | yes, main | yes | and §A3.5 for the last Check |
| SchemeAndStackFoundations §4.27 | SchemeAndStackFoundations §§0.1, 0.2, 2.3, 2.6 | yes | yes | torsor class, affine vanishing |

- Source locators checked against the text: all 72 locators into OAI26lib resolved at commit 25d68c0 (63 files, every listed declaration searched; one misplaced, C01), and the statements of `order_bound`, `proj_mul_σ`, `proj_eq_zero`, `eq_zero_of_ltail`, `WC.hom_congr`, `WTest.interpolation`, `extend_test`, `descend`, `jet_ext`, `WC.smooth_lift_point`, `Box.basis`, `weakD`, `pc`, `pc_i_bc`, `totality`, `vtil`, `primitive_equiv`, `smooth_isKernel_of_fibre`, `AS`, `VerschDegree` read against 1.1, 1.2, 1.5, 1.6, 2.3 and 3.4. MilneADT III Theorem 5.1 and Lemma 5.3 (printed p. 267); Asok09 Proposition 4.3 and Remark 4.4; OAI26TCD §1.2 (p. 2), Definition 13.3 (p. 63), p. 67, §13.3.1 (p. 69): all as cited.
- Library declarations opened at the pins: 27 Tau Ceti and 11 Mathlib names of the supplier contracts found in source, 9 of them read in full (`basisQuotient`, Buchberger's criterion, `comp_surjective_of_smooth`, `denseRange_rationalSections`, `AbelianScheme`, `weakCompletion`, `quotientPowEquiv`, `weakCompletion.map`, `instIsPrincipalIdealRing`). Neither library has a universal vector extension or a Verschiebung of a group scheme over a base (Tau Ceti has it for elliptic curves and Witt schemes only), as the docstring says.
- Cross-roadmap citations resolved: 20 rows above, none missing. AbelianDualityAndLiftingPartII was read in its accepted design.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 165 roadmaps, 1115 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against ece7efb6978e`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CrystalsAndSyntomicWindows/Suggested.lean` exits with `declaration uses sorry` at line 58 as its only message. The three elaborated types agree with README 1.5 and lose no binder. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `exact ⟨_, fun _ => rfl⟩`, `aesop`) leaves the goal each time.
- Filed text: 4 sections compared (§§1–4 of board issue 45401, the passages changed since the previous review line by line); departures: none. The filed §3(g) cites the tangent-module identification as an addition of AbelianDualityAndLifting; that addition was withdrawn in favour of FunctorOfPoints §5.1 and JetSchemesAndArcSpaces §5.2, and the citation follows the statement there (corrected: R01 of the previous review).
- Copyright and reuse: `boxIdeal`, `BoxAlgebra` and `exists_basis_boxMonomials` share no name, binder or statement form with Box.lean (`ideal`, `AlgebraK`, `basis : Basis (Box ι p) R (AlgebraK p a)`).
- `metadata.toml`: `topic = "math.AG"`, `core = true`, as it should be.

Downstream use: the 3.4 headline, 11 clauses: abelian scheme over `Spec k` → AbelianDualityAndLifting §1.1 (a3); universal vector extension with coordinates → AbelianDualityAndLiftingPartII §1.2 (b), (c); `p = 0` in `R`, `t = Frob∘s` → 2.3; `ṽ` → 2.3(i); `pc` → 2.3(h); injectivity and exactness → 3.4(a), (b), (g), (h); degree of `V` → AbelianDualityAndLifting §3.5 (c); strictly henselian → Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`; rational points → `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`; lifting → `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`; totality → 2.3(h) with 1.5. Not statable at the pins, as the docstring says.

Downstream use: 3.7, 9 clauses: abelian scheme → Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme` with AbelianSchemesAndArithmeticModuli §A1.2(2); `E(A)` and base change → §A4.2; `V(F_S^*ω_{A^∨})` locally → Tau Ceti `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`; relative Frobenius → `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; Verschiebung → AbelianDualityAndLifting §3.5 (a); degree → §3.5 (c); rigidity → §A0.3(1); fibre criterion and kernel algebra → 3.4(a), (b); primitive elements → 3.4(d). Not statable (no `E(A)` at the pins).

Downstream use: 1.5, 5 clauses: `R`, `I` finite, `p > 1`, `a` → Lean binders; `K(a)` → `BoxAlgebra`; basis → `exists_basis_boxMonomials`; route → Tau Ceti `MonomialOrder.IsGroebnerBasis.basisQuotient` and `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`, both for unit leading coefficients over every commutative ring.

Overlap check: read CrystalsAndSyntomicWindowsPartII to PartVI (open), GroebnerGeometry and ComprehensiveGroebnerSystemsAndCovers (main); nothing shared. The later parts cite this roadmap's 1.6 and the §4.27 it adds and restate neither. No roadmap on main states Jouanolou's device as a target: the other mentions of the name are his Bertini theorem and resultants, and SchemeKTheoryOperations names the device only to say it is not used.

Source independence: 26 passages compared with 4 sources (20 Lean statements of OAI26lib, 2 of MilneADT, 2 of Asok09, 2 of OAI26TCD), none shared beyond forced formulas and standard names; largest share OAI26lib, 72 of 80 locators; contents compared with OAI26lib's folders: independent. Layer 1 draws on LaurentSeries, WeakCompletion and two files of CrystallineCohomology, Layer 2 on WeakCompletion, InfinitesimalLifting and CrystallineCohomology; the order rings, maps, sequence is forced by the *Needs:* lines of 2.3(h) and 3.4(g).

Research link: 3.4 is the Artin–Schreier step in the OpenAI collection's formal proof of an input to the function-field Birch–Swinnerton-Dyer formula (OAI26lib, Assembly/BirchSwinnertonDyer.lean, `Crystal.AS.functionBSD`); on the vector part 3.7 is the height-one sequence of Artin–Milne 1976 (MilneADT III Theorem 5.1). It rests on the README and on the sources read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the added headline 3.7 only. The sequence `0 → A^(p) → E(A) → V(F_S^*ω_{A^∨}) → 0` over an arbitrary base is not in the OpenAI formal development, which carries 3.4 and 1.5 (decision 1), and I found it in no refereed source (web search; nearest text read: MilneADT III Theorem 5.1, second edition BookSurge 2006, another object). Field: arithmetic algebraic geometry. No author matches CBirkbeck. It serves the function-field BSD programme.

## Not verifiable

- Jou73, Lemme 1.5: recorded as uncertified (paywalled); cited by its locator only.
- AbelianDualityAndLiftingPartII as a package: only its accepted design was readable here; its sections and the two sections it adds to AdicSpacesPartIV and PadicDifferentialEquationsAndRigidCohomology were checked against that design.
- The bodies of the OAI26lib files outside the statements listed above: the declarations were found by name, their statements not read.
- The Tau Ceti and Mathlib declarations of the supplier contracts were read in source at the pins, not elaborated one by one.

## Source issues

- none

## For the human reviewers

- Scope: headline 3.7 (README lines 1233–1340) is in neither the OpenAI development nor a refereed source found; headlines 3.4 and 1.5 are carried by OAI26lib (CrystallineCohomology/ASSpec.lean, Box.lean), which decision 1 covers.
- Order: the roadmap rests on AbelianDualityAndLiftingPartII and on the sections it adds to AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3. That roadmap is a design on the board, not a pull request; the description now says so, and the generated merge-order paragraph does not list it.
