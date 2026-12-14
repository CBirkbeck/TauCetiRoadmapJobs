Verdict: design
Name: LanglandsParametersAndPacketsDictionary
Base: none
Owner: none

## Scope

A dictionary roadmap. It defines the objects that research papers use to *state* local and global
Langlands-type results for a connected reductive group G, each in the generality those papers need,
and with each definition a few checks that pin down the intended meaning (a computed value, a
degenerate case, agreement with a notion already in the library, a non-example). It proves no
theorem of a paper, constructs no correspondence and asserts no conjecture.

It owns:

- **L-parameters** of a connected reductive group over any local field (archimedean or not, of any
  characteristic), valued in the complex L-group and taken up to Ĝ-conjugacy, in both the
  `W_F × SL₂(ℂ)` form and, for nonarchimedean F, the Frobenius-semisimple Weil–Deligne form; the
  **relevance** of a parameter to an inner twist; the set `Φ(G′)` of relevant classes.
- The **coefficient-general forms** that papers use alongside them: Weil parameters
  `W_F → ᴸG(Λ)` and global Galois parameters `Γ_K → ᴸG(Λ)` for a topological coefficient ring Λ,
  continuous and lying over the Weil or Galois group, with no semisimplicity condition.
- The **rigidifications of inner twists** that index packets across inner forms: pure, extended
  pure and rigid inner twists, with the matching **component groups** of a parameter (the plain
  `π₀(S_φ/Z(Ĝ)^Γ)` and the refined versions attached to each rigidification).
- **Local Langlands assignments** for G and a class of rigidified inner twists (a map, given as
  data, from pairs (inner twist, irreducible admissible representation or Harish-Chandra module) to
  relevant parameter classes), the **L-packet** of φ as a fibre, and an **enhancement** (a labelling
  of the union of the fibres over φ by irreducible representations of the appropriate component
  group, normalized by a Whittaker datum) as further data.
- **Tempered and essentially tempered** L-parameters.
- **Local Arthur parameters** (bounded and the unbounded variant needed for localizations), the
  associated L-parameter `φ_ψ`, and **formal global Arthur parameters** of quasi-split symplectic,
  special orthogonal and unitary groups over number fields, with multiplicities and with
  non-self-dual constituents paired with their duals, together with their localizations.

Boundaries:

- No correspondence is constructed and none is assumed: an assignment, an enhancement and a
  Whittaker normalization are data with stated axioms. Existence, character identities and
  endoscopic transfer stay with their owners (EndoscopicTransferAndUnitaryTraceComparison
  §§11.0d–11.4, ModularityAndLanglandsExtensions §§3.5, 3.13, 5.3, LocalLanglandsCorrespondenceForG2).
- Moduli and stacks of parameters, condensed ℓ-adic coefficients and semisimple parameters over
  `ℤ_ℓ`-fields are LanglandsParameterStacks (§§0.2, 1.13, 2.5); they are cited, not restated.
- The dual group, the L-group and its functoriality are ReductiveGroupsPartII RG2.5.
- Where a section on main already defines a narrower form, this roadmap states the general one and
  records the narrower one as a Check ("agreement with"): ExceptionalThetaCorrespondencesForG2 §0.7
  (complex L-parameters of *split* groups over a p-adic field of characteristic 0, with tempered and
  discrete) and §0.8 (raw and fixed-split component groups); ModularityAndLanglandsExtensions §3.8
  (discrete, multiplicity-free global Arthur parameters of quasi-split Sp and SO) and §3.13
  (parameters and `S_ϱ` of p-adic classical groups); EndoscopicTransferAndUnitaryTraceComparison
  §1.6 (inner twists, characteristic 0 only) and §11.0e (discrete global parameters of quasi-split
  unitary groups); SmoothRepresentationsOfLocalGroups SR.5.2 *wd-raw-parameters* (linear GL_n
  Weil–Deligne parameters); AutomorphicFormsOnReductiveGroups §2.5 (archimedean GL_n parameters
  and `IsBoundedParameter`).
- Discrete parameters, Vogan packets of specific families, stable characters and the
  Arthur-packet conjectures are not in scope.

Every definition is a numbered section with its own *Needs:* line, so a consumer can cite it alone.
`Suggested.lean` declares only what the pinned libraries can express (see Risks); every definition
whose carriers are missing (above all the L-group, which RG2.5 keeps README-only) is a README
target only.

## Final targets

