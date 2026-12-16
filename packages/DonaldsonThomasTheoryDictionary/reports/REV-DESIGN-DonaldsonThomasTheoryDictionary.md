<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7759432552 -->
Review (claude) of 6ecfbf3

Verdict: needs_changes

**Source independence:** 27 passages compared with 17 sources, none shared beyond formulas and standard names; largest share JS12 and JOY15, 16 each of 184 locators; contents compared with JOY15 (§§2.1–2.8) and JS12 (§§3–5): independent, Layer 2 takes its five sections from JOY15 §§2.1–2.4 and 2.8 with Bussi's structure added and the rest of JOY15 unused, and JS12's material is spread over Layers 0, 1, 5 and 6.

**Research link:** the definitions are those in which BBDJS15 (2015) and BBBJ15 (2015) state the DT perverse sheaf, Joyce–Song (JS12) and Kontsevich–Soibelman (KS08, KS11) their invariants, Davison–Meinhardt (DM20) and Davison–Hennecart–Schlegel Mejia the BPS sheaves, and Joyce (JOY21) and Bojko–Lim–Moreira (BLM24) the vertex algebras; rests on the README and on the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The axioms of 9.1 do not force translation covariance, so 9.1 defines something weaker than a vertex algebra, and its first Check is false

   An implementer who formalises 9.1 as written gets a structure that admits non-vertex-algebras, and cannot prove the agreement with AffineLieAlgebras §A6.1 that the first Check of 9.1 asserts (lines 1178–1180: translation covariance and the derivative identity "follow from the vacuum and locality axioms in characteristic 0").

   Take `V = k[x]` with `deg x = 2`, `D(1) = 0`, `D(xⁿ) = x^(n+1)` for `n ≥ 1`, and `Y(u, z)v = (e^(zD)u)·v`. Then `Y(1, z) = id` because `D1 = 0`; `Y(v, z)1 = e^(zD)v`; weak commutativity holds with `N = 0` because the product is commutative; degrees are as 9.1 requires. So all of 9.1 holds. But `D` is not a derivation (`D(x·x) = x³`, while `2x·Dx = 2x³`), and covariance fails: the `z⁰` coefficient of `[D, Y(x, z)]x` is `D(x²) − x·D(x) = x³ − x³ = 0`, while that of `∂_z Y(x, z)x` is `D(x)·x = x³`. AffineLieAlgebras §A6.1 lists operator translation covariance "as an independent axiom", so this `V` is not one of its formal vertex algebras. The README follows JOY21 Definition 4.1 (p. 68) faithfully: the omission is in the source (see Source issues); JOY21 Theorem 4.6 is unaffected since Joyce's construction is covariant.

   Smallest change: add to the axioms of 9.1 the line `[D, Y(u, z)] = ∂_z Y(u, z)` (equivalently `D(u_n v) − u_n(Dv) = −n u_(n−1) v`), say that JOY21 Definition 4.1 omits it, and reword the first Check to "with this axiom the data are those of AffineLieAlgebras §A6.1; the derivative identity `Y(Du, z) = ∂_z Y(u, z)` then follows". Add the example above as a negative-control Check: with the new axiom it is excluded (0 ≠ x³), and the second Check (a graded-commutative algebra with a degree-2 *derivation*) still passes.

2. **F02** (P2) The compatibility clause of the DT perverse sheaf predicate (3.3) cannot be written: `P_Φ`, `Λ_Φ` and the characterisation of `Θ_Φ` are nowhere in the roadmap

   The predicate of 3.3 (lines 489–493) says that for an embedding `Φ` of charts the isomorphisms `ω` "are related by the stabilisation isomorphism Θ_Φ of BBDJS15 Theorem 5.4". This is the clause that makes `(P, Σ, T)` unique up to canonical isomorphism, and as written it does not type-check. In the source, `Θ_Φ` is a map `PV_(U,f) → Φ|_X^*(PV_(V,g)) ⊗_(ℤ/2) P_Φ` (BBDJS15 (5.13), line 2747), where `P_Φ` is the principal ℤ/2-bundle of square roots of `J_Φ` (BBDJS15 Definition 5.2, pp. 49–50; JOY15 Definition 2.34). The two `ω` are twisted by different bundles, `Q_(R,U,f,i)` and `Q_(S,V,g,j)|_R`, and the diagram (6.10) needs the isomorphism `Λ_Φ : Q_(S,V,g,j)|_R ≅ i^*(P_Φ) ⊗ Q_(R,U,f,i)` of (6.9), defined by `β = γ∘α` (BBDJS15 lines 3358–3380). The README's 2.4 defines `J_Φ` and `Q_(R,U,f,i)` but not `P_Φ` (it cites JOY15 Definition 2.34 in its header and never uses it), and 3.3 has neither `Λ_Φ` nor the diagram.

   Smallest change: in 2.4 add `P_Φ` (local isomorphisms `γ : i^*(K_U)|_(R_red) → j^*(K_V)|_(R_red)` with `γ⊗γ = J_Φ`); in 3.2 or 3.3 state what `Θ_Φ` is (its source, target, and the property of BBDJS15 Theorem 5.4 that fixes it: for `V = U × ℂⁿ`, `g = f ⊞ Σ z_i²` it is Thom–Sebastiani with the PV of the quadratic form, existence cited); in 3.3 add `Λ_Φ` and replace "are related by" with the commuting square (6.10). The existing second Check of 3.3 (the point as `Crit(x²)` against the chart `(pt, pt, 0, id)`) then becomes a real test: `P_Φ` is the two square roots of `det(dz⊗dz)`, and `Λ_Φ` matches the two `Q`.

