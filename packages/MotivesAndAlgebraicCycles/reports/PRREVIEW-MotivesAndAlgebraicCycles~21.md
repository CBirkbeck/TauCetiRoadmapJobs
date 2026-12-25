# Review of MotivesAndAlgebraicCycles (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `9b8bfb4`. The change adds one supplier section, §7.28 (a finite `ℓ`-primary Brauer group from rational surjectivity of `Pic Y` onto `lim_n H²(Y, μ_(ℓⁿ))`, for `Y` proper over a finite field). I recomputed its route step by step and its three Checks, opened the three supplier sections it cites on `main` and the pinned Tau Ceti input its route uses, compared it with Tate's Bourbaki exposé 306 and with the one roadmap that uses it, and ran the dependency check, the section check and the elaboration of `Suggested.lean`. There are no findings: the statement is true at the stated generality and placed and numbered correctly. Two small corrections and two format notes remain, none blocking: the first Check describes the conclusion as `Br(k) = 0`, and the `*Needs:*` line omits the cohomological dimension of `Ẑ` that the route uses. Nothing is left for a human to decide.

## C01 — The first Check of §7.28 says the conclusion for `Y = Spec k` is `Br(k) = 0`, which is more than §7.28 concludes

A reader comparing the Check with the statement looks for a vanishing result that §7.28 does not make. For `Y = Spec k`, §7.28 gives that `T_ℓ Br(k) = 0` and that `Br(k)[ℓ^∞]` is finite. It says nothing about the `p`-part. `Br(k) = 0` is true for a finite field, but it is Wedderburn's theorem, not this section's conclusion (line 1944).

Something like this would be accurate: "For `Y = Spec k` both sides of the hypothesis are `0` (`H²(Ẑ, μ_(ℓⁿ)) = 0`). The conclusion is that `Br(k)[ℓ^∞]` is finite. Here the Kummer sequence gives more: `Br(k)[ℓⁿ]` is a quotient of `H²(k, μ_(ℓⁿ)) = 0`."

## C02 — The route of §7.28 uses that `Ẑ` has cohomological dimension one, but its `*Needs:*` line does not list where that comes from

The finiteness of `H²(Y, μ_(ℓⁿ))` needs `H²(Ẑ, H⁰(Y_k̄, μ_(ℓⁿ))) = 0`. An implementer who schedules §7.28 from its `*Needs:*` line (line 1940) is not told where this fact is. SchemeAndStackFoundations §2.15 gives the Hochschild–Serre spectral sequence but not this vanishing. EtaleCohomologyFoundations §F.3 gives only the geometric finiteness. The pinned Tau Ceti does have it: `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` and `TauCeti.zHat.cohomologicalDimensionAt_eq_one`, in `TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean`.

Add "Tau Ceti `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`" to the line.

## N01 — In the hypothesis `ℚ_ℓ ⊗ Pic Y → ℚ_ℓ ⊗ lim_n H²(Y, μ_(ℓⁿ))` (line 1927), the target tensor product would read better as `ℚ_ℓ ⊗_(ℤ_ℓ)`. Read over `ℤ`, the target is infinite-dimensional and the hypothesis fails for `ℙ¹`. The `E × E` Check and the étale convention of `## Conventions` already fix the `ℤ_ℓ` reading.

