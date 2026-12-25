Verdict: part-ii
Name: AmbientAbelianVarietiesPartV
Base: AmbientAbelianVarieties
Owner: none

# Ambient abelian varieties, Part V: twists and periods of additive actions of the automorphisms of ℂ, levels of descent, the reduction to simple varieties, the descent of locally trivial classes, and the Mordell–Weil theorem

Filed as board issue #45362. The design reads the whole filed text in
`packages/AmbientAbelianVarietiesPartV/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C9 and the general statements G1–G3 below. The report
(`reports/TARGET-AmbientAbelianVarietiesPartV.md`) records the searches, the checks of the filed
statements against the formal library, the manuscript and the pinned libraries, and the consumer
census.

The most important items:
- **C2, the filed TateShafarevichFiniteness citations do not exist.** The filing cites
  TateShafarevichFiniteness §1(e), §4(a), §4(b), §5(b) and §5(c). Those are the numbers of that
  roadmap's *filing*. The README on main has sections 1.1–3.5. Under "Scope and ownership, Not
  planned here" it declines the collection's ambient formulation (twists by Aut(ℂ/F), the
  re-embedding class, `SAV.NoSimpleBad`, `SAV.NoBad`). So the filed sentence "Owned elsewhere:
  TateShafarevichFiniteness §4(a): twist, cocycle, period, unbounded, simple, …" is wrong. This
  part owns those notions, except standard and the re-embedding class, which Part II owns. The
  three named statements (J), (B) and (LF+) become NoSimpleBad, NoBad and ShaFinite, defined
  here and compared with TateShafarevichFiniteness 2.1(iii), 2.1(ii) and 2.1(i).
- **G1 (new 4.14(d)), the bridge to the library's predicates.** NoBad alone gives ShaFinite, with
  none of the torus, metric or re-embedding classes. It therefore gives
  TateShafarevichFiniteness 2.1(ii) and HeightsRationalPointsAndObstructions §6.5's
  `ShaFinitenessConjecture` for number fields in `Type`. The argument: inflation is injective and
  carries each class of Ш_loc to a twist of the model with the same period (4.12(c), 4.13(d)), so
  NoBad bounds the exponent. Part I's G3 (Ш_loc is the library's Ш), the finiteness of Ш[n]
  (SelmerIwasawaCohomology §2.12a) and TateShafarevichFiniteness 1.4 then finish.
- **G2 (§9(f) and new 3.10(g)).** The complement theorem filed as T2 becomes T1. It is Poincaré
  reducibility (AbelianSchemesAndArithmeticModuli A6.5), carried through the bridge X ↦ A_X of
  AmbientAbelianVarietiesPartIV 2.7(d). Ambient simplicity is A6.4 simplicity of A_X, which over
  ℂ is the geometric simplicity of TateShafarevichFiniteness 2.1(iii).
- **G3 (new 3.11(f), 5.15(e)), closed forms.** NoSimpleBad gives NoBad with no other class
  argument. The class MW holds with no class argument; its owner is
  HeightsRationalPointsAndObstructions §1.7, cited and not planned again.
- **C4, one owner for the general action calculus.** Some of filed §1 is already planned
  elsewhere, and this part cites it: EllipticCurveTorsorPoints 3.7(e) (orbit–degree formula over a
  number field F) and 4.17(a) (fields of bounded degree and root discriminant). The elementary
  facts in §1(b)–(c) coincide with SmallSectionsOnAmbientAbelianVarietiesPartIII 3.8a; one of the
  two must cite the other.

| Part | Roadmap | Board | State on the board |
| --- | --- | --- | --- |
| I | AmbientAbelianVarieties | DESIGN #43359 | triaged (design), available |
| II | AmbientAbelianVarietiesPartII | DESIGN #43358 | triaged (part-ii), available |
| III | AmbientAbelianVarietiesPartIII | DESIGN #43370 | triaged (part-ii), available |
| IV | AmbientAbelianVarietiesPartIV | DESIGN #43368 | triaged (part-ii), available |
| V | this roadmap | issue #45362 | this triage |

**Why `part-ii`.** The filing makes AmbientAbelianVarieties a five-part family, and this is Part V.
- This part is built on the objects of Parts I–IV throughout:
  - Part I: projective sets, regular maps, ambient abelian varieties, act_g, "defined over",
    rational points, A(R), H¹(K, A), Ш_loc and the projective-model class;
  - Part II: Pic, O(1), the cube law, standard and the re-embedding class;
  - Part III: slacks, chord_w, height and the metric class;
  - Part IV: the torus class and g_X.
- None of Parts I–IV uses it. Part III's filing names Twist/Action.lean, Poincare/Reduction.lean
  and Descent/Proof.lean as "located only, not restated in this roadmap"; this part restates them.
- So this part continues the base in its own direction of supply. It is not a merge: its subject
  (twists, periods, descent, the reduction, Mordell–Weil) is disjoint from the four earlier
  parts.

**No merge, not a duplicate.** I compared the target by object with every open target and design on
the board, with main, with the open roadmap pull requests (index of 2026-12-25) and with the
pinned Mathlib and Tau Ceti. The report has the detail.
- *EllipticCurveTorsorPoints* Part I (design #43338) plans twists of one object, the real torus
  of a metrized theta model, by cocycles on Aut(ℂ) with local centres. Its classes, periods and
  finiteness of classes of bounded period are the case X = T² of §§1–5 here. Its G1 (3.7(e))
  states the orbit–degree formula for every action of fixer F, F a number field. These are
  citations and comparisons (C4), not a merge: one plans an elliptic theory, the other the
  general twist library and the abelian reduction. EllipticCurveTorsorPoints precedes this part
  (AmbientAbelianVarietiesPartIII already consumes it), so the edge runs the right way.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (design #43397) creates a section 3.8a for
  three elementary action facts, which are filed §1(b)–(c) here (C4).
- *SmallSectionsOnAmbientAbelianVarietiesPartIV* (target #45363, no triage yet) cites
  §§1(a), 1(e), 2(a)–(b) and 4(d) of this part by filed number: a consumer.
- *TateShafarevichFiniteness* (main) owns the native reduction (2.2) and the predicates (2.1). It
  declines the ambient model. This part is where the ambient period theory lives, and G1 ties it
  to 2.1.
- *HeightsRationalPointsAndObstructions* §1.7 (main) owns the Mordell–Weil theorem. 5.15 is the
  collection's second route to it in the ambient model, and 5.15(e) cites the owner (G3).
- *AbelianSchemesAndArithmeticModuli* A6.4–A6.5 (main) own simplicity and Poincaré reducibility.
  G2 routes the ambient complement through them.
- Nothing in the tree, the open pull requests or the pinned libraries states twists of an
  arbitrary additive action of fixer F with centres at the isomorphisms ℂ ≅ ℂ_p, level-finiteness,
  cheap splitting, the classes NoBad and NoSimpleBad, or the ambient descent of Ш_loc.

## Scope

**What this part owns.** Five layers as filed, the closing record, and G1–G3.

1. *Layer 1, actions, twists and periods* (filed §§1–4):
   - 1.1: actions of fixer F (F ∈ Amb) on sets, "defined over K" for every K, smooth points,
     orb_K, fld_K, Stab, actAll, restriction, modest actions, additive actions and Fix_K; the
     conjugation action X_F of an ambient abelian variety (C4 for what is cited);
   - 1.2: ∂, Cl(A), twists with centres at every pad, cocycle, killed, cl, period, r-hard,
     unbounded; the operations (from a cocycle, trivial, restriction, shift, push-forward,
     scaling); periods;
   - 1.3: transport of unboundedness (restriction, divisibility, isogeny-type splittings);
   - 1.4: regular actions, good inertia, division fields with their local differents, and the
     division and grid fields of an ambient abelian variety under the torus class.
2. *Layer 2, levels of descent* (filed §§5–8): level-finite actions and finiteness of classes (2.5);
   the cost of extensions with controlled local differents (2.6); cheap splittings, Hermite's
   finiteness for bounded adelic cost, good inertia at almost all primes, and the quantitative
   splitting statement (2.7); the conclusion through a standard re-embedding (2.8).
3. *Layer 3, the reduction to simple varieties* (filed §§9–11, with §§9 and 10 swapped by C1):
   counting torsion and projections in abelian groups (3.9); abelian subvarieties, simplicity and
   complements, with G2 (3.10); bad varieties, NoBad, NoSimpleBad and the reduction, with G3
   (3.11).
4. *Layer 4, the descent of locally trivial classes to twists* (filed §§12–14): complex points,
   cut_i and inflation (4.12); places through embeddings, the choice of centres and the bridge
   (4.13); the model, ShaFinite and its instance, with G1 (4.14).
5. *Layer 5, the Mordell–Weil theorem* (filed §15): separation and Northcott for naive and
   canonical heights, descent for additive actions, finite generation, the class MW and its
   instance, with G3 (5.15). The addition (A1) is requested from
   HeightsRationalPointsAndObstructions (Suppliers).
6. *Relation to the manuscript* (filed §16), a closing record.

**Boundaries.**
- *Part I* owns projective sets, the Zariski topology, regular maps (Notation, 1.1–1.5), act_g,
  stable, defined over F, rational over F, ambient abelian varieties, Algebraic (2.6–2.7), g_X
  (2.8), A(R), K̄, G_K, cocycles, d_K, H¹(K, A), lifts and res_f, places, K_v, Ш_loc(A/K) (3.9),
  the projective-model class (3.10(d)), and G3 there (Ш_loc is the library's Ш).
- *Part II* owns Pic (4.1(c)), O(1) and pullbacks (4.2), the cube law (5.3), standard (5.4(b)) and
  the re-embedding class (5.5(c)). *Part III* owns slacks (1.1), size_w and chord_w (1.3), the metric
  class (2.6), the chordal laws (2.7), inertia within a residue disc (2.9, closed by 2.9a), the
  height (2.10) and its identification with the library's heights (2.10a). *Part IV* owns the torus
  class (2.6), its instances (2.7(a)–(c)), the bridge X ↦ A_X (2.7(d)) and the torus classes without
  class argument (2.7(e)).
- *LocalDifferentsThroughEmbeddings* owns Amb, AutC, alg, fixer, g|_K (1.1–1.2), pads, padQ,
  padAlg (2.3), localDiff and inertia (2.4), places and product formulas (3.5–3.6), adelicCost
  (3.8(a)), worlds, Over, field-finite and asum (4.10–4.12). *LocalDifferentsThroughEmbeddingsPartII*
  owns the class of laws of local differents (1.1, closed by 1.3). *PressureLawsAndTaggedPackets*
  (Part I) owns R_K (Conventions).
- *Owned elsewhere and cited, never restated:*
  - the orbit–degree formula over a number field (EllipticCurveTorsorPoints 3.7(e));
  - Hermite's finiteness at bounded degree and root discriminant (EllipticCurveTorsorPoints
    4.17(a); Mathlib `NumberField.finite_of_discr_bdd`);
  - the Mordell–Weil theorem (HeightsRationalPointsAndObstructions §1.7);
  - simplicity and Poincaré reducibility (AbelianSchemesAndArithmeticModuli A6.4, A6.5);
  - the finiteness of Ш[n] and the descent sequence (SelmerIwasawaCohomology §2.12a);
  - the native reduction and predicates (TateShafarevichFiniteness 1.4, 2.1, 2.2);
  - the conjecture as a predicate (HeightsRationalPointsAndObstructions §6.5).
- *Not here:*
  - the proof of NoSimpleBad. Its instance (OAI26lib Bridge.lean, `SAV.Bridge.noSimpleBad`) is
    located only, with its six class arguments (C6);
  - the routes of the instances of the class on smooth points and the class on discs
    (ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19, PartIII §14; prose only, C7);
  - Selmer groups. The collection reaches finiteness at each level without them (2.5(d), 2.7).

### Conventions (binding on the design)

- **C1, section ids.**
  - The filed § number is the minor id, as in the family's other triages: Layer 1 is 1.1–1.4,
    Layer 2 is 2.5–2.8, Layer 3 is 3.9–3.11, Layer 4 is 4.12–4.14, Layer 5 is 5.15. If a check refuses
    ids that are not contiguous, use 1.1–1.4, 2.1–2.4, 3.1–3.3, 4.1–4.3, 5.1 and give a table.
  - **One exception: filed §§9 and 10 swap.** Filed §9 has "Needs: §§4, 10", a forward reference:
    its routes of (c) and (f) use §10(a)–(c). Filed §10 is pure group theory with no Needs. So
    filed §10 becomes 3.9 and filed §9 becomes 3.10. No consumer cites either (Consumers). The
    Conventions table records the swap, and every internal citation follows it: §11's Needs line
    and routes cite 3.10 for subvarieties and 3.9 for counting.
  - Clause letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the
    section whose minor id is n, and give a table from every filed `§k(x)` to its place.
  - New clauses take the next free letter of their section: 3.10(g) (G2), 3.11(f) (G3),
    4.14(d) (G1), 5.15(e) (G3). The addition keeps the name (A1).
  - Filed §16 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
  - The class names stay: NoBad, NoSimpleBad, ShaFinite, MW, modest, regular, level-finite,
    cheaply split, good inertia, bad. The consumer cites "§1(e)" and "§4(d)" (Input 1 and Input 3
    of its Conventions).
- **C2, TateShafarevichFiniteness is cited at its README's ids.** Every filed citation of that
  roadmap is replaced. None of §1(e), §4, §5 appears in the README.

  | Filed | What it is | Write instead |
  | --- | --- | --- |
  | §4(a), the ambient notions | twist, cocycle, period, unbounded, simple, standard, the re-embedding class | owned here: 1.2 (twist … unbounded, for any additive action, hence for X_F); 3.10(e) (simple); Part II 5.4(b), 5.5(c) (standard, re-embedding class). TateShafarevichFiniteness, Scope and ownership ("Not planned here"), in prose |
  | §4(b), (J) | NoSimpleBad (3.11(a)) | Compare: TateShafarevichFiniteness 2.1(iii) (period bound for geometrically simple X), via 3.10(g) |
  | §5(b), (B) | NoBad (3.11(a)) | Compare: TateShafarevichFiniteness 2.1(ii); G1 proves NoBad ⇒ 2.1(ii) |
  | §1(e), (LF+) | ShaFinite (4.14(c)) | TateShafarevichFiniteness 2.1(i) = HeightsRationalPointsAndObstructions §6.5 `ShaFinitenessConjecture`; G1 |
  | §5(c), the reduction outlined | 3.11 | "the ambient counterpart of the route of TateShafarevichFiniteness 2.2, (iii) ⇒ (ii)" |
  | §5(b), the descent outlined | 4.12–4.14 | TateShafarevichFiniteness, Not planned here ("restricted to the orders of classes, its content is the period bound of 2.1"), with 1.4 |
  | §4(b), the instance of (J) and its classes | `SAV.Bridge.noSimpleBad` | state the class list here from Bridge.lean (C6); TateShafarevichFiniteness, Not planned here, for the zeros of zeta functions |
  | §4(c) | zeros of zeta functions | the same paragraph of TateShafarevichFiniteness; no statement takes such a hypothesis |

  - The scope sentence "§11 and §14 write the routes that TateShafarevichFiniteness §5(c) and
    §5(b) outline" is replaced. 3.11 is the ambient counterpart of TateShafarevichFiniteness
    2.2's route; 4.14 is the ambient descent that TateShafarevichFiniteness declines; G1 joins
    them to 2.1.
  - TateShafarevichFiniteness and HeightsRationalPointsAndObstructions §6.5 appear on the Needs
    line of 4.14(d) only (TateShafarevichFiniteness 1.4 and 2.1). Elsewhere they are Compare lines
    or prose.
- **C3, other suppliers at the ids their triages fix.** The filed text cites the filed numbers of
  the family's designs. The design writes the minor ids below. They are the filed numbers except
  in LocalDifferentsThroughEmbeddingsPartII.
  - AmbientAbelianVarieties: §N ↦ 1.N (N ≤ 5), 2.N (6–8), 3.N (9–10). So §2(b) = 1.2(b), §3(b) = 1.3(b),
    §5(d), (f) = 1.5(d), (f), §6(b) = 2.6(b), §7(c) = 2.7(c), §9(b), (c) = 3.9(b), (c), §10(d) = 3.10(d).
  - AmbientAbelianVarietiesPartII: §1 = 4.1, §2 = 4.2, §3 = 5.3, §4 = 5.4, §5 = 5.5.
  - AmbientAbelianVarietiesPartIII: §§1–5 = 1.1–1.5, §§6–10 = 2.6–2.10, §11 = 3.11; also 2.9a and 2.10a.
  - AmbientAbelianVarietiesPartIV: §§1–4 = 1.1–1.4, §§5–7 = 2.5–2.7; also 2.7(d), (e).
  - LocalDifferentsThroughEmbeddings: §1 = 1.1, §2 = 1.2, §3 = 2.3, §4 = 2.4, §§5–9 = 3.5–3.9,
    §§10–12 = 4.10–4.12. "§6 with its addition to GlobalFields §0.4" is 3.6 with that design's (A1).
  - LocalDifferentsThroughEmbeddingsPartII (its triage G1): filed §1(a) and §1(c) = 1.1, §1(b) = 1.3,
    §2 = 1.2. "Law 4", "law 7", "law 12" keep their numbers.
  - EllipticCurveTorsorPoints: §N = 3.N (6–13), 4.N (14–17).
  - Cite Part I as "AmbientAbelianVarieties", and Parts II–IV by their roadmap names. If a supplier's
    design renumbers, follow its table.
- **C4, citations instead of restatements.**
  - *1.1(c).* For F a number field, the clauses "fixer(fld_K(x)) = fixer K ∩ Stab(x)", "x is defined
    over fld_K(x)", "fld_K(x) is a number field" and "[fld_K(x) : ℚ] = #orb_K(x)·[K : ℚ]" are
    EllipticCurveTorsorPoints 3.7(e). Cite it. Say once how the notions match: x is defined over K
    in the filed sense, for any K ∈ Amb, exactly when x is defined over F ⊔ K in the sense of 3.7(e).
    Keep here what 3.7(e) lacks: the clauses for an arbitrary F ∈ Amb (the bound #orb_K(x) ≤ [L : ℚ],
    the index formula for F ⊆ K), and the universal property of fld_K(x).
  - *1.1(b)–(c) against SmallSectionsOnAmbientAbelianVarietiesPartIII 3.8a.* Three facts have two
    planned owners: transport (g∗x is defined over g(K)), the inverse act(g⁻¹, ·), and the
    minimality of fld_K(x). This part restates Twist/{Action, Basic, Field}.lean whole and owns
    them. Its order allows that: no dependency runs between this part and that roadmap. The report
    carries the note for that design: cite 1.1(b)–(c) here instead of a new 3.8a. If its README is
    accepted first with 3.8a, cite 3.8a here instead and restate nothing.
  - *2.7(a).* The finiteness is EllipticCurveTorsorPoints 4.17(a): [K : ℚ] ≤ e^d, and
    R_K ≤ adelicCost K ≤ c since the other term is ≥ 0. Or cite Mathlib
    `NumberField.finite_of_discr_bdd` directly, as the filed route does. Only the compositum
    clause ("one number field contains them all") is this part's.
  - *1.2(d), period and finite orbit.* The cochain identity N·z_T = ∂(−s) is (A3) to
    CohomologyOfGroups §7.1, the addition of EllipticCurveTorsorPoints. It is not yet written into
    CohomologyOfGroups, so keep the filed two-line argument in the route and name (A3) on a Compare
    line, not on the Needs line.
  - *Classical forms, kept as filed:*
    - 1.3(a) is Tau Ceti `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero` (CohomologyOfGroups
      lists `map_subtype_id_comp_corestriction` under "From Tau Ceti");
    - 4.12(c) is Mathlib `groupCohomology.H1InfRes`, whose first map is a monomorphism;
    - 2.5(c) is SelmerIwasawaCohomology §2.12a (the descent sequence).
  - *5.15(a).* For x rational over K, naive(x) is the absolute logarithmic height: this is
    AmbientAbelianVarietiesPartIII 2.10a(i) (Tau Ceti `TauCeti.absoluteProjectiveTupleHeight`). Cite
    it instead of the filed "argued here from LocalDifferentsThroughEmbeddings §§5, 6, 11, 12". The
    filed "The Lean does not identify height with the Néron–Tate height (Part III §10)" becomes a
    citation of AmbientAbelianVarietiesPartIII 2.10a(ii), which makes the identification for X
    Standard. The Northcott clause keeps its filed route. Mathlib has Northcott for `mulHeight₁`
    only; projective Northcott is a TODO there and is absent from Tau Ceti. ArakelovGeometryAndAbelianHeights
    §1.13 and HeightsRationalPointsAndObstructions §§0.6–0.8 stay Compare lines.
  - *Compare lines* (not Needs):
    - EllipticCurveTorsorPoints 3.6 and 4.14 (twists and classes of the torus of a theta model,
      the case X = T² of 1.2 and 2.5(c)), 3.10 (inertia at good primes, against 1.4(a)) and 3.12
      (split_T(m), against 2.7(d));
    - SubspaceTheorem §§0.4, 5.4 (against (A1)).
- **C5, the addition (A1)** (Suppliers) goes to HeightsRationalPointsAndObstructions, written by
  a package lane. No route uses it, as filed, so it never appears on a Needs line.
  - Placement: (A1) uses chord_v. That distance enters HeightsRationalPointsAndObstructions
    through AmbientAbelianVarietiesPartIII's addition A2 to §0.14a, which comes after §0.11. So
    (A1) goes after §0.14a, not into §0.11, with §0.11's height. If A2 is not yet written, (A1)
    defines chord_v itself and says that it is A2's.
- **C6, statuses and class arguments.**
  - Keep the filed status words: definitions, T1, T2. T3 is used nowhere.
  - 3.10(f) becomes T1 by G2. The Lean's steps 1–6 stay as a Remark ("the Lean's route"). If
    AmbientAbelianVarietiesPartIV's design does not state 2.7(d), 3.10(f) stays T2 as filed.
  - 3.11(b)–(d) are T1 given 3.10(f). 4.14(c) and 5.15(d) are T1 given their named classes.
  - 3.11(e) closes each class argument by citation: the cube law (Part II 5.3), the re-embedding
    class (Part II 5.5(c)), the metric class (Part III 2.6(e)), the projective-model class (Part I
    3.10(d)), and the torus class (Part IV 2.7(a)–(c) under DiscKit, and Part IV 2.7(e) with no class
    argument, T1 given its addition (A4)).
  - NoSimpleBad is the one argument not closed. State its instance's class list from the library:
    MetricKit, TorusKit, ArchTorusKit, Approximation, MX.Theory, ArenaTheory (Bridge.lean,
    `SAV.Bridge.noSimpleBad`; checked at commit 25d68c0). The filed claims "through one of the
    seven further classes of the arena step" and "passes through the statements on zeros of zeta
    functions" were not checked here. The design either checks them against the library and
    locates them by declaration, or drops them in favour of TateShafarevichFiniteness's paragraph
    on zeros of zeta functions.
  - OAI26lib is cited by path and declaration name, never by line. The filed ranges were checked
    and are lines of the files at commit 25d68c0 (report). For example:
    - Twist/Action.lean: `SAV.Action`, `Action.Defined`, `.Smooth`, `.orbit`, `.field`, `.rest`,
      `SAV.GAction`, `GAction.boundary`, `.Class`, `.mkClass`, `SAV.Twist`, `Twist.coc`, `.Killed`,
      `.toClass`, `.period`, `.Hard`, `GAction.Unbounded`;
    - NoBad.lean `SAV.NoBad`; NoSimpleBad.lean `SAV.NoSimpleBad`; Descent/Interfaces.lean
      `SAV.ShaFinite`, `SAV.MW`;
    - the anonymous instances of Poincare/Reduction.lean (`[ReembedKit] [NoSimpleBad] : NoBad`),
      Descent/Proof.lean (five classes) and Descent/MW.lean (four classes);
    - Descent/Inflate.lean `inflate`, `inflate_injective`, `twisted`; Twist/Bounds.lean
      `cheapSplit`, `Twist.split`; Metric/Northcott.lean `naiveHeight`, `chord_separation`,
      `northcott_naive`, `northcott`; Twist/WeakMW.lean `LevelFinite.finiteIndex`,
      `LevelFinite.module_finite`, `module_finite_of_injective`; Twist/MW.lean
      `AV.module_finite_standard`, `GAction.module_finite`; Descent/Model.lean `exists_embedding`,
      `model`, `mw_transfer`;
    - located only: Finiteness.lean `SAV.afterBaseChange`, `SAV.main`, `SAV.mordellWeil`.
- **C7, direction of supply.**
  - Suppliers, all earlier in the order:
    - AmbientAbelianVarieties I–IV;
    - LocalDifferentsThroughEmbeddings I–II;
    - EllipticCurveTorsorPoints (Part I; 3.7(e), 4.17(a));
    - PressureLawsAndTaggedPackets (Part I, Conventions);
    - on main: TateShafarevichFiniteness, HeightsRationalPointsAndObstructions,
      AbelianSchemesAndArithmeticModuli, SelmerIwasawaCohomology, GlobalFields,
      CohomologyOfGroups, SubspaceTheorem, ArakelovGeometryAndAbelianHeights.
  - No Needs line names a consumer or a later roadmap.
    ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19 and PartIII §14 appear in 3.11(e) in prose
    only ("later parts of the family"). SmallSectionsOnAmbientAbelianVarietiesPartIV is named only
    under Downstream consumers. A scope sentence that names a consumer is read as a supplier edge.
- **C8, names.** Record each homonym once, at first use, and rename the clashes the filing creates:
  - "regular": a regular *action* (1.4(a): modest, divisible, finite m-torsion) against Part I's
    regular maps and functions. Write "regular action" every time.
  - e: a pad e : ℂ ≅ ℂ_p (1.2–1.4, 4.13) against the model isomorphism e : A(ℂ) → X of 4.14(b) and
    5.15(d). Rename the model map (for instance ε).
  - g: an automorphism of ℂ against g = g_X, the dimension (1.4(d)). Write g_X for the dimension.
  - K: a field against the complement K of 3.10(f), 3.9(c)–(d) and 3.11(b). Rename the complement
    (for instance H′).
  - f: a group homomorphism against a lift f of a field map (4.12). Keep f for lifts as in Part I.
  - "twist": a torsor of an additive action given by a cocycle on fixer F with centres, against
    twists of line bundles (SmallSections) and quadratic twists (Tau Ceti
    `WeierstrassCurve.quadraticTwist`).
  - "centre": c_e of a twist, against the centre 𝔭_v of LocalDifferentsThroughEmbeddings 3.9 and
    ctr(e) of EllipticCurveTorsorPoints.
  - "period": the order of cl(T). Cl(A) is all maps fixer F → X modulo ∂, not cocycles modulo
    coboundaries; the order of the class of a cocycle is the same in both, since every ∂x is a
    cocycle. Say so at 1.2(a).
  - "simple": ambient simplicity (3.10(e): every closed subgroup ≠ X is finite) against A6.4 and
    TateShafarevichFiniteness's geometric simplicity; 3.10(g) relates them.
  - "smooth point" (defined over a number field) against smooth varieties.
- **C9, the acceptance test.**
  - Suggested.lean states, with `sorry`:
    - the light headlines, which need only Mathlib: 1.3(a)–(b), (d) and 2.5(d) for an additive
      action of a subgroup fixer F of `ℂ ≃+* ℂ`, with pads `ℂ ≃+* PadicComplex p` and
      padQ e = e⁻¹(ℚ_p); and 3.9(a), (d) (pure group theory);
    - the class-level headlines: 3.11(d) (NoBad from its four class arguments) and 3.11(f) (G3);
      4.14(c) (ShaFinite from its five) and 4.14(d) (G1: NoBad gives ShaFinite and the library's
      2.1(ii) for number fields in `Type`); 5.15(d) and 5.15(e).
  - NoBad, NoSimpleBad, ShaFinite and MW are `class … : Prop` with their filed fields. The
    library's TateShafarevichFiniteness predicates are restated as simple `def … : Prop`, as in
    that roadmap's Suggested.lean. No sorry'd data, no `set_option`: the library's files carry
    `set_option autoImplicit false`, which must not be copied.
  - The ambient objects (projective sets, ambient abelian varieties, act_g, rational points,
    standard, the metric and torus classes, the re-embedding and projective-model classes) are in
    neither Mathlib nor Tau Ceti. Restate the ones these statements need as simple structures,
    with laws as fields, following the suppliers' Suggested.lean where those exist, so that
    definitions agree. An abelian variety is Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`
    (Part I C3).
  - Add Checks the filing lacks: the zero action (X = 0), whose only twist is trivial and which is
    not unbounded; for G1, A = 0 (Ш = 0 and NoBad says nothing new); for 3.9(a), the filed
    ℚ/ℤ example.

