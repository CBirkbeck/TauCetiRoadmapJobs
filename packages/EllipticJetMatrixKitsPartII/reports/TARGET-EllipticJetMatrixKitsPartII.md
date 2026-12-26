# Report: TARGET-EllipticJetMatrixKitsPartII (board issue #45533)

**Verdict: `part-ii`, Base EllipticJetMatrixKits, Name EllipticJetMatrixKitsPartII.**

The brief is in `packages/EllipticJetMatrixKitsPartII/target.md`. This report records what I searched,
what I found and why the verdict holds.

## What I read

- The whole filed text (`filed.md`, complete in the package).
- The full issue texts of the related board targets:
  - #45532 (EllipticJetMatrixKits, Part I);
  - #45534, #45535, #45538 (TorsionGridTransferMatrices I, II, V);
  - #45543, #45544 (SwitchActivationAndDetection V, VI);
  - #45545 (TateShafarevichFinitenessPartII).
- The board briefs of the suppliers:
  - PreparationAtComplexPlaces I and II, and Part III's header;
  - ExistenceOfInitialSquares, IndexBoundsOnSubquotients;
  - EllipticCurveTorsorPoints I and V;
  - LocalDifferentsThroughEmbeddings;
  - EllipticCurveEnvironments I, II and IV;
  - the HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII designs;
  - also the filed texts of LDTE, ECTP I, ECTP V, EIS, ECE I, ECE II and PACP II, for the cited
    clauses.
- TateShafarevichFiniteness on main, and at its open revision #9248 (`roadmaps show --pr 9248`).
- On main: ArithmeticTensorPrices 2.3, GlobalFields 3.3 and RestrictedPowerSeries 2.3.
- OAI26TSF (the PDF of the December 19 edition) and 42 files of OAI26lib at commit 25d68c0:
  - the 31 restated files;
  - the 11 located ones (`Jets/{ArchKit, MatrixKit, Pool, Copy}`, `ActData`, `Op/{Port, Exponent}`,
    `FS/Branch`, `Gauge/Basic`, `ShaFiniteness.lean`, `RankCircuits/Place/Complete`).
  - Each file was fetched or found cached through the sources service. 34 of them were fetched in
    this job into scratch manifests; the package manifest keeps the two keys only.

## Consolidation and duplication

