# FIX-RT-GeometricCalculusOfVariationsDictionary~1

Repair of red-team round 1, passes a and b, both "accepted" with no finding (P1 or P2). Pass a
raised C01–C03 and N01–N02 and one question for the author; pass b raised C01–C02 and N01–N03.
Each item is settled below; a/C01 and b/N01 ask for the same change and are settled once.

## RT-GeometricCalculusOfVariationsDictionary~1a/C01, RT-GeometricCalculusOfVariationsDictionary~1b/N01 (small correction, format note) — applied differently

3.3 *Needs:* now reads "GeometricCurrents Layer G4 (its sections G4l on constancy modulo p and
G4m on small fillings modulo p, …)": 0 findings. The requested `§§G4e, G4f, G4h, G4l and G4m`,
probed in scratch, gives 2 blocking `UNRESOLVED … not in the README`, since the check reads
GeometricCurrents on main, without the units.

## RT-GeometricCalculusOfVariationsDictionary~1a/C02 (small correction) — applied

3.5, third Check: "whose largest slice is the equator, of mass |Sⁿ|(1 − t²)^(n/2) ≤ |Sⁿ|" →
"the slice at height t has mass |Sⁿ|(1 − t²)^(n/2), largest at the equator t = 0, where it is
|Sⁿ|". Same pattern searched: the 4.1 Check ("largest mass is |Sⁿ|, at the equator") was already
right.

## RT-GeometricCalculusOfVariationsDictionary~1a/C03 (small correction) — applied

2.1: the README's form (Lip ≤ λ, bound Cλ^(−p)∫(|Du|^p + |u|^p)) is exactly DeLellisSpadaro2011
Proposition 2.5 (DeLellisSpadaro2011 line 1065). The bullet now cites it, with C = C(m, Ω, Q), and
adds that Proposition 4.4, the intrinsic route, gives Lip ≤ Cλ and Cλ^(−p)∫|Du|^p, hence this form
via λ ↦ λ/C. Manifest locator updated.

## RT-GeometricCalculusOfVariationsDictionary~1a/N01 (format note) — applied

3.4 gains a comparison: Marques–Neves and Zhou map into Z_n(M; ℤ/2) (GeometricCurrents §G4h;
MarquesNeves2017 Section 2.1). B_n(M; ℤ/2) is its path component of 0. It is path-connected as
∂ of 𝐈_(n+1)(M; ℤ/2) (U restricted to {f < t}, f Morse). It is open and closed by Almgren's
isoperimetric lemma. The suggested "image of a path-connected space, hence" gives only ⊆.

## RT-GeometricCalculusOfVariationsDictionary~1a/N02 (format note) — applied

6.2, third Check, new clause: for N = 1 and u ∈ C², T = W I − ∇u∇uᵀ/W, W = √(1 + |∇u|²), and
Σ_i ∂_i T_(ji) = −∂_j u · div(∇u/W). So stationarity is the minimal-surface equation of
RiemannianGeometry/MinimalSurfaces §2.1, first where ∇u ≠ 0, then everywhere by continuity (trivial
on int{∇u = 0}; dense union).

## RT-GeometricCalculusOfVariationsDictionary~1b/C01 (small correction) — applied

Reviewer's second option: `hΩ` stays, since Ω open is the standing convention of Layers 5–6 and
stationarity is defined on an open domain. The docstring of
`hasDerivAt_integral_comp_innerVariation` and the 6.2 bullet now say that Ψ_t carries D onto D for
small |t|, so only u on D enters and openness is unused. Signature unchanged.

## RT-GeometricCalculusOfVariationsDictionary~1b/C02 (small correction) — disputed

`altCaffarelli_halfSpace_stationary_iff` is half of the Summary's headline statement 4 and a README
target with its own bullet, not a mirrored Check. It is the one test of inner stationarity on a
discontinuous integrand (1_(u>0)), outside the C¹ theorem; pass a judged it not padding. Both
declarations stay, which the reviewer allows.

## RT-GeometricCalculusOfVariationsDictionary~1b/N02 (format note) — applied

