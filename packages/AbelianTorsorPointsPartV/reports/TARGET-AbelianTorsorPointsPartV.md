# Triage report: TARGET-AbelianTorsorPointsPartV (#45389)

**Verdict: `part-ii`, name AbelianTorsorPointsPartV, base AbelianTorsorPoints.** The scope is the
whole filing (§§1–16). Three corrections bind the design:
- C2: the TateShafarevichFiniteness citations name sections that do not exist.
- C3: the Bertini instance is SmallSections 4.12(b), and the class of place data is closed by
  LocalDifferents 3.8(g).
- C4: the action calculus is cited from AmbientAbelianVarietiesPartV 1.1 and EllipticCurveTorsorPoints
  3.7(e).

One general statement is added: G1, every finite set of primes (new 6.15(d)).

## What I read

- The whole filed text, `packages/AbelianTorsorPointsPartV/filed.md`: §§1–16, the motivation, the
  sources and the licence.
- The family's Part I triage (`packages/AbelianTorsorPoints/target.md` and its report), for the
  family conventions: filed § = minor id, and C3, the Bertini layer out of Part I.
- The board issues, read only (`gh issue view`):
  - Parts II (#45386), III (#45387), IV (#45388) and VI (#45390) of the family, for the sections this
    part cites and for citations of this part;
  - SmallSectionsOnAmbientAbelianVarietiesPartIV (#45363), which has no triage file on this board.
- The triage files on the board of every supplier:
  - LocalDifferentsThroughEmbeddings I–II;
  - AmbientAbelianVarieties I–V;
  - SmallSectionsOnAmbientAbelianVarieties I–III;
  - ArcsAndDiscsOnAmbientAbelianVarieties II–III;
  - EllipticCurveTorsorPoints I–IV.
- The READMEs on the board of PressureLawsAndTaggedPackets (Part I) and its Part III (open pull
  requests #7656 and #8415).
- TateShafarevichFiniteness on main (README headings and Scope), and the package
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses on the board.
- The merge order `merge-order/ORDER.txt`, the board-packages index (no package under review) and
  the open pull request list.

## Consolidation (step 0)

No open target or design plans the same theory.
- **AbelianTorsorPointsPartVI** (#45390) consumes this part. Its "Owned elsewhere" list cites
  "Part V of this roadmap: §1 (…), §1(e), §3 (Input, Fine, Output), §15". Its sections cite
  §1(a), (b), (d), (e), §3(b), (c) and §15. It restates none of them. Its own objects (arenas,
  switches over arenas, dynamical data, catalogs, the stage) are not in this filing.
- **AbelianTorsorPoints I–IV** supply the classes. None cites this part except in the family's
  opening paragraph, which names "Part V §15" as a headline. That is prose, and it is why C7 asks
  that only "Downstream" prose name consumers. I searched each issue text for "Part V" not followed
  by "I".
- **EllipticCurveTorsorPointsPartIV** (design #43350) is the elliptic analogue. It proves the
  approximation property of EllipticCurveTorsorPoints 3.13(d) for metrized theta models over ℚ.
  - The constants differ in every clause (target.md, No merge).
  - Neither statement implies the other: the abelian Input asks more hardness (exp(P^101) against
    P^(10B)), and its Output promises a smaller frequency (X^60/P = X^(−140) at g = 1 against
    X^(−40)).
  - So this is not a merge and not a duplicate. Only the base parameter, `Often` and its
    monotonicity are shared, and they are cited.
- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (#45363) owns everything this part's §§8, 11, 14
  take from it (sections, fees, SmallSec, Target/Near, rounding at two primes, the dimension bound,
  TubeBound, PlainAPI, API, Report, Bound, the class of uniform bounds, the plain bound, the
  instance). This part restates none of it. A consumer is not a second owner.
- **AmbientAbelianVarietiesPartV** (#45417) owns twists, killed, r-hard, good inertia, and division
  and grid fields (filed §§1–4, 7 there). This part quotes their statements in §10 as filed and
  cites them.

## Is it planned already? (step 1)

- **Roadmaps.** I ran `roadmaps grep -i` on the open heads and main for "prescribed reductions",
  "ordinary request", "class of approximation", "approximation property", "fine field", "ordSw",
  "majority orbit", "two prescribed", "Points and their fields" and "points on (twists|torsors)".
  - "ordinary request", "class of approximation", "majority orbit" and "Points and their fields":
    no match anywhere.
  - "prescribed reductions": Completed/PolynomialGaloisGroups (reductions of a polynomial) and a
    bulk pull request; other objects.
  - "points on (twists|torsors)": HyperellipticCurves (Stoll on twists of hyperelliptic curves); not
    this.
  - "fine field": ArithmeticStatisticsPartIV and DiffusionODESamplerGuarantee, as words only.
  - "ordSw", case-insensitive: substrings of identifiers in ShortGRH/CohomologyOfFunctorsOnTestRings
    and a bulk pull request.
  - No roadmap on main or at an open head states requests on twists, an approximation class or the
    theorem.
- **TateShafarevichFiniteness (main).** It has sections 1.1–3.5 only. Its Scope and ownership
  paragraph declines the collection's ambient formulation, and it states no request.
  **TorsorPointsAndPairingIncrementsForTateShafarevichClasses** (board package) states the native
  reduction and Selmer statements. Neither owns the target.
- **Libraries.** The objects (parameters of the abelian case, Input/Fine/Output, budgets, origins,
  marks, families) are the collection's. Mathlib and Tau Ceti have neither these nor ambient abelian
  varieties. The two Mathlib lemmas the filing names exist at the pin:
  - `Set.ncard_union_add_ncard_inter` (Mathlib/Data/Set/Card.lean);
  - `one_add_mul_le_pow`, Bernoulli for a ≥ −2 (Mathlib/Algebra/Order/Ring/Pow.lean).

## Why `part-ii`

The filing names AbelianTorsorPoints a six-part family. Part I is triaged `design` as its base
(DESIGN #45433). By the family convention, recorded for the PLTP, SAR, Resolution, ECTP and LDTE
families, a later part is `part-ii` on Part I even when it cites Part I only lightly. Here Part I's
packet class and its instance enter through the table of §15.
- This part's edges all run from earlier parts: Parts I–IV, the AAV, SSA, ADA, LDE and ET designs,
  and PLTP I and III.
- None of them uses this part. I checked every supplier's text for citations of it: none, beyond
  the family paragraph.

## Checks of the cited sections (C2, C3)

Every filed citation was checked against the supplier's triage file and its filing, at the triage's
ids. All were found as cited, except the TateShafarevichFiniteness ids.
- **TateShafarevichFiniteness §4(a), §4(b), §6(iv): absent from main.**
  - The README has 1.1–3.5. No open pull request revises it: no TateShafarevichFiniteness entry in
    `roadmaps list` or in the open-PR index.
  - AmbientAbelianVarietiesPartV's triage (its C2) already remapped the same filed ids:
    - twists to its 1.2;
    - simple to its 3.10(e), where the filed definition includes X ≠ 0, which the §15 route "X
      simple has a nonzero point" needs;
    - standard to AmbientAbelianVarietiesPartII 5.4(b);
    - (J) to its 3.11(a), NoSimpleBad.
  - "Edges and tags as in §6(iv)": the formulas are EllipticCurveTorsorPoints 1.1(c), filed §1(c),
    on (ℤ/D)². The abelian Lean defines its own `IsEdgeV`, `tagV` and `horizV` on Γ = (ℤ/D)^(2n)
    (SF/Base.lean). So 1.1(b) states them, with a Compare line.
- **LocalDifferentsThroughEmbeddings.**
  - Its C1 keeps filed numbers: 1.1(d), 1.2(b), 2.3(a), 2.4(a)–(b), 3.8(a)–(b), 4.10–4.12, all as
    cited.
  - Its G1 makes the class of place data a theorem, 3.8(g), T1 by routes through
    RestrictionSpacesOfStationsPartIII, PressureLawsAndTaggedPacketsPartIII,
    RestrictionToSynchronizedIntervalsPartII and Tau Ceti. So the filed "one deep term" is planned
    there, and C3/C4 cite it.
- **LocalDifferentsThroughEmbeddingsPartII.** Its G1 table: filed §1(a), (c) → 1.1; §1(b) → 1.3.
  Laws 4, 7 and 12 keep their numbers.
- **AmbientAbelianVarieties I–V.** The cited ids exist:
  - I 2.6(a)–(b), 2.8(b);
  - II 5.4(b);
  - III 1.1(a), 1.3, 2.6(b), (c), (e), 2.7(c), 2.8(a)–(c), 2.10(c)–(d);
  - IV 1.3(d), 1.4(d), 2.6(a)–(b), 2.7(b), with 2.7(e) as a closure without class argument;
  - V 1.1(a), (e), 1.2(a), 1.4(a), (d), 2.7(d).

  The filed quotations in §10 match AAV V's filed §§4(a), (d) and 7(d) (read in its filed.md).
- **SmallSectionsOnAmbientAbelianVarieties I–III.**
  - I: 2.5(a), 3.8(a), (d), 3.11(b)–(c), 4.12(a)–(b).
  - II: 4.15(b), its Layer 4 being 4.11–4.15.
  - III: 3.9(c)–(d). Its conventions (i), (iv) are, by its C4, EllipticCurveTorsorPoints 3.7(e),
    and (ii)–(iii) are its 3.8a, or AmbientAbelianVarietiesPartV 1.1(b)–(c) by that triage's C4.
    Hence this triage's C4.
- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (its issue).
  - §1(a)–(c), (h), §6(b)–(c), §7(a), §9(a)–(c), §10(a)–(c), (e), §17(b) and §18 exist, with the
    content quoted in this filing.
  - §9(c), the switch field of API, has exactly the hypotheses §14's route lists: F ≤ K, T-defined
    u, height(u) ≤ 1, τ rational over K, D·τ = 0, adelicCost K ≤ L, C ≤ p, 0 < m, C ≤ L,
    log p·(m/L)^(g+1) ≤ 2, log p ≤ L, 1 ≤ M, killed by M, and Hard((L·D + 2)^C).
- **ArcsAndDiscs.** II §19 is the SmoothKit instance (`SAV.smoothKit`, Smooth/Discharge.lean). III
  2.14(c) is the DiscKit instance.
- **EllipticCurveTorsorPoints I–IV.** I 1.1(a), (c), 3.7(e), 3.13(a)–(d); II 1.1(a), representative
  pads; III 3.11(e), PadIso; IV 1.8(a), `Often.mono`.
- **PressureLawsAndTaggedPackets I and III.** The heading is "Conventions" in both READMEs. Part I
  defines R_K = log abs(d_K)/n_K; Part III defines "Unram(K, p) means p ∤ disc K".
- **The family's Parts II–IV** (their issues). All cited sections exist with the content this filing
  uses:
  - Part II: §11(a) Lifting, §11(c) instance; §12(b) PatchKit, §12(c) theorem; §13(a) Success,
    §13(b) Target with p ≥ (L + 2)^C, §13(d) instance with the nine class arguments; §14(a)
    MajorityKit, §14(b) theorem.
  - Part III: §1 the class of small sections for a seed, §4, §9 its term, §19(b)–(c) traps, §21(a)
    the class of an origin of small height, the same clauses as this filing's §10(b), and §21(b)
    its instance.
  - Part IV: §1 the index class, §7(b) its term, §13, §15, §17(b) the term of API.

## Checks against the library and the manuscript

- **OAI26lib** (commit 25d68c0), fetched through the sources service. The key file is
  Seed/Request.lean (manifest). Twenty-nine further files went into a scratch manifest only:
  - SF/Base;
  - Seed/{Schedule, FieldBudget, Prelim, Stages, Extract, Center, Pay, Origins, GlobalTuple,
    Harvest, Roots, End, Proof, Assembly};
  - Finiteness, Bridge;
  - Mark/Proof, Seed/Inner/{MajorityProof, PatchProof}, Seed/Span, Seed/Auxiliary/Main,
    Seed/Volume/Theory, Seed/Index, Seed/Index/Interface, Seed/Small/Proof, Seed/Trap/Main, NN/Proof,
    Torus/Instance.

  Results:
  - The filed line locators are file lines. The service's text has a four-line header. Each lands
    on the declaration it names, for example:
    - Request.lean: `Input` 23, `Fine` 34, `Output` 47, `Requests` 58, `Approximation` 71
      (OAI26lib lines 27, 38, 51, 62, 75 of the service's text);
    - Proof.lean: `approximation` 15;
    - Assembly.lean: `stageTwo` 27;
    - Finiteness.lean: line 39 is `letI : Approximation := stageTwo` inside `afterBaseChange`;
    - Bridge.lean: `noSimpleBad` 45;
    - SF/Base.lean: `realize` 237;
    - Schedule.lean: `ordSw` 15, `ell` 18, `cost_identity` 42, `fraction_inter` 80;
    - Origins.lean: `divide` 21, `origins` 34; Roots.lean `roots` 74; End.lean `make` 25.
  - The definitions of Input, Fine, Output, Requests and Approximation match filed §3 clause by
    clause. `ParamV` matches filed §1(a): `stepsAux dim` = 200·B·(1 + dim)·dim. `Safe` and `safe`
    match §5(b): S₀ = {2} ∪ the primes where some slack is not 1.
  - The class-argument lists of the §15 table match the declarations:
    - Mark/Proof `Lifting` with NNData, NNTheory, SmoothKit, MetricKit, DiscKit, PacketKit;
    - `Target` with these plus BertiniTheory, PatchKit, Pads;
    - `majorityKit` with MetricKit, DiscKit, NNTheory, PatchKit, Lifting, Pads;
    - `patchKit` with NNData, MetricKit, SmoothKit;
    - `Span.api` with NNData, MetricKit, Pads, TorusKit, NNTheory, Lifting, IndexTheory;
    - the Auxiliary instance with MetricKit, TorusKit, SeedSmall.Theory, Trap.Theory, NNData,
      Volume.Theory;
    - `instanceTheory` with NNData, CI.Theory, MetricKit, TorusKit, NNTheory;
    - `indexTheory` with none; SeedSmall `theory` with MetricKit;
    - the Trap instance with NNData, NNTheory, MetricKit, DiscKit, SmoothKit, BertiniTheory,
      SeedSmall.Theory;
    - Torus/Instance `TorusKit` with DiscKit.
  - In `approximation`, S₀ is `safe X`, which depends on X only. This is the observation behind G1.
- **M2 (OAI26TSF)**, the same file and sha256 as the family's other manifests. Printed pages equal
  page positions; the running heads of pp. 17, 18, 19, 28, 32, 34–37 were checked. Locations:
  - Definition 2.2, p. 17 (OAI26TSF line 830);
  - Proposition 2.4, p. 18 (line 858);
  - Proposition 2.6, p. 19 (line 905);
  - §2.4, p. 28 (line 1373), with Lemma 2.13 (line 1381);
  - Lemma 2.14, p. 32 (line 1552);
  - Lemma 2.16, p. 34 (line 1658);
  - §2.7, p. 35 (line 1705);
  - §2.8, p. 36 (line 1781);
  - Definition 2.17, p. 37 (line 1800).

  The numbers in filed §16 (the asymptotics of P, l, f, the range of D, the two height bounds, the
  period condition, log[L_z : ℚ] ≪ P^103, (2.1)) agree with Proposition 2.4.
- **The filed routes.** I re-derived the arithmetic of §§1, 2, 4, 5, 9, 11, 12 and the hypotheses
  matched in §§10, 13, 14. Examples: ℓ = r^(30000(1+n)) = P^300; (X^100/P)·ℓ^n = ordSw^n;
  nc ≤ Y² ≤ P^90 = ℓ·loss; 401·P^210 ≤ P^300; the three budget steps;
  height(a + b′) ≤ 2(1 + X²P)/D² ≤ P²/D² since P ≥ X^200; XRℓ + 4ℓ ≤ limit;
  adelicCost M ≤ Y(P^300 + 3P^305) ≤ P^320. No error found.

## Generality (G1)

The filed headline quantifies "there is S₀ such that for every finite S ⊇ S₀". The statement holds
for every finite S: Input contains log p ≥ P, and P → ∞ along large(g) (filed §1(d)). So, for
large u, p avoids any fixed finite S₀, and Input(S) gives Input(S ∪ S₀). Fine is antitone in the
set, so Output(S ∪ S₀) gives Output(S). G1(i) is this step with no class argument. G1(ii) is the
resulting form of the theorem, F₀ = ℚ and no exceptional set (new 6.15(d)).
- Other directions were considered and not taken.
  - Dropping "simple": the index class and the switch field of API need it.
  - The manuscript's every D ≤ P^B: the route needs D to be a power of 2 and the primes dividing D
    to be in the safe set, and no consumer needs it. It is recorded in Scope and R6.
  - Arbitrary F ∈ Amb: Fine needs number fields K ⊇ F.

## Sources and references

- `packages/AbelianTorsorPointsPartV/sources.toml` has OAI26TSF and OAI26lib, both author-page and
  certified. They have the same keys as the family's other manifests, with the authors, title, year
  and version_note added by hand in the family's wording.
- No text is missing, so no `needs-references.toml` was written.
- The extra Lean files were fetched into a scratch manifest only; they are not keys of this roadmap.

## Notes for other jobs (for the worker to forward)

- **AbelianTorsorPointsPartVI's triage:** cite this part at 1.1, 2.3 and 6.15. G1 (6.15(d)) lets it
  use its own finite set S without enlarging it.
- **SmallSectionsOnAmbientAbelianVarietiesPartIV's triage:**
  - its §§7(b) and 9(c) cite "TateShafarevichFiniteness §4(a)" for twists. Remap to
    AmbientAbelianVarietiesPartV 1.2(a), as here;
  - its "Part III conventions (iv)" is EllipticCurveTorsorPoints 3.7(e).
- **AbelianTorsorPointsPartII–IV triages:** the family paragraph's "Part V §15" is prose. Keep it off
  Needs lines.

No passage of any fetched text gave instructions; nothing suspicious was found.
