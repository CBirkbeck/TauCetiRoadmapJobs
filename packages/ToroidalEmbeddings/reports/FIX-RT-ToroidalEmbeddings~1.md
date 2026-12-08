# FIX-RT-ToroidalEmbeddings~1: repair of red-team round 1 (passes a and b)

Two reviews: RT-ToroidalEmbeddings~1a (one finding F01, C01, N01) and RT-ToroidalEmbeddings~1b (no
finding; C01–C05, N01, N02). The one finding was checked and applied. Every small correction and
format note was checked against its source and applied; none is disputed.

## RT-ToroidalEmbeddings~1a/F01 (P2) — applied

Checks of 3.1 (third) and 3.4 (second): "a line and a transverse conic" → "a line L and a smooth conic C
meeting in two k-rational points (for instance k algebraically closed and C transverse to L)". Added
the real pair as a control: `L : z = 0`, `C : x² + y² = z²` over ℝ gives four strata and Σ_X a single
quadrant. The Check of 3.3 is true in both cases and stays unchanged.

Verification: over ℝ, `L ∩ C = {z = 0, x² + y² = 0}` is one closed point of `L ≅ P¹_ℝ` with residue
field ℂ, and the two geometric points `[1 : ±i : 0]` are transverse, so `L + C` is snc and the pair is
toroidal (both components normal). The strata are X(2) = that point, X(1) = `L ∖ C` and `C ∖ L` (each
irreducible), and X(0). The Zariski stalk at the point is ℕ² (z and `x² + y² − z²` are non-associate
primes of the local ring). So F(X) has 4 points and Σ_X is one quadrant whose two rays are the rays
of L and C. Pattern: "line and conic" also occurs in the Examples of Layer 3 (a list of examples, with
no claim about strata) and in the Check of 3.3 (true for any number of crossing points). Neither changed.

## Small corrections and format notes (all applied)

- **~1a/C01** (AT17 Lemma 5.1.3). abramovich-temkin2017 lines 1898–1913: the lemma states the
  equality of the normalized blow-up and the blow-up along `ℤ[(nI)^sat]`, and its proof gives the
  chart identity. The 1.3 "Prove" line now cites Lemma 5.1.3 for the consequence for blow-ups. The
  third statement says that the identity for every k is proved by the route there. The Lean docstring
  of `exists_pow_monomialIdeal_saturatedMultiple` says "after Abramovich–Temkin 2017, Lemma 5.1.3,
  which states the consequence for blow-ups".
- **~1a/N01**. The AT2019 reference now ends "numbering of arXiv:1606.08414v1", the version the
  manifest records. The other references are either published texts or already state their arXiv
  version.
- **~1b/C01** (GroebnerGeometry §2.3). On main, §2.3 states that over an integrally closed domain R,
  `R[S]` is integrally closed exactly when S is saturated (S finitely generated in a lattice). The route
  of 1.3 now cites it with R = ℤ for the normality of `ℤ[Q]` and keeps the log-regular argument as a
  second route. §2.3 was added to the *Needs:* of 1.3, the Layer 1 Dependencies, "From
  TauCetiRoadmap.GroebnerGeometry", the "From Tau Ceti" sentence on normality and Scope and ownership.
  Tested on `Q = P′^sat` for `J = ⟨(2,0),(0,2)⟩`: Q is finitely generated and saturated in `ℤ³`.
