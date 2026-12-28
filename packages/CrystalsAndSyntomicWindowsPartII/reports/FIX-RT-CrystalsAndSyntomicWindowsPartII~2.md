# FIX-RT-CrystalsAndSyntomicWindowsPartII~2: repair of red-team round 2

Two passes of red-team round 2 were read: pass a (`RT-CrystalsAndSyntomicWindowsPartII~2a`, needs_changes:
one finding F01 (P2), one small correction C01, one format note N01) and pass b
(`RT-CrystalsAndSyntomicWindowsPartII~2b`, accepted: three small corrections C01–C03, three format notes
N01–N03). Pass a's C01 and pass b's C01 are the same remark and are settled once. Every item was checked
against the filed text, the sibling packages at their board heads (AbelianDualityAndLifting on the board's
main, AbelianDualityAndLiftingPartII at the head of its package, CrystalsAndSyntomicWindows at the head of its
package), the open head that adds ResolutionInPositiveCharacteristicPartII, the pinned Mathlib and Tau Ceti,
and the SGA 3 extraction. Files changed: `README.md`, `Suggested.lean` (module docstring only),
`sources.toml` (locator of SGA3-VIIA). `additions.json`, the units and `design/plan.json` are unchanged.

## RT-CrystalsAndSyntomicWindowsPartII~2a/F01 (P2) — applied

Both notes restored. 1.1(e): "`edge_D(x) − x = ε·Dx`)" → "…`ε·Dx`; this case is not in the formal
library)"; status of 1.1 → "…with no class argument, except the case of `𝔾_a` in (e)"; Provenance adds
"the case of `𝔾_a` in 1.1(e)" to what is not in the library. Theorem of 3.5(e) gains: "What the closed term
of (UV) there takes is recorded in AbelianDualityAndLiftingPartII §1.2(e): (Rig), the class (BC) of
AbelianDualityAndLiftingPartII §1.2(d) and the lower bound of AbelianDualityAndLifting §1.2(b)."

Evidence. `filed.md` line 26 (filed §1(e)) ends "(edge_D(x) − x = ε·Dx; not in the Lean)"; line 105 (filed
§5(e)) has "What the closed term of (UV) takes is said in AbelianDualityAndLiftingPartII §2(e)". Filed §2(e)
of that roadmap is its §1.2(e) on the board (its Layer 1 holds 1.1, 1.2, 1.6; the Conventions of this README
already map its §2(b), (c), (e) to §1.2(b), (c), (e)). At the head of the AbelianDualityAndLiftingPartII
package, §1.2(e) states "Given (Rig), (BC) and the lower bound, `A` has a universal vector extension", and its
status reads "(e): complete route, proved in the formal library given (Rig), (BC) and the lower bound"; its
Conventions place (BC) in its 1.2(d) and the lower bound at AbelianDualityAndLifting §1.2(b), which on the
board's main is "(b) (lower bound) `rdim_x(A) ≤ h¹(A, O_A)`" under `### 1.2`. Pattern searched: every
"not in the Lean", "the Lean has", "closed term" and "is said in" of `filed.md`; the others (filed §2
*Dual numbers* "the Lean has them, for every natural number p", §3(e) "the Lean has this for 𝔾_m over any
ring k", §5(d) on the closed terms of (Dual), (AS), (FV)) are carried already (1.2 *Dual numbers*, 2.3(e)
with "All proved in the formal library", 3.5(d) Theorem).

## RT-CrystalsAndSyntomicWindowsPartII~2a/C01, RT-CrystalsAndSyntomicWindowsPartII~2b/C01 (small correction) — applied

