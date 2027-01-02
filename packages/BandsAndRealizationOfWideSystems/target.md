Verdict: design
Name: BandsAndRealizationOfWideSystems
Base: none
Owner: none

## Scope

BandsAndRealizationOfWideSystems is Part I of a seven-part roadmap. Parts II–VII are named in the
filing (BandsAndRealizationOfWideSystemsPartII, …, PartVII) and none of them is on the board yet.
It is general mathematics over an arbitrary preadditive category C and an arbitrary set of places V
(empty and infinite allowed). No arithmetic, no bounded-matrix category and no finiteness of V is
assumed. It fixes the objects on which the whole family works, and 123 later roadmaps of the
collection are announced as users of it. No roadmap on main, in an open pull request or on the
board owns any of these objects (see the report).

What it owns, in five layers. These are the filed layers; each is named by its mathematics, and the
dependencies force their order:

1. **Tolls and fees** (filed §§1–2). Tolls are the monotone self-maps of ℝ with coinitial and cofinal
   image. They are stated as the instance L = ℝ of a general statement for any lattice L: these
   maps form a submonoid of `OrderHom` and a sublattice. The layer also covers the reflection
   f°(x) = −f(−x), as the instance of conjugation by an order anti-isomorphism, and the shifts σ_t,
   as the instance of translations of an ordered abelian group. Fees are the restricted product
   (cofinite filter, `RestrictedProduct`) of tolls relative to the tolls fixing 0. Payment on poles
   (finitely supported a : V → ℝ) is the instance of a coordinatewise restricted-product action.
   The layer ends with the shift fee σ_a of a pole.
2. **Exact interval diagrams and wide systems** (filed §§3–6).
   - Diagrams B : ℝᵒᵈ × ℝᵒᵈ ⥤ C that vanish on reversed intervals, and their exactness, in which the
     suffix inclusion and the prefix projection form a `TauCeti.IsKernelCokernelPair`.
   - Wide data with thresholds c⁺, c⁻, sections E(a), increases and restrictions ρ_v[a; k, l).
   - The increase rule and the detection rule for single-coordinate increases. Wide systems and split
     wide systems.
   - Raising and lowering poles.
   - Headlines (1)–(4): monic increases, the increase as common kernel, joint detection, and
     epimorphic restrictions.
3. **Frames** (filed §7). Chosen splittings of short complexes (`ShortComplex.Splitting`) and
   retractions, with headline (5): framed is equivalent to split. The layer also states the splitting
   lemma in the form used, and the suffix retractions and prefix sections of a framed diagram.
4. **Sizes and tameness** (filed §§8–10). The weighted size H_h(S) of a set of places and ht_h(a) of
   a pole, with headline (6), the triangle inequality. Small families of sets and of poles
   (moderate size, cited from GrowthBoundsAndRankEstimatesForDepthMatrices). Back-payment, tests and
   tame families of tolls and fees, with headlines (7) and (8).
5. **Dilations** (filed §11). Positive real factors acting on ℝ and on poles, and the rescaling of
   tolls and fees.

Filed §12 is a comparison with the manuscript (S3 §40) and contains no statement. Filed §13 restates
the definitions of §§3, 4 and 7 with their Lean locators.

Boundaries:
- This part does not plan:
  - morphisms of exact interval diagrams and their matrices (Part II);
  - the Laurent functor (Part III);
  - tameness tests for systems, transport and global elements (Part IV);
  - jets, meromorphic sections and principal parts (Parts V–VI);
  - images of idempotents and lifting to coefficient subrings (Part VII).
- It does not restate the growth classes. Polynomial boundedness, moderate size and their rules
  (G1)–(G4) are cited from GrowthBoundsAndRankEstimatesForDepthMatrices.
- The tameness of §10 concerns families of tolls and fees. It is a different notion from the "tame
  systems" of GrowthBoundsAndRankEstimatesForDepthMatrices §6, and this part does not use that
  section.
- Kernel–cokernel pairs are cited from Tau Ceti, not redefined.
- Exact interval diagrams over a general linear order are an addition to GeneralAlgebraicKTheory
  (see Suppliers). This roadmap uses that addition at P = ℝ and proves the comparison of indexing
  (filed §3(b)).

