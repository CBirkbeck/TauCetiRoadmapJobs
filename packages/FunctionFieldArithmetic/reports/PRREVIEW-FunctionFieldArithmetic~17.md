# Review of FunctionFieldArithmetic (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 491 changed lines since `c50442c`. The statements and Checks of the new §§1.3, 4.11, 5.7a, 6.10 and 6.11 hold, every supplier citation they make says what is used, and the rewired needs of §§6.4 and 7.1 create no cycle; no layer or item of the README on main is removed or renumbered. What remains is five small corrections (no source locators in the new sections, a general unimodularity lemma of AdelicAlgebraicGroups re-derived in §6.10, a pinned conductor declaration not named, a new supplier the description omits, a missing lemma name in untouched §5.1) and two format notes, none blocking.

## C01 — The five new sections cite no source, although two of their statements are in texts the roadmap already cites

The other sections of this README give locators throughout. §§1.3, 4.11, 5.7a, 6.10 and 6.11 cite only supplier sections, so a reader cannot tell which paper fixes their definitions and normalisations. The routes are complete, so no result here is unsupported. Two locators I checked could be added as they stand:

- relativeParabolic_basic (§6.11): Morris I, §3.7, Lemma (i), p. 101, states that the image of `P₂ ∩ P₁` in `M₁` is a parabolic subgroup of `M₁` whose unipotent radical is the image of `N₂ ∩ P₁`.
- the identity `L_n(s) = ∏_{i=1}^{n} L_∅(η^i, q^(−i−2s))` in §5.7a's last paragraph: Feng–Yun–Zhang, §2.6, p. 13, define `L_n(s)` as `∏_{i=1}^{n} L(i + 2s, η^i)`.

For §1.3 (CM fields relative to `x` and generalized CM types of weight `d`) and for the definition of a Hecke character in §4.11, please cite the paper the definitions were taken from (see the question below).

## C02 — The unimodularity bullet of §6.10 re-derives a general lemma of AdelicAlgebraicGroups §2.3 instead of citing it

In automorphicQuotient_basic, the bullet beginning "`U_P(𝔸)` is unimodular and conjugation by every `γ ∈ P(K)` preserves its Haar measures" (lines 2784–2792) builds a Borel fundamental domain from translates of `W` and argues from it that the modular character is trivial. AdelicAlgebraicGroups §2.3, on main, already states both steps for every second countable locally compact Hausdorff group: *Borel fundamental domains for countable discrete subgroups*, and *finite-covolume-unimodular*, which says that a discrete subgroup with compact quotient forces unimodularity. They are not number-field statements. The Scope sentence at line 3854 says that AdelicAlgebraicGroups §2.3 states the quotients "over number fields". That is true of the quotients, but a reader of it will not look in §2.3 for these two general lemmas.

The smallest repair would cite AdelicAlgebraicGroups §2.3 (*finite-covolume-unimodular*, with `T = U_P(𝔸)` and `Λ = U_P(K)`) for the unimodularity, keep only the conjugation step (`γ` normalises `U_P(K)`, so `γDγ⁻¹` is again a fundamental domain of the same measure), and add §2.3 to the *Needs* line.

## C03 — For complex Hecke characters, the local conductor exponent of §4.11 is a pinned Tau Ceti declaration that the section does not name

§4.11 defines `c_v(χ)` as the least `j ≥ 0` with `χ_v` trivial on `U_v^j` (lines 1656–1658). For `R = ℂ` this is exactly `TauCeti.ClassFieldTheory.characterConductorExp` applied to `χ_v` (`TauCeti/NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean`). That declaration is defined for a continuous `χ : Kˣ →ₜ* ℂˣ` on a nonarchimedean local field, with `U(K,0) = O_Kˣ`, and is attained by `unitFiltration_characterConductorExp_le_ker`. The section's general `R` (discrete fields, finite extensions of `ℚ_ℓ`) goes beyond it, so the definition stays. One clause naming the declaration for `R = ℂ`, plus an entry under *From Tau Ceti*, would let an implementer reuse it.

## C04 — The description does not say that FunctionFieldArithmetic gains ReductiveGroups as a supplier