The definition is cited where it stands. Conventions: "one of AbelianDualityAndLifting §1.1(a): a scheme…" →
"one in the sense of the Conventions of AbelianDualityAndLifting (*Groups over a base*, where Cartesian
arrows are defined as well): a commutative group object of the schemes over `S` whose structure morphism is
separated and of finite type, that is, a scheme …". Layer 1 Dependencies: "AbelianDualityAndLifting §1.1 (its
clauses (a) and (g) …)" → "the Conventions of AbelianDualityAndLifting (commutative groups over a base and
Cartesian arrows) and AbelianDualityAndLifting §1.1 (its clause (g): tangent modules)". Scope and contract:
"(its Conventions)" / "Its Conventions (groups over a base, Cartesian arrows, abelian schemes), its §1.1(a)
(the comparison of good projective groups with abelian varieties and abelian schemes), its §1.1(b), (f),
(g) …". Same pattern in the module docstring of `Suggested.lean` ("AbelianDualityAndLifting §1.1(a), (g)" →
"the Conventions of AbelianDualityAndLifting and its §1.1(g)").

Witness: on the board's main, `packages/AbelianDualityAndLifting/README.md` has the bullet **Groups over a
base.** in `## Conventions` (a commutative group object of `Over S` with separated finite-type structure
morphism, sections over `s`, Cartesian arrows), the bullet **Abelian schemes.** after it, and §1.1(a) =
"(a1)–(a3)", comparisons of good projective groups with abelian varieties and abelian schemes. §1.1(a) stays
cited only for that comparison: a dual pair of §1.1(b) is already made of abelian schemes ("A *dual pair*
`(A, D, P)` over `S` consists of abelian schemes"), so no section of this roadmap needs §1.1(a) as a
prerequisite, and it was dropped from the Dependencies of Layer 1.

## RT-CrystalsAndSyntomicWindowsPartII~2a/N01 (format note) — applied

New Check under 2.4: "Smoothness is needed in (4): `A = μ_p` over `𝔽_p` has the tangent basis `1 + bε ↦ b`,
and with `J = id` (Cross) holds … `R` is reduced, so `μ_p(R) = 1` and `dlog = 0`, while `C = π − 1` kills
`1`: for every nonzero strictly henselian `R` with (PB) the kernel of `C` is not the image of `dlog`,
whereas (1)–(3) and (5) hold." Values in the adversarial table below.

## RT-CrystalsAndSyntomicWindowsPartII~2b/C02 (small correction) — applied

*Lifting* route: after "a prescribed value at `r(t)`" added "(clause (d) of the section *p-bases of rings*
of DerivedDeRhamCohomology Layer 0, for `σ : C/p → k`, `f = id_k` and the family `{r(t)}`)". Clause (d) added
to the Dependencies of Layer 1 ("its clause (d), lifting along a surjection whose kernel has vanishing `p`-th
powers, for *Lifting*"), the Scope bullet and the DerivedDeRhamCohomology contract (with the statement of
(d)). Witness: at the open head that adds ResolutionInPositiveCharacteristicPartII,
`TauCetiRoadmap/DerivedDeRhamCohomology/README.md` line 409 `### 0.27 p-bases of rings`, clause (d)
*Lifting*: a surjection `σ : S → T` with `p = 0` in `S` whose kernel has `a^p = 0` for all its elements, a
ring map `f : R → T` from a ring with a `p`-basis `x`, lifts `y_i` of `f(x_i)`: exactly one `g` with
`σ ∘ g = f`, `g(x_i) = y_i`. Here `p = 0` in `C/p`, and the kernel of `C/p → k` is `(I + pC)/pC`, whose
elements `i + pc` have `(i + pc)^p ≡ i^p = 0`. The statement of *Lifting* itself (`p` regular on `R`) stays
this roadmap's.

## RT-CrystalsAndSyntomicWindowsPartII~2b/C03 (small correction) — applied

