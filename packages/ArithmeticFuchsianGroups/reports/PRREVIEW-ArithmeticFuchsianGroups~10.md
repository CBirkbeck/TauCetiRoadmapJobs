# Review of ArithmeticFuchsianGroups (pull request #5144 at 389e90f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 351 changed lines since `280fad0`. The change adds §1.8 (traces, conjugates and signs of a real splitting, the positive unit group `B^×₊`, its map to `PSL₂(ℝ)` and independence of the splitting) and §1.9 (positive units of orders, stabilizers, neat subgroups and the norm-one congruence subgroups), with an overview sentence, an ownership bullet and supplier-contract entries. I recomputed every statement, route and Check of the two sections, opened the 59 Mathlib and Tau Ceti declarations they name at the pins, read the description against the head, and ran the overlap, dependency and build checks: the mathematics is sound and there is no finding. Accepted, with two small corrections (no source is cited although Voight §§38.2–38.3 treats the same groups; §1.9 combines Tau Ceti's `RealSplitting` and `normOneImage` with the copies `Suggested.lean` declares for §1.1) and one format note, none blocking. The head is the one the previous review read, so its three remarks stand unchanged. One fact about the origin of the section list is left to the human reviewers.

## C01 — §§1.8–1.9 cite no source, although Voight §§38.2–38.3 defines the positive unit group, its embedding in `PSL₂(ℝ)` and `Γ¹(O)`

A reader who wants the standard treatment of `B^×₊`, of `B^×₊/k^×` inside `PSL₂(ℝ)` and of `O¹` finds no locator in the two new sections, while the other sections of Layer 1 close with theirs. Voight defines the units of totally positive reduced norm in 38.2.6, (38.2.7), with the remark that `F^×` lies in the group because `nrd(a) = a²`; the quotient by `F^×` and its inclusion in `PSL₂(ℝ)` by rescaling by the determinant are (38.2.8)–(38.2.10), p. 706; `O¹` and `Γ¹(O) = Pι(O¹)` are 38.3.1, (38.3.2)–(38.3.3), p. 707. §1.8's sign bullet is what shows that positivity at `place` alone gives Voight's totally positive group.

The positive-unit-group bullet of §1.8 (line 786) could carry "(Voight, 38.2.6–38.2.10)" and the norm-one bullet of §1.9 (line 881) "(Voight, 38.3.1)". The neatness and torsion routes have no source to name; a clause saying that they are derived here from the sections and declarations of the needs line would tell the reader so.

## C02 — §1.9 identifies `Γ(O)` with `TauCeti.RealSplitting.normOneImage` but takes its lattice property from §1.1's `isCofinite_normOneImage`, which is stated for another structure

An implementer of the lattice clauses of §1.9 (Discreteness, line 896, and Congruence subgroups, line 925) must first translate between two `RealSplitting` structures and two `normOneImage`s before §1.1's theorem applies. `Suggested.lean` declares its own `RealSplitting` (line 50), with the six fields of Tau Ceti's `TauCeti.RealSplitting` (`TauCeti/NumberTheory/Quaternion/Fuchsian/RealSplitting.lean`), and its own `normOneImage` (line 67) as a subgroup closure of the classes whose image Tau Ceti's `TauCeti.RealSplitting.normOneImage` (`NormOneImage.lean`) takes; `isCofinite_normOneImage` (line 84) is stated for these copies. §§1.8–1.9 use Tau Ceti's structure and image throughout. The copies are in text this change does not touch; the change is what puts both into one argument.

The smallest repair is one sentence in §1.9 (or in §1.1) saying that §1.1's `RealSplitting` and `normOneImage` are Tau Ceti's `TauCeti.RealSplitting` and `TauCeti.RealSplitting.normOneImage`, the closure being the image because the image is a subgroup. The fuller one, for a later revision, states §1.1's declarations in `Suggested.lean` against the Tau Ceti structure and adds an `*In Tau Ceti:*` line to §1.1 naming it, with `TauCeti.RealSplitting.discreteTopology_normOneImage` for the discreteness half of the lattice theorem.

## N01 — Six names in code font in §§1.8–1.9 are declared nowhere

