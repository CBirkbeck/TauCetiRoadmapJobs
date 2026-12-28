# PORT-CrystalsAndSyntomicWindows

Branch `roadmap/crystals-and-syntomic-windows`, head commit `fb184d9ac`
("CrystalsAndSyntomicWindows: roadmap (README, Suggested.lean, metadata)"), on top of `88d67f8`
(the supplier addition SchemeAndStackFoundations §4.27, Jouanolou's device, applied by the worker before
the port). The commit touches only `TauCetiRoadmap/CrystalsAndSyntomicWindows/{README.md,Suggested.lean,metadata.toml}`.

## Checks

- Build, `lake build TauCetiRoadmap.CrystalsAndSyntomicWindows.Suggested`:
  `Build completed successfully (2660 jobs).` One warning, and it is the only one:
  `TauCetiRoadmap/CrystalsAndSyntomicWindows/Suggested.lean:58:8: declaration uses 'sorry'`
  (`exists_basis_boxMonomials`).
- Push gate (on the committed branch):
  `gate CrystalsAndSyntomicWindows: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  with the note `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 2acd001); AbelianDualityAndLifting (#9810 at 71c17c1); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)`.
  (The run before the commit differed only in `dirty=1`, the untracked folder.)
- Dependency check (`gate --depcheck … --movable`): `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`.
  No UPWARD, CYCLE or `moved:` line.
- Section check (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 2acd001); AbelianDualityAndLifting (#9810 at 71c17c1); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)`
  and `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
  Before the port the same check read only DivisorClassesOnSurfacesOverFiniteFieldsPartII. It now also reads
  AbelianDualityAndLifting and NeronModelsAndHeights, because their ids are back on the lines of needs (below).
- Citation resolver (`roadmaps resolve` on the ported README): one cross-roadmap lead,
  `58: AbelianDualityAndLiftingPartII §§1.1: no roadmap AbelianDualityAndLiftingPartII on main or in an open pull request`.
  AbelianDualityAndLiftingPartII is a board package (accepted design, `packages/AbelianDualityAndLiftingPartII/design/README.md`),
  earlier in the merge order. Its §§1.1(a)–(c), 1.2(a)–(c), the Comparison of §1.2, 2.3(a) and 3.5(d) were read there
  and state what this README uses. No Lean name was reported, but the resolver said it did not check names
  outside TauCetiRoadmap on this host. So I checked all 67 backticked Mathlib and Tau Ceti names of the README
  against the pinned sources by grep of the declaration, and opened the namespaced ones whose last component is
  ambiguous (`MonomialOrder.IsGroebnerBasis.basisQuotient` in Groebner/NormalForm.lean, `TauCeti.AlphaP.powerBasis`,
  `TauCeti.Dagger.weakCompletion.map` and `.quotientPowEquiv`, `WittVector.equiv`,
  `TauCeti.IsStrictlyHenselianLocalRing`, `AdicCompletion.isAdicComplete`, `Derivation.liftAdicCompletion`,
  `Derivation.eq_liftAdicCompletion`). All exist at the pins. The one miss, `BoxAlgebra`, is this roadmap's own
  declaration in `Suggested.lean`.
- Signatures: I wrote `#check @boxIdeal`, `#check @BoxAlgebra` and `#check @exists_basis_boxMonomials` in one
  scratch file importing the module and elaborated it once. The elaborated types carry every binder (`R`,
  `[CommRing R]`, `I`, `[Fintype I]`, `p`, `1 < p`, `a`), and the file has no `variable`. They agree with the
  statement of README 1.5 (every commutative ring, finite `I`, integer `p > 1`, basis indexed by `I → Fin p`
  sending `e` to the class of `∏ x_i^(e_i)`). The Lean file is unchanged from the package, so nothing changed there.

## Draft pull request body

This roadmap serves the finiteness of the Tate–Shafarevich group and the rank and leading-coefficient formula of
Birch and Swinnerton-Dyer for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those inputs, that the formula follows
once one primary part of `Ш` is finite, rests at the characteristic on the crystal of a universal vector
extension and its syntomic window comparison. CrystalsAndSyntomicWindowsPartII to CrystalsAndSyntomicWindowsPartVII
build that crystal and comparison, and FunctionFieldLeadingTerms applies them on the torus over the prime field.
This first part builds the rings and maps the crystal is made from:
- the rings of the punctured line near `p`: the weak completion `GW` of `ℤ[T, T⁻¹]` with its Frobenius lift
  `T ↦ T^p`, the derivation `T d/dT` and Laurent coefficients in `ℤ_p`, and the `p`-adic completions of
  `W(𝔽̄_p)[T, T⁻¹]` and `W(𝔽̄_p)((T))`, with window projections at the two ends and a rule that computes the
  window of `b·σ(x)` from that of `x`;
- weakly complete test rings, and the lifting of points of smooth quasi-projective schemes along henselian pairs;
- the box algebra `R[x_i]/(x_i^p − Σ_j a_ij x_j)`, free on the `p^|I|` box monomials over every ring;
- on a universal vector extension `q : E → A` of an abelian scheme, the map `pc` (the Frobenius of `E` minus the
  universal lift of the Frobenius of `A`) and the lift `ṽ` of Verschiebung.

It proves the Artin–Schreier sequence `0 → A(t) → E(s) → Rⁿ`. The sequence is exact over every ring of
characteristic `p` and onto on the right over strictly henselian local rings. Over every base of characteristic `p`
it becomes `0 → A^(p) → E(A) → V(F_S^* ω_{A^∨}) → 0`, whose last map is smooth and surjective. `Suggested.lean`
states the basis theorem for the box algebra. The two sequences need universal vector extensions and the
Verschiebung of an abelian scheme over a base, which the pinned libraries do not have, and the file records them
as not statable.

## Roadmaps this one depends on that are still pull requests

- AbelianDualityAndLifting (open pull request): §§1.1(a), 1.1(g), 2.3, 3.5(a)–(c). Its pull request also adds the
  section on tangent modules of a group scheme over a base at the end of SchemeAndStackFoundations Layer 3
  (§3.15 at its head), which 2.3(g) cites by layer and title.
- NeronModelsAndHeights (open pull request): §1.1(a). Its pull request also adds the section on the Lie bundle of a
  smooth group scheme at the end of NeronModelsAndSemistableAbelianVarieties Layer 1 (§1.13 at its head), which
  2.3(g) cites by layer and title.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (open pull request): §1.1.
- AbelianDualityAndLiftingPartII is not yet a pull request (board package, earlier in the merge order). It is cited
  at §§1.1(a)–(c), 1.2(a)–(c), 2.3(a) and 3.5(d). Its planned additions are cited by layer and title: Addition 5,
  the section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1; and Addition 6,
  the henselian property at the end of PadicDifferentialEquationsAndRigidCohomology Layer RD.3. Both are in its
  `design/plan.json`.

No id this README cites is one that only an open revision defines. The overlap report listed
SchemeAndStackFoundations §4.27 as defined only by #7915. That §4.27 is a different section (connectedness of zero
schemes of ample sections). The §4.27 cited here is this roadmap's own supplier addition on the branch, so there is
no dependency on #7915 (see Unresolved).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- It states the one statable headline, the box-algebra basis theorem, with the two definitions it needs. Both have
  real bodies on native carriers: `boxIdeal`, an `Ideal.span`, and `BoxAlgebra`, an `abbrev` for the quotient.
- It imports four Mathlib modules and no Tau Ceti module, and has no `set_option` and no padding.
- Its docstring names the headlines of 3.4 and 3.7 as not statable at the pins, with the carriers they lack:
  universal vector extensions with coordinates or `E(A)`, the Verschiebung of a smooth group or abelian scheme over a
  base, and lifts of homomorphisms to universal vector extensions.

I re-checked the pins for those carriers. Tau Ceti has a Verschiebung only for elliptic curves and Witt-vector
schemes. Its only vector-extension material is regular sections of extensions of affine group schemes by vector groups
(`Algebra/AlgebraicGroup/VectorExtension/Section.lean`). It has no universal vector extension of an abelian scheme.
The file is unchanged.

## Supplier replacements and duplication removals

Changes made in the port:

1. **Library citation for the completion case of 1.6.** The route of 1.1(h) used 1.6 with `C = A`: the
   extension of a derivation to a `p`-adic completion. Pinned Tau Ceti has exactly this as
   `Derivation.liftAdicCompletion`, unique by `Derivation.eq_liftAdicCompletion`
   (`TauCeti/RingTheory/Derivation/AdicCompletion.lean`). They apply to a finitely generated ideal `I` and an
   `I`-adically complete module over the completion, here `N = Â`, complete by Mathlib's
   `AdicCompletion.isAdicComplete`.
   - The route and line of needs of 1.1(h) now cite these declarations instead of 1.6, and the Layer 1
     Dependencies drop the edge 1.1(h) → 1.6.
   - 1.6 says that its case `C = A` is that declaration.
   - Scope and ownership ("Already in the libraries") and the supplier contracts (From Mathlib, From Tau Ceti) list
     them.
   - 1.6 itself stays whole. The library statement is the special case `C = A`, so it is not a match for 1.6,
     and 1.1(c) (`C = ℤ`) and CrystalsAndSyntomicWindowsPartIII still use 1.6.
2. **Ids back on the lines of needs.** This applies format note N02 of the first package review, which said to
   restore the ids once the tools can read the suppliers. Now that AbelianDualityAndLifting and
   NeronModelsAndHeights are open roadmap pull requests that the section check reads, the lines of needs of the
   following sections cite them by section with the clause:
   - 1.1(a), (b);
   - 2.3(a), (b), (c), (g), (i);
   - 3.4(a), (b), (g) and the headline of 3.4;
   - 3.7.

   Examples: `AbelianDualityAndLifting §3.5 (clause (a): Verschiebung)` and
   `NeronModelsAndHeights §1.1 (clause (a): …)`. Each id is the one the layer's Dependencies already listed for
   that clause, and each was checked against the supplier at its head (table below). AbelianDualityAndLiftingPartII
   keeps the indirect form, because the tools cannot read a board package. The Conventions bullet "Citations of
   the family's roadmaps" says so.

No target was deleted, and nothing was found to restate a supplier.

**Duplication sweep, by object.** I swept main and the open roadmap pull requests with `roadmaps grep`, which reads
every open head and main, and read the hits.
- **Box monomials.** ZeroDimensionalIdeals §2.5 (open, #8265) treats only `K[x]/(x_i^(e_i))` over a field. 1.5 here
  allows linear tails over every ring, so it is not a second plan.
- **Universal vector extension.** AbelianSchemesAndArithmeticModuli §A4.2 is already cited. AbelianSchemesAndArithmeticModuliPartII
  Layer P1 has notation only, with no characteristic-`p` sequence.
- **Artin–Schreier sequence.** The only hits are SchemeAndStackFoundations §2.11, the étale sequence for `𝔾_a`, a
  different object.
- **Henselian pairs and quasi-projective schemes.** AdicEtaleGeometry's density of sections (main) is a density
  statement, not the surjectivity of 1.2(j).
- **Lang property.** No owner.
- **Teichmüller evaluation.** PerfectoidQuotients and EffectiveDiophantineMethods use the phrase for other objects.
- **Test rings and weak completions.** Owned by AbelianDualityAndLiftingPartII (cited) and AdicSpacesPartIV §F1.5
  (comparison only). The CrystalsAndSyntomicWindows later parts are consumers.
- **Jouanolou.** The only owner is this roadmap's SchemeAndStackFoundations §4.27. CrystalsAndSyntomicWindowsPartIII
  cites it.
- **Fibrewise smoothness or exactness criterion.** GroupSchemesOverABase §§1.3–1.4 (main) treat diagonalizable
  groups only.

I also grepped the pinned libraries:
- fibrewise injectivity (1.2(f)): Tau Ceti `LinearMap.injective_of_lTensor_residueField_injective` is for local
  rings and finite modules, so it is not a match;
- primitive elements (3.4(d)): Tau Ceti's `Algebra/Bialgebra/Primitive.lean`, `HopfIdeal/Primitive.lean` and
  `SymmetricAlgebra/Primitive.lean` do not state it;
- jets (1.2(e)): not found.

Ownership against the open pull requests was checked through these greps over all open heads, which include
every open roadmap pull request listed for this port.

## Supplier citations checked

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(a), 1.1(b) | NeronModelsAndHeights §1.1 | yes (#9780 head) | yes | clause (a): `ι_e` over every ring, injective, the square with coefficientwise maps |
| 2.3(a), 2.3(g) | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | clause (g): tangent modules `Tan`, linear maps, semilinear base change |
| 2.3(b), 2.3(c), 2.3(i) | AbelianDualityAndLifting §3.5 | yes | yes | clause (a): `V_c` for smooth `G`, `V∘F = pⁿ = F∘V`, natural, unique |
| 3.4(a), 3.4 headline | AbelianDualityAndLifting §1.1 | yes | yes | clause (a): commutative groups over a base; good projective groups = projective abelian schemes |
| 3.4(b) | AbelianDualityAndLifting §2.3 | yes | yes | isogenies and degrees over a field |
| 3.4(g), 3.4 headline, 3.7 | AbelianDualityAndLifting §3.5 | yes | yes | clause (c): `V_a` an isogeny of degree `(pⁿ)^(dim A)`; its status line records (Rig), §2.4, (b), and its provenance (R₀), as 3.4 says |
| 1.1(c)–(l), 1.2, 1.6, 2.3, 3.4 (indirect) | AbelianDualityAndLiftingPartII §§1.1, 1.2, 2.3, 3.5 | yes (board design) | yes | §1.1(a) weak completeness, (b) reductions, (c) homomorphisms after base change; §1.2(a)–(c) and Comparison; §2.3(a); §3.5(d) |
| 2.3(f), 3.4(a) | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (#8589 head) | yes | points, groups over a field, Lie algebras by dual numbers |
| 1.2(i), 1.2(j) | SchemeAndStackFoundations §4.27 | yes (branch base) | yes | Jouanolou's device, this roadmap's supplier addition |
| 1.2(j) | SchemeAndStackFoundations §0.14 | yes (main) | yes | *henselian_smooth_lifting* |
| 3.4(h) | SchemeAndStackFoundations §2.9 | yes (main) | yes | the sheaf `𝔾_a` on the big site |
| 2.3(g) | SchemeAndStackFoundations Layer 3 | yes (layer on main; §3.15 at #9810 head) | yes | tangent modules of a group scheme over a base |
| 2.3(g) | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes (layer on main; §1.13 at #9780 head) | yes | the Lie bundle of a smooth group scheme |
| 1.1(c), (e), 1.2, 1.6 | AdicSpacesPartIV Layer F1 | layer on main; the section is AbelianDualityAndLiftingPartII's planned Addition 5 | as planned | weak completeness relative to a subring |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A4.2 | yes (main) | yes | `O_T ≅ π_*O`, commutativity over any base (Tau Ceti has only the base-change instance), `E(A)` with the Check `t ↦ t^p − at` |

## Adversarial mathematics pass (this port)

The package's four reviews and two red-team passes carry full tables. The rows below are what I recomputed in the
port, for the statements I changed and for the headlines and identities a reader checks first.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(h) route via `Derivation.liftAdicCompletion` (case `C = A` of 1.6) | `A = ℤ[T]`, `d = d/dT`, `I = (p)`; `p = 0`; `p = 1` | `Σ p^m T^m ↦ Σ m p^m T^(m−1)`, terms `→ 0` `p`-adically; `(p)` principal so f.g.; `p = 0`: `Â = A`, extension is `d`; `p = 1`: `Â = 0` | holds; hypotheses (`I.FG`, `IsAdicComplete I Â` by `AdicCompletion.isAdicComplete`) met | route re-cited |
| 1.1(h) Check `ι_∞` and `δ` | `T` | `ι_∞(δT) = T⁻¹`; `δ_∞(T⁻¹) = ε_∞·(−1)·T⁻¹ = T⁻¹` at `ε_∞ = −1`, `−T⁻¹` at `ε_∞ = 1` | sign convention pinned | none |
| 1.1(c) `δσ = pσδ` | `T⁻¹`, `p = 2`; `d/dT` | `δ(T⁻²) = −2T⁻² = 2σ(−T⁻¹)`; `(d/dT)(T^p) = pT^(p−1) ≠ p` | holds; wrong derivation excluded | none |
| 1.1(a) `φ = a⁻¹` | `𝔽_8 = 𝔽_2[α]/(α³+α+1)` | `a(α) = α²`, `φ(α) = α⁴ = α² + α`, `a(α²+α) = α⁴+α² = α` | holds | none |
| 1.1(d) coefficients | `1/(1−pT)`; `T·T⁻¹` | `c_i = p^i` (`i ≥ 0`), mod `p²`: `1 + pT`; `c_0(1) = 1 ≠ 0 = c_0(T)c_0(T⁻¹)` | holds; not multiplicative | none |
| 1.1(e) Teichmüller evaluation | `R = 𝔽_p, u = 1, p = 2`; `R = 𝔽_4` | `ev_1(1/(1−2T)) = 1/(1−2) = −1`; `ev_u(T²) = [u²] ≠ [u]` | holds | none |
| 1.1(f)(ii) on `W` | `surjective_sum_mul_iterate_frobenius`, `f = d > 0`, `s = {0,1}`, `a_0 = 1`, `a_1 = −1` | constant coefficient of `a_0` is `1 ≠ 0`; map is `x − F^d x` | hypotheses met | none |
| 1.1(f)(vi) | `p = 2, m = 0`; `n ≤ m` | `1 + 2⁰ = 2` not a unit while `a_W(x)` is; `1 + p^m ≡ 1` in `W_n`, `x = 1` | `m ≥ 1` needed; trivial case holds | none |
| 1.1(g) periodic subring complete | saturation | `p(f^m x − x) ∈ p^(n+1)A ⇒ f^m x − x ∈ pⁿA` (p regular), so `pⁿA ∩ P = pⁿP` | holds | none |
| 1.1(j) order bound and supports | `1/(1−pT)`, `n = 0, 2` | reduction `Σ_(m<n) p^m T^m`; support `1` (zero for `|i| > n`), not `0` (`p ≠ 0` at `T¹`, `n = 2`); `n = 0`: `(ℤ/1)[T^±] = 0` | holds | none |
| 1.1(k)(iii) window rule | `p = 2, n = 1, b = T, c = 1, j = 2, x = (1,0)`; inequality | `proj(x) = (0,1,0)`; LHS `proj(T,0) = (0,0,1)`; RHS `c_i(T) = (0,0,1)`; `|i−pk| ≥ p|k|−|i| > (p−1)j ≥ j ≥ cn` | holds; `∞`-end index reversal checked: difference is `Σ_k c_(i−pk)(b)a_W(x_(0,k) − x_(∞,−k))` | none |
| 1.1(k)(ii) needs `j > 0` | `j = 0, n = 1, g = 1` | `ι_0(1), ι_∞(1)` in tail of order `0`, `g ≠ 0` | needed | none |
| 1.1(l) | `I = {1}, p = 3`, `ℤ/9` | `DE = diag(3,3)`; `D(3,0) = (9,0) = 0` | regularity needed | none |
| 1.2(b) congruence | `D = {(b,b′) : π b = π b′}` | root of `(X−(b,b))(X−(b′,b′))`; `⋂ pⁿD ⊂ ⋂ pⁿ(B×B) = 0` | integral and separated, so weakly complete | none |
| 1.2(c) interpolation | `A = 𝔽_p` | `S = 𝔽_p[X]`, `ker δ = (X²)`; `δ(x) = ev_0(x) + ε·(…)` | holds | none |
| 1.2(e) jets | `ℤ[x]/(2x)`, `ε(x) = 0`; `m = 0, 1` | `A/(x)² = ℤ ⊕ (ℤ/2)x` has torsion; `m = 0`: `0`, `m = 1`: `R` | smoothness needed; edges hold | none |
| 1.2(g) Taylor | `A = ℤ_p[x]/(x²−x)`, `ε(x) = 0` | `(x)^m = (x)`, `x ↦ 0` in all `A/(x)^m`, `x ≠ 0`; fibre `k × k` | domain hypothesis needed | none |
| 1.2(j) henselian lifting | `𝔾_m/ℤ`; `(ℤ_5,(5))`, `(ℤ,(5))` | `𝔽_5^×` lifts to `ℤ_5^×`; `2 ∈ 𝔽_5^×` vs `ℤ^× = {±1} ↦ {1, 4}` | henselian needed | none |
| 1.5 box algebra (and Lean) | `p = 2, I = {1}` over `ℤ/4`; `p = 1`; `I = ∅`; `R = 0`; `a = [[0,1],[1,0]]` | solutions `{0, 2}` of `y² = 0`; `ℤ[x]` not rank 1; `K(a) = R`, one monomial; zero module, basis trivially; `1, x₁, x₂, x₁x₂`, `y⁴ = y` has 4 roots in `𝔽_4`; S-polynomial `x_j^p g_i − x_i^p g_j = L_j g_i − L_i g_j`, leading monomials differ (`x_i`-exponent `≥ p` vs `≤ 1`) | holds; Tau Ceti `IsRemainder` is a standard representation, so remainder `0` | none |
| 2.3(h) totality needs local rings | `n = 1, M = 0`; `R = S = 𝔽̄_p[w]/(w^p)` | fields: only `w = 0`; `w·w^(p−1) = 0`; `u·w^(p−1) ≠ 0` in `S[u]/(u^p)` | holds as stated | none |
| 3.4 headline over `𝔽_p` | `R = 𝔽_p` | `t = s`; `|E(s)| = pⁿ|A(s)|`; `|im pc| = pⁿ|A(s)|/|A(s)| = pⁿ` | `pc` onto | none |
| 3.4(a) dimension hypothesis | `A = 0, B = 𝔾_a, C = 𝔾_a², g = (id,0)` | `2 + 0 ≠ 1`; `g` closed immersion, not smooth | needed | none |
| 3.4(d) exponent bound | `K[w]/(w^p)` | `(w⊗1+1⊗w)^p = 0`; `1, …, w^(p−1)` independent, `w^p = 0` | sharp | none |
| 3.7 ordinary curve over `𝔽_5` | `y² = x³ + x` | points `x = 0, 2, 3` (`y = 0`) and `∞`: `4`; trace `5+1−4 = 2`; `C(𝔽_5)[5] = 0`; `t⁵ = mt` ⟺ `t(1−m) = 0` in `𝔽_5` | `m ≠ 1`, single root `0` | none |
| 3.7 `g = 0` | `A = S` | `E(A) = S`, `V(0) = S` | trivial sequence | none |
| 3.7 abelian scheme commutativity | Tau Ceti `AbelianScheme` | structure has no commutativity field; Tau Ceti has only `isCommMonObj_baseChange` assuming it | citation of AbelianSchemesAndArithmeticModuli §A1.2(2) needed | none |

## Unresolved

- **SchemeAndStackFoundations §4.27 is claimed twice.** Open pull request #7915 adds a different §4.27 (connectedness
  of zero schemes of regular sections of ample line bundles). The board packages DivisorClassesOnSurfacesOverFiniteFieldsPartII,
  ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencilsPartV
  plan additions with the same id. The second to merge renumbers its addition and its citations (small correction C01 of
  the accepted review). Here §4.27 is cited in 1.2(i), 1.2(j), the Layer 1 Dependencies, Scope and ownership, and
  the SchemeAndStackFoundations supplier contract.
- **AbelianDualityAndLiftingPartII is still a board package.** Its ids stay off the lines of needs and stand in the
  Dependencies paragraphs (the Conventions say so), and the resolver lead above is this.
- **Format note N03 of the first package review is not applied.** It asked that the supplier addition at
  SchemeAndStackFoundations §4.27 cite Jouanolou and Asok by key, with entries in that roadmap's References. That
  text is outside this folder, on the base commit the worker wrote, and the port edits nothing outside the folder.
- **Human scope question.** The accepted review asks the human reviewers whether the scope decision covers the
  added over-a-base headline 3.7. It is not a finding.

## Filed text

Filed text: board issue #45401, four numbered sections. Ids of the family's roadmaps follow their own
numbering, as the README's Numbering convention records. In that numbering ADL `§N(x)` is AbelianDualityAndLifting
§`L.N`(x), and AbelianDualityAndLiftingPartII `§1(a)`, `§2(c)` and `§5(d)` are its §§1.1(a), 1.2(c) and 3.5(d).

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Rings of the punctured line, (a)–(l), Route, Needs, "Known" paragraphs, Check | 1.1(a)–(l) and their Comparisons; the derivation extension of the route of (c) as 1.6 | reworded. **corrected: F01** (third package repair), route of (j): filed "at most k multiplications", now "at most `k + 1`", the truncation having at most `n`; the statement of (j) is unchanged. **cited:** (b) injectivity of the end maps and their square at NeronModelsAndHeights §1.1(a), which is stated over every ring and specialises to the filed map into `ℓ`; (b) PID at Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing`; (f)(iv), (v) at the Tau Ceti declarations the filed text names, with their own hypotheses (perfect domain, perfect absolutely integrally closed ring), which `k` meets; (f)(ii) on `W` at `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius`. **In this port:** the route of (h) cites Tau Ceti `Derivation.liftAdicCompletion` for the derivations (the filed route's "extension to Weak_S(A) of a derivation" with `S = A`); statements unchanged; statuses (a), (b), (d), (l) T1 and (c), (e)–(k) T2 carried |
| §2 Weakly complete test rings, (a)–(i) | 1.2(a)–(i) | reworded. **corrected: RT-CrystalsAndSyntomicWindows~1a/F01**, opening and lines of needs: filed "AbelianDualityAndLiftingPartII §1(a) (weak completions and their extension property, …)"; the extension property and the other facts of its clause (a) are cited at the AdicSpacesPartIV Layer F1 section that AbelianDualityAndLiftingPartII §1.1(a) takes them from. (i): filed Jouanolou's device as "TransferToTheTorus §2, Addition (4)(ii), at SchemeAndStackFoundations §4.1". TransferToTheTorus is a filing with no design and is not in the merge order, so the board placed the device as this roadmap's own supplier addition, and the citation follows it to SchemeAndStackFoundations §4.27. Filed "AbelianDualityAndLiftingPartII §5(d)" is §3.5(d). Statuses (f) T1 and the rest T2 carried |
| §3 Homomorphisms of fibres, universal lifts, coordinates and the two maps, (a)–(i) | 2.3(a)–(i) | reworded. Filed "ADL §1, Addition 8" follows to the section on tangent modules at the end of SchemeAndStackFoundations Layer 3, where AbelianDualityAndLifting's pull request places it (§3.15 at its head). Filed "NeronModelsAndHeights §1 (addition (A3))" follows to the section on the Lie bundle at the end of NeronModelsAndSemistableAbelianVarieties Layer 1 (§1.13 at its head). The AbelianSchemesAndArithmeticModuli §A4.2 comparison is the same. Statuses carried ((h)'s definition, (i)'s characterisation and `pc∘ṽ = 0` T1, the rest T2). In this port only the lines of needs changed form (ids restored) |
| §4 The Artin–Schreier sequence, headline (1)–(4), (a)–(h), "Known", "Nearest text", manuscript contacts | headline and (a), (b), (d)–(h) of 3.4; (c) moved to 1.5; "Known" as the Comparison of 3.4(d) and 1.5; "Nearest text" and the contacts in 3.4 | headline same, reworded. Status "T2 given the class of ADL §5(c)" is carried as "T2 given the class of AbelianDualityAndLifting §3.5(c)", with the collection's instance taking that class as its one argument. (c) moved, same statement. SchemeAndStackFoundations §2.9 carried as filed, with the group scheme `𝔸ⁿ_R` named beside it (RT round 1) |
| "Owned elsewhere" paragraph of the statement | `## Scope and ownership` | **corrected: RT-CrystalsAndSyntomicWindows~1a/F01 and ~1a/F02**. The extension property is cited at the AdicSpacesPartIV Layer F1 section. SchemeAndStackFoundations §2.9 is cited for the sheaf `𝔾_a`, with the group scheme from the libraries |
| "Why it matters" end goal | `**Summary.**` first two sentences | carried in the README's own words: DivisorClassesOnSurfacesOverFiniteFields, the primary-part input, and the chain through the later parts and FunctionFieldLeadingTerms (the consumer named by the downstream text) |

## Beyond the filed text

- 1.2(j): lifting points of smooth quasi-projective schemes along every henselian pair, with its route.
- 1.6 as a section of its own (the filed text used it inside the route of §1(c)), stated for every subring `C` and
  every natural number `p`.
- 3.7: the Artin–Schreier sequence for `E(A)` over every base of characteristic `p`, with its route and Checks.
- The Gröbner route of 1.5.
- The universe convention.
- Most Checks.
- The supplier addition SchemeAndStackFoundations §4.27, Jouanolou's device in Thomason's form, sourced to
  Jou73, Lemme 1.5 and Asok09, Proposition 4.3 and Remark 4.4.
- In this port: the citation of Tau Ceti `Derivation.liftAdicCompletion` and `Derivation.eq_liftAdicCompletion` and
  Mathlib `AdicCompletion.isAdicComplete` in 1.1(h), 1.6, Scope and ownership and the supplier contracts.

## Doubts about the filed text

- §2(i) says "… smooth and quasi-projective, in particular an abelian scheme". This is true for the projective
  abelian schemes of AbelianDualityAndLiftingPartII §1.2(c), which is the meaning the README's Conventions fix for
  1.2(i), (j), 2.3 and 3.4. It is false for an abelian scheme in Tau Ceti's sense (no ample line bundle in the data):
  a first-order deformation over `ℂ[ε]` of an abelian surface with Néron–Severi group `ℤ·[L]`, along which `L` does
  not lift, is an abelian scheme over an affine base that is not quasi-projective. The filed wording stays, read
  through the convention.
- The filed citation "TransferToTheTorus §2, Addition (4)(ii), at SchemeAndStackFoundations §4.1" could not be
  opened. TransferToTheTorus exists on the board only as a filing, with no design. The citation follows the text to
  SchemeAndStackFoundations §4.27, as recorded above.
- The filed statuses "Lean accepts a proof, by the repository's own account", for the headline given the class of
  ADL §5(c) and for the T2 sections, rest on OAI26lib (github.com/openai/math at commit 25d68c0). I did not open or
  build that development in this port, and the statuses stay as filed. The package's reviews read it as text and did
  not build it either.


Pull request: #9840 (roadmap/crystals-and-syntomic-windows at fb184d9)