3. **F03** (P2) The Joyce–Song invariant of 6.4 is defined through a projection and a function space that the roadmap never defines

   6.3 and 6.4 are the definitions Layer 6 exists for, and a reader cannot write `DT̄^α(τ)` from them. 6.4 says `Ψ̃` "projects to the virtual-indecomposable part (JOY07B Definition 5.13), passes to a constructible function Π^CF" (lines 978–983), and 6.3 says `ε̄^α` is "supported on virtual indecomposables"; neither term is defined. In the source, JOY07B Definition 5.13 (p. 33) defines operators `Π^vi_n` on stack functions; `Ψ̃ = Ψ̃^(χ,ℚ) ∘ Π̄^(χ,ℚ)_𝔐` goes through a quotient space `S̄F^ind_al(𝔐, χ, ℚ)` whose elements are written `Σ δ_i[(U_i × [Spec ℂ/𝔾_m], ρ_i)]` by JS12 Proposition 3.4, and `Π^CF` is defined only on that form (JS12 Definition 5.13, lines 3016–3038, pp. 61–62). The README's displayed formula `−χ^na(𝔐^α_ss, Π^CF(ε̄^α(τ))·ν_𝔐)` also drops `Π̄^(χ,ℚ)_𝔐`, which JS12 (5.8) has, so `Π^CF` is applied to something outside its domain.

   Smallest change: add to 6.1 or 6.3 the three missing notions, each with its locator: stack functions with algebra stabilisers `SF_al`; the virtual-rank projections `Π^vi_n` and `SF^ind_al = {f : Π^vi_1 f = f}`; the space `S̄F^ind_al(𝔐, χ, ℚ)` with `Π̄` and the normal form of JS12 Proposition 3.4. Then write (5.8) with `Π^CF ∘ Π̄`. Tested on the README's own Check: for `𝔐^α_ss ≅ M^α × B𝔾_m`, `ε̄^α = [(M^α × [Spec ℂ/𝔾_m], ρ)]` is already in normal form, `Π^CF` gives the function 1 on the image, and `DT̄^α = −χ(M, −ν_M) = χ(M, ν_M)`, as stated.

