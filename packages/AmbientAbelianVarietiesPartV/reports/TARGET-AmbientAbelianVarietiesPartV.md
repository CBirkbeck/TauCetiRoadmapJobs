# Triage report: TARGET-AmbientAbelianVarietiesPartV (board issue #45362)

**Verdict: `part-ii`**, roadmap AmbientAbelianVarietiesPartV, base AmbientAbelianVarieties. The brief
is `packages/AmbientAbelianVarietiesPartV/target.md`. This report records what I read and searched,
what I found, and why.

## What I read

- The whole filed text (`packages/AmbientAbelianVarietiesPartV/filed.md`): §§1–16, the
  statuses, "Owned elsewhere", the addition (A1), sources and licence.
- The triages of the family's earlier parts:
  - `packages/AmbientAbelianVarieties/target.md` (Part I, design);
  - `packages/AmbientAbelianVarietiesPartII/target.md`, `…PartIII/target.md`, `…PartIV/target.md`
    (part-ii);
  - their filed texts, where I checked the clauses this part cites (Part I §§2, 3, 9; Part III
    §§1, 7, 9, 10).
- The triages of the suppliers and neighbours:
  - LocalDifferentsThroughEmbeddings and its Part II (ids, the laws of local differents);
  - EllipticCurveTorsorPoints Part I (twists of a theta model, G1 = 3.7(e), (A3), 4.17);
  - SmallSectionsOnAmbientAbelianVarietiesPartIII (C4, the action calculus and its 3.8a);
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses, the board package that became
    TateShafarevichFiniteness on main. Its correction list maps that filing's §§1–8 to the merged
    targets.
- On main (content checkout at 2860313; headings rechecked at main 0146652 through
  `roadmaps show`):
  - TateShafarevichFiniteness: README, Scope and ownership, 1.4, 2.1, 2.2, Suggested.lean names;
  - HeightsRationalPointsAndObstructions §§0.6–0.8, 0.11, 0.14a, 1.0a, 1.5–1.7, 1.9, 6.5 and
    Suggested.lean (`AbelianVariety.fg_points`);
  - AbelianSchemesAndArithmeticModuli A3.5, A6.4, A6.5;
  - SelmerIwasawaCohomology §2.12a; SubspaceTheorem §§0.4, 5.4; GlobalFields 0.2–0.4;
  - CohomologyOfGroups (7.1 and its "From Tau Ceti" list); ArakelovGeometryAndAbelianHeights §1.13;
  - PressureLawsAndTaggedPackets (open pull request) Conventions for R_K.
