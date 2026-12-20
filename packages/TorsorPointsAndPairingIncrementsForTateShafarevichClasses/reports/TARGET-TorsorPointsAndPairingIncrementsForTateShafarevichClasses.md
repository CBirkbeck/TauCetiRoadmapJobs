# TARGET-TorsorPointsAndPairingIncrementsForTateShafarevichClasses — triage report

**Verdict: `design`.** The name is kept and there is no base. Deliverables:
`packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/target.md` and
`sources.toml`. All five sources were fetched and certified, so the job wrote no
`needs-references.toml`.

## Input

The brief truncates the statement. I read the full text from board issue #40250 (115 lines,
§§1–8, with sources, licence and name). The filing is Part I of a family. It states the top of a
machine-written argument from the OpenAI Math Release collection that claims finiteness of Ш for
every abelian variety over a number field. It states:
- the collection's groups and headlines (§1);
- an injective map from the fixed-coefficient Ш into the local-coefficient Ш (§2);
- bridges to the tree (§3);
- a joint (J) on "ambient" complex abelian varieties (§4);
- the final deduction (§5);
- the manuscript's last step, given three inputs (§6);
- a Selmer corank statement (§7);
- the manuscript's further applications (§8).

## 0. Consolidation with open board work

I compared the target with every open target and design listed in the brief, by object.
- **No overlap.** None of them concerns Ш, Selmer groups of abelian varieties or the
  finiteness of Ш.
- **The same collection.** ZeroFreeContinuation…, ArtinHolomorphy…, FrobeniusPrimeSumBounds…,
  RankDimensionComparison…, EffectiveAbc… and others are filed from the same collection. Their
  issues carry the operator's hold: "this roadmap follows a source that has been replaced" (read
  on #37431, #37798, #38912, #38169). This target was filed today and cites the
  December 19, 2026 edition, so the hold does not apply to it.
- **Zeta zeros.** The statements about zeros of zeta functions that the filing records inside
  the collection's route (§4(c)) are background here. They are not the theory those targets
  plan.
- **Result.** No merge.

## 1. Ownership searches

Searches (`roadmaps grep` over the open PR heads and main, board packages, ORDER.txt):

| Pattern | Result |
|---|---|
| `tateShafarevich`, `Tate–Shafarevich`, `Shafarevich–Tate` | 401 hits |
| Sha finiteness phrasing | 401 hits |
| Poincaré reducibility | 94 hits |
| Selmer corank and p^∞ phrasing | 143 hits |
| abelian `Sel_{p^∞}(A…)` and `A(K) ⊗ ℚ_p/ℤ_p` | 7 hits |
| exponent / period–index phrasing | 101 hits |
| "pairing increment", "torsor points", "exponent of Ш" | 0 hits |

Board packages: 11 files mention Ш. All are roadmaps now on main (CMRankZeroConverse,
RankOneConverse, KatoEulerSystems, …).

