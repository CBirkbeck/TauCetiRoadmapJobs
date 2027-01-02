# Package report: EntropyTopologiesAndProbes

## What the package delivers

- `packages/EntropyTopologiesAndProbes/README.md`: the accepted design written out in TauCetiRoadmap form. It has 5 layers and
  16 sections (ids 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.15, 5.16), the headline labels (1)–(12) and every Check of
  the design (34), plus one new Check (the probe of finite abelian groups, §1.2). The review's four small
  corrections and four format notes are applied (below).
- `packages/EntropyTopologiesAndProbes/Suggested.lean`: the acceptance test. It has 21 headline theorems with `sorry` and the
  definitions with real bodies they need. It imports 14 Mathlib modules and no Tau Ceti module.
- `packages/EntropyTopologiesAndProbes/metadata.toml`: `topic = "math.CT"`, `core = true`. The roadmap builds category and sheaf
  theory, which is algebra and geometry; the math.CT folders on main (AlgebraicWeakFactorizationSystems,
  CartesianDoubleCategories) carry the key.
- `packages/EntropyTopologiesAndProbes/additions.json`: `{"additions": []}`. The plan's `gaps` list is empty and the package found no
  missing supplier statement, so there are no units under `additions/`. `design/plan.json` is unchanged.
- `packages/EntropyTopologiesAndProbes/sources.toml`: unchanged. Nothing new was fetched, and every cited work is already recorded;
  `sources check` reports 0 problems and the manifest text check reports `[]`.

## Headline theorems

Every headline is statable at the pins and stated. None is left in the docstring as not statable.

