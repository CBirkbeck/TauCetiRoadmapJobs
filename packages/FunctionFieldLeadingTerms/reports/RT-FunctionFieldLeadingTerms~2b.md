<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48368#issuecomment-8152863088 -->
Red team round 2 pass b (claude) of 88c3750

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources (OAI26TCD at Theorem 1.2 and the paragraph before it, Definition 13.5, Lemma 13.12 and its proof; OAI26lib at IntegralCellularCohomology/Rational.lean; deligne-weil-i at (1.14.1)–(1.14.3)), none shared beyond what the mathematics forces (longest shared run seven words, a list of properties of a polynomial, OAI26TCD line 3476); largest share OAI26lib, 25 of 28 locator groups; contents compared with the folder and file list of OAI26lib as the References give it: independent. Only one of that library's 34 cited files was readable in this pass (see Not verifiable).

**Research link:** Layer 4 states Grothendieck's cohomological formula for the L-function of the Tate module of an abelian scheme (Deligne 1974, (1.14.3)); Layers 4 and 5 give the `ℓ`-adic leading-term reading behind the Birch–Swinnerton-Dyer formula over function fields of OpenAI (2026), Theorem 1.2 and Lemma 13.12. Rests on the README's Provenance and on both texts, read at those locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the classes of rationality, cells and the twisted length test, carried by github.com/openai/math (lean/OAI, FunctionFieldBSD), not refereed. Field: arithmetic geometry. No author of a source matches the pull request's author. The lowest rung (1.1–1.4, 3.10) stands directly on the pins.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. Accepted; two small corrections and one format note, none blocking. Both
findings of round 1 that concerned the route of 2.25(d) are repaired; the finding on the form of the
supplier citations is repaired for NeronModelsAndHeights and, since AbelianDualityAndLifting has
become readable in the meantime, can now be completed for that roadmap too (C01). No repair
introduced an error. The full pass was run again: every statement, Check and worked example I
recomputed holds as written, the two theorems of `Suggested.lean` are true as typed, every supplier
citation resolves to a section that states what is used, and the filed text is carried.

Source independence: 8 passages compared with 3 sources (OAI26TCD at Theorem 1.2 and the paragraph before it, Definition 13.5, Lemma 13.12 and its proof; OAI26lib at IntegralCellularCohomology/Rational.lean; deligne-weil-i at (1.14.1)–(1.14.3)), none shared beyond what the mathematics forces (longest shared run seven words, a list of properties of a polynomial, OAI26TCD line 3476); largest share OAI26lib, 25 of 28 locator groups; contents compared with the folder and file list of OAI26lib as the References give it: independent. Only one of that library's 34 cited files was readable in this pass (see Not verifiable).

Research link: Layer 4 states Grothendieck's cohomological formula for the L-function of the Tate module of an abelian scheme (Deligne 1974, (1.14.3)); Layers 4 and 5 give the `ℓ`-adic leading-term reading behind the Birch–Swinnerton-Dyer formula over function fields of OpenAI (2026), Theorem 1.2 and Lemma 13.12. Rests on the README's Provenance and on both texts, read at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the classes of rationality, cells and the twisted length test, carried by github.com/openai/math (lean/OAI, FunctionFieldBSD), not refereed. Field: arithmetic geometry. No author of a source matches the pull request's author. The lowest rung (1.1–1.4, 3.10) stands directly on the pins.

## The findings of round 1, at this head

