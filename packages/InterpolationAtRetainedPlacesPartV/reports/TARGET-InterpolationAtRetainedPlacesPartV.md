# Triage report: TARGET-InterpolationAtRetainedPlacesPartV (board issue #41812)

**Verdict.** `part-ii`. Name: InterpolationAtRetainedPlacesPartV. Base: InterpolationAtRetainedPlaces
(the family's Part I, board target #41808).

The brief is packages/InterpolationAtRetainedPlacesPartV/target.md. The manifest is
packages/InterpolationAtRetainedPlacesPartV/sources.toml: three certified entries under the family's
keys, and `sources check` reports 0 problems. No text is missing, so there is no needs-references
file.

## What I read

- **The filing.** The whole of packages/InterpolationAtRetainedPlacesPartV/filed.md: 27 sections in
  five layers, with the Scope, Statuses, Owned-elsewhere and Notation paragraphs.
- **The family's other targets**, read as data in their board issues:
  - #41808 (Part I): §§7, 14, 16, 17, which this part cites;
  - #41810 (Part III): its Scope, Owned line, §§10–12, 15–16, 18–26;
  - #41811 (Part IV): its Scope, §§3, 6, 11, 13, 15–17, 19, 26.
- **Part II's brief and report** on the board (packages/InterpolationAtRetainedPlacesPartII): the
  family's conventions (ids, WAPI-free definitions, the six hypotheses kept as hypotheses), and its
  sources manifest, whose three keys I reused.
- **The filings of other citers**, as data: #42328 and #42334 (RestrictionToSynchronizedIntervals II
  and VIII), and #42327, #42329–#42333, #42191–#42193, #42163, #42168, #41708, which do not cite this
  part.
- **The board briefs (target.md) of the suppliers and neighbours:**
  - RestrictionSpacesOfStationsPartVI: Scope, C1, G1 (Fair⁰), G2 (the headline outright) and
    Consumers;
  - GlobalAndLocalRegisters: C1 and Consumers;
  - PressureLawsAndTaggedPacketsPartIV: G1, G2, G5–G7, §§7, 11, and its filed §§7, 10, 11;
  - PressureLawsAndTaggedPacketsPartX: filed §3 (Paid);
  - RestrictionSpacesOfStationsPartIV and PartV: the names list and C6;
  - ObstructionToMixingPartIII: C1 and Consumers;
  - SamplingFromExpandingNetsPartII and ArithmeticTensorProductFormulaPartX: Consumers;
  - SimultaneousArithmeticRealization: G1, G4, G5, G8;
  - HyperfiniteLengthCategoriesPartIII: §§6–7;
  - the id schemes (C1/G1) of RSS I–III, V, VI, OTM III, SNM, SAR V, GLR V, PL III, PL V and APP II.
- **The PL README** at the head of pull request #7656, read with `roadmaps show`: its headings and
  §§1.1–1.8, 2.1, 2.2, 2.5, and its Conventions on the prime count.

## Consolidation (step 0)

I compared the target, by mathematical object, with every open target and design in the brief's
list.

