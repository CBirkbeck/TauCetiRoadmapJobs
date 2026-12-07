# Review of ReductiveGroups (pull request #3917 at c27f814)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 99 changed lines since `46866d3`. What was checked: the definition, the three items and the three Checks of the new §10A.2, by computation and by following the proof route step by step; the scope, Tau Ceti supplier, downstream-consumer and References passages the change adds; the sections the change cites (§§9B.1, 9C, 10A of this roadmap, QuantumEnvelopingAlgebras 3.3, 4.2, 5.3 on `main`, QuantumGroupsAtRootsOfUnity Layer 1 at its open head); the Tau Ceti comodule-category instances at the pin; the seeded locators of §§1.1, 8.1 and 8.2; the dependency check and the elaboration. The one finding of the previous review (mutual supply with QuantumEnvelopingAlgebras) is repaired: item 4 and the supplier subsection are gone, and the type-1 comparison is owned by QuantumGroupsAtRootsOfUnity 1.8. No finding remains; there is one small correction and no format note, not blocking. One point is left for the human reviewers: Jantzen's Part II, the only source of §10A.2, could not be read.

## C01 — The Tau Ceti supplier bullet gives the rigid structure on `TauCeti.FGComoduleCat` for "a field and a Hopf algebra", but the pinned instance needs the Hopf algebra commutative

A reader who relies on the bullet (in the list of Tau Ceti declarations, line 286) would expect rigidity for comodules over any Hopf algebra over a field. `TauCeti.FGComoduleCat.instRigidCategory` (`TauCeti/Algebra/Coalgebra/Comodule/Finite/Rigid.lean`) is declared under `[Field k] [CommSemiring H] [HopfAlgebra k H]`, and its file's own summary says "commutative". §10A.2 applies it to `O(G)`, which is commutative, so no statement is affected. "over a field and a commutative Hopf algebra" would make the bullet exact.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §10A.2 definition: conditions (i), (ii) | `𝔾_m`; `SL₂` on `k²`; `Ad(t)E_α^(n) = α(t)ⁿE_α^(n)` | `v ∈ M_λ`: `t·E^(n)v = (λ+nα)(t)E^(n)v` iff `E^(n)v ∈ M_(λ+nα)`; distinct `λ ∈ ℤ` separated by `binom(λ, p^r)` digits | equals Jantzen-style compatibility on generators | none |
| Item 1, fullness | `SL₂`; density of `Ω` | `U⁻TU⁺` has dimension 1+1+1 = 3 = dim `SL₂`, open; `O(G) → O(Ω)` injective since `G` integral | holds | none |
| Item 1, essential surjectivity | finite-dimensional `M`, `SL₂` on `k²`; `Ω × Ω → G` | finitely many weights, so `E_α^(n) = 0` for `n ≫ 0`; `x_α(s) = 1 + sE₁₂`; fibre over `g` is `Ω ∩ gΩ⁻¹`, nonempty open; Krull intersection `⋂ mⁿ = 0` | route sound | none |
| Item 2 (Hopf pairing; monoidal, rigid, symmetric) | `k² ⊗ k²`, dual of `k²` | `Δ(E^(2)) = E^(2)⊗1 + E⊗E + 1⊗E^(2)`: `e₁⊗e₁ ↦ e₀⊗e₀`; `S(E) = −E`, dual weights `−1, +1`; flip linear as `Dist(G)` cocommutative | holds | none |
| Item 3 (semisimple simply connected) | `SL₂` char `p`, primitive vector of character `a ∈ ℤ_p`; char 0; `PGL₂` | `E^(n)F^(n)v = binom(a, n)v`, zero for `n ≫ 0` forces finitely many nonzero digits, `a ∈ ℕ`; `Dist(𝔾_m)` = locally constant functions on `ℤ_p`, semisimple; `PGL₂`: `Y ≠ Q^∨`, excluded | holds | none |
| Closing sentence (char 0) | `SL₂`, `PGL₂` | `Dist = U(sl₂)`; `H` semisimple with integer eigenvalues on finite-dimensional modules; `PGL₂` not simply connected | true | none |
| Check 1 (`𝔾_m`, char 2) | `α = −1/3 ∈ ℤ₂` | digits `1,0,1,0,…`; integers give eventually constant digits; §10A's Check has this module | true | none |
| Check 2 (`PGL₂`, char 0) | `y = α^∨/2` generating `Y(PGL₂)` | `H_y` eigenvalues `±1/2 ∉ ℤ` on `k²`, so (i) fails for every `X`-grading; `sl₂ → pgl₂` an isomorphism | true | none |
| Check 3 (`SL₂`, `k² ⊗ k²`) | every characteristic | `(e₁ + te₀)⊗(e₁ + te₀)`: `t²`-coefficient `e₀⊗e₀ = (E⊗E)(e₁⊗e₁)`; `binom(±1, n)` on `e₀, e₁` | true | none |
| Scope paragraph: QuantumGroupsAtRootsOfUnity Layer 1 owns the type-1 comparison | its open head, 1.1, 1.8, contracts | 1.8 states `Rep_1(G) ≌ FGComoduleCat k O(G)` for every root datum from §10A.2 items 1–2 and QuantumEnvelopingAlgebras 3.3, 4.2 | true; one owner | none |
| Downstream-consumers paragraph | QuantumGroupsAtRootsOfUnity 1.8, 1.6; QuantumEnvelopingAlgebras 3.3, 4.2, 5.3 (`main`) | 1.8 cites §10A.2 items 1–3 and §10B for Weyl modules; `q = −1` through 1.6; the three cited sections exist | true | none |
| Tau Ceti bullet (line 281) | the four declarations at the pin | `FGComoduleCat` (`Basic.lean`), `instMonoidalCategory` (`Monoidal.lean`), `instSymmetricCategory` (`Symmetric.lean`) exist; `instRigidCategory` needs `[CommSemiring H]` | names right; hypothesis understated | C01 |
| Sample 1.1 | jantzen-1985 §2.8, §2.10 | comodule map at printed p. 36 (line 1100), fixed points at printed p. 41 (line 1216) | verified | none |
| Sample 8.1 | conrad-rgs Definition 5.1.1 (line 5651) | non-empty base; roots and coroots constant sections; root spaces free of rank 1 | verified | none |
| Sample 8.2 | conrad-rgs Definition 6.1.1, Remark 6.1.2 (lines 7725, 7738) | positive system plus trivialising sections on simple root spaces; Borel correspondence fails on disconnected bases | verified | none |

