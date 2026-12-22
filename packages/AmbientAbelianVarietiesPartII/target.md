Verdict: part-ii
Name: AmbientAbelianVarietiesPartII
Base: AmbientAbelianVarieties
Owner: none

# Ambient abelian varieties, Part II: lines with sections and classes, the cube law, standard embeddings and the re-embedding kit

Filed as board issue #42678. The design reads the whole filed text in
`packages/AmbientAbelianVarietiesPartII/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C6 and the general statement G1 below. The report
(`reports/TARGET-AmbientAbelianVarietiesPartII.md`) records the searches, the checks of the filed
statements against the formal library, the manuscript and the pinned libraries, and the consumer
census.

The most important items:
- **G1.** The Remark of filed §1 (the point-set Picard group is the Picard group of the reduced
  projective scheme) becomes a stated comparison, new 4.2d: an isomorphism from Pic(X) to Tau Ceti's
  `TauCeti.AlgebraicGeometry.LineBundleClass` of the reduced closed subscheme, built from Tau
  Ceti's unit cocycles. It is the bridge that makes this part's lines the library's line bundles,
  and it turns the "Classical meaning" paragraph of §3 into precise comparisons.
- **(A2).** The addition the filing asks of HeightsRationalPointsAndObstructions (§0.25, the
  classical form: multiplication by every n by forms of degree n², the sum–difference map by forms
  of degree 2, uniqueness and equivariance of the rigidified isomorphisms). Searched by object: no
  roadmap states it. §0.25 has the case n = 2 (and 2^l), §5.9d presentations of degree O(n²) with
  height bounds, and AbelianSchemesAndArithmeticModuli §A1.5 the isomorphisms themselves; these are
  cited, and the whole statement is recorded as the addition (Suppliers).
- **C3.** The three classes close: CubeLaw by the term cubeLaw (no class argument), standard
  given CubeLaw, ReembedKit by reembedKit given the conclusion of standard. So the family's headline
  of this part, 5.5(c), is a closed theorem: every ambient abelian variety has a standard
  re-embedding compatible with conjugation. The design states it in that closed form beside the
  filed class form.

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | AmbientAbelianVarieties | #42677 | target, claimed; no triage file yet |
| II | this roadmap | #42678 | this triage |
| III | AmbientAbelianVarietiesPartIII | #42679 | target, available |
| IV | AmbientAbelianVarietiesPartIV | #42680 | target, available |

**Why `part-ii`.** The filing describes a four-part roadmap whose Part I is AmbientAbelianVarieties,
with Layers 1–3 in Part I and Layers 4–5 here. This part is built on Part I's objects throughout:
projective sets, forms and the Zariski topology (its Notation, §1), regularity at a point and
regular maps (§2), Segre products and closed subsets (§3), the base-point lemma and saturation (§4),
the Noetherian topology, minors, closed projections, irreducible products and constants (§5),
ambient abelian varieties with conjugation (§6) and equivariant representatives (§7(b)). Part I
does not use this part: it names Part II §5(c) only in the family's list of headlines. Parts III and
IV consume it. So this part continues the base in its own direction of supply. It is not a merge:
the filer split the material where the dependencies split it, and each part has its own subject.

**No merge, not a duplicate.** I compared the target with every open target and design on the board,
with main and the open roadmap pull requests (index of 2026-12-22), and with the pinned Mathlib and
Tau Ceti, by object. The report has the detail.
- *AmbientAbelianVarieties* I, III, IV (#42677, #42679, #42680): projective sets and the projective
  model (I), chordal distances, weights, heights and the shift law (III), arcs, discs and the torus
  classes (IV). None states lines, sections, classes, the cube law, law data or re-embedding; III
  and IV cite them from here. No overlap.
- *ArcsAndDiscsOnAmbientAbelianVarieties* I–III (#42717–#42719): their Part II §8 extends ν_n and π
  to infinitesimal points (OAI26lib Inf/Standard.lean) and cites this part's §4(b) for the law
  data. A consumer, not a second owner.
- *SmallSectionsOnAmbientAbelianVarieties* I–III (#42739–#42741): uniform base-point-free generation
  of forms (its Part I §3) is about forms, not lines; Part III cites §4(b). No overlap.
- *TorsorPointsAndPairingIncrementsForTateShafarevichClasses* (accepted package): it declines to
  plan the collection's ambient model and names law data and the re-embedding class only as
  background. No overlap; see risk R2.
- *Tree and libraries.* Mathlib has `CommRing.Pic`; Tau Ceti has `LineBundleClass` (the Picard
  group of a scheme), the relative Picard functors and gluing of line bundles from unit cocycles.
  On main, JacobianChallenge §E.1 (the cube over a field), AbelianSchemesAndArithmeticModuli
  §§A1.4–A1.5 (seesaw, cube and multiplication pullbacks for abelian schemes) and
  ComplexComparisonPartII §C3.2d.3 (separated Picard spaces) own the scheme forms of §§3–4(a).
  Nothing states lines as classes of frames on a projective set over ℂ, the point-set cube law,
  law data with polynomial presentations, or a re-embedding to a standard variety.

## Scope

**What this part owns.** Two layers as filed, the comparison with the manuscript, and G1. X is a
projective set of Part I throughout, an ambient abelian variety where said.

1. *Layer 4, lines* (filed §§1–2):
   - §1: lines on X as compatible classes of frames, regularity for a line, frames, equality of
     lines by common frames, patching; the global sections Γ(L) and their products, supports and
     density; units; Pic(X) and cls;
   - §2: the hyperplane line O(1) and regularity for its powers, fullness and saturation, pullback
     along maps with its laws and presentations as sections, Segre products, slices and closed
     subsets;
   - G1 (4.2d): lines and Pic(X) against the line bundles of the reduced scheme.
2. *Layer 5, the classes and their terms* (filed §§3–5):
   - §3: the class CubeLaw (closedness, seesaw, cube, for irreducible projective sets) and the term
     cubeLaw, with no class argument;
   - §4: quadraticity of symmetric classes under CubeLaw, law data and validity, standard
     varieties, and the term standard (full with symmetric O(1) gives standard, given CubeLaw),
     with its converse;
   - §5: the re-embedding X′ by the coordinates of (x, −x), its iteration to a variety saturated in
     every degree with symmetric O(1), the class ReembedKit and the term reembedKit, and the
     closed headline.
3. *Relation to the manuscript* (filed §6), one line per difference.

**Boundaries.**
- *Part I* owns projective sets, forms, I(X), the Zariski topology, regularity and regular maps,
  presentations, the Segre product, closed subsets, the base-point lemma, saturation, minors,
  closed projections, irreducibility of products, constants, ambient abelian varieties, act_g,
  stability, "defined over F", rationality, gal_g, the representatives P_d (§7(b)), and the
  addition (A1) to SchemeAndStackFoundations §0.3 that identifies projective sets with the closed
  points of closed subschemes of projective space.
- *LocalDifferentsThroughEmbeddings* owns Amb, AutC, "g fixes K" and §1(d) (its 1.1(d) in that
  design, Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`).