- **~1b/C02** (9.2 definition). thuillier2007 lines 1454–1458 ("X₀ ∩ U is the inverse image of the
  open orbit") and akmw2002 lines 535–536 (`U ∩ V_p = η_p⁻¹(T)`) agree. "Carrying X₀ to the torus" →
  "under which the preimage of X₀ in V is the preimage of the torus". `X₀ = A² ∖ V(xy(x − y))` with
  the identity chart is now excluded: the preimage of `G_m²` is `A² ∖ V(xy)`. No other occurrence of the
  phrasing (searched for "carry", "to the torus", "preimage of").
- **~1b/C03** (2.3 (a)). "Its components are regular, hence normal (2.2)" → the local equations `f_i` of
  the components through x (SchemeAndStackFoundations §4.17, `.local_equation`, `.component`) give a
  chart `ℕ^r → O_X(V)` on a Zariski neighbourhood, so the log structure is Zariski (2.1). The chart is
  valid at every geometric point of V: each `f_i` stays prime in the strict henselization (`O/f_i` is
  regular local), and distinct `f_i` are non-associate (part of a regular system of parameters).
- **~1b/C04** (fourth Check of 2.2). AdicCoefficientsAndComparisonsPartII §0.8 says only that
  `V(xy(x − y))` is not an snc support (checked on main). The Check now gives the computation: at the
  geometric point over the origin, `M̄ = ℕ³` (x, y and x − y are non-associate primes of the factorial
  strict henselization) and `O/I = k^s`, so `2 ≠ 0 + 3`. §0.8 is kept for the snc remark.
- **~1b/C05** (Tor gap citation). illusie-temkin2014-viii line 1271 (proof of Lemma 3.4.3, quoting Kato
  6.1(ii) for `Tor₁`) and lines 1279–1282 (§3.4.5) carry the vanishing. Line 1288 (Lemma 3.4.6) is the
  compatibility with strict morphisms. The README contract, the `detail` of the gap
  `log-regular-tor-independence` in the plan's `gaps` list and the manifest locator of
  `illusie-temkin2014-viii` now say "proof of Lemma 3.4.3 and §3.4.5", and the manifest adds "5.3" to
  its `cited_for`.
- **~1b/N01**. 5.3: "with the corrected route of 1.3" → "with the route of 1.3". No other "corrected"
  remains in the README or the Lean file.
- **~1b/N02**. In 1.3, third statement: the least n₀ for the identity is at least the saturation threshold
  of Abramovich–Temkin 2017, §5.1.4 (abramovich-temkin2017 lines 1914–1916). 5.3 and 5.4 need only the
  existence of such an n₀.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 Check, line + smooth conic, two rational points | k = ℂ, `L : z = 0`, `C : xz = y²` | `L ∩ C = {[1:0:0], [0:0:1]}`; strata 2 + 2 + 1 = 5 | as stated | hypothesis added |
| 3.1/3.4 control, real conic | k = ℝ, `L : z = 0`, `C : x² + y² = z²` | `L ∩ C` = 1 point, residue field ℂ; strata 1 + 2 + 1 = 4; Σ_X: 1 quadrant, 2 rays, 1 zero cell | as stated | Check added |
| 3.1 Check, char 2 | k = 𝔽̄₂, `C : xz = y²`, `L : y = 0` | `y = 0, xz = 0`: two reduced points | hypothesis holds; 5 strata | none |
| 3.4 Check, two rational points | as above | 2 quadrants, rays of L and C shared by both, 1 zero cell: two cells share two faces | as stated | hypothesis added |
| 2.2 fourth Check | `(A², V(xy(x − y)))` at 0 | `M̄ = ℕ³`, rank 3; `I = (x, y)`, `O/I = k^s`, dim 0; dim O = 2; `2 ≠ 0 + 3` | not log regular | reworded with the count |
| 2.3 (a), chart of an snc pair | `xy = 0` in `A²_k`: at 0 and at `(1, 0)` | at 0: `ℕ² → k[x,y]`, `e₁ ↦ x`, `e₂ ↦ y`; at `(1,0)`: on `D(x)`, `ℕ → O`, `1 ↦ y`, `M̄ = ℕ` | Zariski, matches 2.1 first Check | reworded |
| 2.3 (a), degenerate | D = ∅ | r = 0: chart `0 → O_X`, trivial log structure; `(X, X)` toroidal iff X regular (2.2 first Check) | holds | none |
| 9.2 definition | identity chart for `A² ∖ V(xy(x−y)) ⊆ A²`; toric X with its torus | preimage of `G_m²` = `A² ∖ V(xy)` ≠ X₀: excluded; identity chart, preimage = torus: included | old wording admitted the first, new excludes it | reworded |
| 9.2 definition, density | V étale over a toric variety Z | étale maps are open, so the preimage of the dense torus is dense: X₀ dense, as Thuillier asks | automatic | none |
| 1.3 route, normality via GroebnerGeometry §2.3 | Q = `P′^sat`, J = ⟨(2,0),(0,2)⟩; Q = ℤ (a group); Q = ℕ | `P′^sat ∋ ((1,1),1)`, finitely generated, saturated in `ℤ³`; `ℤ[t, t⁻¹]` and `ℤ[t]` normal | §2.3 applies (R = ℤ integrally closed) | citation added |
| 1.3 threshold vs AT §5.1.4 | J = ⟨(2,0),(0,2)⟩; the ℕ³ ideal | ℕ²: least n₀ = 1 and AT threshold ≤ 1 (the blow-up of `(x,y)²` is the normal blow-up of the origin); ℕ³: least n₀ ≥ 2 (fails at n = 1, k = 2) | identity at all n ≥ n₀ gives blow-up equality at all n ≥ n₀, so AT threshold ≤ least n₀ | sentence added |
| Tor gap, wording | chart `ℕ → k[x]`, `1 ↦ x`, I = ℕ_{≥1} | `Tor₁^{ℤ[t]}(k[x], ℤ[t]/(t)) = ker(x on k[x]) = 0`; `Tor_i = 0` for i ≥ 2 (`ℤ[t]/(t)` has the resolution `0 → ℤ[t] → ℤ[t]`) | statement unchanged, citation corrected | citation |

## Checks

- **Elaboration**: `lake env lean packages/ToroidalEmbeddings/Suggested.lean` from the content checkout
  gave two warnings "declaration uses `sorry`" (the two theorems, lines 93 and 109) and no error. The
  only Lean change is the docstring of `exists_pow_monomialIdeal_saturatedMultiple`.
- **Signatures**: `#check @name` of all four declarations in one scratch copy, elaborated once. The
  types are identical to the previous ones and to README 1.3: `hi`, `σ`, `hσ : IsToricCone i σ`, `G`,
  `f` are all in each signature, and no binder was lost or changed.
- **Dependency check**: `depcheck: 47 roadmaps, 181 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:`
  line. GroebnerGeometry, now also cited for §2.3, is on main and was already a supplier.
- **Full gate on a scratch copy** of the three package files: every check 0 except `git=1` ("not a git
  repository"), which comes from the scratch copy.
- **Citations**: `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name
  missing. GroebnerGeometry §2.3, AdicCoefficientsAndComparisonsPartII §§0.8, 4.1 and
  SchemeAndStackFoundations §4.17 were opened on main and say what is cited.
- **Ownership**: the new citation follows ~1b/C01. GroebnerGeometry (on main) owns the normality of
  monoid algebras of saturated monoids, and this roadmap now cites it instead of deriving it. No new
  construction is stated here.

## For the maintainer

- No Lean name changed or was added. No section id changed. Other roadmaps cite nothing that changed.
- The plan's `gaps` list changed only in the `detail` string of `log-regular-tor-independence`
  (the citation). Slug, `needs`, supplier and section are unchanged.
- Questions the reviews put to the author (not findings, no edit):
  - (~1a) Could the normalized blow-up form of the threshold be stated directly? It would need
    `Scheme.Hom.normalization` of `IdealSheafData.blowupToBase` and an isomorphism over `Spec ℤ[P]`;
    `Suggested.lean` keeps the ring form, from which it follows through Veronese invariance
    (StableReduction §2.5).
  - (~1b) The gap asks for `Tor_i` for all i ≥ 1. The route of 5.3 uses `Tor₁`, the opened sources quote
    `Tor₁`, and Kato (6.1) is uncertified. Kato's structure theorem reduces the higher vanishing to two
    facts. In equal characteristic the completed strict local ring is flat over `k[P]`, and
    `Tor_i^{ℤ[P]}(ℤ[P]/I, k[P]) = Tor_i^ℤ(ℤ[P]/I, k) = 0` because `ℤ[P]/I` is free over ℤ. In mixed
    characteristic it is `B/θ` with B flat over `ℤ[P]`, so only `Tor₁` can survive, and that is the
    regularity of θ. The statement was left as it is.
