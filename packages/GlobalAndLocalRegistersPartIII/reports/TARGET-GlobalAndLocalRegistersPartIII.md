# Triage report: TARGET-GlobalAndLocalRegistersPartIII (board issue #41568)

**Verdict: `part-ii`**, Name GlobalAndLocalRegistersPartIII, Base GlobalAndLocalRegisters.

The target restates the folder FQ/Press of the source collection's Lean library: prices in the
residue at an input and an eye of the oracle, with their laws. No roadmap, open pull request,
board package or open target plans these objects, and the pinned libraries do not have them. The
target continues the family GlobalAndLocalRegisters in the same direction and needs only its
Part I, so it is a Part II-type extension of Part I. This is the convention every sibling family
of the same source follows: ActivationOfProjectedProducts, PressureLawsAndTaggedPackets,
SimultaneousFeasibilityOfPrices and HyperfiniteLengthCategories.

## 0. Consolidation: compared with every open target and design

I compared by object (frames' price readers, residue scores, reads, stages, tapes, entropy of
exact reads, variables with additive dawn tests, admissible links, flat beds, prices of additive
tests), not only by name.

- **Board files.** `filed.md` and `target.md` of every package mention FQ/Press only in this
  target. `ArithmeticTensorProductFormulaPartVI` and `PartVII` (their triages) and
  `SimultaneousFeasibilityOfPricesPartIV` name "the press" of this part only to record a homonym.
- **Open targets without board files.** I read the 49 issue bodies with `gh issue view` into
  scratch. These were InternalWeakCurves I–II, SmallSections I–III, ArcsAndDiscs I–III,
  AmbientAbelianVarieties I–IV, EllipticCurveTorsorPoints I–V, EllipticCurveEnvironments I–III,
  LocalDifferents I–II, RestrictionToSynchronizedIntervals I–VIII, VerticalFluxReduction I–III,
  ExtractionOfGaussianFlags I–VI, InterpolationAtRetainedPlaces I–V, ObstructionToMixing I–III,
  SimultaneousNearMinimizers and RestrictionSpacesOfStationsPartVI.
  - None restates FQ/Press or a residue price.
  - InterpolationAtRetainedPlaces II mentions "the price readers of GlobalAndLocalRegisters" and
    its delivery. These are Part I and Part V objects, and IRP consumes them.
- **Sibling parts.** I read the bodies of Parts I, II, IV and V.
  - Part I §9 has entropy readers of *bundles* (real-valued, table level), and §10 has namings.
    These are the library's other counterparts of M2 Definitions 10.12 and 10.15, in other files
    (FQ/Ore and others). They are not the objects of this part, which works on stages and in the
    residue. Recorded as a comparison (G5).
  - Part II's markets are abstract, with ten laws, and its §§5 and 7 (submodularity, substitution)
    are axioms or consequences of axioms on a market. Part IV proves those laws for its charge
    *from* this part's laws.
  - Parts IV and V cite this part and nothing of theirs is restated here.