The order is the order of construction; section numbers are a suggestion for the design.
Conventions to fix once, in the README's Conventions: Tau Ceti's local Artin map is arithmetic
(`weilDegreeAbelianization_weilArtinMap`: the degree of `Art(x)` is the normalized valuation of x),
and Tau Ceti's `WeilDeligneParameter` requires `r(w) N r(w)⁻¹ = q^{deg w} N` for the arithmetic
degree. The norm on the Weil group used below must therefore be **`‖w‖ = q^{deg w}`**
(equivalently `|·|_F ∘ Art⁻¹` for the *geometric* Artin map, as in Haines §4 and Deligne), not
`|Art⁻¹(w)|_F` for the arithmetic map; with the latter every Weil–Deligne relation and the formula
for `φ_ψ` change sign. The filed text leaves `‖·‖` undefined.

**Layer 0 — prerequisites that no roadmap states in the needed generality** (the "no gaps" rule).

- **0.1 The Weil group datum and the Langlands group of a local field.** For every local field F:
  the Weil group `W_F` with its map to `Γ_F` and the norm `‖·‖` (nonarchimedean: ClassFieldTheory
  Layer 9 `WeilGroup`; ℝ and ℂ: AutomorphicFormsOnReductiveGroups §2.5 `WeilGroupReal`,
  `WeilGroupComplex`, with the map `W_ℝ → Gal(ℂ/ℝ)`), and `L_F = W_F × SL₂(ℂ)` (F
  nonarchimedean) or `L_F = W_F` (F archimedean). Check: `‖Frob_arith‖ = q`; `‖·‖` is trivial on
  inertia; on `W_ℝ` it is `z ↦ |z|²`, `j ↦ 1`. Mostly citation; it fixes one interface.
- **0.2 Inner twists over any field.** EndoscopicTransferAndUnitaryTraceComparison §1.6 states inner
  twists and their classification by `H¹(F, G_ad)` for F of characteristic 0 only; positive
  characteristic local fields are needed (Fargues–Scholze, the function-field census papers).
  State the definition with `F^sep`, the equivalence of twists and the class in `H¹(F, G_ad)`;
  §1.6 is the characteristic-0 case. Checks: inner forms of `GL₂` over a p-adic field are `GL₂`
  and `D^×`; a torus has only the trivial twist; the unitary group of a quadratic extension is not
  an inner twist of `GL_n` for `n ≥ 2`.
- **0.3 Rigidified inner twists.** (a) *Pure*: an inner twist with `z ∈ Z¹(F, G)` lifting its
  `G_ad`-cocycle (Vogan; GGP §2 and §9 for classical groups). (b) *Extended pure*: with
  `b ∈ B(F, G)_basic` (nonarchimedean: BunGAndNewtonStrata §§0.6, 1.13, 1.18–1.19, 1.44 for
  B(G), J_b and basic classes; archimedean: Kottwitz, *B(G) for all local and global fields*,
  §§1.2, 1.4, 2.6, 10, which no roadmap states). (c) *Rigid*: Kaletha's set `H¹(u → W, Z → G)`
  and rigid inner twists (Kaletha, *Rigid inner forms*, §3.1 Theorem 3.1 and the class ξ, §3.2,
  §5.1, p. 28), and Dillery's version over local function fields (Dillery §3, §7.1). Checks: for
  split G over a p-adic field and `Z = Z(G_der)` every inner twist has exactly one rigidification
  (Kaletha §5.1, p. 29); over a p-adic field `H¹(F, SL₂)` and `H¹(F, GL₂)` are trivial while
  `H¹(F, PGL₂) = ℤ/2`, so `SL₁(D)` and `D^×` are inner forms that are not pure inner forms (they are
  reached by extended pure and by rigid twists); the forgetful maps between the three classes.
- **0.4 Parabolic and Levi subgroups of ᴸG and their relevance; semisimple elements.** Parabolic
  subgroups of `ᴸG` (closed, surjecting onto the Weil group, with parabolic identity component)
  and their Levi subgroups (Borel §3), extending the standard Levis `LLevi` of RG2.5
  *l-group-levi-subgroup*; relevance of a parabolic to an inner twist G′ (some parabolic subgroup of G′ of the
  corresponding type, transported by the twist, is defined over F); semisimple elements of
  `ᴸG(ℂ)` through the finite Galois form `Ĝ ⋊ Γ_ℤ` of RG2.5 and Tau Ceti's Jordan decomposition of
  Hopf-algebra points. LanglandsParameterStacks §2.3 (R-parabolics of generalized reductive groups)
  is the algebraically-closed-coefficient comparison. Checks: for a quasi-split G every parabolic is
  relevant; for `D^×` only `ᴸG` itself is.

**Layer 1 — L-parameters and relevance.**

