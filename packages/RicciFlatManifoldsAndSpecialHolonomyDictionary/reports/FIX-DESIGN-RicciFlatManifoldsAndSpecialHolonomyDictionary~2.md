# FIX-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~2

Repair of the design after the review `REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary`
(one review; its findings are F01–F07, which its adversarial table also calls R01–R07). Files
changed: `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md`,
`packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/plan.json`,
`packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml`. Every finding was verified
against the sources, the roadmaps on main and the pinned text before it was applied; all seven
findings and all ten small corrections and format notes hold.

## F01 (P1) — applied differently

Old: §3.1 asked `|∇^j(Φ*g − g₀)| = O(r^(−λ−j))` with no domain for the bound. Its first Check then
made a two-ended manifold AC, which contradicts the "finite-ended" bullet. New: the bound is
`≤ C_j r^(−λ−j)` on the whole of `{r > R}`, and a Conventions sentence fixes this reading for every
`O(·)` on such a domain. A new **One end** bullet proves that `M ∖ Φ({r > R′})` is compact. The first
Check becomes a non-example.

Verification. The review's instance is right. With ψ a diffeomorphism of `(R, ∞)` onto ℝ that is the
identity on `[R + 2, ∞)`, ψ′ is unbounded on `(R, R + 2)`, so `Φ*g` is unbounded against g₀ there. The
first Check held only under the "as r → ∞" reading, and the "finite-ended" bullet only under the
whole-domain reading. CH13, the remark after Definition 1.11 (CH13 line 150), allows one end only.
CH24 also reads it that way: the proof of its Proposition 1.6 (CH24 line 131) takes `M ∖ K`
diffeomorphic to `(0, ∞) × L`.

The review offered two repairs: a hypothesis on the bullet, or compactness added to the definition. I
took neither. I fixed the reading instead, because the whole-domain bound already implies the
compactness, and a short proof gives it:

- the j = 0 bound gives `Φ*g ≤ (1 + C₀R^(−λ)) g₀`;
- so radial segments have bounded g-length near `r = R`;
- by completeness their images converge, and the limits lie in K;
- so `M ∖ Φ({r > R′})` is closed and bounded, hence compact (HopfRinow Layer 3).

This keeps the definition in its sources' form, with the estimate as the only condition. With it, the
Euclidean-ends bullet is true as stated, once two hypotheses are added that PositiveMass's own
Conventions impose: real dimension `m ≥ 3`, and M connected.

Pattern: the same `O(·)` occurs in §§3.2 and 3.3, and the new Conventions sentence covers them. §4.1
has the closed half-cylinder `[0, ∞) × X`, where the two readings agree. §4.2 already carries its
own boundedness hypothesis. The cited one-end fact of §3.1 is reworded: the definition now forces one
end, and the cited fact explains why CH13 loses nothing for Ric ≥ 0. The Layer 3 Example of F05 is the
same pattern.

## F02 (P2) — applied

Old (§7.2, filed wording): "equivalently (a lemma) the 3-form … is a torsion-free G₂-structure". New:
"equivalently, for ω positive at every point (§1.4), the 3-form … is a torsion-free G₂-structure (a
lemma; …)". Two Checks were added: §1.4's third Check computes the signature (3, 4), and §7.2's
fourth Check shows the constant triple `(ω_I, ω_J, −ω_K)` on T⁴ is torsion-free but its 3-form is a
G₂-form nowhere. §7.2's third Check now says "for a positive triple".

Verification: I recomputed `B` of `dt¹²³ − dt¹ω_I − dt²ω_J + dt³ω_K` exactly with a script in the
scratch directory. On the basis `(∂_(t¹), ∂_(t²), ∂_(t³), ∂_(x⁰), …, ∂_(x³))` it is diagonal, with
entries `(1, 1, 1, −1, −1, −1, −1)` times `dt¹²³ ∧ dx⁰¹²³`. For the standard triple the entries are all
`+1`, and for φ₀ they are all `+1` too. Q = Id and the constant forms are closed, so the triple is
torsion-free. The design report had already listed this as a doubt; the filed statement is corrected.
Pattern: §7.2's third Check carried the same overclaim, through "torsion-freeness is the remaining
condition d∗φ = 0", and is repaired. Summary headline 2, §7.1 and the second Prove bullet of §7.2
already assume positivity.

