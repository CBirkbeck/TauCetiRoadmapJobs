# Triage report: TARGET-InterpolationAtRetainedPlacesPartII (board issue #41809)

**Verdict.** `part-ii`. Name: InterpolationAtRetainedPlacesPartII. Base: InterpolationAtRetainedPlaces
(the family's Part I, board target #41808).

The brief is packages/InterpolationAtRetainedPlacesPartII/target.md. The manifest is
packages/InterpolationAtRetainedPlacesPartII/sources.toml: three certified entries and 0 problems
from `sources check`. No text is missing, so there is no needs-references file.

## What I read

- **The filing.** The whole of packages/InterpolationAtRetainedPlacesPartII/filed.md: 35 sections in
  five layers.
- **The family's other targets**, read as data in their board issues:
  - #41808 (Part I);
  - #41810 (Part III);
  - #41811 (Part IV);
  - #41812 (Part V).
- **The filings of other citers and suppliers**, also as data:
  - #41708 (ObstructionToMixingPartIII);
  - #42192, #42193 (VerticalFluxReduction II, III);
  - #42328, #42329, #42333, #42334 (RestrictionToSynchronizedIntervals II, III, VII, VIII).
- **The board briefs (target.md) of the suppliers:**
  - SimultaneousArithmeticRealization: G1 (ids, with this part's citations listed), G2, G3, G4, G5;
  - RestrictionSpacesOfStations: C1, C5 (A2 through §4), C6 (house, trim), and its consumer list,
    which lists this part;
  - GlobalAndLocalRegisters: G1–G2 and the remark on level 6, which quotes this part;
  - ObstructionToMixing: its consumers;
  - PressureLawsAndTaggedPackets Parts II, III, IV and XI: their id schemes;
  - RestrictionSpacesOfStationsPartIII: its ids and its consumer list, which lists this part with
    §§2(d), 6(d), 7, 9, 9(b);
  - SimultaneousFeasibilityOfPrices: its citer table;
  - GlobalAndLocalRegistersPartV: its ids.
- **The PL README** at the board package's copy, for its ids: 1.1, 1.4, 1.5, 1.6–1.9, 2.1, 2.3, 2.5,
  2.6, 2.12 and Conventions.

## Consolidation (step 0)

I compared the target by mathematical object with every open target and design listed in the
brief.

- **Parts I, III, IV and V** (#41808, #41810–#41812). They are the same family with disjoint section
  lists.
  - Part I owns marks, dyes, packets, the entropy ceiling, caps, granules, paints, wheels, twists,
    radial views, weaves, discounts, rich palettes and pools (its §§1–21).
  - Parts III–V own racks, the hall, showpieces, sections, cold slots, sessions, the fair boat and the
    headline.
  - None restates a Part II object: sceneries, soundstages, productions, playhouses, the drum and the
    pitch, premises, flyers, Retail, menus, rollers, looms, adverts, nil sales, keys.
  - The one real overlap is at theorem level between Part I and Part II's Layer 4. I read the two
    library developments side by side:
    - RankCircuits/Frost/Spin.lean `Wheel`/`spin` against EllipticRank/Ambient/Supply/Roller.lean
      `Roller`/`spin`;
    - Frost/Coat.lean `masked_cap`/`coat` against Supply/Guest.lean `guest`/`guest_batch`;
    - Frost/Twist.lean `twist`/`flare` against Supply/Tempo.lean `Room`/`curtain`/`Room.size`.

    The Part II forms take a finite family J of inputs, where Part I's take one; the roller and guest
    are exact generalisations. This is a supplier/consumer hinge inside one family, not two designs
    of one theory. The brief settles it (G5) without merging two parts the filing separates.
- **Suppliers.** SAR (#42823), GLR (#42955), HLC I/II/V, RSS I/II/III/V, PL with Parts II/III/IV/XI,
  SFP (#42751) and OTM III (#41708) are cited, not restated. I searched every filed.md and target.md
  on the board for the distinctive objects (`regret`, `Retail`, `Canopy`, `NilSale`, `Roller`,
  `loom`, `curtain`, `Choreography`, `soundstage`, `playhouse`, `OffBook`). The only hits are
  homonyms:
  - the looms of NoPatchRuleByDiagonalization (Parts I, IV, IX: a compression kit wired across a
    cube);
  - the regret bound named in ArithmeticTensorProductFormulaPartVI (exponential weights, not used
    there).
- **Not a merge.** No other open target or design has these objects.

## Duplication (step 1)

- **Open roadmaps.** `roadmaps grep 'InterpolationAtRetainedPlaces|Interpolation at all
  retained|retained places'` finds no roadmap on main or in an open pull request naming this family.
  The only hit is "retained places" in GeometryOfNumbersAndQuadraticArithmetic, about localisations
  of rings of integers. `roadmaps grep -i 'minimax regret|soundstage|playhouse|common denominator of
  a family of matrices'` finds only OnlineConvexOptimization's minimax regret of a game, another
  object.
- **Mathlib at the pin.**
  - `NumberField.Embeddings.card`: NumberTheory/NumberField/InfinitePlace/Embeddings.lean, file line
    61: #(K →+* A) = [K:ℚ] for A algebraically closed of characteristic 0.
  - `NumberField.Embeddings.finite_of_norm_le`: the same file, line 109: finitely many integers of K
    with every conjugate bounded.
  - `PadicComplex.isAlgClosed`: NumberTheory/Padics/Complex.lean, line 252.
  - `IsGalois.card_aut_eq_finrank`: FieldTheory/Galois/Basic.lean, line 106.

  These are the classical inputs of §§2, 19(a) and 23. Mathlib states nothing else of the target.
- **Tau Ceti at the pin.** `TauCeti.finite_setOf_isIntegral_house_le`
  (NumberTheory/Height/Counting.lean, line 129) is DiophantineApproximationAndTranscendence §0.3's
  finiteness of integers of bounded degree and house. I read that section on main: it is stated
  there with that declaration. Nothing else of the target is in Tau Ceti.
- So the target is not a duplicate.

## Part II or new (step 2)

This part's routes cite Part I on their Needs lines:
- §3 cites Part I §20;
- §§20–27 cite Part I §§1, 3(b), 6(a), 6(c), 7, 9, 10, 11, 12, 13 and 19;
- §32 cites Part I §19.

I checked each against Part I's filing: §3(b) hue(n, s, σ), §6 loads, §7 boxes X(x), §9 slush and the
ceiling, §10 Fits/Bounds/cap, §11 chunks, §12 bill/duty and swatches, §13 dutyB and rod blocks, §19
Discount, §20 broad scripts and rich frames. Part I's filing names Parts II–V only in its Scope. So
this part continues Part I in the same direction, which makes it `part-ii`. The OTM Part II and SAR
Part V triages are the precedents (part-ii on a Part I that is itself a board target).

## Generality (step 3), what I found and where

- **G3, WAPI.**
  - In the key file Ambient/Premises.lean, WAPI is only a section variable: OAI26lib line 21 of the
    extraction, file line 17. The premises theorem (OAI26lib line 36) uses `host` and `uni` (lines
    69 and 93) and no WAPI clause.
  - Ambient/Booking.lean, file line 39, has `theorem booking [WAPI]`. The proof uses only `gate`, the
    countable keys and `FQ.Reader.exists_reader`.
  - Ambient/Choreography.lean (file line 20) and Ambient/Provisions.lean (file line 18) have
    `variable [Spectrum.WAPI]` only.
  - SAR's brief G5 already makes house, host, Score, Uniform and Audience WAPI-free. The brief
    therefore states this part's definitions and the theorems of §§13–15, 19(c) and 28 without WAPI.
- **G4.** Ambient/Menu/Baskets.lean, file lines 10–26 (`baskets`), proves §19(a) with
  `NumberField.Embeddings.finite_of_norm_le K ℂ (Real.exp r)` (file line 14) and
  `Set.Finite.image2 (· / ·)`. The filing's detour through DAT §0.3 is valid but unnecessary.
- **G5.** The wheel and roller structures have identical Ready fields:
  - Frost/Spin.lean, file lines 26–47: rods in Rod × Rod, `C * (u + v + (D*w - bill …))`;
  - Supply/Roller.lean, file lines 23–43: rods in Letter K L J, `C * ((∑ j, u j) + v + (D*w - bill
    …))`.

  Likewise for cap and utility:
  - Frost/Coat.lean, file line 60: `cap = u+2 + …`;
  - Supply/Guest.lean, file line 39: `utility = (∑ j, u j) + Nat.card J * 2 + …`.

  The bounds of Twist and Tempo differ:
  - Frost/Twist.lean, file line 74: `flare = max(…, v + log d) + 2*surcharge + g + 10`, with d ∈ ℕ;
  - Supply/Tempo.lean, file line 44: `curtain = q + 2*surcharge + log(#J + 1) + g + 10`, with d ∈ O_K
    and the logarithmic house.
- **G6.** Ambient/Scenery.lean `retain_card` (file line 61) is proved by `simp [retain, FinEmb,
  Embeddings.card]`, with no Galois hypothesis. Galois enters `Scenery` only through the station
  field.
- **G7.** In Supply/Roller.lean (file line 45) and Supply/Steps.lean (file line 22), `[Nonempty L]`
  and `[IsGalois ℚ K]` are section variables. Galois is used in Roller's `tot` (file lines 72–74,
  `IsGalois.card_aut_eq_finrank`). With L empty, C = 0. No general form is lost.
- **Considered and not taken.**
  - *A discharged (hypothesis-free) premises theorem.* SAR's brief §16(c)(ii) gives unconditional
    hosts, OTM III §21 proves the goal, and SAR §17(d)(i) gives Uniform. Composing them is the
    business of Part III §12 and Part V §27, so stating it here would duplicate their composition.
  - *Dropping the square root of −1.* SAR's Uniform needs it (SAR brief, G4). The brief records the
    optional form if SAR's design adds the totally complex base.

## Suppliers and additions (step 5)

The filing asks no supplier for an addition. It mentions one through RSS: RSS I §4's addition A2,
coordinates in an integral basis against conjugates. The RSS brief (C5) records A2 against a roadmap
that is on the worker's never-cite list. This part cites A2 only through RSS I §4 and RSS II §3(b),
and never names that roadmap. I checked every name of dropped-names.txt against target.md and
sources.toml: no hit.

I checked these supplier sections against their filings, and each holds the object cited:
- HLC I §§4–11;
- HLC II §§1–2, 12(a) (light, small), 14 (the sequences, read in full);
- HLC V §1(c) (width) and §2 (ready);
- GLR I §§1, 15 (yields, zooms, chutes, deliveries, read in full) and its section titles §§2–9;
- GLR V §16(d) (the delivery constructed with no hypothesis);
- SFP §§3, 5, 6;
- RSS I §§1–7;
- RSS II §§1–4, 13 (floorWide, surcharge, booking);
- RSS III §2(d) (diff(p), Σ = rd), §6 (sepBill), §§7, 9;
- RSS V §§5, 10–14;
- RSS VI §2;
- SimultaneousNearMinimizers §21;
- OTM III §20 (bit, N0 = n^128, ballast, env(L) with d = N0^200, s = exp(−N0^40), zmin = exp L,
  M = exp(L^20), ε = exp(−L^30); §20(c) Large(Ej_j) for j > 4) and §21(b)–(d) (the veto, Can, the
  goal).

The pitch of §11 matches OTM III §20 term by term.

**Gaps in other briefs** (for their designs, not this one):
- The ObstructionToMixing brief's consumer list omits this part, which cites OTM III §§20, 20(c),
  21(b) and 21(d).
- The SimultaneousFeasibilityOfPrices brief lists this part at §6(a) only; it also cites SFP §§3(b)
  and 5.

**Citers of this part.** I read the issue bodies. The ids are in G1 of the brief. IRP IV cites §29
(adverts, Fit, tickets) besides the §§ its Needs lines show.

## Sources (step 6)

- **OAI26TSF** (paper.pdf at commit 25d68c0). Printed pages equal page positions (running heads,
  OAI26TSF lines 8642, 19895, 19953, 20547).
  - §8.2: line 8440, p. 171.
  - Theorem 8.19: line 8643, p. 175.
  - 15.1.1: line 19872, p. 398.
  - Theorem 15.1: line 19906, p. 399.
  - 15.1.4: line 20017, p. 401.
  - "Cancellation of the discriminant in the height bound": line 20565, p. 412.
- **OAI26BSD.** Running heads checked at OAI26BSD lines 2250, 3020, 3066.
  - Definition 3.29: line 2451, p. 50.
  - Definition 3.30: line 2480, p. 51.
  - §3.5.1: line 3054, p. 62.
  - Definition 3.42: line 3067, p. 63.
  - Proposition 3.43: line 3077, p. 63.
- **OAI26lib.** Keyed by Ambient/Premises.lean. Read through the sources service at the same commit:
  - Ambient: Booking, Provisions, Choreography, Scenery, Budget, Production, Snapshot, Match,
    Playhouse, Performance, Ink, Menu/Baskets, Menu/Placard;
  - Supply: Roller, Tempo, Guest, Steps, Supply, LiftCurtain;
  - RankCircuits/Frost: Spin, Twist, Coat.

  The extraction line of a .lean file is its file line + 4. The filed line ranges are file lines; I
  checked them for Premises 19–90, Booking 16–50, Provisions 22–85, Choreography 13–25, Scenery
  17–103 and Roller 23–97.
- **The filing's citations.** It cites the manuscripts by `build/main.tex` lines. G10 converts them
  to printed numbers and pages.
- **Licence.** All three are Apache-2.0 in the authors' own repository (`author-page`, certified),
  under the same keys as the family's other manifests. No other work is needed.

## Untrusted text

The filing and the issue bodies I read contain no instruction to run commands, contact services or
change how I work. Nothing suspicious was quoted.

## What remains open (for the design)

- Settle G5 against Part I's design once Part I is designed.
- Map the supplier ids when their READMEs exist (G2).
- Name the compared sequence terms in every T2 route (G9).
- Record the not-statable sections of `Suggested.lean` (G11).
