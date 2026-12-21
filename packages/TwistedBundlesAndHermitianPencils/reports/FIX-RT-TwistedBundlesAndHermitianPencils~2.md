# Repair of red-team round 2 — TwistedBundlesAndHermitianPencils

Reviews settled: `RT-TwistedBundlesAndHermitianPencils~2a` (needs_changes: F01, C01, N01, N02) and
`RT-TwistedBundlesAndHermitianPencils~2b` (accepted: C01, N01). The findings do not overlap: each is
settled once below. Files changed: `packages/TwistedBundlesAndHermitianPencils/README.md`,
`packages/TwistedBundlesAndHermitianPencils/Suggested.lean` (one docstring line),
`packages/TwistedBundlesAndHermitianPencils/sources.toml` (OAI26lib locator and version note). No
addition unit, `additions.json`, `metadata.toml` or `design/plan.json` changed.

## RT-TwistedBundlesAndHermitianPencils~2a/F01 (P2) — applied

Verified. SchemeAndStackFoundations §5.1 on main proves `chow_divisorClass_comparison` for X integral
separated of finite type and says the composite with §3.4's `picardToClassGroup` "is an isomorphism
for locally factorial `X`"; §3.4 proves `classGroup_picard_locallyFactorial` (injective; bijective
when locally factorial). PurityForFlatCohomology §7.4 proves that regular local rings are factorial.
The routes of 2.3(c) and 5.3 used §5.1 without the local factoriality, and the quadric cone shows the
step needs it.

Old → new. 2.3(c) route: "on a surface every line bundle is O(D) … (SchemeAndStackFoundations
§5.1)" → a surface is locally factorial (regular stalks, Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`; factorial, PurityForFlatCohomology
§7.4 and Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`), so on each integral
component every prime divisor is Cartier (`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorAddEquiv`)
and §3.4 composed in §5.1 is an isomorphism. 5.3 route: the same clause for X₀.

Pattern repaired everywhere: *Needs:* of 2.3 and 5.3 and the Dependencies of Layers 2 and 5 now list
SchemeAndStackFoundations §3.4 and PurityForFlatCohomology §7.4 (and the Tau Ceti names); the
contract "§5.1: CH¹ = Pic for regular schemes" is now the true one (§3.4 an isomorphism for locally
factorial schemes; §5.1 Cl = CH_(n−1); §3.5 for 5.3 only); the PurityForFlatCohomology contract says
"for 2.3, 3.1 and 5.3"; the Tau Ceti contract lists the two new names. Other uses of divisors checked:
2.1 (curves, AlgebraicModuliForArithmeticGeometryPartII §0.1 for regular integral proper curves) and
the 5.3 Checks need no change.

The pinned Tau Ceti (f98bd9c) has both steps in every dimension, so they are cited by name beside the
filed citation of PurityForFlatCohomology §7.4: `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`
(`TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`, an instance for every
`IsRegularLocalRing`) and `CartierDivisor.toWeilDivisorAddEquiv`
(`TauCeti/AlgebraicGeometry/CartierDivisor/Factorial.lean`, under `[IsIntegral X] [IsNoetherian X]
[∀ x, UniqueFactorizationMonoid (X.presheaf.stalk x)]`). The statements of 2.3 and 5.3 are unchanged.

## RT-TwistedBundlesAndHermitianPencils~2a/C01 (small correction) — applied

SchemeAndStackFoundations §3.4 is now cited in the route of 2.3(c) (with the F01 repair), and also in
the route of 5.3 and on both *Needs:* lines, since the routes now use its
`classGroup_picard_locallyFactorial`. That restores the filed Needs of §2 ("SSF §§3.4, 5.1"). 3.1 now
says, in prose and not on its *Needs:* line, that PurityForFlatCohomology §8.10 describes the image of
H²(X, 𝔾_m) as the intersection over codimension-one points (checked on main: Noetherian integral
regular X). The PurityForFlatCohomology contract names §8.10 "for comparison".

## RT-TwistedBundlesAndHermitianPencils~2a/N01 (format note) — applied

`Suggested.lean`, docstring of `exists_pow_eq_pow_of_numericallyTrivial`: "a proper `k`-scheme with /
structure morphism `x`" → "a proper `k`-scheme, with / its structure morphism `x`". No docstring line
now begins with a declaration keyword. No line exceeds 100 characters.

## RT-TwistedBundlesAndHermitianPencils~2a/N02 (format note) — applied differently

The *Needs:* line of 0.1 now cites the owner of the transition compatibility directly:
"SchemeAndStackFoundations Layer 2 (its section on the ℓ-adic Kummer sequence and the Tate module of
the cohomological Brauer group)". That is the new §2.26, whose `kummer_transition` makes the c₁(L) at
the levels ℓⁿ an element of H²(X, ℤ_ℓ(1)). It is not §1.1, which would make a Layer 0 section depend
on Layer 1. The route of 0.1 says so ("the classes c₁(L) at the levels ℓⁱ being compatible with the
transition maps (SchemeAndStackFoundations §2.26)"), the Layer 0 Dependencies read
"SchemeAndStackFoundations §§2.11 and 2.26", and the §2.26 contract adds "for 0.1". The layer-and-title
form on the *Needs:* line is the one 1.1–1.3 use, for the reason under b/N01.

## RT-TwistedBundlesAndHermitianPencils~2b/C01 (small correction) — applied

Verified at commit 25d68c0 of openai/math: `BoundedGerbeExponent/UniformBound.lean` declares
`instance exclusion [Fld.Generic] [Carrier.Compression] [GeometricDeformation] :
SurfaceTate.Exclusion` after `variable [ExpansionLaw] [PushLaw] [Coding.Theorem] [MasterGap]`, so it
takes seven class hypotheses (UniformBound.lean, read through the sources service, lines 60 and 72–74
of its extraction). The Check of 4.5 adds: "The library derives an instance of that class from seven
further class hypotheses (OAI26lib, file BoundedGerbeExponent/UniformBound.lean, instance exclusion),
none of them asserted here." The Scope's library paragraph gains one clause saying the same, and the
OAI26lib entry of References and of `sources.toml` (locator, folder list, version note) names the
file. 4.5 stays an interface; nothing asserts it.

## RT-TwistedBundlesAndHermitianPencils~2b/N01 (format note) — disputed

The note asks for no change now. It says that "at the port" the *Needs:* lines of 0.1 and 1.1–1.3
should write §4.10 and §2.26. A probe ran `gate --sections` on a scratch copy with "GroupSchemesOverABase
§§4.6 and 4.10" and "SchemeAndStackFoundations §§2.1, 2.11, 2.22 and 2.26" on those lines. It
reported `UNRESOLVED: … GroupSchemesOverABase §4.10: not in the README` and `UNRESOLVED: …
SchemeAndStackFoundations §2.26: not in the README` (2 blocking findings): the check resolves *Needs:*
ids against main, where the units are not applied. So the lines keep the layer-and-title form in the
package, and route, Dependencies, Scope and contracts keep the ids. The ids go onto the *Needs:* lines
at the port, once the units are applied (under For the maintainer).

## Checks run

Elaboration (`lake env lean` on `packages/TwistedBundlesAndHermitianPencils/Suggested.lean`, from the
content checkout): exit 0, one message, `Suggested.lean:62:8: warning: declaration uses 'sorry'`. No
Tau Ceti module needed building.

Signature check: `#check @TauCetiRoadmap.TwistedBundlesAndHermitianPencils.exists_pow_eq_pow_of_numericallyTrivial`
in a scratch copy elaborates to `∀ (k : Type u_1) [inst : Field k] [IsAlgClosed k] {X : Scheme}
(x : X ⟶ Spec ↧k) [IsProper x], ∃ m, 0 < m ∧ ∀ (a : LineBundleClass X), NumericallyTrivial k x a →
∀ (n : ℕ), ↑n ≠ 0 → ∃ b, a ^ m = b ^ n`. This is unchanged (only the docstring changed) and agrees
with README 0.1. No binder is lost.