| Headline | README | Lean name | Status |
|---|---|---|---|
| (1) covering sieves of a probe = `J_P`-covering sieves; so they form a topology | §2.6(1) | `mem_entropyTopology_iff` | stated |
| (1), general form: weighted category with a closed two-sided ideal | §2.6(c) | `exists_grothendieckTopology_isCoveringSieve` | stated |
| (2) sheaf criterion (sep) + (glue) | §2.7(2) | `isSheaf_entropyTopology_iff` | stated |
| (3) reduced sheaves abelian (as the four closure properties Mathlib's instance uses) | §3.10(3) | `isReduced_closure` | stated |
| (3), general form: sheaves vanishing where only the maximal sieve covers | §3.10(c) | `vanishesOn_closure` | stated (closure part) |
| closure under small limits and colimits | §3.9(a) | `isReduced_isClosedUnderLimitsAndColimits` | stated |
| monomorphisms = sectionwise injective | §3.10(b) | `isReduced_mono_iff` | stated |
| epimorphisms = locally surjective | §3.10(b) | `isReduced_epi_iff` | stated |
| (4) `H(A, B) = 0 ↔ A ≤ B` | §4.14 | `excess_eq_zero_iff` | stated |
| (5) triangle inequality; `H(A, B ⊓ C) = H(A, C)` for `A ≤ B` | §4.14 | `excess_triangle`, `excess_inf_of_le` | stated |
| (6) `H(φ_*A, B′) = H(A, φ⁻¹B′)` | §4.14 | `excess_directImage` | stated |
| (7) product lower bound (excess form) | §4.15 | `excess_directImage_fst_add_le` | stated |
| (8) product additivity; entropy additive on binary products | §4.15 | `excess_prodSubfunctor`, `entropy_prod` | stated |
| (9) shear inequality | §4.15 | `excess_shear` | stated |
| (10) `H(A, B) + H(B, 0) ≤ H(A − B, 0)`; complement formula | §4.15 | `excess_add_excess_zero_le`, `excess_top_add_excess_zero` | stated |
| (11) four properties of `λ`; `(C, K, λ)` is a probe | §5.16 | `RealDim.loss_properties`, `RealDim.exists_probe` | stated |
| (12) cost of "`f∘a` null" is `δX − δZ(f)` | §5.16 | `RealDim.cost_null_comp` | stated |

The definitions kept, each with a real body: `ProbeKit`, `ProbeKit.pair`, `Probe`, `cost`, `Persists`, `IsLocal`,
`IsCoveringSieve`, `entropyTopology` (an `sInf` of topologies), `VanishesOn`, `IsReduced`, `sectionsPresheaf`,
`mapSections`, `IsPointedSubsheaf`, `zeroSubfunctor`, `directImage`, `inverseImage`, `prodSubfunctor`,
`pointedSum`, `pointedNeg`, `sectionCost`, `excess`, `entropy`, `RealDim`, `RealDim.loss`. There is no sorry'd
data. One proved `example` shows that the four properties of `isReduced_closure` give `Abelian` on the full
subcategory through Mathlib's instance; it checks that the carrier fits the instance.

## What the README could not support in Lean, and why

- (3) is stated as the four closure properties (Prop classes), not as an `Abelian` instance, because an
  instance with a `sorry` body would be sorry'd data. The Mathlib instance in
  Mathlib/CategoryTheory/Abelian/Subcategory.lean gives the abelian structure from exactly these four properties,
  and the proved `example` confirms this at the pin.
- (7) is stated in its excess form. The section form needs the section `(x|pr_U, y|pr_V)` of the categorical
  product `X ⨯ Y`, whose sections are not definitionally pairs, and that encoding would be long and ad hoc. The
  section form stays in the README.
- (12) is stated for the cost with weight `ofReal ∘ λ`. It is not stated "in `P_δ`", because building `P_δ` as data
  would need the probe axioms proved inside a definition. `RealDim.exists_probe` states that such a probe exists.
- §3.10(c) is stated for its closure part only. Its mono/epi criteria in general, the isomorphism criterion of
  §3.10(b), the general statements of §§4.11–4.13 and the API (a), (b), (c) of §4.14 are README targets
  (API-level, not headlines). Saturation (§1.3) is a definition that no Part I headline uses, so it has no Lean
  declaration.
- The `Suggested.lean` declarations keep the README's standing hypotheses: reducedness, and pointed subsheaves for
  `A`, `B`, `C`. Some of them are not needed for some statements. For example, the triangle inequality holds for
  any subfunctors, and (6) needs neither reducedness nor the closedness of `B′`. They are kept so that the Lean
  generality equals the README's standing setting (see the adversarial pass, item 7).

## Corrections applied (review REV-DESIGN, C01–C04, N01–N04)

- **C01**: the Summary's general form of headline (1) now reads "a subadditive weight vanishing on identities".
- **C02**: EntropyTopologiesAndProbesPartII, LeadingTermsOfLFunctionsOfAbelianVarieties and
  OperatorCostsGaugesAndLogVolume are named as planned roadmaps ("is planned to state", "planned as this roadmap's
  second part", "is to take"). §1.3 no longer says what Part II proves; it says that the ultrapowers and the
  results on saturated probes lie outside this roadmap. The Scope bullet reads "outside this roadmap; planned as
  EntropyTopologiesAndProbesPartII". The filed citation of Part II's items 3, 9–13 and 16 stays in Downstream
  consumers.
- **C03**: the comparison now says the manuscript states that sheafification preserves entropy and relative cost,
  and states the fibre inequality `δX ≤ δY + δ(X ×_Y ∗)` separately. Rechecked at OAI26SAC1 lines 18160–18171
  (p. 355–356).
- **C04**: §§2.6 and 4.11 are added to the needs line of §4.14 and to the Dependencies paragraph of Layer 4. The
  definition of `c_B` now names the sieve `S(x, B)` of §4.11.
- **N01**: formal-library declaration names are written in plain type after their file, and a Names convention says so.
  133 code-font occurrences were converted, plus 5 context-dependent ones (cost, loss, Probe, top, h). This was
  also needed for the gate: those names share stems with this roadmap's Lean declarations (`cost`, `Probe`,
  `entropy`).
- **N02**: §3.9(b) now reads "an index type `I` in a universe at most `u`, the universe of `C`", and the
  Universes convention says that index categories are small in `u`.
- **N03**: h_eq_zero is added to the Probe/Capacity.lean list of §4.14.
- **N04**: the Homonyms convention names CrystalsAndSyntomicWindowsPartVI's ring-theoretic probe (checked at
  its open pull request head: its section 2.2(a)). It is written without a section id, so it is not read as a
  citation.

Other corrections made at the package stage:

- **Downstream consumers**: PairedComplexesAndTheCapacityDeterminantPartVII is removed. It does not use this
  roadmap: it is earlier in the merge order (line 217 against 683), its accepted design has no edge to
  EntropyTopologiesAndProbes, and it states its own test sites (its section 6.20). How the two relate is now
  said in Scope and ownership and in one clause of the Summary (see Ownership below).
- **Checks that rested on a later section**: the `*Needs:*` leads showed Checks of §§1.2, 2.4 and 2.6 resting on
  §5.16, and one of §4.12 resting on §3.10. Each is now self-contained:
  - §1.2: the vector-space probe Check verifies (L1)–(L3) directly (both sides of (L3) equal
    `dim X + dim Y − dim A + dim(ker f ∩ ker g)`). A new Check does the same for the probe of finite abelian
    groups (`log(|X||Y||ker f ∩ ker g|/|A|)`).
  - §2.4: the cost-of-nullity Check is computed directly, and its wrong variant is now `dim ker` in place of
    `dim coker`.
  - §2.6: the finite-abelian-group Check cites §1.2 and says why cost 0 forces a surjection.
  - §4.12: the Check cites the sheaves of §2.7.
  - The Layer 1 Examples point forward to §5.16 as a remark only.
- **§2.4**: `cost` is defined for any weight, as the Lean carrier is, with the probe's loss as the case used.
- **§2.5**: `IsLocal` is defined for any weight and any class of arrows.
- **Comparison**: the auxiliary pointed subsheaf in the route of (9) is renamed `M`, to avoid a clash with the Lean
  letter `D`.

## Duplication sweep and ownership

No removal. I checked every definition and theorem, by object, against main, the open roadmap pull requests, the
board's packages and the pinned libraries.

- `roadmaps grep -i --fixed --readme-only` (main and 498 open heads) for "Lawvere metric" found only
  InjectiveMetricSpacesAndTightSpans, which names the directed tight span of a Lawvere metric space as a topic it
  does not treat. The searches for "directed Hausdorff", "Hausdorff excess", "probe kit", "entropy topology",
  "null arrow", "frame of subsheaves", "sheaves of sets is regular" and "weighted categor" found no match. "real
  dimension" matched only other senses: ConformalMapping, ReductiveGroups, SchemeAndStackFoundations and others
  use it for the dimension of a real manifold.
- Board packages: a grep of every `packages/*/design/README.md` and `packages/*/README.md` for the same phrases
  found only PairedComplexesAndTheCapacityDeterminantPartVII.
- Pinned Mathlib and Tau Ceti:
  - No Lawvere metric or directed excess (the one "Lawvere" in Sites/Grothendieck.lean is a Lawvere–Tierney
    remark).
  - No `Frame` instance on `Subfunctor`.
  - No `Regular` instance for sheaves of sets (the RegularCategory/Basic.lean instances are generic).
  - No probe or loss structure.
  - The Tau Ceti lemmas the README uses (`Presheaf.surjective_app_of_isLocallySurjective`,
    `Presheaf.injective_app_of_isLocallyInjective`, `isIso_homMk_sheafifyLift`, `Subfunctor.mem_sheafify_iff`,
    `Subfunctor.mem_sieveOfSection_iff`) are cited, not restated.
- Ownership against PairedComplexesAndTheCapacityDeterminantPartVII, an accepted board design that is earlier
  in the merge order:
  - Its section 6.20 states test sites by axioms: a saturated probe in the sense of §1.3, with the entropy
    topology given as data and a functor to nonempty profinite spaces. Its cost, reduced sheaves (`|F(U)| ≤ 1` on
    N-trivial `U`) and entropy (`sup` of the cost of `f*x = 0`) agree with §§2.4, 2.7 and 4.14 on such a probe.
    I checked its composition orders: (L3) `ℓ⟨f, g⟩ = ℓ(f) + ℓ(ι_f g)` with `fg` meaning `f` then `g`, tails =
    (S1), cones = (S2).
  - Its section 6.21(i) is the pullback direction of §1.1(e) in a coreflective setting.
  - This roadmap is the owner of the general notions: probes that need not be saturated, the topology derived
    from the loss, and §1.1(e) as an "exactly when". That roadmap states only its special structure and cites no
    roadmap for it.
  - I do not cite it as a supplier, because nothing here needs it. Its name appears only in prose, with no section
    id beside it, and `depgraph.supplier_edges` reads no edge from this README.
  - Which of the two should eventually state the common axioms is a question for a human (below). The same
    question was left open by the REV-DESIGN of that roadmap.
