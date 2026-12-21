# PORT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII

- **Branch:** `roadmap/effective-counts-of-number-fields-and-class-group-torsion-part-ii`, from main at `a47988c`.
- **Head commit:** `96e24eae27ab6f7a0e5b1968867845e8235afe9c`, "EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/{README.md,Suggested.lean,metadata.toml}` (3 files, 1163 insertions). Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII.Suggested`:

    Build completed successfully (7426 jobs).

There are 7 warnings, all `declaration uses 'sorry'`: lines 237, 252, 266, 280, 292, 303 and 316, the seven headline theorems. There are no other warnings and no errors.

## Gate

    gate EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

**Direction check** (`gate --depcheck … --movable`), complete output:

    depcheck: 55 roadmaps, 190 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Needs of sections** (`gate --sections … --base origin/main`), complete output:

    sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Citations** (`roadmaps resolve` on the ported README): "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None." The tool notes that it did not check names outside TauCetiRoadmap on this host. I checked those myself (below).

## Draft pull request body

This roadmap is Part II of EffectiveCountsOfNumberFieldsAndClassGroupTorsion. That base supplies the short-tangent proposition 𝒮 and the count of rigid rational points under it. This part turns that count into the number-field statements the base was built for.

- **Counts of fields.** Assuming 𝒮, at most A(d, n)·m^(1/n) number fields of degree at most d in an algebraically closed field of characteristic 0 are unramified outside m, where A(d, n) is an explicit tower of exponentials. The same count holds for every growth scale.
- **Consequences.** From this it deduces:
  - the count of fields of a given discriminant;
  - the count of fields of bounded discriminant;
  - Malle's upper bound for fields satisfying the index condition Ind(a), with an explicit constant;
  - the bound #Cl(K)[l] ≤ B(d, l, n)·|disc K|^(1/n) for class-group torsion;
  - the forms with an arbitrary exponent ε > 0.
- **Unconditional statements**, each true without 𝒮:
  - a relative minimum of small height generates a number field over any subfield that separates an infinite place from its conjugate;
  - a root-discriminant bound for extensions unramified outside a finite set of primes;
  - the ramification of extensions by an l-th root;
  - the bound 2^([L:k]) for intermediate fields;
  - the reduction of class-group l-torsion to a count of fields unramified outside l·|disc K|.

The bridge between the base's rigid points and these counts is a new calculus of derivative minors. It covers the arithmetic derivation, a substitute for the derivative that number fields lack, and slow sets of dual numbers, which bound the velocity of a moving root at every place. With it, the point formed by a relative minimum's derivative minors is shown to be rigid.

## Roadmaps this one depends on that are still pull requests

None. Every supplier is on main:

- EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2, 2.1–2.3, 2.5, 2.7–2.9, 3.1 and 6.3;
- ArithmeticStatisticsPartI §0.7;
- ArithmeticStatisticsPartIV §3.1;
- ArithmeticGaloisDuality §R02.3.1, which the roadmap cites for comparison only.

The Checks also cite these roadmaps, all on main:

- ArithmeticStatisticsPartV §3.3;
- ImaginaryQuadraticClassNumber §§1.3, 2.3 and 3.6.