The head adds `### From TauCetiRoadmap.ReductiveGroups` (line 4228): §§6.10–6.11 use ReductiveGroups §§3.3 and 7.3, and §6.10 also uses three Tau Ceti declarations for the centre and `G/Z`. The merge-base README cites ReductiveGroups nowhere. The description's paragraph on this roadmap says only that "§6.4 … now needs §6.10" and that §7.1 needs §4.11. Its Bookkeeping line mentions "two contracts" without naming them. Would add to the FunctionFieldArithmetic paragraph: "§§6.10 and 6.11 make ReductiveGroups (§§3.3 and 7.3) a new supplier of this roadmap, with a new contract, and §6.10 uses Tau Ceti's `centerDefiningIdeal`, `isNormal_centerDefiningIdeal` and `HopfIdeal.IsNormal.finiteType_coinvariants`."

## C05 — Untouched text: README §5.1 names a Tau Ceti lemma that does not exist at the pin

§5.1 (lines 1792 and 1824) cites `TauCeti.Divisor.finite_setOf_isEffective_degree_le` for the finiteness of effective divisors of bounded degree. The pinned Tau Ceti has no declaration of that name. The lemma is `TauCeti.Divisor.finite_setOf_nonneg_degree_le` (`TauCeti/FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean`). The pin also has `TauCeti.effectiveDivisorCount`, `TauCeti.placeCount`, `TauCeti.pointCount` and `TauCeti.zetaSeries` (`TauCeti/FieldTheory/FunctionField/Zeta/Basic.lean`), which realise §5.1's definitions and could go on an *In Tau Ceti:* line. This pull request does not touch §5.1, so this belongs in a separate pull request.

## N01 — `J_F` names two different objects

In §1.3 (line 395), `J_F` is the set of embeddings `Hom_{k(x)}(F, Ω)`. In §4.11 (line 1649) and §5.7a (line 2116) it is the idele group. Would rename one of them, for instance `Σ_F` or `Emb(F)` for the embeddings.

## N02 — Two *Needs* lines omit sections that only their Checks use

§5.7a's third Check uses §5.5 (line 2146), and §6.10's Checks use §0.2 and §AL.0.6.1. Would list them, marked as used by the Checks only.

## Questions for the author

