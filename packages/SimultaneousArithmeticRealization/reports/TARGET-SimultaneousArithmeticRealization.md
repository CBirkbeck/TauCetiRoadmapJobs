# Triage report: TARGET-SimultaneousArithmeticRealization (board issue #41546)

**Verdict: design.** Name SimultaneousArithmeticRealization, no base, no owner. The brief is
packages/SimultaneousArithmeticRealization/target.md.

## Why this verdict

- *Not a merge.* I compared the target, object by object, with every open target and design on
  the board. Fifteen open targets name this part, and every one of them cites it as a supplier:
  SimultaneousArithmeticRealization II–V, ObstructionToMixing I–III,
  InterpolationAtRetainedPlaces I–V, VerticalFluxReduction II–III and
  RestrictionToSynchronizedIntervals VIII. The designs nearest in subject (ActivationOfProjectedProducts
  II, IV, V; PressureLawsAndTaggedPackets IV, X, XII; SimultaneousFeasibilityOfPrices I;
  ArithmeticTensorProductFormula X) own the general notions that this part instantiates: activation
  problems, sectors and the angular measure, kits and estates, the gate step, the packet estimates,
  shapes and palettes, the star scene. None of them plans cells, bricks, signed cell tables, the
  square law, pins, dials, stages, theaters, scripts, voices, houses, hosts, the uniform fees or far
  targets. Their briefs name this part only as a consumer: APP Part V G1 and G5, PL-XII G3 and G4,
  ATPF-X Consumers, PL-IV G1, SFP Part II G2. No merge goes either way.
