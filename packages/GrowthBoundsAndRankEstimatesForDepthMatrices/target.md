Verdict: design
Name: GrowthBoundsAndRankEstimatesForDepthMatrices
Base: none
Owner: none

## Scope

This is Part I of a new four-part roadmap. The parts are this entry, then
`GrowthBoundsAndRankEstimatesForDepthMatricesPartII` (open target #50377), then Parts III and IV,
which are not filed yet. Part I is general mathematics. Nothing on main, in an open roadmap pull
request, on the board or in the pinned libraries owns its objects (see the report). It owns:

- **Layer 1: growth classes, requirements and tame systems (§§1–6).**
  - Allowances: nonnegative nondecreasing P : ℝ → ℝ with P(x) ≤ (2 + x)ⁿ on x ≥ 0.
  - Four uniform growth classes of a real family f in a real parameter u over an index set:
    linear, polynomial, exponential-linear and moderate size, all read through ℓ(x) = log(1 + |x|).
    Their rules and their Landau form along the top filter.
  - Moderate size at a scale T, with sc(T) = max(1, T).
  - Bounds over finite fibres and finite covers, including the Big-O fact along a finite supremum
    of filters.
  - Countably tested requirements, with the bornology comparison.
  - The pointwise selector.
  - Tame systems on categories, the lawful ones on preadditive categories, the functors that
    preserve them, and their pullback.
- **Layer 2: tools (§§7–12).**
  - Uniform partitions of a real interval.
  - Uniform equivalence relations, with conditional support, digits, the entropy h(o) = log #Out(o),
    descent along surjections, and digit encodings.
  - Integration of locally constant functions against finitely additive clopen measures: an
    application, with an addition to SmoothRepresentationsOfLocalGroups.
  - The spectral radius of a submultiplicative function on a commutative monoid, its modification at
    an element, and the transfer of homogeneous comparisons to roots: an application with an
    addition to BanachAlgebras, plus the collection's transfer argument.
  - Tail integrals, fading functions and exponential profiles.
  - Moment balls under weak convergence on a metric space.
- **Layer 3: gradings and decay (§§13–15).**
  - Gradings of families of sets over a parameter, and their codes.
  - Stretched decay with its power form, rules, limits and series.
  - Sums over a grading.
- §16 compares with the manuscripts S2, S3 and S4 and states nothing.

What Part I does not own:

- It cites the Landau relations (`Asymptotics.IsBigO`), Fekete's lemma
  (`Submultiplicative.tendsto_lim`), Prokhorov's theorem, Lebesgue differentiation and the pairing
  function from Mathlib.
- It cites the iterated tail integral, `labelEntropy`, compact-open contents with their integral,
  the uniform grid nodes `TauCeti.uniformNode` and the weak-closure facts from Tau Ceti.
- It plans none of the later parts: weight systems, delay intervals and propagator products
  (Part II), depth matrices, projector counts and rank categories (Part III), and row reconstruction
  (Part IV).
- The ring-level *tame structures with budgets* belong to their consumer,
  ControlledMatricesAndLicensedPresentations (#50376, §10). They are a different object from the
  category-level tame systems of §6, and Part I does not plan them.
- The Wasserstein spaces P_p and their compactness criterion belong to OptimalTransport §§3.3–3.4
  and Tau Ceti's `TauCeti.WassersteinSpace`. §12 is a different general statement: balls for an
  arbitrary continuous nonnegative g, and functions of growth o(g). It is stated in place and
  compared with them.

Section ids. Keep ids equal to the filed §n, with lettered clauses as filed. Five open targets
already cite §§1(a),(b), 1(b)(i)–(vi), 2, 2(a)–(c), 3(a),(c),(d), 13(a) and 13(c)(i)–(v) by these
numbers (see Consumers).

## Final targets

Headlines (1)–(9), as filed. Each has a Lean witness in OAI26lib at the commit recorded in
`sources.toml`, under lean/OAI/NumberTheory/BirchSwinnertonDyer. The declarations named below
were read there.

1. **The selector (§5).** Data:
   - α is a set, and β(a) is a set for each a ∈ α;
   - R_n : α → ℝ (n ∈ ℕ) are scores;
   - G is a countably tested dependent requirement on (α, β) (§4(c)).

   Then there is sel, depending only on R and G, with sel(a) ∈ β(a) whenever β(a) ≠ ∅, with this
   property. For every index set I, u : I → ℝ and x : I → α satisfying (H1)–(H3) of §5,
   G(u, x, i ↦ sel(x_i)) holds. The hypotheses are:
   - (H1) each R_n∘x is polynomially bounded in u;
   - (H2) the sequential solvability condition: along any r : ℕ → I and v with every R_n∘x∘r
     linearly bounded in v, some y with y_j ∈ β(x_{r(j)}) gives G(v, x∘r, y);
   - (H3) every β(x_i) is nonempty.

   Lean: BSD/Bound/Rating.lean, `Rating.select_spec`.
2. **Pullback of a lawful tame system (§6(c)).** Let C and D be preadditive, F : C ⥤ D additive,
   and S a lawful tame system on D. Then the pullback F*S is lawful on C, and F preserves all for
   (F*S, S). Lean: BSD/TameSys/Preserves.lean, `TameSys.pull`, `TameSys.PreservesAll.pull` and the `Law` instance
   for `pull`.
3. **Transfer to roots (§10(b)).** Data:
   - M is a commutative monoid, and q : M → ℝ has q ≥ 0, q(1) = 1 and q(xy) ≤ q(x)q(y);
   - ρ(x) = inf over n ≥ 1 of q(xⁿ)^{1/n};
   - f : ℝ² → ℝ is continuous, monotone on nonnegative arguments, and satisfies f(ca, cb) = c·f(a, b)
     for c ≥ 0.

   If q(zw) ≤ f(q(xw), q(yw)) for all w = xⁱyʲzⁿ, then ρ(z) ≤ f(ρ(x), ρ(y)). The instances are
   f = a + b and f = K·max(a, b); both also hold for the modification σ of §10(c). Lean:
   BSD/Growth/Refine.lean, `Scale.root_triangle`, `Scale.root_add`, `Scale.root_max`, `Scale.sat_add`, `Scale.sat_max`.
4. **Exponential profile from an iterated tail integral (§11(b), statement (4)).** Write
   Tf(z) = ∫_{(z,∞)} f and E(z) = e^{−z}. Call f *fading* if it is nonnegative, nonincreasing and
   at most cE.
   - If f and g are fading, g is continuous and Tf = Tg, then f = g.
   - If f is fading, c ≥ 0 and Tⁿf = cE, then f = cE.

   Lean: BSD/Cascade/Cascade.lean, `of_B_eq`, `of_iter_eq_decay`.
5. **Continuity on a moment ball (§12(c)).** Data:
   - X is a metric space with its Borel sets, and g : X → ℝ is continuous and nonnegative;
   - Ball(g, B) is the set of probability measures with ∫g ≤ B;
   - f is continuous and, for every ε > 0, |f| ≤ C_ε + εg.

   Then μ ↦ ∫f dμ is continuous on Ball(g, B) for weak convergence. §12(b) gives the companion
   statement: if every sublevel set of g is compact, the ball is compact. Lean:
   BSD/Ad/Moments.lean, `Mild.continuousOn`, `isCompact_momentBall`.
6. **Gradings and codes (§13(b)).** Maps d_i : J_i → ℕ form a grading over u exactly when there are
   injective c_i : J_i → ℕ with (i, j) ↦ c_i(j) of moderate size in (i, j) ↦ |u_i| + ℓ(d_i(j)).
   Lean: BSD/Bound/Grading.lean, `Grading.exists_code`, `Grading.ofCode`.
7. **Power form of stretched decay (§14(b)).** f : I → [0, ∞] is stretched in (u, w) exactly when,
   for some δ > 0 and allowance Q, f_i ≤ exp(−w_i^δ) for all i with Q(|u_i|) ≤ w_i. Lean:
   BSD/Bound/Stretched.lean, `stretched_iff`.
8. **Series (§14(e)).** Suppose g : I × ℕ → [0, ∞] is stretched in the parameter (i, n) ↦ u_i and
   the coordinate (i, n) ↦ max(w_i, n). Then i ↦ Σ_n g(i, n) is stretched in (u, w). The same
   section has the consequences for stretched sequences: tails, limits, finiteness and summability.
   Lean: BSD/Bound/Stretched.lean, `Stretched.tsum_nat` and the `StretchedSeq` lemmas.
9. **Sums over a grading (§15(b)).** Data:
   - G is a grading of J over u, with cost(i, j) = |u_i| + deg_i(j);
   - F : ΣJ × ℝ → [0, ∞] is nonincreasing in its real argument;
   - F(·, 0) decays along G;
   - for some allowance Q, F(x, Q(t)) ≤ e^{−t} whenever t ≥ 1 and cost(x) ≤ t.

   Then some allowance R gives Σ_j F((i, j), R(t)) ≤ e^{−t} for all t ≥ 1 and all i with
   |u_i| ≤ t. Lean: BSD/Bound/Grading/StretchedSum.lean, `Grading.decay_sum`.

General forms, final targets beside the filed ones. The filed ones stay as filed.

- **G1 (index universes, §§4–6).** The library fixes the index sets of requirements and tame
  systems in the lowest universe. In the Lean, `Requirement` and `TameSys.GoodObj`/`GoodMap`
  quantify over `I : Type`, while the classes of §§1–3 and 13–15 are stated for `α : Type*`.
  State the classes of §§1–3, 13–15 and their rules for index types in every universe. State
  requirements, the selector and tame systems with the universe of their index sets as a parameter.
  Headlines (1) and (2) hold in each universe, and the Lean's `Type` is the lowest case. A
  requirement that is a Prop cannot quantify over all universes, so the parameter is needed.
  Consumer #50367 states explicitly that it uses the §1 rules in any index universe.
- **G2 (the §10 addition, any monoid).** The spectral radius r of a submultiplicative
  p : M → ℝ on an arbitrary monoid, and the modification σ at a central element u with p(u) > 0,
  with all properties listed in the filed addition. Commutativity is used only for r(xy) ≤ r(x)r(y)
  when xy = yx, and centrality of u only for σ(xy) ≤ σ(x)σ(y). The filed text already marks this as
  a deduction, proved in the text with no Lean declaration (the Lean monoid is commutative,
  BSD/Growth/Refine.lean).
- **G3 (uniqueness of the integrand, §11(b), first sentence).** On an open interval U ⊆ ℝ, take
  locally integrable f and g with equal integrals over every compact subinterval. Then f = g a.e.
  on U, and f = g everywhere on U when f is monotone and g continuous on U. Tau Ceti states the
  cases U = ℝ and U = (a, ∞) (Suppliers). The Lean states only the fading-tail case
  (BSD/Cascade/Cascade.lean, `of_B_eq`).
- **G4 (the §9 addition).** Integration against an additive content on a ring of sets, with an
  arbitrary biadditive pairing β : V × W → N, with both orientations as instances:
  - scalar functions and a module-valued content, the case §9 uses;
  - module-valued functions and a scalar content, Tau Ceti's `CompactOpensAddContent.integral`.

  It also gives the multiplicativity criterion. See Suppliers for what is already stated.

## Suppliers

No roadmap of this family supplies Part I. Every supplier is on main or in the pinned libraries.

**Mathlib (pinned).** Every declaration the filed Needs lines name was found in the pinned Mathlib.
Two are easy to miss by name:
- `Finset.sum_range_sub` is the additive form of `Finset.prod_range_div`
  (`Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`);
- `Fintype.card_pi` is in `Mathlib/Data/Fintype/BigOperators.lean`.

Nearest owners not named in the filed text:
- §10: the Gelfand radius of a seminormed ring (`Mathlib/Analysis/Normed/Algebra/GelfandRadius.lean`)
  is the case p = ‖·‖ of the addition. It has `tendsto_gelfandRadius`, `gelfandRadius_le_norm`,
  `gelfandRadius_pow`, `Commute.gelfandRadius_mul_le`, `norm_pow_le_mul_pow_of_gelfandRadius_lt`
  (the growth constant), `gelfandRadius_le_of_norm_pow_le` and `gelfandRadius_eq_of_norm_pow_eq`
  (the comparisons of §10(a)).
- §11(b): `MeasureTheory.ae_eq_zero_of_forall_setIntegral_isCompact_eq_zero'`.
- §3(d): Mathlib has only the binary `Asymptotics.isBigO_sup`. The finite-supremum form stays a
  general statement, proved in place by induction, as filed.

**Tau Ceti (pinned).** Every Tau Ceti declaration in the filed Needs lines exists, with one
exception: `Icc_add_natCast_mul_subset_Icc`, in the General inputs list only, is not in the pinned
Tau Ceti. Drop it. Owners the filed text misses:
- §7: `TauCeti.uniformNode` (`TauCeti/NumericalAnalysis/Enclosure/ProjectionConstants.lean`) is the
  node t_k = a + k(L/n) itself. It comes with `uniformNode_zero`, `uniformNode_self` (t_n = b for
  n ≠ 0), `uniformNode_succ_sub` (cell length), `uniformNode_monotone`, `le_uniformNode` and
  `uniformNode_le`. The design must use it and not define the nodes again.
  `TauCeti.exists_lt_mem_Icc_add_natCast_mul` (`TauCeti/Algebra/Order/Floor/UniformMesh.lean`)
  gives the covering of §7(b) directly.
- §11(b): `MeasureTheory.LocallyIntegrable.ae_eq_zero_of_forall_intervalIntegral_eq_zero` (the case
  U = ℝ) and `MeasureTheory.ae_eq_zero_Ioi_of_forall_intervalIntegral_eq_zero` (the case
  U = (a, ∞)), both in `TauCeti/MeasureTheory/Integral/IntervalIntegral/LebesgueDifferentiationThm.lean`.
- §9: `TauCeti.CompactOpensAddContent.integral_eq_sum_smul_of_eq_sum_compactOpenIndicator`
  (expansions with overlaps) and `eq_integral_of_apply_compactOpenIndicator` (uniqueness), beside
  `integral` and `integral_eq_sum`.
- §10: `TauCeti.asympRank` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Rank.lean`) is a further
  special case: the ℕ-valued rank of a Strassen preorder.

**SmoothRepresentationsOfLocalGroups §SR.1.1 (on main): addition for §9.** The addition is
integration against an additive content μ : 𝒦 → W on a ring of sets 𝒦, with a pairing
β : V × W → N between additive commutative monoids that is additive in each variable and zero when
either argument is zero. It has three parts:
- existence and uniqueness of the additive map Σ v_i 1_{K_i} ↦ Σ β(v_i, μ(K_i)), overlaps
  allowed;
- R-linearity when β is R-linear in v;
- the multiplicativity criterion β(v, μK)·β(w, μL) = β(vw, μ(K ∩ L)).

What is already stated, searched by object:
- SR.1.1 "Finite-sum integration" states the special case of an A-valued Haar measure on a
  Hausdorff group.
- Tau Ceti's `CompactOpensAddContent.integral` states the case of an A-valued content on the
  compact opens of any space, with functions valued in an A-module M, β(m, a) = a•m: linearity,
  expansions with overlaps, uniqueness, naturality.
- Mathlib's `SimpleFunc.setToSimpleFunc` (under `FinMeasAdditive`) and Tau Ceti's
  `AddContent.integralSimple` cover real normed values.

None of these states the ring-of-sets form with a general pairing. None states the orientation §9
uses (R-valued functions, M-valued content, β(r, m) = r·m), which is the reverse of Tau Ceti's. So
the whole statement is the addition. Cite the special cases as its instances.

**BanachAlgebras (on main): addition for §10.** The addition is the spectral radius
r(x) = lim p(xⁿ)^{1/n} = inf_{n≥1} p(xⁿ)^{1/n} of a submultiplicative p on a monoid, with:
- 0 ≤ r ≤ p;
- r(xᵏ) = r(x)ᵏ;
- r(xy) ≤ r(x)r(y) for commuting x and y;
- maximality;
- the growth constant;
- the modification σ at a central u, with its properties.

Stated elsewhere, searched by object, are only the special cases listed above: `gelfandRadius`
(seminormed rings), `smoothingFun` (ring seminorms on commutative rings), `seminormFromConst`, and
`TauCeti.asympRank`. BanachAlgebras' README has no spectral radius of a function on a monoid (its
conventions are complex Banach algebras and Mathlib's `spectralRadius`). Neither does any other
roadmap: AsymptoticSpectra, SubadditiveAndMultiplicativeErgodicTheorems and the other Fekete users
were searched. So the whole statement is the addition (see Risks on its home).

**Neighbours, not suppliers:**
- OptimalTransport §§3.3–3.4 (Tau Ceti `TauCeti.WassersteinSpace`), for §12;
- IntervalArithmeticAndVerifiedEnclosures §7.2, another user of `TauCeti.uniformNode`;
- QuantitativeEquipartition (design #47070) and PointInsertionForFlags, other users of
  `TauCeti.labelEntropy`.

## Consumers

The board has five open targets that cite this Part I by section:

| Target | Sections cited |
|---|---|
| GrowthBoundsAndRankEstimatesForDepthMatricesPartII (#50377) | (P1)–(P5): the Notation (ℓ), the §1 Route, §1(a), §1(b)(i)–(vi), §3(a), (c), (d), §13(a), §13(c)(i)–(v) |
| OperatorCostsGaugesAndLogVolume (#50367) | the Notation (ℓ), §1(a),(b), the opening of §2 (sc, written σ) and §2 (moderate size at a scale) |
| ControlledMatricesAndLicensedPresentations (#50376) | the Notation, §§1(a,b), 2(a–c), 3(a,d) |
| ControlledMatricesAndLicensedPresentationsPartII (#50381) | §1(a)–(b), §1(b)(i)–(v), §2 |
| BandsAndRealizationOfWideSystems (#50361, claimed) | §§1(a), (b), 3(a) |

Parts III and IV of this roadmap will consume it once filed. The filed text names further family
consumers (it claims 378 parts in all), for example:
- RapidListsPropagatorsAndMatrixDecay;
- CostsOfOperatorsAndHalfSpaceProjectorsPartIII;
- FromScalarBandsToTheFullPort;
- LatticeRealizationsAndTheProductFormulaPartV;
- CoefficientSystemsAndLocalConditionsPartIV;
- LocalConditionsAndMatricesAtFinitePrecisionPartII;
- MomentBoundsTimeOperatorsAndPrecisionPartII and PartIV.

None of these exists yet on main, in an open pull request, in the merge order or on the board. The
end goal named is LeadingTermsOfLFunctionsOfAbelianVarieties, which is also not filed yet.

## Sources

All sources are in `sources.toml`, all `author-page`, and all certified. `needs-references.toml`
is empty: no text is missing.

- **OAI26lib**: OpenAI, formal library of github.com/openai/math, folder lean/OAI. Pinned at commit
  0364b3e, where the December 25 material was merged. The folder BSD/Bound is identical at the
  December 31 head. Apache-2.0. The key file is BSD/Bound/Defs.lean. The files behind the nine
  headlines and §§7–9 were read at the same commit, as listed in the manifest's version note. The
  filed Source lines are file lines and agree with the files read (e.g. `Rating` at Rating.lean:107,
  `Scale.root_triangle` at Refine.lean:140, `of_B_eq` at Cascade.lean:111).
- **OAI26SAC2**: OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*
  (2026), Lemma 57.2 with its proof, printed p. 400 (for §16).
- **OAI26SAC3**: OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*
  (2026), §38.1 and Definition 38.1, printed p. 269 (for §16).
- **OAI26SAC4**: OpenAI, *Synthetic arithmetic cohomology IV. L-functions of abelian varieties*
  (2026), Definition 20.1, printed p. 95 (for §16).

The filed "l." line numbers of the manuscripts do not match the service's extraction, and lines
are not citable in a README anyway. The design cites these items by number and printed page as
above. No book or paper beyond the collection is needed: the standard facts (Fekete, Prokhorov,
Lebesgue differentiation, Markov, Young) enter through Mathlib and Tau Ceti declarations.

## Risks

- **Stale or missing owners in the filed Needs.** This is not a blocker, but the design must fix
  it:
  - drop `Icc_add_natCast_mul_subset_Icc`;
  - build §7 on `TauCeti.uniformNode` and `TauCeti.exists_lt_mem_Icc_add_natCast_mul`, not on new
    nodes;
  - cite the Tau Ceti whole-line and half-line uniqueness lemmas in §11(b);
  - cite Mathlib's `gelfandRadius` API as the nearest owner for §10.
- **Home of the §10 addition.** BanachAlgebras is scoped to complex Banach algebras, and its
  conventions do not mention functions on monoids. The design job must confirm that BanachAlgebras
  accepts a monoid-level statement, for example as the general form behind the Gelfand radius. The
  alternative is to state the whole thing in place as a general statement, as §3(d) and §11(b)
  already do, and list the Mathlib special cases. Either way, no other roadmap states it.
- **Orientation of the §9 addition.** The instance §9 needs (scalar functions, module-valued
  content) is not Tau Ceti's orientation. The general pairing β is therefore essential to the
  addition. SR.1.1 is a Hecke-algebra section: the addition should sit there as a general lemma
  with SR.1.1's Haar integral and Tau Ceti's content integral as instances.
- **Universes (G1).** Requirements and tame systems quantify over index types, so they need a fixed
  universe parameter. Consumers reindex across universes, as Part II's "two universes" clause does
  for weight systems. The design must fix this convention in Layer 1, because every later part
  inherits it.
- **Section numbering is load-bearing.** Five open targets cite §§1–3 and 13 by clause. Any
  renumbering breaks them, so keep ids equal to the filed §n.
- **Lean generality below the statements.** The statements are more general than the Lean in
  three places, and the design must supply complete T1 routes for them:
  - §10: the Lean monoid is commutative;
  - §11(b): uniqueness is declared only for fading tails;
  - §8(a): the Lean takes α finite and nonempty.

  The filed routes are short and elementary. I checked the §10 non-commutative route and the §11(b)
  route for gaps and found none.
- **Foundations.** No risk from missing foundations: every input is in the pinned Mathlib or Tau
  Ceti, and the Suggested headlines need only elementary definitions (allowance, the growth
  classes, requirement, tame system, grading, stretched).
- **Source quality.** The sources are machine-written and not refereed. The consumer census (378
  parts) cannot be verified: only five family targets exist on the board today.