- `Suggested.lean` gives no declaration the fully qualified name of a declaration in a roadmap I can read. All
  names sit in `TauCetiRoadmap.EntropyTopologiesAndProbes`.

## Notions moved down from later roadmaps

None. The roadmap has no roadmap supplier.

## Gaps

None. `design/plan.json` has `gaps: []`, no entry was removed, and no statement was found missing at this stage.

## Adversarial pass

V is the vector-space probe (`loss = dim coker`), F the probe of finite abelian groups (`loss = log |coker|`), O
the one-object probe (all arrows null, loss 0), and T the category `W → V → U` with `N = {h, h∘g}`, where `h` is
the arrow `V → U` and `g` the arrow `W → V`. The rows cover every statement written or changed in this package:
all Lean statements, the new and rewritten Checks, and the corrected Summary clause. The design's rows for the
unchanged README statements stand; they are in the design report and the review.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `ProbeKit` fields vs (K1)–(K6) | V; O; T | V: `ker f`, `ι f` the inclusion, `ι f ≫ f = 0`, `g ≫ f = 0 ⇒ ∃! l, l ≫ ι f = g`; O: `ker = one`, all null; T: no null identity, (K6) fails (`Z(id_U) = V` via `h`, `id_V ∉ N`) | fields encode (K1)–(K6) with the README's composition order (`ι f ≫ f` = `f∘ι_f`) | none |
| `Probe.loss_pair` vs (L3) | V, `f = g = id_k`; F, `A = X = Y = ℤ/2`, `f = g = id` | V: `loss(pair id id) = 1`, `loss id + loss(ι id ≫ id) = 0 + 1`; F: `log 2 = 0 + log 2` | `ι f ≫ g` = `g∘ι_f` | none |
| `exists_grothendieckTopology_isCoveringSieve` | empty category; `N = ⊤`, `w ≡ 0`; T with `w ≡ 0`; one arrow with `w ≡ 1` | empty: any `J`; `N = ⊤`: covering ⇔ `S = ⊤`, the trivial topology; T: `⟨h⟩` covers `U`, `R = ⟨h∘g⟩`, `h*R = ⟨g⟩` covers `V`, `(h∘g)*R = ⊤`, `h ∉ R`: transitivity fails, and T violates `hN_closed` (no null identity); `w ≡ 1` violates `hw_id` | the hypotheses `hw_id`, `hN_closed` exclude both counterexamples | none |
| `mem_entropyTopology_iff` | V; F; O | V: covering ⇔ `S = ⊤` (integer losses, a split surjection); F: `⟨ℤ/4 → ℤ/2⟩` covers `ℤ/2` (pullbacks of a surjection are surjections, every zero map factors), `id ∉`; O: only `⊤` | `J_P` as an `sInf`: the covering sieves form a topology in the family and lie in every member | none |
| `isSheaf_entropyTopology_iff` | O; F with `Hom(−, ℤ/2)`; V with constant `ℤ` | O: LHS true; (sep) at the null `id` gives `x = y`; (glue): local at `id`, so `∃x, p id x` and uniqueness gives `x|id = y`, RHS true; F: matching family on `⟨g⟩`, `g` surjective, descends along `g` and (glue) with `p_f(y) := f ∈ S ∧ y = x_f` returns it; V: every presheaf a sheaf, (sep) at `id ∈` every local condition | both directions hold on all three | none |
| `VanishesOn`, `IsReduced` | V: `Hom(−, kᵐ)`, constant `ℤ`; O | `Hom(0, kᵐ) = 0`: reduced; constant `ℤ` at `0` is `ℤ`: not reduced; O: only `0` | `Subsingleton` = "`X(U) = 0`" | none |
| `vanishesOn_closure` | `Q = ∅`; `Q` = all objects, `J` trivial; cokernel at `U ∈ Q` | `Q = ∅`: all sheaves, closed; all objects: zero sheaves; at `U ∈ Q` only `⊤` covers, so `a(F)(U) = F(U)` (one-object colimit of matching families), and the presheaf cokernel `Y(U)/im = 0/… = 0` | holds | none |
| `isReduced_closure` + the proved `example` | F: `0 → Hom(−,ℤ/2) → Hom(−,ℤ/4) → Hom(−,ℤ/2) → 0` | kernel and cokernel of reduction mod 2 vanish at `0`; elaboration: `Abelian (IsReduced P).FullSubcategory` found by `inferInstance` from the four classes | holds; the instance applies at the pin | none |
| `isReduced_isClosedUnderLimitsAndColimits` | `K = ∅` (empty diagram); `K` discrete on two objects | empty limit: terminal sheaf, value `0` everywhere, reduced; empty colimit: `0`; binary: sectionwise product of zero groups `0` | holds | none |
| `isReduced_mono_iff` | F: inclusion `Hom(−,ℤ/2) ≅ k ⊆ Hom(−,ℤ/4)`; zero map `Hom(−,ℤ/2) → Hom(−,ℤ/4)` | inclusion injective on every `U`, mono; zero map: not injective at `ℤ/2` (`id ↦ 0`), not mono | both directions | none |
| `isReduced_epi_iff` | F: reduction mod 2 | locally surjective; at `ℤ/2` the image misses `id_(ℤ/2)`; epi in reduced sheaves | the variant "surjective on sections" fails here, as the §3.10 Check says | none |
| `IsPointedSubsheaf`, `zeroSubfunctor` | F: `φ⁻¹{0}` for reduction mod 2; presheaf image of reduction | `{0}` closed by separatedness; `φ⁻¹{0}` = maps into `2ℤ/4ℤ`, contains `0`, closed; the presheaf image omits `id_(ℤ/2)` and is not closed, its closure is everything | the definition excludes the unclosed image | none |
| `excess_eq_zero_iff` | V: `L₁ ≠ L₂`; `A = B = ⊤`; `X = 0` | `H(Hom(−,L₁), Hom(−,L₂)) = 1 ≠ 0`, not `≤`; `H(⊤, ⊤) = 0`; `X = 0`: only `{0} = ⊤`, `0 ↔ true` | both directions; `⇒` uses `B` closed, `0 ∈ B` and `X` reduced (null arrows lie in `S(x, B)`) | none |
| `excess_triangle`, `excess_inf_of_le` | V: `X ⊇ Hom(−,L) ⊇ {0}`; `B = ⊤` | `H(X,{0}) = 2 ≤ H(X,B) + H(B,{0}) = 1 + 1`; `A ≤ B`: `c_(B⊓D)(x) = c_D(x)` for `x ∈ A`, since restrictions of `x` stay in `B` | hold for any subfunctors | none |
| `excess_directImage` | F: `φ` reduction mod 2, `A = ⊤`, `B′ = {0}`; `φ = −id` | both sides `log 2` (a section of `ℤ/4` nonzero mod 2 reaches `0` mod 2 along the inclusion of its kernel mod 2, index 2); `−id`: `H(−A, B) = H(A, −B)` | holds; `≤` uses the local bound of §4.14(a) | none |
| `excess_directImage_fst_add_le` | V: `X = Y = Hom(−,k)`, `D = A′ × B′` | reduces to `H(A,A′) + H(B,B′) ≤ H(A×B, A′×B′)`; `(pr₁)_*(A′×B′) = A′` (uses `0 ∈ B′`), `j⁻¹(A′×B′) = B′` (uses `0 ∈ A′`) | holds; `ENNReal.iSup_add` needs `0 ∈ A(1)`, `B(1)`: pointedness used | none |
| `excess_prodSubfunctor`, `entropy_prod` | V: `Hom(−,k) × Hom(−,k)`; `X = Y = 0`; `A = A′ = {0}` | `ent = 2 = 1 + 1` (a maximum gives 1); `0 = 0 + 0`; `H({0}×B, {0}×B′) = 0 + H(B,B′)`; `⊤ = prodSubfunctor ⊤ ⊤`, `{0} = prodSubfunctor {0} {0}` | holds | none |
| `excess_shear` | V: `A = X = Hom(−,k²)`, `B = Hom(−,L)`, `D = {0}`; `A = {0}`; `B = {0}` | `1 + 1 ≤ 2` (equality); `0 + H(B,D) ≤ H(B,D)`; `H(A, D) + 0 ≤ H(A, D)` (`D − {0} = cl D = D`) | holds | none |
| `excess_add_excess_zero_le` | V: `A = B = Hom(−,L)`; `A = Hom(−,L₁)`, `B = Hom(−,L₂)`; `A = {0}` | `0 + 1 ≤ 1`; `1 + 1 ≤ 2` (`L₁ + L₂ = k²`); `0 + 1 ≤ H(−B, 0) = 1` | holds | none |
| `excess_top_add_excess_zero` | V: `X = Hom(−,k²)`, `B = Hom(−,L)`; `B = ⊤`; `B = {0}` | `1 + 1 = 2`; `0 + ent = ent`; `ent + 0 = ent` | holds | none |
| `RealDim` fields vs (D1)–(D5); `RealDim.loss` | V with `dim`; F with `log |·|`; zero map `k → 0` | (D5) `dim X = rank f + dim ker f ≤ dim Y + dim ker f`; F: `|X| = |im f| |ker f|`; `λ(k → 0) = 0 − 1 + 1 = 0`, the variant `δY − δX = −1` | the kernel term is needed | none |
| `RealDim.loss_properties` | V: `f = g = id_k`; `e` iso; `f : k → k²`, `g : k² → k` | pairing: `λ⟨id,id⟩ = 2 − 1 + 0 = 1 = 0 + λ(0 → k) = 0 + 1`; `λ(e) = 0` (`Z(e)` N-trivial by §1.1(d)); subadditivity ⇔ `δZ(g∘f) ≤ δZ(g) + δZ(f)`, with `f` injective and `g` with kernel `f(k)`: `1 ≤ 1 + 0` | holds | none |
| `RealDim.exists_probe` | `ofReal` on nonnegative values | `ofReal(a + b) = ofReal a + ofReal b` for `a, b ≥ 0`; `ofReal` monotone | (L1)–(L3) transfer | none |
| `RealDim.cost_null_comp` | V: `f = 0 : k² → k`; `f = id_(k²)`; F: `f = id_(ℤ/2)` | `2 − 2 = 0`, attained by `a = id`; `2 − 0 = 2`, attained by `0 → k²`; `log 2`, attained by `0 → ℤ/2`; lower bound `δY = λ(f∘a) ≤ λ a + λ f` | holds; `δX − δZ(f) ≥ 0` by §5.16(a), so `ofReal` loses nothing | none |
| New Check §1.2, finite abelian groups (L3) | `A = X = Y = ℤ/2`, `f = g = id`; `f = 0`, `g = id` | `log(2·2·1/2) = log 2` both sides; `f = 0`: `⟨0, id⟩` injective, coker order 2; RHS `log 2 + log(2/2) = log 2` | holds | added |
| Rewritten Check §2.4, cost of nullity | V, `kⁿ`, `n = 0, 2` | `n = 0`: cost `0`; `n = 2`: every zero map has coker `k²`, cost 2; the `dim ker` variant gives `0` at `0 → k²` | the variant is excluded | rewritten |
| Summary, general form of (1) (C01) | one arrow, `w ≡ 1`, `N` all arrows | the maximal sieve has cost 1, no sieve covers | "vanishing on identities" is needed | corrected |
| Scope clause on PairedComplexesAndTheCapacityDeterminantPartVII | its section 6.20 against §§1.3, 2.4, 2.7, 4.14 | tails = (S1); cones: `f_n g_n = g_(n+1)` (`f` then `g`) = `g_n∘f_n = g_(n+1)`, `p_(n+1) f_n = p_n` = `f_n∘p_(n+1) = p_n`; reduced `|F(U)| ≤ 1` = `F(U) = 0`; entropy = `H(X, {0})` | the relation sentence is true | added |

