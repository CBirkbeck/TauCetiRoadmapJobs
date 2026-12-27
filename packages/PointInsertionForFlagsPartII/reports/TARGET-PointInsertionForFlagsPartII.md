# Triage report: TARGET-PointInsertionForFlagsPartII (board issue #46093)

**Verdict: `part-ii`**, name PointInsertionForFlagsPartII, base PointInsertionForFlags. The brief is
`packages/PointInsertionForFlagsPartII/target.md`. It binds the design to conventions C1–C10 and
adds one general target, G1 (4.6(g)): modifications away from disjoint sets of primes, at any two
fine scales, span.

## What I read

- The whole filed text (`packages/PointInsertionForFlagsPartII/filed.md`). I compared it with the
  current body of issue #46093, updated 2026-12-27T13:32:39Z; the two agree.
- The sibling issues, saved as data in the job's scratch: Part I #46092, Part III #46194, Part IV
  #46310, Part V #46406, Part VI #46660. The board has no Part VII or later issue: a title search
  for "Point insertion for flags" with state all returns these six.
- Part I's board copy of its filed text, read only. Part I is being triaged in parallel on another
  worker, which had a manifest but no brief when I read it.
- The supplier briefs and designs on the board:
  - InternalWeakCurves: brief and filed text;
  - InternalWeakCurvesPartII: brief;
  - HyperfiniteLengthCategories I–III: accepted design READMEs;
  - SlopeLawsAndMaximisersPartII: brief and filed text;
  - CoherentArithmeticCategoriesPartII and SpecializationToCommonQuotients: the passages that name
    this family.