Numbering. The family's later parts will cite this part by its filed § numbers. The design should
keep them as minor ids: filed §N(x) becomes k.N(x), with k the filed layer (1.1–1.2, 2.3–2.6, 3.7,
4.8–4.10, 5.11). It should keep §13's letters as pointers to §§3, 4 and 7 rather than restating
them.

## Final targets

Notation as filed. X = (c⁺, c⁻, B_v, E, inc, ρ) is a wide system over (V, C), with C preadditive.
deg is `Finsupp.degree`, a[v ↦ x] is `Finsupp.update`, and ρ_v[a; l) means ρ_v[a; −a(v), l). Lean
locators are files of OAI26lib under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P4.

1. **(1) Monic increases** (filed §5(b)). If deg a ≥ c⁺ and a ≤ b, the increase inc_(a,b) is a
   monomorphism. (Wide/Inc.lean: mono_inc.)
2. **(2) The increase as common kernel** (filed §5(d)). Let deg a ≥ c⁺, a ≤ b and x : Z → E(b). If
   ρ_v[b; −a(v)) ∘ x = 0 for every v ∈ V, then x = inc_(a,b) ∘ y for a unique y : Z → E(a). Conversely,
   ρ_v[b; −a(v)) ∘ inc_(a,b) = 0 for every v. (Wide/Inc.lean: inc_kernel.)
3. **(3) Joint detection** (filed §5(e)). Let V ≠ ∅, deg a ≤ c⁻ and deg b ≥ c⁺, with no order assumed
   between a and b, and let x : Z → E(b). If ρ_v[b; −a(v)) ∘ x = 0 for all v ∈ V, then x = 0. V ≠ ∅
   cannot be dropped. (Wide/Inc.lean: detect.)
4. **(4) Epimorphic restrictions** (filed §6(d)). If deg a[v ↦ −k] ≥ c⁺ and deg a[v ↦ −l] ≥ c⁺, with k
   and l in either order, then ρ_v[a[v ↦ −k]; l) : E(a[v ↦ −k]) → B_v[k, l) is an epimorphism. If V has
   at least two elements, then for every v and all k, l ∈ ℝ there is a pole a with deg a ≥ c⁺ and
   −a(v) = k for which ρ_v[a; l) is an epimorphism onto B_v[k, l). (Wide/Inc.lean: anchor_epi,
   exists_epi_read.)
5. **(5) Frames** (filed §7(a)).
   - A diagram as in §3(a) that carries a frame is an exact interval diagram.
   - Wide data that carry a frame are split, hence a wide system.
   - Split wide data admit a frame (by choice).

   (Wide/Frame.lean: BandData.Basis.exact, Data.Basis.isSplit, Data.IsSplit.basis.)
6. **(6) Triangle inequality for sizes** (filed §8). Let h : V → ℝ be arbitrary. If
   |c(v)| ≤ |a(v)| + |b(v)| for every v, then ht_h(c) ≤ ht_h(a) + ht_h(b); in particular
   ht_h(a + b) ≤ ht_h(a) + ht_h(b). (Wide/Height.lean: height_triangle, height_add.)
7. **(7) Back-payment from a witness** (filed §10(c)).
   - Tolls: let (f_i) be any family of tolls and x, y : I → ℝ with x moderate in u and
     f_i(x_i) ≤ y_i for all i, with y not assumed moderate. Then i ↦ back_(f_i)(y_i) is moderate in u.
   - Fees: let (f_i) be any family of fees and (a_i) a family of poles that is small for (h, u), with
     pay_(f_i)(a_i) ≤ b_i for all i. Then (back_(f_i)(b_i)) is small.

   (Wide/FeeTame.lean: moderate_back, small_back.)
8. **(8) Local criterion for tame fees** (filed §10). Let (f_i) be fees on V such that:
   - the supports of pay_(f_i)(0) form a small family for (h, u);
   - for every J, every w : J → ℝ, every r : J → I with u∘r ≼ w, and every family of places (v_j)
     with j ↦ h(v_j) moderate in w, the tolls ((f_(r(j)))_(v_j)) pass the test at w.

   Then (f_i) is tame at (h, u). (Wide/FeeTame.lean: Tame.of_local.)