Dependency check:

```
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

Needs of the sections:

```
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

`roadmaps resolve` on the README: only `SchemeAndStackFoundations §2.26` (line 118) and
`GroupSchemesOverABase §4.10` (line 170) are found nowhere. These are the package's two supplier
additions, as before. No Lean name is unresolved. The three new Tau Ceti names were checked by hand at
the pin f98bd9c (files above, and `isRegularLocalRing_stalk_of_smooth` at
`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:63`, smooth over a locally Noetherian base
with regular stalks, here Spec of a field).

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations Layer 2 (the new §2.26) | in `additions/` | yes | "By `kummer_transition` the classes `c₁(L)` at the levels `ℓⁿ` form an element `c₁(L)` of `H²(X, ℤ_ℓ(1))`", for every scheme with ℓ invertible |
| 2.3 | SchemeAndStackFoundations §3.4 | yes (main) | yes | `picardToClassGroup` for normal integral locally Noetherian X; `classGroup_picard_locallyFactorial` bijective when locally factorial |
| 2.3 | SchemeAndStackFoundations §5.1 | yes (main) | yes, with §3.4 and local factoriality | Cl = CH_(n−1) for X integral separated of finite type; composite an isomorphism for locally factorial X |
| 2.3 | PurityForFlatCohomology §7.4 | yes (main) | yes | `isRegularLocalRing_uniqueFactorizationMonoid`: a regular local ring is factorial |
| 3.1 (prose) | PurityForFlatCohomology §8.10 | yes (main) | yes (comparison only) | H²(X, 𝔾_m) = ⋂ over codimension-one points inside H²(K, 𝔾_m), X Noetherian integral regular |
| 5.3 | SchemeAndStackFoundations §§3.4 and 5.1 | yes (main) | yes | as for 2.3, componentwise on the smooth X₀ |
| 5.3 | PurityForFlatCohomology §7.4 | yes (main) | yes | as for 2.3 |