1.7: "When Γ_u is countably m-rectifiable … on Ω × ℝⁿ" → "When Ω is open and Γ_u is countably
m-rectifiable … on the open set Ω × ℝⁿ". Varifolds §§1.3 and 2.2 work on an open W (Varifolds
README, opening paragraph). The graph set itself stays defined for any Ω ⊆ ℝ^m, as filed.

## RT-GeometricCalculusOfVariationsDictionary~1b/N03 (format note) — applied

`additions/mod-p-small-fillings.md` (GeometricCurrents §G4m), route: new opening clause "if
F_M^p(T) = 0 then T = 0, F_M^p being a metric (G4h), and S = 0 serves. Otherwise, …". This comes
before the decomposition with M(A) + M(B) < 2F_M^p(T).

## Pass a's question for the author (G4m and the deformation theorem)

The question is not a finding. Answer: yes, the step meant is the deformation theorem for flat
chains modulo p, with M^p in place of M. The G4m route now says so: "by the deformation theorem for
flat chains modulo p, with M^p in place of M, proved as a step of this section by running G4a's
deformation theorem with the masses modulo p of G4e". The statement of G4m is unchanged. The route
is a sketch and does not make itself mandatory. No text of the mod-p deformation theorem (Federer
4.2.26, which MarquesNeves2017 Section 2.1 cites for mod-2 flat chains) is in the manifest, so the
unit cites no new source.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 Lipschitz approximation (Prop. 2.5 form from Prop. 4.4) | λ ↦ λ/C; u ≡ Q[[0]] | Lip ≤ C·λ/C = λ; measure ≤ C^(1+p) λ^(−p)∫\|Du\|^p ≤ C′λ^(−p)∫(\|Du\|^p + \|u\|^p); Du = 0 gives bound 0 and u_λ = u | holds | locator |
| 1.7 graph varifold, Ω open | Ω = (−1, 1), u = [[x]] + [[−x]]; Ω = [−1, 1] | Ω × ℝ open, two crossing segments; [−1, 1] × ℝ not open, so Varifolds §2.2 gives no varifold on it, while Γ_u is still defined | holds | "open" at the varifold |
| 3.5 Check 3 (slice masses) | t = 0, ±1, 1/2 with n = 1 | 2π; 0; 2π·(3/4)^(1/2) ≈ 5.44 < 2π | holds | wording |
| 3.4, B_n is the path component of 0 in Z_n | M = S² (n = 1); M = T² = ℝ²/ℤ²; U = [[S²]], f = x₃ | H₁(S²; ℤ/2) = 0, so Z₁ = B₁; H₁(T²; ℤ/2) = (ℤ/2)², the circle S¹ × {0} is a cycle off B₁, at flat distance ≥ ν from it; t ↦ [[{x₃ < t}]] runs from 0 to [[S²]], with flat steps ≤ vol{s ≤ x₃ < t} → 0 | holds | new sentence |
| 6.2, N = 1 tensor identity | u = x² + y² at (1, 0); affine u; n = 1 | ∇u = (2, 0), W = √5: direct Σ_i ∂_i T_(1i) = 4/√5 − 44/(5√5) = −24/(5√5), formula −2·12/5^(3/2) = −24/(5√5) (12 = 4 + 8(x² + y²), MinimalSurfaces §2.1 negative control); affine: T constant, both sides 0; n = 1: T = 1/W, (1/W)′ = −u′u″/W³ = −u′(u′/W)′ | holds | new clause |
| 6.2, "everywhere" from "where ∇u ≠ 0" | u = x³ on ℝ | ∇u = 0 only at 0, operator 6x/(1 + 9x⁴)^(3/2) ≠ 0 off 0: not stationary, consistent | holds | — |
| `hasDerivAt_integral_comp_innerVariation` without openness of Ω | Ω = closure D (compact); x ∈ tsupport ξ | Ψ_t is a bijection fixing ℝⁿ ∖ tsupport ξ pointwise, so Ψ_t(tsupport ξ) = tsupport ξ and Ψ_t(D) = D; Ψ_t(x) stays in D for \|t\| sup\|ξ\| < dist(tsupport ξ, ∂D) | statement true without `hΩ`; kept as convention | docstring |
| G4m route, F_M^p(T) = 0 | T = 0 | S = 0, M^p(S) = 0 ≤ C·0 | holds | new clause |
| 3.3 *Needs:* forms (scratch probes) | `§§G4e, G4f, G4h, G4l and G4m`; ids inside the layer description | 2 UNRESOLVED; 0 findings | second form kept | needs line |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | Varifolds §2.2 | main | yes: v(Γ, θ) for Γ in an open W | openness now stated |
| 3.3 | GeometricCurrents §§G4e, G4f, G4h | main | yes | unchanged |
| 3.3 | GeometricCurrents Layer G4 (G4l, G4m) | units of this package (`additions.json`) | yes: constancy modulo p with its converse; small fillings modulo p | ids named in words on the needs line |
| 3.3 | CharacteristicClasses §1.5 | main | yes | unchanged |
| 3.4 | GeometricCurrents §G4h | main | yes: Z_k(M; G) = {∂T = 0}, B_k = ∂𝐈_(k+1), ∂ flat-continuous | new sentence |
| 6.2 | RiemannianGeometry/MinimalSurfaces §2.1 | main | yes: div(Du/√(1 + \|Du\|²)) = 0 for u ∈ C²(Ω), Ω ⊆ ℝⁿ open | new clause in the third Check |
| G4m (addition) | G4h (within GeometricCurrents) | main | yes: "Prove that these are metrics" | F = 0 clause |