- **1.1 Local Langlands parameter.** For G connected reductive over a local field F: a continuous
  homomorphism `φ : L_F → ᴸG(ℂ)` over `W_F`, with `φ(w)` semisimple for `w ∈ W_F` and `φ`
  algebraic on `SL₂(ℂ)`, up to `Ĝ(ℂ)`-conjugacy; φ is *relevant* to an inner twist G′ if every
  parabolic of `ᴸG` with a Levi subgroup containing `φ(L_F)` is G′-relevant; `Φ(G′)` is the set of relevant
  classes. (Borel §8.2; Haines §4, p. 9; Gross–Reeder §3.2, pp. 14–15; Kaletha §5.5.) Checks
  (from the filing, vetted): `GL₁` parameters are continuous characters of `W_F`, hence of `F^×` by
  Tau Ceti's `localWeilArtinEquiv` (nonarchimedean) and of `ℝ^×`, `ℂ^×` at the archimedean places;
  for `D^×` the parameters through the diagonal torus are not relevant and those through no proper
  Levi are; conjugate homomorphisms give the same class and relevance is a class invariant;
  agreement with ExceptionalThetaCorrespondencesForG2 §0.7 for split G over a p-adic field of
  characteristic 0. The filing's "every Levi minimally containing the image" is equivalent to
  Borel's form only through the conjugacy of minimal Levis containing the image; state Borel's
  form as the definition and the minimal form as a Check only if its proof is short.
- **1.2 Weil–Deligne form (F nonarchimedean).** A pair `(ρ, N)`: `ρ : W_F → ᴸG(ℂ)` over `W_F`,
  trivial on an open subgroup of inertia, `ρ(Frob)` semisimple, `N ∈ Lie Ĝ` nilpotent with
  `Ad(ρ(w))N = ‖w‖N`, up to `Ĝ`-conjugacy; the bijection with 1.1 by
  `ρ(w) = φ(w, diag(‖w‖^{1/2}, ‖w‖^{−1/2}))`, `N = dφ(e)` (Gross–Reeder §2.1, Proposition 2.2,
  p. 10, for possibly disconnected reductive targets; Jacobson–Morozov from NilpotentOrbits).
  Checks: for `GL_n` this is Tau Ceti's `WeilDeligneParameter` with
  `WeilDeligneParameter.IsFrobeniusSemisimple` (SR.5.2 *wd-raw-parameters*); the principal
  parameter (trivial on `W_F`, `Sym^{n−1}` on `SL₂`) goes to `ρ = ⊕_j ‖·‖^{(n−1)/2−j}` with N
  regular nilpotent, a twist of Tau Ceti's `TauCeti.WeilDeligneParameter.special n` (the design
  fixes which twist); agreement with LanglandsParameterStacks §1.13 after a field isomorphism
  `ℂ ≅ ℚ̄_ℓ` (its ℚ_ℓ-structure plays no role in the conditions).
- **1.3 Coefficient-general Weil parameters and global Galois parameters.** For a topological ring
  Λ: continuous `W_F → ᴸG(Λ)` over `W_F` (equivalently continuous 1-cocycles `W_F → Ĝ(Λ)`), and
  for a global field K continuous `Γ_K → ᴸG(Λ)` over `Γ_K`, up to `Ĝ(Λ)`-conjugacy, with no
  semisimplicity condition. Checks: for Λ = ℂ continuity forces finite inertia image; for
  `Λ = ℚ̄_ℓ` it does not (the unipotent tame example of LanglandsParameterStacks §0.2); for a
  `ℤ_ℓ`-algebra with the relatively discrete convention these are the condensed L-parameters of
  LanglandsParameterStacks §0.2 (Fargues–Scholze Definition VIII.1.1, p. 278), which this section
  cites rather than restates.

**Layer 2 — component groups, packets and temperedness.**

- **2.1 Component groups.** `S_φ = Cent(φ(L_F), Ĝ)`; `π₀(S_φ/Z(Ĝ)^Γ)` (quasi-split form);
  `π₀(S_φ)` (pure twists); the extended-pure group; `π₀(S_φ^+)` with `S_φ^+` the preimage of `S_φ`
  in the dual of `G/Z` (rigid twists, Kaletha §5.4, p. 41), with the central-character maps to the
  invariants of 0.3. Checks: agreement with ExceptionalThetaCorrespondencesForG2 §0.8 and
  ModularityAndLanglandsExtensions §3.13 (`S_ϱ` elementary abelian 2-group for classical groups);
  `SL₂` with a Klein-four image in `SO₃` gives `(ℤ/2)²`.