Items 2 and 7 of the pass:
- **Context.** Every `Suggested.lean` declaration carries its binders in its own signature, or mentions the section
  variables `P`, `X`, `Y`.
- **`#check @name` comparison.** I put `#check @name` for all 45 declarations, with `pp.universes`, in one scratch
  file and elaborated it. Each elaborated type matches its README statement. `C` is `Type u` with
  `SmallCategory`, the sheaves take values in `AddCommGrpCat.{u}` and products are Mathlib's `Limits.prod` in
  `Sheaf (entropyTopology P) AddCommGrpCat`. No hypothesis was lost and nothing changed as a result.
- **Unused hypotheses.** Some standing hypotheses are not needed for every statement: `IsReduced` in
  `excess_triangle` and `excess_directImage`, and closedness of `B′` in (6). I list them here as a small
  correction and keep them for agreement with the README's standing setting.

## Elaboration

Command: `lake env lean <absolute path of Suggested.lean>`, run from the content checkout. Exit 0. There are
exactly 21 warnings `declaration uses 'sorry'` and no other message. The header is 14 `public import Mathlib.*`
lines, chosen from `#min_imports` and checked by elaboration; `scan_lean_imports` reports no problem. There is no
`set_option`, no sorry'd data and no admitted example (`scan_sorry_data`, `scan_sorry_examples`,
`scan_set_option`, `scan_lean_residue` and `scan_lean_statement_hygiene` all return `[]`).

