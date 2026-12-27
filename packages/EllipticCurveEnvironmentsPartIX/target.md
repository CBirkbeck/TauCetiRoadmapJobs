Verdict: part-ii
Name: EllipticCurveEnvironmentsPartIX
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part IX: subproducts of families of functions and their readings along a colouring, weights without jumps and stocks of weighted powers, banks of documents on a job that read coloured ratios, pools of queries compared through Gram matrices, and reciprocals of shifted functions read from share powers

Filed as board issue #46987. The filed text (`packages/EllipticCurveEnvironmentsPartIX/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the conventions C1–C9 and the general statements G1–G4 below, and records one addition (A1). The report
(`reports/TARGET-EllipticCurveEnvironmentsPartIX.md`) records the searches, the check of every filed
locator against the formal library and the manuscript, and the clause-by-clause check of the filed
routes. Every filed route goes through as written, and no filed statement is false.

## Scope

**The family.** Each part of EllipticCurveEnvironments is filed as its own target. As for Parts II–VII, a
later part is a `part-ii` of Part I.

| Part | Roadmap | Where it stands (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | EllipticCurveEnvironments | roadmap PR #9292 (draft); ORDER.txt line 93 | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
| II | EllipticCurveEnvironmentsPartII | accepted board design (`packages/EllipticCurveEnvironmentsPartII/design/README.md`); ORDER.txt line 173 | 0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15 |
| III | EllipticCurveEnvironmentsPartIII | accepted board design; ORDER.txt line 639 | 1.1, 1.1a, 1.2–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
| IV–VII | EllipticCurveEnvironmentsPartIV, …PartVII | triaged; designs #46453, #47801, #47825, #47832 (blocked) | not used here |
| VIII | EllipticCurveEnvironmentsPartVIII | target #46817, claimed, no triage file | expected 1.1–1.3, 2.4–2.6 (C2) |
| IX | this roadmap | #46987 | 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 4.7 (C1) |

The filed Scope says the roadmap "has eight parts" and lists the word banks under Part VIII; Part VIII's
own filing (#46817) leaves "subproducts of families of functions with weights and the banks of readings
on a job" and "the pools of queries" to another part, and this target is that part. The README does
not count the parts (C6).

**What this part owns.** A toolbox of readings with one common denominator, restating ten files of the
collection's formal library (Spectral/Words, Pattern, Shares, DewBank, Keys, Bank, Pool, Circuit,
Mist, Sale), in four layers named by their mathematics. The dependencies force the order: Layer 2
uses 1.1–1.2, Layer 3 uses 1.1 and 2.3–2.4, Layer 4 uses 1.1 and 1.2(c).

1. **Layer 1, subproducts and weights (filed §§1–2; 1.1, 1.2).** No job and no theta function enters.
   - 1.1: gluing containment up to a factor over the fibres of a colouring (a); the subproducts a^s of a
     family and their laws (b); span_φ of the subproducts as a product of cells (c); "a is read from d
     along c" (d) and the fibrewise criterion (e); weights of positions w(s ∩ r), truncated
     subproducts and the families T(c, h, x, 𝒰) (f); the splitting along one position (g).
   - 1.2: weights without jumps and the subset-sum lemma (a); capped powers of two bit_B and lim(B, D)
     (b); the shares sh(d, j) (c); powers of span{1, φ∘u_i} inside the span of monomials of bounded
     total degree (d); stocks and their weights (e); the stock bound (f).
2. **Layer 2, banks on a job (filed §§3–4; 2.3, 2.4).**
   - 2.3: the dilated readings of the two basic tests and the product W(λ, N, p; s) of their cells (a);
     every evaluation image of natural degree ≤ (k + 1)·2λ^(2p) lies in W·cell(g_p)^k up to a factor (b).
   - 2.4: reserves and documents (a); the base bound (b); readings from draws (c); **headline (d), a bank
     reads coloured ratios.**
3. **Layer 3, pools of queries (filed §§5–6; 3.5, 3.6).**
   - 3.5: queries, reverses, pools, combinations ρ[v], lines and axis queries (a); their readings on each
     fibre (b); **headline (c), comparison of two families of queries through their Gram matrices**;
     doubled families (d); the diagonal form (e); Fl_v (f); its cell bound on a fibre (g); **headline (h),
     Fl_v is read from repeated axis queries.**
   - 3.6: real Gram entries (a); **headline (b), doubling a query into a family with diagonal Gram
     matrices**; **headline (c), powers of δ at a combination of the roots read from a bank.**
4. **Layer 4, reciprocals of shifted functions (filed §7; 4.7).** The criterion (a); Rec(a, t), d^(k),
   share powers and windows (b); **headline (c), reciprocals of shifts read from share powers**; merging
   (d). No job enters.
5. **The closing comparison** (filed "What the manuscript states"): the section "Relation to the
   manuscript", not a `### k.n` target (C3).

**Boundaries.**

- *Not here, the suppliers' objects* (C2): spaces on a set, pullbacks, ⊑, cells, spans, pencils,
  evaluation images and readings, tests on a job, the basic tests, the shifted ζ-value δ and the
  constant f, "read with denominators and numerators" (SimultaneousTranslatedFlags 1.1–1.5, 1.7, 1.9);
  draws, φ-spans, fibre indicators, Z(s) and coloured ratios (PointInsertionForFlagsPartVI 2.4, 2.6);
  tensors and contractions, Gram matrices, packing, axis pairs, families of tests, the comparison and
  Δ_(v,b) (EllipticCurveEnvironmentsPartVIII, filed §§1(a), 4(f)–(h), 5(b), (d)–(g), 6); theta data,
  S(d, z), jobs (Part I); the pencil trick (Part II 1.5).
- *Not here, the atlas.* PointInsertionForFlagsPartVI 2.6(f) also reads coloured ratios, with
  denominators the atlas A(m) (columns of two tests and all monomials of δ∘s, δ∘t of degree ≤ m).
  2.4(d) here reads them with documents (dilated readings of the basic tests and capped-bit powers of
  δ). Same hypothesis, different spans: a neighbour, cited for comparison, not an overlap.
- *Not here, the uses.* The importing files of the arguments on zeros and ranks, and their transfer to
  internal index types (filed "Why it matters").
- *Comparisons, never inputs:* Mathlib `Finset.subsetSum`, `Finset.mem_subsetSum_iff`,
  `Nat.bitIndices`, `Nat.sum_map_two_pow_bitIndices` (as filed); SimultaneousTranslatedFlags 1.9(c)
  (coefficient heights, as filed); PointInsertionForFlagsPartVI 2.6(f) (above).

**Consolidation.** Every open target and design on the board was compared by object and by the library
files each restates (report). No other filing restates any of the ten files. EllipticCurveEnvironmentsPartVIII
(#46817) restates the Exterior files and names this part's material as outside it: it is a supplier.
SimultaneousTranslatedFlags (#47923) and PointInsertionForFlagsPartVI (#48004) list this part as a
consumer. The homonyms bank (SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts,
ArithmeticTensorProductFormula), pool (EllipticCurveEnvironmentsPartVII 2.2(a), InterpolationByReferenceFlags)
and keys (EllipticCurveEnvironmentsPartVII 4.4(e)) are other objects (C5). No merge, and no duplicate:
`roadmaps grep` on main and every open head finds no coloured ratio, bank of documents, pool of
queries, capped powers, weights without jumps, complete sequence or subproduct in this sense, and
neither pinned library has them (report).

## Corrections and conventions (binding on the design)

- **C1, section ids.**
  - The minor id is the filed number, as in the family: §1 → 1.1, §2 → 1.2, §3 → 2.3, §4 → 2.4,
    §5 → 3.5, §6 → 3.6, §7 → 4.7. The Conventions say once that "§n(x)" in the family's numbering is
    clause (x) of the section whose minor id is n, as Part I's README does.
  - Clause letters and "Definition(s)" labels stay as filed. New clauses take the next free letter of
    their section, never between filed clauses: 1.1(h), 1.1(i), 1.2(g), 1.2(h), 1.2(i), 3.5(i), 3.6(d),
    4.7(e) (G1–G4 below).
  - The closing subsection on the manuscript is the section "Relation to the manuscript", not a
    `### k.n` target.
- **C2, supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the supplier's current README, design or brief, and follow a supplier's
  design if it renumbers:

  | Filed | Id at the supplier |
  | --- | --- |
  | Part I §§1 (T², [z], lifts), 5, 6(b), 13(c), 13(d) | EllipticCurveEnvironments 1.1 and its Conventions "Points and the torus", 2.5, 2.6(b), 4.13(c), 4.13(d) |
  | Part II §5 | EllipticCurveEnvironmentsPartII 1.5 (h₁, h₂ ∈ S(d, z) without common zero, 0 < d ≤ e, [w] ≠ [z] if e = d; 2.3 uses d < e) |
  | Part VIII Notation, §§1(a), 4(f)–(h), 5(b), (d)–(g), 6(a), (b) | EllipticCurveEnvironmentsPartVIII Conventions, 1.1(a), 2.4(f)–(h), 2.5(b), (d)–(g), 2.6(a), (b), by the family's pattern; it has no triage file yet: use the ids its triage and design adopt |
  | SimultaneousTranslatedFlags §§1, 2(a)–(e), 3(a), (f), 4(a), (b), (d), (f), 5(a), (c), (f), 7(a), 9(a)–(c) | SimultaneousTranslatedFlags 1.1, 1.2(a)–(e), 1.3(a), (f), 1.4(a), (b), (d), (f), 1.5(a), (c), (f), 1.7(a), 1.9(a)–(c) (its brief, C1; its G1 = 1.2(f), 1.9(d)) |
  | PointInsertionForFlagsPartVI §4, Definitions (1), (2), (a)–(f); §6, Definitions (1), (2), (a) | PointInsertionForFlagsPartVI 2.4, Definitions (1), (2), (a)–(f); 2.6, Definitions (1), (2), (a) (its brief, C1) |

  Every cited clause was read at the supplier and says what the filed route takes from it (report).
- **C3, citations of the sources.**
  - The manuscript is OAI26BSD (the filing's M1), cited by printed number and page, all checked: Theorem
    4.25 p. 132, its paragraph "Quadratic law" p. 132 and its paragraph "Spectral leakage" pp. 132–133;
    §4.5.6 pp. 148–151, with the paragraph on the characters of the powers of two below L and binary
    expansion pp. 149–150, "A polynomial presentation" p. 150 and "Elimination by differentiation"
    pp. 150–151; §4.5.7 from p. 152, with the expansion in signed binary p. 155. For the closing section
    only; each filed comparison checks out against the manuscript at these pages.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/RankCircuits at commit 25d68c0), cited by path
    and declaration name, never by line. Every filed "File.lean:N" becomes the declaration the filing
    names beside it; all 108 named declarations of the ten files and the one line range
    (the call of the pencil trick in Full.next) were checked and are exact (report). The filing's
    abbreviation SP (= Spectral) may be kept in Locators lines if the Conventions define it.
- **C4, the general statements G1–G4 are final targets beside the filed ones** (Final targets). The
  filed statements stay, word for word, as their instances.
- **C5, one symbol, one meaning.** The filing reuses letters that the family and the suppliers fix. The
  Conventions rename each clash once, following the suppliers' designs where they have decided:
  - *Renamed by suppliers' briefs.* SimultaneousTranslatedFlags (C3, C4 there) renames the shifted
    ζ-value δ(P) of its 1.7(a) (Δ(P) in its brief) and the "multiplier" of U ⊑ V (a *nowhere-zero
    factor*); the auxiliary point is b_J (Part I 4.13(c)), not b. Part VIII writes Δ_(v,b) for its
    difference of shifted ζ-values. Use the suppliers' letters, and keep the two apart in 3.5(f)–(g),
    which use both: if both stay Δ, the shifted ζ-value is always written with its point argument
    alone and Part VIII's difference always with its subscripts, and the Conventions say so.
  - *Family letters.* β is Part I's Hamel projection: rename the basic readings β₁, β₂ and the axis
    functions β^γ_i (Part VIII's design decides the latter). φ is Part I's phase: the ring homomorphism
    φ: K → ℂ takes the letter SimultaneousTranslatedFlags' and PointInsertionForFlagsPartVI's designs
    give it. κ is Part I's chart: write κ_i = |I|·L_i² + 1 with Part VIII's letter (c_i in its filing).
    ε is Part I's sign function: rename the sign ε of 1.1(g) and the index ε ∈ {1, 2} of 3.5(a). ρ is
    Part I's radicand and Part II's ρ_w: rename the roots ρ_i of a pool. T is theta data: rename the
    family T(c, h, x, 𝒰). C is the base constant, N the full level, D = d^(256+ℓ), 𝔅 the bad primes,
    J the job, k its level, d = ℓ^k, p a prime: rename the numerical parameters N, D, B, the index set J
    of 1.1, the exponent k and the families k: I → ℕ, the families d of 1.1, 3.5(c), 4.7, and the
    exponents p, p: I → ℕ; c = λ^p in the route of 2.3 clashes with the colouring c. The letter λ
    (the filing's for the Lean's ℓ) is not the prime ℓ of the environment; keep the filing's sentence.
    W is used for the span of 1.1(d) and for W(λ, N, p; s): rename one. f is the constant of
    SimultaneousTranslatedFlags 1.7(a) and the letters f: A → (X → K) of 1.2(e): rename the letters.
  - *Words with other meanings.* Each gets one Conventions sentence: *word* (the Lean's name for a
    subproduct; EllipticCurveEnvironmentsPartVII 1.1(a) has words of a palette); *pool* (here a colouring
    with roots and rates; EllipticCurveEnvironmentsPartVII 2.2(a) has pools of a point); *bank*,
    *document*, *reserve* (not the wallet bank of SimultaneousFeasibilityOfPrices, the bank of an arena
    of ActivationOfProjectedProducts, or ArithmeticTensorProductFormula's banks); *key*, *sweep*
    (Spectral/Keys; not the keys of EllipticCurveEnvironmentsPartVII 4.4(e), from Freeze/Keys); *stock*
    (not the stocked families of PointInsertionForFlagsPartVI 1.2 or box stock); *share*, *weight*,
    *query*, *line*, *test* (SimultaneousTranslatedFlags 1.5(a)), *colour* and *coloured ratio*
    (PointInsertionForFlagsPartVI 2.6).
- **C6, direction of supply and the family overview.**
  - Suppliers come earlier in the merge order: Parts I and II, Part VIII, SimultaneousTranslatedFlags
    and PointInsertionForFlagsPartVI. ORDER.txt lists Part I (93) and Part II (173) and none of the
    other three: the design job places this part after all three. None of the suppliers cites this part
    except as a consumer (STF and PIF VI briefs) or to say it is outside them (Part VIII's filing):
    there is no cycle.
  - No Needs line names a consumer or a later part. The filed Scope's family overview (headlines of
    Parts I–V, "proved in Part V §3(d)", "the roadmap has eight parts") becomes prose without § ids and
    without a count of parts, as in Parts IV, V and VII.
- **C7, statuses.** As filed: every section "definitions", every lettered clause T1 (2.3(b), 2.4(b)–(d),
  3.5(b), (c), (e), (g), (h), 3.6(b), (c), 4.7(a), (c), (d) and the laws of 1.1, 1.2, 3.6(a)). G1–G4: T1,
  argued here (they have no counterpart in the collection's Lean); the Statuses paragraph names them as
  the exceptions to "in the files the Locators lines name". The closing section has no status.
- **C8, the Lean's bookkeeping is not mathematics.** The filing records the Lean's universes (lowest
  universe in Pattern, Shares, DewBank, Keys, Bank, Mist, Sale), its decidable equality on I (3.5(e)),
  and its encoding of subsets as predicates. The README states every statement for sets of any size,
  with no decidability hypothesis, and records these points once in the Locators conventions. Its
  finiteness words stay as filed ("finite with an enumeration", "finite", or no condition), since they
  are mathematics.
- **C9, the acceptance test (`Suggested.lean`).**
  - *Statable at the pins, Mathlib alone:* G2 (the main theorem of the file); 1.2(a) with G4 (the
    equivalence); 1.2(b), (c) (bit_B, lim, sh and their laws); 1.1(b), (f), (g) (subproducts over the
    support, w(s ∩ r), truncated subproducts and the splitting identity, for functions into a field);
    1.1(c) over any field (G1).
  - *Statable with SimultaneousTranslatedFlags' ⊑ and "read with" (its 1.2(b), 1.9(a), over any field by
    its G1):* 1.1(e) and the headline 4.7(c), both in the G1 form and 1.1(e) with G3. Import the two
    predicates from SimultaneousTranslatedFlags' `Suggested` module if it is on main when the design
    writes; if it is not, define them in `Suggested.lean` as simple definitions (a few lines each), each
    docstring naming SimultaneousTranslatedFlags 1.2(b) or 1.9(a) as the owner, and define nothing else
    of that roadmap.
  - *Not statable at the pins:* 2.3, 2.4, 3.5, 3.6 (the headlines 2.4(d), 3.5(c), (h), 3.6(b), (c)).
    They need environments, jobs, tests and pencils of theta data, coloured ratios and Part VIII's Gram
    matrices and axis pairs; Part I's `Suggested` module at #9292 stops at `ThetaBase`, and none of the
    other three suppliers is on main. The module docstring names them and says why.
  - No sorry'd data and no `set_option` (DewBank's `set_option` line is not copied). Import the Mathlib
    modules used, not all of Mathlib. Lean names must not collide with a Mathlib, Tau Ceti or supplier
    name (Mathlib has `Nat.bit`; the collection's names bit, word, share, stock and Pool are not to be
    reused as they stand).

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §), with the locators of
C3. E is an environment and J a job of E (Part I 4.13(c)) with field K, ι: K → ℂ, d = ℓ^k and grid
𝔾 = G_d; letters are the filing's, to be renamed under C5.

**Layer 1 (filed §§1–2).**

- **1.1.** Colourings c: X → C, families a: I → (X → K), d: J → (X → K), φ: K → ℂ a ring homomorphism.
  - (a) Gluing: C finite and p_γ*U ⊑ p_γ*V for every γ give U ⊑ V·c*F(C). (Below.by_color.)
  - (b) a^s, Sub(a) and the laws a^∅ = 1, a^{i} = a_i, a^(s∪{i}) = a_i·a^s (I finite, i ∉ s). (word,
    word_none, word_one, word_insert.)
  - (c) cell as a span indexed by the propositions; span_φ(Sub(a)) = ∏_i cell(φ∘a_i) for I finite with
    an enumeration; 1 ∈ span_φ(Sub(a)). (cells_prop, sheets_word, one_mem_sheets_word.)
  - (d) Definition: a is read from d along c. (Pays.)
  - (e) Fibrewise criterion: X, C finite, I, J finite with enumerations, and on every fibre
    ∏_i cell(φ∘a_i∘p_γ) ⊑ ∏_j cell(φ∘d_j∘p_γ) give "a is read from d along c". (Pays.by_color.)
  - (f) w(s ∩ r), Sub_𝒰, T(c, h, x, 𝒰), 𝒰[w, s; n], 𝒰_(i), 𝒰^(i) with the additive laws. (accent,
    accent_empty, accent_next, stamp, score, slice, through, away.)
  - (g) The splitting identity along one position. (stamp_swap, with the private word_swap.)
  - (h) G1; (i) G3. T1.
- **1.2.**
  - (a) If w: ℕ → ℕ has no jumps (w_i ≤ S_i + 1), every a ≤ S_n is Σ_(i∈r) w_i for some r ⊆ {0, …, n − 1}.
    (Runs, Runs.split.)
  - (b) bit_B(j) = 2^min(j, B), lim(B, D); bit_B has no jumps; e·2^B ≤ lim(B, B + e). (bit, limit,
    bit_runs, limit_high.)
  - (c) sh(d, j); Σ_(j<n) sh(d, j) = min(d, 2^n − 1); sh(d, ·) has no jumps; every a ≤ d < 2^n is a sum of
    shares below n. (share, sum_share, share_runs, split_share.)
  - (d) Γ_φ(u)^d ≤ span_φ(monomials of total degree ≤ d), I finite with an enumeration. (grade, the
    private grade_shares; G2 is the general form.)
  - (e) Stocks St(u, f; B, D), weights ω_B and 𝒲(B, d). (Shelves, stock, weight, permit.)
  - (f) (∏_a cell(φ∘f_a))·Γ_φ(u)^d ≤ span_φ(Sub_(𝒲(B,d))(St(u, f; B, D))) for A, I finite with
    enumerations and d ≤ lim(B, D). (sheets_stock.)
  - (g) G2; (h) G4; (i) G1. T1.

**Layer 2 (filed §§3–4).**

- **2.3.** (a) g_p(s), F(λ, N), the dilated readings and W(λ, N, p; s) with its displayed product formula
  (Flat, last, key, sweep, sweep_eq). (b) For X finite, λ ≥ 1, p ≤ N and d ≤ (k + 1)·2(λ^p)²:
  R(d, z; s̃) ⊑ W(λ, N, p; s)·cell(ι∘g_p(s))^k for every z (keys_cover, through the private Full,
  Full.mono, Full.next, Full.repeated, full_sweep; Full.next applies Part II 1.5 with degrees
  2λ^(2p) < d′). T1.
- **2.4.** (a) δ∘s, Res, Doc_m, Base, h^(k,l) (Slots, dew, reserve, documents, base, cable, split). (b) The
  base bound (base_le). (c) Draws give readings with denominators Doc_m and numerators Doc_n
  (withdraw). **(d) Headline, a bank reads coloured ratios.** Let X be finite, C any set, c: X → C,
  s₁, s₂: X → 𝔾, u: X → K, and λ, N, B, D, d, e, m, n, k, l, p₁, p₂ ∈ ℕ. If u is a coloured ratio of type
  (d, e, m, n) for (c, s₁, s₂) (PointInsertionForFlagsPartVI 2.6, Definition (2)), λ ≥ 1, p₁, p₂ ≤ N,
  d ≤ (k + 1)·2(λ^(p₁))², e ≤ (l + 1)·2(λ^(p₂))² and m, n ≤ lim(B, D), then the one-member family u is
  read, for ι (SimultaneousTranslatedFlags 1.9(a)), with denominators Doc_m(c, h^(k,l); λ, N, B, D; p, s)
  and numerators Doc_n(c, h^(k,l); λ, N, B, D; p, s), where h^(k,l) is the family g₁^i·g₂^j (i ≤ k,
  j ≤ l) with g_r = β₂∘(λ^(p_r)·s_r). (redeem.) T1.

**Layer 3 (filed §§5–6).** A pool on J over X: a colouring c: X → C, roots ρ_i: X → 𝔾 (i ∈ I) and rates.

- **3.5.** (a) Queries, reverses, pools, ρ[v], line(u), lines(a), axis queries, Ax(k), x^γ, α^γ, β^γ
  (Query, Query.reverse, Pool, rod, line, lines, peg, pairs, Fiber, read, bases, coords). (b) The
  fibre readings (peg_rod, pr_pair, reads, tests, basis, cells_pairs). **(c) Headline, comparison.** Let
  I be finite with an enumeration, C and X finite, A and B finite with enumerations, L: I → ℕ, and a, d
  families of queries indexed by A and B. If for every colour γ, |G(vec_d(γ))_(ij) − G(vec_a(γ))_(ij)| ≤
  L_i·L_j for all i, j and |vec_(d_z)(γ)_i| ≤ L_i for all z, i, then lines(a) is read from
  lines(d ⊔ Ax(κ)) along c, for ι, with κ_i = |I|·L_i² + 1; nothing is asked of the vectors of a.
  (compare.) (d) a^± (double). (e) The diagonal form (circuit). (f) Fl_v (flaw). (g) The fibre bound
  (below_flaw, with the private clear). **(h) Headline.** For I finite with an enumeration, C and X
  finite, L: I → ℕ and v: C → ℤ^I with |v(γ)_i| + 1 ≤ L_i for all γ, i, the one-member family Fl_v is read
  from lines(Ax(κ)) along c, for ι. (pays_flaw.) (i) G3. T1.
- **3.6.** (a) Gℝ_a and its laws (mass, mass_cast, Pool.mass_double, Pool.mass_pairs). **(b) Headline,
  doubling a query.** For I finite with an enumeration, C and X finite, L: I → ℕ and a query u with
  |vec_u(γ)_i| ≤ L_i, some family a indexed by ({0, 1} ⊔ (I × I × R₁₀)) × {+, −} has (1)–(6) as filed,
  with P_i = 4·|I|·L_i² (Pool.doubledCircuit). **(c) Headline, powers of δ at a combination.** For I finite
  with an enumeration, X and C finite, v: C → ℤ^I, L, λ, N, B, D, m and p: I → ℕ with λ ≥ 1, p_i ≤ N,
  |v(γ)_i| + 1 ≤ L_i, 4·κ_i·m ≤ 2(λ^(p_i))² and m ≤ lim(B, D): (δ∘ρ[v])^m is read, for ι, with denominators
  Doc_0(c, 1; λ, N, B, D; p, ρ) and numerators Doc_m(c, 1; λ, N, B, D; p, ρ) (mist, through the private
  pair, pair_swept, prices, below, drop_draw, drop_pow). (d) G3. T1.

**Layer 4 (filed §7).**

- **4.7.** (a) For A, B finite with enumerations: a is read from d along c iff ∏ cell(φ∘a_i) ⊑
  (∏ cell(φ∘d_j))·span_φ(χ_x : x ∈ X) (pays_iff). (b) Rec(a, t), d^(k), Sh_n(k, d), Win(c, y) (rolled, stack,
  keys, window). **(c) Headline.** Let A and I be finite with enumerations, X and C any sets,
  k: I → ℕ, a: A → (X → K), d: I → (X → K), t: A → ℕ and n ∈ ℕ. If a is read from d^(k) along c,
  a_i(x) + t_i ≠ 0 for all i, x, and k_i < 2^n for every i, then Rec(a, t) is read, for φ, with
  denominators and numerators both Win(c, Sh_n(k, d)) (sale, with the private cell_shift, rolled_below,
  share_keys, window_sheets). (d) Merging (pays_merge). (e) G1. T1.

**General statements (principle 3; final targets beside the filed ones).**

- **G1, spaces over any field (1.1(h), 1.2(i), 4.7(e)).** Let F be any field. Then 1.1(a), (c)–(e),
  1.2(f) and 4.7(a)–(d) hold verbatim with functions X → F in place of X → ℂ, spaces, cells, ⊑ and
  readings over F (SimultaneousTranslatedFlags 1.2(f), 1.9(d)), and φ: K → F any ring homomorphism
  (1.2(d) over F is G2). *Route:* the filed routes, which use of ℂ only that it is a field: products of
  nowhere-zero functions are nowhere zero; φ(0) = 0, φ(1) = 1 and φ is injective, K being a field (the
  only use of injectivity is Step 1 of 4.7(c)); SimultaneousTranslatedFlags 1.2(f), 1.9(d) in place of
  its 1.2, 1.9; PointInsertionForFlagsPartVI 2.4(e), (f) over F (A1). The filed clauses are the case
  F = ℂ. *Why:* the subproducts, readings along colourings and share powers are linear algebra of
  functions on a set with values in a field; SimultaneousTranslatedFlags already states its spaces
  and readings at this generality, and this part's statements are their direct continuation.
- **G2, powers of a span of 1 and a family (1.2(g)).** For a commutative semiring R, a commutative
  R-algebra A, any index set I, a family u: I → A and d ∈ ℕ,
  (span_R({1} ∪ {u_i : i ∈ I}))^d = span_R{∏_i u_i^(r_i) : r: I → ℕ finitely supported, Σ_i r_i ≤ d}.
  *Route:* the filed route of 1.2(d) with equalities throughout: span_R({1} ∪ {u_i}) is the image of
  the polynomials of total degree ≤ 1 under evaluation at u (Tau Ceti
  `MvPolynomial.map_aeval_restrictTotalDegree_eq_span` at m = 1); the image of a power is the power of
  the image (Mathlib `Submodule.mapHom`); the exponents of total degree ≤ d are exactly the d-fold sums
  of exponents of total degree ≤ 1 (a vector of sum e ≤ d is a sum of e basis vectors and d − e zeros),
  so the d-th power of the degree-≤-1 polynomials is the space of degree ≤ d (Tau Ceti
  `MvPolynomial.restrictTotalDegree_eq_restrictSupport`, Mathlib `MvPolynomial.restrictSupport_nsmul`);
  evaluate again with the Tau Ceti span law at m = d.
  Equivalently, Mathlib `Submodule.span_pow` and the same identity of sets of products. The filed
  1.2(d) is the case R = ℂ, A the functions X → ℂ, u_i replaced by φ∘u_i and I finite, with ≤ and
  φ∘∏_i u_i^(r_i) = ∏_i (φ∘u_i)^(r_i). The filed instances "one or two functions"
  (SimultaneousTranslatedFlags 1.2(e), PointInsertionForFlagsPartVI 2.4(f)) are the cases #I ≤ 2.
  Neither pinned library states it (searched; report). The main theorem of `Suggested.lean`.
- **G3, finitely many colours are not needed (1.1(i), 3.5(i), 3.6(d)).** 1.1(a) holds whenever c(X) is
  finite, in particular when X is finite and C is any set; and 1.1(e), 3.5(c), (e), (h), 3.6(b), (c) hold
  with C any set (X finite as filed). *Route:* in 1.1(a) the gluing sum runs over the finite set c(X)
  (fibres over other colours are empty, their hypotheses vacuous, and 1_γ∘c ∈ c*F(C) for every γ);
  1.1(e) uses 1.1(a) and PointInsertionForFlagsPartVI 2.4(e), which needs X finite only; 3.5(c), (e),
  (h) and 3.6(b), (c) reach C only through 1.1(a), (e). The Lean's finiteness of C (Words
  Pays.by_color, Pool, Mist) is used nowhere else; 2.4(d) and 4.7 already ask nothing of C.
- **G4, the converse of 1.2(a) (1.2(h)).** If w: ℕ → ℕ is such that for every n every natural a ≤ S_n is
  Σ_(i∈r) w_i for some r ⊆ {0, …, n − 1}, then w has no jumps; with 1.2(a), the two conditions are
  equivalent. *Route:* if w_n > S_n + 1, then a = S_n + 1 ≤ S_(n+1), and a set of positions below n + 1
  has sum ≥ w_n > a if it contains n and ≤ S_n < a if not. *Check:* w = (1, 3, …) has a jump at 1, and 2
  ≤ S_2 = 4 is no sum of {1, 3}.

**Closing subsection (filed "What the manuscript states").** The five comparisons with OAI26BSD listed
in C3, one line each, in the design's own words, with the filed point of each kept: subproducts take a
position at most once and capped powers reach every exponent where the manuscript uses binary expansion;
2.4(d) has one denominator without zero and no degree, coefficient or catalyst bound where the manuscript
has a polynomial presentation; 1.1(g) splits a truncated subproduct where the manuscript eliminates by
differentiation; the coloured ratios of 2.4(d) are drawn from evaluation images where the manuscript
divides two sections of one line bundle; 3.5(a), (c) and 3.6(a) form combinations and compare integral
Gram matrices where the manuscript states a quadratic law and expands coefficients in signed binary.
No statement of the manuscript is a route input.

## Suppliers

On main or in roadmap pull requests:

- **EllipticCurveEnvironments** (Part I, roadmap PR #9292, ORDER.txt line 93): 1.1 and its Conventions
  (T², [z], lifts), 2.5 (theta data, ζ, S(d, z)), 2.6(b) (x ↦ f(nx) ∈ S(n²d, nz)), 4.13(c) (environments,
  jobs, b_J, K, ι), 4.13(d) (b_J ∉ main).
- Mathlib: `Set.mulIndicator`, `Set.indicator`, `finprod`, `finsum`, `finprod_mem_def`,
  `finprod_mem_empty`, `finprod_mem_singleton`, `finprod_mem_insert'`, `finprod_eq_prod_of_fintype`,
  `Submodule.span_mul_span`, `Submodule.prod_span`, `Submodule.mapHom`, `Submodule.span_pow`,
  `Finset.prod_pow_eq_pow_sum`, `Matrix.diagonal`, `MvPolynomial.restrictTotalDegree`,
  `MvPolynomial.restrictSupport_mono`, `MvPolynomial.restrictSupport_nsmul`; comparisons
  `Finset.subsetSum`, `Finset.mem_subsetSum_iff`, `Nat.bitIndices`, `Nat.sum_map_two_pow_bitIndices`.
  Tau Ceti: `TauCeti.finsum_indicator_of_mem` (the additive form of `TauCeti.finprod_mulIndicator_of_mem`),
  `MvPolynomial.map_aeval_restrictTotalDegree_eq_span`. All found at the pins, at the files the filing
  gives (report).

On the board (they must precede this part; ids per C2):

- **EllipticCurveEnvironmentsPartII** (accepted design, ORDER.txt line 173): 1.5, the pencil trick (2.3).
- **EllipticCurveEnvironmentsPartVIII** (target #46817, claimed, no file): Conventions (ℤ^I, e_i, diag,
  ⟨v, x⟩), 1.1(a), 2.4(f) (Gram matrices, v_(ji)² ≤ G(v)_(ii)), 2.4(g)–(h) (R₁₀, P_i, packing), 2.5(b)
  (c_i = κ_i), 2.5(d)–(e) (axis pairs, families of tests), 2.5(f)–(g) (the comparison and its diagonal
  form), 2.6(a)–(b) (Δ_(v,b) and its cell bound). All checked against its filing (report).
- **SimultaneousTranslatedFlags** (Part I; design #47923, blocked): 1.1, 1.2(a)–(e) and G1 1.2(f), 1.3(a),
  (f), 1.4(a), (b), (d), (f), 1.5(a), (c), (f), 1.7(a), 1.9(a), (b) and G1 1.9(d); 1.9(c) for comparison.
- **PointInsertionForFlagsPartVI** (design #48004, blocked): 2.4, Definitions (1), (2), (a)–(f); 2.6,
  Definitions (1), (2), (a); 2.6(f) for comparison; A1 below.

**Addition A1, to PointInsertionForFlagsPartVI 2.4, as a new last clause (g)** (for G1).

- *Statement.* Let F be any field. (e) holds with F in place of ℂ: for a set K with elements 0 and 1, a
  map φ: K → F with φ(0) = 0 and φ(1) = 1, X finite and c: X → C, the pullback c*F_F(C) of all functions
  C → F lies in span_F(φ∘χ_x : x ∈ X). (f) holds with F in place of ℂ, for a ring homomorphism φ from a
  field K to F, with SimultaneousTranslatedFlags 1.2(f) in place of its 1.2(d), (e).
- *Route.* The filed routes of 2.4(e), (f), which use of ℂ only that it is a field.
- *Why there.* 2.4(e), (f) own the fibre-indicator cover and the products and powers of φ-spans; G1
  needs them over F, and SimultaneousTranslatedFlags 1.2(f) already states the spaces over every field.
  No library or roadmap states them over a general field (searched; report).
- *Fallback.* If PointInsertionForFlagsPartVI's design does not adopt A1, G1's route argues the two
  facts in its own steps, citing 2.4(e), (f) for the case F = ℂ.

No other addition: the filing asks for none ("It adds no statement to another roadmap"), and every
supplier clause the filed routes use is stated where C2 points, read at the supplier's text.

## Consumers

- No open target or design cites this part by section (searched; report).
- The filing names the collection's proofs on zeros and on ranks (ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing; not filed) as the importers of these files, through internal transfers of the
  six headlines. Named only.
- Not consumers: SimultaneousTranslatedFlags and PointInsertionForFlagsPartVI (suppliers that list this
  part as their consumer); EllipticCurveEnvironmentsPartVIII (a supplier that names this part's material
  as outside it); EllipticCurveEnvironmentsPartVII, whose brief names this part in its family table only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI
  Math Release preprint, December 19, 2026 edition, from the authors' repository openai/math at commit
  25d68c0 (Apache-2.0; licence class author-page, certified; recorded in
  `packages/EllipticCurveEnvironmentsPartIX/sources.toml`). Machine-written and not refereed; comparison
  only, at the locators of C3. Printed page numbers equal page positions (running heads read).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits/Spectral:
  the ten restated files, read at commit 25d68c0 through the sources service. None contains sorry, admit,
  an axiom or native_decide; none carries a copyright line; their direct imports outside the list are
  exactly Spectral/Stacks, Color, Basic, Drop and Exterior/Eta, which the suppliers restate. Same
  licence and status; read as text, nothing built. Cite by path and declaration name (C3).
- Mathlib and Tau Ceti at the pins, by declaration name.
- No book or paper beyond these is cited, and none is needed: the routes are written in the filing and
  checked here, and the general statements G1–G4 are argued here. No missing text;
  `needs-references.toml` is not written.

## Risks

- **R1, three suppliers without a merge-order line.** SimultaneousTranslatedFlags and
  PointInsertionForFlagsPartVI are blocked designs, and EllipticCurveEnvironmentsPartVIII is a claimed
  target with no triage file. This part cannot be placed until they are, and section checks will report
  their ids as UNRESOLVED until each has a content PR: sequencing, not a defect. Use one citation form per
  supplier (signed once it has a PR, bare while board-only), never both.
- **R2, Part VIII's ids are not fixed.** C2 assumes the family's pattern (filed §n → L.n). If its triage
  or design renumbers, the Needs lines of 3.5 and 3.6 follow.
- **R3, the suppliers' renames.** SimultaneousTranslatedFlags renames δ(P), "multiplier" and b; Part VIII
  writes Δ_(v,b); 3.5(f)–(g) use both values (C5). A README that copies the filed letters contradicts its
  suppliers' Conventions.
- **R4, the acceptance test.** Only G2, G4, 1.2(a)–(c), 1.1(b), (c), (f), (g) are statable with Mathlib
  alone, and 1.1(e), 4.7(c) with the two predicates of SimultaneousTranslatedFlags (C9). The five job-level
  headlines need carriers that neither library has and whose roadmaps are not on main; the module
  docstring says so.
- **R5, A1.** If PointInsertionForFlagsPartVI's design declines A1, G1 carries its fallback route.
- **R6, unrefereed sources.** M1 and the Lean library are machine-written and unrefereed, and nothing was
  built. The routes are written out in the filing and were re-derived clause by clause (report), so the
  roadmap does not rest on the sources' correctness; M1 serves only the comparison.