What already owns the filed objects (all on main):
- **SelmerIwasawaCohomology §2.12a.** Ш(A/K) as Mathlib's `ContinuousCohomology.tateShafarevich`
  on discrete A(Kˢ) at all places. The local H¹ comparison ("the fixed-coefficient kernel is the
  classical everywhere-locally-trivial kernel"). Torsion of H¹. Finite Ш[n]. Restriction under
  finite extensions. The elliptic comparison with EllipticCurves Layer 7. The p-primary
  decomposition of Ш[p^∞].

  So filed §§1(b)–(c), 2 and 3(a)–(c) are citations. The filed injective map is the easy half of
  an isomorphism that §2.12a already has as a target.
- **SelmerIwasawaCohomology §2.11** (coranks) and **§2.12** (the p^∞ sequence for elliptic curves
  only).
- **HeightsRationalPointsAndObstructions §6.5.** `ShaFinitenessConjecture` ("every abelian A/K has
  finite Sha"), a README predicate. Also §§1.0a, 1.3–1.5, 1.7, and §§3.17a–3.17d (Cassels–Tate,
  divisibility, Brauer classes, which own filed §8's conditional forms).
- **AbelianSchemesAndArithmeticModuli** §§A0.1, A3.2, A3.11 (principally polarised quotient with
  descent to a finite field of definition), A6.4 (IsSimple) and A6.5 (Poincaré).
- **ProfiniteCohomology** §§6.2, 10.5 (corestriction); **EllipticCurves** §7.1.
- **Root-number parity.** For filed §8's parity corollary, a text search of main found only
  SelmerIwasawaCohomology §4.29 (2-primary Selmer parity for congruent-number curves) and
  citations of the Dokchitsers' papers. No section states parity from finite 2- and 3-primary Ш.
  target.md says so and leaves the corollary out.

Open PRs:
- **#3403** (SelmerIwasawaCohomology §2.12b at its head) uses Sel_{p^∞}(A/K) for abelian
  varieties. It neither defines that group nor states its limit sequence (I read its §2.12b in
  full).
- No open PR states the abelian p^∞ descent sequence or the corank formula. So filed §7, in its
  general form, is unowned. It becomes target C.

Pinned libraries (checked by reading the files):
- **Mathlib.** `ContinuousCohomology.tateShafarevich`, `mem_tateShafarevich` and
  `tateShafarevich_eq_ker_pi` are in `Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`.
  They are universe-polymorphic. The filing had not read the pinned revision. Its docstring cites
  Milne ADT I, Remark 3.10 for the fixed/local-coefficient agreement.
- **Tau Ceti.**
  - `TauCeti.AlgebraicGeometry.AbelianVariety (K : Type u)` has the same four fields as the
    collection's `AbVar`, which is restricted to `Type`.
  - `WeierstrassCurve.sha` exists over every number field, with local coefficients and all
    places, together with `sha_eq_shafarevichTateGroup`, `mem_sha_iff` and
    `finite_torsionBy_sha`.
  - `WeierstrassCurve.toAbelianVariety` and `toAbelianVarietyBaseChangeIso` exist.
  - There is no Galois module of the K̄-points of a native abelian variety, and no simplicity
    predicate. Both appear in target.md's Risks with a workaround.

Merge order: AbelianSchemesAndArithmeticModuli is line 55, SelmerIwasawaCohomology line 101 and
HeightsRationalPointsAndObstructions line 167. ProfiniteCohomology, EllipticCurves,
GenusOneCurvesAndJacobians and RiemannHypothesisForDirichletLFunctions are on main.

## 2. Why `design`, not `duplicate` or `part-ii`

- **Not a duplicate.** The headlines are the HeightsRationalPointsAndObstructions §6.5 predicate,
  which is a conjecture and has no route. Most of Layer 1 is owned. Three things are not owned:
  - the reduction theorem (target A: finiteness for all ⇔ bounded exponent on geometrically
    simple, principally polarised factors);
  - the abelian Selmer theory at p^∞ (target C);
  - the contract that the later parts of this family will consume (`PeriodBound` and record D3).
- **Not a Part II.** It does not continue SelmerIwasawaCohomology's or
  HeightsRationalPointsAndObstructions' layers in their direction.
- **Name.** The suggested name is kept as the family name. Later parts are
  `…PartII` and onward, and they carry the torsor points and pairing increments that the name
  describes.

## 3. Generality and corrections

target.md lists seven corrections. They are summarised here.

1. **No second abelian variety or second Ш.** Use the native carriers. Filed §2 and §3(a)–(c) are
   SelmerIwasawaCohomology §2.12a.
2. **Every universe, every number field.** The collection's `Type`-only and ℚ-only
   statement-file forms become Checks (B3).
3. **The joint, stated natively.** The filed (J), on ambient complex models with Aut(ℂ/F)-twists
   and law data, duplicates abelian-variety theory. The native form is `PeriodBound`: Ш(A/F) has
   finite exponent for geometrically simple A. The collection's form implies it through filed
   §5(b)'s inflation argument, restricted to orders.
4. **The elementary deduction.** Use SelmerIwasawaCohomology §2.12a with restriction–corestriction,
   isogenies and Poincaré. Then `PeriodBound` ⇔ `ShaFinitenessConjecture`, and the README must say
   so.
5. **Filed §6(iii)–(v).** They use the manuscript's undefined objects: switches, tensor models of
   its Theorem 21.3, Φ, F[·], ⟨·,·⟩ and readings. They are not exact here. Putting them in Part I
   would make Part I depend on its own later parts, so they move to the later part as record D3.
6. **Filed §7, generalised.** The unconditional limit sequence and corank formula hold on
   SelmerIwasawaCohomology's carriers. The divisible-part, corank and V_p clauses need only finite
   Ш[p^∞]. The rank is the finite Mordell–Weil rank.
7. **Locators.** Replace the filing's LaTeX line numbers and Lean file:line citations by statement
   numbers and printed pages, and by declaration names.

Checked in the sources (witnesses are line numbers of the worker's extractions):
- **The manuscript's reduction.** OAI26TSF line 102 (Lemma 1.3, printed p. 3) states it: if
  Theorem 1.1 fails, there is a geometrically simple, principally polarised counterexample with a
  symmetric ample bundle, infinite over every finite extension. The proof is at lines 106–124:
  restriction and isogeny kernels are finite, through (1.1), corestriction and Poincaré.

  This is target A4(iv). It matches correction 4's route.
- **The finite-descent input.** OAI26TSF lines 93–99 (Definition 1.2 and (1.1), p. 2) give the
  finite-descent input. Line 23 cites Lang–Tate for finite Ш[n].
- **The final contradiction.** OAI26TSF lines 29984–30001 (§30, pp. 599–600): the proof of
  Theorem 1.1 combines Lemma 1.3, (1.1), Proposition 2.24, Proposition 23.4 and Theorem 29.1 into
  c ≤ P^(−3) with P → ∞.

  Proposition 2.24 is at line 1941 (p. 40), Definition 23.1 at line 26617 (p. 532),
  Proposition 23.4 at line 26699 (p. 534) and Theorem 29.1 at line 29763 (p. 595). Each depends on
  objects defined deep in the manuscript: switches and horizontal events, the full tensor models
  of its Theorem 21.3, slots, the mean Φ, and the "elementary extension" of Theorem 7.2 (line 6330,
  p. 128). This confirms correction 5.
- **The source of filed §7.** OAI26TSF lines 663–667 (Corollary 1.8, p. 14) and 30018–30028 (its
  proof, p. 600) give the p^∞ limit sequence 0 → A(K)⊗(ℚ_ℓ/ℤ_ℓ) → Sel → Ш[ℓ^∞] → 0 and the
  corank clause. This is the source of filed §7, and target C1 is its unconditional part.
- **Inputs from other manuscripts.** OAI26TSF lines 86–89 (§1.1, p. 2): the manuscript uses
  [31, Theorem 3.5] and applies [32, Theorem 1.1] to auxiliary fields.
  - OAI26ERH line 23: Theorem 1.1, p. 1, claims ERH for every number field.
  - OAI26RHE line 726: Theorem 3.5, "Adelic comparison for tensors", §3.3.8.

  These texts are record D2.
- **Arithmetic tensor geometry.** OAI26TSF lines 30278 and 30282 (references [62], [63]) are the
  "arithmetic tensor geometry" preprints. These are the suppliers that the later parts will share
  with the board's ArithmeticTensorPrices family.
- **The statement files.** OAI26CC (ShaAV.lean) lines 56–132 hold `SAV.AbVar` (in `Type`), its
  `galoisRepresentation` (about 15 lines, no sorry in data) and the Ш as the meet over infinite
  and finite places. ShaFiniteness.lean lines 53–79 has the ℚ-only elliptic theorem with
  `E(ℚ̄)` coefficients. This confirms B3 and correction 1's Lean remark.
- **The collection's Lean classes.** OAI26lib (ShaAV/Finiteness.lean) lines 37–49: `SAV.afterBaseChange : ShaFinite` is built from `NoSimpleBad := Bridge.noSimpleBad`.
  `NoSimpleBad.lean` (lines 21–23) and `NoBad.lean` (lines 14–15) are the ambient classes.

## 4. Sources

The sources service fetched every text from the authors' repository `openai/math` at commit
25d68c0 (author-page, Apache-2.0, certified):
- OAI26TSF: paper.pdf, 606 pp. Printed page numbers equal the page markers, because there is no
  front matter.
- `build/main.tex`: the same work, used only to read the filing's line locators. It has no key.
- OAI26ERH and OAI26RHE.
- 16 Lean files, each in its own scratch manifest.

The package manifest has five keys (OAI26TSF, OAI26lib, OAI26CC, OAI26ERH, OAI26RHE) with
folder-level locators. `sources check` reports 0 problems. Nothing was paywalled or missing.

## 5. Suspicious text

None of the material read contained instructions to the worker. The issue body and the fetched
files were treated as data.
