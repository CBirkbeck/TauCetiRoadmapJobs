Verdict: design
Name: TwistedBundlesAndHermitianPencils
Base: none
Owner: none

## Scope

This is Part I of a five-part roadmap, filed as #40654. Parts II–V are filed as #40708, #40712, #40792 and
#40793. Part I states the Lean development's geometric step from a bound on the Brauer images of curve-zero
relative eigenclasses to the vanishing of Frobenius-fixed vectors of `T_ℓ H²(X̄, 𝔾_m)`, together with the
general facts that this step uses. The source is OAI26lib, the formal library that accompanies the manuscript
OAI26TCD. That library's form replaces the manuscript's Lemma 3.1 and Theorem 3.11.

The roadmap develops general theory and does not take the source's route as its plan. Every statement below
is stated at the generality its proof supports (D3). The filed special cases become Checks.

**Part I owns** (filed letters → ids `k.n`, D2):

- **Layer 0, general inputs** (D4, D6):
  - §0.1: ℓ-adic Chern classes of numerically trivial line bundles vanish rationally, over every
    algebraically closed field;
  - §0.2: classification of gerbes with a neutralisation along a closed subscheme, and extension of the
    neutralisation along universal homeomorphisms. This section exists only if §6.5 is a target (D6).
- **Layer 1, Kummer theory and curves.**
  - §§1.1–1.3, the ℓ-adic Kummer limit. It is stated here for every scheme, with ℓ invertible. The
    filing wrote it as an addition to SchemeAndStackFoundations §2.22; this roadmap owns it instead (D4).
  - §§2.1–2.4: curves, curve detection, the pairing, and the eigen-lift.
- **Layer 2, the generic point, the strong statement and the bound.**
  - §§3.1–3.2: the Brauer group at the generic point, for every noetherian integral regular scheme.
  - §§4.1–4.5:
    - Frobenius germs, defined canonically through models;
    - the strong statement;
    - pairs and relative classes;
    - curve-zero classes and the bound;
    - the exclusion statement, as a named interface.
  - §§5.1–5.2: from the bound to the strong statement.
  - §5.3, new (D5): the strong statement implies the divisor statement `(C_ℚ)` of
    DivisorClassesOnSurfacesOverFiniteFields §1.2 over every finite field. So the exclusion statement at
    `p` gives SurfaceTate(p).
- **Layer 3, cochain gerbes.**
  - §§6.1–6.4: classes and pair classes carried by cochain gerbes along a root datum.
  - §6.5: the bridge to pointed gerbes (D6).

**Boundaries.** These are not owned here:

- The cochain model and the boards, which are RankGapsOnThickCrosses (RGTC, design PR #40878 on the board):
  - the rings `C⁰, C¹, C²`, twisted lines, curvature, `Gerb(X)` and generic lines (§§2.1–2.2, the filed
    §2(a)–(b));
  - the bridge of `g` to the gerbe `𝒢_g` and the Brauer class of `g` (§2.7 = §2(g));
  - the lifting of roots and levels (§2.8 = §2(h));
  - Godement cochains (§0.3);
  - (EB) (Conventions (iii)).
- Divisor classes over finite fields and the manuscript's statements. These are
  DivisorClassesOnSurfacesOverFiniteFields (DCS, design PR #40568 on the board):
  - the predicates `(C_ℚ)` and SurfaceTate(p) (§1.2);
  - components and finite extensions (§1.3);
  - pointings and the relative class of a pointed gerbe (§8.1);
  - the manuscript's Theorem 3.11 as the named input J7 (§8.4);
  - the deduction of SurfaceTate(p) from J6–J8 (§9.1).
- The instance of the exclusion statement. It belongs to Part V (#40793), which rests on Parts II–IV.
  Nothing in Part I asserts the exclusion statement or the strong statement.
- Every classical input cited under Suppliers.

**Decisions of this triage.** The design follows them.

- **D1. Verdict: a new design, with no merge.** No open target or design plans these objects.
  - RGTC (design submitted) is a supplier. Its triage gave this roadmap three things: the root-datum
    readout of classes, pair classes and pointings. These are §6 here.
    - Two clauses of filed §6(a)–(b) are RGTC §2.7(i) and (iii) read through `ζ`. They are cited, not
      restated (D7).
    - RGTC's triage forbids that §6 feed RGTC §2.7. As a consumer, §6 cannot.
  - DCS (design submitted) is a supplier.
    - It states the manuscript's form J7 (§8.4) and leaves the Lean's route to a provenance paragraph.
      This roadmap states the Lean's interface, which is a different statement. Here, the bound clause
      of the exclusion statement (§4.5) together with the deduction (§5) replaces J7's role.
    - So the two roadmaps do not plan the same theory.
    - DCS's Layer 2 uses the ℓ-adic Kummer sequence inline, in the route of its §2.2, without owning
      it. This roadmap's §1.2 is its home from now on.
  - Parts II–V (#40708, #40712, #40792, #40793) are this roadmap's later parts and its consumers. None of
    them plans anything of Part I.
  - RankGapsOnThickCrossesPartII (#40926) and RankTestsAndBlockApproximationPartII (#40693) share
    suppliers only.
- **D2. Numbering.** Sections are numbered `k.n`, and a Conventions paragraph says that `§k(x)` is the
  section whose number is the position of the letter `x`.
  - The filed §1(a)–(c) become 1.1–1.3, §2(a)–(d) become 2.1–2.4, §3(a)–(b) become 3.1–3.2, §4(a)–(e)
    become 4.1–4.5, §5(a)–(b) become 5.1–5.2 and §6(a)–(d) become 6.1–6.4.
  - New ids are added only after these: 5.3, 6.5, and the Layer 0 ids 0.1 and 0.2.
  - The sibling targets cite §§1(a)–(c), 3(a), 4(a)–(e), 5(b) and 6(b)–(d), and Conventions (ii) and
    (iii). So these ids and the numbering (i)–(v) of the Conventions are frozen.
- **D3. Generality.**
  - **§3, the generic point.** Let `X` be a noetherian integral regular scheme, `K` a field, and
    `η : Spec K → X` flat and a monomorphism. Then `η^*` is injective on all of `H²(X, 𝔾_m)`. Hence it
    is injective on `T_ℓ` for every prime `ℓ`, `char` included.
    - In §3.2, `Y` is any noetherian integral regular scheme.
    - Route: PurityForFlatCohomology §7.9(b) applies to this whole case.
    - The filed hypotheses are what the Lean's class `Fld.Generic` asks: `k` algebraically closed,
      prime-to-`p` torsion, and `X` smooth over `k`. They become a Check.
  - **§2, curve detection and the eigen-lift.**
    - 2.1 and 2.3 are stated for every algebraically closed `k` in which `ℓ` is invertible, as the Lean
      states them.
    - 2.2 and 2.4 are stated at the same generality. The filed restriction "algebraic over a finite
      field" enters only through AlgebraicModuliForArithmeticGeometryPartII §2.12(b), which makes
      numerically trivial line bundles torsion.
    - Over a general algebraically closed field, §0.1 replaces it. A numerically trivial `L` has a
      positive power in `Pic⁰` (AlgebraicModuliForArithmeticGeometryPartII §2.5; KLE05 Theorem 6.3).
      `(Pic⁰_{X/k})_red` is an abelian variety (KLE05 Theorem 5.4 and Remark 5.25), so `Pic⁰(X)` is
      `ℓ`-divisible. So `c₁(L) = 0` in `H²(X, ℚ_ℓ(1))`.
    - With this input, the Lean's lemma on subgroups of a finite-dimensional space proves 2.2 verbatim.
    - The classical form, "`Num(X) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1))` is injective with image `N(X)`", follows over
      every algebraically closed field. The proof uses the intersection pairing, with
      EtaleDualityAndPerverseSheaves §1.3 (`cl(α·β) = cl(α) ∪ cl(β)`, and `Tr∘cl` is the degree) and
      SchemeAndStackFoundations §5.10.
    - The case "algebraic over a finite field" becomes a Check, using WeilConjectures §7.12 and
      AlgebraicModuliForArithmeticGeometryPartII §2.12(b).
  - **§1** is already general: every scheme, `ℓ` invertible.
  - **§§4–5** keep `k` algebraically closed and algebraic over a finite field. The Frobenius germs need
    it.
  - **§6** is stated on every scheme, as filed.
- **D4. Owned general statements, not supplier additions.**
  - The ℓ-adic Kummer limit is the filed §1(b)–(c), written as an addition to SchemeAndStackFoundations
    §2.22. It is stated here once, as §§1.2–1.3, in the filed generality, and each section says that its
    natural home is SchemeAndStackFoundations §2.22. There is no separate Layer 0 copy.
  - §0.1 says that its home is AlgebraicModuliForArithmeticGeometryPartII §2.5.
  - **Route gaps the design must close.** The Lean's strictness argument for 1.2 needs a Mittag-Leffler
    step. At each level, the elements `y_m` with `ι(y_m) = x_{m+n}` form a coset of the image of the
    connecting map from `H^{i−1}(X, μ_{ℓⁿ})`. The transition maps carry these images onto one another,
    so the cosets have a compatible choice. The design writes this step out (route T1), not only the
    filed outline.
- **D5. New final target §5.3: the strong statement gives the divisor statement.** Let `F` be a finite
  field of characteristic `p`, `X₀` smooth projective over `F`, `X = X₀ ×_F F̄`, and `ℓ ≠ p`. If `X` is
  strong at `ℓ`, then `(C_ℚ)(X₀, ℓ)` of DCS §1.2 holds.
  - **Route (T1).**
    - Let `y ∈ H²(X, ℚ_ℓ(1))` be Frobenius-fixed. Then `κ_ℚ(y) ∈ V_ℓ H²(X, 𝔾_m)` is fixed.
    - A fixed vector of `V_ℓ` comes from a fixed vector of the torsion-free `T_ℓ`, which is 0 by
      strongness. So `y ∈ N(X)` by §1.3.
    - `N(X)` is spanned by Chern classes of line bundles defined over a finite extension `F′` of `F`.
      The norm along `F′/F` (DCS §1.3(c); AlgebraicModuliForArithmeticGeometryPartII §2.8) gives
      `[F′:F]·y` in the span of `cl(Pic X₀)`.
  - **Corollary.** For each prime `p`, write `Excl(p)` for §4.5 restricted to fields of characteristic
    `p`. Then `Excl(p)` implies SurfaceTate(p), by 5.2 at `k = F̄_p` and 5.3.
  - **Why this is in scope.**
    - DCS states the passage "strong form ⇒ `(C_ℚ)`" nowhere: its triage put the filed formal route
      (filed DCS §11) among records, and its README never mentions the strong form. The filing left it
      undischarged. Without 5.3, the strong statement has no consumer in the tree outside Parts II–V.
    - With 5.3, the five parts give the tree a second conditional route to DCS's predicate, beside DCS
      §9.1, and they cite DCS in the right direction.
  - **Converse.** `(C_ℚ)` over every finite extension implies strongness, given the semisimplicity of DCS
    §2.1(b). This is a Check, not a target.
- **D6. The bridge (filed §6, "stated in outline").**
  - The bridge identifies a pair class carried by `g` with the class of the pointed gerbe `𝒢_g`,
    neutralised along `Z` by the unit twisted line `1`. It makes the cochain pair classes a presentation of the
    tree's pointed gerbes (DCS §8.1), as RGTC §2.7 does for absolute classes.
  - It becomes target §6.5 with a complete route. The route uses §0.2, which is the classification of
    `A`-gerbes with a neutralisation along `Z` by `H²(X, j_!j^*A)`: compatible with the forgetful map,
    the five-term sequence and pullback, with neutralisations extending uniquely along universal
    homeomorphisms `Z → Z′` (EtaleCohomologyFoundations §F.0.4).
  - If the design cannot give §0.2 a complete route from AlgebraicModuliForArithmeticGeometry §§4.1,
    4.3 and 4.20, the bridge stays a comparison paragraph in Scope, as filed, and §0.2 is dropped. No
    statement of Part I may depend on it, and it may not be an outline target.
  - The sign convention is that of AlgebraicModuliForArithmeticGeometry §4.20 and RGTC §2.7's class-sign
    Check.
- **D7. Citations and locators.**
  - **DCS** is cited by its design ids:
    - §1.1, for `HZ`, `HQ` and `cl`;
    - §§1.2–1.3, for `(C_ℚ)`, SurfaceTate(p), components and norms;
    - §8.1, for pointings;
    - §8.4 and §9.1, for the comparison paragraph only.

    The filed DCS ids §§1(a), 1(d)–(e), 2(a), 7, 9 and 11 do not exist in the design.
  - **"Projective"** is Tau Ceti's `AlgebraicGeometry.IsProjective`.
  - **RGTC** is cited as §§0.3, 2.1, 2.2, 2.7 and 2.8, with Conventions (i) and (iii). The letters
    §2(a), (b), (g) and (h) are also accepted by RGTC's own convention.
  - **§6.1–6.2.** Define "`g` carries `x` along `ζ`" as `[g] = ζ_*(x)` in `H²(X, μ_n)`, with `[g]` the
    Godement class of RGTC §2.7. Then three clauses are RGTC §2.7 read through `ζ`, and they are cited,
    not proved again:
    - every class is carried;
    - `x = 0` iff `g = curv T` with `Tⁿ = 1`;
    - `exp_ζ(x) = 0` iff `g` is a curvature.

    The new content is the rest: root-datum transport, additivity, pullback, the `c₁` clause, pair
    classes (6.3) and generic lines (6.4). RGTC §2.7 puts "noetherian" in its lead sentence, but the
    class clauses do not use it. The design checks that the clauses it cites hold on every scheme, or
    states 6.1–6.2 with their own route.
  - **OAI26lib** is cited by file and declaration name, never by line.
  - **OAI26TCD** is cited by printed number and page: Lemma 3.1 and display (3.1) on p. 18, Definitions
    3.2–3.3 on p. 19, Theorem 3.11 on p. 21. Never by `build/main.tex` line.
  - The filing's status words ("T2", "proved in the collection's Lean development") are not a route. The
    filed T2 sections (1.2, 1.3, 6.1–6.3) get complete routes in the design.
  - Library identifiers appear only in Locator lines.
- **D8. Notation.**
  - The filing's untruncated `Br X = H²(X, 𝔾_m)` clashes with SchemeAndStackFoundations §2.22 (`Br` is
    the Azumaya group, `Br′` its cohomological torsion) and with DCS (`Br` = the torsion of
    `H²(X, 𝔾_m)`). The design writes `H²(X, 𝔾_m)` in statements, or introduces a symbol that is new to
    the tree.
  - `T_ℓ` is Tau Ceti's `TateModule`.
- **D9. Frobenius germs are defined canonically (4.1).**
  - The Lean chooses `ν_n` and `F_n` noncanonically (`motion`, `highFrob`). The README defines them
    instead as germs for all sufficiently divisible `n`, through any model `X₀` over a finite subfield,
    which is the filed remark of 4.2.
  - It proves that the germ does not depend on the model: two models become isomorphic over a finite
    extension. It also proves naturality for `k`-morphisms.
  - The Lean's choice-based form is a Check.
  - This keeps sorry'd data out of `Suggested.lean`.

| Filed | Here |
|---|---|
| §1(a)–(c), Needs "addition to SSF §2.22" | 1.1–1.3 (owned, D4) |
| §2(a)–(d) | 2.1–2.4, at every algebraically closed field (D3), with §0.1 |
| §3(a)–(b) | 3.1–3.2, for noetherian integral regular schemes (D3) |
| §4(a)–(e) | 4.1–4.5 (4.1 canonical, D9; 4.5 an interface, never asserted) |
| §5(a)–(b) | 5.1–5.2 |
| (none) | 5.3, strong ⇒ `(C_ℚ)`; `Excl(p)` ⇒ SurfaceTate(p) (D5) |
| §6(a)–(d) | 6.1–6.4 (RGTC §2.7 clauses cited, D7) |
| §6 Bridge, Needs "addition to AMAG §4.3" | 6.5 with §0.2, or a Scope paragraph (D6) |
| "Relation to DCS", "The manuscript" | Scope comparison paragraphs (no target) |

## Final targets

Conventions as filed: (i) universe 0, (ii) `k`-schemes are separated of finite type, (iii) root data, (iv)
class inputs written as cited theorems, (v) file abbreviations, used in Locator lines only. Write `ℓ` for a
prime invertible on the scheme, `H^i(X, ℤ_ℓ(1)) = lim_n H^i(X, μ_{ℓⁿ})` (plain limit), and
`H^i(X, ℚ_ℓ(1)) = ℚ_ℓ ⊗ H^i(X, ℤ_ℓ(1))`. The map `κ : H²(X, ℤ_ℓ(1)) → T_ℓ H²(X, 𝔾_m)` reads the levels in the
`ℓⁿ`-torsion, and `κ_ℚ` is its rational form.

**Layer 0.**

- **0.1.** Let `k` be algebraically closed, `X` smooth projective integral over `k`, and `ℓ ≠ char k`. For
  every numerically trivial line bundle `L` on `X`, `c₁(L) = 0` in `H²(X, ℚ_ℓ(1))`. Equivalently, `c₁ ⊗ ℚ_ℓ`
  factors through `Num(X)`.
  - Route: AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.4 and 2.5 (over an algebraically closed
    field, `Pic X` is the group of `k`-points of `Pic_{X/k}`); KLE05 Theorem 5.4, Remark 5.25 and
    Theorem 6.3; multiplication by `ℓ` is étale on a smooth commutative group with `ℓ` invertible, so
    `Pic⁰(X)` is `ℓ`-divisible and `c₁` of a class in it lies in `ℓⁿ·H²(X, ℤ_ℓ(1))` for every `n`.
  - Check: over a field algebraic over a finite field, AlgebraicModuliForArithmeticGeometryPartII §2.12(b)
    gives the stronger statement that `L` is torsion.
- **0.2** (only with 6.5; D6). Let `A` be an abelian sheaf on `X_ét` and `i : Z → X` closed with open
  complement `j`.
  - `A`-gerbes with a neutralisation of `i^{-1}` of the gerbe, up to equivalence, are classified by
    `H²(X, j_!j^*A)`.
  - The classification is compatible with the forgetful map, the five-term sequence
    `H¹(X, A) → H¹(Z, i^{-1}A) → H²(X, j_!j^*A) → H²(X, A) → H²(Z, i^{-1}A)` and pullback.
  - Neutralisations extend uniquely, up to unique isomorphism, along universal homeomorphisms `Z → Z′`.

**Layer 1.**

- **1.1.** Let `n ≥ 1` be invertible on `X`.
  - `c₁(L) = 0` in `H²(X, μ_n)` iff `L ∈ n·Pic X`.
  - A class of `H²(X, μ_n)` dies in `H²(X, 𝔾_m)` iff it is a `c₁`.
  - `H²(X, 𝔾_m)[n]` is the image of `H²(X, μ_n)`.

  This applies SchemeAndStackFoundations §2.22 `brauer_kummer_sequence`, with `Br′(X)[n] = H²(X, 𝔾_m)[n]`.
- **1.2.** For every scheme `X` and prime `ℓ` invertible on `X`:
  - `0 → lim_n Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ H²(X, 𝔾_m) → 0` is exact, so `κ` and `κ_ℚ` are onto and
    kill `c₁`;
  - every tower `(H^i(X, μ_{ℓⁿ}))_n` is strict;
  - if `H^i(X, μ_ℓ)` is finite, then `H^i(X, ℤ_ℓ(1))` is finitely generated over `ℤ_ℓ`.
- **1.3.** If `H²(X, ℤ_ℓ(1))` is finitely generated, then:
  - `ker κ` is the `ℤ_ℓ`-span of `c₁(Pic X)`;
  - `ker κ_ℚ` is the `ℚ_ℓ`-span `N(X)`;
  - the `ℤ_ℓ`-span is saturated.
- **2.1.** Let `C` be a smooth projective connected curve over an algebraically closed `k` with `ℓ`
  invertible. Then:
  - `H²(C, ℤ_ℓ(1)) ≅ ℤ_ℓ`, with `c₁(L) ↦ deg L`;
  - `C` has a line bundle of degree 1;
  - `H²(C, ℤ_ℓ(1))` injects into `H²(C, ℚ_ℓ(1))`;
  - `T_ℓ H²(C, 𝔾_m) = 0`.
- **2.2.** Let `X` be a smooth projective integral surface over an algebraically closed `k` with `ℓ ≠ char k`.
  An element of `N(X)` whose pullback to every curve `h : C → X` vanishes is 0. Equivalently,
  `Num(X) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1))` is injective with image `N(X)`.
- **2.3.** In the setting of 2.2, if `tr_X(y ∪ s) = 0` for all `s ∈ N(X)`, then `y` vanishes on curves.
- **2.4** (eigen-lift). In the setting of 2.2, let `f : X → X` be a `k`-morphism, `q ∈ ℕ`, and
  `x ∈ V_ℓ H²(X, 𝔾_m)` with `f^*x = q·x`. Then some `y` with `κ_ℚ(y) = x` vanishes on curves and satisfies
  `f^*y = q·y`.

**Layer 2.**

- **3.1.** Let `X` be noetherian, integral and regular, `K` a field, and `η : Spec K → X` flat and a
  monomorphism. Then `η^*` is injective on `H²(X, 𝔾_m)`, and so on `T_ℓ` for every `ℓ`.
- **3.2.** Let `Y` be noetherian, integral and regular, and let `g : X → Y` be an isomorphism over a nonempty
  open set. Then `g^*` is injective on `H²(Y, 𝔾_m)` and on every `T_ℓ`.
- **4.1–4.4** (definitions with their API). Let `k` be algebraically closed and algebraic over `𝔽_p`.
  - 4.1: the Frobenius germs `ν_n` and `F_n`, through models, with the facts listed in the filing. These
    are: `ν_n∘F_n` is absolute Frobenius, and the germs are natural for `k`-morphisms.
  - 4.2: strong at `ℓ`, with the model-independent characterisation.
  - 4.3: pairs and `H^i(X, Z; ℤ/m) = H^i(X, j_!ℤ/m)`, with `π` and the action of endomorphisms of pairs.
  - 4.4: curve-zero classes, the Brauer image `β_ζ`, and "the bound holds for `(f, ℓ, q)`", with `B`
    independent of the level `t`.
- **4.5** (interface `Excl`). This is the exclusion statement, stated field by field as filed: for every
  surface `Y` over every such `k` and every `ℓ ≠ p`, there are a smooth projective integral surface `X`, a
  `k`-morphism `g : X → Y` that is an isomorphism over a nonempty open subset of `Y`, and a smooth integral
  curve `D ⊂ X` such that, for all sufficiently divisible `n`, the endomorphism `F_n` of the
  pair `(X, D)` satisfies the bound for `(F_n, ℓ, pⁿ)`. It is never asserted.
- **5.1.** Let `X` be a surface and `i : D → X` a smooth integral curve with the bound for all sufficiently
  divisible `n`. Then `X` is strong at `ℓ`.
- **5.2.** Given `Excl`, every smooth projective `k`-scheme of dimension at most 2 is strong at `ℓ`. This
  includes disconnected and empty schemes.
- **5.3** (D5).
  - (a) Let `X₀` be smooth projective over a finite field `F`. If `X₀ ×_F F̄` is strong at `ℓ ≠ p`, then
    `(C_ℚ)(X₀, ℓ)` (DCS §1.2).
  - (b) For every prime `p`, `Excl(p)` implies SurfaceTate(p).

**Layer 3.** `X` is any scheme, and `ζ` is a root datum of order `n` on `X`.

- **6.1–6.2.** Classes carried along `ζ`:
  - existence and uniqueness, with `gⁿ = 1`;
  - products, powers and pullbacks;
  - `exp_ζ(x) = 0` iff `g = curv T`;
  - `x = 0` iff `g = curv T` with `Tⁿ = 1`;
  - the `c₁` clause, with the sign fixed against EtaleCohomologyFoundations §0.9 and RGTC §2.7 (Risks).
- **6.3.** Pair classes:
  - existence and uniqueness;
  - `g` carries `π(x)`;
  - products and pullbacks along maps of pairs;
  - `h^*g = 1` as a cochain for every `h` with image in `Z`;
  - the class 0 is `curv T` with `Tⁿ = 1` and `h^*T = 1` along `Z`.
- **6.4.** Let `k` be algebraically closed, `X` smooth integral over `k`, and `n ≠ 0` in `k`. If `g`
  carries `x` and has a generic line, then `exp_ζ(x) = 0`. The route uses 6.2 and 3.1. With D3, the design
  may state it for every noetherian integral regular `X` with `n` invertible.
- **6.5** (D6). On a noetherian `X`, a pair class carried by `g` along `ζ` corresponds to the class of the
  pointed gerbe `(𝒢_g, 1|_Z)` in `H²(X, j_!μ_n)`. DCS §8.1 defines these objects, and §0.2 classifies them.

**Acceptance test.** `Suggested.lean` states the following headlines with `sorry`, using Mathlib's
`Sheaf.H`, `smallEtaleTopology` and `IsClosedImmersion`, and Tau Ceti's `GmEtale`, `muEtale`, `TateModule`,
`LineBundleClass` and `AlgebraicGeometry.IsProjective`:

- 1.2 and 1.3, for a scheme and a prime;
- 2.2 and 2.4;
- 3.1;
- 5.1;
- 5.2, with `Excl` as a hypothesis;
- 5.3.

The definitions it needs are the strong predicate, the bound and `Excl`. Layer 3 (6.1–6.5) needs the cochain
rings of RGTC, which no pinned library has, so it stays in the README unless RGTC's carriers exist by then.

## Suppliers

Each section below was checked on main (content `a47988c64`), and `roadmaps overlaps` reports no open pull
request that drops any of these ids.

- **SchemeAndStackFoundations**:
  - §2.22: `brauer_kummer_sequence`, `Br′`;
  - §§3.4 and 5.1: Pic and CH¹;
  - §5.10: numerical equivalence, and `Num` free of finite rank.
- **EtaleCohomologyFoundations**:
  - §0.7: extension by zero and the open–closed sequence;
  - §0.9: Kummer `c₁` and cycle classes;
  - §0.11: smooth trace and curve duality;
  - §F.0.4: topological invariance;
  - §F.3: finiteness and affine vanishing;
  - §F.6: purity, Gysin maps and the projection formula;
  - §F.10.2: Frobenius comparisons.
- **MotivesAndAlgebraicCycles** §§2.2 and 2.7.
- **EtaleDualityAndPerverseSheaves** §1.3: the étale cycle class, products and the trace of a point.
- **WeilConjectures** §7.12: the finite-field Check of 2.2.
- **PurityForFlatCohomology**:
  - §7.4: regular local rings are factorial;
  - §7.9(b): injectivity at the generic point;
  - §8.10.
- **DeligneWeightsAndPurity** §§0.12 and 1.7: weights of `H¹` of a curve, used in 5.1.
- **AlgebraicModuliForArithmeticGeometry** §§4.1, 4.3 and 4.20: gerbes, neutralisations and the
  classification, for §0.2 and 6.5.
- **AlgebraicModuliForArithmeticGeometryPartII**:
  - §0.1: degrees under finite maps;
  - §2.1: the Picard scheme;
  - §2.4: points of the Picard scheme (the Brauer obstruction vanishes over an algebraically closed field);
  - §2.5: `Pic^τ` and numerical triviality;
  - §2.8: norms;
  - §2.12(b): the finite-field Check.
- **DivisorClassesOnSurfacesOverFiniteFields** (design, board PR #40568):
  - §§1.1–1.3, for 5.3;
  - §8.1, for 6.5;
  - §§8.4 and 9.1, for prose only.
- **RankGapsOnThickCrosses** (design, board PR #40878): Conventions (i) and (iii), §0.3, and §§2.1, 2.2,
  2.7 and 2.8.
- **Libraries.**
  - Mathlib: schemes, flat morphisms, monomorphisms, closed immersions, Krull dimension, generic points,
    `Sheaf.H`, `smallEtaleTopology`, `ℤ_ℓ`, `ℚ_ℓ` and finite-dimensional linear algebra.
  - Tau Ceti: `GmEtale`, `muEtale`, `TateModule`, `LineBundleClass` and `AlgebraicGeometry.IsProjective`.

**Merge order.** The roadmap comes after DCS and RGTC, neither of which is in the merge order yet, and after
all the roadmaps above, which are on main. It comes before Parts II–V. It needs nothing from
RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic or RankGapsOnThickCrossesPartII.

## Consumers

- **Part II (#40708).** §§1(a)–(c), 3(a), 4(c) and Conventions (iii).
- **Part III (#40712).** §§3(a), 4(c)–(e) and Conventions (ii)–(iii).
- **Part IV (#40792).** §§4(c)–(e), 6, 6(b)–(c) and Conventions (iii).
- **Part V (#40793).** §§3(a), 4(a)–(e), 5(b) and 6(c)–(d). Part V holds the instance of 4.5.
- DCS cannot cite this roadmap, because it comes earlier. Its provenance paragraph may name it in prose.
- **Later consumers.** Any roadmap that needs:
  - the ℓ-adic Kummer limit, or `T_ℓ` of the cohomological Brauer group of a scheme;
  - curve detection of divisor classes over an algebraically closed field;
  - injectivity of the Brauer group at the generic point of a regular scheme.

## Sources

The sources are recorded in `packages/TwistedBundlesAndHermitianPencils/sources.toml`. No text was
requested.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19, 2026
  edition, paper.pdf at commit 25d68c0 of openai/math.
  - Licence: author page, Apache-2.0; certified.
  - Not refereed and machine-written.
  - Locators: Lemma 3.1 and display (3.1) on p. 18, Definitions 3.2–3.3 on p. 19, Theorem 3.11 on p. 21.
    They were checked in the extraction, where the page markers are the printed pages.
  - Used for the comparison paragraph and the Checks only.
- **OAI26lib.** The formal library of the same repository, at the same commit.
  - Licence: author page; certified.
  - Consulted as text, and nothing was built. Cited by file and declaration. For example:
    - `SurfaceTate/Exclusion.lean`: `Exclusion`, `Bound`, `absBr`;
    - `KummerCohomology/Strong.lean`: `Mu.StrongTate`, `motion`;
    - `KummerCohomology/SurfaceStrong.lean`: `SurfaceStrong`;
    - `KummerCohomology/SurfaceStrongProof.lean`: `strong_of_bound`;
    - `KummerCohomology/Tate.lean`: `toBrZ_surjective`, `saturated`;
    - `FinitelyGeneratedFields/Generic.lean`: `Fld.Generic`;
    - `Gerbes/AbsClass.lean`: `Gerb.HasClass`, `c1_iff`;
    - `Gerbes/HasClass.lean`: `HasPairClass`;
    - `Gerbes/GenericClass.lean`: `br_zero_generic`.
- **KLE05.** S. L. Kleiman, *The Picard scheme*, arXiv math/0504020v1.
  - Licence: open repository; certified.
  - Locators: Theorem 5.4 (pp. 37–38), Remark 5.25 (p. 51) and Theorem 6.3 (pp. 52–53), for §0.1.
  - Cited with the arXiv numbering.
- **Classical inputs** are cited at their homes in the tree. The design adds a textbook locator only where
  a route needs one that the tree lacks.

## Risks

- **Unrefereed source.** OAI26TCD and OAI26lib are machine-written. "Proved in the Lean development"
  certifies nothing here. Every route must stand on its own mathematics, in particular:
  - the T2 routes of 1.2, 1.3 and 6.1–6.3;
  - the strictness step (D4).
- **Everything downstream of 4.5 is conditional.** `Excl` has its instance only in Part V. That instance
  rests on Parts II–IV, on RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII, and on the further
  inputs that Part V names, among them RankTestsAndBlockApproximation's recipe exclusion. 5.2, 5.3(b)
  and every consequence must say "given `Excl`". The README must never present SurfaceTate(p) as proved.
- **Suppliers still under review.** DCS and RGTC are designs on the board. They are not roadmaps on main
  nor open roadmap pull requests, so:
  - their ids may change in review, and the design re-checks every citation against their latest
    READMEs;
  - until they land, the package section check reports their citations as unresolved.
- **Lean carriers.**
  - The pinned Mathlib has no pullback of `Sheaf.H` along a morphism of schemes.
  - The strong predicate, the bound and 5.1–5.3 need pullback on `H²(−, 𝔾_m)`, on `T_ℓ` and on relative
    cohomology.
  - So the design must find a carrier in Tau Ceti (for instance under `AlgebraicGeometry/Sites/Etale`),
    or state the headlines through a structure that carries pullback, as DCS §10.1 does. It must not use
    sorry'd data.
  - The cochain rings of RGTC are not in any pinned library, so 6.1–6.3 may stay README statements.
- **Signs.** The Lean's `c₁` is the connecting map applied to minus the Godement class.
  - The `c₁` clause of 6.2 must be checked against EtaleCohomologyFoundations §0.9's normalisation (on
    `ℙ¹` the trace of `c₁(O(1))` is 1).
  - It must also be checked against RGTC §2.7's class-sign Check (`[g] = −1 mod n` for
    `g = curv S` with `Sⁿ` the twisted line of `O(1)`).
  - The bridge 6.5 uses the sign of AlgebraicModuliForArithmeticGeometry §4.20.
- **§0.1 has no home in the tree.** No roadmap on main states that `(Pic⁰_{X/k})_red` is an abelian variety
  for a smooth projective `X` of any dimension. JacobianChallenge does so for curves only. So the
  design states it with KLE05, or restricts 2.2 and 2.4 to fields algebraic over a finite field and
  records the general case as a gap. The second option is a fallback only.
- **§0.2 is not routine.** The relative classification needs the torsor and gerbe long exact sequences
  for `0 → j_!j^*A → A → i_*i^{-1}A → 0` on an arbitrary site. If its route is not complete, D6's fallback
  applies.
- **Size.** Part I has 24 targets with Layer 0, and the routes of 2.2–2.4 and 5.1 are long. Do not split:
  Parts II–V cite these ids.
