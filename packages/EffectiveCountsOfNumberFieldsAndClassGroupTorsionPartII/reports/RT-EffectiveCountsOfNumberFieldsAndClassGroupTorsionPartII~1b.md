<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40734#issuecomment-7901343799 -->
Red team round 1 pass b (claude) of 5150bd7

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The test of published mathematics fails. Field: number theory. The sole source, LSABC26 (GitHub lsernau/abc-lean, unrefereed by its own README, read), carries every headline and central notion; no refereed source is cited. Decision 1 names the Alpöge release that LSABC26 rewrites; that release's ClassGroupsAndFieldsProved.lean (read) carries the five counting statements, but a search by name of the 815 files of it that I could read finds no relative minima, derivative minors or slow sets, so the decision is not applied.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 11 passages compared with 1 source (the definitions of 7.1, 7.2, 7.3 and 8.1, the first Check of 7.2, the statement of 7.13, the route of 9.1, the statements of 10.3 and 12.3, the docstring of `IsRelativeMinimum`, the opening of Layer 13), none shared beyond formulas and statements of a dozen words; the first Check of 7.2 is the source's own example (the set of 1 and π² + ε, in the docstring of Vojta.TangentLift.IsSlow) at π = 2, reworded and with its computation added; largest share LSABC26, 35 of 35 locator blocks; contents compared with LSABC26's list of theorem files and its folder tree: independent (Layers 7–13 draw on New/Vojta, New/Corollaries/FieldCount, Lib/NumberField and Statements.lean in an order the *Needs:* lines force: 8 needs 7, 11 needs 8–10, 13 needs 11–12).

**Research link:** Layer 13 gives, given 𝒮, an explicit constant in the upper bound of Malle's conjecture (ArithmeticStatisticsPartV, its section on Malle predictions) and bounds for class-group l-torsion; Layer 9 is a small-generator theorem, for which LSABC26's SmallGenerator.lean names Akhtari–Vaaler–Widmer (2023) and Voronoi (1896). Rests on the README and LSABC26; neither paper was read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the only source is an unrefereed Lean repository rewriting the release decision 1 names; its counts are there, its notions were not found. No finding: I read every line of `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md` and `Suggested.lean`, recomputed every route of Layers 7–13 and every Check but the two listed under "Not verifiable", opened every cited library declaration at the pins and every cited source declaration in its file, and found no false statement, no unowned prerequisite and no upward dependency. Three small corrections and one format note follow, none blocking.

Source independence: 11 passages compared with 1 source (the definitions of 7.1, 7.2, 7.3 and 8.1, the first Check of 7.2, the statement of 7.13, the route of 9.1, the statements of 10.3 and 12.3, the docstring of `IsRelativeMinimum`, the opening of Layer 13), none shared beyond formulas and statements of a dozen words; the first Check of 7.2 is the source's own example (the set of 1 and π² + ε, in the docstring of Vojta.TangentLift.IsSlow) at π = 2, reworded and with its computation added; largest share LSABC26, 35 of 35 locator blocks; contents compared with LSABC26's list of theorem files and its folder tree: independent (Layers 7–13 draw on New/Vojta, New/Corollaries/FieldCount, Lib/NumberField and Statements.lean in an order the *Needs:* lines force: 8 needs 7, 11 needs 8–10, 13 needs 11–12).

Research link: Layer 13 gives, given 𝒮, an explicit constant in the upper bound of Malle's conjecture (ArithmeticStatisticsPartV, its section on Malle predictions) and bounds for class-group l-torsion; Layer 9 is a small-generator theorem, for which LSABC26's SmallGenerator.lean names Akhtari–Vaaler–Widmer (2023) and Voronoi (1896). Rests on the README and LSABC26; neither paper was read.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails. Field: number theory. The sole source, LSABC26 (GitHub lsernau/abc-lean, unrefereed by its own README, read), carries every headline and central notion; no refereed source is cited. Decision 1 names the Alpöge release that LSABC26 rewrites; that release's ClassGroupsAndFieldsProved.lean (read) carries the five counting statements, but a search by name of the 815 files of it that I could read finds no relative minima, derivative minors or slow sets, so the decision is not applied.

## Findings

None.

## C01 — The additivity of the order at a place is cited to a section that does not state it

