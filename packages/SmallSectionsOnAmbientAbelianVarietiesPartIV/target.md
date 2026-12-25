Verdict: part-ii
Name: SmallSectionsOnAmbientAbelianVarietiesPartIV
Base: SmallSectionsOnAmbientAbelianVarieties
Owner: none

# Small sections on ambient abelian varieties, Part IV: sections pulled back by multiplication by n with their fees, rounding at finitely many places, descent by traces, the two spanning interfaces, and the uniform bound for the heights and fields of the points cut by small sections

Filed as board issue #45363. The filed text (`packages/SmallSectionsOnAmbientAbelianVarietiesPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C10 and the general statements G1–G4 below. The report
(`reports/TARGET-SmallSectionsOnAmbientAbelianVarietiesPartIV.md`) records the searches, the check
of every filed Lean locator, the routes checked by hand, and the consumer census.

The most important items:
- **The headline holds as filed.** The class of uniform bounds has an instance with the constant
  1000·U² (§18). I checked by hand the routes of §§12–17: the factorisation of interpolation
  determinants, the product-formula bound, avoidance and probes, the arithmetic of the constants,
  the total height and the cost of the field of a zero. Every step holds as written (report).
- **Nothing here is planned elsewhere.** No roadmap on main, no open pull request, no board design
  and neither library states sec(n, l), fees, small sections, the trace descent with weights, the two
  spanning interfaces, or the uniform bound. Four open targets of the family AbelianTorsorPoints
  (Parts II–V) cite this part by its filed section numbers. They are consumers, and the class API
  defined here (§9(c)) gets its term there.
- **C4: "TateShafarevichFiniteness §4(a)" does not exist.** On main that roadmap has three layers
  (1.1–3.5) and no §4. No filed revision adds one. Its objects have owners in the family:
  - Standard and the law data ν_n: AmbientAbelianVarietiesPartII 5.4(b);
  - twists with their action, centres and cocycles, "killed by m" and "Hard": AmbientAbelianVarietiesPartV §2(a)–(b);
  - Simple: AmbientAbelianVarietiesPartV §9(e).
