# Triage report: TARGET-SpectralGatesAndWittVectorTests

**Verdict:** `design`, name SpectralGatesAndWittVectorTests (Part I of its family), no base.

## What I read

- The whole filed text (`packages/SpectralGatesAndWittVectorTests/filed.md`, §§1–18, inputs,
  conventions, sources).
- The triage of the supplier PlacedFormatsAndFrequencyMeasuresPartII
  (`packages/PlacedFormatsAndFrequencyMeasuresPartII/target.md`), and its submitted design README
  on board PR #50483 at head ec3e744. That design keeps the filed ids and names this target as a
  consumer of 1.1(b), 1.2 and 2.4.
- The eleven Lean files of the collection's folder BSD/H/Gates at commit 0364b3e, and
  H/Placement.lean, all through the sources service.
  - The Gates chain imports only H.Placement (`TLine`) and H.HBand (`Band`) from outside the
    folder.
  - `TLine` is a pair of distinct legs in Fin 3 (pos, neg), with `rev`. Its Inhabited instance is
    (0, 1).
  - Spot checks of the filed line locators (file line = extraction line − 4), all falling on the
    declarations named:
    - Spectrum.lean:14-19 (OAI26lib line 18–23): `Line`, `Line.rev`;
    - Bin.lean:30-40 (line 34–44): `telescope`;
    - Boost.lean:24-26 and 29-34 (lines 28–38): `Digits`, `Offers`;
    - Selector.lean: the knob, cues, mid/other, plus/minus, `first` = (axis 6, default line),
      `kernel`, `Selects`, `kernel_live`, `sub_kernel_live`;
    - Knob/SelectorBoost.lean:92-105 (lines 96–109): `offer` with width B·C·N^exponent, exponent =
      bump(bump(100^14)).
  - Boost.lean defines bump c = c + e(c), e(c) chosen through `pick c` and
    `pow_unbounded_of_one_lt … choose` (OAI26lib lines 128–136 of the Boost extraction). Hence the
    advice in Risks to state the exponent existentially or explicitly.
  - No Gates file uses `horizontal` or the supplier's `Pair` (grep of all eleven files). So the
    filing's P2 §2 citations (filed §8 "horizontal part", §16 "pairs of bands") are not used.
  - Fin 7 occurs only as the axis field of `Line` and as sets of axes in Ink.lean (`Stroke`,
    `Lace`, `Free`). The number 6 occurs only in `Knob.axis`. This supports G1.

## Consolidation (step 0)

I compared the target by object with every open target and design the brief lists. I also saved
all 1184 open board issues and grepped the [Target]/[Design] bodies.
- "SpectralGates" occurs only in #50385 (this target) and in #50383 and #50463, which name later
  parts of this family as users.
- "BSD/H/Gates" occurs only in #50385. No other item restates this folder.
- Object words (shop, spectral ring, cut pair, knob, selector) hit only #48055 and #48094 (file
  names Clay/Knob.lean of another folder) and #50401 (GrowthBounds' pointwise selector, §5). The
  latter is a choice function for countably tested requirements under hypotheses (H1)–(H3), a
  different object.
