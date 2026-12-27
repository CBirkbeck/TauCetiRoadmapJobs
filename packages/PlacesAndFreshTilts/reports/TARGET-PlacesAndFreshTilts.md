# TARGET-PlacesAndFreshTilts: triage report

Verdict: **design**, name **PlacesAndFreshTilts**, base none. This is Part I of a new five-part family on places of a
strict coherent arithmetic category. The brief is `packages/PlacesAndFreshTilts/target.md`.

## What I read

- The whole filed text, `packages/PlacesAndFreshTilts/filed.md` (§§1–7, Why it matters, Known sources, Licence).
- The triage briefs and filed texts of the eight suppliers on the board: `packages/AbelianCategoriesWithLength`,
  `…PartII`, `packages/TensorAbelianEnvelopes`, `…PartIII`, `…PartV`, `packages/CoherentArithmeticCategories`,
  `…PartII`, `…PartIII`. I read their `target.md` and `filed.md`.
- The board issue bodies (read-only, `gh issue view`, saved in scratch) of PlacesAndFreshTiltsPartII (#45871),
  LocalEvaluationStates (#47443), TensorCompatibleDegreeExtensions I, II (#46285, #46373) and
  OppositeLengthCategories (#47240).
- The READMEs of LatticeSystemsWithRealScalingAndPlaces (#7030) and LatticeSystemsAtAPlaceAndIntegralStructures
  (#7650), via `roadmaps show`.
- The twelve OAI26lib files of C03/Loc at commit 25d68c0, and M3 (OAI26RHE) around Definitions 5.16–5.25.

## Searches

### Roadmaps (main and every open head), `roadmaps grep -i --readme-only`

| pattern | result |
|---|---|
| `coherent arithmetic categor` | no match anywhere |
| `coprime places` | no match anywhere |
| `killed at (width\|some width)` | no match anywhere |
| `red_h\(` | no match anywhere |
| `lines? indexed by (the )?real` | no match anywhere |
| `strict coherent` | GeometricRepresentationCategories ("strict coherent weak" 2-functor) and PhiGammaModulesAndIwasawaCohomology ("restrict coherently"): homonyms |
| `interval quotient` | GeneralAlgebraicKTheory (filtrations), IntervalArithmetic, OptimalTransport: homonyms |
| `places? of weight` | ArithmeticDynamics, ModularityAndLanglandsExtensionsPartII, InterpolationAtRetainedPlacesPartII: places of number fields |
| `local at (a\|the) place` | NonordinaryCMSpecialValues: number-field sense |
| `Definition 5\.23` | NonlinearProgrammingOptimality (another book) |
| `1\[t\]` | CrystallineCohomology (Witt vectors): homonym |
| `Serre class` | EnhancedDerivedSheaves, PrestableInfinityCategories: Serre classes of other objects (Noetherian, complete modules) |

`roadmaps overlaps PlacesAndFreshTilts` reports no roadmap of that name on main or in an open pull request, so the name
is free. The open-PR list in scratch has no PlacesAndFreshTilts, LocalEvaluationStates or coherent-family entry. The
board's package index lists no package under review.

### The two "places / windows" roadmaps in the merge order

- **LatticeSystemsWithRealScalingAndPlaces** (#7030, ORDER line 8). A shift lattice is a real-valued lattice with an
  order-automorphism flow shift_s raising val by s·rank. A "place" (its 12.2) is a closed system, a realisation of a
  continuous rank lattice, a convex set B and a map Λ into B. Its Conventions say a place there is not a place of a
  number field. It has no tensor product, no lines, no bundles and no degree in the coherent sense. Different object.
- **LatticeSystemsAtAPlaceAndIntegralStructures** (#7650, ORDER line 12). A lattice system at a place is a strict
  calculus over R with a ℤ-action π^s. "Windows" (its Layer 2) divide a lattice by a power of π and reduce it modulo
  another. Different object, though the analogy is real: its model (full lattices over a DVR) is the "integer-time"
  picture of the reductions here. I recorded it in C7 (words) only.

### Board (every open target and design, by object)

- PlacesAndFreshTiltsPartII (#45871): the next part. Its "Owned elsewhere" names "Part I: places with their operations
  (§§1–6) and the definitions of §7". It cites this part, unqualified as "Part I §…", 52 times: §1(1.1), (1.3)–(1.6),
  §2(2.2), §3(3.1)–(3.5), §4(4.1), §5(5.1)–(5.3), §6(6.1), (6.3), §7(7.5)–(7.8). Its "Part I §1(1.9)", "§1(1.13)",
  "§2(2.4)–(2.8)" citations carry the prefix CoherentArithmeticCategories and are of that roadmap. Its Dom(A, X)
  paraphrase ("A is a bundle, X ≤ [η(A)], and v extended or X rational") is (7.7) unfolded, since Host A X is exactly
  "A is a bundle and X ≤ M(η(A))" (CoherentArithmeticCategories filed (1.5)). No conflict.
- LocalEvaluationStates (#47443): a consumer, citing this part 20 times (ids in target.md, Consumers). It builds local
  states, a representing measure and flatness at a point on top of places. It restates no item of this part.
- The eight supplier designs list this part as a consumer: CoherentArithmeticCategories (1.1), (1.9), (1.13),
  (2.2)–(2.8); Part II (2.1), (2.3)(a), (b), (5.2)(a), (b); Part III 3.5(a), 5.1(a), (b), 5.2(a)–(c), 5.3(a)–(f);
  TensorAbelianEnvelopes §§1–3; Part III 4.3, 5.7, 5.10; Part V 1.3; AbelianCategoriesWithLengthPartII §1(a), (g).
  AbelianCategoriesWithLength I's brief does not name this consumer, but the cited items exist there.
- No other open target or design defines a place, a shift by a family of lines, killed or local objects, or reductions
  of this kind. I compared TensorCompatibleDegreeExtensions (carpets), OppositeLengthCategories, SlopeLawsAndMaximisers,
  FunctorsOnRankUltraproducts, RecordingOnMatchedPairs, SpecializationToCommonQuotients and SimultaneousVerticalRestriction
  ("focused places"). None shares an object. No merge.

### Libraries (pinned Mathlib and Tau Ceti)

Checked to exist, with the statement read where it stands:
- Mathlib `CategoryTheory.ObjectProperty.IsSerreClass` (Mathlib/CategoryTheory/Abelian/SerreClass/Basic.lean):
  extends ContainsZero, IsClosedUnderSubobjects, IsClosedUnderQuotients and IsClosedUnderExtensions. This matches the
  filed paraphrase of (2.5).
- Mathlib `Submodule.sup_smul` (Algebra/Algebra/Operations.lean), `Submodule.smul_le_right`, `Submodule.top_smul`
  (RingTheory/Ideal/Operations.lean), `Ideal.quotientInfEquivQuotientProd` (RingTheory/Ideal/Quotient/Operations.lean).
  The filed comparisons in (4.1) are accurate.
- Mathlib `Ideal.sup_iInf_eq_top` and `Ideal.quotientInfRingEquivPiQuotient` (pairwise coprime family): comparisons for
  the new 4.3. Mathlib `CategoryTheory.HasShift` (Shift/Basic.lean): the optional N1.
- Tau Ceti `CategoryTheory.MonoidalCategory.tensorRightEquivalenceOfIso` (Monoidal/InvertibleObject.lean),
  `CategoryTheory.ObjectProperty.isKilledBy` (ObjectProperty/KilledBy.lean: e • 𝟙 Z = 0),
  `CategoryTheory.ObjectProperty.isBoundedTorsion` and `isKilledBy_mul_of_exact` (Abelian/SerreClass/BoundedTorsion.lean:
  exact X₁ → X₂ → X₃ with a killing X₁ and b killing X₃ gives a·b killing X₂). The filed comparisons are accurate.
- Neither library has places, shifts by a real family of lines, or reductions of this kind. Tau Ceti's killed-by API is
  indexed by natural numbers acting by nsmul on identities, not by real widths of a place. It stays a comparison.

## Supplier contracts

Every supplier item the filing cites exists in the supplier's filed text with the content used:
- TensorAbelianEnvelopes (1.1) tensor, (1.4) RightExact, (1.6) rectangle, (1.13) distributivity arrows, (1.14)
  interchange, (2.1) distributivity, (2.2) first rules, (3.3) exactness, (4.7) StrictTag.
- TensorAbelianEnvelopesPartIII (4.3) flat cylinders, (5.7) central objects, (5.10) the flat quotient lemma.
- TensorAbelianEnvelopesPartV (1.3) zero objects.
- AbelianCategoriesWithLength §1(b), §3(a)–(d), (g), §4(b)(i) (c(f) + c(ker f) = c(X)).
- AbelianCategoriesWithLengthPartII filed §1(a), (b), (g).
- CoherentArithmeticCategories (1.1), (1.5), (1.6), (1.9), (1.11), (1.13), (2.2)–(2.6), (2.11).
- CoherentArithmeticCategoriesPartII (2.1), (2.3)(a), (b), (5.2)(a), (b).
- CoherentArithmeticCategoriesPartIII (3.5)(a), (5.1)(a), (b), (5.2)(a)–(c), (5.3)(a)–(f).

The filing asks no supplier for an addition.

## Sources

- **OAI26lib**, fetched into the manifest via the sources service (Defs.lean at commit 25d68c0, author-page,
  certified). The other eleven files were read through the service without the manifest. In the service's extraction
  a file line N is extraction line N + 4. Every filed range of Defs.lean lands on the declaration it names:
  - Place at OAI26lib lines 13–24 (file 9–20);
  - basic at lines 30–37;
  - shift at lines 41–45;
  - step, incoming, outgoing and power at lines 48–60;
  - Killed, Local and Coprime at lines 63–71;
  - tape through up at lines 75–96;
  - windows at lines 100–118;
  - Bound through J at lines 123–154;
  - Extended at lines 161–179;
  - Dom at lines 183–193;
  - Map.Places and Map.SpecPlaces at lines 200–208.

  Spot checks in other files: Coprime.lean crt at file lines 34–40, inside the filed 26–40; Killed.lean Local clauses
  at file 214–273 (tor … local_shortExact), inside the filed 211–273; Subdivision.lean shortExact_up_down at file 214,
  inside 168–231; Shift.lean IsEquiv instance at file 276, inside 276–284; Window.lean shortExact_winUp_winDown at file
  386, inside 257–409.
- None of the twelve files has `sorry`, `admit`, an `axiom` line or `native_decide`. Private helpers:
  - Shift.lean, one (shiftCut_comap_le);
  - RedPlus.lean, two (reduce_plus_aux, tape_mulPlus_tgt);
  - Coprime.lean, one (filed);
  - Subdivision.lean, two (filed: up_ker, up_rule).

  They are proof helpers. Killed.lean has no Serre-class statement, which confirms that the first sentence of (2.5) is
  written here. Coprime.lean has only two-place statements (symm, sup_mul, sup, crt, eq_zero, iso_*, mul_eq_zero,
  red_eq_zero, ne, coprime_of_disjoint, coprime_of_pos), so 4.3 is written here. up (OAI26lib lines 91–96 of the Defs.lean extraction) and J
  (lines 151–154) are defined with a choice operator (C6).
- **OAI26RHE** (M3): the same file and sha256 as the CoherentArithmeticCategories packages' key. Page markers equal
  printed pages (running heads "495" at OAI26RHE line 25276 and "496" at line 25321).
  - Definition 5.17 is at line 25255 (p. 494). Its paragraph (shift an exact equivalence, intervals of length
    (u − l)|A|) is at lines 25262–25266.
  - Definition 5.18 is at line 25267 (p. 494). Its paragraph runs to line 25281 (p. 495): local objects torsion and a
    Serre subcategory, widths adding, a tensor ideal, A[l, l+t] ⊗ T, and a quotient of a bundle reduction.
  - Definition 5.20 is at line 25296 (p. 495), and Definition 5.23 at line 25322 (p. 496), with the remark on objects
    local at two places at lines 25324–25327.
  - Lemma 5.24 is at line 25328 (p. 496). Its proof at lines 25352–25356 uses the surjection onto the sum of the
    reductions at finitely many coprime places, the source of 4.3.

  Every filed "Compare" against M3 matches these passages.
- Both entries are recorded in `packages/PlacesAndFreshTilts/sources.toml` with authors, title, year and version notes.
  `sources check` reports 0 problems. No text was missing, and no needs-references file was written.

## Check of the mathematics (routes)

I checked these routes from the cited items:
- (2.2), the order of the lines: d(1[s]) ≤ d(1[t]) and n > 0.
- (2.4), extensions: power_(h+k)(B) ≤ power_h(1)·im f = f(power_h(A′)) = 0.
- (3.1), the degree of the tape: d(1) = d(1[−h]) + d(tape_h).
- (3.7), live objects: induction power_(mh)(A) = [A].
- (4.1).
- (4.2), each part:
  - iso: epi, η identity and equal degrees on torsion, then CoherentArithmeticCategories (2.5);
  - the converse;
  - one positive pair suffices: power_(mh)(1) + U = [1] by induction, then antitonicity, applied at v and then at w;
  - no self-coprimality: red_v,1(1) is local of degree n.
- (5.2), the cases h < 0, k < h, and 0 ≤ h ≤ k.
- (5.3), mono for bundles: the kernel has degree 0 in a torsion object.
- The products of windows in (6.2): (u + u′) − (l + u′) = u − l.

All hold. I found no error in the filing.

Two observations went into the brief as notes:
- The proof of "v ≠ w" in (4.2) shows more, because coprimality depends only on the lines: coprime places have
  1_v[t] ≠ 1_w[t] for every t ≠ 0 (N2, optional).
- The filed (4.1) is the two-place case of the Chinese remainder theorem for finitely many pairwise coprime places.
  M3 uses the finite form (the epimorphism onto the sum of reductions) in the proof of Lemma 5.24. I made it final
  target 4.3 (G1), with a route from (2.3), (3.2), (4.1) and the box rules, in the generality the source supports. It
  is a leaf: Part II's (4.6) keeps its own route through its (4.4).

## Why this verdict

- **Not a duplicate.** No roadmap, pull request, package or library declaration owns places of a coherent arithmetic
  category or any of the operations of §§1–6 (Searches).
- **Not a merge.** The only board items about places are this family's Part II (the next part, which cites this one)
  and LocalEvaluationStates (a consumer). The suppliers list this part as their consumer.
- **Not a Part II.** No existing roadmap is continued in the same direction. The family it rests on is board-only, and
  a place is a new structure that opens its own family, as filed.
- **Design**, with the filed numbering kept (C2): two consumers cite it by filed ids. The acceptance test is
  constrained by the missing supplier vocabulary (C8, R2).

## Untrusted text

Nothing in the filing, the issue bodies or the fetched files asked for any action outside this job. Nothing was
suspicious.
