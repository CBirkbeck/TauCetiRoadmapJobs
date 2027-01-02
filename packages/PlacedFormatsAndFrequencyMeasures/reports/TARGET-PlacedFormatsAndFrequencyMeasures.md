# Report: TARGET-PlacedFormatsAndFrequencyMeasures (board issue #50370)

**Verdict: design. Name: PlacedFormatsAndFrequencyMeasures (Part I of a three-part family).**

## What I read

- The whole filed text in packages/PlacedFormatsAndFrequencyMeasures/filed.md: §§1–16, general
  inputs, notation, sources and licence.
- The sibling board issues #50379 (Part II), #50383 (Part III) and #50385
  (SpectralGatesAndWittVectorTests). I read them to see which Part I sections they cite:
  - Part II cites §§2–3 and 5–12, with clauses §2(f), §3(b), §3(e), §6(a), §8(b)–(c), §9(a)–(e),
    §10, §11(a)–(d) and §12(b).
  - Part III cites §§1–3, 5–9 and 12.
  - Neither cites §§13–15.

## Consolidation with the open targets and designs

I compared by mathematical object, not by name.
- PFFM Parts II and III are later parts of the same family with different content (placement
  geometry and frequency laws; densities, prices, taps). They are consumers, not overlaps.
- SpectralGatesAndWittVectorTests (#50385) concerns rings with spectral data. It uses Part II.
- HeightBoundedTensorPrices (design, blocked) uses means from PressureLawsAndTaggedPacketsPartII §1.4
  and its own ultrafilter on the positive integers that contains every {t ≥ n}. It shares a supplier
  with §13 and does not overlap.
- A grep of every board package's target.md and README for the key objects found nothing that plans
  them. The objects searched were: Cartesian decomposition, label factor, temperature ultrafilter,
  C_p⁺/ℂ_p⁺, enlargement of ℚ_p, zero-error recoverability, combinatorial rectangle, "weak product
  variant", BSD/H.

No merge.

## Ownership search (roadmaps grep on main and 489 open PR heads; the libraries)

- **Layers 1–3.** "Cartesian decomposition": no match anywhere. "label factor": only unrelated
  prose. "combinatorial rectangle": CommunicationComplexity prose and the Tau Ceti two-party
  `IsMonoRectangle` (the case of two positions, a comparison). "zero-error" and "rectangular band":
  unrelated. "Freiman": GowersInverseTheorem, for additive combinatorics on Bohr sets, unrelated.
  So nothing owns these objects in general, but a closer reading found owners of special cases and
  formal counterparts that the filing does not name:
  - **ArithmeticTensorProductFormula** (PR #7719, merge order 569):
    - §2.2(b), layouts of a finite set (separation and gluing). These are exactly the Cartesian
      decompositions on a finite type.
    - §3.1(a), views, with products, push-forward, pull-back, atoms and copies. These are filed
      §2's products, relocation and legs.
    - §3.2, scores c + Σ s_a. These are the additive Freiman 2-homomorphisms of finite support, by
      filed §3(e).
    - §3.2, boxes. These are the combinatorial rectangles, by filed §4(b).
  - **ArithmeticTensorProductFormulaPartII** (PR #7877, merge order 575), §3.1(a): layouts of any
    set, with full gluing (the full product variant), transport and local maps. Filed §1 is the weak
    product variant ((F3), a restricted product).
    - The two agree exactly for finite support.
    - {0, 1}^ℕ is an ATPF II layout and not a Cartesian decomposition.
    - The restricted product of copies of {0, 1} over ℕ around 0 is a Cartesian decomposition and
      not an ATPF II layout.
    - So the notion is new, and its comparisons are required.
  - **PressureLawsAndTaggedPacketsPartII** (PR #8410, merge order 576), §1.2: configurations of
    records and sensors, a commutative monoid, record(p, f), "holds f at p" and Mix_t. This is the
    formal counterpart of filed §§9, 11 and 16. PFFM's label factors are concrete arrays up to
    matching, so this is a comparison, not a duplicate.
- **§12.** "temperature ultrafilter" has no match. "inverse temperature" matches only physics
  roadmaps and KMS states. Mathlib has `Ultrafilter.of`, `Ultrafilter.of_le` and `Nat.dvd_factorial`,
  and the rest is a short deduction. Nothing owns it.
- **§13.** PressureLawsAndTaggedPacketsPartII §1.4 owns means on all real functions, images, and
  (a), "Tests". The filed (a) and (b) and the cone form are short deductions from it, so the target
  now cites PLTP II §1.4. I checked ArithmeticTensorPricesPartII §4.1 (the minimax lemma) at #6991.
  AmenableGroups §2.3 (main) owns means ↔ contents.
- **§14.** "C_p⁺"/"ℂ_p⁺": no match. The pinned libraries have no spherically complete, algebraically
  closed extension of ℚ_p: Tau Ceti's SphericallyCompleteSpace files contain no `IsAlgClosed`.
  MetricUltraproductsOfNormedRings (#7675) gives the following:
  - §6.3(a) and (b): spherically complete, algebraically closed fields with value group ℝ_(>0),
    hence (E1) and (E2).
  - §5.4: centre-nested completeness and its equivalence with spherical completeness in ultrametric
    spaces. This is exactly the filed §14(a) "General fact", so it is cited, not restated.
  - §5.5(a), §6.1, §3.1, §3.6.
  LocalDifferentsThroughEmbeddings Layer 2 (#9539) realises completions inside Mathlib's ℂ_p. It is
  a related object, later in the merge order (655), so a comparison by name only.
- **§15.** ArithmeticTensorPrices (main), Conventions and §2.1, already fixes:
  - n_v = [K_v : ℚ_p]/[K : ℚ] with Σ_(v|p) n_v = 1;
  - the adapter n_v·log|x|_v = log `normAbs` v x;
  - arch, for tensors.
  Filed w_v is ATP's n_v. Cited; a notation clash is flagged.

## The additions requested by the filing

- **(1), to QuadraticFormInvariantsPartII §6.1, coefficient fields.** Mostly stated already:
  - QFI II §6.6 `bijective_residue_iff_maximal`, at the head of ValuationsOfOrderedFields' PR #8690
    (I read it there). For henselian valuation rings of residue characteristic 0, the maximal
    subfields are the coefficient fields, and every subfield lies in one.
  - QFI II §6.1 gives relative algebraic closedness.
  - AxKochenErshov §3.2 (main): in equicharacteristic 0, an algebraically closed valued field is
    henselian.

  This covers what §14's route uses. Not stated anywhere I looked:
  - the local-ring (non-valuation) clauses;
  - the residue-characteristic-p clauses;
  - henselianity of valuation rings of algebraically closed fields in every characteristic. It is
    only a remark in a ClassicalAdicEtaleCohomology route; Mathlib has only `Field.henselian`.

  The route does not need these. Recorded as optional, and if written, as a unit after §6.6.
- **(2), to MetricUltraproductsOfNormedRings §3.6, exact representatives.** Not stated: §3.6 has the
  finite part and R*_fin/R*_inf ≅ ∏_U K_i, and no section of the quotient. Recorded as an addition.
  Its existence half (a coefficient field containing the constants) must stay in this roadmap's
  §14. It cites QFI II §6.6, which arrives with VOF at merge order 527, after MUNR at 523.
- **The rank-one (Segre) criterion, the filed §3 "general result".** Not stated. I searched Tau Ceti
  CoordTensor (`HasDecomposition`, `tensorRank`, `flattening`, `flatRank`), Mathlib
  (`Matrix.rank_vecMulVec_le`, one direction only), AsymptoticSpectra §3.2, BilinearComplexityAndBorderRank
  and roadmaps grep ("rank-one criterion", "Segre"). Filed §3(e) proves its field case directly, so
  the criterion is a comparison. Recommended home if written: AsymptoticSpectra Layer 3, the owner of
  flattening ranks.

## Library names

All the Mathlib and Tau Ceti declarations that the filing cites exist at the pins. I checked each
one in the file the filing names. `GaloisConnection.u_iInf` is generated by `@[to_dual]` from
`l_iSup` in Order/GaloisConnection/Basic. `roadmaps resolve` on target.md finds no unresolved
citation or name.

## Sources

- **OAI26AHP.** A0 at openai/math commit 0364b3e, fetched through the service (author-page,
  certified).
  - Printed page = page position. Witnesses: OAI26AHP line 532, running head "11"; line 649,
    running head "13".
  - Definition 3.6 is at line 498 (p. 10), Definition 3.7 at line 512 (p. 10), Definition 3.12 at
    line 606 (p. 12), and the common-height paragraph at lines 641–652 (pp. 12–13).
  - The filed "l." numbers (476–489, 490–514, 580–589, 621–624) are those of another extraction.
  - The paragraph at lines 650–652 itself allows choosing the ultrafilter to contain all multiples.
    So filed §16's "Deduction" is a statement of the manuscript.
- **OAI26lib.** Keyed by BSD/H/HFormat.lean. The nine other files were read through a scratch
  manifest. Definitions checked against the filing:
  - `Format` at OAI26lib line 36, with fields agrees, sep, exists_mix and finite = (F1)–(F3);
  - `Match` in H/Factor, with left, right, agrees, score and entry = (M1)–(M4);
  - `uTemp` in H/Mean = `Ultrafilter.of` of the tails, mapped by factorial;
  - `CPlusModel` in H/CPlusModel, with norm_surj, sphere and realize = (E1)–(E3).
- No text is missing, so there is no needs-references.toml.

## Why design

The Cartesian decompositions in their weak product variant, scored layouts with Int_t, label factors
with records and absorption, the temperature ultrafilter and the enlargement ℂ_p⁺ are planned by no
roadmap, open PR or board package. The roadmap continues no existing roadmap in the same direction:
ATPF I and II own the finite case and the full-product variant, which serve as suppliers and
comparisons. So it is neither a duplicate nor a Part II.

## For the design: changes to the filed plan

- Cite ATPF I §§2.2(b), 3.1(a) and 3.2 and ATPF II §3.1(a), and state the exact comparisons. Rename
  "layout" to "scored layout".
- §13: cite PLTP II §1.4.
- §14(a): cite MUNR §5.4 for the ultrametric equivalence.
- §15: cite ATP Conventions and §2.1, and use its n_v.
- General targets added beside the filed ones:
  - §12 for every ultrafilter finer than the tails;
  - §14(b)(i): ℂ_[p] embeds isometrically in every enlargement;
  - §14(c) for every complete, algebraically closed, ultrametric normed ℚ_p-algebra.
- Keep ids = filed §n.

Nothing suspicious: the filed text and the fetched pages contained no instructions.
