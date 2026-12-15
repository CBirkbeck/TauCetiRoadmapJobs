# Review of FunctionFieldArithmetic (pull request #6292 at 996d153)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 491 changed lines since `c50442c`. The folder is the one the previous review read (it had no finding); the statements, routes and Checks of the new §§1.3, 4.11, 5.7a, 6.10 and 6.11 were recomputed and hold, every supplier citation they make resolves and says what is used, the new needs of §§6.4 and 7.1 create no cycle, and no layer or item of the README on main is removed or renumbered. Five small corrections remain from the previous review, none of them taken up at this head (no source locators in the new sections, a general unimodularity lemma of AdelicAlgebraicGroups re-derived in §6.10, a pinned conductor declaration not named, a new supplier the description omits, a wrong lemma name in untouched §5.1), and two format notes; none blocks, and nothing is left for a human to decide.

## C01 — The five new sections cite no source, although two of their statements are in texts the roadmap already cites

Every other section of this README gives locators; §§1.3, 4.11, 5.7a, 6.10 and 6.11 cite only supplier sections, so a reader cannot tell which paper fixes their definitions and normalisations. The routes are complete, so no result is unsupported. Two locators I checked could be added as they stand:

- relativeParabolic_basic (§6.11): Morris I, §3.7, Lemma (i), p. 101, states that the image of `P₂ ∩ P₁` in `M₁` is a parabolic subgroup of `M₁` whose unipotent radical is the image of `N₂ ∩ P₁`.
- the identity `L_n(s) = ∏_{i=1}^{n} L_∅(η^i, q^(−i−2s))` in §5.7a's last paragraph: Feng–Yun–Zhang, §2.6, p. 13, define `L_n(s)` as `∏_{i=1}^{n} L(i + 2s, η^i)`.

For §1.3 (CM fields relative to `x`, generalized CM types of weight `d`) and for the definition of a Hecke character in §4.11, please cite the paper the definitions were taken from (see the question below).

## C02 — The unimodularity bullet of §6.10 re-derives a general lemma of AdelicAlgebraicGroups §2.3 instead of citing it

In automorphicQuotient_basic, the bullet beginning "`U_P(𝔸)` is unimodular and conjugation by every `γ ∈ P(K)` preserves its Haar measures" (lines 2784–2792) builds a Borel fundamental domain from translates of `W` and deduces that the modular character is trivial. AdelicAlgebraicGroups §2.3, on main, states both steps for every second countable locally compact Hausdorff group: *Borel fundamental domains for countable discrete subgroups* and *finite-covolume-unimodular*. They are not number-field statements, although the Scope sentence at lines 3854–3855 ("which AdelicAlgebraicGroups §2.3 states over number fields", true of the quotients) will keep a reader from looking there.

The smallest repair would cite AdelicAlgebraicGroups §2.3 (*finite-covolume-unimodular*, with `T = U_P(𝔸)` and `Λ = U_P(K)`) for the unimodularity, keep only the conjugation step (`γ` normalises `U_P(K)`, so `γDγ⁻¹` is again a fundamental domain, of the same measure), and add §2.3 to the *Needs* line.

## C03 — For complex Hecke characters, the local conductor exponent of §4.11 is a pinned Tau Ceti declaration that the section does not name