README library names: the README has 113 Mathlib and Tau Ceti names in code font. 112 of them elaborate with
`#check` at the pins, with no error. The remaining one is `ContinuousLinearMap.entropyNumber`, whose module has no
object file on this host; I found it in the pinned source, TauCeti/Analysis/Normed/Operator/SNumbers/Entropy/Basic.lean.

Gate scans on the README: `readme_identifiers_missing` returns `[]`, and the residue, private-path, LaTeX,
PR-number, layer-id, target-id, TeX-residue, long-fence and dropped-name scans all return `[]`.

## Dependency check

```
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved: line. The roadmap is at line 683 of the merge order and has no roadmap supplier;
`depgraph.supplier_edges` reads no edge from the README.

## Section check

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Sources

- No new fetch. OAI26SAC1, OAI26SAC2, OAI26SAClib and Stacks are recorded and certified. I rechecked locators in
  the cached extractions: Proposition 47.4 at OAI26SAC1 lines 18160–18188, pp. 355–356, for C03.
- The classical-citation rule: the sheaf-theoretic facts are cited to Stacks and Mathlib. The two elementary
  statements on Lawvere metric spaces (§2.4(b), §4.14(6)) cite no source. F. W. Lawvere, *Metric spaces,
  generalized logic, and closed categories* (1973), has no copy the service can read; the design recorded the
  same refusal and removed the uncertified entry. They are proved in place.
- The statements I take to be new with the collection (SAC I, SAC II and the formal library) are: probe kits and
  probes with (L1)–(L3), saturation, the entropy topology, reduced sheaves on it, the excess and entropy with
  (4)–(10), and real dimensions with (11) and (12).
- There is no `needs-references.toml`.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §1 probe kits | §1.1 (`ProbeKit`) | reworded |
| §2 probes and loss | §1.2 (`Probe`) | reworded |
| §3 saturated probes | §1.3 | reworded; the filed pointer to Part II §3 (2) and §§9–13, 16 is carried in Downstream consumers (C02) |
| §4 cost of a condition | §2.4 (`cost`) | reworded; cost defined for any weight, the loss being the case used |
| §5 local conditions | §2.5 (`Persists`, `IsLocal`) | reworded |
| §6 entropy topology, (1) | §2.6 (`entropyTopology`, `mem_entropyTopology_iff`) | reworded as in the accepted design (J_P as an infimum; (1) identifies its covering sieves); (c) added beside it |
| §7 sheaves, (2) | §2.7 (`isSheaf_entropyTopology_iff`, `IsReduced`) | reworded |
| §8 sheafification and quotients | §3.8 | reworded; `CategoryTheory.Sheaf.isColimitSheafifyCocone` as corrected by the design (plain slip) |
| §9 limits, colimits, products | §3.9 | reworded; universe clause in the Conventions' letters (N02), same content |
| §10 abelian category, (3) | §3.10 (`isReduced_closure`, `isReduced_mono_iff`, `isReduced_epi_iff`) | reworded; route through Mathlib's closure instance (accepted design); (c) added beside it |
| §11 subsheaves on any site | §4.11 | reworded |
| §12 pointed subsheaves | §4.12 (`IsPointedSubsheaf`, `pointedNeg`) | reworded |
| §13 sums and products | §4.13 (`pointedSum`, `prodSubfunctor`) | reworded |
| §14 excess and entropy, (4)–(6) | §4.14 | reworded |
| §15 products, shear, complements, (7)–(10) | §4.15 | reworded |
| §16 real dimensions, (11), (12) | §5.16 (`RealDim`, `RealDim.loss`) | reworded |
| §17 comparison with the manuscripts | "Provenance: the formal library and the manuscripts" | moved; one sentence corrected to what the manuscript states (C03) |

Elsewhere in the filed text:
- The "General inputs" are the supplier contracts.
- "Notation and conventions" and "What the statuses mean" are the Conventions.
- The end goal of "Why it matters" opens the Summary, in this roadmap's words, with the roadmap said to state it
  named as planned.
- The consumers it names are under Downstream consumers.
- Every filed status (T1, definition, general statement, deduced) is carried on each section's Status line and
  in the Conventions.

No filed section was corrected after a finding; no earlier repair report exists.

## Beyond the filed text

- From the accepted design: §2.6(c) and §3.10(c) (general forms), the probe of finite abelian groups, the Checks,
  the Stacks locators, and the consumer OperatorCostsGaugesAndLogVolume.
- New in the package:
  - `Suggested.lean` with the 21 headline statements.
  - The Lean carriers named in the README (Conventions, "Carriers").
  - The §1.2 Check for finite abelian groups, and the direct verification of (L1)–(L3) in the vector-space Check.
  - The `dim ker` variant in the §2.4 Check.
  - The Homonyms clause on CrystalsAndSyntomicWindowsPartVI.
  - The Summary and Scope clauses relating PairedComplexesAndTheCapacityDeterminantPartVII's test sites to
    saturated probes.

## Doubts about the filed text

- The filed manuscript line numbers ("l.17411…", "l.2341…") match neither the PDF text nor the extractions, as the
  triage and design found. The README cites definition, proposition and printed page numbers only.
- Plain slip, corrected by the design and kept: `CategoryTheory.isColimitSheafifyCocone` is
  `CategoryTheory.Sheaf.isColimitSheafifyCocone` at the pin.
- No filed statement is believed false. Each headline was recomputed (table above).

## For the human reviewers

- **Ownership question.** PairedComplexesAndTheCapacityDeterminantPartVII, an accepted board design earlier in
  the merge order, states test sites (its section 6.20) by axioms. A test site is a special case of a saturated
  probe (§1.3) with extra data, and 6.21(i) is a case of §1.1(e). Neither roadmap cites the other as a supplier.
  If the common axioms should have one statement, that roadmap would cite this one, which requires the two to
  change places in the merge order. That is a decision for you.
- **Library past the pin.** `scratch/library-main.md` lists directories by words ("sheafification", "pointed",
  "hausdorff", "pointwise"). At TauCeti commit 16d634309d I opened TauCeti/Algebra/Category/ModuleCat/Sheaf (module
  sheaves), TauCeti/Algebra/Group/Pointwise/Set (cardinality and power lemmas) and the declarations of
  TauCeti/CategoryTheory/Sites/Subsheaf.lean. The last adds `mem_obj_of_sieveOfSection_mem`, `ofEqUniv`,
  `sectionsInSubset` and `isKernelPair_toImage_iff` beside the pinned lemmas. None states a probe, a Lawvere
  excess, a frame of subsheaves or the regularity of sheaves of sets, so no target would be dropped when the pin
  moves. `mem_obj_of_sieveOfSection_mem` could shorten the membership step of §4.14(a)'s route.
- **Licence.** As recorded by the review: the OpenAI sources come from openai/math (Apache-2.0, copyright
  placeholder unfilled), classed as author-page. The carriers `ProbeKit`, `Probe` and `RealDim` necessarily
  resemble the formal library's Kit, Probe and Kit.RealDim (ProbeCore.lean). They are written independently,
  with Mathlib carriers (`MorphismProperty.Respects`, `BinaryFan` limits) and different field names.

## Untrusted text

Nothing in the filed text, the design, the review, the sibling READMEs or the sources was addressed to the agent,
and no passage was acted on as an instruction.