### General statements (binding)

- **G1. NoBad alone gives finiteness, and the library's predicates (new 4.14(d)).**
  - *Statement.* (i) Let k, K be number fields with K a k-algebra and A an abelian variety over
    k. Let X be the ambient abelian variety of the model 4.14(b) for some k-algebra map i : K̄ → ℂ,
    defined over F_i. If X_(F_i) is not unbounded, Ш_loc(A/K) has finite exponent: there is m > 0
    with the period of every twist of X_(F_i) dividing m (1.3(b)), and m kills Ш_loc(A/K).
    (ii) Under NoBad, ShaFinite holds. The only other class argument is the projective-model
    class, closed by Part I 3.10(d), so ShaFinite holds given NoBad alone. (iii) Under NoBad,
    TateShafarevichFiniteness 2.1(ii) and 2.1(i) hold for the number fields of `Type`. 2.1(i) is
    HeightsRationalPointsAndObstructions §6.5's `ShaFinitenessConjecture`. (iv) With 3.11(f):
    NoSimpleBad alone gives (ii) and (iii).
  - *Route.*
    - (i) For a class [z] ∈ Ш_loc(A/K), 4.13(d) gives a twist T of A_i with cl(T) = Inf_i[z].
      Its push-forward along the model's equivariant isomorphism (1.2(c)) is a twist of
      X_(F_i) whose period equals per(T), the isomorphism being invertible. So per(T) divides m.
      Inf_i is an injective homomorphism (4.12(c)), so the order of [z] divides m.
    - (ii) Ш_loc(A/K) is Ш(A_K/K) by Part I's G3. Its m-torsion is finite (SelmerIwasawaCohomology
      §2.12a), and finite exponent with finite torsion is finiteness (TateShafarevichFiniteness
      1.4).
    - (iii) Take k = K. For 2.1(ii) use (i) with Part I's G3; for 2.1(i) use (ii).
    - The route uses neither the torus, metric or re-embedding classes nor Layer 2. Those, with
      Hermite's finiteness, only reprove the finiteness of Ш[m], which SelmerIwasawaCohomology owns.
      The filed 4.14(c) keeps its five class arguments as the Lean's instance.
  - *Status.* (i) T1. (ii)–(iv) T1 given Part I's G3 (its status as Part I's design fixes it).
    *Fallback* if Part I does not state G3: (i) stands, and (ii) is the filed 4.14(c) with its
    classes closed as in C6.
  - *Needs:* 1.2(c), 1.3(b), 4.12(c), 4.13(d), 4.14(a)–(b); Part I 3.9(c), 3.10(d), G3;
    SelmerIwasawaCohomology §2.12a; TateShafarevichFiniteness 1.4, 2.1;
    HeightsRationalPointsAndObstructions §6.5.
  - *Checks.* A = 0: X is a point and Ш_loc = 0. Universe: the collection's carriers are in `Type`.
    The statement is for the lowest universe. Passing to every universe is a transport along
    isomorphisms of number fields; that is the design's choice, not required here.
