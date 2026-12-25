# FIX-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~3

Repair of the design after the review `REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~2`
(one review). Its findings are headed F01–F04; its summary and adversarial table call them R01–R04.
It also lists one small correction (C01) and one format note (N01).

Files changed:

- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/plan.json`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml`

All four findings hold. Each was checked against the sources and against the suppliers on main before
it was applied.

## F01 (P2) — applied differently

Old (§4.2): Ψ with decay `O(e^(−λt))`, no compactness, and "when `V ∖ Ψ([1, ∞) × S¹_ζ × Σ)` is
bounded, (V, g) is ACyl". New:

- The definition requires that `V ∖ Ψ((1, ∞) × S¹_ζ × Σ)` be compact, with decay "as t → ∞".
- A **Truncations** bullet proves that every `V_T` is a compact manifold with boundary, that V has one
  end, and that (V, g) is ACyl in the sense of §4.1, with no extra hypothesis.
- A Check gives the full cylinder as a non-example.
- §8.4 now glues the compact truncations `S¹ × V±,(T+1)`.

**Verification.** The review's instance is right. With ψ an increasing diffeomorphism of `(0, ∞)` onto
ℝ that is the identity on `[2, ∞)`:

- `Ψ*ω − ω_∞ = (ψ′ − 1) dt ∧ du = d((ψ − t) du)`;
- `Ψ*Ω − Ω_∞ = −i(ψ′ − 1) dt ∧ σ = d(−i(ψ − t)σ)`;
- both primitives vanish for t ≥ 2, which satisfies CHNP15, Definition 3.3 ("as t→∞", CHNP15 line 835)
  and CGN25, eq. (7) (CGN25 line 366);
- yet `V ∖ Ψ((1, ∞) × Y) = (−∞, ψ(1)] × Y`, writing `Y = S¹_ζ × Σ`, is not compact.

**Why the review's exact wording is not used.** The review suggested requiring `V ∖ Ψ([1, ∞) × …)` to
be compact, saying "the set is closed". That set is never closed: it equals `K ∪ Ψ((0, 1) × Y)`, and
`Ψ(1 − 1/m, y) → Ψ(1, y)` leaves it. So it is never compact. The complement of the open end piece
`Ψ((1, ∞) × Y)` is closed, and that is the set the definition now names. It is the bounded complement of
HHN15, Definition 1.1 (HHN15 lines 63–66), which CHNP15 needs when it calls its truncations "compact
manifolds" (CHNP15 line 950).

**The Truncations route.**

- For T ≤ 1, `V_T` is a closed subset of the compact `V₁`.
- For T ≥ 1, `V_T = V₁ ∪ Ψ([1, T] × Y)`.
- `Ψ*g ≥ c g_∞` on `[1, ∞) × Y`, so a path from `Ψ(t, y)` to `V₁` has length at least `c^(1/2)(t − 1)`.
  Hence `Ψ([T, ∞) × Y)` is closed in V, and `V_T` is a manifold with boundary there.
- The interiors of the `V_T` cover V, and `Ψ((T, ∞) × Y)` is connected, so V has one end.

**Pattern.** §§3.1–3.3 already carry the Conventions' whole-domain reading and §3.1's One-end bullet.
§4.1 has HHN15's bounded U. §8.4's extra-twisted pieces are now "truncated as above". The plan's
targets 4.2 and 8.4 follow.

## F02 (P2) — applied

Old (§9.6): "∫ α²ⁿ" on `H²_ét(X_k̄, ℤ_ℓ(1))` with no étale trace cited, and a Check reading
`H⁴_ét(X_k̄, ℤ_ℓ(2)) ≅ ℤ_ℓ`. New:

- ∫ is the trace map `H^(4n)_ét(X_k̄, ℤ_ℓ(2n)) → ℤ_ℓ`, adjoint to the smooth-purity isomorphism of
  EtaleCohomologyFoundations §F.6 in its adic realisation.
- Its compatibility with base change makes it commute with the cospecialisation map.
- ComplexComparisonPartII §C6.6 carries it, with cup products, to the complex degree.
- §F.6 is added to the Needs line, the Dependencies paragraph, the scope list, the contracts and the
  plan.
- The Check now reads `… → ℤ_ℓ`, the trace of §F.6.

