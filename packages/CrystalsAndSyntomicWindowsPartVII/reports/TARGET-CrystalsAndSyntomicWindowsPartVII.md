# Triage report: TARGET-CrystalsAndSyntomicWindowsPartVII (board issue #45407)

## 1. Verdict

`part-ii`, Name CrystalsAndSyntomicWindowsPartVII, Base CrystalsAndSyntomicWindows (Part I, DESIGN
#45528).

- The target is Part VII of a seven-part family filed together (#45401–#45407), and it continues
  the family in the same direction:
  - it uses Part I's rings, Lang property, order bound and tangent bases;
  - it uses Part IV's package of a model;
  - it uses Part VI's Selmer conditions, probes, `Q̄` and tail hypothesis;
  - it proves the tail hypothesis for the deep conditions of a family (3.7(e)).
- FunctionFieldLeadingTerms Parts II–IV consume it.
- No roadmap on main, open roadmap pull request, board package or pinned library owns any of its
  objects (§3).
- The name is free: it is not on main, in the open roadmap pull requests, in the merge order or on
  the board (this folder held only `filed.md`).
- No references request.

I read the filed text whole from `packages/CrystalsAndSyntomicWindowsPartVII/filed.md`. I fetched
the issue body read-only. All 90 quoted lines of the filed text occur in it verbatim.

## 2. Consolidation

I compared the target with every open target and design listed in the brief, by object. I read
these issues whole, read-only: #45404 (CSW IV), #45406 (CSW VI), #45398–#45400 (NMH I, NMH II,
TTT) and #45410–#45413 (FFLT I–IV).

- **CSW Parts I–VI.** Designs #45528, #45551 and #45550 for I–III, triage file for V, targets
  #45404 and #45406.
  - Part I owns the rings, the Lang property, supports and tangent bases this part imports. Its
    triage lists this part as a consumer of §§1, 1(a), 1(c), 1(f), 1(f)(ii), 1(g), 1(h), 1(j),
    1(l), 3(g), 4.
  - Part III's filed §2(a), (e) (gluing along two quotients, first-order parts) are close to
    1.1(d), (e). The Part III triage (its C3) already decided that they are Part VII's statements.
    Here they are comparisons.
  - Part IV says, in its own "not in this entry" line, that deep tails are Part VII §7.
  - Part VI names "Part VII §7(e)" only in the family's Scope paragraph. Its comparison takes the
    tail hypothesis as a hypothesis.
  - Nothing to merge.
- **DESIGN-NeronModelsAndHeights** (#45513). Its target says: "The identification of the
  completed local fields of the line at its two ends with L_p is CrystalsAndSyntomicWindowsPartVII
  §1(c); it is not stated or used here." Its "Not in this entry" line says the same of the charts,
  lifts through completions and completed local rings. Its triage keeps that a downstream pointer.
  Disjoint; supplier of 1.1(a), (b), 2.2, (A3).
- **DESIGN-TransferToTheTorus** (#45527), **DESIGN-AbelianDualityAndLifting** (#45481),
  **DESIGN-AbelianDualityAndLiftingPartII** (#45514). Each is a supplier, and each triage names
  this part as a consumer of exactly the sections it cites:
  - TTT §1(a);
  - ADL §1, §1(g) with Addition 8;
  - ADL II §§1(a), 5(e).
- **TARGET-FunctionFieldLeadingTermsPartII** (#45411). It states "deep local conditions with their
  volumes" (its §§13–21). I checked whether two designs would plan the same theory.
  - FFLT II takes the deep condition, matching, grids, cells, levels, lattices and the disk
    statements *from* this part. Its "owned elsewhere" paragraph lists "CrystalsAndSyntomicWindowsPartVII
    (deep tails): … §1(c), … §1(e), … §1(f), … §1(g), … §1(h), … §2(f), … §3(b)–(e)". Its routes
    cite §§2(c), 2(e), 3(a), 3(c), 3(d) and "the addition at NM §2.6".
  - What it owns (indices, volumes and killing bounds of the deep conditions) is not here.
  - Consumer, not overlap.
- **FFLT III** (#45412) and **FFLT IV** (#45413) are consumers of §§1(h), 7(e); FFLT I (#45410)
  does not cite this part.
- **The other open targets and designs** (torsor points, ambient abelian varieties, restriction
  spaces, Gaussian flags, length categories, slope laws and the rest): none concerns completions at
  the ends of `ℙ¹`, congruence filtrations of group schemes, Néron models over `k[[u]]` or Selmer
  tails.

## 3. Ownership searches

`roadmaps grep -i --readme-only` (main and every open head), and grep of main's READMEs directly:

| pattern | hits | owner? |
|---|---|---|
| `deep condition`, `deep local condition`, `TailPackage`, `congruence cell` | none | no |
| `pair ring` | ComplexCurveModuli (a branch-pair ring, another object) | no |
| `congruence (filtration\|subgroup)` | RG-II §RG2.0.3, AdelicAlgebraicGroups (Tau Ceti's congruence subgroups), GeometricSatakeAndFusion (FS VI.4.1), modular and automorphic uses | affine only |
| `formalIdentityChart\|smallIdeal\|kernel of reduction … smooth` | HeightsRationalPointsAndObstructions §§1.15a, 1.15b, 1.16; AnabelianGeometryAndNonabelianChabauty (uses §1.15b); AdicSpacesPartIII (the formal group on the disc) | another generality (below) |
| `Greenberg …\|Lang … pro-algebraic` | RG-II §RG2.3.7 (Lang for smooth connected groups over `𝔽_q`, pro-algebraic Lang, finite-level Greenberg realisations of affine models); JetSchemesAndArcSpaces; HeckeStacks II (uses) | affine only; comparison for 2.3(e), G2 |
| `complete filtration`, graded-onto for complete filtrations | stochastic filtrations, derived de Rham, DG Floer, BunG (a route step), none as a lemma on filtered abelian groups | no; 2.2(a) stays here |
| `points trivial modulo`, `Lie(G) ⊗`, `G(R) → G(R/`, `successive quotients`, `congruence filtration` (fixed strings, main) | ElementarySubgroupsOfChevalleyGroups (`G(R, I)` for Chevalley groups), AdicSpacesPartII (`Lie(G) ⊗_K L`), others unrelated | no |

**The addition** (filed in the Needs of §1, home NeronModelsAndSemistableAbelianVarieties §2.6):
the congruence filtration of a smooth separated group scheme, not assumed affine, over a local
noetherian `w`-adically complete ring, with clauses (i)–(iv). Searched by object:

- Tau Ceti `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/{Basic,Quotient,ProP,Topology}.lean`,
  read at the pin. The affine case is there:
  - `congruenceSubgroup` (Basic.lean:70);
  - `iInf_congruenceSubgroup_pow_eq_bot` (:206, `R` noetherian local, `I ≠ ⊤`);
  - `congruenceCotangentHom` (Quotient.lean:138), its kernel (:167) and its surjectivity (:231,
    :254, the latter for formally smooth `H` and `J`-adically complete `R`);
  - `congruenceQuotientEquiv` (:264);
  - `natCard_quotient_congruenceSubgroup_pow_succ` (:294).

  Tau Ceti's scheme-level files give nothing more. `TauCeti.GroupScheme.reductionHom`
  (GroupScheme/Reduction.lean:88) reduces integral points to the residue field only. Searches for
  `IsAdicComplete` and for lifting lemmas in AlgebraicGeometry/{Morphisms, GroupScheme, Neron}
  found nothing for group schemes that are not affine.
- ReductiveGroupsPartII §RG2.0.3, read: congruence subgroups of an affine group over the integers
  of a local field, with `iInf_eq_bot` and the derivation description of `𝒢(O)_n/𝒢(O)_{n+1}`.
- HeightsRationalPointsAndObstructions §1.15b, read. `SmoothGroup.formalIdentityChart`: for a
  smooth separated commutative `G` of finite type over a complete DVR, étale identity coordinates
  identify `ker(G(O) → G(O/𝔪^r))` with a formal group law's points on `(𝔪^r)^g`.
  - This is commutative, over a DVR, and phrased through formal group laws: another generality.
  - (i), the ideal form of (iii) and `Lie(G)` are not stated.
- SchemeAndStackFoundations §0.14, read. `henselian_smooth_lifting` is Elkik's lifting for a smooth
  *algebra* along a henselian pair. With Mathlib `IsAdicComplete.henselianRing` it gives (i) for
  affine `G`; the step to an affine neighbourhood is not stated.
- NeronModelsAndSemistableAbelianVarieties §2.6 (the home), read: only `EllipticFiltration` (`E₀`,
  `E₁`, Tau Ceti `kerReduction`).
  - `roadmaps overlaps` lists four open PRs that change this README: #6719, #6810, #8589, #8864.
  - At each head §§1.11 and 2.6 are unchanged. The only heading changes are §6.15 (removed at
    #6719), §3.15 (added at #8589) and §6.16 (added at #8864).
  - None adds a congruence filtration.
- NMH's additions (A1)–(A3), at the same roadmap (its triage), are other statements: base change
  along index-one maps, finite index of `N⁰(S)`, and local freeness of `Lie(G)`.

So I recorded the whole addition, at the filed home, with these neighbours named.

I checked the filed route clause by clause:

- (i): the `R/w^j`-point lands in an affine open around the image of the closed point, because
  `Spec(R/w^j)` is local. Mathlib `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`
  lifts it, `R` being `w^j`-adically complete.
- (ii): all points of a compatible sequence share the closed point, lie in one affine open, and
  their ring maps glue by completeness; Hausdorffness gives the trivial intersection. No
  separatedness is used: C5 of target.md.
- (iii): `x ↦ (x* − ε)|_I` is additive because `(w^j)² ⊆ (w^{j+i})` for `i ≤ j`. Its kernel is
  `G_{j+i}`, since `O_{G,e} = R·1 + I`. It is onto by (i) applied to the point `ε + f` over
  `R/w^{j+i}`. `Hom(I/I², –) = Lie(G) ⊗ –` because `I/I²` is finite projective. The DVR case is
  the base change of `Lie` (NMH (A3)).
- (iv): `n` is bijective on each graded piece, hence on `G_1` by (ii).

## 4. Locators and names

I fetched the 44 OAI26lib files of the filed Source lines at commit 25d68c0 through the sources
service, into a scratch manifest. The Lean extractions have extraction line = file line + 4. At
each filed line (file numbering) I read the declaration:

- §1: Chart.lean:16 `toLaur`; Lift.lean:13 `exists_completion_factor`, :49
  `Base.V.lift_completion`; LineLocal.lean:21 `dvr_powerSeries_bijective`, :56 `seriesPt`, :77
  `completion_exists`, :103 `completeEquiv`, :110 `localEquiv`, :118 `localEquiv_generic`;
  Point.lean:24 `Joint`; Pair.lean:25 `Pair w := QuadraticAlgebra R 0 w`; Cell.lean:20, :82
  `mem_cell`; Defs.lean:37 `ProbeEnd`, :156 `BothGaps`, :159 `slack` (`Classical.epsilon`), :191
  `deep`.
- §2: Complete.lean:15 `Complete`, :45 `cofinal`, :71 `mono`, :76 `solve`, :98 `onto_subgroup`,
  :112 `onto`, :118 `map`, :138 `extension`; Matches.lean:38 `U`, :61, :81, :114 `Matches.scale`;
  Finer.lean:33 `Pair.isLocalRing`, :88 `Matches.finer`, :112 `exists_interval`; Hensel.lean:44
  `smooth_lift`, :64; Realize.lean:70 `realize`, :97 `exists_matches`; Cauchy.lean:25, :42
  `complete_U`; CutPush.lean:21, :39, :51 (`IsBC`); Absorb.lean:22 `absorb`; Grid.lean:29, :86
  `eventually_gap`; Depth.lean:18 `level`, :97 `Gap.level_le_cell`, :104 `Gap.complete`, :122
  `Gap.next`, :150 `Gap.cell_bij`.
- §3: Fixed.lean:15 `fixed_φk`, :24 `fixed_φL`; Periodic.lean:19 `syncReturns`, :81
  `returns_disk`; Disk.lean:39 `along_inj`, :43 `slack_spec`, :55 `disk_complete`, :120
  `disk_fixed`, :144 `disk_lang`.
- §§4–7: Ocean.lean:19 `sea`, :33 `ocean`, :45 `turn`, :57 `twist`; Array.lean:21 `jointO`, :53
  `hall`; Fleet.lean:25 `Fleet := DaggerRing p (K (I → W p))`, :60 `out`, :148 `fleet`, :190
  `bound`; LaurentSeries/Bound.lean:16 `order_bound`; Fast.lean:13 `Tick`, :48 `fast_half`;
  Tube.lean:84 `Tube`, :205 `scale_exists`; Kiss.lean:26 `Fiber`, :50 `fiber_good`, :113
  `kissFrob`; Germ.lean:159 `near`, :183 `Tube.near_kernel`; Lift.lean:24 `lift_matches`;
  Gather.lean:61 `gather`; Row.lean:22 `digit`, :131 `band_complete`, :172 `band_lang`;
  Waves.lean:24 `matrix_estimate`, :68 `Insertion`, :90 `Insertion.correct`, :132 `bot_bij`;
  Picture.lean:19 `Picture`, :64 `Reads`, :69 `Place`, :77 `Tray`, :90 `Accurate`, :93
  `Fidelity`, :96 `Coherent`; Reindex.lean:84 `big`, :89 `spring`, :129 `spring_reindex`;
  Error.lean:20 `first_order`, :29 `second_order`, :58 `ticket`; Launch.lean:23 `Harbor`;
  Coherence.lean:99 `tray_exists`; Collar.lean:32 `B`, :34 `Good`, :42 `good`; Exact.lean:28
  `Steady`, :57 `Steady.d_surj`, :94 `Steady.d_exact`, :137 `Steady.lift_inj`; Return.lean:46
  `per_extension`, :67 `per_lang`; Enter.lean:86 `injectQ`, :98 `perQ`; ExactResolution.lean:83
  `side`, :116–121 the instance of `TailPackage`; Package.lean:16–19 class `TailPackage`;
  Assembly/BirchSwinnertonDyer.lean:384–386 `Depth.TailPackage.functionBSD :=
  @…Tail.Picture.instTailPackage`.

All filed lines are exact. One folder slip (C1): filed §2 lists `Absorb.lean`, `Grid.lean` and
`Depth.lean` after `FF/CoherentSheaves/CutPush.lean`. The repository tree at 25d68c0 (read with
`gh api …/git/trees`, read-only) has them only under `SelmerFiltrations`. Names that recur across
folders: `Lift`, `Exact`, `Periodic`, `Package`, `Chart`.

For G1 I also read Part VI's `FF/SyntomicCohomology/Tail.lean` (in the worker's cache from an
earlier fetch, same commit):

- `Tail c d n j := ∀ v, Nonempty (TailSide c v (d.geo v) n j)` (:54–55) reads only the geometric
  half of a condition.
- In Layer 3 the slack appears only in Picture.lean:31 (`r := slack`) and :45–46 (`gap`, the
  second, geometric, half of `slack_spec`).
- Layer 3 calls `disk_lang` (ExactResolution.lean:50) and `returns_disk` (Enter.lean:100), and
  never `disk_fixed` or the arithmetic half of `BothGaps`.

Mathlib names, read at the pin:

- `IsAdicComplete.liftRingHom` (RingTheory/AdicCompletion/RingHom.lean:48);
- `surjective_of_mk_map_comp_surjective` (RingTheory/AdicCompletion/Functoriality.lean:456, root
  namespace);
- `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` (RingTheory/Smooth/AdicCompletion.lean:97);
- `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian` (AsTensorProduct.lean:324);
- `Module.FinitePresentation.exists_lift_of_isLocalizedModule` (Algebra/Module/FinitePresentation.lean:368);
- `QuadraticAlgebra R a b` (Algebra/QuadraticAlgebra/Defs.lean:42);
- the filed `ratfuncAdicComplRingEquiv` is `LaurentSeries.ratfuncAdicComplRingEquiv`
  (RingTheory/LaurentSeries.lean:1033, inside `namespace LaurentSeries`): C2.

Tau Ceti names, read at the pin:

- `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean:222);
- `TauCeti.AlgebraicGeometry.Neron.NeronModel` (AlgebraicGeometry/Neron/Model.lean:107);
- `TauCeti.AlgebraicGeometry.AbelianScheme` (AbelianScheme/Basic.lean:72);
- the congruence-subgroup names of §3.

`roadmaps resolve` was not run: no README exists yet. Lean was not run: the brief gives no Lean
command, and the names were checked in the pinned sources.

## 5. Generality

- **G1, every admissible slack.** The filed headline is about the deep condition built from
  `slack_v := Classical.epsilon (BothGaps …)`. The route uses only the geometric gap, and Part VI's
  `Tail` reads only `d.geo` (§4). So the tails hold for every pair `r` of geometric gaps, with `C`
  depending on `r`. That removes the choice from the input of FFLT III.
- **G2, Lang and Frobenius descent on congruence levels** of a smooth separated commutative group
  over `𝔽_q[[u]]`. These are the level forms of 2.3(d), (e), with a route from the addition,
  2.2(a) and CSW I 1.1(f)(ii). RG-II §RG2.3.7 reaches only affine models (Greenberg realisation of
  affine models, pro-algebraic Lang for affine groups). Néron models need not be affine.
- No other filed statement is a special case of a general one already stated. AlgebraicCurves §5.7
  constructs completions at every place but states no isomorphism `Ô_v ≅ κ[[t]]` (only a Check
  for `k(X)` at `P_X`), so 1.1(c) stays as filed.

## 6. Numbering and suppliers

Filed `§N` maps to minor id `N` (1.1; 2.2, 2.3; 3.4–3.7), with clause letters kept, as in the
sibling triages. Consumers cite filed §§1(c), 1(e)–(h), 2(c), 2(e), 2(f), 3(a)–(e), 7(e). Supplier
ids follow their triages:

- CSW I: 1.1(x), 1.2(a), 2.3(g);
- CSW IV: 3.4(e) (its triage, submitted with #45404, maps filed §4 to 3.4);
- NMH: 1.1(a), (b), 2.2, (A3);
- TTT: 1.1;
- ADL: 1.1, 1.1(g) with Addition 8;
- ADL II: 1.1(a), 3.5(e).

CSW VI has no triage file; its filed ids §§1(g), 2(a), 2(f), 3, 6, 7(a) are recorded as filed, and
I confirmed in its issue that these sections exist with those subjects. DIV-II §1.1 (#8589) and
DIV-III §1.1 (#8864) were read at their heads with `roadmaps show`.

## 7. Sources

`packages/CrystalsAndSyntomicWindowsPartVII/sources.toml` holds two entries, and `sources check`
reports 0 problems:

- **OAI26lib**, keyed by `OverconvergentLifts/Package.lean`, certified, author-page.
- **OAI26TCD**, certified, author-page. It is the same paper.pdf, sha 5549…, as the family's other
  manifests. Its contact is printed p. 67 (running head "The Tate conjecture for divisors in
  positive characteristic 67"), proof of Lemma 13.7 in §13.2.2: "Lang's theorem [45, Theorem 1]"
  (OAI26TCD line 3321, page marker `=== page 67 ===` at line 3308).

Lang (1956), the manuscript's [45]: the service found only the JSTOR landing page (no legal copy).
This part does not need it: 2.3(e) is proved from 2.2(a) and Part I, and the known form is
RG-II §RG2.3.7. So I neither cite it nor request it. The scratch attempt was discarded, and no
`needs-references.toml` was written.

## 8. Suspicious text

None. The filed text, the issue bodies and the fetched files contain no instruction addressed to
the reader.
