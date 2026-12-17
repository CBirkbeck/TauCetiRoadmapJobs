# FIX-RT-ExplicitConsequencesOfAbc~1

Pass a asks for changes, with one finding (F01, P2), six small corrections and one format note. Pass b accepts, with six small corrections and one format note. Two pairs of corrections and the two format notes overlap. I checked every item against the README, `Suggested.lean`, the pinned Mathlib and Tau Ceti, the cited supplier sections and the source AAC26, and found each one true. F01 and a/C04 are applied differently, as explained below; everything else is applied as proposed. `Suggested.lean` is unchanged.

## RT-ExplicitConsequencesOfAbc~1a/F01 (P2) — applied differently

**Old → new.** 3.3 said the induction "is not outlined here", and Layer 3 depended on "the source's proof". Now 3.2 says what each of q₁–q₁₅ bounds. 3.3 outlines the induction in four steps (statement, all roots rational, descent, transfer) with a new Check. Its *Needs:* names the Mathlib height comparison and Tau Ceti's critical values and root-height bound.

**The source.** The outline follows AAC26 P5/PVR:
- DescendedBlowupData.lean lines 43–100: induction on k ≥ the number of non-rational roots, with s generalised.
- Corollaries9.lean lines 130–345 and CNePolynomial.lean: the case of rational roots, with y = A(x)/C(x).
- Corollaries.lean lines 130–304: the descent. The non-rational factor p; a = X·∏(linear factors)·(critical-value polynomial); g⁺ the squarefree part of a; g⁺∘p = p′·G; g ∣ G.
- Corollaries11.lean (read as its repository page), from line 972: the passage through p, with constant q₁₀.
- Factorial.lean lines 71–109: the passage to a factor, with constant q₉.

**Why "differently".**
- Pass a asked *Needs:* to name the Belyi theorem `TauCeti.exists_polynomial_aeval_mem_criticalValues_subset`. That theorem moves all critical values into a fixed finite set, with no bound on heights.
- The source's step is a single descent that lowers the number r(g) of non-rational roots by at least one. That is why Φ_k and Ψ_k unfold once per non-rational root (k = deg f), and why q₁₁–q₁₅ bound the coefficients of p, g⁺ and G.
- So the route cites the definition the step uses, Tau Ceti `Polynomial.criticalValues` (TauCeti/Algebra/Polynomial/CriticalValues.lean), and not the Belyi theorem.
- Pass a's fallback (numbered sub-targets) was not needed.

**Library inputs at the pins.**
- Mathlib `Height.logHeight_eval_le` and `Height.logHeight_eval_ge` (Mathlib/NumberTheory/Height/MvPolynomial.lean) give the height comparison under a rational map, applied to the homogenised pair; the lower bound uses a Bézout relation.
- Tau Ceti `Polynomial.rootMultiplicity_mul_logHeight₁_le` (TauCeti/NumberTheory/Height/Polynomial/RootMultiplicity.lean) bounds the height of a root.
- Both have new contract lines. Layer 3's Dependencies now read "Mathlib primitive recursion and heights of polynomial values; Tau Ceti critical values of polynomials and heights of roots".

**Pattern.** The Conventions bullet "Routes" listed two exceptions (3.3 and 9.1). It now lists one: the one-field statement of 3.3, whose induction is outlined, while the explicit values of the q's are the source's computations. 9.1 is settled under a/C03.

## RT-ExplicitConsequencesOfAbc~1a/C01, RT-ExplicitConsequencesOfAbc~1b/C02 (small correction) — applied

**Old → new.** The binary-forms bullet of "Not here" only named a planned roadmap. It now cites TruncatedCountingAndTheAbcConjecture §2.1 (the inequality) and §2.3 (Langevin: abc ⇔ the inequality for every squarefree F). It translates P(C) over ℚ through F = Y^(e+1)·f(X/Y) and says what Layer 3 adds. A Neighbouring-vocabulary bullet identifies N_F with N_f.

