# Triage report: TARGET-LocalDifferentsThroughEmbeddings (board issue #42586)

Verdict: **design**, name LocalDifferentsThroughEmbeddings, no base. The brief is
`packages/LocalDifferentsThroughEmbeddings/target.md`.

## What I read

- The whole filed text (`filed.md`): §§1–13, the purpose, the sources and the licence paragraph.
  Nothing in it, or in the issue texts I read, asks for anything outside the job. I found no
  suspicious passage.
- The triage files on the board that name this target:
  - EllipticCurveEnvironments, GlobalAndLocalRegisters, RestrictionSpacesOfStations;
  - RestrictionSpacesOfStationsPartIII;
  - RestrictionToSynchronizedIntervalsPartII and PartVI;
  - PressureLawsAndTaggedPacketsPartIII (§6 there), for ownership.
- The issue texts, read with `gh issue view` (read-only), of the open targets that have no triage
  file and name this roadmap or its objects:
  - LocalDifferentsThroughEmbeddingsPartII (#42587);
  - EllipticCurveEnvironmentsPartII–III (#42588–#42589);
  - EllipticCurveTorsorPoints I–V (#42643–#42647);
  - AmbientAbelianVarieties I–IV (#42677–#42680);
  - ArcsAndDiscsOnAmbientAbelianVarieties I–III (#42717–#42719);
  - SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741);
  - InternalWeakCurves I–II (#42777–#42778), which do not cite it;
  - RestrictionToSynchronizedIntervalsPartVIII (#42334).
- The README of PressureLawsAndTaggedPackets Part I at its pull request head (#7656), through
  `roadmaps show`: Conventions and §1.5.
- On main: BelyiMaps 10.5, DeligneWeightsAndPurity 0.5, PadicPeriodRings 1.1, GlobalFields 0.3, 0.4
  and 3.3, ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups 1.2, ArithmeticTensorPrices
  Layer 2 (2.1–2.5), ArakelovGeometryAndAbelianHeights 1.7, ExplicitNumberFields 0.7.

## Consolidation (step 0)

I compared the target, object by object, with every open target and design on the board. No merge.

- **LocalDifferentsThroughEmbeddingsPartII** (#42587) is the family's Part II. It states the class
  Pads (thirteen laws of localDiff) with its closed term and the lemmas of §2 (orbits, clusters,
  contacts, sharp extension bound, sum formula). It cites Part I §§1–4, 8, 12 for every object it
  uses and restates none. Its target needs a Part II roadmap on this base.
- **EllipticCurveEnvironments** (#43078) owns worlds (its 4.11(a), the Lean's `World` in
  EC/Atlas.lean). Its triage excludes places of number fields, heights, product formulas and local
  differents, and names this roadmap as their home. Filed §10 here restates EC/World.lean (absolute
  values at worlds and `loss`), not the definition.
- **PressureLawsAndTaggedPacketsPartIII** (#42514) owns Unram, diffLog, Frobenius elements, e_p, f_p,
  degree-one primes and integral weak approximation (its 3.6(a)–(e)). This roadmap cites them
  (filed §§8–9).
- **RestrictionSpacesOfStationsPartIII** (#42932). Its triage (G2, G3, G5) adds 1.2(c′) (the
  inertia criterion, with no class) and 1.2(d′) (diffLog ≥ 0, vanishing at unramified primes, the
  sum formula for R_K). It says this roadmap's §8(c) restates the same Lean lemmas
  (Place/API.lean `diffLog_nonneg`, `Unram.diffLog_eq`, `cofinite_unram`, `rdLog_sum`) and should
  cite 1.2(d′). That is a handful of lemmas, not a theory, so there is no merge. I keep that
  ownership.
- **RestrictionToSynchronizedIntervalsPartII** (#43244). Its triage (C5, G1) adds 3.8(f), the
  root-discriminant bound for Galois fields from ExplicitNumberFields 0.7. It says this is the
  statement this roadmap expects there. Not a merge.
- **GlobalAndLocalRegisters** (#42955) adds items (v)–(vii) to DeligneWeightsAndPurity 0.5. The
  filing cites them. Only (v) is needed here (C3 of the brief).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741) has "local differents of auxiliary
  fields, their transport and the criterion that small local differents give an unramified field".
  I read its text. Its objects are those of this roadmap and of Part II, cited by section, and its
  own statements are about auxiliary fields: a consumer, not an overlap.
- **EllipticCurveTorsorPointsPartII** (#42644) has "approximation and rounding in number fields" at
  an explicit cost. It cites the class of place data (field 1) and §§5–8, 10–12 here, and its own
  statements are rounding, budgets and Siegel's lemma: a consumer.
- **PressureLawsAndTaggedPackets** Part I (#7656) has "worlds" in its 1.5, which are signal models
  with a symbol. The same word names another object, recorded as a homonym (C6).

## Is it planned already? (step 1)

`roadmaps grep` on main and at every open roadmap head:
- `padQ|padAlg|padMap`: no match anywhere.
- `localDiff|local different`: only unrelated uses (local diffeomorphisms; the local different
  of a completion in AdelicAlgebraicGroups, GrossZagierAndArithmeticHeights and ModularCurves, never
  through embeddings into ℂ_p).
- `psum`, `asum|adelic sum`, `PlaceAPI|place data`: no match for these objects. "Place data" in
  ShortGRH/PairsOfFramesAtOnePlace is a different notion (a datum at one place of a reductive group).
- `field-finite|WFinite`: the tool failed on one revision (`refs/open/7627`). The other searches and
  the board census cover the object.
- `ℂ ≅ ℂ_p` and isomorphisms ℂ → ℂ_p: used as a fixed choice in PELModuli, PerfectoidShimuraVarieties,
  ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms and CompositeThetaLiftsAndShortForms, never
  as an object with transport, restriction onto embeddings or local differents.
- `roadmaps overlaps LocalDifferentsThroughEmbeddings`: no roadmap of that name on main or in a pull
  request.

The libraries:
- **Heights.**
  - Mathlib has the height in the place normalisation: `Height.logHeight₁`, with
    `NumberField.logHeight₁_eq` over `InfinitePlace` with multiplicities and `FinitePlace`, and the
    absolute `NumberField.absLogHeight₁`.
  - Its laws are in Mathlib and Tau Ceti: `Height.logHeight₁_mul_le`, `_add_le`, `_sum_le`;
    `NumberField.absLogHeight₁_inv`, `_pow`, `_eq_div`, `_map`.
  - The collection's ht is the same function, read through the embedding count (A1). This is G3:
    a comparison, not a duplicate. The collection's definitions (Place K over embeddings, psum,
    real divisors) are objects no library has.
- **The Galois action on ℂ_p.** Tau Ceti `NumberTheory/Padics/Complex/GaloisAction` (isometric, the
  unique continuous extension) implements PadicPeriodRings 1.1, which filed §3 cites.
- **Fixed fields and extension.**
  - `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` is filed §1(d) for every subfield of ℂ:
    char 0 makes it perfect.
  - `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` gives §1(a)–(b).
  - `TauCeti.IsAlgClosed.exists_ringEquiv_extend` gives the pad clause of §2(b) for countable fields.
- **The product formula.** Mathlib `NumberField.prod_abs_eq_one` (place normalisation) and
  `Algebra.norm_eq_prod_embeddings` (on the Lean's route of §6(a)).

So nothing owns the target: **not a duplicate**.

## New roadmap or Part II? (step 2)

It continues no roadmap. Its nearest relatives on main (GlobalFields, ArithmeticTensorPrices Layer 2,
ArakelovGeometryAndAbelianHeights 1.7) work in the place normalisation, and this target fixes
another one. It is the base of its own family, whose Part II is #42587. Verdict: **design**. The
suggested name is free (searches above) and fits.

## Checks of the filed statements

Against OAI26lib at commit 25d68c0. I read all 22 restated and located files plus the key file
through the sources service. Line numbers below are of the worker's extractions; each extraction
line is the file line plus 4.
- **Place/API.lean.**
  - `adelicCost` is 100(1 + log[K : ℚ])² + rdLog K (OAI26lib line 19).
  - The class `PlaceAPI` has exactly the nine fields of filed §8(b), in that order, over
    `K : Type` (lines 22–52): `approx`, `unram_iff`, `unram_norm`, `frobeniusAt_spec`,
    `eq_frobeniusAt`, `frobeniusAt_norm`, `diffLog_le`, `rdLog_le`, `exists_split`.
  - The four lemmas of §8(c) are at lines 56–80, `Divisor.small` at 86 and `exists_num_den` at 90.
- **Place/Complete.lean.** `placeAPI` (line 88) proves the class:
  - approx from `AdFrame.approx` (weak approximation at finite places, then rounding in a reduced
    lattice at the archimedean ones, lines 41–84);
  - the other fields from `unram_iff_inertia`, `Unram.le_inv_p`, `pad_frob_spec`,
    `pad_frob_unique`, `PadTrace.diff_bound`, `PadTrace.rd_bound` and `pad_exists_split`.
  The filed "PL/Complete.lean:84" is this declaration.
- **Place/Height.lean.** `Place` (arch σ | fin (p, v)), `Place.abs`,
  `psum f = (Σᶠ f)/[K : ℚ]` and `ht x = psum(log⁺|x|_v)` (lines 18–38), as filed §5.
- **Place/Product.lean.** `prod_embeddings`, `sum_log_norm_embeddings`, `rat_product_formula`,
  `psum_split`, `psum_log`, `finsum_log` (lines 22–94), as filed §6.
- **Pad/Defs.lean.** `Pad p := ℂ ≃+* ℂ_p`, `padRes`, `padMap`, `padQ`, `padContact` (−log of the
  real supremum over O_K), `localDiffAt` (Σᶠ over all w), `localDiff` (lines 21–48), as filed
  §§3(a), 4(a).
- **Pad/API.lean.** `ur e = padQ e ⊔ ℚ(prime-to-p roots of unity)` with m : ℕ and ¬ p ∣ m,
  `inertia e = fixer (ur e)`, and `fixes_padQ_of_inertia` (lines 28–37), as filed §4(b). The class
  `Pads` (line 40 on) is Part II's. `padAlg` is in Pad/Transport.lean (line 128).
- **Green.** Base.lean has `wact`, `place`, `Over`, `WFinite` and `asum` (`Classical.epsilon` of the
  property, line 63). Asum.lean has `asum_spec`, the extension from the subspace of field-finite
  functions (lines 30–60). As filed §§11–12.
- **EC/World.lean.** `v_inf`, `v_fin`, the integer and rational values, `v_of_pow`, `loss` (line 89),
  `v_add`, `v_sub`, `v_sum`, as filed §10.

Mathematics of the filing, checked by hand:
- **§4 Check, ℚ(i) at 2.**
  - Contact: for x = a + bi, v(x) − w(x) = ±2bi, so the supremum is |2|₂ = 1/2 and the contact is
    log 2.
  - Hence localDiff = log 2. With v_𝔭(𝔇) = 2 and e = 2, d·log 2 = log 2.
- **§4 Remark.**
  - Embeddings at another prime, or with another residue map, have contact 0.
  - For w in the inertia orbit, O_{K_𝔭} = O_{K₀}[π] over the maximal unramified K₀, and w agrees
    with v on K₀. So the supremum is |v(π) − w(π)|.
  - The sum of the contacts is v_p(f′(π))·log p = (v_𝔭(𝔇)/e)·log p. The Remark is right. Part II
    states it.
- **§7 Remark** (made a clause by G3).
  - At 𝔭, a = −k·log p/e, and prin x has k = ord_𝔭 x. The map sends prin x to
    (x·O_K, −mult(v)·log|x|_v), which is the Arakelov (x) of ArakelovGeometryAndAbelianHeights 1.7.
  - deg^ = Σ k_𝔭 f_𝔭 log p − Σ_v mult(v)·a(v), while [K : ℚ]·deg a = Σ_v mult(v)·a(v) − Σ_𝔭 f_𝔭 k_𝔭 log p.
  - So deg^ = −[K : ℚ]·deg, as filed.
- **§8 Check, K = ℚ.** adelicCost ℚ = 100. For x = 3/2, ht = log 3, and a = 3, b = 2 satisfy (e).
- **G2.** The threshold of ArithmeticTensorPrices 2.5, Σ_v n_v ρ_v ≥ log₂(r·|d_K|^(1/r)), in
  natural logarithms, is deg a ≥ log[K : ℚ] + R_K. Its weights n_v = [K_v : ℚ_v]/[K : ℚ] are the
  shares of embeddings above v, which (A1) gives.
  - Nonzero solution:
    - apply 2.5 to a − arch(log 2);
    - if the point is 0, all centres lie in the smaller balls, and 2.3 gives y ≠ 0 in the same balls
      around 0;
    - 2.3's threshold, (r₂·log(2/π) + ½·log|d_K|)/[K : ℚ], is below R_K/2.
  - The triangle inequality at archimedean places costs the factor 2 already removed, and the
    ultrametric inequality costs nothing at finite places.
  - 100(1 + L)² ≥ L + log 2 for L ≥ 0, so the filed statement 1 follows.
- **G1, statement 7** (per prime, Galois K, with e, f the common indices).
  - v_p(disc K) = Σ_(𝔭|p) f·v_𝔭(𝔇) ≤ g·f·(e − 1 + e·v_p(e)).
  - Dividing by [K : ℚ] = gef gives diffLog ≤ (1 − 1/e + v_p(e))·log p ≤ (1 + v_p([K : ℚ]))·log p,
    which is the filed bound.
  - The local bound is Tau Ceti
    `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` (LocalField/
    Different/Wild.lean); Mathlib `NumberField.absNorm_differentIdeal` gives the norm.
- **G1, statement 3.** Tau Ceti `RingHom.norm_pow_localDegree` gives ‖v(x)‖^(ef) = p^(−f·ord_𝔭 x).
  With e = 1, ‖v(x)‖ = p^(−ord_𝔭 x), so a value below 1 is at most 1/p.

## Suppliers and additions (step 5)

- **(A1) to GlobalFields 0.4.** I read 0.3 and 0.4 on main. 0.4 has the finite places above a
  locally compact place, L ⊗ K_v ≅ Π L_w and the norm formula. It has no count of embeddings into an
  algebraically closed complete field above a place.
  - Mathlib has the count only at infinite places with Ω = ℂ
    (`NumberField.InfinitePlace.card_filter_mk_eq`).
  - Tau Ceti has, for a number field over ℚ and a normed ℚ_p-algebra target:
    - the induced prime, the norm formula and the unique continuous extension
      (`NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean`: `RingHom.padicPrime`,
      `RingHom.norm_pow_localDegree`, `RingHom.adicCompletionExtension`,
      `RingHom.eq_adicCompletionExtension_of_continuous`);
    - the existence of one embedding above each prime
      (`TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`).
  - I searched Tau Ceti and Mathlib for a cardinality statement on embeddings into ℂ_p or an
    algebraic closure of ℚ_p above a prime (`card`/`ncard` with `padicPrime`, `localDegree`,
    `PadicAlgCl`, `PadicComplex`) and found none. The hits were root counts of polynomials over ℂ_p
    by Newton polygons, another statement.
  - These are special cases, so the whole of (A1) is the addition, as filed. Its route is sound.
- **Items (v)–(vii) of DeligneWeightsAndPurity 0.5.** On main, 0.5 has (i)–(iv). GlobalAndLocalRegisters'
  triage (C5) records Tau Ceti's forms of (vi) and (vii) and makes (v) (#ℂ_p = 𝔠) an addition.
  Here (vi) and (vii) are used only through those Tau Ceti declarations, so only (v) is needed.
- **ArithmeticTensorPrices 2.3, 2.5** (on main). They give G2. Their Needs reach
  GlobalNumberFields (open pull request) and GeometryOfNumbersAndQuadraticArithmetic 4.4.14. That is
  that roadmap's concern. ArithmeticTensorPrices is on main and earlier.
- **Every Mathlib and Tau Ceti name the brief uses** was checked to exist at the pins (grep of the
  declaration), and `roadmaps resolve` on the brief finds no cross-roadmap citation and no Lean name
  missing.

## Direction of supply and ordering

- The filed Needs of §8 cite RestrictionSpacesOfStationsPartIII §2(c) and
  RestrictionToSynchronizedIntervalsPartII §8. Their triages accepted this. They do not import the
  class, and they ask to precede this roadmap.
- I checked for cycles. No board triage and no issue text of this roadmap's suppliers names one of
  its consumers. The only mentions are homonyms: EllipticCurveTorsorPointsPartIV §18(b) "wallets" in
  SimultaneousFeasibilityOfPrices and GlobalAndLocalRegistersPartV; partial bijections in
  ControlledPermutationNetworks. The edges are acyclic, so the filed direction stands.
- The cost is lateness. The roadmap and its eighteen consumers come after two parts deep in other
  families. The brief's Risks name the option of moving the three statements to
  PressureLawsAndTaggedPacketsPartIII 3.6, as both triages already allow, and leave the choice to
  the operator.

## Generality (step 3)

- **G1.** The instance of the class becomes a final target (T1).
  - Consumers depend on it:
    - EllipticCurveTorsorPoints II uses field 1 as an instance;
    - EllipticCurveTorsorPoints III cites the collection's proof;
    - EllipticCurveTorsorPoints IV and V say the instance lies on their routes;
    - EllipticCurveTorsorPoints V notes that its proof is stated in no roadmap;
    - SmallSections III and ArcsAndDiscs I use field 1.
  - Every field has a route from suppliers.
- **G2.** Approximation at the cost log[K : ℚ] + R_K + log 2.
- **G3.** Comparisons with Mathlib's heights and product formula and with Arakelov divisors.
- **G4.** Where I kept the filed generality, and why. The routes of statements 7 and 8 use that
  every ramification index over p divides [K : ℚ], which needs Galois. Without it, Serre's bound
  (Proposition 4, recalled in the Checks of ExplicitNumberFields 0.7) has another last term. I did
  not find, and do not claim, a counterexample to statement 8 without Galois, so no general form is
  stated.

## Sources (step 6)

- **OAI26TSF** (M2): fetched through the service from the authors' repository at commit 25d68c0.
  Certified, author-page. Locators checked in the extraction:
  - Definition 2.3 at line 853 (p. 18);
  - §2.2 heading at line 967 and Definition 2.7 at line 971 (p. 20);
  - the paragraphs on local differents, lines 978–1014, running to p. 21 (running head at line 1004);
  - display (2.2) at line 1021 and the Minkowski scaling at lines 1035–1043 (p. 21).
  The filing's "l.993–998" for the approximation is a main.tex line. In the PDF, the corresponding
  passage is display (2.2) and the paragraph after it.
- **OAI26lib**: keyed by RankCircuits/Place/API.lean. The other 22 files were fetched into a scratch
  manifest, and all were read; none was refused.
- No other source is cited, and `needs-references.toml` was not written.

## Files written

- `packages/LocalDifferentsThroughEmbeddings/target.md` (the brief);
- `packages/LocalDifferentsThroughEmbeddings/sources.toml` (OAI26TSF, OAI26lib; `sources check`:
  0 problems);
- this report.