- BandsAndRealizationOfWideSystems (#50404): tolls are monotone self-maps of ℝ and fees their
  restricted products, and its frames are splittings of short complexes. None is a purchase, a cut
  pair or a spectral datum.
- RadialInterpolationAndSimplexCohomology (#50384) shares only the phrase "seven axes". Its
  objects are radial systems, lengths on qf-pp subgroups and exchange operators.
- PlacedFormatsAndFrequencyMeasuresPartII (#50463) is a supplier: oriented lines 1.1(b) and
  intervals 2.4. Its 4.9 (cell projection systems) is another formalism of frequency projections:
  projections indexed by cells, with partition additivity and support of products, and no liveness.
  That calls for a Comparison, not a merge.

No overlap, so no merge.

## Ownership and duplication (step 1)

`roadmaps grep` over main and the 496 open roadmap pull requests (mega-PRs filtered):
- `SpectralGates`: no match anywhere.
- `\bspectral rings?\b`: only other notions. Hits are spectral (E∞) rings in
  GeneralizedCohomology, GeneralAlgebraicKTheoryPartII and EllipticCohomology, AdicSpaces, and
  PressureLawsAndTaggedPacketsPartIX line 362, which mentions the manuscript's "ultrapower of a
  spectral ring" in a comparison only.
- `\bcut pairs?\b`: only ShortGRH/SecondMomentsOfPoincareSeries §3.3 and its users (pairs of Bessel
  functions).
- `\bshops?\b`: only flow shops (SequencingAndScheduling) and publisher URLs.
- `bought at cost|can be bought`: InterpolationAtRetainedPlacesPartIII #9349 line 433, a Checks
  remark on Virtuosity, not a purchase calculus; FinancialMathematics (prices of claims).
- `\bknobs?\b`: ArithmeticTensorProductFormulaPartVIII switchboards, SimultaneousArithmeticRealizationPartIV
  and GlobalAndLocalRegisters. Other objects.
- `low-pass|lo_t\b`: Littlewood–Paley and tempered distributions only.
- `T-short|slope zone` and `\bclock started|runs? i → j`: nothing relevant.
- `H/Gates|Gates/(Spectrum|…)`: only PressureLawsAndTaggedPacketsPartX #8814 line 489, citing SH/Gates.lean
  (GateStep) of the RHE folder. That is a different development. I read the section: GateStep is a
  pricing statement under PrismAPI, Local, DigitSupply and Layouts.
- `\bTicket\b|\bBuys\b`: ticket prices of desks in PressureLawsAndTaggedPackets #7656 line 290,
  and "buys" in prose. No purchase relation.
- `IsUpperSet`: StochasticOrders, AgeingClassesAndCoherentSystems, BrownianLoopSoupClusters. None
  has upper sets of (cost, claim) pairs.

Pinned libraries: `class Spectra`, `class Shop`, `structure Ticket`, `structure CutPair`, `Buys` and
`structure Knob` occur in neither (the only hit, Mathlib Topology/Spectral, is spectral spaces). No
chain-of-idempotents interval calculus either.

Telescoping, for filed §6:
- Mathlib has `Finset.prod_Ico_div` (ℕ) and `Finset.prod_Ico_int_div` (symmetric [−b, b) ⊂ ℤ), with
  additive forms `sum_Ico_sub` and `sum_Ico_int_sub`.
- Tau Ceti has no integer-interval telescoping.
- So §6 stays a general statement in place, as filed.

So nothing owns the target: not a duplicate.

## New roadmap or Part II (step 2)

It is the first part of its own family; the board issue title reads "part I". It uses two small
notions of PlacedFormatsAndFrequencyMeasuresPartII and does not continue that roadmap's theory. So
the verdict is `design`, not `part-ii`.

## Generality (step 3)

G1 states Layers 1–2 for any type 𝒜 of axes, and Layer 3 with any distinguished axis a₀ (filed
𝒜 = {0,…,6}, a₀ = 6). The supporting evidence is in "What I read". The filed general statements
(§§3(c), 6, 14(c), 14(d), 18(d)) stay general. No restrictive hypothesis (good primes, one model)
is present.

## Suppliers checked (step 5)

- Every Mathlib and Tau Ceti name the filing cites exists at the pins. I checked each by grep, with
  the namespace where it matters:
  - `TauCeti.exists_one_lt_pow_mul_lt` is in `namespace TauCeti`, Topology/Algebra/Order/Field
    line 115;
  - `Submodule.endPreserving` is in LinearAlgebra/End/Preserving line 66, a `Subalgebra R
    (Module.End S M)`;
  - `Real.HolderConjugate.conjExponent` is in Basic/Real/ConjExponents line 207;
  - `Filter.curry` is in Order/Filter/Defs line 477;
  - `Filter.Germ.coeMulHom` is in Order/Filter/Germ/Basic line 408;
  - `pow_le_pow_right₀` and `le_self_pow₀` are in Algebra/Order/GroupWithZero/Basic lines 501 and
    505;
  - `Subgroup.pi` and `Subgroup.mem_pi` are in Algebra/Group/Subgroup/Basic lines 229 and 239;
  - `Subring.centralizer` is in Algebra/Ring/Subring/Basic line 432.
- The filing asks for no addition, and none is needed.
- The oriented lines' owner is ArithmeticTensorProductFormulaPartX §3.1 (PR #8408, merge order 614;
  line_(δ,δ′) with reversal). PlacedFormatsAndFrequencyMeasuresPartII 1.1(b) recalls it.
  PlacedFormatsAndFrequencyMeasuresPartII is board-only (not in ORDER.txt, no content PR).
  target.md records the order consequence.

## Sources (step 6)

- OAI26lib: certified, author-page, Apache-2.0, recorded in `sources.toml` with the Gates folder as
  locator.
- OAI26RHE: certified, recorded, comparison only. Section 3.6.3 with Definitions 3.113–3.114 on
  p. 244 (OAI26RHE line 12469–12485); Lemma 3.122 on p. 251 (line 12806); "Selecting one fraction"
  and Definition 3.123 on pp. 251–252 (lines 12849–12883). Printed page numbers equal positions
  (running heads read at lines 12455, 12755 and 12915).
- I also read OAI26AHP (the Witt-lift material near Definition 3.11, OAI26AHP lines 576–600), which
  concerns the later Witt-vector parts, not this one. It is not recorded.
- `sources check`: 0 problems.
- No text is missing, so I wrote no `needs-references.toml`.

## Suspicious text

None. The filed text and the fetched files contain no instructions.