**Evidence.**
- I read both sections at that roadmap's open head (`roadmaps show`). §2.1 defines (r − 2 − ε)·h(s, t) ≤ log rad F(s, t) + C for coprime s, t; §2.3 proves the equivalence with abc for every squarefree F.
- Check, f = X(X − 1): F = Y³·f(X/Y) = XY(X − Y) is squarefree of degree 3. At x = s/t, (1 − ε)·h ≤ log rad(st(s − t)) + C is abc, and P(C) at f gives the same exponent deg f − 1 − 1/(n+1).
- The planned name EffectiveRothRidoutAndSubspaceTheorems stays, for the effective form.

## RT-ExplicitConsequencesOfAbc~1a/C02 (small correction) — applied

**Old → new.** Scope cited TameSzpiro for §1.2 only. A new "Not here" bullet says that §§2.2 and 3.1 there bound the same height from the same signed abc, through the reduced triple (c₆², 1728Δ, c₄³), and that neither bound replaces the other. They differ at I₀* for p ≥ 5 (6 against 12(1 + ε)/(1 − 5ε)) and in the factor 36.

**Evidence.**
- Read at TameSzpiro's open head. §2.2 divides (c₆², 1728Δ, c₄³) by its common factor and bounds the radical prime by prime. §3.1 deduces a bound for max(abs(c₄)³, c₆², 1728·abs(Δ)) from signed abc with K ≥ 1.
- At ε = 1/10, I₀* contributes exponent 6 there and 12·1.1/0.5 = 26.4 here.
- The bullet went into the scope list rather than "Neighbouring vocabulary" because it compares results, not names.

## RT-ExplicitConsequencesOfAbc~1a/C03 (small correction) — applied

**Old → new.** 9.1 left the p = 2, 3 upper bound to the source's case analysis, and Layer 9 depended on "the source's proof". The route is now Ogg's formula (NeronModelsAndSemistableAbelianVarieties §5.3e) with §5.3b's component count and §5.3g's bounds (f ≤ 8 at 2, f ≤ 5 at 3). *Needs:* and Dependencies list them, and p ∣ c₄ cites `WeierstrassCurve.IsTateTerminal.dvd_c₄`.

**Evidence.** Read on main.
- §5.3b identifies the number of geometric components with the component count of Tate's symbol "in every residue characteristic".
- §5.3e: v(Δ_min) = f(E) + m − 1 in every residue characteristic.
- §5.3g: f(E) ≤ 2 + 6v(2) and f(E) ≤ 2 + 3v(3) (Serre 1987, §4.9).
- W is minimal (`IsTateTerminal.isMinimal_baseChange`), so ord_p Δ = f + cc − 1. Since 1728 = 2⁶·3³, this is ≤ cc + 7 = cc + 1 + ord₂ 1728 at p = 2, and ≤ cc + 4 = cc + 1 + ord₃ 1728 at p = 3.
- `IsTateTerminal.dvd_c₄` is at TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.lean line 304.

**Pattern.**
- The route says it rests on Saito's theorem through §5.3e, and that the source proves the bound without it; that route is not outlined.
- The scope bullet on the Artin conductor said "This roadmap does not use them". It now says 9.1 takes from §§5.3b, 5.3e and 5.3g only its upper bound at 2 and 3.
- The general-DVR bullet loses "the source's case analysis is made over ℤ₂ and ℤ₃ only".
- A new "Stated elsewhere" line and a contracts subsection cover NeronModelsAndSemistableAbelianVarieties.

## RT-ExplicitConsequencesOfAbc~1a/C04 (small correction) — applied differently

**Old → new.** 7.1's *Needs:* listed EllipticCurvePeriodsAndModularParametrizations §1.7 only. It now lists §§1.1, 1.7 and Tau Ceti `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`. The "In Lean" paragraph explains how that lemma identifies Tau Ceti's lattice with §1.1's lattice of the period pair with g₂ = c₄/12, g₃ = c₆/216.

