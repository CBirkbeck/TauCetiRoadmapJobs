Verdict: part-ii
Name: EllipticCurveEnvironmentsPartVII
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part VII: palettes, letters and their extraction, the wash at a clean place, depth divisors and tempered labels, trimming of divisors, webs with tickets, Fourier localisation of zeta sums on torsion grids, and spectra of function algebras with shift actions, keys, the detector and the lift of chips

Filed as board issue #45858. The filed text (`packages/EllipticCurveEnvironmentsPartVII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design to
the conventions C1–C11 and the general statements G1–G3 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartVII.md`) records the searches, the check of every filed
locator against the formal library and the manuscript, and the consumer census.

## Scope

**The family.** Each part of EllipticCurveEnvironments is filed as its own target. As for Parts II–V, a
later part is a `part-ii` of Part I.

| Part | Roadmap | Where it stands (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | EllipticCurveEnvironments | roadmap PR #9292 (draft) | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
| II | EllipticCurveEnvironmentsPartII | design on the board (`packages/EllipticCurveEnvironmentsPartII/design/README.md`) | 0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15 |
| III | EllipticCurveEnvironmentsPartIII | design accepted (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`) | 1.1, 1.1a, 1.2–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
| IV | EllipticCurveEnvironmentsPartIV | triaged; DESIGN #46453 | 1.1, 2.2, 2.3, 3.4, 4.5 |
| V | EllipticCurveEnvironmentsPartV | triaged; DESIGN #47801 | 1.1, 1.1a, 2.2, 3.3 |
| VI | EllipticCurveEnvironmentsPartVI | target #45857, triage in progress, no file | not yet fixed (C1) |
| VII | this roadmap | #45858 | 1.1, 2.2, 3.3, 4.4 (C1) |
| VIII, IX | EllipticCurveEnvironmentsPartVIII, …PartIX | targets #46817, #46987, no file | — |

