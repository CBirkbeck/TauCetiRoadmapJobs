<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7770558943 -->
Review (claude) of 52e9222

Verdict: needs_changes

**Source independence:** 13 passages compared with 12 sources (JOY15, BBBJ15, BBDJS15, AHLH23, DAV24, DM20, PAD23, JOY07A, LIE06, ALP13, TV07, GRO19), none shared beyond formulas, standard names and definitions that can be written in one way; largest share KS08, 40 of about 330 locators; contents compared with KS08 (§§3–6 against 10.1–10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 3.4 says the perverse sheaves it defines on an Artin ℂ-stack are equivalent to Laszlo–Olsson's, but the cited theorem gives that equivalence for ℓ-adic and finite coefficients only, and this layer has coefficients ℚ in the classical topology

   A reader of the bullet "Stack property (cited)" of 3.4 (line 572) concludes that the category of 3.4, perverse sheaves of ℚ-vector spaces glued along smooth maps, is the heart of a t-structure on a constructible derived category of the stack with six operations, since that is what Laszlo–Olsson's category is. The cited source does not say so. BBBJ15 Theorem 4.8 defines the DT perverse sheaf in the naive category of Definition 4.6 for any of its theories on schemes, and then restricts the comparison: the equivalence with Laszlo–Olsson's category is stated when the base ring has positive characteristic prime to that of the field or is ℤ_ℓ, ℚ_ℓ or ℚ̄_ℓ (last paragraph of Theorem 4.8, p. 42; BBBJ15 lines 1894–1897), and §4.3 (p. 41; lines 1848–1851) describes Laszlo–Olsson's theory as the one with finite and ℓ-adic coefficients. The Conventions fix ℚ-coefficients and the supplier MixedHodgeModulesAndIrregularHodgeTheory §1.2 (algebraically constructible Betti complexes), so the instance to which the sentence is applied, 𝔛 = B𝔾_m with P(pt) = ℚ, is outside the theorem's coefficients. BBBJ15 Theorem 4.2 (p. 34), cited in the same sentence, is the descent statement for a scheme in the smooth topology and is correctly used.

   Nothing else in the roadmap uses the equivalence: 4.5, 7.1 and 8.2 take perverse sheaves on stacks in the sense of the first bullet of 3.4. The smallest change is to the one sentence: keep "perverse sheaves on a scheme form a stack in the smooth topology (BBBJ15 Theorem 4.2, cited), so the category above restricts to Perv(X) on a scheme", and say that for ℓ-adic and finite coefficients it is equivalent to Laszlo–Olsson's category (BBBJ15 §4.3, p. 41, and Theorem 4.8, p. 42), no comparison being asserted for the rational Betti coefficients of this layer. The plan's entry for 3.4 carries the same sentence.

2. **F02** (P2) 7.2 defines the categorical Hall product on `D^b(𝔐_d)` for the quotient stacks `𝔐_d`, and cites for it a supplier section that defines derived categories of schemes only

   An implementer of the bullet "Without potential" of 7.2 (lines 1336–1339) needs the bounded derived category of coherent sheaves on `[Rep_d/G_d]`, the pullback `q^*`, the derived pushforward `Rp_*` along a proper representable morphism of stacks and its preservation of bounded coherent complexes. The *Needs:* line gives "SchemeAndStackFoundations §1.22 (quasi-coherent sheaves on stacks), §2.18 (derived categories)". On main, §2.18 ("Derived categories of quasi-coherent complexes") defines `DQCoh X` inside Mathlib's `DerivedCategory X.Modules` for a scheme `X`, with `DCoh` for a locally Noetherian scheme; no sentence of that section concerns a stack. §1.22 gives the abelian category `Stacks.QCoh X` with its pullback and pushforward, not a derived category or a derived pushforward. So the derived category of the stack, on which the whole section is stated, has no provider as cited, and the sentence "p is proper and representable, so Rp_* preserves bounded coherent complexes" rests on a finiteness theorem that no cited section states.

   A provider exists: EnhancedDerivedSheaves E1.3 defines the derived category of a ringed site, which applies to the ringed site of a stack that §1.22 uses, and 11.1 already cites it. The smallest change is in the *Needs:* line and one clause of the first bullet: say that `D^b(𝔐_d)` is the full subcategory of bounded complexes with coherent cohomology in the derived category of `Stacks.QCoh 𝔐_d` (§1.22; EnhancedDerivedSheaves E1.3 for the ringed site), keep §2.18 for the scheme `Rep_d` only, and either cite a section for coherence of `Rp_*` along proper representable morphisms of stacks or state it here as a cited fact with its locator in PAD23. Tested on the first Check: `O_(BGL_d) * O_(BGL_e) = Rp_*O_(BP)` is a statement about `BP → BGL_(d+e)`, which no scheme-only section reaches.

**Summary.** The finding and the two small corrections of the sixth round are all repaired, and the repaired passages of 6.2, 7.1, 7.2 and 8.2 agree with their sources and survive recomputation. Changes are still needed for two findings (P2), both found in sections the sixth round did not reopen or resolved by heading only: 3.4 asserts an equivalence with Laszlo–Olsson's perverse sheaves that its source states for ℓ-adic and finite coefficients only, while the layer works with rational Betti coefficients; and 7.2 takes the derived category of a quotient stack from a supplier section that defines derived categories of schemes only. There are three small corrections and no format note, none blocking.

## C01 — 6.2 quotes JOY07A Theorem 5.2 "under Assumption 3.4", while the theorem is stated under Assumptions 2.11 and 3.4

In the bullet "Unit and associativity" of 6.2 (lines 1150–1153). The claim made is right: JOY07A Definition 5.1 (p. 31) defines the product on S̲F̲ and SF under Assumption 3.4 alone and brings in Assumption 2.11 only for the variants with a motivic invariant, and the proof of Theorem 5.2 treats S̲F̲ and SF first (JOY07A lines 1708–1738). But a reader who opens the theorem finds both assumptions in its first line. Add a clause: Assumption 2.11 concerns only the variants with coefficients Υ, Λ, which 6.2 does not use.

## C02 — The duality isomorphism σ of 3.2 rests on the natural isomorphism between vanishing cycles and Verdier duality, which is cited nowhere

In the bullet "Duality and monodromy" of 3.2 (lines 493–494), σ_(U,f) is "induced by … the commutation of pφ with 𝔻". The *Needs:* line gives MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4, and §1.4 on main proves constructibility, t-exactness, the can and var triangles and commutation with proper direct image, not commutation with duality. The source takes it from BBDJS15 Theorem 2.11 (iv) (p. 11), as Definition 2.12 says. Cite that item at the bullet, as 7.1 cites Theorem 2.11 (iii) for smooth pullback.

## C03 — The DT perverse sheaf of a d-critical stack in 3.4 names its values but not its gluing isomorphisms or the induced orientation

By the first bullet of 3.4 a perverse sheaf on a stack is a family P(T, t) together with isomorphisms for the triangles. The bullet "DT perverse sheaf" (lines 574–576) gives P(T, t) only. BBBJ15 Theorem 4.8 (b) takes the isomorphisms Δ_φ of its Proposition 4.5 (the DT perverse sheaf is compatible with smooth pullback, with the shift), and the orientation of (T, t^⋆s) from Lemma 3.17, which by the pullback formula of 2.4 is t^*K^(1/2) ⊗ Λ^top T^*_(T/X) on T_red. Name both, so that the object is determined by the text.

## Verified sound

**The sixth round's remarks, one by one.**

- F01 (8.2 against 7.1), repaired: "BPS^ζ_(W,d) = ⊕_(c∈ℂ) pφ_(Tr(W)^ζ_d − c) IC(M^(ζ-ss)_d) … DM20 writes pφ_(Tr(W)^ζ_d) alone, under its Assumption 2.14 (p. 19) … It drops the assumption by summing over the values, as here", and in 7.1 "Under it PV_(T, Tr(W_γ)∘t) = pφ_(Tr(W_γ)∘t)(ℚ_T[dim T])". Read against DM20 Assumption 2.14 and the paragraph after it (p. 19; DM20 lines 1011–1019), p. 33 (lines 1798–1802), KS11 §7.6 (p. 101; KS11 lines 3777–3779).
- The same pattern in 7.2, repaired by the fix round: "W a potential on Q with Crit(Tr(W_d)) ⊆ Tr(W_d)⁻¹(0) … (PAD23 §2.1, p. 13, where this is assumed throughout". Read against PAD23 §2.1 (PAD23 line 531) and Theorem 2.13 (p. 24; line 949).
- C01 (associativity in 6.2), repaired: "On S̲F̲(𝔐) and SF(𝔐) the product is associative with this unit (JOY07A Theorem 5.2, cited) … BRI12 Theorem 4.3 states this over ℂ for coherent sheaves on a smooth projective variety". Read against JOY07A Theorem 3.6 (p. 13), Theorem 4.3 with diagram (13) (pp. 15–16), Definition 5.1 and Theorem 5.2 (pp. 31–32), JOY07C Assumption 3.7 (p. 11), p. 13, §4.3 (p. 21), Example 4.16 (p. 22), BRI12 §3.5 (p. 15) and §4 (p. 16). One residue: C01 above.
- C02 (King quotients in the scope paragraph), repaired: "neither 4.2 nor 4.3 states one: … 4.3 cites the reading of H^(m)_(d,n) as King's quotient of framed representations".
- The repaired pattern elsewhere (a hypothesis of the source dropped in the restatement): looked for in every sampled section; it is how R01 was found. 10.2 and 10.4 take Milnor fibres at the origin of a formal germ, 2.2–2.4 and 3.3 use charts with f = 0 on R_red, and 3.2 sums over values; none further.

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every cited roadmap is on main except QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary, which are open pull requests adding new roadmaps, earlier in the merge order; §§1.1, 1.2, 1.4, 2.1 of the first and §7.3 of the second exist at their heads. No cited id is dropped by an open pull request and none changes this roadmap. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13, MixedHodgeModulesAndIrregularHodgeTheory Layer 1 at §1.5, EtaleHomotopyTypes Layer 5 at §5.3b, and none of §1.33, §5.14, §1.6, §1.7 is cited after a bare section sign in those READMEs.

**Counts and form.** 12 layers, 39 sections, 39 sources, all in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number or algorithm in the README. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2; the first two recomputed below, the last two as in the sixth round's table, whose rows carry values.

**Sampled locators, read at the text this round.** 2.1, 2.2: JOY15 Theorem 2.1 (pp. 7–9), Definition 2.5 (p. 11), Proposition 2.8 (p. 12), Definition 2.18 (p. 16). 3.2: BBDJS15 Theorem 2.11 (p. 11), Definition 2.12 with (2.6)–(2.7) (p. 12). 3.4: BBBJ15 Proposition 4.1 and Theorem 4.2 (p. 34), Definition 4.6 (pp. 39–40), §4.3 (pp. 40–41), Theorem 4.8 (pp. 41–42). 4.1: TV07 Theorem 0.2 (pp. 6–7), Corollary 0.5 (p. 7), Definition 2.4 (p. 17), Definition 2.7 (p. 21), Definition 3.2 (p. 38); LIE06 Lemma 2.1.4 (p. 4). 4.2: ALP13 Theorem 6.6, Theorem 11.5, Remarks 12.2–12.3, Theorem 13.6 with Remark 13.7; DM20 Definition 3.1 and Remarks 3.2–3.3 (p. 27), p. 33; PAD23 §2.1 (p. 13). 4.4, 5.4: LIE06 Definition 2.1.1 (p. 3), Definition 2.1.8 (p. 5), Proposition 2.1.9 (p. 6), Theorem 4.2.1 (p. 25); AHLH23 Example 7.22 (p. 65), Examples 7.25, 7.26, 7.28, 7.29 and Theorem 7.27 (pp. 66–68); ALP13 Theorem 4.16 (iv) (p. 2368), Example 8.7 (pp. 2381–2382). 4.5: DAV24 Definition 2.3 (p. 14), §2.3.2 (p. 15); GRO19 Definition 4.8 (p. 15). 7.1, 7.2, 8.2, 6.2: the places listed with the repairs above. For 0.1, 0.2, 5.1, 5.3, 10.4 and 11.2 I rely on the sixth round, which lists the places it read (JOY06, BEH09, JS12, JOY07C, PT09, BM14, KS08, MSY25, ALP13) with computed rows, and recomputed their Checks below. What the sources do not support is R01.

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 8.2 BPS as a sum over values (repaired) | Jordan quiver, d = 1, `W = x³/3 − x`; `W = x³/3`; `W = 0` | critical points ±1, values ∓2/3, zeros 0, ±√3: sum has rank 2, zero fibre alone gives support ∅; `Crit = {0}`, value 0, rank 2; `ℚ_(𝔸¹)[1]` | sum needed; agrees with 7.1 on the atlas | none |
| 7.1 PV under Assumption 2.14 (repaired) | `W ∈ (∂W)`: at a point of `Crit(Tr W_γ)` every `∂_aW` acts by 0 | `Tr(ρ(W)) = 0`, so `Crit ⊆ Tr(W)⁻¹(0)` | clause true | none |
| 7.1 degrees | `p_*`; regrading; `1·1`; W = 0 | `−2χ_Q(γ₁,γ₂)`; `k₁ + k₂ + χ_Q(γ₂,γ₁) − χ_Q(γ₁,γ₂)`, `+1` for `1 → 2`; `H^(−2)(BGL₂) = 0`; `H^n(𝔐_γ, P⁰_γ) = H^(n−χ_Q(γ,γ))` | ok | none |
| 7.2 hypothesis (repaired) | Jordan, `W = x³/3 − x`, d = e = 1 | zero fibre of `W` three reduced points, `D_sg = 0`; `W(x) + W(y)`: critical values −4/3, 0, 0, 4/3, Hessian `diag(2, −2)` at `(1, −1)`, two nodes | equivalence fails without it | none |
| 7.2 carrier | `O_(BGL_d) * O_(BGL_e)` | needs `Rp_*` for `BP → BGL_(d+e)`; SchemeAndStackFoundations §2.18 is for schemes | no provider as cited | R02 |
| 6.2 product (repaired) | `Vect_K`; quiver `1 → 2` | `[BB → BGL₂] = (1 + 𝕃)δ₂`; `Ext¹(S₁,S₂) = K`, `Ext¹(S₂,S₁) = 0`: whole stack against `B𝔾_m²` | ok; order matters | C01 |
| 3.4 coefficients | `B𝔾_m`, `P(pt) = ℚ` | ℚ is not among `ℤ_ℓ, ℚ_ℓ, ℚ̄_ℓ` or a ring of positive characteristic | outside Theorem 4.8's comparison | R01 |
| 3.4 gluing on `B𝔾_m` | `𝔾_m → pt` over `B𝔾_m` | `φ^*[1]ℚ = ℚ_(𝔾_m)[1]`, perverse on a smooth curve | ok | C03 |
| 1.1 Behrend function (headline) | fat point; node; `B𝔾_m` | `c = 2[0]`, `ν = 2 = (−1)(1 − 3)`; `c = −[L₁] − [L₂]`, `ν(0) = −2`; `−1` | ok | none |
| 0.2 Euler obstruction | cusp; node | `(t², t³) = (t²)`, value 2; `1 + 1 = 2` | ok | none |
| 2.1 `S_X` (headline) | `K[x]/(x²)`; `𝔸¹` in characteristic p | `d(a + bx + cx² + ex³) ≡ (b + 2cx)dx mod x²`: `b = c = 0`; `d(x^p) = 0`, `S⁰ = 0` | ok | none |
| 2.2 d-critical loci | `K[x,y]/(x,y)²`; `f = 1` on `𝔸¹` | ideal needs `(n − 2) + 3 = n + 1` generators against n partials; `1 + I² ↦ 1 ≠ 0` in `O_(X_red)` | not d-critical; not in `S⁰` | none |
| 4.1 pseudo-perfect | `T = k[x]`; `T = k` | `k[x]` not perfect over k, `k[x]/(x − a)` is; heart over a classical ring = vector bundles, `⊔ BGL_n` | ok | none |
| 4.2 slopes | `1 → 2`, d = (1,1); sign of θ; King form | `Ξ(S₂) = −x₂ ≤ −(x₁+x₂)/2` iff `x₂ ≥ x₁`; `Ξ(e) ≤ Ξ(d)` iff `Re Z(d) Im Z(e) − Im Z(d) Re Z(e) ≤ 0`; for `ζ′ = −θ′ + i`, `θ_(ζ′)(e) = |d|·θ′(e)` | ok | none |
| 4.2 dimensions | q, p for `1 → 2`, d = (0,1), e = (1,0) | `−χ_Q(e,d) = 1`; `dim 𝔐_(d,e) − dim 𝔐_(d+e) = χ_Q(d,e)` | ok | none |
| 4.2 characteristic 2 | `Sym²` of the standard representation of GL₂ | unipotents force `β = 1`, `α = 1`; `diag(t,1)` forces `α = β = 0` | no invariant complement | none |
| 4.4 zero object | DVR family, generic fibre 0, special fibre `E₀ ≠ 0` | `t` nilpotent on `End(E) ∋ id`, so `ker(t) ≠ 0` and `Ext^(−1)(E₀,E₀) ≠ 0` | 0 is open and closed among gluable complexes | none |
| 4.5 Borel–Moore homology | `BG`, G connected; `𝔸¹ × B𝔾_m` | `H^n_c = H^(n+2rM)_c(A′/G)`, dual of `H^(−n−2 dim G)`; `(p_N)_*ℚ = ⊕_(j<M) ℚ[−2j]`, `ℋ^(2j+1) = ℚ_(𝔸¹)[1]` | ok | none |
| 5.3 Mukai pairing | `O_S`, `k(x)` | `−2`, `−1`, `0` against `χ = 2, 1, 0` | ok | none |
| 5.4 semistable moduli | curve, v = (1,d); K3, v = (0,0,1) | line bundles of degree d; skyscrapers, `S × B𝔾_m` | ok | none |
| 6.1 virtual rank | `BGL₂` | `μ₂(T∖Δ) = 1`, `μ₁(Δ) = 1`, `μ₁(T∖Δ) = −1`: `½[BT]`, `[BGL₂] − ½[BT]`, sum `[BGL₂]` | ok | none |
| 6.4 invariants | skyscraper class | `ν_X = −1`, `DT̄ = −χ(X)` | ok | none |
| 9.1 covariance | `k[x]`, `D(xⁿ) = x^(n+1)` | `D(x²) − x·Dx = 0` against `Dx·x = x³`; degree of `u_n` is `a − 2n − 2` | axiom needed | none |
| 11.1 stable pairs | `(O_C(D), s_D)` | `χ = deg D + 1 − g`, so `Sym^(n+g−1)C` | ok | none |

**Library declarations opened at the pin.** `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`), `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), `AlgebraicGeometry.Scheme.Modules.fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`), `TauCeti.fittingIdeal` (`TauCeti/RingTheory/FittingIdeal/Basic.lean`), `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`). All exist under the names the README gives.

**Supplier citations of the sections the last repair changed** (6.2, 7.1, 7.2, 8.2), resolved on main. "Read" means I read the statement; "heading" that I confirmed the section and its title.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 | ComplexComparisonPartII §C3.2c | yes | yes, heading (algebraicity of the coherent-sheaf stack) | — |
| 6.2 | SchemeAndStackFoundations §4.14 | yes | yes, heading (Hilbert and Quot schemes) | — |
| 7.1 | QuiverRepresentations §4.1 | yes | yes, heading (projective resolutions and native Ext) | — |
| 7.1 | GrothendieckEulerForms §5.8 | yes | yes, heading (quiver comparison) | — |
| 7.1 | AlgebraicTopology Layer 6 | yes | yes, heading (cohomology, products, manifold duality) | — |
| 7.1, 8.2 | SchemeAndStackFoundations §1.33 | planned section, id free after §1.32 | as the contract states it | no roadmap defines good moduli spaces of general stacks |
| 7.2 | SchemeAndStackFoundations §1.22 | yes | yes, read: `Stacks.QCoh`, abelian, pullback and pushforward | abelian level only |
| 7.2 | SchemeAndStackFoundations §2.18 | yes | no, read: `DQCoh X` for a scheme X | R02 |
| 7.2 | EnhancedDerivedSheaves E5:presentability.3 | yes | yes, heading (Verdier quotients) | — |
| 7.2 | StablePeriodicCurved §2.4, Layer 7 | yes | yes, headings (the singularity category of a ring; matrix factorizations) | the stack case is defined in 7.2 as a Verdier quotient |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, read: perverse t-structure, `pH^j`, intermediate extension | §1.4 (read: `pφ_f = Rφ_f[−1]` on the zero fibre) is reached through 3.2 |

**Duplication.** Searched main and the open heads by object: Behrend function, BPS sheaves, Mukai vectors, tilt stability, pseudo-perfect modules, Borel–Moore homology of stacks, stack functions: no roadmap states them (the hits are virtual classes in VirtualFundamentalClass, other notions, or passing mentions). Good moduli spaces: WeightedBlowUps §0.3 proves the diagonalizable affine case and says the general notion is not needed there; nothing defines the general notion, so the planned §1.33 duplicates nothing. Segre classes: SchemeAndStackFoundations §5.4 has those of vector bundles only. Motivic nearby cycles in MotivesAndAlgebraicCyclesPartII §11.1 are a functor on Berkovich motives, not the Denef–Loeser class of 10.2.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, Modality, MinimalModelProgramDictionary; tilts, slicings and the support property are owned by BridgelandStability and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; Gieseker stability of torsion-free sheaves by MinimalModelProgramDictionary §7.3 and cited by 5.1; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 is cited most; its sections 3 to 6 feed 10.1 to 10.4, with 10.2 resting mainly on DL01 and 10.4 drawing on six places of KS08; the *Needs:* lines force 10.1 first and 10.4 last, and KS08 §§1, 2, 7 and 8 have no counterpart. No one-to-one run of layers.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; `PV`, `σ`, `τ` → 3.2 (the duality isomorphism through BBDJS15 Theorem 2.11 (iv), C02); `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3.