**Why "differently".**
- Pass a proposed `WeierstrassCurve.periodLattice_eq_iff`, which gives a change of variables with u = 1 from `L.weierstrassCurve`.
- At the pin, `periodLattice_eq_iff_g₂_eq_and_g₃_eq` (TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.lean line 163) is proved from it. It states `E.periodLattice = L.lattice ↔ L.g₂ = E.c₄ / 12 ∧ L.g₃ = E.c₆ / 216`, which is §1.1's characterisation, so the bridge is one step.
- Computed: `L.weierstrassCurve` has a₄ = −g₂/4 and a₆ = −g₃/4, so c₄ = −48a₄ = 12g₂ and c₆ = −864a₆ = 216g₃.

## RT-ExplicitConsequencesOfAbc~1a/C05, RT-ExplicitConsequencesOfAbc~1b/C01 (small correction) — applied

**Old → new.** The proof in the addition justified "exactly twice" by evenness, surjectivity and "degree two". It now cites Tau Ceti `PeriodPair.weierstrassP_eq_weierstrassP_iff` (off the lattice, ℘_L(z) = ℘_L(w) exactly when z − w or z + w is a period). It also cites Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain` for "the area of P is the covolume". Both join the unit's *Needs:*.

**Evidence.**
- The two names are at TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean line 491 and Mathlib/Algebra/Module/ZLattice/Covolume.lean.
- z ≡ −z exactly when 2z is a period, at the half-periods, where ℘ takes the three excluded roots. So every other value is taken exactly twice.
- The statement of the unit is unchanged.

## RT-ExplicitConsequencesOfAbc~1a/C06 (small correction) — applied

**Old → new.** The non-example of 2.2 read "b = 3^(2^n) − 1, 2^(n+2) divides b". It now reads "b = 3^(2^n) − 1 with n ≥ 1, 2^(n+2) divides b".

**Evidence.**
- n = 0: b = 2, and 4 ∤ 2.
- n = 1: b = 8 = 2³.
- n = 2: b = 80 = 2⁴·5, and c/rad(abc) = 81/30 = 2.7 ≥ 2³/3.
- v₂(3^(2^n) − 1) = n + 2 for n ≥ 1 (lifting the exponent). The conclusion is unchanged.

## RT-ExplicitConsequencesOfAbc~1a/N01, RT-ExplicitConsequencesOfAbc~1b/N01 (format note) — applied

**Old → new.** The Tau Ceti contracts drop names that no section uses:
- `obstructionExponentAt`, with its file line;
- `reducedMinimalModel` and `IsReducedMinimal`, with the Reduced.lean line;
- `exists_isTateTerminal`;
- by the same pattern, `localMinimalDiscriminantValuation_le_ord_Δ`, `localMinimalDiscriminantValuation_baseChange_adicCompletion`, `tamagawaProduct_eq_prod` and `covolume_variableChange_periodLattice`.

The Conductor line gains `pow_dvd_absNorm_algorithmicConductor_iff`.

**Evidence.** A script compared every backticked qualified name in the README body, `Suggested.lean` and the addition with the contract lists:
- every Tau Ceti contract name is now used by a section, by name or by its prose (reduction symbols, Tamagawa numbers);
- every Tau Ceti name used in a section is listed.

This round's new names have contract lines: `criticalValues`, `rootMultiplicity_mul_logHeight₁_le`, `IsTateTerminal.dvd_c₄`, `periodLattice_eq_iff_g₂_eq_and_g₃_eq`, and Mathlib Height/MvPolynomial.lean. The VariableChange line now says "used in 4.1, 4.3 and 5.1". `absLogHeight₁_map` is now cited in the Conventions.

## RT-ExplicitConsequencesOfAbc~1b/C03 (small correction) — applied

**Old → new.** 2.2(d) read as a theorem of the layer. It now begins "A sanity check that Q is the library's notion with the constant fixed:". It ends "It is Tau Ceti `TauCeti.abcConjecture_iff_nat` read through the definition of Q, and asks for no proof of its own."

**Evidence.** `#check @TauCeti.abcConjecture_iff_nat`: its right side is ∀ ε > 0, ∃ K, followed by the body of `AbcBound ε K` in `Suggested.lean`.