- **2.2 Local Langlands assignment, L-packet, enhancement.** Given G quasi-split and a class of
  rigidified inner twists (0.3), an assignment is a map from pairs (twist G′, irreducible admissible
  representation of `G′(F)` — SR.0.4 — or irreducible Harish-Chandra module — AutomorphicFormsOnReductiveGroups §2.4
  `IrrAdmissible`) to `Φ(G′)`, so that every image is G′-relevant; the L-packet `Π_φ(G′)` is the
  fibre over φ; an enhancement is a bijection from the union of fibres over φ to the irreducible
  representations of the component group of 2.1 matching the central characters, and a Whittaker
  normalization fixes the generic member (Haines §4 Conjecture 4.0.1 for the fibre; Kaletha §5.4
  diagram (5.7), p. 41, and §5.5 Lemma 5.7, p. 44; GGP §§9–10 for pure twists). Whittaker data:
  SR.2.3 *whittaker-functionals* (nonarchimedean); the archimedean definition is stated here unless
  the design finds an owner. Checks (vetted): for `GL_n` with a bijective assignment the packets are
  singletons; on `D^×` the packets of irrelevant (principal-series) parameters are empty — this
  needs relevance of the image as an axiom of an assignment, which the filed wording omits, and a
  class of twists that contains `D^×` (extended pure or rigid; not pure, by 0.3); packets
  of distinct parameters are disjoint and exhaust the irreducibles because the assignment is a map.
- **2.3 Tempered and essentially tempered parameters.** Tempered: the `Ĝ`-coordinate of `φ(W_F)` is
  relatively compact (the `SL₂` factor unrestricted); essentially tempered: its image in
  `Ĝ/Z(Ĝ)` is relatively compact, equivalently φ is tempered after twisting by a continuous
  1-cocycle `W_F → Z(Ĝ)` (the equivalence is a short lemma via the polar decomposition of the
  central torus; prove it in the section). Checks (vetted): `GL₁` tempered iff unitary, every
  character essentially tempered; for `GL₂`, `χ‖·‖^s ⊕ χ‖·‖^{−s}` with χ unitary and real `s ≠ 0`
  is neither; invariance under conjugation and unitary central twists; agreement with
  `TauCeti.ClassFieldTheory.IsBoundedParameter` (AutomorphicFormsOnReductiveGroups §2.5) for
  `GL_n` and with the
  "bounded" of ExceptionalThetaCorrespondencesForG2 §0.7.

**Layer 3 — Arthur parameters.**

- **3.1 Local Arthur parameters.** `ψ : L_F × SL₂(ℂ) → ᴸG(ℂ)` over `W_F`, `ψ(W_F)` with relatively
  compact `Ĝ`-coordinate, algebraic on both `SL₂` factors, up to `Ĝ`-conjugacy; the unbounded
  variant `Ψ⁺` (boundedness dropped) needed for localizations; `φ_ψ(w, x) = ψ(w, x,
  diag(‖w‖^{1/2}, ‖w‖^{−1/2}))`. (Arthur, *Unipotent automorphic representations: conjectures*,
  §4, pp. 24–26, and §6, pp. 37–38, where `L_F` carries `SU(2)` instead of `SL₂(ℂ)`; Arthur,
  *The Endoscopic Classification of Representations*, read in the author's outline of that title:
  §1, p. 3 for the bounded set `Ψ̃(G)`, `φ_ψ` and the chain `Φ̃_bdd(G) ⊂ Ψ̃(G) ⊂ Φ̃(G)`, p. 4
  for `S_ψ`, `S_ψ/Z(Ĝ)^Γ` and its component group, p. 5 for the unbounded `Ψ̃⁺(G)`; Mok §2.2.)
  Checks (vetted): for `GL_n` and ψ trivial on `L_F` and principal on the Arthur `SL₂`,
  `φ_ψ = ⊕_{j} ‖·‖^{(n−1)/2−j}` — that this is the parameter of the trivial representation is the
  supplied `GL_n` correspondence (SR.5.2 `rec`, AutomorphicFormsOnReductiveGroups §2.5 `recGL`), cited, not proved; ψ trivial on
  the Arthur `SL₂` gives exactly the tempered parameters; `ψ ↦ φ_ψ` respects conjugation; the
  `SU(2)` and `SL₂(ℂ)` forms of `L_F` give the same sets (ModularityAndLanglandsExtensions §5.3 uses `SU₂`);
  for quasi-split `SO(2n)` the classes up to `O(2n, ℂ)`-conjugacy that Arthur's statements use
  (outline §1, pp. 2–3) are the quotient of the `Ĝ`-classes by an involution, so each fibre has one
  or two elements (outline §2, p. 7, the integer `m_ψ`). The outline also asserts (§1, p. 3, with
  a one-line reason: boundedness, and an `SL₂(ℂ)`-homomorphism is fixed by its diagonal weights)
  that `ψ ↦ φ_ψ` is injective on bounded classes; the design states this Check at the generality
  its proof supports, or drops it if the proof is not short.