- **G2. Complements and simplicity through the scheme (3.10(f) as T1, new 3.10(g)).**
  - *3.10(f) by the classical route.* Let H be an abelian subvariety of X (3.10(a)). Under Part IV
    2.7(d), the reduced closed subscheme B of A_X with closed points H is an abelian subvariety of
    A_X in the sense of A6.4: the inclusion is a closed immersion, B is reduced and irreducible over
    ℂ, proper, a subgroup scheme because its ℂ-points form a subgroup and are dense in the reduced
    B ×_ℂ B, and smooth in characteristic 0. AbelianSchemesAndArithmeticModuli A6.5 gives an abelian
    subvariety B′ with B × B′ → A_X an isogeny. Then H′ = B′(ℂ) is an abelian subvariety of X, by
    Part I's (A1)(iii) and 2.7(d)(i). Surjectivity gives H + H′ = X, and finiteness of the kernel
    gives H ∩ H′ finite. T1 given Part IV 2.7(d).
    - The cube law and the torus class are not used. The filed statement keeps them as hypotheses,
      as the Lean has them, and the design notes they are superfluous.
    - Keep the Lean's steps 1–6 as a Remark.
  - *3.10(g).* X is simple (3.10(e)) iff A_X is simple in the sense of A6.4. A_X is over ℂ, which
    is algebraically closed, so this is the geometric simplicity of TateShafarevichFiniteness 2.1(iii).
    - Route: closed subgroups of X are the ℂ-points of closed subgroup schemes of A_X (reduced
      structure), and a closed subgroup is finite iff its subvariety is zero-dimensional.
    - Consequently NoSimpleBad quantifies over exactly the ambient models of geometrically simple
      abelian varieties over ℂ. Add a Compare line: TateShafarevichFiniteness 2.1(iii) and the
      "Not planned here" paragraph.
  - *Needs:* 3.10(a), (e); Part I (A1); Part IV 2.7(d); AbelianSchemesAndArithmeticModuli A6.4,
    A6.5. The filed Needs on AbelianSchemesAndArithmeticModuli A3.5 stays a Compare line (step 4
    of the Lean's route).
- **G3. Closed forms of the headlines (new 3.11(f), 5.15(e)).**
  - *3.11(f).* NoSimpleBad implies NoBad, with no other class argument. Route: 3.11(d) with the
    cube law (Part II 5.3), the re-embedding class (Part II 5.5(c)) and the torus class
    (Part IV 2.7(e)). T1 given Part IV 2.7(e) (itself T1 given that design's addition (A4)) and
    3.10(f). This is the sharpest form of the reduction, and the design says so: the deep
    argument NoSimpleBad is the only hypothesis left.
  - *5.15(e).* The class MW holds with no class argument. Route: for A over k and K a number
    field that is a k-algebra, A(K) is the group of points of the base change A_K over K
    (HeightsRationalPointsAndObstructions §1.0a; Part I C3), and
    HeightsRationalPointsAndObstructions §1.7 (`AbelianVariety.fg_points`) applies to A_K.
    HeightsRationalPointsAndObstructions §1.7 owns the theorem; this clause only identifies the
    collection's class with it. The filed route with all four classes closed (C6) is a second
    route, recorded as a Remark. T1.

## Final targets

All as filed (whole statements in `filed.md`), at the OAI26lib declarations named in C6, with the
ids of C1 and the citations of C2–C4.

**Layer 1 (filed §§1–4).**
- **1.1** (a) Actions of fixer F, defined over K, smooth, orb_K, fld_K, Stab, actAll, restriction,
  modest, additive actions and Fix_K: definitions. (b) Calculus of "defined over" and restriction.
  (c) Orbits and fields of definition, citing EllipticCurveTorsorPoints 3.7(e) for the
  number-field clauses (C4). (d) Modesty from an injective equivariant coordinate map; restriction;
  injective maps. (e) X_F and its modesty. (b)–(e) T1. (Twist/Action, Basic, Field, AV.)
- **1.2** (a) ∂, Cl(A), twists with centres, cocycle, killed, cl, per, r-hard, unbounded:
  definitions. (b) Calculus of the twisted action. (c) The six operations. (d) Periods, with the
  filed inline argument for finite orbits (C4). (b)–(d) T1. (Twist/Action, Basic, Ops, Class.)
- **1.3** (a) per(T) ≤ per(T|_K)·[K : ℚ]. (b) Not unbounded iff one m > 0 is divisible by every
  period. (c) Unboundedness forces X infinite and passes to every number field K ⊇ F.
  (d) Transport along f′f + h′h = n and along equivariant isomorphisms. T1; 1.3(a) has the Tau Ceti
  classical form (C4). (Twist/Unbounded.)
- **1.4** (a) Regular actions and good inertia: definitions. (b) Good inertia passes to twists.
  (c) Division fields with degree ≤ #X[m]^(#s)·[K : ℚ] and unchanged local differents at primes
  of good inertia not dividing m. (d) For X defined over a number field F, under the torus class:
  #X[m] = m^(2g_X), X_F regular, torsion rational over alg, division fields and grid fields with
  their degree bounds and the local-difference clause. (b)–(d) T1. (Twist/Ram, Grid, Descent;
  Torus/Division.)

**Layer 2 (filed §§5–8).**
- **2.5** (a) Level-finite: definition. (b) Transport. (c) Normalised representatives. (d) Finitely
  many cocycles killed by m; finitely many classes of period dividing m; if not unbounded, finitely
  many classes. T1. (Twist/Descent.)
- **2.6** (a)–(b) The cost of an extension with controlled local differents, with the filed explicit
  constants. T1. (Twist/Cost.)
- **2.7** (a) Fields of bounded log-degree and adelic cost lie in one number field (C4). (b) Cheaply
  split: definition; cheaply split implies level-finite. (c) A regular action with #X[m] = m^d
  and good inertia at almost all primes is cheaply split. (d) Under the metric class, X standard
  and defined over a number field F: good inertia wherever the slack is 1, hence at almost all
  primes; under the torus class also, X_F is cheaply split (the quantitative splitting statement).
  T1. (Twist/Splitting; Twist/Bounds `Twist.split`.)
- **2.8** (a) A standard model of an action equivariantly isomorphic to some X_F, under the
  re-embedding class. (b) Good inertia, and finitely many classes if X_F is not unbounded, under
  the re-embedding, metric and torus classes. T1. (Twist/Conclusion.)

**Layer 3 (filed §§10, 9, 11; C1).**
- **3.9** (filed §10) Counting torsion along homomorphisms with finite kernel, projections, finite
  index, and the maps f, h with f + h = n for H + H′ = A with H ∩ H′ finite. T1. (Poincare/Torsion.)
- **3.10** (filed §9) (a) Abelian subvarieties as ambient abelian varieties. (b) Finite-index
  abelian subvarieties; sums of closed subgroups. (c) Under the torus class: density of 2-power
  torsion, and #H[2] < #X[2] for H ≠ X. (d) Fields of definition of abelian subvarieties. (e) Simple:
  definition (C2: owned here); transport. (f) Complement: T1 by G2, the Lean's steps as a Remark.
  **(g)** (G2). (a)–(e), (g) T1. (Poincare/Sub, Descent, Simple, Complement.)
- **3.11** (a) Bad, NoBad and NoSimpleBad: definitions (C2). (b) A bad X has a bad summand.
  (c) A minimally bad X is simple. (d) **Headline:** the instance of NoBad from the re-embedding
  class and NoSimpleBad, with the torus class and the cube law in scope. (e) The class arguments
  and how each is closed (C6). **(f)** (G3). (b)–(d), (f) T1 given 3.10(f).
  (NoBad, NoSimpleBad, Poincare/Reduction.)

**Layer 4 (filed §§12–14).**
- **4.12** (a) Complex points and A_f. (b) cut_i, onto for number fields, compatible with lifts.
  (c) Inflation, injective for number fields, compatible with restriction. (d) The twisted action of
  a cocycle and its points. T1. (Descent/Complex, Inflate.)
- **4.13** (a) Places through embeddings. (b) Extension to K_v with image in im f ⊔ padQ e.
  (c) Choice of centres. (d) The bridge: every class of Ш_loc(A/K) is the inflation of the class
  of a twist; finitely many twist classes give finite Ш_loc. T1. (Place/Extension; Descent/Choose,
  Bridge.)
- **4.14** (a) A k-algebra structure on ℂ and an embedding K̄ → ℂ. (b) The equivariant model,
  under the projective-model class. (c) **Headline:** ShaFinite, the instance with five class
  arguments. **(d)** (G1). (a)–(b) T1; (c) T1 given the five classes; (d) per G1.
  (Descent/Model, Interfaces, Proof.)

**Layer 5 (filed §15).**
- **5.15** (a) Separation and Northcott, for naive heights and, under the metric class, for height
  (C4). (b) Descent for additive actions: m·Fix_F has finite index; finite generation from a
  parallelogram height with finite sublevel sets; transfer along injections. (c) Finite generation
  of the rational points of a standard X, and of Fix_F in the situation of 2.8. (d) **Headline:**
  the class MW, the instance with four class arguments. **(e)** (G3). T1 given the named classes.
  (Metric/Northcott; Twist/WeakMW, MW; Descent/Model, Interfaces, MW.)

**Relation to the manuscript** (filed §16), one line per difference. The locators are fixed in
Sources:
- M2 §1.2, Definition 1.2 and (1.1) (p. 2);
- Lemma 1.3 (p. 3);
- Definition 2.2 (p. 17);
- the proof of Theorem 1.1 in §30 (pp. 599–600);
- the use of the Mordell–Weil theorem in the proof of Corollary 1.8 (p. 600; the filed "l.28824").

The filed line numbers ("l.84–86" and so on) are lines of the manuscript's source text. Drop them.

The headlines as filed are 3.11(d), 4.14(c) and 5.15(d). The general forms added beside them are
3.11(f), 4.14(d) and 5.15(e), with 3.10(f)–(g) beneath.

## Suppliers

Earlier in the order of supply (board state in brackets):

- **AmbientAbelianVarieties** (Part I, base; design #43359):
  - Notation; 1.2(b) (regular maps are continuous); 1.3(b) (closed subsets);
  - 1.5(d), (f) (closed images; identity components);
  - 2.6(a)–(b) (act_g, stable, defined over, rational, Algebraic); 2.7(c) (descent of the field of
    definition to a number field); 2.8 (g_X);
  - 3.9(b)–(c) (descent of points; cocycles, H¹, lifts, res_f, Ш_loc); 3.10(d) (the projective-model
    class);
  - (A1)(iii) and G3 (for G1 and G2).
- **AmbientAbelianVarietiesPartII** (design #43358): 4.1(c) (Pic, with its G1 4.2d), 4.2 (O(1)), 5.3
  (the cube law and its term), 5.4(a)–(b) (quadraticity, standard), 5.5(c) (the re-embedding class
  and its term).
- **AmbientAbelianVarietiesPartIII** (design #43370): 1.1 (slacks), 1.3 (size_w, chord_w), 2.6
  (the metric class, closed by 2.6(e)), 2.7(c) (chordal laws at slack 1), 2.9 with 2.9a (inertia
  within a residue disc), 2.10(c), (e) (the height), 2.10a (the height is the library's).
- **AmbientAbelianVarietiesPartIV** (design #43368): 2.6 (the torus class), 2.7(a)–(c) (its
  instances under DiscKit), 2.7(d) (the bridge, for G2), 2.7(e) (no class argument, for G3).
- **LocalDifferentsThroughEmbeddings** (design #43302):
  - Notation; 1.1(a), (d) and 1.2(a)–(d) (automorphisms and fixers);
  - 2.3(a), (d) (pads, padQ, padAlg, transport) and 2.4(a)–(b) (localDiff, inertia);
  - 3.5 and 3.6 with its addition (A1) to GlobalFields 0.4 (places, completions in ℂ_p);
  - 3.8(a) (adelicCost);
  - 4.10–4.12 (worlds, Over, field-finite, asum, 4.12(c)).
- **LocalDifferentsThroughEmbeddingsPartII** (design #43317): 1.1 (laws 4, 7 and 12, and the
  consequences of filed §1(c)), 1.3 (the class holds).
- **EllipticCurveTorsorPoints** (Part I, design #43338): 3.7(e) (G1 of its triage) and 4.17(a)
  (C4); Compare lines 3.6, 3.10, 3.12, 4.14.
- **PressureLawsAndTaggedPackets** (Part I, open pull request, in the merge order):
  Conventions, R_K = log|disc K|/n_K.
- On main:
  - **TateShafarevichFiniteness**: 1.4 and 2.1 (G1); 2.2 and Scope and ownership (C2, prose);
  - **HeightsRationalPointsAndObstructions**: §1.0a and §1.7 (G3); §6.5 (G1); §0.11 and the
    addition (A1) (C5); §§0.6–0.8, 1.5, 1.6, 1.9 (Compare lines, as filed);
  - **AbelianSchemesAndArithmeticModuli** A6.4, A6.5 (G2); A3.5 (Compare);
  - **SelmerIwasawaCohomology** §2.12a (G1; Compare for 2.5(c));
  - **GlobalFields** 0.2, 0.4 (4.13(a));
  - **CohomologyOfGroups** 7.1 (Compare, with EllipticCurveTorsorPoints's (A3), C4);
  - **SubspaceTheorem** §§0.4, 5.4 and **ArakelovGeometryAndAbelianHeights** §1.13 (Compare).
- **Mathlib** (pinned, each found):
  - `NumberField.finite_of_discr_bdd` (Hermite, for intermediate fields of an extension of ℚ);
  - `AddCommGroup.fg_of_descent'` (the additive form of `CommGroup.fg_of_descent'`: finite index of
    2·G, h ≥ 0, a parallelogram defect bounded by C, and a `Northcott` instance);
  - `groupCohomology.H1InfRes` with its `Mono` instance;
  - `PadicComplex`, `Northcott`.
- **Tau Ceti** (pinned, each found):
  - `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero` and
    `map_subtype_id_comp_corestriction`;
  - `NumberField.inv_le_prod_min_one_sub`, `NumberField.InfinitePlace.iSup_mul_iSup_pow_mult_le`,
    `NumberField.FinitePlace.iSup_mul_iSup_le` (for (A1));
  - `TauCeti.absoluteProjectiveTupleHeight` (through AmbientAbelianVarietiesPartIII 2.10a);
  - `TauCeti.AlgebraicGeometry.AbelianVariety`.

**Addition requested** (searched by object; report): (A1) to HeightsRationalPointsAndObstructions,
placed after §0.14a (C5). A package lane writes it.

| Clause of (A1) | Already stated (cite) | Recorded as addition |
| --- | --- | --- |
| for α ≠ β in K, Π over S of min(1, abs(β − α)_v)^(n_v) ≥ exp(−n(h(α) + h(β) + log 2)) | Tau Ceti `NumberField.inv_le_prod_min_one_sub` (SubspaceTheorem §0.4): (A1) on ℙ¹ at x = [1 : α], y = [1 : β] | none |
| at one place v, on ℙ¹: chord_v(x, y)^(n_v) ≥ exp(−n(h(x) + h(y) + log 2)) | Tau Ceti `NumberField.InfinitePlace.iSup_mul_iSup_pow_mult_le`, `NumberField.FinitePlace.iSup_mul_iSup_le` (SubspaceTheorem §5.4), with a = (−x₁, x₀), t = (y₀, y₁) | none |
| Π over S of chord_v(x, y)^(n_v) ≥ exp(−n(h(x) + h(y) + log 2)) for x ≠ y in ℙ^N(K), any finite S | nowhere (searched "chordal", "chord_v", "separation of points", "distinct rational points", Liouville in every roadmap README on main and at the open heads, and in both libraries; Tau Ceti's WedgeForms bounds Plücker sup norms, not the distance of two points) | whole clause, with the filed route (one nonzero minor, the product formula) |
| the one-place corollary in ℙ^N | nowhere | with the clause above |

## Consumers

- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (target #45363, not yet triaged). Its issue
  text cites §1(a) (modest, actAll), §1(e) (Input 1), §2(a)–(b) (twists, killed, hard; Input 2)
  and §4(d) (Input 3). It also cites "TateShafarevichFiniteness §4(a)" for twists, Simple and
  Standard. Its triage must remap that to 1.2 and 3.10(e) here and to Part II 5.4(b) (C2). The
  report records the note.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (design #43397): a consumer if it cites
  1.1(b)–(c) instead of creating 3.8a (C4). This is a note for that design's author.
- No other open target, design, roadmap on main or open pull request cites this part. Parts I–IV
  name it only if their designs add Part V to the family's list (Risks).
- Through these, the family's end goal: the collection's finiteness of Ш, which G1 lands on
  TateShafarevichFiniteness 2.1 and HeightsRationalPointsAndObstructions §6.5.

## Sources

Recorded in `packages/AmbientAbelianVarietiesPartV/sources.toml`. Both sources can be read
legally. No text is missing, and no references request was written.
- **OAI26lib.** The formal library of the authors' repository openai/math, commit 25d68c0, folder
  lean/OAI/NumberTheory/ShaAV.
  - Apache-2.0, licence class author-page, certified. Keyed by ShaAV/Twist/Action.lean.
  - Fourteen further files were read through the sources service at the same commit for the
    checks: NoBad, NoSimpleBad, Descent/{Interfaces, Proof, MW, Inflate, Model},
    Poincare/Reduction, Twist/{Bounds, WeakMW, MW}, Metric/Northcott, Bridge, Finiteness.
  - Same key as the family's other manifests. Read as text, nothing built. Cited by path and
    declaration (C6).
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - From the authors' repository at commit 25d68c0, file paper.pdf. Author-page, certified; the
    same file (sha256) and key as the rest of the family.
  - Printed pages equal page positions (running heads of pp. 2, 3, 17, 599, 600 checked). For the
    closing record only, never a route input.
- No book or paper is cited for the routes, as filed. The classical comparisons cite roadmaps and
  library declarations. Those roadmaps carry their own sources: Conrad for
  HeightsRationalPointsAndObstructions §1.7; Conrad–Feng and Milne for AbelianSchemesAndArithmeticModuli
  A6.5; Bombieri–Gubler for SubspaceTheorem §0.4.
- The manifest entries carry authors, title, year and a short version_note, added by hand in the
  family's wording, since the service's fetch leaves them out.

## Risks

- **R1. The filing's TateShafarevichFiniteness numbering (C2).** Every filed citation of
  TateShafarevichFiniteness §§1(e), 4, 5 names a section that does not exist. The notions the
  filing places there are this part's own. A design that keeps the filed "Owned elsewhere"
  sentence leaves twists and the classes without an owner. SmallSectionsOnAmbientAbelianVarietiesPartIV
  repeats the error.
- **R2. The suppliers are designs.** Parts I–IV, LocalDifferentsThroughEmbeddings I–II and
  EllipticCurveTorsorPoints are triaged designs, not on main and not yet in the merge order
  (PressureLawsAndTaggedPackets Part I is). The order must place them all before this roadmap,
  and this roadmap before SmallSectionsOnAmbientAbelianVarietiesPartIV. If
  SmallSectionsOnAmbientAbelianVarietiesPartIII takes the note of C4, it also comes after this
  roadmap. If the suppliers' designs renumber, follow their tables (C3).
- **R3. The general statements rest on suppliers' general statements.**
  - G1(ii)–(iv) need Part I's G3, whose status that design fixes. G1(i) needs nothing further.
  - G2 needs Part IV 2.7(d), and G3's 3.11(f) needs Part IV 2.7(e) (T1 given that design's addition
    (A4)).
  - Each has a stated fallback: G1(i) with the filed 4.14(c); 3.10(f) T2 as filed; 3.11(d) with
    the torus class as a hypothesis.
- **R4. The deep hypothesis stays.** Every headline about Ш is conditional on NoSimpleBad, whose
  only known proof is the collection's unrefereed one (Bridge.lean, six class arguments). G3 and
  G1 make it the only hypothesis. The design must not present the finiteness of Ш as proved here.
  The filed claims about the arena step and zeros of zeta functions must be checked or dropped (C6).
- **R5. (A1) placement.** (A1) needs chord_v, which AmbientAbelianVarietiesPartIII's addition A2 puts
  into HeightsRationalPointsAndObstructions §0.14a. A lane that applies (A1) before A2 defines
  chord_v in (A1) (C5). No route of this part depends on (A1).
- **R6. Homonyms and the swapped ids.** "Regular action", the pad e against the model map, g
  against g_X, and K against the complement (C8) would make statements ambiguous if kept as filed.
  The swap of filed §§9 and 10 (C1) must be applied in every citation inside the part.
- **R7. Four parts or five.** The triages of Parts I–IV describe a four-part family. Their designs
  should list this Part V in the family table. The report records the note.
- **R8. Sources.** The library and the manuscript are machine-written and unrefereed. Every
  statement is checked against the declarations, and no route depends on the manuscript.
