Verdict: part-ii
Name: LiftedTorsionGridInterpolationPartIII
Base: LiftedTorsionGridInterpolation
Owner: none

# Lifted torsion grid interpolation, Part III: cluster functions and local pairs at a test datum, approximation in number fields with an archimedean cost, the global pair and the bottle, prepared functions, and the Frobenius order on the grid

Filed as board issue #46830. The filed text (`packages/LiftedTorsionGridInterpolationPartIII/filed.md`) is
the specification: six sections of statements, each restating declarations of nine files of the
collection's formal library, and a seventh that compares them with the manuscript. The design reads all
of it. This brief records the verdict and binds the design to the conventions C1–C10 and the general
statements G1–G4 below. The report
(`packages/LiftedTorsionGridInterpolationPartIII/reports/TARGET-LiftedTorsionGridInterpolationPartIII.md`)
records the searches, the check of every filed locator, and the spot checks of the filed routes. No filed
statement was found false as written.

## Scope

**The family.** Each part of LiftedTorsionGridInterpolation is filed as its own target. Part I opens the
family (`design`); Parts II and III are `part-ii` of it, as in the EllipticCurveEnvironments family.

| Part | Roadmap | Board state (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | LiftedTorsionGridInterpolation | DESIGN #47867, blocked; brief `packages/LiftedTorsionGridInterpolation/target.md` | 1.1–1.8, 2.9–2.16 |
| II | LiftedTorsionGridInterpolationPartII | DESIGN #47878, blocked; brief `packages/LiftedTorsionGridInterpolationPartII/target.md` | 1.1–1.5, 2.6–2.12, 3.13–3.15 |
| III | this roadmap | target #46830 | 1.1, 1.2, 2.3–2.5, 3.6 (C1) |

**Why `part-ii`.** Part III continues Part II in the same direction and starts where it stops. Part II
proves that the sheet of a test datum is clean and full, builds the local analysis on it, and takes
Frobenius data (its 3.13(a)) as hypotheses. Part III turns that local analysis into global statements
over the field of a job, constructs Frobenius data at every test datum, and makes the order of a test
prime act on the grid. Its objects are new (consolidation below), so it is not a duplicate.

**What this part owns** (filed § → id by C1).

1. *Layer 1, local pairs at a test datum and approximation in number fields.* These two sections are
   independent of each other; the global pair needs both.
   - 1.1 (filed §1): the cluster family Cl(d, e, k) on G × G with its count (≤ D^20) and costs (clear at
     level T(k) = (4 + k)k₀⁴, covered by T(k)·reserve); mixes and presses; leaves, baskets bunch_d,
     kernels and barrels at a test datum with their spans (b)(i)–(iii); **(c) harvest**; (d) separated
     roots of unity and selection (Part I 1.7 over S); **(e) crease**.
   - 1.2 (filed §2): (a) embeddings over distinct primes have distinct absolute values; (b), (c)
     approximation at the embeddings over p with archimedean cost A + d·log p (integral elements and
     integral matrices with a row-height bound); (d) fee and err; **(e) hits**.
2. *Layer 2, global interpolation over a test prime.* Needs Layer 1.
   - 2.3 (filed §3): labor, pallet and paged elements; (b) lifting a press; (c) choice by place;
     (d) prepared functions and local pairs; (e) the local pair; **(f) the global pair (headline)**.
   - 2.4 (filed §4): the served function, the coloured-ratio laws (a)–(d), (e) vessels, **(f) the bottle
     (headline)**.
   - 2.5 (filed §5): the three families of prepared functions to which the bottle applies: basic tests
     ((a), **(b) probe**), the shifted ζ-value ((c), **(d) tilt**), K-wraps ((e), **(f) pair**).
3. *Layer 3, the Frobenius order on the grid* (filed §6, id 3.6). It needs no section of Layers 1–2,
   only suppliers: (a) the strict Hasse inequality at p ∉ 𝔅; (b) τ_p, O_p, strain_i, grow_i, bud_i;
   (c) frob(here(v)) is a Frobenius at v; **(d) Frobenius data at every test datum (headline)**;
   (e) the action and the adjunction at a test datum; **(f) the order on the grid (headline)**.
4. *Relation to the manuscript* (filed §7): a closing section, not a `### k.n` target (C9).

**Boundaries.**

- *Cited, never restated:* Part I's values, filtrations, Fr, packs, hardening (1.1, 1.2), spans and
  Through (1.4), pull-backs (1.5), elimination (1.7), the quadratic order (1.8), sheets, mildness,
  keys, crystal filtrations, tiles, stones and effects (2.9–2.16); Part II's test data and the two
  classes (1.1), spans U (2.8(a)), Frobenius to depth 16 (2.9(a)), wraps (2.12), Frobenius data, the
  action and the adjunction (3.13), effects of the order (3.14(d)) and the join (3.15(e)).
- *Not here, the Frobenius element and its relation.* EllipticCurveEnvironmentsPartVI 2.2 owns the
  action of a Frobenius element on the torsion grid (congruence, reduction, the characteristic
  relation 2.2(e), polynomial Frobenius 2.2(f)); 3.6(d) only assembles Part II's structure from it.
  EllipticCurves §1.12 and Layers 2–3 and the Tau Ceti library own the classical theory over finite
  fields; they stay comparisons, except the Hasse bound, which 3.6(a) and G2 apply.
- *Not here, adelic approximation in general.* EllipticCurveTorsorPointsPartII 1.1(c) (board design
  #43349, blocked) plans approximation at finitely many primes with targets in the completions and
  cost adelicCost K + Σ n_p·log p. Filed §2(b) is its case S = {p}, n_p = d, with targets in K and the
  integrality step added; the hits of 1.2(e) carry an archimedean centre, which that statement does not
  have. 1.2 restates the collection's own declarations (Pas/CRT, Crystal/Recess) with the filed routes
  through LocalDifferentsThroughEmbeddings 3.8, and names ECTP II 1.1(c) in a Compare line only.
- *The same words on the internal master grid* (strain, grow, bud, gust, frob) are
  FrobeniusShearsOnGridsPartIV's (Crystal/Breeze), which transfers 3.6(a), (b) to that grid.

**Consolidation.** I compared the target by object with every open target and design on the board,
with main, the open roadmap pull requests, and the pinned libraries (report). No other filing or roadmap
restates Crystal/Stave, Bunch, Crease, Recess, Vintage, Bottle, BottleUses, Forecast or Pas/CRT
(`roadmaps grep` finds none of these paths on main or in any open pull request; among open board issues
only #46830 names them, and #47125 names Crystal/Forecast as "not restated here"). The board's other
parts of the family own Part I's and Part II's objects. PointInsertionForFlagsPartVI restates
Spectral/Color and Coupons (coloured ratios), which 2.4 only cites. No merge, and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Filed § is the minor id and the layer the major id, as in the family: §1 → 1.1, §2 → 1.2,
    §3 → 2.3, §4 → 2.4, §5 → 2.5, §6 → 3.6; §7 is the section "Relation to the manuscript".
  - Clause letters and roman subclauses stay as filed: 1.1(a)(i)–(ii), 1.1(b)(i)–(iii), 1.1(d)(i)–(iii),
    2.5(e)(i)–(iii). FrobeniusShearsOnGridsPartIV cites §6(a), (b), so 3.6(a), (b) keep their letters and
    contents.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: 1.1(f) (G4); 1.2(f), 2.3(g), 2.4(g), 2.5(g), 3.6(h) (G1); 3.6(g) (G2); 3.6(i) (G3).
  - The Conventions say once that "§n(x)" in the family's filings is clause (x) of the section whose
    minor id is n, and carry the table of the supplier ids below.
- **C2, supplier ids.** Translate every filed citation once, to the ids of the supplier's README,
  design or brief:

  | Supplier | Where it stands | Filed citation → id |
  | --- | --- | --- |
  | LiftedTorsionGridInterpolation (Part I) | DESIGN #47867 (brief) | §1(b) → 1.1(b); §2(c), (d) → 1.2(c), (d); §4(a), (b) → 1.4(a), (b); §5(b), (c) → 1.5(b), (c); §7 → 1.7; §8 → 1.8; §9(a)–(c) → 2.9(a)–(c); §10(f) → 2.10(f); §11(e) → 2.11(e); §13(a), (c)(iii) → 2.13(a), (c)(iii); §14(d) → 2.14(d); §15 → 2.15; §16(c)(ii), (iii) → 2.16(c)(ii), (iii) |
  | LiftedTorsionGridInterpolationPartII | DESIGN #47878 (brief) | §1(a)–(d) → 1.1(a)–(d); §8(a) → 2.8(a); §9(a) → 2.9(a); §12(a)–(c) → 2.12(a)–(c); §13(a), (b), (d) → 3.13(a), (b), (d); §14(d) → 3.14(d); §15(e) → 3.15(e); §16 → its "Relation to the manuscript"; G3 uses 3.13(e) |
  | EllipticCurveEnvironments | PR #9292, ORDER 93 | §1(b) → 1.1(b); §3(c) and Remark → 1.3(c); §6(b) → 2.6(b); §11(b) → 4.11(b); §12 → 4.12; §13(b)–(d) → 4.13(b)–(d) |
  | EllipticCurveEnvironmentsPartII | accepted board design, ORDER 173 | §7(a) → 2.7(a); §14(d) → 4.14(d); G3 uses 3.11(d) |
  | EllipticCurveEnvironmentsPartIII | accepted board design, ORDER 639 | §5 → 2.5; §6 → 2.6 |
  | EllipticCurveEnvironmentsPartVI | DESIGN #47825 (brief) | §1(a)–(c) → 1.1(a)–(c); §2(a)–(f) → 2.2(a)–(f); §3(a)–(c) → 3.3(a)–(c); G3 uses 2.2(c) and 2.2(i) |
  | LocalDifferentsThroughEmbeddings | PR #9539, ORDER 638 | §5(d) → 3.5(d); §7(b) → 3.7(b), with 3.7(c) for "covers"; §8(a), (b), Remark → 3.8(a), (b) (statements 1 and 4), Remark; G1 uses 3.8(g), the remark of G1 3.8(f) |
  | PressureLawsAndTaggedPacketsPartIII | PR #8415, ORDER 560 | Notation → Conventions, *Frobenius elements*; §6(a) → 3.6(a) |
  | RestrictionSpacesOfStations | PR #9131, ORDER 625 | §1, §1(a) → 1.1, 1.1(a) (rowHt; integral matrices 1.1(b)) |
  | SimultaneousTranslatedFlags | DESIGN #47923 (brief) | §2(a), (c) → 1.2(a), (c); §4(a) → 1.4(a); §5(a), (c), (d), (f) → 1.5(a), (c), (d), (f); §6(c) → 1.6(c); §7(a), (d), (e), (g) → 1.7(a), (d), (e), (g) |
  | SimultaneousVerticalRestriction | DESIGN #47932 (brief) | §7, Definitions (1)–(3), (5), and §7(a) → 2.7, Definitions (1)–(3), (5), and 2.7(a) |
  | PointInsertionForFlagsPartVI | DESIGN #48004 (brief) | §4, Definition (1) → 2.4, Definition (1); §6, Definitions (1), (2) → 2.6, Definitions (1), (2) |

  Signed citations for the suppliers with a content PR; the bare form `Name id` on the lines of needs for
  the board-only ones (Part I, Part II, EllipticCurveEnvironmentsPartII, III, VI, SimultaneousTranslatedFlags,
  SimultaneousVerticalRestriction, PointInsertionForFlagsPartVI) until they reach a PR, as Part II's brief
  does. If a supplier's design renumbers, follow it.
- **C3, citations of the sources.**
  - The manuscript is OAI26BSD (the filing's M1), cited by printed number and page (all checked,
    report): §4.10 and §4.10.1, p. 272; Definition 4.112, p. 273; Theorem 4.113, Example 4.114 and
    §4.10.2, p. 274, the proof of Theorem 4.113 pp. 274–279; §4.10.3 and Definition 4.115, p. 276;
    Definition 4.116, p. 277; Theorem 4.121, p. 286, its proof pp. 287–298, Hasse's bound used on
    p. 287; bibliography entry [23]. It serves only the closing section.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/RankCircuits at commit 25d68c0), cited by path
    and declaration name, never by line. Every filed "File.lean:N" becomes the declaration named beside
    it. All filed line locators were checked against the files (report); every one names the declaration
    the filing says. RC and C are the filing's abbreviations; a Locators line may use them if the
    Conventions define them.
- **C4, the class of place data.** Keep "given the class" exactly where the filing has it: 1.2(b), (c)
  and the first statement of (e); 2.3(b), (f); 2.4(f); 2.5(c), (d); 3.6(c)–(f). It is
  LocalDifferentsThroughEmbeddings 3.8(b) as a hypothesis, which is how the Lean's declarations take it
  and how consumers will cite it. LocalDifferentsThroughEmbeddings 3.8(g) proves the class, so each of
  these statements also holds outright (G1), as a new last clause. Note in 2.5(c) that its route uses no
  item of the class (the filing says so).
- **C5, statuses.** T1 as filed. 3.6(d)–(f) also rest on EllipticCurveEnvironmentsPartVI 2.2(a), T2 in
  its filing; its brief may make it T1 through Tau Ceti `TauCeti.Isogeny.xRatFunc`, and this part's
  statuses follow whatever that design records. G1–G4 are *argued here*: the Lean has no counterpart.
  The design writes out every budget inequality it uses (2.5(d), 1.1(e), 2.3(b)), as the filing does.
- **C6, words with other meanings.** Fix one meaning per symbol in the Conventions and say where the
  others live:
  - *Z*: Z(x) = ζ(x + b) is a number (1.1(a)); PointInsertionForFlagsPartVI 2.6, Definition (1) has a
    space Z(s) = cell(ζ(s_i + b)). In 2.4 write that space as cell(Z∘ξ), not Z(ξ).
  - *U*: a span (2.5, Part II 2.8(a)) and the space R(p, z; ξ̃)·R(p′, w; θ̃)·c*F(C) of 2.4. Rename the
    second. *Γ* of 2.4 (Z(ξ) + Z(θ)) clashes with the seed group Γ and the levels Γ_n
    (EllipticCurveEnvironments 4.12). Rename it.
  - *N*: the full level 32D^32, the prime cutoff of 1.2–2.4 (the filing warns), and the norm N(α).
    Give the cutoff a letter the family does not use.
  - *D, d, k*: here D = ℓ^(k₀) is the grid level and d, e, k are ranks and cutoffs; Parts I–II write d,
    k for the level and exponent, Part I uses D for a budget set.
  - *τ, σ*: τ is a trace here and in Part II, the period of theta data in EllipticCurveEnvironments 2.5;
    σ is an automorphism of ℂ in 3.6, an embedding K → ℂ in 1.2, the theta function in
    EllipticCurveEnvironments 2.5.
  - *A, O*: A is the adelic cost, A, B the polynomials of 3.6(d), A a basket in Part I; O is the order of
    (q, τ), O_K the ring of integers.
  - *c, i, r, v*: c is the colour, c ∈ ℕ in 2.5(b), (e), c₀ in 2.5(c), c_i the cluster functions; i is an
    index, a focused place, and an integer in 2.5(b); r is a test datum, r ∈ ℤ and the radii in Part I;
    v is an embedding here and the absolute value |·|_w in Part II (the filing writes |·|_r for it).
  - *pair*: the theorem 2.5(f) and the local and global pairs of 2.3. *press*: GlobalAndLocalRegistersPartIII
    has "the press" (prices in the residue). *tilt*: PlacesAndFreshTilts has tilts. *fee*:
    TensorizationAndEdgeCollisions, SwitchActivationAndDetectionPartIII and RecordingOnMatchedPairs have
    fees. *Kernel_d* is a set of functions, not a kernel. *probe* is 2.5(b) and Part I's effect probe
    2.16(c)(ii). *clean*: Part I's clean sheets, not EllipticCurveEnvironmentsPartVI's clean place.
- **C7, division and choice.** The Lean divides with x/0 = 0. Every quotient carries its side condition:
  top/bot and serve_y/serve_x (the denominator is paged, hence nonzero, 2.3(a)); h/(f·g) in 2.5(f) (K-wraps
  take unit values); y = s^(−j)·y′ and q^(−n) (s, q ≠ 0); the reading ℂ → K is 0 off S. Choices are data
  or quantified: choice by place (2.3(c)) is a lemma, the focused embedding v̂ and Frob_v are
  SimultaneousVerticalRestriction's and PressureLawsAndTaggedPacketsPartIII's chosen objects, and no
  statement depends on how they were chosen beyond what those suppliers state.
- **C8, the acceptance test.** The four headlines (2.3(f), 2.4(f), 3.6(d), 3.6(f)) live on
  EllipticCurveEnvironments' environments and jobs and on Part I's and Part II's filtrations and sheets,
  which are roadmap carriers, not declarations at the pins. As in Part II (its C7), the README says they
  are not statable at the pins, and `Suggested.lean` defines no environment, job, test datum, cluster,
  press or vessel, with or without sorry. It states what is statable, against Mathlib and Tau Ceti only:
  - G2 (3.6(g)), the strict Hasse inequality over a finite field of non-square cardinality, on Tau Ceti
    `WeierstrassCurve.frobeniusTrace`;
  - 1.2(a), with Mathlib `PadicComplex` (notation ℂ_[p]);
  - the outright forms (G1) of 1.2(b) and of the hit 1.2(e), for a number field K, with Mathlib
    `NumberField.discr`, `Module.finrank`, `NumberField.RingOfIntegers` and ring maps K → ℂ_[p];
  - G4 (1.1(f)), with Mathlib `AbsoluteValue` and `IsNonarchimedean`.

  Imports are the Mathlib and Tau Ceti modules these need, not all of Mathlib; no `set_option`; Lean names
  avoid the collection's (Hit, Paged, Vessel, bottle, harvest, crease, strain, grow, bud, gust).
- **C9, Relation to the manuscript.** The filed §7 becomes the closing section, in the author's words,
  at the locators of C3. Its spot checks agree with the PDF (report): the title of §4.10, the quantity 𝒟
  of Theorem 4.113 (the root discriminant enters as R_K), the common unit factor of Example 4.114, and the
  use of Hasse's bound with a non-square prime in the proof of Theorem 4.121. Where Part II's closing
  section already records a difference (the auxiliary point of order d⁸ against the manuscript's point of
  order prime to the level), cross-refer to it rather than repeat it.
- **C10, homes of the general statements.** G2 is a fact about elliptic curves over finite fields whose
  natural home is EllipticCurves Layer 3. No roadmap or library states it (report). It is stated here,
  as a final target, because 3.6(a) needs it and the filing asks no supplier for it. If EllipticCurves
  later states it, 3.6(g) becomes a citation.

## Final targets

Notation as filed: E an environment, J a job (EllipticCurveEnvironments 4.13(c)), D = ℓ^(k₀) its grid
level, G = G_D, N = 32D^32 the full level, b the auxiliary point, 𝔅 the bad primes, the test primes
q ∉ 𝔅 with q ≤ D, K the field of the job with ι : K → ℂ and S = ι(K), A = adelicCost K, Emb_p the ring
maps K → ℂ_p, v ∼ w equal absolute values, a test datum r = (q, v) with v ∈ Emb_q, s^16 = q, B_i and ≡_i
for (|·|_r, s), Q⁽ᵐ⁾ the stone of the pin with itself, P_x the press and M_x the mix of 1.1(a).

**Headlines, as filed.**

1. **2.3(f), the global pair** (given the class; Crystal/Vintage `global_pair`). Let q be a test prime,
   N ∈ ℕ a cutoff, n > 0, d + 2 < D², e + 2 < D², j + 16n ≤ D², and (f_v)_(v ∈ Emb_q) functions
   G × G → K depending only on the place, each prepared of type (j, n, d, e) at (q, v) (2.3(d): unit
   values at v, and t ↦ s^j·ι(f_v(t)) in Fr(Q⁽ʲ⁺¹⁶ⁿ⁾)_((d,e))). Then there are x : Cl(d + 2, e + 2, 16n) → K
   and y : Cl(d + 2, e + 2, j + 16n) → K with P_x(t) and P_y(t) paged of type (q; N, n, j + 16n) for every
   t, and |P_x(t)·f_v(t) − P_y(t)|_v ≤ q^(−n) for every v ∈ Emb_q and t.
2. **2.4(f), the bottle** (given the class; Crystal/Bottle `bottle`). Let X, C be sets, c : X → C,
   ξ, θ : X → G, and q, N, n, d, e, j as in 1. Let (f_v)_(v ∈ Emb_q) be functions X → K, and suppose that
   for every colour a there is a family (F_v) of functions G × G → K depending only on the place, each
   prepared of type (j, n, d, e) at (q, v), with F_v(ξ(i), θ(i)) = f_v(i) whenever c(i) = a. Then there
   are bot, top : X → K, all values paged of type (q; N, n, j + 16n), with |bot(i)·f_v(i) − top(i)|_v ≤
   q^(−n) for all v and i, and top/bot a coloured ratio of type (d + 2, e + 2, 16n, j + 16n) for
   (c, ξ, θ) (PointInsertionForFlagsPartVI 2.6, Definition (2)).
3. **3.6(d), Frobenius data** (given the class; Crystal/Forecast `freeze`). For every test datum
   r = (q, v), the automorphism σ = act(frob(here(v))) of ℂ and τ = tr(q) are Frobenius data at r in the
   sense of LiftedTorsionGridInterpolationPartII 3.13(a): τ² + 1 ≤ 4q; σ(x) ≡_16 x^q for x ∈ S with
   |x|_r ≤ 1; τ·(σ·P) − q·P − σ·(σ·P) deep for P ∈ full; and the polynomial pairs for all i, j ∈ ℤ.
4. **3.6(f), the order on the grid** (given the class; Crystal/Forecast `viable`, `bud_dual`). Let i be a
   focused place of K (SimultaneousVerticalRestriction 2.7, Definition (2)) whose prime p_i is a test
   prime. There is a unital ring homomorphism ψ : O_(p_i) → End_ℤ(G) with ψ(α)(x) = grow_i(α)(x), and
   bow(grow_i(α)(x), y) = bow(x, grow_i(ᾱ)(y)) for all α and x, y ∈ G; in particular
   bow(bud_i(x), y) = bow(x, strain_i(y)).

**Further theorems of the filing** (final targets as filed, each with its declaration): 1.1(c) harvest
(Crystal/Bunch `harvest`); 1.1(e) crease (Crystal/Crease `crease`, with `root_sep`, `straw`, `select` for
1.1(d)); 1.2(b), (c) (Pas/CRT `small_lift`, `small_lift_matrix`); 1.2(e) hits (Crystal/Recess `hit`,
`Hit.bound`); 2.3(b) (Crystal/Vintage `lift_press`); 2.3(e) (`local_pair`); 2.5(b) probe, (d) tilt, (f)
pair (Crystal/BottleUses `Winter.probe`, `Winter.tilt`, `Winter.pair`); 3.6(a) the strict Hasse
inequality tr(p)² + 1 ≤ 4p for p ∉ 𝔅 (Crystal/Forecast `hasse_strict`). The definitions that carry them
are final targets too: the cluster family, leaves, mixes and presses (1.1(a)), kernels and barrels
(1.1(b)), fee, err and hits (1.2(d)), labor, pallet and paged elements (2.3(a)), prepared functions and
local pairs (2.3(d)), served functions and vessels (2.4), K-wraps (2.5(e)), τ_p, O_p, strain, grow and
bud (3.6(b)).

**General statements (new clauses beside the filed ones, C1).**

- **G1 = 1.2(f), 2.3(g), 2.4(g), 2.5(g), 3.6(h): the class discharged.** Every statement the filing marks
  "given the class" holds outright: 1.2(b), (c) and the existence of hits in 1.2(e); 2.3(b), (f); 2.4(f);
  2.5(c), (d); 3.6(c)–(f). Route: LocalDifferentsThroughEmbeddings 3.8(g) proves each of the nine
  statements of the class. Remark for 1.2(f): with 3.8(f) in place of statement 1, the routes of 1.2(b),
  (c) give the same conclusions with A replaced by log[K : ℚ] + R_K + log 2 (the divisor
  arch(that number) + prin(p^d) has the degree 3.8(f) asks); the filed fee keeps A, the Lean's cost.
- **G2 = 3.6(g): the strict Hasse inequality over a finite field of non-square cardinality.** Let F be a
  finite field whose cardinality q is not a square, and W any Weierstrass curve over F. Then
  a(W)² + 1 ≤ 4q, a(W) the Frobenius trace (Tau Ceti `WeierstrassCurve.frobeniusTrace`). Route: Tau Ceti
  `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (it holds for every Weierstrass curve) gives
  a² ≤ 4q; if a² = 4q then a is even and q = (a/2)², a square. The filed 3.6(a) is the case F = ℤ/p,
  W the reduction of y² = x³ + ax + b at p ∉ 𝔅, where tr(p) is that trace because the reduction is
  nonsingular (EllipticCurveEnvironments 4.11(b), 4.12). The hypothesis is needed: over the field of 9
  elements, y² = x³ − x has trace −6 and 36 = 4·9 (the filed Check).
- **G3 = 3.6(i): the order on the grid at every prime outside 𝔅 and every level.** Let i be a focused place
  of K whose prime p = p_i is not in 𝔅 (no bound p ≤ D, no class). Then (1) α ↦ grow_i(α) is a unital
  ring homomorphism O_p → End_ℤ(G) with bow(grow_i(α)x, y) = bow(x, grow_i(ᾱ)y); and (2) for every n
  dividing N, α ↦ (P ↦ re(α)P + im(α)·(act(frob(i))·P)) is a unital ring homomorphism O_p → End_ℤ(G_n)
  with χ_n(α·P, Q) = χ_n(P, ᾱ·Q). The filed 3.6(f) is the case p ≤ D of (1). Route (argued here): frob(i)
  is a Frobenius at v_i (LocalDifferentsThroughEmbeddings 3.8(g), statement 4), so
  EllipticCurveEnvironmentsPartVI 2.2(e) with its 2.2(i) gives π² = τ_p·π − p on G_N ⊇ G_n for
  π = act(frob(i)), and G_n is stable under π (EllipticCurveEnvironments 4.13(d)); p is prime to N, so π
  is bijective on G_n (π(τ_p − π) = p). For the pairing, write g = act(frob(i)), so π(P) = g·P:
  g(χ_n(P, Q)) = χ_n(g·P, g·Q) (EllipticCurveEnvironmentsPartII 3.11(d)); ζ = χ_n(P, Q) is an n-th root of
  unity in S (EllipticCurveEnvironments 4.13(d)), and |g(ζ) − ζ^p|_w < 1 at the place w of ℂ extending
  v_i (EllipticCurveEnvironmentsPartVI 2.2(c), first statement, no class), while distinct n-th roots of
  unity differ by units there as p ∤ n (Tau Ceti `TauCeti.eq_of_residue_eq_of_pow_eq_one`); so
  χ_n(πP, πQ) = χ_n(P, Q)^p. The abstract
  adjunction (LiftedTorsionGridInterpolationPartII 3.13(e), its G3) then gives both clauses; at n = D,
  ι∘bow = χ_D and ι is injective.
- **G4 = 1.1(f): separated roots over any non-archimedean valued field.** Let F be a field with a
  non-archimedean absolute value v, x ∈ F with v(x) ≤ 1, x^n = 1, v(n) = 1 and x ≠ 1. Then v(x − 1) = 1.
  The filed 1.1(d)(i) is the case F = ℂ, v = |·|_r. Route: the filed one, in the valuation ring of v (a
  local ring in which n is a unit), with Tau Ceti `TauCeti.eq_of_residue_eq_of_pow_eq_one`; it is the
  setting of Part I's G1.

## Suppliers

All must precede this part in the merge order (Risks).

- **LiftedTorsionGridInterpolation (Part I)**, the base: 1.1(b), 1.2(c), (d), 1.4(a), (b), 1.5(b), (c), 1.7,
  1.8, 2.9(a)–(c), 2.10(f), 2.11(e), 2.13(a), (c)(iii), 2.14(d), 2.15, 2.16(c)(ii), (iii). DESIGN #47867.
- **LiftedTorsionGridInterpolationPartII**: 1.1(a)–(d), 2.8(a), 2.9(a), 2.12(a)–(c), 3.13(a), (b), (d),
  (e), 3.14(d), 3.15(e). DESIGN #47878.
- **EllipticCurveEnvironments** (PR #9292, ORDER 93): 1.1(b), 1.3(c), 2.6(b), 4.11(b), 4.12, 4.13(b)–(d).
- **EllipticCurveEnvironmentsPartII** (ORDER 173): 2.7(a), 4.14(d), and 3.11(d) for G3.
- **EllipticCurveEnvironmentsPartIII** (ORDER 639): 2.5 (relief, clear), 2.6 (ζ on the full grid clear at
  level k⁴).
- **EllipticCurveEnvironmentsPartVI** (DESIGN #47825): 1.1(a) (clear calculus), 1.1(b) (reserve), 1.1(c)
  (stamps), 2.2(a)–(f), 2.2(i) (its G2), 3.3(a) (strain, bow), 3.3(b), (c) (gates and their prices).
- **LocalDifferentsThroughEmbeddings** (PR #9539, ORDER 638): 3.5(d), 3.7(b), (c), 3.8(a), (b)
  (statements 1 and 4), its Remark, 3.8(f), (g).
- **PressureLawsAndTaggedPacketsPartIII** (PR #8415, ORDER 560): Conventions, *Frobenius elements*; 3.6(a).
- **RestrictionSpacesOfStations** (PR #9131, ORDER 625): 1.1(a), (b) (rowHt, integral matrices).
- **SimultaneousTranslatedFlags** (DESIGN #47923): 1.2(a), (c), 1.4(a), 1.5(a), (c), (d), (f), 1.6(c),
  1.7(a), (d), (e), (g).
- **SimultaneousVerticalRestriction** (DESIGN #47932): 2.7, Definitions (1)–(3), (5), and 2.7(a).
- **PointInsertionForFlagsPartVI** (DESIGN #48004): 2.4, Definition (1); 2.6, Definitions (1), (2).
- **Mathlib** (pinned): `Fintype.equivFin`, `Complex.isPrimitiveRoot_exp`, `IsPrimitiveRoot.pow_inj`,
  `Nat.factorial_le_pow`, `Padic.norm_int_le_one`, `Padic.norm_intCast_lt_one_iff`,
  `IsUltrametricDist.norm_add_le_max`, `IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg`,
  `Submodule.mul_mem_mul`, `PadicComplex`, `NumberField.discr`, `AbsoluteValue`, `IsNonarchimedean`. All
  present with the meaning used (report).
- **Tau Ceti** (pinned): `TauCeti.eq_of_residue_eq_of_pow_eq_one` (1.1(d)(i), G3, G4);
  `WeierstrassCurve.frobeniusTrace`, `WeierstrassCurve.frobeniusTrace_def`,
  `WeierstrassCurve.frobeniusTrace_eq_card_point`, `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card`
  (3.6(a), G2). Comparisons only: `TauCeti.GlobalNumberFields.exists_forall_algebraMap_mem_and_forall_norm_le_one`
  (1.2(b) without the archimedean bound), `TauCeti.Isogeny.ofIsogeny_frobeniusIsogeny_notMem_range_intCast_of_not_isSquare`,
  `TauCeti.Isogeny.ofIsogeny_frobeniusIsogeny_comp_ofIsogeny_frobeniusIsogeny`,
  `TauCeti.Isogeny.weilPairing_eq_weilPairing_dual` (3.6). All present at the filed lines.
- **Comparisons only, on main:** EllipticCurves §1.12, Layer 2 (the adjoint law of the Weil pairing),
  Layer 3 (the Hasse bound, applied through the library declaration); ArithmeticTensorPrices §§2.3, 2.5
  (through LocalDifferentsThroughEmbeddings 3.8, the filing's "Known side").
- **Comparison only, on the board:** EllipticCurveTorsorPointsPartII 1.1(c) (DESIGN #43349), for 1.2(b),
  (c). Not on a line of needs: it is a blocked design with no ORDER line.
- **Additions asked of suppliers:** none. The filing asks none, and every supplier clause it cites is
  stated where cited (report). G2 is stated here (C10).

## Consumers

- **FrobeniusShearsOnGridsPartIV** (#47125): its §2 cites §6(a), (b) (τ_p, O_p, strain_i, grow_i, bud_i,
  grow_i(ω) = strain_i), that is 3.6(a), (b), and says §6(c)–(f) are not used there.
- **Downstream:** the collection's assembly toward ZerosOfEllipticLFunctions (PR #7622) and
  RankAndOrderOfVanishing (PR #7620), the end goals the filing names; neither mentions this family yet.
  EllipticCurveEnvironmentsPartVI's, SimultaneousTranslatedFlags', SimultaneousVerticalRestriction's and
  PointInsertionForFlagsPartVI's briefs list this part among their consumers, consistently with C2.
- No other open target or design cites this part (board search, report).

## Sources

| Key | Work | Where read | Licence class | Status | Used for |
| --- | --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (preprint, not peer reviewed) | openai/math at 25d68c0, preprints/…/paper.pdf | author-page (Apache-2.0) | certified | Relation to the manuscript only (C3) |
| OAI26lib | OpenAI, formal library of the same repository, lean/OAI | openai/math at 25d68c0: RankCircuits/Crystal/{Stave, Bunch, Crease, Recess, Vintage, Bottle, BottleUses, Forecast}, Pas/CRT, Square/RowHt, Spectral/{Color, Coupons}, Place/Complete | author-page (Apache-2.0) | certified | Locators of 1.1–3.6 |

Both are recorded in `packages/LiftedTorsionGridInterpolationPartIII/sources.toml` under the keys the
family's manifests use (`sources check`: 0 problems). The design does not cite Hasse's 1936 paper (the
manuscript's entry [23]): the Hasse bound comes from the Tau Ceti library and EllipticCurves Layer 3, so
no statement rests on it. If the design does name it, it records it in the manifest first. No text is
missing, so there is no `needs-references.toml`.

## Risks

- **Six suppliers without an ORDER line.** Part I, Part II, EllipticCurveEnvironmentsPartVI,
  SimultaneousTranslatedFlags, SimultaneousVerticalRestriction and PointInsertionForFlagsPartVI are
  blocked designs on the board. This part must come after all six; none of them cites it as a supplier
  (their briefs list it as a consumer), so there is no cycle. A renumbering in any of them moves the ids
  of C2.
- **The acceptance test is thin.** Only G2, 1.2(a), the outright 1.2(b) and 1.2(e), and G4 are statable at
  the pins (C8). A design that redefines environments, jobs, sheets or Part I's filtrations in
  `Suggested.lean`, or uses sorry'd data, breaks the principle on `Suggested.lean`.
- **Inherited statuses.** 3.6(d)–(f) rest on EllipticCurveEnvironmentsPartVI 2.2(a), T2 in its filing,
  and on the class (discharged by LocalDifferentsThroughEmbeddings 3.8(g), itself in a draft PR).
- **Board-only citations on lines of needs.** Signed ids of board-only suppliers may read as unresolved in
  the section check; use the bare form there (C2) and keep ECTP II in a Compare line.
- **Homonyms** (C6). Z, U, Γ, N, D, τ, σ, A, O, c, i, r, v and "pair" each carry two or three meanings in
  this family; a section that mixes them is wrong on the page.
- **Budget arithmetic.** The Lean closes its inequalities by its own tactics. The filing writes them out;
  the report rechecked 1.1(a)(i), 1.1(e), 1.2(e), 2.3(b) and 2.5(d). The design writes every one it uses.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built; the manuscript is a
  preprint. Every route here is complete from Mathlib, Tau Ceti and the cited roadmaps, so no statement
  rests on the manuscript. openai/math has moved past 25d68c0; the family cites 25d68c0.