## RT-ExplicitConsequencesOfAbc~1b/C04 (small correction) — applied

**Old → new.** 4.3 applied `IsGlobalMinimal.dvd_six_of_pow_dvd` over R, whose hypothesis is minimality at localisations. The route is now the source's direct argument. Scaling by u = ϖ^t/6 gives an integral model whose discriminant has valuation m + 12s − 12t < m when t > s. A closing sentence states the transfer the Tau Ceti theorem needs. *Needs:* cites Mathlib `IsMinimal` and `variableChange_Δ`.

**Evidence.**
- The model y² = x³ − 27(c₄/ϖ^(4t))x − 54(c₆/ϖ^(6t)) has c₄ = 6⁴c₄/ϖ^(4t) = u⁻⁴c₄ and Δ = 6¹²Δ/ϖ^(12t) = u⁻¹²Δ. Its coefficients are integral when v(c₄) ≥ 4t and v(c₆) ≥ 6t, including β = ∞.
- Since s = v(6), its discriminant has valuation 12s + m − 12t.
- Check: y² = x³ − x over ℤ_(2) has m = 6, α = 4 and t = 1 = s.
- Negative control: y² = x³ − 5⁴x over ℤ_(5) has α = 4, t = 1 > s = 0, and the scaled model has discriminant valuation 0 < 12. So that equation is not minimal, and the hypothesis is needed.

## RT-ExplicitConsequencesOfAbc~1b/C05 (small correction) — applied

**Old → new.** The `sources.toml` version note said "no identifier or line of it is reused". It now says "No identifier is reused; the predicates Q and S and the radical have the form of the source's statements in statements/AbcInequalityRationals.lean and AbcInequalityFields.lean, which the mathematics forces". It counts the cited project files read as 47 of 49 (953 characters).

**Evidence.**
- The three Lean bodies match AAC26 statements/AbcInequalityRationals.lean and AbcInequalityFields.lean up to renamed identifiers, as pass b says.
- The new count adds the four files this round cites: Corollaries.lean, Corollaries11.lean, Factorial.lean and CNePolynomial.lean. Each was read through the sources service at 91ea0fd, and none contains sorry or axiom.
- The licence question stays with the human reviewers.

## RT-ExplicitConsequencesOfAbc~1b/C06 (small correction) — applied

**Old → new.** The Conventions bullet "Formal statements" now adds that the other targets are stated in the README only, as steps or short consequences, not headline theorems. It names the reduction of 3.3, which Part II consumes, and the Tamagawa bounds 10.2 and 10.4, which follow from 8.3(a), 9.1, 10.3 and Tau Ceti's index bound.

**Evidence.**
- This is pass b's second option.
- 10.2 and 10.4 follow in a few lines from those sections. The reduction of 3.3 is a step toward Part II.
- `Suggested.lean` keeps its four headline theorems.

## The question for the author (pass a, 6.2)

Pass a asked whether 7C + 56 for δ(W) is the source's constant. It is. AAC26 P5/SA/KeyNumberField.lean lines 55–57 bound max(δ(W), h(j) − log 1728) by (6 + 1/(m+1))·(φ(W) + d_F) + 7·C(d, 36m + 40) + 56, in the source's notation. 6.2 already cites that file, so the text is unchanged.

## Checks run

