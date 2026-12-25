Verdict: part-ii
Name: AbelianTorsorPointsPartIV
Base: AbelianTorsorPoints
Owner: none

# Points on torsors under ambient abelian varieties, Part IV: the index bound for twists of a simple ambient abelian variety, and spanning by small sections with tube conditions at one prime

Filed as board issue #45388. The filed text (`packages/AbelianTorsorPointsPartIV/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the conventions C1–C10 and the general statements G1–G3 below. The report
(`packages/AbelianTorsorPointsPartIV/reports/TARGET-AbelianTorsorPointsPartIV.md`) records the
searches, the check of every filed Lean locator, the routes checked by hand and the consumer census.

The most important items:
- **The two headlines hold as filed.** 1.7(b), the instance of the index class, is a closed term.
  2.17(b), the term of the spanning interface for switches, takes the seven filed class arguments.
  I read the 18 restated files and SpanAPI.lean at commit 25d68c0. Every filed line locator lands
  on the declaration it names, and the files contain no `sorry`, `admit` or axiom. I checked by hand every inequality of
  §§6(a), 9(b), 11(c), 14(5), 15, 16 and 17(a), and the routes of §§3–7 and 12–17; all hold as
  written.
- **C3: "TateShafarevichFiniteness §4(a)" does not exist.** The README on main has sections
  1.1–3.5 and declines the ambient notions. Twists, their action ∗, the centres T.ctr(e), "killed",
  "r-hard" and (N) are AmbientAbelianVarietiesPartV 1.2(a), (b), (d); "simple" is its 3.10(e).
- **C5: the spanning interface has one owner.** SmallSectionsOnAmbientAbelianVarietiesPartIV
  defines the tube statement, the plain class (P) and the class API (its 1.9(a)–(c)) and proves the
  plain term (1.9(d)). This part proves the term of API (2.17(b)) and cites those definitions. It
  never states a second copy.
- **G1–G3.** G1 (new 1.7(c)) is the index bound in its zero-cycle form, over every K ∈ Amb and with
  no number-field hypothesis. G2 (new 2.17(c)) is spanning with tube conditions at any finite set of
  torsion points rational over K, not just {0, τ}. G3 (new 2.17(d)) is the class API with no class
  argument.
- **(A1) is a real addition.** It goes to HeightsRationalPointsAndObstructions Layer 5, next to
  §5.2 (on main). §5.2 states the structure of the stabilizer over a perfect field, from which
  (A1)(i) follows in a few lines. No clause of (A1) is stated anywhere (Suppliers). No route uses it.

## Scope

AbelianTorsorPoints has six parts, each a separate target on the board.

| Part | Roadmap | Board | State on the board |
| --- | --- | --- | --- |
| I | AbelianTorsorPoints | DESIGN #45433 | triaged (design); its brief is on board main |
| II | AbelianTorsorPointsPartII | #45386 | triage submitted (part-ii) |
| III | AbelianTorsorPointsPartIII | #45387 | target, claimed |
| IV | this roadmap | #45388 | this triage |
| V | AbelianTorsorPointsPartV | #45389 | target, available |
| VI | AbelianTorsorPointsPartVI | #45390 | target, available |

**Why `part-ii`.** This part continues the family in its own direction of supply. Its only
statement-level input from the family is the lifting class of Part II (AbelianTorsorPointsPartII
4.11(a), statement (2), with its instance 4.11(c)). Through that instance it also rests on
PacketKit and its instance (AbelianTorsorPoints 2.3(b), 2.8). Its output is consumed by Part V: the
approximation theorem installs the terms 1.7(b) and 2.17(b). It is named "AbelianTorsorPoints, Part
IV: the index bound and spanning for switches" and starts where Part II's lifting class stops. It is
not a Part II of AmbientAbelianVarieties or SmallSectionsOnAmbientAbelianVarieties. It is built on
both, but the filer placed it in this family, whose subject (points on twists with prescribed
reductions) it serves.

**What this part owns.** It restates 18 files of the collection's Lean (OAI26lib), under
lean/OAI/NumberTheory/ShaAV/Seed: Index/{Interface, Linear, Range, Cells, Translates, Small},
Index, SpanConfig, SpanEntropy, SpanPair, SpanField, SpanTube, SpanTrace, SpanMove, SpanIndex,
SpanSparse, SpanFinish and Span. There are two layers, named by their mathematics, plus a closing
record:

- **Layer 1, the index bound** (filed §§1–7):
  - 1.1: the index class, IndexTheory;
  - 1.2: signatures sig_b(ev) and minors of a linear map to k^δ;
  - 1.3: Spans(X, D, m), Cut(X, S, D), charted functions, and the count of their values;
  - 1.4: LowDeg, cells of constant signature, finitely many kernels, and a small cell;
  - 1.5: the finite stabilizer of a proper closed set, DiffCharts, the evaluation on translates
    tr_(S,k), finite fibres, and invariance of the signature;
  - 1.6: the arithmetic of the exponents, and a small invariant finite subset;
  - 1.7: generation constants, and the instance of the index class (**headline**), with G1.
- **Layer 2, spanning for switches** (filed §§8–17), under NNData from 2.8(b) on:
  - 2.8: configurations, back_g, shift_g, threshold, target, tubes, Tight and tightSpan;
  - 2.9: the entropy estimate and its cost;
  - 2.10: pairing across a translation;
  - 2.11: the field E_g = K ⊔ g(K) of a conjugate;
  - 2.12: transport of tube bounds;
  - 2.13: descent by traces of tight sections;
  - 2.14: the moving step;
  - 2.15: no base point;
  - 2.16: one tight section;
  - 2.17: finishing, and the term of the spanning interface (**headline**), with G2 and G3.
- **Closing record** (filed §18): what the manuscript M2 (OAI26TSF) states, one line per difference.
  It stays a comparison.

**Boundaries** (owned elsewhere, cited, never restated):
- *Amb, AutC, alg, "g fixes K", fixers, pads, padQ, transport between pads with one absolute value,
  adelicCost, the class of place data and its instance, worlds, |·|_w, w·g, winf(B):*
  LocalDifferentsThroughEmbeddings (Notation, 1.2, 2.3(a), (d), 3.8(a), (b), (g), 4.10–4.12).
- *The class Pads, its thirteen laws and its term:* LocalDifferentsThroughEmbeddingsPartII 1.1
  and 1.3.
- *Projective sets, coordinates, lead, forms_d, the Zariski topology, regular maps and presentations,
  Segre products and slices, minors, act_g, rational points, Algebraic, gal_g, regular group
  operations, g(X):* AmbientAbelianVarieties (C4).
