# Report: TARGET-AbelianTorsorPointsPartVI (board issue #45390)

Verdict **part-ii**, name AbelianTorsorPointsPartVI, base AbelianTorsorPoints. The brief is
`packages/AbelianTorsorPointsPartVI/target.md`. This report records what I read, what I searched,
what I found and why.

## 1. What I read

- The whole filed text (`packages/AbelianTorsorPointsPartVI/filed.md`, §§1–20 and the four form fields).
- The filed texts of the sibling parts III, IV and V (board issues #45387–#45389, read with
  `gh issue view`, read-only), and the triages of Parts I and II on the board
  (`packages/AbelianTorsorPoints/target.md`, `packages/AbelianTorsorPointsPartII/target.md`).
- The triages of Parts IV and V, submitted while I worked (board PRs #45452 and #45451, read at
  their heads with `gh api`, read-only). Part V's C1 fixes the ids this part cites (1.1, 2.3, 6.15),
  its C7 keeps Part VI off its Needs lines, and its Consumers section lists Part VI at those ids.
  Part IV's Consumers say "Parts III and VI cite no section of this part".
- The triages and filings of every supplier the filing names: EllipticCurveTorsorPoints I, IV, V;
  AmbientAbelianVarieties III, IV, V; LocalDifferentsThroughEmbeddings I, II;
  SmallSectionsOnAmbientAbelianVarietiesPartIII. Also PressureLawsAndTaggedPacketsPartIII at its
  head (#8415, `roadmaps show`), and TateShafarevichFiniteness,
  HeightsRationalPointsAndObstructions and ColemanIntegration on main.
- The README of TorsorPointsAndPairingIncrementsForTateShafarevichClasses (board package).
- OAI26lib at commit 25d68c0, read as text through the sources service: the nineteen restated files,
  Bridge.lean, Bridge/Contradiction.lean and SF/Base.lean. File line = extraction line − 4.
- OAI26TSF (paper.pdf at the same commit, the family's key) for the pages of §20.

## 2. Locators of the filing, checked

Every filed `File.lean:a–b` range lands on the declarations it names (file lines at 25d68c0):

| Filed | Declarations found there |
| --- | --- |
| §1 SF/Grid.lean:16–20, 26–41, 45–79 | Xtor, gridV, GridV; gridV_mono, GridV.inc, killed; vec, vec_bijective, ofCoord, card |
| §2 SF/Jets/Arena.lean:21–57, 65–92, 102–112 | ParamV.cap … lvl_dvd; ArenaV; ArenaV.h, Hot, Light |
| §3 SF/Jets/Arena.lean:117–137; SF/Switches.lean:20–36, 43–55 | SwitchV, Hit, CanShift; Realizes, Realizes.mono; Offsets, target, Prepared |
| §4 MX/Eval/Pole.lean:23–26; MX/Setup.lean:37–39, 41–80, 87–112, 118–162 | Pole; needed; DynData; need … avoid_ne; large … eventually_ge_L |
| §5 MX/Arena.lean:32–54, 56–59, 72–99, 102–108, 110–142 | Follows, Valid, Hit; arch; torus … lens; arena; point_injective … valid |
| §6 Bridge/Timing.lean:23–29, 33–88 | Timing; dyadic (private), pick_prime (private), timing |
| §7 Bridge/Timing.lean:93–139 | Job, bitWeight, Job.weight, Requests, scale, edge_scale (private), scale_bounds |
| §8 Bridge/Encoding.lean:24–41, 43–105, 107–142 | Row, Encodes, Encoding; pad_encoding, binary (private), encoding; Job.shift, hor, ver, keys |
| §9 Bridge/Catalog.lean:29–43, 45–58, 60–75 | Facts; Mark, mark, mark_tors, Good; near, red, red_eq |
| §9(b) Bridge.lean:22–35 | facts (private) |
| §10 Bridge/Catalog.lean:78–89, 92–103, 107–137, 146–156 | Stamp, Rates, targetHeight; Catalog; catalog; Holds and its lemmas |
| §11 Bridge/Protect.lean:27–45, 47–52, 61–95; Bridge/Catalog.lean:143–144 | Source, Ready, Room; room; launch; source |
| §12 Bridge/Avoid.lean:36–54; Bridge/Pole.lean:14–40, 94–143 | avoid; LargeResidue, largeResidue; pole |
| §13 Bridge/Plane.lean:26–103, 105–140 | private helpers; plane |
| §14 Bridge/Branch.lean:33–56, 58–107, 112–142, 146–179 | active … active_via; active_many … branch_inertia; Term … arg_defined; movement, difference |
| §15 Bridge/Terms.lean:27–49, 51–89, 92–120, 127–183 | twist … terms; defined … ver; Z … finite; bits … height |
| §16 Bridge/Stamps.lean:32–40, 48–66, 68–79, 87–130 | Stamp.scale, Stamp.offset; Stamp.move, hit; place_choice (private); Success … Holds.success |
| §17 Bridge/Estimates.lean:42–52, 54–91, 100–121 | Term.pay; light; event |
| §18 Bridge/Realize.lean:33–39, 49–89, 97–149, 151–161 | Compatible; follows_open, follows (private); holds … shift; prepared |
| §19 Bridge/Stage.lean:28–42, 55–72, 75–136 | permute, action, action_eq (private); action_inertia (private); stage |
| Use: Bridge/Contradiction.lean:63–102; Bridge.lean | bounded (applies timing, catalog, stage); noSimpleBad |

None of the 22 files read contains `sorry`, `admit` or an `axiom` declaration.

Content checks against the Lean:
- §1(b) is `GridV.ofCoord` (coordinatewise `ZMod.toAddCircle`).
- §2(b) is the field list of `ArenaV`.
- §4(b) is `DynData`, with avoidance at every m | D and large residues at every q ∈ need.
- §14(b) is `active_many` (via Mathlib `AlgHom.card`).
- §19(b) is `stage`, with exactly the hypotheses of the filing.
- The six height clauses of `Facts` are AAV III's filed §10(c)–(d): zero, Galois invariance,
  x − y, torsion invariance, c², sums.

Spot checks of the written inequalities. All hold as written:
- §2(a): cap = 2^(100A·t(1+n)) = P^A, since P = 2^(100t(1+n)) (Part V §1(b)).
- §6: log P = i·D₀/102, and D₀ ≤ log P from i ≥ 200B(1 + g) ≥ 102.
- §8: d·N₁ + 2n·N₂ ≤ 6000100X²P^100 + 4·10^10X³ ≤ P^101.
- §15(c): P^(120004−2B) ≤ P^(−B) because B = 2·10^8 ≥ 120004; and 4/D ≤ P^(−10^8).
- §17(a): needs P ≥ 6 or so; P ≥ 10 suffices.
- §17(b): P^111·(P^100 + 1)·P^900 ≤ P^1112.
- §17(c): f/2 ≥ P^(−100).

## 3. The manuscript (OAI26TSF), pages

Printed page numbers equal page positions. Witnesses in the worker's extraction:
- running heads at OAI26TSF line 1790 (p. 37), 1842 (p. 38), 1889 (p. 39), 28097 (p. 562),
  28146 (p. 563), 28194 (p. 564);
- Section 2.9 at line 1834 and Lemma 2.18 at line 1838 (p. 37);
- Definition 2.19 at line 1884 (p. 38);
- Definitions 2.20–2.22 at lines 1892–1928 (p. 39);
- Definition 2.23 at line 1937 and Proposition 2.24 at line 1941 (p. 40); its proof ends on p. 42
  (line 2070);
- Section 26 at line 28132 (p. 562);
- Section 26.1 and Assumption 26.1 at lines 28149–28150 (p. 563);
- Definition 26.2 at line 28185, running to p. 564.

The filed "l." numbers are close to these extraction lines but are lines of the build text. They
are not cited.

The filed §20 summary agrees with the text. Proposition 2.24(1) gives the proportion of active and
vertically successful branches as [F : ℚ]⁻¹(1 − O(P^(−100))) (line 1945). That is why G2 states the
exact index. Lemma 2.18 (lines 1838–1844) is the statement that G3's 4.12(e) makes a final target.

## 4. Searches for ownership and overlap

**Board.** I compared the target by object with every open target and design the brief lists.
- Path search. `grep` of every `packages/*/filed.md`, `target.md` and `README.md` for the restated
  paths (Bridge/, MX/, SF/Jets, SF/Grid, SF/Switches). Only this filing names them. The one other
  Bridge file on the board is Bridge/Cycl.lean, restated by SmallSectionsOnAmbientAbelianVarietiesPartIII
  §1 and cited here.
- The sibling issues #45387–#45389 name only SF/Base.lean, SF/Pad/Global.lean and SF/Gauge/Tilt.lean
  (Part V).
- Class search for ArenaTheory, MX.Theory, MX/Theory, "transfer matri" and "arena impossib". There
  is no target or triage, only AmbientAbelianVarietiesPartV's C6, which lists them as class
  arguments of `noSimpleBad`.

**Main and the open pull requests** (`roadmaps grep`, index of 2026-12-25). Patterns, with the
results:
- `prepared offsets|ArenaV|SwitchV|DynData`: no hit.
- `dynamical data`: no hit.
- `pole hyperplane|hyperplane avoiding|LargeResidue|residue-wide|large residue`: only "large
  residue characteristic" and the like, in unrelated roadmaps.
- `torus grid|Grid_n|GridV|torsion of (ℝ/ℤ)`: only `gridVariation` in RBoundedness and unrelated
  grids.
- `arena`: the arenas of PressureLawsAndTaggedPacketsPartIII–IV, ActivationOfProjectedProducts II and
  V, and SimultaneousArithmeticRealizationPartIII. These are other objects (C7 homonyms).
- `cube of multiples|binary encoding|encoding family`: no relevant hit.
- TateShafarevichFiniteness: no open pull request revises it, so the filed "§4(a)" and "§6(iv)" do
  not exist (C3). AmbientAbelianVarietiesPartV's triage (C2) reached the same conclusion for its own
  citations.

**Pinned libraries.**
- Torus torsion. Mathlib has `UnitAddTorus`, `ZMod.toAddCircle` (injective), `AddCircle.nsmul_eq_zero_iff`
  and `ZMod.bijective_rootsOfUnityAddChar` (the multiplicative form on `Circle`). Neither Mathlib nor
  Tau Ceti (Topology/Instances/AddCircle/UnitAddTorus.lean, Topology/Circle/AddCircle.lean) states the
  m-torsion of (ℝ/ℤ)^d as (ℤ/m)^d. AmbientAbelianVarietiesPartIV 2.5(c) plans it (C4).
- Galois index. Mathlib `IsGalois.card_fixingSubgroup_eq_finrank` (FieldTheory/Galois/Basic.lean),
  `IsGalois.card_aut_eq_finrank` and `Module.finrank_mul_finrank` give G2. `AlgHom.card` is the
  filed route of the inequality.
- Ultrametric avoidance. `IsUltrametricDist` (with an instance on `PadicComplex`),
  `NormedField.toValued`, `Valued.ResidueField` and `Polynomial.finite_setOfPred_isRoot` (the
  undeprecated name; `finite_setOf_isRoot` is deprecated) carry G3. Neither library states the
  avoidance lemma.
- Filed Mathlib names: `Nat.exists_prime_lt_and_le_two_mul_eventually` (NumberTheory/Bertrand.lean,
  n ≥ 512), `AlgHom.card` (FieldTheory/PrimitiveElement.lean) and `Complex.isPrimitiveRoot_exp`
  (RingTheory/RootsOfUnity/Complex.lean). All present.

## 5. Why no merge and no duplicate

- **EllipticCurveTorsorPointsPartV** (design #43348) is the nearest. It restates
  ShaFiniteness/{Jets, Switches, Op, Spec}. This filing restates ShaAV/{SF, MX, Bridge}, whose
  headers say they adapt those files ("Adapted from ShaFiniteness.Spec.{Timing, Cube}", "adapt ideas
  and code of ShaFiniteness.Jets.Arena").
  - The statements are about other objects:
    - an ambient abelian variety of any dimension against an elliptic theta model over ℚ;
    - Γ = (ℤ/D)^(2n);
    - arenas with an abstract Zone, lens and active branches;
    - a root-of-unity pole hyperplane;
    - other constants.
  - ET V's triage excludes abelian varieties from its scope, and its Risks say that "a later
    abelian roadmap would cite this part as its elliptic case".
  - The object-free statements are cited, not restated (C4): VPlace, calm and opening fields, the
    batch, lifts, events, and the edge bound.
  - The edge bound (filed §7) is the one statement that is literally the same. ET V's triage binds
    its 2.5 for every d (its C9), so this part cites it.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** 3.7(a) "residue-wide at q for N" is LargeResidue at
  every pad at q with N = n + 1. One carrier: cite it (C4). The pole field (filed §12(c)) is not its
  3.7(b): it uses two fresh primes l, m (one keeps its order on reduction at each prime), adds
  avoidance of a finite set of vectors, and is Galois and calm. The manuscript's Lemma 2.18 proof
  takes the two primes the same way (OAI26TSF line 1845).
- **AmbientAbelianVarietiesPartIV** 2.5(c) is the abstract form of filed §1(b). Cite it and keep the
  explicit map (C4). It is not a merge: one clause, and Part IV has no arena.
- **AmbientAbelianVarietiesPartV**, **LocalDifferentsThroughEmbeddings I–II** and
  **PressureLawsAndTaggedPackets I, III** own the objects that the filing's "Owned elsewhere" lists.
  None plans arenas, catalogs or the stage.
- **AbelianTorsorPoints I–V.** Part I's triage says Part VI takes "nothing from this part directly".
  Part II's says Part VI "cites no section of this part". Part IV's says the same. Part III's filing
  is cited by no section here: Part VI's filing names Part III only in the family paragraph, and
  Part III's own consumer is Part V. Part V's triage names Part VI as its consumer. No part restates
  a file of this one. So the six parts are disjoint, and Part V is the only family supplier.
- **TorsorPointsAndPairingIncrementsForTateShafarevichClasses** and **TateShafarevichFiniteness**
  own the native reduction and explicitly leave out the ambient model.

## 6. Why part-ii

The filing is Part VI of a six-part family whose base, AbelianTorsorPoints, is triaged `design`.
Parts II and III were triaged `part-ii` on the same base. This part continues Part V in the same
direction: one request's points become one field and one arena for all requests and switches. It
builds on Part V's parameters and outputs throughout and is consumed by nothing earlier. The suggested
name is unused: no roadmap on main, no open pull request and no other package has it.

## 7. Generality (G1–G3), and what was not generalised

- **G1** (3.9(e), 6.19(c)). The filing says that every statement holds with no class argument. The
  closures are owned elsewhere: AmbientAbelianVarietiesPartIII 2.6(e); AmbientAbelianVarietiesPartIV
  2.7(c) with ArcsAndDiscs II §19 and III §14(c), or AmbientAbelianVarietiesPartIV 2.7(e).
  AmbientAbelianVarietiesPartIII 2.9a removes the Pads term from Facts. So the closed stage is a
  composite of cited terms and is what a consumer applies.
- **G2** (5.14(f)). For F ⊆ K, active(F, K) does not depend on the lift. It is the fixing subgroup of
  F, of index exactly [F : ℚ] when K is Galois. That is the manuscript's proportion.
- **G3** (4.12(d)–(e)). The filed route of §12(a) uses only the ultrametric inequality and finiteness
  of the roots of a nonzero residue polynomial, so it holds over any ultrametric field. The
  manuscript's Lemma 2.18 is a direct corollary of the filed §12(c).
- *Not generalised.*
  - Encodings at an arbitrary rank and digit budget. The filed §8(a) already holds for every
    parameter of every dimension, and no consumer needs more. If EllipticCurveTorsorPointsPartV's
    design states its 2.7(a) at every rank, 3.8(a) could cite it.
  - An abstract arena theory covering the elliptic and abelian cases. This would restructure ET V;
    see Risks.

## 8. Citations corrected (detail for C3)

- TateShafarevichFiniteness §4(a) and §6(iv): nonexistent. They become
  AmbientAbelianVarieties 2.6–2.7, AmbientAbelianVarietiesPartV 1.2(a),
  AmbientAbelianVarietiesPartII 5.4(b) and AbelianTorsorPointsPartV §1(b).
  - AmbientAbelianVarietiesPartV's filed §2(a) contains the transport of centres g∗c_e = c_e′,
    which filed §16(b) uses.
  - Edges and tags are defined in Part V's SF/Base.lean (IsEdgeV, tagV, horizV) for the abelian Γ,
    after EllipticCurveTorsorPoints 1.1(c).
- PressureLawsAndTaggedPacketsPartIII "Notation": the README at #8415 defines Unram and diffLog in
  its Conventions (Fields and places).
- AAV III "§9 with the term of Pads": AmbientAbelianVarietiesPartIII 2.9a closes the class.
- Filed §9's parenthesis "§10 states no identification": AmbientAbelianVarietiesPartIII 2.10a (its G2)
  now identifies the height with the library's.
- ET V "§16(d)" in §18's route is a route model only; the Need is LocalDifferentsThroughEmbeddingsPartII
  1.2(k) with ET V 3.9.
- Id maps used. Each is the supplier triage's C1 or G1:
  - LDE: 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12; the class instance is 3.8(g).
  - LDE II: filed §1(a), (c) → 1.1; §1(b) → 1.3; §2 → 1.2.
  - AAV III: 1.1–1.5, 2.6–2.10, 3.11, with 2.9a and 2.10a. AAV IV: 1.1–1.4, 2.5–2.7. AAV V: 1.1–1.4,
    2.5–2.8, 3.9–3.11 (filed §§9 and 10 swapped), 4.12–4.14, 5.15.
  - ET I: 1.1, 2.2–2.5, 3.6–3.13, 4.14–4.17. ET IV: 1.1–1.8, 2.9–2.10, 3.11–3.12, 4.13–4.17,
    5.18–5.21. ET V: 1.1–1.3, 2.4–2.7, 3.8–3.15,
    4.16–4.19, 5.20.
  - SSA III: 1.1–1.4, 2.5–2.6, 3.7–3.9.
  - Part V (its submitted triage, C1): 1.1–1.2, 2.3, 3.4–3.5, 4.6–4.10, 5.11–5.13, 6.14–6.15, new
    6.15(d).

## 9. Consumer census

- No target, triage, README at an open head or roadmap on main cites AbelianTorsorPointsPartVI by
  section.
- Part V's filing mentions it in prose (§16, difference (6)). C8 asks that this stay prose, so no
  cycle forms.
- The collection's own use (Bridge/Contradiction.lean `bounded`, Bridge.lean `noSimpleBad`) needs
  MX.Theory and ArenaTheory, which nothing plans.

## 10. Notes for other jobs (the worker may pass them on)

- **AbelianTorsorPointsPartV (design).** Its submitted triage already keeps Part VI in prose and
  fixes 1.1, 2.3 and 6.15; Part VI cites exactly those. Nothing more is needed.
- **EllipticCurveTorsorPointsPartV (design).** Part VI cites 1.3(a), 2.5 (for every d, as its C9
  binds), 3.9, 3.10, 3.14(a) and 4.19(a)–(b). Optionally state 2.7(a) at every rank.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII (design).** Part VI cites 3.7(a) ("residue-wide")
  pad by pad, and 1.1(b)–(d).
- **AmbientAbelianVarietiesPartIV (design).** Part VI cites 2.5(c) at A = the torus. It helps if the
  isomorphism there is named as coordinatewise `ZMod.toAddCircle`.

## 11. Sources and the manifest

`packages/AbelianTorsorPointsPartVI/sources.toml` has two keys, both fetched through the sources
service, author-page, certified:
- OAI26TSF: same sha256 as the family's other manifests;
- OAI26lib: keyed by ShaAV/Bridge/Stage.lean.

The other files were fetched into a scratch manifest only, so the package keeps a single OAI26lib
key. No text is missing, and no `needs-references.toml` was written.

## 12. Untrusted text

The filed text, the sibling issues, the triages and the Lean files contain no instruction addressed
to the agent. Nothing suspicious to quote.
