<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48315#issuecomment-8147314026 -->
Red team round 1 pass a (claude) of e5b8db3

Verdict: needs_changes

**Source independence:** 9 passages compared with 4 sources, none shared (longest run 5 words, "strictly henselian and A smooth", OAI26lib line 22); largest share OAI26lib, about 60 of 75 locators; contents compared with OAI26lib: one file of it could be read, so the comparison of arrangement rests on the folder names the Provenance section gives (the order 1.1, 1.2, 2.3, 2.4, 3.5 is forced by the needs lines: 1.2 needs 1.1, 2.3 needs both, 2.4 needs 2.3, 3.5 needs 2.4): independent as far as read.

**Research link:** (Cart), (Pulse) and (RV) are steps of the OpenAI collection's formal proof (2026) that a primary part of Ш is finite for abelian varieties over global function fields; the units sequence is the ring form of Milne (2006), III, Example 5.9. Rests on the README Summary and 2.4, and on MilneADT.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics: (Cart), (Pulse), (RV) and their notions are carried by github.com/openai/math, unrefereed. Field: arithmetic geometry. 2.7 and 2.8 generalise them by routes from SGA 3, Exposé VII_A (SMF 2011, read). No author match. Fit: Tau Ceti has `Derivation.pPow`, strict henselisations, invariant derivations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The unit §A4.15 rests on "the biextensions of Layer A2", with row extensions and Baer sums, which Layer A2 of AbelianSchemesAndArithmeticModuli does not state, and the README says three times that they are its §A2.12, a section that exists at no head

   A reader of AbelianSchemesAndArithmeticModuli who meets the new unit is sent to a whole layer for the object
   the unit is about, and does not find it there; a reader of this README is told, in the present tense, that a
   section states it.

   How I know. The unit (`additions/biextension-tangent-vector-extension.md`, opening paragraph, and its needs
   line `*Needs:* A4.2, Layer A2; SchemeAndStackFoundations §1.15`) takes from Layer A2 a biextension of `(X, Y)`
   by `𝔾_m` for arbitrary commutative group schemes over `S`, its row extension `1 → 𝔾_m → B_x → Y_T → 0` at each
   point, and the Baer sums of rows (used in (a) for the group law of `G_B`, and in (b) for functoriality). Layer A2
   on main runs from A2.1 to A2.10; the word "biextension" occurs there only in A2.3, *The Mumford map and
   biextension identities*, which is about the bundle `m^*L ⊗ p₁^*L⁻¹ ⊗ p₂^*L⁻¹ ⊗ …` on `A ×_S A` for an abelian
   scheme `A`; "Baer" occurs once in the whole README (in A4.10, for Serre–Tate coordinates), and "row
   extension" nowhere. No open pull request adds a §A2.12 to that roadmap. The only text that has it is the
   accepted design of AbelianDualityAndLifting on the board, which plans it as its Addition 7 ("§A2.12 (new, at
   the end of Layer A2)": biextensions, the row extension at `x`, and in its clause (c) that the Baer sum of the
   rows at `x` and `x′` is the row at `x + x′`); that package is not written, so the id is an expectation.
   In this README the sentence of the Conventions ("The biextensions by `𝔾_m` … are
   AbelianSchemesAndArithmeticModuli §A2.12, at the end of its Layer A2", line 98), the contract under
   *From TauCetiRoadmap.AbelianDualityAndLifting* ("are stated in AbelianSchemesAndArithmeticModuli §A2.12",
   line 1139) and the Scope list (line 1053) assert the section as existing. The filed text (§5, *Needs*, board
   issue 45402) lists "ADL … and its Addition 7" among the needs of §5; the needs of 3.5 and the Dependencies of
   Layer 3 do not carry it, so the one edge by which 3.5 reaches biextensions with rows is in no needs list.

   Smallest repair. (1) In the unit, replace "the biextensions of Layer A2" and the item "Layer A2" of the needs
   line by the section itself, with what is used of it: "A2.12 (biextensions by `𝔾_m`, their row extensions, and
   the Baer sum of the rows at `x` and `x′` being the row at `x + x′`)"; the unit is applied after
   AbelianDualityAndLifting, which is earlier in the merge order, and its citation follows the id that section
   takes. If the unit must read on main before that, state in its first paragraph the three things it uses (the
   two partial laws, the row at a point, the Baer-sum identity) as hypotheses on `B`, and keep the citation for
   their owner. (2) In the README, say what is true today: "§A2.12, the section that AbelianDualityAndLifting
   adds at the end of Layer A2" at lines 98, 1053 and 1139, and add that section to the Dependencies of Layer 3
   for 3.5 (it is the filed "Addition 7" of the needs of §5). Tested on the instance that fails now: with the
   unit applied to main as it stands, a search of Layer A2 for "row" or "Baer" returns nothing; with (1) the
   needs line names one section whose planned clause (c) is the Baer-sum identity the route of (a) uses.