- Which paper are the definitions of §1.3 taken from, and does that paper also count a totally real `F` as a CM field with `F⁺ = F`, as cmType_basic does? The section cites no source, so I could not compare the convention.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 cmType_basic: `#J_L = [L:k(x)]`, orbits ↔ places over ∞, orbit size `e_w f_w` | `L⊗K_∞ = ∏ L_w`; `y^(q−1)=x` | one orbit of size `q−1 = e`; `y²=1+1/x`: two orbits of size 1 | holds | none |
| 1.3 totally real ⇔ ∞ splits; composita; totally real ⇒ CM | `F=k(x)`, `y²=1+1/x` (q odd) | Hensel: `1+1/x` square in `k((1/x))`; `F⁺=F`; type `(1,1)` | holds | none |
| 1.3 two actions, `(τΦ)^ρ = τ(Φ^ρ)`, `(Φ^ρ)^ρ′ = Φ^{ρρ′}` | formal check | both sides `Φ(τ⁻¹∘σ∘ρ⁻¹)`; `Φ(σ∘(ρρ′)⁻¹)` both ways | holds | none |
| 1.3 Check 1, weight-two count | `q=3`, `q=5` | multisets of size 2 from `q−1`: `C(q,2)`; q=3: 3 types, q=5: 10 | holds | none |
| 1.3 Check 4, actions differ | `q=2,5,8`; `y³=x` | `3∤q−1` so `ζ∉k(y)`; `Aut(F/k(x))=1`; `Gal` transitive on 3 roots | holds | none |
| 4.11 finite ramification and `c_v` exist | `R=ℂ`; `R ⊇ ℚ_ℓ`, `ℓ≠p`; discrete `R` | pro-`p` `U_v^1` → torsion-free pro-`ℓ` is trivial; torsion `κ_vˣ` killed | holds; `ℓ≠p` needed | none |
| 4.11 `χ = χ₀·z^deg`, unitary ⇔ `|z|=1` | `z=χ(a)`, `deg a = 1` | `χ₀(a)=1`, `χ₀` on compact `C⁰` finite image; `|χ|=|z|^deg` | holds | none |
| 4.11 Check: constant extension | `E=F⊗𝔽_{q²}` | `E_v` split ⇔ `2∣d_v`; `∏_{d_v odd}(−1)^{ord_v} = (−1)^{deg x}` | holds | none |
| 4.11 Check: `F(√t)/𝔽_q(t)` at principal idele `t` | `q=3,5` | `η_0(t)=η_∞(t)=(−1)^((q−1)/2)`; product `1`; `𝔣=[0]+[∞]` | holds | none |
| 4.11 quadratic character unramified ⇔ `E_v` unramified | `p=2` Artin–Schreier, tame `p` odd | CFT §7.2 conductor: trivial on `U^0` ⇔ exponent `0` ⇔ unramified | holds | none |
| 5.7a heckeLSeries_basic (divisor sum, `S⊆S′`, twist) | `χ·z^deg` | factor `(1−χ(ϖ_v)z^{d_v}T^{d_v})⁻¹` = `L_S(χ,zT)` factor | holds | none |
| 5.7a Dirichlet `χ̃`: well defined, `χ̃(ϖ_P)=χ(P)` | `P` monic, `P∤g` | `ϖ_P = P·(P⁻¹ϖ_P)`; `χ_∞(P)=1` since `P∈t^d(1+𝔭_∞)`; `𝔽_qˣ` factors cancel | holds | none |
| 5.7a Checks | `g=1`; `q=3,g=t`; constant `η` | `1/(1−qT) = ζ(1−T)`; `χ(1)+χ(2)=0`, `L=1`; `(1+T^d)⁻¹ = (1−T^d)/(1−T^{2d})` | hold | none |
| 5.7a vs §7.6 `L_n(s)` | §7.5 local factor | `∏_v∏_i(1−η^i(ϖ_v)q_v^{−i−2s})⁻¹ = ∏_i L_∅(η^i,q^{−i−2s})`; FYZ §2.6 same | holds | none |
| 6.10 `[G]^1` open-closed; `P(K)U_P(𝔸)` closed, unimodular | `𝔾_m`, `GL_n` | `deg∘χ` locally constant; `γu` modulus `1·1`; `GL_n` fibre over `n` for `a·1_n` | holds | none |
| 6.10 `G(K)Z(𝔸)` closed, `Z(𝔸)` open central | `G→G/Z` (RG §3.3) | preimage of discrete image of `G(K)`; kernel `Z(𝔸)` | holds | none |
| 6.10 Check: left `Z_P(𝔸)`-modulus | `GL₂`, `B`, `z=diag(a,1)`, `deg a=1` | `δ_B = |a/b| = q^{deg b − deg a} = q^{−1}`; `z∈Z_P(K)`: 1 | holds | none |
| 6.10 U_P(𝔸) unimodular (C02) | `T=U_P(𝔸)`, `Λ=U_P(K)` | AAG §2.3 finite-covolume-unimodular gives `Δ=1` directly | true, re-derived | C02 |
| 6.11 relativeParabolic_basic | `GL₃`, `P=(2,1)`, `Q=B` | `U_P⊆U_B`; image of `B` = Borel of `GL₂×GL₁`; Morris I §3.7 Lemma | holds | none |
| 6.11 `C_{Q,Q′}∘C_{P,Q}=C_{P,Q′}` | chain `U_P⊆U_Q⊆U_{Q′}` | fibre `U_Q(K)U_P(𝔸)∖U_Q(𝔸)`, masses `1·1=1` | holds | none |
| 6.11 Checks | `SL₂`, `B`; anisotropic `G` | `C_{G,B}1 = 1`; `B` minimal so no `Q⊊B`; `P=G` only parabolic | hold | none |
| 6.4 new need §6.10 | needs graph | §6.10 → §§0.1, 6.1, 6.3; no path back to §6.4 | no cycle | none |
| 7.1 `η` from §4.11 | split, constant, connected cover | `F×F`: `η=1`, `(χ₀,χ₀⁻¹)` restricts to `1`; inert `−1` matches §7.1 evaluation | consistent | none |
| 4.11 `c_v` for `R=ℂ` (C03) | `χ_v : F_vˣ→ℂˣ` | `sInf{n : U(K,n) ≤ ker χ}` = least `j` of §4.11 | same object | C03 |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | AlgebraicCurves §5.7 | yes | yes | completions with valuation, residue field; Check `k((X))` |
| 1.3 | AlgebraicCurves §6.1 | yes | yes | places over a place, `e`, `f` |
| 1.3 | AlgebraicCurves §6.3 | yes | yes | `Σ e f = [F′:F]`, pinned |
| 4.11 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | ideles, `C_F`, degree, compact `C⁰`, `C_F ≅ ker × ℤ`, class formation, reciprocity with local compatibility, open norm groups |
| 4.11 | ClassFieldTheory §7.2 (added by this PR) | yes | yes | norm character, kernel, Artin reading, conductor, unramified values |
| 4.11 | AlgebraicCurves §§5.7, 6.1 | yes | yes | completions, places of `E` above `v` |
| 4.11 | AlgebraicCurves §§7.1–7.2 | yes | yes | finite support of the different; `d=0` ⇔ unramified |
| 5.7a | AlgebraicCurves Layer 1 | yes | yes | places of `𝔽_q(t)` |
| 5.7a | AlgebraicCurves Layer 5 | yes | yes | finitely many places of each bounded degree |
| 6.4 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | degree-zero idele classes compact, `C_F ≅ ker(deg) × ℤ`; citation unchanged, §6.10 added beside it |
| 6.4 | ReductiveGroupsPartII RG2.3–RG2.4 | yes | partly | local Iwasawa decomposition at a special point is RG2.4.4 *iwasawa-decomposition*; RG2 works over a henselian discretely valued field, so the global relative roots and minimal rational parabolic come from ReductiveGroups §§7.2–7.3 (cited by §6.10); clause unchanged from main |
| 6.4 | ReductiveGroupsPartII Layer RG2.4 | yes | yes | Cartan and Iwasawa decompositions (RG2.4.4) for the compact-support argument; citation unchanged |
| 6.10 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | product formula for the degree |
| 6.10 | ReductiveGroups §3.3 | yes | yes | quotient by a normal closed subgroup with it as scheme kernel |
| 6.10 | ReductiveGroups §7.3 | yes | yes | parabolics, `k`-unipotent radical, Levi, `U(k)`-conjugacy |
| 6.10 | ReductiveGroupsPartII §RG2.4.4 | yes | yes | *iwasawa-integration-and-unimodularity*: `G(E)` unimodular |
| 6.10 | AdelicAlgebraicGroups §1.5 | yes | yes | modular character trivial on compact subgroups |
| 6.10 | AnalyticNumberTheoryPartII §5.3k | yes | yes | quotient measures, second countable LCH, stages |
| 6.11 | ReductiveGroups §7.3 | yes | yes | as above |
| 6.11 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes | compact rational unipotent quotients, integration in stages |
| 7.1 | ArithmeticGaloisDuality §R02.3.2 | yes | yes | unchanged citation |
| 7.1 | SchemeAndStackFoundations §§2.11, 3.6 | yes | yes | `hilbert90` for every scheme (with `X = Spec F` and inflation it gives the field Hilbert 90; Mathlib `groupCohomology.isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units`); §3.6 rational divisor classes; citation unchanged |