The filed Scope counts eight parts; a ninth (#46987) has since been filed. The README does not count the
parts and names later parts without their contents or ids (C8).

**What this part owns.** A toolbox on a job of an environment (Part I 4.13(c)), restating seventeen files
of the collection's formal library, in four layers. The dependencies force part of the order: Layer 2
needs Layer 1 (the spray uses the wash of 1.1(d) and the evaluations of 1.1(c)); inside Layer 4 the keys
(e) need the spectra and kernels (a)–(c), and the lift (g) needs the detector (f) and the keys. Layers 3
and 4 use neither Layer 1 nor Layer 2 and are independent of each other; the filed order is kept, and
no layer is named after a source's chapter.

1. **Layer 1, palettes and letters (filed §1, id 1.1).**
   - (a) Halves of a grid by a 2-torsion point, the sums over a half, palettes a | d with their sheet
     G_(2a), the two G₂-points t, u, marks, halves, words, the counts and the orthogonality on a half,
     and the mark difference.
   - (b) Notches, the paint level, dabs (products of two theta sections), letters (quotients of dabs read
     in K), dyes; letters are stamps and ratios of degree 2.
   - **(c) Evaluations and the extraction formula (headline).**
   - **(d) The wash at a clean place over a prime (headline).**
2. **Layer 2, depth, tempering, trimming, webs and tickets (filed §2, id 2.2).**
   - (a) The depth divisor of a point, pools, fair places, tempered points and the pool bound.
   - **(b) Tempering seed labels (headline).**
   - (c) Light families and the trim of divisors, for every number field; **(c)(v) the trim (headline)**.
   - **(d) Webs and the spray (headline).**
   - **(e) Fares and the ticket (headline)**, and the new last clause (f), the ticket without the class
     (G3).
3. **Layer 3, Fourier localisation (filed §3, id 3.3).**
   - **(a) Pull-back of derivatives and the Fourier formula for translates of ζ on G_n (headline).**
   - (b) The transform over G_n, localisation with a rank, closure laws, ζ and pairs.
   - **(c) Localisation on blocks separated in the ratio 2C³ at an automorphism of ℂ (headline).**
4. **Layer 4, spectra, kernels, shift actions and keys (filed §4, id 4.4).**
   - (a) Spectra of a field on lanes, images and the diagonal spectrum.
   - (b) Fourier kernels of a bicharacter, their bounds, inversion, shift, characters and convolution.
   - **(c) Shift actions and their spectrum (headline).**
   - (d) Change of group.
   - (e) Keys on the board of a job: buttons, pad, shear, join, tone, gauge, chip, mark, tilt, sense,
     listen and the matrices mat_A.
   - (f) The detector, a unit at the auxiliary prime.
   - **(g) Exactness and the lift of chips of gauges into every admissible subring (headline).**
5. **The closing comparison (filed "What the manuscript states").** OAI26BSD Definitions 3.6, 3.9, 3.20,
   3.22, 3.84, 4.1–4.3, 7.39, 7.41, 7.42, Theorem 3.7 (i), (iii), (iv) and Lemmas 3.21, 3.23, one line each,
   in the design's own words (C2). It is the section "Relation to the manuscript", not a `### k.n` target.

**Boundaries.**

- *Not here, the objects of Parts I–III and VI.* Cited by their ids (C1): the torus, grids, bicharacters,
  the phase and χ_n (Part I 1.1–1.3); theta data, σ, ψ_z, ζ, S(d, z), D_(d,z) and the coordinates (Part I
  2.5–2.7, 3.8); theta models, places of ℂ, metrized theta models, bases, levels, heights, environments
  and jobs (Part I 3.10, 4.11–4.13); X, Y, residues and mildness, dim S(d, z) with its interpolation
  points, the Weierstrass basis, ρ_w, transport ratios, δ_w, N_w, s_w and the weights (Part II 0.17,
  1.1, 1.2, 1.4, 1.6, 2.7, 3.11, 4.14, 4.15); |2|_w = 1, monomial bounds, allowances, coins, seed heights
  and the field of coefficients (Part III 1.1, 1.4, 2.5–2.8); clear numbers, postage, stamps, buoys,
  quotes, the overhead adelicCost K ≤ k^12, strain, bow, strut, drift, candles, lamps, gates, ratios,
  halos, beams, clean places and the double exchange (Part VI, filed §1(a), (c)–(f) and §3(a)–(d),
  (g)–(h), (j)).
- *Not here, number-field arithmetic.* Places, divisors with their lattice operations, deg, arch, prin,
  covers, ht, adelicCost and the class of place data are LocalDifferentsThroughEmbeddings 3.5, 3.7, 3.8;
  worlds and "nonarchimedean exactly over a prime" are its 4.10 (C7).
- *Not here, Parts IV and V.* Nothing in this part uses them (as filed).
- *Not here, the other files of the same folders.* The other Spectral files are restated by
  SimultaneousTranslatedFlags (Codes, Monomials, Pencil, Series, Test, Weft, Basic, Inoculate, Drop,
  Blue, Descend, Fund), PointInsertionForFlagsPartVI (Coupons, Stacks, Separate, Color, Price),
  PresentationsOfRampStatesPartII (Fee/*) and EllipticCurveEnvironmentsPartVIII (Exterior/*); other
  Freeze files by SimultaneousTranslatedFlagsPartIII–IV and FrobeniusShearsOnGridsPartIV. Each of those
  consumes this part where it needs (a)–(e) of Layer 4 or 3.3(b); none restates a file of this part.
- *Comparisons, never inputs* (C5): FourierDeligneTransform §0.2 (finite fields only); Tau Ceti
  `AddChar.fourierTransform` with `AddChar.fourierTransform_comp_sub_right`,
  `AddChar.fourierTransform_convolution` and `AddChar.fourierTransform_fourierTransform_eval` (finite
  fields only); Mathlib `ZMod.dft_dft`; Tau Ceti `TauCeti.card_mul_eq_sum_addChar` and
  `TauCeti.dft_mul_eq_addRingConvolution`.
- *Not here, the uses.* The arguments on ranks and zeros that use these tools (as filed).

**Consolidation.** Every open target and design on the board was compared by object (report). None
plans palettes, letters, depth divisors, tempering, trimming of divisors, webs or tickets on a job, the
Fourier formula for ζ on G_n and its localisation, or spectra, kernels and shift actions over a field with
a perfect bicharacter. The board filings that mention these files or this part (SimultaneousTranslatedFlags
I–IV, PointInsertionForFlagsPartVI, FrobeniusShearsOnGridsPartIV and VI, EllipticCurveEnvironmentsPartVIII
and IX) cite it by filed § or name it in an overview: they are consumers. No merge, and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Layer 1 is 1.1, Layer 2 is 2.2, Layer 3 is 3.3 and Layer 4 is 4.4 (the filed § as the minor id,
    as in the family). The Conventions say once that "§n(x)" is clause (x) of the section whose minor id
    is n, as Part I's README does.
  - Clause letters stay as filed. Consumers cite §3(b) and §4(a)–(e) (Consumers); no filed letter may
    move. Anything new is a last clause or a remark: the only new clause is 2.2(f) (G3); G1, G2 and C5 are
    remarks inside 4.4(b) and 1.1(a).
  - Suppliers by the ids their roadmaps or designs adopt (table above; LocalDifferentsThroughEmbeddings
    at roadmap PR #9539: 3.5, 3.7, 3.8, 4.10). Part VI has no file yet: cite it by the ids its triage and
    design adopt (by the family's pattern, 1.1, 2.2, 3.3 for filed §§1–3; follow its design if it
    renumbers). The filed citations translate as follows:
    - "Part II §7" for ρ_w is 2.7; "loss_w (Part II §7)" is Part II 0.17(d) (LocalDifferentsThroughEmbeddings
      4.10(b) has the same factor for worlds);
    - "Part I §12 with its Remark: x(P) ∈ ℚ on Γ ∖ 0" (2.2(b) route) is Part I 4.12(a), a clause, not a
      remark, together with the base axiom g·P = P on Γ (Part I 4.12);
    - "LocalDifferentsThroughEmbeddings §10" is 4.10(a); the family's own form is Part II 0.17(c);
    - "LocalDifferentsThroughEmbeddings §§5, 7, 8" are 3.5, 3.7, 3.8, with §7(b), (c), (e) = 3.7(b), (c), (e)
      and §8(b) = 3.8(b);
    - "Part III §§1, 4–8" are 1.1, 1.4, 2.5–2.8.
  - The closing subsection on the manuscript is not a `### k.n` target.
- **C2, citations of the sources.**
  - The manuscript is OAI26BSD (the filing's M1), cited by printed number and page, all checked (report):
    Definition 3.6 and Theorem 3.7 (i), (iii) p. 25, (iv) p. 26; Definition 3.9 p. 32; Definition 3.20 and
    Lemma 3.21 p. 40; Definition 3.22 and Lemma 3.23 p. 42; Definition 3.84 p. 112; Definition 4.1 p. 118;
    Definitions 4.2, 4.3 p. 119; Definition 7.39 p. 461; Definition 7.41 p. 462; Definition 7.42 p. 465. For
    the closing subsection only.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/RankCircuits at commit 25d68c0), cited by path
    and declaration name and never by line. Every filed "File.lean:N" becomes the declaration the filing
    names beside it; all 218 named locators were checked (report). The filed "the private haze, meter :27"
    puts `Haze` at :27; it is at :25 (a nit; cite by name).
  - The filing's file abbreviations EC, SP and FZ are its own. The README may keep them in Locators lines
    if its Conventions define them.
- **C3, the general statements G1–G3 are final targets beside the filed ones** (Final targets). The
  filed statements stay, word for word, as their instances.
- **C4, lanes.** In 4.4(c)–(e), the matrix mat(u) and mat_A(u), the row formula, the column form,
  additivity, the mode, colour and character formulas, mat_A(chip(q)) and mat_A(1) = 1 hold for every set
  of lanes L with decidable equality; finiteness of L is needed only where a sum over lanes or a matrix
  product appears (the row-vector formula, row and column sums, mat(uu′) = mat(u)mat(u′), the spectrum,
  inverses, commutation, the tilt factorisation, the action on vectors). This is the Lean's generality
  (Spectral/Fourier.lean `Shift.mat`, `row`, `col`, `mat_add`, `mode`, `color_mat`, `wave` without
  `[Fintype L]`; Freeze/Keys.lean `mat`, `mat_chip`, `mat_one` likewise), and SimultaneousTranslatedFlagsPartIV,
  FrobeniusShearsOnGridsPartIV and FrobeniusShearsOnGridsPartVI use (c) and (e) on lanes that need not be
  finite. The filed opening sentence of §4 ("L a finite set") applies to (a) only; state each clause of
  (c)–(e) with its own hypothesis on L.
- **C5, the finite module transform in 4.4(b).** SimultaneousTranslatedFlagsPartII cites "§4(a)–(d),
  including the finite module transform in (b)" and uses Tau Ceti `AddChar.fourierTransform` "with the
  normalisation in §4(b)". So 4.4(b) states, as a remark argued here (not a Compare line only): for a
  perfect χ on G of exponent N, the values of χ are N-th roots of unity, some ω ∈ K has order exactly N
  (the character χ(x, ·) of a point x of order N has order N), φ : ℤ/N → K with φ(1) = ω is an injective
  additive character whose image contains every value of χ, the map z ↦ (p ↦ φ⁻¹(χ(z, p))) is an
  injective additive map G → Hom(G, ℤ/N), and #G·kern(u)(z) is `AddChar.fourierTransform` φ u at the
  image of z, for all u and z (by the definitions, with G1). The other library declarations of
  Boundaries remain Compare lines.
- **C6, Part I's conventions apply.**
  - Every statement holds for every Hamel projection β (Part I Conventions), as a parameter.
  - *Choices as data.* The collection fixes by choice the pair t, u ∈ G₂ with χ₂(t, u) ≠ 1 (Palette.lean
    `t`, `u`), the lift τ of a nonzero point of G₂ (Detector.lean `tau`), and the world of a place of K
    (the extension of Part I 4.13(d)). The design makes each a datum (of the palette, of the detector, of
    the job) or states the property for every admissible choice, as Part I does; no definition uses a
    choice function. The fixed isomorphism ℂ ≅ ℂ_p inside the route of 2.2(b) is a step of a proof, not
    data.
  - The auxiliary torsion point of the job is b_J (Part I's name), not b.
- **C7, the class of place data and the ultrametric class.**
  - The ticket 2.2(e) is stated as filed, with the class of place data (LocalDifferentsThroughEmbeddings
    3.8(b)) as hypothesis, its item 1 used directly with its compatibility condition (centres equal at
    places with equal absolute values, which the filed patch secures by choosing each centre from |·|_v
    alone), and items 2 and 8 through the overhead of Part VI (filed §1(f)). 2.2(f) removes the hypothesis
    (G3).
  - The wash 1.1(d) assumes that |·|_w is nonarchimedean. The collection's class (Mist/Absolute.lean
    `Ultra`, one field: Mathlib's `IsNonarchimedean`) is a tactic file's class and is never cited as a
    supplier: state the hypothesis as Mathlib's `IsNonarchimedean` of |·|_w, equivalently "w lies over a
    prime" (LocalDifferentsThroughEmbeddings 4.10(a); Part II 0.17(c)).
- **C8, direction of supply.**
  - Suppliers come earlier in the merge order: Parts I–III and VI, LocalDifferentsThroughEmbeddings, and
    the roadmaps under Suppliers. ORDER.txt lists Part I (line 93), Part II (173), LocalDifferentsThroughEmbeddings
    (638) and Part III (639), and neither Part VI nor this part: the design job places this part after
    Part VI. None of the suppliers cites this part (searched, report).
  - No Needs line names a consumer. The filed Scope's family overview (headlines of Parts I–V, "proved in
    Part V §3(d)") becomes prose without § ids, as in Parts IV and V: "a later part of the family proves
    it".
  - Part VI is a supplier with no design yet; its notions are the main inputs of Layers 1, 2 and 4(e)
    (Risks).
- **C9, names.** The Conventions record each homonym once and keep the symbols apart inside a section:
  - *β*: Part I's Hamel projection versus the filing's truth values (1.1) and β : B → K (4.4(c)). Rename
    the truth values (for example "side" s ∈ {0, 1}) and the colour scalar.
  - *σ*: the theta function versus elements of Gal(K/ℚ) in 4.4(e)–(g). Write Galois elements with the
    letter Part VI's design chooses (Part I writes automorphisms of a field as h); never σ in a section
    that uses the theta function, as 4.4(g) does.
  - *mark*: mark(β) ∈ G₂ (1.1(a)) versus the gate product mark(c, y) (4.4(e)); *half*: half_t(s) versus a
    palette's half(s); *word* (1.1(a)) versus the pad line word of FrobeniusShearsOnGridsPartVI.
  - *k*: the job's exponent versus k ∈ G_n in 3.3(a) versus the enumeration k(i) in the route of 2.2(b).
    *d*: ℓ^k versus a divisor d in 2.2(a)–(b) versus the degree of S(d, z) versus the rank of 3.3(b).
  - *ζ*: the periodic zeta function versus ζ : B → G (4.4(c)); *ψ*: theta sections ψ_z versus the
    bicharacter ψ of H (4.4(d)); *χ*: χ_n versus a general bicharacter in 4.4(b)–(d).
  - *W*: the detector's W_x versus the weights W_w (Part II 4.15), both in 4.4(f); *κ*: Part I's chart
    versus the closeness bound of 1.1(d); *λ*: the loss of a web versus the map λ of the filed 4.4(b).
  - *S*: S(d, z), the field S_k, the set S of 2.2(c) and the subring S of 4.4(g); *L*: lanes versus the
    families L, R of 3.3(b); *v*: a place of K, an absolute value in 4.4(a)–(d), v ∈ ℤ^r in sense(v, p),
    a lift in 3.3(a); *p*: a prime, a point of T² in 3.3(b), a board point in 4.4(e); *q*: a word versus
    Part I's frame bicharacter; *τ*: τ ∈ ℍ, the detector's lift and τ : G_d → K in listen; *t*: the
    G₂-point versus points of G_d.
  - *spectrum*, *depth*, *pool*, *fair*, *tempered*, *web*, *edge*, *fare*, *ticket*, *key*, *board*,
    *chip*, *detector*, *palette*, *letter*, *dab*, *dye*, *notch*, *sheet*, *wash*: the collection's
    words, each defined at first use; depth is not the manuscript's local depth (Definition 3.9), and
    spectrum is not a spectrum of an operator.
- **C10, statuses.**
  - As filed: 1.1(a)–(d), 2.2(a)–(d), 3.3(a)–(c), 4.4(a)–(g): T1.
  - 2.2(e): T1 given the class (filed form). 2.2(f): T1 (G3), through LocalDifferentsThroughEmbeddings
    3.8(g).
  - G1, G2 and C5: T1, argued here (they have no counterpart in the collection's Lean).
  - The Statuses paragraph says "in the files the Locators lines name" and names the clauses argued here
    (G1, G2, C5, 2.2(f)) as exceptions.
- **C11, the acceptance test (`Suggested.lean`).**
  - Headlines statable now, each with `sorry`:
    - 4.4(c) in the G1 form: for a finite abelian group with a perfect bicharacter into any field and a
      shift action on finite lanes, mat is a K-algebra homomorphism and a spectrum with den = #G (Mathlib
      only, with the spectrum of 4.4(a) as a simple definition);
    - 4.4(b) inversion and convolution in the G1 form;
    - 2.2(c)(v), the trim, on LocalDifferentsThroughEmbeddings' divisors (its `Suggested` module's
      `Place`, `IsDivisor`, `psum`);
    - 3.3(a), the Fourier formula, and 3.3(c), localisation, on Part I's `ThetaData`,
      `MetrizedThetaModel`, `thetaSigma`, `thetaTranslate`, `periodicZeta` and `gridPairing`.
  - The job-level headlines (1.1(c)–(d), 2.2(b), (d)–(f), 4.4(g)) need environments and jobs. Part I's
    `Suggested` module at #9292 stops at `ThetaBase` and `ThetaBase.rank_bound`. Import them from Part VI's
    or Part I's `Suggested` module if either provides them by the time of the design; otherwise do not
    define them again here: state those headlines in the README only and say why in the report.
  - Parts I–III, VI and LocalDifferentsThroughEmbeddings come from their `Suggested` modules; nothing of
    theirs is defined again. Places over primes use `IsNonarchimedean`. No sorry'd data and no
    `set_option`. Import the Mathlib and Tau Ceti modules used, not all of Mathlib. Lean names avoid the
    collection's (Palette, Web, Spectrum, Shift, Board and so on) where a Mathlib or Tau Ceti name
    collides.

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §), at the declarations of
C2. The Lean's are lean/OAI/NumberTheory/RankCircuits at commit 25d68c0.

**Layer 1 (filed §1).**

- **1.1.** For a job J of an environment E (Part I 4.13(c)):
  - (a) Halves: for n ≥ 1, t, s ∈ G_n with 2t = 0, χ_n(t, s) = ±1 according to half_t(s); for q + t ≠ 0,
    2·Σ_(half_t(s) = β) χ_n(q, s) = n²·[q = 0]; for t ≠ 0 each half has n²/2 points; in G₂, χ₂(t, s) = 1 iff
    s ∈ {0, t} for t ≠ 0. A palette is a | d (so a ≥ 1 odd, m = 2a, count = 2a²) with inc, cut and
    χ_m(inc x, s) = χ₂(x, cut s); #Half(β) = #words = count; orthogonality on a half; the mark difference.
    (`half`, `half_sum`, `half_card`, `half_kernel`, `exists_basis_two`, `paintN`, `Palette`, `odd`,
    `count`, `inc`, `cut`, `t`, `u`, `mark`, `Half`, `Word`, `word_card`, `orthogonality`, `mark_diff`.)
  - (b) Notches, dabs, letters and dyes with the laws as filed: notches of paint labels are buoys with
    h = h([z])/4; dabs lie in S(2, paintBase + z), are quotes (2, h([z])/2), with inverses quotes (4, 0) at
    z = 0; the letter is a stamp of price h([z])/2, letter(0, false, q, x) = 1, it is a ratio of degree 2
    and label z, and ι(letter(0, β, q, x)) is two-way clear at level k^100. (EC/Paint.lean, `paint` to
    `letter_blue`.)
  - **(c) Extraction (headline).** For words q, r, each side β, every z and x ∈ G_d:
    Σ_(s ∈ Half(β)) coeff(s, q)·eval(z, s, r, x) = letter(z, β, q, x) if q = r and 0 otherwise; evaluations
    of paint labels are stamps of price h([z])/2; ht(coeff(s, q)) ≤ m². (`sign`, `chi_unit`, `eval`,
    `eval_stamp`, `coeff`, `coeff_ht`, `extract`.)
  - **(d) The wash (headline).** At a place w over a prime (|·|_w nonarchimedean, C7) at which J is clean:
    quotes have |x|_w ≤ 1; for paint labels z′, z and sheets s′, s with κ = ρ_w([gap(z′ − z, s′ − s)]) < 1
    there is c ∈ K with |ι(c)|_w ≤ 1 such that ι(eval(z′, s′, q, x)) and ι(c·lamp(z′ − z, x)·eval(z, s, q, x))
    are close within κ at w, for every word q and x ∈ G_d. (`Clean.quote_le`, `gap`, `gap_m`, `gap_main`,
    `wash`.)
  - T1.

**Layer 2 (filed §2).**

- **2.2.**
  - (a) depth(P) = postage(h(P)) − prin(reading of σ(P̃)), its degree, its values, its lower bound through
    ρ_w and depth ≥ 0 on full ∖ 0; pools and their bounds; fair places and their characterisation;
    tempered points; the pool bound h(P) ≤ deg pool(P) + A + k⁷ when nP (n ≤ N) is tempered with A.
    (EC/Depth.lean, `depth` to `pool_lower`.)
  - **(b) Tempering seed labels (headline).** For real B ≥ k, a finite I with #I ≤ B and z : I → Γ, there
    are s : I → Γ with h(s_i) ≤ B^18 such that z_i + s_i − (z_j + s_j) is tempered with B^32 for all i ≠ j.
    (`temper`.)
  - (c) For every number field K: lightness of families of divisors, its laws (i)–(iv), and **(v) the trim
    (headline)**: given nonnegative d_i(t) and a conflict relation whose meets are light for S and U,
    some t and 0 ≤ e_i ≤ d_i(t) have deg d_i(t) ≤ deg e_i + #I²·U/#S and disjoint supports for conflicting
    pairs. (`Light`, `light_zero`, `light_disjoint`, `light_swing`, `light_sum`, `pick`, `trim`.)
  - **(d) The spray (headline).** For k, m, #I ≤ B, 1 ≤ H, paint labels with heights ≤ H and o ∈ I, there
    is a web on I with loss B^50·(1 + H/d²) whose labels w_i have w_o = z_o and h([w_i − z_i]) ≤ B^20.
    (`Web`, `spray`.)
  - **(e) The ticket (headline).** Fares cover evaluations; given the class of place data and the budget
    inequality of the filing, there is a ≠ 0 in K with ht a ≤ U and the two covering statements as filed.
    (`Fair.postage`, `Fair.arch`, `Fair.ultra`, `fare`, `fare_nonneg`, `eval_cost`, `ticket`.)
  - (f) G3, below.
  - T1, except (e): T1 given the class.

**Layer 3 (filed §3).**

- **3.3.** For theta data (Part I 2.5) and n ≥ 1:
  - **(a) The Fourier formula (headline).** D_(n²d, nz)(u ↦ f(nu))(x) = n·D_(d,z)f(nx) for f ∈ S(d, z); and
    for k ∈ G_n ∖ 0, a lift v of k and b with n[b] ≠ 0: Σ_(x ∈ G_n) χ_n(x, k)·ζ([b] + x) =
    n·ψ_(nb)(v)/(σ(nb)σ(v)). (`Sec.diff_pull`, `fourier_zeta`.)
  - (b) fourier(f) on G_n; localisation with rank d; constants, sums, differences, scalar multiples,
    negatives and added constants; x ↦ ζ(x + p) localizes with rank 2 when np ≠ 0; pairs s/(ψ_aψ_b) with
    rank 4. (`fourier`, `Localizes`, `localizes_const`, the closure laws, `X_mul_inv`, `localizes_zeta`,
    `localizes_pair`.)
  - **(c) Localisation on separated blocks (headline).** For a metrized theta model, an automorphism g of
    ℂ and f localizing with rank d: the separation lemma, and for every p, t and c there are families
    of t·d products approximating c·g(fourier(f)(u − v)) with relative error 2^(−t) whenever
    2C³·dist(g·u, p) < dist(g·v, p). (`Cgeo_one`, `localize`.)
  - T1.

**Layer 4 (filed §4).**

- **4.4.**
  - (a) Spectra of a field K on finite lanes L over Ω, images under maps Ω → Ω′, the diagonal spectrum.
    (Spectral/Spectrum.lean `Spectrum`, `Spectrum.map`, `Spectrum.diag`.)
  - (b) Kernels of a bicharacter: |χ|_v = 1 for every absolute value; the archimedean and nonarchimedean
    bounds; for perfect χ, inversion, shift, characters and convolution. (`kern`, `abs_chi`, `abs_sum_le`,
    `kern_arch`, `kern_fin`, `kern_inv`, `kern_shift`, `kern_char`, `kern_mul`.) With the remarks G1 and C5.
  - **(c) Shift actions and their spectrum (headline).** The row and column formulas, the row-vector
    formula, row and column sums ≤ #G·b, additivity, the mode, colour and character formulas, mat(uu′) =
    mat(u)mat(u′), and the spectrum with den = #G, with the lane hypotheses of C4. (`Shift`, `undo`,
    `redo`, `eq`, `mat`, `row`, `col`, `vec`, `row_arch`, `col_arch`, `mat_add`, `mode`, `color_mat`,
    `wave`, `mat_mul`, `spec`, `spec_den`.)
  - (d) Change of group: kern_χ(v∘π) as a pushforward of kern_ψ(v)·c; the matrix form; the comparison of
    entries. (`kern_affine`, `row_affine`, `compare`.)
  - (e) Keys, with every law as filed and den = (d²)^(r+2). (Freeze/Keys.lean, `Button` to `mulVec_chip`.)
  - (f) The detector: the shift law, W_x ∈ S(2d², 0), membership in S_k on full, and the unit bounds at
    every place over ℓ. (EC/Detector.lean, `exists_tau` to `mon_bound`.)
  - **(g) Exactness and the lift of chips (headline).** g(m_(2d²,i)(u)/X(du)) = m_(2d²,i)(u′)/X(du′) for a
    matched pair; for every subring S of the functions Gal(K/ℚ) → K containing, for each a ∈ K integral at
    every e : K → ℂ_ℓ, the constant a and the function of conjugates of a: the drift and strain functions
    of the bow and every chip of a gauge with all [y_i] ∈ Γ_d lie in S. (`mon_exact`, `lift_drift`,
    `lift_strain`, `tensorLift_chip_gauge`.)
  - T1.

**General statements (principle 3; final targets beside the filed ones).**

- **G1. 4.4(b)–(d) over every field.** The collection's Kernel, Fourier and Change files assume
  `CharZero K` only to make #G invertible. State, as a remark in 4.4(b): if χ is a perfect bicharacter of
  a finite abelian group G into a field K, then #G is a unit of K. Route: if the characteristic p of K
  divides #G, some x ∈ G has order p (Mathlib `exists_prime_addOrderOf_dvd_card`); then χ(x, y)^p =
  χ(px, y) = 1 for all y (Part I 1.2), so χ(x, y) = 1 by injectivity of Frobenius (Mathlib
  `frobenius_inj`), and perfectness gives x = 0, a contradiction. Hence the nonarchimedean bound of (b)
  holds for every bicharacter in every field (when #G = 0 in K the kernel is 0 by definition), and
  inversion, characters, convolution, the mode, colour and character formulas, mat(uu′) = mat(u)mat(u′),
  the spectrum of (c) and the whole of (d) hold for every field and perfect bicharacters. The filed
  characteristic-0 statements are their instances, word for word. Why it matters: the consumers apply
  (b)–(d) with K a number field, but the library-level statement is the finite Fourier calculus of a
  perfect pairing over any field, the generality of Mathlib's `AddChar` orthogonality.
- **G2. The halves of 1.1(a) for every finite abelian group with a perfect bicharacter.** For a finite
  abelian group A, a perfect bicharacter B of A into a field and t ∈ A with 2t = 0: B(t, s) = −1 or 1
  according as half_t(s) holds or not; for q + t ≠ 0 and each side, 2·Σ_(half_t(s) = side) B(q, s) =
  #A·[q = 0]; and for t ≠ 0 each half has #A/2 elements. Route: the filed one with Part I 1.2's
  orthogonality, except the count, which comes from the kernel of the surjective character B(t, ·) onto
  {±1} having index 2 (−1 ≠ 1 since #A is even and a unit, G1), so that it holds in every characteristic.
  The G_n, χ_n statements of 1.1(a) are the instance (Part I 1.3(c)); the G₂ lemma stays as filed. A
  remark in 1.1(a).
- **G3. 2.2(f), the ticket without the class.** The conclusion of 2.2(e) holds with no hypothesis:
  LocalDifferentsThroughEmbeddings 3.8(g) proves the class of place data (`placeAPI` in its `Suggested`
  module), so item 1 applies and Part VI's overhead adelicCost K ≤ k^12 (filed §1(f), given the class
  there) holds outright. The filed 2.2(e) stays as stated, the Lean's form with the class as an instance
  argument.

**Closing subsection (filed "What the manuscript states").** The comparisons with OAI26BSD listed in C2,
one line each, in the design's own words. No statement of the manuscript is a route input.

## Suppliers

On main (opened and checked at the content checkout, report):

- **FourierDeligneTransform** §0.2 (the finite Fourier transform over finite fields): a Compare line for
  4.4(b) only.
- Mathlib: `Matrix`, `AlgHom`, `AbsoluteValue`, `IsNonarchimedean`, `Subring`, finite sums and products,
  the geometric sum (as filed), with `AddChar`, `exists_prime_addOrderOf_dvd_card`, `frobenius_inj` (G1),
  `ZMod.dft_dft` (Compare). Tau Ceti: `AddChar.fourierTransform` (C5) and the Compare declarations of
  Boundaries. All found in the pinned copies (report).

On the board or in roadmap pull requests (they must precede this part; ids per C1):

- **EllipticCurveEnvironments** (Part I, roadmap PR #9292): 1.1–1.3 (torus, grids, bicharacters and
  their orthogonality, phase, χ_n); 2.5–2.7 (theta data, σ, ψ_z, ζ, S(d, z), D_(d,z), multipliers,
  factorisation); 3.8, 3.10 (coordinates, theta models and the action of automorphisms of ℂ); 4.11–4.13
  (places, metrized theta models, C_geo, bases, levels, heights, environments, jobs, fields); the
  β convention.
- **EllipticCurveEnvironmentsPartII** (design on the board): 0.17 (loss_w, nonarchimedean iff over a
  prime, roots of unity); 1.1 (X, Y); 1.2 (mildness (b), ζ-fillings (c), which the filing calls residues, and the two-section formula (f)); 1.4(d)
  (interpolation points of S(2, z)); 1.6 (the Weierstrass basis); 2.7 (ρ_w and its laws); 3.11 (matched
  pairs and transport ratios); 4.14 (δ_w, N_w, s_w and the estimates); 4.15 (weights).
- **EllipticCurveEnvironmentsPartIII** (design accepted): 1.1(e) (|n|_w = 1 gives ρ_w = 1 on G_n ∖ 0);
  1.4(b) (monomial bounds); 2.5 (allowances, clear numbers); 2.6 (coins, the full grid); 2.7 (seed
  heights); 2.8 (the field of coefficients of a job).
- **EllipticCurveEnvironmentsPartVI** (target #45857, triage in progress): filed §1(a), (c)–(f) and §3(a)–(d),
  (g)–(h), (j), by the ids its design adopts.
- **LocalDifferentsThroughEmbeddings** (roadmap PR #9539): 3.5 (places of K), 3.7 (divisors, deg, prin,
  arch, covers, ht), 3.8 (adelicCost, the class of place data; (g) for G3), 4.10 (worlds, nonarchimedean
  exactly over a prime).

Additions requested of other roadmaps: none. The filing asks for none ("It adds no statement to another
roadmap"), and none is needed: every cited statement was found at its id (report).

## Consumers

Census from the full issue texts of the open board filings (report). Each cites this part by filed §:

- **SimultaneousTranslatedFlags** (#46270): §3(b) (localisation with a rank, its closure laws, ζ, pairs),
  in its §5 (tests on a job) and §7 (a shifted ζ-value); it names EC/Localize.lean as support through
  this part.
- **SimultaneousTranslatedFlagsPartII** (#46360): §4(a)–(d), "including the finite module transform in
  (b)" (C5), and §4(e).
- **SimultaneousTranslatedFlagsPartIII** (#46405): §4(a), (b) (|chip| = 1), (e).
- **SimultaneousTranslatedFlagsPartIV** (#46449): §4(b), (c), (e), "also on arbitrary L" (C4).
- **PointInsertionForFlagsPartVI** (#46660): §4(a).
- **FrobeniusShearsOnGridsPartIV** (#47125): §4(c)–(e), with lanes not assumed finite where §4 allows (C4).
- **FrobeniusShearsOnGridsPartVI** (#47367): §4(c)–(e) (its "word of ECE VII §1" is a homonym note, C9).
- **EllipticCurveEnvironmentsPartV** (DESIGN #47801), **PartVI** (#45857), **PartVIII** (#46817) and **PartIX**
  (#46987) name this part in their family overviews only.
- No roadmap on main or in an open roadmap pull request cites this part. Layers 1–2, 3.3(a), (c) and
  4.4(f)–(g) are cited by no open filing; the filing's "Why it matters" names the collection's proofs on
  zeros and on rank as their users.

## Sources

- **OAI26BSD** (the filing's M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves
  over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, paper.pdf; Apache-2.0, author-page,
    certified (manifest; same key and file as Part I's manifest).
  - Locators of C2, for the closing subsection only.
- **OAI26lib**: the formal library, lean/OAI/NumberTheory/RankCircuits at commit 25d68c0; Apache-2.0,
  author-page, certified.
  - Keyed by EC/Palette.lean. The 16 further restated files, Place/Complete.lean and Mist/Absolute.lean
    were read through the service.
  - Cited by path and declaration (C2). None of the seventeen contains `sorry` or an axiom.
- No book or paper is needed: the classical facts come from the roadmaps and libraries cited. No text was
  missing, and no references request was written.

## Risks

- **Part VI is the main supplier and has no design.** Layers 1, 2 and 4(e) use its postage, stamps,
  buoys, quotes, overhead, strain, bow, strut, drift, candles, lamps, gates, ratios, halos, beams, clean
  places and the double exchange. Its triage runs elsewhere now. If its design renumbers, renames (σ for
  Galois elements, C9), discharges the class, or changes a definition (for example the world of a place,
  C6), this part follows it, and the design job should wait for Part VI's design to be accepted.
- **The acceptance test lacks a job carrier.** Part I's `Suggested` module at #9292 has no environments or
  jobs. Unless Part VI's (or a revised Part I's) module provides them, the job-level headlines cannot be
  stated in `Suggested.lean` without defining them twice (C11); the design then states the four
  library-level headlines only.
- **Choices in the collection's definitions.** t, u, τ and the worlds of places of K are chosen once in
  the Lean. Turning them into data (C6) changes the signatures of most of Layer 1 and of 4.4(f)–(g); the
  gate refuses `Classical.choose` in definitions.
- **Many homonyms** (C9), several of them with the base's own symbols (β, σ, κ, ζ, ψ, W). A README that
  copies the filing's letters word for word would clash with Part I's conventions.
- **Long supplier chain.** Part I and LocalDifferentsThroughEmbeddings are draft roadmap PRs; Parts II and
  III are board designs; Part VI is a target. If any renumbers, the ids of C1 and Suppliers must follow.
- **Merge order.** ORDER.txt lists neither Part VI nor this part. This part must come after Part VI and
  every board supplier above (C8), and before SimultaneousTranslatedFlags I–IV, PointInsertionForFlagsPartVI
  and FrobeniusShearsOnGridsPartIV and VI.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. The filed routes are
  self-contained from Mathlib, Tau Ceti and the cited roadmaps; the report records the spot checks of
  1.1(a), 1.1(c)–(d), 2.2(b), (c), (e) and 4.4(b)–(e).