**Summary.** One finding (P2), on the unit the package adds to AbelianSchemesAndArithmeticModuli; two small
corrections; no format note. Every statement of the README, of `Suggested.lean` and of the three units was
recomputed on the instances listed below and none was found false.

## C01 — In 2.8, "Hence (Cross) of 2.4 holds for every smooth commutative `A` over `Spec k`" is drawn from a statement whose base has `p = 0`, while the `k` of 2.4 is any ring

The step is true but one sentence is missing, and an implementer who takes 2.8 literally cannot apply it to
the case 2.4 itself uses, `𝔾_m` over `ℤ` (route of 2.4, clauses (6)–(10)): there `p ≠ 0` on the base `Spec ℤ`, so
2.8 as stated has no Verschiebung to speak of. The points of `A` over `s : k → R` with `p = 0` in `R` are the points of
`A ⊗ k/p` over the induced `k/p → R`, tangent modules and `v^[p]` are unchanged by this Cartesian arrow
(2.3(c)), and the `V` on fibres of CrystalsAndSyntomicWindows §2.3(b) is the Verschiebung of that base
change; 2.8 applies to `S = Spec k/p`. Check: for `𝔾_m` over `ℤ` this gives `J = dV = id` over `𝔽_p`, the `J` of
the route of 2.4. Add "(apply 2.8 to `A ⊗ k/p` over `Spec k/p`, through which every `s` factors)" after
"`J = dV`" (line 682).

## C02 — The module docstring of `Suggested.lean` does not say that its three theorems are the ring-only clauses that the two supplier units give

`cartier_units_complex` and `cartier_units_exact` are clauses (1), (3), (4), (5) of
GaussManinAndKatzPCurvature §2.5 (the README says so in the route of 2.4, line 579), and
`cartier_surjective` is the case `𝔾_aⁿ` of ReductiveGroupsPartII §RG2.3.11 followed by `π(x^p) = x`
(`C(x^(p)) = x − L(x^(p))`, line 577). So the acceptance test exercises no notion this roadmap owns (`dlog` of a
point, `Θ_D`, `v^[p]`, the sequence of a group); that is forced, since those are not statable at the pins, and
the docstring lists them correctly. A reader should be told in the same place: one sentence after "Stated
here …" saying that these clauses also follow from the two cited sections, as the docstring of
`cartier_surjective` already does for (5). Nothing is to be deleted: at the pins none of the three follows
from a library lemma (the nearest, `Derivation.exists_unit_horizontal_iff`, needs `D^p = 0` and gives (9)
only after the change of derivation `D = t⁻¹δ`).

## Verified sound

Counts: 7 declarations read (4 definitions, 3 theorems), 8 README sections and 3 supplier units read in full
(1224 + 106 + 156 lines), 15 source locators verified in the texts, 43 Checks recomputed (35 of the README,
8 of the units), 36 supplier citations checked (table below), 45 backticked library names located at the
pins with their namespaces (none missing).

Dependency check (output): `depcheck: 160 roadmaps, 1038 edges, 0 problem(s)`.
Section check (output): `sections: 0 finding(s) against 2d7194c9426d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
UNSECTIONED (a roadmap new to main) block)`.