Downstream use: BPS sheaf of a quiver with potential and its comparison with the relative Hall algebra (8.2, 7.1; first consumer line), 7 clauses: stability and slope → 4.2; `M^(ζ-ss)_d` and `JH` → 4.2 with the planned SchemeAndStackFoundations §1.33; `Tr(W)^ζ_d` → 4.2; `IC` → MixedHodgeModulesAndIrregularHodgeTheory §1.3; the stable-point condition → 4.2; `ℋ(JH_*P^W)` → 7.1, 4.5, 3.4; the vanishing cycles → the sum over values in 8.2 and `PV` of 3.2 in 7.1, now the same.

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses, providers as in the sixth round's line, unchanged: 10.1, 10.2, 10.3, 10.4, `TauCeti.twistedMonoidAlgebra`, ScatteringDiagrams §4.3, BridgelandStability §§0.1, 3.1, MotivesAndAlgebraicCycles §§1.7, 2.3.

Source independence: 13 passages compared with 12 sources (JOY15, BBBJ15, BBDJS15, AHLH23, DAV24, DM20, PAD23, JOY07A, LIE06, ALP13, TV07, GRO19), none shared beyond formulas, standard names and definitions that can be written in one way; largest share KS08, 40 of about 330 locators; contents compared with KS08 (§§3–6 against 10.1–10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- Printed page numbers were read from the arXiv versions the manifest records, whose pages carry their own numbers; ALP13 from the journal pagination of its file.
- The pages of BUS19, GS26, JOY07B, BMT14, FT24, HAI24, DHSM, PTK3, LW15 and NES25 were not reopened this round; for the sections they support (2.5, 5.2, 6.1, 8.2, 10.3, 11.1), none of them in this round's sample, I rely on the earlier rounds' record of the locators and recomputed the Checks listed in the table.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them; which id the section added to EtaleHomotopyTypes takes after §5.3b is settled when the unit is written.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads, not by reading each of them.

## Source issues

- **Misprint** in LIE06 at Proposition 2.1.9, p. 6: the source says the Ext groups of index −i vanish for all i < 0, which would be the positive ones; it should be the Ext groups of negative index; affects nothing.

## For the human reviewers

- Scope: the roadmap proves no theorem; it states definitions from 39 arXiv texts, most published in refereed journals (references list of the README). Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are recorded in the manifest as preprints; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "52e9222404c6c0c59f861644d6746aa2329cd1db", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~7", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
