# FIX-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~4

This round repairs the design after the review `REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~3`.
There was one review. It has two findings, headed F01 and F02 (its summary and adversarial table call
them R01 and R02), one small correction (C01) and one format note (N01).

Files changed:

- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/plan.json`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml`

Both findings hold. I checked each against the sources and against the suppliers on main (content at
`5006ff29e224`) before applying it.

## F01 (P2) — applied

Old (§8.4): the pieces were `S¹ × V±`, the circle lengths were never named, and F was
`(u, c − t, θ, r(x))` with c any constant. New: the pieces are `S¹_(ζ∓) × V±`, so each external circle
has the length of the other side's internal circle. F is now `(u, 2T + 2 − t, θ, r(x))` on the collars
`T < t < T + 2`. Extra-twisted: the lengths ξ± are data.

**Verification.**

- The review's instance is right. F puts θ₊ in the place of u₋ and u₊ in the place of θ₋. So F
  descends to the tori only when the external circle of V₊ has period ζ₋ and that of V₋ has period ζ₊.
  With ζ± = 1 and external circles `ℝ/2πℤ` there is no map.
- CHNP15 uses the same standard circle for both (Definition 3.1 and eq. (3.10); CHNP15 lines 822–829
  and 943).
- CGN25 lists "the lengths of the exterior circles ξ+, ξ−" among the gluing data, together with an
  isometry `T²₊ → T²₋` of the tori `(S¹_ζ± × S¹_ξ±)/Γ±` (CGN25 lines 403–408). At ϑ = π/2 with trivial
  groups, that isometry swaps the coordinates (u, v). It descends exactly when `ξ₊ = ζ₋` and `ξ₋ = ζ₊`.

**The constant c (the pattern of F01, and the review's second question).**

- "Glue the truncations along their boundaries" is defined only when F sends the boundary `t = T + 1`
  to the boundary, which forces `c = 2T + 2`.
- This is CGN25's convention: it truncates at `ℓ + 2` and identifies with `t₊ + t₋ = 2ℓ + 4` (CGN25
  lines 421–425). Its product region starts at `ℓ + 1`, ours at T, so `ℓ = T − 1`.
- `φ_(T,±)` is the product form for t ≥ T, since `ρ(t − T + 1) = 1` there. So `F*φ_(T,−) = φ_(T,+)`
  holds on the whole double collar.
- In the extraction, CHNP15 (3.10) reads `T + 1 − t`. The README therefore cites CHNP15 for the map and
  CGN25 for the constant.

**Same pattern elsewhere, also repaired.**

- The Conventions entry "Cylinders and gluing" now names `S¹_ζ` and an external circle `S¹_ξ`, and says
  that the rectangular sum takes the lengths crosswise. It also adds CGN25 eq. (8).
- Headline 3 of the Summary adds the length clause.
- The first Check of §8.4 now works on `S¹_(ζ∓) × ℝ × S¹_(ζ±) × Σ±` with `c − t`.
- The bullet "ϑ = π/2 with trivial groups is rectangular" now says that the isometry t exists exactly
  when `ξ± = ζ∓`.
- Plan target 8.4 follows: its statement, its hypotheses, and the tests `pullback` and `rectangular`.
- Other circles in the README do not need lengths. The uses of `S¹ × V` in §§5.2 and 6.1, the
  cylindrical end of §8.1 ("diffeomorphically") and the cross-section of §8.2 hold for every length.

## F02 (P2) — applied

Old (§9.3): "every projective K3 surface S is of K3^[1]-type, since `S^[1] = S` and S is IHS (cited
below)". New: S is IHS because it is compact Kähler as a closed complex submanifold of projective space
(ComplexKahlerGeometry §7.3), it is simply connected (K3Surfaces §2.1), and its holomorphic 2-forms
form the line `H⁰(S, K_S) ≅ H⁰(S, O_S) = ℂ`, spanned by a nowhere-zero, hence nondegenerate,
trivialising section.

**Verification on main.**

- K3Surfaces §2.1 says "This proves simple connectivity of the K3 surface and torsion-freeness of
  integral H²". This follows its Ricci-flat splitting argument and holds for every complex K3 surface
  in the sense of §1.1.
- ComplexKahlerGeometry §7.3 says "Prove nonempty closed complex submanifolds of projective space are
  compact Kähler".

**Why ComplexKahlerGeometry §7.3 is added.** The review called "projective ⇒ Kähler" immediate. By the
same rule the review applies (a citation is not a supplier), that step also needs a provider, and §7.3
is one on main. There is no cycle: neither K3Surfaces nor ComplexKahlerGeometry cites this roadmap.

**Where the new citations go.**

- K3Surfaces §2.1 and ComplexKahlerGeometry §7.3 are added to the Needs line of §9.3, the Dependencies
  paragraph and plan target 9.3.
