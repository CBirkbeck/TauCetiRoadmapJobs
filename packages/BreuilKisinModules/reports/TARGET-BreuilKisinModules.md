# Triage report: TARGET-BreuilKisinModules

**Verdict: `design`.** The name is `BreuilKisinModules` and there is no base. The brief for the
design job is `packages/BreuilKisinModules/target.md`.

The target is a roadmap for Breuil–Kisin modules as the later literature has them:

- Liu's `(φ, Ĝ)`-modules;
- Gao's Breuil–Kisin `G_K`-modules;
- the semistable prismatic description;
- the dependence of the Breuil–Kisin module on the uniformiser in the semistable case;
- recognition statements, including the one that decides the ShortGRH module `N(L)`.

The target names two existing owners. FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4 owns
Kisin's and BMS's foundations; PrismaticCohomologyPartIII owns the crystalline prismatic theory. The
new roadmap imports both, proposes four edits in place (E1–E4), and owns nine new targets (T1–T9).
Item 5 of the filed target (relative bases, imperfect residue fields, other Frobenius lifts) is
recommended for a Part II, and the brief lists its statements with locators.

## What was searched

1. **Consolidation.**
   - The brief lists no other open target or design.
   - `board-packages-index.txt` lists no package under review.
   - The board's package folders whose names suggest Breuil–Kisin or prismatic theory were read
     for overlap: CrystallineRepresentationsAndKisinModules, AdmissiblePairsAndPadicHodgeStructures,
     WachLatticesOverTheCyclotomicTower, FiniteFlatGroupsAndIntegralPadicHodgeTheory and
     PrismaticCohomologyPartIII. Only AdmissiblePairs has a README; its scope assigns
     finite-height Breuil–Kisin modules to R07.4 and Breuil–Kisin–Fargues modules to AInfCohomology.
   - There is no overlap, so there is no merge.