- **3.2 Formal global Arthur parameters.** Over a number field, for quasi-split symplectic,
  special orthogonal and unitary groups: formal sums `ψ = ⊞ ℓ_i (μ_i ⊠ ν_{b_i})` with multiplicities
  `ℓ_i`, `μ_i` unitary cuspidal on `GL_{m_i}`, `Σ ℓ_i m_i b_i = N`, stable under the (conjugate-)dual
  involution — **not** with every `μ_i` self-dual: a non-self-dual `μ ⊠ ν` occurs paired with its
  dual (Mok §2.3, pp. 15–17, the sets `Ψ(N) ⊃ Ψ̃(N) ⊃ Ψ̃_ell(N)`); the subset `Ψ(G)` of those that
  come from G (Mok Definition 2.4.5, pp. 23–24; Arthur 2013 §1.4), stated through the types of the
  self-dual constituents (ModularityAndLanglandsExtensions §3.4 for orthogonal/symplectic type;
  EndoscopicTransferAndUnitaryTraceComparison §11.0e for the unitary sign) and their multiplicities;
  localization `ψ_v = ⊕ ℓ_i (φ_{μ_i,v} ⊠ ν_{b_i}) ∈ Ψ⁺(G_v)` through the `GL_m` correspondences
  (Mok §2.3, p. 18: Ψ⁺ because Ramanujan is unknown; Arthur's outline §2, p. 6). Arthur's outline
  states the global sets through the hypothetical global Langlands group and says (§2, p. 5) that
  the monograph replaces it by self-dual cuspidal representations of `GL(N, 𝔸)`; it does not
  reproduce the formal sets, so the monograph's §1.4 is cited by its locator (as
  ModularityAndLanglandsExtensions §3.8 cites it from the 2011 manuscript) and the design writes
  the formal definition from Mok §2.3, which follows it. The outline supplies the comparison
  objects: the self-dual sets `Ψ̃(N)` of the twisted group `GL(N) ⋊ θ` and the injection
  `Ψ̃(G) ↪ Ψ̃(N)` given by the standard embedding of `ᴸG` (§4, p. 10, local; §5, p. 15, global), and
  the discrete subset `Ψ̃₂(G)` of parameters with finite centralizer (§2, p. 7, in the statement of
  the monograph's Theorem 1.5.2). Checks (vetted): for split `SO_{2n+1}`,
  `1 ⊠ ν_{2n}` is a parameter and `(1 ⊠ ν_{2n−1}) ⊞ 1` is not; for `Sp_{2n}`, `μ ⊞ μ^∨ ⊞ 1` with
  μ a non-self-dual cuspidal representation of `GL_n` is in `Ψ(G)` but not discrete; the
  multiplicity-free self-dual parameters with the determinant condition are exactly
  ModularityAndLanglandsExtensions §3.8's `Ψ₂(G)` (Arthur's `Ψ̃₂(G)`, outline §2, p. 7), and
  EndoscopicTransferAndUnitaryTraceComparison §11.0e's for unitary groups;
  LevelOneAutomorphicFormsForClassicalGroups §3.1 is a subset.

## Suppliers

All on main (the dictionary is new, so all of them precede it):

- **ReductiveGroupsPartII** RG2.5.1 (dual group, Galois action), RG2.5.2 *l-group* (Galois, finite
  and Weil forms, `WeilLGroup`), *l-group-levi-subgroup*, *dual-centre-and-fundamental-group*;
  RG2.1.1 (quasi-split forms), RG2.1.5 (`π₁`, z-extensions).
- **ReductiveGroups** Layer 7 (§7.2 relative root system, §7.3 parabolic subgroup schemes), Layer 7b,
  Layer 9 (Chevalley–Demazure), Layer 4 (Jordan decomposition).
- **ClassFieldTheory** Layer 7 (absolute local Artin map, arithmetic normalization C.6) and Layer 9
  (local Weil group); **LocalFieldsRamification** layer 4 (inertia, tame quotient).
- **AutomorphicFormsOnReductiveGroups** §2.4 (Harish-Chandra modules, `IrrAdmissible`), §2.5
  (`W_ℝ`, `W_ℂ`, `recGL`, `IsBoundedParameter`); Layers 3–4 (cuspidal automorphic representations).