Headline theorems (README Summary): the Cartier sequence of a commutative group (2.4, étale form 2.7); the
identity `v^[p] = Frob_*(dV v)` (2.8, and (RV) of 3.5(e)); the existence of a pulse (3.5(d)). None of the three
is statable at the pins (no commutative group over a scheme with points over ring maps and tangent modules;
no Verschiebung of a group scheme over a base: the pinned Tau Ceti has it for elliptic curves, Witt vectors
and formal groups only; no biextensions), and the module docstring names each with the missing carrier. The
ring-only clauses (5)–(10) of (Cart) are stated. No padding by the one-tactic probe; no statable headline
absent; no `set_option`, no sorry'd data, `theorem` throughout, every declaration has a docstring.

### Declarations

| declaration | context (own binders) | README | elaborated type agrees | computed |
|---|---|---|---|---|
| `HasUnitPBasis p t` | `p : ℕ`, `R` comm. ring, `t : R` | 1.2(a), (PB) | yes | zero ring: all three fields hold (README Check agrees); `R = 𝔽_p` perfect, `t = 1`: `1 = 1^p·t^0 = 0 + 1^p·t^1`, not injective, so not (PB) |
| `HasUnitPBasis.coeff` | same | 1.2(a) | yes | inverse of the bijection; `𝔽_p[T^±]`: `coeff(T^p) = (T, 0, …)` |
| `HasUnitPBasis.pi` | `[Fact p.Prime]` gives `0 < p` | 1.2(a) | yes | `π(T^p) = T`, `π(1) = 1`, `π(T) = 0` |
| `HasUnitPBasis.euler` | same as `coeff` | 1.2(b) | yes | `δ(T^j) = j·T^j`; `δ(1 + T) = T` |
| `cartier_surjective` | `[Fact p.Prime]`, `[IsStrictlyHenselianLocalRing R]`, `Fintype I`, `L` linear | 2.4(5) | yes | `I = ∅`: trivial; `|I| = 1`, `L = λ`: `y = c^p` gives `c − λc^p = z`, polynomial `λX^p − X + z` with derivative `−1`, root in the residue field (degree `p` if `λ̄ ≠ 0`, else `X = z̄`), lifts; general `I`: `c ↦ c − L(c^(p))` étale endomorphism of `𝔾_a^I` with Jacobian `1`, onto over a separably closed field |
| `cartier_units_complex` | `[Fact p.Prime]`, any `R` with (PB) | 2.4(6)–(8) | yes | `𝔽_p[T^±]`: units `cT^n`; `a ↦ a^p` injective; `a⁻¹δa = n`, zero iff `p ∣ n` iff `a` a `p`-th power; `π(n) = n` |
| `cartier_units_exact` | adds strictly henselian | 2.4(9), (10) | yes | (9) holds already for local `R` (rank-one module `ker(δ − b)` over `R^p` is free); (10) fails on `𝔽_p[T^±]` (`(πb − b)_0 = 0`), holds when `x^p − x = −c` has a root: `b = x^p`, `πb − b = x − x^p = c` |

### Adversarial pass