- Source locators checked against the text: FYZ §2.6 (definition of `L_n(s)`, p. 13) and Theorem 2.8 with (2.10)–(2.12), p. 14 (the §7.6 locator holds); Morris I §3.7 Lemma, p. 101, §§4.1–4.3, p. 101, and Corollary 4.7, p. 103 (the §6.4 locators hold, and 4.7 is the finite volume modulo `Z(𝔸)` that §6.4 now measures through §6.10); Conrad, *Geometric global class field theory*, §§2–3, pp. 1–4 (§4.5). Of the sampled targets, 4.5, 6.4 and 7.6 are the ones the change cites or rewires; the others lie in untouched, unaffected text and were not rechecked.
- Library declarations opened at the pins: `TauCeti.CommHopfAlgCat.centerDefiningIdeal` (`Algebra/AlgebraicGroup/Center/Basic.lean:302`), `isNormal_centerDefiningIdeal` (`Center/Quotient.lean:57`), `TauCeti.HopfIdeal.IsNormal.finiteType_coinvariants` (`HopfIdeal/Coinvariants/FiniteType.lean:44`, geometrically reduced, finite type), `IsDedekindDomain.HeightOneSpectrum.adicCompletionSemilocalEquiv` (`RingTheory/DedekindDomain/AdicValuation/Semilocal.lean:348`), `TauCeti.ClassFieldTheory.characterConductorExp` (`NumberTheory/ClassFieldTheory/Local/Conductor/Basic.lean:186`), `TauCeti.Divisor.finite_setOf_nonneg_degree_le` (`FieldTheory/FunctionField/RiemannRoch/ClassNumber.lean:82`), `TauCeti.zetaSeries` (`FieldTheory/FunctionField/Zeta/Basic.lean:100`); Mathlib `spectralNorm_unique_field_norm_ext` (`Analysis/Normed/Unbundled/SpectralNorm.lean:700`).
- Cross-roadmap citations resolved: 22 supplier citations (table above). The comparisons ShimuraVarieties §5.1 (reflex field via `σΦ=Φ`, primitivity via right stabiliser), ComplexMultiplicationAndExplicitReciprocity §1.2 (its *Embedding eigenspaces and lifted CM types*), PELModuli §M0.25, DrinfeldModulesAndTModulesPartII §0.0 (`C∞`), GlobalNumberFields Layer 9 (Completed; finite order ⇔ open kernel), FunctionFieldArithmeticPartII §10.14, LFunctions §6.5, AnalyticNumberTheoryPartI §2.3a, AdelicAlgebraicGroups §2.3, AutomorphicSpectralTheoryPartII §2.1, AutomorphicSpectralTheory §1.10a (Yu's `deg`), ArithmeticLocallySymmetricSpaces §ALS.F.6, AutomorphicFormsOnReductiveGroups §4.1 (`IsCuspidalFor(CT,v)`) and AutomorphicBundles §11.2 all exist and say what is attributed to them.
- Record kept: 0 headings removed, 6 added (five sections and one contract); the 34 deleted lines are rewraps and extensions of the build guide, Dependencies, Scope and contracts, with every old clause kept. No layer id changed.
- Dependency check: `depcheck: 24 roadmaps, 115 edges, 0 problem(s)`. No supplier of the new sections (ArithmeticGaloisDuality, ClassFieldTheory, AlgebraicCurves, ReductiveGroups, ReductiveGroupsPartII, AdelicAlgebraicGroups, AnalyticNumberTheoryPartII, AutomorphicLFunctionsAndLocalFactors) needs FunctionFieldArithmetic, so the whole-layer citations of the changed layers create no cycle. No file outside the pull request's own folders changed.
- Elaboration: `lake env lean TauCetiRoadmap/FunctionFieldArithmetic/Suggested.lean` exit 0, 16 `declaration uses sorry` warnings, nothing else. `Suggested.lean` is unchanged by the pull request (0 declarations added, removed or restated), and the five new sections add no headline theorem, so its signatures were not re-compared.
- Downstream use (change only): §7.1 and §7.6 with the quadratic character and `L_n(s)`, 3 clauses: `η` → §4.11 quadraticCharacter (trivial for `F × F`); `C_{F′}` and restriction to `C_F` → §4.11; `L_n(s)` → §7.5 local factors, rewritten by §5.7a (FYZ §2.6).

Overlap check: read AlgebraicCurves, AutomorphicLFunctionsAndLocalFactors and GlobalFields (the closest roadmaps; the only other open pull request changing this folder is a metadata change that merges cleanly). Nothing shared. GlobalFields excludes Hecke characters, `L`-functions and adelic groups. AutomorphicLFunctionsAndLocalFactors owns the finite-order rank-one character dictionaries (§§AL.3.10.2, AL.3.10.4), which §4.11 consumes through §§4.5 and 4.10. AlgebraicCurves owns places, completions and the fundamental identity, consumed by §§1.3 and 4.11. AutomorphicSpectralTheory §1.10a owns the `GL_n` function-field quotient measure, cited by §6.10 as its `GL_n` case. Neither the pinned Tau Ceti nor Mathlib has function-field Hecke characters, CM types relative to ∞ or relative constant terms.

Source independence: changed passages only; 6 passages compared with 3 sources (FYZ §2.6 and Theorem 2.8 against §5.7a's last paragraph and §7.6; Morris I §3.7 and §§4.1–4.7 against §6.11's route, §6.10's quotients and §6.4's changed need; Conrad §§2–3 against §4.11's ray-class bullets), none shared beyond forced formulas; the new sections cite no source; largest share of the README's locators Feng–Yun–Zhang, about 15 of some 150 source mentions, unchanged by this diff; arrangement not compared (no layer added, removed or reordered).

Research link: the overview's third and fourth targets are Harder's finiteness theorem for cusp forms (Layer 6) and Feng–Yun–Zhang's formula for nonsingular Fourier coefficients of unitary Siegel–Eisenstein series (Layer 7, their Theorem 2.8). §§4.11 and 5.7a supply that formula's quadratic character and `L_n(s)`; §§6.10–6.11 the quotients Harder's theorem is stated on. Rests on the README overview and FYZ §2.6.

## Not verifiable

- The source of §1.3's definitions: the README cites none, so the convention that totally real fields are CM could not be compared with a paper (asked above).

Automatic checks set aside as false positives: the check for TeX-only syntax outside code flagged line 2121 (`Σ_{f ∈ A monic, (f, g) = 1} …`), which sits inside a fenced `text` block nested in a list item of §5.7a, so it is code and not prose.

## Source issues

- none

## For the human reviewers

- none