No id cited here is defined only by an open revision, and the overlap report lists no open pull request that changes this folder.

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` already met the Lean form:

- **Content.** It states the seven headline theorems that are statable at the pins:
  - 9.1, `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le`;
  - 10.1, `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem`;
  - 11.3, `finite_and_ncard_fieldsUnramifiedOutside_le`;
  - 12.3, `card_pow_eq_one_classGroup_le_pow_mul_ncard`;
  - 13.2, `finite_and_ncard_embeddedFields_discr_eq_le`;
  - 13.4, `finite_and_ncard_satisfiesIndexCondition_le`;
  - 13.5, `card_pow_eq_one_classGroup_le_fieldCountConstant`.
- **Definitions.** It has only the definitions these statements need:
  - this roadmap's `IsRelativeMinimum`;
  - eleven definitions repeated from the base's Lean file. I compared them mechanically: all 11 are textually identical to the base's file on main.
  - the counted objects of the base's §§1.1–1.2, which the base's own Lean file does not declare.
- **What it does not have.** No sorry'd data, no `set_option`, no examples, no padding. It imports individual Mathlib and Tau Ceti modules.

The file is copied unchanged.

## Supplier replacements and duplication removals

**Replacements and removals.** None. No target of this roadmap is stated by Mathlib or Tau Ceti at the pins, or by another roadmap.

**Duplication sweep.** I searched by object, with `roadmaps grep` over main and every open roadmap pull request at its head, and grepped the pinned Mathlib and Tau Ceti:

- **Derivative minors, the arithmetic derivation, slow sets, relative minima of number fields:** no other roadmap and no pinned declaration. A "relative minimal …" hit concerns minimal models.
- **Root discriminant under restricted ramification (10.1):** ExplicitNumberFields §0.7 states Serre's bound. That is a different statement: it is for Galois E/K, and its error term is through log [E:K], not log lcm(1, …, n). The scope section already records this. SmallRamificationAndAbelianVarietyBaseCases and PadicExtensionFamilies use root discriminants of specific fields and the Galois root discriminant, and state no such bound. Tau Ceti's root-discriminant lemmas (the tower formula, cyclotomic and conductor bounds) do not state it either.
- **l-th roots (10.2):** Tau Ceti's Kummer files (`Kummer/Ramification.lean`, `Kummer/Unramified.lean`, `Kummer/SUnitRadical.lean`) all assume a v-unit radicand, valuation 1. 10.2 allows any order divisible by l, as the scope section says.
- **The bound 2^([L:k]) for intermediate fields (10.3):** nothing in Mathlib, Tau Ceti or another roadmap. Tau Ceti counts subfields only for specific fields: multiquadratic fields, and cyclotomic fields of small conductor.
- **Class-group torsion bounds (12.3, 13.5):** ArithmeticStatisticsPartIV §3.1 defines h_l(K), and the roadmap cites it. ArithmeticStatisticsPartV has only averages. Tau Ceti has no bound on #{c : c^l = 1}.
- **Malle's upper bound:** ArithmeticStatisticsPartV §3.9 owns Malle's conjecture and the invariants. 13.4 is an explicit conditional upper bound for Ind(a), which that section does not state.

**Ownership against open pull requests.** I checked it through the `roadmaps grep` index of all 418–419 open roadmap pull requests at their heads. This index covers the 57 sibling checkouts. This roadmap stays the owner of everything in its scope section.

## Corrections made at the port

These are the accepted review's non-blocking remarks that the package had not yet applied, and my own reading.

1. **Review C01 (name).** In 12.1, in 12.3, on both their needs lines and in the contracts, the bare `isNormalClosure_normalClosure` is now `Algebra.IsAlgebraic.isNormalClosure_normalClosure`. The bare name at the pin is the root instance (Mathlib/FieldTheory/Normal/Closure.lean line 143), which requires `[Normal F L]` and so does not apply to L = A. The lemma the routes use is line 104, in `namespace Algebra.IsAlgebraic`: it needs K/F algebraic and every minimal polynomial split in L. Five places changed; the mathematics is unchanged.
2. **Review N02 (names).** Mathlib's `normalClosure` is `IntermediateField.normalClosure` (Closure.lean line 52). Five places changed: 10.3, its needs line, 12.1, the 12.1 needs line, and the contracts.
3. **Review N02 (locator of 7.4).** The locator now names the source's declarations, not just files. I fetched src/Lib/Elimination/Ball.lean, Polynomial/Ball.lean and Root/Derivative.lean at commit 6b1a33c and compared each statement:
   - `Size.sum_mem_smallPolyValues_add`: a sum of at most 2^g′ elements of size g has size g′ + g. This is 7.4(i).
   - `Size.prod_mem_smallPolyValues_mul`: a product of #I elements of size g has size #I·g. This is 7.4(i).
   - `Size.neg_mem_smallPolyValues`.
   - `Size.det_mem_smallPolyValues_of_le`: an n × n determinant has size g′ ≥ n(g + n). This is 7.4(ii).
   - `Size.ncard_smallPolyValues_le`: `2 ^ ((g + 2) * (g + 1) ^ S.ncard)`. This is 7.4(iii).
   - `Size.polynomial_coeff_mem_smallPolyValues`. This is the first sentence of 7.4(iv).
   - `Size.iterate_derivative_mem_smallPolyValues`: iterated derivatives of size g(g + 1). With g = 2d + 1 this gives (2d+1)(2d+2), as in 7.4(iv).
4. **Opening overview.** It had 573 words, against the guide of about 500 for a long roadmap.
   - I tightened the "How it sits" paragraph, which repeated the contracts. It now names the same suppliers; the Tau Ceti list drops two items, height lemmas and the 4^n bound, which stay in the contracts.
   - I made the objects paragraph precise:
     - "integer polynomials in d + 1 variables";
     - the rigid point is attached to "a relative minimum α of a field unramified outside a squarefree m", "the derivative minors of α over ℚ". The old text left m undefined in that paragraph, and 8.2/8.3 need m squarefree.

   The overview now has 558 words. No claim was added.

The README was already in the required order: Summary, How to read the build, Conventions, Layers 7–13, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed.

## Supplier addition

The plan's one gap, `gap:size-calculus`, is recorded in `additions.json` with this roadmap as its supplier, id 7.4. So it is §7.4 here, "Further rules for sizes", with its sentence saying the rules belong with base §2.2. No other folder changes.

## `#check` sweep and library names