- SlopesOfHermitianVectorBundles on content main
  (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles/README.md`):
  §§1.2, 2.1, 2.2.
- The pinned Tau Ceti files TauCeti/Order/HarderNarasimhan/Basic.lean and Shift.lean, and
  TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean.
- The manuscript M1 (OAI26BSD) §7.5.7, and the eight library files (OAI26lib), all fetched through
  the sources service.

## Why `part-ii`

The six targets share one Scope paragraph. Part I (#46092) states a calculus of degrees of labelled
subobjects in every hyperfinite length category. It takes these as hypotheses: systems of labels
(its §3), bounded labels (§3(f)), twists (§6), spans (§7) and biproduct labels (§11). Its filed
Scope says that their model is Part II, and that its §§3–11 use nothing of it. This target
constructs that model for the labels of a desk over a graded weak curve and imports Part I by
section. So it continues Part I in the same direction and starts where Part I stops. It is neither
a new roadmap nor a duplicate.

The family precedents for a Part II on a Part I still in triage are AnalyticRankFromPrimeSumsPartII
and LiftedTorsionGridInterpolationPartII.

## Consolidation (step 0)

I compared the target with every open target and design listed in the brief, by object.

- **Search of the open board issues** (`gh issue list --state open --search … in:body`):
  - `"Desk/Frame"`, `"Desk/Shrink"`, `"Desk/Align"`: only #46093.
  - `"DeskPi"`: #46093 and #46406 (Part V). Part V only locates Joint/DeskPi and cites §5(c) here.
  - `"semistable label"`: only the six family parts.
  - `"system of labels"`: the family parts, plus the designs CoherentArithmeticCategoriesPartV
    (#47292) and TensorAbelianEnvelopesPartV (#47225). The search engine matches the words
    separately. Neither design has systems of labels in Part I's sense; CAC II's brief compares this
    family and records no overlap.
  - `"tint"`: the family parts and #47618, #46373, #46360. In the last three the word is a homonym
    or a substring.
- **Board packages**: I grepped `packages/*/filed.md` and `packages/*/target.md` for `MW/Desk`,
  `Joint/DeskPi` and `RankCircuits/MW`. Hits:
  - this package;
  - PreparationAtComplexPlacesPartII, which cites MW/StdFinite.lean, another file.
- **Briefs that name this family**: CoherentArithmeticCategoriesPartII ("shares an area or a
  supplier, never the objects"); SlopeLawsAndMaximisersPartII (this part's §3(e) as a comparison
  consumer); SpecializationToCommonQuotients I–II (Part I only); MinimalCostLifts (Part VI only);
  QuantitativeEquipartition (Part I only); EllipticCurveEnvironmentsPartVII and
  PlacesAndFreshTiltsPartII (other parts). None claims this part's objects.
- **InternalWeakCurvesPartII** (#43399) has "the modification" (its §4): a weak curve built from
  covers and portals over a doubled roof. A modification of a label at one prime (§6 here) is a
  relation between two labels of one desk, so the two are other objects. The brief records the
  homonym.

No merge.

## Duplicate search (step 1)

- `roadmaps grep -i` over main and every open roadmap pull request (outputs in the job's scratch
  `grep/`):
  - `MW/Desk`, `semistable label`, `system of labels`: no match anywhere.
  - `desk`: matches only the PressureLawsAndTaggedPackets family (Parts I, II, III, IV, IX, XI,
    XII). Their "setups of desks over a number field" (Part I §1.9: alphabets, ticket prices, flows
    with ports) are another object; homonym.
  - `modification at`: classical modifications of bundles at a Cartier divisor or a point
    (RelativeFarguesFontaine, HeckeStacksAndLocalShtukas, GlobalShtukas…, AlgebraicModuli…) and
    unrelated uses. None states modifications of labels of a weak curve.
  - `tint`: substring matches only (e.g. "unitInterval", "distinct").
- Content main, by `grep` on `TauCetiRoadmap/*/README.md`: `\bdesk\b` has no hit outside the
  PressureLawsAndTaggedPackets family.
- Pinned Tau Ceti and Mathlib: there are no weak curves, desks or labels. The semistability
  notions are `TauCeti.RankDegree.Semistable` (comparison, C7) and the Hermitian-bundle notion of
  SlopesOfHermitianVectorBundles §2.1 (comparison).

Not a duplicate.

## Suppliers: state and ids

- **InternalWeakCurves**: design #43396, `state:blocked`, not in `merge-order/ORDER.txt`. Its issue
  carries an operator note that the job is held while the family is re-planned onto the
  collection's December 25 proof (brief, R1). The brief's C1 gives minor id = filed number.
- **HyperfiniteLengthCategories I, II, III**: accepted designs at merge-order lines 530, 528, 531.
  Their README headings confirm minor id = filed number (HLC II: 1.1, 1.2, 2.6, 2.7, 4.12; HLC III:
  1.2, 2.4, 2.8, 3.9, 3.10, 3.12–3.14, 4.15; HLC I: 4.9–4.11).
- **Transitively** (merge-order lines): ValuationsOfOrderedFields (527), HyperfiniteLengthCategoriesPartV
  (533), RestrictionSpacesOfStations (625), VerticalFluxReduction (628).
- **SlopeLawsAndMaximisersPartII**: design #47117, blocked. Its brief's C2 maps filed §1 → 1.1 and
  §5 → 3.5.
- Of these names, only SlopesOfHermitianVectorBundles appears in `roadmaps list` (in a
  multi-roadmap pull request); it is on main. The other suppliers have no content pull request.
- **Cycles**:
  - Part I's filed suppliers (HLC I–III, InternalWeakCurves §§1, 21, ValuationsOfOrderedFields,
    SpecializationToCommonQuotients I–II, RestrictionSpacesOfStations II–III) do not name this part.
  - InternalWeakCurves' brief names no PointInsertionForFlags part.
  - Part I's forward pointers to Part II are prose in its Scope and closing section. Flagged for
    Part I's design (brief C4, R3).

## Checks of the cited clauses (step 5)

**Part I** (its filed text):

- §1(a): ρ(r), P_r, m_r, κ_r, and the residue form of ≤ₐ_r.
- §1(b): small at r, and sums of approximate relations.
- §3: clauses (1)–(11). Clause (8) is the monotonicity of d_a + σ·len, which is exactly the filed
  §1(e)(8) of this part.
- §3(f): bounded cuts and labels. §3(g): the comparison.
- §6: Tw(a, b; p) with clauses (1)–(5): admitted id, a bounded, 0 ≤ p, p ≼_r 1, and the degree
  difference on cuts bounded for a.
- §7: "b and c span a" is defined in its Definitions.
- §9(d): the antidiagonal criterion d_(b′×c′)(ker copair(id, id)) ≤ₐ_r d_b′ ⊤ + d_c′ ⊤ − d_a′ ⊤.
- §11: biproduct labels; (b) the systems of joins S_s = ⟨b, V^s; codiag⟩.

All as this part uses them.

**InternalWeakCurves** (its filed text):

- §1(a), (d): δ laws; contraction, with equality for injective maps.
- §3: bundles, marks, reductions, products, arrows.
- §4: soundness clauses (7) monotone red, (8) zero, (9)–(10) sums and negatives, (11) id,
  (13)–(14) structural maps, (15) red along arrows; (b) differences, pairs and products.
- §6(a): speeds, 0 ≤ k ≤ res(v(h)), fast. §6(b): d(⊥) = 0. §6(c): best subobjects exist under
  compactness.
- §7: the k-Lipschitz bound.
- §8(a), (b): vol moderate at r; cap.
- §11: small products, eval_i and single_i arrows.
- §13: grading.
- §14(b): additivity on products.
- §15(b): grading of general maps with the pole.
- §16(a), (d), (e): poles of arrows, composites, sums and negatives.
- §17(a): bump ≥ 0, the change-of-speed inequality, equality at best V. §17(b): the graded form
  with pole_l.
- §18(b), (d): sums over small products; poles of maps out of a product.
- §19: the definition of shrinking (s ≤ r, i legal, specialization, pole(id) =ₐ_s 0, the volume
  clause). §19(a): products, passing to s′ ≤ s. §19(b): the moderation equivalence and
  d_(a₀) U =ₐ_s d_a U − fee U.

All present with the content this part uses. The roof's lower scale is IWC's r, written r_t here,
as the filing says.

**HLC designs.** HLC II 1.1(a), (b) (relations and laws); 1.2(c), (d) (linear order of scales;
moderate and tiny); 2.7(c), (d) (legal arithmetic, small types); 4.12(a), (b) (light sets, sums,
homogeneity). HLC III 1.2(b), (c) (coherent knobs and signatures: the legal structural arrows that
§5's route calls "legal arrows of wires"); 4.15(c), (e), (f) (Πf, block, diag, descent). All checked
in the design READMEs.

**SlopeLawsAndMaximisersPartII** (filed text): §1(a) (degree, regular elements, score, maximiser);
§1(b) (feasible, sortable); §5(c) (the two support conditions and the point mass). These match the
comparison of §3(e).

**SlopesOfHermitianVectorBundles** (main):

- §1.2: μ̂(F̄′) = μ̂(Ē) − log #(E/F′)/(d·rk E) for full-rank F′, rk E ≥ 1.
- §2.1: the definition of semistable; μ̂_max ≤ θ iff deĝ_n(Ē_V) ≤ θ·dim V; twists by a line bundle.
- §2.2: μ̂_max of a direct sum is the maximum.

The filed §§3(e), 4 and 6 comparisons describe them correctly.

**Tau Ceti** (pinned):

- `TauCeti.RankDegree` (structure: ℕ-valued strictly monotone modular rank, degree with
  `IsSubmodular` of its negative): Order/HarderNarasimhan/Basic.lean, line 88 of the pinned file.
- `TauCeti.RankDegree.slope_le_iff` (Basic.lean:160): slope a b ≤ μ ↔ degree b − degree a ≤
  μ·(rank b − rank a), for a < b.
- `TauCeti.RankDegree.Semistable` (Basic.lean:178): ∀ c, a < c ≤ b → slope a c ≤ slope a b.
- `TauCeti.RankDegree.Semistable.degree_sub_le` (Basic.lean:188).
- `TauCeti.RankDegree.shift` (Shift.lean:75): degree − Σ_{i<rank} T i, which for constant T = c is
  degree − c·rank.
- `TauCeti.RankDegree.slope_shift_const` (Shift.lean:106): lowers the slope by c.
- `TauCeti.RankDegree.semistable_shift_const_iff` (Shift.lean:113).
- `…FixedRank.vectorBundleDegree_eq_add_eulerCharBelow_of_shortExact` (Degree.lean:350) and
  `…FixedRank.vectorBundleDegree_elementaryModification` (Degree.lean:368), with exactly the filed
  hypotheses. The `_of_isCurveOver` variants (Degree.lean:382, :395) drop the cohomological
  hypotheses on a proper integral curve (brief C7).

The filed descriptions of all of them are exact.

**Additions.** The filing asks for none. Every cited clause exists, so none is recorded.

## Checks of the sources

- **Manuscript** (OAI26BSD, certified; extraction of the PDF at commit 25d68c0). §7.5.7 starts at
  OAI26BSD line 23000, on page 461. The running head of that page reads 461, and printed page =
  page position, as in the family's other briefs.
  - Definition 7.39: line 23001, p. 461.
  - Definition 7.40: line 23014, p. 462. The twist formula for the clipped degree of a good cut, to precision R,
    and its two-step argument run over lines 23016–23034, p. 462 (the filed "l.22093–22108"; the
    filed "l." numbers are offset by 924 from this extraction, so they are not locators).
  - Definition 7.41: line 23044, p. 462.
  - The paragraph on disjoint supports: lines 23056–23093, p. 463. The case of 2 and 3 is at lines
    23064–23078 and the general disjoint case at lines 23079–23085.
  - §7.5.8 starts at line 23133, p. 464.

  The filed §7 account matches what the manuscript does. It also names Proposition 7.7 for the
  modification at q (line 23020), which the filing omits; that is harmless.
- **Library** (OAI26lib, certified). The service fetched MW/Desk/{Frame, Balance, Align, Copy,
  Shrink}, MW/Joint/DeskPi and Square/WC/{Reclip, Shrink}. A declaration lister (file line =
  extraction label − 4) confirms every filed Source locator: Frame :22 Desk … :230 book; Balance
  :27 len … :187 recovery, :139 Balanced; Align :29 Ok … :165 Tint.trans; Copy :34, :37, :44;
  Shrink :31 Enough … :204 Balanced.solid, :214 drop; DeskPi :30, :35, :38. No `sorry`, `admit` or
  `axiom` in any of the eight files.
- **Definitions read against the filing**:
  - `Desk` (Frame.lean, file lines 26–35): r with t.r.Mod r; unit and mult positive, moderate at
    r_t with inverses; a speed k; 1 ≺ₐ[r] mult·k.rate·unit. The section variables are `[C.Compact]`
    and `[W.Graded]`.
  - `Label`: hot, a, frame.
  - `raw` = mult·d(frame.image U); `Flow` = mult·pole(dress) ≤ₐ[r] 0.
  - `scale_le` … `scale_strip` at t.h.v.
  - `Balanced`: len, price, upper on all U, top.
  - `Ok` = t.r.Mod raw.
  - `Align`: price, ok iff, eq on Ok cuts.
  - `Tint A B p`: deg_B =ₐ deg_A + p·len on cuts bounded for A, so B is the tint of A.
  - `Still`: on raw-bounded cuts.
  - `Enough` = fine.
  - `Belt`: 0 ≤ p, p ≼ 1, equal frames, a shrinking with surjectivity off v on pays, and the fee
    clause.
  - `belt_crt` concludes `A.tag.CRT B.tag B'.tag` (span). `drop` takes `B.Tint A q`, a flow and
    q =ₐ p, and concludes `A.tag.Drop B.tag p` (twist).

  All agree with the filed definitions and headlines.
- `sources check` on the manifest: 0 problems. No text was missing, so there is no
  `needs-references.toml`.

## Checks of the filed mathematics

I read every filed route against the supplier clauses it cites. Spot computations:

- **§1(a), last claim.** x ≼_r 1 gives |x| ≤ aⁿ with a = max(2, |r|). Since 1 ≺_r σ, σ > aⁿ for
  every n. So |x| ≤ σ, and x is moderate at ρ(r) ≤ r_t because r is moderate at r_t.
- **§2(a).** c·len V − c·len U ≤ |c|·|len V − len U| ≤ |c|·δ̄ ≤ σ·δ̄, using |c| ≤ σ from §1(a).
- **§3(d).** 0 ≤ σ·δ̄ ≤ aⁿ and σ > a^(n+j) give δ̄ < a^(−j) for every j, so δ̄ ≺_r 1.
- **§3(e).** [len ⊥] = 0 forces rk ⊥ = 0 (characteristic zero), and slope ⊥ ⊤ = [c] by (4). So
  `Semistable ⊥ ⊤` is (3) on M_A, via `slope_le_iff`. When len ⊤ ≺_r 1, c·len U =ₐ 0 =ₐ c′·len U,
  so semistability holds for every slope. Correct as filed.
- **§4(c).** p·len U ≼_r 1 by §3(b), so raw_A(i⁻¹U) ≼_r 1. Stillness at i⁻¹U and the symmetry of δ̄
  then give stillness of i⁻¹ on B.
- **§6(c).** α⁻¹(V × V′) = V ⊓ V′. D(α⊤, T) = dim X − dim α⁻¹T. The wear identity at w with i_w
  surjective: wear_i = 0 and wear_j = D(red U, range i ⊓ range j).
- **§6(d), second claim.** c·len T ≤ c·L + |c|·e (§2(a)). −(p+q)·len α⁻¹T ≤ −(p+q)·L + (p+q)·e
  (by (c)). |c| + p + q ≤ σ (§1(a)). Together the left side minus σ·e is ≤ (c − (p+q))·L.
- **§6(e).** By §3(b) and §4(b), the right side of Part I §9(d) is =ₐ (c − p − q)·L. Then (d).
- **§6(f).** Part I §6 clause (5) from the tint, using q·len U =ₐ p·len U (len U ≼_r 1).

I found no slip that changes a statement.

## Generality (step 3) and G1

- **Not used by (a)–(b).** The support clause (4)(ii) of a modification is used only in (d)–(e), to
  ensure that at every prime of pays one of the two maps is surjective. The filed fee inequality
  (c) is already stated under that weaker hypothesis.
- **Scales.** A modification at s is one at every smaller scale: shrinking passes down
  (InternalWeakCurves §19(a)), and the other clauses are scale-free. The smaller of two fine scales
  is one of them, so it is fine.
- **G1.** Hence two modifications away from disjoint sets of primes, at any two fine scales, span a
  semistable label. The filed (d)–(e) are its case of two distinct single primes at one scale.
- **Source support.** The manuscript treats disjoint supports in general: the 2/3 case, then
  general disjoint divisors by approximation (M1 p. 463).
- **Status.** G1 is a final target beside (d)–(e) (brief, 4.6(g)).
- Nothing else is a special case (brief).

## Name (step 4)

PointInsertionForFlagsPartII, as suggested. No roadmap on main, no open pull request and no other
board package uses it: `roadmaps list` has no PointInsertion name; the package folder holds only
this job's files.

## Suspicious text

None. The filed text and the sibling issues contain no instruction addressed to the worker.

## Not done / open points

- Part I's brief did not exist when I wrote. The brief tells the design to take Part I's ids from
  Part I's brief or design, and gives the family default (minor = filed number).
- InternalWeakCurves is held for a re-plan. Its ids may change; the design must re-read them (R1).
- No Lean was run: the acceptance test is not statable at the pins (brief C10).