- *Standard and the law datum π:* AmbientAbelianVarietiesPartII 5.4(b).
- *Slacks, chord_w, chord at a pad, slack_X, weight_w, height, MetricKit with its term, Lipschitz
  group operations, conjugation of chords and weights, the height laws:*
  AmbientAbelianVarietiesPartIII 1.1, 1.3, 2.6–2.8, 2.10.
- *SmoothKit, DiscKit, X[n] and its count, TorusKit and its instance:*
  AmbientAbelianVarietiesPartIV 1.3(d), 1.4(d), 2.6(a)–(b), 2.7(b).
- *Additive actions of a fixer, "defined over", twists with ∗, centres, cocycles, killed by M,
  r-hard, (N), simple:* AmbientAbelianVarietiesPartV 1.1(a), (e), 1.2(a), (b), (d), 3.10(e) (C3).
- *Generation by base-point-free families, NNData with e(X) > 0, NNTheory, dim forms_d ≤ (d + 1)^|ι|,
  equivariant bases:* SmallSectionsOnAmbientAbelianVarieties 1.3(b)–(c), 3.8(a), (d), 4.13(a)–(b).
- *sec_d, fee_d, Small_d(K, B) and their calculus, dimension growth, descent by traces relative to a
  subfield, the tube statement, (P), the class API and the plain term:*
  SmallSectionsOnAmbientAbelianVarietiesPartIV 1.1, 1.4, 1.8(b), 1.9(a)–(d) (C5).
- *The orbit–degree formula for the field of definition of a smooth point:*
  EllipticCurveTorsorPoints 3.7(e), with AmbientAbelianVarietiesPartV 1.1(c). The filed "SSA Part III,
  conventions (i)–(iv)" maps there.
- *Representative pads, covariant functions, Siegel's lemma with congruences:*
  EllipticCurveTorsorPointsPartII 1.1(a), 1.5(a)–(b), 1.7(d).
- *scaleFee(X) ≥ 0 and scaling by one element of a number field:*
  ArcsAndDiscsOnAmbientAbelianVarieties 3.18(a), (c).
- *The lifting class:* AbelianTorsorPointsPartII 4.11(a), (c).