- *The scheme forms* stay with their owners and are cited, never restated: the cube over a field
  (JacobianChallenge §E.1), the seesaw and the cube for abelian schemes with multiplication
  pullbacks (AbelianSchemesAndArithmeticModuli §§A1.4–A1.5), separatedness of Picard spaces
  (ComplexComparisonPartII §C3.2d.3), quartic duplication (HeightsRationalPointsAndObstructions
  §0.25). The addition (A2) goes to HeightsRationalPointsAndObstructions, written by a package lane.
- *Not here:* the chordal distances, weights, heights and the shift law (Part III), arcs and discs
  (Part IV and ArcsAndDiscs), forms of high degree (SmallSections), the infinitesimal law data
  (ArcsAndDiscsOnAmbientAbelianVarietiesPartII §8).

### Conventions (binding on the design)

- **C1, section ids.** Consumers cite filed ids: Part III cites §§1–4, among them §1(b), §2(a),
  §2(b)–(c), §3, §4(b), §4(c); Part IV cites §§3–4; ArcsAndDiscs I–III cite §4, §4(b), §4(c);
  SmallSectionsOnAmbientAbelianVarietiesPartIII cites §4(b); Parts I, III and IV name §5(c) in the
  family's list of headlines. No filed id may move.
  - Use the filed § number as the minor id, as the family's other triages do
    (LocalDifferentsThroughEmbeddings C1, EllipticCurveTorsorPointsPartIII C1): Layer 4 is 4.1–4.2
    and Layer 5 is 5.3–5.5. Clause letters and the numbered fields (1)–(3) of §3 stay as filed.
    The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n.
  - New items take suffixed ids or new clause letters: 4.2d (G1); 5.3a, 5.3b, 5.3c for the three
    route lemmas of §3 (generation, rigidity, extension; C3); 5.5(d), the closed headline (C3).
  - Filed §6 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
  - Cite Part I by its filed ids ("Part I §5(g)" = AmbientAbelianVarieties §5(g)) and follow its
    design's table if it renumbers.
