# FIX-DESIGN-PolynomialsInWittCoordinates~2

There was one review, REV-DESIGN-PolynomialsInWittCoordinates. It raised two findings (F01, F02), four small corrections and three format notes. I checked each item against the README, the cited AAC26 files at commit 91ea0fd, and the pinned libraries (Mathlib 9a422c5, Tau Ceti f98bd9c).

- Both findings and all four corrections are true and applied.
- N01 is applied and N02 is applied.
- N03 is disputed (reason below).

Files changed: `packages/PolynomialsInWittCoordinates/design/README.md`, `design/plan.json` and `sources.toml` (only the AAC26 `version_note`).

## F01 (P2) — applied

**Change (1.9).** "A k-th power multiplies the bound by k." → "… by k, for ≤, ≥ and homogeneity with every k ≥ 0 and for < and > with k ≥ 1." A negative-control Check was added to 1.9. In depth 1, X has 1-weight < 2 and > 1/2, but X⁰ = 1 has weight 0. The plan statement of 1.9 now carries the clause, and it gains the test `strict_power_k_zero`.

**Evidence.** In one variable of depth 1 the weight of X is p^(0+1−1) = 1. X⁰ = 1 has the single monomial 1, of weight 0, which is neither < 0·2 nor > 0·(1/2). For ≤, ≥ and homogeneity, 0 = 0·γ, so k = 0 holds. For k ≥ 1, induct with "< with ≤ gives <" and "> with ≥ gives >", since < implies ≤ and > implies ≥.

**Pattern.** I checked every other power statement:
- 1.8: (D_I)^0 = id = D_0, and d(0) = 0·d(I).
- 2.4: ∇_β^0(Q) = Q ∈ J_0(Q).

Both hold at k = 0. No other "multiplies by k" clause exists.

## F02 (P2) — applied

**Change (3.4, first Check).** "Depth 1 in characteristic p: e_c(z) = …" → "For an Artin–Hasse residue sequence c, in depth 1 and characteristic p: e_c(z) = ∏_l Σ_(i<p) (z_l·X_l)^i/i!, by c_i·i! ≡ 1 (first Check of 3.2). For c = (1, 0, 0, …), which has c_0 = 1 but c_1 = 0, e_c(z) = 1 instead." The plan test `depth1` of 3.4 was changed the same way.

**Evidence.**
- 3.4 defines e_c for every c with c_0 = 1. For c = (1, 0, 0, …), χ_1(⟨z⟩, X) = c_0 = 1, while Σ_(i<p) (zX)^i/i! ≠ 1 when z ≢ 0 mod p.
- For an Artin–Hasse residue sequence, take n = 1 over 𝔽_p[x, y, ν]/(ν^p), with ξ = (x, 0, …) and η = (y, 0, …). The coefficient of x^(m−1)·y·ν^m gives m·c_m ≡ c_(m−1)·c_1 = c_(m−1) for 0 < m < p, so c_m ≡ 1/m!.

**Pattern.** The first Check of 3.2 makes the same claim (c_i·i! ≡ 1) under the API heading "for c with c_0 = 1". It now says "for an Artin–Hasse residue sequence c (such as that of (a))". It also carries the derivation above and the c = (1, 0, 0, …) control. Its plan test `n_one` was changed the same way.

The other Checks with 1/i! sit under hypotheses that already give an Artin–Hasse residue sequence:
- 4.4: "c an Artin–Hasse residue sequence";
- 4.5: "c of 3.2";
- 5.2: c is an Artin–Hasse residue sequence.

## C01 (small correction) — applied

**Change (1.6 locator).** "(AAC26, WCP/MvPolynomialIffAeval.lean; WGR/ExistsLift.lean for D_I on P_<N.)" → "(AAC26, WCP/PderivEqZero.lean for the law; WCP/MvPolynomialIffAeval.lean for the weight forms; WGR/ExistsLift.lean for D_I on P_<N.)" The plan locator was changed likewise.

**Evidence.** AAC26 WCP/PderivEqZero.lean, extraction lines 180–181. A monomial a in the support of D_I(Q) comes from some b in the support of Q with d(b) = d(a) + d(I), over every commutative ring K. With Q = X^b this is the law of 1.6.

## C02 (small correction) — applied