`posUnits S` (line 786), `toPSL S` (793), `orderPosUnits S O` (885), `free_of_isNeat` (917), `isNeat_normOneCongruence` (927) and `isMulTorsionFree_toPSL_normOneCongruence` (931) are not in `Suggested.lean`, where every other name of the roadmap's own in code font is declared; `toPSL` is also the name of Tau Ceti's `Matrix.GLPos.toPSL`, with which §1.8 composes. Would say that they are proposed names, or write them in prose.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §1.8 `tr S(x) = place(trd x)`, `S(x̄) = adj S(x)`, `det S(x) = place(Nrd x)` | `ℚ`, `(1,1)`, `S₁`; `x = i`, `ij`, `1+i` | `S₁(i) = diag(1,−1)`: tr `0`, det `−1 = −a`; `S₁(ij) = (0 1; −1 0)`: det `1 = ab`; `S₁(1+i) = diag(2,0)`: det `0 = 1 − a`, adj `diag(0,2) = S₁(1−i)` | holds | none |
| §1.8 `S(x)` scalar iff `x ∈ k`; `B^× → GL₂(ℝ)` injective | `x = ij`, `x = 3` | `(0 1; −1 0)` not scalar; `S₁(3) = 3·1`; `ι(x) = r` forces `place(x₁) = place(x₂) = place(x₃) = 0` | holds | none |
| §1.8 signs: `σ(Nrd x) > 0` for `σ ≠ place`, `x ≠ 0` | `ℚ(√2)`, `(−1,√2)`, `x = j`, `1+j`; `ℚ` (no `σ`) | `σ(Nrd j) = +1.414`, `σ(1 − √2) = 2.414`; at `place`: `−1.414`, `−0.414`; structure field `ramified` gives `σ(a), σ(b) < 0` | holds | none |
| §1.8 `N(Nrd x) = det S(x) · ∏_(σ≠place) σ(Nrd x)` | `j`, `1+j` over `ℚ(√2)`; `n = 1`; `x = 0` | `−2 = (−1.414)(1.414)`; `−1 = (−0.414)(2.414)`; empty product `1`; both sides `0` | holds | none |
| §1.8 `B^×₊`: contains `k^×`, preimage of `GL₂(ℝ)⁺`, index 2 | `c = 1+√2`; `i` over `(1,1)`; `j` over `(−1,√2)` | `Nrd c = 3 + 2√2`, conjugate `0.172 > 0` though `σ(c) < 0`; `Nrd i = −1`; `Nrd j = −√2 < 0` at `place` | holds | none |
| §1.8 `toPSL` homomorphism, kernel `k^×` | `r·1`, `r = −2`; `i` over `(−1,√2)` | `(−2·1)/√4 = −1`, trivial in `PSL₂`; `S(i)² = −1`, det `1`, not scalar: order 2 | holds | none |
| §1.8 action; antiholomorphic outside `B^×₊` | `S₁(ij)`, `S₁(i)`; general `det < 0` | `(0z+1)/(−z) = −1/z`; `z̄/(−1) = −z̄`; `Im` of `(αz̄+β)/(γz̄+δ)` is `−det·Im z/|γz̄+δ|² > 0` | holds | none |
| §1.8 independence of the splitting | `u = diag(2,1)`; `u = J = diag(−1,1)` | `κ = [diag(√2, 1/√2)]`; `u′ = J² = 1`, `S₃(j) = (0 −1; −1 0)`, `J(α β; γ δ)J = (α −β; −γ δ)`; `θ` preserves `SL₂(ℤ)` | holds | none |
| §1.8 equal covolume for countable `Γ` | discrete `Γ`; non-discrete `Γ` | image of a fundamental domain under `u` is one, same area; with no domain Mathlib's `covolume` is `0` on both sides | holds | none |
| §1.9 `toPSL(O^×₊)/Γ(O) ≃ Nrd(O^×₊)/(𝓞_k^×)²`, order `≤ 2^(n−1)` | `ℚ`; `ℚ(√3)`; `ℚ(cos 2π/7)` | `ℤ^×₊ = {1}`, bound `2⁰`; `2+√3`, norm `1`, not a unit square: order `2 = 2¹`; signs `(−,−,−), (+,−,−), (−,−,+)` have rank 3: order `1 ≤ 4` | holds | none |
| §1.9 discreteness and lattice of `toPSL(O^×₊)`, of finite-index subgroups | `ℚ`, order mapped to `M₂(ℤ)`; `Γ(2)` | `O^×₊ = O¹`, image `PSL₂(ℤ)`, area `π/3`; `O/𝔫O` finite as `𝔫O ⊇ cO` | holds | C02 (carriers) |
| §1.9 stabilizers finite cyclic modulo `Γ ∩ k^×`; discreteness needed | `i` in `SL₂(ℤ)`; `(3 −4; 4 3)` | `{±1, ±W}/{±1}` of order 2; `(3i−4)/(4i+3) = i`; ratio `(−7+24i)/25`, root of `X² + (14/25)X + 1`, not integral | holds | none |
| §1.9 neat implies free; converse false | `−1`, `W`; `(−3 −1; 4 1) ∈ Γ₁(4)` | eigenvalues `−1`; `±i`; det `−3+4 = 1`, trace `−2`, double eigenvalue `−1`; traces of `Γ₁(4)` are `≡ 2 mod 4` | holds | none |
| §1.9 `2 − trd g = Nrd x ∈ 𝔫²` for `g = 1 + x ∈ O¹(𝔫)` | `Γ(3)`, `g = (4 3; 9 7)`; `g = −1`, `𝔫 = 2𝓞_k` | det `28 − 27 = 1`, trace `11`, `2 − 11 = −9 ∈ 9ℤ`; `2 − (−2) = 4`, `N(4) = 4^n = N(2𝓞_k)²` | holds | none |
| §1.9 neat for `N𝔫 > 2^n` | `ℚ, 3ℤ`; `ℚ, 2ℤ`; `ℚ(√2), (√2)³` | traces `≡ 2 mod 9` miss `{−2,−1,0,1}` (`≡ 7, 8, 0, 1`); `−1 ∈ O¹(2ℤ)`, `N = 2 = 2¹` not neat; `N = 8 > 4` | holds; strictness needed | none |
| §1.9 torsion-free image for `N𝔫 ≥ 2^n` | `ℚ, 2ℤ`; `ℚ, ℤ`; `ℚ(√2), 2𝓞_k` | `Γ(2)`: traces `2 − 4 det Y ≡ 2 mod 4`, never `−1, 0, 1`; `N = 1 < 2`: `PSL₂(ℤ)` has orders 2, 3; `N = 4 ≥ 4` | holds | none |
| §1.1 `isCofinite_normOneImage`, used by §1.9 | Voight Prop. 38.3.8, p. 708; Main Thm 38.4.3 | voight2021 lines 29767 and 29825: arithmetic groups discrete; compact quotient in the division case | holds at locator | C02 |
| Overview (lines 77–82) and ownership bullet (lines 1452–1457) | against §§1.8–1.9 | each clause is a bullet of the sections; `N𝔫 > 2^n` neat and `N𝔫 ≥ 2^n` torsion-free match | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.9, first Check (line 980) | FuchsianOrbifolds §0.2 | yes, on main, the Check on the stabilizer of `i` | yes: `{±1, ±S}` of order 4 in `SL(2, ℤ)`, order 2 in the projective image | supplier on main, earlier in the order |
| §1.9, Discreteness and Congruence subgroups | this roadmap §1.1, `isCofinite_normOneImage` | yes | yes, for the copies of `Suggested.lean` | C02 |
| §1.8, closing paragraph | this roadmap §1.2, `N_B⁺(O)` | yes | yes: `v₀(Nrd g) > 0` on `B^×/k^×`, mapped by the splitting | not used by a statement |
| §1.8 and §1.9 Checks | this roadmap §1.1 (`S₁`, the `ℚ(√2)` splitting, `GL₂(ℚ)⁺` not discrete), §1.2 (units of `ℚ(cos 2π/7)`) | yes | yes | — |