In the route of 7.2(i) (README line 83) the rule ord_w(ab) = ord_w(a) + ord_w(b) for a, b ≠ 0 is referred to EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1, and the multiplicativity of the rescaling [a]_c, on which 7.5, 7.9 and 7.11 rest, is exactly this rule. That section gives the formula |x|_𝔭 = exp(−ord_𝔭(x)·step_𝔭), the value group, integrality and restriction, but no item on products, so a reader who opens it finds nothing to quote. The rule is in the pinned Tau Ceti as `Valuation.ord_mul` (TauCeti/RingTheory/Valuation/Discrete/Order.lean; hypotheses v f ≠ 0 and v g ≠ 0), next to `Valuation.ord` which the roadmap already uses. Cite that declaration in the route, and add it to the *Needs:* line of 7.2 and to the Tau Ceti contracts.

## C02 — The two-torsion formula in the Check of 13.5 is attributed to a section that does not state it

The Check of 13.5 (README line 726) gives #Cl(K)[2] = 2^(t−1) for imaginary quadratic K as data "from reduced binary quadratic forms (ImaginaryQuadraticClassNumber §1.3)". That section identifies classes with reduced forms and so gives class numbers; it has no statement on 2-torsion or on the number of ramified primes (a search of the whole roadmap for the formula finds nothing). The formula is in the pinned Tau Ceti: `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow` (TauCeti/NumberTheory/Multiquadratic/Quadratic/AmbiguousClassNumber.lean), for ℚ(√d) with d < 0 squarefree. Name that declaration for the formula and keep §1.3 for the class numbers. The values themselves are right: I recomputed that −15, −84, −420 and −5460 are the first fundamental discriminants with 2, 3, 4 and 5 prime divisors.

## C03 — The second Check of 7.4 does not say in which ring 2 fails to have size 0

Section 7.4 opens with an arbitrary commutative ring R and S ⊆ R, and its second Check (README line 134) says that 1 + 1 = 2 has size 1 and not size 0 "since 2 > 2^0". In ℤ with S empty this is right: the elements of size 0 are −1, 0 and 1. In a ring of characteristic 2 or 3 the element 2 is 0 or −1 and has size 0, so as a statement about the R of the section it is not true. Say "in ℤ, over the empty set".

## N01 — A comment line of `Suggested.lean` begins with the word `class`