- **Elaboration.** `lake env lean` on `packages/ExplicitConsequencesOfAbc/Suggested.lean` from the content checkout exits 0, with 0 errors and 4 warnings "declaration uses `sorry`" (lines 122, 139, 158, 170), one per theorem. The file did not change this round.
- **`#check @` on every declaration.** I elaborated a scratch copy with `#check @name` for all 13 declarations (`archimedeanHeight`, `logRadical`, `AbcBound`, `AbcBoundOfDegree`, `tameExponent`, `tameConductor`, `logMinimalDiscriminant`, `logTameConductor`, `szpiro_of_abcBoundOfDegree`, `covolume_periodLattice_ge`, `tameDivisor`, `tameDivisor_dvd_conductor_and_conductor_dvd_mul`, `modifiedSzpiro_of_abcBound`). It gave 0 errors.
  - Each elaborated type says what its README section says, and no binder is lost.
  - Nothing changed, since the file is unchanged. 2.2(d) and 7.1, whose README text changed, still match `AbcBound` and `covolume_periodLattice_ge`.
- **Dependency check**, as prescribed:

      depcheck: 39 roadmaps, 127 edges, 0 problem(s)

  There is no UPWARD or CYCLE line. The new edge, to NeronModelsAndSemistableAbelianVarieties, points down: it is at line 77 of ORDER.txt, this roadmap at line 157.
- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml, base = the previous package):

      gate ExplicitConsequencesOfAbc: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