2. **Ownership, by mathematical object.** `roadmaps grep` was run over main and the 14 open pull
   requests, and the main checkout was grepped directly, for:
   - `Ĝ`, `G-hat`, Breuil–Kisin `G_K`, Gao, Du–Liu, Liu–Moon, Moon, Cais–Liu, `(φ, τ)`;
   - log prismatic F-crystals, semistable together with F-crystal, Koshikawa;
   - locally analytic vectors, overconvergence, Cherbonnier, Brinon, relative crystalline;
   - Kisin–Ren and F-crystalline;
   - Breuil–Kisin, Kisin module and `E`-height, with counts per roadmap.

   The results:
   - No roadmap states `(φ, Ĝ)`-modules. The only hit is a mention in
     FiniteFlatGroupsAndIntegralPadicHodgeTheory's §R07.4.23 paragraph.
   - No roadmap states Gao's modules, Cais–Liu's theory or the log-prismatic classification of
     semistable lattices.
   - Moon and Du–Liu–Moon–Shimizu appear only in ShortGRH (#3533), which disclaims their sense of
     "quasi-Kisin".
   - `(φ, τ)`-modules occur nowhere.
3. **Sections read in full.**
   - FiniteFlatGroupsAndIntegralPadicHodgeTheory: *Conventions*; Layer R07.4 §§4.1–4.5,
     4.10–4.17, 4.25 and 4.36–4.40; the section headings of 4.18–4.35; *Scope and ownership*;
     references.
   - PrismaticCohomologyPartIII §§7.4, 7.12–7.14 and 7.21–7.26.
   - PrismaticCohomologyPartIV §§8.20 and 8.58, *Scope*, and the headings of Layer 8.
   - AInfCohomology §AI.7.1 (Breuil–Kisin coefficients, flatness of `𝔖 → A_inf`).
   - PadicHodgeTheory §0.6.
   - ShortGRH/CrystallineRepresentationsAndKisinModules at the head of #3533 (`0310cfa`):
     overview, *Conventions*, §§2.1–2.4, 5.1–5.9, 7.6, the supplier and consumer lists and *Scope
     and ownership*.
   - ShortGRH/SelmerBoundsForAnticyclotomicTwists at the same head: overview and §3.3a.
4. **Strongly divisible lattices** (added in the second pass). There are 86 hits on main.
   FiniteFlatGroupsAndIntegralPadicHodgeTheory has 57; the rest are other subjects (divisibility of
   forms in ArithmeticStatistics) or Fontaine–Laffaille lattices. §R07.4.31 owns `Â_st` and the
   weight-`k` categories with crystalline monodromy (`N(M) ⊆ I_N M`), and §R07.4.33 owns `T_st` with
   tame descent data, classifying only weight two. The *Scope and ownership* paragraph "Not built
   here" sends semistable strongly divisible modules in higher weights to LocalGaloisDeformationRings
   and EllipticCurveModularity (and its Part II). A grep of those READMEs for strongly divisible
   modules, Breuil's conjecture, Liu 2008 and `T_st` finds no statement of them.
5. **Citations of R07.4.** 31 roadmap READMEs on main cite R07.4 sections, with 411 occurrences of
   an `R07.4.x` label. The most cited are §R07.4.13 (34), §R07.4.1 (29), §R07.4.20 (24) and
   §R07.4.16 (18); §R07.4.15 is cited 7 times. These counts agree in size with the filed target's
   "28 roadmaps, 335 times".
6. **Libraries.** Neither pinned Mathlib nor pinned Tau Ceti has anything named Kisin or Breuil.
   Mathlib has `PreTilt`, `WittVector.fontaineTheta`, `BDeRhamPlus` and `BDeRham`.
7. **Merge order and the name.**
   - Positions: PadicPeriodRings 24, FiniteFlatGroupsAndIntegralPadicHodgeTheory 73, AInfCohomology
     89, PrismaticCohomology 90–92, LocalGaloisDeformationRings 94, PadicHodgeTheory 133,
     FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII 142, PrismaticCohomologyPartIV 144,
     LocallyAnalyticRepresentationsOfLocalGroups 274. ShortGRH is not in `ORDER.txt`.
   - `BreuilKisinModules` is used by no roadmap, no pull request and no package; its package
     folder held only `reports/`.

## What was found, and why the verdict

**Not a duplicate.**

- R07.4 owns Kisin 2006 and 2009, Breuil, Savitt and BMS §4: the crystalline all-weight functor of
  §R07.4.16 and semistable finite height in §R07.4.13, which is contravariant and effective.
- PrismaticCohomologyPartIII §§7.22–7.25 owns Bhatt–Scholze's crystalline equivalence, full
  faithfulness at the Breuil–Kisin prism, crystalline uniformiser dependence (§7.24 (4)) and the
  dictionary with Kisin's modules.
- No roadmap owns:
  - the classification of semistable lattices by `(φ, Ĝ)`-modules (Liu; Du–Liu);
  - Breuil–Kisin `G_K`-modules (Gao);
  - log-prismatic F-crystals of semistable lattices (Du–Liu Theorem 5.0.18);
  - semistable uniformiser compatibility (Liu 2018);
  - any recognition statement.

**Not a Part II.** FiniteFlatGroupsAndIntegralPadicHodgeTheory is a roadmap on finite flat group
schemes. Its Part II exists and is about tensor frames and hyperspecial comparisons. The new
material draws on two supplier chains, R07.4 and PrismaticCohomology Parts III–IV, and continues
neither in that roadmap's own direction.

**Division of ownership.** The brief tabulates it item by item. The rule set by the repository's
owner leads to four edits in place:

- **E1, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.15.** The section states the Frobenius
  of `𝔖{1}` as `x ↦ c_E E φ(x)`. It has a simple pole, `E^{-1}`. Evidence:
  - The section's own construction divides `Eφ_{𝔖{1}}` by `E`. Checked against BMS Example 4.2:
    the map `Eφ_{𝔖{1}}` (BMS2018 lines 1517–1523) sends a generator to a unit multiple of itself,
    whereas the example's first sentence (BMS2018 line 1492) says `uEφ(x)`.
  - BMS Example 4.24 gives `φ(e) = ξ̃^{-1} e` on `A_inf{1}` (BMS2018 lines 1972–1988), and
    Corollary 4.33 gives `𝔖{1} ⊗ A_inf ≅ A_inf{1}` (BMS2018 lines 2131–2138).
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.16's Check, PrismaticCohomologyPartII §3.9
    and PrismaticCohomologyPartIII §7.25 all have the pole.
  - So the first sentence of BMS Example 4.2 is a misprint that §R07.4.15 copied.
- **E2, §R07.4.16.** Extend the functor from crystalline to semistable lattices, keeping full
  faithfulness for crystalline lattices only.
- **E3, PrismaticCohomologyPartIV §8.20.** Conditional: if its site differs from Du–Liu's
  Definition 5.0.6, which is itself not Koshikawa's (DuLiu2026 lines 1792–1795).
- **E4, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.18, R07.4.31 and *Scope and
  ownership*.** It has three parts:
  - generalise the functor `𝔐 ↦ S ⊗_{φ,𝔖} 𝔐` of §R07.4.18 (i) from height `≤ 1` to height
    `≤ r ≤ p − 2` (Liu 2008, Proposition 3.3.1 and Corollary 3.3.2; Liu2008 lines 566–574);
  - add the semistable monodromy variant beside §R07.4.31's `Mod^{k−1}_cris` (Liu 2008,
    Definition 2.3.3 and Proposition 2.3.4; Liu2008 lines 299–306 and 345–350);
  - change the "Not built here" clause, which sends semistable strongly divisible modules in
    higher weights to roadmaps that do not state them, so that it names T9.