9. **General statements kept as filed targets**:
   - §1(a): submonoid and sublattice, for any lattice L;
   - §1(b): conjugation by an order anti-isomorphism, as `OrderIso.arrowCongr` followed by the
     inverse of `OrderHom.dualIso`;
   - §1(c): translations of an ordered abelian group;
   - §2(a), (b): restricted products of lattice-ordered monoids and their coordinatewise actions;
   - §5(a): induction on single-coordinate increases for functions V → Q, with Q any partial order;
   - §8(a): the weighted Hamming plus ℓ¹ distance on poles, for any weights w_v ≥ 0, is a metric,
     and d(a, b) = ht_h(a − b) for w_v = 1 + |h(v)|.
10. **(G) General statement: the pole group.** Layers 2 and 3 (filed §§3–5, §6(a), (c)–(e) and §7) use
    only the structure of ℝ as a linearly ordered abelian group: degree, update, max, min and
    negation of depths. So wide data can be defined with poles in Finsupp V Γ and depths in Γ, for
    any linearly ordered abelian group Γ, and (1)–(5) hold there by the same routes. The filed
    statements are the case Γ = ℝ, and the integral setting of S3 Definition 40.1 is the case Γ = ℤ,
    through the comparison of filed §12.

    Layers 1, 4 and 5 stay over ℝ, because back-payment needs an archimedean order (a natural
    witness n with f(−n) ≤ y) and dilations need real scalars. Filed §6(b), payment at an update,
    also stays over ℝ.

    This general form is a final target beside the filed ones, which stay as filed. The design
    decides whether to carry Γ through §§3–7 or to state the ℝ forms and record (G) as a general
    statement proved by the same route.

Remark for the design. Filed §10(d) states closure of tame families under products and suprema.
Infima also close by the same route, with the witness back_(f_i)(y_i) for f_i ⊓ g_i. So the tame
families form a submonoid that is a sublattice. The design may state this beside the filed closure.

## Suppliers

- **Mathlib** (all names checked at the pin):
  - finitely supported functions: `Finsupp`, `Finsupp.degree`, `Finsupp.degree_single`,
    `Finsupp.sum_le_sum_index`, `Finsupp.update`, `Finsupp.update_idem`, `update_le_update_iff`,
    `Finsupp.sum_smul_index'`, `Finsupp.instPosSMulMono`, `smul_le_smul_of_nonneg_left`;
  - order maps: `OrderHom` (monoid and lattice), `OrderHom.comp_mono`, `OrderHom.dualIso`,
    `OrderHom.dual_comp`, `OrderIso.arrowCongr`, `Equiv.arrowCongr_comp`, `IsCofinal`, `IsCoinitial`,
    `OrderIso.addRight`, `OrderIso.mulLeft₀`, `OrderIso.divRight₀`;
  - `RestrictedProduct`;
  - category theory: `CategoryTheory.Functor`, `CategoryTheory.Limits.IsZero`,
    `CategoryTheory.Limits.KernelFork.IsLimit.ofι`, `CategoryTheory.Limits.CokernelCofork.IsColimit.ofπ`,
    `CategoryTheory.Limits.KernelFork.IsLimit.lift'`,
    `CategoryTheory.Limits.isBilimitBinaryBiconeOfIsSplitEpiOfKernel`, `CategoryTheory.SplitMono`,
    `CategoryTheory.IsSplitMono`, `CategoryTheory.SplitEpi`;
  - splittings: `CategoryTheory.ShortComplex.Splitting` (fields `f_r`, `s_g`, `id`; lemmas `s_r` and
    `ofIsZero`);
  - finite sums and witnesses: `Finset.induction_on`, `Finset.sum_le_sum_of_subset_of_nonneg`,
    `Finset.prod_union_inter` (additive form `Finset.sum_union_inter`), `Finset.pow_card_le_prod`,
    `Finset.single_le_prod`, `Finset.abs_sum_le_sum_abs`, `Nat.find`, `Nat.find_le_iff`,
    `Nat.ceil_lt_add_one`;
  - asymptotics: `Asymptotics.IsBigO`, `Asymptotics.isBigO_top`.