## N02 — None of the roadmap's lists records §7.28. `## Exact supplier contracts` (line 2020) names SchemeAndStackFoundations §§2.1–2.2, 2.9–2.11 and 2.17 but not §2.15, and does not name the Tau Ceti input of C02. The Layer 7 Dependencies paragraph says nothing of §7.28. `## Downstream consumers` does not name DivisorClassesOnSurfacesOverFiniteFieldsPartIII, whose §5.1 uses §7.28. One sentence in each would let a reader find them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.28 limit step: `M/N ≅ T_ℓ H²(Y,𝔾_m)` | general proper Y; Y = ℙ¹ | `Pic/ℓⁿ` transitions onto, so `lim¹ = 0`; ℙ¹: `N = M = ℤ_ℓ`, `T_ℓ Br = 0` | holds | none |
| Rational surjectivity ⇒ `M = N` | Pic → N ⊂ M | `ℚ_ℓ ⊗ (M/N) = 0`, so M/N is torsion; it is also torsion-free (a Tate module), so 0 | holds | N01 (reading of ⊗) |
| Finiteness of `H²(Y, μ_(ℓⁿ))` | Hochschild–Serre terms | `E₂^{0,2}` ⊂ finite group (§F.3); `E₂^{1,1}` = coinvariants, finite; `E₂^{2,0} = H²(Ẑ,−) = 0` | holds | C02 |
| `M` finitely generated | `0→μ_(ℓⁿ)→μ_(ℓⁿ⁺¹)→μ_ℓ→0` | limit exact on finite groups; inclusion then transition is `·ℓ`, so `M/ℓM ↪ H²(Y,μ_ℓ)`; M profinite, so f.g. | holds | none |
| Span of `c₁(Pic Y)` equals `N = M` | f.g. `ℤ_ℓ`-module | submodules of M closed; N compact, so a closed subspace of M; Pic dense in N | holds | none |
| `Br[ℓ^∞]` finite | `A = ℚ_ℓ/ℤ_ℓ` as control | `A[ℓ]` finite ⇒ `A ≅ (ℚ_ℓ/ℤ_ℓ)^r ⊕ finite`, `T_ℓ = ℤ_ℓ^r`; control: `A[ℓ] = ℤ/ℓ`, `T_ℓ A = ℤ_ℓ ≠ 0` | holds | none |
| Degenerate inputs | Y = ∅; Y = Spec k[ε]; ℓ = 2 on ℙ¹ | ∅: all groups 0. k[ε]: Pic 0, `H²(μ) = H²(k,μ) = 0`, `Br = Br(k) = 0`. ℓ = 2: as ℙ¹ | holds | none |
| Converse direction | `T_ℓ Br = 0` | then `M = N`, so the hypothesis holds; §7.28 is in fact an equivalence and states one direction | consistent | none |
| Check 1: Y = Spec k | Pic, `H²(Ẑ, μ_(ℓⁿ))` | both 0 (cd 1); conclusion: `Br(k)[ℓ^∞]` finite, `T_ℓ = 0`; Check says `Br(k) = 0` | true fact, misattributed | C01 |
| Check 2: Y = ℙ¹_k | Hochschild–Serre | `H¹(ℙ¹_k̄) = 0`, `H²(ℙ¹_k̄,μ_(ℓⁿ))^F = ℤ/ℓⁿ·c₁(O(1))`; `Br(ℙ¹_k) = Br(k) = 0` | holds | none |
| Check 3: E × E, E ordinary | `h²`, ρ, eigenvalues | `h² = 1+4+1 = 6`; `ρ(Y_k̄) = 2+2 = 4`; eigenvalues on `H²(1)`: 1 (×4), `α²/q = α/ᾱ` (not a root of unity), `ᾱ²/q` | holds | none |
| Check 3: `dim ℚ_ℓ ⊗ M = 4` | `H¹` term; semisimplicity | `|α/q| = q^{−1/2}`, so `H¹(Ẑ, H¹(1)) = 0`; Frobenius semisimple on abelian variety, invariants dim 4; `rk NS(Y) = 4` | holds | none |
| Consumer: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 | smooth projective Y, dim ≤ 2 | proper ✓; `br Y = H²(Y,𝔾_m)` (regular, torsion) ✓; same rational surjectivity ✓ | covered | none |
| Tate 1966, Theorem 5.2 (p. 436) | smooth projective surface | (i) `Br(X)(ℓ)` finite ⟺ (ii) `NS ⊗ ℤ_ℓ → H²(X̄, T_ℓμ)^G` bijective; §7.28: arithmetic H², proper Y | consistent | none |
| Placement and id | base README | appended after §7.27, before `### Examples`; same `###` level; base never mentions 7.28; 0 old lines changed | correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.28 | SchemeAndStackFoundations §2.11 | yes, on `main` | yes: `μ_n → 𝔾_m → 𝔾_m` étale-exact for n invertible, giving `0 → Pic/n → H²(μ_n) → Br′[n] → 0` | Br′ = torsion of `H²(𝔾_m)` (§2.22), same `[n]`-torsion |
| §7.28 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: Hochschild–Serre, with the continuous version for profinite Galois coverings | `H²(Ẑ, finite) = 0` not here (C02) |
| §7.28 | EtaleCohomologyFoundations §F.3 | yes, on `main` | yes: `Hⁱ(X, K)` finite for proper finite-type X over separably closed k, finite invertible Λ | covers `Y_k̄`, `μ_(ℓⁿ) ≅ ℤ/ℓⁿ` |

