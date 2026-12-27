Verdict: part-ii
Name: PointInsertionForFlagsPartII
Base: PointInsertionForFlags
Owner: none

# Point insertion for flags, Part II: the system of labels of a desk over a graded weak curve; raw degrees and change of speed; semistable labels, alignments and tints; powers and product labels; modifications at a prime, twists and spans

Filed as board issue #46093. The filed text (`packages/PointInsertionForFlagsPartII/filed.md`) is
the specification, and the design reads all of it. This brief gives the verdict and binds the
design to the conventions C1–C10 and the general target G1 below. The report
(`reports/TARGET-PointInsertionForFlagsPartII.md`) records the searches and the checks of the
filed statements against their suppliers, the library files and the manuscript.

## Scope

The roadmap PointInsertionForFlags is filed as six parts, each its own board target:

| Part | Roadmap | Board | Relation to this part |
| --- | --- | --- | --- |
| I | PointInsertionForFlags | #46092, claimed (triage in progress, no brief yet) | the Base: the calculus of degrees of labelled subobjects in any hyperfinite length category, with systems of labels, bounded labels, twists, spans and biproduct labels as hypotheses |
| II | this roadmap | #46093 | the model of that calculus over a graded weak curve |
| III | PointInsertionForFlagsPartIII | #46194, available | consumer: §§1, 1(a), (b), (d), (e), 2(a), 3, 3(b), 6(e), (f) |
| IV | PointInsertionForFlagsPartIV | #46310, available | consumer: §§1(e), 5(c), 6(e), (f) |
| V | PointInsertionForFlagsPartV | #46406, available | consumer: §§1, 1(a), (e), 2(b), (c), 3, 3(b), 5, 5(c), 6(e), (f) |
| VI | PointInsertionForFlagsPartVI | #46660, available | cites nothing of this part in its filed text |

(The ids in the last column are those the sibling issues cite, read from their texts; see the
report.)

**Why `part-ii`.** The six targets share one Scope paragraph, and this one is the second part of it.
Part I states its calculus for every hyperfinite length category and takes as hypotheses exactly
what this part constructs for the labels of a desk:

- the system of labels of Part I §3 is §1(e) here;
- bounded labels (Part I §3(f)) come from §3(c);
- biproduct labels (Part I §11) from §5(c);
- twists (Part I §6) from §6(b), (f);
- spans (Part I §7) from §6(e).

So this part continues Part I in the same direction, starts where Part I stops (Part I has no
model), and imports Part I by name and section. It is "PointInsertionForFlags, Part II: the model
of the calculus over a graded weak curve". The Base is Part I even though Part I is still in
triage: the precedents are AnalyticRankFromPrimeSumsPartII and LiftedTorsionGridInterpolationPartII,
both `part-ii` on a Part I that had no brief or merge-order line yet.

**Not a merge.** I compared the target with every open target and design on the board, by object.
None plans the same theory:

