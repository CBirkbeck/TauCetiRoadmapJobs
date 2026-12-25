Verdict: part-ii
Name: CrystalsAndSyntomicWindowsPartVI
Base: CrystalsAndSyntomicWindows
Owner: none

# Crystals and syntomic windows, Part VI: frames and Selmer complexes of a commutative group over the punctured line, probes and Euler lifts, the local syntomic resolution modulo pⁿ, coefficient systems and dossiers, the window of module coefficients, and the syntomic window comparison

## Scope

CrystalsAndSyntomicWindows (CSW) is filed as seven board targets, one per part: Part I (#45401)
through Part VII (#45407). This entry (#45406) is Part VI. It continues the family in the same
direction. It uses Part I's rings of the punctured line, windows and the Artin–Schreier sequence,
Part II's unit `p`-bases, adic lifts, the Cartier class and the class (RV), Part III's good test
rings, and Part IV's packages of a model. It adds the Selmer complexes of a commutative group over
the torus `Spec 𝔽_p[T, T⁻¹]` with local conditions at the two ends, probes and Euler lifts, the
local syntomic resolution modulo `pⁿ`, and the syntomic window comparison. Part VII and the
roadmaps FunctionFieldLeadingTerms I–IV and AbelianDualityOnTori I–II apply these (Consumers). The
new roadmap is "CrystalsAndSyntomicWindows, Part VI: frames and Selmer complexes of a commutative
group over the punctured line, probes and Euler lifts, the local syntomic resolution modulo `pⁿ`,
coefficient systems and dossiers, the window of module coefficients, and the comparison of the
geometric Selmer complex modulo `pⁿ` with a three-term window complex".

Like Parts I–III and AbelianDualityAndLiftingPartII (all triaged on this board), it restates
statements of the formal library OAI26lib in the shape that library gives them, each with a route
through the tree. The source is 58 files of OAI26lib at commit 25d68c0, listed under Sources. I read
all 58. They contain no `sorry`, `admit` or axiom. Every filed line locator points at the
declaration the filing names (report, §3).

**What this part owns.** Suggested ids: filed `§N` becomes the section with minor id `N`, with
clause letters and numerals kept, because the consumers cite "Part VI §1(j)", "§3(b)", "§6(d)",
"§7(a)", "§7(e)" and so on. The filed layering respects the dependencies and gives Layer 1 (1.1),
Layer 2 (2.2, 2.3, 2.4) and Layer 3 (3.5, 3.6, 3.7). The design names the layers by their
mathematics and may regroup them (2.2 does not use 1.1, see C3), provided the minor ids stay.

- **1.1** (filed §1), frames and Selmer complexes:
  - the opening paragraph: complexes of abelian groups, the fibre of a map with
    `d(x, y) = (dx, f x − dy)`, its projection, its inclusion, its connecting map with the sign
    `y ↦ (0, −y)`, the long exact sequence, and the fibre `X.mf n` of `n·id`;
  - (a) frames `(ar, geo, Φ, res)` with `Φ∘res = res`, the complex `W = fibre(id − Φ)`, the map
    `hs`, and good frames;
  - (b) `cupMod` and `cup` of degree 2;
  - (c) maps and short exact sequences of frames, the two cases of goodness, naturality of cup and
    its commutation with connecting maps with no sign;
  - (d) the point frame and its goodness;
  - (e) banks, cospans, their complexes `C` and `tot`, pockets and their Godement complexes, with
    degreewise exactness on stalkwise short exact sequences;
  - (f) the pocket and the geometric pocket of a commutative group `A` over `Spec G`;
  - (g) conditions and sound conditions;
  - (h) the frame of a condition;
  - (i) the compact frame, `endPair`, `Q(d)` and `loc`;
  - (j) the low-degree exact sequence, its boundary clause, and its form for a cospan.

  The Check (`A = 0`) and the Counterparts paragraph are kept.
- **2.2** (filed §2), probes and Euler lifts: (a) probes over `π`; (b) coordinate bases and Euler
  lifts, which are probes; (c) unique maps of Euler lifts; (d) existence from a lift; (e) existence
  over étale algebras and over strict localisations; (f) the probes of the torus; (g) vectors modulo
  `pⁿ`.
- **2.3** (filed §3), the lift torsor modulo `pⁿ` and its square: (a) `Q̄`, `M̄`, `ins̄`, `point̄`
  and `liftP`; (b) squares of abelian groups and their three-term complexes; (c) the square of a
  probe; (d) the eight identities modulo `p`.
- **2.4** (filed §4), the local resolution: (a)–(c) at `p`; (d) passing to `pⁿ`; (e) the exact
  sequence `0 → A(X.r) → Q̄ → M̄ ⊕ M̄ → M̄ → 0` over a strictly henselian `S`.
- **3.5** (filed §5), coefficient systems and dossiers: (a) presheaves on charts, validity,
  extensions, acyclicity and the structure presheaf; (b) coefficient systems over a coordinate base
  and their sheaves; (c) dossiers, their cospans and total complexes; (d) short exact sequences of
  dossiers.
- **3.6** (filed §6), module and point coefficients and the window: (a) `modules(m, n)` and
  `mFile`; (b) (i)–(v) the window of `mFile`, with the rule; (c) point coefficients, `pointFile`
  and the quasi-isomorphism `cmp`; (d) the predicate WinCmp.
- **3.7** (filed §7), tails, spans and the comparison: (a) tail sides and `Tail(c, d, n, j)`;
  (b) spans; (c) the three exactness statements; (d) the two homological lemmas; (e) the class of
  the syntomic window comparison, the headline; (f) its instance, with `C = a + 2b + 2`. The two
  closing paragraphs ("What the Lean says about Kato–Trihan", "No comparison in the Lean") are kept
  as prose.
- **Four general forms** G1–G4 (Final targets), beside the filed statements.
- **No addition to any roadmap.** Every theory the filed routes use outside this part has a home
  (Suppliers). The filing asks for none.

**Boundaries.** Owned elsewhere and cited, not planned again (every item was checked at its home;
Suppliers gives the ids):

- CSW Part I (filed `§N` = triage `k.N`): the rings `G`, `L_v`, `G^g`, `L^g_v`, `GW`, `Gc`,
  `Lc_v`, `Wₙ`, the Frobenius maps and the reading into Laurent series (§1(a), (c), (f), (h), (i));
  supports (§1(j)); tails and the window projection with its multiplication rule (§1(k)); `pc` and
  `ṽ` (§3(h), (i)); the Artin–Schreier class (§4).
- CSW Part II: unit `p`-bases and their stability under étale maps and strict henselisation
  (§2(a), (e)); the paragraphs *Lifting* (adic lifts) and *Laurent examples*; `dlog` (§1(e)); the
  map `ψ` (§4 (5)); the Cartier class (Cart) (§4); its Addition 3 (Lang's theorem over a strictly
  henselian ring, home ReductiveGroupsPartII §RG2.3.7), case `𝔾_aⁿ`; the class (RV) (§5(e)).
- CSW Part III: good test rings (Notation).
- CSW Part IV: packages of a model (§4(e)), with their laws and the three-term complex.
- AbelianDualityAndLifting (ADL): commutative groups over a base (§1(a)) and dual pairs (§1(b)).
- AbelianDualityAndLiftingPartII: universal vector extensions in cocycle form (§2(c)) and models
  over `GW` (§5(e)).
- NeronModelsAndHeights §1(a): `𝔽_p[T, T⁻¹]`, `𝔽_p((T))` and the end maps `ι_0`, `ι_∞`.
- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864) 1.2(a)–(c): the étale sheaf `A_s` of
  a commutative group, its sections, stalks, functoriality and pull-back (filed "DIV-III §2(a)–(c)",
  stale; C1).
- SchemeAndStackFoundations: *Godement cochains on the small étale site* and *Étale direct images
  along integral morphisms* (both added by RankGapsOnThickCrosses, PR #7685); §§2.6 and 2.10 for
  (QC).
- HabiroRings §§0.2, 0.4: lifting an étale algebra along any quotient, and its completion.
- Lang's theorem for `x ↦ x − L·x^(p)` over a strictly henselian ring: CSW Part II Addition 3.
- The deep conditions of a family and the proof that they satisfy `Tail`: CSW Part VII.
- The arithmetic of sound conditions, heights at the ends and volumes: FunctionFieldLeadingTermsPartII.
- Comparisons only, as filed: SelmerIwasawaCohomology §2.21 and ArithmeticGaloisDuality §D7.7
  (Selmer complexes of Galois cochains as mapping fibres); PurityForFlatCohomology Layer 2 (the
  crystalline key formula over perfect schemes; the torus is not perfect);
  DivisorClassesOnSurfacesOverFiniteFields §5.3 (the theorem of Kato and Trihan, whose syntomic step
  the library's instance replaces); SchemeAndStackFoundations §§2.2, 2.6 (two-chart computations of
  the same shape as the window).

**Statuses as filed.**

- T1: the route is complete from Mathlib, the cited roadmaps, the cited parts and earlier sections.
- T2: the statement is exact and the route is the library's.
- 1.1: T1 throughout (routes of (c), (d), (j) written).
- 2.2: (a), (f) definitions; (b) T1 given Part II *Lifting*; (g) T1; (c)–(e) T2.
- 2.3: (a) T1 given Part IV §4(e); (b) T1; (c), (d) T2.
- 2.4: (a)–(c) T2; (d), (e) T1 given (a)–(c).
- 3.5: (a) T2; (b), (d) T1 given (a); (c) definitions.
- 3.6: (a) T1 given 3.5(a); (b) T1; (c) T2; (d) a definition.
- 3.7: (a), (b) definitions; (c), (d) T1; (e) the statement; (f) T1 given (c), (d) and 3.6(c).
- The library works in universe 0 for schemes and rings; "proved in the collection's Lean
  development" refers to that case. The closed term of the headline is
  FF/Assembly/BirchSwinnertonDyer.lean:375–382, `Syn.Comparison.functionBSD`: the instance applied
  to the closed terms of the classes Cartier, AS, RestrictedV, EtIntegralBC and QCEt. As Parts I and
  II record, resolution of singularities enters those closed terms only as provenance.

**Corrections for the design** (each checked; report, §5):

- C1: **stale DIV-III ids.** The filing cites DIV-III by the numbering of its filed text. At the head
  of PR #8864 (f679ba1) DIV-III has Layers 1–5 (sections 1.1–5.3) and states everything on Mathlib's
  small étale site; its triage moved the library's own site, its Godement cohomology and the bridge
  out of DIV-III.
  - "DIV-III §2(a)–(c)" (`A_s`, its sections and stalks, pull-back): DIV-III 1.2(a)–(c).
  - "Godement complexes of sections (DIV-III §2(a))": SchemeAndStackFoundations *Godement cochains on
    the small étale site* (added by RankGapsOnThickCrosses, PR #7685), with
    *etaleGodement_cohomology*, *etaleGodement_functorial* (strict functoriality, which maps of
    pockets need) and *etaleGodement_structureSheaf*. Cite it by title: SSF section numbers clash
    across open pull requests (DIV-III's own additions also claim SSF "2.26" and "2.27").
  - "DIV-III §2(e)" (the bridge from the library's cohomology to Mathlib's): none needed once the
    part is stated on Mathlib's site; the library's StatementComparison files are provenance.
  - "the addition at GaloisActionOnEtaleCohomology §2.5 written in DIV-III §9 Needs" (goodness of an
    étale frame): DIV-III's addition GaloisActionOnEtaleCohomology §2.7 (*The Frobenius fibre
    sequence over a finite field and rational descent of Picard groups*), clause (a). This part
    states no such goodness; the sentence stays a remark.
- C2: **(EB), integral base change.** Its home is SchemeAndStackFoundations *Étale direct images
  along integral morphisms* (added by RankGapsOnThickCrosses, PR #7685), in particular
  *finite_pushforward_stalk*, whose proof describes the strict henselisation of a finite algebra over
  a strictly henselian local ring. The filed "SSF §2.11 with the addition written in
  RankGapsOnThickCrosses §2" names the same section by its older numbering. The library uses the
  class only in `EulerLift.stalk` (2.2(e)(ii)), from which it propagates to §§5–7 and the instance;
  G2 removes it.
- C3: **HabiroRings §0.2 is filed in §1's Needs but used only by 2.2(e)(i).** Move it to 2.2's
  Needs, with HabiroRings §0.4 (the completion `W_L` of a lift, complete with `W_L/IⁿW_L ≅ E/IⁿE`
  for finitely generated `I`), which is the step "the `p`-adic completion of `E` keeps the
  reduction". Then 2.2 uses nothing of 1.1. NeronModelsAndSemistableAbelianVarietiesPartII §1.9
  states the same lifting as one bullet of its route (checked); HabiroRings §0.2 is the section
  whose main statement it is, so cite that one.
- C4: **2.3(c) and Part IV §4(e).** The identities `∇̄∘d̄ = bot̄∘θ̄` and `right∘top = bot∘left` of
  the square are Part IV's laws (L6) and (L7) reduced modulo `pⁿ`, and the square's complex is
  Part IV's "three-term complex" modulo `pⁿ`. Cite them; do not derive them again.
- C5: **names.** "Probe" names four objects in the neighbourhood: CSW III §1(a) (an affine smooth
  cover of an abelian scheme), this part's §2 (rings with a Frobenius lift and a derivation),
  FunctionFieldLeadingTermsPartIII §1(a) (probe pairs of abelian groups), and CSW VII §4(a) (the
  sea probe, which is an instance of this part's probes). "Window" names Part I §1(k)'s projection,
  this part's isomorphism 3.6(b)(iii), and FunctionFieldLeadingTermsPartIII §5's windows of Laurent
  matrices. "Tail" is Part I §1(k)'s subgroup and this part's predicate 3.7(a). Qualify each so a
  citation cannot be misread.
- C6: **carriers.** The library uses its own complexes (TR/Geo/Cx/Basic.lean:44, `Cx`) and its own
  étale site. The design states 1.1 on Mathlib's cochain complexes of abelian groups and every sheaf
  on Mathlib's small étale site (`AlgebraicGeometry.Scheme.smallEtaleTopology`, DIV-III 1.2's
  `A_s`, the SSF Godement cochains). Mathlib's `CochainComplex.mappingCocone` is a fibre, but its
  sign conventions are Mathlib's; the filed sign of the connecting map `δ` must be kept (AbelianDualityOnTori
  cites it), so the design either defines the fibre as filed or states the comparison isomorphism
  and the sign it introduces.
- C7: **3.5(a) on Mathlib's site.** The library's "presheaf on charts" has groups, stalks and germs
  but no restriction maps. By the uniqueness of 2.2(c), the chosen Euler lifts over affine étale
  charts form a functor, so `F.pre Y` is a presheaf on Mathlib's affine étale site of `Spec S`
  (`AlgebraicGeometry.Scheme.AffineEtale`, with `AlgebraicGeometry.Scheme.AffineEtale.sheafEquiv`).
  "Valid" then reads: it is a sheaf, and its stalk at each point `pointSmallEtale` is `F` of the
  strictly local lift through the canonical map. The design may keep the filed form; the filed
  route itself names this as the known form.
- C8: **manuscript locators.** The filed "l." numbers are lines of an extraction of the PDF. Cite
  printed pages: §1.1 p. 2, §13.2 p. 63, Definition 13.6 p. 65, §13.3.1 pp. 68–69, §13.4
  pp. 69–70, reference [39] p. 77.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0. FF stands for
lean/OAI/AlgebraicGeometry/FunctionFieldBSD, SC for FF/SelmerComplexes, SY for
FF/SyntomicCohomology, EC for FF/EtaleCohomology, LS for FF/LaurentSeries, DT for FF/DworkTrace,
TR for lean/OAI/NumberTheory/Transcendence, and ASM for FF/Assembly/BirchSwinnertonDyer.lean.

**As filed (the library's shape).**

1. *The syntomic window comparison (3.7(e), headline; SY/ComparisonStatement.lean:23–33, class
   Comparison).*
   - Hypotheses: `p` prime; `A`, `B` commutative groups over `Spec G`, `G = 𝔽_p[T, T⁻¹]`, with a
     class `P` making them a dual pair (ADL §1(b)); `U` a universal vector extension of `A`; `m` a
     model of `U` over `GW` (ADL-II §5(e)) with index set `I = I_Lie ⊔ I_vec`; `c` a package of `m`
     (Part IV §4(e)).
   - Conclusion: there is `C ∈ ℕ`, depending on `(A, B, P, U, m, c)` only, such that for all
     `n > 0`, all `j ≥ C·n` and every condition `d` on `A` (1.1(g)) with `Tail(c, d, n, j)`
     (3.7(a)), WinCmp (3.6(d)) holds for: the coefficient sequences in `ℤ_p` of the matrices `P`
     and `V` of `c` at the identity point with the Frobenius lift `σGW`; the weights `p` on `I_Lie`
     and `1` on `I_vec`; `n`; `j`; the complex `geo(d).mf pⁿ` of the frame of `d` (1.1(h)); and
     its endomorphism `Φ.mf pⁿ`.
   - WinCmp asks for a square on `Slot(I, n, j)` and `Slot(I, n, ⌊j/2⌋)` (functions
     `I × (−j, j) → Wₙ`) whose top and bottom follow the rule
     `h(x)(i, l) = w_i·x(i, l) − Σ_(i′) Σ_(l′) z(P_ii′(l − p·l′))·a(x(i′, l′))` (with `V`, weights
     1 and `⌊j/2⌋` for the bottom), an endomorphism of the square acting by `φW = a⁻¹` in every
     coordinate, and for every `i` an isomorphism `Hⁱ(geo(d).mf pⁿ) ≅ H^(i−1)` of the square's
     complex carrying `Hⁱ(Φ.mf pⁿ)` to the endomorphism (DT/WinCmp.lean:26–46).
   - Only the geometric half of `d` enters; soundness is not assumed.
2. *The instance (3.7(f); SY/Comparison.lean:239–247).* The Cartier class (Part II §4), the
   Artin–Schreier class (Part I §4), the class (RV) (Part II §5(e)), integral base change and (QC)
   give the comparison with `C = a + 2b + 2`, where every entry of `P` has support `a` and every
   entry of `V` support `b` (Part I §1(j)). Its route is the filed (f), steps (1)–(4), with the side
   conditions written out. Closed term: ASM:375–382.
3. *Frames (1.1(a)–(d); SC/Frame.lean:45–72, SC/FrameAPI.lean:56–115, SC/FrameSingle.lean:36–43).*
   - In a short exact sequence `F → G → K` of frames, `G`, `K` good imply `F` good, and `F`, `K`
     good imply `G` good (FrameAPI.lean:67, 70).
   - `cupMod` and `cup` are natural for maps of good frames, and for a short exact sequence of good
     frames `δ(cup x) = cup(δ x)` (FrameAPI.lean:102, 115).
   - For `r : A → B` additive and `φ` an endomorphism of `B` with `φ∘r = r`: if `r` is injective
     with image `ker(id − φ)` and every `n > 0` is bijective on `B/(id − φ)B`, the point frame is
     good (FrameSingle.lean:43).
4. *Selmer complexes (1.1(e)–(j); SC/Cospan.lean:26–78, SC/Pocket.lean:29–61, SC/AGp.lean:67–87,
   SC/Condition.lean:47–82, SC/Selmer.lean:40–95, SC/Low.lean:20–104, SC/CospanLow.lean:52–59).*
   - Short exact sequences of banks, cospans and pockets (stalkwise) give short exact sequences of
     `C` and `tot` in each degree.
   - The frame of a condition and the compact frame are frames (`Φ∘res = res` from `φ∘c = c`).
   - `loc x = 0` iff `x` restricts into `ar_v` at both ends.
   - Low degrees: under the hypotheses of (j),
     `0 → H⁰(fibre d) → X → Q → H¹(fibre d) → ker H¹(d) → 0` is exact; the boundary clause
     `−∂ b = δ z`; and for a cospan the hypotheses of (j) hold for `U × ∏ D_v → ∏ L_v`.
5. *Euler lifts (2.2(b)–(e); SY/EulerLift.lean:28–145, SY/LiftExist.lean:76, 88).*
   - An Euler lift satisfies `δ∘σ = p·σ∘δ` and is a probe.
   - For Euler lifts over `r`, `r′` and `ψ : S → S′` with `ψ∘r = r′` there is exactly one map of
     probes with second component `ψ`; these maps compose.
   - Existence from any `p`-adically complete, `p`-regular `T` with a reduction onto `S` in which
     `r(πτ)` is a unit `p`-basis.
   - Existence over every étale `S`-algebra, and over the strict localisation of `S` at every
     geometric point (the latter with (EB) in the library).
6. *The lift torsor and its square (2.3; SY/Qbar.lean:79–188, SY/Square.lean:27,
   SY/QSquare.lean:91, SY/ProbeMod.lean:66–181).* The statements (a), (c) and (d)(1)–(8) as filed,
   natural in maps of probes; `liftP` not compatible with `n + 1 → n`.
7. *The local resolution (2.4(e); SY/ProbeResolution.lean:28–112, SY/ProbeExact.lean:42–164).* For
   an Euler lift `X` over a strictly henselian `S`, under (Cart), (AS), (RV) and a dual pair,
   `0 → A(X.r) → Q̄ → M̄ ⊕ M̄ → M̄ → 0` with maps `liftP`, `(d̄, θ̄)` and `(a, b) ↦ ∇̄ a − bot̄ b`
   is exact; the composite of `liftP` with `point̄` is `pⁿ`. With its parts (i)–(iv) and the lemma
   (d) on passing to `pⁿ`.
8. *Dossiers (3.5; EC/EtPre.lean:135–274, EC/EtPreOK.lean:23–86, SY/Coeff.lean:99, 186,
   SY/Dossier.lean:18–161).* The extension, transport and acyclicity statements of (a), the
   structure presheaf and its finite powers acyclic on an affine scheme (given (QC)); validity of
   products, of middles of triples and of kernels of maps of valid systems; a short exact sequence
   of dossiers gives a short exact sequence of total complexes in every degree.
9. *The window (3.6; SY/Modules.lean:115–139, SY/ModuleWindow.lean:49–258, SY/PointCoeff.lean:25–141,
   LS/Window.lean:24–254).*
   - `modules(m, n)` is valid with acyclic presheaves.
   - For `j > 0`, `Hⁱ(tot mFile(m, n, j)) = 0` for `i ≠ 1`; there is exactly one isomorphism
     `window : H¹(tot mFile(m, n, j)) → Slot(I, n, j)` with `window∘δ = read_j`; it carries `Φ` to
     `φW` coordinatewise; and the rule (v) for an endomorphism with matrix `P` of support `b` when
     `b·n ≤ j`.
   - `cmp : tot(pointFile d) → geo(d)` commutes with `Φ` and is a quasi-isomorphism.
10. *Tails, spans and homological algebra (3.7(a)–(d); SY/Tail.lean:26–51, SY/Span.lean:21–135,
    SY/SpanExact.lean:31, 35, SY/ComplexCalc.lean:34–255).* The three exactness statements of (c)
    ((iii) under the three classes and a dual pair) and the two lemmas of (d).

**General forms (final targets beside the filed ones).** The filed statements stay final targets as
filed.

- **G1: goodness is unique divisibility.**
  - Statement: a frame `F` is good if and only if every `Hⁱ` of the fibre of `hs : ar → W` is
    uniquely divisible (a `ℚ`-vector space).
  - Corollaries: in a short exact sequence of frames, any two good members make the third good;
    the filed 1.1(c) has two of the three cases, and `F`, `G` good implies `K` good is new. The
    point frame is good if and only if `ker r`, `ker(id − φ)/r(A)` and `B/(id − φ)B` are uniquely
    divisible; the filed 1.1(d) is the case where the first two vanish.
  - Route: the fibre of `hs.mf n` is isomorphic to `(fibre hs).mf n` (both are the total fibre of
    the square formed by `hs` and `n`); `hs.mf n` is a quasi-isomorphism iff its fibre is acyclic;
    and `Y.mf n` is acyclic iff `n` is bijective on every `Hⁱ(Y)`, by the long exact sequence of the
    fibre of `n·id_Y`. Two-out-of-three: an extension of uniquely divisible groups, and a kernel or
    cokernel of a map between them, is uniquely divisible.
  - Nothing in the tree states it.
- **G2: Euler lifts over ind-étale algebras, without integral base change.**
  - Statement: let `X` be an Euler lift over `r : k → S` and `B` a filtered colimit of étale
    `S`-algebras. Then there is an Euler lift over the composite `k → S → B`. Strict localisations
    and henselisations are such colimits, so 2.2(e)(ii) holds with no (EB).
  - Route: write `B = colim B_i` with `B_i` étale over `S`; take Euler lifts `X_i` over `B_i`
    (2.2(e)(i)) and the unique maps between them (2.2(c)), which form a filtered system. Its
    colimit `T∞` is `p`-regular (a filtered colimit of injective multiplications) with
    `T∞/p = colim B_i = B`. Its `p`-adic completion `T` is `p`-adically complete (Mathlib
    `AdicCompletion.isAdicComplete`), `p`-regular (if `p·x = 0` in `lim T∞/pᵐ`, each component of `x`
    is divisible by `p^(m−1)`, so it vanishes) and has `T/p = B`. Unit `p`-bases pass to `B` (Part II
    §2(e) for étale maps; filtered colimits keep the relative Frobenius bijective). Then 2.2(d).
    Strict localisations are colimits over étale neighbourhoods (Mathlib
    `AlgebraicGeometry.Scheme.pointSmallEtale`; Tau Ceti
    `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`).
  - Effect: (EB) leaves 3.5–3.7 and the instance, since the library uses it only there.
- **G3: the comparison without classes.**
  - Statement: the conclusion of target 1 holds for every `(p, A, B, P, U, m, c)`, with
    `C = a + 2b + 2`, `a`, `b` supports of the entries of `P` and `V`.
  - Route: target 2 with G2 in place of (EB), with (QC) the theorem of SchemeAndStackFoundations
    §2.10 (`quasiCoherent_topology_comparison`) and §2.6 (vanishing of quasi-coherent cohomology on
    affine schemes), and with (Cart), (AS), (RV) the headlines that Parts II and I prove. This is
    the tree's form of the closed term ASM:375–382.
  - The filed class and instance stay final targets as filed; G3 is what the consumers use
    (FunctionFieldLeadingTermsPartIII §10, FunctionFieldLeadingTermsPartIV through `Syn`).
- **G4: frames and their homological algebra in any abelian category.**
  - Statement: 1.1(a)–(d), 1.1(j) and 3.7(d) for cochain complexes in any abelian category `𝒜`
    (Mathlib `CochainComplex 𝒜 ℤ`), with `n·id` and the point frame read in `𝒜`; G1 with "uniquely
    divisible" read as "multiplication by every `n > 0` is an automorphism".
  - Route: the filed routes use only long exact sequences of fibres, the five lemma (Mathlib
    `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono`) and diagram chases, which hold
    in `𝒜` (Mathlib `HomologicalComplex.HomologySequence`, `ShortComplex.ShortExact.homology_exact₂`).
    Abelian groups are the filed case.
  - It lets the design state the frame of a condition before taking sections, if it wishes; the
    filed statements are the case `𝒜` = abelian groups.

**Not generalised.** The comparison is stated over the torus over `𝔽_p` only: the window uses the
two ends of `𝔾_m` and the Laurent structure of `Gc` and `Lc_v` (Part I §1(h)–(k)). Other bases of
the consumers are reached by TransferToTheTorus, not here. The source supports no other base.

## Suppliers

On the board, earlier in the merge order (family parts, ADL, ADL-II, NMH I; none is a roadmap pull
request yet):

- **CrystalsAndSyntomicWindows** (Part I, DESIGN #45528; triage `k.N` = filed `§N`): §1(a), (c),
  (f), (h), (i) (rings and maps), §1(j) (supports and `GW.exists_support_matrix`), §1(k)(i)–(iii)
  (tails, the window projection and its multiplication rule), §3(h), (i) (`pc`, `ṽ`), §4 (AS).
- **CrystalsAndSyntomicWindowsPartII** (DESIGN #45551): §1(e) (`dlog`); §2(a), (e), *Lifting*,
  *Laurent examples*; §4 (Cart) and §4 (5) (`ψ`); Addition 3 (its case `𝔾_aⁿ`, home
  ReductiveGroupsPartII §RG2.3.7); §5(e) (RV). Its triage lists this part among its consumers with
  exactly these ids.
- **CrystalsAndSyntomicWindowsPartIII** (DESIGN #45550): Notation (good test rings). Its triage
  lists this part as a consumer of Notation.
- **CrystalsAndSyntomicWindowsPartIV** (TARGET #45404, claimed, no triage file yet): §4(e)
  (packages: `Q`, `ins`, `red`, `pt`, `θ`, `G`, `P`, `d`, the laws (L1)–(L7), (D1)–(D4), (M1)–(M3),
  (N), naturality, and the three-term complex).
- **AbelianDualityAndLifting** (DESIGN #45481; filed `§1(b)` = 1.1(b)): §1(a) (commutative groups
  over a base and their points), §1(b) (dual pairs).
- **AbelianDualityAndLiftingPartII** (DESIGN #45514; `§2(c)` = 1.2(c), `§5(e)` = 3.5(e)):
  universal vector extensions and models over `GW`.
- **NeronModelsAndHeights** (DESIGN #45513; `§1(a)` = 1.1(a)): the rings `G`, `L_v` and `ι_v`.

Open roadmap pull requests:

- **DivisorClassesOnSurfacesOverFiniteFieldsPartIII** (PR #8864, order 537): 1.2(a)–(c), the sheaf
  `A_s`; its addition GaloisActionOnEtaleCohomology §2.7(a), for the remark on goodness (C1).
- **SchemeAndStackFoundations at PR #7685** (RankGapsOnThickCrosses, order 172), cited by title:
  *Étale direct images along integral morphisms: exactness, geometric lifts and stalks*;
  *Godement cochains on the small étale site*. Read at head 0b32a83.

On main:

- **SchemeAndStackFoundations** §2.6 (quasi-coherent cohomology), §2.10
  (`quasiCoherent_topology_comparison`): (QC). Comparisons: §§2.2, 2.6.
- **HabiroRings** §0.2 (`EtaleDeformation.exists_lift`: for any ring `B`, ideal `I` and étale
  `B/I`-algebra `D`, an étale `B`-algebra `E` with `E/IE ≅ D`, no condition on `I`), §0.4 (the
  completion of a lift).
- **ReductiveGroupsPartII** §RG2.3.7: home of Part II's Addition 3, through Part II only.
- Comparisons only: SelmerIwasawaCohomology §2.21; ArithmeticGaloisDuality §D7.7;
  PurityForFlatCohomology Layer 2; NeronModelsAndSemistableAbelianVarietiesPartII §1.9 (C3).
- Open PR, comparison only: DivisorClassesOnSurfacesOverFiniteFields (PR #8015) §5.3 (the theorem
  of Kato and Trihan) and §10.7 (the joints the family serves).

Pinned libraries (each read at the pin):

- Mathlib, as filed: `AlgebraicGeometry.Scheme.AffineEtale.sheafEquiv`;
  `AlgebraicGeometry.IsOpenImmersion.of_flat_of_mono` (the library's own lift; not needed with
  HabiroRings); `IsAdicComplete`, `AdicCompletion`, `AdicCompletion.isAdicComplete`.
- Mathlib, found here: `CochainComplex.mappingCocone` (a fibre, C6);
  `HomologicalComplex.HomologySequence` and `ShortComplex.ShortExact.homology_exact₂` (long exact
  sequences); `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono` (five lemma);
  `AlgebraicGeometry.Scheme.pointSmallEtale`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
  `CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction` (points and skyscrapers of
  the étale site); `WittVector.frobeniusEquiv` (the Witt Frobenius `a`); `LaurentSeries`; `ℤ_[p]`.
- Tau Ceti, found here: `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit` (G2); the files
  TauCeti/AlgebraicGeometry/Sites/Etale/FiniteStrictSections.lean, StrictlyHenselian.lean and
  DirectImage/BaseChange.lean (finite direct images and sections over strictly henselian local
  rings: part of the API of the SSF integral-direct-image section). Tau Ceti's Godement resolution
  (TauCeti/Topology/Sheaves/Godement) is for topological spaces only.

No supplier is asked for an addition. The filed text asks for none, and each cited statement was
read at its home (report, §4).

**Merge order:** after RankGapsOnThickCrosses, DIV-III, CSW Parts I–IV, ADL, ADL-II and
NeronModelsAndHeights; before CSW VII, FunctionFieldLeadingTerms I–IV and AbelianDualityOnTori I–II.

## Consumers

Board targets that cite this part by filed `§N(x)` (all read in their full issue text):

- CrystalsAndSyntomicWindowsPartVII (#45407): §1(g) (conditions; its deep condition is one);
  §2(a), (f) (probes, the local probes and their Frobenius; its sea probe is a probe of §2); §3,
  §3(b), (c) (`Q̄`, `ins`, `point`, `lift`, `d̄`, `θ̄`, `bot`, squares); §6 (tails); §7(a)
  (tail sides and `Tail`), §7(e) (its headline proves `Tail` for the deep conditions).
- FunctionFieldLeadingTerms (#45410): §1 and §1(a), (c), (d), (e), (f), (g), (h), (i).
- FunctionFieldLeadingTermsPartII (#45411): §1(a)–(c), (g), (h), (i), (j) (the low-degree sequence
  for a cospan), "stated there and used here as stated".
- FunctionFieldLeadingTermsPartIII (#45412): §1(a), (b); §3(b); §6(b), (d); §7(e).
- FunctionFieldLeadingTermsPartIV (#45413): §1(e) (exactness of Godement complexes); §7(e)
  (through the closed term `Syn`).
- AbelianDualityOnTori (#45408): §1 opening (the fibre and the sign of `δ`), (a)–(c), (e), (f),
  (g), (i).
- AbelianDualityOnToriPartII (#45409): §1(e), (f).
- NeronModelsAndHeights (#45398) names this part as a consumer of its §1. CSW Parts I–V name it only
  in the family's list of headlines and in "not in this entry".

Through FunctionFieldLeadingTerms the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7
(the joints, prose there).

## Sources

- **OAI26lib** (certified, author page; the family's key): OpenAI, the formal library of
  github.com/openai/math, folder lean/OAI at commit 25d68c0, the repository's head on 2026-12-25.
  - Apache-2.0, machine-written and unrefereed, read as text.
  - The 58 files of the manifest's locator were read at that commit through the sources service.
    Every filed locator points at the declaration named (report, §3).
  - Cited by file and declaration, as the filed Source lines do.
- **OAI26TCD** (certified, author page; the family's key): OpenAI, *The Tate conjecture for divisors
  in positive characteristic*, December 19, 2026 edition, same repository and commit. Provenance and
  comparison only: §1.1, p. 2 (Kato–Trihan stated in the form "one primary part finite implies
  BSD"); §13.2, p. 63; Definition 13.6, p. 65 (Weil-étale cohomology and its differential: the
  counterpart of 1.1(a)–(b)); §13.3.1, pp. 68–69 (the Zariski computation of the sheaf of sections
  reducing to zero, filtered by coherent additive groups: the counterpart of (QC) in 3.6(a)); §13.4,
  pp. 69–70 (the identity derived from (13.4) without the leading-coefficient formula); reference
  [39], p. 77.
- **KT03** (uncertified, paywalled; same key as DivisorClassesOnSurfacesOverFiniteFields): K. Kato,
  F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic p > 0*, Invent.
  Math. 153 (2003), 537–592, DOI 10.1007/s00222-003-0299-2; the main theorem of Chapter I, p. 541.
  Prose only (3.7's paragraph on Kato–Trihan): the library's instance is used in place of its
  syntomic comparison.
- The cited roadmaps carry their own sources for what is cited from them (the Stacks project for
  the SSF sections and HabiroRings §0.2, Tag 04D1; Milne's *Algebraic groups* for ReductiveGroupsPartII §RG2.3.7).
- No other book or paper is cited by the filing or needed for the filed statements. No
  `needs-references.toml`.

## Risks

- **Board-only suppliers.**
  - CSW Parts I–III, ADL, ADL-II and NMH I are triaged designs not yet started; Part IV is a claimed
    target with no triage file. Their ids here are the filed ones (`k.N` in their triages).
  - Until they are pull requests, citations of them are sequencing edges: the section check reports
    them as unresolved, which is not a defect of this part. Re-read them when their designs land,
    above all Part IV §4(e), whose id is not fixed by a triage yet.
  - DIV-III (#8864) and the SSF sections of #7685 are open pull requests; cite the SSF sections by
    title (C1, C2).
- **The weight of 3.5.** The library builds sheaves from stalks and germs on its own site; the tree
  has Mathlib's site. Restating 3.5(a) on Mathlib's affine étale site (C7) is the natural route, but
  the comparison "valid presheaf ↔ sheaf with the given stalks" must then be written; the filed route
  of 3.5(a) is T2 and leaves three facts "not written".
- **Sign conventions** (C6). AbelianDualityOnTori and FunctionFieldLeadingTermsPartIII rely on the
  sign of the connecting map (`y ↦ (0, −y)`) and on "no sign" in `δ(cup x) = cup(δ x)` and in the
  Bocksteins. A fibre taken from Mathlib with other signs changes these statements.
- **Universes.** Mathlib's small étale site and the SSF Godement product over all geometric points
  live one universe up (SSF *Godement cochains*, its own remark). The frames of 1.1(h), (i) are
  complexes of abelian groups in that universe; WinCmp quantifies over complexes in any universe, so
  the headline is unaffected, but `Suggested.lean` must fix the universes explicitly.
- **Acceptance test.** `Suggested.lean` needs, as simple definitions on Mathlib carriers: frames,
  `W`, `hs`, good frames and `cup`; conditions on `A` at the two ends; squares and their three-term
  complexes; `Slot`, the rule and WinCmp; probes and Euler lifts; and `Tail`. The frame of a
  condition needs the Godement complexes of SSF (an open pull request), and `Tail` needs Part IV's
  packages (a board target). If those carriers are not available, the headline can be stated with
  the frame of `d` and the package as hypotheses packaged in structures, free of sorry'd data; G1,
  G2 and G4 and the window 3.6(b) are statable now.
- **Size.** Seven sections, one headline with its instance, four general forms. Every theory used
  has a home on main, in an open pull request or in a board part of the family; none lies far above
  the library.