- Source locators checked against the text: §7.28 carries none. Tate 1966 was read at Theorem 5.2, p. 436, and the limit diagrams of §5, pp. 434–435, from the Numdam copy. OAI26TCD Lemma 13.1, p. 62, was read for wording.
- Library declarations opened at the pin: Tau Ceti `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` and `TauCeti.zHat.cohomologicalDimensionAt_eq_one` (`TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean`).
- Cross-roadmap citations resolved: 3 of 3 on `main` (SchemeAndStackFoundations §§2.11, 2.15; EtaleCohomologyFoundations §F.3). SchemeAndStackFoundations §2.22 was opened for `Br′`.
- Automatic checks: all passed. Dependency check: `depcheck: 130 roadmaps, 621 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged by the diff): `sorry` warnings only, at lines 88, 102, 118 and 141.
- Record: the README at `9b8bfb4` against the head: 28 lines added, none removed or changed; 0 layers or items removed or retitled; no list line added. `metadata.toml` has `core = true`; nothing outside the folders this pull request owns changes.
- Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, 3 clauses: Y proper over finite k → its smooth projective surface; rational surjectivity → its 5.1 route; finite `(br Y)[ℓ^∞]` → §7.28's conclusion.
- Previous review: it read the pull request that adds §4.21 and had no findings. Its remarks concern §4.21, which this head does not contain, so nothing carries over. Seeded sample: none of the 15 targets lies in changed or affected text.
- Pull request text: the description lists this folder among the supplier additions, "new sections at the end of a layer". The head bears that out, and no sentence about this folder contradicts it.

Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations and EtaleDualityAndPerverseSheaves; nothing shared. By object, two other places come close, and neither states §7.28. DivisorClassesOnSurfacesOverFiniteFields §2.2 (open, #8015) proves finiteness of all of `H²(Y,𝔾_m)` for smooth projective Y under geometric divisor Tate, and repeats §7.28's argument inside its route. SchemeAndStackFoundations §2.26 at the head of #7673 (an open revision) states the `ℓ`-adic Kummer sequence and the rank of `T_ℓ Br′`. The owner of §7.28 is this roadmap. No other open pull request adds a §7.28 here: #6633 adds only §4.21, and #6810 ends Layer 7 at §7.27.

Source independence: changed passages only; 3 passages (§7.28's statement, route and Checks) compared with 2 sources (Tate 1966, §5 and Theorem 5.2; OAI26TCD, Lemma 13.1). Nothing is shared beyond forced terms ("Kummer sequence", "Hochschild–Serre", "Tate module"). §7.28 cites no source, so no largest share. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §7.28 is the `ℓ`-adic half of Tate's theorem relating divisor Tate to finiteness of the Brauer group (Tate 1966, Theorem 5.2), stated for proper Y. It feeds DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, toward finiteness of Ш over function fields. Basis: the Tate text read and the README's §7.2.

Scope: mainstream mathematics — §7.28 is the ℓ-adic half of Tate, Séminaire Bourbaki exp. 306 (1966), Theorem 5.2, read on Numdam; Layer 7 rests on refereed sources such as Benoist–Wittenberg I (Invent. Math. 222, 2020) and Deligne–Milne (LNM 900, Springer 1982), venues read from the texts; no cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