- *Part I (#46092)* is the Base, not an overlap: it never constructs a label. Its filed Scope says
  that the model of its §§3–11 is Part II and that its §§3–11 use nothing of it.
- *Parts III–V* consume this part (table). Part V restates other library files of the same folder
  (Mill/Decode, Desk/Repair, Kite, Joint/Proxy, Joint/Refined); it only locates Joint/DeskPi, and it
  cites §5(c) here for the product label.
- *InternalWeakCurves (#43396)* and *InternalWeakCurvesPartII (#43399)* are suppliers. Part II's
  "modification" (its §4: a new weak curve built from covers and portals) is a different object
  from the modification of a label at one prime of §6 here. It is a homonym (C6).
- *SlopeLawsAndMaximisersPartII (#47117)* lists this part as a comparison consumer of its filed
  §§1(a), (b), 5(c). That is the comparison of §3(e), as filed.
- *CoherentArithmeticCategoriesPartII*'s brief compared this roadmap and recorded no overlap
  (labelled subobjects over weak curves, not bundles in a category with a degree).
- *SpecializationToCommonQuotients* (penalised degrees) compares with Part I's penalties, not with
  anything here.
- *PressureLawsAndTaggedPackets* (on main) has "desks", and RestrictionSpacesOfStations §§17–19 has
  "labels". Both are other objects (C6).

**Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states desks, labels made of a bundle with an automorphism, raw degrees of labels,
semistable (balanced) labels, alignments, tints, still automorphisms, product labels of a weak
curve, or modifications of a label at one prime. I searched by object and by the library's file
names; `MW/Desk` and `Joint/DeskPi` occur only in this target and, as a location, in Part V (report,
"Searches").

**What this part owns.** The six filed mathematical sections and the closing account. The order of
the sections is forced by their dependencies: §2 uses §1; §§3–4 use §§1–2; §6 uses §§1–4; §5 uses
§1 only. The layers are named by their mathematics:

- **Layer 1, desks and the system of labels of a desk (filed §§1–2).**
  - 1.1 (filed §1): desks, labels, products, dressed maps, raw degrees, degrees, flows; passing to
    the precision (a), dressed maps (b), flows (c), degrees (d); the system of labels of a desk,
    clause by clause against Part I §3 (headline (e)).
  - 1.2 (filed §2): bump, attainment and moderate cuts; len and δ̄; raw degrees, splitting, change of
    speed.
- **Layer 2, semistable labels, alignments and tints (filed §§3–4).**
  - 2.3 (filed §3): semistable labels of slope c; products; bounds; boundedness (Part I §3(f));
    attaining cuts; the comparison (e).
  - 2.4 (filed §4): alignments at a shift, tints, still automorphisms; the tint theorem (d).
- **Layer 3, powers and product labels over small index types (filed §5).**
  - 3.5: the power A^I with the identity automorphism, (a)–(b); the product label of a legal family
    as a biproduct label, and the systems of joins it gives (c).
- **Layer 4, modifications at a prime, twists and spans (filed §6).**
  - 4.6: fine scales, modifications at one prime, (a)–(f) (headlines (e) and (f)), and G1 as 4.6(g).
- **The manuscript's account (filed §7):** a closing section outside the layers (C1).

**Boundaries.**

- *Imported by name and section, never restated* (Suppliers; filed numbers here, the suppliers'
  README ids in C2): Part I §§1(a), (b), 3 (with (f) and (g)), 6, 7, 9(d), 11 (with (b));
  InternalWeakCurves §§1, 3, 4, 6–8, 11, 13, 14(b), 15(b), 16,
  17, 18(b), (d), 19, with its Conventions (the relations at a scale, roofs, compactness);
  HyperfiniteLengthCategories §§9–11; HyperfiniteLengthCategoriesPartII §§1, 2, 6(a), 7(c), (d),
  12(a), (b); HyperfiniteLengthCategoriesPartIII §§2(b), (c), 4, 8, 9, 10, 12, 13, 14(b), 15.
- *Not in this part* (as filed):
  - any construction of a desk, a semistable label, an alignment, a still automorphism or a
    modification for the weak curves of the proof: here they are hypotheses;
  - squares and cubes of twists (Part I §§7, 11 form them; the later parts use them);
  - flags and heights (the later parts).
- *Located, not restated:* the library files Square/WC/Reclip and Square/WC/Shrink, which
  InternalWeakCurves §§17 and 19 restate.

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Keep §§1–6 and every filed clause letter, with the minor id equal to the filed number:

    | filed | id | layer |
    | --- | --- | --- |
    | §1 | 1.1 | Layer 1, desks and the system of labels of a desk |
    | §2 | 1.2 | Layer 1 |
    | §3 | 2.3 | Layer 2, semistable labels, alignments and tints |
    | §4 | 2.4 | Layer 2 |
    | §5 | 3.5 | Layer 3, powers and product labels over small index types |
    | §6 | 4.6 | Layer 4, modifications at a prime, twists and spans |

  - The Conventions say once that filed §N(x) is clause (x) of section k.N. The siblings cite this
    part by filed numbers (Scope table), so these ids keep every citation valid.
  - New clauses take the next free letter: G1 is 4.6(g).
  - Filed §7 has no statement and no status. Its first paragraph becomes the README's closing
    section on the manuscript ("What the manuscript states"). Its second paragraph ("what applies
    this part") becomes the downstream-consumers paragraph, in prose only (C4).
- **C2, the suppliers' ids.**
  - *Part I*: cite it at the ids its brief or design assigns. Until then use the family's scheme,
    minor id = filed number, as Part I's siblings do. Part I §11(b) and §9(d) are the clauses that
    §§5(c) and 6(e) apply.
  - *InternalWeakCurves*: its brief (C1) fixes minor id = filed number: 1.1, 1.3, 1.4, 2.6, 2.7,
    2.8, 2.11, 3.13, 3.14(b), 3.15(b), 3.16, 3.17, 3.18(b), (d) and 4.19 for the filed §§1, 3, 4, 6,
    7, 8, 11, 13, 14(b), 15(b), 16, 17, 18(b), (d) and 19. The filed clause numbers inside §4
    ((7)–(15), (b)) and §19 ((a), (b), the clause pole(id) =ₐ_s 0 of a shrinking) are those of its
    filed text, which I checked (report).
  - *HyperfiniteLengthCategories I–III*: their accepted designs use minor id = filed number. So
    HLC I 4.9–4.11; HLC II 1.1, 1.2(c), (d), 2.6(a), 2.7(c), (d), 4.12(a), (b); HLC III 1.2(b), (c),
    2.4, 2.8, 3.9, 3.10, 3.12, 3.13, 3.14(b), 4.15.
  - *SlopeLawsAndMaximisersPartII*: its brief (C2) gives filed §1 → 1.1 and §5 → 3.5. So the filed
    "§§1(a), (b), 5(c)" are 1.1(a), (b) and 3.5(c).
  - *SlopesOfHermitianVectorBundles* is on main nested under RiemannHypothesisForDirichletLFunctions.
    Cite it at §§1.2, 2.1, 2.2, which I checked against its README.
  - A supplier that has no content pull request when the design is packaged is cited in the form
    the board's package stage asks for (the family's other packages: the name repeated before every
    id on *Needs:* lines).
- **C3, citations of the sources.**
  - *The manuscript* (OAI26BSD, M1, December 19 edition): cite it by printed number and printed
    page, never by the filed "l." numbers, which are lines of a text of the PDF and are not
    locators. Printed pages equal page positions:
    - §7.5.7 and Definition 7.39: p. 461;
    - Definitions 7.40 and 7.41, the twist formula for good cuts and its two-step argument: p. 462;
    - the paragraph on disjoint supports, its case of the primes 2 and 3 and its general case by
      approximation: p. 463.

    The manuscript's own reference inside the twist argument (its Proposition 7.7, the modification
    at q) may be named in the closing section if the design wants it; it is not needed.
  - *The formal library* (OAI26lib, commit 25d68c0): cite it by file and declaration name, never by
    line. The filed Source lines become these names, all checked (report):
    - 1.1: Desk/Frame (Desk, Label, Label.space, legal_mk, legal_hot, legal_a, legal_frame, product,
      legal_product, product_image, dress, dress_eq, dress_image, dress_pass, dress_stop, raw,
      legal_raw, Flow, slope, slope_nn, slope_high, scale_le, scale_eq, scale_split, scale_strip,
      Flow.comp, Flow.add, Flow.neg, structural, deg, legal_deg, deg_bot, lip, deg_prod, grade,
      book); Desk/Balance (len, delta, legal_len, legal_delta).
    - 1.2: Desk/Balance (len and delta laws, len_delta, len_tilt, bump, bump_nn, Reaches,
      delta_mul, reclip, recovery, raw_top, raw_bot, raw_prod, Flow.raw_grade, Flow.raw_image,
      raw_split); Desk/Align (Ok, ok_iff, ok_top, ok, not_ok).
    - 2.3: Desk/Balance (Balanced and its product, len_mod, upper_bump, bump, bound, raw_le, vol,
      recovery); Desk/Shrink (Balanced.solid).
    - 2.4: Desk/Align (Align, Align.symm, Align.trans, flow_align, Align.update, Balanced.align,
      Tint, Still, still_refl, Still.symm, one_way, Align.tint, Tint.symm, Tint.trans).
    - 3.5: Desk/Copy (copies, cost_copies, flow_copies); Joint/DeskPi (bp, legal_bp, biprod).
    - 4.6: Desk/Shrink (Enough, Belt, Belt.flow, shrink_ok, shrink_raw, Belt.align, anti,
      anti_leak, anti_fee, anti_pre, product_frame, anti_raw, seam, seam_eq, anti_inj, seam_len,
      seam_pre, anti_bound, tag, belt_crt, drop).
  - Library names are written in plain type, so that no gate reads them as pinned names. The
    library's `set_option synthInstance.maxSize` is not copied.
  - The manuscript and the library are machine-written and unrefereed. They are locators and
    comparisons, never route inputs.
- **C4, direction of supply.**
  - *Needs lines cite only:* earlier sections; Part I; InternalWeakCurves; HLC I–III; Mathlib and
    Tau Ceti.
  - *Never on a Needs line:* Parts III–VI, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing. The
    filed §7 paragraph on what applies this part stays prose.
  - *Comparisons only:* SlopeLawsAndMaximisersPartII, SlopesOfHermitianVectorBundles, the Tau Ceti
    declarations of C7, and the manuscript.
  - *Part I's pointers to this part stay prose in Part I.* Part I's Scope and closing section name
    the sections here that supply its hypotheses. If Part I's design turned them into *Needs:*
    entries, Part I ⇄ Part II would be a cycle. The report flags this for Part I's design.
  - *The rank distance δ.* Cite it as InternalWeakCurves 1.1 names it. That brief's C4 routes some
    clauses of δ (its laws, the contraction under maps) to VerticalFluxReduction §4(a)–(b). Where the
    design of InternalWeakCurves cites VFR for a clause that a route here uses, this part cites VFR
    §4(a) there too. VFR is in the merge order (position 628), before InternalWeakCurves would be.
- **C5, the standing hypotheses.**
  - Fixed in §§1–6, as filed: a scale G, length categories C and H at G (HLC III §4) with C
    compact, a roof t over G, and a graded weak curve W over (C, H, t).
  - "Compact" is as InternalWeakCurves' Conventions fix it: full stock
    (HyperfiniteLengthCategoriesPartV §14(c)). That brief's C5 records that
    RestrictionToSynchronizedIntervals §7(a) (filed numbering) names this class. This part cites
    the hypothesis through InternalWeakCurves and adds no supplier for it. Roofs are those of
    RestrictionSpacesOfStations §7(a), as InternalWeakCurves cites them.
  - The library declares desks and labels under these hypotheses as section variables. In the
    README they are hypotheses of the theorems. The design may state the definitions (desk, label,
    flow, raw degree, degree) for any weak curve where no route needs compactness or grading.
  - Legality: every statement of legality varies the object X too (filed §1), as Part I §3(2) asks.
- **C6, names.**
  - Keep the collection's words, each defined at first use as filed: desk, label, flow, raw degree,
    bump, attains, moderate for a label, semistable (the collection's word is balanced), alignment,
    tint, still, power, product label, fine scale, modification at a prime, antidiagonal.
  - The Conventions record these homonyms once:
    - desk and flow: the setups of desks in PressureLawsAndTaggedPackets §1.9 and the flows of its
      Layer 1, other objects;
    - label: the reduction data at labels of RestrictionSpacesOfStations §§17–19, another object
      (Part I's labels are the abstract notion of which these are the model);
    - modification: InternalWeakCurvesPartII §4 (the modification of a weak curve by covers),
      another object; the classical modification of a vector bundle at a point is the comparison of
      C7;
    - twist: Part I §6's twist of labels, against the twist of a Hermitian bundle by a line bundle
      (SlopesOfHermitianVectorBundles §2.1), a comparison;
    - span: Part I §7's span of labels, not a linear span;
    - bump, wear, fee, shrinking, pole, speed, fast: InternalWeakCurves' words, with that roadmap's
      own homonym list (its brief, C9).
  - Declarations of `Suggested.lean` take names that collide with no supplier name.
- **C7, the comparisons (filed §§3(e), 4, 6), checked at the pins.**
  - §3(e): `TauCeti.RankDegree`, `TauCeti.RankDegree.slope_le_iff`, `TauCeti.RankDegree.Semistable`
    and `TauCeti.RankDegree.Semistable.degree_sub_le` (TauCeti/Order/HarderNarasimhan/Basic.lean).
    They need a field with a linear order and `IsStrictOrderedRing`, as the residue field κ_r is.
    Also SlopeLawsAndMaximisersPartII 1.1(a), (b), 3.5(c) and its Conventions, and
    SlopesOfHermitianVectorBundles §§1.2, 2.1, 2.2.
  - §4: `TauCeti.RankDegree.shift`, `TauCeti.RankDegree.slope_shift_const` and
    `TauCeti.RankDegree.semistable_shift_const_iff` (TauCeti/Order/HarderNarasimhan/Shift.lean);
    SlopesOfHermitianVectorBundles §2.1 (twists by a Hermitian line bundle).
  - §6: `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_eq_add_eulerCharBelow_of_shortExact`
    and `…FixedRank.vectorBundleDegree_elementaryModification`
    (TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean), with the hypotheses as filed. The same file
    has `vectorBundleDegree_eq_add_eulerCharBelow_of_shortExact_of_isCurveOver` and
    `vectorBundleDegree_elementaryModification_of_isCurveOver`. On a proper integral curve these drop
    the cohomological hypotheses, so the design may prefer them. Also SlopesOfHermitianVectorBundles
    §1.2 (the slope of a full-rank submodule with the restricted metrics).
  - The filed descriptions of all these are correct (report). They are comparisons, never inputs.
- **C8, the general target G1** (principle 3; see Final targets): 4.6(g).
- **C9, statuses.**
  - Every section is "definitions; T1" as filed. Triage read every route against the supplier
    clauses it cites (report). The design keeps the filed routes and their displayed inequalities.
  - The statements without a library declaration are "written here", as filed: the general scale
    and the bound for arbitrary x in 1.1(a), the comparison 2.3(e), the comparisons of 2.4 and 4.6,
    the corollary 4.6(b), and G1.
- **C10, the acceptance test.**
  - *Not statable at the pins.* Every headline needs length categories, legal families, R_G, roofs
    and weak curves. These come from HLC I–III and InternalWeakCurves, none of them on main (the
    HLC parts are accepted board designs; InternalWeakCurves is held). The headlines also need Part I's
    systems of labels, twists and spans.
  - *Rule.* If those roadmaps' `Suggested` modules are on main when the design writes, state the
    headlines 1.1(e), 4.6(e), 4.6(f) and G1 against them, with `sorry`. If not, record them as not yet
    statable, with one Tau Ceti import and a `#check` of a comparison declaration, as the family's
    nothing-statable files do (for example `#check @TauCeti.RankDegree.Semistable`).
  - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The filed
statements are not repeated here. Locators: `filed §k(x)` is a section and clause of the filed text;
library locators are files of OAI26lib at commit 25d68c0 under RankCircuits/MW.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1, (a)–(e) | desks, labels, products, dressed maps, raw degree and degree, flows; passing to the precision; dressed maps; flows; degrees; **headline (e)**: the system of labels Sys(Θ) of a desk, clause by clause against Part I §3 | definitions; T1 | Desk/Frame, Desk/Balance |
| T2 | §2, (a)–(e) | bump, attainment, moderate cuts; len and δ̄; raw degrees at ⊥, ⊤, on products, along flows and images; change of speed; splitting; moderate cuts | definitions; T1 | Desk/Balance, Desk/Align |
| T3 | §3, (a)–(e) | semistable labels of slope c; products; bounds and bump =ₐ 0; boundedness in Sys(Θ); attaining cuts; the comparison with the owners' notions | definition; T1 | Desk/Balance, Desk/Shrink |
| T4 | §4, (a)–(e) | alignments, tints, still automorphisms; inverse and composite alignments; semistability along an alignment; the tint theorem (d); inverse and composite tints | definitions; T1 | Desk/Align |
| T5 | §5, (a)–(c) | the power A^I and its degree at ⊤; flows out of a power; the product label of a legal family is a biproduct label (Part I §11), with its systems of joins | definitions; T1 | Desk/Copy, Joint/DeskPi |
| T6 | §6, (a)–(f) | fine scales, modifications at one prime; flow, raw degree and alignment of a modification; corollary (b): semistability, tint and twist Tw(A, B; p); the antidiagonal and fees; the degree bound for the antidiagonal; **headline (e)**: two modifications at different primes and one fine scale span A; **headline (f)**: a semistable A that is a tint of B with id a flow from B to A is a twist of B | definitions; T1 | Desk/Shrink |
| — | §7 | the manuscript's account (M1 §7.5.7, pp. 461–463) and what applies this part | comparison | none |

Triage checked the filed mathematics clause by clause against the cited supplier clauses and the
library declarations (report, "Checks"). Where the report found a slip, it says so. It found none
that changes a statement.

### The general statement beside the filed ones (principle 3)

- **G1 (4.6(g)), modifications away from disjoint sets of primes, at any two fine scales.**
  - *Definition.* For a set P of internal primes, B is a *modification of A away from P*, of size
    p, at the scale s, through i, if clauses (1)–(3), (4)(i) and (4)(iii) of the filed definition
    hold and (4)(ii′) holds: i_w is surjective for every w ∈ pays outside P. A modification at v is a
    modification away from {v}.
  - *Statement.*
    - (i) Filed (a) and (b) hold for every modification away from any P.
    - (ii) Let A be semistable of slope c. Let B be a modification of A away from P, of size p, at a
      fine scale s, through i. Let B′ be a modification of A away from P′, of size q, at a fine scale
      s′, through j. Suppose no prime of pays lies in both P and P′. Then the two inequalities of (d)
      hold for B and B′, and B and B′ span A in Sys(Θ): ⟨A, ⊤⟩ ≤ ⟨B, ⊤⟩ ⊔ ⟨B′, ⊤⟩.
  - *Route* (T1).
    - (i) The routes of (a) and (b) never use (4)(ii).
    - (ii) Scales are linearly ordered (HLC II 1.2(c), filed §2(c)). Let s″ be the smaller of s and
      s′; it is s or s′, so it is fine. A shrinking at a scale is one at every smaller scale
      (InternalWeakCurves 4.19(a), filed §19(a)), and the other clauses do not involve the scale. So
      B and B′ are modifications at s″, and a_B × a_B′ shrinks a_A × a_A through i × j at s″ (the
      product clause of the same item).
    - At every w ∈ pays, i_w or j_w is surjective: w lies outside P or outside P′. This is the
      hypothesis of the fee inequality of (c).
    - The routes of (d) and (e) then go through word for word. Their only use of v ≠ w is to give
      this surjectivity.
  - *Why it is the general form.* The filed (d)–(e) are its case P = {v}, P′ = {w}, v ≠ w,
    s = s′. The manuscript's own argument is for disjoint supports: two at a time, the primes 2 and 3
    first and general disjoint divisors after (M1 §7.5.7, the paragraph on disjoint supports,
    p. 463). The fee inequality of filed (c) is already stated for maps of which one is surjective at
    each prime. The library's Belt fixes one prime.
  - *Status.* A final target beside (d)–(e), which stay as filed.
- **Nothing else is a special case** of a statement the sources support. §§1–4 hold for every
  desk on every graded weak curve over a compact C. §5 holds for every internal type of the lowest
  level that is small at G and at r_t (the smallness at r is used only to sum the errors of
  precision r, as filed). A hyperfinite family of modifications with pairwise disjoint supports
  (the manuscript's "internal moderate list") would need a notion of a family spanning a label.
  Part I does not have one, and nothing here asks for it.

## Suppliers

**The Base.**

- **PointInsertionForFlags** (Part I; board #46092, triage in progress on another worker, no brief
  yet): §1(a) (the relations at r, ρ(r), P_r, m_r, κ_r), §1(b) (types small at r and sums over
  them), §3 (systems of labels, clauses (1)–(11), len, leak, γ; (f) bounded cuts and labels; (g) the
  comparison), §6 (twists Tw(a, b; p), clauses (1)–(5)), §7 (spans), §9(d) (the antidiagonal
  criterion for a span), §11 (biproduct labels; (b) the systems of joins they give; the comparison
  with Mathlib's `CategoryTheory.Limits.Bicone`). I read each of these in Part I's filed text
  (report). Part I's filed suppliers (InternalWeakCurves §§1, 21, HLC I–III,
  ValuationsOfOrderedFields, SpecializationToCommonQuotients I–II, RestrictionSpacesOfStations
  II–III) do not name this part, so there is no cycle.

**On the board, earlier in the supply direction.**

- **InternalWeakCurves** (design #43396, held by the operator, not in the merge order; brief at
  `packages/InternalWeakCurves/target.md`): 1.1 (δ, stop, pass; (a), (d)), 1.3 (weak curves,
  bundles), 1.4 (soundness: arrow clauses (7)–(15), consequences (a)–(b)), 2.6 (speeds, d, vol,
  pole, best subobjects; (a)–(c)), 2.7 (the Lipschitz bound), 2.8 (sizes; (a), (b)), 2.11 (small
  products), 3.13 (grading), 3.14(b) (products of degrees), 3.15(b) (grading of general maps with
  the pole), 3.16 (the calculus of poles; (a), (d), (e)), 3.17 (bump and change of speed; (a), (b)),
  3.18(b), (d) (degrees and poles over small products), 4.19 (wear, fee, shrinking; (a), (b)), with
  its Conventions (relations at a scale, roofs, compactness). I checked every clause cited here
  against its filed text (report). Its brief lists no PointInsertionForFlags part, so there is no
  cycle.
- **HyperfiniteLengthCategories** (accepted design, merge-order position 530): 4.9–4.11 (laws,
  legality on internal types, closure rules).
- **HyperfiniteLengthCategoriesPartII** (accepted design, merge-order position 528): 1.1 (≼, ≺,
  ≤ₐ, =ₐ at a scale), 1.2(c), (d) (order of scales; moderate and tiny), 2.6(a) (R_G), 2.7(c), (d)
  (legal maps of R_G; small types), 4.12(a), (b) (light sets; residue sums and their homogeneity).
- **HyperfiniteLengthCategoriesPartIII** (accepted design, merge-order position 531): 1.2(b), (c)
  (coherent knobs, signatures: legal structural arrows), 2.4 (length categories at G), 2.8
  (leakage), 3.9 (objects, subobjects, dim), 3.10 (binary products), 3.12 (maps, images,
  preimages, rank and nullity, D(f(U), V) = D(U, f⁻¹V)), 3.13 (injective, surjective and bijective
  maps), 3.14(b) (leakage of subobjects), 4.15 (hyperfinite products, Πf, block, diag; (c), (e),
  (f)).
- *Transitively, through these:*
  - ValuationsOfOrderedFields (merge-order position 527): P_r, m_r and κ_r, through Part I §1(a);
  - HyperfiniteLengthCategoriesPartV §14(c) (position 533): compactness, through InternalWeakCurves'
    Conventions;
  - RestrictionSpacesOfStations §7(a) (position 625): roofs, through InternalWeakCurves;
  - VerticalFluxReduction §4(a)–(b) (position 628): δ (C4).

**Comparisons only (C4, C7).**

- SlopeLawsAndMaximisersPartII (design #47117): Conventions, 1.1(a), (b), 3.5(c).
- RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles (on main): §§1.2, 2.1, 2.2.
- Tau Ceti: the declarations of C7. Mathlib: `CategoryTheory.Limits.Bicone`, through Part I §11.

**Additions to suppliers.** The filing asks no supplier for an addition, and none is needed. Every
cited clause is stated where the filing says it is (report, "Checks of the cited clauses").

## Consumers

- **PointInsertionForFlagsPartIII** (#46194): 1.1, 1.1(a), (b), (d), (e), 1.2(a), 2.3, 2.3(b), and
  4.6(e), (f) as headlines. Its §6, the levy of a label in unit length, is formed over a desk of this
  part.
- **PointInsertionForFlagsPartIV** (#46310): 1.1(e), 3.5(c); 4.6(e), (f).
- **PointInsertionForFlagsPartV** (#46406): 1.1, 1.1(a), (e), 1.2(b), (c), 2.3, 2.3(b), 3.5,
  3.5(c); 4.6(e), (f).
- **The part on adelic divisors** (filed §7 here: it constructs a desk, a semistable label and
  modifications, and applies 1.1(c), (e), 2.4, 4.6(a), (e), (f)), and **the last part** (applies
  3.5 with 3.5(a), (b)). The filed PointInsertionForFlagsPartVI (#46660) does not yet cite this
  part. The remaining parts of the Scope have no board issue yet.
- End goals named only, as filed: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing. The filing
  says that the roadmap's two height inequalities feed the calibration of shifted heights. The
  board targets CalibrationOfShiftedHeight (#46787) and its Part II (#47029) do not cite any
  PointInsertionForFlags part in their filed texts, so no consumer is recorded there.

## Sources

- **OAI26BSD**: OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1), repository openai/math at commit
  25d68c0, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026,
  paper.pdf. Licence class author-page (the repository is the authors' own; Apache 2.0). Certified
  in `packages/PointInsertionForFlagsPartII/sources.toml`. Locators (printed pages, which equal page
  positions):
  - §7.5.7, pp. 461–463;
  - Definition 7.39, p. 461;
  - Definitions 7.40 and 7.41 and the twist formula with its argument, p. 462;
  - the paragraph on disjoint supports, p. 463.

  Not peer reviewed; used for the closing comparison and for G1's provenance only.
- **OAI26lib**: the formal library in the same repository, lean/OAI/NumberTheory/RankCircuits.
  - Restated: MW/Desk/Frame, MW/Desk/Balance, MW/Desk/Align, MW/Desk/Copy, MW/Desk/Shrink,
    MW/Joint/DeskPi.
  - Located only: Square/WC/Reclip and Square/WC/Shrink (InternalWeakCurves §§17, 19 restate them).

  Licence class author-page; certified (same manifest). All eight files are in the worker's sources
  cache. None of them contains `sorry` or `axiom`. Machine-written, not refereed.
- **The Tau Ceti library** at the pin: TauCeti/Order/HarderNarasimhan/Basic.lean and Shift.lean,
  TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean (C7).
- **Roadmaps**: as under Suppliers and Comparisons.
- No book or paper is cited, as filed. No text was missing, so the job has no
  `needs-references.toml`.

## Risks

- **R1, suppliers not on main.**
  - InternalWeakCurves, the main supplier, is a design **held by the operator**: its issue says that
    the family is being re-planned to follow the collection's December 25 proof. Its ids (C2) are
    those of its brief, and a re-plan could renumber them. The design of this part must read
    InternalWeakCurves' design, or its brief, at the time it writes. It must re-check C2's ids there.
    It must not restate any weak-curve clause.
  - HLC I–III are accepted designs (merge order 528–531) without content on main.
  - Part I is in triage.
  - Consequences: no headline is statable at the pins (C10); section checks will refuse the
    suppliers' ids until those roadmaps have content pull requests (C2, last item).
- **R2, the edition.** Filed against the December 19 edition of M1 and the library at commit 25d68c0.
  The hold on InternalWeakCurves mentions a re-plan onto a later edition for the abelian-variety
  family. If this family is re-planned too, the MW/Desk files may move. The manifest pins the
  commit, so the locators stay valid for that commit.
- **R3, a cycle with Part I.** Part I's filed text points forward to this part in its Scope and its
  closing section. Those pointers must stay prose in Part I (C4); this brief and its report flag it.
- **R4, the comparison 2.3(e) is long.** It is "written here" and has no declaration. The design
  must keep its claims exact. The comparison with `TauCeti.RankDegree` needs a strictly monotone
  ℕ-valued rank whose image in κ_r is [len]; the data of a semistable label do not give one. It is
  not a route input of anything here or downstream.
- **R5, unrefereed sources.** The manuscript and the library are machine-written and unrefereed.
  Triage checked every filed route independently against the suppliers (report). The library has a
  declaration for every filed statement that has a Source line, and these eight files contain no
  `sorry` or `axiom`. Nothing was built, so their imports were not checked. The library is never a
  route input.