- **SimultaneousFeasibilityOfPrices Part I** (design #42751) has "price lemmas at a sound wallet"
  (§§18–20) with subadditivity and substitution. These are real inequalities at one table for
  blocks and bundles, under a wallet's rates. This part's §§8 and 16 are residue statements for
  stages and for additive tests on beds. The objects and hypotheses differ, so I recorded a
  comparison (G5), not a merge.
- **ActivationOfProjectedProducts Part I** prices kits' costs, PL IV/V price flows, and HLC V owns
  the oracle (a supplier). They share suppliers and an area, not objects.

Result: no merge.

## 1. Planned already? Searched, not found

- `roadmaps grep` (main and all open roadmap pull requests), case-insensitive and fixed-string, for
  the following. The only match was KirbyCalculus #7166 "admissible links of Habiro–Widmer", an
  unrelated homonym.
  - `price reader`, `EllipticRank/FQ`, `FQ/Press`, `admissible link`, `flat bed`,
    `residue field R_G`, `deleting an input`, `Substitution into an additive test`,
    `Categories of global and local registers`, `GlobalAndLocalRegisters`.
- Pinned Tau Ceti: searched for hyperreal, ultrapower and germ files. The only hits were the
  stalk germs of CategoryTheory/Sites/Point and the Galois torsor files, unrelated. Entropy files
  are probability or concentration only.
- Pinned Mathlib: no hyperreal or residue-price development; "stitch" occurs only in unrelated
  category-theory and analysis files.
- Board packages index (6 lines) and the merge order: no GlobalAndLocalRegisters entry.
- Not a duplicate.

## 2. Part II?

Yes. Part III continues GlobalAndLocalRegisters (Part I, #41566, claimed), and its filing says it
needs Part I and no other part. Base = GlobalAndLocalRegisters. The filed name fits the family
scheme and is used nowhere else.

## 3. Generality

The filed statements already hold for an arbitrary input and eye. Two filed statements are
special cases of statements the library proves, and each becomes a new final target beside the
filed one.

- **G3, a new §15(d).** `tiny` (FQ/Press/Tempo.lean, file line 54) builds
  gross(t) ≤ gross(u) + res(d)·rate(x) by stitching with the cold step(d). This needs only d
  moderate (`hd.mod`) and 0 ≤ d. It then rewrites res(d) = 0 by tininess. The general form is
  price(t) ≤ price(u) + res(d)·rate(x) for moderate d ≥ 0, and §15(c) is its tiny case.
- **G4, a new §8(e).** `local_pair` (Marginal.lean file line 44) and `local_many` (line 62) are
  private lemmas. Under LocalCore(p, c) for an arbitrary table p and context c, they give
  ent_p(c, x) ≤ ent_p(c, y) + ent_p(c, z) when (y, z) determines x, and the finite-family version.
  `many_le` (§8(d)) is their residue consequence at the worlds of a window.
  - Searched for an owner. SFP I (filed §§10, 18) has cold subadditivity on *juxtaposed* contexts
    and data processing, not this. PL-IV §1(f) states it for flows (the flow laws of PL 1.8),
    which a table need not satisfy (SFP I triage G3).
  - So this part owns it, as it owns the filed table-level §5(a) (`span`, also private, Fare.lean
    line 11).
  - Check: y = z = x gives ent_p ≥ 0 from LocalCore alone, and the empty family gives ent ≤ 0 for
    constant reads.
- **Not added: the manuscript's addition of arrows.** M2 p. 284 says that a sum of admissible maps
  is admissible. The library proves no counterpart, and the filing's §17 item 8 says so.
  - The manuscript's argument uses an independent copy y′ and an equality under substitution
    y ↦ y + y′. This part has neither: §16(c) is an inequality, and there is no independent copy
    of a bed.
  - I know no route in the price setting, so it is not a target (Risks).
  - What does follow is §16(e) with g = 0 (0 is admissible by §12(c)): price(t∘(f + h)) ≤ price(t)
    for admissible f, h into a flat bed. It goes in as a Check (G11).

## 4. Suppliers: each cited section checked

| Cited | Where checked | Result |
| --- | --- | --- |
| Part I §§2(a), 2(d), 3, 3(a)–(b), 5, 6, 6(c), Notation | Part I's issue body #41566 | All present. §6(c) is the evaluation rule. §6 calls Needs(t) "needed". |
| HLC I §§4–12 | `packages/HyperfiniteLengthCategories/filed.md` | Present, §4 internal types through §12 packing. |
| HLC II §§1(a)–(b), 2(d), 6(a)–(b), 7(a), (d), 8(c), 10–12 (11(d), 12(a)–(b)) | `packages/HyperfiniteLengthCategoriesPartII/filed.md` | Present with the clauses the routes use. For example, 12(a) lists transfers of finite standard types and dependent sums of small families as small. |
| HLC V §§1(b), 2(a), 2(d), 3(d), 4(a)–(c), (e) | `packages/HyperfiniteLengthCategoriesPartV/filed.md` | Present. Its triage lists this part as a citer of exactly these (line 380). |
| SFP I §§1, 2, 3, 4(a), 5(a), 7, 9, 10 | `packages/SimultaneousFeasibilityOfPrices/filed.md` | Present: Local in §3(d), joints and Adds in §7(g), Same in §9(b), taps in §9(d), stitching in §10(c), fare laws in §10(d), clamps in §10(f). Its triage G1 lists this part. |
| ACT I §3(d) | `packages/ActivationOfProjectedProducts/filed.md` | Present (stitching, and its passage to larger X and Y, to pull-backs, shifts and sums). Its triage G1 table does **not** list this part as a citer; its design should add it. |
| PL I §2(a) | `roadmaps show PressureLawsAndTaggedPackets` (head of #7656) | README 1.6 "Reads, tests and recoverability": reads, tests, determination, Can, `≤`. |
| PL IV Notation and §1 Route | `packages/PressureLawsAndTaggedPacketsPartIV/filed.md` (Notation line 17; Route line 29) and its triage G9 | Bounded, shifted and additive tests are defined there. The order calculus becomes its new §1(o). Its triage lists GLR I, III, IV as citers of Notation, §1, §1(e). |
| PL V §2 and the addition A1 | `packages/PressureLawsAndTaggedPacketsPartV/target.md` G11 | A1 (i), (ii) for groups. I checked the filed specialisations by substitution (see below). Comparison only. |
| EntropyAndSourceCoding §1.1 | main, `TauCetiRoadmap/EntropyAndSourceCoding/README.md` 1.1 | Relabelling, monotonicity and submodularity are stated. Comparison only. |

**Check of the §16 comparison.** A1 (i) reads H(X) + H(W·φ(Z)) ≤ H(X·Z) + H(W·φ(X)⁻¹), with X
independent of (Z, W). Take W trivial, written additively, with X := −Y, Z := f(X₀) and φ := ψ.
This gives H(Y) + H(ψ(f X₀)) ≤ H(Y − f X₀) + H(ψ(Y)), using that inversion is injective, which
is the filed form. A1 (ii) with B trivial and X := −f(X₀) gives the filed form of (c).

**No cycle.** Every supplier above names this part only as a consumer. That is true of HLC V
line 380, SFP's G1, PL-IV's G1/G9 and PL-V's G11; HLC I line 288 lists GLR II–III as citers of its
§4. None of the suppliers cites any GLR part as a supplier.

## 5. Consumers

- Part IV (#41569) cites §§1(c), 1(d), 2, 2(a), 6(c), 8(a), 8(c), 9(a)–(b), 11, 12(c), 13, 14(a)–(c),
  15(b)–(c), 16(a), (d), (e).
- Part V (#41571) cites §§1(b)–(d), 2(c), 3, 7(a)–(b), 8(a)–(d), 11, 13 and the range §§1–8.
- Every id exists in the filed text.
- Part IV uses §16(e) as filed: the room is flat and the three-input substitution applies.
- IRP I–V cite Part V §16(d) and Part I §15(d), not this part.

## 6. Sources

Both were fetched through the sources service, at openai/math commit 25d68c0 (Apache-2.0), as
`author-page`. The keys and files are the same as in the SFP and APP manifests. No text is missing,
so no `needs-references.toml` was written.

- **OAI26TSF** (paper.pdf, sha 37b8295c…). Printed page = page position, checked on the running
  heads of pp. 277 (line 13795), 280 (line 13946) and 283 (line 14090). Locators:
  - §10.2.1: OAI26TSF line 13827, p. 277.
  - Definition 10.12: line 13886, p. 278.
  - The four laws: lines 13889–13911, pp. 278–279.
  - The readiness rule: line 13906, p. 279.
  - Definition 10.13: line 13912, p. 279.
  - §10.2.2: line 13936, p. 279.
  - Theorem 10.14: line 13949, p. 280.
  - Definitions 10.15 and 10.16: lines 14020 and 14036, p. 281 (p. 282 begins at line 14042).
  - §10.2.3 and the effect of deleting an input: lines 14107–14110, p. 283.
  - The triangular inequality: line 14115, p. 283.
  - Substitution: line 14123, p. 283.
  - The addition of arrows and subadditivity: lines 14160–14168, p. 284.
- **OAI26lib**, keyed by FQ/Press/Shear.lean. The other sixteen Press files were fetched into a
  scratch manifest to read them. Each filed range `file:a–b` is the file's line range: extraction
  line = file line + 4, every range starts at the file's first declaration and ends at its last
  line. Declarations read for the final targets:
  - Shear: triangle 19, restrict 39, augment 47, dpi 70, tern 89.
  - Tempo: gross_late 27, price_late 49, tiny 54.
  - Sink: Sink 42, Sink.pre 62, sink_zero 85, aspect_price 99, sink_prod 110.
  - Mirror: sink_pi 36, Mirror 67, Mirror.prod 78, Mirror.pi 86.
  - Marginal: marginal 30, local_pair 44 (private), local_many 62 (private), pair_le 56,
    many_le 90, legal_h 105.
  - Fare: span 11 (private), fare_step 98.
  - Scan: nn, le_rate, scaled, inj, step_like, cool, gap at 43–95.
  - Song: Good.mono 85, Good.nn 93, price_prod 115.
  - Reads: score 13, Reads 16, On 21, reads_blend 103, reads_sum 119.
  - Rates: rate_margin 24, rate_prod 82, rate_pi 87.
  - All are file lines.
- Reading the Lean confirmed the filed statements of §§1, 5(a), 8(d), 12, 13, 14, 15 and 16
  clause by clause, including the hypotheses: Ready on x for §16(a), both Ready for (b), Sink for
  (c)–(d), three Sinks and Mirror for (e).

## 7. Decisions binding on the design (summary of target.md)

- G1: filed numbers as minor ids (1.1–1.4, 2.5–2.8, 3.9–3.13, 4.14–4.16, 4.17), with a Conventions
  map.
- G2: the supplier id table.
- G3: new §15(d). G4: new §8(e).
- G5: comparisons only.
- G6: forward pointers in prose.
- G7: (S1)–(S3) written out.
- G8: statuses as filed.
- G9: manuscript pages.
- G10: library lines and private declarations.
- G11: added checks.
- G12: the acceptance test imports the suppliers' Suggested modules.

## 8. Notes for other jobs

- **ActivationOfProjectedProducts design:** add GlobalAndLocalRegistersPartIII (§3(d)) to the
  citer table of its G1.
- **SFP I design:** this part states the table-level subadditivity §8(e) and the step bound §5(a).
  If SFP I comes to state either, this part should cite it.
- **Part I triage/design:** Part III uses only Part I's Notation (eye), §§2(a), 2(d), 3, 3(a)–(b),
  5 and 6 with 6(c). It does not use §§9–10, which the README only compares.

No suspicious instructions were found in the filed text or in the pages read.