- They are added to the scope list ("Cited, not redefined") and the contracts. The K3Surfaces §2.1
  entry now mentions simple connectivity, and ComplexKahlerGeometry gains a §7.3 entry.
- The plan's supplier list gains ComplexKahlerGeometry §7.3, and its K3Surfaces entry now mentions
  simple connectivity.

## Small corrections and format notes

- **C01, applied.** The third Check of §9.5 now says that the hypothesis of DHMV24, Theorem 1.7 holds
  for K3^[2]-type:
  - take l, m spanning a hyperbolic plane of `Λ ⊕ ⟨−2⟩`;
  - eq. (5) with `c_X = 3` gives `∫ l⁴ = 0` and `3 ∫ l² m² = 6`.

  `sources.toml` now gives DHMV24's locator as eqs. (3)–(5), and plan test `K3_2` follows. I checked
  Theorem 1.7 (DHMV24 lines 149–159, classes in `H²(X, ℤ)`, `P(2k) = (k+3 choose 2)`) and eq. (5)
  (lines 236–243).
- **N01, applied, with the pattern.**
  - The Dependencies paragraph of Layer 9 now lists everything on the Needs line of §9.3, including
    ComplexComparisonPartII §C-1.1 and K3Surfaces §3.1.
  - Comparing every Needs line with its layer's Dependencies paragraph found the same omission eight
    more times. Each is now listed:
    - §3.4: ComplexComparisonPartII §C-1.1;
    - §4.2: CalibratedGeometry §5.3;
    - §5.1: DifferentialGeometry Layer 0;
    - §5.2: DifferentialGeometry Layers 0 and 1;
    - §7.1: DifferentialGeometry Layer 1;
    - §8.4: K3Surfaces §5.2;
    - §§9.1, 9.2: AlgebraicTopology Layer 6, and for §9.2 also K3Surfaces §2.1;
    - §9.5: CharacteristicClasses §§3.2 and 6.1;
    - §9.7: ComplexTori §1.1.
  - No Needs line changed, except that of §9.3 (F02).

## The review's questions for the author

- **Douady space.** Not acted on, since it is a question. The design still defines K3^[n]-type through
  projective S. My previous report already noted that for n ≥ 2 the filed "any K3 surface S" needs
  the Douady space `S^[n]` of a non-projective S (Huy99, 2.2), together with its deformation to the
  projective case.
- **Boundary gluing or collar gluing.** Settled under F01: boundary to boundary, `c = 2T + 2`.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §8.4 F on the circles | ζ₊ = 1, ζ₋ = 2; the review's ζ± = 1 with external `ℝ/2πℤ` | θ₊ ∈ ℝ/2ℤ ↦ u₋ ∈ ℝ/2ℤ, u₊ ∈ ℝ/ℤ ↦ θ₋ ∈ ℝ/ℤ: defined; the external circles are now `ℝ/ℤ` = `S¹_(ζ∓)`, not `ℝ/2πℤ` | defined for all ζ± > 0 | F01 |
| §8.4 boundary and collars | t = T + 1; t ∈ (T, T + 2) | `2T + 2 − (T + 1) = T + 1`; (T, T+2) ↦ (T, T+2); `ρ(t − T + 1) = 1` for t ≥ T; with c = 2T + 1 the boundary would go to t = T, inside the other piece | boundary to boundary | c pinned |
| §8.4 matching | F as above | `F*(dθ₋∧dt₋∧du₋) = du∧(−dt)∧dθ = dθ∧dt∧du`; the rest is `du∧r*ω^I₋ + dθ∧r*ω^J₋ − dt∧r*ω^K₋` = `dθ∧ω^I₊ + du∧ω^J₊ + dt∧ω^K₊` under §8.3 | true | none |
| §8.4 metric and orientation | F as above | `F*(dθ₋² + dt₋² + du₋² + g_Σ₋) = du² + dt² + dθ² + r*g_Σ₋`; `r*vol₋ = (ω^J₊)²/2 = vol₊`; t ↦ 2T + 2 − t reverses the normal | isometric, orientations glue | none |
| §8.4 extra-twisted, ϑ = π/2, trivial Γ | (ζ₊, ζ₋, ξ₊, ξ₋) = (1, 2, 2, 1) and (1, 2, 1, 1) | `i z̄`: v₋ = u₊, u₋ = v₊; the lattice `ζ₊ℤ × ξ₊ℤ` goes to `ξ₊ℤ × ζ₊ℤ` and must equal `ζ₋ℤ × ξ₋ℤ`: (1,2,2,1) yes, (1,2,1,1) no (v₊ ~ v₊ + 1 is not u₋ ~ u₋ + 2); det of the swap is −1 | t exists iff ξ± = ζ∓; orientation-reversing | F01 |
| §8.4 first Check | any c | `d(c − t) = −dt`, so the pullback does not depend on c | true | F01 |
| Summary headline 3 | as §8.4 | the same lengths and map | agrees with §8.4 | F01 |
| §9.3 projective K3 ⇒ IHS | quartic `S ⊂ ℙ³`; abelian surface; Enriques surface | quartic: closed submanifold of ℙ³, π₁ = 1, `h^(2,0) = h⁰(O) = 1`; abelian: K trivial and `h^(2,0) = 1` but π₁ = ℤ⁴ and `h^(0,1) = 2`, not K3, so §2.1 does not apply; Enriques: K ≠ O, not K3 | true; the step that fails for the abelian surface is the one §2.1 supplies | F02 |
| §9.3 nondegeneracy | σ at a point x of a surface | `Λ²T*_x ≅ ℂ`, so σ_x ≠ 0 is nondegenerate | true | F02 |
| §9.5 third Check, hypothesis | K3^[2]: e, f in U ⊂ Λ; wrong c_X = 1 | `q(e) = q(f) = 0`, `q(e,f) = 1`; eq. (5): `3∫e⁴ = 3·3·0`, `3∫e²f² = 3(0 + 2) = 6` ⇒ 2; §9.4 polarisation: `6∫e²f² = 4·3·1 = 12` ⇒ 2; with c_X = 1, `∫e²f² = 2/3`, not integral | true; separates c_X = 3 | C01 |
| §9.5 third Check, polynomial | t = 2k | `(t/2 + 3)(t/2 + 2)/2 = (t + 6)(t + 4)/8`; `P(2k) = (k+3 choose 2)`, Theorem 1.7; P(0) = 3; leading `1/8 = 3/4!` | true | none |
| Dependencies paragraphs | each section | every Needs item now appears; the section check finds no CYCLE, UNRESOLVED or HELD | consistent | N01 |