| earlier remark | state | witness at this head |
|---|---|---|
| pass a, first finding (P2), and pass b, first small correction: the `*Needs:*` lines cite six family suppliers in a parenthetical form the section check does not read | partly repaired | 1.27, 1.5 and 2.25 now read "NeronModelsAndHeights §1.1 (clause (b)) and NeronModelsAndHeights §2.2 (clause (a))", "NeronModelsAndHeights §1.1" and "NeronModelsAndHeights §1.1 (clause (b))", and the section check reads that roadmap at the head of its open pull request (output below). The repair kept the parenthetical form for the other five because the check refuses a citation of a roadmap it cannot read. That reason still holds for NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI and AbelianDualityOnTori (no README on main or in an open roadmap pull request). It no longer holds for AbelianDualityAndLifting: C01. |
| pass a, second finding (P2), and pass b, first finding (P2): the route of 2.25(d) took compact support as a fibre over the henselian local fields, and the step from Galois groups to cohomology, from sections that do not state them | repaired | The route now reads "(EtaleCohomologyFoundations Layer EC.5, the section on compact support on a curve as a fibre over the henselian local fields that AbelianDualityOnTori adds, for the field `k_p`, `X = ℙ¹_k̄` and the two ends)" and "(SchemeAndStackFoundations §2.15, its comparison with Galois cohomology)"; both are on the `*Needs:*` line of 2.25, in Layer 2's Dependencies and in the two supplier paragraphs, and 2.7's line has "SchemeAndStackFoundations §§2.11 and 2.15". I read the added unit in the AbelianDualityOnTori package on the board's main branch (at the end of Layer EC.5; any field `k`, proper `X`, closed points with discrete valuation rings, torsion stalks): its hypotheses hold for `ℙ¹` over `k_p`, the points `0`, `∞` and a torsion `B_U`. The new sentences on the bridge class in 2.7 (the local form for a `P` that need not be proper) are true: a strictly henselian local scheme has the cohomology of its closed point, and SchemeAndStackFoundations §2.15 states the three inputs named. |
| pass a, first small correction (the later parts named as existing roadmaps) | disputed by the repair; the reason holds | FunctionFieldLeadingTermsPartIV, PartII and PartIII stand after this roadmap in the merge order on the board's main branch with designs there; §3.9(b) of the Part IV design states and proves the class of the sign, as the filed status of §5 (board issue 45410) says. |
| pass a, second small correction (the instance of the class of cells) | repaired | Status of 2.7: "its instance a known theorem, by the route above through 2.25, and not a target of this roadmap: no section states that the cells of a cut are cells for `(p, ℓ)`"; this is the filed status (a class, applied). |
| pass a, first format note (a published locator for 4.23(b)) | repaired | "Deligne, *La conjecture de Weil. I*, (1.14.1)–(1.14.3), p. 279": the three displays are on the page whose running head prints 279 (deligne-weil-i lines 230–239), and (1.14.3) is the alternating product over `H^i_c` with the exponents `(−1)^(i+1)`. |
| pass a, second format note (bases are defined in the Conventions of the supplier) | repaired | "Bases and their function fields are those of the Conventions of DivisorClassesOnSurfacesOverFiniteFieldsPartIII, and windows those of its §1.1, clause (c)"; both are where it says at that roadmap's open head. |
| pass a, third format note (`g` on a disconnected base) | repaired | Route of 4.23(b): "The relative dimension `g` of `A` is locally constant on `X`, and over each of the finitely many open and closed parts of `X` where it is constant `A[ℓ^n]` is finite étale of rank `ℓ^(2gn)`". |
| pass b, second small correction (two consumer entries) | repaired | The entries for Parts III and IV now agree with the contracts of their designs on the board's main branch (Part III: §§1.1(b), 1.2, 1.3(a)–(c), 1.5(a), (b), 3.10(a), (b), 5.16, 5.20(a), 2.7(e), 4.23(d), 5.20(c); Part IV: §§1.1(b), (c), 1.2, 1.3(a), 1.5(b)). |
| pass b, format note (1.3(b) called a headline) | repaired | Conventions, "Acceptance test": "the second headline, the length identity for two-term complexes over `ℤ_ℓ` (3.22, `ellLength_twoTerm`) … and the last equality of the third headline (5.24(c))". |

## C01 — The citations of AbelianDualityAndLifting on five `*Needs:*` lines are still in the form the section check passes over, although that roadmap can now be read.