The section comment of Layer 12 breaks after "and", so that its second line (line 270) begins `class-group torsion -/`. It is inside a comment and Lean reads it correctly; a reader or a tool scanning for declarations by the first word of a line sees a `class`. Breaking the line elsewhere removes the ambiguity.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes, on main | yes | sizes of integer polynomials |
| 7.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | partly | value group exp(step·ℤ), integers of absolute value ≤ 1: yes; additivity of ord: no, it is Tau Ceti `Valuation.ord_mul` (C01) |
| 7.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sum of two of size g′ has size g′ + 1; products add sizes; renaming of variables |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.1, 2.2 and 2.3 | yes | yes | ord_w = e(w \| q)·ord_q and \|x\|_w = \|x\|_q on k; 2.3(ii) |
| 7.12 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | tangent spaces |
| 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.2 and 2.3 | yes | yes | relations of size 1 and t^6 + 1 |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.1, 2.3 and 2.5 | yes | yes | 2.5(i) with ρ = 1 gives \|c\|_p ≤ p; integrality criterion of 2.1 |
| 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.3 and 2.7 | yes | yes | 2.3(i), (ii), (v); definition of R(g, C, η, H) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.7, 2.9, 3.1 and 6.3 | yes | yes | 6.3 under the standing hypotheses #ι ≤ σ(s), g ≤ σ(s) of its Layer 6, both met; 2.9(i), (iii) |
| 10.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | unramified outside m |
| 10.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | the same |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields as finite-dimensional intermediate fields of a field of characteristic 0 |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1 | yes | yes | 2.9(ii) gives σ(s)^11 ≤ σ(s+10) |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1 | yes | yes | tower step 2.9(iii) |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.8, 2.9 and 3.1 | yes | yes | 2.8(i), (iii) with X ≥ 2; 2.9(iv) |
| 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 2.8 | yes | yes | 2.8(v) with k = 3; 1.2(iii) |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes | yes | ind(K, γ), Ind(a); 1.2(i) |
| 12.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 | yes | yes | 1.1(iii), 1.2(i), (ii) |
| 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields |
| 12.3 | ArithmeticStatisticsPartIV §3.1 | yes | yes | h_m(K) = Nat.card {c : ClassGroup (𝓞 K) // c ^ m = 1} |
| 12.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | 1.2(i), (ii) |
| 13.1, 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes | yes | |
| 13.3, 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes | yes | Ind(1) for every field |
| 13.5 | ArithmeticStatisticsPartIV §3.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1 | yes | yes | |
| 13.6 | ArithmeticStatisticsPartIV §3.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1 | yes | yes | |
| Layer 10, opening | ArithmeticGaloisDuality §R02.3.1 | yes | yes | the convention with `Algebra.IsUnramifiedIn`; roots of S-units |
| Checks of 11.3, 13.3 | ArithmeticStatisticsPartV §3.3 | yes | yes | quadratic fields and fundamental discriminants D ≠ 1 |
| Check of 13.5 | ImaginaryQuadraticClassNumber §§1.3 and 2.3 | yes | 2.3 yes; 1.3 not for the 2-torsion formula | C02 |
| Scope | ExplicitNumberFields §0.7 | yes | yes | Serre's bound for Galois extensions; 10.1 is for arbitrary extensions with lcm(1, …, n), a different statement |

## The pass, statement by statement

`Suggested.lean` (25 declarations, no section `variable`, all binders in the signatures; each elaborated type was compared with its README statement):

| declaration | README | instances and values | result |
|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs`, `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt`, `HasShortFamily`, `ShortTangentStatement` | base §§2.1–2.6, 3.1 | compared with `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsion/Suggested.lean`: the eleven bodies are identical character for character | same values, other namespace |
| `embeddedFields` | Conventions | d = 0: empty (finrank ≥ 1); d = 1: {⊥} | agrees |
| `fieldsUnramifiedOutside` | U(d, m) | m = 0: no prime fails to divide 0, so every embedded field of degree ≤ d; m = 1, d ≥ 1: {ℚ}; U(2, 2): 4 fields | agrees with base 1.2 |
| `embeddedDiscr` | disc K | ⊥: 1; infinite degree: 0 (excluded wherever used by `embeddedFields`) | agrees |
| `embeddingIndex` | ind(K, γ) | τ ↦ γ∘τ by `AlgEquiv.arrowCongr AlgEquiv.refl γ`; ℚ(√2), γ moving √2: 2 − 1 = 1; identity: n − n = 0; orbits ≤ #Hom = [K:ℚ] for A algebraically closed, so no truncated subtraction | agrees |
| `SatisfiesIndexCondition` | Ind(a) | a = 1: always; ℚ(√2), a = 2: fails | agrees |
| `fieldCountConstant` | A(d, n) | parses as `Nat.tower 4 ((n+1)^(2^((d+40)^2)))`; n = 0: tower 4 1 = 65536; `Nat.tower c h` has c twos | agrees |
| `IsRelativeMinimum` | 8.1 | units: yes; 2 ∈ ℚ: no (β = 1) | agrees |
| `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le` | 9.1 | K = ℚ: α = ±1, h = 0 ≤ 1; ℚ(√−5), k = ⊥: hypothesis `hk` fails, as it must (only ±1 are relative minima) | true as typed, same generality |
| `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem` | 10.1 | L = K, S = ∅: 0 ≤ 0 + log 1; ℚ(ζ₈)/ℚ(i), S = {(1+i)}: 2 log 2 ≤ 2.5 log 2 | true as typed |
| `finite_and_ncard_fieldsUnramifiedOutside_le` | 11.3 | d = 0: 0 ≤ …; m = 1: 1 ≤ A(d, n) | as README |
| `card_pow_eq_one_classGroup_le_pow_mul_ncard` | 12.3 | K = ℚ, l = 1: 1 ≤ 1·#U(1, 1) = 1, equality; the set is finite as l·\|disc K\| ≥ 1, so `ncard` is not a junk 0 | true as typed |
| `finite_and_ncard_embeddedFields_discr_eq_le` | 13.2 | D = 1: {ℚ}; d = 0: empty | as README |
| `finite_and_ncard_satisfiesIndexCondition_le` | 13.4 | a = 1: all fields with \|disc\| ≤ X | as README |
| `card_pow_eq_one_classGroup_le_fieldCountConstant` | 13.5 | l = 1: 1 ≤ A(d+1, n)·\|disc\|^(1/n); d = 0: no K | as README |

README targets (35 sections):

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 7.1 | d = 2, x = √2, u = e_(a_0); x = 3, d = 1; d = 0 | −4/(2√2) = −√2; −(u_0 + 3u_1); p(x + ϑy) = μ(x) + ϑ(μ′(x)y + (d!)²ν(x)) | holds |
| 7.2 (i)–(iv) | a = 0; a = 1/s; {1, 4+ϑ} at 2; {p+ϑp}, c = 1, r = 1/p; {2+ϑ} at ∞ | vel([a]_c(s+ϑs′)) = as(s′/s − c·ord s) + as·c·ord(as); 1/4 has \|·\|_2 = 4; [1/p]_1(p+ϑp) = 1; bound 1/2 | holds |
| 7.3 | X at y = p, c = 1, a = 1/p; empty family | evaluation: velocity −1; λ(X) = p − ϑ·ord_p(a)·p: [a]_1λ(X) = ap; empty: r ≥ 0 | holds |
| 7.4 (i)–(iv) | n = 0 determinant; S = {y}, g = 0; d = 1 | n! ≤ 2^(n²); 3 ≤ 4; Σ_(i≥l) i!/(i−l)! ≤ (d+1)! ≤ 2^((2d+1)(2d+2)), degree ≤ d+1 | holds |
| 7.5 | n = 1; n = 0 | pos(v) = y·pos N·adj(pos N)/γ = y; entry at κ(l) has position x_l; n terms ≤ r | holds |
| 7.6 | ι = ∅, N = 0; y = 0 | row (1, [η]_c); positions ∏a_i·pos p_i(y) and y^l/y^(l₀), all ≤ 1 | holds |
| 7.7 | n = 0, m = 1, g′ = 8; thresholds n ≤ 11 | 11 > 2; 20052 < 2^50; least margin 35.7 bits (n = 0); x_p ≤ 2^(m+2)ρ, u_i⁰ ≤ 2^(m+3)ρ | holds |
| 7.8 | g = 1, 2 | 9 > 8; 22 ≤ 64; Q^♯ has size 2g+2 ≤ 4g; 50(2#V+2)² = 200(#V+1)² | holds |
| 7.9 | d = 1 | 1800 ≤ 7776; 3·29 = 87 ≤ 7776; (2^(n_ι)+N+1)^(N+1) ≤ 2^b; classes ≤ (N+2)^(n_ι+1) | holds |
| 7.10 | d = 1, Q = X − x̂, c = 0; first column of T − Z | rows (a(y−j), a/γ_1, 0…), (0, 1, …, 1), C(s_m, s_(i−1)); minor triangular with diagonal C(s_i, s_(i−1)); vel E(x̂) = d!·θ | holds |
| 7.11 | d = 0 (vacuous, [F:k] ≥ 1); d = 1; d ≤ 8; k = F = ℚ, x = 3, w = 3, c = 1/3 | 15552 ≤ 46656; 1088391168 ≤ 2176782336; 31105 < g_1; all nine inequalities for d ≤ 8; \|c·ord_3(1/3)·(1/3)·3\|_3 = 3 > 1 | holds |
| 7.12 | x = j; a = 1 | δ = 0; \|δ\|_w ≤ r | holds |
| 7.13 | d = 2, x = √2, u = (−2, 0, 1); deg μ > d | ν = X² − 2, δ = 0, u ≠ 0, excluded by z_(a_2) = 1; ν of degree < deg μ | holds |
| 7.14 | x = 0, minor 2a_1; x = 2 | height log 2 against bound 0 at H = 0; g(n+1)log 2 + g·n·h ≤ g(2d+1)H for H ≥ 1 | holds |
| 8.1 | units; 1+√3; 2; 1+i | norm −2, (1+√3)/2 = 1.366 < 3.732^k < 2.732 has no solution | holds |
| 8.2 | m = p²; K = ℚ, d = 1 | \|2c\|_p ≤ 1; p ∤ m: e = 1, step = log p; p \| m: \|c\|_p ≤ 1 | holds |
| 8.3 | K = ℚ, α = ±1 | exp(G_d − R₀) < 1; point (m, ∓1, 1, f(∓1, 1, 0…)) | holds |
| 8.4 | transcendental α | d·e^(σ(s+1)) ≤ d·2^(2σ(s+1)) ≤ 2^(σ(s+26)) | holds |
| 9.1 | ℚ; ℚ(√2); ℚ(√−5), k = ℚ; ℚ(i), k = ℚ | ∏Y^(mult) = e^(m₀)\|D\|^(1/2) > (2/π)^(r₂)\|D\|^(1/2); Y(w₀) = 20.9; minimum ±(3+2√2) (norm < 2.14 forces norm ±1 or ±2), h = 0.881 ≤ 1.520; e√2 = 3.84 | holds |
| 10.1 | m = 1 and ℚ(√p), p > e^24; ℚ(ζ₈)/ℚ(i); ℚ(√2) | tame Σ(e−1)f ≤ n−1; wild Σ e·f·v_p(lcm)·log p = [L:ℚ]·log lcm; 256 = 16·N(𝔇); exponent 3 = 1 + 2 | holds |
| 10.2 | z = −1; z = 3; z = 12; K = ℚ(i), z = 2 | ℚ(i) ramified at 2 only; ℚ(√3) at 2 and 3; ord_(1+i)(2) = 2 | holds |
| 10.3 | ℚ(√2, √3); ℚ(ζ₇); inseparable | 5 ≤ 16; 4 ≤ 64; infinitely many | holds |
| 11.1 | σ = m = 2 | 1280 ≤ 2048; 30.7 ≤ 44.4; margin 8.18σ − 2.69 > 0 | holds |
| 11.2 | m = 1; U(2, 2) | 2^(2d+1)·T₄(σ(s+37)) ≤ T₄(σ(s+38)) | holds |
| 11.3 | d = 0, 2; d ≤ 60; U(2, m) | 2^17 ≤ 2^79; (d+1)(d+79) + 1521 = (d+40)²; least margin 62 bits; 1, 4, 2, 8, 16, 32, 64 | holds |
| 11.4 | n = 0, l = d′ = 2; l = 0, 1 | 8·65536 > 65536; l(l+1) ≤ (d′+40)² | holds |
| 12.1 | discriminants 49, −23, −108 | floorRoot 2 49 = 7; ind ≤ Σ(e−1)f; `Nat.floorRoot n a` has the exponent first, as the README writes it | holds |
| 12.2 | a = 1; D = 1; d = 0 | at most X^(1/a) moduli, each C·r^ε ≤ C·X^ε | holds |
| 12.3 | ℚ; ℚ(√−5), l = 2; ℚ(√−420); l = 3 | 1 ≤ l^l; M = ℚ(√−5, √2), modulus 40; h(−420) = 8 > 4; y_c = z_c/y_c² | holds |
| 13.1 | d = 0, 1; degree 2 | 2^(r+2) ≤ 2^(2^n + 2)·m^(1/n) | holds |
| 13.2 | D = 1; \|D\| ≤ 10⁴ | at most 2 fields, first pair at 8 | holds |
| 13.3 | X = 10, 10², 10³, 10⁴ | 6, 61, 607, 6086 fundamental discriminants D ≠ 1 | holds |
| 13.4 | a = 1; a ≥ 2 in degree 2 | only ℚ | holds |
| 13.5 | l = 1; l = 2, 3 | 45² = 2025, 47² = 2209; l^(1/n) ≤ l | holds |
| 13.6 | C chosen after m | restates finiteness | holds |

## Verified sound

- Declarations read: 25 of 25. Targets read: 35 of 35, with the seven Examples. Checks tested: 67 of 69 (the two others are under "Not verifiable"). The file has no `set_option`, no `lemma`, no sorry'd data, no `True` placeholder; imports are single Mathlib and Tau Ceti modules.
- Headline theorems: the four of the Summary (9.1, 12.3, 11.3, 13.5 with 13.4) are all stated, with 10.1 and 13.2; the module docstring says that every headline is statable and names 13.1, 13.3 and 13.6 and the steps of Layers 7 and 8 as README-only. No declaration follows from the pinned libraries in one step: each theorem carries a `sorry` that needs a layer of the roadmap.
- Library declarations: the 50 Mathlib and 15 Tau Ceti theorems and definitions cited in *Needs:* lines, and the basic carriers (`DualNumber`, `Matrix.adjugate`, `IsNonarchimedean`, `Nat.primeFactors`, `AlgebraicClosure`), exist at the pins; I opened the statements of 17 and they say what the routes use (among them `Nat.lcmUpto`, `Nat.floorRoot`, `Nat.pow_dvd_iff_dvd_floorRoot`, `Nat.tower`, `Nat.lcmUpto_le_four_pow`, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, the wild bound, `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one`, `Field.primitive_element_iff_algHom_eq_of_eval`, `IsGalois.normalClosure_of_isSeparable`, `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`, `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff`).
- Duplication by object: the pinned Tau Ceti has a discriminant bound through the ramified primes with n! in place of lcm(1, …, n) (`TauCeti.NumberField.natAbs_discr_dvd_absNorm_factorial_mul_prod_ramifiedSupport_mul_natAbs_discr_pow`), weaker than 10.1 and too weak for the step log abs(disc K)/n ≤ log m + 6n of 11.1; it has no relative minima, no bound 2^[L:k] for intermediate fields, no divisibility of the discriminant by p^ind, and no bound of class-group torsion by field counts. The completed NumberFieldArithmetic (its 6.5) has a different-exponent formula through ramification groups, not the statement of 12.1. The Tau Ceti count of subfields of multiquadratic fields quoted in the Check of 10.3 exists (`TauCeti.Multiquadratic.card_intermediateField_adjoin_range`).
- Source locators: 77 declarations in 17 files of LSABC26 found under the cited names, and the 11 files cited by path alone exist. The hypotheses and constants of the source's counts agree with 8.4, 11.1–11.4 (levels s+27, s+37, s+38; G_d < σ(s), G_d ≤ σ(s), G_(2d) ≤ σ(s); m ≥ 2, m ≥ 1), and Statements.lean holds the ten propositions as the README says.
- Sibling citations checked: 29 rows above; the roadmap with the closest vocabulary, the base, hands exactly Layers 7–13 to this one in its own scope section.
- The addition: `additions.json` records the rules for sizes as section 7.4 of this roadmap, as the accepted plan has it; the section states where the rules belong, and the base's §2.2 states none of the four.
- Dependency check, output: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`. Section check, output: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Ownership against open work: a search of the roadmaps on main and of the open roadmap pull requests at their heads for relative minima of number fields, derivative minors, the bound 2^[L:k] for intermediate fields and a discriminant bound with lcm(1, …, n) finds no other owner; the one mention of derivative minors is the base's scope section, which hands them to this roadmap. No pull request other than this one changes the folder.

## Not verifiable

- The Check of 11.3 that an exact count confirms the formula for U(2, m) for every m ≤ 300: I derived the formula (2^r for odd m, 2^(r+2) for even m) and checked the seven listed values by hand, not all 300.
- The Check of 13.5 that Cl(ℚ(√−3299)) ≅ ℤ/3 × ℤ/9: not recomputed here; it agrees with the published tables as I recall them.
- Whether the Alpöge release contains the notions of Layers 7 and 8 under other names: searched by name only.

## Source issues

- none

## For the human reviewers

- Scope: the sole source LSABC26 is unrefereed (its README: research artifact; NOTICE: copyright Anthropic, Apache 2.0). The release decision 1 names states the five counts (ClassGroupsAndFieldsProved.lean); relative minima, derivative minors and slow sets were not found by name in the 815 files of it read.
- Scope: every count of 8.4, 11.1–11.3 and 13.1–13.6 assumes the proposition 𝒮 of the base's §3.1, of which no roadmap plans a proof; Layers 7, 9, 10 and 12 do not use it.
- Scope: the pull request's author and the authors of LSABC26 (Sernau; Alpöge et al.) do not match. LSABC26's SmallGenerator.lean names Akhtari–Vaaler–Widmer 2023 and Voronoi 1896 for Layer 9; the README cites neither.
- Licence: `IsRelativeMinimum` of `Suggested.lean` agrees in name, binder names and statement with LSABC26 src/Lib/NumberField/House/SmallGenerator.lean (a structure there, a definition here); the repository's NOTICE states Apache 2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5150bd7b5c07dc096b34fd21ee4678e7fee2608b", "job": "RT-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
