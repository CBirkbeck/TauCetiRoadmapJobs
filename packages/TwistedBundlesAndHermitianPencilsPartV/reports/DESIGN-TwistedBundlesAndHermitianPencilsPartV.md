# DESIGN-TwistedBundlesAndHermitianPencilsPartV

Design of `TwistedBundlesAndHermitianPencilsPartV`, a `part-ii` roadmap with base
TwistedBundlesAndHermitianPencils (Part I). Deliverables: `packages/TwistedBundlesAndHermitianPencilsPartV/design/README.md`,
`design/plan.json` (26 targets, 6 gaps), `sources.toml` (two keys, unchanged apart from locators and
`cited_for`), and this report.

## What the design covers

Five layers, numbered by the family's convention (the j-th lettered item of the filed §k is k.j; the
filed numbers are kept):

- **Layer 0** (added): 0.1, regularity under a pull-back with no relation between the polarisations.
  This is the filed addition "regularity under a fixed pullback" (filed §4 Needs). Its natural home is
  AlgebraicModuliForArithmeticGeometry Layer 1, after the regularity section that RankGapsOnThickCrosses'
  open pull request adds there (AMAG §1.8 at that head). Because it rests on that unmerged section, it
  cannot be an addition to AMAG on main, so it is stated here with a sentence naming its home.
- **Layer 1**: 1.1 (Frobenius on thickenings and jets), 1.2 (returns), 3.1 (good pushes, over every
  perfect field, with the specified algebraically closed form), 4.1 (vanishing on dilated families,
  same).
- **Layer 2**: 6.1–6.3 (roots of twisted lines, lift of a root, matching), 7.1–7.3 (rounding), 8.1–8.4
  (cost of a twist, budget, comparison on a jet over every infinite field, comparison of samples).