**Searches.**
- `roadmaps grep -i` on main and at every open head, for: `EllipticJetMatrixKits`, "matrix kit",
  "postage", "caliber", "row certificate", "gauge rows", "workshop", "forward matri" and "archimedean
  kit".
  - The name and caliber, row certificate, gauge rows and archimedean kit have no match.
  - "matrix kit" hits only TateShafarevichFiniteness at #9248 (2.5(b), the abelian arena step, in
    prose).
  - "postage" hits PressureLawsAndTaggedPacketsPartXI (#8338), where postage and stamp are another
    object (C6).
  - "workshop" and "forward matri" hit unrelated roadmaps.
- `gh search issues` on the board repository (open), for the file names: `Activation/Filler`,
  `Jets/Mount`, `RowCert`, `PShift`, `Jets/Stamp`, `Calibration.lean`, `TransferTrack`, `GaugePath`,
  `Jets/Complete`, `nonempty_matrixKit`, `J/Wheel`, `Copy.lean`, `ShaFiniteness.lean`, and the name.
  - Only #45532, #45533, #45534 and #45543 restate or cite these files in the jet sense.
  - The `Calibration.lean` hits in SimultaneousGaussianFrames (#45867, #45869) are another folder.
  - #45914 and #46088 match "J/Wheel" on other text.
  - `Copy.lean` is cited by #45532, #45533 and #45534 and restated by none (C10).
- The board's package folders and `merge-order/ORDER.txt`: no EllipticJetMatrixKits folder besides
  this one; the name is not in the order.

**Findings.**
- *Part I (#45532)* restates `Jets/{Observation, Packet, Transfer, Patch, Overlap, Dual, ColumnBound,
  TransferBound, Gain, Padding, Coarsen, Focus, Localization, Interpolation, Newton, Arc, Clearance,
  Track, PairTrack, RamTrack}`. That set is disjoint from this part's 31 files. Its "Not in this part"
  sentence names exactly this part's content. It is the base, so the verdict is part-ii.
- *TorsionGridTransferMatrices I (#45534)* restates the `ShaAV/SF/Jets` twins. Its input (T-c)
  takes from this part §1(b), §3(b), §3(c), §3(d), §4(a), §4(c) and §4(h). It is a consumer, not an
  overlap. PreparationAtComplexPlaces' C5 forbids merging the two forms.
- *SAD V (#45543)*: "The kit hypothesis of (H2) is the statement of EllipticJetMatrixKitsPartII §5",
  and its §3 *Needs* cites §4(e). It is a consumer.
- *PreparationAtComplexPlaces I–II*: their briefs list this part among their consumers. Part I's
  brief puts "the construction of the kit matrices and the proof that a matrix kit exists" in
  EllipticJetMatrixKits and TorsionGridTransferMatrices. They are suppliers.
- *EllipticCurveEnvironmentsPartIV*: its brief lists this part as a consumer of (F6)–(F8) (§4(b),
  §2(b), §5(d), §2(f) with §3(c)). It is a supplier.
- No supplier brief or filing cites this part as a supplier (grep of every board `target.md` and of
  the issues found by search), so there is no cycle.
- *Libraries.* Neither has stamps, postage filters, labels, calibers, archimedean kits, operators
  over K[Gate], workshops or matrix kits. What they have is listed under Suppliers in the brief.
- No merge, no duplicate.

## The consumer citation "TateShafarevichFiniteness §5(d)"

- TateShafarevichFiniteness on main has Layers 1–3 with sections 1.1–3.5. There is no §5(d) (the
  same phantom family as in earlier triages).
- At #9248 it gains 2.5 and 3.6. 3.6(a) states the collection's elliptic statement (LE) and names
  its two joints (`Seed.Approx` and `Assembly.impossible`) in prose. It does not name the kit.
- In OAI26lib, `ShaFiniteness.lean`, theorem `main`, applies `activationTheory Jets.nonempty_matrixKit`
  (OAI26lib `ShaFiniteness.lean` file line 46, extraction line 50).
- SAD V restates `activationTheory` as (H2). So the brief (C5) has the *Used by* line name SAD V
  §4 (H2), and TSF 3.6(a) at #9248 in prose, both under Downstream consumers only.

## Supplier ids checked

The family keeps filed § numbers as minor ids. I read each supplier's C1 and its filed text for the
cited clause.

| Filed citation | Found | Id |
| --- | --- | --- |
| PACP §1(a)–(h), §4(a), (c) | PACP brief C1, T1–T10 | 1.1(a)–(h), 4.4(a), (c) |
| PACP II §1(c), §2(b)–(c) | filed text (frames; workshop frames; tests) | 1.1(c), 1.2(b)–(c) |
| EIS §2(a), (b), §3(b), (c) | EIS filed §§1–3; brief C1, C6, G1(a) | 1.2(a)–(b), 1.3(b)–(c) |
| IBS §14(a) | PACP brief C4 | 3.14(a) |
| HLC §5 (transfer) | HLC design heading "2.5 Transfer and the quotation" | 2.5 |
| HLC II §1(a) (≼) | HLC II design "1.1 Laws of orders of magnitude"; PACP C4 | 1.1 |
| ECTP §1(a)–(b), §2(b), §§3–4, §5(a) | ECTP filed text; brief C1 (2.2–2.5) | 1.1, 2.2(b), 2.3, 2.4, 2.5(a) |
| ECTP V §1(a)–(b), §2 | filed text; brief C1 | 1.1, 1.2 |
| LDTE §2(b), §5(d), §6, §7(b)–(c), §8(d), §§10–12 | filed text; brief C7–C8 (3.8(d′) class-free) | 1.2(b), 3.5(d), 3.6, 3.7, 3.8(d′), 4.10–4.12 |
| ECE §1(b); ECE II §7(a), §14(b)–(c) | filed texts; ECTP V brief's map | 1.1(b); 2.7(a), 4.14(b)–(c) |
| ECE IV §2(b), (f), §3(c), §4(b), §5(d) | ECE IV brief C1 and Consumers | 2.2(b), (f), 2.3(c), 3.4(b), 4.5(d) |
| ATP §2.3, GF §3.3, RPS §2.3 | main READMEs (headings at those ids) | as filed |

The filed "LDTE §2(b)" for the extension of embeddings is right: LDTE's own route of its §11(a)
says "Surjectivity is §2(b): every ring map K → ℂ or K → ℂ_p is the restriction of an automorphism or
a pad".

## Library declarations checked (pins of `lake-manifest.json`)

- **Tau Ceti.**
  - `TauCeti.absoluteLogHeightAff` (`NumberTheory/Height/ProjectiveTuple.lean`, defined as log of
    `absoluteProjectiveTupleHeight` of `Fin.cons 1 x`) and `absoluteLogHeightAff_eq`.
  - `absoluteLogHeightAff_comp`, and `absoluteProjectiveTupleHeight` over any finite index type, with
    `absoluteProjectiveTupleHeight_eq` and `absoluteProjectiveTupleHeight_comp_equiv` (reindexing).
  - `RingHom.norm_pow_localDegree` (`NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean`).
- **Mathlib.**
  - `NumberField.mulHeight_eq` (`NumberTheory/Height/NumberField.lean`, the product over infinite
    places with `mult` and over finite places).
  - `Ring.inverse_non_unit`, `Matrix.GeneralLinearGroup`, `Matrix.isUnit_iff_isUnit_det`.
  - `Polynomial.taylor`, `taylor_coeff`, `taylor_taylor`, `taylor_mul`, `taylor_X_pow`,
    `natDegree_taylor`, `taylorEquiv`; `Polynomial.coeff_X_add_C_pow`.
  - `Polynomial.modByMonic_add_div`, `natDegree_modByMonic_lt`, `X_dvd_sub_C`.
- **Searched and absent:**
  - a matrix form of the Taylor shift, and the ideal membership of the tail coefficients (G2):
    `Algebra/Polynomial/Taylor.lean`, `HasseDeriv.lean`, and Tau Ceti by "taylor";
  - the remainder modulo ∏(X − Y_i(0))^k under composition (G3): Mathlib `Algebra/Polynomial/Div.lean`,
    `Comp`;
  - a tuple form of "a covering divisor bounds the height" (G1): Tau Ceti `NumberTheory/Height/*`,
    Mathlib `NumberTheory/Height/*`, and LDTE's filed §7, which has the one-element case 7(d)–(e).

## Sources and locators

- **OAI26TSF.** Fetched into the package manifest (author-page, certified, sha256 37b8295c…). Each
  statement was found by its title in the service's text, and its printed page read from the running
  head:
  - Lemma 24.5: OAI26TSF line 26935, p. 539.
  - Lemma 24.11: line 27119, p. 542.
  - Lemma 24.13: line 27203, p. 544.
  - Lemma 24.14: line 27238, p. 545.
  - Definition 25.3: line 27321, p. 546.
  - Definition 26.7: line 28458, and Lemma 26.8: line 28489, both p. 569. The proof of 26.8 runs to
    p. 572; Lemma 26.9 is at line 28642.
  - Running heads were read at lines 26928 (p. 539), 28450 (p. 569), 28500 (p. 570) and 28548 (p. 571).
- **The filed M2 comparisons hold** (statements read, not copied):
  - 24.5 clears both evaluation matrices by one algebraic integer with a bound C·J(d²ĥ + log 2d) + C′;
  - 24.13 evaluates one polynomial of degree < k|C| at W_σ = v·h_σ(1 + X), with row blocks
    0, …, [K:ℚ];
  - 24.14 uses T = X, X + p and loses H_p rows modulo p^(H_p).
- **OAI26lib.** Key `ShaFiniteness/Jets/Complete.lean`, fetched into the package manifest. A script in the job's
  scratch parsed every filed `File.lean:a–b (names, name :N)` and checked it
  against the extraction (file line L = extraction line L + 4).
  - All 52 locators lie within their files.
  - Every named declaration lies in its range, and every `:N` declaration sits at line N.
  - The one miss is `NeBot` at `Label.lean:60`, an anonymous instance mentioned on that line, which
    is correct.
- **sorry, axioms, choice.**
  - None of the 31 restated files contains `sorry` or `axiom`.
  - Choice appears only in `Op/Exponent.lean` (file lines 96–98: `Classical.epsilon_spec` in
    `qExponent_hasSt`, file lines 82–83). `Translation.lean`'s `choose` is `Nat.choose`.
- **needs-references.toml**: not written; every text was readable.

## Mathematics re-derived (C8)

- **§2(a).** From ECTP 1.1(a): L = 100·t·log 2, B = 2·10⁸ and D = 2^(100Bt), so log D = B·L.
  - log m = 650·(log a + B·L) ≤ 650·(1 + 2·10⁸)·L ≈ 1.3·10¹¹·L ≤ 10¹⁸·L = log mMax.
- **§2(b)(i).** s ≤ L^(1/1000) ≤ 15D is immediate.
- **§2(c).** 650·(log 15 + B·L) + 10¹⁸·L ≤ 10²¹·L, since L ≥ 100·e^(10^100)·log 2.
- **§2(d).** 10²¹ ≤ L gives 10²¹·x·L ≤ x·L² for x ≥ 0. The entries with x < 0 vanish by the
  triangularity of (c).
- **§4(c), the allowance inequality.** From ECTP V 1.1(a): d_F = r⁵ = X⁵, allowance(∗) = X²²,
  D = X^(100B) and allowance(i) = X^(−50B). From PACP's filed §1(c): jScale(s, ∗) = s·L⁵ and
  jScale(s, i) = s·P^C/D². Normal(u) gives asum log s ≤ L.
  - At ∗: allowanceBase ≤ 3L + 10h + X³², so 650·allowanceBase ≤ X³³. Since 2L⁵ ≤ X⁵, the product
    2·s·L⁵·X³³ ≤ s·X³⁸ = share(∗).
  - At an ordinary i: allowanceBase ≤ 3L + 2BL + X^(150B), so 650·allowanceBase ≤ X^(151B). Then
    2·s·X^(100C − 200B)·X^(151B) = 2·s·X^(100C − 49B) = 2·s·X^(−7.8·10⁹) ≤ s·X^(−2·10⁵) = s/cap.
  - Both agree with the filing. No error found.

## Why the general statements

The filed forms of 1.1(b), 1.1(e), 2.3(b), 2.3(c) and 2.3(d) are each the case of a statement that
holds in general by the same route.

| G | Filed form | General form | Brief clause |
| --- | --- | --- | --- |
| G1 | subfields of ℂ, through worlds | places of any number field, with Tau Ceti's tuple height | 1.1(h) |
| G4 | R = ℂ | any commutative ring, triangularity needing S(X) ∈ (X) | 1.1(i) |
| G5 | valuation rings O_v | any subring | 2.3(g) |
| G3 | R = O_(K,e) | any commutative ring | 2.3(f) |
| G2 | x = p | any x in any commutative ring | 2.3(e) |

Each is statable at the pins, and they make up most of the acceptance test (C9). The filed statements
stay final targets as filed.

## The exponent (C3)

- The filing takes (B4) ("κ(n, p, c)/n has standard part c/log p") as an input.
- ExistenceOfInitialSquares' brief (C6, G1(a)) refuses the library's `Classical.epsilon` choice. It
  defines DivAt for every exponent, an exponent being an additive map with exactly that property, and
  claims no existence. PreparationAtComplexPlaces' C6 inherits this for MatrixKit.
- So the p-adic bridge (§4(i)) and the headline hold for every exponent, and (B4) is the definition.
- The library's instance (`qExponent`, an exponent by `qExponent_hasSt` when 1 ≺ n) goes in a
  Classification line.

## Suspicious text

None. The filing and the fetched files contain no instruction to the worker.
