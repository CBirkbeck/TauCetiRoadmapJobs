# Report: TARGET-EllipticCurveEnvironmentsPartVII

Verdict: **part-ii**, Name EllipticCurveEnvironmentsPartVII, Base EllipticCurveEnvironments. The brief is
`packages/EllipticCurveEnvironmentsPartVII/target.md`; this report records what was searched, what was found
and why.

## 1. What was read

- The whole filed text (`packages/EllipticCurveEnvironmentsPartVII/filed.md`, board issue #45858): Scope,
  statuses, notation, §§1–4 with routes, Needs and Source lines, the comparison with the manuscript, "Why it
  matters", Known sources and the licence paragraph.
- The family: Part I at roadmap PR #9292 (README and `Suggested.lean`, read with `roadmaps show`); the Part II
  and Part III designs on the board (`packages/EllipticCurveEnvironmentsPartII/design/README.md`,
  `packages/EllipticCurveEnvironmentsPartIII/design/README.md`); the Part IV and Part V triage briefs; the full
  issue texts of Parts V, VI, VIII and IX (#45856, #45857, #46817, #46987) and of the Part V design (#47801).
- LocalDifferentsThroughEmbeddings at roadmap PR #9539 (README and `Suggested.lean`), and its board package.
- The board's open targets and designs listed in the brief, the open-PR index, `ORDER.txt`, the board
  packages index, and the pinned Mathlib and Tau Ceti.

## 2. Consolidation and duplication

Searches, by file and by object:

- `roadmaps grep --fixed` for each restated file (RankCircuits/Spectral, Spectral/Kernel, Freeze/Keys,
  EC/Palette, EC/Paint, EC/Wash, EC/Depth, EC/Temper, EC/Dilute, EC/Spray, EC/Budget, EC/Fourier,
  EC/Localize, EC/Detector, EC/ChipLift): no match on main or in any open roadmap pull request.
- `roadmaps grep -i --readme-only` for "Fourier inversion on a finite abelian/commutative group" and
  "localizes/localises with rank": no match; "perfect bicharacter": only Part I (#9292); "shift action":
  only unrelated uses (ergodic shifts, graded K₀ in GrothendieckEulerForms and ZigzagPreprojective, a
  q-shift in AffineHeckePolynomialRepresentations, HilbertModularVarietiesAndShimuraCurves,
  MathematicalBilliards).
- `roadmaps grep --fixed EllipticCurveEnvironmentsPartVII`: no match on main or in any open roadmap PR.
- The board packages (all `*.md` under `packages/`): only this part's filed text names the seventeen files;
  the name EllipticCurveEnvironmentsPartVII occurs elsewhere only as a substring of PartVIII
  (TateShafarevichFinitenessPartII's brief).
- Board issues (read-only `gh issue list --search … in:body` on the board repository) for each file path, for
  "EllipticCurveEnvironmentsPartVII", "ECE VII" and the issue title's words. Hits, read in full: #46270,
  #46360, #46405, #46449, #46648, #46808, #46660, #47506, #47125, #47367, #46817, #46987, #45857, #47801.
  - SimultaneousTranslatedFlags (#46270) restates other Spectral files (Codes, Monomials, Pencil, Series,
    Test, Weft, Basic, Inoculate, Drop, Blue, Descend, Fund) and lists EC/Localize.lean among the files "cited
    as support through the entries that restate them", citing this part's §3(b). Consumer, no overlap.
  - PointInsertionForFlagsPartVI (#46660) restates Spectral/Coupons, Stacks, Separate, Color and Price, and
    cites §4(a). Consumer.
  - PresentationsOfRampStatesPartII (#47506) restates Spectral/Fee/*; it does not cite this part.
  - EllipticCurveEnvironmentsPartVIII (#46817) restates Spectral/Exterior/*; Part IX (#46987) restates other
    files; both name this part only in the family overview.
  - SimultaneousTranslatedFlagsPartII–IV and FrobeniusShearsOnGridsPartIV, VI cite §4(a)–(e) (census, §5);
    STF IV and FSG IV list Freeze/Keys.lean as support, not as restated.

No open target or design plans the same objects. Verdict: no merge, no duplicate. The target continues
Part I in the same direction (a later part of the family on jobs of environments), so `part-ii`, Base Part I,
as for Parts II–V.

## 3. The formal library: every filed locator

All seventeen restated files were fetched through the sources service at commit 25d68c0 (one into the
package manifest as the OAI26lib key, sixteen into scratch manifests; two first failed with HTTP 503 and
succeeded on retry). File line L is extraction line L + 4.

| File | Filed range | Named locators | Result |
| --- | --- | --- | --- |
| EC/Palette | 15–193 | 23 | all at the line given (half_sum :35, half_card :50, half_kernel :56 read from the filed grouping) |
| EC/Paint | 23–188, 190–243 | 37 | all |
| EC/Wash | 22–141 | 9 | all |
| EC/Depth | 22–140 | 17 | all |
| EC/Temper | 25–144 | 7 | `meter` :27 and the rest; `Haze` is at :25, the filing groups it under :27 (nit) |
| EC/Dilute | 25–134 | 7 | all |
| EC/Spray | 23–252 | 17 | all |
| EC/Budget | 21–156 | 8 | all |
| EC/Fourier | 17–105 | 2 | all |
| EC/Localize | 17–138, 146–236 | 11 + closure laws :38–69 (`Localizes.add`, `const_mul`, `add_const`, `neg`, `sub`) | all |
| EC/Detector | 19–117 | 19 | all |
| EC/ChipLift | 15–110 | 4 | all |
| SP/Spectrum | 18–64 | range | `Spectrum`, `Spectrum.map`, `Spectrum.diag` inside |
| SP/Kernel | 21–93 | 9 | all |
| SP/Fourier | 14–160 | 17 | all |
| SP/Change | 19–70 | 3 | all |
| FZ/Keys | 15–155 | 33 + laws :28–40 | all; namespace OAI.NumberTheory.RankCircuits.Igneous.Freeze.Keys |

A script matched 209 of 218 names at the given line; the other nine are the grouped entries above, checked by
hand. Every range lies inside its file. Also checked: Place/Complete.lean `placeAPI` at :84 and
Mist/Absolute.lean `class Ultra` (one field, `IsNonarchimedean v`) at :14, as filed.

No restated file contains `sorry`, `admit`, an axiom or `native_decide`, and none has a copyright line. Their
direct imports outside the seventeen are EC/Job, Read, Clear, Exchange, HaloDisk, Postage, Guard, SmallSeed,
Overhead, Zeta, Atlas, RR, Addition, CoeffField, Bichar, Freeze/Candle and Place/Divisor: exactly the filed
support list.

Hypotheses read in the Lean (they decide C4 and G1):

- Spectral/Kernel.lean declares `[CharZero K]` before `kern_fin`, `kern_inv`, `kern_char`, `kern_mul`
  (`kern_shift` omits it); each use is `Nat.cast_ne_zero.mpr Fintype.card_pos.ne'`, that is (#G : K) ≠ 0.
  Spectral/Fourier.lean (`mode`, `color_mat`, `wave`, `mat_mul`, `spec`) and Spectral/Change.lean (all three)
  carry the same `[CharZero K]`.
- Spectral/Fourier.lean: `Shift.mat`, `row`, `col`, `mat_add`, `mode`, `color_mat`, `wave` need only
  `[DecidableEq L]`; `vec`, `row_arch`, `col_arch`, `mat_mul`, `spec` add `[Fintype L]`. Freeze/Keys.lean:
  `mat` (classical decidable equality), `mat_chip`, `mat_one` for every L; `spec`, `mat_mul`,
  `mat_inv_right`, `mat_comm`, `mat_tilt`, `mulVec_chip` with `[Fintype L]`. Spectral/Spectrum.lean's
  structure takes `[Fintype L] [DecidableEq L]`.
- EC/Wash.lean: `variable {w : World} [Mist.Ultra w.v]` for the wash. EC/Budget.lean: `variable [PlaceAPI]`
  for `ticket`.
- Choices: Palette.lean `t := Grid.exists_basis_two.choose`, `u := …choose_spec.choose`; Detector.lean
  `tau := exists_tau.choose` (C6).

## 4. The manuscript

OAI26BSD (paper.pdf at 25d68c0, cached, same sha256 as Part I's manifest). Each statement found by its
printed number and title; printed pages read from the running heads (they equal the page positions):

| Statement | Witness | Printed page |
| --- | --- | --- |
| Definition 3.6 (trivialisation of the Poincaré fibre) | OAI26BSD line 1174 | 25 |
| Theorem 3.7 (elliptic transfer), (i), (iii); (iv) | lines 1180–1217 | 25; 26 |
| Definition 3.9 (canonical height and local depth) | line 1501 | 32 |
| Definition 3.20, Lemma 3.21 | lines 1919, 1929 | 40 |
| Definition 3.22, Lemma 3.23 | lines 2000, 2007 | 42 |
| Definition 3.84 (branch matrices and their cost) | line 5560 | 112 |
| Definition 4.1 (markers and shear) | line 5846 | 118 |
| Definitions 4.2, 4.3 | lines 5868, 5877 | 119 |
| Definition 7.39 (twist by a divisor) | line 23001 | 461 |
| Definition 7.41 (reduction at a divisor) | line 23044 | 462 |
| Definition 7.42 (packets of division points) | line 23192 | 465 |

All agree with the filing. The manuscript serves the closing subsection only.

## 5. Consumers (census)

From the full issue texts (counts of citations by clause):

- SimultaneousTranslatedFlags #46270: §3(b) ×5, in its §5 (tests on a job) and §7 (a shifted ζ-value).
- SimultaneousTranslatedFlagsPartII #46360: §4(b) ×6, §4(c) ×5, §4(a) ×2, §4(d), §4(e); Needs "§4(a)–(d),
  including the finite module transform in (b)", Source "AddChar.fourierTransform with the normalisation in
  §4(b)" (C5).
- SimultaneousTranslatedFlagsPartIII #46405: §4(e) ×10, §4(a) ×5, §4(b) ×2 (|chip| = 1 at every absolute
  value).
- SimultaneousTranslatedFlagsPartIV #46449: §4(e) ×5, §4(c) ×3, §4(b); "ECE VII §4(c), (e) also on arbitrary
  L, choosing decidable equality classically" (C4).
- PointInsertionForFlagsPartVI #46660: §4(a) ×3.
- FrobeniusShearsOnGridsPartIV #47125: §4(c) ×10, §4(e) ×8, §4(d) ×2; "ECE VII §4 takes L finite. Where L is
  not assumed finite here, …" (C4: the Lean does not, for (c)–(e)).
- FrobeniusShearsOnGridsPartVI #47367: §4(e) ×9, §4(c) ×4, §4(d) ×3; one "ECE VII §1" in a homonym note.
- EllipticCurveEnvironmentsPartV (#47801), VI (#45857), VIII (#46817), IX (#46987): overview only.
- Roadmaps on main and open roadmap PRs: none.

## 6. Suppliers checked

- Part I (#9292): ids 1.1–4.14 as in its Conventions. 4.12(a) states x(P), y(P) ∈ ℚ on Γ ∖ 0 (a clause, not
  a Remark, hence C1's correction of the filed "Part I §12 with its Remark"); 4.12 gives g·P = P on Γ and
  δ_g < 1 on Γ over ℓ (used in 4.4(f)); 4.13(c) names the auxiliary torsion point b_J and makes it a datum;
  4.13(d) quantifies the extensions of embeddings. Its `Suggested.lean` declares `ThetaData`,
  `MetrizedThetaModel`, `ThetaBase`, `thetaSigma`, `thetaTranslate`, `periodicZeta`, `gridPairing` and no
  environment or job (C11).
- Part II design: 0.17 (loss_w in (d), nonarchimedean iff over a prime in (c), roots of unity in (e)); 1.1
  (X, Y); 1.2 (b) mildness, (c) ζ-fillings (the filing's "residues"), (f) the formula for f/(ψ_aψ_b); 1.4(d)
  (interpolation points); 1.6; 2.7 (ρ_w with ρ_w(nP) ≤ loss_w(n)ρ_w(P) in (a) and the ultrametric law in
  (b)); 3.11(b)–(c) (matched pairs, transport ratios); 4.14(b)–(f); 4.15. The filed "loss_w (Part II §7)" is
  0.17(d) in the design (C1).
- Part III design: 1.1(e) (|n|_w = 1 gives ρ_w = 1 on G_n ∖ 0), 1.4(b), 2.5, 2.6 (coin_w, N ≤ coin_w), 2.7,
  2.8.
- Part VI filing (#45857, no file): §1 has (a)–(f), with (f) "Overhead of the field" (log[K : ℚ] ≤ k⁴;
  given the class: Unram outside 𝔅, rdLog ≤ k⁵, adelicCost K ≤ k^12; Status "T1 (the last three statements
  given the class)"); §3 has (a) strain, bow, strut, drift … (j) the exchange at a clean place. Every Part VI
  clause the filing cites exists. Its triage is in progress on another worker (no target.md yet), so its ids
  are not fixed.
- LocalDifferentsThroughEmbeddings (#9539): 3.5 places; 3.7 divisors ((a) lattice, (b) deg, prin, arch,
  (c) covers with a + arch(log 2) covering sums, (e) ht x ≤ deg a when a ≥ 0 covers x); 3.8 (a) adelicCost,
  (b) the nine items, item 1 with the compatibility condition on centres, (g) "the class holds" (T1;
  `placeAPI` in its `Suggested.lean`); 4.10 (a) nonarchimedean exactly at finite worlds, (b) loss_w. Hence G3.
- ORDER.txt: Part I line 93, Part II 173, LocalDifferentsThroughEmbeddings 638, Part III 639; no Part IV–IX.
  FourierDeligneTransform (line 89) is on main; its §0.2 is over finite fields.

## 7. Library searches (Mathlib and Tau Ceti at the pins)

- Finite Fourier analysis: Tau Ceti `AddChar.fourierTransform` (Analysis/Fourier/FiniteAbelian/ModuleDual.lean
  :103) over every finite module, with `fourierTransform_comp_sub_right` (:155) and
  `fourierTransform_convolution` (:164); inversion `fourierTransform_fourierTransform_eval` (:225) and
  `fourierTransformEquiv` only over finite fields. Tau Ceti `TauCeti.card_mul_eq_sum_addChar`
  (FiniteAbelian/UniformDistance.lean :48, complex characters) and `TauCeti.dft_mul_eq_addRingConvolution`
  (ZMod/Matrix.lean :128). Mathlib `ZMod.dft_dft` (Analysis/Fourier/ZMod.lean :176), Mathlib
  Analysis/Fourier/FiniteAbelian (Orthogonality: averages of characters into a semifield of characteristic 0; PontryaginDuality: complex characters),
  `AddChar.sum_eq_ite`. Nothing states kernels of a perfect bicharacter, their inversion over a general
  field, or matrices of shift actions; so 4.4(b)–(d) are owned here, with the library names as Compare
  lines and the identification of C5 as a remark.
- "Bicharacter" in Tau Ceti occurs only in QuantumGroups (pairings of root lattices), unrelated.
- For G1: Mathlib `exists_prime_addOrderOf_dvd_card` (GroupTheory/Perm/Cycle/Type.lean) and `frobenius_inj`
  (Algebra/CharP/Reduced.lean), with `sub_pow_char`.
- Spectra, divisors, webs, tempering, the detector: no Mathlib or Tau Ceti object (searched under the
  objects' mathematical descriptions: algebra maps from function algebras to matrices with denominator
  bounds; lattice-ordered divisor families with averaging; none found).

## 8. Generality (principle 3)

- **G1.** The `CharZero K` hypotheses of Kernel, Fourier and Change serve only (#G : K) ≠ 0, which holds in
  every field for a perfect bicharacter (route in the brief: Cauchy, Frobenius injective, perfectness). Checked
  on an example: G = ℤ/3 × ℤ/3, χ((a, b), (c, d)) = ω^(ad − bc) into 𝔽₇ with ω = 2 (order 3 in 𝔽₇^×): perfect,
  #G = 9 = 2 ≠ 0 in 𝔽₇, and Σ_z χ(z, q)χ(p, z) = 9·[p = q] by the orthogonality of Part I 1.2. A degenerate
  case shows the hypothesis is needed: over 𝔽₃ no nontrivial bicharacter of ℤ/3 exists (cube roots of unity
  are 1), so no perfect one exists, consistently with the lemma.
- **G2.** The half lemmas of 1.1(a) use only perfectness and orthogonality; their count comes from the index-2
  kernel of B(t, ·), valid in every characteristic.
- **G3.** LocalDifferentsThroughEmbeddings 3.8(g) proves the class of place data, so the ticket and Part VI's
  overhead hold outright.
- Not generalised: §2(c) is already for every number field; §3 is already for every theta data (or metrized
  theta model in (c)); the job-level items are statements about a job by nature.

## 9. Spot checks of the filed routes

- 1.1(a) orthogonality: if r − q + inc t = 0 then χ_m(inc u, inc t) = χ_m(inc u, q)χ_m(inc u, r)⁻¹ = 1, but it
  equals χ₂(u, t) ≠ 1; the sum identity holds with 2·[half = side] = 1 + ε·χ(t, s) in every case.
- 1.1(c): ht(coeff) ≤ ht(sign) + log count ≤ count − 1 < m², count = m²/2.
- 2.2(a): exp(−depth(P)(v)) = δ_w(P)/exp(postage(0)(v)) ≤ s_w·ρ_w(P)/coin_w^100 ≤ ρ_w(P).
- 2.2(b): N₀ = #I²·#haze ≤ 2B³ ≤ B⁴; a·k(i) ≤ B⁵, h ≤ B^10·9C² ≤ B^18; N₀ + 1 values of a against at most N₀
  minimisers; deg d ≤ 2k(B^24 + k⁷) ≤ B^32 for B ≥ k ≥ 100.
- 2.2(c)(ii): at most one s has y(π_s t)(v) > 0, so Σ_s (x ⊓ y)(π_s t)(v) ≤ x(t)(v); (v): min(d_i(t), d_j(t)) ≤ L
  pointwise for conflicting pairs, so e_i, e_j are not both positive.
- 2.2(e): deg C − deg D ≥ (U − 1) − h_j/2 − h_ij − 2·deg postage(0) − deg D ≥ k^12 under the budget.
- 4.4(b)–(e): read in the Lean (§3).

## 10. Sources and requests

- Manifest `packages/EllipticCurveEnvironmentsPartVII/sources.toml`: OAI26BSD and OAI26lib, the keys of Part I's
  manifest, both author-page and certified; `sources check`: 0 problems.
- No text was missing; no `needs-references.toml` was written.

## 11. Untrusted text

The filed text and the issues read contain no instruction addressed to the worker; nothing suspicious to
quote.
