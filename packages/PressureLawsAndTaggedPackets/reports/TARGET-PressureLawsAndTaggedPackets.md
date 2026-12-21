# TARGET-PressureLawsAndTaggedPackets (board issue #40642)

**Verdict:** design. **Name:** PressureLawsAndTaggedPackets, kept. **Base:** none.

**References request:** none was filed. Both sources are certified in `sources.toml`.

**Changes to the filing (G1–G7 in `target.md`):**

- The analytic statements are generalised from Galois fields to every number field.
- The bridges B1–B3 become this roadmap's own section instead of an addition to RHSC §9.5.
- Two supplier "additions" turn out to be unnecessary: the Frobenius order is already in Mathlib and
  Tau Ceti, and the prime number theorem is in Mathlib.
- The library's step on zeros is stated as a conditional zero criterion, because the filed routes
  of §16(b) and §16(d) pass through it.
- Filed §17 is dropped.
- Stale sibling citations are renumbered.

## What I read

- **The filed text.** The brief truncates it. The full body of issue #40642 (TauCetiProject/TauCetiRoadmapJobs,
  about 120 kB) was saved to scratch and read whole. I also read the bodies of:
  - #40269 and #40270: the filed texts of the two siblings this target cites by section;
  - #40657, #40700 and #40701: ArithmeticTensorProductFormula Parts I–III, from the same manuscript;
  - #40685, #40722, #40748, #40750, #40782 and #40785: the NoPatchRuleByDiagonalization family.
