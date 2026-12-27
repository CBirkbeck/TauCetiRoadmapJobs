Verdict: part-ii
Name: EllipticCurveEnvironmentsPartVI
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part VI: prices of elements of the field of a job, the action of a Frobenius element on torsion grids, and gates, ratios, escorts, halos and the exchange of theta sections on grids

This target was filed as board issue #45857. The filed text (`packages/EllipticCurveEnvironmentsPartVI/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C10 and to the general statements G1–G3 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartVI.md`) records the searches, the check of every filed
locator against the formal library, and the census of consumers.

## Scope

**The family.** Each part of EllipticCurveEnvironments is filed as its own target. A later part is a
`part-ii` of Part I, as for Parts II–IV.

| Part | Roadmap | Board state (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | EllipticCurveEnvironments | package; roadmap PR #9292; ORDER line 93 | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
| II | EllipticCurveEnvironmentsPartII | design (`packages/EllipticCurveEnvironmentsPartII/design/README.md`); ORDER line 173 | 0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15 |
| III | EllipticCurveEnvironmentsPartIII | design (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`); ORDER line 639 | 1.1, 1.1a, 1.2–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
| IV | EllipticCurveEnvironmentsPartIV | DESIGN #46453 (triage file) | 1.1, 2.2, 2.3, 3.4, 4.5 |
| V | EllipticCurveEnvironmentsPartV | target #45856, claimed | — |
| VI | this roadmap | target #45857 | 1.1, 2.2, 3.3 (C1) |
| VII–IX | EllipticCurveEnvironmentsPartVII, …PartVIII, …PartIX | targets #45858, #46817, #46987 | consumers |

The filing lists eight parts, and Part IX is filed as well. The README describes Parts I–III by name
and contents, since it cites them. It mentions that later parts exist, without their contents or
ids (C7). Nothing in this part uses Parts IV and V, as the filing says.

**What this part owns.** These are tools that the collection applies to one job of an environment
(Part I 4.13(c)). The filing has three sections, and their order is forced by the dependencies.

1. **Layer 1, prices in the field of a job (filed §1, id 1.1).**
   - (a) The calculus of clear and two-way clear numbers, whose notions are Part III 2.5.
   - (b) The reserve divisor of K.
   - (c) Postage and stamps.
   - (d) Reduction at good and test primes, and buoys.
   - (e) Quotes, and the quotes of theta values at buoys.
   - (f) log[K : ℚ] ≤ k⁴, and, given the class of place data, Unram(K, p) off 𝔅, R_K ≤ k⁵ and
     adelicCost K ≤ k¹².
2. **Layer 2, Frobenius on torsion grids (filed §2, id 2.2).**
   - (a) Integral lifts of the x-line pairs of r + m·Frob_p.
   - (b)–(c) Congruences and the isometry of a Frobenius element.
   - (d) Reduction commutes with Frobenius.
   - (e) The characteristic relation F² − tr(p)F + p = 0 on the grid of full level. This is the
     headline.
   - (f) Polynomial Frobenius.
   - (g) A Frobenius element on the square root of the radicand.
3. **Layer 3, gates and ratios (filed §3, id 3.3).**
   - (a) Strain, bow, strut and drift.
   - (b)–(c) Candles, lamps and gates, with their prices.
   - (d) Ratios.
   - (e) The lower bound of a lamp.
   - (f) The paired escort. This is a headline.
   - (g) Beams, halos, rays and flux.
   - (h) Halos on discs, with forward differences.
   - (i) Interpolation on standard discs, and halos read as gates.
   - (j) Closeness and the exchange at a clean place. This is a headline.
4. **A closing section, "Relation to the manuscript"** (the filed "What the manuscript states"). It
   is not a `### k.n` target (C10).

**Boundaries.**

- *Not here, the objects of Parts I–III.* These are cited by their ids (C1).
  - Part I: grids, the phase, χ_n (1.1–1.3); theta data, σ, ψ_z, μ, S(d, z), regularity and division
    (2.5–2.7); coordinates, theta models and the action of the automorphisms of ℂ (3.8–3.10); places,
    traces, good primes and metrized theta models (4.11); bases, levels and heights (4.12); jobs,
    adequacy and the field facts (4.13); flipped primes (4.14(a)).
  - Part II: elliptic functions (1.3); ρ_w and good primes (2.7, 2.7a); quadratic functions and the
    polar (2.8); matched pairs, the transport ratio and Ω_g (3.11); δ_w, N_w, the slack and the
    estimates (4.14); weights (4.15).
  - Part III: the local parameter and torsion (1.1); the rim, the Schwarz lemma and the Lipschitz
    bound (1.3); relief, allowances, clear and two-way clear (2.5); coins (2.6); heights (2.7); the
    count bound (3.14(e)).
- *Not here, divisors and the class of place data.* LocalDifferentsThroughEmbeddings states places of
  K (3.5), divisors, covers, bills and heights (3.7), adelicCost and the class with its proof (3.8),
  and worlds with loss_w (4.10). R_K, Unram and "Frobenius at V" are those of the Conventions of
  PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII, which LocalDifferentsThroughEmbeddings
  restates.
- *Not here, the classical theory over finite fields and local fields.* EllipticCurves §1.12, Layer 3
  and §4.2, and the pinned libraries (C3), own the degree form, the Frobenius identity, x-line maps
  of isogenies and the reduction of points.
- *Comparisons, never inputs.*
  - ArithmeticGaloisRepresentations §6.1 (reduction of torsion of order prime to the residue
    characteristic, with Frobenius) for 2.2(d)–(e);
  - AdelicImagesAndModularCurves §3.2 and Tau Ceti `WeierstrassCurve.torsionGaloisAction` for the
    strain;
  - HeightsRationalPointsAndObstructions §1.1 and Tau Ceti `WeierstrassCurve.kummerCocycle` for the
    drift.
- *Not here, the uses of these tools.* Palette letters, depth divisors, spectra and boards (Part VII),
  stamps of every level with clearing (SimultaneousTranslatedFlagsPartIII, see G3), wraps and
  Frobenius data (LiftedTorsionGridInterpolationPartII/III), and shears and seals
  (FrobeniusShearsOnGrids IV, VI) consume this part.

**Consolidation.** I compared every open target and design on the board by object. The report gives
the evidence.
- No target or design plans a reserve, postage or stamps in the field of a job, quotes, buoys, the
  reduction of T² at an isomorphism ℂ ≅ ℂ_p, the characteristic relation of a Frobenius element on
  the grid of a job, candles, lamps, gates, ratios, escorts, beams, halos, or the exchange of theta
  products.
- Twelve open targets cite this part by filed § (Consumers). They state other objects on top of it.
- SimultaneousTranslatedFlagsPartIII defines stamps of every level n. It extends this part's level-k⁴
  stamps and calls them that, so the two overlap in one definition only, not in a theory. G3 states
  the general definition here, the earlier roadmap in supply, so that the other cites it.

So there is no merge, and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.** Keep the filed numbering, with the filed § number as the minor id: Layer 1 is
  1.1, Layer 2 is 2.2 and Layer 3 is 3.3.
  - Clause letters stay as filed, together with the roman subclauses 1.1(d)(i)–(iii) and
    3.3(h)(i)–(vi). Consumers cite them: §1(d)(iii), §3(h)(ii), §3(h)(vi) (Consumers).
  - The Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n, as Part
    I's README does.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: 1.1(g) and 1.1(h) for G3 and G2, and 2.2(h) and 2.2(i) for G1 and G2.
  - The filed "Notation" stays a labelled Conventions bullet named **Notation**. LiftedTorsionGridInterpolationPartII
    and SimultaneousTranslatedFlags cite "EllipticCurveEnvironmentsPartVI, Notation" for the world
    w(v) of a place v of K, with |ι(x)|_(w(v)) = |x|_v.
  - Cite Part I at the ids of its README and Parts II–III at the ids of their designs (table above),
    "Part I 4.13(d)" in prose and "EllipticCurveEnvironments §4.13(d)" on Needs lines. Cite
    LocalDifferentsThroughEmbeddings at 3.5, 3.7, 3.8, 4.10 (the filed §§5, 7, 8, 10). If a supplier
    design renumbers, follow it.
- **C2, citations of the sources.**
  - M1 is OAI26BSD (manifest), cited by printed number and page, all checked (report):
    - Definition 3.6 and Theorem 3.7 (p. 25);
    - Definition 3.9 and Lemma 3.11 (p. 32);
    - Definitions 3.15–3.16 (p. 37);
    - Definitions 3.17–3.18 and Lemma 3.19 (p. 38);
    - Definition 3.48 (p. 71);
    - Definitions 4.1 (p. 118) and 4.2 (p. 119).

    It serves the closing section only.
  - The formal library is OAI26lib at commit 25d68c0, with EC = lean/OAI/NumberTheory/RankCircuits/EC
    and FZ = …/RankCircuits/Freeze. It is cited by path and declaration name, never by line.
  - Every filed "File.lean:N" becomes the declaration at that line. All of them were checked
    (report). Examples: EC/Froben.lean:93 is `froben_char_grid`; :116 is `froben_poly`;
    EC/Escort.lean:47, :99 are `escort'`, `escort`; :20 is `lamp_lower`, a private lemma;
    EC/Exchange.lean:68 is `clean_fin`, :114 `exchange`, :163 `exchange_two`; EC/KPoly.lean:57 is
    `rep_int`; EC/Hasse.lean:59, :85 are `degree`, `frob_char`; RankCircuits/Place/Complete.lean:84 is
    `placeAPI`. None of the 29 files read contains `sorry` or an axiom.
  - The filed instance "the collection's class of ultrametric absolute values" (Mist/Absolute.lean,
    class `Ultra`, one field) is read as Mathlib's `IsNonarchimedean` of |·|_w. It holds exactly at the
    places over a prime (LocalDifferentsThroughEmbeddings 4.10(a); Part II 0.17). The files
    RankCircuits/Mist/Absolute.lean and EC/World.lean are named in a remark only, never as a
    supplier.
  - Lean names in `Suggested.lean` avoid the collection's names (Stamp, Quote, Buoy, Ratio, Close,
    Clean, halo, beam, candle, gate, strain, bow, …), as Part I's package did. Parts I–III's names are
    reused (Part I's package: `ThetaModel`, `MetrizedThetaModel`, `ThetaBase`, `ComplexPlace`, …), and
    so are LocalDifferentsThroughEmbeddings's (`Place`, `IsDivisor`, `adelicCost`, `Unram`,
    `IsFrobeniusAt`, `frobeniusAt`, `PlaceAPI`, `World`).
- **C3, the libraries own these. Cite the declaration, and keep the filed statement as its corollary.**
  All were found at the pins (report).
  - 1.1(d), the reduction map:
    - Tau Ceti `WeierstrassCurve.Affine.Point.reductionHom` at the valuation u ↦ ‖e(u)‖ of ℂ;
    - its kernel `reductionHom_eq_zero_iff` and coordinates `reductionHom_some_of_valuation_le_one`;
    - surjectivity `reductionHom_surjective`;
    - `TauCeti.ValuationRing.isStrictlyHenselianLocalRing` and `TauCeti.ValuationRing.isAlgClosed_residueField`;
    - `WeierstrassCurve.Affine.Point.reduction` with `reduction_eq_zero_iff` (any reduction).

    The design checks that Tau Ceti's integral model of y² = x³ + ax + b is that equation, with
    unit discriminant at a good p (Part II 2.7(d)). The residue field of that valuation ring is
    identified with k_p through e.
  - 1.1(d), the facts on Ẽ_p, which the filing takes from EC/Fiber.lean:
    - the count bound 0 < #_p ≤ 2p + 1 ≤ 2p² is Part III 3.14(e);
    - the points fixed by Frob_p are the images of the points over ℤ/p, from Mathlib
      `ZMod.pow_card`, `FiniteField.roots_X_pow_card_sub_X` and `WeierstrassCurve.Affine.Point.map_injective`.

    So 1.1(d) is T1 with no "given".
  - 2.2(a), the pair of the known side:
    - Tau Ceti `TauCeti.Isogeny.xRatFunc` (Isogeny/XRatFunc.lean) gives x∘φ = N(x)/D(x) for every
      isogeny of Weierstrass curves (`fieldPullback_genericX_eq_aeval_div`);
    - deg φ is the degree of N (`degree_eq_natDegree_num_xRatFunc`) and deg D < deg N
      (`natDegree_denom_lt_natDegree_num_xRatFunc`);
    - pointwise forms: `pointMap_ofIsogeny_some_eq_zero_iff`, `xCoord_pointMap_ofIsogeny_some`;
    - deg(m·π + r) = r² + a_p·rm + p·m² is `TauCeti.Isogeny.Hom.degree_zsmul_ofIsogeny_baseChangeFrobenius_sub_zsmul_id_eq_frobeniusTrace`.

    Applied to the endomorphism r + m·π of the reduced curve over 𝔽_p (`Hom.toIsogeny` when it is
    nonzero), the pair has coefficients in 𝔽_p directly. Normalise it so that A is monic, then lift
    to ℤ. This replaces the collection's pair (EC/Hasse.lean `degree`, EC/Kummer.lean) and the route
    through Frobenius-fixed coefficients. With it 2.2(a) is T1, argued here. If the comparison of the
    point maps over k_p with the base change fails, keep the filed T2.
  - 2.2(d): the identity Frob_p² − tr(p)·Frob_p + p = 0 on the points over k_p is Tau Ceti
    `TauCeti.Isogeny.map_frobeniusAlgHom_map_frobeniusAlgHom`, for every extension of the finite
    field. tr(p) = p + 1 − #_p is `WeierstrassCurve.frobeniusTrace_eq_card_point` with Part I 4.11(b).
    The roadmap homes are EllipticCurves §1.12 and Layer 3 (the zeta strand, milestone (i)). So the
    filed "given EllipticCurves Layer 3" is discharged by the library.
  - 2.2(g): Mathlib `legendreSym.eq_neg_one_iff`.
  - 3.3(h)(v): Mathlib `fwdDiff` (with `fwdDiff_iter_eq_sum_shift` for the iterate).
  - 3.3(a): the strain is the reading on T² of Tau Ceti `WeierstrassCurve.torsionGaloisAction`, and
    the drift of `WeierstrassCurve.kummerCocycle`, which is stated for the absolute Galois group.
    Both are Compare lines, as filed.
- **C4, the class of place data and the Frobenius hypothesis.**
  - Keep the filed forms, with the class (LocalDifferentsThroughEmbeddings 3.8(b), statements 2, 3,
    5, 6, 8) as a hypothesis in 1.1(f) and 2.2(b)–(f), and "g is a Frobenius at V" as a hypothesis in
    2.2(c)–(f). Consumers cite them "given the class" (LiftedTorsionGridInterpolationPartIII §6(d),
    FrobeniusShearsOnGridsPartIV).
  - LocalDifferentsThroughEmbeddings 3.8(g) proves the class (`placeAPI`, T1 there). Statement 4
    makes Frob_V a Frobenius at V for every Galois K. So the hypotheses can be discharged, and G1 and
    G2 record this. The filed sentence "no statement here asserts that a Frobenius element exists"
    stays true of the filed clauses only.
- **C5, red_e is defined, not chosen.**
  - The filing's red_e is "fixed once by choice" (EC/Reduction.lean). Define it as reductionHom (C3),
    read on T² through Part I 3.10(a) (T² ≅ the points over ℂ). On Ẽ_p, use the residue field of the
    valuation of e, identified with k_p through e.
  - State the filed properties: red_e is additive, red_e(P) ≠ 0 iff ρ_e(P) = 1, and then the
    coordinates reduce.
  - Add as a remark that any additive map with these properties equals red_e, since a point of Ẽ_p
    is determined by being nonzero and by its coordinates. So the collection's map is this one. This
    is the filed Remark of 1.1(d), and Part I's convention "Choices as data".
  - Likewise act(g) and the extensions of embeddings are quantified over every admissible choice
    (Part I 4.13(d)). Statements on full depend only on act(g) restricted to S_k; say so once.
  - The world w(v) is any extension, and |ι(x)|_(w(v)) = |x|_v does not depend on it.
- **C6, homonyms.** The Conventions record each homonym once, and a section never uses one symbol for
  two things.
  - *b*: the auxiliary torsion point is b_J (Part I's name) and b̃_J its lift. The base point of a
    beam or halo is another letter. b is also the integer coefficient, and a function G_d → K in
    3.3(f).
  - *σ*: σ is the theta function. Write elements of Gal(K/ℚ) as g or h (Part I writes h), and
    archimedean places of K as embeddings, not σ.
  - *ρ*: ρ_w and ρ_e are the disc function. Name the radicand once (Part I writes ρ, the filing rad),
    and never write it as a bare ρ next to ρ_w.
  - *β_g*: the filing's β_g is Part II 3.11(c)'s Ω_g. β is Part I's Hamel projection, so write Ω_g.
  - *k, d, N*: k is the job parameter and k_p the residue field. d = ℓ^k, while d in 2.2(a) and in
    3.3(h)(v) is a degree or an order of difference. N is the full level, N_w the quadratic
    function, and N′ the main level.
  - *Other letters.* e is an isomorphism ℂ ≅ ℂ_p, and exp(t) is the exponential. w is a place of ℂ,
    and points of ℝ² in 3.3(b) are another letter. c is an integer in gates, an element of K in the
    exchange, and a coin in routes. t is a price, a point of G_d and a point of ℝ². s is the slack
    s_w, a price and a point of ℝ² in the escort. A, B are the polynomials of 2.2(a), the bounds of
    3.3(h)–(i), and A_w is the allowance. L is a loss and the elliptic function of 3.3(i). F is the
    point map act(g) on T².
  - *place*: a place of K (LocalDifferentsThroughEmbeddings 3.5) versus a place of ℂ (Part I 4.11(a),
    a world there).
  - *Words used elsewhere for other objects.* Stamps and postage of PressureLawsAndTaggedPacketsPartXI/XII
    and HeightBoundedTensorPrices; the Gram factor "reserve" of SimultaneousTranslatedFlagsPartII;
    the lamps of SimultaneousVerticalRestriction and LiftedTorsionGridInterpolationPartII's lamp_a; the
    manuscript's gates of circuits (Definition 3.48).
  - The collection's names (reserve, postage, stamp, quote, buoy, candle, lamp, gate, ratio, escort,
    beam, halo, flux, ray, close, clean, strain, bow, strut, drift) are each defined at first use.
    Where the manuscript has a name (local depth, auxiliary torsion point, test prime), it leads.
- **C7, direction of supply.**
  - Suppliers come earlier in the merge order: Part I (ORDER 93), Part II (173), Part III (639),
    LocalDifferentsThroughEmbeddings (638), PressureLawsAndTaggedPackets (62),
    PressureLawsAndTaggedPacketsPartIII (560), HeightsRationalPointsAndObstructions (172),
    ArithmeticGaloisRepresentations (75), AdelicImagesAndModularCurves (427), and EllipticCurves on
    main. This part goes after Part III.
  - None of them cites this part (searched; report).
  - No Needs line names a consumer or Parts IV–V. The filed overview's "proved in Part V §3(d)"
    becomes prose without an id.
  - The comparisons of Boundaries stay in Compare lines or remarks.
- **C8, statuses.**
  - 1.1(a)–(e) are T1. 1.1(d) is T1 outright (C3).
  - 1.1(f) is T1, its last three statements given the class.
  - 2.2(a) is T1, argued here, by C3, else T2 as filed.
  - 2.2(b), (c) are T1: the first statement of (c) needs no class, and the rest is given the class.
  - 2.2(d)–(f) are T1 given the class and the hypothesis. The identity in (d) is the library's.
  - 2.2(g) is T1, with no class.
  - 3.3(a)–(j) are T1, as filed. 3.3(e) restates a private lemma of EC/Escort.lean; say so.
  - G1, G2 and G3 are T1, argued here.
  - Statements whose Lean form divides (3.3(b), (d), (g), (h)(ii); EC/HaloDisk.lean `halo_v` has no
    hypothesis) are stated with the side conditions under which the quotient is the classical one
    (b ≠ 0, x + b ≠ 0, n·y + b ≠ 0, …). A remark says that the Lean's form holds unconditionally with
    x/0 = 0.
- **C9, the acceptance test (`Suggested.lean`).**
  - Headlines, each with `sorry`:
    - G1, the relation on n-torsion with no class and no job. It needs only Part I's theta models,
      coordinates and good primes, LocalDifferentsThroughEmbeddings's `IsFrobeniusAt`, and Tau Ceti's
      trace.
    - 2.2(e) in the filed form, if a job is available.
    - 3.3(f), the paired escort.
    - 3.3(j), the exchange and the double exchange.
  - Part I's `Suggested.lean` defines `ThetaBase` but no environment or job, and Parts II–III have no
    `Suggested.lean` yet. Do not define their structures again, and do not use sorry'd data.
    - If a job is needed and no supplier module has one, state the headline over the data it uses: a
      base, k, a number field K ⊆ ℂ (an `IntermediateField ℚ ℂ`) with the adequacy properties of Part
      I 4.13(b) as hypotheses, and b_J of order d⁸. That is a "simple definition it needs".
    - Otherwise choose headlines that avoid the job: G1, and the exchange stated for a metrized theta
      model at a standard place on a grid G_n with |n|_w = 1, where N_w vanishes.
  - Places of ℂ over primes use `IsNonarchimedean`. Import the Mathlib and Tau Ceti modules used, not
    all of Mathlib. Use no `set_option`.
- **C10, the closing section.** The filed "What the manuscript states" becomes "Relation to the
  manuscript", one line per difference, in the design's own words, with the locators of C2. The
  filed reference "Part I §15 compares the test primes" is item 7 of Part I's "Relation to the
  manuscript", which has no id.

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §). The Lean
declarations are those of C2.