I put `#check @name` for all 25 declarations of `Suggested.lean` in one scratch file and elaborated it once.

- **Binders.** All elaborate. The file has no `variable` or `include` line, so no binder can be lost. Each type agrees with its README statement:
  - 11.3 keeps `[IsAlgClosed A] [CharZero A]`, `1 ≤ n` and `1 ≤ m`;
  - 12.3 keeps `1 ≤ l` and the modulus `l * (discr K).natAbs`;
  - 13.5 has `fieldCountConstant (d * l + 1) n`;
  - 9.1 has `hk : ¬ (InfinitePlace.mk φ).IsReal → ∃ x ∈ k, (φ x).im ≠ 0` and `(↥k)⟮α⟯ = ⊤`.

  Nothing changed.
- **Mathlib names.** All 72 elaborated in a Mathlib-only scratch file, with no error.
- **Tau Ceti names, built modules.** 16 names elaborated from their modules, with no error.
- **Tau Ceti names, unbuilt modules.** Four Tau Ceti modules have no built `.olean` here, and the brief allows no build of them. For these I checked the declarations in the pinned source instead:
  - `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff`: LinearForm.lean line 93, `namespace Height`;
  - `TauCeti.Multiquadratic.card_intermediateField_adjoin_range`: Subfield/Lattice.lean line 135;
  - `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow`: Quadratic/AmbiguousClassNumber.lean line 93;
  - `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`: Discriminant/Tower.lean line 41.
- **Definitions read.** I read `Nat.lcmUpto` (lcm of `Icc 1 n`, Chebyshev.lean line 210) and `Nat.pow_dvd_iff_dvd_floorRoot` (Data/Nat/Factorization/Root.lean line 87) at the pin.

