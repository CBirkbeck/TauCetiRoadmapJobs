Verdict: part-ii
Name: ExtractionOfGaussianFlagsPartIV
Base: ExtractionOfGaussianFlags
Owner: none

# Extraction of Gaussian flags, Part IV: from a raw cube to a located cube, and the first half of the extraction theorem

This target was filed as board issue #42166. The filed text (`packages/ExtractionOfGaussianFlagsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C11 and the general statements G1–G3 below. The report
(`reports/TARGET-ExtractionOfGaussianFlagsPartIV.md`) records the searches and the checks.

The most important items:
- **Verdict.** This is Part IV of the six-part family whose Part I is ExtractionOfGaussianFlags
  (design #43145). By the board's convention for families, Parts II–VI are `part-ii` on Part I.
  No roadmap, pull request, board package or pinned library owns its objects.
- **C1.** Part V and Part VI, Part I's statement of the halves, and VerticalFluxReduction I cite
  this part by its filed numbers (§§1(b), 1(c), 12, 19(b), 20). Keep every number and clause letter.
- **C10, two supplier additions (G1, G2).** They are filed with this part and are general statements.
  - A1, the lattice form of Fano's theorem and its dual, goes to ProjectiveConfigurationTheorems
    (on main) as a new §1.4.
  - A2, the quotient of a lattice by an isotone valuation with values in a linearly ordered abelian
    group, modulo a convex subgroup, goes to ContinuousRankLatticesAndFiltrationsPartIII (open pull
    request #7443) as a new §3.4.

  I checked both routes. Neither statement is stated anywhere. Part V and VerticalFluxReduction I
  cite A2 as "the addition written in Part IV §12".
- **C4.** The filing uses one word or letter for several objects: loss (three objects), Γ (two),
  grain (three), board (two), pair (three), row (three), gain, mark, note, echo, mass, price, and
  the letters f, g, p, s, d, C, T. The design gives each object its own name.
- **R1.** Every object rests on board designs that are not yet written: HyperfiniteLengthCategories
  I–IV and VI, SamplingFromExpandingNets, and Parts I–III of this family. At the pins,
  `Suggested.lean` can state only G3 and the standard-level forms of C9. The two headlines become
  statable when those parts exist.

## Scope

**The family.** ExtractionOfGaussianFlags is a family of six parts. This target is Part IV.

| Part | Roadmap | Target | Subject |
| --- | --- | --- | --- |
| I | ExtractionOfGaussianFlags | #42163, design #43145 | tools; stacks, recipients, ray certificates, located cubes; the statements of the halves (its §7) and of the extraction theorem (its §8); the stackable test |
| II | ExtractionOfGaussianFlagsPartII | #42164 | proves Writes (its §11), gossip (its §15) and Carries (its §26(c)) |
| III | ExtractionOfGaussianFlagsPartIII | #42165 | from a failed Poincaré inequality to a raw cube (its §17(c)) |
| IV | ExtractionOfGaussianFlagsPartIV | #42166 (this) | from a raw cube to a located cube: Produces (§19(b)); the first half, Fields(O, P) (§20) |
| V | ExtractionOfGaussianFlagsPartV | #42167 | permutation menus, random 0/1 maps, the calculus of rays |
| VI | ExtractionOfGaussianFlagsPartVI | #42168 | from a located cube to the ray certificate; the second half (its §16(c)); the extraction theorem (its §17) |

The family restates the collection's Lean form of M2 Theorem 13.5 "Extraction of Gaussian flags"
(p. 350). This part restates the first half of its proof:
- **Produces(V)** (§19(b)). If ledgerD ≤ G, Gossip(V) and NoPort(V), then every locTier-moderate
  menu on a locTier-small type has a located cube on a stack of V (Part I §7(a)–(b)).
- **The first half** (§20). An object equipped for a recipient and without a port has Fields(O, P)
  (Part I §7(f)).

Part VI §17 composes the first half with the second half into the extraction theorem.

**Why `part-ii`.** The family is Part I's. Part I is a design (#43145) whose brief already treats
Parts II–VI as part-ii targets on it, and other families on the board do the same
(SamplingFromExpandingNets, RestrictionSpacesOfStations, InterpolationAtRetainedPlaces). This part
starts where Part III stops (the raw cube theorem, Part III §17(c)). It proves two of the three
properties whose statements Part I §7(b) and §7(f) hold.

**No merge, not a duplicate.** I compared the target by mathematical object and by library file
with every open target and design on the board (report, "Consolidation").
- *Parts I–III and V–VI of the family* restate other files. Part I has XTR/{BaseSpec, Stack,
  FirstSpec, Located, Input, …}, Part II XTR/{DAG, Transport}, Part III XTR/Kayak and Empirical,
  Part V Lookup, Dither, Lab and Taylor, Part VI the rest. This part restates XTR/Reef, XTR/Grade/Pay
  and XTR/Fields, and no other target lists them. Part V's and Part VI's filings name Reef/Shoal,
  Grade/Pay and Fields as this part's.
- *HyperfiniteLengthCategories I–IV and VI, SamplingFromExpandingNets* are suppliers. Their triages
  list this part as a consumer with the ids it cites. HyperfiniteLengthCategoriesPartVI §§14–16 owns
  sectors, slicings, their loss and shifted bins. §1 here builds the grading cost on top of those
  sections and does not restate them.
- *HyperfiniteLengthCategoriesPartIII* files the Γ-reading of ContinuousRankLatticesAndFiltrationsPartIII
  (its C4). Its C9 records that the quotient by a convex subgroup (A2) is this part's request, not
  its own.
- *ObstructionToMixing* (design #43013) files a different addition to ContinuousRankLatticesAndFiltrationsPartIII
  §2.3 (a packing inequality). There is no overlap with A2.
- *VerticalFluxReduction I* (#42191) and *ExtractionOfGaussianFlagsPartV* (#42167) cite A2.
  Consumers.
- *Libraries and roadmaps.* None has boards, raw or located cubes, shifted-bin grading costs, cut
  arrays up to small leakage, or the stop lemma. Mathlib and Tau Ceti have no Fano-type lattice
  inequality, and no roadmap states one; ProjectiveConfigurationTheorems §1.3 is the incidence
  theorem on diagonal points. The quotient of a lattice by an isotone valuation is stated only for
  real values with N = 0 (ContinuousRankLatticesAndFiltrationsPartIII §3.3).

**What this part owns.** The twenty filed sections in six layers, with their filed numbers (C1).
Recommended titles, by the mathematics (C7):

| Layer | § | Recommended title | Status |
| --- | --- | --- | --- |
| 1. The cost of grading by shifted bins | 1 | Bends of a midpoint; the grading bill and the averaged loss of shifted bins | T1 |
| 2. Boards; choosing a radius; rescaling; bundling columns | 2 | Boards on masks and tapes; averaged excess; the surface, smoothness, loudness and grounding conditions | definitions; (c), (d) T1 |
| | 3 | A power with infinite exponent | T1 |
| | 4 | Choosing a mask and a radius by maximising a weighted echo | T1 |
| | 5 | Rescaling the cube at the chosen radius | T1 |
| | 6 | Grids: blocks of columns, pushed and moved permutations, dragged families | T1 |
| | 7 | The bundle theorem | T1 |
| 3. Grounding the flag of the empty mask | 8 | The grading bill of a board; bounding it; choosing bins | T1 |
| | 9 | Maps of flags with bounded excess; nests of graded pieces | T1 |
| | 10 | The grounding theorem | T1 |
| 4. Injective doubling and two overlapping columns | 11 | Injective doubling; the lattice form of Fano's theorem for subobjects | T1 |
| | 12 | Cut arrays up to small leakage: the modular quotient; marks of families of flags | T1 |
| | 13 | A stop lemma for antitone families indexed by the linear forms on 𝔽₂³ | T1 |
| | 14 | The pivot theorem | T1 |
| 5. From a pivot to a located cube | 15 | Sides of a cut; splicing tapes; tight sectors and rolls | definitions; T1 |
| | 16 | Choosing the pivot sector | T1 |
| | 17 | Sampling and stacking a family of sectors | T1 |
| | 18 | Resetting the empty mask; locating the cube | T1 |
| | 19 | Producing located cubes | T1 |
| 6. The first half | 20 | The first half of the extraction theorem | T1 |

**Boundaries.**
- *Not here:*
  - the statements of located cubes, Produces, Writes, Carries and Fields (Part I §7);
  - the raw cube theorem (Part III §17(c));
  - Writes, gossip and Carries (Part II §§11, 15, 26(c));
  - the second half and the extraction theorem (Part VI §§16(c), 17).
- *Imported by name and section (Suppliers):*
  - every object of HyperfiniteLengthCategories I–IV and VI;
  - balanced maps (SamplingFromExpandingNets §2(a));
  - the CN inequality (CATZeroSpaces §1.1, through HyperfiniteLengthCategoriesPartVI §13(b),
    a Classification only).
- *Owned by suppliers, through additions:* A1 (ProjectiveConfigurationTheorems §1.4) and A2
  (ContinuousRankLatticesAndFiltrationsPartIII §3.4). §11(b) and §12(a) here are the cases.
- *Compared only, not stated:* the filed differences from M2 (§§4, 7, 10, 11, 14, 16, 18) and the
  outline of §20 (C8).
- *Applied later:* Part VI §4 applies §1(b)–(c). That is a forward note in prose, not a Needs line
  (C11).

### Conventions binding on the design

**C1. Section ids.** Keep §§1–20 and every clause letter. New clauses take the next free letter or a
prime. Filed targets that cite this part:

| Target | Ids cited |
| --- | --- |
| ExtractionOfGaussianFlags (#42163) | §§19(b), 20 (in the Classification of its §7) |
| ExtractionOfGaussianFlagsPartII (#42164) | §20 (Scope) |
| ExtractionOfGaussianFlagsPartIII (#42165) | §20 (Scope) |
| ExtractionOfGaussianFlagsPartV (#42167) | §12 (the quotient addition, A2) |
| ExtractionOfGaussianFlagsPartVI (#42168) | §§1(b), 1(c), 20 |
| VerticalFluxReduction (#42191) | §12 (the quotient addition, A2) |

When A2 is filed, §12 says in one sentence that the quotient is ContinuousRankLatticesAndFiltrationsPartIII
§3.4. Part V and VerticalFluxReduction I can then cite it there.

**C2. Citations of the sources.**
- M2 (OAI26TSF) is cited by printed number, paragraph title and printed page, never by the filed
  lines of build/main.tex. Printed pages equal page positions (I checked the running heads of
  pp. 352 and 361–365). The filed locators map as follows:

  | Filed | Printed locator |
  | --- | --- |
  | l.29505 (Part I) | Theorem 13.5, p. 350 |
  | l.29646 | §13.2, p. 352 (the outline in five steps) |
  | l.30430 | §13.2.5 "Restricting to an interval of bounded mass", pp. 361–365 |
  | l.30432 | its paragraph "Finding a scale with positive mass away from zero", p. 361 |
  | l.30445 | Definition 13.11 "Weak norm of a score", p. 361 |
  | l.30522 | paragraph "Grading by the scores at one vertex", p. 362 |
  | l.30635 | paragraph "Overlap forced by the Fano plane", pp. 364–365 (the Serre quotient and the invertibility of two, p. 365) |
  | l.30747 | paragraph "Retaining a positive second moment on the interval", p. 365 |
  | l.30766 | Definition 13.13 "Sector", p. 365 |

- The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name, never by
  line. The filed Source lines are file lines. I checked eleven files at the commit (report): every
  filed line number of their declarations is right. Examples: Grade/Pay (bend, bend_nonneg,
  cat_mid, bend_le, bend_trim, d₁_mid_le, bill, sum_fat, excess_center, loss, loss_nonneg,
  loss_zero_bound, loss_center_bound, loss_edge); Reef/Two (Two, mono, epi, stack, half, Fano,
  Two.fano, Two.dual); Reef/Trio (slice, stop); Reef/Produce (augment, produces); Fields
  (Equipped.fields).
- Library names are written in plain type, as Part I's brief does, so that the gate does not read
  them as pinned-library names.

**C3. Names that consumers use stay names.** Produces, Fields, the first half, LocStep, located
cube, NoPort, Gossip, Stack, Two, Fano, bill_g, loss_g (Part VI uses both), emit, Shoal and Pool
(or their replacements, named once with the library name). The size constants water, wave, beach,
pebble, grain, strip, extent, Sheet, Reed keep their filed definitions, and C4 decides their words
in prose.

**C4. One word, one object.** The design gives each object below its own name in prose. The library
name stays the declaration name.
- *loss*: loss_g(X, Y, Z) of shifted bins (§1(c)); loss(a, b) = avg lk of cut arrays (§12); the loss
  of a slicing (HyperfiniteLengthCategoriesPartVI §15(c)).
- *Γ*: the average quadrilateral gap Γ(x, y, z, w) (Part III, Conventions); the linearly ordered
  abelian group of A2. §12's route sets "Γ = R_G", which reads both at once. A2 keeps Γ for the
  group, and this part writes the gap average under its own symbol or with the group renamed.
- *grain*: the constant 1/Q_509999970 (Sizes); the grains of HyperfiniteLengthCategoriesPartIV §1;
  grain(i₀, ·, ·) of Part III §4.
- *board*: the boards X of §2; Part III §11 "The board and good runs" (a column layout).
- *pair*: the pairing pair(X, Y) (HyperfiniteLengthCategoriesPartIV §10); the two-point mask
  pair = {fst, snd} of a pier (§13(c)); Part III's Pair = [short + 1]².
- *row*: the bijection row : R × K → I of a grid (§6); the rows of bins
  (HyperfiniteLengthCategoriesPartVI §16; "a row i" in §15(a)); the type Row of Part III §1.
- *gain*: gain = 1/amp (§4(c)); gain_s(X, Y) of HyperfiniteLengthCategoriesPartVI §14(d).
- *mark*: mark(X, t) ∈ Pool (§12(b)); the marks of a frame (HyperfiniteLengthCategoriesPartIV §8).
- *note*: note(w, t) (§14(a)); Note, note of Part I §11.
- *echo*: echo(S, n) (§4); Part V's echo.
- *mass*: the mass of a winner (§4(c)); the masses of frame atoms (HyperfiniteLengthCategoriesPartIV §8).
- *price*: the integer price of §8(c); the constant locPrice; the collection's many prices.
- *deck*: Part III's deck (§11 there), which this part uses; the decks of SamplingFromExpandingNets
  §2(b).
- *write/read*: the grid maps of §6; write(x, t, j) of SamplingFromExpandingNets §2(b); Writes and
  Reads of Part I.
- *Letters.*
  - f is a menu (§2(a), §§14, 18–19), a file (§§4(b), 7(a)) and the form a ⊕ b (§13).
  - g is bins, a menu (§7), a permutation of packets, and the form a ⊕ b ⊕ c.
  - p is a shift, a pier, a permutation and a flag (§9(b)).
  - s is a sector, a mask (§§8, 15–18) and a splice set.
  - d is the metric and the form b ⊕ c.
  - C is a length category, the antitone family of §13(b) and the constant 1.28·10¹⁴ of §4(c).
  - T is a scale, a flag (§1(c)) and a mask.

  The design fixes a notation table and keeps each letter to one object per section.
- *sector*: HyperfiniteLengthCategoriesPartVI §14's sectors (pairs lo ≤ hi); M2 Definition 13.13
  "Sector" (an interval with its parameters and weight). The filed difference at §18 says so.
  Keep it.

**C5. Statuses.**
- Every section is T1, as filed: each route is complete from Mathlib, the cited sections and
  earlier sections. No deep term occurs.
- §20 is the first half only. The README never calls the extraction theorem proved here: it is
  Part VI §17.
- The routes of A1 and A2 are the filing's, and I checked them (report). The library proves only
  the cases stated in §§11(b) and 12(a) (Reef/Two: Two.fano, Two.dual; Reef/Shoal: fano, dual and
  the modular-lattice instance).

**C6. The constants.** The Lean closes its size conditions by growth tactics and transfer. The
design writes out each inequality with its constants, using (S1)–(S3) and naming the clause of
HyperfiniteLengthCategoriesPartII §14 behind each. One table in the README's conventions states
each constant once:
- the scales pebble = QS_5 < locPrice = QS_100 < locTier = QS_509999900 < beach = QS_509999930 <
  wave = QS_509999960 < water = QS_509999990 < ledgerD = QS_510000000;
- grain = 1/Q_509999970 (wave-tiny, not water-tiny) and strip = 1/1000;
- β, cols, short (Part III); extent, Sheet, Reed, wind, flex; rowCap (Part I).

I checked these (report):
- §2(d);
- §3 (both growth clauses);
- the constant C = 1.28·10¹⁴ and the bound |S|ₕ ≤ extent of §4(c);
- the last clause of §4(c);
- §5(b) (both bounds);
- the sizes of §7(a);
- the residue bound of the brake in §8(c);
- Ridge(water, 509999960) in §10 and Ridge(wave, 509999930) in §16(c);
- the constants of §15(a);
- the threshold chain of §14(b) (2s + 9·strip ≤ t, 1/10 − 4·strip ≥ strip);
- the range of the tails in §18(b).

**C7. Titles by mathematics.** Layers and sections take the recommended titles above, or others
named by their mathematics. The library's words may stay as the names of the objects they denote,
but never as titles: Reef, Surf, Smooth, Loud, Ground, Weir, Ridge, arch, brake, Dock, Roll, Silent,
Quiet, Shoal, Pool, Fish, Chime, zoom, winner, contest, prize, rotor, tick, rock, water, wave, beach,
pebble.

**C8. The manuscript is a comparison.** The filed "Difference" paragraphs are comparisons with M2 at
the printed locators of C2: the weak norm (§4), bundling columns (§7), grading at one vertex (§10),
the Serre quotient and the invertibility of two (§§11, 14), the uniform threshold (§16), and the
normalised sector (§18). So is the five-step outline (§20). None is a statement of this roadmap.

**C9. The acceptance test.** See R2. At the pins, `Suggested.lean` states:
- G3, the stop lemma, with §13(a);
- the finite statements of §13(c) on Bool³: bases of forms, braid, and the existence of q with the
  three At conditions, in their finite form;
- the scalar identities behind §2(c), for real u and r:
  - u² ≤ 2(max(u − r, 0)² + max(−u − r, 0)²) + 2r²;
  - max(u − r, 0)² + max(−u − r, 0)² + max(u + r, 0)² + max(r − u, 0)² = 2(u² + r²);
- the laws of n ↦ n^w for natural w ≥ 10 behind §3;
- the finite forms behind §6(a) and §15(b), over finite types: read is balanced, read∘write = id,
  and the averaging identity under splicing.

It uses no sorry'd data and no `set_option`. Produces (§19(b)) and the first half (§20) become
statable when the supplier parts exist with their `Suggested.lean`. Then they are the acceptance
test's headlines, stated against those modules.

**C10. The additions.**
- *A1 → ProjectiveConfigurationTheorems, new §1.4.* §11(b) is its case Sub V. Lean signature:
  ProjectiveConfigurationTheorems' `Suggested.lean` signs its sections (`isCollinear_diagonal_iff`
  for §1.3), so A1 comes with a signature, for instance over a commutative additive group M and a
  set of `AddSubgroup M` closed under ⊓, ⊔ and halving.
- *A2 → ContinuousRankLatticesAndFiltrationsPartIII, new §3.4.*
  - §12(a) is its case: L the legal cut arrays, Γ = R_G, N the elements pebble-small against m.
  - Its Needs line cites §§2.1, 3.2 and 3.3 there, read in Γ through the addition that
    HyperfiniteLengthCategoriesPartIII's brief (C4) files to the Conventions there. A2 does not
    repeat that reading.
  - Lean signature: that roadmap's `Suggested.lean` signs §§3.2 and 3.3(a)–(c), so A2 comes with
    one. It states (V1) and (V2) as hypotheses on val : L → Γ, with Γ a linearly ordered commutative
    additive group. N is an `AddSubgroup Γ` that is order-connected. For the order on Γ/N, Tau Ceti's
    `TauCeti.ConvexSubgroup` and `TauCeti.ConvexSubgroup.quotientLinearOrder` are multiplicative
    and apply through `Multiplicative Γ`.
- *No citation cycles.* Neither addition may cite this family, HyperfiniteLengthCategories, or any
  roadmap that needs these suppliers. Their Checks use standard instances:
  - for A1, 𝔽₂³ and ℤ³ (as filed), and the projective plane over a division ring with 2 ≠ 0;
  - for A2, Γ = ℝ with N = 0, which gives §3.3(a)–(c) without completeness, and ℝ × ℝ ordered
    lexicographically with N = 0 × ℝ.
- *Fallback.* If a supplier does not take an addition, this part states it as an own section with
  the filed route: A1 before §11, A2 before §12. Its consumers then cite it here.

**C11. Direction of supply.**
- Needs lines cite only:
  - earlier sections;
  - Parts I–III;
  - HyperfiniteLengthCategories I–IV and VI;
  - SamplingFromExpandingNets §2(a);
  - ContinuousRankLatticesAndFiltrationsPartIII (with A2 and HyperfiniteLengthCategoriesPartIII's C4);
  - ProjectiveConfigurationTheorems (with A1);
  - Mathlib and Tau Ceti.
- Never Parts V–VI or another consumer. Part VI §4 is named in prose only.
- CATZeroSpaces §1.1 enters through HyperfiniteLengthCategoriesPartVI §13(b), in a Classification
  line.
- The library has id + id injective only on the coarse object (Part I §5(c)), passed to stacks
  (§11(a)). §19(b) is the one place that uses it.

## Final targets

Notation, constants and the suppliers' objects are as filed. **(H)** marks a headline. Locators:
"§k(x)" is the filed section and clause. Library locators are files under
lean/OAI/NumberTheory/EllipticRank/XTR at commit 25d68c0 (C2).

1. **(H) §20, the first half of the extraction theorem.** For scales G, H, a length category C at
   G, an object O of C, a length category E at H and a recipient P on E (Part I §5(a)): if O is
   equipped for P (Part I §5(b)) and O has no port (Part I §5(c)), then Fields(O, P)
   (Part I §7(f)). The route:
   - ledgerD ≤ G and G < H come from equipment;
   - Gossip(O) comes from Part II §15(d) applied to O as a stack of itself (Part I §4(b));
   - Produces(O) comes from §19(b);
   - Writes(O) from Part II §11;
   - Carries(O, P) from Part II §26(c).

   Status T1. Library: Fields (Equipped.fields). Comparison: M2 §13.2 (p. 352), steps (1)–(2) and
   the opening of step (5).
2. **(H) §19(b), Produces.** If ledgerD ≤ G, Gossip(V) (Part II §15(c)) and NoPort(V), then
   Produces(V) (Part I §7(b)). The located cubes are for (ledgerD, locPrice, locTier, LocStep, l),
   with rows Reed and |Reed|ₕ ≤ rowCap (§2(d)). Status T1. Library: Reef/Produce (produces).
3. **§7(b), the bundle theorem.** If ledgerD ≤ G, Gossip(V), NoPort(V), and g is a menu on A
   (A locTier-small, |g|ₕ locTier-moderate), then there are a stack W of V, a board X on W and m
   with Surf(water, g, X, m), Smooth(water, X, m) and Loud(X, m). T1.
4. **§10, the grounding theorem.** From Stack(O, V), Surf(water, f, X, m), Smooth(water, X, m) and
   Loud(X, m), there are a stack W of O, a board Y on W and t with Surf(wave, f, Y, t),
   Smooth(wave, Y, t), Loud(Y, t) and Ground(Y). T1.
5. **§14(c), the pivot theorem.** Let p = (fst, snd, thd) be a pier of A. Assume Surf(wave, f, X, m),
   Smooth(wave, X, m), Ground(X), Loud(X, m), Two(V) and braid ∈ f. Then some i ∈ A and s ⊆ pair with i ∉ s fail
   Quiet(X({i}), X(s)). §14(b) is the contradiction it rests on. T1.
6. **§§16(c), 17(a)–(b), 18(a)–(c).**
   - §16(c): a roll for a mask s and a column i ∉ s.
   - §17(a)–(b): sampling the roll, and a dock on a stack.
   - §18(a)–(c): the reset, and a dock gives a located cube through a grid (Locating).

   T1.
7. **§13(b), the stop lemma** (and its general form G3). Let L be a modular lattice with ⊥ that
   satisfies Fano for all quadruples, and C(w, t) ∈ L antitone in t, for forms w on Bool³. Assume
   (xor) and (ind) as filed. Then C(g, 8/10) ≤ ⊥. T1. Library: Reef/Trio (stop).
8. **§11(a)–(b) and §12(a)–(c).**
   - §11(a)–(b): Two passes to subobjects, quotients and stacks; halving; Fano and its dual in
     Sub V when Two(V).
   - §12(a)–(c): the modular quotient Shoal(V, I, m) with Fano and its dual when Two(V); Pool
     satisfies Fano; the order facts on marks; Quiet.

   T1.
9. **§§1–6, 8–9, 15**, each as filed (T1):
   - §1: the bend identities and the grading bill and averaged loss of shifted bins;
   - §2: the board conditions, with (c), (d);
   - §3: the fast power;
   - §4(a)–(c): the contest and the winner;
   - §5(a)–(c): the zoom;
   - §6(a)–(c): grids and dragged families;
   - §8(a)–(c): the bill, brake and arch;
   - §9(a)–(c): floats and nests;
   - §15(a)–(d): sides, splices, tight sectors, rolls.

**General statements (item 3 of the brief).** The filed statements stay final targets as filed.
- **G1 = addition A1** (final target of ProjectiveConfigurationTheorems, new §1.4, "The lattice form
  of Fano's theorem").
  - *Setting.* M is an abelian group, and L a set of subgroups of M closed under ∩ and +, such that
    2x ∈ S implies x ∈ S for S ∈ L and x ∈ M.
  - *Claim.* For X, A, B, D ∈ L:
    - X ∩ (A + B + D) ⊆ (X + A) ∩ (B + D) + (X + B) ∩ (D + A) + (X + D) ∩ (A + B);
    - (X ∩ A + B ∩ D) ∩ (X ∩ B + D ∩ A) ∩ (X ∩ D + A ∩ B) ⊆ X + A ∩ B ∩ D.
  - *Instances:* the submodules of a module over a ring in which 2 is a unit; the subspaces of a
    left vector space over a division ring with 2 ≠ 0; the subgroups of a finite abelian group of
    odd order.
  - *Checks:* both inclusions fail in 𝔽₂³ and in ℤ³ (filed Check). In a projective plane over a
    division ring with 2 ≠ 0, the first inclusion for four points in general position says what
    §1.3 there gives.
  - §11(b) is the case Sub V.
- **G2 = addition A2** (final target of ContinuousRankLatticesAndFiltrationsPartIII, new §3.4,
  "The quotient of an isotone valuation with values in an ordered abelian group").
  - *Setting.* L is a lattice, Γ a linearly ordered abelian group, N a convex subgroup (N = 0
    allowed), and val : L → Γ satisfies (V1) and (V2). Put rel(a, b) = val(a) − val(a ⊓ b), and
    a ≼ b iff rel(a, b) ∈ N.
  - *Claim.*
    - (i) ≼ is a preorder containing ≤, and ⊔ and ⊓ are monotone for it.
    - (ii) The quotient L_N is a lattice, and q : L → L_N is a surjective lattice homomorphism.
      So every lattice inequality of L holds in L_N, and q carries a least or greatest element to
      one. q(a) ≤ q(b) iff rel(a, b) ∈ N, and q(a) = q(b) iff val(a ⊔ b) − val(a ⊓ b) ∈ N.
    - (iii) val induces v̄ : L_N → Γ/N, strictly increasing with (V1), and L_N is modular.
  - For Γ = ℝ and N = 0 it is §3.3(a)–(c) there without the completeness clause.
  - §12(a) is the case L = legal cut arrays, Γ = R_G, N = the elements pebble-small against m.
- **G3, the stop lemma over any ordered field** (final target here, beside §13(b), statable at the
  pins). Let K be a linearly ordered field, L a modular lattice with ⊥ satisfying Fano for all
  quadruples, and C : (Bool³ → Bool) × K → L antitone in its second argument. Assume:
  - (xor) C(w, t) ≤ C(x, s) ⊔ C(y, s) for every basis (x, y, z), w = x ⊕ y, s ≥ 1/10 and
    t ≥ 2s + 1/20;
  - (ind) C(x, 1/10) ⊓ (C(y, 1/10) ⊔ C(z, 1/10)) ≤ ⊥ for every basis.

  Then C(a ⊕ b ⊕ c, 8/10) ≤ ⊥. The filed §13(b) is the case K = ℝˢ. The filed route uses only
  the three values 1/10, 3/10, 8/10, the ordered-field arithmetic between them, the modular law and
  Fano. I checked it step by step against Reef/Trio (stop).

## Suppliers

**On the board (designs and targets; not yet in the merge order; this part follows all of them).**
I checked every cited section head against the supplier's filed text.
- **ExtractionOfGaussianFlags** (Part I; design #43145): Constants (ledgerD, locPrice, locTier,
  rowCap); §4 with §4(b) (stacks and their closure); §5(b)–(c) (equipment; NoPort, which includes
  id + id injective and dim O = 1); §7(a)–(c), (e), (f) (LocStep, located cubes, Produces, Writes,
  Carries, Fields).
- **ExtractionOfGaussianFlagsPartII** (target #42164): §11 (Writes); §15(c)–(d) (Gossip, and
  gossip passed to stacks); §26(c) (Carries).
- **ExtractionOfGaussianFlagsPartIII** (target #42165):
  - Conventions: β, cols, short; D, E, Γ and the two inequalities;
  - §1, with §1(a): air, Col, Row, vertices;
  - §4: ren; §8: files; §9: masks; §10: the mean-square inequalities; §11: the deck;
  - §15(a): moving blocks; §16(a): freezing a sample on a stack;
  - §17, with §17(c): cubes, focused and local permutations, μ, raw cubes, and the raw cube theorem.
- **HyperfiniteLengthCategories** (#42849): internal types, ★, transfer, testable types, legal
  families.
- **HyperfiniteLengthCategoriesPartII** (#42868): §1 (≼_g, ≺_g); §2 with §2(d) (scales; moderate
  and tiny); §6 with §6(a)–(b) (R_G, res, val); §7(d) (small types); §8 (maxima); §12 (averages and
  residue sums); §14(b)–(d) (Qbits_i, Q_i, QS_i, Slack_i, SlackS_i, idx).
- **HyperfiniteLengthCategoriesPartIII** (#42875): §§7–9 (Sub, dim, leakage, written lk here, with
  §8(a)–(b), §9(b)–(c)); §§13–14 (injective and surjective maps, with §13(a); quotients, with
  §14(a)–(b)); §§15–17 (products Π).
- **HyperfiniteLengthCategoriesPartIV** (#42876): §§2–4 (flags, cuts, within, +, shift, scale,
  clamp); §5 (levelwise comparison); §6 (lifts); §7 (d₁); §9 (joint frames); §10 with §10(c)–(d)
  (moment, pair, frame formulas).
- **HyperfiniteLengthCategoriesPartVI** (#42895): §5(d); §7(a); §10(a)–(b); §11; §13(a)–(e); §14(a)–(d);
  §15(a)–(d); §16(a), (c). Its triage lists this part with these ids. §16 holds bins at G with
  ht, err, center, line, part and trim. §15(d) is the loss bound that §1(c) averages.
- **SamplingFromExpandingNets** (#42916): §2(a), balanced maps.

**In the merge order.**
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443; `merge-order/ORDER.txt`
  line 7). I read §§2.1, 3.2 and 3.3 at the head of #7443. They are ℝ-valued, with §3.3 the
  separation quotient (N = 0). The overlap tool reports no other pull request changing it and no
  dropped ids.
  - *Γ-reading:* HyperfiniteLengthCategoriesPartIII's C4 (§§2.1, 2.2, 2.3, 3.1(a)–(b), 3.2 in Γ).
  - *Addition A2* (C10).

**On main.**
- **ProjectiveConfigurationTheorems**: §1.3 (Fano's theorem on diagonal points,
  `isCollinear_diagonal_iff`), for the Classification of §11 and the Check of A1. *Addition A1*
  (C10).
- **CATZeroSpaces** §1.1 (the CN inequality), through HyperfiniteLengthCategoriesPartVI §13(b), in
  the Classification of §1.

**Additions** (searches in the report).
- **A1. To ProjectiveConfigurationTheorems, new §1.4, "The lattice form of Fano's theorem"** (G1).
  The whole statement is the addition. I searched:
  - every roadmap README on main and at the heads of the open pull requests, for Fano together with
    a lattice, Arguesian or Desarguesian lattices, subgroup and submodule lattices, and halving;
  - Mathlib and Tau Ceti, for `Fano` (Tau Ceti has only the minimax Fano method and bibliography
    entries).

  None states a Fano-type lattice inequality. ProjectiveConfigurationTheorems §1.3 is the incidence
  theorem on diagonal points. I checked the filed route and both counterexamples (report). Halving
  is used only in the right-hand side, which lies in L by closure.
- **A2. To ContinuousRankLatticesAndFiltrationsPartIII, new §3.4, "The quotient of an isotone
  valuation with values in an ordered abelian group"** (G2). The case Γ = ℝ, N = 0 is §3.3(a)–(c)
  there, and the Γ-reading of §§2.1, 3.2 is HyperfiniteLengthCategoriesPartIII's C4. A2 cites both
  and states the rest:
  - the quotient by a convex N;
  - the criteria of (ii);
  - v̄ with values in Γ/N, and its strict increase;
  - modularity.

  The search covered the roadmaps (isotone valuation, convex subgroup, quotient lattice, lattice
  congruence), the board packages (ObstructionToMixing's packing inequality is different;
  ValuationsOfOrderedFields uses convex subgroups of value groups of fields, not lattice
  quotients), and Mathlib and Tau Ceti (`TauCeti.ConvexSubgroup` and its quotient order, used by
  the route; no lattice quotient by a valuation). I checked the filed route clause by clause
  (report).

**Mathlib and Tau Ceti names the routes cite** (each checked at the pin):
- `Equiv.Perm.extendDomain` (§6(a));
- `IsModularLattice` with `IsModularLattice.sup_inf_le_assoc_of_le` (§13(a));
- the `OrderDual` instance of `IsModularLattice` (§12(a));
- the `IsModularLattice` instances on `Submodule R M` and on the additive subgroups of a commutative
  group (`Mathlib/Algebra/Group/Subgroup/Order.lean`, to_additive), for A1's instances;
- `TauCeti.ConvexSubgroup`, `TauCeti.ConvexSubgroup.quotientLinearOrder` and
  `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid` (A2, through `Multiplicative`).

Mathlib has no `IsModularLattice` instance for products. The design proves that the product of two
modular lattices is modular (Pool, §12(a)) in one line, or cites a Tau Ceti lemma if one exists by
then.

## Consumers

- **ExtractionOfGaussianFlagsPartVI** (#42168): §1(b)–(c) (bill_g, loss_g and their bounds, in its
  §4) and §20 (composed with its §16(c) in its §17).
- **ExtractionOfGaussianFlagsPartV** (#42167): the quotient of §12, through A2.
- **VerticalFluxReduction** (#42191): the quotient of §12, through A2.
- **ExtractionOfGaussianFlags** Parts I–III: prose references to §§19(b), 20.
- **Through Part VI §17** (the extraction theorem, Part I §8): VerticalFluxReduction I–III and
  RestrictionToSynchronizedIntervals VIII. The filing names the end goals: ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing and TateShafarevichFiniteness.
- **Through A1 and A2:** any later user of lattices of subgroups closed under halving, or of
  valuation quotients of lattices with values in ordered groups.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition (M2) | Theorem 13.5 (p. 350); §13.2 (p. 352); §13.2.5 (pp. 361–365) with the paragraphs of C2; Definition 13.11 (p. 361); Definition 13.13 (p. 365) | openai/math at commit 25d68c0, `paper.pdf`; the authors' repository, Apache-2.0; `author-page`, certified |
| OAI26lib | OpenAI, formal library accompanying the preprints, `lean/OAI` | the files of the filed Sources line, by declaration (C2) | same repository and commit; `author-page`, certified |

These are the keys of Part I's manifest, and they are reused. The manuscript is machine-written and
not refereed. The library is read as text; nothing was built. No book or paper is cited, as filed.
The standard facts of A1 and A2 need no further source. No text is missing, so
`needs-references.toml` is not written.

## Risks

- **R1. Foundations far above the library.** Every object rests on parts that are not yet written:
  - HyperfiniteLengthCategories I–IV and VI (open designs);
  - SamplingFromExpandingNets (open design);
  - Parts I–III of this family (Part I an open design; Parts II and III targets with no triage
    file yet).

  None is in the merge order. The design can be written now against their filed numbers, but this
  part merges only after them. If a supplier renumbers, the design follows that supplier's table
  from filed ids to its sections.
- **R2. The acceptance test.** Length categories, flags, R_G, legality, sectors and bins are in
  neither pinned library. At the pins, `Suggested.lean` can state G3 and the standard-level forms of
  C9. The two headlines (§§19(b), 20) are recorded as not statable until their suppliers exist, as
  Part I's brief records its own.
- **R3. Additions.**
  - A1 goes to a roadmap on main by another author. A2 goes to an open pull request and depends on
    HyperfiniteLengthCategoriesPartIII's C4 Γ-reading being taken.
  - If either is refused, C10's fallback applies. Part V and VerticalFluxReduction I then cite
    this part's section.
  - Neither addition blocks the design.
- **R4. Unrefereed source.** Everything rests on a machine-written manuscript and library. I checked
  by hand:
  - the Lean of the first half, the stop lemma, the doubling and Fano proofs, and the declaration
    lists of Pay, Contest, Bundle, Drop, Chime, Produce, Locate and Shoal;
  - the routes of A1, A2 and §13(b);
  - the constants of C6.

  I found no mathematical error. The other routes are long, and the design rechecks them as it
  writes each inequality out.
- **R5. Notation load.** Twenty sections, about forty named objects, and heavy reuse of words and
  letters (C4). A README that keeps the filed letters unchanged will be unreadable. The notation
  table of C4 is part of the design, not a nicety.
- **R6. Size.** Layers 2–5 are one long proof whose constants the Lean hides. The design writes each
  comparison out (C6), which will make the README long. Splitting into further parts is not
  needed: the filed section ids are fixed (C1).