## F03 (P2) — applied

Old (§9.2): "the positive real multiple of f that is integral and primitive (not divisible) on
`H²(X; ℤ)`". New: the positive multiple whose symmetric bilinear form
`q_X(α, β) = ½(q_X(α + β) − q_X(α) − q_X(β))` is integral and primitive on `H²(X; ℤ)`, with a
two-line proof that this constant exists and is unique. The first Check now shows that a
quadratic-values reading keeps `½ ∫ α²` and gives Fujiki constant 2.

Verification: the K3 lattice is even, so `½ ∫ α²` takes integer values and the value 1 on `e + e′`, and
the quadratic reading gives c = 2 where the Checks say 1. DHMV24 polarises with `q_X(α, β)`: its eq. (4)
and eq. (5) at DHMV24 lines 226–243, and Section 3 uses `q_X(l, m) = 1` with Fujiki constant
`(2n − 1)!!` (DHMV24 line 445). Both are possible only in the bilinear reading. Pattern: §9.4 refers
to the "primitive integral normalisation" and now points to §9.2. The Checks of §§9.4–9.6 already
used the bilinear reading, and with it all of them hold (c = 1 for K3, c = 3 for K3^[2], leading
coefficient 1/8). `plan.json` target 9.2 follows.

## F04 (P2) — applied

Old (§2.3): "the completion `C ∪ {o}` is a normal affine variety with one singular point (CH13,
Theorem 1.8)". New: `C ∪ {o}` carries a unique structure of normal affine variety extending the
complex structure of C. It is smooth away from the apex o, which may be a smooth point, as for flat
ℂⁿ. Locator: CH24, the paragraph before Definition 1.3, with CH13, Theorem 1.8 kept as a comparison.

Verification: CH24 line 94 states the unique normal affine structure extending that of C. CH13 line
122 says "one singular point". Flat ℂⁿ completes to ℂⁿ, which has none. `sources.toml` gains the CH24
locator. Pattern: no other sentence of the README says "singular point".

## F05 (P2) — applied

Old (Layer 3 Examples): flat ℂⁿ is AC "with K = ∅ and Φ the identity off a ball". New: "with K a
closed ball and Φ the identity".

Verification: `{r > R}` is homotopy equivalent to `S^(2n−1)` and ℂⁿ is contractible, so no
diffeomorphism reaches all of ℂⁿ. With K the closed ball of radius R, Φ = id is the AC map with zero
error. After F01 the "One end" bullet also rules out K = ∅ for every AC manifold: the limit points of
radial segments would have to lie in K. Pattern: the only other "K = ∅" is the new first Check of
§3.1, where it is the rejected reading.

## F06 (P2) — applied

Old (§9.6): "the cospecialisation isomorphism … (EtaleCohomologyFoundations §§F.2.1 and F.2.2)". New:
the cospecialisation map along the trait's specialisation comes from EtaleCohomologyFoundations
§F.2.3. Proper and smooth base change (§§F.2.1 and F.2.2) make it an isomorphism for the smooth proper
𝔛. §F.2.3 is added to the Needs line, the Dependencies paragraph, the scope list and the supplier
contracts.

Verification, on main: §F.2.1 is "Proper base change for arbitrary torsion", §F.2.2 is "Smooth base
change in the rotated square" (with invariance under extension of separably closed fields), and §F.2.3
is "Local and universal local acyclicity". §F.2.3 ends "Construct cospecialization with coherent
specialization and path composition", and its third Check is the composite cospecialisation map.
`plan.json` adds `roadmap:EtaleCohomologyFoundations §F.2.3` to target 9.6 and to the supplier entry.
The dependency check is still clean.

## F07 (P2) — applied