- Library declarations opened at the pins: 15 Mathlib (among them `Matrix.GLPos`, `UpperHalfPlane.glAction`, `UpperHalfPlane.J`, the `FaithfulSMul PGL(2, ℝ) ℍ` and `SMulInvariantMeasure` instances, `Algebra.norm_eq_prod_embeddings`, `MeasureTheory.covolume`, `NumberField.Units.rank`, `Ideal.absNorm_dvd_norm_of_mem`) and 44 Tau Ceti (the `TauCeti.RealSplitting` structure with its `ramified` field and seven theorems, `normOneImage`, the order and unit API, `Matrix.GLPos.toPSL`, `pslConjJ`, the stabilizer instances, `IsNeat`, the two norm bounds, the `SL(2, 𝓞_K)` torsion theorem). Each exists in the file the README gives with the statement the README attributes to it.
- Source locators read: voight2021 38.2.6–(38.2.10) (lines 29694–29709, printed p. 706), 38.3.1–(38.3.3) (lines 29727–29731, p. 707), Proposition 38.3.8 and Main Theorem 38.4.3. The changed passages carry no locator; the seeded sample falls in the change only at §1.8 and §1.9.
- Duplication by object: Tau Ceti states none of §§1.8–1.9 (no positive unit group of a splitting, no neatness or torsion bound for quaternion orders); its neatness files give other criteria and its matrix torsion theorem is cited by §1.9 as the analogue.
- Merge-base record: 3 layers at the merge base, none removed, renumbered or retitled; one line changed, by a sentence added at its end; 2 headings added.
- Description: the sentences about this folder (twelve sections in six roadmaps, the skipped ids 1.6 and 1.7, which lines 683 and 1491 use for sections of SmallRamificationAndAbelianVarietyBaseCases, READMEs only, no supplier still open) agree with the head.
- Automatic checks re-run: every counter 0 except the two set aside below. `Suggested.lean` (unchanged) elaborates with 17 warnings, all `declaration uses sorry`. Nothing changes outside the pull request's six roadmap folders.
- Dependency check: `depcheck: 34 roadmaps, 165 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Previous review (same head): no finding to re-check; its two small corrections and one format note are not repaired, the head being unchanged, and are C01, C02 and N01 above.

Overlap check: read QuaternionArithmetic, FuchsianOrbifolds, KleinianGroups, and also AdelicAlgebraicGroups (AA.4.3), QuaternionicModularForms (§2.8 as this pull request adds it) and HilbertModularVarietiesAndShimuraCurves (R18.3.16); nothing shared. QuaternionArithmetic §9.5 uses `Γ¹(O;N) = π(O¹ ∩ (1 + NO))` over `ℚ` as notation for a level-`N` curve and states no neatness or torsion bound; KleinianGroups treats congruence subgroups of `PSL₂` over imaginary quadratic integers; AA.4.3 owns neat elements and levels adelically; R18.3.16 is the adelic existence of a neat level; QuaternionicModularForms §2.8 uses `Dˣ₊` for any set of split places and is not cited here. No open pull request drops an id this README cites, and no roadmap cites §1.8 or §1.9 yet. The seven open pull requests whose heads conflict with this one do so in AutomorphicGaloisRepresentationsPartII only, not in this folder.

Source independence: changed passages only; 7 passages compared with 3 texts (voight2021 §§38.2–38.3 for the positive units, the map to `PSL₂(ℝ)`, `O¹` and discreteness; the module documentation of Tau Ceti's `RealSplitting.lean` and `ProjectiveCongruence.lean`; FuchsianOrbifolds §0.2), none shared beyond the forced formula `Nrd(c) = c²`; the changed passages carry no locator, so there is no share to compute; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §§1.8–1.9 supply the unit-group and congruence-subgroup facts under the roadmap's headline results: Borel's finiteness of arithmetic lattices of bounded covolume (Borel 1981), Takeuchi's fixed-signature finiteness (Takeuchi 1983) and Margulis's commensurator criterion (Margulis 1991); Voight 2021, §§38.2–38.3, is the textbook setting. Rests on the README's overview and references and on voight2021 §38.

## Not verifiable

- Maclachlan–Reid 2003 and Margulis 1991 (paywalled, cited by locator only): cited in untouched text alone.
- The external Lean development the description names as the origin of the section list: not read.

Automatic checks set aside as false positives: seven Tau Ceti declarations named `TauCeti.RealSplitting.…` were read as names this roadmap claims to declare, but they are library declarations at the pin; four changes in other roadmap folders were reported as not being supplier additions, but they are this pull request's own revisions of those roadmaps, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: the description says the list of new sections came from a survey of a public Lean development on Hilbert modular forms (a GitHub pull request it links), nothing ported. `Suggested.lean` is unchanged; §1.9's proposed names were not compared with that development.
