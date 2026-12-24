# FIX-DESIGN-ToricLogarithmicAndTropicalGeometryDictionary~3: repair report

Review settled: `REV-DESIGN-ToricLogarithmicAndTropicalGeometryDictionary~2`: three findings F01–F03 and four
small corrections C01–C04, with no format notes. Its adversarial table calls the findings R01–R03; they are
F01–F03 here. Files changed:

- `packages/ToricLogarithmicAndTropicalGeometryDictionary/design/README.md`;
- `packages/ToricLogarithmicAndTropicalGeometryDictionary/design/plan.json`: targets 1.3, 4.1, 5.3, 6.5 and 8.1;
- `packages/ToricLogarithmicAndTropicalGeometryDictionary/sources.toml`: locators of five existing keys,
  with no key added and no new work cited.

## F01 (P1) — applied

Old → new: 4.1 `D(μ, ρ, v) = μ_σ(m) μ_(σ′)(m′)` → `D(μ, ρ, v) = μ_σ(m)/μ_(σ′)(m′)`, citing GS I
Definition 3.25 as its origin. The independence bullet now gives its proof: a change of m by `a ∈ Λ_ρ`
cancels, and the exchange of σ and σ′ and the λ-invariance are proved too. A new Check (the
reviewer's unit squares) separates the quotient from the product. The plan's 4.1 states D and has the test.

Evidence. The reviewer's computation is right. Take `μ_σ = μ_(σ′) = 2^a`. Then `m = (0, −1)` and
`m = (1, −1)` both give the quotient 1, while the product gives 1 and 4. GS I Definition 3.25 defines
`d_ω ⊗ D(s, e, f) = s_(h₋)/s_(h₊)`, a quotient (gross-siebert-log-degeneration-data-i line 4069–4072).
The worker's extraction of GS-F prints display fractions on one line without a bar.

- GS-F (1.10) reads `D(se′,ρ,v′)D(se,ρ,v) se(mρv′v)…` (gross-siebert-real-affine-complex line 958).
- GS-F (1.11) is the same identity written with `D(·)^(−1)` on both sides (line 962), so (1.10) is the
  quotient `D(s_e′, ρ, v′)/D(s_e, ρ, v)`.
- (1.5) at line 832 is printed the same way, so it is `μ_σ(m)/μ_(σ′)(m′)`. Chan–Leung–Ma's line 723
  is printed the same way too.

The reviewer asked for the direction of the vertex formula to be recomputed. With the quotient,
`D(v′)/D(v) = μ_(σ′)(m′_v − m′_(v′))`. GS-F (1.2) gives `m ↦ m + ⟨m, ď_ρ⟩ m^ρ_(vv′)`, which I read as
transport along the loop `v → σ₊ → v′ → σ₋ → v`, the reading of the Conventions. Then:

- For `σ = σ₊`: `⟨m, ď_ρ⟩ = −1` and `m′_(v′) = m′_v − m^ρ_(vv′)`.
- For `σ = σ₋`: the loop is reversed and `⟨m, ď_ρ⟩ = +1`, so `m′_(v′) = m′_v − m^ρ_(vv′)` again.

In both cases `D(v′) = μ(m^ρ_(vv′)) D(v)`. That is Chan–Leung–Ma (2.6) and GS-F (1.6) (the same formula
with v and v′ exchanged), as the README states. Numerical witness: `μ_σ = μ_(σ′) = 2^a`,
`m^ρ_(vv′) = (1, 0)` and `m = (0, −1)` give `D(v) = 1`. Then `m′_(v′) = (−1, −1)` and
`D(v′) = 1/2^(−1) = 2 = μ(1, 0) · D(v)`.

Pattern: D is also used in 4.3, in the change-of-vertex formula (Chan–Leung–Ma (2.9), equal to GS-F (1.11)
since `m^ρ_(v′v) = −m^ρ_(vv′)`), and in the lifting condition. Both are stated through D and are now well
defined. Recomputed: the 4.3 Check with no monodromy, where the lifting condition and `m^ρ = 0` give
`f_v′ρ = f_vρ = 1`, does not depend on the form of D. `D(1, ρ, v) = 1` holds in both readings.

## F02 (P2) — applied

Old → new: 5.3 `M_C|_U ≅ π^*M_W ⊕ ⊕_i x_(i,*)ℕ` → "the characteristic sheaves satisfy
`M̄_C|_U ≅ π^(−1)M̄_W ⊕ ⊕_i x_(i,*)ℕ`", noting that `π^(−1)M̄_W` is the characteristic sheaf of `π^*M_W`.
The first Check now computes both sides and shows why the condition on `M_C` fails for `ℙ¹` marked at 0.
The plan's 5.3 statement and test changed to match.

Evidence. GS13's Conventions introduce the overline for ghost sheaves (gross-siebert-log-gw line 138–139).
The extraction drops the overlines in Definition 1.3 (line 234), as in Definition 1.5 (line 246–250).
That definition is said to be "on the level of ghost sheaves". On `ℙ¹` over the trivial log point with the
mark 0, the global sections are `Γ(M_C) = k^×`, a group. The other side has `Γ(O^× ⊕ x_*ℕ) = k^× ⊕ ℕ`, which
is not a group, so no isomorphism of sheaves of monoids exists. With bars both sides are `x_*ℕ`.

Pattern: the other log-structure identities were read again.

- Models (i)–(iii) of 5.3 already state the stalks of `M̄_C`.
- 6.1 writes the log structure itself, `M_(C,0) ⊕_(O^×) P`, correctly: a sum of log structures over
  `O^×`.
- 6.3 works with `M̄`.

No other occurrence.

## F03 (P2) — applied

Old → new: 6.5 "If the log structures of S and X and `X → S` are Zariski and X is quasi-projective
over S, the standing hypotheses of GS13, §1" → "If S and X are schemes of finite type over a field of
characteristic 0, the log structures … Zariski, and X quasi-projective over S, the standing hypotheses
of GS13, §1 (its Conventions)". The plan's 6.5 API entry gains the same clause.

Evidence. The Conventions open with "schemes of finite type over a field k of characteristic 0"
(gross-siebert-log-gw line 134–135). The Zariski and quasi-projectivity conditions follow at lines 140–143.
Proposition 1.24 is at line 947. The `z^d` Check of 6.5 (ℙ¹, divisorial log structure at 0) is within the
hypotheses.

Pattern: every fact of the README cited from GS13 was checked.

- 5.3 "Local structure" is F. Kato's theorem, quoted in GS13 Theorem 1.1 from [Kf, p. 222]. The quoted
  hypotheses are a log smooth integral morphism over the spectrum of a strictly Henselian local ring,
  with no condition on the characteristic. GS13 §1.1 adds only that it works over `S = Spec k`. I made no
  change.
- 5.3 also cites Remark 1.4 (1), which is a consequence of that theorem.
- GS13 Definitions 1.3, 1.6, 1.12 and 1.20 are definitions.
- The other sources' standing hypotheses in Layer 6 (ACGS §1.7 for 6.4, ACGS §3 for 6.6) were already
  complete, as the review found.

## Small corrections

All four applied.

- **C01**, 5.5. "Restriction to a face of ω gives a family over the face" now has three parts.
  - Restriction to a face `ω′` on which no punctured-leg length vanishes identically gives a family over
    `ω′`. Its graph is obtained by contracting the edges whose length vanishes there. A new vertex takes the
    genus of the contracted subgraph, the sum of the genera plus `b₁`. τ has a contraction morphism to the
    new type (ACGS (2.15), and §2.6 for framed types).
  - Legs are never contracted (acgs-punctured-log-maps line 1020). So on a face where a punctured-leg
    length vanishes the restriction is not a family. These are exactly the faces that do not arise from
    generizations of punctured maps (ACGS Proposition 2.57 and the remark after it, line 1899–1923).
  - The second Check of 5.5 now states the restricted family: one vertex at 0, of genus `g(v₁) + g(v₂)`.

  I did not follow the reviewer's alternative, "removed", for a punctured leg of length zero: removing it
  would change the set of legs, which contraction morphisms keep. The filed entry "Tropical map" carries
  the same sentence; its row below reads `corrected: C01`.
- **C02**, 5.4. "Basic Setup 1.3 and §2.1.4" → "§2.2.4", and the manifest locator likewise. Basic Setup 1.3
  points to "§2.1.4" of ACGS17 and to "§2.2.4 for a brief review" (gross-siebert-intrinsic-mirror line
  300–304). §2.1.4 of *Intrinsic mirror symmetry* is about fs fibre products (line 1113).
- **C03**, 8.1.
  - The skeleton of f is now a subset `Σ(U, f) ⊆ U`: the n-dimensional locus of the points where the graded
    reductions of the `f_i` have transcendence degree n (Mihatsch (3.3)–(3.5), Definition 3.8 (1);
    mihatsch-delta-forms-lubin-tate line 2047–2098).
  - For a compact domain V, `t_f(Σ(V, f))` is the n-dimensional locus of the tropicalization (Mihatsch
    (3.8), line 2128–2133).
  - Its tropical-space structure is Corollary 3.11 (2) (line 2136).
  - A *skeleton in X* is now defined (§4.1, the paragraph before Definition 4.2, line 2774–2783), and the
    δ-form is quantified over skeletons in X.
  - New Check: Mihatsch's Example 3.10, `X = 𝔸¹ ∖ {0, 1}`, `f = x(x − 1)` (line 2118–2127). The skeleton
    is a tripod in X, and `t_f` is two to one over `(0, ∞)`. So no subset of ℝ is the skeleton.
  - Pattern: 8.2's "any skeleton Σ containing `supp ω`" (Mihatsch Definition 4.10 (1), line 3107–3115)
    now reads "skeleton Σ in X (8.1)".
  - The plan's 8.1 statement, locator and a test changed to match.
- **C04**, 1.3. Its *Needs* line and its Dependencies sentence now cite "ConeComplexesAndSubdivisions
  Layer 2 (its section on stacky fans)", since 1.3 uses the non-strict stacky fan `(Σ̂, β)`. The plan's
  1.3 prerequisites gain `gap:stacky-fans`. The contract's "uses it in 1.1–1.3" and the `gaps` entry's
  `neededBy` are now true as written. The filed Needs line of "Toric Deligne–Mumford stack" names
  "Stacky fan" too.

## Checks run

Dependency check (`gate --candidate … --only ToricLogarithmicAndTropicalGeometryDictionary`), on the final
README:

```
candidate: ToricLogarithmicAndTropicalGeometryDictionary is not in the merge order yet; checked as if placed after NormalizedLinksAndModelFunctions (the intake inserts it when its design is accepted)
depcheck: 121 roadmaps, 559 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`), on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b); NormalizedLinksAndModelFunctions (#4796 at 2a6a106)
sections: 0 finding(s) against 721a307d2d76 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Other checks:

- Plan validator (`lanes.design.validate_plan`, through the tool's Python): `problems: []`.
- `design_summary`: "8 layers, 36 targets, 122 tests, 1 gap (1 for suppliers)". The two new tests are
  `quotientNotProduct` (4.1) and `skeletonInX` (8.1).
- No README line has an odd number of backticks.
- No line I wrote exceeds 105 characters; the remaining long lines were there before.
- A design has no `Suggested.lean`, so no elaboration was run.

## Adversarial pass (every statement added or changed)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1, D as quotient | unit squares, `μ_σ = μ_(σ′) = 2^a`, `m = (0,−1)`, `(1,−1)` | quotient `1/1 = 1`, `2/2 = 1`; product 1 and 4 | quotient well defined, product not | F01 |
| 4.1, exchange of σ, σ′ | same instance, `m̃ = −m′ = (0, 1)` in `Λ_(σ′)` | `μ_(σ′)(0,1)/μ_σ(0,1) = 1 = D`; in general `μ_(σ′)(−m′)/μ_σ(−m) = D` | invariant | new bullet |
| 4.1, multiply μ by `λ(a,b) = 3^b` | `m = m′ = (0,−1)` in `Λ_v` | quotient `(1·3⁻¹)/(1·3⁻¹) = 1`; product would gain `λ(m)² = 3⁻²` | invariant | new bullet |
| 4.1, vertex formula | `m^ρ_(vv′) = (1,0)`, `μ = 2^a`, `m = (0,−1)`; both orders of σ₊, σ₋ | `m′_(v′) = (−1,−1)`, `D(v) = 1`, `D(v′) = 2 = μ(1,0) D(v)`; sign `⟨m, ď⟩ = ∓1` with loop reversed, same result | agrees with CLM (2.6) and GS-F (1.6) | none |
| 4.1, `D(1, ρ, v) = 1` Check | trivial μ | `1/1 = 1` | true | none |
| 4.3, change of vertex | no monodromy; `m^ρ_(v′v) = −m^ρ_(vv′)` | (2.9) and GS-F (1.11) agree; `f_v′ρ = f_vρ = 1` | true | none |
| 5.3, ghost-sheaf condition | `ℙ¹` marked at 0 over the trivial log point; no marks; model (ii); node `xy = 0` over `Spec(ℕ → k)` | `Γ(M_C) = k^×` vs `k^× ⊕ ℕ`, no iso; bars: `x_*ℕ = 0 ⊕ x_*ℕ`; no marks: `M̄_C|_U = 0`; stalk `Q ⊕ ℕ`; on `U` (node removed) `M̄ = ℕ = π^(−1)ℕ` | true with bars, false without | F02 |
| 6.5, Proposition 1.24 hypotheses | S over `𝔽_p`; `z ↦ z^d` on `ℙ¹_ℂ` | excluded now; within hypotheses, contact order `f^♭(1) = d` | true | F03 |
| 5.5, restriction to a face | `ℓ_E(s) = s` on `{0}`; a loop edge; `ℓ_L(s) = s` for a punctured leg; `ℓ_E = s₁` on the face `s₁ = 0` of `ℝ²_(≥0)` | contracted, genus `g₁ + g₂`; loop: `g + 1` (`b₁ = 1`); leg length 0 on `{0}`: not a family; `ℓ_E` zero on the face, contracted | true as restated | C01 |
| 5.5, positivity after restriction | linear `ℓ ≥ 0`, `ℓ ≠ 0` on `ω′`; concave `ℓ_L ≥ 0`, `ℓ_L(y) > 0` | zero set a proper face, misses the relative interior; `ℓ_L(x) ≥ tℓ_L(y) > 0` at interior x | lengths stay admissible | C01 |
| 5.4, locator | Basic Setup 1.3 | points to ACGS17 §2.1.4 and to §2.2.4 "Tropical curves and maps", which gross-siebert-intrinsic-mirror line 2483 calls the summary of Σ(X); own §2.1.4 is fs fibre products | corrected | C02 |
| 8.1, skeleton of f | `𝔾_m^an`, `f = t`; `r = 0 < n = 1`; a classical point; `𝔸¹ ∖ {0,1}`, `f = x(x−1)` | Gauss points `ζ_(0,r)`, image ℝ, multiplicity 1 (matches the 8.2 Check); `Σ′ = ∅`; trdeg 0, not in it; tripod with `ζ_(0,r)`, `ζ_(1,r)` ↦ `−log r` (r < 1), `ζ_(0,r)` ↦ `−2 log r` (r > 1) | lies in X; two to one over `(0, ∞)` | C03 |
| 8.1, skeleton in X | a sub-ray of the tripod; the tripod itself | locally closed pwl subspaces of `Σ(X, f)`; the ray is not a tropical space at its endpoint but `t_g^⋆(γ)` restricts | as Mihatsch §4.1 | C03 |
| 8.2, integral over a skeleton | `𝔾_m^an`, `ω = trop^*(φ d′x ∧ d″x)` | `Σ = ℝ`, `∫ = ∫ φ dx` | unchanged | none |
| 1.3, Needs | `(Σ̂, β)` with `β : ℤⁿ → N`, N not free | a non-strict stacky fan, the planned section's notion; supplier on main, Layer 2 | edge needed | C04 |

## Ownership

No new object was introduced except the skeleton in X. Before this round 8.1 already quantified over
skeletons; the term is now defined there, from the same source. I searched for "Ducros" together with
skeleton, and for "toric coordinates", with `roadmaps grep -i --readme-only`. The hits on main are
LogCalabiYauPairs §§7.2 and 7.4 (toric coordinates on a lattice complement), ClassicalAdicEtaleCohomologyPartII,
HodgeTateAndCanonicalSubgroups, PerfectoidSpacesPartII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower and
WeakFactorizationOfBirationalMaps. None defines Ducros's skeletons of toric coordinates on a Berkovich space.
The open hits are on large revision pull requests; their lines did not match the object. No section number
changed, and no name that other roadmaps cite changed.

## Notes for the maintainer

- The planned stacky-fan section (ConeComplexesAndSubdivisions, Layer 2, expected §2.5) is unchanged. 1.3
  now cites it, as the contract already said.
- The question for the author on 3.3 (the direction of the focus-focus chart change) is untouched. The
  sign of 4.1's vertex formula rests on the same reading of GS-F (1.2), and the formula agrees with the
  two papers under it.
- Kato's original paper ([Kf]) was not opened. 5.3 keeps citing his theorem as quoted in GS13 Theorem 1.1.

## Beyond the filed text

- The definition of `D(μ, ρ, v)` as a quotient, its well-definedness bullet with proofs, and the
  quotient-versus-product Check (4.1).
- The computation of both sides of the ghost-sheaf condition, and the `ℙ¹` non-example for the condition
  on `M_C` (5.3).
- The characteristic-0 and finite-type hypotheses of Proposition 1.24 (6.5).
- The description of restriction to a face by contraction, and the faces on which it fails (5.5).
- The precise skeleton `Σ(U, f) ⊆ U`, skeletons in X and the tripod Check (8.1).
- All are sourced above.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Open gluing data | 4.1 | same; the filed text only names the lifting condition, and D, now a quotient (F01), is design text |
| Tropical map | 5.5 | corrected: C01. Filed: "restriction to faces of ω gives families over the faces". Now: restriction to a face on which no punctured-leg length vanishes gives a family for the graph with the vanishing edges contracted; on other faces it is not a family |
| Logarithmic stable map | 6.5 | same; the filed text does not cite GS13 Proposition 1.24, whose hypotheses are now complete (F03) |
| Toric Deligne–Mumford stack | 1.3 | same; the filed Needs item "Stacky fan" is now on 1.3's *Needs* line (C04) |
| δ-form | 7.4, 8.1 | same; "glued from pullbacks `t_f^*γ` … on good boundaryless Berkovich analytic spaces" now says on which skeletons (C03) |
| Integral of a δ-form | 8.2 | same; "a skeleton containing supp ω" now refers to skeletons in X of 8.1 (C03) |

The log curve of 5.3 (F02) is not a filed section. The filed text names it only on Needs lines.