The repair of round 1 kept "AbelianDualityAndLifting (its section §1.1, …)" in parentheses because
the section check refuses a citation of a roadmap that has no README it can open. Since then
AbelianDualityAndLifting has become an open roadmap pull request (9810), so a renumbering of its
§1.1 or §2.3 would go unseen by the check for no reason. I tested it on a copy of the README with the
line of 1.26 written `AbelianDualityAndLifting §1.1 (with the commutative groups and Cartesian arrows
of its Conventions)` and the line of 4.13 written `AbelianDualityAndLifting §§2.3 and 9.97 (the
clause on étale multiplication)`, 9.97 being a control that does not exist: the check read
AbelianDualityAndLifting at the head 71c17c1 of that pull request, resolved §1.1 and §2.3 and
reported the control alone. I also opened the sections there: the Conventions define commutative
groups, Cartesian arrows, good groups and abelian schemes; §1.1 has clause (a3) (good projective
commutative groups are the projective abelian schemes) and clause (b) (dual pairs, a condition on
fibres); §2.3 has the clause on étale multiplication for every smooth commutative group and every
integer invertible on the base.

The change, for the port: write the five citations in the usual form, as was done for
NeronModelsAndHeights (in 1.26 "AbelianDualityAndLifting §1.1 (with the commutative groups and
Cartesian arrows of its Conventions)", line 359; in 1.27 "AbelianDualityAndLifting §1.1 (clauses
(a3) and (b), …)", line 410; in 1.5 "AbelianDualityAndLifting §1.1", line 444; in 4.13
"AbelianDualityAndLifting §2.3 (the clause on étale multiplication)", line 1147; in 4.23
"AbelianDualityAndLifting §1.1 (clause (a3))", line 1317), and take AbelianDualityAndLifting out of
the list of the Conventions bullet "Citations" (line 71). It does not block: nothing is false today,
the Dependencies paragraphs and the supplier contracts carry the edge in the usual form, and the
dependency check is clean.

## C02 — The remark 4.15(b)(ii) uses "finite-model coefficient sheaf" without the gloss the filed text gave for it.