2.3(f) route now names "Mathlib `Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat`" for smooth
descent and "Tau Ceti `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`" for the retraction; both added
to the *Needs:* line of 2.3 and to "From Mathlib" / "From Tau Ceti". Pinned: Mathlib
`Mathlib/RingTheory/Etale/Descent.lean` line 56 (`[Module.FaithfullyFlat R T]`, `[Smooth T (T ⊗[R] S)]` ⊢
`Smooth R S`; here `R := R^p`, `T := R`, free over `R^p` on `1, t, …, t^(p−1)` by 1.2(c), `S := ker E`);
Tau Ceti `TauCeti/RingTheory/Henselian/SmoothSection.lean` line 167 (`[HenselianLocalRing R]`,
`[Algebra.Smooth R A]`, lifts `A →ₐ[R] ResidueField R`; `R^p ≅ R` is henselian local).

## RT-CrystalsAndSyntomicWindowsPartII~2b/N01 (format note) — not actionable in this package: the signed form waits for the sections to reach main

The note asks for the signed form (`GaussManinAndKatzPCurvature §2.5` and the like) on the *Needs:* lines
once the added sections are on main. While they are units of board packages or sections at open heads,
the section check reads the suppliers on main and refuses the signed ids (UNRESOLVED); the layer form with
the id in words passes (output below). The change belongs to the port, after the units are applied; nothing
in the package can make it now. The note on the four 0.27 sections of DerivedDeRhamCohomology needs no change:
the README names each of the two sections it uses by its title as well.

## RT-CrystalsAndSyntomicWindowsPartII~2b/N02 (format note) — applied

2.8, *The computation*: "SGA 3, Exposé VII_A, 6.1)" → "SGA 3, Exposé VII_A, 6.1, and 6.2, pp. 483–484, where
the `p`-th power of a derivation at the origin is the coefficient of `d_1⋯d_p` in the product of the `p`
points over the `p`-fold product of the dual numbers)". References and the SGA3-VIIA `locator` in
`sources.toml` add 6.2 (pp. 483–484). Read at SGA3-VIIA lines 1898–1956: 6.2 begins on printed p. 483 (running
head "… 483", page marker 41) and ends on p. 484 with `D^p = y ∘ δ`; the map `φ` picks the coefficient of
`d_1d_2⋯d_p`, and the composite with `x_1⋯x_p` is the step `d^(⊗p) ∘ Δ^p = ε_H ∘ (δ_w)^p`. 6.3 (pp. 484–485)
only names the symbolic power, so it is not cited. The identity of 2.8 itself is not in the exposé; the route
stays its support, as the note says.

## RT-CrystalsAndSyntomicWindowsPartII~2b/N03 (format note) — applied

*Needs:* of 3.5 "§§1.1, 1.2, 2.3, 2.4 and 2.8" → "§§1.1, 2.3, 2.4 and 2.8"; Layer 3 Dependencies "3.5 needs
1.1, 1.2, 2.3, …" → "3.5 needs 1.1, 2.3, …". Checked: no statement, law, Check or route step of 3.5 uses (PB),
`π`, `δ`, the named paragraphs or any clause of 1.2 (its (Cartier) law asks only `D^p = D`; step 8 uses
1.1(b)(ii), 2.3(a), (d)); 1.2 stays a prerequisite of 3.5 through 2.3. Filed §5 Needs "§§1–4" is recorded in
the Filed text table below.

## Checks

Elaboration (`lake env lean packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean` from the content
checkout): exit 0; three warnings "declaration uses `sorry`" (lines 90, 98, 108: the three theorems); no error.
Only the module docstring changed; the seven declarations are byte-identical, so their elaborated types are
the ones the worker recorded for this head, which I compared with README 1.2(a) and 2.4(5)–(10): no binder
lost, no change.

Dependency check:

```text
depcheck: 157 roadmaps, 1033 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | AbelianDualityAndLifting Conventions (*Groups over a base*) | board main, package README | yes | group object of `Over S`, separated, finite type; sections over `s`; Cartesian arrows |
| 1.1 | PCurvature §§0.3 and 1.4 | main (`### 0.3`, `### 1.4`) | yes | unchanged citation; `Derivation.pPow`, `Derivation.pow_add_iterate_eq_of_unit` |
| 1.1 | AbelianDualityAndLifting §1.1 (g) | board main | yes | "(g) *Tangent modules.*" |
| 1.2 | DerivedDeRhamCohomology §0.23 | main | yes | unchanged |
| 1.2 | DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity over a perfect field*) | head that adds ResolutionInPositiveCharacteristicPartV, line 409 | yes | unchanged |
| 1.2 | DerivedDeRhamCohomology Layer 0, section *p-bases of rings* (a), (b), (d) | head that adds ResolutionInPositiveCharacteristicPartII, line 409 | yes | (d) newly named: lifting along `σ` with `p`-th powers of the kernel zero |
| 1.2 | PCurvature §§2.0 and 2.1 | main | yes | unchanged |
| 1.2 | SchemeAndStackFoundations §0.29 | main | yes | unchanged |
| 1.2 | GaussManinAndKatzPCurvature Layer 2 (section 2.5) | unit of this package; Layer 2 ends at 2.4 on main | yes | unchanged |
| 1.2 | CrystalsAndSyntomicWindows §1.1 (a), (c), (h) | head of its package (`### 1.1 Rings of the punctured line`) | yes | unchanged |
| 1.2 | AbelianDualityAndLiftingPartII §1.1 (b) | head of its package | yes | unchanged |
| 2.3 | PCurvature §§0.2 and 0.3 | main | yes | unchanged |
| 2.3 | CrystalsAndSyntomicWindows §2.3 (g) | head of its package (`### 2.3`) | yes | unchanged |
| 2.3 | AbelianDualityAndLifting §1.1 (g) | board main | yes | unchanged |
| 2.4 | PCurvature §2.3 | main | yes | unchanged; the new Check cites only 2.3(c), (e) |
| 2.4 | GaussManinAndKatzPCurvature Layer 2 (section 2.5); ReductiveGroupsPartII Layer RG2.3 (section RG2.3.11) | units of this package; RG2.3 ends at RG2.3.10 on main | yes | unchanged |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (g) | head of its package | yes | unchanged |
| 2.8 | ShimuraCompactifications §6.18; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | unchanged; only the SGA locator changed |
| 2.8 | AbelianDualityAndLifting §3.5 (a); CrystalsAndSyntomicWindows §2.3 (a), (b) | board main; head of its package | yes | unchanged |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | unchanged |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A2 (section A2.12); Layer A4 (section A4.15) | unit of the AbelianDualityAndLifting package; unit of this package (A4 ends at A4.14 on main) | yes | unchanged |
| 3.5 | CrystalsAndSyntomicWindows §2.3 (a), (b), (d)–(i); §3.4 | head of its package (`### 3.4`) | yes | unchanged |
| 3.5 | AbelianDualityAndLifting §§1.1 (b), (f), 2.4, 3.5 (a), (b), 3.6 (a), (c) | board main (`### 2.4`, `### 3.5`, `### 3.6`) | yes | unchanged |
| 3.5 | AbelianDualityAndLiftingPartII §1.2 (b), (c), (e) | head of its package (`### 1.2`) | yes | (e) now also cited for what the closed term of (UV) takes; it says so in its status |
| 3.5 (prose) | AbelianDualityAndLiftingPartII §1.2(d); AbelianDualityAndLifting §1.2(b) | as above | yes | (BC); the lower bound |

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, group over a base, both descriptions | `𝔾_m` over `Spec ℤ`; a scheme with a group law on `S`-points only | group object: points over `s : Spec R → S` are `R^×`, natural; a law on `S`-points alone is not natural in ring maps, so neither description admits it | the two descriptions agree (Yoneda on affine `S`-schemes) | citation moved |
| 1.1(e), `𝔾_a` note | `G = 𝔾_a`, `D = d/dT` on `𝔽_p[T]`, `x = T` | `edge_D(T) − T = ε·1`, `dlog_D T = 1 = DT` | statement unchanged; status narrowed as filed | note restored |
| 1.2 *Lifting*, clause (d) step | `C = R[η]/(η²)`, `R = ℤ[T, T⁻¹]`, `k = 𝔽_p[T, T⁻¹]` | `C/p = k[η]`, kernel `ηk[η]` with `η^p = 0`; sections with `T ↦ T + bη` correspond to the derivations `D` with `DT = b`, one for each `b` | exactly one section per prescribed value, as (d) says | citation added |
| 2.3(f), smooth descent | `R^p → R` free on `1, t, …, t^(p−1)` (1.2(c)), `R ≠ 0` | faithfully flat; `A ≅ R ⊗_(R^p) ker E` smooth over `R` gives `ker E` smooth over `R^p` | the Mathlib lemma's hypotheses hold | name added |
| 2.3(f), retraction | `R^p ≅ R` by `Frob` (`R` reduced, 1.2(a)) | `R^p` henselian local with residue field `κ^p ≅ κ` separably closed; the closed fibre of `ker E` is nonempty and smooth, so has a rational point, which lifts | Tau Ceti lemma applies | name added |
| 2.4, Check `μ_p` | `R = 𝔽_p[T, T⁻¹]^sh` (strict local ring at a geometric point, (PB) by 1.2(e)), `k = 𝔽_p`, `s = s′`, `J = id` | `Tan μ_p = {1 + bε}` since `(1 + bε)^p = 1 + pbε = 1`; `v^[p] = v^p` (2.3(c), (e)); `μ_p(R) = {a : (a − 1)^p = 0} = {1}`; `dlog = 0`; `C(1) = π(1) − 1 = 0`, `1 ≠ 0` | (1): `{1} → {1}` injective; (2): image `{1}` = kernel of `dlog = 0` on `{1}`; (3): `C(0) = 0`; (5): `C = π − 1` onto by 2.4(10); (4) fails | Check added |
| 2.4, Check `μ_p`, `p = 2` | `R` as above with `p = 2` | `(1 + bε)² = 1 + 2bε = 1`; `μ_2(R) = {a : (a − 1)² = 0} = {1}` | same | none |
| 2.8, *The computation*, 6.2 | `G = 𝔾_m`, `H = R[x, x⁻¹]`, `d(x) = r` | `Δ^p(x) = x^(⊗p)`, `d^(⊗p)(x^(⊗p)) = r^p`; 6.2: coefficient of `d_1⋯d_p` in `Π(1 + d_i r)` is `r^p` | agree; `v^[p] = v^p` (2.3(e)) | locator added |
| 2.8, *The computation*, 6.2 | `G = 𝔾_a`, `H = R[x]`, `d(x) = r` | `Δ^p(x) = Σ_i 1⊗⋯⊗x⊗⋯⊗1`, `d^(⊗p)` of each term has a factor `d(1) = 0`; 6.2: `Σ d_i r` has no `d_1⋯d_p` term | both `0`; `v^[p] = 0` | none |
| 3.5(e), the closed term of (UV) | AbelianDualityAndLiftingPartII §1.2(e) at its head | "Given (Rig), (BC) and the lower bound, `A` has a universal vector extension"; status "proved in the formal library given (Rig), (BC) and the lower bound" | sentence agrees | pointer restored |
| 3.5 needs without 1.2 | every clause and step of 3.5 | uses: 1.1(b)(ii), (e); 2.3(a)–(d); 2.4 (Cross); 2.8; none of (PB), `π`, `δ`, 1.2's paragraphs | 1.2 reached through 2.3 | edge dropped |