| statement | instances | values on each side | result |
|---|---|---|---|
| 1.1(b) chain formula | `p = 2`; `p = 3`; `a = x`, `E = d/dx` on `𝔽_p[x]` | `D²x_0 = Da·x_1 + a²x_2`; `D³x_0 = D²a·x_1 + 3a·Da·x_2 + a³x_3`; `(xE)^p = 0 + x·E` | true |
| 1.1(b)(ii) | `u = T`, `D = T·d/dT` | `u⁻¹D^p u = 1`; `1^p + D^(p−1)(1) = 1` | true |
| 1.1(f) localisation iff | `Q = S` (unit ideal), `Q ∩ R = R` | both sides false (no `s ∉ Q`) | true |
| 1.2(b) `δ^(p−1)x = x − (πx)^p` | `x = 1 + T`; `x = T^p` | `T = (1 + T) − 1`; `0 = T^p − T^p` | true |
| 1.2(d) | `E = t⁻¹D`: `E^(p−1)(t⁻¹) = (−1)^(p−1)(p−1)!·t^(−p) = −t^(−p)` (also `p = 2`) | `E^p = t^(−p)D − t^(−p)D = 0` | true |
| 1.2(e) localisation | relation `Σ(c_i/m)^p t^i = 0` | `Σ(n c_i)^p t^i = 0`, so `n c_i = 0` | true |
| 1.2 *Lifting* | `C → R` square-zero and `p`-killed kernel | `C = R ×_k C/p` (`p` regular on `R`); section `Σc_i^p t^i ↦ Σx_i^p u^i` well defined (`(x + b)^p = x^p`) and multiplicative (`u^p = (lift of t)^p`) | true |
| 1.2 Check, two-element basis | `ℤ[T^±, X]` | `g(X)` free | true |
| 1.6 | `r = 0` (perfect `R`); `t = (T, T²)` for `p = 2` and `p > 2` | every clause holds trivially; two expansions of `T²` in both cases | true |
| 2.3(b) scaling | `𝔾_a`, `p = 2, 3` | `(aD)(av) = a²Dv + (aDa)v`; `(aD)²(av) = a³D²v + 3a²Da·Dv + (aD)²(a)·v` | true |
| 2.3(d) | `𝔾_a`; `𝔾_m` | `D^(p−1)v`; `v^p + D^(p−1)v` = 1.1(b)(ii) | true |
| 2.3(e) | `B = R[z^±]`, `F = rz·d/dz` | `F^p z = r^p z` | true |
| 2.4(3) | `𝔾_m`, `J = id`; `J = 0` | `(π − 1)(a⁻¹δa) = 0`; `C(dlog T) = π(1) = 1 ≠ 0` | true, (Cross) needed |
| 2.4(5) route | `C(x^(p))` | `π(x^(p)) − L(x^(p)) = x − L(x^(p))` | true |
| 2.4 Check, twisted action | `X = Spec 𝔽_p[T^±]`, `μ_p` | twisted: both `(T − T^p)e ⊗ ω`; plain: `(T^p − T^(p²))` against `(T − T^p)` | true |
| 2.7 Check | `R′ = R[x]/(x^p − x + 1)` | `π(x^p) − x^p = x − x^p = 1` | true |
| 2.8 | `𝔾_m` (`V = id`); `𝔾_a` (`V = 0`); `v = T` over `𝔽_p[T]` | `v^p = Frob_*(v)`; `0 = 0`; `T^p` against `dV v = T` | true, twist needed |
| 2.8 computation | `d^(⊗p) ∘ N = p!·d^(⊗p) = 0`; `d^(⊗p)(c·h^(⊗p)) = c·d(h)^p` | coefficient of `dV(Frob_* w)` is the `p`-th convolution power of `d` | true |
| 3.5(c) (Cartier) against (vectors), (pc on vectors), (restricted power) | `e = i(w)`, `D^p = D` | `P − D^(p−1)P − P^p = −(w·coord_s(dV v))^p + (w^(p)·c)^p = (pc(i w)·c)^p` | consistent |
| 3.5 Check | `X = Y = 0` | `P = u⁻¹Du`, `P − D^(p−1)P − P^p = 0` | true |
| §2.5 unit, (2) | `d(δ^(p−2)b) = δ^(p−1)b·dt/t`; `C⁻¹((πb)dt/t) = (πb)^p t^(−p)·t^(p−1)dt` | `= (b − (πb)^p)dt/t`; `≡ b·dt/t` | true |
| §2.5 unit, (4) local case | `D = t⁻¹δ`, `a = −t⁻¹b`, `b = Σc_i^p t^i` | `D^(p−1)(−t⁻¹b) = c_0^p t^(−p)`, so `t^p(a^p + D^(p−1)a) = (πb)^p − b^p` | true |
| §2.5 unit, negative control | `𝔽_2[ε]/(ε²)`, `t = 1 + ε` | squares `= 𝔽_2`; `0 = ε²·1`; not reduced | true |
| §RG2.3.11 unit | `f = id` on `𝔾_a`; `ℤ/2`; `𝔾_m`, `f = x^p`; `𝔽̄_q` with Frobenius | `Φ = 0`; `Φ = 1`; `Φ(x) = x^(1−p)` onto; `Φ(x⁻¹) = x⁻¹F(x)` | true, both hypotheses needed |
| §A4.15 unit | `Y = α_p`, `X = 0`; `μ_p` over `ℤ`; trivial `B` | `G_B = 𝔾_a`; `Lie = {b : pb = 0}`, `0` over `ℤ`, `𝔽_p` over `𝔽_p`; `X × V(ω_Y)` | true |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §0.3 | main | yes | `Derivation.pPow`, `Derivation.pPow_smul` at the pin |
| 1.1 | PCurvature §1.4 | main | yes | `Derivation.pow_add_iterate_eq_of_unit` |
| 1.1 | AbelianDualityAndLifting §1.1 (a), (g) | board design | yes | |
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes | |
| 1.2 | PCurvature §§2.0, 2.1 | main | yes | comparison only |
| 1.2 | SchemeAndStackFoundations §0.29 | main | yes | |
| 1.2 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | unit of this package | yes | next free id after §2.4 |
| 1.2 | CrystalsAndSyntomicWindows §1.1 (a), (c), (h) | board design | yes | |
| 1.2 | AbelianDualityAndLiftingPartII §1.1 (b) | board design | yes | |
| 1.6 | SchemeAndStackFoundations §0.29 | main | yes | |
| 2.3 | PCurvature §§0.2, 0.3 | main | yes | |
| 2.3 | CrystalsAndSyntomicWindows §2.3 (g) | board design | yes | |
| 2.3 | AbelianDualityAndLifting §1.1 (g) | board design | yes | |
| 2.4 | PCurvature §2.3 | main | yes | `Derivation.exists_unit_horizontal_iff` |
| 2.4 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | unit of this package | yes | |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (§RG2.3.11) | unit of this package | yes | next free id after §RG2.3.10 |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (g) | board design | yes | |
| 2.8 | ShimuraCompactifications §6.18 | main | yes | flat of finite presentation; smooth and quasi-compact separated gives it |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | |
| 2.8 | AbelianDualityAndLifting §3.5 (a) | board design | yes | `G` smooth |
| 2.8 | CrystalsAndSyntomicWindows §2.3 (a), (b) | board design | yes | see C01 |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15) | unit of this package | yes | next free id after §A4.14 |
| 3.5 | CrystalsAndSyntomicWindows §2.3 (a), (b), (d)–(i) | board design | yes | |
| 3.5 | CrystalsAndSyntomicWindows §3.4 | board design | yes | class (AS), four clauses |
| 3.5 | AbelianDualityAndLifting §1.1 (b), (f) | board design | yes | |
| 3.5 | AbelianDualityAndLifting §2.4 | board design | yes | |
| 3.5 | AbelianDualityAndLifting §3.5 (a), (b) | board design | yes | |
| 3.5 | AbelianDualityAndLifting §3.6 (a), (c) | board design | yes | |
| 3.5 | AbelianDualityAndLiftingPartII §1.2 (b), (c), (e) | board design | yes | |
| §2.5 unit | GaussManinAndKatzPCurvature §2.2 | main | yes | §2.2(1) asks no smoothness |
| §2.5 unit | PCurvature §§0.3, 1.4, 2.3 | main | yes | |
| §RG2.3.11 unit | ReductiveGroupsPartII §RG2.3.7 | main | yes | *lang-theorem* (a) |
| §A4.15 unit | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | |
| §A4.15 unit | AbelianSchemesAndArithmeticModuli Layer A2 | main | no | R01 |
| §A4.15 unit | SchemeAndStackFoundations §1.15 | main | yes | torsors |