The filed §15(b)(ii) (board issue 45410) says in a parenthesis what the word means (on the strata
where the sheaf is lisse it has a lisse integral lattice over the integers of a finite extension of
`ℚ_ℓ`, the sense of DeligneWeightsAndPurity §5.2) and that §1.10 of that roadmap does not define
it. The README's 4.15(b)(ii), line 1206, has the word alone, and so has the supplier paragraph (line
1878); a reader who opens DeligneWeightsAndPurity §1.10 finds the word used once and not defined.
The content is not lost: the route of 4.23(b) says which property is relied on ("a lisse `ℚ_ℓ`-sheaf
with the integral lattice `T_ℓA` on all of `X`", line 1293). Restoring the parenthesis in 4.15(b)(ii),
or a pointer there to the route of 4.23(b), would let the remark be read on its own. I count this as a
gloss, not a filed statement, so it is no departure.

## N01 — `Suggested.lean` states targets of Layers 1 and 3 with no `/-! ## Layer k: … -/` comment between them; the order is the README's.

## Verified sound

Counts: 6 declarations of `Suggested.lean` read with their elaborated types; 26 numbered sections
read in full with the Conventions, Provenance, Scope and supplier paragraphs (all 1910 lines); 62
Check bullets read, of which the ones in the table below were recomputed; 4 source locators verified
(deligne-weil-i (1.14.1)–(1.14.3) with printed page 279; OAI26TCD Theorem 1.2 on printed page 2,
Definition 13.5 on page 64, Lemma 13.12 with its proof on page 70) and one declaration of OAI26lib
(`rational` and the instance of `GmRational`, with the three class hypotheses and the choice of a
prime above `p` that the route of 4.15(a) describes); 66 supplier citations checked (table below);
41 library names searched at the pins.

### Declarations of `Suggested.lean`

| declaration | context | compared with | instances and values | result |
|---|---|---|---|---|
| `Fraction` | `(R : Type*) [CommRing R]`, no section variable | 1.1(a) | `(1, 1 − X)`: both constant terms `1` | agrees |
| `Fraction.eval` | `{K} [Field K]` | 1.1(a) | `(1, 1 − X)` at `1`: `1/0 = 0`; at `2`: `−1` | agrees |
| `Fraction.IsLead` | `{K} [Field K]` | 1.3(a) | `((1 − X)², 1 − 2X)`: `m = 2`, `n = 0`, `Q(1) = −1`, lead `(2, −1)`; `(1, 1 − X)`: `(−1, 1)`; powers of `X − 1` would give `(−1, −1)` | agrees |
| `Fraction.IsLead.valuation_eval_probe` | `{ℓ} [Fact ℓ.Prime]`, `L : Fraction ℚ_[ℓ]`, `r : ℤ`, values in `ℤ` (`Padic.valuation`) | 1.3(b) | `(1 − 3X, 1)`, `ℓ = 2`: `−2(1 + 3·2^(m−1))`, valuation `3` at `m = 1` and `1 = v₂(−2)` for `m ≥ 2`; `(1 − 4X, 1)`, `ℓ = 3`: `−3(1 + 4·3^(m−1))`, valuation `1` | true; "eventually" is needed |
| `ellLength` | `(ℓ : ℕ) (H : Type*)` | Conventions | infinite `H`: `padicValNat ℓ 0 = 0`; `S₃`: `1` at `2`, `1` at `3` | agrees |
| `ellLength_twoTerm` | `{ℓ} [Fact ℓ.Prime] {ι κ} [Fintype] [DecidableEq]`; `m₀` before `d`; `PadicInt.valuation` in `ℕ`, cast | 3.22 | `ι` a point, `κ` empty, `F₁ = (1)`: `m − 0 = m − 0`; `d = id`, `F₁ = F₂`: `0 = 0`; `m = 0` is excluded by choosing `m₀ ≥ 1`; `k` is fixed by its hypothesis, `mkQ` being onto | true; `m₀` depends on `F₁`, `F₂` only |

The elaborated type of each of the six was compared with its README statement: every binder is in
the declaration's own signature. No Lean was run in this pass. One-tactic probe: neither theorem
follows from one library lemma, and the three definitions are those the two statements need; no
padding. Headlines (Summary): rationality and independence of `ℓ` on every base (4.23, not statable),
the length of a twisted square (3.22, stated), the étale twisted length test (5.24, not statable; its
last equality 1.3(b) stated), the formal library's route (4.15(a), 5.20(b), not statable); the module
docstring names each with the missing carriers, and its claims about the pins hold (Tau Ceti has
extension by zero on the étale site and Mathlib `ℓ`-adic cohomology of a scheme; neither has
compactly supported étale cohomology with Frobenius, Euler products over closed points or Frobenius
polynomials of fibres; Tau Ceti's geometric Frobenius is that of an affine group over a finite field,
not an action on Tate modules of fibres).

### Statements, with the values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1(b), sign against Tau Ceti | `(1, 1 − aX)` | `gh_n = a^n`; `signedLogDerivCoeff n = (−1)^n·coeff_n(u′/u)` at the pin, so `gh_(n+1) = (−1)^n` times it | holds | none |
| 1.1(c), (d) | `(1 − X^p, 1)` over `𝔽_p` | all `gh_n = 0`, not cross-equal to `1` | hypothesis needed | none |
| 1.2 | swap matrix; `(a)` | `1 − X²`, `gh₂ = −2 = −tr(A²)`; `gh₁ = −a` | holds | none |
| 1.3(c) | `P = (X − c)^k R` | `k·m + k·v(c) + v(R(c)) ≤ (k + 1)m` once `m ≥ k·v(c) + v(R(c))` | holds | none |
| 1.4 Check | roots of `X² − X − 1` in `ℚ₁₁` (`4² ≡ 5`) | `gh_n = −(α^n + β^n)`; `(1 − X − X², 1)` cross-equal | holds | none |
| 1.26, 1.5, 4.13, 4.15, 4.23 Checks (one convention in five places) | constant `E`, `#E(𝔽_p) = p + 1 − a`; `p = 2`, `y² + xy = x³ + x² + 1` | fibre trace `a/p`; over a point `(1 − (a/p)X + X²/p)⁻¹`; over `𝕋_p` `gh_n = (α^n + β^n) − (α^n + β^n)/p^n = (p^n − 1)(α^n + β^n)/p^n`, numerator on `H¹_c = V`, denominator on `H²_c = V(−1)` with eigenvalues `p/α = β`, `p/β = α`; values at `1`: `#E/p`, `#E`; lead `(0, 1/p)`; two points, `a = 1`, `gh₁ = 1/2 ≡ 2 mod 3`; over `𝔸¹` `(1 − aT + qT²)⁻¹` | all five agree with one another and with the trace `a/q` of NeronModelsAndHeightsPartII §1.1 | none |
| 2.6 Checks | `ℤ/4 ⊕ ℤ/2` at `n = 4`; `A ↦ A[ℓ]` on `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` | `tr₄(id) = 0`; `ℤ/ℓ → ℤ/ℓ → ℤ/ℓ` with zero second map | hold | none |
| 2.7(d) (trace), sign and direction | constant sheaf; `μ_(ℓ^k)` | `p^r − 1` points, `−1 + p^r`; with `F = p^(−r)` on stalks: `(p^r − 1)p^(−r) = −p^(−r) + 1` | sign and geometric convention hold | none |
| 2.7(g), chart condition | characteristic `3`, `ℤ/2`, disks `T ↦ X²`; standard disks | orders `4` and `2`; `2` and `2`, and in degree `2` both `ℤ/2` | holds | none |
| 2.25(b), (c) | `Z = {1}`; `p = 2`, three geometric points; `Z = ∅`; `ℓ = p` | ranks `(1, 1)`, `d = 0`; ranks `(3, 3)` (Euler characteristic `(2 − 3) − 2`), `tr(φ | C₂) = 2`, `tr(φ² | C₂) = 12`, alternating trace `2^r − 1`; `C₂ = 0` against `H²_c ≠ 0`; `C₁` infinite | hold; `M[ℓ] = ℓ^(k−1)M` forces every cyclic summand to be `ℤ/ℓ^k` | none |
| 2.25(d) | `E_v = L_p^g`, `k_p((X))` | both henselian with completion `k_p((X))`, both contain the henselisation of `k_p(T)`; the added section of EtaleCohomologyFoundations applies with `k = k_p` | holds | none |
| 3.9(a) | `ℤ/ℓ^n`; constant `ℤ/ℓ` | `j = ℓ^m`, image `ℓ^m ℤ/ℓ^(n+m)` the kernel of reduction; kernel of `H_(n+1) → H_1` is `0` while `H_n ≠ 0` | criterion holds, and fails where it should | none |
| 3.10(b) | size one, all cases by valuations `α, β, υ, ν` with `ν + α = β + υ`; 877 random `2 × 2` squares at `(ℓ, n) = (2, 2), (2, 3), (2, 4), (3, 2), (3, 3)`, with `u`, `v` perturbed by maps that do not lift | `min(α, υ) − min(β, ν) = α − β` in every case; no failure under cost `⌊n/2⌋`; 202 failures among the squares outside that hypothesis | holds, and the cost hypothesis is needed | none |
| 3.10(c) | `x ↦ x^p` on `𝔽_p⟦t⟧/t^n` | image contains `1`, not `t` | linearity needed | none |
| 3.22 | `ℤ_ℓ → 0`; `d = id` | `m = m`; `0 = 0`; `C·m ≤ ⌊m²/2⌋` for `m ≥ 2C` | holds | none |
| 4.12(b) against 3.9(b) | `F_n = A[ℓ^n]` | second map `ℓ^n : F_(n+m) → F_m` is the transition; transition `ℓ^m` then inclusion is `ℓ^m` | the definition is met | none |
| 4.23(b), (c) | `Spec k`; `𝔸¹`; empty `X` | sign `(−1)^(0+1)`; `H²_c = V(−1)`; `L = 1` | holds | none |
| 5.16, 5.17, 5.18(d), 5.19 Checks | `geo = ℤ` in degree `0`, then `1`; `ar = geo = ℤ`; `U = 0`, `L_v = D_v = ℤ`; `Y = ℤ/ℓ^(2n)` | `m`, then `−m`; `ℤ/n` against `0` on `H²`; `ℤ²` against an acyclic total complex; `H¹ = ℤ/ℓ^n` | hold | none |
| 5.24 Check and route | `𝔽₃`, `y² = x³ − x`, `ℓ = 2`; truncation `[P¹/im d⁰ → ker d²]` | four points, `a = 0`; `4(1 + 2^(m−1) + 2^(2m−2))/3` and `4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both of valuation `2` for `m ≥ 2`; torsion-free because `H¹(T)[ℓ] = 0` | holds | none |
| 1.5(b), plausibility of the class | weights of `H¹_c` and `H²_c` | numerator: eigenvalues of absolute value at most `1`, cofactor at `1` positive; denominator: Weil numbers of weight `1` of an abelian variety, value at `1` its number of points | no instance against it | none |

### Supplier citations of the `*Needs:*` lines

Read this round: NeronModelsAndHeights, AbelianDualityAndLifting and
DivisorClassesOnSurfacesOverFiniteFieldsPartIII at the heads of their open roadmap pull requests;
NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindowsPartVI and AbelianDualityOnTori in their
packages on the board's main branch; CrystalsAndSyntomicWindows in its design there; the others on
main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | yes | yes | traces of powers against the coefficients of `charpolyRev`, every commutative ring |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | yes | yes | fields `k ⊆ L`, `Q(0) = 1` |
| 1.26 | NeronModelsAndHeightsPartII (its section §1.1, clause (a)) | yes | yes | trace as minus the subleading coefficient, `0` in degree `0` |
| 1.26 | AbelianDualityAndLifting (its section §1.1, with its Conventions) | yes | yes | C01 |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clause (c), finitely many points in a finite local ring |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | windows, clause (c) |
| 1.27 | AbelianDualityAndLifting (its section §1.1, clauses (a3) and (b)) | yes | yes | C01 |
| 1.27 | NeronModelsAndHeights §1.1 (clause (b)) | yes | yes | `Line_p` |
| 1.27 | NeronModelsAndHeights §2.2 (clause (a)) | yes | yes | Néron model with a cartesian arrow along `η` |
| 1.5 | NeronModelsAndHeights §1.1 | yes | yes | |
| 1.5 | NeronModelsAndHeightsPartII (its section §1.1) | yes | yes | |
| 1.5 | AbelianDualityAndLifting (its section §1.1) | yes | yes | C01 |
| 2.6 | AbelianDualityOnTori (its section §1.2, clause (a)) | yes | yes | finite locally constant |
| 2.7 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (e)) | yes | yes | banks, cospans and pockets |
| 2.7 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes | yes | returning elements and the geometric rings |
| 2.7 | AbelianDualityOnTori (its sections §§1.1, 1.3 and 1.13) | yes | yes | §1.13 over `𝔽_p`, as the route says |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes | yes | hypotheses as restated |
| 2.7 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0 and F.3 | yes | yes | |
| 2.7 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | clause (b), affine |
| 2.7 | SchemeAndStackFoundations §§2.11 and 2.15 | yes | yes | finite direct images; Gabber, fields, limits |
| 2.7 | DefectOfValuedFields §4.1 | yes | yes | Krasner over a henselian field |
| 2.8 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes | yes | |
| 2.8 | EtaleCohomologyFoundations §F.10.1 | yes | yes | |
| 2.25 | NeronModelsAndHeights §1.1 (clause (b)) | yes | yes | |
| 2.25 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes | yes | |
| 2.25 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (e)) | yes | yes | |
| 2.25 | AbelianDualityOnTori (its sections §§1.3 and 1.13) | yes | yes | |
| 2.25 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6 and F.10.2 | yes | yes | |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 (its section on compact support on a curve as a fibre over the henselian local fields) | in the AbelianDualityOnTori package, as a unit at the end of that layer | yes | every field, proper `X`, torsion stalks |
| 2.25 | DefectOfValuedFields §4.1 | yes | yes | |
| 2.25 | SchemeAndStackFoundations §2.15 | yes | yes | field cohomology as Galois cohomology |
| 3.9 | AbelianDualityOnTori (its section §1.2, clause (a)) | yes | yes | |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes | yes | its `ℤ_p`-local systems, for every prime; remark |
| 3.9 | EtaleCohomologyFoundations §F.4.1 | yes | yes | remark |
| 4.12 | AbelianDualityOnTori (its sections §§1.1, 1.3 and 2.7) | yes | yes | §1.3 (b)–(e), §2.7 (b) |
| 4.12 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (f)) | yes | yes | |
| 4.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | stated over a locally noetherian base; `𝕋_p` is one |
| 4.12 | AbelianSchemesAndArithmeticModuli §A0.1 | yes | yes | |
| 4.13 | NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6) | yes | yes | (b)(iv) with `σ(x)^q = x`, and (d) |
| 4.13 | AbelianDualityAndLifting (its section §2.3, the clause on étale multiplication) | yes | yes | C01 |
| 4.13 | AbelianDualityOnTori (its sections §§1.3 and 2.7) | yes | yes | |
| 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | (a), (c) |
| 4.14 | NeronModelsAndHeightsPartII (its section §1.6) | yes | yes | every good group over every finite field |
| 4.15 | FunctionFieldArithmetic §§5.1 and 5.7 | yes | yes | remark |
| 4.15 | NeronModelsAndHeightsPartII (its section §1.1) | yes | yes | |
| 4.15 | DeligneWeightsAndPurity §1.10 | yes | yes | the coefficient form in its last sentence; C02 |
| 4.15 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5 and F.10.2b | yes | yes | remark |
| 4.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | |
| 4.23 | DeligneWeightsAndPurity §§0.10 and 1.10 | yes | yes | |
| 4.23 | EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1 and F.10.2b | yes | yes | |
| 4.23 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1 and A6.11 | yes | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes | yes | the Frobenius endomorphism acts as arithmetic Frobenius on torsion points |
| 4.23 | NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6) | yes | yes | |
| 4.23 | AbelianDualityAndLifting (its section §1.1, clause (a3)) | yes | yes | C01 |
| 5.16 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (a)) | yes | yes | |
| 5.17 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (a) and (c)) | yes | yes | |
| 5.18 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (c)–(i)) | yes | yes | |
| 5.19 | AbelianDualityOnTori (its section §2.7, clause (b)) | yes | yes | |
| 5.19 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | yes | yes | |
| 5.20 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | yes | yes | |
| 5.20 | AbelianDualityOnTori (its section §1.3) | yes | yes | clause (d) |
| 5.20 | NeronModelsAndHeightsPartII (its section §1.6) | yes | yes | |
| 5.24 | EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b and F.10.3 | yes | yes | F.4.4: perfect `RΓ_c` and its derived reduction; F.10.3: lift to a bounded finite-projective representative |
| 5.24 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | |
| 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1 and A3.2 | yes | yes | |
| 5.24 | DeligneWeightsAndPurity §0.8 | yes | yes | |

### Library declarations

Every name of the two contract lists that I searched exists at the pins under the namespace and, for
Tau Ceti, in the file given: among them Mathlib `HasUniqueDiv`, `Matrix.charpolyRev`,
`Matrix.eval_charpolyRev`, `Matrix.charpoly_inv`, `Padic.valuation` (values in `ℤ`),
`PadicInt.valuation` (values in `ℕ`), `Padic.valuation_ratCast`, `PadicInt.toZModPow`,
`AddCommGroup.zmodModule`, the four names on points of the small étale site,
`CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints`,
`nonempty_sections_of_finite_inverse_system`, `surjective_of_mkQ_comp_surjective`,
`Module.free_of_finite_type_torsion_free'`, `Submodule.smithNormalForm`,
`Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `IsAlgClosed.lift`; Tau Ceti
`PowerSeries.xLogDeriv`, `PowerSeries.signedLogDerivCoeff_mul`, `_inv`, `_one`, `_prod`,
`PowerSeries.eq_of_X_mul_derivative_eq_mul` (under `[HasUniqueDiv R]`),
`Matrix.mul_coeff_charpolyRev_eq_neg_sum`, `Matrix.mk_trace_pow_succ_mul_charpolyRev`,
`RingHom.fromSpecEquivOfRangeEq`, `AlgEquiv.fromSpecFixedFieldEquiv`,
`TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow` (for `r ≠ 0`, as 2.8 has it),
`Matrix.length_quotient_span_range_eq_addVal_det`, the four `TauCeti.TateModule` names,
`TauCeti.AlgebraicGeometry.AbelianScheme`, `CategoryTheory.Sheaf.IsLocallyConstantIn` and
`.exists_sheafFiber_iso`.

### Ownership, dependencies and policy

No roadmap on main or open roadmap pull request states fractions with leads, inversion costs, the
cells of 2.7 or the twisted length test; the suppliers name this roadmap only in their lists of
consumers and in prose on provenance, so no two roadmaps need each other. The pull request changes
only this package's folder; the package makes no supplier addition and leaves no gap; no pull-request
number, process narrative, machine path, source line number or library line number in the README, the
docstrings or the manifest; `theorem` throughout, no `set_option`; every section has a locator and a
`*Needs:*` line.

Dependency check:

    depcheck: 158 roadmaps, 1048 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3); NeronModelsAndHeights (pull request 9780 at f376c6a)
    sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Copyright and arrangement

Wording: the Provenance paragraph beside OAI26TCD lines 56–61 (the definition of the complete
L-function), 78–84 (Theorem 1.2), 3199–3202 (Definition 13.5), 3476–3478 (Lemma 13.12) and 3486–3500
(its proof); the source parenthesis of 4.23 beside the same proof; the statement and route of 4.15(a)
beside OAI26lib lines 14–47; the route of 4.23(b) and the References entry beside deligne-weil-i
lines 230–239 and 258–259. The only shared run beyond formulas and standard names is a list of three
properties of a polynomial in the statement of Lemma 13.12 (seven words). Arrangement: the library's
folders, as the References list them, do not map onto the layers (IntegralCellularCohomology feeds
Layers 2 to 5, LeadingCoefficient Layers 3 and 5, Layer 1 joins LFunctions with DualAbelianFamily),
and the order of the layers is forced by 1.1 → 1.2, 1.3 → 3.10 → 3.11 → 3.22 and 2.6 → 2.7 → 3.9 →
4.12 → 4.13 → 4.14 → 5.20; the manuscript's sections play no part. Reuse: see the last section.

Filed text: 21 sections compared, with the scope, statuses, owned-elsewhere and notation paragraphs; departures: none. The route of the filed §7(e) through the cells of a cut is the row `corrected: F04` of the design's repair, which the package's report and the repair of round 1 repeat; the notions the filed text recalls from TransferToTheTorus §1(a)–(c) are stated here (1.1(a), 1.3(a), 1.26, 1.27), that roadmap having no text; the filed citation of AbelianDualityAndLifting §1 for étale multiplication follows that text to its §2.3. One gloss of §15(b)(ii) is not carried (C02).

## Not verifiable

- CrystalsAndSyntomicWindows was read in its design only; a package of it could move a clause.
- 33 of the 34 files of OAI26lib that the README cites were not available to this pass (only
  IntegralCellularCohomology/Rational.lean was): the declaration names in the other source
  parentheses, and the statements that the classes are closed in the assembly file from the named
  classes, rest on the README, the filed text and the earlier passes.
- `Suggested.lean` was not elaborated in this pass; the elaborated types supplied with the package
  were compared with the README.
- The truth of the class of the sign (1.5(b)): a class here, proved in a later roadmap's design, which
  I did not review.

## Source issues

- none

## For the human reviewers

- **Licence.** `Fraction`, `Fraction.eval`, `Fraction.IsLead`, `Fraction.IsLead.valuation_eval_probe` and `ellLength` of `Suggested.lean` restate declarations of github.com/openai/math (lean/OAI, FunctionFieldBSD/LFunctions and LeadingCoefficient), as the earlier passes found by reading those files; the manifest records Apache-2.0.
- **Licence.** OAI26TCD and OAI26lib are unrefereed and machine-written, as the References say; maintainers' decision 1 is the ground on which the roadmap is in scope.
- **Not carried by the formal development.** 3.22, 4.23 and 5.24 are general forms the package states beside the library's statements; 4.23(b) has a refereed locator (Deligne, Publ. Math. IHÉS 43, 1974), 3.22 and 5.24 have none and their routes are written in full.
- **Not tested.** OAI26lib has the largest share of the locators; one of its 34 cited files was readable in this pass, and the arrangement was compared with its folder and file names only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "88c375031fecd37b150d6bd31a4ea505b5e17982", "job": "RT-FunctionFieldLeadingTerms~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