- The board issue body of the open target SmallSectionsOnAmbientAbelianVarietiesPartIV (#45363),
  read with `gh issue view` (read-only), for the consumer census.
- The board-packages index of this job. It lists no package under review: header only.
- The merge order. PressureLawsAndTaggedPackets is at line 62 and
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses at line 173. No AmbientAbelianVarieties,
  LocalDifferentsThroughEmbeddings or EllipticCurveTorsorPoints entry appears yet.

## Consolidation and duplication

**Compared by object with every open target and design on the board.**
- *AmbientAbelianVarieties I–IV.* Earlier parts of the same family. Their subjects are disjoint
  from this part's: projective sets and the model; lines and classes; chordal distances and
  heights; arcs, discs and the torus. AmbientAbelianVarietiesPartIII's filing names Twist/Action.lean,
  Poincare/Reduction.lean and Descent/Proof.lean as "located only, not restated in this roadmap";
  they are restated here. No merge.
- *EllipticCurveTorsorPoints I* (design #43338). It owns twists of the torus T² of a metrized
  theta model by cocycles on Aut(ℂ) with local centres (3.6), the action calculus for any action
  of fixer F with F a number field (3.7(e)), classes and periods (4.14), and Hermite at bounded
  degree and root discriminant (4.17(a)).
  - Its twists are one object, the torus T²; this part's are any additive action. So its 3.6
    and 4.14 are the case X = T² of 1.2 and 2.5(c) here.
  - It precedes this part: AmbientAbelianVarietiesPartIII already consumes it.
  - So this part cites 3.7(e) and 4.17(a) and compares with 3.6, 3.10, 3.12 and 4.14 (C4). Not a
    merge: the two roadmaps plan different theories (elliptic Ш over ℚ against the general twist
    library and the abelian reduction).
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (design #43397).
  - Its triage cites EllipticCurveTorsorPoints 3.7(e) for its Conventions (i), (iv).
  - It creates a section 3.8a for (ii)–(iii): act(g⁻¹, ·), transport to g(L), minimality of
    A.field. These are filed §1(b)–(c) here.
  - That is three one-line facts, not a shared theory. So the fix is a convention (C4: this part
    owns them; a note for that design to cite 1.1(b)–(c)), not a merge.
- *SmallSectionsOnAmbientAbelianVarietiesPartIV* (target #45363). It cites this part: a consumer
  (below).
- *LocalDifferentsThroughEmbeddings I–II, PressureLawsAndTaggedPackets.* Suppliers.
- No other open target or design mentions twists of additive actions, NoBad, NoSimpleBad, ShaFinite
  or MW. I grepped every board `filed.md` and `target.md` for `SAV/Twist`, `Twist/Action`,
  `NoSimpleBad`, `NoBad`, `ShaFinite` and "AmbientAbelianVarietiesPartV". The hits are this
  package, AmbientAbelianVarietiesPartIII's filing (located only), SmallSectionsOnAmbientAbelianVarietiesPartIII's
  filing, the EllipticCurveTorsorPoints triage (boundary note) and the TateShafarevichFiniteness
  predecessor's triage (record D1, "not planned").

**Planned already?** Not as a whole. Searched by object:
- *Twists with local centres, level-finiteness, cheap splitting, the ambient classes.* Nowhere on
  main, at the open heads or in the libraries. TateShafarevichFiniteness on main says so
  explicitly under "Not planned here": the collection's ambient formulation with twists by
  Aut(ℂ/F) and `SAV.NoSimpleBad`, `SAV.NoBad`.
- *The Mordell–Weil theorem.* HeightsRationalPointsAndObstructions §1.7 (`AbelianVariety.fg_points`
  in its Suggested.lean). The filed 5.15(d) is the collection's class MW, conditional on four
  classes; its unconditional content is that section. The brief keeps 5.15 as the collection's
  route and makes 5.15(e) a citation of the owner (G3). It plans Mordell–Weil nowhere a second time.
- *The reduction to simple factors.* TateShafarevichFiniteness 2.2 in the native model, by
  Poincaré reducibility. The filed 3.11 is the ambient model's counterpart, which that roadmap
  declines.
- *The complement theorem.* AbelianSchemesAndArithmeticModuli A6.5, used by G2.
- *Finiteness of Ш[n].* SelmerIwasawaCohomology §2.12a; also HeightsRationalPointsAndObstructions
  §1.5.

**Why `part-ii`.** The filing makes AmbientAbelianVarieties a five-part family and puts these
sections in Part V. Every section uses the objects of Parts I–IV, and no earlier part uses this one.

## Findings that bind the design

1. **The filed TateShafarevichFiniteness citations name sections that do not exist (C2, R1).**
   - The README on main (one version, commit 194b7d9de) has 1.1–1.4, 2.1–2.4 and 3.1–3.5.
     `roadmaps overlaps TateShafarevichFiniteness` reports no open pull request changing it.
   - The filed "§1(e), §4(a), §4(b), §4(c), §5(b), §5(c)" are the numbers of that roadmap's own
     filing. The predecessor's triage maps them: §4(a) and §5(b)–(d) to record D1 ("not planned"),
     §4(b) and §1(d)–(e) to target B (PeriodBound), §5(c) to target A (the equivalence), §4(c) to
     D2. The README then states:
     - "Not planned here: the collection's formulation of the period bound on ambient complex
       abelian varieties … (SAV.NoSimpleBad and SAV.NoBad …). … restricted to the orders of classes,
       its content is the period bound of 2.1";
     - the statements on zeros of zeta functions;
     - 2.1(i)–(v) and 2.2.
   - So the filed "Owned elsewhere: TateShafarevichFiniteness §4(a): … twist, cocycle, period,
     unbounded, simple, standard and the re-embedding class" assigns these notions to an owner
     that declines them. The brief makes them this part's (1.2, 3.10(e), 3.11(a)), except standard
     and the re-embedding class (Part II 5.4(b), 5.5(c)). It gives the table of C2.
2. **The general statement the library needs is the bridge to TateShafarevichFiniteness 2.1 (G1).**
   - The predecessor's triage (correction 3) records why: inflation carries each class of Ш to a
     twist with the same period, and the torus, metric and splitting machinery only reproves the
     finiteness of Ш[m].
   - I checked the route on this part's own statements:
     - 4.13(d) gives a twist T with cl(T) = Inf_i[z];
     - pushing it forward along the model isomorphism (1.2(c)) keeps the period;
     - 1.3(b) gives one m dividing every period;
     - 4.12(c) makes Inf_i an injective homomorphism, so m kills Ш_loc(A/K).
   - Finiteness then follows from Part I's G3, SelmerIwasawaCohomology §2.12a (finite Ш[n]) and
     TateShafarevichFiniteness 1.4.
   - The finite-exponent clause needs only the projective-model class, and Part I closes that
     class.
3. **The complement theorem can be T1 (G2).**
   - Filed §9(f) is T2: the Lean's six steps, with a Pic argument located in three files and not
     written out.
   - AmbientAbelianVarietiesPartIV's triage adds 2.7(d), the bridge from X to an abelian variety
     A_X over ℂ with X ≅ A_X(ℂ) as groups and topological spaces.
   - Through it, AbelianSchemesAndArithmeticModuli A6.5 gives the complement directly. The same
     bridge gives "X simple iff A_X simple (A6.4)", which ties NoSimpleBad to the geometric
     simplicity of TateShafarevichFiniteness 2.1(iii).
4. **The closed forms (G3).** The torus class is a theorem by AmbientAbelianVarietiesPartIV 2.7(e)
   (T1 given its (A4)). The cube law and the re-embedding class are closed in Part II. So 3.11(d)
   holds given NoSimpleBad alone, and MW holds with no class argument
   (HeightsRationalPointsAndObstructions §1.7).
5. **A forward reference inside the part (C1).** Filed §9's Needs line names §10, whose (a)–(c)
   its routes of (c) and (f) use. Filed §10 needs nothing. No consumer cites §9 or §10, so the
   brief swaps their ids (3.9 = filed §10, 3.10 = filed §9). Every other Needs line points
   backwards; I checked §§1–15 one by one.
6. **AmbientAbelianVarietiesPartIII 2.10a already identifies the heights (C4).**
   - 2.10a(i): naive(x) = asum log size_w(x) is the logarithm of Tau Ceti's
     `absoluteProjectiveTupleHeight`.
   - 2.10a(ii): for X Standard, the collection's height is HeightsRationalPointsAndObstructions
     §0.19's Néron–Tate height.
   - So the filed sentences "argued here from LocalDifferentsThroughEmbeddings §§5, 6, 11, 12; the
     Lean has no such comparison" and "The Lean does not identify height with the Néron–Tate
     height" become citations.
7. **Homonyms the filing creates (C8).** These would make statements ambiguous if kept:
   - "regular" (an action, against Part I's regular maps);
   - e (a pad, and the model map in §14(b));
   - g (an automorphism, and g = g_X in §4(d));
   - K (a field, and the complement in §§9(f), 10(c)–(d), 11(b)).
8. **The instance of NoSimpleBad (C6).** Its class list comes from the library (below). The filed
   claims "seven further classes of the arena step" and "through the statements on zeros of zeta
   functions" are not checked here. The design checks or drops them.

## Searches for the addition (A1)

The addition: for x ≠ y in ℙ^N(K) and a finite set S of places, Π over S of
chord_v(x, y)^(n_v) ≥ exp(−n(h(x) + h(y) + log 2)).

- `roadmaps grep -i --readme-only 'chordal|chord_v'` (main and the 504 open heads). The hits are
  in ArithmeticDynamics (Lipschitz bounds and Fatou sets for the chordal metric on ℙ¹), metric
  geometry, chordal graphs and matrix completion. None states separation of distinct rational
  points.
- `roadmaps grep -i --readme-only 'separation of (distinct )?(rational )?points|distinct rational
  points|Liouville.{0,40}(projective|ℙ)'`. The hits are separation of points by line bundles or
  multiplier ideals (AlgebraicModuli…PartII, ComplexComparisonPartII C7.18,
  AbelianSchemesAndArithmeticModuli's theta sketch) and a table row in AdelicAlgebraicGroups. None
  is the statement.
- In the libraries:
  - Tau Ceti `NumberField.inv_le_prod_min_one_sub` (Liouville for two numbers, file
    NumberTheory/NumberField/PlacesOver/Height.lean) is (A1) on ℙ¹ at [1 : α], [1 : β].
  - `NumberField.InfinitePlace.iSup_mul_iSup_pow_mult_le` and
    `NumberField.FinitePlace.iSup_mul_iSup_le` (NumberTheory/Height/LinearForm.lean) give the
    one-place ℙ¹ case.
  - NumberTheory/Height/WedgeForms.lean bounds local Plücker sup norms from nonvanishing wedge
    forms, which is not the separation statement.
  - So the product over S in every ℙ^N is the addition, as filed.
- Placement: AmbientAbelianVarietiesPartIII's triage puts chord_v into
  HeightsRationalPointsAndObstructions §0.14a through its addition A2. §0.11 comes before §0.14a,
  so (A1) cannot sit in §0.11 and use chord_v. The brief puts it after §0.14a (C5).

## Library checks (pinned Mathlib and Tau Ceti)

**Found as filed.**
- Mathlib:
  - `NumberField.finite_of_discr_bdd` (NumberTheory/NumberField/Discriminant/Basic.lean; finitely
    many finite-dimensional intermediate fields of A/ℚ with |disc| ≤ N);
  - `CommGroup.fg_of_descent'` with its `to_additive` form `AddCommGroup.fg_of_descent'`
    (GroupTheory/Descent.lean). Its hypotheses: finite index of 2·G, h ≥ 0, a parallelogram defect
    bounded by C, `[Northcott h]`. The filed route's "m = 2, C = 0" fits;
  - `groupCohomology.H1InfRes` with `Mono (H1InfRes A S).f` (RepresentationTheory/Homological/
    GroupCohomology/Functoriality.lean);
  - `PadicComplex` (NumberTheory/Padics/Complex.lean).
- Tau Ceti: `TauCeti.groupCohomology.map_subtype_id_comp_corestriction` and
  `index_nsmul_eq_zero_of_map_eq_zero` (RepresentationTheory/Homological/GroupCohomology/
  Corestriction.lean).

**Searched and absent.**
- Projective Northcott: Mathlib's Height/Northcott.lean lists it as a TODO, with Northcott only for
  `mulHeight₁`. Tau Ceti has no Northcott statement for `absoluteProjectiveTupleHeight`. So the
  Northcott clause of 5.15(a) keeps its filed route, with ArakelovGeometryAndAbelianHeights §1.13 as
  the classical comparison.
- The counting lemma of filed §10(a) (#B[n] = #A[n] for an onto map with finite kernel and nA = A):
  absent. The `card_torsionBy` lemmas in Tau Ceti concern finite abelian p-groups, ZMod and
  AddCircle. It stays this part's.

## Checks against the formal library (OAI26lib, commit 25d68c0)

Read through the sources service. Line numbers are the worker's extraction lines. Each extraction
has a four-line header, so file line = extraction line − 4; the filed ranges are file lines.

- **Twist/Action.lean** (key OAI26lib).
  - `structure Action` (line 35, file 31), `Defined` (45), `Smooth` (49), `orbit` (53), `field`
    (57, the infimum over F ≤ L, K ≤ L, Defined L), `rest` (61).
  - `GAction` (69), `boundary` (91), `Class` (100: all maps modulo the range of boundary).
  - `Twist` (107, file 103, with `act_add_auto`, `smooth_zero`, `ctr`, `cov`, `defined_ctr`),
    `coc` (120), `Killed` (122, file 118), `toClass` (125), `period` (128, `addOrderOf`), `Hard`
    (131, file 127), `GAction.Unbounded` (137).
  - The file's docstring says only local solubility at finite places is required (line 15).
  - All agree with filed §§1(a), 2(a) and with the consumer's "Action.lean:118, 127".
- **NoBad.lean** line 14 `class NoBad` (file 10–11). **NoSimpleBad.lean** line 21 (file 17–19),
  with `[X.Simple] [X.Standard]`.
- **Descent/Interfaces.lean**: `ShaFinite` (line 18, file 14–16; k, K : Type), `MW` (26, file
  22–24).
- **Descent/Proof.lean** line 21: the instance `[HasProjectiveModel] [NoBad] [TorusKit] [MetricKit]
  [ReembedKit] : ShaFinite`, the five class arguments of 4.14(c). **Descent/MW.lean** line 22: the
  four-class instance of MW.
- **Poincare/Reduction.lean** line 75 (file 71): `instance [ReembedKit] [NoSimpleBad] : NoBad`. The
  private `Bad`, `unbounded_factor`, `bad_factor`, `simple_min` are at lines 23, 26, 42, 58.
- **Bridge.lean** lines 49–58 (file 45–54): `noSimpleBad` with class arguments `[MetricKit]
  [TorusKit] [ArchTorusKit] [Approximation] [MX.Theory] [ArenaTheory]`.
- **Finiteness.lean** lines 38–53 (file 34–49): `afterBaseChange`, `main`, `mordellWeil`. The local
  instances there close ReembedKit (from `AV.standard`), ShiftLaw, ArenaTheory, MX.Theory,
  Approximation and NoSimpleBad.
- **Descent/Inflate.lean**: `inflate` (55), `inflate_injective` (69, file 65), `twisted` (94).
  **Twist/Bounds.lean**: `cheapSplit` (50), `Twist.split` (56, file 52). **Metric/Northcott.lean**:
  `naiveHeight` (36), `size_le_exp` (38), `chord_separation` (45), `northcott_naive` (86),
  `northcott` (120).
- **Twist/WeakMW.lean**: `LevelFinite.finiteIndex`, `LevelFinite.module_finite`,
  `module_finite_of_injective`. **Twist/MW.lean**: `AV.module_finite_standard`,
  `GAction.module_finite`. **Descent/Model.lean**: `exists_embedding`, `model`, `mw_transfer`.

## Checks against the manuscript (OAI26TSF, same commit, file paper.pdf)

Printed pages equal page positions. Running heads checked at lines 52 (p. 2), 101 (p. 3),
795 (p. 17), 29939 (p. 599) and 29992 (p. 600).
- §1.2 and the reduction to principally polarised varieties: OAI26TSF line 90, p. 2.
- Definition 1.2 (Selmer groups): line 93, p. 2. The sequence (1.1): line 99, p. 2.
- Lemma 1.3: line 102, p. 3.
- Definition 2.2 (prescribed reductions): line 830, p. 17.
- Proof of Theorem 1.1: lines 29984–30000, pp. 599–600.
- The Mordell–Weil theorem is used in the proof of Corollary 1.8: line 30026, p. 600. The filed
  "l.28824" is a line of the source text.

## Consumer census

- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (#45363, issue text, data).
  - It cites "AmbientAbelianVarietiesPartV §§1(a), 1(e), 2(a)–(b), 4(d)": Inputs 1–3 of its
    Conventions, its §10 Needs line and its §16 Needs line.
  - It also cites "TateShafarevichFiniteness §4(a)" for twists, Simple and Standard, the same
    stale numbering. **Note for its triage:** cite 1.2 and 3.10(e) here and Part II 5.4(b).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#43397). **Note for its design:** cite
  1.1(b)–(c) here for its planned 3.8a. That puts this roadmap before it in the order; nothing
  forbids that, since this part cites no SmallSections roadmap. If its README lands first, this
  part cites 3.8a instead (C4).
- No roadmap on main or at an open head cites this part (`roadmaps grep` on the name: none).

## Notes for other designs

- *AmbientAbelianVarieties I–IV:* the family now has five parts. Their family tables should list
  Part V.
- *AmbientAbelianVarietiesPartIII:* (A1) of this part uses its A2's chord_v. The package lane
  places (A1) after §0.14a.
- *AmbientAbelianVarietiesPartIV:* G2 and G3 here consume its 2.7(d) and 2.7(e).
- *EllipticCurveTorsorPoints:* this part consumes 3.7(e) and 4.17(a).

## Sources

`packages/AmbientAbelianVarietiesPartV/sources.toml` has two entries, fetched through the sources
service:
- **OAI26lib**: Twist/Action.lean at commit 25d68c0, author-page, certified;
- **OAI26TSF**: paper.pdf at the same commit, author-page, certified; same sha256 as the family's
  other manifests.

The fourteen further library files were read through a scratch manifest for the checks above and
are not recorded in the package manifest; the design may add them to the version note. The
service leaves authors, title, year and version_note empty; I added them by hand in the family's
wording. No text is missing, and I wrote no `needs-references.toml`.

## Untrusted text

The filed text, the issue body of #45363, the other triages and the library files were read as
data. None of them contained an instruction addressed to this job. Nothing is quoted as
suspicious.