**Change (Conventions, "Lettered statements").** "A primed letter, as in (a′), marks a statement placed before the one with the same letter." → "A primed letter, as in (a′) or (c′), marks a statement added next to the one with the same letter."

**Evidence.** (a′) is 3.1 and precedes (a) in 3.2. (c′) follows (c) inside 4.3.

## C03 (small correction) — applied

**Change.**
- 4.5 gains "*Needs:* 1.2; 4.1."
- 5.1 gains "*Needs:* 1.2; 1.4; Mathlib `Module.Dual`, `Submodule.dualAnnihilator`."
- 2.2's *Needs:* gains Mathlib `WittVector.verschiebung` and `WittVector.teichmuller`.

These match the plan's prerequisites. The plan prerequisites of 2.2 gain the two Mathlib names.

**Evidence.**
- 4.5 uses reversed weights and heights (1.2) and Span_t and val_t (4.1).
- 5.1 uses P_<N, w and w′ (1.2), V_⟨z⟩ (1.4) and the two Mathlib names, which it already writes in its text.
- The route of 2.2 uses V^j[y_k].

Both Mathlib declarations exist at the pin: `Mathlib/RingTheory/WittVector/Verschiebung.lean` line 110 and `Mathlib/RingTheory/WittVector/Teichmuller.lean` line 93.

**Pattern.** The route of 4.3 uses V^i[x] and had the same omission. Its *Needs:* line and plan prerequisites gain the two names. The same names were added in three more places:
- the Dependencies of Layers 2 and 4;
- the "used in" list of the Mathlib contract for Witt vectors, which gains 2.2.

No other section lacks a *Needs:* line.

## C04 (small correction) — applied

**Change.**
- 4.3(c) locator: "(AAC26, AH/Submodule.lean, over K-algebras for a field K; the statements over every commutative ring are this roadmap's.)" → "(AAC26, AH/Submodule.lean, over every commutative ring A, with p·1 = 0 in A for the p-th powers.)"
- 4.3(c′) locator: it now adds "the statement over rings with p·1 = 0 is this roadmap's".
- Plan locator of 4.3 and the manifest `version_note`: changed to match.

**Evidence.** AAC26 AH/Submodule.lean:
- Lines 28–58 are a section over `[CommRing A]`. It holds D_I(T) = T_I·T (line 31) and the grading over a commutative ring K (line 34). It also holds the two p-th power identities (lines 43 and 52), with hypothesis `(p : A) = 0`.
- (c′) is at line 99. It falls under the variable line 60, `[Field K] [Infinite K]`, and adds `[CharP K p]`.

**Pattern.** I compared every generality note of the README with the `variable` lines of the cited files. Three more notes were inaccurate or missing:
- **1.8.** "AH/Submodule.lean for powers" gives no generality. The power lemma (line 110) is over the infinite field of line 60. The locator now says "over infinite fields, so that the powers over every commutative ring are this roadmap's".
- **2.5.** Stated over every commutative ring, but DIE/GrpOver.lean defines the weight-one embedding over `[Field K]` (lines 594 and 602). The locator now adds "over fields".
- **4.5.** The definition is over a commutative ring K (Conventions; see N02), but WGR/AffineHeight.lean has `[Field K]` (line 29). The locator now adds "over a field K".

These notes were checked and are accurate: 1.1 (DepRestrictSupport.lean has no weighted-homogeneity statement), 2.2, 2.3, 2.4 (DIE/IdealDep.lean and Comp.lean, `[Field K]`), 2.6, 4.1 (WGR/ExistsLift.lean, `[Field K]`), 4.4, 5.2 and 5.3.

The `version_note` now lists the generalisations by section:
- the weighted form of 1.1;
- 3.1;
- 5.2 and 5.3;
- 1.8 (powers), 2.2–2.6, 4.1, 4.3(c′) and 4.4 over commutative rings.

It also says that the rest of 4.3 is in the source over every commutative ring. The note is 985 characters, under the manifest's limit of 1000.

## N01 (format note) — applied

**Change.**
- The 4.4 route now says that, in each variable, under 1.3, the substitution X_(l,j) ↦ X_(l,j)^(p^i) is Tau Ceti `TauCeti.WittGroup.iterateFrobenius` with m = i. It adds that Tau Ceti states this for rings of characteristic p.
- The 4.4 *Needs:* line gains 1.3 and that name. The plan prerequisites are changed to match.
- A `From Tau Ceti` contract entry was added, and the name was added to the Layer 4 Dependencies and the Scope.