**Layer 1 (filed §1).** Let J be a job of an environment E (Part I 4.13(c)).

- **1.1.**
  - (a) The clear calculus, filed as stated. Two-way clearness at level 0 is |x|_w = 1 at every w,
    and it holds for roots of unity and for values of the phase.
  - (b) The reserve = arch 1 + Σ_(p∈𝔅) bill(p⁻²):
    - it is ≥ 0, with deg ≤ 1 + 2C²;
    - its values are 1 at archimedean places and 2 log p over p ∈ 𝔅;
    - relief_(w(v)) ≤ reserve(v), and n·reserve covers x when ι(x) is clear at level n.
  - (c) postage(t) = arch t + k⁴·reserve:
    - deg postage(t) ≤ t + k⁷, with its values and the coin bound;
    - stamps of price t, the stamp criterion, monotonicity in t, ht x ≤ t + k⁷ for t ≥ 0, and
      Galois invariance.
  - (d) Reduction:
    - (i) rational numbers reduce into the prime field; Frob_p fixes red_e(Γ); (n·#_p)·red_e(Γ_n) = 0;
    - (ii) test primes are good, and red_e is injective on G_N off 𝔅;
    - (iii) buoys, their closure laws, ρ_e = δ_e = 1 at test places, and the buoys n·b_J for 2n ≤ d,
      among them b_J.

    With C3 and C5.
  - (e) Quotes, their laws, quotes that give stamps, φ a quote (0, 0), σ and ψ at buoys, and their
    inverses at torsion points.
  - (f) log[K : ℚ] ≤ k⁴. Given the class: Unram(K, p) for p ∉ 𝔅, R_K ≤ k⁵ and adelicCost K ≤ k¹².
- **G3 (general statement, principle 3; new clause 1.1(g)): postage and stamps of every level.**
  - For n ∈ ℕ and t ∈ ℝ, post_n(t) = arch t + n·reserve. x ∈ K is a stamp of level n and price t if
    post_n(t) covers x, x ≠ 0, and ‖e(x)‖ = 1 for every test prime p and every e : K → ℂ_p.
  - Then:
    - deg post_n(t) ≤ t + n(1 + 2C²);
    - post_n(t) is t + n at archimedean places, 2n·log p over p ∈ 𝔅, and 0 elsewhere;
    - post_n(t) is monotone in n and t, and ≥ 0 for t ≥ 0;
    - stamps (n, t) and (m, s) give (n + m, t + s) for products;
    - Galois conjugates of stamps are stamps;
    - ht x ≤ t + n(1 + 2C²) for t ≥ 0.
  - A quote of n coins and price s gives a stamp of level n·k³ and price s, by coin_w^n = A_w(nk³)
    and 1.1(b).
  - The filed postage(t) is post_(k⁴)(t). The filed stamp of price t is a stamp of level k⁴. The
    filed "quote (n, s) with n ≤ 100 gives a stamp" is the case 100k³ ≤ k⁴ (Part III 2.6).
  - Why here: SimultaneousTranslatedFlagsPartIII §2, Definitions (2)–(3) define exactly post_n and
    these stamps over this part's reserve, "so that the levels of factors can be added". Its
    triage should cite this clause instead of defining them again.
- **G2 (new clause 1.1(h)): the overhead with no class.** Unram(K, p) for p ∉ 𝔅, R_K ≤ k⁵ and
  adelicCost K ≤ k¹² hold unconditionally. Route: 1.1(f) with LocalDifferentsThroughEmbeddings
  3.8(g).

**Layer 2 (filed §2).**

- **2.2.**
  - (a) For a good p and r, m ∈ ℤ, with d = max(0, r² + tr(p)rm + pm²): there are A, B ∈ ℤ[X] of
    degree ≤ d whose reductions represent P ↦ rP + m·Frob_p(P) on Ẽ_p, with Ā monic of degree d and
    deg B̄ < d. Frob_p is surjective on Ẽ_p, and integer polynomials reduce coefficientwise. This
    holds for every theta model. Route as in C3.
  - (b) Given the class: |x| < 1 implies |x| ≤ 1/p for x ∈ S_k, and likewise for ρ_w on full.
  - (c) For g a Frobenius at V: |act(g)(x) − x^p| < 1 (no class needed). Given the class: ≤ 1/p, the
    isometry of act(g), and ρ_w(F P) = ρ_w(P) on full.
  - (d) red(F P) = Frob_p(red P) and ρ_w(F²P − tr(p)F P + pP) ≤ 1/p on full.
  - **(e) The characteristic relation (headline).** Given the class, with g a Frobenius at V and
    p ∉ 𝔅: F(F P) − tr(p)·F P + p·P = 0 for every P ∈ G_N.
  - (f) Polynomial Frobenius on G_N. The class-free clauses are as filed.
  - (g) For any prime p and any V: the root of the radicand, root² = rad, Galois conjugates ±root,
    and unit norm when p ∤ rad. For p ∉ 𝔅 and σ a Frobenius at V, σ(root) = root iff p is
    unflipped. No class is needed.
- **G1 (general statement, principle 3; new clause 2.2(h)): Frobenius on torsion grids, with no class
  and no job.**
  - Setting:
    - E is a theta model (Part I 3.10(c)), n ≥ 1, and p a good prime with p ∤ n;
    - K ⊆ ℂ is a number field containing x(P) and y(P) for every P ∈ G_n, with ι its inclusion;
    - V : K → ℂ_p is a ring map and g an automorphism of K that is a Frobenius at V;
    - γ is any automorphism of ℂ with γ∘ι = ι∘g.
  - Then γ·(γ·P) − tr(p)·(γ·P) + p·P = 0 for every P ∈ G_n.
  - Route: the class-free half of the filed route.
    - Take a world w over p with w∘ι = V. One exists by Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`,
      K being countable, as in Part I 4.13(d).
    - For P ∈ G_n ∖ 0, ρ_w(P) = 1 (Part III 1.1(e), |n|_w = 1). So |x(P)|_w, |y(P)|_w ≤ 1 (Part II
      2.7(b)).
    - The hypothesis on g gives red(γ·P) = Frob_p(red P) (C5), and likewise for γ·P ∈ G_n.
    - red is additive, and the identity of C3 kills the reduction of the left side, so its ρ_w is < 1.
      It lies in G_n (Part I 4.13(d) for the action), so it is 0 by Part III 1.1(e).
    - Neither statement 3 nor statements 5–6 of the class are used.
  - The filed (e) is the case n = N, K = S_k, γ = act(g). K need not be Galois.
  - Combined with the existence of a Frobenius element (LocalDifferentsThroughEmbeddings 3.8(g),
    statement 4, or PressureLawsAndTaggedPacketsPartIII §3.6(a)), it says this: for every Galois
    number field K containing the coordinates of G_n, every p good and prime to n, and every V,
    act(Frob_V) satisfies X² − tr(p)X + p on G_n. This is the classical statement of
    ArithmeticGaloisRepresentations §6.1, in this setting (a Compare line, as filed).
- **G2 (new clause 2.2(i)): 2.2(b)–(f) with the class discharged.** With the class supplied by
  LocalDifferentsThroughEmbeddings 3.8(g), clauses (b)–(f) hold with no class hypothesis. For
  g = Frob_V (statement 4) they also hold with no hypothesis on g. In particular act(Frob_V) satisfies
  (e) and (f) for every p ∉ 𝔅 and every V.

**Layer 3 (filed §3).** Let J be a job, except where filed for theta data or a theta model.

- **3.3.**
  - (a) G_d ⊆ full; strain : Gal(K/ℚ) → Aut(G_d), a homomorphism, written additively as in the Lean;
    the perfect bow with ι∘bow = χ_d; the strut and the evaluation isomorphism End(G_d) ≅ G_d × G_d;
    the drift with its cocycle law.
  - (b) Candles, lamps and gates, their values in K, nonvanishing on main, the value 1 at 0, and the
    law of gates under torsion labels through the bow.
  - (c) A candle is a quote (3, h([z])) and a stamp of price h([z]), and likewise lamps and gates.
  - (d) Ratios of degree n and label z, with their laws, and lamps as ratios.
  - (e) loss_w(exp h([u]))·ρ_w(x + [u] − b_J) ≤ |ι(lamp(u, x))|_w·coin_w².
  - **(f) The paired escort (headline).** For [z] ∈ Γ_(16d³) there are a, b : G_d → K that are
    ratios (2, z), with b/a a ratio (2, 0). Every a(x) and b(x) is a stamp of price h([z])/2, and
    exp(−post_(k⁴)(−h([z])/2)(v)) ≤ max(|a(x)|_v, |b(x)|_v) at every place v of K, that is
    exp(h([z])/2 − k⁴) at archimedean places, p^(−2k⁴) over p ∈ 𝔅, and 1 elsewhere.
  - (g) Beams, halos and rays for theta data, with their period, swap and translation laws. The flux
    of the matched pairs of an automorphism g of a theta model, and g(halo(x, b, y)) =
    halo(g·x, g·b, g·y) on G_n.
  - (h) Halos on discs:
    - (i) ellipticity;
    - (ii) |halo|_w through δ_w;
    - (iii) ρ_w(mP) ≤ ρ_w(P) over a prime;
    - (iv) unit halos at a standard place;
    - (v) |Δ^d f(i)|_w ≤ B·ρ_w(y)^d for f elliptic on the disc;
    - (vi) the same bound for halos.
  - (i) Multipliers of regular functions; division by a coordinate L with |L| = ρ_w on a standard
    disc of radius r ≤ 1; the bound A/r; interpolation with |c_i|_w ≤ A/r^i and error
    A·(ρ_w/r)^n; halos in S_k and halos as quotients of lamps and of gates.
  - **(j) The exchange (headline).**
    - Closeness within κ at w, with its laws, and the transitive and multiplicative laws over a
      prime.
    - Factorisation of members of S(2, z) with a zero.
    - Clean places (coin_w = 1, so every place over p ∉ 𝔅), with s_w = 1, ρ_w = 1 on G_N ∖ 0, and
      ρ_w(P − b_J) = 1 on G_(N′).
    - Over a prime: |ψ_x(y)|_w = ρ_w([y] + [x]) on full.
    - The exchange: c ∈ K with |ι(c)|_w ≤ 1 makes ψ_(x′)ψ_y and ι(c)ψ_xψ_(y′) close within κ on full.
    - The double exchange with the candle factor on G_(N′).

**Closing section (C10).** It covers M1 Definitions 3.6, 3.9, 3.15–3.18, 4.1–4.2, Theorem 3.7(i),
(iii), (iv) and Lemmas 3.11, 3.19, with one line per difference, as filed. Definition 3.48 is named
only to say that the manuscript's gates are other objects.

## Suppliers

On main, each section opened at the content checkout:

- **EllipticCurves** §1.12 (the degree form; Frobenius in the endomorphism ring), Layer 3 (the
  Frobenius trace; the zeta strand with π_q² − [a_q]π_q + [q] = 0), and §4.2 (the reduction map on
  points, which is Tau Ceti's `WeierstrassCurve.Affine.Point.reduction`).
- **ArithmeticGaloisRepresentations** §6.1, a comparison for 2.2(d)–(e) and G1.
- **AdelicImagesAndModularCurves** §3.2 and **HeightsRationalPointsAndObstructions** §1.1,
  comparisons for 3.3(a).

On the board, all earlier in ORDER (C7). Ids are as in C1.

- **EllipticCurveEnvironments** (Part I; package, PR #9292): 1.1(b)–(d); 1.2; 1.3(b)–(c); 2.5–2.7;
  3.8(d); 3.9; 3.10(a), (c)–(d); 4.11(a)–(c); 4.12; 4.13(a)–(d); 4.14(a).
- **EllipticCurveEnvironmentsPartII** (design): 0.17; 1.3(a)–(c); 2.7(a)–(d); 2.7a; 2.8(a); 3.11(a)–(c)
  (Ω_g); 4.14(a)–(e); 4.15(a)–(c).
- **EllipticCurveEnvironmentsPartIII** (design): 1.1(a), (e); 1.3(a)–(c); 2.5; 2.6; 2.7; 3.14(e).
- **LocalDifferentsThroughEmbeddings** (package, PR #9539): 3.5(a), (d); 3.7(b)–(e); 3.8(a)–(c), (g)
  (statements 2–6, 8); 4.10(a)–(b).
- **PressureLawsAndTaggedPackets** and **PressureLawsAndTaggedPacketsPartIII** (open PRs; #8415 for
  Part III): Conventions (R_K; Unram; Frobenius at V), and Part III §3.6(a) for the existence of a
  Frobenius element (G1).

Mathlib and Tau Ceti (pinned): the declarations of C3, all found, with their files listed in the
report.

Additions requested of other roadmaps: none. The filing asks for none, and none is needed. G1 and G2
are statements about this family's objects.

## Consumers

Census from the full issue texts (report). Each consumer cites this part by filed §.

- **EllipticCurveEnvironmentsPartVII** (#45858): §1(a), (c)–(f); §3(a)–(d), (g)–(h), (j).
- **LiftedTorsionGridInterpolationPartII** (#46057): §§1(d)(iii), 3(b), 3(g)–(i), Notation; §2 as a
  comparison. Its §§11, 15 use §3(g), §3(h)(ii), §3(h)(vi), §3(i).
- **LiftedTorsionGridInterpolationPartIII** (#46830): §§1–3, among them §1(a)–(c), §2(a), (c), (d),
  (f) "given the class" (its §6(d), the Frobenius data), and §3(a)–(c).
- **SimultaneousTranslatedFlags** (#46270): §1(a) and Notation.
- **SimultaneousTranslatedFlagsPartII** (#46360): §3(a) (the bow, which its pitch extends), and
  §1(b), named to tell it apart from its own "reserve".
- **SimultaneousTranslatedFlagsPartIII** (#46405): §1(a)–(c) and §3(b)–(c). It generalises the stamps
  (G3).
- **FrobeniusShearsOnGridsPartIV** (#47125): §3(a)–(b) (strain, bow, drift, gates).
- **FrobeniusShearsOnGridsPartVI** (#47367): §3(a).
- **PresentationsOfRampStatesPartIII** (#47658): §1(a).
- **EllipticCurveEnvironmentsPartV, PartVIII, PartIX** (#45856, #46817, #46987) name this part in
  their overviews only.
- Through these, the collection's proofs on zeros and rank (ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing), as the filing's "Why it matters" says.

## Sources

- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, paper.pdf; Apache-2.0,
    author-page, certified (manifest).
  - The printed page numbers equal the page positions.
  - Locators as in C2. Used for the closing section only.
- **OAI26lib**: the formal library, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0; Apache-2.0,
  author-page, certified.
  - It is keyed by EC/Froben.lean. The other 18 restated files, EC/Reduction, Fiber, Hasse, Kummer,
    Residue, Head, Biquad and World, Place/Complete and Mist/Absolute were read through the service
    at the same commit, for checking only.
  - It is cited by path and declaration (C2). None of these files contains `sorry` or an axiom.
- No book or paper is needed. The classical theory comes from the roadmaps and libraries cited,
  which carry their own sources. No text was missing, and no references request was written.

## Risks

- **The acceptance test has no job to stand on.**
  - Part I's `Suggested.lean` stops at `ThetaBase`, and Parts II–III have none yet. 1.1, 2.2(e) and
    3.3(f), (j) are about a job, its field and its coins.
  - C9 gives the way out: G1 as the main headline, which needs no job, and the other headlines over
    explicit hypotheses or in their standard-place form. A design that defines Environment or Job
    again, or with sorry'd data, fails principle 6.
- **2.2(a) through Tau Ceti's xRatFunc** (C3) still needs three steps that are not checked here:
  - the comparison of point maps over k_p with the base change of r + m·π from 𝔽_p;
  - the case r + m·π = 0;
  - the normalisation of RatFunc's numerator.

  If they fail, 2.2(a) stays T2 as filed.
- **red_e through reductionHom** (C3, C5) needs:
  - Tau Ceti's integral model of y² = x³ + ax + b to be that equation, with unit discriminant at a
    good p;
  - the residue field of the valuation subring of ℂ to be identified with k_p through e.

  Both are routine, but the design must write them.
- **Homonyms** (C6). b, σ, ρ and β each carry two or three meanings across Part I, Part II and the
  filing. A section that mixes them, for instance β_g for Ω_g next to the Hamel projection β, would
  be wrong on the page.
- **Suppliers not yet merged.**
  - Parts II and III are designs, and LocalDifferentsThroughEmbeddings and Part I are open PRs. If
    their designs renumber, C1 and Suppliers follow.
  - Part III is at ORDER line 639, so this part goes after it (C7).
  - The section check may refuse signed citations of the board-only designs (Parts II–III). Use the
    bare form there, and signed citations for names with an open PR (Part I, LocalDifferentsThroughEmbeddings,
    PressureLawsAndTaggedPacketsPartIII).
- **Division in the Lean** (C8). `halo_v` and other quotient laws hold with x/0 = 0 and no hypothesis.
  The README states the side conditions, so that no statement is vacuous or classically false.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. The filed routes
  are self-contained from Mathlib, Tau Ceti and the cited roadmaps. The report records the spot checks
  of 1.1(b)–(c), (f), 1.1(d)(iii), 2.2(e), G1 and 3.3(j).