**Verification on main.**

- §F.6 constructs `f^!Λ ≅ Λ(d)[2d]` adjoint to the normalized smooth trace, "compatible … with
  arbitrary base change", with "the adic realizations of F.4". One of its Checks sends `c₁(O(1))` on
  `ℙ¹` to 1.
- §C6.6 says "Carry `artinSmoothTrace` through the normalized systems … `Rf_!ℤ_ℓ(d)[2d] → ℤ_ℓ`" and
  "Preserve cups".
- For a proper `X_k̄`, compact-support cohomology is ordinary cohomology.

## F03 (P2) — applied

Old (§9.3): "for n = 1 the class is that of the K3 surfaces", proved from §9.1 and K3Surfaces §3.1
alone. New:

- **Target.** A manifold of K3^[1]-type is a K3 surface in the sense of K3Surfaces §1.1: σ trivialises
  the canonical bundle, and `h^(0,1) = 0` from `b₁ = 0` and `b₁ = h^(1,0) + h^(0,1)` (ComplexKahlerGeometry
  §6.3).
- **Target.** Every projective K3 surface is of K3^[1]-type, since `S^[1] = S` and S is IHS.
- **Cited fact.** Every K3 surface, projective or not, is deformation equivalent to a smooth quartic,
  so the class is exactly the K3 surfaces (Huy99, 2.1; K3Surfaces §6.1).
- The first Check follows.

**Verification.**

- Huy99, 2.1 (printed page 13; Huy99 lines 511–516) says that a complex surface is irreducible
  symplectic exactly when it is a K3 surface, and that every K3 surface is deformation equivalent to a
  smooth quartic.
- K3Surfaces §6.1 on main says it will "construct deformation connections to the quartic example".
- K3Surfaces §4.1 states only the dense complement of the Hodge hyperplanes, as the review says, so the
  route the review sketches would need statements that section lacks. I took the review's first
  option.
- ComplexKahlerGeometry §6.3 states `b_k = Σ h^(p,k−p)`.

The Needs line, the Dependencies paragraph, the scope list, the contracts (ComplexKahlerGeometry §6.3;
K3Surfaces §§1.1 and 6.1) and plan target 9.3 follow. `sources.toml` adds Huy99 2.1.

## F04 (P2) — applied

Old (§2.3): "the completion `C ∪ {o}` carries a unique structure of normal affine variety extending the
complex structure of C". New: "there is exactly one way to make the cone with its apex o adjoined,
`C ∪ {o}`, a normal affine variety in which C is a Zariski-open subset with J₀ as its induced complex
structure; o is then the only point that can be singular, and for flat ℂⁿ it is smooth".

The locator and the mathematics are unchanged. The new sentence shares only the term "normal affine
variety" with CH24 line 94. I wrote my own sentence rather than the review's suggested one.

## Small corrections and format notes

- **C01, applied.** In the plan, `roadmap:CalibratedGeometry §1.1` is dropped from target 1.1 and
  `target:9.3` from target 9.4. The plan validator accepts only bare `target:` ids, so the second
  prerequisite could not be marked and was dropped instead. To keep README and plan in agreement, §9.4's
  Needs line now reads "§9.2". A sentence before it says the third Check compares with §9.3, which
  follows the README's practice of leaving comparison-only citations off Needs lines.
  CalibratedGeometry §1.1 stays in the plan's supplier list as a comparison.
- **N01, applied.** §5.3 now writes φ, φ′ and the path `s ↦ φ_s`. Plan target 5.3 follows.

## Questions for the author (the review's)

- **Automatic compactness?** I found no proof either: a bounded error in (ω, Ω) does not bound the
  metric near t → 0. The definition now carries compactness (F01), so the question no longer arises.
- **Nondegeneracy in IntegralLattices.** IntegralLattices does not require a nondegenerate form. Its
  Summary defines an integral lattice as "a full ℤ-submodule … with a symmetric rational bilinear form
  … integer values", and its Layer 0 carries the radical and the radical quotient. So "N is an even
  lattice" (§8.2) holds as stated, and nothing changed.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.2 compactness clause | full cylinder `ℝ × Y`, Ψ = (ψ(t), u, x); building block `Z ∖ S` | `Ψ*ω − ω_∞ = (ψ′−1)dt∧du = d((ψ−t)du)`; `Ψ*Ω − Ω_∞ = −i(ψ′−1)dt∧σ = d(−i(ψ−t)σ)`, both 0 for t ≥ 2; `V ∖ Ψ((1,∞)×Y) = (−∞, ψ(1)] × Y` not compact; for `Z ∖ S`, Z minus an open tubular collar, compact | excludes the cylinder, keeps the blocks | F01 |