**Evidence.** `TauCeti/Algebra/AlgebraicGroup/WittGroup/Frobenius.lean`:
- Line 129 defines it as a morphism of the coordinate Hopf algebra of W_n, under `[CommRing R]` (line 76) and `[CharP R p]` (line 99).
- Line 136 gives X_i ↦ X_i^(p^m).

It is the Hopf-map fact behind the step "U′ is group-like" of 4.4.

## N02 (format note) — applied

**Change.** In the plan's hypotheses for 4.5, "K a field" → "K a commutative ring", which agrees with the README. The definition needs nothing of a field. 4.6 and 5.4, which use it, keep their infinite-field hypotheses. The locator of 4.5 now records that the source uses a field (C04).

## N03 (format note) — disputed

I added no declaration names of AAC26 to the locators. Four reasons:
1. The Conventions deliberately locate this Lean source by file. The files are short, so a file is an exact locator.
2. The source's names are machine-made (`addIdentity_12`, `algebraMapIdentity_36`) and tell a mathematician reader nothing.
3. Written in backticks, they would be read by the citation resolver and the gate as Lean names of no pinned library.
4. Where one file holds statements of different generality (4.3, 1.8), the locator now says in words which part has which generality (C04).

The declaration names are recorded in this report for the next reviewer:
- the digit-degree law: `addIdentity_12`;
- 4.3: lines 31, 43, 52 and 99 of AH/Submodule.lean.

## Questions for the author (not findings)

- **A refereed source for 3.1 and 2.2.** I read none, and I add none: the brief forbids citing contents that were not read. Both routes in the README are complete from the cited inputs. For 3.1 these are §RD.1.63, Mathlib's ghost components and uniqueness of the logarithmic-derivative solution. For 2.2 they are Tau Ceti `Derivation.pPow`, `eq_leftInvariantDerivation` and Wilson's theorem.
- **Step 3 of 4.6.** It corresponds to named constructions in AAC26 AH/Shift.lean:
  - `shift` (line 94) is the additive map s ↦ p^D·s, whose pull-back gives the pieces G′_s;
  - G is the product `charPIsLocalRing` (line 107);
  - `addMemComapSubmodule` (line 111) is the membership n_(β,s₀+e) ∈ G′_(p^e·ε_β).

  The factorisation of step 4 is the structure `SubalgebraCarrier` of AH/DepShift.lean (line 19). The README's route is unchanged.

## Checks run

**Dependency check.** Run after the last edit; the original README gives the same two lines:

```
candidate: PolynomialsInWittCoordinates is not in the merge order yet; checked as if placed after EntireCurvesAndGeneralTypePartIV (the intake inserts it when its design is accepted)
depcheck: 47 roadmaps, 154 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line, and no supplier was added.

- **Plan validator.** `design.validate_plan` → `[]`. Summary: 5 layers, 29 targets, 67 tests (one new: `strict_power_k_zero`), 0 gaps. plan.json keeps its original form (indent 1, no ASCII escaping, trailing newline).
- **Manifest check.** `manifest_text_problems` → `[]`.
- **Citation resolver.** `roadmaps resolve` reports no cross-roadmap citation and no Lean name found nowhere. It did not check library names on this host, so I checked by hand at the pins:
  - `WittVector.verschiebung` and `WittVector.teichmuller` (lines above);
  - `TauCeti.WittGroup.iterateFrobenius` (line 129).
- **Supplier citation.** No changed section cites another roadmap. The one supplier citation (3.1 → PadicDifferentialEquationsAndRigidCohomology §RD.1.63) is unchanged and is present on main.
- **Lean.** A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check` pass.
- **Ownership.** No new construction was added. The one new library citation is a Tau Ceti declaration.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.9 power clause, strict bounds | depth 1, P = X, γ = 2 (<) and 1/2 (>), k = 0, 1, 2 | w(X) = 1; X⁰ = 1 has w = 0, which is not < 0 and not > 0; X has 1 < 2 and 1 > 1/2; X² has 2 < 4 and 2 > 1 | k ≥ 1 needed | clause and Check |
| 1.9 power clause, ≤, ≥, homogeneous | P = 0 with γ = −1 (≤) and γ = 5 (≥), k = 0; P = X + 1, γ = 2, k = 2 | 0 meets every bound vacuously, and 0⁰ = 1 has w = 0, with 0 ≤ 0 and 0 ≥ 0; (X + 1)² has weights 2, 1, 0, all ≤ 4 | holds for k ≥ 0 | none |
| 1.9 over a ring with zero divisors | K = ℤ/4, P = 2X, k = 2 | P² = 4X² = 0, which meets every bound | holds | none |
| 3.2 Check, c_i·i! ≡ 1 | p = 3, c = 1, 1, 2; p = 5, c = 1, 1, 3, 1, 4; c = (1, 0, 0, …) | p = 3: 2·c_2 = 4 ≡ 1 = c_1 and c_2·2! = 4 ≡ 1. p = 5: 2·3 ≡ 1 = c_1, 3·1 = 3 = c_2, 4·4 ≡ 1 = c_3, and 4!·4 = 96 ≡ 1. Control: χ_1 = c_0 = 1 | holds for residue sequences; fails for the control | Check restricted |
| 3.4 Check, depth 1 | p = 3, c = 1, 1, 2, z = 1, 2, 3; c = (1, 0, 0, …) | e_c(1) = 1 + X + 2X² = Σ X^i/i!, since 1/2 ≡ 2; e_c(2) = 1 + 2X + 8X² ≡ 1 + 2X + 2X² = Σ (2X)^i/i!; e_c(3) = 1 since ⟨3⟩_0 = 0 in 𝔽_3; the control gives 1 ≠ 1 + X + 2X² | holds for residue sequences | Check restricted |
| 4.3(c) over rings (C04) | depth 1, T = 1 + νX over ℤ[ν]/(ν²); depth 2, p = 2, T = χ_2(X, ν) over 𝔽_2[ν]/(ν⁴) | D_1(T) = ν = ν·(1 + νX) = T_1·T; χ_2 = 1 + X_0ν + (X_0² + X_1)ν² + X_0X_1ν³, so T_(ε_0) = ν, T_(ε_1) = ν² = T_(ε_0)², and T_(ε_1)² = ν⁴ = 0 | holds off fields | locator |
| 1.8 powers over rings | depth 2, p = 2, over ℤ | D_(ε_0)² = 2D_(2ε_0) − D_(ε_1), with d(2ε_0) = d(ε_1) = 2 = 2·d(ε_0) | holds off fields | locator |
| 2.5 over rings | depth 2 over ℤ | Φ(x) = X_0^p has weight p·p^(−1) = 1 | holds off fields | locator |
| 4.4 route via iterateFrobenius (N01) | depth 2, p = 2, m = 1, over 𝔽_2 and over ℤ | over 𝔽_2, X_1 + Y_1 + X_0Y_0 goes to X_1² + Y_1² + X_0²Y_0², which is its square; over ℤ, X_1² + Y_1² − X_0²Y_0² ≠ (X_1 + Y_1 − X_0Y_0)²; χ_2(X, ν) goes to 1 + X_0²ν + (X_0⁴ + X_1²)ν² + X_0²X_1²ν³ = χ_2(F X, ν) mod ν⁴ | Hopf map in characteristic p only, as stated | sentence |
| 4.5 over a commutative ring (N02) | every depth 0 over ℤ; depth 1 over an infinite field | depth 0: t_0 = 1, ϱ is the structure map, and clause 2 reads 1 − 1 = 0; the depth-1 Check uses 4.2 and keeps its infinite field | definition sound | plan hypothesis |
| Needs of 4.5 and 5.1 (C03) | clause by clause | 4.5 uses w′, ht (1.2) and Span_t, val_t (4.1); 5.1 uses P_<N, w, w′ (1.2), V_⟨z⟩ (1.4), `Module.Dual`, `Submodule.dualAnnihilator` | complete | lines added |
| Conventions, primed letters (C02) | (a′), (c′) | 3.1 comes before 3.2; (c′) comes after (c) within 4.3 | new wording fits both | sentence |

## For the maintainer

- No section id, heading or Lean name changed, and no other roadmap's text is affected. No consumer cites a changed name; this roadmap has no backticked names of its own.
- The review's "For the human reviewers" items (scope of a roadmap sourced only from an unrefereed Lean development, licence) are for the maintainers. Nothing was changed because of them.
- Nothing in the review text was suspicious.