The citations outside needs lines were opened as well: KTheoryFiniteLocalFields §3.0, CrystallineCohomology
§CR.4.8 (its sequence with `1 − F`), ReductiveGroups §7a.2 and Layer 9E, AbelianSchemesAndArithmeticModuliPartII
§P1.1, GroupSchemesOverABase (its scope sentence on restricted Lie algebras), DivisorClassesOnSurfacesOverFiniteFields
§§10.6 and 10.7 (board package): each exists and says what the README reports.

Sources. Milne, *Arithmetic Duality Theorems*: III Theorem 5.6 (p. 268, MilneADT line 9663), Lemma 5.8
(pp. 269–270, line 9703), the action of `O_X` on the forms of `X′` (p. 270), Example 5.9 (p. 270, line 9722),
Proposition B.4 and Corollary B.5 (pp. 314–315, lines 11279, 11317): as reported. SGA 3, Exposé VII_A: 4.2.1
(p. 470, SGA3-VIIA line 1251; the bijectivity for flat modules is its last paragraph), 4.3 (p. 471), 4.3.3
(pp. 472–473), 6.1 (p. 482, line 1873): as reported. OAI26TCD §13.2.1 and §13.2.2 with Lemma 13.7 (lines
3170–3226): as reported. OAI26lib, CartierSpec.lean: `Cross` and the class with ten fields, hypotheses as in
2.4 (strict henselianity and smoothness in the fourth field only; none but strict henselianity in the fifth).