§4.11 defines `c_v(χ)` as the least `j ≥ 0` with `χ_v` trivial on `U_v^j` (lines 1656–1658). For `R = ℂ` this is `TauCeti.ClassFieldTheory.characterConductorExp` applied to `χ_v` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean`), which ClassFieldTheory §7.2, cited by this section, already uses for the norm character. The section's general `R` (discrete fields, finite extensions of `ℚ_ℓ`) goes beyond that declaration, so the definition stays. One clause naming the declaration for `R = ℂ`, with an entry under *From Tau Ceti*, would let an implementer reuse it.

## C04 — The description does not say that FunctionFieldArithmetic gains ReductiveGroups as a supplier

The head adds `### From TauCetiRoadmap.ReductiveGroups` (line 4228): §§6.10–6.11 use ReductiveGroups §§3.3 and 7.3, and §6.10 three Tau Ceti declarations for the centre and `G/Z`. The README at the merge base cites ReductiveGroups nowhere. The description's paragraph on this roadmap reads "§6.4 used an invariant volume modulo Z(𝔸) that nothing defined; it now needs §6.10. §7.1 takes its quadratic character from §4.11 and needs it", and its Bookkeeping sentence counts "three contracts" without naming them. Would add to the FunctionFieldArithmetic paragraph: "§§6.10 and 6.11 make ReductiveGroups (§§3.3 and 7.3) a new supplier of this roadmap, with a new contract, and §6.10 uses Tau Ceti's `centerDefiningIdeal`, `isNormal_centerDefiningIdeal` and `HopfIdeal.IsNormal.finiteType_coinvariants`."

## C05 — Untouched text: README §5.1 names a Tau Ceti lemma that does not exist at the pin