- **Statuses.** The class of place data is closed by LocalDifferentsThroughEmbeddings 3.8(g) (that
  triage's G1). So the filed "T1 given the instance of the class of place data" becomes T1
  (C7). With its class arguments, §18 is T1. Its form with no class argument (G4) inherits T2 from
  two upstream terms: the MetricKit term (AmbientAbelianVarietiesPartIII 2.6(e)) and the torus
  headline (AmbientAbelianVarietiesPartIV 2.7(a)).
- **G1–G3 are free generalisations.** §12 is linear algebra over any field (G1). The avoidance
  lemma §14(a) holds for any absolute value, given separated sample points (G2). The dimension
  bound §4 holds for every nonempty projective set with exponent dim X, with no Hilbert data (G3).

## Scope

This is Part IV of a four-part family. The family had three parts when Parts I–III were triaged;
this filing adds the fourth.

| Part | Roadmap | State on the board | Subject (filed) |
| --- | --- | --- | --- |
| I | SmallSectionsOnAmbientAbelianVarieties | design #43379 (triage file on board main) | transverse intersections, generation of forms in high degree, Hilbert data and Bertini classes |
| II | SmallSectionsOnAmbientAbelianVarietiesPartII | design #43398 | Hilbert data and weighted jets, the instances of the two classes |
| III | SmallSectionsOnAmbientAbelianVarietiesPartIII | design #43397 | ramification tools |
| IV | this roadmap | target #45363 | small sections, rounding, descent by traces, spanning interfaces, the uniform bound |

**Why `part-ii`.** The part continues the family in its direction of supply. It uses:
- Part I: transversality, interpolation bounds, the count e·d^g with its class, Hilbert growth, and
  dim forms_d ≤ (d + 1)^#ι (filed Part I §§5(a), 7, 8(a), 9(c), 11, 13(a));
- Part II: the instances of the two classes of Hilbert data (Part II §15(b));
- Part III: residue-wide fields and the field of a smooth point (Part III §§7(a), 7(c), 8(b)).

None of Parts I–III uses this part. They predate it and name no section of it. So supply runs one
way, from Parts I–III to Part IV. Part I is the base by name, as in the Part II and Part III triages.
The material is not a Part II of AmbientAbelianVarieties or of EllipticCurveTorsorPoints. It is
built on both. The filer places it in this family, whose subject (forms of high degree on an
ambient abelian variety, and the points they cut) it shares.

The part restates 23 files of the collection's Lean (OAI26lib) under
lean/OAI/NumberTheory/ShaAV/Seed: Sec, SecBasic, SecLine, SecHeight, SecPower, SecDim, SecCI,
SecRound, SecCRT, Trace, SpanAPI and SpanPlain; and Volume/{API, Setup, Factor, DetEstimate, Bound,
Avoid, Probe, Arith, Height, Cost, Theory}. It has two layers, named by their mathematics, plus a
closing record:

- **Layer 1, sections on an ambient abelian variety** (filed §§1–9):
  - sec(n, l), meters, fees and small sections, with their calculus (§1);
  - sec(n, l) as the sections of ([n]*O(1))^l, and the height of a meter (§2);
  - products, powers and spanning (§3);
  - dimension bounds (§4);
  - transverse intersections in section coordinates (§5);
  - rounding at finitely many places (§6);
  - the Chinese remainder step on a twist killed by n (§7);
  - small weights and descent by traces relative to a subfield (§8);
  - the tube bound, the classes PlainAPI and API, and the term of PlainAPI (§9).
- **Layer 2, the uniform bound for the points cut by small sections** (filed §§10–18):
  - the report, Bound(X, C) and the class Theory, with the twisted and plain uses (§10);
  - parameters and data (§11);
  - factorisation of interpolation determinants (§12);
  - determinant estimates at a world and the global bound by the product formula (§13);
  - avoidance and probes (§14);
  - the arithmetic of the constants (§15);
  - the total height of the zeros (§16);
  - the cost of the field of a zero (§17);
  - the instance of Theory, the headline (§18).
- **Closing record** (filed §19): what the manuscript M2 states, one line per difference.

**Not here** (owned elsewhere, cited, never restated):
- *Amb, AutC, alg, fixers, pads, padQ, worlds, field-finite functions, asum, adelicCost, the
  product formula, the class of place data:* LocalDifferentsThroughEmbeddings (design #43302).
- *rdLog and rdLog ≥ 0:* PressureLawsAndTaggedPackets (open pull request, in the merge order), as
  LocalDifferentsThroughEmbeddings' "Owned elsewhere" records.
- *Projective sets, forms_d, ambient abelian varieties, coordinates, conjugation, Algebraic,
  rational points:* AmbientAbelianVarieties (design #43359).
- *Lines, sections Γ(O(1)^k), presentations, Standard, the law data ν_n:*
  AmbientAbelianVarietiesPartII (design #43358).
- *Slacks, peaks, chord_w, weight_w, MetricKit and its term, height:* AmbientAbelianVarietiesPartIII
  (design #43370).
- *SmoothKit, DiscKit, TorusKit, density of torsion and detection of forms by torsion:*
  AmbientAbelianVarietiesPartIV (design #43368), with the instances in ArcsAndDiscs II–III.
- *Actions of a fixer, actAll, Modest, twists, killed by m, Hard, Simple, rationality of torsion:*
  AmbientAbelianVarietiesPartV (target #45362, claimed). Fields of definition and orbits for any
  action: EllipticCurveTorsorPoints 3.7(e) (C5).
- *Covariance, conj_g, representative pads, small integers spanning K, approximation of covariant
  sections:* EllipticCurveTorsorPointsPartII (design #43349).
- *Descent by traces over ℚ for an action of AutC, isometries of pads:* EllipticCurveTorsorPointsPartIII
  (design #43339) 2.8(c)–(d) and 3.11(e). The span and root discriminant of the field of a point:
  its 2.10a(ii)–(iii), reached through Part III 3.8(b).
- *Determinant bounds by rows:* Tau Ceti `Matrix.abv_det_le_factorial_prod` (ArithmeticInterpolationDeterminants
  4.1 on main) and `Matrix.abv_det_le_prod_of_le`.
- *The term of the class API* (§9(c)): AbelianTorsorPointsPartIV §17(b) (open target #45388), a
  consumer. It is named in prose only, never on a Needs line (C8).
- *Comparisons only:* HeightsRationalPointsAndObstructions 5.9b (projective heights, arithmetic
  Bézout), 5.9e (small sections on products), 5.10c (Siegel's lemma and the small section),
  5.17b and 5.17g (adelic and canonical metrics, h(A) = 0); ArakelovGeometryAndAbelianHeightsPartII
  §4.3 (Hilbert–Samuel counts of small sections). None is used by a route here.

**Consolidation.** I compared every open target and design on the board with this one by object
(report). None plans the same theory, so the verdict is not a merge:
- *AbelianTorsorPoints* I–VI (#45385–#45390). Parts II–V cite this part's filed ids: Part II
  §1(g); Part III §§1(e), 1(h), 2(a), 7(c), 7–8, 18; Part IV §§1, 1(f), 1(h), 4, 8(b), 9(a)–(d);
  Part V §§6(c), 10(c), 17(b), 18. They build on this part:
  - Part IV writes §9's tube statement and spanning statement as hypotheses of its own sections
    and proves the term of the class API (its §17(b)). That is a note for its triage: it should
    cite §9(a)–(c) here and not restate them.
  - Part III's "small sections for a seed" is a different class (Seed/Small/*.lean) that uses
    §§1, 2, 7, 8 and 18 here.
  - Parts I and VI cite no section of this part.
- *AmbientAbelianVarietiesPartV* (#45362, claimed) supplies Inputs 1–3 (C3). It cites no section of
  this family, so no cycle arises.
- *EllipticCurveTorsorPointsPartIII* (#43339): its 2.8(c)–(d) is the trace descent for F = ℚ and
  an action of AutC, without weights. §8(b) here is the relative form with weights and needs only a
  map that is multiplicative on fixer F. The two are a special case and its generalisation, not
  two owners (C5).
- *SmallSections* I–III, *AmbientAbelianVarieties* I–IV, *ArcsAndDiscs* I–III,
  *LocalDifferentsThroughEmbeddings* I–II and *EllipticCurveTorsorPoints* I, II, IV, V: suppliers
  or unrelated parts. None defines sec(n, l), fees, Report, Bound or the class Theory.
- *Main and open pull requests:* searches for "small section", "interpolation determinant",
  "descent by trace", "trace-dual", sec(n, l)/SmallSec and torsion rows found only the comparisons
  listed above (report).

## Corrections and conventions (binding on the design)

- **C1, section ids.** Minor id = filed § number, as the family does.
  - Layer 1 is 1.1–1.9 and Layer 2 is 2.10–2.18. The closing record keeps the number 19, as a
    closing section 19 or as 2.19. If a check refuses ids that are not contiguous, use 2.1–2.9
    for Layer 2 and give a table.
  - Clause letters stay as filed. Four open targets cite filed ids (Consumers), so no filed id may
    move.
  - New items take suffixed ids: 1.4a (G3), 2.12a (G1), 2.14(a′) (G2), 2.18a (G4).
  - The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n, and
    carry a table from every filed §k(x) to its place.
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name, never
    by line. Write the names unbackticked, for example "Seed/Volume/Theory.lean (instanceTheory)".
  - All 23 restated files and the 7 convention files were read at commit 25d68c0, together with
    ShaFiniteness/Adelic/Sections.lean and RankCircuits/Place/Complete.lean. Every filed
    `File:L` lands on the declaration it names (report).
  - M2 (OAI26TSF) is cited by printed number and page only. The filed "l." numbers are lines of
    the LaTeX source and are not used. Pages (printed = position):
    - §2.2 begins on p. 20: Definition 2.7 p. 20; Definition 2.8 with (2.2) and the spanning by
      pairwise products of small integers p. 21; Definitions 2.9 and 2.10, the inequality for
      h(Y·div s) and the mean height bound p. 22;
    - Lemma 2.13 p. 28. Its proof: the translated theta divisors, the scaling and the trace-dual
      basis p. 29; "Approximating local sections over the auxiliary field" p. 30; the bound on the
      different through the Jacobian p. 31;
    - §2.6 begins on p. 33; Definition 2.15 and Lemma 2.16 p. 34;
    - §2.7 begins on p. 35; the rounding modulo p·q₀ and the height of each root p. 36.
- **C3, supplier ids.** Cite the family's suppliers by the ids their triages fix. Where a design's
  own table renumbers, follow it.

  | Supplier (state) | filed § cited | id |
  | --- | --- | --- |
  | LocalDifferentsThroughEmbeddings (design #43302) | Notation; §1(d); §2(b); §§1–3; §8(a); the instance; §§10–12 | Notation; 1.1(d); 1.2(b); 1.1–2.3; 3.8(a); 3.8(g) (G1 there); 4.10–4.12 |
  | AmbientAbelianVarieties (design #43359) | §1(b); §6(a)–(b) | 1.1(b); 2.6(a)–(b) |
  | AmbientAbelianVarietiesPartII (design #43358) | §1(b); §2; §4(b); "TateShafarevichFiniteness §4(a)" for Standard and ν_n | 4.1(b); 4.2; 5.4(b); 5.4(b) (C4) |
  | AmbientAbelianVarietiesPartIII (design #43370) | §1(a); §3; §6 with §6(a) law (6), §6(b)–(e); §8(a), (c); §10, §10(c) | 1.1(a); 1.3; 2.6 with 2.6(a) law (6), 2.6(b)–(e); 2.8(a), (c); 2.10, 2.10(c) |
  | AmbientAbelianVarietiesPartIV (design #43368) | §3(e); §4(f); §6(b); §7(b) | 1.3(e); 1.4(f); 2.6(b); 2.7(b) |
  | AmbientAbelianVarietiesPartV (target #45362, claimed) | §1(a); §1(e); §2(a)–(b); §4(d); Simple | filed ids §1(a), §1(e), §2(a)–(b), §4(d), §9(e); follow its triage's table |
  | ArcsAndDiscsOnAmbientAbelianVarieties (design #43380) | §17 | 3.17 |
  | ArcsAndDiscsOnAmbientAbelianVarietiesPartII (design #43381) | §19 | 4.19 |
  | ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (design #43382) | §14(c) | 2.14(c) |
  | EllipticCurveTorsorPoints (design #43338) | Part III's Conventions (i), (iv) | 3.7(e) (C5) |
  | EllipticCurveTorsorPointsPartII (design #43349) | §1(a); §2(b); §5, §5(a), §5(c) | 1.1(a); 1.2(b); 1.5, 1.5(a), 1.5(c) |
  | EllipticCurveTorsorPointsPartIII (design #43339) | §8(d); §11(e) | 2.8(d) (with 2.8(c)); 3.11(e) |
  | SmallSectionsOnAmbientAbelianVarieties (design #43379) | Notation; §5(a); §7, §7(a)–(b); §8(a), (d); §9(c); §11(b), (c); §13(a) | Notation; 2.5(a); 2.7, 2.7(a)–(b); 3.8(a), (d); 3.9(c); 3.11(b), (c); 4.13(a) |
  | SmallSectionsOnAmbientAbelianVarietiesPartII (design #43398) | §15(b) | 4.15(b), with its G1 4.15(c) |
  | SmallSectionsOnAmbientAbelianVarietiesPartIII (design #43397) | Conventions (i)–(iv); §7(a), (c); §8(b) | EllipticCurveTorsorPoints 3.7(e) with 3.8a there; 3.7(a), (c); 3.8(b) |

- **C4, the missing "TateShafarevichFiniteness §4(a)".**
  - The filed Conventions take projective sets, ambient abelian varieties, twists, T.act, T.ctr(e),
    the cocycle, Simple, Standard and ν_n from "TateShafarevichFiniteness §4(a)". On main that
    roadmap ends at 3.5, and no board target revises it. AmbientAbelianVarietiesPartV and the
    AbelianTorsorPoints targets name the same phantom section.
  - Cite instead:
    - projective sets, forms, ambient abelian varieties and coordinates: AmbientAbelianVarieties
      Notation, 1.1 and 2.6(a);
    - Standard and the law data ν_n: AmbientAbelianVarietiesPartII 5.4(b);
    - twists of an additive action (here X.auto(d) = X_F of AmbientAbelianVarietiesPartV §1(e)),
      with ∗, centres c_e, cocycle z_T, "killed by m" and "r-hard": AmbientAbelianVarietiesPartV
      §2(a); the identity g∗x = z_T(g) + gx: its §2(b);
    - Simple: AmbientAbelianVarietiesPartV §9(e).
  - TateShafarevichFiniteness (main) stays the family's end goal, named in prose. No Needs line
    cites it.
  - If AmbientAbelianVarietiesPartV's triage moves these notions, follow it. Only one owner may
    result.
- **C5, ownership boundaries.**
  - *(a) The action calculus.* The filed "Part III, Conventions on actions and fields of definition
    (i)–(iv)" is EllipticCurveTorsorPoints 3.7(e), with SmallSectionsOnAmbientAbelianVarietiesPartIII
    3.8a (SSA III triage, C4). Cite these. actAll and Modest are not in 3.7(e): cite
    AmbientAbelianVarietiesPartV §1(a). Restate none of them.
  - *(b) The field of a smooth point.* Part III 3.8(b) is the instance, for the restricted action,
    of EllipticCurveTorsorPointsPartIII 2.10a(iii). §17(b) cites Part III 3.8(b) as filed, and the
    route says once that it is that instance.
  - *(c) Covariance and conj_g for any map.* EllipticCurveTorsorPointsPartII 1.5(a) is worded for an
    action of AutC. §§1, 6–8 and 10 use act = T.actAll, which is not an action of AutC. Its
    restriction to fixer F is an action. The design states once in the Conventions which facts hold
    for any map act : AutC → X → X, each with a one-line route:
    - covariance over K is invariance under conj_u for every u fixing K;
    - conj_(gh) = conj_g∘conj_h whenever act(gh) = act(g)∘act(h) and act(h⁻¹g⁻¹) = act(h⁻¹)∘act(g⁻¹);
    - conj_g is g-semilinear.

    I checked that the route of §8(b) needs no more than these and act(gh) = act(g)∘act(h) on
    fixer F. It does not need act(1) = id (report). If EllipticCurveTorsorPointsPartII's design
    states them for any map, cite it instead.
  - *(d) Descent by traces.* §8(b) is new: it is relative to F ≤ K, carries the weights SmallW, and
    asks only that act be multiplicative on fixer F. EllipticCurveTorsorPointsPartIII 2.8(c)–(d) is
    its case F = ℚ with act an action, and V-membership only. The route of §8(b) cites 2.8(d), and
    Mathlib `NumberField.canonicalEmbedding.latticeBasis`, for the recovery step: the vectors
    (σ(b_i))_σ form a basis of ℂ^(Arch K). For a ℚ-basis of integers b, this follows from an
    integral basis by an invertible rational matrix. Say in a remark that 2.8(d) is the special
    case.
  - *(e) The class API.* §9(c) defines it and states no instance. Its term is AbelianTorsorPointsPartIV
    §17(b), a later roadmap. Name it in prose ("its term is proved in a later roadmap of the
    family"), never on a Needs line.
- **C6, cite the libraries' general forms in the routes.**
  - **§13(a), the determinant.** Tau Ceti `Matrix.abv_det_le_factorial_prod` (any absolute value,
    factor #ι!) and `Matrix.abv_det_le_prod_of_le` (nonarchimedean, no factor), with Mathlib
    `Nat.factorial_le_pow` for #ι! ≤ #ι^#ι. The filed bound is their instance at a world.
  - **§13(a), the sum.** Mathlib `AbsoluteValue.sum_le` (triangle inequality) and
    `IsNonarchimedean.apply_sum_le_sup` (ultrametric).
  - **§13(b), the product formula.** LocalDifferentsThroughEmbeddings 4.12. Its classical form is
    Mathlib `NumberField.prod_abs_eq_one`.
  - **§14(a), the samples at a finite world.** The filed route takes N separated algebraic points
    from Part III 3.7(c) (with F = ℚ, S = ∅), as the Lean does (enlargeResidue). A lighter route
    is allowed: for a prime m > N with m ≠ p, the powers ζ^k (k < N) of ζ = exp(2πi/m) are
    pairwise at distance 1 at every pad over p, by Part III 1.1(a) and 1.1(c). That route makes
    §14 independent of 3.7(c). The design picks one and lists it on the Needs line.
- **C7, statuses and closed classes.**
  - Statuses as filed, with one change. The class of place data is closed by
    LocalDifferentsThroughEmbeddings 3.8(g), that triage's G1, also applied in the
    EllipticCurveTorsorPointsPartII and SmallSectionsOnAmbientAbelianVarietiesPartIII triages. So
    §6(a), §6(c), §7(c), §8(b), §17(b)–(c) and §18 are T1, not "T1 given the instance".
  - Fallback: if that design drops 3.8(g), restore the filed wording.
  - Definitions as filed: §1(a)–(b), §6(b) (its last clause T1), §9(a)–(c), §10(a)–(c),
    §11(a)–(b). Every other lettered clause is T1.
  - §18 and §9(d) carry their class arguments as filed and are T1 with them.
  - G4 removes the class arguments. It inherits two T2 statuses: the MetricKit term
    (AmbientAbelianVarietiesPartIII 2.6(e), which stays T2 by that triage's C3) and the torus
    headline (AmbientAbelianVarietiesPartIV 2.7(a), T2 by its C3). The TorusKit instance 2.7(b)
    goes through 2.7(a). G4 says so in its status line.
  - State once in the Conventions which term closes each class argument (the filed paragraph after
    §18), with the ids of C3.
- **C8, direction of supply and merge order.**
  - None of the family is in `merge-order/ORDER.txt`. This part must come after:
    SmallSections I–III; AmbientAbelianVarieties I–V; ArcsAndDiscs I–III;
    LocalDifferentsThroughEmbeddings (Part I); EllipticCurveTorsorPoints I–III; and
    PressureLawsAndTaggedPackets (in the order).
  - ArithmeticInterpolationDeterminants, HeightsRationalPointsAndObstructions,
    GroebnerEliminationAndBezout and TateShafarevichFiniteness are on main.
  - It must come before AbelianTorsorPoints II–V, which cite it. No Needs line here names
    AbelianTorsorPoints.
  - No section of SmallSections I–III may cite this part.
- **C9, names.** Record each homonym once, at first use:
  - "Bound": Volume.Bound(X, C) of §10(b) is not CI.Bound X r (SmallSections I 2.7(b)). Write the
    latter "CI.Bound" throughout.
  - "Theory": the class of uniform bounds (§10(c)) is neither CI.Theory (SmallSections I 3.11(b))
    nor NNTheory (3.8(d) there).
  - "weight": weight_w of AmbientAbelianVarietiesPartIII, not the weights wt of SmallSections'
    jets, nor the weight ω of SmallW (§8(a)). Rename ω, for example to ϖ, if a clash arises.
  - "probe" (§14(b)) is already a name in SmallSectionsOnAmbientAbelianVarietiesPartIII (its C8).
    Qualify it ("probe section") or rename one of them.
  - "volume" (§12) is the interpolation determinant vol(row, k, v), not a measure.
  - "trace" is tr_x f (§8), not the field trace. "report", "meter" and "fee" are the collection's
    names; define them at first use.
- **C10, the acceptance test.** Most statements speak of carriers that suppliers define: worlds and
  asum (LocalDifferentsThroughEmbeddings), forms and ambient abelian varieties (AmbientAbelianVarieties),
  weight_w and height (AmbientAbelianVarietiesPartIII). `Suggested.lean` can sign them only by
  importing those roadmaps' acceptance modules, which must exist and come earlier.
  - Otherwise it signs the statements that need only Mathlib and Tau Ceti:
    - G1 (2.12a), over any field;
    - G2 (2.14(a′)), for `AbsoluteValue k ℝ`;
    - the two inequalities of §15;
    - the determinant bound of §13(a) for an absolute value on ℂ, in its general form.
  - It then states the rest in the README. It must not restate the suppliers' tower of definitions.
  - Report and Bound are Prop-valued. Parameters and Data are structures of data; if signed, they
    are definitions, not sorry'd data.

## General statements beside the filed ones (binding)

- **G1. Factorisation of interpolation determinants over any field** (new 2.12a; T1).
  - Statement: filed §12 with ℂ replaced by any field k. E is a finite-dimensional k-space of
    functions X → k, T ⊆ X with restriction to T injective on E, root : Z → X with Z finite, and
    K, B ⊆ k^X with span K = {g ∈ E : g∘root = 0} and the g∘root (g ∈ B) spanning k^Z. Let
    p₀ : X → k with p₀·B ⊆ E and p₀(root z) ≠ 0. Then there are m, rows in T, k_i ∈ K and
    b_z ∈ B with m + #Z ≤ dim E and vol(row, k, p₀·b) ≠ 0, such that
    vol(row, k, p·b)·Π_z p₀(root z) = vol(row, k, p₀·b)·Π_z p(root z) for every p with p·B ⊆ E.
  - Route: the filed one, verbatim. It uses only linear independence, the diagonal factorisation
    R(q) = diag(q∘root)·R(1) and a block-triangular change of columns.
  - The filed §12 is the case k = ℂ and stays as filed.
- **G2. Avoidance for any absolute value** (new 2.14(a′); T1).
  - Statement: let k be a field with an absolute value |·|, ι and Z finite, x : Z → ι → k,
    i : Z → ι, and N > #Z. Let t_0, …, t_(N−1) ∈ k with |t_j| ≤ 1 and |t_j − t_j′| ≥ δ > 0 for
    j ≠ j′. Then some a ∈ {t_0, …, t_(N−1)}^ι has δ·|x_z(i z)| ≤ 2·|Σ_j a_j·x_z(j)| for every z.
    If |·| is nonarchimedean, δ·|x_z(i z)| ≤ |Σ_j a_j·x_z(j)|.
  - Route: the filed counting argument. For each z and each choice of a off i(z), at most one value
    at i(z) is bad, so at most #Z·N^(#ι−1) < N^#ι choices are bad for some z. Use the triangle
    inequality in general and the ultrametric inequality when |·| is nonarchimedean. The Lean's
    avoid_of_sample (Seed/Volume/Avoid.lean) is this statement at a world.
  - The filed §14(a) is the instance at a world:
    - at an archimedean world, t_j = j/N and δ = 1/N, which gives the loss 2N;
    - at a finite world, the samples of C6 with δ = 1, which give the loss 1.
- **G3. Dimension bounds without Hilbert data** (new 1.4a; T1).
  - Statement: for every nonempty projective set X ⊆ ℙ(ℂ^ι) there is C ≥ 1 such that
    d^δ ≤ C·dim forms_d(X) and dim forms_d(X) ≤ C·d^δ for every d > 0, where δ = dim X. If X is
    Standard, the same C gives (n²l)^δ ≤ C·dim sec(n, l) and dim sec(n, l) ≤ C·(n²l)^δ for
    n, l > 0.
  - Route, in four steps:
    - dim forms_d(X) is the Hilbert function of S/I(X) (AmbientAbelianVarieties 1.1(c)), equal for
      large d to a polynomial P (GroebnerEliminationAndBezout 4.1);
    - deg P = δ and its leading coefficient is positive (GroebnerEliminationAndBezout 4.3, 4.5);
    - dim forms_d(X) > 0 for every d, since some coordinate is nonzero at a point of X;
    - conclude by §1(e).
  - The filed §4 is the case in which NNData and NNTheory hold and δ = g(X): by
    SmallSectionsOnAmbientAbelianVarietiesPartII G3 (4.15(d)), deg P_X = g. It stays as filed.
- **G4. The uniform bound and the plain supply with no class argument** (new 2.18a).
  - (i) For every choice of Hilbert data (an instance of NNData) satisfying NNTheory, the class
    Theory of §10(c) holds. No other class argument is needed:
    - CI.Theory is closed by SmallSections I 3.11(c);
    - SmoothKit by ArcsAndDiscs II 4.19;
    - MetricKit by AmbientAbelianVarietiesPartIII 2.6(e);
    - DiscKit by ArcsAndDiscs III 2.14(c);
    - TorusKit by AmbientAbelianVarietiesPartIV 2.7(b);
    - the class of place data by LocalDifferentsThroughEmbeddings 3.8(g).

    Such Hilbert data exist (SmallSectionsOnAmbientAbelianVarietiesPartII G1, 4.15(c)). With
    4.15(d) there, the count clause reads #zeros(f) = deg(X)·(n²l)^g, independent of the chosen
    data.
  - (ii) PlainAPI (§9(b)) holds.
  - (iii) In (i), the cost clause holds at every zero x. Every zero is A-smooth and F ≤ K are
    number fields, so A.field K x is a number field (EllipticCurveTorsorPoints 3.7(e)).
  - Status: T1 given AmbientAbelianVarietiesPartIII 2.6(e) and AmbientAbelianVarietiesPartIV
    2.7(a)–(b), which are T2 there (C7).

## Final targets

Notation as in the filed Conventions, with the corrections of C4–C5 and the ids of C1 and C3.
Locators are into OAI26lib by file under lean/OAI/NumberTheory/ShaAV and declaration (C2).

1. **The instance of the class of uniform bounds (headline, 2.18; Seed/Volume/Theory.lean,
   parameters, instanceTheory).**
   - Under NNData, CI.Theory, MetricKit, TorusKit and NNTheory, for every X that is Standard and
     Algebraic, Bound(X, 1000·U²) holds. Here U is any upper bound of the six numbers 1 + r,
     asum(log slack_X), 4·X.e, X.g, #ι and C_X·(1 + r)^g, with r ≥ 2 an integer such that
     CI.Bound X r holds, and C_X the constant of §4.
   - That is, for every number field F, every Modest action A of fixer F on X whose smooth points
     are the points rational over alg, every number field K ⊇ F, every map act agreeing with A on
     fixer F, and all n, l > 0 and H ≥ 1, the following holds. Let the SmallSec(n, l, act, K, H)
     span sec(n, l), and let f be g small sections with the geo_(n,l) f_i transverse in degree
     n²l. Then:
     - zeros(f) is finite and nonempty, with #zeros(f) = X.e·(n²l)^g;
     - zeros(f) is stable under A.orbit K, and its points are A-smooth and rational over alg;
     - Σ_(x ∈ zeros f) n²l·height(x) ≤ #zeros(f)·1000U²·(H + l + log(n²l));
     - adelicCost(A.field K x) ≤ 1000U²·(adelicCost K + H + n²l·height(x) + (log n²l)²) at
       every zero x.
   - Status T1 (C7).
2. **G4** (2.18a): the same with no class argument beyond the Hilbert data, and PlainAPI outright.
   T1 given the two upstream T2 terms of C7.
3. **The total height and the cost of the field of a zero (2.16, 2.17; Seed/Volume/Height.lean,
   height; Seed/Volume/Cost.lean, field_rank, field_rd, cost).** As filed. T1.
4. **Interpolation determinants and the global bound (2.12, 2.13; Seed/Volume/Factor.lean,
   volume, volume_factor; Seed/Volume/DetEstimate.lean, sum_estimate, det_estimate;
   Seed/Volume/Bound.lean, bound).**
   - As filed: §12, and §13(a)–(b).
   - In §13(b): E, T, root, K, B as in §12 with Z nonempty, dim E ≤ D, A ≥ 0, row bounds a(x, ·)
     field-finite with asum ≤ A, and multipliers at every world bounded below at the roots by
     exp b(z, ·). Then Σ_z asum b(z, ·) ≤ D·(log D + A).
   - T1.
5. **Avoidance and probes (2.14; Seed/Volume/Avoid.lean, avoid; Seed/Volume/Probe.lean, probe).**
   As filed. T1.
6. **The arithmetic of the constants (2.15; Seed/Volume/Arith.lean, total_arith, cost_arith).** As
   filed. T1. Both inequalities were checked line by line (report).
7. **The report, Bound, the class Theory, parameters and data (2.10, 2.11; Seed/Volume/API.lean,
   Report, Bound, Theory, Bound.twist, Bound.plain; Seed/Volume/Setup.lean, Parameters, Data).**
   Definitions, with (d)–(e) of §10 and (c) of §11 T1.
8. **Rounding and the Chinese remainder step (1.6, 1.7; Seed/SecRound.lean, round, Target, Near,
   round_pair; Seed/SecCRT.lean, secCRT).**
   - (a) Let s span sec(n, l) by SmallSec(n, l, act, K, B), under hypothesis (M). Then there is
     f that is SmallSec(n, l, act, K, B + log dim sec(n, l) + adelicCost K + Σ_(p∈S) prec(p)·log p).
     At every representative pad e over p ∈ S, fee(fin e, f − t(p, e), x) ≤ p^(−prec p)·r
     whenever every b ∈ s has fee ≤ r there.
   - The same on a twist killed by n.
   - T1 (C7).
9. **Descent by traces relative to a subfield (1.8; Seed/Trace.lean, SmallW,
   mem_span_smallW_of_conj).**
   - Hypotheses: F ≤ K with K a number field; act multiplicative on fixer F; f covariant over K;
     for every g fixing F, conj_g f ∈ V and SmallW(ω, B, conj_g f); and
     log[K : ℚ] + adelicCost K + 1 + B ≤ H.
   - Conclusion: f lies in the ℂ-span of the s ∈ V that are covariant over F with SmallW(ω, H, s).
   - T1 (C5(c)–(d), C7).
10. **The spanning interfaces (1.9; Seed/SpanAPI.lean, TubeBound, PlainAPI, API;
    Seed/SpanPlain.lean, plainAPI).** The definitions (a)–(c) and the term (d): under MetricKit,
    PlainAPI holds with C = a·b. T1.
11. **Sections, fees and small sections (1.1–1.5; Seed/{Sec, SecBasic, SecLine, SecHeight,
    SecPower, SecDim, SecCI}.lean).** As filed. Among them:
    - sec(n, l) = Γ(([n]*O(1))^l) for X Standard;
    - asum log meter_(n,l)(·, x) = −n²l·height(x);
    - spanning by small sections in all degrees lk with budget kH;
    - dim sec(n, l) ≍ (n²l)^g;
    - interpolation in section coordinates.
    T1, with the definitions of §1(a)–(b).
12. **G1, G2, G3** above: 2.12a, 2.14(a′), 1.4a. T1.
13. **The closing record** (19), with the pages of C2.

Headlines, as filed: 2.18 (with 2.16, 2.17(c)). The general forms beside them are G1–G4.

## Suppliers

Board designs and targets (ids per C3), all earlier in the order of supply (C8):
- **LocalDifferentsThroughEmbeddings**:
  - Notation; 1.1(d) and 1.2(b) (fixed fields, extension of embeddings);
  - 2.3 (pads, padQ);
  - 3.8(a) and 3.8(g) (adelicCost; the class of place data closed);
  - 4.10–4.12 (worlds, field-finite functions, asum, the product formula).
- **AmbientAbelianVarieties**: Notation; 1.1(b), (c) (forms and their products, the Hilbert
  function); 2.6(a)–(b) (ambient abelian varieties, Algebraic, rational points).
- **AmbientAbelianVarietiesPartII**: 4.1(b), 4.2 (presentations, Γ(O(1)^k)); 5.4(b) (Standard, ν_n
  and the forms x ↦ ν_n(x)·coord_i(nx)).
- **AmbientAbelianVarietiesPartIII**:
  - 1.1(a) (slacks and their bound);
  - 1.3 (peaks, chord_w);
  - 2.6, 2.6(a) law (6), 2.6(b)–(e) (weights, MetricKit and its term);
  - 2.8(a), (c) (rational points, transport of weights);
  - 2.10, 2.10(c) (height: quadratic, nonnegative, zero on torsion).
- **AmbientAbelianVarietiesPartIV**: 1.3(e), 1.4(f) (the classes on smooth points and discs);
  2.6(b) (forms vanishing at torsion are 0, under TorusKit); 2.7(b) (TorusKit under DiscKit).
- **AmbientAbelianVarietiesPartV** (claimed target): §1(a) (actAll, Modest); §1(e) (X_F Modest,
  smooth = rational over alg); §2(a)–(b) (twists; ∗-smooth = A-smooth; Modest passes); §4(d)
  (torsion rational over alg); §9(e) (Simple).
- **ArcsAndDiscsOnAmbientAbelianVarieties** 3.17 (an integer clearing the slack at every finite
  world); **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** 4.19 (SmoothKit);
  **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** 2.14(c) (DiscKit).
- **EllipticCurveTorsorPoints** 3.7(e) (the action calculus, C5(a)).
- **EllipticCurveTorsorPointsPartII**: 1.1(a) (representative pads); 1.2(b) (small integers spanning
  K); 1.5, 1.5(a), 1.5(c) (covariance, conj_g, approximation of covariant sections).
- **EllipticCurveTorsorPointsPartIII**: 2.8(c)–(d) (C5(d)); 3.11(e) (isometries between pads).
- **SmallSectionsOnAmbientAbelianVarieties**: Notation (Z(f)); 2.5(a); 2.7, 2.7(a)–(b); 3.8(a), (d);
  3.9(c); 3.11(b), (c); 4.13(a).
- **SmallSectionsOnAmbientAbelianVarietiesPartII**: 4.15(b), (c), (d).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII**: 3.7(a), (c) (or 1.1(a), (c), C6); 3.8(b);
  3.8a.
- **PressureLawsAndTaggedPackets** (open pull request, in the order): rdLog, rdLog ≥ 0.

On main:
- **ArithmeticInterpolationDeterminants** 4.1 (the row bound with the factorial), the roadmap form
  of the Tau Ceti declaration below.
- **GroebnerEliminationAndBezout** 4.1, 4.3, 4.5 (G3).
- **TateShafarevichFiniteness**: the end goal, in prose (C4).
- **HeightsRationalPointsAndObstructions** 5.9b, 5.9e, 5.10c, 5.17b, 5.17g and
  **ArakelovGeometryAndAbelianHeightsPartII** §4.3: comparisons only.

Mathlib (each found in the pinned tree):
- `Nat.factorial_le_pow`, `AbsoluteValue.sum_le`, `IsNonarchimedean.apply_sum_le_sup`;
- `NumberField.prod_abs_eq_one` (the classical product formula);
- `NumberField.canonicalEmbedding.latticeBasis` (C5(d));
- `Matrix.det_apply`, `Matrix.det_mul` and `Matrix.det_fromBlocks_zero₂₁` (the block-triangular
  change of columns in §12).

Tau Ceti (each found in the pinned tree, TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean):
- `Matrix.abv_det_le_factorial_prod` (any absolute value, rows);
- `Matrix.abv_det_le_prod_of_le` (nonarchimedean, rows).

Additions requested: none. The filing writes none, and this triage creates none. G1–G4 are owned
here, and their library parts are cited.

## Consumers

- **AbelianTorsorPoints** (open targets, filed after this part):
  - Part II (#45386): §1(g);
  - Part III (#45387): §§1(e), 1(h), 2(a), 7(c), 7–8, 18;
  - Part IV (#45388): §§1, 1(f), 1(h), 4, 8(b), 9(a)–(d). It proves the term of the class API of
    §9(c);
  - Part V (#45389): §§6(c), 10(c), 17(b), 18.

  These filed ids must not move (C1).
- **Inside the family.** Parts I–III name none of this part's sections; the family's list of
  headlines names §18 in prose.
- **End goal.** TateShafarevichFiniteness (main): the collection's proof of finite Ш imports these
  files through the AbelianTorsorPoints parts.
- **Library use.**
  - G1 and G2 are general facts on interpolation determinants and avoidance over valued fields.
  - G3 bounds Hilbert functions of projective sets.
  - G4 is the first unconditional height bound for the points cut by small sections on an ambient
    abelian variety.

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI | ShaAV/Seed: Sec, SecBasic, SecLine, SecHeight, SecPower, SecDim, SecCI, SecRound, SecCRT, Trace, SpanAPI, SpanPlain, Volume/{API, Setup, Factor, DetEstimate, Bound, Avoid, Probe, Arith, Height, Cost, Theory}; ShaAV/Twist/{Action, Basic, Field, AV}; ShaAV/Torus/Division; ShaFiniteness/Adelic/Sections; RankCircuits/Place/Complete; by file and declaration | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | as in C2 | the authors' repository (author-page) | certified |

Both are recorded in `packages/SmallSectionsOnAmbientAbelianVarietiesPartIV/sources.toml`, with the
family's keys.
- All 30 Lean files were read through the sources service at commit 25d68c0, which is still the
  repository's head. Every filed line locator lands on the declaration it names (report).
- OAI26TSF has the same checksum as the family's other manifests. Its pages were read in the PDF
  text (C2).
- The 23 restated files carry no copyright line, as the filing says. The repository's licence is
  Apache-2.0.
- The filing cites no book or paper. Its classical comparisons are to roadmaps and library
  declarations, which carry their own sources. No text is missing, and no references request was
  written.

## Risks

- **Suppliers in flight.** Every family supplier is a board design not yet written, and none is in
  the merge order. AmbientAbelianVarietiesPartV is a claimed target without a triage file.
  - The ids of C3 are their triages' ids. If a design renumbers, follow its table.
  - C4 rests on AmbientAbelianVarietiesPartV keeping twists (§2) and Simple (§9(e)). That target
    also cites the phantom "TateShafarevichFiniteness §4(a)", so its triage may move them. Follow
    it.
  - C5(a) rests on EllipticCurveTorsorPoints 3.7(e), and §17(b) on
    SmallSectionsOnAmbientAbelianVarietiesPartIII 3.8(b) and EllipticCurveTorsorPointsPartIII
    2.10a.
- **Upstream T2.** G4 is only as strong as AmbientAbelianVarietiesPartIII 2.6(e) and
  AmbientAbelianVarietiesPartIV 2.7(a), both T2 there. The filed §18, with its class arguments, is
  T1 regardless. A design must not present G4 as T1 outright.
- **The acceptance test.** The headline speaks of worlds, asum, weight_w, height and forms, which
  are suppliers' carriers. If their acceptance modules are not earlier, `Suggested.lean` signs only
  the statements of C10 and states the rest in the README.
- **AbelianTorsorPoints IV restates §9's hypotheses.** If its triage keeps them there, the tube
  statement and the plain supply would have two homes. The note under Consolidation asks that
  triage to cite §9(a)–(c) instead.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. The routes of
  §§1–18 are written out in the filing. I checked §§8 and 12–17 step by step (report), so nothing
  rests on the collection's tactics.