- **C2, citations of the sources.**
  - M2 is OAI26TSF. Cite it by printed number and page, checked against the PDF (report): Lemma 1.3
    (p. 3); §2, which opens on p. 16 and fixes the projectively normal embeddings by large powers of
    Θ on p. 17; Definition 2.9 and the paragraph after it on the theorem of the cube (p. 22). The
    line numbers of the manuscript's text that the filing gives in §6 never appear. M2 is a
    comparison only (filed §6), never a route input.
  - The formal library is OAI26lib. Cite it by path and declaration name, never by line; the filed
    "File.lean:a–b" ranges become names. Every name on a filed Source line was found at its filed
    line at commit 25d68c0 (report). Unbackticked in prose, for instance Line/Core.lean (Line, RegAt,
    exists_frame, exists_line), Line/Sections.lean (Γ, Unit, Pic, cls, exists_unit), Line/Basic.lean
    (hyper, Full.Γ_eq), Line/Pull.lean (pull, Full.presents_iff), Line/CubeLaw.lean (CubeLaw),
    Line/Cube.lean (cubeLaw), Line/Quadratic.lean (cls_parallelogram, cls_zsmul), Line/Standard.lean
    (LawData, LawData.Valid, Standard, normer, para, mulPoly, dup, addPoly), Line/StandardProof.lean
    (standard), Line/StandardLine.lean (symmetric, the converse of §4(c)), Line/Reembed.lean
    (ReembedKit), Line/ReembedProof.lean (reembed_negPerm, reembedKit), Finiteness.lean
    (afterBaseChange, where cubeLaw is a local instance and ReembedKit is reembedKit applied to
    standard).
- **C3, statuses and class arguments.**
  - Keep the filed status words: every lettered or numbered statement of §§1–5 restates a
    declaration proved in the collection's Lean development, and its written route is T1. G1 is
    written here (no declaration) and is T1 with the route below.
  - Name each class argument with its term, as filed: CubeLaw (no class argument; closed by
    cubeLaw), standard (class argument CubeLaw), reembedKit (explicit hypothesis: the conclusion of
    standard for every X). Add, as 5.5(d), the closed headline: for every ambient abelian variety X
    there are a standard Y and e as in 5.5(c), with no class argument and no hypothesis (route:
    reembedKit applied to standard with cubeLaw as the instance, as Finiteness.lean does). Keep the
    filed class form 5.5(c).
  - The route of §3 passes through three lemmas with declarations of their own. State them as
    5.3a, generation: for a line M on X, finitely many sections of O(1)^n·M without common zero for
    all large n (Line/Clearing.lean eventually_generated, eventually_finite_generators); 5.3b,
    rigidity (R1)–(R2) (Line/FiberTests.lean isOpen_detects, regular_of_detects); 5.3c, extension
    (Line/Interpolation.lean extend_column). Each T1 with the filed route; the fields (1) and (2) of
    CubeLaw are Line/Seesaw.lean isClosed_trivial and trivial_of_rows.
  - The "Classical meaning" paragraph of §3 and the comparisons of §4 stay comparisons, never route
    inputs. With G1 they become exact (G1, last item).