- **Layer 3**: 9.1–9.2 (stabilisers), 10.1–10.3 (sampler, clouds, tame payloads), 11.1 (availability:
  filed §5's statement with filed §11's route), 11.2 (added: the three named statements of Part IV hold,
  and Part IV's compression statement holds with no hypothesis).
- **Layer 4**: 12.1–12.4 (filed §12(a)–(d)).
- Filed §2 (notions of Part IV, cited, not restated) is Conventions (ii); filed §13 is the comparison
  paragraphs under Scope and ownership.

The supplier additions B1, B3–B7 of the triage are six `gaps` entries, each a section at the end of a
SchemeAndStackFoundations layer (on main). Every one cites only SchemeAndStackFoundations sections on
main. Each is listed under Exact supplier contracts with its statement and route.

## Decisions of this design

1. **Part IV has no design.** Part IV (TwistedBundlesAndHermitianPencilsPartIV) is only triaged
   (`packages/TwistedBundlesAndHermitianPencilsPartIV/target.md`). It is not in the merge order, not on
   main and not in an open pull request. The filed text makes Part IV the owner of the modules, the jet
   templates, the push and dilation laws, the three named statements and compression ("Owned elsewhere:
   … Part IV Conventions, §§1–3 … and §12"). Part IV's triage plans exactly that and freezes the ids this
   roadmap cites: 2.1–2.4, 3.1–3.2 and 12.1–12.2 (its D2), Layer 0 = 0.1–0.6, and §1(a)–(b) = 1.1–1.2.
   This design therefore cites Part IV, with signs, at those ids.
   - Moving Part IV's notions down into this roadmap would invert the series' direction. It would also
     create a cycle, since 12.2–12.4 need Part IV's compression, which needs this roadmap's three
     statements, and it would contradict the filed citations. I did not do it.
   - Consequence: the section check reports 21 `UNRESOLVED … TwistedBundlesAndHermitianPencilsPartIV
     §…: no roadmap has that name` lines (below). This is the situation Part III's design had with
     Part II (its review's F02).
   - Part V's triage, D10, says this design should start after Part IV's design is accepted. These
     lines resolve once Part IV's design uses the frozen ids. No edit of this README can clear them
     without either restating Part IV or hiding the dependency.
   - I did not use the bare citation form for Part IV, which would silence the check. The bare form is
     the board's repair for suppliers that are in the merge order; Part IV is not in it.
2. **No unconditional exclusion statement or Tate conjecture.** The triage's D4 adds 12.5 (Excl(p) for
   every p), 13.1 (the Tate conjecture for divisors on surfaces over finite fields) and, conditionally,
   13.2. The triage itself calls this "the departure from the filing".
   - The filed text says: "Nothing here asserts the strong statement, the exclusion statement without
     its inputs, or the manuscript's theorems."
   - The brief says the filed text is followed where the triage differs from it.
   - So 12.3 and 12.4 stay implications from their named inputs. Scope and ownership says so in a
     paragraph, and these targets are not carried (see `## Proposed Part IIs`).
   - 11.2 (unconditional compression) is added. The filed text does not exclude it, Part IV's triage
     (its D5) assigns the assembly here, and its three inputs are proved here.
3. **"Given".** The filed Conventions (iv) explains that the formal library takes (EB) and injectivity
   at the generic point as class hypotheses supplied by its own terms, and that a statement "says 'given'
   it, or its Route says '(EB) used'".
   - For (EB) I used the route form, which is also RankGapsOnThickCrosses Convention (iii)'s rule that
     (EB) is never a hypothesis.
   - For injectivity at the generic point and compression, the "given" clauses of filed §12(a)–(d) are
     kept as filed. Conventions (v) says a "given X" statement is the implication. The triage's D8 drops
     them; that would strengthen the filed statements, so I did not follow it.
4. **General forms beside the specified ones** (each in the same section, the specified form said to
   follow):
   - 3.1 and 4.1 over every perfect field. The formal library proves them so: the private lemmas `laws`
     in HermitianEndpoint/PushProof.lean and DilateProof.lean carry `[PerfectField k]`.
   - 8.3 over every infinite field.
   - 12.1 for boards over every field of characteristic p.
   - 12.3 per characteristic p. The specified form, bounded exponent in every prime characteristic,
     follows. The formal library's `exclusion_of_boundedExponent` takes bounded exponent for all
     characteristics.
   - 6.1(a) in every commutative group.
5. **Citation forms.**
   - Part I (#7673), RankGapsOnThickCrosses (#7685), RankGapsOnThickCrossesPartII (#7710),
     RankTestsAndBlockApproximation (#7661) and PlanarPricesInPositiveCharacteristic (#7654) are cited
     with signs and resolve at their heads.
   - Parts II and III are board packages in the merge order (308, 309). They are cited in the bare form
     on Needs and Dependencies lines, the board's repair for board-package suppliers
     in the merge order; prose keeps the section names.
   - The SchemeAndStackFoundations and AMAG sections that RankGapsOnThickCrosses' pull request adds
     (SSF §§0.32, 0.34, 2.26, 2.28, 2.29; AMAG §1.8 at that head) are cited as "Layer N (its section on
     <title>)". This avoids the ids, which collide with Part I's pull request (two §2.26) and are not on
     main.
6. **Board panels are smooth.** The triage's D8 proposed adding to 12.2 that the panel of the board is
   smooth. This is automatic: a board has π and D → Spec k smooth (RankGapsOnThickCrosses §1.3). 12.2
   says so in one sentence; no hypothesis was added.
7. **DCS.** DivisorClassesOnSurfacesOverFiniteFields is not in the merge order. Its design README is not
   in this checkout (only its review reports are), and it is not in an open pull request. It is named in
   prose only, by subject; none of its section ids is cited, since I could not resolve them.

## Adversarial pass

One row per statement; the values are computed (in pure Python in the worker's scratch
directory, or by hand where symbolic).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv. (i) Frobenius witness | ℙ¹, char 2; 𝔸¹ | F_1^*O(1) = O(2); F_1^(−1)V(x) = V(x^p) | holds | Check added |
| Conv. (ii) hits | ℙ¹, points 0, ∞; O → O(1); O(1) → O | x + y nonzero at both points; x vanishes at 0; Hom(O(1), O) = 0 | holds both ways | Check added |
| Conv. (iii) tl and ≅ | class of tl(M) | equals class of M in H¹(𝔾_m) (RGTC 2.2 Check) | holds | Check added |
| 0.1(a) | ℙ¹, f_e = Frobenius, M = O(−1), b = 0 | f_e^*M = O(−p^e), regular at C iff C ≥ p^e − 1 | C must depend on f | Check (non-example) |
| 0.1 route | resolution length ℓ > cd(Y), c in a bounded interval | finitely many f^*L^(−c), each regular at some b_c; dimension shifting | constant C = max b_c | route written |
| 1.1(ii) | product path, j ≤ p^a and j = p^a + 1 | f·τ^i ↦ f^(p^a)τ^(ip^a) = 0 for i ≥ 1; τ ↦ τ^(p^a) ≠ 0 in k[τ]/(τ^(p^a+1)) | needs j ≤ p^a | Checks |
| 1.2 | j = m = 1, a = 0; m = 2, a = 0 | return (id, id); x ≠ 0 on D_2 | needs m ≤ p^a; returns unique (monomorphisms) | Checks, API |
| 3.1 (good) | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) = −16 ≤ 3·1·64·2 = 384 | holds | Check |
| 3.1 rank | p^q layers × rank r·p^q | r·p^(2q); variant r·p^q wrong | holds | Check |
| 3.1 perfectness | k = 𝔽₂(s), smooth curve | fibre of F_(1*)O has dim 4 = 2·[k : k²] | freeness fails | Check |
| 3.1 marks smooth | fibre of [y : w] over an axis point | length d, d distinct rational marks, each length 1 ⇒ 𝔪 = (axis) | D regular, hence smooth over perfect k | route |
| 4.1 (negative) | constant family, Δ = O, m = 1, A = O | section 1 ≠ 0 | strict inequality needed | Check |
| 4.1 (negative) degree | layers i < mp^q | i·deg Δ + p^q·deg A ≤ p^q(m deg Δ + deg A) − deg Δ ≤ −p^q | vanishing for large q | route |
| 4.1 (positive) | twists sp^q − a, a < mp^q | sp^q − a > (s − m)p^q ≥ p^q; deg ≥ p^q | both parameters large | route |
| 6.1(a) | ℤ/4, x = 2, y = 0, r = 2, n = 4 | 2x = 2y, 4x = 4y, x ≠ y | coprimality needed | Check |
| 6.1(b) | n = 1 | T = 1, M = O | holds | Check |
| 6.2 | route check | (L2) curvature clause along i_j; W^n = 1, curv W = 1; W^(p^a) ≅ tl(div^*M)^(p^a) | holds | none |
| 6.3 | n = 1, T = 1, V = O | T′ = 1, M = O_D | holds | Check |
| 7.1 | 20 000 random (n, r, v); witness n = 3, r = 2, v = (2, 1) | 0 failures; u = (1, 0), w = (1, 2); ceiling variant u = 2 = r, w = −2 | floor right, ceiling wrong | Checks |
| 7.2 | curv of (T·tl C)^n | curv tl = 1 ⇒ (curv T)^n = 1 | holds | none |
| 8.1 | ℙ¹, H = O(1), L = O(1) | O regular at −1, O(−1) at 0 not −1 | cost exactly 1 | Check |
| 8.2 | all c ≤ 7, n ≤ 7, t ≤ 9, d ≤ nt + 1 | (c + 1)(nt + 1) ≥ d + tnc: 0 failures; c = 2, n = 3, t = 2, d = 7 gives margin 2 | holds | Check |
| 8.3 | 𝔽₂, ℙ¹, O → O(1), three rational points | x, y, x + y each vanish at one point | k infinite needed | Check |
| 8.4 | rank of jet Frobenius | p^q·p^(2q) = p^(3q) | multiplicity #I·p^(3q) | Check |
| 9.1 | det(1 + τa) over k[τ]/(τ²), a traceless and trace 7 | (1, 0) and (1, 7) | traceless ⇔ det 1 | Check |
| 9.1 ranks | r + 2r; det S | 3r; (det A)^r; det(S ⊗ L) = (L³ ⊗ det A)^r = F_e^*δ | holds | Check |
| 9.2 | bounds | (i_j^*B)^∨ ⊗ C ≅ S^∨ ⊗ H^(−t) regular at c + t = d₁; bound c + abs(t) | holds | none |
| 10.1 | (r, g, N) = (2,0,1), (3,1,2), (5,2,3), (4,3,4) | rank r^N, degree N·g·r^(N−1); r·deg = r^N·N·g in all four | holds | Check |
| 10.1 ℙ¹ | g = 0, N = 1 | V = syz(A)^∨ ⊗ O(−1), rank r, degree 0 | holds | Check |
| B3(b) syz(A/A(−rz)) | r = 1, 2, induction | r = 1: O(−z); r = 2: 0 → O(−z) → syz → O(−z) → 0 | holds | gap Check |
| B4 | elliptic curve, L = O, δ = 0 | A = O(P − Q) nonspecial; A = O has H¹ = k | holds | gap Check |
| B5(a) | infinite k; κ(z_i) ⊋ k | nonzero polynomial over κ(z_i) gives a nonzero one over k via a basis | holds over every infinite k | gap detail |
| B6 | extension 0 → A → M → B → 0 | H⁰(M) → H⁰(B) onto, H¹(M) = 0 | holds | gap detail |
| B7 | det(1 + a), a ∈ End ⊗ I, I² = 0 | 1 + tr a | holds | gap Check |
| 10.2 | degree-0 line bundle | cloud with (c, r, 1) for c ≥ 0 | holds | Check |
| 11.1 scale | l ∈ {2, 3, 5, 7}, T, b, N small, h < 40 | 0 failures with A = (t + p)·max(β, N + 2); without +p: p = 2, h = 2, r = 16, 768 > 512 | +p needed | Checks |
| 11.1 X smooth | fibre of a smooth morphism of rel. dim 2 over a k-point | smooth of dim 2 | hypothesis implied | Check |
| 12.1 | N = 1; x = 0 | level (1, 1, 1), 0 = 0; g^0 = 1 has a generic line | holds | Checks |
| 12.2 | b = abs(x)·c_Δ | x ≠ 0, c_Δ ≥ 1 ⇒ b ≥ 1; κ chosen before t | holds | Checks |
| 12.3 | ℓ = p; divisibility | bound trivial for ℓ = p (Part I 4.4 Check); boards for multiples of n₀ | quantifiers match Excl(k) | Checks |
| 12.4 | route | RGTC II 15.3(i)–(ii) then 12.3 | holds | none |

Context (pass item 2): every standing hypothesis is in the statement that needs it. These are k perfect
in 3.1 and 4.1; k infinite in 8.3; k algebraically closed and the total space smooth in 8.4, 10.x and
11.1; p ∤ n in Layer 2; and the board in Layer 4. Vacuity (item 6): no statement quantifies over data
unrelated to its construction. Duplication by object (item 9): Tau Ceti has only the affine
square-zero case of Frobenius through a thickening
(`AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`,
TauCeti/AlgebraicGeometry/Frobenius/Thickening.lean:30), cited as such. `roadmaps grep` found no other
owner of kernel bundles, nonspecial twists, fixed-determinant deformations of bundles (the hits concern
Galois deformations), general position at points, generation along thickenings, or regularity under a
fixed pull-back. AlgebraicCurves puts nonspecial refinements outside its scope.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

- **The unconditional exclusion statement and the Tate conjecture for divisors.** In the tree every
  input of 12.3 is a theorem of an earlier section: Part I 3.1, 11.2 here, Part III 25.1 and
  RankGapsOnThickCrossesPartII §15.3(ii). So Excl(p) for every prime p, and with Part I §5.3(b) the
  Tate conjecture for divisors on smooth projective schemes of dimension at most two over finite fields,
  are one-line assemblies. The filed scope sentence excludes them from this roadmap. A later roadmap, for
  instance DivisorClassesOnSurfacesOverFiniteFields once it is placed after this one, or a revision of
  this one if the filer agrees, can state them. This is the triage's D4 (12.5, 13.1, 13.2), not carried
  here.

## Gaps

| slug | supplier | section | needed by |
|---|---|---|---|
| frobenius-through-a-thickening | SchemeAndStackFoundations | Layer 0: schemes and morphisms | 1.1 |
| general-position-and-unit-locus-covers | SchemeAndStackFoundations | Layer 2: sites and scheme cohomology | 8.3, 9.1 |
| generation-along-thickenings | SchemeAndStackFoundations | Layer 2: sites and scheme cohomology | 8.3 |
| negative-twists-and-kernel-bundles-on-curves | SchemeAndStackFoundations | Layer 3: curves, divisors and Picard objects | 4.1, 10.1 |
| simultaneously-nonspecial-twists | SchemeAndStackFoundations | Layer 3: curves, divisors and Picard objects | 10.1 |
| deformation-with-fixed-determinant | SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 9.1 |

Each `detail` holds the unit's statement, route, Needs (main sections only) and a Check. Two placements
differ from the filed text:

- Generation along thickenings was filed under SSF §4.6. It goes in Layer 2, being a statement on
  quasi-coherent cohomology; it uses no section of Layer 4.
- Regularity under a fixed pull-back was filed under AMAG §1.5. It is 0.1 here (Decision Layer 0 above).

## Sources

- OAI26TCD and OAI26lib, both certified, both from the family's manifest. The manuscript's locators
  (§12 pp. 56–61, Lemma 12.1 p. 57, §12.2 p. 58, Definition 12.2 and §12.3 p. 59, §12.4 p. 61,
  Theorem 2.7 p. 9, Theorem 3.11 p. 21, Lemma 10.3 p. 49, Proposition 10.7 p. 51) were rechecked in the
  extraction. Printed page = PDF position, e.g. OAI26TCD lines 2836 (Lemma 12.1, page 57) and 3056
  (§12.4, page 61).
- OAI26lib files read from the worker's cache: HermitianEndpoint/Spec.lean, PushSpec.lean,
  DilateSpec.lean, Frob.lean, Retreat.lean, PushProof.lean, DilateProof.lean, Proof.lean;
  LatticeRepresentatives/Root.lean, Compare.lean, Jet.lean, Tame.lean; SteinerBundles/Theorem.lean;
  JacobianSampling/Theorem.lean; BoundedGerbeExponent/Arithmetic.lean, UniformBound.lean; Assembly/TateSurface.lean.
  The statements and hypotheses match the filed text. RegularPull.lean, PathLayers.lean,
  DilatePolarize.lean, DilateCorner.lean, Vanishing.lean and the step files of SteinerBundles and
  JacobianSampling are not in the cache. They are cited by file only, as the filed Source lines name
  them, with no declaration names.
- Sources I could not read: none needed. No `needs-references.toml` was written.

## Dependency check

`tauceti-roadmap gate --candidate design/README.md --only TwistedBundlesAndHermitianPencilsPartV --order merge-order/ORDER.txt --content <content>`:

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 260 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line. Part IV, which is not in the merge order, produces no depcheck line. It
must be placed before this roadmap when its design is accepted.

## Section check

`tauceti-roadmap gate --sections design/README.md --name TwistedBundlesAndHermitianPencilsPartV --content <content>`:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrossesPartII (#7710 at d83d5bb); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 21 finding(s) against daa34787d2ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 21 are `UNRESOLVED: … TwistedBundlesAndHermitianPencilsPartIV §<id>: no roadmap has that name`.
They cite Part IV §§0.3, 0.4, 1.1, 1.2, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2 and 12.1, the ids Part IV's triage
freezes. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and every other citation resolves. That
includes the bare Part II and Part III forms and the layer forms of SchemeAndStackFoundations and AMAG.
See Decision 1: the 21 lines are a supplier gap of ordering kind, and they clear when Part IV's design
exists with those ids.

Other checks:

- `roadmaps resolve`: the only citation found nowhere is TwistedBundlesAndHermitianPencilsPartIV, and
  no Lean name was found nowhere.
- `signs --names ORDER.txt --own TwistedBundlesAndHermitianPencilsPartV`: 0 problems.
- `sources check sources.toml`: 0 problems.
- Library names: 17 of the 19 backticked names elaborate in a scratch `#check` file at the pins. The
  other two have modules with no `.olean` on this host and were confirmed in the pinned source:
  `AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` (Frobenius/Thickening.lean:30)
  and `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`
  (Frobenius/Smooth.lean:95).
- The README contains no name from the never-cite list, no machine path, no LaTeX and no `line N`.

## Ownership against open pull requests

I checked by object with `roadmaps grep` over main and the 430 open roadmap pull requests:

- kernel bundles;
- nonspecial twists;
- fixed determinant;
- Frobenius through a thickening;
- general position at points;
- generation along thickenings;
- regularity under a pull-back.

There is no other owner. `roadmaps overlaps TwistedBundlesAndHermitianPencilsPartV` reports that the
roadmap is on main and in no open pull request, so the closest-roadmap lists do not apply to a design.
The board's packages of the family were read: Parts I–IV, RankGapsOnThickCrosses, its Part II, and
PlanarPricesInPositiveCharacteristic. None states this roadmap's objects. The package index lists no
package under review.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, statuses, Owned elsewhere | Summary, Conventions (vi), Scope and ownership, Exact supplier contracts | reworded; ids translated as below |
| Conventions (i) | Conventions (i)–(ii) | reworded: universe 0 is a special case (RGTC Convention (i)); hits and tracking at points defined here, with API |
| Conventions (ii) | Conventions (iii) | same |
| Conventions (iii) | Conventions (iv) | same; "Part IV Conventions (ii)–(iii)" cited |
| Conventions (iv) | Conventions (v) | reworded: (EB) always by route ("(EB) used"), as the filed convention allows |
| Conventions (v) | Conventions (vii) | reworded: file and declaration, no line numbers |
| §1(a) | 1.1 | (i) cited: SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) (b), as in Part IV Conventions; (ii) same, with the general form an SSF addition |
| §1(b) | 1.2 | same |
| §1 Needs addition (Frobenius and thickenings) | clauses 1 and 3 cited: SSF Layer 0 (its section on Frobenius on line bundles…) (a), (b); clause 2 is gap frobenius-through-a-thickening | moved |
| §2 | Conventions (ii) | cited: TwistedBundlesAndHermitianPencilsPartIV §§2.1–2.3 |
| §3 | 3.1 | same, with the perfect-field form beside it |
| §4 | 4.1 | same, with the perfect-field form beside it |
| §4 Needs additions | 0.1 (fixed pull-back, stated here); gap negative-twists-and-kernel-bundles-on-curves | moved |
| §5 | 11.1 (statement) | moved; reworded: "given (EB)" read as "(EB) used" (filed Conventions (iv)) |
| §6(a)–(c) | 6.1–6.3 | same |
| §7(a)–(b) | 7.1–7.2 | same |
| §7(c) | 7.3 | reworded: "given (EB)" read as "(EB) used" |
| §8(a)–(b) | 8.1–8.2 | same |
| §8(c) | 8.3 | same, with the infinite-field form beside it |
| §8(d) | 8.4 | same |
| §8 Needs additions | gaps general-position-and-unit-locus-covers, generation-along-thickenings | moved (generation along thickenings to SSF Layer 2, not §4.6) |
| §9(a)–(b) | 9.1–9.2 | same |
| §9 Needs addition (fixed determinant) | gap deformation-with-fixed-determinant | moved |
| §10(a)–(c) | 10.1–10.3 | same |
| §10 Needs addition (nonspecial twists) | gap simultaneously-nonspecial-twists | moved |
| §11 | 11.1 (route) | moved |
| §12(a) | 12.1 | same (general field form beside it); "Part I §6(c)–(d)" follows the text to TwistedBundlesAndHermitianPencilsPartIV §§0.3–0.4, where Part I's README places it; "Br X" written H²(X, 𝔾_m), Part I's convention |
| §12(b) | 12.2 | same; "the panel of B" is smooth by RGTC §1.3, noted |
| §12(c) | 12.3 | same (per-characteristic form beside it) |
| §12(d) | 12.4 | reworded: "the fourth form of the rank test with the planar input" named as RankTestsAndBlockApproximation §§6.2 and 8.7 with PlanarPricesInPositiveCharacteristic §6.4 |
| §13(a) | Scope and ownership, "The formal route to the surface statement" | moved; reworded: DCS cited by name and subject (ids not resolvable here); AS line numbers dropped |
| §13(b) | Scope and ownership, "Comparison with the manuscript" | moved; reworded: printed numbers and pages, no main.tex lines |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References, sources.toml | same keys |

Id translations used (filed → roadmap): Part I §3(a), §4(a)–(e), §5(b) → §§3.1, 4.1–4.5, 5.2; Part I
§6(c)–(d) → Part IV §§0.3–0.4. Part II §16 → Part II 4.3 (prose); Part III §20(a)–(b), §24(a)–(b), §25 →
20.1, 20.2, 24.1, 24.2, 25.1. Part IV §§1, 2(a)–(d), 3(a)–(b), 12(a) → §§1.1–1.2, 2.1–2.4, 3.1–3.2, 12.1.
RGTC §1(a)–(d), §2(a)–(c), (f), (h), §3(a) → §§1.1–1.4, 2.1–2.3, 2.6, 2.8, 3.1; RGTC II §§8(c), 14(c),
15(a)–(c) → §§8.3, 14.3, 15.1–15.3. RGTC "§2 / §3 / §5 / §7 Needs" → SSF Layer 0 (direct images along
affine morphisms) / AMAG Layer 1 (regularity) / SSF Layer 2 (divisor sequences; filed "SSF §5.9" is
the intersection pairing and does not apply) / SSF Layer 2 (top cohomology).

## Beyond the filed text

- 0.1 as a section of this roadmap; the general forms of 3.1, 4.1 (perfect fields), 8.3 (infinite fields),
  12.1 (any field), 12.3 (per characteristic) and 6.1(a) (commutative groups).
- 11.2, the three named statements and the compression statement without hypothesis.
- The API of hits and tracking, the uniqueness of returns, and all Checks listed in the table above.
- The general-route clarifications of 3.1: D is regular at its marks, the dimension count over a perfect
  field, and the flatness of the thick curves. Also those of 4.1: the two-parameter vanishing through 0.1
  and the corner degree bound.
- The statement under Scope that this roadmap does not assert the exclusion statement without its inputs.

## Doubts about the filed text

- No filed statement appears false. In filed §3's route, the bound "χ(E) ≤ p^q for large q" is stronger
  than what fitness needs (≤ 3·r·p^q·d). It is harmless, and the route here writes the needed bound.
- Filed §4's (regular), (corner) and (positive) appear to hold over every field of characteristic p. The
  flatness argument and the projection formula do not use perfectness. They are stated over perfect
  fields as the source supports.
- The statuses "proved in the collection's Lean development" agree with the files read. Exceptions:
  RegularPull.lean, PathLayers.lean and the step files of SteinerBundles and JacobianSampling, not
  cached. Their status stays as filed.

## Triage decisions not carried

- D4: 12.5, 13.1, 13.2 (Decision 2).
- D8: dropping "given injectivity at the generic point" and "given compression" from 12.1–12.4
  (Decision 3); adding a smoothness hypothesis to 12.2 (Decision 6).
- D2: sections 2.1 and 5.1 (the cited notions are Conventions (ii); availability is 11.1, with its route,
  in build order).
- D3: DCS ids (Decision 7).