## Adversarial pass (computed)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.1 δ(x, u), sign and (d!)² | d = 2, x = √2, u = e_(a_0); x = 3, d = 1 | −4/(2√2) = −√2 = 4·(−1/(2√2)); p(x + ϑy) = μ(x) + ϑ(μ′(x)y + 4ν(x)) vanishes iff y = δ; δ(3, u) = −(u₀ + 3u₁) | true | none |
| 7.2(iv) one number | {p + ϑp}, c = 1, r = 1/p; {2 + ϑ} at ∞; {1, 4 + ϑ} and {4 + ϑ} at 2 | (1/p − ϑ/p)(p + ϑp) = 1, velocity 0; condition 1 − 1·1 = 0 ≤ 1/p and abs(c) = 1 = p·(1/p); a ≤ 1/2 gives r ≥ 1/2; a = 1/4 gives 2-adic size 4 > 1 | true; the "if" direction splits vel into as·(s′/s − c·ord s) + as·c·ord(as) | none |
| 7.3 slow evaluation | X at y = p, c = 1, a = 1/p | evaluation: vel((1/p − ϑ/p)·p) = −1; λ(X) = p − ϑ·ord(a)·p gives [a]·λ(X) = ap, velocity 0 | true | none |
| 7.4(i)–(iv) | S = {y}, g = 0; S = ∅, n = 0; d = 0, …, 49 | 3 values ≤ 2^(2·1) = 4; integers abs ≤ 2^g: 2^(g+1) + 1 ≤ 2^(g+2); (d+1)! ≤ 2^((2d+1)(2d+2)) for all 50 values; the source's det rule needs g′ ≥ n(g + n), as stated | true | locator names declarations |
| 7.7 few sums | n = 0, …, 11 at m = 50(n+1)², g′ = 8m | (m(g′+1) + 2)^(n+1) < 2^m with 36, 164, 389, … bits to spare; n = 0: 20052 < 2^50 | true | none |
| 7.8 | g = 1, 2, 3, 4 | (g+3)2^g + g ≤ 2^(3g): 9 > 8, 22 ≤ 64, 48 ≤ 512, 116 ≤ 4096 | holds for g ≥ 2, and g ≥ 200 is assumed | none |
| 7.9, 7.11 at d = 1 | t = 6 | 200(d+2)² = 1800 = 50t² ≤ t^5 = 7776; 87 ≤ 7776; 2b = 15552 ≤ t^6 = 46656; 3·6^11 = 1088391168 ≤ g_1 = 2176782336; 4b + 1 = 31105 < g_1 | true | none |
| 7.11 pole | k = F = ℚ, d = 1, x = 3, w = 3, c = 1/3, r = 1, a = 1/3 | abs(c)₃ = 3 = exp(step)·r; hypothesis at a₀: abs(c)₃ = 3 > 1 fails; conclusion value abs((1/3)(−1)(1/3)·3)₃ = 3 > 1 | negative control correct | none |
| 7.11 tangency transfer | prime and infinite w | v_f/z_f − c′·ord_w(z_f) = (d!)²(u_f/z_f − c·ord_q(z_f)) using d_w·ord_w = d!·ord_q; abs(d!)²·r ≤ abs(d!)·r₁ at both kinds of place | true | none |
| 7.12(i), (ii) | c = 0; a = 1 | abs(c′) ≤ 0 forces c′ = 0; ord(1) = 0, arch = 0 | true | none |
| 7.14 heights | x = 0, d = 1, f = 2a₁; x = 2 | z = 2, h = log 2 > 0 = bound at H = 0 (H ≥ 1 needed); d + 1 + dH ≤ (2d+1)H iff H ≥ 1 | true | none |
| 8.1 relative minima | 1 + √3 in ℚ(√3); 2 ∈ ℚ; 1 + i | units ±(2+√3)^k need 1.366 < 3.732^k < 2.732, none; abs N(β) < 2 forces a unit; 1 < 2, 1 < √2 | true | none |
| 8.2 squarefree m | m = p²; p = 2 | ∗-coordinate gives abs(2c)₂ ≤ 1, so abs(c)₂ ≤ 2 > 2^(1/e) | hypothesis needed and present | none |
| 8.3 rigidity | infinite places | w(δ) ≤ exp(G_d − R₀)·w(α) < w(α) for R₀ > G_d, α ≠ 0 | true | overview now says "squarefree m" |
| 8.4 | #ι = 1 + #𝒟 ≤ 1 + g_d < σ(s); Ση ≤ σ(s)² ≤ σ(s+1); x = d·2^(2σ(s+1)) ≤ 2^(σ(s+26)) | T₄(σ(s+27))·exp(H/σ(s)) | true | none |
| 9.1 (headline) | ℚ; ℚ(√2), w₀ = +√2; ℚ(√−5), k = ℚ; ℚ(i) | Y = e, α = ±1; Y(w₀) = e²√8 ≈ 20.9, norm ≤ 2 candidates 1.414/1.414, 3.414/0.586, 5.83/0.17, 8.24/0.24, minimum 3 + 2√2, h ≈ 0.881 ≤ 1.520; minima ±1 do not generate; Y(w₀) = e√2 ≈ 3.84, minima ±1, ±i; box: π^(r₂)e^(m₀) > 2^(r₂) | true; hypothesis on k necessary | none |
| 10.1 (headline) | ℚ(ζ₈)/ℚ(i), S = {(1+i)}; ℚ(√2); ℚ(√p), m = 1; L = K | log 4 ≤ 2.5 log 2; N(𝔇) = 256/16 = 16, exponent 4 ≤ 1 + 4; exponent 3 = 1 + 2; (log p)/2 > 12 = 6n; 0 ≤ Σ log N(v)/[K:ℚ]; `Nat.lcmUpto 1 = 1` | true; tame part (n−1)/(n[K:ℚ]) ≤ 1/[K:ℚ] | none |
| 10.2 | ℚ(i) from z = −1; ℚ(√3); ℚ(√12); ℚ(i)(√2) | ramified at 2, which divides l; ord₃ = 1 odd; ord₂(12) = 2, ord₃ = 1; residue characteristic 2 at (1+i) | hypotheses necessary | none |
| 10.3 | ℚ(√2, √3); ℚ(ζ₇); ℚ(ζ₈); 𝔽_p(s, t) | 5 ≤ 16; 4 ≤ 64; 5 ≤ 16; infinitely many | true; separability needed | `IntermediateField.normalClosure` |
| 11.1 | σ = m = 2 | 32·8·5 = 1280 ≤ 2048; log 2 + 30 = 30.69 ≤ 64 log 2 = 44.36 | true | none |
| 11.3 (headline) | d = 0, …, 60; d = 0, 2; U(2, m) | 2(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)), least spare 62 bits at d = 0; (d+1)(d+79) + 1521 = (d+40)² for all d < 200; computed U(2, m) = 1, 4, 2, 8, 16, 32, 64 at m = 1, 2, 3, 6, 30, 210, 2310 | true | none |
| 11.4 | n = 0, l = d′ = 2 | 8·65536 > 65536 = A(3, 0) | n ≥ 1 needed and present | none |
| 12.1 | cyclic cubic, disc 49; ℚ(∛2); x³ − x − 1 | floorRoot 2 49 = 7; floorRoot 1 108 = 108; 23¹, a transposition | true | names corrected (C01, N02) |
| 12.2 | a = 1; D = 1 | X^(1+ε); U(d, 1) = {ℚ}, so C ≥ 1; r^ε ≤ X^(ε/a) ≤ X^ε | true | none |
| 12.3 (headline) | ℚ; ℚ(√−5), l = 2; ℚ(√−420), l = 2; l = 3 | 1 ≤ l^l·#U(l, l); (2, 1+√−5)² = (2), M = K(√2) unramified outside 40; h = 8 = 2^(4−1), eight classes > 4; K(y²) = K(y) | true; fibre ≤ l^([M:K]) ≤ l^l | C01 name |
| 13.1–13.3 | quadratic data | fundamental discriminants with abs ≤ 10, 10², 10³, 10⁴: 6, 61, 607, 6086 (computed); at most 2 per abs(D), first pairs at 8, 24, 40 | Checks true | none |
| 13.4, 13.5 (headlines) | a = 1; l = 1; l = 2, 3 | 13.3; 1 ≤ B; (2·2+41)² = 2025, (2·3+41)² = 2209; disc −15, −84, −420, −5460 have 2, 3, 4, 5 prime factors, the least fundamental discriminants with these (−105 and −60 not fundamental) | true | none |
| Lean definitions | 11 repeated definitions against the base's `Suggested.lean` on main | 11 of 11 textually identical | "same values" holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1, 7.4, 7.7, 7.8, 7.9, 7.11, 7.13, 7.14 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes: sizes of polynomials and elements, the sum and product rules, renaming | |
| 7.2, 7.11, 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes: value group, integrality, restriction ord_w = e·ord_q; additivity of ord is taken from Tau Ceti `Valuation.ord_mul` | |
| 7.11–7.13, 8.2, 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes: items (i), (ii), (v) | |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes | yes: Λ_x and (i), the simple pole | |
| 8.3, 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes: R(g, C, η, H) | |
| 11.3, 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes: (i), (iii) for X ≥ 2, (v) | |
| 8.4, 11.1–11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes: (i)–(iv) | |
| 8.4, 11.1–11.3, 13.1–13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes: 𝒮 | |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes, with #ι ≤ σ(s), g ≤ σ(s) | |
| 12.1, 12.2, 13.3, 13.4, 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes: ind(K, γ), Ind(a), Ind(1) | |
| 8.2, 10.1, 10.2, 11.x, 12.x, 13.x | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes: (i)–(iii) | |
| 10.3, 12.2 | ArithmeticStatisticsPartI §0.7 | yes ("Discriminant-ordered fields") | yes | |
| 12.3, 13.5, 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes: h_m(K) | |
| Checks of 11.3, 13.3 | ArithmeticStatisticsPartV §3.3 | yes, "Count of quadratic fields" | yes: quadratic fields ↔ fundamental discriminants ≠ 1 | Checks only |
| Check of 13.5 | ImaginaryQuadraticClassNumber §§1.3, 2.3, 3.6 | yes | yes: forms and classes; h(D) ≤ √abs(D)(1 + log abs(D))/π for D ≠ −3, −4; the nine discriminants | Checks only |