- **Citations.**
  - `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name was found nowhere.
  - Mathlib and Tau Ceti names are outside its reach on this host, so I grepped each new one at the pins and found each at the file its contract line gives: `Height.logHeight_eval_le`, `Height.logHeight_eval_ge`, `Polynomial.criticalValues`, `Polynomial.rootMultiplicity_mul_logHeight₁_le`, `WeierstrassCurve.IsTateTerminal.dvd_c₄`, `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`, `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff`, `PeriodPair.weierstrassP_eq_weierstrassP_iff`, `ZLattice.covolume_eq_measure_fundamentalDomain`, `NumberField.absLogHeight₁_map`, `WeierstrassCurve.variableChange_Δ`.
- **Supplier addition.** The worker's `package_problems` check on the package, run locally, gives 0 problems. The unit's statement, id (§1.7) and placement are unchanged; only its proof and *Needs:* changed. `additions.json` is unchanged.
- **Sources.** `sources.toml` parses, and the version note has 953 characters. No new work is cited. The four new locator files are AAC26 files at commit 91ea0fd in a folder the manifest already names. Nothing was requested in `needs-references.toml`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | Mathlib `Height.logHeight_eval_le`, `Height.logHeight_eval_ge`; Tau Ceti `Polynomial.criticalValues`, `Polynomial.rootMultiplicity_mul_logHeight₁_le` | yes (pins) | yes | no cross-roadmap supplier |
| 4.3 | Mathlib `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.variableChange_Δ` | yes (pin) | yes | direct route |
| 7.1 | EllipticCurvePeriodsAndModularParametrizations §§1.1, 1.7; Tau Ceti `periodLattice_eq_iff_g₂_eq_and_g₃_eq` | yes (main; §1.7 by this package's addition) | yes | §1.1 pins the lattice by g₂ = c₄/12, g₃ = c₆/216 |
| 9.1 | NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g | yes (main; same headings in the draft revision) | yes | components = component count and Ogg's formula in every residue characteristic; f ≤ 2 + 6v(2), f ≤ 2 + 3v(3) |
| 9.1 | TameSzpiro §1.2; Tau Ceti `IsTateTerminal.dvd_c₄` | yes (open head; pin) | yes | unchanged for p ≥ 5 |
| Scope | TruncatedCountingAndTheAbcConjecture §§2.1, 2.3 | yes (open head) | yes | a neighbour, scope prose only |
| Scope | TameSzpiro §§2.2, 3.1 | yes (open head) | yes | a neighbour, scope prose only |
| addition §1.7 | Tau Ceti `PeriodPair.weierstrassP_eq_weierstrassP_iff`; Mathlib `ZLattice.covolume_eq_measure_fundamentalDomain` | yes (pins) | yes | "exactly twice", and area = covolume |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.3, all roots rational | roots (0, −2); roots (0, 1, −1) | b = (1, −1), A = X, C = X + 2, E = −2, deg E = 0 = 1 + 1 − 2; b = (−2, 1, 1), Σbᵢ = 0, Σbᵢαᵢ = 0, A = X² − 1, C = X², E = −1, deg E = 0 = 2 + 1 − 3 | holds | outline added |
| 3.3, descent | f = X³ − 2 | critical value p(0) = −2, g⁺ = X(X + 2), g⁺∘p = (X³ − 2)X³ = 3X²·G, G = X(X³ − 2)/3, deg G = 4 = 3·(2 − 1) + 1, f ∣ G; y = (x³ − 2)/x³ | holds | new Check |
| 3.3, transfer | general e, n | 1/(e(n + 1) + 1) < 1/(e(n + 1)) ≤ ε/deg p; Φ₀ + 1 > (n + 1)(deg A + 1) | holds | outline added |
| 4.3 | y² = x³ − x over ℤ_(2); y² = x³ − 5⁴x over ℤ_(5) | m = 6, t = 1 = s; scaled discriminant valuation 0 < 12 = m | holds; non-minimal control fails as it must | route replaced |
| 7.1 bridge | `L.weierstrassCurve` | a₄ = −g₂/4, a₆ = −g₃/4, c₄ = 12g₂, c₆ = 216g₃ | holds | *Needs:* |
| 9.1 at 2 | y² = x³ − 2x over ℤ₂ | ord Δ = 9, III, cc = 2, f = 9 − 2 + 1 = 8 ≤ 8; 9 ≤ 2 + 1 + 6 | equality | route replaced |
| 9.1 at 3 | y² = x³ + 3 over ℤ₃ | Δ = −2⁴·3⁵, 3² ∤ a₆ so type II, cc = 1, f = 5 ≤ 5; 5 ≤ 1 + 1 + 3 | equality | route replaced |
| 2.2 non-example | n = 0, 1, 2 | b = 2, 8, 80; v₂ = 1, 3, 4 | fails at n = 0 only | n ≥ 1 |
| Scope, binary forms | f = X(X − 1) | F = XY(X − Y), degree 3, exponent 1 − ε on both sides | holds | scope text |
| Scope, TameSzpiro | I₀* at p ≥ 5, ε = 1/10 | 6 against 12·1.1/0.5 = 26.4 | the two bounds differ | scope text |
| addition, "exactly twice" | z ≡ −z mod L | 2z ∈ L, the half-periods, values e₁, e₂, e₃ excluded | holds | citation |

## Ownership

- **3.3.** The explicit form over number fields stays this roadmap's. TruncatedCountingAndTheAbcConjecture (open new-roadmap pull request) owns the qualitative form over ℚ, now cited in scope prose. Nothing is duplicated.
- **9.1 at p = 2, 3.** The route consumes NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e and 5.3g, on main. That is one new counted edge (126 to 127). Its draft revision keeps the three section headings.
- **TameSzpiro §§2.2, 3.1.** These are cited in scope prose only (open pull request, outside ORDER.txt), with no gate edge.
- No other ownership changed.

## For the maintainer

- **Names.** No Lean name, section id or layer id changed, and no name that another roadmap cites changed.
- **New dependency.** ExplicitConsequencesOfAbc now depends on NeronModelsAndSemistableAbelianVarieties (§§5.3b, 5.3e, 5.3g) for 9.1 at p = 2, 3.
- **Source files.** The 3.3 outline adds AAC26 P5/PVR Corollaries.lean, Corollaries11.lean, Factorial.lean and CNePolynomial.lean to its locators. The sources service refused Corollaries11.lean's raw file, so it was read as its repository page at the same commit.
- **Not changed.** 6.2 (see the question above). The source's explicit q-values remain its computations, as the Conventions say.
- **Human questions.** The reviews' sections for the human reviewers (licence of 3.2's constants and of the three predicate bodies, the unrefereed source, TameSzpiro as an open pull request) are left as they are.