## Checks run

**Dependency check** (`gate --candidate … --only RicciFlatManifoldsAndSpecialHolonomyDictionary`), exit 0:

```
candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)
depcheck: 109 roadmaps, 505 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check** (`gate --sections …`), exit 0:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- **`sources check`** on `sources.toml`: 0 problems.
- **Plan.** It has 9 layers, 31 targets, 92 tests and 5 gaps. The counts and the gaps entries are
  unchanged.
- **Gate failures.** The brief listed none.
- **Lean.** A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check`
  comparison to run.

## For the maintainer

- **Other roadmaps.** No other roadmap cites this one, and no section id or name changed.
- **New supplier citations.** Both are on main and earlier than this roadmap: K3Surfaces §2.1 (already
  a supplier) and ComplexKahlerGeometry §7.3 (a newly cited section of an existing supplier).
- **Supplier additions.** The planned additions (`gaps`) are unchanged.
- **Sources.** No source was fetched. Only DHMV24's locator grew, to include eq. (5).
- **Source issue.** In the arXiv text, CHNP15 eq. (3.10) reads `(ϑ, T + 1 − t, θ, r(x))` on
  `t ∈ (T, T + 1)`. That map does not send this collar to itself. The README takes the constant from
  CGN25, where truncation at `ℓ + 2` and `t₊ + t₋ = 2ℓ + 4` are consistent.
- **Suspicious text.** None was found in the review or the sources.

## Filed text

| Filed entry | Where | Status |
| --- | --- | --- |
| Twisted connected sum | §8.4 | corrected: F01 (the review's R01). Filed "glues the truncations at neck length T of S¹ × V_± along their boundaries T² × Σ_± by the map exchanging the extra circle with the circle of the cylindrical end" → "glues `S¹_(ζ∓) × V±,(T+1)` along `S¹_(ζ∓) × S¹_(ζ±) × Σ±` by `F(θ, t, u, x) = (u, 2T + 2 − t, θ, r(x))`", the extra circle of each side having the length of the other's internal circle. Extra-twisted: the external lengths ξ± are named as data. The rest is as filed, and it was already corrected through §4.2 in an earlier round. |
| Hyper-Kähler manifold of K3^[n]-type | §9.3 | corrected: F03 of the earlier round, as before. This round supplies the step "S is IHS" from K3Surfaces §2.1 and ComplexKahlerGeometry §7.3 (F02). No filed statement changes. |
| Riemann–Roch polynomial of a hyper-Kähler manifold, Check 3 | §9.5 | same. The filed wording is kept, with a clause showing that DHMV24, Theorem 1.7 applies (C01). |

## Beyond the filed text

- §8.4: the circle lengths, the constant `2T + 2` with the double collar `T < t < T + 2`, and the
  condition `ξ± = ζ∓` for ϑ = π/2.
- §9.3: the proof that a projective K3 surface is IHS (ComplexKahlerGeometry §7.3; K3Surfaces §2.1).
- §9.5: the verification of the hypothesis of DHMV24, Theorem 1.7 through eq. (5).
- The Dependencies paragraphs of Layers 3, 4, 5, 7, 8 and 9 now list every Needs item.