- **SmoothRepresentationsOfLocalGroups** SR.0.4 (admissible representations), SR.2.3
  (*whittaker-functionals*), SR.3.3 (tempered representations, for consumers' comparisons only),
  SR.5.2 (*wd-raw-parameters*, *wd-frobenius-semisimplification*, *classical-llc-normalization*).
- **EndoscopicTransferAndUnitaryTraceComparison** §1.1 (nonabelian `H¹` with crossed-module
  coefficients), §1.6 (inner twists, characteristic 0), §1.11 (Kottwitz's map), §11.0e (discrete
  unitary global parameters).
- **ModularityAndLanglandsExtensions** §3.4 (orthogonal/symplectic type of a self-dual cuspidal
  representation), §3.8 (discrete global Arthur parameters), §3.13 (classical `S_ϱ`).
- **LanglandsParameterStacks** §0.2 (condensed L-parameters), §1.13 (Weil–Deligne parameters over
  ℚ_ℓ-algebras), §2.3 (R-parabolics), §2.5 (semisimple parameters).
- **BunGAndNewtonStrata** §§0.6, 1.13, 1.18, 1.19, 1.44 (B(G), J_b, basic classes, the map to
  `H¹(E, G_ad)`).
- **ExceptionalThetaCorrespondencesForG2** §§0.7–0.8 (narrower forms, for the agreement Checks).
- **NilpotentOrbits** Layer 2 (Jacobson–Morozov, for 1.2); **ProfiniteCohomology** Layer 9
  (Galois cohomology interface).
- **ArithmeticGaloisDuality** R02.1.2 (Tate's inverse-limit sequence for compact coefficients),
  R02.1.5 (continuous extensions of profinite groups classified by `H²`, their automorphisms over
  both ends by `Z¹`), R02.4.2 (local duality at the archimedean places), with **ClassFieldTheory**
  Layer 5 (nonarchimedean local duality): the inputs of Kaletha's computation of `H^i(Γ, u)`
  (Theorem 3.1) and of the extension `1 → u → W → Γ → 1` (§3.2) on which 0.3(c) rests.
- **AutomorphicLFunctionsAndLocalFactors** Layer AL.3 (isobaric sums, strong multiplicity one) for
  the formal global parameters.
- Tau Ceti: `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.weilDegree`,
  `TauCeti.ClassFieldTheory.localWeilArtinEquiv`, `TauCeti.ClassFieldTheory.WeilGroupReal`,
  `TauCeti.ClassFieldTheory.WeilGroupComplex`, `TauCeti.ClassFieldTheory.IsBoundedParameter`,
  `TauCeti.WeilDeligneParameter`, `TauCeti.WeilDeligneParameter.IsFrobeniusSemisimple`,
  `TauCeti.WeilDeligneParameter.special`, the special-linear coordinate Hopf algebra
  (`TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`), the
  Jordan decomposition of Hopf-algebra points (`TauCeti.HopfAlgebra.Point.jordanDecomposition`),
  and `TauCeti.DynkinType.chevalleyGroupScheme` (simply connected Chevalley groups by Dynkin type
  only). Mathlib: `SemidirectProduct`, `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom`,
  `TopologicalAbelianization`.

## Consumers

- Designs on the board that use these notions without owning them:
  GanGrossPrasadConjecturesForClassicalGroups (Vogan packets over pure inner forms, relevance,
  component-group characters, Whittaker normalization).
- New roadmaps for the census papers that state their theorems through these definitions: the
  Kottwitz conjecture for local shtuka spaces (Hansen–Kaletha–Weinstein), local parameters of
  supercuspidal representations over local function fields (Gan–Harris–Sawin–Beuzart-Plessis),
  depth-zero L-packets of classical groups (Lust–Stevens), Arthur parameters and cuspidal
  automorphic modules (Jiang–Zhang), the doubling method for non-generic representations
  (Cai–Friedberg–Kaplan), isolation of the cuspidal spectrum and GGP (Beuzart-Plessis–Liu–Zhang–Zhu),
  local newforms for unitary groups (Atobe–Oi–Yasuda), the p-adic arithmetic inner product formula
  (Disegni–Liu).
- Later Part IIs of roadmaps already on main that today restate narrower forms
  (ExceptionalThetaCorrespondencesForG2, LocalLanglandsCorrespondenceForG2,
  ModularityAndLanglandsExtensions, GanGrossPrasadUnitaryGroups) can cite these sections instead.
  The roadmaps on main precede this one and cannot consume it without a cycle; they are compared
  against, not rewired.

## Sources

Recorded in `packages/LanglandsParametersAndPacketsDictionary/sources.toml` (certified unless noted):

- Kaletha, *Rigid inner forms of real and p-adic groups*, arXiv:1304.3292v5 (Ann. of Math. 184
  (2016)); §3.1 Theorem 3.1 and the class ξ (pp. 10–11), §3.2 (p. 12), §5.1 (pp. 28–29), §5.4
  diagram (5.7) (p. 41), §5.5 Lemma 5.7 (p. 44). Open repository.
- Haines, *The stable Bernstein center and test functions for Shimura varieties*, arXiv:1304.6293v3;
  §4 (pp. 9–10: admissible homomorphisms, relevance, `Φ(G/F)`, Conjecture 4.0.1, Remark 4.0.2,
  the normalization `|w| = q^{val(w)}` with `val(geometric Frobenius) = −1`). Open repository.
- Gross–Reeder, *Arithmetic invariants of discrete Langlands parameters*, Duke Math. J. 154 (2010),
  read in the authors' preprint (author page); §2.1 Proposition 2.2 (p. 10), §3.1 (p. 14), §3.2
  (pp. 14–15).
- Gan–Gross–Prasad, *Symplectic local root numbers, central critical L-values, and restriction
  problems*, arXiv:0909.2999v1 (Astérisque 346); §§2–4, §8 (p. 26), §9 (p. 30), §10 (p. 32),
  §25 (p. 92). Open repository.
- Kottwitz, *B(G) for all local and global fields*, arXiv:1401.5728v1; §1.2, §1.4 (pp. 2–5),
  §2.6, §10. Open repository.
- Dillery, *Rigid inner forms over local function fields*, arXiv:2008.04472v4 (Adv. Math. 430
  (2023)); §3, §7.1 (p. 67). Open repository.
- Mok, *Endoscopic classification of representations of quasi-split unitary groups*,
  arXiv:1206.0882v5 (Mem. AMS 235 (2015)); §2.2 (p. 10), §2.3 (pp. 15–19), Definition 2.4.5
  (pp. 23–24). Open repository.
- Arthur, *Unipotent automorphic representations: conjectures*, Astérisque 171–172 (1989), 13–71,
  Numdam; §4 (pp. 24–26), §6 (pp. 37–38). Open repository.
- Arthur, *The Endoscopic Classification of Representations: Orthogonal and Symplectic Groups*,
  AMS Colloquium Publications 61 (2013), doi:10.1090/coll/061. Read in the author's 19-page outline
  of the same title on his page at the University of Toronto (author page; named in the answer to
  this job's references request). The outline has its own sections 1–5 and printed pages 1–19,
  and quotes the monograph's numbering for its theorems (Theorems 1.5.1–1.5.3, 2.2.1, 4.1.2,
  Proposition 3.4.1). Cited: §1 (pp. 2–5: `Φ̃(G)`, `Φ̃_bdd(G)`, `Ψ̃(G)`, `Ψ̃⁺(G)`, `φ_ψ`,
  `S_ψ`, the `O(2n)`-quotient for type `D_n`), §2 (pp. 5–7: global sets, localization into
  `Ψ̃⁺(G_v)`, `Ψ̃₂(G)`, `m_ψ`), §4 (pp. 10–11: `Ψ̃(N)` and `Ψ̃(G) ↪ Ψ̃(N)`), §5 (p. 15: global
  `Ψ̃(N)`). The monograph's §1.4 (formal global parameters) is not in the outline and is cited by
  locator alone.
- Fargues–Scholze, *Geometrization of the local Langlands correspondence*, arXiv:2102.13459v4;
  Proposition I.9.1 (p. 34), Definition VIII.1.1 (p. 278), Definition VIII.3.1 (p. 286). Open
  repository (comparison only; owned by LanglandsParameterStacks).
- Census papers that use the definitions (for the design's examples, not as sources of statements):
  Hansen–Kaletha–Weinstein, arXiv:1709.06651v4, §1 and §2.1 (p. 9); Lust–Stevens,
  arXiv:1611.08421v1, §1 and §9; Jiang–Zhang, arXiv:1508.03205v4, §2.2 (p. 13) and §3.1 (p. 23).
  The remaining papers of the filing are listed in the issue; Gan–Savin's G₂ paper is already
  cited by ExceptionalThetaCorrespondencesForG2 §0.7.

Waived (cited by locator alone; recorded as `waived` in the manifest after a human answer, so it
is never requested again):

- Borel, *Automorphic L-functions*, Proc. Sympos. Pure Math. 33 Part 2 (1979), 27–61,
  doi:10.1090/pspum/033.2/546608; §3 (parabolic and Levi subgroups of `ᴸG`, relevance), §8.2
  (admissible homomorphisms), §10 (desiderata, temperedness). No legal copy could be read; the
  design writes §§0.4 and 1.1 in its own words from Haines §4, Gross–Reeder §3.2, Kaletha §5.5 and
  Arthur 1989 §6, pp. 37–38, and gives Borel's sections as the classical locators.

Licence class of the filed sources: the arXiv and Numdam texts are open-repository; Forum of
Mathematics, Pi articles are open access on the publisher's site but the sources service does not
class that host; the paywalled journal versions (Annals, Duke, JAMS, Inventiones) are not fetched,
and the arXiv versions recorded above are the ones read.

## Risks

- **No L-group in Lean.** ReductiveGroupsPartII RG2.5 is README-only for *l-group*; Tau Ceti has
  no `LGroup`. `Suggested.lean` can state, on existing carriers: the `GL₁` Check through
  `localWeilArtinEquiv` and `TopologicalAbelianization (WeilGroup K)`; the `GL_n` Weil–Deligne form
  with `WeilDeligneParameter` and `IsFrobeniusSemisimple`; the `GL₁`/`GL₂` temperedness Checks with
  `IsBoundedParameter` on `WeilGroup K` and `WeilGroupReal`. The general L-group-valued definitions
  (1.1, 1.2, 2.x, 3.1) are README targets: Tau Ceti's `chevalleyGroupScheme` covers simply
  connected groups by Dynkin type only, so a general pinned `Ĝ` with its Galois action, and the
  semidirect product `Ĝ(ℂ) ⋊ W_F`, are missing — and they are RG2.5's to build, not this
  roadmap's.
- **Rigid inner twists.** Kaletha's definition depends on the canonical class ξ ∈ H²(Γ, u)
  (Theorem 3.1, proved from local duality and an inverse-limit computation; ArithmeticGaloisDuality
  R02.1.2, R02.1.5, R02.4.2 and ClassFieldTheory Layer 5 supply the inputs, not the computation
  itself) and is stated only in characteristic 0; Dillery's
  extension to local function fields needs fppf gerbes. No roadmap owns either. Under the "no gaps"
  rule the dictionary must state them; the design must decide how the existence of ξ (needed for the
  definition to be canonical) is stated — as the section's well-definedness lemma with Kaletha's
  proof, not as an unproved premise — and whether Dillery's fppf formalism has an owner
  (SchemeAndStackFoundations, or Tau Ceti's fppf algebraic-group API). This is the largest piece of the
  roadmap.
- **Relevance needs the types of rational parabolics of an inner form** (Borel–Tits: G′(F)-classes
  of F-parabolics ↔ Γ-stable sets of simple roots containing the anisotropic ones). The design must
  find it in ReductiveGroups Layers 7/7b or state it in 0.4.
- **Archimedean extended pure inner twists** need Kottwitz's algebraic cohomology of Galois gerbs
  for ℝ (Kottwitz 2014 §§2, 10); BunGAndNewtonStrata covers nonarchimedean fields only.
- **Global Arthur parameters** in the general (non-elliptic) form depend on the type of each
  self-dual cuspidal constituent, which ModularityAndLanglandsExtensions §3.4 and EndoscopicTransferAndUnitaryTraceComparison §11.0e supply; Arthur's `L_ψ` and the
  L-embeddings of Mok Definition 2.4.3 rest on a classification theorem (Mok Theorem 2.4.2, Remark
  2.4.4), so the dictionary should state `Ψ(G)` by the elementary multiset-and-type conditions and
  keep `L_ψ` out. The filed definition ("every μ_i self-dual") is the elliptic case; the design must
  not keep it as the definition.
- **Convention traps.** `‖w‖` (above); `SU(2)` versus `SL₂(ℂ)` in `L_F` (ModularityAndLanglandsExtensions §5.3 uses `SU₂`); the
  quasi-split component group `π₀(S_φ/Z(Ĝ)^Γ)` versus `π₀(S_φ)/π₀(Z(Ĝ)^Γ)` when `Z(Ĝ)^Γ` is
  disconnected; EndoscopicTransferAndUnitaryTraceComparison §1.6 is characteristic 0 only.
- **Two classical texts are only partly readable.** Borel 1979 is waived: its §3, the classical
  full treatment of parabolic subgroups of `ᴸG`, cannot be read, so the design must write §0.4 from
  Haines §4, Gross–Reeder §3.2, Kaletha §5.5 and Arthur 1989 §6 (the relevance condition for
  parabolics, pp. 37–38) and work out the remaining details (closedness, the Levi decomposition
  of a parabolic of `ᴸG`) itself. Arthur 2013 is read in the author's outline, which defines the
  local sets and the global sets through the hypothetical Langlands group but not the formal global
  parameters; for those the design relies on Mok §2.3 and cites the monograph's §1.4 by locator.
