Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartII
Base: PressureLawsAndTaggedPackets
Owner: none

## Scope

This is Part II of the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. Part I is
roadmap pull request #7656, ported from the accepted board package; its README numbers its sections
1.1–5.8. The other parts are filed board targets: Parts III–XII (#40895, #40900, #40909, #40971,
#40973, #40984, #40990, #40992, #40995, #40999). Their subjects are listed in the filing, and the
README names them by title only.

Part II restates, from the formal library OAI26lib (`lean/OAI/NumberTheory/RankCircuits`), two
things:
- the cost class on which Parts III and IV build;
- the library's chain from a scene with modular prices to costs that satisfy chip agreement at
  every embedding into `ℂ_p`.

It owns three layers.

1. **The cost class and its vocabulary** (Layer 1, filed §§1–5).
   - §2: configurations of records and sensors on a finite set of labels, with validity, holding,
     pull-backs, products, shifts, scalings and the mixing relation `Mix_t`.
   - §3: flavours, fees, clusters and the class *Costs* with its laws.
   - §4: means on a set, a mean that is nonnegative on a family of tests, and invariant means.
   - §5: signals, extras and tapes; the relations `Has`, `HasBook` and `Free`; the bills `tapBill`
     and `splitBill`; the class *Engine* and *chip agreement*.
   - §1 only cites sites, steps and mixes (G3).
2. **The product formula** (Layer 2, filed §§6–9).
   - §6: states, good filters, representatives and modes.
   - §7: rounds, cards, menus, their evaluation, and the class *Formula*, with the convergence
     statement.
   - §8: the decomposition of an additive character of `O_K` into local characters at the places,
     each admitted at a given budget.
   - §9: every scene with modular prices and every number field carry a formula.
3. **Costs and chip agreement** (Layer 3, filed §§10–12).
   - §10: inner data; assets and ledgers; raw ledgers, spot costs and tolls; the engines `E_r`;
     chip agreement from tolls.
   - §11: costs from a formula, and the composite headline (G6).
   - §12: a comparison with the manuscript. It states no target.

**Imported by name and section, never restated.**

- *PressureLawsAndTaggedPackets (Part I).*
  - 1.1: scenes, apartments, frames, `M_F`, `site_F`.
  - 1.2: Λ on every finite-dimensional real inner product space.
  - 2.5: certificates at `σ ∈ Arch K` and their bound.
  - Conventions: bands, `rangeLog`, `Arch K`, finite places `v = (p, ι_v)`.
  - G2 maps the filing's citations of Part I.
- *ArithmeticTensorProductFormula.* 1.1, the Gaussian width `w`.
- *ArithmeticTensorProductFormulaPartII.* ν_t (1.1); layouts, prices and crude prices of charge
  `k` with a flag, their width and distance (3.1–3.3); 3.5(v); the geometry of a price (4.2(b),
  4.4(d), 4.6(c)); sector prices (Layer 5); pairs, books, profiles and devices (6.1); bills,
  readers, `≤`, `≡` and `hc` (6.2); models and masks (6.4, 6.5); the one-row formula (7.4); widths
  along an air (9.1(a)). G1 gives the full mapping of the filed citations.
- *ArithmeticTensorProductFormulaPartX* (filed target #40876, not yet designed):
  - filed §4(b): modular tables of a finite set of sites;
  - filed §5: sites, core, shift, `site_a`, `Step`, `Mix_t` and their laws, and modular prices of
    a scene.
  Its filing leaves the product formula for scenes (`RC/PF.lean`) to this part.
- *ArithmeticTensorPricesPartII* (pull request #6991). 4.1, the minimax lemma for means.
- *AmenableGroups.* 6.3 and 9.2, and the addition of G7.
- *LocallyCompactAbelianGroups.* 0.5 and 1.4.
- *GeometryOfNumbersAndQuadraticArithmetic.* 4.4.12 and 4.4.14.
- *ArithmeticTensorPrices.* 2.5.
- *Mathlib* names as filed. I checked each at the pin: `LinearMap.exists_extend`,
  `riesz_extension`, `Module.Baer.of_divisible`, `Algebra.norm_eq_prod_embeddings`,
  `NumberField.prod_abs_eq_one`, `PadicComplex`, `UnitAddCircle`, `MvPolynomial`, `EReal`,
  `Ultrafilter`, `limUnder`.

**Boundaries.**

- *The engine of §5 is not `Engines(P, C)`.* An engine here is the cost system of one chip. It is
  not Part I's class `Engines(P, C)` (Part I 2.10); the README says so once.
- *Later parts own the rest of the packet calculus.*
  - The arenas built from chip agreement are Part III §3.
  - Kits and desks are Part IV.
  - The rest of the packet calculus is Parts III–XII.
  - The library's `EllipticRank/Apex/Bank/FromScene.lean` (from_scene) composes §§9–11 with Part
    III §3. It is a consumer, not a target here.
- *Nothing here concerns zeros of zeta functions.* Means, characters over places and the cost class
  are general mathematics. The rest is the library's own vocabulary.

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** Consumers cite this part by its filed numbers:
- Part III (#40895) cites §§1–5.
- Part IV (#40900) cites §§2–3.
- Part V (#40909) cites §1 by name.
- ActivationOfProjectedProducts:
  - I (#41530) cites §§1–3;
  - II (#41536) cites §§2–3;
  - III (#41537) cites §§1, 2, 5, 6, 10 and 10(a);
  - IV (#41538) cites §§1–5 and 9–11.

The tree's READMEs use `layer.section` ids, so a bare §n cannot be an id. The design keeps the
filed number recoverable.

- Recommended: the minor id is the filed number. §§1–5 become 1.1–1.5, §§6–9 become 2.6–2.9, and
  §§10–12 become 3.10–3.12.
- If a check refuses ids that are not contiguous, use 1.1–1.5, 2.1–2.4 and 3.1–3.3 instead.
- Either way:
  - Conventions carries a table from every filed § to its README id;
  - the filed clause labels (a), (b), (i)… are kept.

Part I's design renumbered without such a table, and this filing then cited ids that Part I's
README lacks (G2). The same must not happen to this part's consumers.

Citations of ArithmeticTensorProductFormulaPartII follow its README convention ("§k(x)" means
clause (x) of Layer k). Map them as follows:

| Filed citation | ATPF II README id |
| --- | --- |
| §1 (ν_t, Λ) | 1.1; Λ itself is Part I 1.2 |
| §3 (layouts, prices) | 3.1, 3.2 |
| §3(c) (crude prices of charge k with a flag) | 3.3 |
| §3 Statement (v) | 3.5(v) |
| §4(b)–(d) | 4.2(b), 4.6(c), 4.4(d) |
| §5 | Layer 5 (5.1–5.4) |
| §6(a) (pairs, books, profiles) | 6.1 |
| §6(b) (devices, rows, masks) | 6.1, 6.5 |
| §6(c) (≤, ≡, hc) | 6.2 |
| models | 6.4 |
| §7 | 7.4 |
| §9 | 9.1(a) |

Citations of ArithmeticTensorProductFormulaPartX are mapped to its README ids once it is designed
(R1).

**G2. Citations of Part I.** They use the filing's numbering, not Part I's README. These are the
ids at the head 4300cfd of #7656:

| Filed citation | Part I README id |
| --- | --- |
| §1(a) (scenes, apartments, frames, `M_F`, `site_F`) | 1.1 |
| Λ on `M_F` | 1.2 |
| Notation (bands, `rangeLog`, places) | Conventions |
| §3(a) (tickets) | 1.9 |
| §5(d) (certificates and bound) | 2.5 |
| §8 (`Engines(P, C)`) | 2.10 |

Part I 2.5 defines a certificate for `(b_i, f_i, r, d)`. The library's `Cert` (`Config/Cost.lean`)
takes `u : α → B` into any set B. The design checks that Part I's `r` may take values in any set.
If Part I fixes the codomain, §3 states the generalised certificate as its own definition and says
that it belongs in Part I 2.5, since Part I is still an open pull request.

**G3. §1 is cited, not restated.** The filing "recalls in full" definitions and laws that
ArithmeticTensorProductFormulaPartX filed §5 owns. A roadmap imports another's objects by name and
section. So §1 stays, because consumers cite "Part II §1", but in this form:
- one line per object (site, `core`, `shift_r`, `site_a`, `Step`, `Mix_t`), pointing to
  ArithmeticTensorProductFormulaPartX filed §5 and Part I 1.1;
- no target;
- the specialisations at `y = 0` as Checks: `Step(core r, core r′, |r − r′|)`, `Mix_t` on the core
  line, and `shift_r(core s) = core(s + r)`.

`Suggested.lean` restates locally whatever its statements need, since a roadmap file imports no
other roadmap's file.

**G4. §8 at its general threshold.**
- *Filed threshold.* The filed Statement asks `Σ_(w∈spots(s)) β(w) ≥ #spots(s)·log gap(K)`, where
  `gap(K) = 16^(2n_K)` is the library's constant.
- *Weaker budget.* The filed Classification paragraph proves the decomposition under the weaker
  budget `Σ_(w∈spots(s)) β(w) ≥ 2n_K·log n_K`, from ArithmeticTensorPrices 2.5.

I checked that reduction against 2.5's normalised form, `r^r·|d_K| ≤ Π_(v∤∞) R_v·Π_(w|∞) R_w^(m_w)`:
- the finite balls are the completions of `𝔟⁻¹𝔡⁻¹`, so their radii multiply to `N(𝔟)·|d_K|`;
- `R_w = e^(β*(w))/n_K`;
- `log N(𝔟) ≥ Σ_(v∈s) β(v)` and `Σ_w m_w β*(w) ≥ Σ_σ β(σ)`;
- the linear form `ℓ` has `Σ_σ |ℓ_σ| ≤ (r₁ + 2r₂)/n_K = 1`.

Both forms are final targets:
- §8(a), the general budget: T1 from ArithmeticTensorPrices 2.5 and the extension of characters.
- §8(b), the filed budget: T1 by two routes.
  - From (a), since `#spots(s)·2n_K·log 16 ≥ 2n_K·log n_K`.
  - By the filed steps (1)–(5), with GeometryOfNumbersAndQuadraticArithmetic 4.4.12. The library
    instead runs an induction of its own (`PF/Characters.lean`, extend_spaced).

**G5. §10(a) at every embedding into `ℂ_p`, and assets.**

*The engines.*
- The library builds `E_r` for every *nominal* inner datum (charge 1, the absolute value being the
  norm), over any field K (`Aero/Chipped.lean`, engine and engine_empty).
- ActivationOfProjectedProducts III (#41537) uses it at exactly that generality.
- The nominal inner data are exactly `fin(v)`, for ring maps `v : K → ℂ_p` from any field K (a mode
  with the flag on and charge 1 forces `ℂ_p`).

So state §10(a) for every field K, every prime p, every ring map `v : K → ℂ_p`, every
representative `r` in `Hot(S, p, 1)` and every set R. The number-field case is the one that (b)
and §11 use.

*The ledger calculus.* ActivationOfProjectedProducts III defines *assets* and calls this part's
ledgers their case `A = L^α`. An asset is a device with values in a commutative L-algebra A, taken
up to `≡` (ArithmeticTensorProductFormulaPartII 6.2), with:
- the sum of two assets the class of the product of the devices;
- `coin(c)` the class of `pure(1) + c`.

State this general form in §10, with ledgers on α as the case `A = L^α`. ActivationOfProjectedProducts
III then cites §10 instead of defining assets again.

**G6. The composite headline.** The Scope describes the chain from modular prices to chip agreement.
ActivationOfProjectedProducts IV and the library's `from_scene` compose §9 with §11. State the
composite as §11(c):

> for every scene S with modular prices and every number field K there are costs C over (S, K)
> such that C and every ring map `v : K → ℂ_p`, p prime, satisfy chip agreement.

It is T1 from §9 and §11(a).

**G7. Means: the addition, and a second route.** The filing asks for one addition in general form,
and a design may not withdraw a filed addition. AmenableGroups (on main) gains, at the end of
Layer 9, a section 9.7, *Invariant means on commutative semigroups*:

> every nonempty commutative semigroup, written additively, has a mean on its bounded real
> functions that is invariant under every translation.

Its route: Markov–Kakutani (9.2), applied to the weak-* compact convex set of means. Compactness is
as in AmenableGroups 1.4, through the discrete case 2.1.

AmenableGroups' Scope puts "Day's fixed point theorem for amenable semigroups" outside the roadmap.
The addition is only the commutative case, a direct application of 9.2, whose text already says it
concerns commutative monoids of maps. The unit adds a sentence that says this.

§4(b) is stated for every nonempty commutative semigroup; the filed commutative-monoid statement is
its case. The README gives two routes:
- the filed one, through the addition and `LinearMap.exists_extend`;
- the library's: §4(a) with the tests "finite sums of the functions `g(· + a) − g`, `g` bounded",
  whose upper bounds are nonnegative by telescoping (`Mean.lean`, invariant).

The second route is complete from ArithmeticTensorPricesPartII 4.1. It makes (b) T1 without the
addition. The addition is kept as the general statement it specialises.

**G8. Extension of characters.** Step (4) of §8, and the library's extend_character, are Mathlib:
`Module.Baer.of_divisible`, the instance `DivisibleBy (AddCircle p) ℤ` and
`Module.Baer.extension_property_addMonoidHom`. LocallyCompactAbelianGroups 1.4 is cited as the
general statement this specialises.

**G9. Locators.**
- *The manuscript.* It is cited only by printed numbers, never by `build/main.tex` lines (the
  filing's §12 and Known sources use such lines). The numbers are under Sources.
- *The library.* It is cited by path and declaration name. Line numbers go in the report only.
- *Library names.* They are written in plain type, not as Lean names of this roadmap. The eight
  names §5 keeps (`tapBill`, `splitBill`, `TapGood`, `SplitGood`, `AtMost`, `Free`, `Has`,
  `HasBook`) become this roadmap's own names only where `Suggested.lean` defines them.

**G10. Layers named by their mathematics.**
- Layer 1: *the cost class and its vocabulary*.
- Layer 2: *the product formula*.
- Layer 3: *costs from a formula and chip agreement*.

The filed Layer 3 name contains "the manuscript". §12 stays as the last section of Layer 3, marked
as a comparison with no target.

**G11. Ownership inside §5 and §10.**
- ArithmeticTensorProductFormulaPartII 6.1 owns pairs, the fitting of pairs, profiles and books.
- §5 defines only:
  - `pairs(A)` and `sites(A)`;
  - the fitting of books;
  - carrying pairs and books along maps of sites;
  - splits.
- §5 cites `Chip/Book.lean` only for these.
- Λ is Part I 1.2, and the Gaussian width is ArithmeticTensorProductFormula 1.1.

## Final targets

Notation and status words are as filed: T1, complete route; T2, exact statement with an outline of
the library's steps; definitions. Library paths are under `lean/OAI/NumberTheory/RankCircuits`
(OAI26lib, commit 25d68c0). Each item restates every clause of the filed section in the design's
own words. The summaries below fix the objects and the corrections, not the clause lists.

### Layer 1: the cost class and its vocabulary

- **T1 (§1) Sites, steps and mixes.** Cited from ArithmeticTensorProductFormulaPartX filed §5 and
  Part I 1.1 (G3). No target. Library: `Scene.lean` (Site, Apt, core, shift, Step, Mix).
- **T2 (§2) Configurations.** Definitions, as filed:
  - `rate(b)`;
  - records and sensors; configurations as a commutative monoid of pairs of finite multisets;
  - `Sep`, `Good`, valid; holding `f` at a site;
  - `record(p, f)`, `sensor(z)`, `mask`;
  - `pull_g`, `prod`, `shift_r`, `scale_t`;
  - the least relation `Mix_t`.

  Library: `Config/Syntax.lean`.
- **T3 (§3) The class Costs.** Definitions:
  - flavours (cold, `fin(v)`, `arch(σ)`), and which are nonarchimedean;
  - fees and `total`, clusters;
  - certificates from Part I 2.5 (G2).

  For every finite nonempty α, every flavour and every configuration, the class has:
  - the general laws: nonneg, prod, pull, mono, free, shift, convex, move, diag and pair;
  - for nonarchimedean flavours: copy, held_sensor and mask_zero;
  - further: scale, arch_held, fees, fin_le, arch_le, pf and cert.

  The filed Check: diag at one point gives `C_v(record(p, id)) = 0`. Library: `Config/Cost.lean`
  (Flavor, Fees, total, cluster, Costs). Status: definition; its instance is §11.
- **T4 (§4) Means.**
  - *Definition.* A mean on I is normalised, additive and homogeneous on all real functions, and
    monotone between bounded ones. Its image along a map.
  - *(a)* Let 𝒯 contain 0, be closed under addition, and have every upper bound of each member
    nonnegative. Then some mean is nonnegative on the bounded members of 𝒯. T1 from
    ArithmeticTensorPricesPartII 4.1 and `LinearMap.exists_extend`. Library: `Mean.lean`
    (exists_by_tests, through `riesz_extension`).
  - *(b)* On every nonempty commutative semigroup M, some mean has `E(f(· + a)) = E(f)` for every
    bounded f and every `a ∈ M` (G7). The filed statement for commutative monoids is the case. T1
    by the route from (a). Library: `Mean.lean` (invariant).
  - *Addition A1.* AmenableGroups 9.7, as in G7: T1 from AmenableGroups 9.2, 1.4 and 2.1.
- **T5 (§5) Engines and chip agreement.** Definitions, as filed:
  - splits, signals and extras, tapes and `used(t)`;
  - `Has`, `HasBook`, `Mix_u` on tapes;
  - `minus(m)`, `plus(m)`, `split(m)`, `reading_v(m)`;
  - the least relation `Free(c, t, n)`;
  - `tapBill`, `splitBill`, `TapGood`, `SplitGood`, `AtMost`;
  - the class *Engine* over R at `v : K → L` (L a normed field), with its laws;
  - *chip agreement* of costs C over (S, K) with `v : K → ℂ_p`, the index set lying in universe 1.

  Library: `Chip/Book.lean`, `Chip/Syntax.lean`, `Chip/Engine.lean` (tapBill, splitBill, TapGood,
  SplitGood, AtMost, Free, Engine), `Chip/Interface.lean` (Agree).

### Layer 2: the product formula

- **T6 (§6) States, representatives, modes.** Definitions, as filed:
  - states of a crude price of charge `k/t` (ArithmeticTensorProductFormulaPartII 3.3);
  - good filters and representatives;
  - `Cold(S)`, `Hot(S, p, k)`, `Warm(S, k)`;
  - the three modes.

  Library: `PF/Rep.lean`, `PF/Menu.lean` (Mode).
- **T7 (§7) Menus and formulas.** Definitions: rounds and their cost, cards, menus, `play`, `eval`,
  `pay_r`, `scale_r`, and the class *Formula* for (S, K) with its four laws.

  *Statement:* for σ in a mode and a representative P at that mode, `play_σ(m, ·)` tends to
  `eval_σ(m, P)` along P, and `P ↦ eval_σ(m, P)` is bounded. T1.

  Library: `PF/Menu.lean` (Round, Card, Menu, eval, tendsto, bounded, Means, Formula).
- **T8 (§8) Characters of the integers over places.** Definitions: `L_w`, `|x|_w`, `spots(s)`,
  admitted at β, `gap(K) = 16^(2n_K)`.

  Setting: K a number field, s a finite set of finite places, β a real function on places, and
  `χ : O_K → ℝ/ℤ` additive. The conclusion: there are additive `ψ_w : L_w → ℝ/ℤ`, each admitted at
  `β(w)` for `w ∈ spots(s)`, with `Σ_(w∈spots(s)) ψ_w(w(x)) = χ(x)` for all `x ∈ O_K`.
  - *(a)* It holds when `Σ_(w∈spots(s)) β(w) ≥ 2n_K·log n_K` (G4). T1 from ArithmeticTensorPrices
    2.5.
  - *(b)* It holds when `Σ_(w∈spots(s)) β(w) ≥ #spots(s)·log gap(K)`, the filed statement. T1, from
    (a) and by the filed steps (1)–(5).

  The filed Checks: s empty, and `x = 0`. Library: `PF/Characters.lean` (decompose, spots, gap,
  extend_spaced, extend_character), `PF/Query.lean` (the admission predicate), `Place/Product.lean`
  (finsum_log).
- **T9 (§9) The product formula from modular prices.**

  *Theorem:* if S is a scene with modular prices (ArithmeticTensorProductFormulaPartX filed §5,
  with the modular tables of its filed §4(b)) and K is a number field, a formula for (S, K) exists.
  T2.

  Route: the outline (1)–(8) as filed: markets, values and supporting prices, places, charts, games,
  books, dilations, separation. It uses §§4, 6–8 and ArithmeticTensorProductFormulaPartII 3, 4.2(b),
  4.4(d), 4.6(c) and Layer 5. ConvexAnalysisAndDuality §3.2 appears only as a comparison.

  Library: `PF.lean` (exists_formula) and the files of `PF/` that the filing names.

### Layer 3: costs from a formula and chip agreement

- **T10 (§10) Inner tolls and chip agreement.**
  - *Definitions:*
    - inner data, `cold(σ)`, `fin(v)`;
    - the price of a state at the absolute value `w` with `log w = (k/t)·log|·|` off 0
      (ArithmeticTensorProductFormulaPartII 3.5(v));
    - assets in general and ledgers as their case (G5);
    - stamps, `front_z`, `rear_z`, the raw ledger;
    - `spot_x(i)` and `toll_m(x)`.
  - *(a)* For every field K, prime p, ring map `v : K → ℂ_p`, representative r in `Hot(S, p, 1)`
    and set R, there is an engine `E_r` over R at v. For every finite nonempty α and valid c,
    `E_r(c, empty tape)` is the limit of `spot_c` along r. For each c these limits are bounded in
    r. T2.
  - *(b)* If `C_fin((p, v))(c) = toll_m(c)` for every valid c, then C and v satisfy chip agreement.
    K is a number field and m a mean on `Hot(S, p, 1)`. T1 from (a).

  Library: `Aero/Inner.lean` (Inner, cold, fin), `Aero/Chipped.lean` (engine, engine_empty,
  agree), and the files of `Aero/` that the filing names.
- **T11 (§11) Costs from a formula.**
  - *(a)* For every number field K, scene S and formula F for (S, K), there are costs C over (S, K)
    such that C and every `v : K → ℂ_p` (p prime) satisfy chip agreement. T2, by the route
    (1)–(5) as filed.
  - *(b)* The library's C, by locator:
    - `C_cold` is the toll of `cold(σ₀)` under F's cold mean;
    - `C_fin(v)` is the toll of `fin(ι_v)` under F's mean at v;
    - `C_σ` is the warm cost at σ;
    - the fees are the standard fees.

    So the engines of T10(a) witness the agreement. The library's meshes, peak values and plain
    markets are described by locator only.
  - *(c)* The composite (G6): T1 from T9 and (a).

  Library: `Aero/Result.lean` (costs, Config.exists_costs), and
  `EllipticRank/Apex/Bank/FromScene.lean` (from_scene) for the composite.
- **§12 Comparison with the manuscript.** No target. It records the filed differences (1)–(9) and
  cites OAI26RHE by printed number only (G9).

## Suppliers

In merge order. Part II must come after all of them.

- **PressureLawsAndTaggedPackets** (Part I; pull request #7656; merge order line 61): 1.1, 1.2,
  1.9 (named), 2.5, 2.10 (named), Conventions.
- **ArithmeticTensorPrices** (main; merge order 518, because open pull requests touch it): 2.5,
  used by §8(a) and the Classification.
- **ArithmeticTensorPricesPartII** (pull request #6991; order 519): 4.1.
- **ArithmeticTensorProductFormula** (accepted board package #41351, not yet a pull request;
  order 520): 1.1.
- **ArithmeticTensorProductFormulaPartII** (design accepted; package under review; order 525): the
  ids of G1.
- **ArithmeticTensorProductFormulaPartX** (filed target #40876, claimed; **not in the merge order**,
  see R1): filed §4(b) and §5.
- **AmenableGroups** (main): 6.3 (named in the route of the addition), 9.2, and the addition 9.7
  (G7), whose route uses 1.4 and 2.1.
- **LocallyCompactAbelianGroups** (main): 0.5 (a discrete subgroup of `ℝⁿ` is a lattice in its
  span) and 1.4.
- **GeometryOfNumbersAndQuadraticArithmetic** (main): 4.4.12 and 4.4.14.
- **Mathlib**:
  - number fields and `𝓞 K`, `NumberField.prod_abs_eq_one`, `Algebra.norm_eq_prod_embeddings`;
  - `PadicComplex`, `UnitAddCircle`, `AddCircle` with its `DivisibleBy` instance;
  - `Module.Baer.of_divisible`, `Module.Baer.extension_property_addMonoidHom`;
  - `LinearMap.exists_extend`, `riesz_extension`;
  - `MvPolynomial`, `EReal`, `Ultrafilter`, `limUnder`.
- **Compared only:** ConvexAnalysisAndDuality §3.2.

## Consumers

- **PressureLawsAndTaggedPacketsPartIII** (#40895): §§1–5. Its §3 builds arenas from chip
  agreement (T11).
- **PressureLawsAndTaggedPacketsPartIV** (#40900): §§2–3, for its kits.
- **PressureLawsAndTaggedPacketsPartV** (#40909): names §1, only to tell a step of desks from a step
  of a scene.
- **ActivationOfProjectedProducts**:
  - Part I (#41530): §§1–3;
  - Part II (#41536): §§2–3;
  - Part III (#41537): §§1, 2, 5, 6, 10, and §10(a) at every nominal datum (G5), with assets (G5);
  - Part IV (#41538): §§1–5, 9–11, and the composite (G6).
- **The library's own consumer:** `EllipticRank/Apex/Bank/FromScene.lean` (from_scene).
- **Possible future citers:** roadmaps that need invariant means on commutative semigroups (through
  the AmenableGroups addition), or the decomposition of characters of `O_K` over places (T8).

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml` (the key that
    Part I also uses).
  - Machine-written and not refereed. Printed page numbers equal page positions.
  - Locators for §12, checked in the PDF text:
    - Theorem 3.5 with (3.1): p. 114;
    - 3.1.2: p. 115, with (3.2) on p. 116;
    - 3.1.3: p. 117;
    - 3.1.4: p. 119, with Definition 3.19 on p. 120;
    - 3.4.1: p. 173, with 3.4.1.2 on p. 174;
    - 3.4.2: p. 175;
    - 3.4.3: p. 176, with Definition 3.56 on p. 177;
    - 3.4.4 and Definition 3.57: p. 178; the paragraph on the basis formula: p. 179;
    - 3.4.5: p. 181;
    - 3.4.6: p. 183;
    - 3.4.7 and 3.4.8: p. 184.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory`.
  - Licence: Apache-2.0; author-page; certified, keyed by `RankCircuits/Config/Cost.lean`.
  - Read through the sources service at the same commit, with the filed declarations found at the
    filed lines:
    - `Scene.lean`, `Scene/Prices.lean`;
    - `Config/Syntax.lean`, `Config/Cost.lean`;
    - `Mean.lean`;
    - `Chip/Syntax.lean`, `Chip/Engine.lean`, `Chip/Interface.lean`;
    - `PF.lean`, `PF/Rep.lean`, `PF/Menu.lean`, `PF/Characters.lean`;
    - `Place/Product.lean`;
    - `Aero/Inner.lean`, `Aero/Chipped.lean`, `Aero/Result.lean`;
    - `EllipticRank/Apex/Bank/FromScene.lean`.
  - The design reads the other files that the routes of §§9–11 name in the same way.
- **Nothing else is needed.** No book or paper is needed. The general facts are the cited roadmaps'
  sections. No references request was filed.

## Risks

- **R1. Sequencing: ArithmeticTensorProductFormulaPartX.**
  - Its filed §§4(b) and 5 own the hypothesis of §9 and the objects of §1. It is a claimed target,
    in neither the merge order nor a pull request, and the section gate refuses citations of such
    a roadmap in any form.
  - So this design waits until ArithmeticTensorProductFormulaPartX's design is accepted and in the
    merge order, and it maps the filed §4(b) and §5 to that README's ids.
  - That part's §6(b) and §12 rest on ArithmeticTensorProductFormulaPartIX §2(c), whose design waits
    for Parts III–VIII, so the wait may be long.
  - Its Layers 1–2 (filed §§1–5), which are all this part needs, do not use Part IX. A maintainer
    may want them designed first.
  - Re-planning them here would duplicate ownership, so it is not an option.
- **R2. Part I's forward pointers.** Part I's README (#7656) still describes the earlier
  three-part plan.
  - Its *Downstream consumers* and *Scope* say that PressureLawsAndTaggedPacketsPartII proves
    instances of the world rules, the pressure laws, harvest, rebates and Gaussian coupons, and
    that Part III proves engines, the coarse input and packets.
  - Under the filed twelve-part plan those are Parts III–XII:
    - WAPI is Part III §9 (as ActivationOfProjectedProducts IV cites it);
    - laws, harvest, rebates and coupons are Part IV;
    - engines, the coarse input and packets are Parts V–XII.
  - A revision of #7656 should re-point these sentences. That is outside this job; the worker or a
    maintainer handles it.
  - This design states its own subject and does not adopt those pointers.
- **R3. Size of the acceptance test.**
  - The classes are large: Costs has about twenty laws; Engine has sixteen, over `MvPolynomial`
    signals with function coefficients and values in `EReal`; Formula needs crude prices, layouts,
    representatives (ultrafilters of states) and means.
  - Chip agreement quantifies over an index set in `Type 1`.
  - `Suggested.lean` must restate locally the supplier definitions it uses (crude prices, the
    Gaussian width, certificates, sites and steps). It must have no sorry'd data, no `set_option`,
    and no `.choose` in a definition. The library's state price uses a choice
    (`Aero/Inner.lean`, w); define the absolute value explicitly instead: `|·|^(k/t)` off 0, which
    is an absolute value for a nonarchimedean `|·|` and `k/t ≥ 0`.
  - Priority if not everything elaborates:
    1. T4(a), T4(b) and T8(a)–(b), which need only Mathlib;
    2. T11(c), with the classes it needs;
    3. T9 and T11(a);
    4. T7 and T10(a).
- **R4. Unrefereed source; T2 statuses.**
  - Everything rests on a machine-written, unrefereed manuscript and library, and nothing was
    built.
  - §§9–11 are T2 outlines over 33 files of `PF/` and most of `Aero/`, read largely by their
    statements.
  - Only §§4, 7 and 8 have complete routes. With G4 and G7, so do §8(a) and §4(b).
  - Reviews of sibling packages questioned scope; this part's general content (means, characters
    over places) is ordinary mathematics.
- **R5. Staging of the AmenableGroups addition.**
  - At the design stage: a planned `gaps` addition with its unit.
  - On *Needs:* lines: cite it in the layer form, as
    `AmenableGroups Layer 9 (invariant means on commutative semigroups, the section this roadmap
    adds at the end of that layer)`.
  - Elsewhere: cite it as 9.7.
  - At the package stage the section gate applies no additions, so the exact id stays unresolved
    until the unit is on main. The route of §4(b) through §4(a) does not depend on it.
- **R6. Open suppliers may move.** Their ids may shift before they merge, so the design re-checks
  the cited ids against each supplier's head:
  - ArithmeticTensorPricesPartII is open pull request #6991;
  - ArithmeticTensorProductFormulaPartII's package is under review (REV-PKG round 2, needs changes);
  - ArithmeticTensorProductFormula is a board package only, so its citations may need the bare form
    at the package stage.