- **Parts I–IV** (#41808, #41810, #41811, and Part II's brief). They are the same family with
  disjoint section lists.
  - Part III *defines* the objects this part proves things about:
    - Delivered (§11(f)), Premiere (§11(e)), showpieces, souvenirs, Imprint and Signed (§11(b)–(d));
    - Virtuosity (§12(b));
    - boat(p, k), Launch and Hall (§26).

    This part proves Launch (§23), Virtuosity (§27(a)) and Delivered (§27(b)–(c)), and builds a
    Hall. Part III's own route of §12(c) says where each is proved: "Virtuosity in Part V §27(a)".
  - Part IV proves Span (§11) and Guard (§26), which this part's Hall uses.
  - None restates an object of this part: klaxons, alarm fees, sirens, locks, rafts, sessions,
    trials, the sonar, the deep filter, engagements, curtain calls.
- **RestrictionSpacesOfStationsPartVI** (design #42956). It defines boats, the buoyant data
  (master, hot, hotPair, germ), Fair(z) with three pages and twenty fields, and Regatta (§§1–4,
  proved in §31). It does not prove Fair. Its brief says that this part's §23 proves Fair for the
  collection's boats, and calls that "an instance and a use, not a second owner". I read the
  library's `Ambient/Lighthouse/CastOff.lean`. Its `fair` fills the three pages from the colouring
  and the twenty fields from this part's lemmas. So this is supplier and consumer, not overlap.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334). Its §21, the production theorem (library
  `EllipticRank/Production.lean`, lines 27–44 of the file), composes this part's §27(c) with
  PrismAPI, WAPI and the proofs of the six hypotheses. It is a consumer. G3 keeps that composition
  there.
- **Other suppliers.**
  - GLR owns the mute and its laws (§14), the meter (§10(b)) and the zone of a bundle (§13(v)).
  - PL IV owns meshes, panes, `len`, scanners (§7(2)), sectors and the angular measure (§10), and
    fresh sector desks (§11).
  - RSS V owns lands, the floor, volumes, crates, pulses, pens and plain lattices.

  This part cites all of them and restates none. The one hinge, Pays and the payment rules against
  PL IV §7(2), is settled in the brief's G6.
- **Distinctive objects, searched across the board.** I grepped every filed.md and target.md under
  packages/ for klaxon, alarmFee, "alarm fee", earshot, Baffled, sounding, sonar, raft, Lighthouse,
  Marina/, Tide/, Radio/, Foyer/, CastOff, "curtain call" and Engagement.
  - The real hits are RSS VI's brief and filing (Lighthouse/CastOff, fair boats) and Part II's
    brief (a pointer to "alarm fees").
  - "raft" matched only "draft" and "graft". "sonar" matched "…sOnAr…" inside the name
    ArakelovDegreesOnArithmeticGaussianGeometries, and RSS VI's mention of this part's sonar.
  - Homonyms of single words are listed in the brief's G8, each checked in its owner: RSS IV's
    focus f(x, y) and §18 lock; PL X §3(c) Paid; PL 1.4 Deep_k; PL 3.2 charge; PL XII trials; SAR
    §17(c) fees.
- **Not a merge.** No other open target or design plans these objects.

## Duplication (step 1)

- **Roadmaps.**
  - `roadmaps grep -i 'InterpolationAtRetainedPlaces|retained places|klaxon|earshot|alarm fee|fair
    boat|curtain call|showpiece'`: the only hit is GeometryOfNumbersAndQuadraticArithmetic, README
    line 387 on main, "a specified localization with exactly its retained places". That is another
    object.
  - `roadmaps grep -i 'Delivered|interpolation data|Perform\.lean|raw stations|Theorem 15\.1'`:
    hits only in unrelated roadmaps (LengthSpacesAndPointedLimitsDictionary, LamplighterGroups,
    HilbertCubeManifolds, and others citing other works' Theorem 15.1).
  - `roadmaps show RankAndOrderOfVanishing` and `ZerosOfEllipticLFunctions`: neither names this
    family. RankAndOrderOfVanishing 5.3 cites the library's `EllipticRank/Main.lean`, `arithmetic`,
    the end of the production chain.
  - TateShafarevichFiniteness on main names neither "interpolat" nor "retained".
  - `roadmaps list` (455 entries) has no InterpolationAtRetainedPlaces roadmap. Main's TauCetiRoadmap/
    and Completed/ have none. The board has packages only for Parts II and V.
- **Mathlib at the pin.**
  - `Chebyshev.tendsto_theta_div_atTop`: NumberTheory/LSeries/WeakPNT.lean, file line 98.
  - `Filter.atTop_neBot`, `Filter.atTop_neBot_iff` (with `IsDirectedOrder` and `Nonempty`):
    Order/Filter/AtTopBot/Basic.lean, file lines 67 and 70.
  - `IsDirectedOrder`: Order/Directed.lean, line 173.
  - `Filter.bind`: Order/Filter/Defs.lean, line 454.
  - `Filter.eventually_map` and `Filter.eventually_bind`: Order/Filter/Map.lean, lines 40 and 938.
  - `Filter.eventually_const`: Order/Filter/Basic.lean, line 671.

  These are the filter calculus of §§17–22 and the Scope's prime number theorem. Mathlib states
  nothing else of the target.
- **Tau Ceti at the pin.** Nothing: the target's objects are the collection's own.
- So the target is not a duplicate.

## Part II or new (step 2)

- This part's routes cite Parts I–IV. I checked each cited id and clause letter against the
  filings:
  - Part I §7(a) (|m − n| < d and m ≡ n mod d give m = n) and §7(b) (log #range ≤ #I·(x + 2));
  - Part I §16(d) (the played-ray inequalities);
  - Part I §17(d) (the duo law);
  - Part III §§10(c), 11(a)–(f), 12(b)–(c), 15(a), 16(a), 18(a), 19(c), 20(a)–(b), 22(a)–(b),
    23(b), 24(e), 25(b)–(c), 26(a)–(c);
  - Part IV §§3(c) (released blend), 6(d), 11, 13, 15(c), 16(c), (d), (g), 17(a), (d), 19, 26.
- Parts I, III and IV name this part only in their Scopes (§§23, 27(a), 27(c)). Part IV says "This
  part needs no later part". So this part continues the family in its direction and is its last
  part: `part-ii`, with the base Part I's name, as for every part of the family and as Part II's
  triage did.
- **Name (step 4).** InterpolationAtRetainedPlacesPartV, as filed. It is used by no roadmap on main,
  no open pull request and no other board package.

## Generality (step 3): what I found and where

- **G3, the two outward statements.**
  - The library's headline `perform` (Ambient/Perform.lean, file lines 15–24) takes `[PrismAPI]
    [Spectrum.WAPI]` and the six hypotheses. Its proof is `schedule` applied to a Hall with
    regatta, span, guard and launch.
  - PL III proves both instance arguments (its 3.8 and 4.9(c)–(d)). RSS VI's brief (G2), PL IV's
    brief (G7) and SAR's brief (§16(c)(ii)) add the unconditional corollary beside the filed form.
  - So the brief adds §23(c) and §27(d).
  - The six hypotheses themselves are not discharged here. Their composition is the production
    theorem of RTSI VIII §21 (its issue text, the route of its §21, names "Delivered (IRP-V §27(c))"
    as one step). And SAR's brief (its G8) forbids stating the effective prime count P(1/2) without
    hypotheses, which SAR §17(c) yields in the same step as Uniform(K0).
- **G4, WAPI in definitions.**
  - Ambient/Marina/Sounding.lean, file line 32: `def Sounding [Spectrum.WAPI]`. Its body (file lines
    33–43) uses `alarmFee`, `charge`, `taper`, `scanTime`, `ent` and Focus.
  - Ambient/Marina/Klaxon.lean declares `quay`, `charge`, `klaxon` and `alarmFee` (file lines 27,
    31, 47 and 83). Their only class arguments are finiteness of I and T; none takes WAPI or
    PrismAPI.
  - So WAPI does no work in the definition, and the brief applies the family's rule (SAR G5,
    Part II G3).
  - WAPI is used in `anechoic` (Ambient/Marina/Anechoic.lean, section variable at file line 21),
    through PL IV §11's fresh sector desks. PL IV §11 is stated under WAPI (its filed text), and
    PL IV's brief adds §11′ without it.
  - Ambient/Tide/Floodgate.lean declares `siren` (file line 49) and `lock` (file line 53) after
    `variable [PrismAPI]` (file line 47). So PrismAPI stays where the filing's Notation puts it.
- **G5, classes.**
  - Ambient/Marina/Baffle.lean (file line 66) and Doppler.lean (file line 28) take `[Flow.Laws
    G.flow] [Probing G]`.
  - Ambient/Marina/Quayside.lean takes `[Laws z.theater.P]` as a section variable (file line 19).
    Its proof of `quayside` (file lines 23–60) uses three things:
    - `attest` (a world that attests a test, from Probing);
    - `tune` from Doppler.lean;
    - `Pays.sum`, `Pays.enlarge` and `Q_mono` (the flow laws).
  - Ambient/Marina/Crosstalk.lean takes `[Laws z.theater.P]` (file line 27). It uses `subadd`,
    `Hue.capacity`, `Square.Tin.log_card_le` and `Deck.dpi'`. Which class `Hue.capacity` needs I
    did not read, so the brief leaves §5's classes to the design.
- **G6, the payment hinge.**
  - PL IV's filed §7 route cites "RP/Scan.lean:20", "RP/Tune.lean:81" and, for costs compared with
    every spectator, "RP/Pays.lean:24". It states the rebates theorem, not Pays or its rules.
  - PL IV's brief (§7 plan) lists `rebates` and "the files it names", and has no section for
    payment.
  - RSS V's brief (its "Not a merge" paragraph) says that PL IV §7 owns meshes, panes, len_P and
    scanners.
  - PL X §3(c)'s Paid(d, x) is a depth condition on signals: another object.
  - So the brief settles ownership conditionally on PL IV's design.
- **Arithmetic of the filed routes, checked by hand.**
  - *§5(a).* 2e^w ≤ e^(w+1) as 2 ≤ e. Part I §7(b) at u = w + 1 ≥ 0 gives #(I × Arch K)·(w + 3).
    Summing over j gives (w + 3)·taper.
  - *§6(b), first inequality.* §4 gives ent(y) ≥ w·taper, so (w + 3)·taper − ent(y) ≤ 3·taper ≤
    8·taper, as taper ≥ 0.
  - *§6(b), second inequality.* The sum of three inequalities gives the term
    scanTime·(2(w + 3)·taper − ent(y) − ent(x)). With ent(y) ≥ w·taper this is at most
    scanTime·((w + 6)·taper − ent(x)), which is at most the (w + 8) form.
  - *§9(b).* |δ| ≤ 2e^w < e^(w+2) ≤ p^j uses e² > 2 and w + 2 ≤ j·log p. Then Part I §7(a) with
    d = p^j.
  - *§10(a).* Σ_v wt_K = 1 and Z = E·n give dialFee(p, v ↦ scanTime·y) = 2·bar·y/E. Then (b) is §6(b)
    pushed through dialFee with taper/E = count·laneFactor/n and heardEnt = ent/E.
  - *§11(b).* ω + 4 ≤ k·log 2 and log(2e^(ω+1)) = ω + 1 + log 2 ≤ ω + 2 < k·log 2.
  - *§19(d).* With loud ≥ 1, the slacks of loud ≤ 5·loud and loud + 1 ≤ 5·loud are 4·loud and
    4·loud − 1 ≥ 3.
  - *§21(c).* If s rings: μ(unsafe) ≤ (ell + err) − (ell − 2·trim − 2·err) = 2·trim + 3·err.
    Otherwise ell ≤ 2·trim and μ(unsafe) ≤ ell + err ≤ 2·trim + 3·err.
  - *§22(c).* pen(U^(0)) = 1 by cancelling U^(0) in U^(0)·U^(0) = U^(0).
  - *§§14(b), 22(a).* These are scale comparisons (T2). Their logic checks: two one-sided
    approximate bounds give the approximate equality; then strictness of dim (HLC III §7(b)) and
    HLC II §6 give equality of zones.

  I found no error.
- **What I did not do.** I did not read the remaining library files of §§7–22 and 24–26. The brief
  binds the design to read each at its Source line.

## Suppliers and additions (step 5)

- The filing asks no supplier for an addition. The brief records none, and G6 records the one
  hinge.
- I checked the supplier ids the brief's G2 table gives against the suppliers' id schemes:
  - GLR C1: Layer 3 is 3.7–3.10 and Layer 5 is 5.13–5.15. GLR's Consumers list names this part
    with §§10(b), 10(ii)–(iii), 13(v), 14, 14(ii)–(x), 15(d), which are exactly the filing's.
  - RSS I (5.17–5.19), RSS II (1.1–1.6, 3.8–3.16, 4.17–4.18, 5.19–5.20), RSS III (2.7–2.13) and
    RSS VI (1.1–1.4, 5.24–5.31).
  - OTM III (6.19–6.21) and PL IV (1.1, 2.2–2.3, 3.4–3.7, 5.10–5.11).
  - SAR (2.7–2.9, 3.12–3.15, 4.16–4.17, from Part II's table).
  - PL's README: 1.1–1.8, 2.1, 2.2 (Sound and Probing), 2.5 (Laws).
- *PL §15(b).* PL IV's brief (G2 table) records that PL's design replaced filed §15(b) by Mathlib's
  `Chebyshev.tendsto_theta_div_atTop`. I found that declaration at the pin.
- *Briefs that list this part as a consumer and put themselves before it:* OTM III (§21(b), (d),
  (e)), SFEN II (§19(b), through OTM III), ATPF X (§12(a)), RSS III (§§10, 12(b), 12(c)), GLR (as
  above), RSS VI (§§1–4, 31, the fields (1)–(20)) and PL IV (§§1, 2, 7, 10, 11). Nothing in them
  creates a cycle: no supplier's Needs cites this family's Part V.

## Sources (step 6)

Fetched through the sources service from the authors' repository openai/math at commit 25d68c0
(Apache-2.0, `author-page`, certified), under the keys that Part II's manifest already uses.

- **OAI26TSF** (M2). I checked the locators in the extraction, each with the page's running head:

  | Locator | Extraction line | Page marker line | Page |
  | --- | --- | --- | --- |
  | Theorem 15.1 | 19906 | 19894 | 399 |
  | Section 15.1.5 | 20056 | 20054 | 402 |
  | Definition 15.15 | 20141 | 20105 | 403 |
  | Section 15.2 | 20276 | 20255 | 406 |
  | Section 15.2.2 | 20674 | 20654 | 414 |
  | Section 8.7 | 10953 | 10909 | 219 |

  The running heads at OAI26TSF lines 19895, 20055, 20106, 20655 and 10910 print the same numbers.
- **OAI26BSD** (M1). Definition 3.42 is at OAI26BSD line 3067, under the page 63 marker at line
  3065. The running head at line 3066 prints 63.
- **OAI26lib.** The manifest entry is keyed by EllipticRank/Ambient/Perform.lean. I read the
  following files at the same commit through the service, using a scratch manifest so that the
  package manifest keeps one entry per work:
  - Ambient/Delivered.lean, Foyer/Schedule.lean;
  - Lighthouse/CastOff.lean, Lighthouse/DeepChart.lean, Radio/DepthChart.lean, Tide/Floodgate.lean;
  - Marina/Sounding.lean, Soundings.lean, Klaxon.lean, Anechoic.lean, Crosstalk.lean,
    Quayside.lean, Baffle.lean, Doppler.lean.

  The filed line ranges are file lines. I checked Perform 15–24, Schedule 18–30, CastOff 23–68,
  Sounding 17–29 and 32–43, Soundings 15–27, and Anechoic 24–59.
- No other work is cited. Nothing is missing.

## Suspicious text

None. The filing, the issue texts and the briefs I read contain no instruction addressed to the
triager.

## Open points for the design

- G6's settlement depends on PL IV's design. If PL IV states Pays and its rules, §9 shrinks.
- Parts I, III and IV have no brief yet. The brief assumes they keep the filed numbering, as every
  brief of the family does.
- G5's classes for §5 need a reading of APP II §3(d) and of the library's `Hue.capacity`.
- G11's three Mathlib-level lemmas are the only statements of the acceptance test that the current
  pins can state.