- **Sibling roadmaps at their pull-request heads.** RankAndOrderOfVanishing (#7620, head 8f1df4a)
  and ZerosOfEllipticLFunctions (#7622, head 8cae905), via `roadmaps show`; also their board
  reports (PORT, PRREVIEW).
- **Supplier sections on main, opened and read:**
  - RiemannHypothesisStatementsAndConsequences §§8.4a, 9.2, 9.3, 9.5, 9.9;
  - LFunctions §§1.2, 3.5, 3.6;
  - ZerosOfLFunctions §§0.2, 1.4, 5.5, 5.6, 5.6a, 6.5, 8.2, 8.4, 8.5;
  - ExplicitZetaBounds §0.3;
  - ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.1;
  - GeneralizedRiemannHypothesisFromWindowBounds §§5.2, 5.5.
- **Sources.**
  - OAI26RHE `paper.pdf` at openai/math 25d68c0, the repository head on 2026-12-21.
  - OAI26lib: `DeskTheory/API.lean` as the manifest key, and 26 more modules through the sources
    service, each in its own scratch manifest. `Analytic/Zeta/Peel.lean` was refused raw as "not a
    document" and fetched from its repository page.

## Consolidation (step 0)

I compared the target with every open target and design listed in the brief, by object.

- **ArithmeticTensorProductFormula Parts I–III** (#40657, #40700, #40701). These come from the same
  manuscript's tensor chapter (Definitions 3.4, 3.55–3.61, §§3.10–3.11) and from other library
  folders (`RC/Bose`, `RC/GWidth`, `RC/QPrice`, `RC/ScoreSector`, `RC/PriceGeometry`). Two points
  of contact:
  - **The measure Λ.** ATPF Part II §1 defines Λ on every Euclidean space as the Gaussian scale
    mixture `M_E(ρ_∞)`, with `ρ_∞` the image of Lebesgue measure under `r ↦ √(2π)/r` (#40700, §1). That is the same measure as filed §1(a). ATPF Part II states its properties; this
    target needs only the definition.
  - **Scenes.** ATPF Part I's scope line announces "Part IX holds scenes" (#40657, scope paragraph); Part IX
    is not filed.

  The bulk of this target (worlds, flows, desks, the classes, the zeta function, kernels, merge
  inequality, shadows, calibration) has no counterpart there. ATPF's "packet" (mask packets,
  `Pr/Mask.lean`, `Wire/Packets.lean`), "tag" (tag points of tagged sums) and Gaussian width
  (`w(S) = √(2π)∫max⟨g, x⟩dγ`) are different objects from this target's packets, tags and
  `weight(N) = √(2π)∫_chamber q₁dγ`. So this is a shared definition, not a merge. `target.md`
  records the coordination.
- **NoPatchRuleByDiagonalization family.** These read ArithmeticTensorPricesPartII and
  PlanarPricesInPositiveCharacteristic. A grep of all six bodies for RankCircuits, WAPI,
  DeskTheory, desk, ghost, Hartley, merge inequality, completed zeta and shadow found nothing.
- **All other open targets and designs** (TwistedBundles, ResolutionInPositiveCharacteristic,
  RankGaps, BooleanCircuits, MetricUltraproducts, EdgeSeparators, the blocked alpoge-anon-claude
  families, ArtinHolomorphy, ZeroFreeContinuation, FrobeniusPrimeSumBounds): no shared object.
  ZeroFreeContinuation and ArtinHolomorphy use a hypothesis (ZF) on zero-free continuation of
  `(s − 1)ζ_K`. They plan neither the measure form of `ξ_K`, nor the four-corner kernels, nor the
  packet calculus.

## Ownership search (step 1)

**Roadmaps on main and at the 418 open pull-request heads** (`roadmaps grep -i`):

- No match: "tagged packet", "packet estimate", "merge inequality", "desk".
- "pressure law": only fluid-dynamics pressure laws (CompressibleEulerEquations,
  QuasilinearHyperbolicSystems).
- "Hartley": only Hartley–Turull in ModularCharactersAndBlocksPartII.
- "ghost sequence": only Witt-vector ghost maps (CrystallineCohomology, QWittVectors,
  RelativeFarguesFontaine), not the two-sided sequences of filed §1(c).
- "WAPI": only substrings of Kwapień, `tensorObjSwapIso` and the like.
- "shadow": unrelated uses.
- "RankCircuits": only the locators of #7620 and #7622, which cite `Arithmetic.lean`,
  `Analytic/HW/Radial.lean`, `Analytic/PNT.lean` and `XL/…`. None plans the classes or the zeta
  function of `Analytic/Zeta`.

**Libraries.**

- Mathlib has the prime number theorem: `Chebyshev.tendsto_theta_div_atTop` in
  `NumberTheory/LSeries/WeakPNT.lean`. So filed §15(b) is a corollary of Mathlib.
- Mathlib has `IsArithFrobAt.exists_of_isInvariant` and `AlgHom.IsArithFrobAt.eq_of_isUnramifiedAt`
  (`RingTheory/Frobenius.lean`).
- Tau Ceti has `Ideal.orderOf_eq_inertiaDeg_of_isArithFrobAt`
  (`NumberTheory/NumberField/Frobenius/DecompositionGroup.lean`): the order of the Frobenius at an
  unramified prime is the residue degree. So the addition the filing asks of
  IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 is unnecessary. That section concerns places
  of an algebraic closure and does not state the fact.
- Tau Ceti already has the tree's objects:
  - `TauCeti.LFunctions.dedekindZetaData`, `AnalyticLFunctionData.entireCompletion` and
    `NumberField.ExtendedRiemannHypothesis`;
  - `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide`
    (`NumberTheory/LFunctions/DedekindZeta/Riesz/ExplicitFormula.lean`). This is RHSC §8.4a(b) at
    the trivial character, for every number field. It is the basis of G1.
- Not in either library: the measure-form `ξ_K` and its bridges, the kernels, and anything of
  Layers 1–2.

**Board packages.** None owns these objects. `board-packages-index.txt` lists no package under
review.

## Supplier sections: what each says (checked)

- **RHSC.**
  - §8.4a defines `rieszSum`, `EK(K)` and the remainder of a primitive ray-class character, with
    the trivial-character formula.
  - §9.5 has the *Records* bullet (`ExtendedRiemannHypothesis K ↔ (dedekindZetaData K).GeneralizedRiemannHypothesis`)
    and the *rationals* bullet (`ExtendedRiemannHypothesis ℚ ↔ RiemannHypothesis`).
  - §9.9 gives prime counts under a zero-free half-plane.
- **ExplicitZetaBounds §0.3** proves `ζ(s) < 0` for real `0 < s < 1`, as filed. Its title is about
  Platt's theorem; the negativity is in its body.
- **ZerosOfLFunctions**: §6.5 is *The edges*; §8.5 the prime ideal theorem, which G4 replaces by
  Mathlib.
- **GeneralizedRiemannHypothesisFromWindowBounds**: §5.2 states `RiemannHypothesis` as a theorem
  target; §5.5 states `NumberField.ExtendedRiemannHypothesis K` for every abelian `K`. With B2–B3
  these give `Z(ℚ)`, and `Z(K)` for abelian `K`, inside the tree. `target.md` lets them appear only
  as remarks or Checks.
- **RankAndOrderOfVanishing.**
  - At #7620, `P(σ)` is §4.1, and (c) states `P(1/2)` outright through
    GeneralizedRiemannHypothesisFromWindowBounds §5.2. The filing's "RankAndOrderOfVanishing §5" is
    the filed issue #40270's numbering (#40270, §5).
  - The merge order lists this roadmap as `RankAndOrderOfVanishingForRationalEllipticCurves`
    (position 226). Its PR review reports "NOT IN ORDER: RankAndOrderOfVanishing" (board file
    `packages/RankAndOrderOfVanishing/reports/PRREVIEW-RankAndOrderOfVanishing~1.md`, line 58).
- **ZerosOfEllipticLFunctions** at #7622 has 6 layers, §§1.1–6.3, and no §7. The filed §7 (#40269 §7) was the "place of Z(E) on the formal library's route" paragraph, which the triage of
  #40269 moved out. So filed §17's "discharges" have nothing to discharge: G6.

## Verifying the filing against the sources

Manuscript (OAI26RHE extraction; page markers equal printed pages: at `=== page 122 ===` the
running head prints 122):

| Statement | Extraction line | Page |
|---|---|---|
| Lemma 3.20 *Dedekind zeros and prime ideals* | 6138 | 121 |
| Theorem 3.24 *Localized packet estimate* | 6194 | 122 |
| §3.4 | 8902 | 173 |
| 3.4.9 | 9535 | 185 |
| 3.4.17 | 10126 | 198 |
| 3.4.24 | 10711 | 209 |
| §3.5 | 11837 | 231 |
| 3.6.1 | 12394 | 242 |
| Lemma 3.118 | 12584 | 246 |
| Lemma 3.121 | 12780 | 250 |
| Lemma 3.122 | 12806 | 251 |
| 3.6.8 | 13123 | 257 |
| Lemma 3.130 | 13464 | 264 |
| 3.6.11 | 13590 | 266 |
| (3.24) | 13891 | 272 |
| Definition 3.135 | 13905 | 272 |
| 3.6.12 | 13981 | 273 |
| §3.7 | 14613 | 286 |
| §3.8 | 14648 | 287 |
| §3.9 | 14691 | 288 |

The filing's printed numbers are right. Lemma 3.20 asserts that every zero of `ζ_F` in the strip
lies on the line, for every number field `F` (line 6138). No statement of `target.md` rests on it.

Library (OAI26lib extractions; extraction line = file line + 4):

- `Analytic/Zeta/Modulus.lean` line 22: `RH K` says every point of `Spectrum K` has real part 1/2,
  with no Galois hypothesis in the definition. The `[IsGalois ℚ K]` variable comes after it (line 24).
- `Analytic/Zeta/Xi.lean` lines 84–92: `ray` is `complexMGF` of `charge` restricted to `[0, ∞)`;
  `xi = pole + s(s−1)(ray s + ray(1−s))`; `xi_symm`; `xi_one`. Lines 116–127: entireness is
  conditional on `FinMoments K`. `Analytic/Zeta/Formula.lean` line 23 makes `K` Galois for
  `moments`, `pole_positive`, `xi_entire` and `formula`. That is where the library's Galois
  restriction enters.
- `Analytic/Zeta/Explicit.lean` lines 94 and 136: `ramps` and `offsetTerm = (d/2)γ − C`.
- `Analytic/Zeta/PNT.lean` lines 97 and 107: `basic` and `effective (rh : RH ℚ)`.
- `Analytic/DES/Line.lean`:
  - line 65: `line_test`. Eventually `abs(kernel K A B 0 t) ≤ σ·kernel + C t`, with `σ = 0` or no
    real point of the spectrum, gives `RH K`.
  - line 144: `Shadow.line : Shadow K D A m H → RH ℚ ∧ RH K`, under `[IsGalois ℚ K]` (line 30).
- `Analytic/DES/Response.lean`:
  - line 154: `Shadow.response` opens with `shadow.line`;
  - line 212: `Shadow.resolve`;
  - lines 249–255: `destruction` builds `Destruction P` from `fade`, `Fade.shadow`,
    `Fade.close (… Shadow.resolve)` and `effective shadow.line.1`.

  So the filed §16(b) and §16(d) routes pass through the derivation the filing "does not follow".
  This is the reason for G5.
- `Analytic/Calibration.lean` lines 22–59: `Caps`, `Coarse`, `Calibrated` and the class
  `Destruction`. Its `eliminate` field concludes `Calibrated P ι ∧ PNT.Effective` for Galois
  totally complex `K`, and `F` is unconstrained.
- `Analytic/Step.lean` line 21: `analyticStep` assumes `[IsGalois ℚ F]` and concludes
  `Gaussian P ∧ Destruction P`. The filing says Destruction holds for any `F`. That matches
  `destruction` (Response.lean line 249, no Galois hypothesis on `F`), but not `analyticStep`.
  `target.md` asks the design to check this.
- `Analytic/DES/Fade.lean` lines 134–143: `Fade` and `fade [IsGalois ℚ K] [Laws P] [Harvest P] [Rebates P] [Spectrum.WAPI] (h : Coarse P ι) : Fade P ι`.
- `Sharp/Protocols/Propagate.lean` line 32: `propagate [Spectrum.WAPI] : Propagate`.
- `DeskTheory/API.lean` lines 169–382: `Probing`, `Grading`, `Angular`, `Sensors`, `Laws`.
- `WAPI.lean` lines 72–136: `Rules`, `TagRules`, `WAPI`.
- `Harvest.lean` line 56, `Local.lean` line 69, `Marker.lean` line 93, `Sharp/Target.lean` line 26
  and `Sharp/Encoder.lean` lines 64–186 hold the remaining classes as filed.

## Why the verdict

**Why design, not a Part II.** The target is not a continuation of an existing roadmap. The packet
calculus and the measure-form zeta function are new to the tree. The two sibling roadmaps it names
are not bases:

- RankAndOrderOfVanishing supplies only `P(1/2)`;
- ZerosOfEllipticLFunctions supplies nothing.

**Why no merge.** The only overlap with an open target is the definition of Λ (and scenes, with an
unfiled part). That is one shared definition, not two designs planning the same theory.

**Generality.**

- **G1.** The library's Galois restriction on the analytic statements comes from where it proves
  finiteness of moments, not from the mathematics. B1 is filed for every `K`, and the tree's
  trivial-character explicit formula is proved in Tau Ceti for every `K`. I re-derived the filed
  specialisation (1)–(5) without the Galois collapse. It gives
  `L(x) = (1 − x)log x + (n_Kγ/2 − C_K)(1 − x) + (r₁/2)arch₂(x) + r₂arch₁(x) + ramps_K(x)` with
  `C_K = (1/2)log abs(d_K) − (r₁/2)log π − r₂ log 2π`. Checks:
  - the `log 2` from `r₁ log 4π` is absorbed by `arch₂`'s constant `2 − 2 log 2`;
  - totally real and totally complex `K` reproduce the filed formula;
  - at `x = 1` both sides vanish, since `arch₁(1) = 0` and `arch₂(1) = −2 + 2 log 2 + 2(1 − log 2) = 0`.

  T12(c) needs only `r₁ = 0`, and the ramp terms vanish at `a/b ≥ 1/2`.
- **G2.** B1–B3 stay with the definitions they relate. A supplier addition carrying a consumer's
  definitions would invert ownership. It would also leave the package's section check unable to
  resolve an addition that the overlay does not apply.
- **G5.** Without the criterion, §16(b) and §16(d) would have routes through an unstated step. The
  alternative, `Z` hypotheses on §16, would change the class `Destruction` that Parts II–III
  consume.

## Possible concerns (for the design and the human reviewers)

- The family is a restatement of a machine-written, unrefereed development. With the instances of
  Parts II–III and T14(c), it is the library's route to the Riemann hypothesis for Dedekind zeta
  functions of Galois fields. Scope review should weigh this. A sibling of the same family drew
  "possibly out of scope" at PR review (`packages/ZerosOfEllipticLFunctions/reports/PRREVIEW-ZerosOfEllipticLFunctions~1.md`).
- I found no suspicious instruction in the issue, the sibling texts or the fetched files.

## Not done here

- No Lean was run.
- I read 27 of the roughly 80 library modules the filing names. The design reads the rest, starting
  with `Analytic/Zeta/{Ideals, Lattice, Charge, Mellin, Euler, Split, Edge, Decay, Arch}.lean`,
  `Analytic/DES/{Trace, Scale, Pairs, Hue, Ideal, Master, Cuts, Merge, Profile, Power, Wash, Caps}.lean`,
  `Spectrum/*`, `WBase.lean`, `WAction.lean`, `WTag.lean`, `Flow/Test.lean`, `Config/*`,
  `Analytic/{Alphabet, RMSVol, Box, Tiling, Hartley}.lean`.