§5.1 (lines 1792 and 1824) cites `TauCeti.Divisor.finite_setOf_isEffective_degree_le` for the finiteness of the effective divisors of bounded degree. The pinned Tau Ceti has no declaration of that name; the lemma is `TauCeti.Divisor.finite_setOf_nonneg_degree_le` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`). This pull request does not touch §5.1, so the rename belongs in a separate pull request.

## N01 — `J_F` names two different objects

In §1.3 (line 395) `J_F` is the set of embeddings `Hom_{k(x)}(F, Ω)`; in §4.11 (line 1649) and §5.7a (line 2116) it is the idele group. Would rename one, for instance `Emb(F)` for the embeddings.

## N02 — Two *Needs* lines omit sections that only their Checks use

§5.7a's third Check uses §5.5, and §6.10's Checks use §0.2 and §AL.0.6.1. Would list them, marked as used by the Checks only.

## Questions for the author

- Which paper are the definitions of §1.3 taken from, and does it also count a totally real `F` as a CM field with `F⁺ = F`, as cmType_basic does? The section cites no source, so the convention could not be compared.

## Verified sound

The previous review (at 17bb72a) had no finding. Its small corrections C01–C05 and notes N01–N02 are not repaired: the folder's text is identical at this head. They are restated above under the same numbers.

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 cmType_basic: `#J_L = [L:k(x)]`, orbits ↔ places over ∞, size `e_w f_w` | `y^(q−1) = x`; `y² = 1 + 1/x` | `L ⊗ k((1/x)) = ∏ L_w`, `L_w` separable: one orbit of size `q−1`; two orbits of size 1 | holds | none |
| 1.3 `F⁺` exists; totally real ⇒ CM; `ρ(F⁺) = F⁺` | `F = k(x)`; `y² = 1+1/x`, q odd | Hensel: `1+1/x` a square in `k((1/x))`, not in `k(x)`; `F⁺ = F`; type `(1,1)` | holds | none |
| 1.3 two actions and their laws | formal | `(τ₁(τ₂Φ))(σ) = Φ(τ₂⁻¹τ₁⁻¹σ)`; `(Φ^ρ)^ρ′(σ) = Φ(σ(ρρ′)⁻¹)`; fibre sums stay `d` | holds | none |
| 1.3 Check 1, weight-two count | `q = 3, 5` | multisets of size 2 from `q−1` elements: `q(q−1)/2` = 3, 10; `e = q−1` forces every intermediate field ramified | holds | none |
| 1.3 Check 4, actions differ | `q = 2, 5`; `y³ = x` | `3 ∤ q−1`, `ζ ∉ k(y)`: `Aut(F/k(x)) = 1`; `Y³ − x` irreducible: 3 roots conjugate | holds | none |
| 4.11 finite ramification, `c_v` exists | `R = ℂ`; discrete; `R ⊇ ℚ_ℓ` | pro-`p` `∏U_v^1` into torsion-free pro-`ℓ`: trivial; torsion `⊕κ_vˣ` dense, killed off a finite `S`; `ℓ = p` fails (`ℤ_p^ℕ → ℤ_p`) | holds, `ℓ ≠ p` needed | none |
| 4.11 `χ = χ₀·z^deg`; unitary ⇔ `|z| = 1` | `z = χ(a)`, `deg a = 1` | `χ₀(a) = 1`; `χ₀` factors through finite `C_m/⟨a⟩`; `|χ| = |z|^deg` | holds for all three `R` | none |
| 4.11 quadraticCharacter_reciprocity | field `E`; `F × F`; char 2 | `E_v` field ⇔ one `w ∣ v`; unit idele off ramified places is a norm; kernel index 2; split algebra: 1 | holds | none |
| 4.11 Check, constant extension | `E = F ⊗ 𝔽_{q²}` | inert ⇔ `d_v` odd; `∏_{d_v odd}(−1)^{ord_v x_v} = (−1)^{Σ d_v ord_v} = (−1)^{deg x}` | holds | none |
| 4.11 Check, `F(√t)/𝔽_q(t)` at the idele `t` | `q = 3, 5` | `−t = N(√t)`; `η_0(t) = η_∞(t) = (−1)^((q−1)/2)` = −1, 1; product 1 both times | holds | none |
| 5.7a heckeLSeries_basic | twist by `z^deg` | factor `(1 − χ(ϖ_v) z^{d_v} T^{d_v})⁻¹` on both sides (valuation degree, `deg ϖ_v = d_v`) | holds | none |
| 5.7a Dirichlet `χ̃` | `P` monic, `P ∤ g` | `ϖ_P = P·(P⁻¹ϖ_P)`: `χ_∞(P)⁻¹χ(P)`, `χ_∞(P) = 1` as `P ∈ t^d(1+𝔭_∞)`; on `𝔽_qˣ`: `χ(c)χ(c)⁻¹ = 1` | holds | none |
| 5.7a Checks | `g = 1`; `q = 3, g = t`; constant `η` | `Σ q^nT^n = 1/(1−qT) = ζ·(1−T)`; `χ(1)+χ(2) = 0`, `L = 1`; `(1+T^d)⁻¹ = (1−T^d)/(1−T^{2d})` | hold | none |
| 5.7a against §7.6 `L_n(s)` | §7.5 local factor | `∏_v∏_i (1 − η(π_v)^i q_v^{−i−2s})⁻¹` = `∏_i L_∅(η^i, q^{−i−2s})`; FYZ §2.6 the same | holds | C01 |
| 6.10 `[G]^1`, closed `P(K)U_P(𝔸)`, unimodularity | `𝔾_m`, `GL_n` | preimage of discrete `M_P(K)`; modulus of `γu` on open normal `U_P(𝔸)`: 1·1; scalar `a·1_n`: fibre `n` | holds | none |
| 6.10 `U_P(𝔸)` unimodular | `T = U_P(𝔸)`, `Λ = U_P(K)` | AdelicAlgebraicGroups §2.3 gives `Δ = 1` directly | true, re-derived | C02 |
| 6.10 `G(K)Z(𝔸)` closed, unimodular | `G → G/Z` | kernel on `𝔸`-points `Z(𝔸)`; preimage of discrete image of `G(K)`; open central subgroup ⇒ `Δ = 1` | holds | none |
| 6.10 Check, left modulus on `X_P` | `GL₂`, `B`, `z = diag(a,1)`, `deg a = 1` | `dh = δ(z) d(z⁻¹hz)` gives factor `δ_B(z) = |a/b| = q^{deg b − deg a} = q^{−1}`; rational `z`: 1 | holds | none |
| 6.11 relativeParabolic_basic | `GL₃`, `P = (2,1)`, `Q = B` | `U_P ⊆ U_B`; `B ∩ M_P` Borel of `GL₂ × GL₁`; Morris I §3.7 Lemma (i) | holds | C01 |
| 6.11 `C_{P,Q}φ` on `X_Q`; transitivity | `γ ∈ Q(K)`; `Q′ ⊆ Q ⊆ P` | conjugation preserves the mass-one measure; stages: masses 1·1 = 1 | holds | none |
| 6.11 Checks | `SL₂`, `B`; anisotropic `G`; `GL₃` | `C_{G,B}1 = 1`; no `Q ⊊ B`; proper parabolics of `GL₂×GL₁` are Borels | hold | none |
| 6.4 new need §6.10 | needs graph | §6.10 needs §§0.1, 6.1, 6.3; none needs §6.4 | no cycle | none |
| 7.1 `η` from §4.11 | `F × F`; inert place | `η = 1`, `C_{F′} = C_F × C_F` restricted diagonally; inert `η(ϖ_v) = −1` | consistent | none |
| 4.11 `c_v` for `R = ℂ` | `χ_v : F_vˣ → ℂˣ` | least `j` with `U_v^j ≤ ker χ_v` = `characterConductorExp` | same object | C03 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AlgebraicCurves §5.7 | yes | yes | local components and completions |
| 1.3 | AlgebraicCurves §6.1 | yes | yes | places above a place, `e`, `f` |
| 1.3 | AlgebraicCurves §6.3 | yes | yes | fundamental identity |
| 4.11 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | ideles, `C_F`, degree, compact degree-zero classes, `C_F ≅ ker(deg) × ℤ`; class formation with norms, reciprocity compatible with local reciprocity, open norm groups |
| 4.11 | ClassFieldTheory §7.2 (added by this pull request) | yes | yes | norm character in either characteristic, kernel, Artin reading, conductor, unramified values |
| 4.11 | AlgebraicCurves §§5.7, 6.1 | yes | yes | completions, places of `E` above `v` |
| 4.11 | AlgebraicCurves §§7.1–7.2 | yes | yes | different divisor finite; Dedekind's theorem |
| 5.7a | AlgebraicCurves Layer 1 | yes | yes | places of `𝔽_q(t)` |
| 5.7a | AlgebraicCurves Layer 5 | yes | yes | finitely many places of each degree |
| 6.4 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | unchanged citation; §6.10 added beside it |
| 6.4 | ReductiveGroupsPartII RG2.3–RG2.4 | yes | yes for the local Iwasawa decomposition (RG2.4.4) | unchanged from main; the global parabolics come from ReductiveGroups §7.3 through §6.10 |
| 6.10 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | degree vanishes on `Fˣ` |
| 6.10 | ReductiveGroups §3.3 | yes | yes | normal closed subgroup is the kernel of an affine quotient |
| 6.10 | ReductiveGroups §7.3 | yes | yes | parabolics, `k`-unipotent radical, Levi `P = L ⋉ U` |
| 6.10 | ReductiveGroupsPartII §RG2.4.4 | yes | yes | unimodularity of `G(E)` |
| 6.10 | AdelicAlgebraicGroups §1.5 | yes | yes | modular character trivial on compact subgroups |
| 6.10 | AnalyticNumberTheoryPartII §5.3k | yes | yes | quotient measure, scaling `c⁻¹`, stages, second countable hypothesis |
| 6.11 | ReductiveGroups §7.3 | yes | yes | as above |
| 6.11 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | *Curve additive analysis* |
| 7.1 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | unchanged citation |
| 7.1 | SchemeAndStackFoundations §§2.11, 3.6 | yes | yes | unchanged citation |