Ownership: no roadmap on main or at an open head states `dlog` of a point along a derivation, unit `p`-bases
of rings, `Θ_D`, or the three units' statements (searched by object); `HasUnitPBasis` is new at the pins
(`TauCeti.IsPBasis` is for fields; `TauCeti.sum_pow_mul_pMonomial_bijective` proves the bijection for
integrally closed domains with dual coordinates and is cited as an instance of 1.6).

Filed text: 5 sections compared; departures: R01 (the citation of AbelianDualityAndLifting's Addition 7 in the needs of §5, board issue 45402, is carried in prose only).

Source independence: 9 passages compared with 4 sources, none shared (longest run 5 words, "strictly henselian and A smooth", OAI26lib line 22); largest share OAI26lib, about 60 of 75 locators; contents compared with OAI26lib: one file of it could be read, so the comparison of arrangement rests on the folder names the Provenance section gives (the order 1.1, 1.2, 2.3, 2.4, 3.5 is forced by the needs lines: 1.2 needs 1.1, 2.3 needs both, 2.4 needs 2.3, 3.5 needs 2.4): independent as far as read.

Research link: (Cart), (Pulse) and (RV) are steps of the OpenAI collection's formal proof (2026) that a primary part of Ш is finite for abelian varieties over global function fields; the units sequence is the ring form of Milne (2006), III, Example 5.9. Rests on the README Summary and 2.4, and on MilneADT.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics: (Cart), (Pulse), (RV) and their notions are carried by github.com/openai/math, unrefereed. Field: arithmetic geometry. 2.7 and 2.8 generalise them by routes from SGA 3, Exposé VII_A (SMF 2011, read). No author match. Fit: Tau Ceti has `Derivation.pPow`, strict henselisations, invariant derivations.

## Not verifiable

- The Provenance section's file and declaration names of OAI26lib other than CartierSpec.lean (about 55
  files): only that file was available to me as text. The statuses "proved in the formal library" for 1.1–2.3 and
  3.5 rest on them and stay as filed.
- The clause-by-clause routes of 3.5(a), (d) (steps 5–8) and of 2.3(a), (f): the library's routes, whose
  files were not read; the statements were tested on `X = Y = 0`, on `𝔾_a`, `𝔾_m` and for consistency among
  the ten laws only.
- The printed page numbers of OAI26TCD (p. 64, pp. 64–65): the extraction shows page markers, which agree,
  but no running head was read.
- The three family suppliers (CrystalsAndSyntomicWindows, AbelianDualityAndLifting,
  AbelianDualityAndLiftingPartII) were read as accepted designs on the board, not as packages; their clause
  letters may still move.

## Questions for the author

- 2.8 is stated with a complete route but no locator for the identity itself. It is classical for the
  Frobenius kernel (the `p`-map of the Lie algebra of a commutative group against Verschiebung); is there a
  statement in Demazure–Gabriel or in SGA 3, Exposé VII_A, §7 that could be cited beside the route? I could
  not open either at that place.

## Source issues

- **Misprint** in MilneADT at III, the paragraph after Lemma 5.8, printed p. 270: the source says that property (ii) of the lemma shows the operator to be `p⁻¹`-linear; it should be property (i), the rule for `f^p·ω`; affects nothing.

## For the human reviewers

- Licence: `HasUnitPBasis` and the three theorems of `Suggested.lean` state what the structure `PB` and the fields `injective₁` … `surjective₁` of the class `Cartier` state in github.com/openai/math, lean/OAI/…/SyntomicCohomology/CartierSpec.lean (Apache-2.0); names, binders and form differ.
- Not tested: OAI26lib has the largest share of the locators and only one of its files (CartierSpec.lean) could be read; wording and arrangement were compared with that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e5b8db33549d60fcf8f3350975d579036bbbf721", "job": "RT-CrystalsAndSyntomicWindowsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