- **C4, direction of supply.**
  - Suppliers, all earlier in the order: AmbientAbelianVarieties (Part I, the base);
    LocalDifferentsThroughEmbeddings (Part I only, §1(d)); on main SchemeAndStackFoundations §0.3
    (with Part I's addition (A1)), HeightsRationalPointsAndObstructions §0.25 (with (A2)),
    AbelianSchemesAndArithmeticModuli §§A1.4–A1.5, JacobianChallenge §E.1, ComplexComparisonPartII
    §C3.2d.3.
  - The roadmaps on main enter through comparisons and through (A2) only; no route of §§1–5 uses
    them. A2's own route uses AbelianSchemesAndArithmeticModuli §A1.5, earlier than
    HeightsRationalPointsAndObstructions in the order and already cited by its §§0.23 and 0.25 for
    the cube, so the addition makes no cycle.
  - No Needs line names a consumer. The family's list of headlines (Scope) names Parts I, III and IV
    in prose only.
- **C5, names.** Record each homonym once, at first use:
  - "line": a compatible family of frame classes on a projective set (§1(a)), not a line in
    projective space and not a scheme's line bundle (G1 compares the two);
  - "frame" (§1(a)), not Tau Ceti's frame torsors of a sheaf (LineBundle/FrameTorsor.lean);
  - "unit" of a line: a nowhere-zero section (§1(b)), not a unit of a ring;
  - Pic(X) and cls (§1(c)), beside Mathlib's `CommRing.Pic` and Tau Ceti's `LineBundleClass`;
  - Γ(L) (§1(b)), beside Mathlib's notation Γ(X, U) for sections of a scheme;
  - O(1), the Lean's hyper (§2(a)); "full" (§2(a)), the saturation of the section ring, which the
    Lean calls the form of projective normality, not normality of X;
  - π (para, §4(b)), not the circle constant and not a projection (projections are pr₁, pr₂);
    ν_n (normer); D_i (dup) the quartic duplication forms of §4(b), whose classical form is
    HeightsRationalPointsAndObstructions §0.25;
  - "the cube law" (the class of §3) and "the theorem of the cube" (JacobianChallenge §E.1,
    AbelianSchemesAndArithmeticModuli §A1.5 `relativeCube`);
  - "standard" (§4(b): full with valid law data), not a standard basis or standard chart;
  - "re-embedding" (§5(b)), not a Veronese re-embedding: X′ uses the coordinates of (x, −x).
- **C6, the acceptance test.**
  - Suggested.lean states, with `sorry`: the closed headline 5.5(d) and the class form 5.5(c)
    (reembedKit); cubeLaw : CubeLaw (5.3); standard (5.4(c)) and its converse; cls_parallelogram and
    cls_zsmul (5.4(a)); a sample of 4.1 (the group of lines, Γ, Pic, cls_eq_one_iff) and of 4.2
    (Full.Γ_eq, Full.presents_iff); and G1's isomorphism 4.2d(ii).
  - None of the objects of Part I or of this part is in Mathlib or Tau Ceti. The file restates, as
    simple definitions with their laws as fields: projective sets, forms, the topology, regularity,
    regular maps and presentations, Segre products, ambient abelian varieties, act_g and stability
    (following Part I's Suggested.lean where its design exists, so that the definitions agree);
    lines, regularity for a line, Γ, units, Pic, cls, Full, LawData, LawData.Valid, Standard,
    CubeLaw, ReembedKit.
  - No sorry'd data. The Lean defines O(1) and the pullback by a choice from existence theorems
    (Line/Basic.lean exists_hyper, Line/Pull.lean exists_pull). Suggested.lean must not define them
    from a `sorry`'d existence proof. Either prove those existence statements in the file, or state
    them as relations (a line M is O(1) if every coordinate function is a section of M; a line M is
    a pullback of L along φ if t∘φ is a frame of M at x whenever t is a frame of L at φ(x)), with the
    existence and uniqueness as `sorry`'d theorems, and phrase CubeLaw, Standard's symmetry
    hypothesis and ReembedKit through them. By uniqueness the relational statements are equivalent
    to the Lean's.
  - G1 is stated with Tau Ceti's projective space Proj Sym_ℂ(ι → ℂ) (`TauCeti.projCoord`), a closed
    immersion from a reduced scheme (`AlgebraicGeometry.IsReduced`), Part I's (A1) projective set of
    its closed points, and `TauCeti.AlgebraicGeometry.LineBundleClass`. If Part I's design does not
    construct that projective set as data, state G1 for a projective set X and a bijection from the
    closed points of Z onto X with (A1)(i)–(iii) as hypotheses.
  - Add Checks the filing lacks, for instance:
    - on ℙ¹, Pic is ℤ generated by cls O(1), and G1 sends it to the class of O(1);
    - lines against classes: let E ⊂ ℙ² be a smooth Weierstrass cubic, coordinates ordered
      (X, Y, Z). Negation acts on normalised coordinates by coord(−x) = ε(x)·(coord_X, −coord_Y,
      coord_Z)(x), with ε(x) = −1 exactly at the points led by Y (the origin and the points with
      X = 0 ≠ Y) and 1 elsewhere. So [−1]*O(1) ≠ O(1) as lines, while cls([−1]*O(1)) = cls(O(1)).
      E is full (a plane cubic is projectively normal, read through G1), so 5.4(c) makes it
      standard. With M_(−1) = (−X, Y, −Z), ν_(−1) = −ε: 1 at the points led by Y, the origin among
      them, and −1 elsewhere, a unit of a line of class 1 that is not constant;
    - on X = ℙ⁰ the law data are ν_n = 1 and π = 1.

### General statement (binding)

- **G1. Lines are the line bundles of the reduced scheme (new 4.2d, T1).** Let ι be a finite
  ordered set, Z a reduced closed subscheme of ℙ(ℂ^ι) = Proj Sym_ℂ(ι → ℂ), and X the projective set
  of its closed points given by Part I's addition (A1) to SchemeAndStackFoundations §0.3 (every
  projective set arises so, from the vanishing ideal I(X), which is radical).
  - (i) Regular functions. For every open V of Z, restriction to closed points identifies O_Z(V)
    with the ring of functions on the corresponding open set of X that are regular (Part I §2(a)) at
    every point. The opens correspond by (A1)(iii).
  - (ii) Pic. There is a group isomorphism λ from Pic(X) onto `LineBundleClass Z`. It sends cls(L)
    to the class of the invertible sheaf whose sections over V are the functions regular for L at
    every point of V. Under it Γ(L) is the space of global sections of that sheaf, and cls(O(1)^d)
    goes to the class of the restriction of O(d).
  - (iii) Functoriality. For a morphism f : Z → W of such subschemes, with φ the regular map it
    induces (Part I (A1)(v)), λ(cls φ*M) = f*λ(cls M). On Segre products ((A1)(iv)) λ takes
    pr₁*L·pr₂*M to the external product.
  - Route. (i) A section over a basic open D₊(h) ∩ Z is a/h^r with a a form, which is regular in
    Part I's sense by the criterion of Part I §2(a). Conversely a function regular at every point is
    locally a/g with g(x) ≠ 0, and these local sections agree on overlaps because Z is reduced and
    its closed points are dense in every closed subset (Mathlib `closure_closedPoints`,
    `AlgebraicGeometry.pointEquivClosedPoint`), so they glue. (ii) Frames t_a of L on a finite
    open cover (Part I §5(a)) give the regular units t_a/t_b on overlaps, a unit cocycle by (i);
    Tau Ceti `TauCeti.AlgebraicGeometry.UnitCocycle.ofOpens` and
    `UnitCocycle.exists_isInvertible_iso_twist` glue it to an invertible sheaf, whose class does not
    depend on the choices. A line with trivial image has a cocycle that is a coboundary; adjusting
    the frames gives a nowhere-zero section, a unit (§1(c)). For surjectivity, an invertible sheaf
    on Z is trivial on a finite open cover with cocycle g_ab. Put t_b(x) = g_(b,a(x))(x) on U_b, with
    a(x) the first index whose open contains x, and 1 elsewhere; then t_b/t_c = g_bc on overlaps,
    and §1(a)'s patching gives a line. The sheaf of nowhere-zero functions is flasque, which is what
    this choice uses. The coordinate frames coord_i on D₊(x_i) give the cocycle x_i/x_j of O(1).
    (iii) Pull the frames back.
  - Consequences, as Compare lines (not routes): through (ii)–(iii) and (A1)(iv), field (3) of
    CubeLaw is JacobianChallenge §E.1 for integral projective varieties over ℂ, where §E.1 needs the
    third factor only connected. Field (2) is AbelianSchemesAndArithmeticModuli §A1.4 for
    X × Y → Y with the section y ↦ (x₀, y): its hypothesis on every geometric fibre follows from
    the closed fibres, because the trivial locus is closed (field (1), or ComplexComparisonPartII
    §C3.2d.3) and the closed points of Y are dense. 5.4(a) is the class form of
    AbelianSchemesAndArithmeticModuli §A1.5 for symmetric L. The Remark of filed §1 then points to
    4.2d.
  - Coordination: G1 needs Part I's (A1)(iii)–(v) as filed. If Part I's design states the
    regular-function comparison (i) itself, cite it there.

## Final targets

All as filed (whole statements in `filed.md`) at the declarations of OAI26lib named in C2, with
the ids of C1.

**Layer 4 (filed §§1–2).**

- **4.1** Lines, sections, units and classes: (a) lines as compatible frame classes, a commutative
  group; regularity for a line, frames, the local rules, equality by common frames, patching;
  (b) Γ(L), products, open supports, density, nonzero products on irreducible X, units and the
  bijection Γ(M) → Γ(L) by a unit of L/M; (c) Pic(X), cls(L) = 1 iff L has a unit (normalised at a
  point), cls(L) = cls(M) iff L/M has a unit. Remark (argued here) pointing to 4.2d. T1.
- **4.2** (a) O(1), the unique line with every coordinate a section; regularity for O(1)^d through
  coord_i^d; forms_d ⊆ Γ(O(1)^d); completion; fullness and its equivalent Γ(O(1)^d) = forms_d;
  saturation in degree d gives that degree. (b) Pullback, its laws for regular maps, invariance of
  cls, sections along a regular right inverse, presentations as sections of O(1)^d/φ*O(1), with
  the converse for full X. (c) O(1) on Segre products, slices and closed subsets. T1.
  **4.2d** (G1).

**Layer 5 (filed §§3–5).**

- **5.3** The class CubeLaw with fields (1) closedness, (2) seesaw, (3) cube, for irreducible
  projective sets with no assumption of smoothness, normality or group law; **the term cubeLaw,
  with no class argument.** **5.3a–5.3c** generation, rigidity, extension (C3). T1.
- **5.4** (a) Under CubeLaw, for cls([−1]*L) = cls(L) and regular x, y : S → X:
  cls((x + y)*L)·cls((x − y)*L) = cls(x*L)²·cls(y*L)² and cls((n·x)*L) = cls(x*L)^(n²), n ∈ ℤ.
  (b) Law data, validity, standard varieties, the fixed law data with D_i, the forms they give, and
  rationality over a field of definition. (c) **The term standard:** under CubeLaw, a full ambient
  abelian variety with cls([−1]*O(1)) = cls(O(1)) is standard; conversely a standard one has
  symmetric O(1). T1.
- **5.5** (a) The re-embedding X′ by the coordinates of (x, −x), its laws, and saturation in degree
  d from degree 2d when negation permutes the coordinates. (b) Every ambient abelian variety has a
  re-embedding saturated in every degree, full, with [−1]*O(1) = O(1). (c) The class ReembedKit and
  the term reembedKit, with its explicit hypothesis. **(d) Headline, closed:** every ambient
  abelian variety X has an ambient abelian variety Y that is standard and an additive bijection
  e : X → Y, regular with regular inverse, such that every g under which X is stable keeps Y stable
  and e(act_g x) = act_g(e x) (C3). T1.

**Relation to the manuscript** (filed §6), with the locators of C2.

The headlines of the filing are cubeLaw (5.3), standard (5.4(c)) and reembedKit (5.5(c)), with the
family's headline 5.5(c) in its closed form 5.5(d). The general form beside them is G1 (4.2d). The
classical form of 5.4(b)–(c) is the addition (A2) to HeightsRationalPointsAndObstructions.

## Suppliers

Earlier in the order of supply (board state in brackets):

- **AmbientAbelianVarieties** (Part I, base; #42677, claimed): Notation (projective sets, coord,
  lead, forms_d, the topology, regular maps, presentations); §1(b); §2(a)–(b); §3(a)–(b);
  §4(a)–(b); §5(a), (b), (d), (e), (g); §6(a)–(c); §7(b); §10 with its addition (A1)(iii)–(v) to
  SchemeAndStackFoundations §0.3 (for G1 and the Remark of §1). Every cited id exists in its filed
  text (report).
- **LocalDifferentsThroughEmbeddings** (design #43302): Notation (Amb, AutC, "g fixes K"); §1(d)
  (for 5.4(b)), its 1.1(d) in that design.
- On main:
  - **SchemeAndStackFoundations** §0.3 (Proj and base change; Part I's addition (A1) goes there);
  - **HeightsRationalPointsAndObstructions** §0.25 (quartic duplication, the case n = 2 of (A2));
    §5.9d `multiplication_polynomialPresentation` (comparison for (A2)); (A2) is added there;
  - **AbelianSchemesAndArithmeticModuli** §A1.4 `relativeSeesaw` (comparison for field (2));
    §A1.5 `relativeCube` (comparison for 5.4(a); the isomorphisms φ_n, ψ of (A2));
  - **JacobianChallenge** §E.1 (comparison for field (3));
  - **ComplexComparisonPartII** §C3.2d.3 `relative_picard_separated` (comparison for field (1)).
- **Mathlib** (pinned, each found): `MvPolynomial.IsHomogeneous`, `IrreducibleSpace`,
  `Module.finrank` (as filed); `closure_closedPoints`, `AlgebraicGeometry.pointEquivClosedPoint`,
  `AlgebraicGeometry.IsReduced` (G1); `CommRing.Pic` (homonym, C5).
- **Tau Ceti** (pinned, each found): `TauCeti.AlgebraicGeometry.LineBundleClass` with
  `LineBundleClass.mk_eq_one_iff`; `TauCeti.AlgebraicGeometry.UnitCocycle.ofOpens`,
  `UnitCocycle.exists_isInvertible_iso_twist`; `TauCeti.projCoord` and
  `TauCeti.exists_eq_projChartEval` (ProjectiveSpectrum/HomogeneousCoordinates, ℙ(K^ι)), all for G1.

**Addition requested** (searched by object in Mathlib, Tau Ceti, main and the open pull requests;
report). It goes to HeightsRationalPointsAndObstructions, which is on main and earlier in the order.
A package lane writes it. Until then this README cites it as "HeightsRationalPointsAndObstructions
§0.25 (the addition (A2) of AmbientAbelianVarietiesPartII)". It is a comparison for §4, not a route
input: the route of §4 is the Lean's and uses §3. At the design stage plan it as a `gaps` entry;
at the package stage cite it on Needs lines by the supplier's layer, as the board's other packages
with additions to roadmaps on main do.

| Addition | Already stated (cite) | Recorded as addition |
| --- | --- | --- |
| (A2)(i): [n] given by forms of degree n² without common zero, for every n ∈ ℤ; (x, y) ↦ (x + y, x − y) by forms of degree 2 in Segre coordinates; A projectively normal by a symmetric very ample L | HeightsRationalPointsAndObstructions §0.25 `exists_quartic_duplication` (n = 2 and n = 2^l only); §5.9d `multiplication_polynomialPresentation` (presentations of degree O(n²), padded, with height bounds: another form) | the exact degrees n² and 2, every n ∈ ℤ, the sum–difference map |
| (A2)(ii): uniqueness of every isomorphism built from the rigidified φ_n and ψ | AbelianSchemesAndArithmeticModuli §A1.5 (φ_n and ψ exist, rigidified; uniqueness by normalisation at zero for each) | the coherence statement for composites, pullbacks and tensor products on powers of A |
| (A2)(iii): compatibility with extension of k and with automorphisms of k preserving the data; forms fixed by them | nowhere | whole clause |

I checked the filed route of (A2) and found no error (report): projective normality lifts the
pulled-back coordinate sections, Künneth gives H⁰(L² ⊠ L²) = H⁰(L²) ⊗ H⁰(L²), and on the proper
geometrically integral powers of A two rigidified isomorphisms between the same line bundles differ
by a constant equal to 1 at zero. The design may give (A2) the id §0.25a, after the house style of
that roadmap's §§5.9b, 5.17a.

## Consumers

Every consumer below cites this part by filed id (C1). I read their board issues (data):
- **AmbientAbelianVarietiesPartIII** (#42679): §§1–4, among them §1(b) (products of sections),
  §2(a), §2(b)–(c), §4(b) (the law data ν_n, π, M, A; π as a unit of the line
  O(1)²/((x + y)*O(1)·(x − y)*O(1))), §4(c) with its class argument closed by §3; §5(c) in the
  list of headlines.
- **AmbientAbelianVarietiesPartIV** (#42680): §§3–4; §5(c) in the list of headlines.
- **ArcsAndDiscsOnAmbientAbelianVarieties** I–III (#42717–#42719): §4, §4(b) ("standard" and the
  law data), §4(c) (which X are standard); its Part II §8 extends the law data to infinitesimal
  points.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §4(b) (coefficients of the law data in
  a field of definition).
- **AmbientAbelianVarieties** (Part I): §5(c) in the list of headlines only (prose).

## Sources

Recorded in `packages/AmbientAbelianVarietiesPartII/sources.toml`. Both are readable legally; no
text is missing and no references request was written.
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - From the authors' repository openai/math at commit 25d68c0, file paper.pdf. Class author-page,
    certified, the same key and file as the rest of the family.
  - Locators of C2. Printed pages equal page positions.
  - For filed §6 only (comparison).
- **OAI26lib**. The formal library in the same repository, commit 25d68c0. Class author-page,
  certified; consulted as text, not built.
  - Keyed by ShaAV/Line/ReembedProof.lean (reembedKit). The 28 other files named on the filed
    Source lines, the restated files and the proof files of §§3–5, were read through the service.
  - Cited by path and declaration name (C2).
- No book or paper is needed: the classical forms are cited through the roadmaps on main
  (Suppliers), which carry their own sources, and the route of (A2) uses only
  AbelianSchemesAndArithmeticModuli §A1.5 and standard facts (projective normality, Künneth).

## Risks

- **R1. The base is not designed yet.** Part I is claimed with no triage file. This part cites it
  by filed ids (Suppliers); if its design renumbers, this design follows its table. G1 depends on
  Part I's addition (A1) being written with clauses (iii)–(v) as filed; C6 gives the fallback
  statement if (A1)'s projective set is not a construction.
- **R2. A second model of projective abelian varieties.** The accepted package
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses declines to plan the collection's
  ambient model for that reason. A review may raise it here. The answers are in the plan: the
  objects are the collection's (filed "exactly as the source collection's Lean has them"); Part I's
  (A1) identifies projective sets with closed points of reduced projective schemes; G1 identifies
  lines and Pic with Tau Ceti's line bundles; the scheme forms of the cube, the seesaw and the
  multiplication isomorphisms stay with their owners and are cited (C4).
- **R3. Choice-defined data in the acceptance test.** O(1) and pullback are defined in the Lean by
  a choice from existence theorems; a careless Suggested.lean would define them from a `sorry`'d
  proof (C6 gives the two admissible forms). The law data that Standard fixes are a choice from
  Standard's own existential hypothesis, which is admissible; the design says so, so that a review
  does not mistake it for sorry'd data.
- **R4. The addition (A2) at the package stage.** The section check does not apply additions to
  roadmaps on main, so the exact § id of (A2) stays out of Needs lines there (layer form), as for
  the board's other packages with additions.
- **R5. Length of the cube route.** 5.3 is the longest route of the part (generation, rigidity by
  determinants and Cramer's rule, extension by quasi-compactness). C3 splits it into 5.3a–5.3c with
  their declarations so that each step can be reviewed and formalised alone.