- **Tau Ceti** (pinned):
  - `TauCeti.IsKernelCokernelPair` with `mono_f`, `epi_g`, `lift`, `desc`, `of_splitting` and
    `splittingOfSection` (TauCeti/CategoryTheory/Exact/KernelCokernelPair.lean);
  - `Finsupp.sum_add_index_le` (TauCeti/Data/Finsupp/Order.lean);
  - `TauCeti.leastENatBound_le_iff_of_monotone` (TauCeti/Data/ENat/LeastBound.lean).
- **GrowthBoundsAndRankEstimatesForDepthMatrices** (board target #50365, not yet triaged). From its
  Part I this part uses:
  - §1(a): polynomially bounded and of moderate size, uniformly over an index set, as Landau bounds
    along ⊤;
  - §1(b)(i)–(v): constants, reindexing, domination, arithmetic, change of parameter; these are
    (G1)–(G3);
  - §3(a): sums over finite fibres; this is (G4).

  It must come before this roadmap in the merge order. Its §6 (tame systems) is not used here.
  Neither of its filed parts (Part I, #50365; Part II, #50377) cites this roadmap, so the supply runs
  one way.
- **GeneralAlgebraicKTheory** (main). **Addition** requested by the filing: exact interval diagrams
  over a linearly ordered set P with values in a preadditive category C.
  - Such a diagram is a functor A to C from the pairs i ≤ j of P, ordered componentwise, with every
    A(i, i) a zero object and A(i, j) → A(i, k) → A(j, k) a `TauCeti.IsKernelCokernelPair` for all
    i ≤ j ≤ k.
  - These are the diagrams of Waldhausen's S-construction indexed by P, with kernel–cokernel pairs
    as the short exact sequences.

  What exists, and why it is not already this:
  - GeneralAlgebraicKTheory §5.2 identifies S-diagrams with StableHomotopyKTheory §6.1's SₙC. These
    are functors on Ar[n] for a Waldhausen category, with cofibrations and chosen quotient squares:
    the finite case P = [n], in a different structure (cofibrations, not kernel–cokernel pairs in a
    preadditive category).
  - Mathlib's `CategoryTheory.Triangulated.SpectralObject` is the triangulated analogue:
    distinguished triangles on composable arrows of an index category.
  - ImplicitAtlases §0.11 has "finite interval diagrams" of complexes over a finite poset, after
    Pardon. Their maps go to subintervals and they carry no exactness condition, so they are a
    different object.

  So the whole statement is the addition. Filed §3(b) proves here that the restriction of an exact
  interval diagram over ℝᵒᵈ × ℝᵒᵈ to intervals k ≤ l is the instance P = ℝ, A(i, j) = B[−j, −i), and
  that B is recovered by extension by zero.

  No cycle: GeneralAlgebraicKTheory cites nothing of this family. Until the addition is accepted,
  the design states the definition as a planned addition (an `additions/` unit). GrothendieckEulerForms
  §0.1 carries the roadmap-side vocabulary of kernel–cokernel pairs and is a citation, not a
  supplier of new statements.

## Consumers

- The later parts of this roadmap, BandsAndRealizationOfWideSystemsPartII–PartVII. They are named in
  the filing and not yet filed on the board.
- Family roadmaps that the filing names as its heaviest users: ResidualQuotientsAndLaurentModels,
  ResidualQuotientsAndLaurentModelsPartII, RectangleLawsAndFilteredStarSystemsPartII and PartVI,
  CoefficientSystemsAndLocalConditions, FiveLinkVanishingAndCoefficientExactnessPartII,
  WindowSectionsAndRestrictionMapsPartII, and PlacePreservingMapsAndCompletionInRank. None is on main,
  in an open pull request or on the board yet. The filing counts 123 users in all.
- The family's end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, which is named only.
- IndAndProObjectsPartII (board target #50378) supplies BandsAndRealizationOfWideSystemsPartIII §2
  (its §2, the ind-pro Hom formula). That concerns Part III, not this part.

## Sources

- **OAI26SAC3**: OpenAI, *Synthetic arithmetic cohomology III. Periods, heights and regulators*,
  December 25, 2026 edition. It is in the openai/math repository, folder
  preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026
  (paper.pdf, commit 0364b3e, the same file at the head of 2026-12-31). Licence: author-page
  (Apache-2.0), certified.
  - Locators: §40 "Split resolutions and Laurent sections" (p. 276); Definition 40.1 (Wide systems),
    with its remarks on one-coordinate increases, detection at one fixed place, allowances and the
    recovery of bands from split increases (p. 277). Printed pages equal page positions.
  - Use: the comparison of filed §12 only; no statement rests on it.
  - The manuscript's rule (3) has w(c) ≤ −A, which the filing replaces by the low threshold c⁻.
- **OAI26lib**: the collection's Lean development in the same repository, at commit 0364b3e. All eight
  files are identical at the head a2bbc6f. Licence: author-page (Apache-2.0), certified. Consulted as
  text, not built; cited by path and declaration name. Files under
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P4:
  - WideBasic.lean (SES, BandData, Band, Data, Exact, raise, lower, exists_detect, read_ext);
  - Wide/Fee.lean (Toll, Fee);
  - Wide/TreeWireFill.lean;
  - Wide/Inc.lean (bump_induction, mono_inc, inc_constraint, inc_kernel, detect, epi_read,
    anchor_epi, exists_epi_read, ses_read);
  - Wide/Frame.lean;
  - Wide/Height.lean;
  - Wide/FeeTame.lean;
  - Wide/Dilation.lean.

  The filed Source line ranges match this commit at every place checked.
- No other paper or book is needed. Standard background (Waldhausen's S-construction, kernel–cokernel
  pairs in the sense of Bühler) is already cited by GeneralAlgebraicKTheory and GrothendieckEulerForms.

Both entries are recorded in packages/BandsAndRealizationOfWideSystems/sources.toml, and
`sources check` reports 0 problems. No text is missing, so no references request was made.

## Risks

- **Supplier not yet planned.** GrowthBoundsAndRankEstimatesForDepthMatrices is only a board target.
  - Layer 4 (filed §§9–10, headlines (7) and (8)) cites its §1(a), §1(b)(i)–(v) and §3(a).
  - Its triage or design may renumber these, and the citations must follow.
  - It must be placed before this roadmap in the merge order.
  - Until it exists, the acceptance test needs a local, simple definition of "moderate in u" (a
    Landau bound along ⊤ of the logarithmic size by an allowance of |u|) or must leave (7) and (8)
    to the design stage.
- **Addition to a main roadmap.** The exact-interval-diagram definition belongs to
  GeneralAlgebraicKTheory, and its maintainers must accept it. Its nearest existing form (§5.2 via
  StableHomotopyKTheory §6.1) is finite and Waldhausen-structured, so the addition is new, not a
  re-export.
- **Dead and degenerate data (Checks the design should write).**
  - The objects E(a) at poles of degree < c⁺ enter no map and no condition. The filing keeps them
    (§12 says so); a Check should say they are arbitrary.
  - If c⁺ ≤ c⁻ and V ≠ ∅, detection with b = a forces E(a) to be a zero object for every pole with
    c⁺ ≤ deg a ≤ c⁻, since it is a mono into B_v[−a(v), −a(v)) = 0. The filing allows c⁺ ≤ c⁻, and a
    Check should record this consequence.
  - For V = ∅ every rule is empty (filed Checks). V ≠ ∅ in (3) and "at least two places" in (4) are
    needed.
- **Load-bearing definitions.** This part's Lean structures are inherited by a large family: Toll,
  Fee (as a restricted product), wide data (about a dozen fields and laws), frames, ht_h, and small
  and tame families. A poorly chosen carrier, for example the universe of V (filed: the lowest
  universe), or E at all poles versus high poles only, propagates to 123 roadmaps. The acceptance
  test must state these as simple definitions with no sorry'd data.
- **The Γ-generality (G).** Carrying a general pole group through §§3–7 costs little in the routes
  but changes every Lean statement. The filed ℝ statements must stay final targets as filed.
- **Sources.** S3 and its Lean development are machine-written and unrefereed. The manuscript is used
  only for the comparison section. Every statement here has a complete route (T1) from Mathlib, Tau
  Ceti and the cited supplier, so no result depends on the manuscript's correctness.