**Corrections made in the second pass**, after the three texts arrived and the draft was
re-checked against the sections it cites:

- **T1 narrowed.** §R07.4.16 already has the scalar adapters between `ι₀`- and `ι₁`-base changes
  (`bkPeriodScalarAdapter`) and a Check computing the `ι₀` Tate lattice. PrismaticCohomologyPartIII
  §7.25 (1) and (3) has the linearised Frobenius between the two base changes and the criterion
  "effective exactly when all weights are `≤ 0`". T1 now imports these. It keeps only the named
  submodule `𝔐₀(T)`, the identification with Gao's module, the exact heights for weights in
  `[−a, b]`, the dictionary with ShortGRH's jumps and the semistable case. Two of T1's Checks
  repeated Checks of §R07.4.16 and were replaced.
- **T7 corrected.** As drafted, (a) was false. Let `v` be a `G_∞`-fixed `p`-th root of `ι(u)`.
  Then `N = 𝔐 + v𝔐` is `G_∞`-fixed, satisfies `φ(N) ⊆ 𝔖[1/E]N` (because `φ(v) = ι(u)`) and has
  `A_inf N = A_inf 𝔐`, yet `N ≠ 𝔐`. T7 now assumes `N` free of rank `rk T`. With that
  hypothesis, (a) follows from Fontaine's equivalence and `𝒪_ℰ ∩ A_inf = 𝔖`, and the example is a
  Check. T8 is unaffected, because ShortGRH's §5.8 (i) supplies the freeness.
- **Kisin's Proposition 2.1.12.** §R07.4.11 records that the printed proof of the general case has
  a gap, repaired later by Kisin. T7 uses only the identity case (uniqueness of the finite-height
  lattice), and the brief says so.
- **T9 rewritten** from Liu 2008, against what R07.4 already owns (E4).

**The consumer question (item 4).** The ShortGRH quasi-Kisin module `N(L)` was analysed from the
statements of CrystallineRepresentationsAndKisinModules §§5.6, 5.8 and 5.9. The conclusion, stated
as T8, is the following.

- On a uniformiser chart, `N(L)` should be the `ι₀`-normalised covariant Breuil–Kisin module of `L`:
  `φ^{-1}` of BMS's module, which is Gao's normalisation. There is no twist and no dual. ShortGRH's
  jumps are Gao's Hodge–Tate weights, with `HT(χ) = −1` (Gao2023 lines 428–432).
- The identification follows from three facts:
  - `N(L)` is fixed by `G_∞`;
  - `M(L)` is the `φ^{-1}`-twisted Breuil–Kisin–Fargues module, characterised by de Rham lattices
    at the Frobenius translates (T6);
  - the recognition criterion T7.
- T6 rests on BMS Lemma 3.23 (BMS2018 lines 1320–1327), Theorem 4.28 with its proof (BMS2018
  line 2094) and Proposition 4.34 (BMS2018 lines 2148–2156).
- The `G_∞`-invariance is derived from §5.8 (e) with `δ = 0` and §5.9 (c); 𝒦₀ is generated by
  `G_∞`-fixed rings.
- `φ`-stability up to `E` alone does not recognise the module: `u^k 𝔐` is a counterexample, and it
  appears as a Check of T7.
- ShortGRH's statements do not contradict the identification. What it lacks is exactly T6 and the
  invariance lemma.

**Item 5.** It is recommended for a Part II:

- it needs relative `p`-adic Hodge theory and completed prismatic F-crystals on smooth formal
  schemes, which nothing else here needs;
- Cais–Liu changes the frame itself, and uniqueness and full faithfulness need extra hypotheses
  there (CaisLiu2016 lines 73–84);
- no consumer needs it.

The design decides, as the filed target allows.

## Sources

All were fetched through the sources service into `packages/BreuilKisinModules/sources.toml`,
which `sources check` passes with no problem. Every text the brief cites was read; nothing is
requested.

- **Read (arXiv, open repository):**
  - `BMS2018` (1602.03148v3), `BhattScholze2023` (2106.14735v2), `Liu2010` (0709.4523v1),
    `Liu2018` (1302.1888v1);
  - `Gao2023` (1905.08555v6), `DuLiu2026` (2107.12240v3), `CaisLiu2016` (1502.01604v1),
    `LiuMoon2020` (1902.06546v4);
  - `DuLiuMoonShimizu2024` (2203.03444v2), `Kim2015` (1201.0121v4), `GaoImperfect`
    (2007.06879v2).