## Checks run

- `lake env lean packages/GeometricCalculusOfVariationsDictionary/Suggested.lean` (from the
  content checkout): exit 0, only the 8 expected `declaration uses 'sorry'` warnings (lines 97, 106,
  129, 168, 179, 217, 236, 262).
- `#check @name` for all 18 declarations, appended to a scratch copy of the file and elaborated
  once: all 18 elaborate. The types match `signatures.md` and the README statements; only a
  docstring changed in this round, and no binder was lost or changed.
- Supplier-addition check (`additions.package_problems` with the accepted plan): `0 problems`.
- Dependency check: `depcheck: 118 roadmaps, 530 edges, 0 problem(s)`, with no UPWARD or CYCLE
  line. The rerun on the final text printed `depcheck: 116 roadmaps, 523 edges, 0 problem(s)`, also
  with no UPWARD or CYCLE line. The totals moved between the two runs while the README's needs were
  unchanged; the totals vary between runs, and only the problem count is the check.
- Section check: `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253);
  PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)` and `sections: 0 finding(s) against
  39cc823c989f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main)
  block)`. The rerun on the final text gave the same result.

## For the maintainer

- No Lean name, section id or addition id changed. GeometricCurrents §§G4l and G4m keep their ids
  (`0 problems` from the addition check). No other roadmap cites a name changed here.
- When the units stand in GeometricCurrents, the 3.3 *Needs:* line can take the form
  `GeometricCurrents §§G4e, G4f, G4h, G4l and G4m`. Until then the section check refuses it, as the
  probe shows.
- `sources.toml`: DeLellisSpadaro2011 locator gains Proposition 2.5; Almgren1962 `cited_for` gains
  3.4. No new source and no `needs-references.toml`.

## Beyond the filed text

- 3.4: the sentence identifying B_n(M; ℤ/2) with the path component of 0 in Z_n(M; ℤ/2).
- 6.2: the N = 1 clause of the third Check (the tensor identity and the minimal-surface equation).
- 6.2: the remark that openness of Ω is not used by the first-variation formula.
- G4m (addition): the F_M^p(T) = 0 case and the explicit mod-p deformation step of the route.

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Graph of a Q-valued map | 1.7 | reworded: the graph set for any Ω ⊆ ℝ^m as filed; the graph varifold "(Varifolds 2.2)" formed for open Ω, the carrier Varifolds §2.2 requires |
| Q-valued Sobolev map | 2.1 | same (only the locator of the Lipschitz-approximation bullet, not a filed clause, changed) |
| Cohomological sweepout | 3.3 and 3.4 | reworded, as in the package: the filed Z_n(M; ℤ/2)_0 is now stated in 3.4 to be B_n(M; ℤ/2) |
| Volume spectrum | 3.5 | same; Check 3 says the slice masses explicitly, with the equator largest as filed |
| Stationary point under inner variations | 6.2 | reworded, as in the package, with Check 1 corrected: N01 of the fourth design review (unchanged here); Check 3 gains the N = 1 clause |