| `[1, ∞)` against `(1, ∞)` | any Ψ | `V ∖ Ψ([1,∞)×Y) = K ∪ Ψ((0,1)×Y)`; `Ψ(1 − 1/m, y) → Ψ(1, y)` is not in it | never closed, never compact | `(1, ∞)` used |
| §4.2 Truncations | T = ½; T = 5; t → ∞ | `V_(1/2)` closed in `V₁`; `V₅ = V₁ ∪ Ψ([1,5]×Y)`; `abs(dt)` in `Ψ*g` ≤ `c^(−1/2)`, so distance to `V₁` ≥ `c^(1/2)(t − 1)` | compact with boundary `Ψ({T}×Y)` | new bullet |
| §4.2 one end | the full cylinder | `V ∖ V_T = Ψ((T,∞)×Y) ≅ (T,∞) × S¹ × Σ` connected; the cylinder has two ends | ACyl CY ⇒ one end | Check |
| §4.2 ACyl in the sense of §4.1 | `U = V ∖ Ψ([1,∞)×Y)`, `Φ(s,y) = Ψ(1+s,y)` | `Φ*g − g_∞ = O(e^(−λ(1+s)))`, so δ = λ; U open (`Ψ([1,∞)×Y)` closed), bounded in `V₁` | holds without the old proviso | F01 |
| §4.2 phase bullet | `e^(iθ)` | compactness does not involve Ω | unchanged | none |
| §8.4 `M_T` closed | rectangular; extra-twisted | `S¹ × V₊,(T+1) ∪_F S¹ × V₋,(T+1)`, two compact pieces, boundaries `T² × Σ±` identified by F; quotient by `Γ±` of a compact set is compact | closed | F01 |
| §9.6 trace | n = 1; n = 2 | `α ∈ H²(ℤ_ℓ(1))`: `α^(2n) ∈ H^(4n)(ℤ_ℓ(2n))`, top degree `2·2n`, twist `2n`; n = 1: `H⁴(ℤ_ℓ(2))`, c = 1; n = 2: `H⁸(ℤ_ℓ(4))`, c = `4!/(2!·4) = 3`; §F.6 Check: `c₁(O(1)) ↦ 1` on ℙ¹ | degree and twist match | F02 |
| §9.3 K3^[1] ⇒ K3 | IHS surface; 2-torus | IHS: `b₁ = 0 = h^(1,0) + h^(0,1)` ⇒ `h^(0,1) = 0`, `K ≅ O` by σ; torus: `b₁ = 4`, not IHS, not of K3^[1]-type (matches the third Check: `b₂` = 6 ≠ 22) | holds | F03 |
| §9.3 projective K3 ⇒ K3^[1] | quartic S; K3 of Picard number 0 | quartic: `S^[1] = S`, constant family; Picard number 0: only through the cited fact (Huy99, 2.1) | target and cited fact separated | F03 |
| §2.3 cited fact (reworded) | flat ℂⁿ; `ℂ⁴/{±Id}`; conifold | ℂⁿ: apex smooth; `ℂ⁴/±`: quotient singularity at o only; conifold: singular at o only | true | F04 |
| §5.3 letters | φ = φ₀ and `cφ₀`; `±φ₀` | path `((1−s) + sc)φ`; `vol` of `−φ₀` is `−e¹²³⁴⁵⁶⁷` | unchanged mathematics | N01 |
| §9.4 Needs | third Check | `c = (2n)!/(n! 2ⁿ)`: 1 (n = 1), 3 (n = 2) | unchanged | C01 |

## Checks run

**Dependency check** (`gate --candidate … --only RicciFlatManifoldsAndSpecialHolonomyDictionary`), exit 0:

```
candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)
depcheck: 102 roadmaps, 446 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check** (`gate --sections …`), exit 0:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- **Plan validator.** The worker's `validate_plan` returns `[]`. The plan now has 9 layers, 31 targets,
  92 tests (one more: the full-cylinder non-example) and 5 gaps, all for suppliers and unchanged.
- **`sources check`** on `sources.toml`: 0 problems.
- **Gate failures.** The brief listed none.
- **Lean.** No Lean was elaborated: a design has no `Suggested.lean`.

## For the maintainer

- **Other roadmaps.** No other roadmap cites this one, and no section id changed. The ACyl definition
  of §4.2 is now stronger. Any later consumer of "ACyl Calabi–Yau threefold" gets the compactness that
  closedness of the twisted connected sum needs.
- **New supplier citations.** All are on main: EtaleCohomologyFoundations §F.6, ComplexKahlerGeometry
  §6.3 and K3Surfaces §1.1 on Needs lines, and K3Surfaces §6.1 in a cited fact.
- **Supplier additions.** The planned additions (`gaps`) are unchanged.
- **Sources.** No new source was fetched. Huy99 and HHN15 were already in the manifest, and only their
  locators and `cited_for` grew.
- **Projective S in K3^[n]-type.** The design restricts K3^[n]-type to projective S. For n = 1 the
  class is the filed one, by the cited fact (Huy99, 2.1). For n ≥ 2 the equality with the filed "any
  K3 surface S" rests on deforming the Douady space `S^[n]` (Huy99, 2.2) along a family joining a
  non-projective S to a projective one. The roadmap does not state that, and no finding raised it.
- **Suspicious text.** None was found in the review or the sources.

## Filed text

| Filed entry | Where | Status |
| --- | --- | --- |
| Asymptotically cylindrical Calabi–Yau manifold | §4.2 | corrected: F01. Filed "a compact K in V, … a diffeomorphism Psi … → V minus K, part of the data, with … α, β and all their derivatives decay exponentially in t" → "… such that `V ∖ Ψ((1, ∞) × S¹_ζ × Σ)` is compact, with … `O(e^(−λt))` as t → ∞". The filed Checks 1–3 are unchanged; a non-example Check is added. |
| Twisted connected sum | §8.4 | corrected: F01, through its input. The filed wording, including "giving a closed 7-manifold M_T", is kept; the truncations are now named as the compact `S¹ × V±,(T+1)` of the corrected §4.2, which makes "closed" true. |
| Hyper-Kähler manifold of K3^[n]-type | §9.3 | corrected: F03. Filed "for n = 1 these are the K3 surfaces" and Check 1 "… and for n = 1 the class is the K3 surfaces" → targets "a manifold of K3^[1]-type is a K3 surface; every projective K3 surface is of K3^[1]-type", with "every K3 surface is" a cited fact (Huy99, 2.1; K3Surfaces §6.1). The full filed n = 1 statement is still made. |
| Beauville–Bogomolov–Fujiki form (its ℓ-adic part) | §9.6 | reworded (F02): the "degree of the top class" is named as the trace of EtaleCohomologyFoundations §F.6. |
| Calabi–Yau cone | §2.3 | same. F04 rewords a cited fact that the filed text does not contain. |
| Homotopy of G₂-structures | §5.3 | reworded (N01): the filed letters φ₀, φ₁ become φ, φ′, because φ₀ is the standard form throughout. |
| Fujiki constant | §9.4 | same. The filed need "Hyper-Kähler manifold of K3^[n]-type" is carried in the sentence before the Needs line, since its only use is the third Check (C01). |
| Torsion-free G₂-structure (its Needs "CalibratedGeometry Layer 1 (comass)") | §1.1 | same. Carried as the comparison of §1.1 and the CalibratedGeometry contract; the plan now agrees (C01). |

## Beyond the filed text

- §4.2: the Truncations bullet (compact truncations, one end, ACyl in the sense of §4.1) and the
  full-cylinder Check.
- §8.4: the sentence that `M_T` is compact without boundary.
- §9.3: the proof that K3^[1]-type manifolds are K3 surfaces (ComplexKahlerGeometry §6.3, K3Surfaces
  §1.1), and the cited fact from Huy99, 2.1 and K3Surfaces §6.1.
- §9.6: the trace of EtaleCohomologyFoundations §F.6 and its comparison through ComplexComparisonPartII
  §C6.6.