The other citations of 2.3 and 5.3 are unchanged and were tabled by both reviews.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3(c) route, A₁(X) = N(X) | ℙ¹ × ℙ¹; nodal cubic D ⊂ ℙ²; ℙ² ⊔ ℙ¹ × ℙ¹; quadric cone (outside the hypothesis) | rulings Cartier, cl = a, b, A₁ = N = ℚ_ℓ²; D Cartier, O(D) = O(3), cl(D) = 3h, normalisation of degree 1 onto D gives [D], so 3h ∈ A₁ and h ∈ N; componentwise ℚ_ℓ ⊕ ℚ_ℓ² both sides; a ruling line through the vertex is not Cartier (twice it is a hyperplane section), the cone is not smooth | holds for smooth X; smoothness used exactly at local factoriality | route |
| 5.3 route, CH¹(X₀) = Pic(X₀) | non-split smooth quadric over 𝔽_q; X₀ = Spec F ⊔ Spec F | Pic(X₀) = CH¹(X₀) = ℤ·[hyperplane], cl = c₁(O(1, 1)) = a + b after base change, as the Check says; dimension 0: Pic = 0 and no codimension-one points, CH¹ = 0 | holds | route |
| 0.1 route, limit class | Enriques Y, ℓ = 2, a = ω | c₁(ω) ≠ 0 at level 2 (ω ∉ 2·Pic) and kept by the transition from level 4 (`kummer_transition`), so the limit class is nonzero; m = 2: ω² ≅ O, c₁ = 0 at every level, limit 0 | holds, agrees with the Checks of 0.1 and 1.3 | route, *Needs:* |
| 3.1 prose, §8.10 | X = Spec ℤ; X = Spec R, R a DVR | ⋂_p Br(ℤ_(p)) = 0 = Br(ℤ) in Br(ℚ); single codimension-one point, intersection Br(R) | holds at 3.1's hypotheses | prose |
| 4.5 Check, library instance | the file at the recorded commit | 3 instance binders + 4 section class variables = 7; the conclusion is `SurfaceTate.Exclusion`; no instance of any of the seven in the file | holds; nothing asserted here | Check, Scope |
| Contract §3.4/§5.1 | quadric cone k[x, y, z]/(xy − z²) | Pic = 0, Cl = ℤ/2: injective, not bijective, not locally factorial | the stated hypothesis "locally factorial" is the right one | contract |

## Beyond the filed text

- The Tau Ceti names `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` and
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorAddEquiv` in 2.3 and the contracts,
  and `isRegularLocalRing_stalk_of_smooth` in 2.3 and 5.3: library declarations at the pin that
  realise the steps the filed route takes from PurityForFlatCohomology §7.4.
- The 4.5 Check and Scope clause on the library's instance `exclusion`: a fact about the source that
  the filed status line of §4(e) records.
- SchemeAndStackFoundations §2.26 on the *Needs:* line of 0.1: the package's own supplier addition,
  already cited by 1.1–1.3.

## Doubts about the filed text

None new. The filed status of §4(e) says the seven inputs are "supplied at AS:210–219"
(Assembly/TateSurface.lean), and that file was not opened. The README says only what UniformBound.lean
shows: the library derives the instance from seven class hypotheses, none asserted here.

## Ownership against open work

No new object is owned. The new citations are of roadmaps on main (SchemeAndStackFoundations §3.4,
PurityForFlatCohomology §§7.4 and 8.10) and of pinned Tau Ceti declarations. The overlap report lists
no open pull request that changes this roadmap or drops a cited id.

## For the maintainer

- At the port, once GroupSchemesOverABase §4.10 and SchemeAndStackFoundations §2.26 are applied, the
  *Needs:* lines of 0.1, 1.1, 1.2 and 1.3 can write those ids in place of "Layer 4 (its section on …)"
  and "Layer 2 (its section on …)" (b/N01). In the package the section check refuses them.
- No name another roadmap cites changed. No section id changed. The Lean statement is unchanged.
- No suspicious instruction was found in the reviews or the fetched file.

## Filed text

| filed section | status |
|---|---|
| §2(c) (on a surface, classes orthogonal to N(X) vanish on curves; its route through Cartier prime divisors) | reworded: 2.3(c). Its route again cites PurityForFlatCohomology §7.4 for local factoriality and SchemeAndStackFoundations §§3.4 and 5.1, as filed (a/F01, a/C01) |
| §3 (the Brauer group at the generic point), its Needs | reworded: 3.1 names PurityForFlatCohomology §8.10 in prose, as the filed route does ("§8.10 describes the image"), and not on its *Needs:* line (a/C01) |
| §4(e) (the exclusion statement), status | same: still an interface whose route is Part V. The Check of 4.5 now records the filed remark that the library supplies it by a term from seven inputs (b/C01) |