## Ids only an open pull request defines

Unchanged: DerivedDeRhamCohomology §0.27 (*p-bases of local rings and regularity over a perfect field*) at the
head that adds ResolutionInPositiveCharacteristicPartV, and the section *p-bases of rings* (numbered 0.27
there too) at the head that adds ResolutionInPositiveCharacteristicPartII; two other open pull requests add
further sections numbered 0.27 to that layer, and the second to merge renumbers. The README cites both
sections by title as well. The family suppliers AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
CrystalsAndSyntomicWindows are board packages, cited in the bare form on *Needs:* lines as before.

## For the maintainer

- No id of this roadmap changed and no Lean name changed; consumers (CrystalsAndSyntomicWindowsPartIII,
  IV, VI, AbelianDualityOnToriPartII, FunctionFieldLeadingTermsPartIV) are unaffected.
- The status of 1.1 now excludes the case of `𝔾_a` in (e) from "proved in the formal library", as filed;
  a consumer citing 1.1(e) for `𝔾_a` cites a complete route, not a library declaration.
- At the port, the *Needs:* lines in the layer form can take the signed ids once the units are applied
  (pass b, N01).
- Ownership against open pull requests: this round states no new construction (only citations, one Check
  and a restored note), so no new ownership search was needed; the earlier one stands.
