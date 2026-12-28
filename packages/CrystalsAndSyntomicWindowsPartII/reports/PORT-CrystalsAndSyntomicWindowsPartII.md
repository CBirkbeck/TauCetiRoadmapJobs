# Port of CrystalsAndSyntomicWindowsPartII

- Branch: `roadmap/crystals-and-syntomic-windows-part-ii`, created from `158072e` (main with the three
  supplier additions applied by the worker).
- Head commit: `f95e1f4531c74744e64bb724a407564690b8687e` — "CrystalsAndSyntomicWindowsPartII: roadmap
  (README, Suggested.lean, metadata)". It adds only `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/`
  (`README.md`, `Suggested.lean`, `metadata.toml`).
- Build (`lake build TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII.Suggested`): `Build completed
  successfully (5958 jobs).` with 3 warnings, all `declaration uses 'sorry'` (lines 90, 98, 108:
  `cartier_surjective`, `cartier_units_complex`, `cartier_units_exact`). No other warning.
- Push gate: `gate CrystalsAndSyntomicWindowsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 section-needs=0 section-check=0 OK` (note: "section check: citations
  of roadmaps not on main read against the head of the open pull request that adds each:
  AbelianDualityAndLifting (#9810 at 71c17c1)").

## Draft pull request body

Adds CrystalsAndSyntomicWindowsPartII, a supplier roadmap. Its end goal is the finiteness of the
Tate–Shafarevich group, with the rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for
abelian varieties over global function fields, which DivisorClassesOnSurfacesOverFiniteFields states given
named inputs; one of those inputs, that the formula follows once one primary part of `Ш` is finite, has a
formal proof whose step at the characteristic rests on the crystal of a universal vector extension and its
syntomic window comparison, which the later parts of CrystalsAndSyntomicWindows build on this part and
AbelianDualityOnToriPartII and FunctionFieldLeadingTermsPartIV apply. This part is the infinitesimal calculus
in characteristic `p` beneath them: the logarithmic derivative of a point of a commutative group along a
derivation, its transport from `D` to `D^p` and the restricted `p`-power of tangent vectors it defines;
rings with a unit `p`-basis, with the Euler derivation `δ`, the operator `π`, descent of `δ`-fixed points
along Frobenius and integration over strictly henselian rings; the Cartier sequence
`0 → A(s) → A(s′) → R^I → R^I → 0` of a commutative group with a tangent basis (a complex exact at its
first two places, exact over strictly henselian rings for smooth `A`, and exact on the small étale site),
with its case `1 → R^× → R^× → R → R → 0` for `𝔾_m`; the identity `v^[p] = Frob_*(dV v)` for smooth
commutative group schemes over a base with `p = 0`; and, given four named classes, the pulse of a
biextension by `𝔾_m` of a dual pair of abelian schemes over a principal ideal domain, measured against a
universal vector extension, with its ten laws. `Suggested.lean` states the three ring-level clauses of the
Cartier sequence that are statable at the pins. Three general statements it uses are added to their
natural homes as new sections: the logarithmic sequence of units over a ring with a unit `p`-basis
(GaussManinAndKatzPCurvature §2.5), Lang's theorem over strictly henselian rings (ReductiveGroupsPartII
§RG2.3.11) and the vector extension of a biextension (AbelianSchemesAndArithmeticModuli §A4.15).

## Roadmaps this one depends on that are still pull requests

- AbelianDualityAndLifting (open pull request; a new roadmap). Cited throughout (Conventions, §§1.1, 2.4,
  3.5, 3.6); the same pull request adds AbelianSchemesAndArithmeticModuli §A2.12 (biextensions by `𝔾_m`),
  cited by 3.5 and by the applied unit AbelianSchemesAndArithmeticModuli §A4.15.
- ResolutionInPositiveCharacteristicPartV (open pull request; a new roadmap). It adds
  DerivedDeRhamCohomology §0.27, *p-bases of local rings and regularity over a perfect field*, cited by
  1.2 and 1.6.
- ResolutionInPositiveCharacteristicPartII (open pull request; a new roadmap). It adds the
  DerivedDeRhamCohomology section *p-bases of rings*, cited by its title in 1.2 and 1.6 (its clauses (a),
  (b), (d)).
- Not yet pull requests at all (accepted designs on the board, earlier in the merge order):
  CrystalsAndSyntomicWindows (§§1.1, 2.3, 3.4 used) and AbelianDualityAndLiftingPartII (§§1.1, 1.2 used).
  The section check refuses a signed id of these two on a *Needs:* line ("no roadmap has that name"), so
  the *Needs:* lines name them without ids and the layer Dependencies give the signed ids, as the package
  did.
- DivisorClassesOnSurfacesOverFiniteFields (open pull request) is named only as the end goal (Summary,
  Downstream consumers) and in the Conventions' remark on (R₀) (§10.6); it is not a supplier, and the
  dependency check counts no edge to it.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the rule: one structure (`HasUnitPBasis`, a `Prop`
with three real fields), three definitions with real bodies needed to state the theorems (`coeff`, `pi`,
`euler`), and three headline theorems (the ring-only clauses (5), (6)–(8), (9)–(10) of (Cart)), with a
docstring naming the headlines not statable at the pins (Cart (1)–(4) and 2.7, 2.8 and (RV), (Pulse)) and
the carriers each lacks. Changed: one docstring sentence ("the two sections the roadmap adds to its
suppliers" → "two sections of its suppliers", process wording). The single import
`TauCeti.RingTheory.Henselian.Strict` was kept: `#min_imports` reported "Imports are minimal." No headline
statable at the pins is missing: the group-level statements need points and tangent modules of a
commutative group over a scheme, which the pins lack.

`#check @name` for all seven declarations, elaborated once (appended to the module, built, removed): the
types are those recorded in the package (`HasUnitPBasis : ℕ → {R} → [CommRing R] → R → Prop`; `coeff :
HasUnitPBasis p t → R ≃ (Fin p → R)`; `pi` with `[Fact (Nat.Prime p)]`; `euler`; `cartier_surjective` with
`[Fact (Nat.Prime p)]`, `[TauCeti.IsStrictlyHenselianLocalRing R]`, `[Fintype I]`, `L : (I → R) →ₗ[R] I → R`;
`cartier_units_complex` with `[Fact (Nat.Prime p)]` and no henselian hypothesis; `cartier_units_exact` with
`[Fact (Nat.Prime p)]` and `[TauCeti.IsStrictlyHenselianLocalRing R]`). No binder is lost; each matches
the README statement in 2.4 (clause (5) over strictly henselian rings with (PB), clauses (6)–(8) for every
ring with (PB), (9)–(10) over strictly henselian rings). Nothing changed.

## README changes in the port

- **Summary** rewritten (602 → about 530 words, code spans counted as one word), adding no claim. Small
  correction from the filed "Why it matters": the package said the formal route leads to the input "the
  finiteness of one primary part of `Ш`"; the filed text names the input as "that the formula follows once
  one primary part of `Ш` is finite", on whose formal proof the crystal and the syntomic comparison rest at
  the characteristic. The Summary now says so, as the sibling roadmaps CrystalsAndSyntomicWindowsPartIII
  and PartIV do. The neighbours paragraph is shortened.
- ***Needs:* lines**: the three applied additions are now cited by id (`GaussManinAndKatzPCurvature §2.5`
  in 1.2 and 2.4, `ReductiveGroupsPartII §RG2.3.11` in 2.4, `AbelianSchemesAndArithmeticModuli §§A4.2
  and A4.15` in 3.5), replacing "its section … which this roadmap adds at the end of that layer" (process
  wording, and the red-team remark C02 asked for ids once resolvable). AbelianDualityAndLifting is now
  cited by id on the *Needs:* lines of 1.1 (§1.1), 2.3 (§1.1), 2.8 (§3.5) and 3.5 (§§1.1, 2.4, 3.5, 3.6):
  the section check resolves it against its open head. A test showed that signed ids of
  CrystalsAndSyntomicWindows, AbelianDualityAndLiftingPartII, AbelianSchemesAndArithmeticModuli §A2.12
  and DerivedDeRhamCohomology §0.27 on a *Needs:* line give `UNRESOLVED` (the first two: "no roadmap has
  that name"; the last two: not on main), so those keep the package's described form. The Conventions
  bullet *Citations of other roadmaps* is updated to match.
- **Downstream consumers**: CrystalsAndSyntomicWindowsPartIII at its head cites only 1.1(c)–(e), not
  1.2(f); the line no longer claims 1.2(f).
- **Mathlib citations added** (see the next section) in 1.1(c), 1.2(c), the two *Needs:* lines and
  `### From Mathlib`.
- Order: the package was already in the required order (overview, Conventions, layers, Downstream
  consumers, Scope and ownership, Exact supplier contracts, References), with a section *Provenance: the
  formal library* between Downstream consumers and Scope, as the sibling AbelianDualityAndLifting has it;
  kept.
- Review remark C01 (the bibliographic fields of the MilneAG record in `sources.toml`) does not apply to the
  port: the roadmap folder carries no source manifest, and the applied ReductiveGroupsPartII unit cites
  `[Milne AG]`, which that roadmap's references already list.

## Supplier replacements and duplication removals

- 1.1(c): the correspondence between derivations of `R` and ring sections of `R[ε] → R` is the case
  `B = R[ε]`, `I = εR` of Mathlib's `derivationToSquareZeroEquivLift`
  (`Mathlib/RingTheory/Derivation/ToSquareZero.lean`, line 115). The filed statement stays and is now
  carried as the citation of it (cited from there), with the Tau Ceti automorphism form kept.
- 1.2(c): the direction "pushout ⇒ the images of the basis form a basis" of the transfer of bases is
  Mathlib's `IsBaseChange.basis` (`Mathlib/RingTheory/TensorProduct/IsBaseChangeFree.lean`, line 32),
  applied to the `IsBaseChange` field `out` of `Algebra.IsPushout` (`Mathlib/RingTheory/IsTensorProduct.lean`,
  line 614); cited in a parenthesis. The converse is not one lemma in Mathlib; the clause stays.
- No target was deleted. Duplication sweep by object (`roadmaps grep` over main and every open head, and
  the board packages of the family) for: the logarithmic derivative of a point along a derivation; the
  restricted `p`-power of tangent vectors and the `p`-map of a group scheme (GroupSchemesOverABase, on
  main and at the heads of the pull requests that revise it, says it does not treat it); rings with a
  unit `p`-basis, the Euler derivation and `π` (DerivedDeRhamCohomology §0.27 and *p-bases of rings* at
  their heads state the general `p`-basis notion and are cited; no other owner); Lang's theorem over
  strictly henselian rings, the vector extension of a biextension, the logarithmic sequence `(π − 1)`,
  descent of fixed points along Frobenius. No second owner was found; the hits were consumers of this
  roadmap (CrystalsAndSyntomicWindowsPartIII, PartIV, AbelianDualityOnToriPartII) or unrelated uses of the
  words. In the pinned libraries there is no ring-level `p`-basis (only `TauCeti.IsPBasis` and
  `TauCeti.IsPIndependent` for fields) and no Cartier-sequence statement; Tau Ceti's
  `AlgebraicGeometry.Scheme.artinSchreier_sequence` (`TauCeti/AlgebraicGeometry/Sites/Etale/ArtinSchreier.lean`,
  line 420) is the sequence of `x ↦ x^p − x` on `𝔾_a`, another statement. Loogle had no hits for the
  seven declarations; LeanSearch was unavailable (HTTP 500) when the worker built the lead list.
- Ownership against open pull requests: checked, with `roadmaps grep` over all 468 open heads and the
  sibling checkouts listed for this job. No declaration of `Suggested.lean` shares a fully qualified name
  with a declaration of a readable roadmap.

## Citations checked

Every cross-roadmap citation was checked at main (`8c4420f` plus the applied additions at `158072e`) or at
the open head that defines it:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3 | PCurvature §§0.2, 0.3, 1.4 | main | yes | restricted Lie algebras, `p`-th power and Hochschild, rank one |
| 1.2 | PCurvature §§2.0, 2.1 | main | yes | comparison only |
| 2.4 | PCurvature §2.3 | main | yes | local horizontal-unit criterion |
| 1.2, 1.6 | DerivedDeRhamCohomology §0.23 | main | yes | `p`-bases of fields |
| 1.2, 1.6 | DerivedDeRhamCohomology §0.27 | head of ResolutionInPositiveCharacteristicPartV | yes | definition of a `p`-basis of a ring and its Cartier coefficients with their two laws |
| 1.2, 1.6 | DerivedDeRhamCohomology, section *p-bases of rings* (clauses (a), (b), (d)) | head of ResolutionInPositiveCharacteristicPartII | yes | reducedness and localisation; derivations on a `p`-basis; lifting along a surjection with kernel of vanishing `p`-th powers |
| 1.2, 1.6 | SchemeAndStackFoundations §0.29 | main | yes | relative Frobenius of an étale morphism |
| 1.2, 2.4 | GaussManinAndKatzPCurvature §2.5 | `158072e` (applied unit) | yes | clauses (1), (3), (4), (5) |
| 2.4 | ReductiveGroupsPartII §RG2.3.11 | `158072e` (applied unit) | yes | case `𝔾_aⁿ`, `q = p` |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | universal vector extension |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.15 | `158072e` (applied unit) | yes | (a)–(d) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.12 | head of AbelianDualityAndLifting | yes | biextensions, row extensions, Baer sums (its (2)) |
| 2.8 | ShimuraCompactifications §6.18 | main | yes | `F`, `V` of flat commutative group schemes |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | `V` through symmetric tensors |
| 1.1, 2.3, 2.8, 3.5 | AbelianDualityAndLifting Conventions, §1.1(a), (b), (f), (g), §1.2(b), §2.4, §3.5(a), (b), §3.6(a), (c), (Rig) | head of AbelianDualityAndLifting | yes | (Dual) is its §2.4 class; (FV) its §3.5(b) |
| 1.2, 2.3, 2.4, 2.8, 3.5 | CrystalsAndSyntomicWindows §1.1(a), (c), (h), §2.3(a)–(i), §3.4 | accepted board design | yes (design) | not yet a pull request |
| 1.2, 3.5 | AbelianDualityAndLiftingPartII §1.1(b), §1.2(b)–(e) | accepted board design | yes (design) | not yet a pull request |
| comparisons | KTheoryFiniteLocalFields §3.0, CrystallineCohomology §CR.4.8, ReductiveGroups §7a.2 and Layer 9E, AbelianSchemesAndArithmeticModuliPartII §P1.1, GroupSchemesOverABase | main | yes | no statement rests on them |
| Conventions | DivisorClassesOnSurfacesOverFiniteFields §§10.6, 10.7 | its open head | yes | (R₀); joints of the formal route |

All 40 Tau Ceti and Mathlib names of the README were found at the pins (Tau Ceti `f98bd9c`, Mathlib
`9a422c5`) with their namespaces, plus the three Mathlib names added in the port.

## Unresolved

- DerivedDeRhamCohomology §0.27 is defined at four open heads with four subjects (ResolutionInPositive-
  CharacteristicPartV: *p-bases of local rings and regularity over a perfect field*, the one cited here;
  PartII: *p-bases of rings*; PartIII: *p-bases of fields: Jacobians, Hasse–Schmidt lifts and
  transcendence bases*; PartVII: *Intersections and the Frobenius chain of a p-independent family*). The
  merge order puts PartV first (504, then 505, 506, 526), so its section should keep 0.27; if another
  merges first, the citation `DerivedDeRhamCohomology §0.27` here must follow PartV's section to its new
  id. The PartII section is cited by title, so its renumbering breaks nothing.
- AbelianSchemesAndArithmeticModuli §A4.15: the board package NeronModelsAndHeightsPartII also adds an
  A4.15 to that roadmap (*First étale cohomology over a separably closed field*, a different statement).
  The second to merge renumbers its addition and its citations. NeronModelsAndHeightsPartII is earlier in
  the merge order (555 against 557).
- The applied unit AbelianSchemesAndArithmeticModuli §A4.15 cites A2.12, which exists only at the head of
  AbelianDualityAndLifting; that pull request must merge first (it is a dependency anyway).
- The package review's question (which head carries A2.12) is answered: the head of AbelianDualityAndLifting
  has it, with clauses (1)–(3), and its (2) states what A4.15 and 3.5 use.

## Dependency check

```text
depcheck: 159 roadmaps, 1049 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: AbelianDualityAndLifting (#9810 at 71c17c1)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Adversarial mathematics pass

Computed values on `𝔽_p[T, T⁻¹]` (`t = T`) were produced by a short script on Laurent polynomials over
`𝔽_p`, for `p = 2, 3, 5`, 200 random elements each; the other rows by hand.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: sign of `dlog` | `𝔾_m`, `D = T·d/dT`, `x = T` | `(T + εT)/T = 1 + ε`, so `dlog = 1`; reversed difference `−1` | sign pinned | none |
| Conventions: normalisation of `δ` | `p = 2, 3, 5`, `x = T` | `(d/dT)^(p−1)(T)` = `1`, `0`, `0`; `T − (πT)^p = T` in each case | `d/dT` fails the identity of 1.2(b) for every `p` (the Check says `p ≥ 3`, also true) | none |
| Conventions: `π` | `T^p`, `p = 2, 3, 5` | `π(T^p) = T`; variant `c_0^p` gives `T^p ≠ T` | `π` is the root coefficient | none |
| Conventions: `tick` | `(a + bε)(c + dε)` | `tick = (ad + bc)/(ac) = b/a + d/c`; `tick(a) = 0` | additive | none |
| 1.1(a), (b)(i): Hochschild | `a = T² + T`, `f = T⁵ + T⁻²`, `D = d/dT`, `p = 2, 3, 5` | `(aD)^p f = a^p D^p f + (aD)^(p−1)(a)·Df` holds; correction `(aD)^(p−1)(a) = T + T²` for each `p` | correction term nonzero, needed | none |
| 1.1(b): chain formula | `a = T`, `E = d/dT`, `x_0 = T`; `p = 3` symbolic; `n = 0` | `(T·d/dT)^p(T) = T` vs `T^p(d/dT)^p T = 0`; `D³x_0 = a³x_3 + 3a·Da·x_2 + D²a·x_1`; at `n = 0`, `p = 2`, `D = 0`, `a = 0`, `x_0 = 1`: `1` vs `0` | the `D^(p−1)(a)·x_1` term is needed; the route's range `1 ≤ n ≤ p` excludes the bad `n = 0` | none |
| 1.1(b)(ii) | `D = d/dT`, `u = T³`, `p = 2, 5` | `p = 5`: `u⁻¹D⁵u = 0`; `(u⁻¹Du)^5 = 3T⁻⁵`, `D⁴(3T⁻¹) = 2T⁻⁵`, sum `0`; `p = 2`: `T⁻² + T⁻² = 0` | holds | none |
| 1.1(c): edges | `d/dT` on `𝔽_p[T]`, `T²` | `edge(T²) = T² + 2Tε = (T + ε)²` | ring map; section form is Mathlib's `derivationToSquareZeroEquivLift` | citation added |
| 1.1(d): fixed points | `R = 𝔽_p[T]`, `s = id`, `t = Frob ∘ s` | `d/dT(T) = 1 ≠ 0`; `(d/dT)^p = 0`; `d/dT(T^p) = 0` | separates `s` from `t` | none |
| 1.1(e): `dlog` | `𝔾_a`, `𝔾_m`, `D = 0`, `rD` with `r = T`, `x = T` | `Dx`; `x⁻¹Dx`; `0`; `(Tδ)(T)/T = T = T·1` | additive vs multiplicative distinguished; scaling law | none |
| 1.1(f): detecting linear terms | `k[x]`, `P = (x)`, `{d/dx}` vs `{0}` | `f = xg`, `f′ ∈ P ⇒ g ∈ P ⇒ f ∈ P²`; `{0}`: `f = x` passes, `s·x ∉ P²` | wrong family excluded | none |
| 1.2(a): (PB) and `coeff` | 200 random `x`, `y` per `p`; zero ring; perfect field | `Σ c_i^p T^i = x`, `π(x^p) = x`, `π(y^p x) = y·π(x)` all true; zero ring: both sides singletons; perfect `k`: `t = (t^(1/p))^p·1 = 1^p·t` | (PB) holds on Laurent polynomials, fails on perfect rings | none |
| 1.2(b): Euler derivation | same samples | formula `Σ i·c_i^p T^i` equals `T·d/dT`; `δ^p = δ`; `δ^(p−1)x = x − (πx)^p`; `π ∘ δ = 0`; Leibniz: all true; `δ^(p−1)(1 + T) = T = (1 + T) − 1^p` | holds, including `p = 2` | none |
| 1.2(d): constants | `δ` on `𝔽_p[T^(±1)]`; `D = 0` | `δ(T^j) = j·T^j`, kernel `𝔽_p[T^(±p)]`, basis `1, …, T^(p−1)`; `D = 0` has `D^p = D` but no unit with `Dt = t` | hypothesis `Dt = t` needed | none |
| 1.2(e), (f): stability, descent | étale `R[x]/(x^p − x + 1)` (derivative `−1`); `T^p` vs `T` | `δ(T^p) = 0`, `T^p = Frob(T)`; `δ(T) = T ≠ 0` | fixed points are Frobenius images | none |
| 1.2: Laurent examples | end `∞`, `u = T⁻¹` | `δ = T·d/dT = −u·d/du`, so `(δx)_i = −i·x_i` | `ε_∞ = −1` | none |
| 1.2: Lifting | `R = ℤ[T, T⁻¹, X]` | `g(X)` may be `0` or `p`: two lifts with `g(T) = u` | one-element `p`-basis needed | none |
| 1.6: finite unit `p`-bases | `(T, T²)`, `p = 2, 3`; `r = 0`; `r = 2` | `p = 3`: `T² = 1·t_1² = 1·t_2`; `p = 2`: `T² = T²·1 = 1²·t_2`; `r = 0`: perfect `R`; `r = 2`: `δ_j` eigenvalues `(a, b)` on `T_1^a T_2^b` | Checks and statement agree | none |
| 2.3(b): scaling formula | `𝔾_a`, `D = d/dT`, `a = T`, `v = 1`, `p = 2, 3, 5` | `Θ_(TD)(T) = (TD)^(p−1)(T) = T`; right side `T^p·0 + T·1 = T`; without correction `0` | correction needed | none |
| 2.3(c), (e): restricted power of `𝔾_m` | `F = r·z·d/dz` on `R[z, z⁻¹]` | `F^p z = r^p z`, so `v^[p] = v^p`; `𝔾_a`: `0` | `0` and `v ↦ v` models excluded | none |
| 2.3(d) with 2.4(3) for `𝔾_m` | `x = T^n`, `D = δ` | `v = n`; `Θ_δ(v) = n^p + δ^(p−1)(n) = n = v` | coordinate formula consistent with `dlog_(δ^p) = dlog_δ` | none |
| 2.3(f): integration, `𝔾_m` | `Θ_δ(v) = v` | `v^p + v − (πv)^p = v` iff `πv = v` | matches 2.4(9) | none |
| 2.4(1)–(3): `𝔾_a`, `J = 0` | 200 samples per `p` | `ker π = im δ` (preimage `Σ_(i≠0) i⁻¹c_i^p T^i`) true | exact for every (PB) ring | none |
| 2.4(3): `𝔾_m`, `J = id` vs `J = 0` | `a = T, T^p, T⁻³` | `a⁻¹δa = 1, 0, −3`; `(π − 1)` of each `= 0`; with `J = 0`: `π(1) = 1 ≠ 0` | (Cross) needed | none |
| 2.4(4): smoothness | `μ_p`, `J = id`, nonzero reduced `R` | `dlog = 0`, `C(1) = π(1) − 1 = 0` | smoothness needed | none |
| 2.4(5), (10); `cartier_surjective`, `cartier_units_exact` | `𝔽_p[T^(±1)]` (not local); `I = ∅`; `L = 0`; `I = Fin 1`, `L = id` | constant term of `πb − b` is `0` on all samples, so `1` is missed; `R^∅` a singleton; `L = 0`: `π(c^p) = c` | strict henselianity needed for `L = id`; the class excludes the Laurent ring | none |
| `cartier_units_complex` | units `c·T^n` of `𝔽_p[T^(±1)]`; zero ring | `a⁻¹·euler(a) = n`; zero iff `p ∣ n` iff `a = (c·T^(n/p))^p`; `π(n) = n`; zero ring: `Rˣ` a singleton | all three conjuncts hold | none |
| 2.7: étale form | `R′ = R[x]/(x^p − x + 1)` | `π(x^p) − x^p = x − x^p = 1` | exact as sheaves, not on sections | none |
| 2.8: `v^[p] = Frob_*(dV v)` | `𝔾_m` (`V = id`), `𝔾_a` (`V = 0`), `v = T` | `T^p = T^p`; `0 = 0`; untwisted `dV v = T ≠ T^p`; `d^(⊗p) ∘ N = p!·d^(⊗p)`: `2 = 0` (`p = 2`), `6 = 0` (`p = 3`) | twist needed; no division by `p!` | none |
| 3.5(c), (d): rank zero | `X = Y = 0`, local `𝔽_p(T)`, `u = T`, `D = δ` | `P = 1`; Cartier: `1 − 0 − 1 = 0`, right side `0`; Frobenius: `dlog(T^p) = 0` | laws consistent | none |
| 3.5(c): transpose | `M = [[1,2],[0,1]]` over `𝔽_3`, `w = e_1`, `v = e_2` | `(Mw)·v = 0 = w·(Mᵀv)`; wrong `w·(Mv) = 2` | convention pinned | none |
| 3.5(e): (RV) | scaling `v ↦ av` | both sides multiply by `a^p` | same variance | none |
| `Suggested.lean` context | `#check @name`, all seven | every needed binder present (see above) | generality equals README | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Statement: Scope, statuses, Owned elsewhere, Notation | Summary; Conventions; Scope and ownership | reworded |
| §1(a), (b), (d)–(f), Check | 1.1(a), (b), (d)–(f), Checks | reworded; route of (b): corrected: F01 (the induction runs over `1 ≤ n ≤ p`, with `c_(n,0) = c_(n,n+1) = 0`) |
| §1(c) | 1.1(c) | reworded; the correspondence of sections and derivations is cited: Mathlib `derivationToSquareZeroEquivLift` (the case `B = R[ε]`, `I = εR`; Mathlib states it for every square-zero ideal and for derivations over any base ring); the statement stays |
| §2(a) | 1.2(a) | reworded; `p`-basis and the laws of `coeff` cited from DerivedDeRhamCohomology §0.27, `π(x^p) = x` from GaussManinAndKatzPCurvature §2.5; (PB) is `HasUnitPBasis` |
| §2(b) | 1.2(b) | reworded; laws cited from GaussManinAndKatzPCurvature §2.5; `δ` by its formula is `HasUnitPBasis.euler` |
| §2(c) | 1.2(c) | reworded; one direction of the transfer of bases cited: Mathlib `IsBaseChange.basis` with `Algebra.IsPushout` |
| §2(d)–(f), Laurent examples, Lifting, Dual numbers, Check | 1.2(d)–(f), the three named paragraphs, Checks | reworded |
| §3(a)–(f), Check | 2.3(a)–(f), Checks | reworded |
| §4 Data, (Cross), (Cart) (1)–(10), Theorem, Route, Check | 2.4 | reworded; (5)–(10) also stated in `Suggested.lean` |
| §4 Nearest text | 2.4, Nearest text | corrected: F03 (filed with the plain action of `O_X` on closed forms; now Milne's `X′`, with `f` acting as `f^p`) |
| §4 Addition 1 | GaussManinAndKatzPCurvature §2.5 (applied supplier unit) | moved; filed (i)–(iii) are its items (3)–(5); hypothesis unchanged |
| §4 Addition 3 | ReductiveGroupsPartII §RG2.3.11 (applied supplier unit) | corrected: F01 (filed "`q` a power of `p`" → "`q = p^r` with `r ≥ 1`"); general and `𝔾_aⁿ` statements as filed |
| §5 Data, (b)–(e), lifting of fixed points, Check | 3.5 | reworded |
| §5(a) | 3.5(a) | corrected: F02 (route of (i) cites AbelianSchemesAndArithmeticModuli §A4.15(d); `Y` need not be smooth); statements (i), (ii) as filed |
| §5 Addition 2 | AbelianSchemesAndArithmeticModuli §A4.15 (applied supplier unit) | moved; (a)–(c) as filed, reworded; "Addition 7" of AbelianDualityAndLifting followed to AbelianSchemesAndArithmeticModuli §A2.12, where that text now stands |
| Why it matters (end goal) | Summary, first two sentences; draft pull request body | reworded; the input is now named as filed ("that the formula follows once one primary part of `Ш` is finite") |
| Known sources | References; Provenance | reworded |

The finding ids: F01 of §1(b) is F01 of the second package review; F01 of Addition 3 is F01 of the first
package review; F02 and F03 are F02 and F03 of the second design review. Family citations follow the ids
the board gave the filed sections (Part I `§3(g)` → CrystalsAndSyntomicWindows §2.3(g), `§4` → §3.4;
ADL `§1(g)` → AbelianDualityAndLifting §1.1(g), `§4` → §2.4, `§5` → §3.5, `§6` → §3.6, ADL `§1(a)` → its
Conventions; AbelianDualityAndLiftingPartII `§1(b)` → §1.1(b), `§2(b), (c), (e)` → §1.2(b), (c), (e));
DivisorClassesOnSurfacesOverFiniteFields `§5(b)` → §10.6 (a slip corrected at the design stage).

## Beyond the filed text

- Sections 1.6 (finite unit `p`-bases), 2.7 (the Cartier sequence on the small étale site), 2.8 (the
  identity `v^[p] = Frob_*(dV v)` for every smooth commutative group scheme, which gives (Cross) with
  `J = dV` and (RV) with no class argument), and clause (d) of AbelianSchemesAndArithmeticModuli §A4.15.
- `Suggested.lean`: `HasUnitPBasis`, `coeff`, `pi`, `euler` and the three theorems.
- Checks beyond the filed ones (sign and normalisation Checks, the `μ_p`, `α_p`, repeated-coordinate and
  global-section Checks), supplier contracts, the citations of DerivedDeRhamCohomology §0.27 and *p-bases
  of rings*, and, added in this port, the Mathlib citations `derivationToSquareZeroEquivLift`,
  `IsBaseChange.basis` and `Algebra.IsPushout`.

## Doubts about the filed text

- I did not open the formal library OAI26lib in this port; the statuses ("proved in the collection's Lean
  development", T1/T2) are carried as filed. The package reviews sampled its files at commit `25d68c0` and
  found them borne out.
- No filed statement is believed false. The one wording fix outside the layers is the Summary's reading of
  the filed end goal (above), a small correction, not a departure.


Pull request: #9836 (roadmap/crystals-and-syntomic-windows-part-ii at f95e1f4)