- **Read after the answer to the earlier references request:**
  - `Kisin2006`: the operator's copy of the author's version (34 pages). This is the pagination
    FiniteFlatGroupsAndIntegralPadicHodgeTheory cites. The brief cites theorem numbers only.
  - `Liu2008`: the author's version (30 pages) from the author's page. The Compositio numbering is
    unchecked, and the brief says so.
  - `BrinonTrihan2008`: the published article on Numdam, recognised by OCR. Its printed pages run
    from 141 to 172. Page marker `N` is printed page `N + 140`, checked on the running heads at
    BrinonTrihan2008 lines 35, 74, 522, 552, 682 and 944.
- **Witnesses for the main locators:**
  - Liu2010 lines 192–210 (Definition 2.2.3, Theorem 2.3.1);
  - Gao2023 lines 1279–1296 (Definition 7.1.1, Proposition 7.1.4), 1369–1370 (Theorem 7.1.7),
    1398–1399 (Proposition 7.1.10), 1447–1449 (Proposition 7.1.11), 1508 (Theorem 7.3.1) and
    221–225 (Theorem 1.1.16);
  - DuLiu2026 lines 1129–1142 (Definition 3.3.2, Theorem 3.3.3), 1153 (Corollary 3.3.4), 1779–1789
    (Definition 5.0.6) and 1979–1980 (Theorem 5.0.18);
  - Liu2018 lines 62–64 and 74 (Theorems 1.0.1 and 1.0.2);
  - BMS2018 lines 1591–1594 (Theorem 4.4), 2010–2017 (Lemma 4.26) and 2064–2070 (Theorem 4.28);
  - Kisin2006 lines 951–957 (Proposition 2.1.5), 1042–1044 (Proposition 2.1.12), 1077–1078
    (Corollary 2.1.14) and 1095–1100 (Lemma 2.1.15);
  - Liu2008 lines 199–204 (Convention 2.1.1), 275–277 (Theorem 2.2.1), 291 (Remark 2.3.2),
    299–306 (Definition 2.3.3), 345–350 (Proposition 2.3.4), 356–359 (Theorem 2.3.5), 566–574
    (Proposition 3.3.1, Corollary 3.3.2), 583 (Lemma 3.3.4), 699 (Proposition 3.4.6), 717
    (Lemma 3.4.7), 757 (Corollary 3.5.2) and 775–778 (Theorem 3.5.4);
  - BrinonTrihan2008 lines 536–546 (Definition 4.16), 564 (Corollary 4.18), 699–701
    (Theorem 5.10) and 945–949 (Theorem 6.10);
  - DuLiuMoonShimizu2024 lines 88–104;
  - Kim2015 lines 70–87;
  - LiuMoon2020 lines 42–44;
  - CaisLiu2016 lines 68–84 and 111–112;
  - GaoImperfect lines 81–96.
- **Uncertified:** `Liu2007` (Ann. Sci. ÉNS 40 (2007), paywalled). It is cited by its locator,
  Theorem 3.2.2, which Liu2010 line 246 cites.
- **A fault in the sources service (first pass).** For arXiv:1602.03148v3 the service first
  matched an unrelated operator-local file (Bannai–Kobayashi, *Integral structures on p-adic
  Fourier theory*, sha `22b7…`) by title. This happened both for the bare arXiv id and for the
  explicit arXiv PDF URL. The manifest entry `BMS2018` was corrected by hand to the arXiv v3 file
  the service had cached for AInfCohomology (sha `285f7d…`, fetched from
  `https://arxiv.org/pdf/1602.03148v3`). The operator may want to look at the local-file title
  matching.
- The published numbering of Liu 2010, Liu 2018, Cais–Liu, Gao, Du–Liu and Liu 2008 was not
  checked. The brief cites the versions read and says so.

## Untrusted text

Nothing in the issue text, the roadmaps, the review reports or the sources asked for any action
outside this job.

## Notes for the design

- Write T1 (the conventions) first; T6–T8 depend on it.
- Risk 1 (Gao's Theorem 6.2.4 needs overconvergent `(φ, τ)`-modules and locally analytic vectors)
  decides the roadmap's place in the merge order. The brief offers a cut that keeps the roadmap
  after PrismaticCohomologyPartIV [144].
- The edits E1–E4 go to the roadmaps that own the sections. E1 corrects a statement cited 7 times,
  so those citations need reading. E4 touches FiniteFlatGroupsAndIntegralPadicHodgeTheory's
  ownership paragraph as well as two sections.
- State of the inputs on this pass: the roadmap repository's main at `e01db514`, unchanged since
  the first pass; ShortGRH's #3533 at `0310cfa`; the same 14 open roadmap pull requests; no open
  target, design or package under review on the board.