4. **F04** (P2) King stability and the semistable moduli of quiver representations are used in 7.1 and 8.2 and defined nowhere

   The relative CoHA of 7.1 (lines 1028–1031) and the quiver BPS sheaf of 8.2 (lines 1124–1126) are stated for "a King stability condition ζ", "μ-generic", the stack `𝔐^(ζ-ss)_γ`, its good moduli space `M^(ζ-ss)_d`, "ζ-stable point" and the function `Tr(W)^ζ_d`. None of these is defined: 4.2 has only the full stacks `𝔐_d`, 5.4 defines semistable moduli for sheaves on a smooth projective variety only, and I found no roadmap on main or among the open ones that states slope stability of quiver representations (searched for King stability, θ-stability and ζ-semistable). So the formula `BPS^ζ_(W,d) = pφ_(Tr(W)^ζ_d) IC(M^(ζ-ss)_d)` has four undefined symbols.

   Smallest change: one more bullet in 4.2 (or a section 5.5): for `ζ ∈ ℚ^(Q₀)` the slope `μ(d) = ζ·d / Σd_i`; a representation is ζ-semistable when `μ(d′) ≤ μ(d)` for every nonzero proper subrepresentation of dimension `d′`; `𝔐^(ζ-ss)_d = [Rep^(ζ-ss)_d/G_d]` open in `𝔐_d`; `M^(ζ-ss)_d` its good moduli space (King's GIT quotient, existence cited); `Tr(W)^ζ_d` the function `Tr(W)` induces on it; μ-generic as DM20 Definition 3.1. Checks that would test it: for `ζ = 0` every representation is semistable and `M_d` is the affine quotient, which is what the two Checks of 8.2 silently use (`M_1 = 𝔸¹` for the Jordan quiver); for `Q = (1 → 2)`, `d = (1, 1)`, the representation with nonzero arrow is ζ-stable for one sign of `ζ₁ − ζ₂` and unstable for the other.

5. **F05** (P2) For a stack `M`, the descendent operator of 11.3 uses three operations on Borel–Moore homology that 4.5 does not define and no supplier provides

   11.3 allows `M` to be "a stack exhausted by global quotient stacks (4.5)" and defines `τ_k(γ)(c) = (−1)^(k+1)(π_M|_Z)_*(ch^Z_(k+2)(I)·π_X^*γ ∩ π_M^*c)` (lines 1435–1438). This uses flat pullback `π_M^*`, a cap product of a class in `H^*(𝒳, 𝒳∖Z)` (defined through the topological realisation) with a Borel–Moore class landing in `H_*(Z)`, and proper pushforward from `Z`. For schemes these are covered: the planned flat-pullback addition to MixedHodgeModulesAndIrregularHodgeTheory is stated for separated complex schemes of finite type, and supports and proper pushforward are its §1.2. For stacks, 4.5 defines only the groups `H^BM_n(𝔛)` by finite-dimensional approximation (DAV24 §2.3.2); it gives no pullback, no pushforward, no cap product, and no comparison between the cohomology of `𝔛^top` and the approximations `(Y × A′)/G`, which the cap product needs. The stack case is not idle: it is there for the logarithmic moduli of MR24 §5.4.

   Smallest change, either of two. (a) Add to 4.5 a bullet giving these operations on stacks exhausted by global quotients: each is computed on the approximations `B_N = (Y × A′)/G`, with independence of the choices cited (DAV24 §2.3.2 and its reference to DM20 §2.2), together with the identification `H^n(𝔛) ≅ H^n(B_N)` for `N, M ≫ 0`; list 4.5 as the provider in 11.3. (b) State 11.3 for `M` a separated complex scheme of finite type only, and say that the stack case is outside this roadmap. Under (a) the first Check of 11.3 (`τ₀(1) = 0` on `M × X`) is unchanged, since for `M = [Y/G]` it is computed on `B_N × X`.

**Summary.** The design is careful and almost all of it survives recomputation: every Check I recomputed is true, every sampled locator is where the README says, every cited supplier section exists, and the dependency check is clean. Changes are needed for five findings (all P2): the graded vertex algebra of 9.1 lacks an axiom and its agreement Check is false, and four definitions the roadmap exists for (the DT perverse sheaf, the Joyce–Song invariant, the quiver BPS sheaf and relative CoHA, the descendent operators on stacks) each use an object or operation that no section, supplier or library declaration provides. There are eight small corrections and four format notes, none blocking.

## C01 — 6.1 gives Joyce's name `SF(F)` to the larger space, and mixes ℚ- and ℤ-coefficients

JOY07B Definition 3.1 (p. 8) defines two spaces: the one generated by all `[(R, ρ)]`, written with an underline, and `SF(F)`, generated by those with `ρ` representable. The README's `SF(F)` (line 886) is the former. It matters downstream: `SF_al`, `SF^ind_al` and the map to `CF` used in 6.4 live in the representable version, and "pushforward along any 1-morphism" is true only for the underlined one. Say which is meant, and name both. Also BRI12 Definition 3.10 is a free abelian group, while the README obtains `K(St/F)` by adding relations to a ℚ-vector space; the Checks of 6.3 use `½`, so say that `K(St/F)` is taken with ℚ-coefficients.

## C02 — BridgelandStability Layer 3 is cited for slicings, which are its Layers 0 and 1

In the Needs line of 5.4 ("Layer 3 (slicings and phases)") and in the contracts ("Layer 3 slicings and stability structures"): slicings and phases are BridgelandStability §0.1 and §1.2; Layer 3 is the support property, local finiteness and Jordan–Hölder filtrations. Cite §0.1 for slicings, and §2.2 with §3.1 for stability conditions with the support property.

## C03 — The Needs line of 2.3 attributes the lisse-étale site to SchemeAndStackFoundations §§1.18–1.21, which do not state it

No section of SchemeAndStackFoundations defines the lisse-étale site (the word occurs once in its README, not in a definition). The definition of 2.3 does not need it: `S_X` is given by its values on smooth `t : T → X` with the pullbacks of 2.1, and a global section is a compatible family (JOY15 Proposition 2.49). Say that, and drop the parenthesis. Likewise 2.4 speaks of line bundles on the reduced stack `X_red` without citing SchemeAndStackFoundations §1.22 for modules on stacks.

## C04 — 6.4 does not say what a Calabi–Yau threefold is, and the cited JS12 Theorem 5.14 needs `H¹(O_X) = 0`

JS12 takes a Calabi–Yau 3-fold to be smooth projective with trivial canonical bundle, and from its §5 on assumes `H¹(O_X) = 0` (JS12 lines 1459–1460). State the convention in 6.4; the skyscraper Check needs only the trivial canonical bundle and is unaffected.

## C05 — 5.1 cites JS12 Example 3.8 for permissibility on a projective scheme over any field; the source has `K` algebraically closed and `X` smooth

JS12 Example 3.8 (p. 27) is for a smooth projective scheme over an algebraically closed field. The non-smooth case is JOY07C §4.4 (pp. 22–23, permissible by its Theorem 4.20), still over an algebraically closed field. The definitions of purity and of τ need neither; attach the hypothesis to the cited sentence only.

## C06 — `LCF(F)` and `CF_ℤ(X)` are used before they are defined

0.1 defines locally constructible sets but not locally constructible functions (`f·1_C` constructible for every constructible `C`, JOY06 Definition 4.3), although `LCF(F)` appears in the next line and `m_φ` and the Behrend function of a stack lie in it. 0.2 and 1.1 use `CF_ℤ(X)`, the integer-valued constructible functions, without saying so.

## C07 — In the last Check of 3.1, "its `H^(−1)` vanishes" is true only of hypercohomology

The cohomology sheaf `ℋ^(−1)` of `ℚ_X[1] ⊗ Q` is the rank-one local system, not zero. What vanishes is `H^(−1)(ℂ^×, −) = H⁰(ℂ^×, L_Q)`, against `ℚ` for the untwisted sheaf. Write "its hypercohomology in degree −1".

## C08 — The monodromic relation of 10.2 is narrower than the one at the cited place

The README imposes `[X × V] = [X × 𝔸ⁿ]` for `V` with "a good linear action"; DL01 p. 6 (arXiv v1, the version the manifest records) imposes it for any good μ̂-action on the affine space `V`. The two sets of relations need not give the same ring. Use the source's relation, or say that the linear form is chosen and from where.

## N01 — The words "gap <slug>", "Planned addition" and "owed" stand in sixteen Needs and Dependencies lines, the Summary and the contracts

These are right for a design. In the package each becomes a citation of the supplier section the addition creates (five additions: two to SchemeAndStackFoundations, two to MixedHodgeModulesAndIrregularHodgeTheory, one to EtaleHomotopyTypes), and "Numbering … so Layer 5 has four sections" goes.

## N02 — The good-moduli-space Checks are located at ALP13 "Examples 8.1–8.4" in the README and "Examples 8.2 and 8.4" in the plan

The two examples used are 8.2 and 8.4 (p. 2380); 8.1 is the tame case, which the README cites separately through Remark 4.2.

## N03 — `𝔐_(1,1)` means the filtered stack in 4.2 and the stack of dimension vector (1, 1) in the third Check of 6.2

Write the dimension vector differently in 6.2, or the filtered stack as `𝔐_(d;e)`.

## N04 — An open revision of SchemeAndStackFoundations (the one that accompanies WeightedBlowUps) adds §§1.26–1.27 to its Layer 1

The good-moduli-space addition goes to the same layer: the second to merge renumbers its addition and its citations.

## Questions for the author

- 7.2, third Check: with `𝔐_(d,0)` the classical zero fibre of `Tr(W) = 0`, `D_sg = 0` as stated. PAD23 may intend the derived zero fibre or matrix factorisations, for which the category is not zero when `W = 0`. I did not read PAD23 §2.10 (7.2 was outside the sample). Which does the definition mean?
- 4.5, class D: is "the hypothesis under which the components of 4.4 are indexed by topological classes" a statement of GRO19, and where? Definition 4.8 (p. 15) gives the definition only, and for smooth complex varieties, not only projective ones.
- The planned analytic addition to MixedHodgeModulesAndIrregularHodgeTheory Layer 1 is a whole theory (constructible complexes, duality, the perverse t-structure, vanishing cycles on analytic spaces), not one statement. Is it meant as several units, and does the comparison with §§1.2–1.4 on analytifications have a source locator in this README? I found none.
- 4.2 states the critical-locus formula for `Tr(W)` over any field `k`; is characteristic 0 intended (the cyclic derivative of a `p`-th power of a cycle vanishes in characteristic `p`, while the formula `d Tr(W) = Σ Tr(∂_a W·da)` still holds)?

## Verified sound

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Counts.** 12 layers, 39 sections, each with its own Needs line; 184 source locators over 39 sources; 31 supplier roadmaps. No Lean file at the design stage: nothing was elaborated, and the headline, padding and one-tactic checks of `Suggested.lean` do not apply yet. No machine path, no LaTeX delimiters, no `set_option`, no algorithm in the README.

**Sampled locators, all read at the text** (page markers checked against printed numbers): BEH09 §1.1–1.2, Proposition 1.1, Definition 1.4, Proposition 1.5, (3)–(5), pp. 7–9; JOY15 Theorem 2.1 (pp. 7–9), Definitions 2.5, 2.18, 2.26, 2.31, 2.34, 2.53, 2.57, Propositions 2.8, 2.25, Theorems 2.28, 2.56 with (2.43)–(2.44), Example 2.55; BBBJ15 not opened (see Not verifiable); BBDJS15 Definitions 2.9, 2.12 with (2.6)–(2.7), Theorem 2.13, Example 2.14, Definition 5.2, Theorem 5.4, Theorem 6.9 with (6.6), (6.9), (6.10); JOY21 Definitions 2.2, 4.1, Assumption 4.4, Definition 4.5 with (4.10)–(4.11), Theorem 4.6; BLM24 Definition 4.1, Theorem 4.3, Definition 4.4; DAV24 §2.3, Definition 2.3, §2.3.2; GRO19 Definition 4.8; JOY06 Definitions 2.4, 4.1, 4.3, 4.8, 5.1 with (12)–(13), Proposition 4.7, Theorem 4.9; JOY07B Definitions 3.1, 5.13; BRI12 Definitions 3.6, 3.10, Lemma 3.9 with (5), §§4.1–4.2, Theorem 4.3, Lemma 4.4; JOY07A Definition 5.1 (38); JS12 Example 3.8, Definition 3.10 (3.4), Theorem 3.11, Definitions 4.1, 4.6, Theorems 4.3, 4.7, Proposition 4.4, Definitions 5.13, 5.15 with (5.4)–(5.8), Theorem 5.14; JOY07C Definitions 4.1, 4.2, 4.7, 8.1 (112), Theorem 8.7; KS11 §§2.1, 2.2, 2.5, 2.6, 2.7, 7.6, Theorem 1; DM20 Theorem A, §4.2, Definition 5.2 (p. 46); DHSMB §§3.5.1–3.5.2, Proposition 3.5; DHSM §1.2.5 (p. 8); DL01 p. 6, Definition 3.2.1, Theorems 3.3.1, 3.5.2, Definition 3.5.3, Notation 3.5.4; KS08 §4.3, §5.2, Definitions 15, 17, 18; HAI24 §5.1; ALP13 Definition 4.1, Remark 4.2, Examples 8.1–8.4; MR24 §5.4. The author flagged no locator as unverified. Every locator of the fifteen sampled targets is correct except as said in C05 and C08.

**Adversarial table** (values computed by me; "ok" means both sides agree).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 0.1 `m_φ`, `CF^stk` | `[pt/μ₂] → pt`; `B𝔾_m → pt` | `χ(pt)/χ(μ₂) = 1/2`, so `CF^stk(1) = 1/2`, `CF^na(1) = 1`; `χ(𝔾_m) = 0`, undefined | ok, matches JOY06 (12)–(13) | C06 |
| 0.2 `Eu_V` | smooth; node; cusp; `P ∉ V` | 1; two reduced points, degree 2; `μ⁻¹(0) = Spec K[t]/(t²)`, Segre class `2[pt]`, 2; empty, 0 | ok | none |
| 0.3 `Crit` | `x³` char ≠ 3 and char 3; `x^p`; `Σx_i²` char ≠ 2; `x^k` | `(x²)`; ideal 0; ideal 0, `f` not constant; reduced origin; `k` points | ok | none |
| 1.1 headline, `ν` of the fat point | `K[x]/(x²) ⊂ 𝔸¹` | cone `K[x,t]/(x²)`, one component of multiplicity 2 over a point, `c_X = 2[0]`, `ν = 2`; Milnor formula `(−1)(1 − 3) = 2`; reduced point 1 | ok | none |
| 1.1 headline, node | `V(xy)` | complete intersection, cone a line bundle, `c_X = −[L₁] − [L₂]`, `ν(0) = −2`; smooth formula gives −1 | ok | none |
| 1.1 stacks, products | `B𝔾_m`; fat point squared | `(−1)¹·1 = −1`; `2·2 = 4` | ok | none |
| 2.1 headline, `S_X` | fat point, char ≠ 2; `𝔸¹` char `p > 2` | `d(a + bx + cx² + ex³) = (b + 2cx)dx` mod `x²`, kernel `K ⊕ Kx³`, `S⁰ = Kx³`; `d(x^p) = 0`, `S⁰ = 0`, `x^p ∉ K` | ok; the source's splitting claim fails (Source issues) | none |
| 2.2 no d-critical structure on `(x, y)²` | chart of dimension `n` | ideal needs `(n − 2) + 3 = n + 1` generators, only `n` partials | ok | none |
| 2.2 charts | `f = 1` on `𝔸¹`; `x³/3`, char ∉ {2, 3}; stabilisation | `1 ∉ S⁰`; `Crit = (x²)`, `x³/3 ∈ S⁰`; `Crit(f ⊞ z²) = Crit(f) × 0` needs char ≠ 2, in scope | ok | none |
| 2.3 d-critical stacks | scheme; `B𝔾_m`, `s = 0` | atlas `id`; pullback to `pt` is `(pt, 0)` | ok, matches JOY15 Definition 2.53 | C03 |
| 2.4 `K_(X,s)`, `κ_x` | `B𝔾_m`; stabilisation by `z²` | pullback formula `(𝔤^∨)^⊗(−2) = 𝔤^⊗2`, `κ`: `(Λ¹𝔤)^⊗2`; `q = dz⊗dz`, Hessian would give factor 2 | ok, matches (2.43)–(2.44) | R02 adds `P_Φ` |
| 3.1 twist | `ℂ^×`, double cover | `H⁰(ℂ^×, L_Q) = 0` against `ℚ` | ok as hypercohomology | C07 |
| 3.2 headline, quadratic form | `Σ z_i²` on `ℂⁿ`, `n = 1, 2` | `n = 1`: swap on `H̃⁰`, `M = −1`, `τ = (−1)(−1) = 1`; `n = 2`: Dehn twist trivial on `H¹`, `M = 1`, `τ = 1` | ok, matches Example 2.14 | none |
| 3.2 `f = 0`; `x³`; stalk Euler characteristic | — | `pφ₀ = id`, `τ = (−1)^(dim U)`, multiplicative under products; rank 2, `τ = −M`; `(−1)^(d−1)(χ(MF) − 1)`: 2 for `x³`, `(−1)^d` for `f = 0` | ok, equals `ν` | none |
| 3.3 predicate | point as `Crit(x²)` and as `(pt, pt, 0, id)` | rank 1, `T = 1` both ways | values ok; clause not statable | R02 |
| 4.2 dimensions | `Q = (1 → 2)`, `d = (0,1)`, `e = (1,0)` | `−χ_Q(e, d) = 1`, fibre `Ext¹(S₁, S₂) = 𝔸¹`; `dim p = χ_Q(d, e) = 0`, both stacks of dimension −1 | ok | none |
| 4.5 Borel–Moore homology | `BG`, `G = 𝔾_m`, `GL_n` | `H^BM_n = H^(−n−2 dim G)(BG)`: degrees −2, −4, …; `≤ −2n²` | ok, matches DAV24 §2.3.2 | R05 |
| 5.2 headline, tilt slopes | `ω = αH`, `B = bH` | both sides `(ch₂H − b ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b ch₀H³))` iff `b² − w = b²/2 − α²/6` | ok | none |
| 5.3 Mukai pairing | `O_S`, `k(x)` | −2, −1, 0 against `−χ = −2, −1, 0` | ok | none |
| 6.1 `K(St)` | `GL₂`; `pt` against `𝔾_m × B𝔾_m` | `(𝕃² − 1)(𝕃² − 𝕃) = 𝕃(𝕃 − 1)²(𝕃 + 1)`; equal classes, `χ^na` 1 and 0 | ok | C01 |
| 6.2 Hall product | `δ₁ * δ₁` in Vect; `S₂ * S₁`, `S₁ * S₂` on `1 → 2` | `[BB → BGL₂] = (1 + 𝕃)δ₂`; all of `[𝔸¹/𝔾_m²]`; one point with `𝔾_m²` | ok, subobject first | N03 |
| 6.3 `ε̄` | Vect, class 2 | `δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂`; pole order 2 drops to 1 | ok | R03 |
| 6.4 bracket, `DT̄` | Jacobi; `M × B𝔾_m`; point class | `a(b − c) + b(c − a) + c(a − b) = 0`; `−χ(M, −ν_M)`; `−χ(X)` | ok | R03, C04 |
| 7.1 CoHA degree | one vertex; `1 → 2`; Jordan | `1·1 ∈ H^(−2)(BGL₂) = 0`; shift `χ(e₂, e₁) − χ(e₁, e₂) = +1`; 0 | ok | R04 (relative CoHA) |
| 8.1 free Lie object | `M = ℕ`, `V` in degree 1 | degree 2 part `Λ²V`, dimension `n(n − 1)/2` | ok | none |
| 9.1 axioms | `k[x]`, `D(xⁿ) = x^(n+1)` | all of 9.1 holds; covariance: 0 against `x³` | fails | R01 |
| 9.2 `Y`, grading | `α = 0`; vect | only `i = j = 0`, `Y(1, z) = id`; point class in degree `2n²` | ok, matches (4.10)–(4.11) | none |
| 10.2 Milnor fibre | `x²`; `x^k`; smooth | `X_(2m,1) = μ₂ × 𝔸^m`, `Z = [μ₂]·𝕃⁻¹T²/(1 − 𝕃⁻¹T²)`, `S = [μ₂]`, `S^φ = [μ₂] − 1`, Euler characteristic 1; `[μ_k]`; 1 and 0 | ok | C08 |
| 10.3 orientation data | spherical object; shift | `det(k) ⊗ det(k^*)⁻¹` trivial; `Ext^•` unchanged | ok, matches KS08 Definition 15 | none |
| 10.4 quantum torus | `ℤ²`, `⟨e₁, e₂⟩ = 1` | `ê₁ê₂ = 𝕃·ê₂ê₁`; `ê_γ ê_(−γ) = 1` | ok | none |
| 11.3 signs | ideal sheaf of a curve; stable pair | `(−1)¹(−D·β) = D·β`; `ch(I•) = −ch(𝔽)` in degrees ≥ 1, factor `(−1)^k` | ok for schemes | R05 |

**Library declarations opened at the pins.** Mathlib: `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`). Tau Ceti: `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), `AlgebraicGeometry.Scheme.Modules.fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`, for a quasi-coherent module), `TauCeti.fittingIdeal` (`TauCeti/RingTheory/FittingIdeal/Basic.lean`), `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`; it takes a monoid `G` and a normalised factor set `α : G → G → kˣ` over a commutative semiring, so 10.4 uses `Multiplicative Γ`, as ScatteringDiagrams §4.3 does). All exist under the names the README gives.

**Supplier citations.** Every cited section exists where cited (main, or the open head for QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary, both earlier in the merge order). "Read" means I read the section's statement; "heading" means I confirmed the section and its title only.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.1, 1.1, 2.3, 3.4, 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | heading; stacks, algebraic stacks, inertia, quotient stacks | lisse-étale site not there (C03) |
| 0.1 | EtaleCohomologyFoundations F.2.5, F.3 | yes | read F.2.5: `RΓ_c` for separated finite type | ok |
| 0.2 | NashBlowups §§2.1–2.2 | yes | read: Nash blow-up, Nash cotangent bundle, cusp `X* ≅ 𝔸¹` in characteristic 0 | ok |
| 0.2 | SchemeAndStackFoundations §5.2, §5.4 | yes | read: degree on `CH₀` of a proper scheme; Segre and Chern classes of bundles | Segre classes of cones absent, hence the planned addition |
| 0.3, 2.1, 2.5 | ComplexComparisonPartII §C-1.1 | yes | heading and the description of `complexSchemeAnalytification` in MixedHodgeModules | ok |
| 0.3, 2.1, 2.4, 2.5 | ComplexManifolds §§7.1–7.5 | yes | heading | — |
| 1.1 | SchemeAndStackFoundations §5.5; VirtualFundamentalClass §1.5, §5.3 | yes | read §5.3: intrinsic normal cone of a Deligne–Mumford stack | ok |
| 2.4, 3.1 | SchemeAndStackFoundations §2.11 | yes | read: `H¹_fppf(X, μ_n)` as line bundles with a trivialised `n`-th power | ok |
| 2.4, 10.3 | AlgebraicVectorBundles §§3.1–3.2 | yes | read §3.2 opening: exterior multiplication; heading "determinant of an extension" | — |
| 3.1–3.4, 4.5, 8.1, 8.2, 11.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 | yes | read: algebraic `D^b_c`, six operations, `RΓ_Z`, duality; perverse t-structure, `j_!*`; `pφ_f = Rφ_f[−1]` with monodromy | algebraic only; analytic case is the planned addition |
| 4.1, 4.5 | QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 | yes (open head) | read §2.1: prestacks and `Pts(X)` | ok |
| 4.1, 7.2, 11.1 | EnhancedDerivedSheaves E1.3, E1.8, E5:animation.1–.4, E5:presentability.3 | yes | heading | — |
| 4.1, 10.1 | DGAInfinity §§1.2, 1.3, 5.5, 9.2 | yes | read §9.2: left and right Calabi–Yau bimodule structures | 10.1's cyclic pairing is its own definition |
| 4.1 | DerivedModuleAlgebra Layer 4 | yes | heading | — |
| 4.2, 7.1 | QuiverRepresentations §§0.1, 1.1, 4.1 | yes | heading | — |
| 4.2 | ZigzagPreprojective §6.1 | yes | read: `Γ₃(Q, W)` with `d(a*) = ∂_a W` | ok |
| 4.2, 4.3, 5.1, 6.2, 11.1, 11.2 | SchemeAndStackFoundations §§1.17, 2.6, 3.4, 4.14 | yes | heading; §4.14 mentions Hilbert polynomials | — |
| 4.4, 5.4 | AlgebraicModuliForArithmeticGeometry §5.1, §7.3 | yes | read §5.1: rigidifiable inertia subgroups | ok |
| 4.4, 6.2 | ComplexComparisonPartII §C3.2c | yes | read: `Coh_(X/B)` is algebraic | ok |
| 4.4 | SchemeKTheoryOperations §1.3 | yes | heading | — |
| 4.4, 4.5, 11.3 | TopologicalKTheory T2, T3 | yes | read T3 opening: relative triples `(E, F, σ)` | fits `ch^Z` |
| 4.5 | EtaleHomotopyTypes §5.2, §5.3a | yes | read both: `Sing_an` of simplicial schemes; descent for smooth quasi-projective varieties only | wider case is the planned addition |
| 4.5, 7.1, 11.3 | AlgebraicTopology Layers 2, 6, §8.8 | yes | read §8.8: classifying spaces of discrete groups | `BG` for `G = GL_n(ℂ)` is not §8.8; 4.5 uses the atlas formula instead |
| 4.5, 9.2, 11.3 | CharacteristicClasses C3.2, C5.2, C6.2 | yes | heading | — |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes (open head) | read: reduced Hilbert function `χ/r`; factor `n!/Hⁿ` recomputed | ok |
| 5.2, 5.4, 10.4 | BridgelandStability §2.2, Layer 3, §§7.1–7.2 | yes | headings and the layer list | slicings are §0.1 (C02) |
| 5.2 | EtaleDualityAndPerverseSheaves §2.3 | yes | heading | — |
| 5.2, 5.3 | AlgebraicModuliForArithmeticGeometryPartII §§1.1, 1.2, 1.7; SchemeAndStackFoundations §5.8, §5.10 | yes | heading; §5.8 has `ch` and `td` | — |
| 5.3 | K3Surfaces §0.1 | yes | read: `IsAlgebraicK3` over an algebraically closed field | ok |
| 6.1, 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | read: `K₀Var k`, any field | ok |
| 6.4, 7.1 | GrothendieckEulerForms §§5.4, 5.8, 7.2 | yes | read §7.2: numerical quotients | ok |
| 7.2 | SchemeAndStackFoundations §1.22, §2.18; StablePeriodicCurved §2.4, Layer 7 | yes | read §1.22 and §2.4: `QCoh` on stacks; singularity category of an abelian category | — |
| 9.1 | AffineLieAlgebras §A6.1 | yes | read: covariance is an independent axiom there | the agreement Check fails (R01) |
| 10.2 | JetSchemesAndArcSpaces §4.1 | yes | read: jet functor and its representability | ok |
| 10.4 | ScatteringDiagrams §0.3, §4.3 | yes | read §4.3: `q^β` twist on `Multiplicative L` | ok |
| Scope | CountingBundlesAndHallAlgebrasOfCurves §11.5 | yes | read: Euler-characteristic Hall convolution on curves | distinct from 6.2 |

**Planned supplier additions** (all five suppliers are on main, so each can take an addition). Segre classes of cones: SchemeAndStackFoundations §5.4 has Segre classes of vector bundles only; the planned statement is Fulton's and general. Good moduli spaces: no roadmap defines them (WeightedBlowUps proves the diagonalisable affine case and says the general notion is not needed there); the statement is ALP13 Definition 4.1 on §1.22a. Betti descent: extends §5.3a; true for schemes locally of finite type through local sections. Flat pullback on Borel–Moore homology: stated for schemes; see R05 for stacks. Analytic constructible complexes: see the third question.

**Duplication.** Searched main and the open heads by object for the Behrend function, Euler obstruction, d-critical loci, stack functions, motivic and cohomological Hall algebras, tilt stability, Mukai vectors, motivic Milnor fibres, graded vertex algebras, stable pairs, Fitting supports, orientation data in the Kontsevich–Soibelman sense, good moduli spaces and King stability: no other owner. Ownership against the 38 open pull requests whose files I had was checked through the roadmaps search.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, MinimalModelProgramDictionary; Gieseker stability of torsion-free sheaves is owned by MinimalModelProgramDictionary §7.3 and cited by 5.1, which keeps the pure-sheaf form with an agreement Check; the intrinsic normal cone is owned by VirtualFundamentalClass §5.3 and cited by 1.1; nothing else shared.

**Organisation.** The layers are the roadmap's own: no layer is named after a source, and the order 0 → 1 → 2 → 3 and 4 → 5 → 6 → 7 → 8 is forced by the Needs lines; Layers 9, 10 and 11 hang off 4, 6 and 5.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3, the roadmap's first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and `𝔻_X` → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 (analytic: planned addition); `PV_(U,f)`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; chart isomorphisms `ω` → 3.3; compatibility under embeddings → no provider (R02).

Downstream use: `DT̄^α(τ)` (6.4), 8 clauses: Calabi–Yau threefold → convention missing (C04); Gieseker `τ` → 5.1; moduli stack → ComplexComparisonPartII §C3.2c; `δ_ss` and `*` → 6.2; `ε̄` → 6.3; Behrend function → 1.1; `χ^na` → 0.1; projection to virtual indecomposables and `Π^CF` → no provider (R03).

Downstream use: descendent operator `τ_k(γ)` (11.3), 7 clauses: `π_M`, `π_X`, `I`, `Z` → hypotheses of 11.3; `ch^Z` → TopologicalKTheory T3, CharacteristicClasses C6.2, 4.5; Borel–Moore homology → MixedHodgeModulesAndIrregularHodgeTheory §1.2 for schemes, 4.5 for stacks; flat pullback → planned addition for schemes; cap product with supports → AlgebraicTopology Layer 6 for schemes; proper pushforward → §1.2 for schemes; the three operations for stacks → no provider (R05).

Source independence: 27 passages compared with 17 sources, none shared beyond formulas and standard names; largest share JS12 and JOY15, 16 each of 184 locators; contents compared with JOY15 (§§2.1–2.8) and JS12 (§§3–5): independent, Layer 2 takes its five sections from JOY15 §§2.1–2.4 and 2.8 with Bussi's structure added and the rest of JOY15 unused, and JS12's material is spread over Layers 0, 1, 5 and 6.

Research link: the definitions are those in which BBDJS15 (2015) and BBBJ15 (2015) state the DT perverse sheaf, Joyce–Song (JS12) and Kontsevich–Soibelman (KS08, KS11) their invariants, Davison–Meinhardt (DM20) and Davison–Hennecart–Schlegel Mejia the BPS sheaves, and Joyce (JOY21) and Bojko–Lim–Moreira (BLM24) the vertex algebras; rests on the README and on the sources read.

## Not verifiable

- BBBJ15 (2.3, 2.4, 3.4): the text is in the cache but I did not open it; its locators for d-critical stacks duplicate JOY15's, which I read. Nothing in a finding depends on it.
- Sections outside the sample whose source locators I did not open: 2.5 (BUS19, GS26), 4.1–4.4 (TV07, PT24C3, PAD23, REI05, LIE06), 5.2–5.4 (BMT14, FT24, BM14, AHLH23, PTK3), 7.2, 8.2 beyond DHSM §1.2.5 and DM20, 11.1–11.2 (PT09, LW15, NES25, MSY25). Their Checks were recomputed; their page numbers were not checked.
- The README's remark that BMT14 Definition 3.2.3 has a misprint: BMT14 not opened.
- Supplier sections marked "heading" in the table: existence confirmed, statements not read.
- Elaboration: not available in this lane, and the design has no Lean file.

## Source issues

- **Error** in JOY15 at Theorem 2.1(a) with the closing paragraph of the theorem, pp. 8–9: the source says the splitting of `S_X` into constants plus `S⁰_X` holds for schemes over any algebraically closed field of characteristic not 2; it should be characteristic 0 only, since on the affine line in characteristic `p > 2` the function `x^p` is a section outside the sum; affects a stated result.
- **Gap** in JOY21 at Definition 4.1, p. 68: the source says a graded vertex algebra is given by the vacuum, creation and weak commutativity properties alone; it should also require translation covariance (or weak associativity), since a commutative algebra with a non-derivation `D` satisfies the three; affects nothing.

## For the human reviewers

- Scope: a dictionary roadmap; it proves no theorem and its four "headline statements" are computed examples. At the package stage `Suggested.lean` may therefore state little or nothing. Sources are refereed papers and arXiv preprints (design README, Summary and References).
- Licence: none; all 39 sources are recorded as certified in the manifest, read from the cache.
- Not tested: BBBJ15 and the sources listed under Not verifiable were not opened; wording and locators there were not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6ecfbf315eaa0684ea03d6341e282a71df4d2815", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