- Source locators checked against the text: Morris I §3.7 Lemma (printed p. 101), §§4.1–4.4 (p. 101) and Corollary 4.7 (p. 103), which is the finite volume modulo `Z(𝔸)` that §6.4 now measures through §6.10; Feng–Yun–Zhang §2.6 (p. 13) and Theorem 2.8 (p. 14). Of the sampled targets, 1.3 and 6.10 are new and cite no source (C01), 6.4 and 7.6 are the ones the change rewires or cites, and the others lie in untouched text the change does not affect.
- Library declarations opened at the pins: `TauCeti.CommHopfAlgCat.centerDefiningIdeal` (`TauCeti/Algebra/AlgebraicGroup/Center/Basic.lean`), `isNormal_centerDefiningIdeal`, `TauCeti.HopfIdeal.IsNormal.finiteType_coinvariants`, `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv`, `TauCeti.ClassFieldTheory.characterConductorExp`, `TauCeti.Divisor.finite_setOf_nonneg_degree_le` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`); Mathlib `spectralNorm_unique_field_norm_ext` (`Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`). The pinned Tau Ceti has number-field `Grossencharacter` only: no function-field Hecke character, CM type relative to ∞ or relative constant term.
- Cross-roadmap citations resolved: the 21 supplier citations above, and the comparison sections ShimuraVarieties §5.1, ComplexMultiplicationAndExplicitReciprocity §1.2, PELModuli §M0.25, DrinfeldModulesAndTModulesPartII §0.0, GlobalNumberFields Layer 9 (Completed), ClassFieldTheory §11.3, FunctionFieldArithmeticPartII §10.14 (which at this head cites §4.11 back as a comparison, not a need of §4.11), LFunctions §6.5, AnalyticNumberTheoryPartI §2.3a, AdelicAlgebraicGroups §2.3, AutomorphicSpectralTheoryPartII §2.1, AutomorphicSpectralTheory §1.10a, ArithmeticLocallySymmetricSpaces §ALS.F.6, AutomorphicFormsOnReductiveGroups §4.1 and AutomorphicBundles §11.2: all exist.
- Record kept: 0 headings removed, 6 added (five sections, one contract); the 34 deleted lines are rewraps and extensions of the build guide, Dependencies, Scope and contracts; no layer id changed.
- Dependency check: `depcheck: 27 roadmaps, 128 edges, 0 problem(s)`. No file outside the pull request's own folders changed.
- Elaboration: `lake env lean TauCetiRoadmap/FunctionFieldArithmetic/Suggested.lean` exits 0 with 16 `declaration uses sorry` warnings and nothing else. The pull request does not change `Suggested.lean`, and the five new sections are definitions with basic properties, not headline theorems, so no declaration is owed.
- Downstream use (change only): §§7.1 and 7.6 with the quadratic character and `L_n(s)`, 3 clauses: `η` → §4.11 (trivial for `F × F`); `C_{F′}` and restriction to `C_F` → §4.11; `L_n(s)` → §7.5 local factors, rewritten by §5.7a.

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors and GlobalFields; nothing shared. GlobalFields leaves Hecke characters, ray class groups and class field theory to other roadmaps; AutomorphicLFunctionsAndLocalFactors owns the finite-order rank-one dictionaries (§§AL.3.10.2, AL.3.10.4), which §4.11 reaches through §§4.5 and 4.10; AlgebraicCurves owns places, completions and the fundamental identity, consumed by §§1.3 and 4.11. The one other open pull request changing this folder is a metadata change whose head merges cleanly with this one.

Source independence: changed passages only; 6 passages compared with 2 sources (Feng–Yun–Zhang §2.6 and Theorem 2.8 against §5.7a's last paragraph and §7.6; Morris I §3.7 and §§4.1–4.7 against §6.11's route, §6.10's quotients and §6.4's changed need), none shared beyond forced formulas; the new sections cite no source; largest share of the README's locators Feng–Yun–Zhang, unchanged by this diff; arrangement not compared (no layer added, removed or reordered).

Research link: the overview's targets include Harder's finiteness theorem for cusp forms (Layer 6) and Feng–Yun–Zhang's 2021 formula for the nonsingular Fourier coefficients of unitary Siegel–Eisenstein series (Layer 7, their Theorem 2.8). §§4.11 and 5.7a supply that formula's quadratic character and `L_n(s)`; §§6.10–6.11 the quotients Harder's theorem is stated on. Rests on the README overview and FYZ §2.6.

## Not verifiable

- The source of §1.3's definitions: the README cites none, so the convention that totally real fields are CM could not be compared with a paper (asked above).

Automatic checks set aside as false positives: the rule against TeX-only syntax outside code flagged the display `Σ_{f ∈ A monic, (f, g) = 1} …` of §5.7a (line 2121), which stands inside a fenced `text` block nested in a list item, so it is code and not prose.

## Source issues

- none

## For the human reviewers

- none
