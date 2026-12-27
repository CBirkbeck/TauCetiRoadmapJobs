# TARGET-SimultaneousTranslatedFlagsPartIV — triage report

**Verdict:** `part-ii` of SimultaneousTranslatedFlags, under the name SimultaneousTranslatedFlagsPartIV.
The brief is `packages/SimultaneousTranslatedFlagsPartIV/target.md`. Its conventions are C1–C10 and its
general targets G1 (units at the primes above p, new clause 2.5(i)) and G2 (§8(g)–(j) without the
class of place data, new clause 3.8(k)).

## 1. What I read

- The whole filed text (`packages/SimultaneousTranslatedFlagsPartIV/filed.md`), compared with the body
  of board issue #46449: same text.
- The briefs of Parts I and II (`packages/SimultaneousTranslatedFlags/target.md`,
  `packages/SimultaneousTranslatedFlagsPartII/target.md`) for the family's conventions. Both use
  `Base: SimultaneousTranslatedFlags` and ask that each later part be triaged `part-ii`. Every other
  triaged later part on the board (for example AbelianTorsorPointsPartIV, AbelianCategoriesWithLengthPartIV)
  also names the first part as Base.
- Part III's filed text (board issue #46405, claimed, no file on the board), all of §§1–10.
- The supplier texts at their current heads or board files: RestrictionSpacesOfStations (#9131),
  RestrictionSpacesOfStationsPartII (#9230), RestrictionSpacesOfStationsPartIII (#9112),
  EllipticCurveEnvironments (#9292), LocalDifferentsThroughEmbeddings (#9539), RankAndOrderOfVanishing
  (#7620), ZerosOfEllipticLFunctions (#7622), all through `roadmaps show`. Also the board files of
  SimultaneousVerticalRestriction (brief and filed text), IndexBoundsOnSubquotientsPartII (brief and
  filed text), RestrictionToSynchronizedIntervalsPartII (package README), EllipticCurveEnvironmentsPartIII
  (design README), EllipticCurveEnvironmentsPartVII (brief and filed text) and HyperfiniteLengthCategories
  I–III (design READMEs). IdelicReciprocityCountsAndCyclotomicClassGroups was read on main.
- The six restated Lean files and four located ones, read through the sources service (§6).
- M1 through the sources service (§7).

## 2. Consolidation: other targets and designs

- **The six files.** I searched for `Freeze/Torch`, `Freeze/Safe`, `Freeze/Cooled`, `Freeze/Wind`,
  `Freeze/Plain` and `Freeze/Swell`:
  - over every `filed.md`, `target.md`, `README.md` and `design/README.md` under `packages/`: no hit
    outside this package;
  - over `TauCetiRoadmap/` and `Completed/` on main: no hit;
  - with `gh search issues` on the board repository, one search per file.

  The only open issues hit were this one and FrobeniusShearsOnGridsPartVI (#47367). That one names
  Torch and Wind in its list of files "cited as support through the entries that restate them, and are
  not restated here". SimultaneousFeasibilityOfPricesPartIII/IV (#41542, #41543, closed) were word hits
  ("Safety"), with no Freeze file in the text.
- **All 48 open target issues of the brief's list** were fetched and grepped for
  `SimultaneousTranslatedFlagsPartIV`, `STF IV` and the title. Hits: #47029, #47367 and #47618. Parts V
  (#46648) and VI (#46808) cite this part as "Part IV" under their short forms. None restates a clause;
  the consumers and their cited ids are in the brief.
- **The open designs** (target files on the board) cover other files. EllipticCurveEnvironmentsPartVII
  restates Freeze/Keys and Freeze/Candle (`grep -o "Freeze/[A-Za-z]*"` on its filed text and brief),
  Part III Freeze/{Purge, Ward, HWard, SpectrumWard, Price, Label, Console, Watch, Bill, Thin}, and Part
  II Freeze/Frames among its ten. The six files here are disjoint from all of these.
- **Same objects under other names.** Part III's §10 names what it leaves out: "the branch matrices of
  families of board functions, their prices and their actions". SimultaneousVerticalRestriction 2.10
  defines pilots for arbitrary branch families and RestrictionSpacesOfStationsPartII the families and
  pages; neither specialises them to Galois families of board functions. RestrictionSpacesOfStationsPartIII
  1.2 is the one real neighbour (§4).

No real overlap, so no merge.

## 3. Ownership: main, open pull requests, libraries

- `roadmaps grep -i 'units? over p|unit at every prime above|UnitOver|uniformly stamped|Galois famil|spectator famil|branch matri'`
  (44 lines). The hits are Hecke–Galois families (CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies),
  local Galois families (ModularityAndLanglandsExtensions), ClassicalArithmeticCompletion's characters,
  and RestrictionSpacesOfStationsPartII's ColdPage locator (br_mul). None states any statement of
  §§2–9.
- `roadmaps grep -i 'trivial inertia|Freeze/(Torch|Safe|Cooled|Wind|Plain|Swell)|cold_mul|hot_mul|flagWith|padLift'`
  (202 lines). All hits are "trivial inertia" in the Galois-representation sense (AutomorphicGaloisRepresentations,
  DeligneWeightsAndPurity, ClassicalAdicEtaleCohomology, …). No file name and no declaration of the
  six files occurs.
- **Libraries, for G1.**
  - Mathlib: `PadicComplex` (ℂ_[p], NumberTheory/Padics/Complex.lean, with `PadicComplex.norm_extends`)
    and `IsDedekindDomain.HeightOneSpectrum.valuation` (RingTheory/DedekindDomain/AdicValuation/Valuation.lean,
    `v.valuation K x`).
  - Tau Ceti, NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean: `RingHom.padicPrime`,
    `RingHom.mem_padicPrime_iff`, `RingHom.natCast_p_mem_padicPrime`, `RingHom.isEquiv_place_padicPrime`
    and `RingHom.norm_apply_le_norm_apply_iff`. In …/Padic/AlgClEmbedding.lean,
    `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`.
  - I searched both libraries for a statement of "‖e(x)‖ = 1 for all e : K → ℂ_p iff a unit at every
    prime above p" (`‖σ x‖ = 1`, `norm_eq_one_iff` near valuation). The nearest is Tau Ceti
    `TauCeti.valuation_norm_eq_one_iff`, for local fields. Neither library has the global statement,
    so G1 is new and short.
- The other library names of the brief's Suppliers section were checked at the pins by declaration
  (`/usr/bin/grep -rlF`). All exist, `IsOfFinAddOrder.nsmul` as the `to_additive` form of
  `IsOfFinOrder.pow`.

## 4. Supplier ids, checked one by one

Each filed citation was read where it stands. "✓" means the id exists and says what the filed route
uses.

| Filed citation | Read at | Result |
| --- | --- | --- |
| Part III §§4(c), (d) | issue #46405 | ✓ c_l(h) \| d, 0 < η_l(h) ≤ T(h) < η_l(h)·ℓ̂², T(ver) = Q_2000⁻¹; κ_l(c_l(ver)) = 1/(shearBase²·η_l(ver)), κ ≥ 0 |
| Part III §5 Definitions, (f) | #46405 | ✓ res_c; the single-label height estimate |
| Part III §6 Definitions, (a), (b), (d) | #46405 | ✓ board, pad group, gauge, chip, mark, tilt, mat_A, bd_A; chip(0) = 1, mark(c, 0) = 1, tilt(…, 0) = 1, chip additive; bd_A(1) = 1; bd_A multiplicative, commuting, Full |
| Part III §7 Definitions, (a), (c)–(f) | #46405 | ✓ stamped at r; ticket_l(c, j) = rank·(j²·κ_l(c))·(1 + 1/S); chip stamped at 0; mark stamped at rank·r; j·y master level; tickets of labels |
| Part III §8(a), (d), (e) | #46405 | ✓ 0 ≤ φ_E ≺ Q_211; exchange E_L(P)·bd_A(u) = bd_A(u′)·E_L(P); clearing by β_E at φ_E + W₀·r, C nonempty |
| Part III §9 Definitions, (a), (b), (e) | #46405 | ✓ B = Q_27000000, light, thin, closure, nowhere-zero thin |
| Part III §2 Definition (3), §3(b) | #46405 | ✓ stamps are nonzero with norm 1 at test primes; ‖e(mat(u)_ij)‖ ≤ t when p ∤ den |
| Part III §10 (1), (2), (4), (6) | #46405 | ✓ items present |
| Part I §§12(a), (b), 13(b), (d) | Part I brief | ✓ 2.12, 2.13; 2.13(d) given the class; 2.13(e) unconditional (its G3) |
| Part II §11 | Part II brief, C1 | ✓ its "Relation to the manuscript", filed §11 |
| SVR §1(a), (d), (f); §2 Def. (3); §4(a), (b) and Test(E, p); §10 Defs (1)–(5), (a), (b), (c), (e) | SVR filed text | ✓ all, at ids 1.1, 1.2, 1.4, 2.10 (SVR brief C1) |
| RSS I §§1, 2(a), 5(a), 7(c) | #9131 | ✓ rowHt; Clears; internal station fields with Gal nonempty; T⁴ ≺_v(sharp) n |
| RSS II §1(a), (b); §2(a)–(c); §6(a); §7; §9 (3), (5); §10; §11 (12), (14) | #9230 | ✓ u < d; families, vert, atPrime, sizes, OkLocal, IntegralAt; modes; printing and derived operations; br(s, 1) = id, br(s, AA′) = br∘br; coherent, inertial, (8); fly(s, p, m, m, 1) = id, composition |
| RSS III §4(a) | #9112 | ✓ 1.4(a): ver(s, AA′) = ver(s, A)∘ver(s, A′) for Cheap A, A′ |
| IBS II §13(a) | IBS II filed text and brief | ✓ 4.13(a): one b clearing every member at r gives total ≤ r |
| RSI II §§1(a), 2, 3(c), 9(a), (c), (d), 10(a)–(c), 11(a), (c) | board package README | ✓ G_n; pencilWidth, S = expJ(3); job(E), ℓ̂ ≼ 1; camp settings and menu; Active, Pack; filings with Spect; docks and archives |
| ECE I Notation, §§1(a), (b), 12, 13(a)–(d) | #9292 | ✓ lift P̃ in [−1/2, 1/2)² (Conventions); 1.1; 4.12; 4.13: unramified in the collection's sense, adequacy, test primes, p ∉ 𝔅 ⇒ p ≠ ℓ |
| ECE III §7 | board design | ✓ 2.7: h(P + Q) = h(P) for Q of finite order |
| ECE VII §4(b), (c), (e) | filed text and brief | ✓ 4.4: Fourier kernels, shift actions, board with join and (d²)^(r+2) points; its C4 states (c)–(e) on lanes that need not be finite |
| LDE I §5(c), §8(b) | #9539 | ✓ 3.5(c) the height; 3.8(b) the class; 3.8(g) proves it |
| HLC I §§5, 8(b), 9(d), 10(a), 11(a), (c) | board design | ✓ 2.5 transfer; 3.8(b) testable ⇒ internally finite; 4.9–4.11 legality |
| HLC II §§1(a), (b), 2(c), (d), 14(b), (c) | board design | ✓ 1.1, 1.2, 5.14 |
| HLC III §13(c) | board design | ✓ 3.13(c): automorphisms form a group, composition, units of End(X), action by images |
| IRCCG §1.2(e) | main | ✓ the prime v_σ, equivalence of valuations |

Corrections (brief C2):
- **RankAndOrderOfVanishing §§5, 10(b)**: at #7620 the items are 1.1–6.3. P is 4.1 (RSI II 3.10(a)
  cites it so), and the rank equality is 6.3(b).
- **ZerosOfEllipticLFunctions §6(a), (b)**: at #7622, 6.1–6.2 concern symmetric powers. The statement
  on zeros is 2.2, from bounded tent sums in 4.2.
- **"ECE I §13(a), Remark"**: there is no Remark there. The argued clause *For Galois fields* of 4.13(a)
  is the one meant.
- **"the Remark of LDE I §8"** for the instance: 3.8(g) proves the class; the Remark of 3.8 lists
  suppliers.
- **SVR's brief** lists this part as naming SVR only, while the filing cites a dozen of its clauses.

## 5. RestrictionSpacesOfStationsPartIII 1.2 and the private lemmas

- RSS III 1.2(a) (PR #9112) states, for station parameters, that OkLocal(atPrime(p, A)) holds iff
  IntegralAt(p, A_σ) for every σ. It also states that atPrime(p, ·) preserves 0, 1, sums, negatives and
  products. RSS III 1.2(c′) gives coherence of every local family at a p with not Ram(p), and 0.14(a)(iii)
  is the inertia criterion. §5(g) of the filing re-derives the first fact inline, and its route of §7
  rests on the second. The brief (C4) has both cite RSS III 1.2(a) and adds a Remark linking trivial
  inertia with not Ram(p).
- Private declarations (`grep -n private` on the worker's extractions of the OAI26lib files): Freeze/Safe
  `htB_le` (extraction line 67, file line 63), Freeze/Plain `keys_add` and `pass` (extraction lines 52
  and 59), and Freeze/Wind `local_mul` and `local_one` (OAI26lib line 24 and 27, the keyed file). The
  filing marks the first three private, not the last two.

## 6. The Lean files

- Fetched through the sources service at commit 25d68c0. Freeze/Wind went into the package manifest
  as key OAI26lib. Freeze/Torch, Safe, Cooled, Plain, Swell, Pas/Cockpit/Pilot, Place/Complete,
  Freeze/Console and EC/Height went into scratch manifests, so no second key was made. The first
  Console fetch printed nothing; a retry succeeded.
- `sorry`, `admit`, `axiom` and `native_decide`: 0 hits in each of the ten files.
- Locators: a script parsed every `name :N` pair of the filed Source lines and looked for the name at
  extraction line N + 4 (or in the range for `:N–M`). Result: **138 of 138** found, over the ten files.
  The bare locators also land: Place/Complete line 84 is `placeAPI`, Console line 23 `KeysPad`, and
  EC/Height line 32 `height_add_tors`.
- Clause-by-clause reading of Cooled and Wind against §§5–7:
  - `UnitOver`, `Cooled`, `Keys.floor_mat` (any `Finite L`), `Console.integral` (`L C : Obj` with
    `HFinite L`), `Still` and `flies_integral` (through `flies_coherent` with `le_rfl` twice, the
    flight page at equal modes) match the filed statements.
  - So do `cold_mul`, which needs `Safe (u*v)`, `hot_mul` under `Landing`, and `Cooled.ready`, which
    takes `u⁻¹` as the right inverse.

## 7. The manuscript

Read through the sources service (OAI26BSD, 896 pages). Witnesses:
- Section 3.3.1 at OAI26BSD line 1448, under "=== page 31 ===". The running head at line 1447 ends
  "31".
- Formula (3.5) at line 1722 (page 36).
- Definition 4.1, Section 4.1.1 and formula (4.1) at lines 5846, 5834 and 5858 (page 118; head
  line 5817 begins "118").
- Definitions 4.2–4.3 at lines 5868 and 5877 (page 119).
- Theorem 4.16 at line 6190 (page 125).
- Section 4.4.1 at line 6298 (page 128).
- Theorem 4.63 at line 9831 (page 198).
- Section 5.2.1 at line 15712 (page 316; head line 15673 begins "316").
- Definitions 7.27–7.28 at lines 22496 and 22504 (page 451; head line 22462 ends "451").

Printed pages equal page positions. The six items of filed §10 match what the manuscript states at
these places: the marker and shear permutations repeated on spectator copies (Definitions 4.1–4.2),
the tests (4.3), the branch matrices and their cost (after 4.3 and Section 5.2.1), and the heights and
denominators (4.4.1). The comparison is in the filer's words; no sentence of M1 is copied into the
brief.

M1's reference [46] (Silverman, Chapter VIII, §9) is named in filed §10 (1). Its DOI resolves only to
Springer, so the service recorded it as `uncertified` (key S09). That is settled, and nothing was
requested.

## 8. The filed routes

Every route was checked against the supplier clauses of §4. The size comparisons that the Lean closes
by its tactic were redone by hand:
- **§3(d).** 0 ≤ φ_E < Q_211 ≤ T₀ ≤ T₀⁴ and T₀⁴ ≺_v(sharp) n, so φ_E/W₀ is tiny at sharp, hence at
  G ≤ sharp. ✓
- **§3(e).** price ≤ Q_100000000 + 1 ≤ Q_100000000² < Q_200000000 ≤ v(u₀)^j < v(d_z). ✓
- **§4(b).** The bound is (k_i/shearBase)²·(1/η_T)·rank·(1 + 1/S). This is at most
  Q_80000000²·(ℓ̂²·Q_2000)·rank·2, and 2·rank·ℓ̂² is finite, so the bound is at most
  Q_2000²·Q_80000000² ≤ Q_80000000⁴ < Q_100000000. Here 1/η_T < ℓ̂²·Q_2000 because
  Q_2000⁻¹ = T(ver) < η_T·ℓ̂² (Part III §4(c)). ✓
- **§8(g)–(i).**
  - Stamped generators: by (f), price ≤ r + 1.
  - Light constants: price(scalar(x)) ≤ₐ_g weil(x)/n, given the class (Part I 2.13(d)), and
    weil(x)/W₀ ≼ B.
  - Sums carry + 1/n ≤ 1 and products add (RSS II 1.2(c)); ≼ is stable under sums (HLC II 1.1(b)).
  - (h): 2^j·B ≤ B² < Q_200000000 ≤ v(u₀)^i < v(d_z). ✓

Other checks:
- §2(f) is Part III §8(d) at each σ, with (vert F)_σ = F; Spect and Rest are internally finite and of
  the lowest universe. ✓
- §5(c) needs p ∤ (d²)^(r_E+2), from p ∉ 𝔅 ⇒ p ≠ ℓ (ECE I 4.13(d)). ✓
- §6(f) needs CheapB for both factors (from safety by §3(e)), not readiness of the product; §6(g)
  needs u·u′ safe for the map of gl_T(s, u·u′). ✓
- §7(b): the right inverse is atPrime(p, Br_T(u⁻¹)), and u·u⁻¹ = 1 holds entrywise for nonzero
  entries. ✓
- §7(e) uses Test(E, p), a landing condition, to get units from safety. ✓
- §9(c): the quotient d/c′ in ℕ, and torsion points of G_d (ECE I 4.13(d)) are of finite order, so
  ECE III 2.7 applies. c′ = 0 and c′ ∤ d need no special case. ✓
- §9(d) uses §5(f) of Part III, which needs c′ | d, as (d) assumes. ✓

Dependency order: §2 needs §1; §3 §2; §4 §§2–3; §5 §§2–3; §6 §§2–3; §7 §§2, 3, 5; §8 §§2, 3, 6; §9
§§2–4. So the layers 1.1–1.4, 2.5–2.7, 3.8–3.9 respect it, with minor ids equal to the filed numbers.

## 9. Generality

- **G1.** The filing defines "unit over p" internally and asserts its meaning for Galois fields only.
  The general fact holds for every number field, with a short route from Tau Ceti (§3 above). Its Lean
  form uses Mathlib and Tau Ceti only, so it is the one Suggested.lean headline.
- **G2.** Part I's brief (G3) records the unconditional scalar price 2.13(e), because
  LocalDifferentsThroughEmbeddings 3.8(g) proves the class. So §8(g)–(j) hold without the class. The
  filed forms stay, since STF V cites §8(i), (j).
- No filed statement is a special case in any other sense: §5(c), (d) already allow any universe and
  infinite C, and §2(c) assumes no bound.

## 10. Sources and requests

- `sources.toml` records OAI26BSD (author-page, certified), OAI26lib (author-page, certified, keyed by
  Freeze/Wind) and S09 (uncertified). Their locators, version notes and cited_for were completed by
  hand.
- Nothing is missing, so no `needs-references.toml` was written.

## 11. Not done, and notes

- No Lean was run: this job's brief names no Lean command. G1's statement was checked name by name at
  the pins only (brief, R4).
- Untrusted text: I found nothing in the issue texts, the supplier files or the fetched sources that
  asked me to act. The Lean files carry a header comment ("Changed for OAI.NumberTheory.EllipticRank
  …"), which is provenance only.
- For the maintainers: SimultaneousVerticalRestriction's brief undercounts this part's citations (C2).
  RestrictionSpacesOfStationsPartII and PartIII do not list this part among their downstream consumers;
  their next revisions could.
