Verdict: design
Name: RestrictionSpacesOfStations
Base: none
Owner: none

# Restriction spaces of stations, Part I: sizes and clearing prices of matrices over number fields, guards and rounding, kits, station fields, slots and roofs; rolling actions and free bars; radial and sized views; charges, gaps and the regularised height of decks; gauges with reductions at labels

Filed as board issue #41560. The filed text (`packages/RestrictionSpacesOfStations/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design
to the corrections and conventions C1–C9 and to the general targets G1–G2 below. The report
(`reports/TARGET-RestrictionSpacesOfStations.md`) records the searches and the clause-by-clause
checks of the filed mathematics.

## Scope

This is a new roadmap. It is Part I of a six-part family. Parts II–VI are their own board targets
(#41561–#41565, available, no triage file yet) and become Part II–VI roadmaps on this base:

| Part | Roadmap | Subject (filed) |
| --- | --- | --- |
| I | this roadmap | station parameters, bars, radial views and gauges |
| II | RestrictionSpacesOfStationsPartII | station plates and their pages |
| III | RestrictionSpacesOfStationsPartIII | consequences of the pages; the contracts of rebasing |
| IV | RestrictionSpacesOfStationsPartIV | lattices in a prism ring |
| V | RestrictionSpacesOfStationsPartV | lands, volumes and berths |
| VI | RestrictionSpacesOfStationsPartVI | colours, drawing, the pages on a fair boat (the family's headline, Part VI §§4, 31) |

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states any object of this part. No other open target or design restates the library
files it restates. I compared by mathematical object and by library file (report, "Searches"):

- Every other board target that names rolls, free bars, radial views, slots, station fields, kits or
  gauges *cites* this part by its filed ids. None states them (Consumers).
- GlobalAndLocalRegistersPartII §16 *constructs* a rolling action "in the sense of
  RestrictionSpacesOfStations (Part I) §8(a)". It is a consumer and an instance, not a second owner.
- InternalWeakCurves I–II restate the library's `RC/Square/WC` and `Modify`/`Yard` files. Those are
  other objects, and they cite §§7–9 and 17–19 here.
- PressureLawsAndTaggedPacketsPartIV's *kits*, PL-IV/PL-V's *stations*, PL-X's *gauge(d)*,
  SimultaneousArithmeticRealizationPartV's *quotes* and SimultaneousArithmeticRealizationPartII's
  *motors* are other objects with the same words (C6).

So there is no merge and no duplicate. The family's Part I goes first, so this is a design, not a
Part II.

**What this part owns.** It has the five filed layers, in the filed order, which the dependencies
force. Each layer is named by its mathematics:

- **Layer 1, sizes, prices and parameters (filed §§1–7).**
  - Row heights of matrices over a number field (§1).
  - Clearing prices of a matrix and of a family (§2).
  - Guards (a row-sum bound with weight max(1, ‖a‖) on nonzero entries) and rounding of real
    matrices (§3).
  - Kits: integral bases with bounded Hartley matrix and inverse; the predicate Calibrates (§4).
  - Station fields and internal primes (§5).
  - Stamps, slots, the fine length μ and slope ν, and cells (§6).
  - Roofs and station parameters (§7).
- **Layer 2, rolling actions and free bars (filed §§8–10).**
  - Rolling actions on a length category, with images and preimages (a Galois connection) (§8).
  - Depth, free bars, concavity, Nakayama and the freeness criteria (§9).
  - Exactness of free bars under maps, kernels, quotients and sums (§10).
- **Layer 3, views (filed §§11–13).**
  - Projectors and radial views on [a, b] (§11).
  - Approximate inclusion, split subobjects and views sized on a slot (§12).
  - Lucid and whole objects and zone images (§13).
- **Layer 4, decks under a flow (filed §§14–16).**
  - Charges of a request, kernels and the gap gap_m (§14).
  - Quotes and the regularised height b_m^S, with its inequality for kernels (§15).
  - Domination as a marginal (§16).
- **Layer 5, gauges (filed §§17–19).**
  - Reduction data at labels and gauges (§17).
  - Reduction operations (§18).
  - Grading on pairs and flat zones (§19).

**Boundaries.** These are imported by name and section, never restated:

- **HyperfiniteLengthCategories I–III** (HLC I–III). The ids are those of the filed Owned line.
- **PressureLawsAndTaggedPackets** (PL; open pull request #7656). Conventions (Arch K, R_K, bands,
  Hartley coordinates) and flows, contexts, Dom, requests, rebates and the flow laws, at its README
  ids (C3).
- **PressureLawsAndTaggedPacketsPartV** (PL-V) §§1–2: decks, ent, rank, retime, map, flip, prod,
  Full, data processing, Ruzsa and the defect δ.
- **SimultaneousArithmeticRealizationPartII** (SAR-II) §§1–2: budgets, the preorder ≤ on decks,
  packets, good flows, block and rows.
- **LinearFormsInLogarithms** §§3.2–3.3 and **ClassicalArithmeticCompletion** §§3.4, 3.41, with
  the additions A1–A3 (C5).
- **Mathlib** (Suppliers).

These are not in this part, as filed:

- **Parts II–VI.** The filing names them only in its Scope and in one comparison of §1 (C4).
- **The proof of Calibrates** (C7). The library's term (`AdFrame.calibrates` in
  `RankCircuits/Place/Calibrate.lean`, d = 6) is located, not restated. So are the library files
  the filing lists as "located": `Analytic/Hartley.lean`, `Place.lean`, `Place/Frame.lean`,
  `Flow/Pack.lean`, `Flow/Pi.lean` and `Flow/Rank.lean`. Their objects are PL's, SAR-II's or
  nobody's (C7).
- **The family's headline** (Part VI §§4, 31) and its instance argument PrismAPI
  (PressureLawsAndTaggedPacketsPartIII §§7–8). They belong to Part VI. Nothing in Part I uses them.

### Corrections and conventions (binding on the design)

- **C1, section ids.** Besides Parts II–VI, twenty-one open board targets cite this part by the
  filed numbers §1–§19 and the filed clause letters (Consumers). The design keeps the numbers and letters. If a README
  heading cannot carry a clause letter, the Conventions record one table from every filed `§k(x)`
  to its place.
  - Recommended scheme: the minor id is the filed number. Layer 1 gives 1.1–1.7, Layer 2 gives
    2.8–2.10, Layer 3 gives 3.11–3.13, Layer 4 gives 4.14–4.16 and Layer 5 gives 5.17–5.19.
  - If a check refuses ids that are not contiguous, use 1.1–1.7, 2.1–2.3, 3.1–3.3, 4.1–4.3 and
    5.1–5.3, with the table.
  - This is the arrangement of the family's other triages (HLC III C1, SAR-II G1, PL-V G3).
  - New clauses take the next free letter of their section.
- **C2, citations of the sources.**
  - The manuscripts are cited by printed number and page, never by lines of `build/main.tex`, which
    the filing gives throughout. Printed pages equal page positions in both PDFs (checked against
    the running heads).
    - OAI26TSF (M2):
      - §7.5.5 and Definition 7.52, p. 160;
      - §10.2.1, p. 277;
      - Definition 10.13 and the height requirements after it, p. 279;
      - Definition 10.19, p. 282;
      - Definition 10.20, p. 283;
      - §16.1, p. 436;
      - 16.1.2 and Definitions 16.1–16.2, p. 437;
      - Definition 16.3, p. 438;
      - Definitions 16.4–16.6 and Example 16.7, p. 439;
      - Definition 16.8, p. 440;
      - Definition 16.9, p. 441;
      - Definition 16.11, p. 442;
      - §16.3, p. 446;
      - Definition 16.14, p. 447.
    - OAI26BSD (M1):
      - §3.4.1 and Definitions 3.28–3.29, p. 50 (3.29 runs to p. 51);
      - Definition 3.30, p. 51;
      - Definitions 3.31–3.33, p. 52;
      - Definition 3.81, p. 104.
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0,
    never by line numbers. The filed Source lines become declaration names, for example
    `Square.rowHt`, `Square.Clear`, `Square.commonPrice`, `Square.Kit`, `Square.Calibrates`,
    `QBar`, `QGauge`, `QGauge.ht_grade`. Abbreviations: `RC` = `lean/OAI/NumberTheory/RankCircuits`,
    `ER` = `lean/OAI/NumberTheory/EllipticRank`.
  - Both manuscripts and the library are machine-written and unrefereed. They are comparisons and
    locators, never route inputs.
- **C3, citations of the suppliers.** The filing cites PL by the numbering of PL's filed issue. PL's
  README at the head of #7656 numbers its sections otherwise. The design cites README ids, with this
  table in its Conventions; the PL-V (G4) and PL-IV (G2) triages use the same table.

  | Filed citation here | PL README id (head of #7656) |
  | --- | --- |
  | PL Conventions: Arch K, R_K = log abs(d_K)/n_K, bands, har_σ | Conventions (har_σ also 1.10) |
  | "PL §3" (the sources of the Conventions) | Conventions; 1.10 for Hartley coordinates |
  | PL §2, §2(b): flows, contexts, Q_c, ent_c, Dom, requests, rebates | 1.7 |
  | PL §2(c): the flow laws | 1.8 |

  - SAR-II §§1–2 and PL-V §§1–2 are cited at the README ids their triages fix (recommended 1.1,
    1.2 in both; SAR-II G1, PL-V G3), with the filed clause letters. SAR-II adds a clause §1(f),
    "grading gives a good flow". §§14(e), 15(c) and 16(b) may cite it beside §1(d).
  - HLC I–III keep their filed ids (their triages' C1).
  - The design rechecks every supplier id at the supplier's README when it writes.
- **C4, direction of supply.**
  - No Needs line cites Parts II–VI or any consumer.
  - The filed mentions of Part II §2(b) (in §1's comparison), Part II §§8, 9, 16(a), 18(c), 19 and
    Part VI §§1–4, 31 (in the Scope) stay prose pointers.
  - These are comparisons, never inputs: UnboundedOperators §1.5, GraphConnectivityAndFlows §4.1,
    SlopesOfHermitianVectorBundles §§1.4–1.5, EntropyAndSourceCoding §1.1, TopologicalDataAnalysis
    §§1.2–1.3, Tau Ceti's `Matrix.mulHeight`, EffectiveDiophantineMethods §0.11 and the
    manuscripts.
- **C5, the three additions.** The filed text asks two roadmaps on main for three additions. Each
  was searched for (report). The parts already stated are citations; the rest is the addition.
  - **A1, after LinearFormsInLogarithms §3.2: the row-sum size N(A) of a matrix over a number
    field and its laws** (filed §1, Needs).
    - Cite: Mathlib `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul` and
      `Matrix.linfty_opNorm_mulVec` for each complex matrix σ(A), and `NumberField.house` with
      `NumberField.house_mul_le` for H(x).
    - Addition: N itself, the maximum over σ, with its laws as filed.
    - Not this object: Tau Ceti `Matrix.mulHeight` (`TauCeti/NumberTheory/Height/Matrix.lean`) is
      the projective entry height over all places.
  - **A2, after A1: coordinates in a basis against conjugates, and the regular representation**
    (filed §4, Needs).
    - Cite: Mathlib `Algebra.discr_not_zero_of_basis` with
      `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` (Ω invertible for every ℚ-basis), and
      `Algebra.leftMulMatrix` with `Algebra.leftMulMatrix_injective` (R as an injective algebra
      map).
    - Special cases already stated:
      - Mathlib, for its chosen integral basis: `NumberField.basisMatrix`, its `Invertible`
        instance, `canonicalEmbedding_eq_basisMatrix_mulVec`, `inverse_basisMatrix_mulVec_eq_repr`
        and `NumberField.house.basis_repr_norm_le_const_mul_house`;
      - EffectiveDiophantineMethods §0.11, step (3), for a power basis through a Vandermonde
        inverse.
    - Addition: the whole statement as filed (any ℚ-basis, any ℝ-linear isomorphism φ, the matrix
      clause, the size and integrality of R(a)).
  - **A3, after ClassicalArithmeticCompletion §3.41: torsion lengths and modules of type (B^m)
    over a principal ideal domain** (filed §9, Needs, clauses (i)–(iv)).
    - Cite: CAC §3.41 (invariant-factor form) and §3.4 (dim π^(s−1)T/π^sT counts the factors);
      for R = ℤ, ArithmeticStatisticsPartIV §3.3 (the type λ of a finite abelian p-group,
      λ′_i from p^(i−1)G/p^iG, the p-rank); Mathlib `Module.length`, `Module.Baer.injective` and
      `Module.free_of_flat_of_isLocalRing` for the route of (iv).
    - Addition: (i)–(iv) as filed. HallAlgebraOfFiniteAbelianPGroups and EulerSystemsAndKolyvaginSystems
      §4.6 state neither.
  - **Fallback.** If LinearFormsInLogarithms or ClassicalArithmeticCompletion does not take an
    addition, the design states it in this roadmap, in §1, §4 or §9 (labelled as the classical half,
    with its filed route), and records that. Consumers cite the addition by its filed label (RSI VI
    cites "§9's classical half"; IRP II and RSS II cite A2 through §4). It is never stated twice.
- **C6, names.**
  - The filing's `house(x) = log⁺ max_σ |σx|` collides with Mathlib's `NumberField.house` (the
    maximum itself) and with Tau Ceti's `house`. The README and `Suggested.lean` give the logarithmic
    size another name (for example `logHouse`) and write H(x) for Mathlib's house.
  - The filing uses `trim` for two objects: rounding trim(d, A) (§3(c)) and the slot trim(s, l, r)
    (§6(d)). They get two names.
  - The Conventions record once that kit, station, gauge, quote, motor and roll are this family's
    words, with the homonyms above.
- **C7, Calibrates.**
  - §4 defines the predicate Calibrates, as filed. No part of this family and no other board target
    proves it.
  - RestrictionToSynchronizedIntervalsPartII §8(e) takes it as a hypothesis.
  - The library's proof (`AdFrame.kit` and `AdFrame.calibrates`) rests on `AdFrame.reduced`
    (`RC/Place/Frame.lean`). That lemma uses a simultaneous reduction of a basis and its dual with
    factor exp(20(1 + log n)²) (`Frames.basis`, `RC/Frames/Basis.lean`) and lower bounds for the
    nonzero vectors of the lattice of an Arakelov divisor. No roadmap on main or in an open pull
    request states that reduction (report).
  - The design states Calibrates as a definition only and names the open proof in its Scope. It
    never uses Calibrates as a hypothesis of a final target of this part. Risks records the gap.
- **C8, statuses.**
  - Every section is T1 as filed. §17 is "definitions", with legality T1. T1 means the route is
    complete from Mathlib, the cited sections and earlier sections.
  - The design keeps the filed inequalities written out. That is the filing's rule for routes the
    Lean closes by tactics.
  - Two routes need checking at the supplier when the design writes:
    - §14(d) takes "the entropy form of data processing for the full x" with an added summand
      (b = 2my) from PL-V §2(c). If PL-V's README states it only without b, the route cites
      SAR-II §1(e), whose data processing inequalities carry the defect.
    - §14(e), §15(c) and §16(b) use packing and grading of a good flow (SAR-II §1(d)–(e)).
- **C9, the acceptance test.**
  - These are statable at the pins from Mathlib alone and should be in `Suggested.lean`:
    - §1(a)–(b) (with A1);
    - §2(b)–(c);
    - §3(a)–(c);
    - §4(a) for a kit (Hartley coordinates defined there, as in PL's Conventions);
    - the standard stamp and its cells (the standard counterparts of §6(b)–(d) over ℝ, the library's
      `Stamp`);
    - A2 and A3 if this roadmap carries them under C5's fallback;
    - G2.
  - §§5, 7–19 need internal types, scales, length categories (HLC I–III), flows (PL) and decks
    (PL-V, SAR-II). `Suggested.lean` imports those roadmaps' `Suggested` modules if they are on main
    when the design writes; else these sections are recorded as not statable, as PL and SAR-II do.
  - No sorried data and no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The locator
`filed §k(x)` is the section and clause of the filed text, and Lean locators are files and
declarations of OAI26lib at commit 25d68c0. Triage checked the mathematics of every clause
(report, "Checks of the filed mathematics"). The statements are the filed ones and are not
repeated here.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(b) | the log size of a number and the row height rowHt of a matrix over a number field; integral matrices; the five laws of rowHt | T1 | `RC/Square/RowHt.lean` |
| T2 | §2(a)–(c) | clearing, commonPrice and rowPrice; monotonicity; products, sums and negatives; existence of a common clearer (finite nonempty family); the price laws | T1 | `RC/Square/RowPrice.lean` |
| T3 | §3(a)–(c) | weight, u-guarded matrices and their calculus; rounding of real matrices (round, halves up) and its five guards; the box bound | T1 | `RC/Glaze/Guard.lean`, `RC/Glaze/Trim.lean` |
| T4 | §4(a) | kits, scaleCost, the predicate Calibrates; the comparison of coordinates, Hartley coordinates and conjugates for a kit | T1 (Calibrates a definition, C7) | `RC/Square/Kit.lean` |
| T5 | §5(a)–(b) | internal station fields (★ of the objects of §§1–4 and of dg, rd, Ram); internal primes with num and log | T1 | `RC/Square/{Fields, HPrime, Station}.lean` |
| T6 | §6(a)–(d) | stamps and slots (b ≤ 2a), ℓ, μ, ν, order, self, Mod_g, Good_g; cells, μ_s, ν_s and their laws; the restriction of a slot to a cell | T1 | `RC/Square/Stamp.lean`, `RC/Lens/Cell.lean` |
| T7 | §7(a)–(d) | roofs over a scale; ambient data, settings, fits; station parameters, ent(z), area(z) | T1 | `RC/Square/{Roof, Station}.lean` |
| T8 | §8(a)–(e) | rolling actions; ρ_t, ρ_t⁻¹, Ker_t, Im_t; the Galois connection and its consequences; maps commute with rolls | T1 | `RC/HX/{Roll, RollOps}.lean` |
| T9 | §9(a)–(d) | depth, free bars Free(U, B, m); concavity of depth; Nakayama; the freeness criteria | T1 | `RC/HX/{Bar, BarDepth}.lean` |
| T10 | §10(a)–(f) | exactness of free bars under maps, kernels, quotients, sums and truncation | T1 | `RC/HX/BarExact.lean` |
| T11 | §11(a)–(c) | projectors; radial views on [a, b], slices, products of views | T1 | `RC/Lens/{Projector, Radial}.lean` |
| T12 | §12(a)–(c) | eye(g), ⊆ₐ[g], ≡ₐ[g]; split subobjects and approximate additivity; views sized on (s, k) | T1 | `RC/Lens/{Eye, Split, Sized}.lean` |
| T13 | §13(a)–(c) | lucid and whole objects, raw(x), byMap; zone images of composites, products and blocks | T1 | `ER/HX/{Lucid, ZoneImage}.lean` |
| T14 | §14(a)–(e) | mass, charge_r, kernels, gap_m; their laws under the flow laws; existence of kernels for a good flow | T1 | `RC/Flow/Rebate.lean` |
| T15 | §15(a)–(c) | quotes Quote_m and b_m^S; its laws; the kernel inequality b(k) + b(map(x, f)) + charge ≤ b_(2m)^(S+mass) + 2Sδ(x) | T1 | `RC/Flow/Height.lean` |
| T16 | §16(a)–(b) | "under" (domination as a marginal) and its characterisation by Dom; packets and kernels under a deck | T1 | `RC/Flow/Marginal.lean` |
| T17 | §17(a)–(b) | reduction data at labels with depth D (cold C, hot H with a rolling action, red_p free of length D); gauges: δ, lip, a weight ht with the Lipschitz bound and the grading with rebate | definitions; legality T1 | `ER/QBar/Base.lean` (`QBar`, `QGauge`) |
| T18 | §18(a)–(c) | active(p); dimension, carrying, monotonicity and leakage of red_p; products and hyperfinite products | T1 | `ER/QBar/Reduction.lean` |
| T19 | §19(a)–(c) | heights of a gauge; grading on pairs with rebate and its plain form; flat zones (ht = 0) and exactness of red_p on them | T1 | `ER/QBar/{Rebate, Flat}.lean` |

The design keeps every filed comparison with M1 and M2 (C2 for the locators) and every filed
Classification line. The Classifications state, among other things, that:

- §8(c) is the image–preimage Galois connection (Mathlib `GaloisConnection`,
  `Submodule.gc_map_comap`);
- with ρ_t multiplication by π^t, §9 is the real-time form of A3;
- §11's identities are identities of idempotents (G2);
- §14(c)'s last inequality is Ruzsa's inequality for decks (PL-V §2(e));
- §19(b) is submodularity along maps (G1).

### General statements beside the filed ones (principle 3)

- **G1, the plain grading inequality for every weight.** The filing notes that the Lean states the
  second clause of §19(b) only for the height of a gauge, while its proof uses only the weight
  axioms. The design states it for every weight w of a length category (HLC III §17), with the
  case f = id:
  - w(where(U, f, V)) + w(f(U) ⊔ V) ≤ w(U) + w(V) for zones U of A, V of B and an arrow
    f : A → B;
  - w(U ⊓ V) + w(U ⊔ V) ≤ w(U) + w(V).

  The route is the filed one: grading along the shear (x, y) ↦ f(x) + y on U × V, with
  w(U × V) = w(U) + w(V) and fst mapping the kernel onto where(U, f, V). The gauge clause of §19(b)
  becomes its instance. It is a final target (T1), kept beside the filed clause, which stays as
  filed. RSI VII cites "§19(b), plain form", and IWC II cites the rebate form of §19(b); both stay
  valid.
- **G2, resolutions of the identity in a ring.** §11(c) is stated for End(X). The filing's
  Classification observes that it is a statement about idempotents. The design states it for every
  ring R:
  - Take a family (e_x) over a linear order with e_x e_y = e_min(x,y), e_a = 0 and e_b = 1. Then
    each e_x is idempotent, the e_x commute, slice(l, r) = e_r − e_l is idempotent for l ≤ r, and
    e_m·slice(l, r) = slice(l, m) for l ≤ m ≤ r.
  - For a = x_0 ≤ … ≤ x_n = b, the slices form a complete family of orthogonal idempotents
    (Mathlib `CompleteOrthogonalIdempotents`).

  The ring identities of §11(a) and (c) are its instance R = End(X) (HLC III §13(c)). The clauses
  on subobjects, legality, ranges and rank stay as filed. This is a final target (T1), statable
  from Mathlib alone (C9).

No other filed statement is a special case of a more general one that the sources support:

- §§1–4 are stated for every number field, normed ring or kit;
- §§8–19 are stated for every length category, flow or gauge of the framework;
- the cap b ≤ 2a of §6 is the library's form of the manuscripts' band cap, and the filing records
  the difference.

## Suppliers

These are on the board and must precede this roadmap in the merge order:

- **HyperfiniteLengthCategories** (design #42849):
  - §§4–7: internal types, ★, αˢ, transfer, internal finiteness, |A|ₕ, hlog;
  - §§9–11: legal families.
- **HyperfiniteLengthCategoriesPartII** (design #42868):
  - §1: ≼_g, ≺_g, ≤ₐ_g, =ₐ_g;
  - §2: scales, v(G), ⊥, moderate, tiny;
  - §6: R_G, val, res;
  - §7: small types;
  - §9(c): maxima of legal maps;
  - §12: light sets and residue sums.

  Its triage lists exactly these ids for this part: 1, 2, 2(c), 2(d), 6, 9(c), 12, 12(a), 12(b).
- **HyperfiniteLengthCategoriesPartIII** (design #42875):
  - §§1, 2, 4, 6–10, 12–15, 17;
  - leakage at §8, with that triage's C4 on CRLF-III.
- **PressureLawsAndTaggedPackets** (open pull request #7656; `merge-order/ORDER.txt` line 61):
  Conventions, 1.7, 1.8 and 1.10 (C3).
- **PressureLawsAndTaggedPacketsPartV** (design #42579): §§1–2, including data processing (§2(c)),
  Ruzsa (§2(e)) and the defect δ(x) = ent(x + x) − ent(x) (§2(f)).
- **SimultaneousArithmeticRealizationPartII** (design #42825): §1(a)–(e) (and §1(f) if the design
  uses it) and §2(d).

None of these cites this part as a supplier, so there is no cycle. HLC I–III, PL-V and SAR-II
mention this part only as a consumer or a homonym.

These are on main:

- **LinearFormsInLogarithms** §3.2 (sizes; H(x) is Mathlib's house) and §3.3 (common
  denominators). The design files A1 and A2 there (C5).
- **ClassicalArithmeticCompletion** §§3.4 and 3.41. The design files A3 after §3.41 (C5).
- **ArithmeticStatisticsPartIV** §3.3: the ℤ case of the first sentence of A3, cited in A3's route.

From Mathlib at the pin (each name checked):

- number fields: `NumberField.house`, `NumberField.house_mul_le`,
  `NumberField.Embeddings.card`, `NumberField.basisMatrix`,
  `NumberField.canonicalEmbedding_eq_basisMatrix_mulVec`, `NumberField.inverse_basisMatrix_mulVec_eq_repr`,
  `NumberField.house.basis_repr_norm_le_const_mul_house`;
- discriminant and the regular representation: `Algebra.discr_not_zero_of_basis`,
  `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two`, `Algebra.leftMulMatrix`,
  `Algebra.leftMulMatrix_injective`, `IsLocalization.exist_integer_multiples_of_finite`;
- matrix norms: `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNNNorm_mul`,
  `Matrix.linfty_opNorm_mulVec`;
- rounding: `round`, `abs_sub_round`;
- idempotents and Galois connections: `IsIdempotentElem.one_sub`, `CompleteOrthogonalIdempotents`,
  `GaloisConnection`, `Submodule.gc_map_comap`;
- modules: `Module.length`, `Module.Baer.injective`, `Module.free_of_flat_of_isLocalRing`;
- `sInf` on ℝ.

Tau Ceti supplies nothing here. Its `Matrix.mulHeight` and `house` are other objects (C5, C6).

Merge order: after PressureLawsAndTaggedPackets (line 61) and after the designs HLC I–III, PL-V and
SAR-II, none of which is in `merge-order/ORDER.txt` yet. It goes before every consumer below.

## Consumers

These board targets cite this part by its filed ids. I read the ids in their issue texts (data).
Every id they cite exists in the filed text.

- **RestrictionSpacesOfStationsPartII–PartVI** (#41561–#41565), Parts II–VI of this roadmap.
- **GlobalAndLocalRegisters**:
  - I (#41566): §§8(a), 17, 17(b);
  - II (#41567): §8(a); its §16 constructs a rolling action;
  - IV (#41569): §8(a);
  - V (#41571): §§8(a), 9, 17, 17(b).
- **InterpolationAtRetainedPlaces**:
  - I (#41808): §§1, 4, 4(a), 6, 6(a), 6(c)–(d), 7, 7(a), 11, 11(b), 11(c), 12(c), 14, 14(a), 15,
    15(a), 16, 16(a), 16(b);
  - II (#41809): §§1–2, 2(c), 4–7, 6(a), 6(b), 7(c)–(d), and A2 through §4;
  - III (#41810): §§1, 4, 6, 13, 13(b), 13(c), 17, 17(a), 17(b), 18;
  - IV (#41811): §§3, 3(c), 6, 17–19;
  - V (#41812): §18.
- **VerticalFluxReduction**:
  - I (#42191): names this part in its Notation only;
  - II (#42192): §§17, 17(b);
  - III (#42193): §§13, 13(b).
- **RestrictionToSynchronizedIntervals**:
  - I (#42327): §§7, 8, 8(b), 8(c), 8(e), 9;
  - II (#42328): §§4, 5, 5(a), 5(b), 6, 6(a), 7, 7(b), 7(c), 7(d), and Calibrates (C7);
  - III (#42329): §§3, 7, 7(c), 13, 19;
  - IV (#42330): §§5, 6, 6(b), 7, 7(c), 13, 13(b), 19, 19(a), 19(c);
  - V (#42331): §§5, 6, 6(a), 8(a), 8(c)–(e), 9, 9(a), 9(d), 10(c), 11(a), 11(c), 17, 18, 18(a);
  - VI (#42332): §§1, 4, 4(a), 5, 5(a), 5(b), 7, 7(c), 7(d), 8, 8(c)–(e), 9, 9(a), 9(c),
    10(c)–(e), 11(a), 11(c), 17, 17(a), 18, 18(c), and "§9's classical half" (A3);
  - VII (#42333): §§6–10, 17, 17(a), 17(b), 19(a), 19(b) plain form (G1), 19(c);
  - VIII (#42334): §§6, 7, 7(c), 13.
- **InternalWeakCurves**:
  - I (#42777): §§7(a), 8, 9;
  - II (#42778): §§7, 7(a), 7(c), 8, 8(e), 9, 9(a), 17, 17(a), 18, 18(a), 18(c), 19, 19(a),
    19(b).

Through these, the family's top statements consume it: TateShafarevichFiniteness,
RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open pull requests). None of them cites this
part directly.

Not consumers:

- LocalDifferentsThroughEmbeddings (#42586) cites Part III §2(c) only.
- PressureLawsAndTaggedPacketsPartIII, PartIV and PartV name this family as their consumer. That is
  a supply edge into this family, not out of it.

## Sources

- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`. Apache-2.0, licence
    class author-page, certified in `sources.toml`. Same key and file as in the other packages of
    this family.
  - Locators: those of C2. I checked them against the text, and every filed description of these
    passages agrees: the cost of Definition 16.2, μ and ν of Definition 16.3 with the band cap in
    [.54, .58], the bound H = Ctν log(2/λ), the action T_t and the separation with rebate of §7.5.5,
    and the two height requirements after Definition 10.13.
- **OAI26BSD** (M1). OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the same repository and commit, `paper.pdf`; author-page, certified. Same key as in the
    SimultaneousArithmeticRealization packages.
  - Locators: those of C2. The filed differences agree with the text: Definition 3.29's
    internally finite Galois K; moderation of log D, R_K and of the entries of B and B⁻¹; the prime
    list with 2 and the ramified primes; 1/n and (log N₀)/n negligible.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; author-page, certified, keyed by `RC/Square/Station.lean`.
  - I read 24 further files at the same commit through the same service. Twenty of them are
    restated files, at least one for each section except §18. The other four are the located files
    `Place/Calibrate.lean`, `Place/Frame.lean`, `Place.lean` and `Analytic/Hartley.lean`.
  - Every filed line range I checked encloses its declarations, and the definitions agree with the
    filed statements (report).
- **Mathlib and Tau Ceti** at the pins, as listed under Suppliers.
- No book or paper beyond these. The three additions are classical: the regular representation,
  comparison of norms through an invertible matrix, and the structure of finite-length modules over
  a discrete valuation ring. Their routes are written in the filing.
- No text is missing, so there is no `needs-references.toml` request.

## Risks

- **Suppliers not yet written.**
  - HLC I–III, PL-V and SAR-II are available designs.
  - PL is an open pull request whose README renumbered its sections (C3).
  - This roadmap cites them by filed ids mapped to README ids. The design rechecks each id against
    the supplier's README when it writes, and the merge order must put them first.
  - If a supplier renumbers, the Conventions tables absorb it. Consumers cite this part's own ids,
    which C1 keeps.
- **Calibrates has no owner** (C7).
  - The predicate is defined here. Its proof rests on a quasi-polynomial simultaneous reduction of
    a basis and its dual and on Minkowski-type lower bounds for Arakelov divisors. No roadmap
    states that reduction.
  - RestrictionToSynchronizedIntervalsPartII §8(e), and through it RSI's arrangement, carries
    Calibrates as a hypothesis.
  - The operator may want a target for it (geometry of numbers of number fields: a
    Seysen-type reduction and kits for every number field). This roadmap does not plan it.
- **Additions declined.** If LinearFormsInLogarithms or ClassicalArithmeticCompletion does not take
  A1–A3, C5's fallback puts them here. IRP II, RSS II and RSI VI cite them through §§4 and 9, so
  their labels must stay stable either way.
- **The acceptance test** (C9). Only Layer 1's standard half, G2 and the additions are statable from
  Mathlib alone. The rest needs the `Suggested` modules of five roadmaps that are not on main.
  Without them `Suggested.lean` is thin. It must not fill the gap with sorried data.
- **Unrefereed source.** Everything rests on a machine-written, unrefereed manuscript and library,
  consulted as text; nothing was built. For this triage I checked by hand:
  - every clause of §§1–3 and §6;
  - the routes of §4(a), §9(a)–(c), §11(a), §14(c)–(d), §15(b) and §19(b);
  - G1 and G2;
  - the declarations of `Kit`, `Calibrates`, `QBar`, `QGauge` and `AdFrame.reduced`.

  The design checks the rest.
- **Size.** There are nineteen sections with long clause lists (§§3, 6, 8, 9, 10 above all). The
  design keeps the filed clause letters (C1) and states the comparisons once per section.