- Previous findings: R01 repaired (item 4, the QuantumEnvelopingAlgebras supplier subsection and its clause in Layer 10's Dependencies are absent; "Quantum groups … are not targets here"). C01 repaired ("the big cell `Ω = U⁻TU⁺` of §9B.1"). C02 repaired (no TemperleyLieb clause). C03 lapsed with item 4. C04 repaired (the description names only QuantumGroupsAtRootsOfUnity and says no supplier roadmap is added). N01 repaired (Tau Ceti bullet added). N02 repaired (coordinate `s`). The question on a presentation of `G` is moot: the route now descends along `Ω × Ω → G`. The edition question is settled: only the 2003 edition is cited, by section numbers.
- Source locators checked against the text: 5 (jantzen-1985: 2; conrad-rgs: 3). Jantzen 2003, Part II, 1.12, 1.19, 1.20: not readable.
- Library declarations opened at the pin: 4 (`TauCeti.FGComoduleCat` and its monoidal, symmetric and rigid instances, in `TauCeti/Algebra/Coalgebra/Comodule/Finite/`).
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras 3.3, 4.2, 5.3 (`main`); QuantumGroupsAtRootsOfUnity Layer 1 (1.1, 1.8, its ReductiveGroups contract; open head); this roadmap's §§9B.1, 9C, 10A, 10B.
- Dependency check output: `depcheck: 51 roadmaps, 267 edges, 0 problem(s)`; no UPWARD or CYCLE line. The README no longer cites QuantumEnvelopingAlgebras as a supplier.
- Automatic checks: all passed at this head. Elaboration: `lake env lean TauCetiRoadmap/ReductiveGroups/Suggested.lean` exits 0 with 13 warnings, all `declaration uses sorry`. The change leaves `Suggested.lean` untouched and adds no backticked name of the roadmap's own, so the binder comparison was not re-run; the pull request changes nothing outside the folder.
- Headline theorems: the change adds none to `Suggested.lean`; the integration equivalence is not statable at the pins (no `Dist(G)` or split reductive group of a root datum as a declared carrier), and nothing is stated in its place.
- Pull request text: title and description agree with the head (a new §10A.2, items 1–3, the big-cell route, no new supplier, the consumer).

Overlap check: read QuantumGroupsAtRootsOfUnity, QuantumEnvelopingAlgebras, ChevalleyGroups, GroupSchemesOverABase, ClassicalGroupsPartII and FlagVarieties (the last four by object: no distribution algebra or integration statement); CohomologyOfGroupSchemesAndCurrentAlgebras searched by object across the open heads. Shared object: the type-1 comparison at `q = 1`, owner QuantumGroupsAtRootsOfUnity 1.8, which this README names as owner; the integration equivalence is owned only here.

Source independence: changed passages only; 8 passages compared (the definition, items 1–3, the three Checks, the scope paragraph) with 1 readable source (jantzen-1985, I.7, on distributions), none shared beyond forced formulas; Jantzen 2003, Part II could not be read. Largest share: milne-iag, about 58 of about 75 parenthesised locators. Contents not compared: the diff adds no layer.

Research link: §10A.2 is Jantzen's integration theorem (Representations of Algebraic Groups, 2003, Part II, 1.20) for split reductive groups, and the `q = 1` end of the comparison of Lusztig's quantum groups with algebraic groups that QuantumGroupsAtRootsOfUnity uses for tilting modules. Rests on the README's §10A.2, its consumers paragraph and its References.

## Not verifiable

- Jantzen, *Representations of Algebraic Groups*, 2nd ed. (2003), Part II, 1.12, 1.19, 1.20: a book behind a paywall; the cached 1985 preprint holds Part I only. Items 1 and 3 were checked by computation and by following the stated route, not against this text.

## Source issues

- none

## For the human reviewers

- Not tested: §10A.2 cites only Jantzen's Part II (1.12, 1.19, 1.20; `jantzen-1987`, uncertified), which could not be read. Its wording was compared only with the 1985 Part I preprint.