**Consolidation: nothing to merge, not a duplicate.** I compared the target by object with every
open target and design on the board, with main, with the 504 open roadmap pull requests (index of
2026-12-25) and with the pinned Mathlib and Tau Ceti. The report has the details.
- *SmallSectionsOnAmbientAbelianVarietiesPartIV* (target #45363, triage submitted in board PR
  #45434). It owns the interface (1.9(a)–(c)) and states no instance of API. Its triage names this
  part's 2.17(b) as the term, in prose, and asks this part to cite its 1.9(a)–(c). The two split
  cleanly: the class there, the term here (C5). This target is not narrower than that design, and
  Layer 1 and §§9–17 appear nowhere there.
- *AmbientAbelianVarietiesPartV* (DESIGN #45417). It owns the twist notions and simplicity (C3).
  Its G2 (3.10(g): ambient simplicity is A6.4 simplicity of A_X) is the ambient form of the subgroup
  clause of (A1). That is a note for its design: its route may cite (A1) once ported.
- *EllipticCurveTorsorPointsPartIV* (DESIGN #43350). Its 1.3 (cheap and tight sections, tight
  spanning), 3.11 (the sparse theorem) and 3.12 (moving by one conjugation, its only use of
  hardness) are the elliptic counterparts of 2.8, 2.14–2.16, on the theta model of an elliptic
  curve over ℚ. They are different carriers and a different theory of the collection (EllipticRank),
  as the family has always treated them (AmbientAbelianVarietiesPartV's triage, "No merge"). They are
  comparison lines, never suppliers.
- *TorsorPointsAndPairingIncrementsForTateShafarevichClasses* (merge order). It owns the reduction
  of the finiteness of Ш to the period bound and states no index bound and no spanning lemma.
- *IndexBoundsOnSubquotients* I–III (designs #45379, #45371, #45418) are indices of lattices of
  integer matrices. They are unrelated despite the name.
- *AbelianTorsorPoints* I–III, V, VI. Parts I and II are suppliers. Part V is the one consumer
  (Consumers). Parts III and VI cite nothing of this part: their "Part IV" citations name
  SmallSectionsOnAmbientAbelianVarietiesPartIV and EllipticCurveTorsorPointsPartIV.
- *Main and the open pull requests.* Searches for the index of a torsor, the period–index problem,
  stabilizers of closed subsets of abelian varieties, signatures of linear maps, charted functions,
  tight sections, tube bounds and the spanning interface found only:
  - SchemeAndStackFoundations §3.6: period divides index for Picard torsors of curves;
  - GenusOneCurvesAndJacobians and RealSurfacePeriodIndex: period and index of torsor and Brauer
    classes;
  - HeightsRationalPointsAndObstructions §5.2: the scheme stabilizer;
  - HeightsRationalPointsAndObstructionsPartII: finite stabilizers used in Rémond's degree
    arguments.

  None states an index bound by the degrees of equations, or anything of Layer 2.

### Conventions (binding on the design)

- **C1, section ids.** Part V cites this part by filed numbers: §1, §7(b), §13, §15 and §17(b)
  (Consumers). Keep them:
  - The minor id is the filed § number, as in the family's other triages: Layer 1 is 1.1–1.7 and
    Layer 2 is 2.8–2.17. The comparison keeps the number 18, as a closing subsection "Relation to the
    manuscript", not a `### k.n` target. If a check refuses ids that are not contiguous, use
    1.1–1.7 and 2.1–2.10 and give a table.
  - Clause letters stay as filed, and so do the conditions (1)–(4) of 1.1, the names (P), (S) and
    (N), and the steps (1)–(5) of 2.14's route. The Conventions say once that "§n(x)" is clause (x)
    of the section whose minor id is n, and carry a table from every filed `§k(x)` to its place.
  - New clauses take the next free letter: 1.7(c) (G1), 2.17(c) (G2), 2.17(d) (G3). The addition
    keeps the name (A1).
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name,
    never by line. Write the names without backticks, for example
    "Seed/Index.lean (indexTheory)", so that no check takes them for pinned-library names. The
    declarations are:
    - Interface (IndexTheory); Linear (signature, minor, mem_signature, exists_coeff,
      signature_subset, minor_update); Range (Spans, Cut, Charted, finite_range, ncard_le);
    - Cells (LowDegree, cut_signature, finite_kernels, exists_small_cell); Translates
      (finite_stabilizer, DiffCharts, translate, finite_fiber, signature_fixed); Small (small);
      Index (indexTheory);
    - SpanConfig (Config, back, threshold, shift, j, target, InTube, Tight, tight_iff, tightSpan,
      tightSpan_le); SpanEntropy (entropy, entropy_cost); SpanPair (pairMove, pair_ne, pair_cov,
      pair_mem, fee_pair_le);
    - SpanField (field, rat_shift, gal_cov, field_cost, shift_height); SpanTube (shift_zero,
      act_back, gal_back, tight_of_rep, Tight.gal_bound); SpanTrace (Tight.descend);
    - SpanMove (move); SpanIndex (base_free); SpanSparse (eventually_primes, sparse); SpanFinish
      (finish); Span (api).
  - Private lemmas, such as value_count, extends_product, diff_charts, low_degree, bounds, spans,
    tube_back and paired, are routes and are named only in Remarks.
  - M2 (OAI26TSF) is cited by printed number and page. Printed pages equal page positions; the
    running heads of pp. 18, 19, 34 and 35 were checked. The places:
    - Proposition 2.4 on p. 18;
    - §2.1, Definition 2.5 and Proposition 2.6 on p. 19;
    - §2.6, which begins on p. 33 and uses the index bound there;
    - Definition 2.15 and Lemma 2.16 on p. 34, with the proof of Lemma 2.16 on pp. 34–35.
  - The filed "l.820–834, 855–913, 1572–1632" are lines of the manuscript's source text and are not
    used. In the README write "OAI26TSF Proposition 2.6", never with a section sign.
- **C3, the missing "TateShafarevichFiniteness §4(a)".** The filed "Owned elsewhere" takes ambient
  abelian varieties, twists, their action, centres and "simple" from it. On main that roadmap ends at
  3.5 and declines the ambient model under "Not planned here". Cite instead:
  - twists T of X_F with g∗(x + y) = g∗x + g·y, the centres c_e (written T.ctr(e)), the cocycle,
    "killed by M" and "r-hard": AmbientAbelianVarietiesPartV 1.2(a);
  - g∗x = z_T(g) + g·x and the "defined over" calculus of twists: its 1.2(b);
  - (N), the last clause of its 1.2(d);
  - "X_F-defined over K iff rational over F ⊔ K": its 1.1(e);
  - "simple": its 3.10(e);
  - ambient abelian varieties and "X defined over F": AmbientAbelianVarieties 2.6(a).

  TateShafarevichFiniteness stays the family's end goal, named in prose only, never on a Needs line.
  The filed "Taken from two other parts, in the source's form" paragraph becomes citations: (i) of
  AmbientAbelianVarietiesPartV 1.1(e), 1.2(a), (d), and (ii) of
  SmallSectionsOnAmbientAbelianVarietiesPartIV 1.1, 1.4, 1.8(b), 1.9(a)–(d).
- **C4, supplier ids.** Cite the family's suppliers by the ids their triages fix; where a design
  renumbers, follow its table.

  | Supplier (state) | filed § cited | id |
  | --- | --- | --- |
  | LocalDifferentsThroughEmbeddings (design #43302) | Notation; §2; §3(a), (d); §8 (adelicCost, the class, its instance "§8(b)"); §§10–12 | Notation; 1.2; 2.3(a), (d); 3.8(a), 3.8(b), 3.8(g) (G1 there); 4.10–4.12 |
  | LocalDifferentsThroughEmbeddingsPartII (design #43317) | §1(a) (Pads, laws 11, 13); §1(b) (term) | 1.1; 1.3 |
  | AmbientAbelianVarieties (design #43359) | §1, §1(d); §2, §2(b), (c); §3(a); §5(b); §6, §6(c), (d); §8(b) | 1.1; 1.2(b), 1.2(c) (moved after 1.5(a) by its C4); 1.3(a); 1.5(b); 2.6(a)–(d); 2.8(b) |
  | AmbientAbelianVarietiesPartII (design #43358) | §4(b) | 5.4(b) |
  | AmbientAbelianVarietiesPartIII (design #43370) | §1, §1(a); §3; §6, §6(a) law (7), §6(c)–(e); §7; §8(b), (c); §10(c), (d) | 1.1(a); 1.3; 2.6, 2.6(a) law (7), 2.6(c)–(e); 2.7(b); 2.8(b), (c); 2.10(c), (d) |
  | AmbientAbelianVarietiesPartIV (design #43368) | §3(e); §4(f); §6(a), (b); §7(b) | 1.3(d)–(e); 1.4(d), (f); 2.6(a)–(b); 2.7(b) |
  | AmbientAbelianVarietiesPartV (design #45417) | §1(a), (e); §2(a), (d); "simple" | 1.1(a), (c), (e); 1.2(a), (b), (d); 3.10(e) |
  | SmallSectionsOnAmbientAbelianVarieties (design #43379) | §3(b), (c); §8(a), (d); §13(a), (b) | 1.3(b), (c); 3.8(a), (d); 4.13(a), (b) |
  | SmallSectionsOnAmbientAbelianVarietiesPartII (design #43398) | §15(b) | 4.15(b) |
  | SmallSectionsOnAmbientAbelianVarietiesPartIII (design #43397) | conventions (i)–(iv) | EllipticCurveTorsorPoints 3.7(e), with SmallSectionsOnAmbientAbelianVarietiesPartIII 3.8a (SSA IV triage C3) |
  | SmallSectionsOnAmbientAbelianVarietiesPartIV (target #45363, triage in #45434) | §§1(a)–(c), 1(f), 1(h); §4; §8(b); §9(a)–(d) | 1.1(a)–(c), (f), (h); 1.4; 1.8(b); 1.9(a)–(d) |
  | ArcsAndDiscsOnAmbientAbelianVarieties (design #43380) | §18 (scaleFee, §18(c)) | 3.18(a), (c); G1 there is 3.18(c′) |
  | ArcsAndDiscsOnAmbientAbelianVarietiesPartII / PartIII (designs #43381, #43382) | instances of SmoothKit and DiscKit | 4.19; 2.14(c) |
  | EllipticCurveTorsorPointsPartII (design #43349) | §1(a); §2(b); §5(b); §7(d) | 1.1(a); 1.2(b); 1.5(a)–(b); 1.7(d) |
  | AbelianTorsorPoints (design #45433) | Part I §8 (PacketKit's instance) | 2.3(b), 2.8 |
  | AbelianTorsorPointsPartII (#45386, triage submitted) | Part II §11(a), (c) | 4.11(a) statement (2), 4.11(c) |

- **C5, one owner for the spanning interface.**
  - SmallSectionsOnAmbientAbelianVarietiesPartIV owns the tube statement TubeBound(T, u, τ, p, j, d, f)
    (its 1.9(a), filed here as Tube in §8(c)), the class PlainAPI = (P) (1.9(b)), the class API
    (1.9(c), filed here in §8(d) and §17(b)) and the plain term (1.9(d)). This part recalls them by
    citation and never defines them again.
  - This part owns the configuration and its derived objects (2.8(a)–(c)): back_g, shift_g,
    threshold, j, target, InTube, Tight, tightSpan. It also owns the lemma tight_iff (Tight is
    Small together with TubeBound), which ties them to 1.9(a) there.
  - 2.17(b) is stated as "the class API of SmallSectionsOnAmbientAbelianVarietiesPartIV 1.9(c) holds
    under the seven class arguments", with (S) written out once as a recall for the reader.
  - The descent by traces (2.13) cites 1.8(b) there with the weight ω of the filed route. It does
    not prove the descent again.
- **C6, statuses.**
  - Definitions: 1.1, 1.2(a), 1.3(a), 1.4(a), 1.5(b), 2.8(a)–(d). Every other lettered clause is T1.
  - The class of place data is closed by LocalDifferentsThroughEmbeddings 3.8(g), a theorem with
    routes (its triage's G1). So the filed "whose route passes through the instance of the class of
    place data" becomes a citation, not a status qualifier:
    - 2.9(a) is T1 given EllipticCurveTorsorPointsPartII 1.7(d), which is itself T1 given that
      design's addition (A2);
    - 2.13 is T1, since SmallSectionsOnAmbientAbelianVarietiesPartIV 1.8(b) is T1 by its C7;
    - 2.14 is T1 under its class arguments, citing ArcsAndDiscsOnAmbientAbelianVarieties 3.18(c);
    - 2.16 is T1 under its class arguments, given 2.9(a);
    - 2.17(a)–(b) are T1 under their class arguments.

    Fallback: if LocalDifferentsThroughEmbeddings drops 3.8(g), restore the filed wording.
  - 1.7(b) is a closed term (no class argument), as filed. G3 is discussed under Final targets.
  - The filed "this roadmap does not state its proof" (of the place-data instance) stays true. The
    proof is LocalDifferentsThroughEmbeddings 3.8(g), cited.
- **C7, class arguments and their closures** (state once, in the Conventions, with these ids):
  - NNData, NNTheory: SmallSectionsOnAmbientAbelianVarieties 3.8(a), (d); instances
    SmallSectionsOnAmbientAbelianVarietiesPartII 4.15(b), class argument SmoothKit.
  - SmoothKit: AmbientAbelianVarietiesPartIV 1.3(d); located there at 1.3(e); its route is
    ArcsAndDiscsOnAmbientAbelianVarietiesPartII 4.19.
  - MetricKit: AmbientAbelianVarietiesPartIII 2.6(c); term 2.6(e) (T2 by that triage's C3).
  - Pads: LocalDifferentsThroughEmbeddingsPartII 1.1; term 1.3.
  - TorusKit: AmbientAbelianVarietiesPartIV 2.6(a); instance 2.7(b) under DiscKit, T1 from 2.7(a),
    which is T2 by that triage's C7. DiscKit: 1.4(d) there, located at 1.4(f), route
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIII 2.14(c), with class arguments SmoothKit and
    MetricKit.
  - The lifting class: AbelianTorsorPointsPartII 4.11(a); instance 4.11(c), with class arguments
    NNData, NNTheory, SmoothKit, MetricKit, DiscKit and PacketKit. PacketKit is AbelianTorsorPoints
    2.3(b), with instance 2.8 (class arguments NNData and MetricKit).
  - IndexTheory: 1.1 here; instance 1.7(b), with none.
  - The filed "So the spanning interface holds with no open hypothesis" is true of the Lean. In the
    tree it inherits the two T2 statuses above (G3).
- **C8, direction of supply and merge order.**
  - None of the family is in `merge-order/ORDER.txt`. This part comes after every supplier above:
    AmbientAbelianVarieties I–V; SmallSectionsOnAmbientAbelianVarieties I, II and IV;
    ArcsAndDiscsOnAmbientAbelianVarieties I–III; LocalDifferentsThroughEmbeddings I–II;
    EllipticCurveTorsorPoints I–II; AbelianTorsorPoints I–II.
  - It comes before AbelianTorsorPointsPartV, its one consumer. No Needs line here names Part V.
  - HeightsRationalPointsAndObstructions, AbelianSchemesAndArithmeticModuli,
    GroupSchemesOverABase and TateShafarevichFiniteness are on main. The first receives (A1). The
    next two are cited by (A1)'s route. HeightsRationalPointsAndObstructions already lists
    AbelianSchemesAndArithmeticModuli A6.3–A6.5 in its Layer 5 Dependencies. GroupSchemesOverABase
    names HeightsRationalPointsAndObstructions only as a downstream consumer, so (A1) closes no
    cycle.
  - SmallSectionsOnAmbientAbelianVarietiesPartIV names this part only in prose (its C5(e)), so the
    class-and-term split makes no cycle. AbelianTorsorPointsPartII cites no section of this part.
  - The design must not name Part V in its Scope (a scope sentence that names a consumer is read as
    a supplier edge); Part V goes under Downstream consumers only.
- **C9, names.** Record each homonym once, at first use, and rename the clashes the filing creates:
  - g is both the dimension g(X) and an automorphism g ∈ fixer F, for instance in 2.15's
    C₀ = 2g + [F : ℚ] + I beside "every g ∈ fixer F". Keep g for automorphisms, as in back_g,
    shift_g, E_g and gal_g. Write g_X for the dimension, as AmbientAbelianVarietiesPartV's C8 does.
  - e is a pad at p (§§8–17) and also the Hilbert datum e(X), and in 2.9(b) a real constant. Write
    pads as ε, as Parts I and II do. Keep e(X), and rename the real e of 2.9(b) (it is e(X) when
    applied in 2.16).
  - E is a field E ∈ Amb (2.12–2.14, E_g) and also the growth constant E > 0 of 2.9(b), 2.16 and
    2.17. Rename the constant (for instance Γ).
  - D is the torsion order of τ in Layer 2 and the degree bound of Spans, Cut and LowDeg in
    Layer 1; B is a budget and also the exponent of 1.6(a); r is a hardness level and also the
    generation constant of 2.17(a); a is a natural constant, a point of 1.5(a), a section in 2.14
    and a vector in 2.9(a). The layers keep them apart; say so once.
  - "Signature" (sig_b(ev), a set of independent index sets) is not the signature of a quadratic
    form or of a permutation. "Cell" (a set of constant signature) is not a CW cell. "Configuration"
    is not a configuration space. "Tube" (a chordal ball of radius 1/p around a centre at a pad) is
    not a tubular neighbourhood. "Tight" is the collection's name here and also in
    EllipticCurveTorsorPointsPartIV 1.3 (the elliptic counterpart).
  - "Simple" is ambient simplicity (AmbientAbelianVarietiesPartV 3.10(e)), not A6.4 simplicity;
    (A1) and that design's 3.10(g) relate them.
- **C10, the acceptance test.** Most statements speak of carriers that suppliers define: ambient
  abelian varieties, forms_d, twists, worlds, pads, weight_w, sec_d and SmallSec. `Suggested.lean`
  can sign them only by importing those roadmaps' acceptance modules, which must exist and come
  earlier.
  - Otherwise it signs the statements that need only Mathlib:
    - 1.2(b)–(e), for a field k, a k-linear map V → (δ → k) and a basis;
    - 1.6(a), the arithmetic of exponents in ℕ;
    - 2.9(b), the real inequality with its constant.
  - It states 1.1 and 1.7(b) (IndexTheory) and 2.17(b) only once the suppliers' files declare
    AV, Twist, forms, Hard, Config's carriers and API.
  - It uses no sorry'd data and no `set_option`, and it does not restate the suppliers' tower of
    definitions. Mathlib names to use: `Matrix.det_updateCol_sum` (1.2(e)), `RingHom.map_det`
    (1.2(d)), `Subspace.biUnion_ne_univ_of_top_notMem` (1.3(c), a vector space over an infinite
    field is not a finite union of proper subspaces) and `Nat.Primes`.

### Generality (binding on the design)

- **G1. The index bound in zero-cycle form, over every K ∈ Amb** (new 1.7(c); T1).
  - *Statement.* For every simple ambient abelian variety X there is C ∈ ℕ with the following
    property. Take any F, K ∈ Amb with X defined over F; K need not be a number field and F ⊆ K is
    not asked. Take every twist T of X_F, every d ∈ ℕ, S ⊆ X and u ∈ X satisfying (1)–(4) of 1.1.
    Then u + S contains a nonempty finite set Z′ with #Z′ < (d + 2)^C and g∗z ∈ Z′ for every
    z ∈ Z′ and every g ∈ fixer F fixing K. In words: T carries a K-stable zero-cycle of degree
    < (d + 2)^C supported on u + S.
  - *Route.* 1.6(b) with a from 1.7(a), then translate by u: g∗(u + x) = u + (g∗(u + x) − u).
  - *Why.* This is the general content of the index class. The number field and the factor
    [K : ℚ] enter only through (N). The filed headline 1.7(b) is G1 composed with
    AmbientAbelianVarietiesPartV 1.2(d), and its route becomes "G1, then (N)".
  - 1.6(b) keeps its filed hypothesis Spans(X, D, aD), as the Lean states it. G1 is its closed form.
- **G2. Tube conditions at any finite set of torsion points** (new 2.17(c); T1).
  - *Where the restriction sits.* The class API and the configuration fix two tubes, around
    T.ctr(ε) − u and T.ctr(ε) − u + τ, as M2's switch marks two reductions. No step of §§9–17 uses
    the number two except through counts:
    - the 2·j^g linear forms at each pad in 2.16;
    - the factor 2 in the cost of 2.9(b);
    - the field of definition of τ in 2.15.
  - *Statement.* Let the hypotheses of (S) hold for X, F, K, u, p, m, L, D, M and T. Replace τ by a
    finite set Θ ⊆ X of points rational over K with D·t = 0 for t ∈ Θ and #Θ ≤ N. Then for every N
    there is C_N such that, under T ((L·D + 2)^(C_N))-hard, C_N ≤ p and C_N ≤ L, the f ∈
    Small_L(K, C_N·L) with fee_L(ε, f, x) ≤ p^(−m·e(X)) whenever chord_ε(x, T.ctr(ε) − u + t) ≤ 1/p
    for some t ∈ Θ (every pad ε at p) span sec_L = forms_L.
  - *Route.* The filed one, with these changes:
    - 2.12 and 2.14 take g fixing every t ∈ Θ.
    - 2.15 takes E, the field of definition of the tuple Θ over F, with
      [E : ℚ] ≤ D^(2g_X·N)·[F : ℚ] (the orbit of the tuple lies in X[D]^Θ), and
      C₀ = 2g_X·N + [F : ℚ] + I.
    - 2.16 uses #Θ·j^g forms per pad. 2.9(b) is used with N in place of 2, giving the constant
      B + 2N·e^(g+1)·a^g·Γ + Γ + g + 3 (e = e(X) and g = g_X, as 2.16 applies it).
    - 2.17 is unchanged.
  - *Check.* Θ = {0, τ}, N = 2, is the filed (S).
  - The filed (S) and the class API keep their two tubes as final targets, as filed. Part V cites
    them.
- **G3. The class API with no class argument** (new 2.17(d)).
  - *Statement.* The class API of SmallSectionsOnAmbientAbelianVarietiesPartIV 1.9(c) holds.
  - *Route.* 2.17(b), with each class argument closed as in C7.
  - *Status.* T1 given the closing terms. It inherits T2 from AmbientAbelianVarietiesPartIII 2.6(e)
    (MetricKit) and AmbientAbelianVarietiesPartIV 2.7(a) (through TorusKit), and the status line
    says so.
- **A remark, not a target.** (S) assumes g_X > 0, and the filing notes that its route does not use
  it. Under TorusKit, which is a class argument, g_X > 0 iff X ≠ {0} (AmbientAbelianVarietiesPartIV
  2.6(b)), and a simple X is not {0}. So the hypothesis is implied. 2.17(b) says so in one line and
  keeps the class as stated.
- **Not generalised, and why.**
  - Layer 1's linear algebra (1.2) is stated over any field and any index set, as filed. 1.3–1.5
    live on projective sets over ℂ, the carriers of AmbientAbelianVarieties, which no consumer needs
    over another field.
  - 2.9(a) is already stated for any set, any map act and any weights.
  - The manuscript's Proposition 2.6 (OAI26TSF p. 19) bounds the degree of a closed point by
    e·binom(g − 1, a)·r^g, for a torsor under a geometrically simple abelian variety over a number
    field. It is a different, explicit statement. Its route through projective conormals and their
    specialization is neither in the filing nor in the libraries, and no roadmap consumes it. It
    stays a comparison in the closing record (Risks).

## Final targets

Notation is the filing's, with C9's renames: X an ambient abelian variety with coordinates indexed by
ι, g_X its dimension, F, K, E ∈ Amb; ε a pad at p with its finite world; e = e(X) under NNData;
Small_d(K, B) = SmallSec(1, d, act, K, B, ·) of SmallSectionsOnAmbientAbelianVarietiesPartIV 1.1(b).

1. **1.7(b), the instance of the index class (headline).** IndexTheory holds by a term with no class
   argument and no hypothesis.
   - The class (1.1): for every simple X there is C ∈ ℕ such that, for all F, K ∈ Amb with K a
     number field and X defined over F, every twist T of X_F, every d ∈ ℕ, S ⊆ X and u ∈ X with
     (1) S ≠ ∅, (2) S ≠ X, (3) every x ∉ S has f ∈ forms_d vanishing on S with f(x) ≠ 0, and
     (4) g∗(u + x) − u ∈ S for every g ∈ fixer F fixing K and every x ∈ S, the twist T is not
     r-hard for r = [K : ℚ]·(d + 2)^C.
   - The proof gives C = (a + (c + 1)·n + 2c + 1)·n + 1, with n = |ι|, a a generation constant
     (1.7(a)) and c a degree of presentations of subtraction (DiffCharts(X, c), 1.5(b)).
   - T1 by 1.6(b), 1.7(a) and (N) (AmbientAbelianVarietiesPartV 1.2(d)); after G1, by G1 and (N).
   - Locator: OAI26lib Seed/Index/Interface.lean (IndexTheory), Seed/Index.lean (indexTheory).
2. **2.17(b), the term of the spanning interface (headline).** Under NNData, MetricKit, Pads,
   TorusKit, NNTheory, the lifting class and IndexTheory, the class API of
   SmallSectionsOnAmbientAbelianVarietiesPartIV 1.9(c) holds. Recalled, it says two things.
   - (P): the plain term there, 1.9(d).
   - (S): for every X Standard, Algebraic and simple with g_X > 0, and every number field F over
     which X is defined, there is C ∈ ℕ, C ≥ 1, with the following property. Take a number field
     K ⊇ F; u, τ ∈ X; a prime p; m, L, D, M ∈ ℕ; and a twist T of X_F such that:
     - u is T-defined over K and rational over alg, with height(u) ≤ 1;
     - τ is rational over K, with D ≥ 1 and D·τ = 0;
     - adelicCost K ≤ L, C ≤ p, C ≤ L and m > 0;
     - log p·(m/L)^(g_X+1) ≤ 2 and log p ≤ L;
     - T is killed by some M ≥ 1 and is ((L·D + 2)^C)-hard.

     Then the f ∈ Small_L(K, C·L) with TubeBound(T, u, τ, p, m·e(X), L, f) span sec_L = forms_L.
   - T1 by 2.17(a), SmallSectionsOnAmbientAbelianVarietiesPartIV 1.4 and 1.9(d), and
     AmbientAbelianVarietiesPartIII 1.1(a) (C = C₀ + n′ + 1).
   - Locator: OAI26lib Seed/Span.lean (api); SpanAPI.lean (API) is the class, cited.
3. **1.7(c), G1.** The index bound in zero-cycle form over every K ∈ Amb (statement above). T1.
   New; no Lean locator. Its content is Seed/Index/Small.lean (small) closed by the generation
   constant of Seed/Index.lean.
4. **2.17(c), G2.** Spanning with tube conditions at any finite set Θ of D-torsion points rational
   over K, with a constant C_N for #Θ ≤ N (statement above). T1. New; no Lean locator.
5. **2.17(d), G3.** The class API holds with no class argument. T1 given the closing terms of C7,
   inheriting two T2 statuses.

**Further statements the design must keep exactly** (Part V cites them, or they carry the general
content):
- **1.1**, the class IndexTheory with its conditions (1)–(4), as above (Part V cites §1).
- **1.6(b)**: for X simple and a with Spans(X, D, aD) for every D > 0, there is C such that for all
  F, K ∈ Amb (K any subfield of ℂ) with X defined over F, every twist T of X_F, and d, S, u with
  (1)–(4), there is a nonempty finite Z ⊆ S with #Z < (d + 2)^C, stable under x ↦ g∗(u + x) − u for
  the g ∈ fixer F fixing K (Seed/Index/Small.lean, small).
- **1.5(a)**: X simple and S Zariski closed with ∅ ≠ S ≠ X give a finite stabilizer
  {a ∈ X : a + S = S} (Seed/Index/Translates.lean, finite_stabilizer). Its classical form is (A1),
  on a Compare line.
- **2.13**: under NNData, MetricKit and X Standard and Algebraic, for a configuration, a number field
  E ⊇ K and Tight(E, d, B, f) with log[E : ℚ] + adelicCost E + 1 + B ≤ H, f lies in tightSpan(d, H)
  (Seed/SpanTrace.lean, Tight.descend). Part V cites it.
- **2.15**: no base point, under IndexTheory and TorusKit, with C₀ = 2g_X + [F : ℚ] + I
  (Seed/SpanIndex.lean, base_free). Part V cites it.
- **2.17(a)**: tightSpan(L, C·L) = sec_L for every C₀ ≤ C ≤ min(p, L) under threshold(C)-hardness
  (Seed/SpanFinish.lean, finish).

## Suppliers

The family's suppliers are triaged designs (or a submitted triage) on the board. None is on main,
in an open roadmap pull request or in ORDER.txt. They are cited by the ids of C4. The section check
treats a supplier that is neither on main nor in a content pull request as unresolved on Needs lines,
in every form. So the design cites them in prose, in the supplier contracts and in each layer's
`### Dependencies` paragraph, signed. It keeps on Needs lines only what resolves (Mathlib,
HeightsRationalPointsAndObstructions, AbelianSchemesAndArithmeticModuli, GroupSchemesOverABase) and
says in a Conventions bullet where the lists are (Risks, R1).

- **LocalDifferentsThroughEmbeddings** (design #43302): Notation (Amb, AutC, alg, "g fixes K", pads);
  1.2 (fixer K, number fields, [K : ℚ] maps g|_K); 2.3(a), (d) (padQ; transport between pads with
  one absolute value on K: 2.12(b)); 3.8(a) (adelicCost K, R_K ≥ 0: 2.9(a), 2.11(c)), 3.8(b) (the
  class of place data), 3.8(g) (its instance; the deep term of 2.9, 2.13 and the Lean's 2.14);
  4.10–4.12 (worlds, |·|_w, w·g, winf).
- **LocalDifferentsThroughEmbeddingsPartII** (design #43317): 1.1, laws 11 and 13 (2.11(c)); 1.3,
  the term of Pads.
- **AmbientAbelianVarieties** (design #43359): 1.1 (projective sets, forms, the Zariski topology,
  closed sets as zero sets: 1.3, 1.5(a)); 1.2(b) (regular maps are continuous: 1.5(a)) and the
  uniform-degree clause 1.2(c) (1.6(b)); 1.3(a) (slices of forms on products: 1.6(b), 2.10(c));
  1.5(b) (minors: 1.2(b), 1.6(b)); 2.6(a)–(d) (act_g, Defined, rational points, gal_g, regular group
  operations: 1.5, 1.6(b), 2.11(b), 2.13, 2.14); 2.8(b) (g(X)).
- **AmbientAbelianVarietiesPartII** (design #43358): 5.4(b) (Standard; π has no zero, is
  conjugation-equivariant, and gives a presentation of x ↦ (x + v, x − v) of degree 2: 2.10).
- **AmbientAbelianVarietiesPartIII** (design #43370): 1.1(a) (slack 1 off a finite set: 2.17(b));
  1.3 (chord at a world and at a pad: 2.8(c)); 2.6(a) law (7), 2.6(c)–(e) (weights, MetricKit and
  its term: 2.10(d)); 2.7(b) (translation at slack 1: 2.12); 2.8(b)–(c) (conjugation of chords and
  weights: 2.12); 2.10(c)–(d) (height laws: 2.11(d)).
- **AmbientAbelianVarietiesPartIV** (design #43368): 2.6(a)–(b) (TorusKit; #X[D] = D^(2g_X):
  2.15); 2.7(b) (the instance); 1.3(d)–(e), 1.4(d), (f) (SmoothKit and DiscKit, for C7).
- **AmbientAbelianVarietiesPartV** (design #45417): 1.1(a), (c), (e) (actions, orbit–degree
  formula, X_F-defined iff rational: 2.11(a), 2.15); 1.2(a), (b) (twists, centres, killed, r-hard:
  1.1, 2.8, 2.12); 1.2(d) ((N): 1.7(b)); 3.10(e) (simple: 1.1, 1.5).
- **SmallSectionsOnAmbientAbelianVarieties** (design #43379): 1.3(b) (mixed degrees: 1.7(a)); 1.3(c)
  (one degree, the constant r: 2.17(a)); 3.8(a), (d) (NNData with e(X) > 0, NNTheory); 4.13(a)–(b)
  (dimension bound and equivariant bases: 1.6(b)).
- **SmallSectionsOnAmbientAbelianVarietiesPartII** (design #43398): 4.15(b) (instances of NNData and
  NNTheory, for C7).
- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (target #45363; triage submitted in board PR
  #45434): 1.1(a)–(c), (f), (h) (sec_d, fee_d, Small_d and their calculus: 2.8–2.17); 1.4 (dimension
  growth: 2.17(b)); 1.8(b) (descent by traces: 2.13); 1.9(a)–(d) (TubeBound, PlainAPI, API, the
  plain term: C5). Its ids are those of its submitted triage (C1 there: Layer 1 = 1.1–1.9).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (design #43380): 3.18(a) (scaleFee(X) ≥ 0), 3.18(c)
  (scaling by one z ∈ E: 2.14 step (2)).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** 4.19 and **PartIII** 2.14(c) (designs #43381,
  #43382): the instances of SmoothKit and DiscKit, for C7 only.
- **EllipticCurveTorsorPoints** (design #43338): 3.7(e) (orbit–degree formula over a number field
  F: 2.15).
- **EllipticCurveTorsorPointsPartII** (design #43349): 1.1(a) (representative pads: 2.9(a), 2.12(b));
  1.2(b) (small integers spanning K, inside the descent: 2.13); 1.5(a)–(b) (covariance; the direction
  of 1.5(b) that uses no law of an action: 2.9(a)); 1.7(d) (Siegel's lemma with congruences: 2.9(a)).
- **AbelianTorsorPoints** (design #45433): 2.3(b) and 2.8 (PacketKit and its instance), in C7 only.
- **AbelianTorsorPointsPartII** (#45386, triage submitted): 4.11(a), statement (2) (2.16), and
  4.11(c) (its instance, for C7).
- **On main, comparisons and the addition's route:** HeightsRationalPointsAndObstructions §5.2
  (scheme stabilizers); AbelianSchemesAndArithmeticModuli A6.4 (simple abelian varieties);
  GroupSchemesOverABase §4.6 (identity component and base change); SchemeAndStackFoundations §3.6
  (period divides index for curves, Compare only); TateShafarevichFiniteness (end goal, prose).
- **Comparison lines (no edges):** EllipticCurveTorsorPointsPartIV 1.3, 3.11, 3.12 (the elliptic
  counterparts of 2.8, 2.14–2.16); EllipticCurveTorsorPoints 3.8 (hardness bounds on the theta
  model).
- **Mathlib (verified at the pin):** `Matrix.det_updateCol_sum`, `RingHom.map_det`,
  `Subspace.biUnion_ne_univ_of_top_notMem` (GroupTheory/CosetCover.lean),
  `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `Nat.Primes`; finite-dimensional linear
  algebra (`Module.finrank`, `Module.Basis`).

**Addition (A1), to HeightsRationalPointsAndObstructions Layer 5** (on main), as filed.
- **Statement (the filing's, in the design's words).** Let A be a simple abelian variety
  (AbelianSchemesAndArithmeticModuli A6.4) over a perfect field k, and let Y ⊆ A be a closed
  subscheme with ∅ ≠ Y ≠ A. The clauses are:
  - (i) The reduced identity component B of Stab(Y) is 0, and Stab(Y) is a finite group scheme
    over k.
  - (ii) If k is algebraically closed, every Zariski-closed S ⊆ A(k) with ∅ ≠ S ≠ A(k) has a finite
    set {a : a + S = S}, and every Zariski-closed subgroup of A(k) other than A(k) is finite.
  - (iii) Conversely, an abelian variety of positive dimension in which every such Y has a finite
    stabilizer is simple.
- **Route.** As filed: §5.2's B is an abelian subvariety; by A6.4 it is 0 or A, and A is excluded
  since A is reduced and Y is nonempty. Formation of the identity component commutes with field
  extension (GroupSchemesOverABase §4.6), so Stab(Y) has dimension 0 and is finite. (ii) is the
  points of (i) for reduced Y. (iii) holds because an abelian subvariety lies in its own
  stabilizer. The filed Checks: E × E′ with S = E × {0}; Y = ∅ and Y = A; Y = {x}; Y = x + G; and
  dimension 0.
- **What is stated already.** §5.2 states the structure over a perfect field: B = Stab(X)_red⁰ is
  abelian, X = q⁻¹Y for q : A → A/B, and Y has finite full stabilizer. (i) follows from it in a few
  lines once B = 0 is known, but §5.2 never takes A simple. No roadmap on main, no open pull request
  (#7685 and #8224 change HeightsRationalPointsAndObstructions only by adding a §2.30), no board
  package and neither library states any clause of (A1). Tau Ceti's AbelianVariety folder has no
  IsSimple and no stabilizer. So the whole of (A1) is recorded as the addition, with its route citing
  §5.2.
- **Placement.** A new section next to §5.2, for instance 5.2a. That id is free on main and in every
  board package's additions; it is chosen at the port. No route of this part uses (A1). It appears
  on the Compare line of 1.5(a) only, never on a Needs line (as AmbientAbelianVarietiesPartV's C5
  does for its own (A1)).
- **Note for AmbientAbelianVarietiesPartV.** Its G2 (3.10(g)) routes the ambient form of (ii)
  through the bridge X ↦ A_X. Once (A1) is ported, that route can cite (A1)(ii) instead of arguing
  it.

## Consumers

The full filed texts of the open sibling targets were read from their board issues (report).

- **AbelianTorsorPointsPartV** (#45389), the one direct consumer. It cites:
  - §1 (the index class, Seed/Index/Interface.lean);
  - §7(b) (its term);
  - §13 (the descent by traces, where the deep term enters);
  - §15 (no base point, "the index class" against hardness);
  - §17(b) (the term of the class API, installed by its approximation theorem).
- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (#45363) names 2.17(b) as the term of its class
  API, in prose only (its C5(e)). It is a supplier, not a consumer edge.
- **Indirect.** AbelianTorsorPointsPartVI through Part V, and the end goal TateShafarevichFiniteness
  (main) through the family's headlines. TorsorPointsAndPairingIncrementsForTateShafarevichClasses
  (merge order) states the period bound that the family's approximation theorem serves.
- **No other consumer.** `roadmaps grep 'AbelianTorsorPoints'` finds no match on main or at any
  open head. Parts III and VI cite no section of this part.

Merge order: after the suppliers of C8, and before AbelianTorsorPointsPartV.

## Sources

- **OAI26lib.** The collection's Lean development, openai/math at commit 25d68c0, folder lean/OAI.
  Apache-2.0 (lean/LICENSE); licence class author-page; certified. It is machine-written and not
  refereed, read as text with nothing built.
  - Restated: the 18 files of Scope.
  - Cited, not restated: Seed/SpanAPI.lean (the class API, owned by
    SmallSectionsOnAmbientAbelianVarietiesPartIV), Seed/Trace.lean (the descent, ibid.).
  - Same key as in the family's other manifests. It is cited by file and declaration (C2).
- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is not peer reviewed.
  - Location: openai/math at commit 25d68c0, paper.pdf; Apache-2.0; author-page; certified.
  - Cited for the closing record only: Proposition 2.4 (p. 18), §2.1 with Definition 2.5 and
    Proposition 2.6 (p. 19), §2.6 (from p. 33), Definition 2.15 and Lemma 2.16 (p. 34; proof
    pp. 34–35).
  - Same key and sha256 as the family's other manifests.
- **No book or paper beyond these is needed.** Every route is written in the filing from Mathlib,
  the cited roadmaps and earlier sections. (A1)'s route cites roadmaps on main. Nothing is
  paywalled and no text is missing, so there is no needs-references request.
- Both entries are in `packages/AbelianTorsorPointsPartIV/sources.toml` (`sources check`: 0 problems).

## Risks

- **R1, suppliers on the board only.** Every supplier of the family is a board design or a submitted
  triage, with no content pull request.
  - The section check reports such a supplier as unresolved on Needs lines, in signed, bare and
    layer form. The design follows the family's practice: citations in prose, contracts and
    `### Dependencies`, signed, and Needs lines with only what resolves (Suppliers).
  - Ids may move if a supplier's design renumbers despite its C1; follow its table.
  - SmallSectionsOnAmbientAbelianVarietiesPartIV's triage is not yet merged. If its final ids for
    1.9(a)–(d), 1.8(b) or 1.4 differ, follow them.
- **R2, Suggested.lean.** The carriers are in neither Mathlib nor Tau Ceti: ambient abelian
  varieties, twists, worlds, pads, forms_d, weight_w, sec_d, SmallSec and the seven classes.
  Stating the headlines would restate a large tower of definitions, or need sorry'd data, unless the
  suppliers' acceptance files declare them first. C10 says what can be signed against Mathlib alone.
- **R3, class arguments and inherited statuses.** 2.17(b) is T1 given seven class arguments, all
  closed by terms owned elsewhere (C7). Two of those terms are T2 in their roadmaps:
  AmbientAbelianVarietiesPartIII 2.6(e) and AmbientAbelianVarietiesPartIV 2.7(a). G3 inherits them.
  A supplier that adds a class argument to an instance changes the class-argument lists here, which
  must stay as the Lean has them. 2.9(a) rests on EllipticCurveTorsorPointsPartII 1.7(d), which is T1
  given that design's addition (A2) to DiophantineApproximationAndTranscendence 2.8. If (A2) is not
  taken there, its fallback (that design's 1.7(f)) applies.
- **R4, the classical index bound is not planned.** M2's Proposition 2.6 is explicit in g, e and r,
  and its proof (projective conormals and their specialization) has no counterpart in the Lean or the
  libraries. This part plans the Lean's bound, of the form (d + 2)^C with C depending on the
  embedded X, and records the difference in the closing record. A roadmap that wants the classical
  form must plan conormals; it would cite 1.7(c) as the ambient form.
- **R5, fidelity.** The part restates a machine-written, unrefereed Lean development. I checked the
  routes of §§2–7 and 9–17 and every filed Check by hand, and found no error (report). The design
  keeps each route's inequalities written out (T1). Two hypotheses are idle in the Lean's own
  statements, and the design notes both without dropping them:
  - g_X > 0 in (S), implied by simplicity under TorusKit;
  - "F need not be a number field" in 1.1, where only K enters (N).
- **R6, (A1) is a cross-roadmap addition.** It lands in HeightsRationalPointsAndObstructions at the
  port, with its id chosen then. No route of this part depends on it, so a delay there blocks
  nothing here.