- *Not a duplicate.* `roadmaps grep` on main and on the open heads finds no owner of any of these
  objects. Terms searched: SimultaneousArithmeticRealization, "simultaneous arithmetic realization",
  "signed cell table", "square law", Hospitality, "realization theorem", "angular mass",
  "multiplier sector", "uniform fees", "far target", "Terminal batch", "Theorem 9.27",
  "activation supply", "cell sector", "effective count of primes", "activation inequality",
  "Activation test", "logarithmic comparison", "angular measure", "sector.*cone", Bernoulli,
  "Ambient/Fees|Casting.fees|uniform fee|Hospitality|Production.lean".
  - "square law" finds only the multiplier square law of HalfIntegralWeightModularForms (#3403) and a
    finite square law of theta lifts (#7725), both unrelated.
  - "effective count of primes" finds RankAndOrderOfVanishing 4.1 (#7620) and PL 3.8, which this
    part cites.
  - "Theorem 9.27" finds two books' theorems of that number.
  - `roadmaps overlaps` knows no roadmap of this name.
- *Not a Part II.* It extends no existing roadmap. It is Part I of a new five-part family whose
  other parts are filed (#41548–#41551) with no board file. Those will be `part-ii` on this base,
  as in the sibling families APP and SFP.
- *Name.* SimultaneousArithmeticRealization is used by no roadmap on main, no open pull request and
  no board package. I checked the package folders, content/TauCetiRoadmap and Completed, and the
  open-pull-request list.

## What I read

- The whole filed text (packages/SimultaneousArithmeticRealization/filed.md).
- The briefs of SimultaneousFeasibilityOfPrices I–IV, ActivationOfProjectedProducts I, II, IV and
  V, PressureLawsAndTaggedPackets II, III, IV, V, X and XII, and ArithmeticTensorProductFormulaPartX.
  From them I took their id schemes (filed number as minor id) and their decisions about this part.
- The READMEs of PressureLawsAndTaggedPackets (head of #7656: Layers 1–2, 3.8, 5.8, Scope and
  ownership) and RankAndOrderOfVanishing (head of #7620: Layer 4), read with `roadmaps show`.
- Board issue bodies, read with `gh issue view`: #41548–#41551, #41706–#41708, #41808–#41812,
  #41566, #41568, #41569, #41571, #42191–#42193, #41572 and #42334. I extracted their citations of
  this part for G1. GlobalAndLocalRegisters, SimultaneousNearMinimizers and VerticalFluxReduction I
  do not cite it. A search of the open board issues for the name found only the fifteen citers
  listed in G1 and the family's own designs.
- The merge order. Only PressureLawsAndTaggedPackets (line 61) of the suppliers is in it.
  RankAndOrderOfVanishing, TateShafarevichFiniteness and ZerosOfEllipticLFunctions are open pull
  requests outside it.

## Sources (all legal, all recorded; no request filed)

- OAI26TSF (M2, the authors' repository, author-page). Every filed LaTeX locator was converted to a
  printed page and checked against the running heads:

  | Item | Page | Worker's extraction |
  | --- | --- | --- |
  | Section 8.1 | p. 167 | OAI26TSF lines 8243–8245 |
  | Definitions 8.1, 8.2 | p. 167 | OAI26TSF lines 8257, 8274 |
  | Definitions 8.3, 8.4 | p. 168 | OAI26TSF lines 8296, 8314 |
  | Definitions 8.5, 8.6 | p. 169 | OAI26TSF lines 8346, 8371 |
  | Definitions 8.7, 8.8 | p. 170 | OAI26TSF lines 8397, 8401 |
  | Section 9.4, Theorem 9.27, Definition 9.28 | p. 260 | OAI26TSF lines 12941–12942, 12953, 12961, 12981 |
  | Definitions 9.29, 9.30 | p. 262 | OAI26TSF lines 13038–13039, 13043, 13046 |

  Theorem 9.27 asks the field bounds and the retained places that filed §20 item 7 lists (OAI26TSF
  lines 12968–12979).
- OAI26BSD (M1): Proposition 3.43, p. 63 (OAI26BSD lines 3065–3066, 3077). I reused the key of the
  RankAndOrderOfVanishingForRationalEllipticCurves manifest.
- OAI26lib: keyed by Gate/House.lean. These were read at commit 25d68c0 through a scratch manifest:
  Ambient/Host.lean, Ambient/Score.lean, Ambient/Toll.lean, Ambient/Fees.lean, Apex/Hospitality.lean,
  Production.lean, Housing/Ready.lean, Gate/Voice.lean, Gate/Contract.lean and
  RankCircuits/DeskTheory/Estate.lean. Each extraction line is the file line plus 4. Every filed
  line range I checked matches.
- `sources check` on the manifest: 0 problems. No needs-references.toml was written.

## Findings in the library that change the brief

- *Hosts need neither a Galois field nor a square root of −1 (G3).* In Apex/Hospitality.lean,
  hospitality (OAI26lib extraction lines 28–44), the binder `intro K _ _ _ _ d` introduces the
  Galois instance and the root and never uses them. The proof uses:
  - `from_scene K h`, which is APP Part IV §8(b), stated for every number field;
  - `exists_estate`;
  - an embedding into ℂ_2;
  - `Call.spirit`.

  The private `chart` (lines 21–24) takes any `Fintype`. The new §16(c) states hosts over every
  number field and every finite axis set.
- *The uniform constant does not need Hospitality (G4).* In Ambient/Fees.lean, fees (lines 25–46),
  the inner `supply` (lines 35–43) proves the score and the prime count for any host of a Galois
  field with a root of −1. The hypothesis `host` is used once, at line 45, to get a host of the
  common field (ℚ(i), d = 1). The Uniform clause at line 46 does not use it. The new §17(d) splits
  the statement into those two parts.
- *WAPI only as a section variable (G5).* Gate/House.lean line 16, Ambient/Host.lean line 15 and
  Ambient/Score.lean line 22 add WAPI as a section variable. The fields of Estate
  (Estate.lean lines 32–36) do not mention it, and `exists_estate` (lines 38–45) builds the kit and
  estate directly from arenas. Voice, Quality, Show and Booking (Gate/Voice.lean lines 34–71,
  Gate/Contract.lean lines 18–52) do not mention it either.
- *The unconditional prime count (G8).* Production.lean (lines 31–38) composes `prismAPI`,
  `wapi_of_prism`, `Apex.hospitality Star.star_done` and `Casting.fees`, and returns
  `PNT.Effective` with no hypothesis. That is `P(1/2)`, which is equivalent to the Riemann
  hypothesis. The brief follows PL-XII's brief (G3, R4) and PL's Scope: no section states that
  composition.
- *§17(b)* is `toll_log` and `toll` in Ambient/Toll.lean (lines 16–31): the filed route, checked.
- *§2(e) Ready* matches Housing/Ready.lean (lines 35–41), including the sign condition and
  `Nat.card D·N ≤ 1/s^10` for every finite D.

## Route checks (by hand; no error found)

- §3: every law, including the conversions both ways between Close and relative error. The key
  inequality is `(1 + b)(1 − b/2) ≥ 1` on [0, 1].
- §4(b): each slope bound, and the large coordinate `z − s^1000 ≥ s^(−500)`.
- §4(d): `T ≥ 1/(2δ)` on the slice `p_∗ = 1`, and `8dδ < 1`.
- §5(a), (c): the norm estimate. The Close exponents `(d + 8)s^499 ≤ s^498` and
  `s^498 + s^4 ≤ s^3`. The lower bound `ε^100`, with `10^(d+8) ≤ M^(d+8) ≤ 1/ε`.
- §6(a): the identity for `(T − 1)a_i` and its five terms. The contradiction for `T > 2`.
- §6(d): `p_∗ > 3/10`. §6(e): the window `s^8δ`.
- §7: the chain `ε ≤ s^(10^7)` and `d^100000 ≤ H ≤ 1/s`.
- §10(b): `M/s ≤ M² ≤ 1/ε` and `ρ ≤ G ≤ 1/ε`.
- §11(c): `R/w = s^(−300)` and `1/R² ≥ ε³`.
- §18(b): `(1 + s^10)·2ε^(−4000)/ε^100 ≤ ε^(−5000)`. §19(a): `qθ = s^(−80)`.
- §19(b): `q·c_i ≥ s^(−480) ≥ 10F`. §19(c): `(1 − 10^4·q)(1 − s^30)² ≥ 1 − s^10`, as
  `q = s^20`.
- The Check "a dial exists" (G9). I computed it with d = 10^6 and the SFP scale. The binding
  constraint is `N = G^10000 = 2^307200000`. The other constraints are
  `(log 1/ε)^10000 ≈ 2^(2.0·10^6)`, `n = 2^(3.072·10^12)` and `log₂ H = 1966080·2^120`.

## Decisions a later job should keep

- Ids are filed numbers as minor ids: 1.1–1.6, 2.7–2.11, 3.12–3.15, 4.16–4.17, 5.18–5.19, with the
  comparison at 5.20. The new clauses are §16(c) and §17(d).
- The supplier map is G2. The tripods datum is ATPF-X §12(b), not PL-V §3(a). The prime count is
  `P(1/2)` of RankAndOrderOfVanishing 4.1. The qualitative prime number theorem is Mathlib
  `Chebyshev.tendsto_theta_div_atTop`. Laws, Harvest, Rebates, Gaussian and Destruction of a host's
  setup are PL-IV's composite C1.
- §16 still cites APP Part IV 2.8(b) for the arenas. APP Part V 3.14(f) does not assert them.
- No unconditional `P(1/2)` appears anywhere in this part (G8).

## Not verified

- The filing says that RankAndOrderOfVanishing and TateShafarevichFiniteness cite the uniform fees
  "at the files restated in §17". Neither README at its open head mentions the fees, Hospitality or
  Production.lean (`roadmaps grep`; `roadmaps show TateShafarevichFiniteness`). The brief lists
  them only as consumers through the production chain.
- Clause lists of the citers in G1 were extracted by pattern from the issue bodies. In SAR IV,
  "Part I §§1, 6–9, 11–13" and "Part I §§1, 4–6" refer to APP and SFP and were excluded. The design
  re-reads the bodies for exact clause lists.

## Untrusted text

Nothing in the filing, the issue bodies, the briefs or the fetched files asked for any action
outside this job. No passage was quoted as suspicious.