- No new source; SGA3-VIIA gains the locator 6.2 (pp. 483–484), read in the cached extraction. No text was
  requested.

## Beyond the filed text

- 2.4: the Check that smoothness is needed in (4) (`μ_p`).
- 2.3(f): the names Mathlib `Algebra.Smooth.of_smooth_tensorProduct_of_faithfullyFlat` and Tau Ceti
  `TauCeti.HenselianLocalRing.comp_surjective_of_smooth`, with their entries under the supplier contracts.
- 1.2 *Lifting*: the citation of clause (d) of the section *p-bases of rings* of DerivedDeRhamCohomology Layer 0
  for a step of the route (Dependencies, Scope and contract updated).
- 2.8 (itself beyond the filed text): the locator SGA 3, Exposé VII_A, 6.2, pp. 483–484 (README, References,
  `sources.toml`).
- 3.5(e): beside the filed pointer, what the cited section records — (Rig), (BC) and the lower bound.
- Provenance: the case of `𝔾_a` in 1.1(e) among what the library does not contain.

## Doubts about the filed text

None new.

## Filed text

| filed section | where | status |
|---|---|---|
| §1(e) The logarithmic derivative | README 1.1(e) and its *Status* | same: the note "(…; not in the Lean)" is carried again, as "this case is not in the formal library", and the status "Proved in the collection's Lean development" is qualified by it, as filed |
| §1 Needs "ADL §1(a)"; *Owned elsewhere* "ADL: §1(a) commutative groups over a base, abelian schemes, Cartesian arrows" | README Conventions, Layer 1 Dependencies, Scope, contract, module docstring | moved: the text filed as ADL §1(a) stands, on the board, in the Conventions of AbelianDualityAndLifting (*Groups over a base*, *Abelian schemes*); the citation follows it there, and ADL §1.1(a) is kept for its comparison of good projective groups with abelian varieties and abelian schemes |
| §2 *Lifting*, route (T2) | README 1.2 *Lifting* | same; one step also cited as clause (d) of *p-bases of rings* (beyond the filed text) |
| §3(f) Integration over strictly henselian rings, route | README 2.3(f) | same; two library lemmas named |
| §4 Checks | README 2.4 Checks | same; one Check added (beyond the filed text) |
| §5(e) Theorem | README 3.5(e) Theorem | same: "What the closed term of (UV) takes is said in AbelianDualityAndLiftingPartII §2(e)" is carried, with the citation following that section to the id the board gave it, AbelianDualityAndLiftingPartII §1.2(e) |
| §5 Needs "§§1–4" | README 3.5 *Needs:* and Layer 3 Dependencies | reworded: 1.2 (filed §2) is no longer a direct need, as no statement or route step of 3.5 uses it; it remains a prerequisite through 2.3 (filed §3), whose needs list it |
