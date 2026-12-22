Verdict: part-ii
Name: SmallSectionsOnAmbientAbelianVarietiesPartIII
Base: SmallSectionsOnAmbientAbelianVarieties
Owner: none

# Small sections on ambient abelian varieties, Part III: ramification tools at a pad — roots of unity modulo a prime, local differents of auxiliary fields, integral polynomials, approximate continuations, enlarged residue fields, and fields of definition along orbits

Filed as board issue #42741. The filed text (`packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C8 and the general statements G1–G3 below. The report
(`reports/TARGET-SmallSectionsOnAmbientAbelianVarietiesPartIII.md`) records the searches, the check
of every filed Lean locator and route, and the consumer census.

The most important items:
- **The headlines hold as filed.** The routes of §§1–7 and 9 were checked step by step (report). The
  existence of a continuation (§6), the enlargement (§7(c), with its constant), the transport along
  orbits and the frequencies (§9) are new everywhere. Every class argument is closed in the family,
  so no statement here is conditional.
- **§8 is planned already.** EllipticCurveTorsorPointsPartIII owns the orbit lemma for any action of
  a fixer, as its new section 2.10a (its triage's G1). Filed §8(a)–(b) are 2.10a(ii)–(iii) for the
  action restricted to fixer K. The action calculus of the filed Conventions (i) and (iv) is
  EllipticCurveTorsorPoints 3.7(e) (its triage's G1). This part cites both and plans neither again
  (C4).
- **The general forms of §§1, 3, 4 are mostly in the libraries.** §1(a) is Tau Ceti
  `IsPrimitiveRoot.map_residue` for any local ring. §1(d) is Mathlib `IsOfFinOrder.norm_eq_one`.
  §3(a) and §3(b) are cases of Tau Ceti `MvPowerSeries.norm_restrictedEval₂_sub_le` and
  `PowerSeries.IsRestricted.norm_evalAt_le_gaussNorm_mul_prod`. §4(a) is Tau Ceti
  `NormedField.exists_lt_norm_lt_of_isAlgClosed`. The routes cite them (C5). What is missing
  becomes G1 (§1(b)–(c) over any local ring or ultrametric field) and G2 (§4(c) over any
  algebraically closed ultrametric field).
- **G3.** localDiff(K, e) depends only on the absolute value e induces on K. This is the general
  form of §2(a), new clause 1.2(a′).

## Scope

This is Part III of a three-part family:

| Part | Roadmap | State on the board | Subject (filed) |
| --- | --- | --- | --- |
| I | SmallSectionsOnAmbientAbelianVarieties | target #42739, triaged (verdict design; its triage file is on board main) | transverse intersections, generation of forms in high degree, Hilbert data and Bertini classes |
| II | SmallSectionsOnAmbientAbelianVarietiesPartII | target #42740, claimed | Hilbert data and weighted jets, the instances of the two classes |
| III | this roadmap | target #42741 | ramification tools |

**Why `part-ii`.** The filer split the family's Lean (ShaAV, the NN and Seed folders) into three
parts. This part restates the Seed ramification files. It uses no section of Part I or Part II. Parts
I and II name this part only in the family's list of headlines, which is prose. Part I's triage says
the same: Part III cites its headlines "(scope)" only. So there is no edge between the parts. The
family's name, numbering and end goal are shared, as in the sibling families: AmbientAbelianVarieties,
ArcsAndDiscs, EllipticCurveTorsorPoints. Part I is the base by name. The material does not continue
LocalDifferentsThroughEmbeddings as its Part III. §6's consequence and §§8–9 also need the ambient
abelian varieties and the EllipticCurveTorsorPoints parts, and the filed family places these tools
here.

The part restates lean/OAI/NumberTheory/ShaAV of the collection's Lean (OAI26lib):
Bridge/Cycl, Seed/Auxiliary/Pads, Seed/Ram/*, Twist/{Action, Basic, Field} and Seed/Trap/*. It has
three layers, named by their mathematics, plus a closing record:

- **Layer 1, roots of unity, local differents and polynomials at a pad** (filed §§1–4):
  - reduction of roots of unity of order prime to q in the closed unit ball of ℂ_q (§1);
  - local differents of auxiliary fields: congruence, a uniform bound, transport, and "small
    local differents give an unramified field" (§2);
  - polynomials integral at a pad: the Lipschitz bound and the bound through roots (§3);
  - the ultrametric intermediate value lemma (§4).
- **Layer 2, approximate continuations** (filed §§5–6):
  - approximate continuations and their algebra (§5);
  - their existence when a relative local different is large, a headline (§6);
  - the consequence of §6: a bound on local differents by separation, for a point of an
    ambient abelian variety.
- **Layer 3, enlarged residue fields and orbits** (filed §§7–9):
  - residue-wide fields and the uniform cyclotomic enlargement, a headline (§7);
  - the span and root discriminant of the field of a smooth point, a headline that cites its
    owner (§8, C4);
  - the action calculus (ii)–(iii), new section 3.8a (C4);
  - transport and frequencies along orbits, headlines (§9).
- **Closing record** (filed §10): what the manuscript M2 states, one line per difference.

**Not here.**
- *Pads, contacts, localDiff, ur, inertia, O_p, k_p, red, worlds, asum, adelicCost, the class of
  place data:* LocalDifferentsThroughEmbeddings (board design #43302).
- *The class of laws of local differents, stab, Orbit, idx, rad, cost, rep, fibres,
  uniformisers, distinct conjugates, integral interpolation:* LocalDifferentsThroughEmbeddingsPartII
  (board design #43317).
- *Fields of definition and orbits for any action of a fixer:* EllipticCurveTorsorPoints 3.7(e).
- *The span and discriminant of the field of a point:* EllipticCurveTorsorPointsPartIII 2.10a.
- *Often, representative pads, PadIso, the representative transport and the covering criterion:*
  EllipticCurveTorsorPoints 3.13(c), EllipticCurveTorsorPointsPartII 1.1(a),
  EllipticCurveTorsorPointsPartIII 3.11(e) and EllipticCurveTorsorPointsPartIV 1.8(b).
- *Ambient abelian varieties, law data, slacks, peaks, aff_i, chord_w, gap_w, MetricKit and its
  term:* AmbientAbelianVarieties I–III.
- *Unram, diffLog and rdLog:* PressureLawsAndTaggedPackets (Part I) and
  PressureLawsAndTaggedPacketsPartIII 3.6.
- *The classical local theory:* Krasner's lemma (LocalFieldsRamificationPartII §4.1, Mathlib
  `IsKrasner.krasner`), ramification of cyclotomic fields (Mathlib) and ColemanIntegration L2.2.
  These are comparisons or cited facts.

**Consolidation.** Every open target and design on the board was compared with this one by object
(report). Only one overlap is real, §8, and it is settled by ownership, not by a merge:
- *EllipticCurveTorsorPointsPartIII* (#43339): its 2.10a(ii)–(iii) are filed §8(a)–(b) here,
  for any action of fixer K. The collection proves the two forms twice (ShaAV/Seed/Ram/Orbit.lean
  against ShaFiniteness/Section/{Relative, Discriminant}.lean). That triage placed the general form
  there, because this part cites it and Part IV. The rest of the two targets plan different
  theories, so this is not a merge.
- *EllipticCurveTorsorPoints* (#43338): its 3.7(e) is the filed Conventions (i) and (iv) for any
  action. This part cites it.
- *LocalDifferentsThroughEmbeddings* I–II (#43302, #43317): these state no consequence of §2 and no
  continuation. Their triages list this part as a consumer.
- *AmbientAbelianVarieties* I–IV, *ArcsAndDiscs* I–III, *SmallSections* I–II and *EllipticCurveTorsorPoints*
  IV–V: none plans integral polynomials at a pad, continuations, residue-wide fields or orbit
  frequencies.
- *Main and open pull requests:* no match for continuations, residue-wide fields, fields of
  definition of a point, or frequencies of embeddings (report, searches).

## Corrections and conventions (binding on the design)

- **C1, section ids.** Minor id = filed § number, as the family does:
  - Layer 1 is 1.1–1.4, Layer 2 is 2.5–2.6 and Layer 3 is 3.7–3.9.
  - The closing record keeps the number 10, as a closing section 10 or as 3.10.
  - Clause letters stay as filed. §6's consequence stays inside 2.6, under the heading
    "Consequence", as filed.
  - New items take suffixed ids: 1.1(b′), 1.1(c′) (G1), 1.2(a′) (G3), 1.4(c′) (G2), 3.8a (C4).
  - The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n.
  - No consumer cites a filed id of this part (Consumers), so nothing else constrains the ids.
- **C2, locators.**
  - OAI26lib is cited by file path and declaration name, never by line. Write the names
    unbackticked, for example "Seed/Ram/Gauss.lean (exists_continuation, vanishing_bound,
    closest)".
  - Every filed line range was checked at commit 25d68c0, and each lands on the declarations it
    names (report). That covers the 16 restated files, Trap/{Graph, Approx},
    ShaFiniteness/Pad/Expansion and RankCircuits/Place/Complete.
  - M2 (OAI26TSF) is cited by printed number and page only. The filed "l." numbers are lines of the
    LaTeX source and are not used. Pages, where printed = position:
    - Definition 2.7 and the paragraph after it, p. 20;
    - §2.3, models from Raynaud's uniformisation and Mumford's construction, p. 23;
    - Lemma 2.13, p. 28, with its proof on pp. 28–31: the adjunctions unramified at p and the
      ℓ₀-power roots of unity on p. 30, the Jacobian bound on the different on p. 31;
    - §2.5, a single Frobenius orbit, p. 32;
    - Lemma 2.18, p. 37, with its proof on p. 38.
- **C3, supplier ids.** Cite the family's suppliers by the ids their triages give. The filed ids
  map as follows:

  | Supplier (state) | filed § cited | id |
  | --- | --- | --- |
  | LocalDifferentsThroughEmbeddings (design #43302) | §1(d); §2(b)–(d); §3; §4(a)–(b); §8(a)–(c); §8(b) field 1; §9(a); §10; §12(c) | 1.1(d); 1.2(b)–(d); 2.3; 2.4(a)–(b); 3.8(a)–(c); 3.8(b) field 1, closed by 3.8(g); 3.9(a); 4.10; 4.12(c) |
  | LocalDifferentsThroughEmbeddingsPartII (design #43317) | §1(a) laws 2, 4, 5, 7, 8, 9, 10, 12; §1(b); §1(c); §2(a)–(d), (i)–(l) | 1.1 (laws by number, consequences); 1.3 (the class holds); 1.2(a)–(d), (i)–(l), per its G1 table |
  | EllipticCurveTorsorPoints (design #43338) | §13(c); Conventions (i), (iv) | 3.13(c); 3.7(e) |
  | EllipticCurveTorsorPointsPartII (design #43349) | §§1(a), 2(b), 4(b) | 1.1(a), 1.2(b), 1.4(b) |
  | EllipticCurveTorsorPointsPartIII (design #43339) | §§10(a), 11(e); filed §8 here | 2.10(a), 3.11(e); 2.10a(ii)–(iii) |
  | EllipticCurveTorsorPointsPartIV (design #43350) | §8(b) | 1.8(b) |
  | AmbientAbelianVarieties (design #43359) | §§6(a)–(b), 7(c) | 2.6(a)–(b), 2.7(c) |
  | AmbientAbelianVarietiesPartII (design #43358) | §4(b) | 5.4(b) |
  | AmbientAbelianVarietiesPartIII (design #43370) | §1(a), (d); §§3–4; §3(c); §6(b), (c), (e); §7(a)–(b) | 1.1(a), (d); 1.3–1.4; 1.3(c); 2.6(b), (c), (e); 2.7(a)–(b) |
  | PressureLawsAndTaggedPacketsPartIII (design #42514) | §6(e) (Remark only) | 3.6(e) |

  Where a design's own table renumbers, follow it. On main: ColemanIntegration L2.2. In an open
  pull request: LocalFieldsRamificationPartII §4.1 (#1813, Remark of §6 only).
- **C4, two sections are planned elsewhere.**
  - (a) *The action calculus.* In the Conventions, recall (i) (actions, "defined over", smooth,
    orbits, A.field) and (iv) by citing EllipticCurveTorsorPoints 3.7(e). Say once how the notions
    match: x is defined over K in the filed sense, for any K ∈ Amb, iff x is defined over F ⊔ K in
    the sense of 3.7(e). Restate neither (i) nor (iv).
  - (b) *Section 3.8a.* The filed (ii)–(iii) are elementary consequences of (i) that 3.7(e) does
    not list. Examples are act(g⁻¹, ·) inverting act(g, ·), x defined over L giving g·x defined
    over g(L), and the minimality of A.field(K, x). They become section 3.8a ("actions of a fixer:
    inverses, transport, minimality"), T1 with the filed one-line routes, so that 3.9 can name them
    on its Needs line. §9(a), the equivariance A.field(K, g·x) = g(A.field(K, x)), stays in 3.9.
    Neither EllipticCurveTorsorPoints 3.7(e) nor 2.10a states it. If that design adds (ii)–(iii)
    or §9(a), cite it instead.
  - (c) *Section 3.8.* Keep the filed statement of §8(a)–(b) in the A.field notation; it is a filed
    headline. Its whole route is one paragraph:
    - restrict A to fixer K ≤ fixer F;
    - fixer K ∩ Stab(x) is the fixer of A.field(K, x) (EllipticCurveTorsorPoints 3.7(e)), so
      A.field(K, x) is the M of EllipticCurveTorsorPointsPartIII 2.10a (LocalDifferentsThroughEmbeddings
      1.1(d));
    - then 2.10a(ii)–(iii).
    No new proof is written. The filed Source line (Seed/Ram/Orbit.lean: orbit_span,
    orbit_discr_eval) stays as the locator. The filed route moves to a comparison remark, or is
    dropped.
- **C5, cite the library's general forms in the routes.**
  - **§1(a).** Tau Ceti `IsPrimitiveRoot.map_residue`: in a local ring where n is a unit,
    reduction keeps a primitive n-th root primitive. Use it with R = O_q: q ∤ n makes n a unit,
    and Mathlib `IsPrimitiveRoot.of_map_of_injective` takes the root from ℂ_q to O_q. Tau Ceti
    `TauCeti.eq_of_residue_eq_of_pow_eq_one` is the injectivity behind it. ColemanIntegration L2.2
    stays as the filed alternative.
  - **§1(d).** Mathlib `IsOfFinOrder.norm_eq_one` with `IsPrimitiveRoot.isOfFinOrder`. Keep the id
    1.1(d) as a cited fact, not a new statement.
  - **§3(a).** The general form is Tau Ceti `MvPowerSeries.norm_restrictedEval₂_sub_le`, with
    polyradius 1 and unit Gauss norm ≤ 1. The filed divisibility route through
    `Polynomial.sub_dvd_eval_sub` may stay, as the simpler one-variable argument.
  - **§3(b).** Tau Ceti `PowerSeries.IsRestricted.norm_evalAt_le_gaussNorm_mul_prod` over the
    complete field ℂ_p, with c = 1 and Z the multiset of the distinct e(z_i), i ∈ s. Name it in
    the route, as the filed route through `Multiset.prod_X_sub_C_dvd_iff_le_roots` reproves it.
  - **§4(a).** Tau Ceti `NormedField.exists_lt_norm_lt_of_isAlgClosed` with Mathlib
    `PadicComplex.isAlgClosed`. **§4(b)** is Mathlib `IsUltrametricDist.norm_add_le_max`.
  - **§7.** Keep the filed Remark: Mathlib `IsCyclotomicExtension.Rat.ramificationIdxIn_eq_of_not_dvd`
    is the classical form of the unramified clause.
- **C6, statuses and closed classes.**
  - Statuses as filed: §§1–5, 7, 9 and 3.8a are T1; §5 is a definition with T1 facts; §6 is T1
    and its consequence T2.
  - Step (1c) of the consequence, a compactness argument over all worlds, is not written out, so
    the T2 status of the consequence is correct and must not be upgraded.
  - §8 is T1 through 2.10a. The class of place data is closed by LocalDifferentsThroughEmbeddings
    3.8(g), which is that triage's G1, so filed §8(b) needs no "given the instance". If that design
    drops 3.8(g), use the fallback wording "T1 given the instance, of which the route uses field 1
    only".
  - State once in the Conventions that every class argument is closed:
    - Pads by LocalDifferentsThroughEmbeddingsPartII 1.3 (filed §1(b));
    - MetricKit by AmbientAbelianVarietiesPartIII 2.6(e), T2 there;
    - "A.field(K, x) is a number field" by EllipticCurveTorsorPoints 3.7(e) for smooth x.
  - The Lean's class arguments are exactly those of the filing: §2(b)–(d) take Pads; §§7, 9 install
    its term locally; the consequence takes MetricKit; §8(b) and §9(b)–(d) take the number-field
    instance (report).
- **C7, merge order.** None of the family is in `merge-order/ORDER.txt`. This part must come after:
  - LocalDifferentsThroughEmbeddings I–II;
  - EllipticCurveTorsorPoints I–IV;
  - AmbientAbelianVarieties I–III;
  - PressureLawsAndTaggedPackets (Part I, in the order) and PressureLawsAndTaggedPacketsPartIII.

  ColemanIntegration (main) and LocalFieldsRamificationPartII (in the order) are already earlier.
  No edge forces a place relative to SmallSections I–II. By family numbering, put it after them.
- **C8, names.**
  - "Continuation", "model", "selection" and "residue-wide" are the collection's names. Define them
    at first use.
  - "frame_w" (§6 consequence) is not AmbientAbelianVarietiesPartIII's frame of weights. "probe" and
    "distinguished at level δ" are new here.
  - "Often" is EllipticCurveTorsorPoints'. "ball" (IntegralPoly.lean) is the closed unit ball O_p of
    LocalDifferentsThroughEmbeddings 3.9(a).
  - "§1" of this part is not ColemanIntegration L2.2. Name Lean declarations so that they do not
    collide with SmallSections I's or AmbientAbelianVarietiesPartIII's.

## General statements beside the filed ones (binding)

- **G1. Roots of unity under reduction, in general** (new 1.1(b′), 1.1(c′); T1).
  - (b′) Let R be a local ring with residue map res, a, b ∈ ℕ with ab > 0 and (a : R) a unit, and
    ζ ∈ R a primitive (ab)-th root of unity. Then a divides the order of res ζ, so a ≤ that
    order.
    - Route: ζ^b is a primitive a-th root (Mathlib `IsPrimitiveRoot.pow`), and so is res(ζ)^b
      (Tau Ceti `IsPrimitiveRoot.map_residue`).
    - Then use Mathlib `orderOf_pow_dvd`, and `IsOfFinOrder.orderOf_pos` since res(ζ)^(ab) = 1.
  - (c′) Let K be a field with a norm satisfying the ultrametric inequality, O its closed unit ball
    (a local ring with maximal ideal {‖z‖ < 1}), and red its residue map. For x, y ∈ O,
    ‖x − y‖ = 1 iff red x ≠ red y. Hence for ζ ∈ O and m ≠ n below the order of red ζ,
    ‖ζ^m − ζ^n‖ = 1.
  - The filed §1(a)–(c) are the case K = ℂ_q, R = O_q (C5), and stay as filed.
- **G2. The intermediate value lemma over any algebraically closed ultrametric field** (new
  1.4(c′); T1).
  - Statement. Let K be an algebraically closed field with a nontrivial norm satisfying the
    ultrametric inequality (Mathlib `NontriviallyNormedField` with `IsUltrametricDist`). Let ι be
    finite, P_i ∈ K[X], x, y ∈ K and 0 ≤ r < s. Suppose P_i(x) = 0 for every i and ‖P_i(y)‖ > s
    for some i. Then some t ∈ K has ‖t − x‖ < ‖y − x‖, ‖P_i(t)‖ ≤ s for every i, and
    ‖P_j(t)‖ > r for some j.
  - Route: the filed route of §4(c), verbatim in K. Take c by Tau Ceti
    `NormedField.exists_lt_norm_lt_of_isAlgClosed`. Each P_i − c splits since K is algebraically
    closed.
  - The filed §4(c) is the case K = ℂ_p, applied to the e-images of the P_i, and stays as filed.
  - Comparison only: Tau Ceti's lemniscate decomposition
    `TauCeti.ValuationSpectrum.exists_setOf_vle_eq_iUnion_closedSubdisc_and_setOf_vle_eq_iInter`
    (AdicSpace/Spa/Polydisc)
    describes sublevel sets of a polynomial by discs, for points of the adic disc. It is another
    statement.
- **G3. localDiff depends only on the place of K** (new 1.2(a′); T1).
  - Statement. Let K ∈ Amb be a number field, and e, d pads at p with |e(x)| = |d(x)| for every
    x ∈ K. Then localDiff(K, e) = localDiff(K, d). Equivalently, by LocalDifferentsThroughEmbeddings
    3.9(b), e and d have the same centre on K.
  - Route, first form: by LocalDifferentsThroughEmbeddings 2.3(c), the two embeddings differ by an
    isometric automorphism σ of ℂ_p. Then v ↦ σ∘v permutes FinEmb(K, p) and preserves contacts, as
    in the filed route of §2(a).
  - Route, second form: LocalDifferentsThroughEmbeddingsPartII 2(b′) gives
    localDiff(K, e) = (v_𝔭(𝔇_K)/e_𝔭)·log p at the centre 𝔭.
  - The filed §2(a) (equality on all of ℂ) is a case of it. Then §2(c) holds with |d(gx)| = |e(x)|
    asked for x ∈ K only. State that as the general form in 1.2(a′) and keep (a), (c) as filed.

## Final targets

Notation as in the filed Notation and conventions and C3. K, L, M ∈ Amb; e, d pads at a prime p;
locators into OAI26lib by file and declaration.

1. **Existence of an approximate continuation (headline, 2.6; Seed/Ram/Gauss.lean,
   exists_continuation).**
   - Hypotheses: number fields K ⊆ L in Amb, a pad e at p, reals 0 ≤ r < s and 0 < ε ≤ 1 with
     localDiff(K, e) − log ε < localDiff(L, e). A finite family y_i ∈ L ⊔ ur e with |e(y_i)| ≤ 1,
     such that every g ∈ inertia e that fixes K and has |e(g(y_i) − y_i)| ≤ s for all i fixes L.
   - Conclusion: there is an approximate continuation φ for (K, L, e, ε) (2.5). It has
     |e(φ(y_i) − y_i)| ≤ s for all i, and r < |e(φ(y_j) − y_j)| for some j.
   - Status T1 by the filed seven steps, through 1.3, 1.4, 2.5 and LocalDifferentsThroughEmbeddingsPartII
     1.2(a)–(d), (i)–(l).
2. **A bound on local differents by separation (2.6, consequence, T2; Seed/Trap/Different.lean,
   diff_bound, with Trap/{Frame, Continue, Transfer}).** For a standard algebraic ambient abelian
   variety X over a number field F ∈ Amb, under MetricKit, and 0 < δ ≤ r < s ≤ 1, there is C such
   that the following holds:
   - for all number fields F ⊆ K ⊆ L in Amb, all p and e, and every x ∈ X rational over L ⊔ ur e;
   - if every g ∈ inertia e that fixes K with chord_w(x, act_g x) ≤ s fixes L,
   - and every y with r < chord_w(x, y) ≤ s is distinguished from x at level δ over K ⊔ ur e,
   - then localDiff(L, e) ≤ localDiff(K, e) + C.

   MetricKit is closed (C6), so the statement holds outright.
3. **The uniform enlargement (headline, 3.7(c); Seed/Ram/Enlarge.lean, enlargeResidue), with
   3.7(a)–(b) (ResidueWide, ResidueWide.mono, enlarge_at).**
   - Hypotheses: a number field F ∈ Amb and a finite set S of primes. Choose primes ℓ ∉ S and
     ℓ′ ∉ S ∪ {ℓ}, and put a = 1 + log[F : ℚ] + |rdLog F| + 2·max(log ℓ, log ℓ′) and C = 100a² + a.
   - Conclusion: for every N ≥ 1 and every prime p there is a number field L ⊇ F with
     log[L : ℚ] ≤ C(1 + log N) and adelicCost L ≤ C(1 + log N)². For every q ∈ S ∪ {p}, L is
     residue-wide at q for N, and localDiff(L, e) = localDiff(F, e) at every pad e at q.
   - Status T1. The constant was checked (report).
4. **The field of a smooth point: span and root discriminant (headline, 3.8(a)–(b); Seed/Ram/Orbit.lean,
   orbit_span, orbit_discr_eval).**
   - Setting as filed: F ⊆ K number fields, A an action of fixer F, x smooth, O = O(K, x),
     M = A.field(K, x). S is a family of functions α → ℂ spanning ℂ^O, with f(g·x) = g(f(x)) for g
     fixing K.
   - (a) The f(x)·u, f ∈ S and u in a ℚ-spanning set U of K, span M over ℚ.
   - (b) If B is field-finite with |f(x)|_w ≤ exp B(w) at every world w, then
     rdLog M ≤ 2(asum B + adelicCost K + 1 + log[M : ℚ]).
   - Status: T1, as the instance of EllipticCurveTorsorPointsPartIII 2.10a(ii)–(iii) (C4).
5. **Transport and frequencies along orbits (headlines, 3.9(a)–(d); Seed/Ram/Sampling.lean,
   field_act_le, Smooth.field_act, diff_transport, exists_rep_localDiff, unram_of_rep, often).**
   - Setting as filed, with F ⊆ K number fields and x smooth.
   - (a) A.field(K, g·x) = g(A.field(K, x)) for g ∈ fixer F fixing K.
   - (b) Every pad e at p has a representative pad d over K and y ∈ O(K, x) with
     localDiff(A.field(K, y), d) = localDiff(M, e) and localDiff(K, d) = localDiff(K, e).
   - (c) The unramified criterion, as filed.
   - (d) Frequencies on the orbit give Often(M, r, e ↦ P(e, x)).
   - Status T1.
6. **Layer 1 as filed (1.1–1.4; Bridge/Cycl.lean, Seed/Auxiliary/Pads.lean,
   Seed/Ram/{IntegralPoly, Intermediate}.lean).**
   - §1(a)–(c) and §1(d), the latter cited (C5);
   - §2(a)–(d), among them "small local differents give an unramified field": if
     localDiff(K, e) < (log p)/2 for every pad e at p, then Unram(K, p), for every number field K;
   - §3(a)–(b) and §4(a)–(c).
   - Statuses T1.
7. **Approximate continuations (2.5; Seed/Ram/Continuation.lean).** The definition, with (a) and
   (b) as filed: the polynomial bounds under φ. Definition; T1.
8. **3.8a, the action calculus (ii)–(iii)** (C4(b)). T1.
9. **G1, G2, G3** above: 1.1(b′), 1.1(c′), 1.4(c′), 1.2(a′). T1.
10. **The closing record** (10), with the pages of C2.

Headlines, as filed: 2.6, 3.7(c), 3.8(b) and 3.9. The general forms added beside them are G1–G3.

## Suppliers

Board designs (ids per C3), all earlier in the order of supply (C7):
- **LocalDifferentsThroughEmbeddings**:
  - Notation; 1.1(d), 1.2(b)–(d) (fixed fields, embeddings, degrees);
  - 2.3, 2.3(c) (pads, isometric transport; G3), 2.4(a)–(b) (contacts, localDiff, ur, inertia);
  - 3.8(a)–(c), 3.8(g) (adelicCost, cofinite unramified primes, the class of place data closed);
  - 3.9(a)–(b) (O_p, k_p, red, centres);
  - 4.10, 4.12(c) (worlds, asum).
- **LocalDifferentsThroughEmbeddingsPartII**:
  - 1.1 (laws 2, 4, 5, 7, 8, 9, 10, 12; consequences) and 1.3 (the class holds);
  - 1.2(a)–(d), (i)–(l) (stab, Orbit, costs, fibres, uniformisers, representatives, distinct
    conjugates, integral interpolation);
  - 2(b′) (G3's second route).
- **EllipticCurveTorsorPoints**: 3.7(e) (the action calculus, C4) and 3.13(c) (Often).
- **EllipticCurveTorsorPointsPartII**: 1.1(a) (representative pads); 1.2(b) and 1.4(b), reached
  through 2.10a.
- **EllipticCurveTorsorPointsPartIII**: 2.10a(ii)–(iii) (3.8, C4); 3.11(e) (PadIso and the
  representative transport, 3.9(b), (d)); 2.10(a) (comparison).
- **EllipticCurveTorsorPointsPartIV**: 1.8(b) (the covering criterion, 3.9(d)).
- **AmbientAbelianVarieties** 2.6(a)–(b), 2.7(c); **AmbientAbelianVarietiesPartII** 5.4(b);
  **AmbientAbelianVarietiesPartIII** 1.1(a), (d), 1.3–1.4, 2.6(b), (c), (e), 2.7(a)–(b). All are for
  §6's consequence only.
- **PressureLawsAndTaggedPackets** (Part I; open pull request #7656, in the order): R_K, n_K.
  **PressureLawsAndTaggedPacketsPartIII** 3.6: Unram, diffLog; 3.6(e) in the Remark of 1.2 only.

On main and in open pull requests:
- **ColemanIntegration** L2.2 (main): §1's filed route, now an alternative (C5).
- **LocalFieldsRamificationPartII** §4.1 (open pull request #1813, in the order): Krasner's lemma
  over a henselian base, in the Remark of 2.6. A comparison, never a Need.

Mathlib (each found in the pinned tree):
- `IsOfFinOrder.norm_eq_one`, `IsPrimitiveRoot.isOfFinOrder`, `IsPrimitiveRoot.pow`,
  `IsPrimitiveRoot.of_map_of_injective`, `orderOf_pow_dvd`,
  `IsOfFinOrder.orderOf_pos`;
- `Polynomial.sub_dvd_eval_sub`, `Multiset.prod_X_sub_C_dvd_iff_le_roots`;
- `PadicComplex.isAlgClosed`, `IsUltrametricDist.norm_add_le_max`;
- `exists_nat_pow_near`, `exists_nat_pow_near_of_lt_one`;
- `Complex.isPrimitiveRoot_exp`, `IntermediateField.finrank_sup_le`;
- `IsCyclotomicExtension.Rat.ramificationIdxIn_eq_of_not_dvd` (Remark of 3.7);
- `IsKrasner.krasner` (Remark of 2.6).

Tau Ceti (each found in the pinned tree):
- `IsPrimitiveRoot.map_residue` and `TauCeti.eq_of_residue_eq_of_pow_eq_one` (RingTheory/RootsOfUnity/LocalRing.lean);
- `MvPowerSeries.norm_restrictedEval₂_sub_le` (RingTheory/MvPowerSeries/TateAlgebra/Eval.lean);
- `PowerSeries.IsRestricted.norm_evalAt_le_gaussNorm_mul_prod` (RingTheory/PowerSeries/Weierstrass/Schwarz.lean);
- `NormedField.exists_lt_norm_lt_of_isAlgClosed` (Analysis/Normed/Field/Basic.lean);
- `TauCeti.ValuationSpectrum.exists_setOf_vle_eq_iUnion_closedSubdisc_and_setOf_vle_eq_iInter`
  (comparison for G2).

Additions requested: none. The filing writes none, and this triage creates none. G1–G3 are owned
here. Their library parts are cited.

## Consumers

- **Inside the family.** Parts I and II name 2.6, 3.7(c), 3.8(b) and 3.9 in their list of the
  family's headlines. That is prose, not a Need. No section of theirs uses this part.
- **Census.** Every open target body and every board package on board main was searched for this
  part's name and objects (report). No target or design cites a section of this part.
  - The triages of LocalDifferentsThroughEmbeddings I–II, EllipticCurveTorsorPoints I–IV and
    AmbientAbelianVarieties I–III list it as their consumer.
  - AmbientAbelianVarietiesPartIV and ArcsAndDiscs I record that it cites nothing of theirs.
- **End goal.** TateShafarevichFiniteness (main) is the family's stated end goal. The collection's
  proof of finite Ш imports these files. No section of that roadmap states these tools.
- **Library use.** G1 and G2 are general facts about local rings and ultrametric fields. G3 makes
  localDiff a function of the place. "Small local differents give an unramified field" (1.2(d))
  holds for every number field, pad by pad.

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI | ShaAV: Bridge/Cycl, Seed/Auxiliary/Pads, Seed/Ram/{IntegralPoly, Intermediate, Continuation, Gauss, Enlarge, Orbit, Sampling}, Twist/{Action, Basic, Field}, Seed/Trap/{Frame, Continue, Transfer, Different, Graph, Approx}; ShaFiniteness/Pad/Expansion; RankCircuits/Place/Complete; by file and declaration | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | as in C2 | the authors' repository (author-page) | certified |

Both are recorded in `packages/SmallSectionsOnAmbientAbelianVarietiesPartIII/sources.toml`, with the
family's keys. The manifest check reports 0 problems.
- All 20 Lean files were read through the sources service at commit 25d68c0. Every filed line range
  lands on the declarations it names (report).
- The 16 restated files carry no copyright line, as the filing says.
- The filing cites no book or paper. Its classical comparisons are to roadmaps and library
  declarations, which carry their own sources.
- No text is missing, and no references request was written.

## Risks

- **Suppliers in flight.** The suppliers are designs not yet written, and none is in the merge
  order: LocalDifferentsThroughEmbeddings I–II, EllipticCurveTorsorPoints I–IV and
  AmbientAbelianVarieties I–III.
  - The ids of C3 are their triages' ids. If a design renumbers, follow its table.
  - C4 rests on EllipticCurveTorsorPoints 3.7(e) and EllipticCurveTorsorPointsPartIII 2.10a being
    written as their triages say. If either is dropped, this part states the general form itself,
    as filed, and that design cites this part instead. Only one owner may result.
- **The acceptance test.** Most statements speak of pads, localDiff, inertia, Orbit and fibres,
  which are LocalDifferentsThroughEmbeddings' carriers.
  - `Suggested.lean` can sign them only through those roadmaps' acceptance files. That needs the
    files to exist and come earlier.
  - Otherwise it would restate a tower of definitions, which the principles forbid. In that case
    sign G1, G2 and the §3 bounds against Mathlib and Tau Ceti alone, and state the pad forms in
    the README.
  - The approximate continuation (2.5) needs only `Subring (ℂ × ℂ)`, a pad as a ring isomorphism
    ℂ ≃ ℂ_[p], and ur e. If LocalDifferentsThroughEmbeddings' acceptance file declares ur, the
    headline 2.6 can be signed.
- **The consequence of §6 is T2.** Its transfer step (1c) is a compactness argument over all
  worlds, and the filing does not write it out. It rests on Trap/Approx.lean (approx_zero),
  located only. A design must not present it as T1.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. The routes of
  §§1–7 and 9 are T1 from the cited suppliers and were checked by hand (report), so nothing rests on
  the collection's tactics.