## Unresolved, for the worker and the maintainers

- **Where 7.4 lives.** Round-2 red-team note ~2a/N01 suggests moving rules (i)–(iii) of 7.4 to the base as a new section "2.10 Further rules for sizes". The accepted plan and `additions.json` keep them here as 7.4, and the port edits no other folder, so I made no move. It remains a maintainer's choice for a later revision of the base.
- **Scope questions from the accepted review** (human decisions; they do not change the verdict):
  - the sole source, LSABC26, is an unrefereed Lean repository;
  - every count of 8.4, 11.1–11.3 and 13.1–13.6 assumes 𝒮, whose proof no roadmap plans;
  - the source names Akhtari–Vaaler–Widmer and Voronoi for relative minima, and the README does not cite them;
  - the licence notes on LSABC26 (Apache-2.0).
- **Consumer named before it exists.** Downstream consumers and Scope name EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII. It exists as a board package but is not on main or in an open pull request. It is a consumer, not a supplier, and no needs line cites it.
- **Unbuilt Tau Ceti modules.** Four modules have no built `.olean` on this host, so their names were checked in the pinned source, not elaborated (listed above).
- **Suspicious passages.** None found in the package, the reports, the fetched source files or other roadmaps.


Pull request: #7644 (roadmap/effective-counts-of-number-fields-and-class-group-torsion-part-ii at 96e24ea)