Old (contract for the planned SpinGeometry section, and the plan's `spin-diffeomorphism` gap entry):
"each admits exactly two lifts". New: "the isomorphisms realising one diffeomorphism (its lifts) form
a torsor under `H⁰(M; ℤ/2)`, so that on a connected manifold each admits exactly two lifts".

Verification: two lifts of one f differ by an automorphism of the spin structure over the identity of
the frame bundle. Such an automorphism is a deck transformation of the double cover, a locally
constant ±1, so the automorphisms form `H⁰(M; ℤ/2)`. For `S⁷ ⊔ S⁷` and the identity there are four
lifts. SpinGeometry on main states the matching torsor for orientations ("an H⁰(X;Z/2) torsor", in its
§4.4a). The rest of the entry stands: SpinGeometry is on main, and its Layer 4 is its layer of lifts.
§§5.3 and 6.2 use the notion with no connectedness hypothesis, so the general statement is the one
they need.

## C01 (small correction) — applied

Old: "HHN15 (Remark 1.2) defines Calabi–Yau…"; §2.1 also cited "CH13, Definition 1.9" for its
structure. New: "HHN15 (the paragraph after Remark 1.2)", and §2.1 cites CH24, Definition 1.4 alone.
Verification: HHN15 line 89 holds the holonomy definition, in the terminology paragraph after Remark
1.2. CH13, Definition 1.9 (CH13 line 125) defines a Calabi–Yau cone, and §2.3 keeps it. `sources.toml`
gains the HHN15 locator.

## C02 (small correction) — applied

Old (§6.1, cited fact): the holonomy is contained in G₂ exactly when g carries a nonzero parallel
spinor (CHNP15, Remark 2.30). New: "… a nonzero parallel spinor for some spin structure" (CHNP15, the
remark after Theorem 2.35, from Remark 2.30). A clause adds the flat-T⁷ instance: a spin structure
non-trivial along one circle gives trivial holonomy and no parallel spinor. Verification: CHNP15 line
747 says "for some spin structure". On the flat T⁷ with that spin structure, constant spinors satisfy
`s = −s` around the circle. Pattern, §5.1's cited fact: Remark 2.30 (CHNP15 lines 709–712) restricts
the spinor correspondence to G₂-structures "compatible with … spin structure", so §5.1 now says "that
induce that spin structure". `sources.toml` gains the CHNP15 locator.

## C03 (small correction) — applied

§3.1, second Check: the chart argument is kept, and a chart-independent reason is added. An AC metric
has `|∇^j Rm| = O(d^(−2−j))`, while here `|∇^j Rm|` has size `|x|^(−λ−2)` for every j. §4.1, first
Check: the product-chart argument is kept. For flat h, any ACyl chart would need a flat cross-section
and curvature `O(e^(−δd))`, while the planes containing `∂_t` have curvature `−f″/f ≈ −t⁻³`. Computed:
with `f = (1 + t⁻¹)^(1/2)`, `f″ = (1 + t⁻¹)^(−1/2) t⁻³ − ¼(1 + t⁻¹)^(−3/2) t⁻⁴`.

## C04 (small correction) — applied

The lifting datum of §9.6 now lists every choice. It names the fraction field K and a separable closure
K̄, with an isomorphism over k between k̄ and the residue field of the integral closure of R in K̄
(an algebraic closure of k). This is the trait of EtaleCohomologyFoundations' Conventions, with
`η̄ = Spec K̄` specialising to `Spec k̄`. The embedding is now `ι : K̄ → ℂ`, so the
change-of-field step is explicit. `plan.json` target 9.6 follows.

## C05 (small correction) — applied

The §9.4 Needs line is now "§9.2; §9.3 (for the third Check only)", without
HyperkahlerAndQuaternionKahlerGeometryDictionary §1.1. The §9.5 Needs line drops
SchemeAndStackFoundations §5.8, which §9.5 keeps as a comparison sentence ("an instance of the
algebraic theorem …, a comparison and not the route"), so the filed citation is still carried. The
Dependencies paragraph, the contracts (HKQK §1.1: "4.2, 7.1, 9.1"; §5.8: "the comparison in 9.5")
and `plan.json` follow.

## C06 (small correction) — applied

§1.3 is split. §1.3 keeps the ℝ ⊕ ℂ³ splitting under the title "G₂-forms from SU(3)-structures". A
new §1.4, "Positive definite triples and their G₂-forms", is added at the end of Layer 1, with the
sentence placing it in HyperkahlerAndQuaternionKahlerGeometryDictionary Layer 0, beside §0.2. Updated
to §1.4: §§7.1 and 7.2 with their Needs lines, the Layer 7 opening, both Dependencies paragraphs, the
scope list (now thirty-one sections), the HKQK §0.2 contract, and the plan (targets 1.3/1.4, the
prerequisites of 7.1 and 7.2, and the gap's section). §5.2 still needs §1.3.

## C07 (small correction) — applied

§9.4 now defines the Fujiki constant as a property of a number: c > 0 with `∫ α²ⁿ = c q_X(α)ⁿ` for all
α. It proves that there is at most one such c, and that it is rational: for an integral α with
`q_X(α) ≠ 0` it is the quotient of the integers `∫ α²ⁿ` and `q_X(α)ⁿ`. Existence (Fujiki) stays a
cited input. §9.5 likewise defines a Riemann–Roch polynomial by the property of its coefficients.
Riemann–Roch and the top and constant coefficients are proved for any such polynomial.

## N01 (format note) — applied

Four sentences no longer mention "the filed text":

- Cones: "the form in which it is also written";
- the hypersymplectic 3-form: "the form with the opposite sign";
- §1.1: "some authors call them positive";
- the §9.6 label is now "**The instance of sheaf moduli.**"

## N02 (format note) — applied

The references now give J. Differential Geom. 101 (2015), 213–265 for HHN15 (from Nor23's
bibliography, Nor23 lines 3994–3995) and Ann. Global Anal. Geom. 64 (2023) for Nor23 (CGN25's
bibliography [24], CGN25 line 1886). `sources.toml` records both as `venue`.

## N03 (format note) — applied

The definition of §4.1 is rewritten in the roadmap's own order. It now gives the cross-section and the
product metric on the half-cylinder first, then the bounded open set and the diffeomorphism, then the
exponential estimate. Its content is unchanged.

## Questions for the author (the review's)

The review asked three questions; none is a finding.

- **End goal.** The design report already said that the filed "Why it matters" names none, and the
  Summary names none.
- **One end or several.** §3.1 now settles this as one end, following CH13 and the reading of its
  estimate (F01).
- **Liu24's sign.** I found no place where Liu24 fixes the sign of the triple. The corrected sentence
  of §7.2 cites §1.4 for positivity and Liu24 only for the definition and eq. (1).

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, `O(r^b)` on `{r > R}` read on the whole domain | two-ended `ℝ × L`, ψ as in F01 | `Φ*g = ψ′² dr² + f(ψ)² g_L`; ∫ψ′ over `(R, R+2)` is infinite, so ψ′ is unbounded | readings differ, the whole-domain one is chosen | Conventions sentence |
| §3.1 definition with constants C_j | flat ℝᵐ with K the closed ball of radius R and Φ = id | error 0, every C_j = 0 | holds | F01 |
| §3.1 One end | K = ∅; a doubled cone; flat ℝᵐ | K = ∅: the radial limit at r = R must lie in K, impossible; doubled cone: two ends, excluded; ℝᵐ: complement of `{r > R′}` is the ball `B̄_(R′)`, compact | holds | new bullet |
| §3.1 One end, the length bound | j = 0 | abs(h(v, v)) ≤ norm(h) g₀(v, v) gives `Φ*g ≤ (1 + C₀R^(−λ)) g₀`; segment length `≤ (1 + C₀R^(−λ))^(1/2)(R′ − R)` | holds | none |
| §3.1 Euclidean ends | m = 2 (PositiveMass needs n ≥ 3); M = ℝᵐ ⊔ Sᵐ (not connected) | PositiveMass Conventions: connected, n ≥ 3; flat chart: `∂^α` equals `∇^α`, so abs(∂^α h_ij) ≤ C r^(−λ−#α), r = abs(x), on all of r > R | needs m ≥ 3 and connectedness | hypotheses added |
| §3.1 second Check, chart-free | h = r^(−λ−2) sin r with r = abs(x), j > λ | Ric ≈ ½ r^(−λ−2) sin r ((m−2) x̂⊗x̂ + δ); j-th derivative ≈ ½ r^(−λ−2) sin^(j)(r) (…); AC needs `O(d^(−2−j))` | AC for no chart | C03 |
| §4.1 first Check, chart-free | h flat, `f² = 1 + t⁻¹` | `f″ = (1+t⁻¹)^(−1/2)t⁻³ − ¼(1+t⁻¹)^(−3/2)t⁻⁴ ≈ t⁻³`; `K(v, w) = −f′²/f² ≈ −¼t⁻⁴` → 0, so a cross-section would be flat; ACyl needs `O(e^(−δd))` | ACyl for no chart | C03 |
| §1.4 third Check | `(ω_I, ω_J, −ω_K)`; standard θ; φ₀ | diag B = (1,1,1,−1,−1,−1,−1); (1,…,1); (1,…,1) times `e¹…⁷`, off-diagonal 0 (exact script) | signature (3, 4) | new Check |
| §7.2 corrected lemma | `(ω_I, ω_J, −ω_K)` on T⁴; standard θ | Q = Id both; `d(Q⁻¹ω) = 0` both; B indefinite vs Euclidean | false without positivity, true with it | F02 |
| §7.2 new fourth Check | same triple | β(∂₀, ∂₀) = −dx⁰¹²³ (not positive); Q = Id | true | new Check |
| §2.3 cited fact | flat ℂⁿ; ℂ⁴/{±Id} | completion ℂⁿ, smooth apex; `ℂ⁴/±` has a singular apex | "smooth away from o" holds for both | F04 |
| Layer 3 Examples, ℂⁿ | K = ∅ vs K = B̄_R | `{r > R} ≃ S^(2n−1)` vs ℂⁿ contractible; Φ = id onto ℂⁿ ∖ B̄_R | K = ∅ impossible | F05 |
| §5.1 spinor correspondence | spin structure not induced by φ | Remark 2.30: only G₂-structures compatible with the spin structure | restricted | C02 pattern |
| §6.1 parallel spinor | flat T⁷, spin structure ε with ε₁ = −1 | parallel ⇒ constant, `s = ε₁ s = −s` ⇒ s = 0; Hol = {1} ⊂ G₂ | "for some spin structure" needed | C02 |
| §9.2 bilinear normalisation | K3; K3^[2] | bilinear: `q = ∫α²`, c = 1; `Λ ⊕ ⟨−2⟩`, c = 4!/(2!·4) = 3. Quadratic: `½∫α²` (value 1 on e + e′), c = 2; K3^[2]: c = 12 | bilinear reading matches every Check | F03 |
| §9.2 existence and uniqueness of c | `c′ = 2c` | values of `b_(c′)` = 2 · values of `b_c`: gcd 2 ≠ 1, not primitive; in general `c′/c ∈ ℤ` and `c/c′ ∈ ℤ` | unique | F03 |
| §9.4 property, rationality | K3, α with α² = 2 | c = ∫α² / q(α) = 2/2 = 1 | rational, matches | C07 |
| §9.4 polarisation unchanged | n = 1, `q(α) = 0` | coefficient of t: `2∫αβ = 2c q(α, β)` | c = 1 consistent | none |
| §9.5 property and top coefficient | K3; K3^[2] | K3: a₁ = 1/2, a₀ = 2; K3^[2]: `(t+6)(t+4)/8`, a₂ = 1/8 = 3/4!, a₀ = 3 | holds | C07 |
| §9.5 Riemann–Roch for any such P | n = 1 | `χ(L) = ∫ td₂ + ½∫c₁(L)² = 2 + q/2`, the k = 1 term multiplies td₁ = c₁/2 = 0 | holds | C07 |
| §9.6 datum and cospecialisation | n = 1; R henselian with inseparable residue extensions | residue field of the integral closure in K̄ is algebraically closed: `x^p − πx − a` is separable and reduces to `x^p − ā`; sp*: `H(X_k̄) ← H(𝔛_(R^sh)) → H(𝔛_η̄)`, the first map an isomorphism by proper base change | well defined | F06, C04 |
| planned spin diffeomorphisms | `S⁷ ⊔ S⁷`, identity; S⁷ | `H⁰ = (ℤ/2)²`: 4 lifts; connected: 2 | torsor statement | F07 |
| §1.3/§1.4 split | `dx¹∧ω₀ + Re Ω₀`; β of θ | φ₀ term by term; `β_θ(∂₀, ∂₀) = dx⁰¹²³` | unchanged statements | C06 |

## Checks run

Dependency check (`gate --candidate … --only RicciFlatManifoldsAndSpecialHolonomyDictionary`):

```
candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)
depcheck: 92 roadmaps, 397 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 92bc7f487ec2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:

- **Plan validator.** The worker's `validate_plan` on the changed `plan.json` returns no problems. The
  summary is now "9 layers, 31 targets, 91 tests, 5 gaps (5 for suppliers)", one more target for §1.4.
- **Citation resolver.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean
  name that is missing.
- **Gate failures.** The brief listed none.

## For the maintainer

- **No change is visible to other roadmaps.** The design is not on main and no roadmap cites it; the
  split of §1.3 into §§1.3 and 1.4 renumbers nothing.
- **Planned supplier additions.** Only the `spin-diffeomorphism` entry changed, to the torsor statement.
  The `positive-definite-triples` entry now points to §1.4, which says it belongs in
  HyperkahlerAndQuaternionKahlerGeometryDictionary Layer 0, beside §0.2.
- **No new source was fetched.** The journal references of N02 come from bibliographies of texts the
  manifest already holds.
- **No suspicious text** was found in the review or the sources.

## Filed text

| Filed entry | Where | Status |
| --- | --- | --- |
| Asymptotically conical Kähler metric | §3.2, with §3.1 | reworded: the filed `O(r^(−λ−j))` on `{r > R}` is read as a bound on the whole domain (Conventions; F01), which is the precise form of the filed estimate. §3.1 adds that the definition forces one end. |
| Asymptotically conical Calabi–Yau manifold | §3.3 | same; the Conventions reading of `O(·)` applies (F01) |
| Calabi–Yau cone | §2.3 | same; F04 corrects a cited fact the filed text does not contain |
| G₂-structure | §5.1 | reworded (C02 pattern): the cited spinor correspondence is for G₂-structures that induce the fixed spin structure, as CHNP15, Remark 2.30 says; the filed sentence fixes no spin structure, and the corrected one is consistent with it |
| G₂-holonomy metric | §6.1 | corrected: C02. Filed "iff (on a spin manifold) it carries a nonzero parallel spinor" → "… a nonzero parallel spinor for some spin structure". |
| Torsion-free hypersymplectic structure | §7.2 | corrected: F02. Filed "equivalently (a lemma) the 3-form dt¹ ∧ dt² ∧ dt³ − Σω_i ∧ dt^i on X × T³ is a torsion-free G₂-structure" → "equivalently, for ω positive at every point (§1.4), …". Filed Check 3, "so torsion-freeness is the remaining condition d∗φ = 0" → "so for a positive triple …". |
| Hypersymplectic structure | §7.1 | same; positivity cited from §1.4 (C06) |
| Definite triple of 2-forms | cited: HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | same; the added positivity is now §1.4 (C06) |
| Moduli space of G₂-holonomy metrics | §6.2 | same; the planned SpinGeometry section's lift count corrected (F07) |
| Homotopy of G₂-structures | §5.3 | same; it uses the same planned section (F07) |
| Beauville–Bogomolov–Fujiki form | §9.2; ℓ-adic part §9.6 | reworded. F03: "primitive integral normalization" read through the bilinear form, as filed Check 1 requires. F06, C04: the "specified smooth proper lifting and comparison data" now name the cospecialisation section and every choice. |
| Fujiki constant | §9.4 | reworded (C07): defined by its property, uniqueness and rationality proved, existence a cited input as filed. The filed Needs citation of the BBF form follows that form to §9.2; K3^[n]-type is §9.3, for the third Check. |
| Riemann–Roch polynomial | §9.5 | reworded (C07): its coefficients are defined by their property. The filed SchemeAndStackFoundations §5.8 is carried as a comparison sentence in §9.5 and in the contracts, off the Needs line (C05). |

## Beyond the filed text

- §1.4 is a section of its own for the positivity of definite triples (C06), with a new Check, the
  signature (3, 4).
- §3.1 adds the One-end bullet, the HopfRinow Layer 3 citation, the hypotheses m ≥ 3 and M connected
  on the Euclidean-ends bullet, and a chart-free reason in the second Check.
- A Conventions sentence fixes the reading of `O(·)` on a domain.
- §4.1 adds a chart-free reason in its first Check.
- §6.1 adds the flat-T⁷ clause to the cited spinor fact.
- §7.2 adds a fourth Check (the torsion-free triple that is not positive).
- §9.2 adds the proof that the normalising constant exists and is unique, and the wrong-reading part
  of its first Check.
- §9.4 adds rationality.
- `sources.toml` adds venues for HHN15 and Nor23.

## Doubts about the filed text

The design report's first doubt, the unqualified "equivalently (a lemma)" for torsion-free
hypersymplectic structures, is settled by F02, and the statement is corrected as above. The other
doubts of the design report stand unchanged.
