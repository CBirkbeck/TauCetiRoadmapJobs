# Review of MotivesAndAlgebraicCycles (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `9b8bfb4`. The change adds one supplier section, §7.28 (for `Y` proper over a finite field, rational surjectivity of `Pic Y` onto `lim_n H²(Y, μ_(ℓⁿ))` gives `T_ℓ H²(Y, 𝔾_m) = 0` and a finite `ℓ`-primary part). I recomputed each step of its route and its three Checks, opened the three supplier sections it cites on `main` and the pinned Tau Ceti theorem its route relies on, compared it with the one roadmap that uses it and with the nearest statements in open pull requests, and ran the dependency check, the section check and the elaboration of `Suggested.lean`. There are no findings: the statement is true at the stated generality, derived from the cited sections, and placed and numbered correctly. Two small corrections and two format notes remain, none blocking; they are the same four as in the previous review, since the head has not changed. Nothing is left for a human to decide.

## C01 — The first Check of §7.28 gives `Br(k) = 0` as the conclusion for `Y = Spec k`, which is more than §7.28 concludes

A reader who compares the Check with the statement looks for a vanishing that the section does not assert. For `Y = Spec k` the section gives `T_ℓ Br(k) = 0` and `Br(k)[ℓ^∞]` finite, and nothing about the `p`-primary part. `Br(k) = 0` is true for a finite field, but it is Wedderburn's theorem, not an output of this section (first Check, line 1944).

A wording that matches: "For `Y = Spec k` both sides of the hypothesis are `0` (`H²(Ẑ, μ_(ℓⁿ)) = 0`), and the conclusion is that `Br(k)[ℓ^∞]` is finite; here it is `0`, each `Br(k)[ℓⁿ]` being a quotient of `H²(k, μ_(ℓⁿ)) = 0`."

## C02 — The route of §7.28 uses that `Ẑ` has cohomological dimension one, and its `*Needs:*` line does not say where that comes from

The finiteness of `H²(Y, μ_(ℓⁿ))` needs `H²(Ẑ, H⁰(Y_k̄, μ_(ℓⁿ))) = 0`. An implementer who schedules §7.28 from its `*Needs:*` line (line 1940) is not pointed to it: SchemeAndStackFoundations §2.15 gives the Hochschild–Serre spectral sequence, EtaleCohomologyFoundations §F.3 the finiteness over the separably closed field, and neither the vanishing. The pinned Tau Ceti has it: `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` (with `TauCeti.zHat.cohomologicalDimensionAt_eq_one`) in `TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean`.

Add "Tau Ceti `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`" to the line.

## N01 — In the hypothesis of §7.28 (line 1927) the tensor product on the target would read better as `ℚ_ℓ ⊗_(ℤ_ℓ) lim_n H²(Y, μ_(ℓⁿ))`. Read over `ℤ`, the target is infinite-dimensional already for `ℙ¹` and the hypothesis almost never holds; the statement stays true but says little. The `E × E` Check (dimension `4`) fixes the `ℤ_ℓ` reading.

## N02 — None of the roadmap's lists records §7.28: `## Exact supplier contracts` names SchemeAndStackFoundations §§2.1–2.2, 2.9–2.11 and 2.17 but not §2.15, and EtaleCohomologyFoundations without §F.3; the Layer 7 Dependencies paragraph and `## Downstream consumers` (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 uses §7.28) do not mention it. A sentence in each would let a reader find it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.28 limit of Kummer sequences: `M/N ≅ T_ℓ H²(Y,𝔾_m)` | general proper Y; ℙ¹ | `Pic/ℓⁿ` transitions onto, so limit exact; ℙ¹: `N = M = ℤ_ℓ`, `T_ℓ = 0` | holds | none |
| Rational surjectivity ⇒ `M = N` | image of Pic ⊂ N ⊂ M | `ℚ_ℓ ⊗ (M/N) = 0` so M/N torsion; Tate module torsion-free; hence 0 | holds | N01 (which ⊗) |
| Hypothesis read over ℤ | ℙ¹ | source `ℚ_ℓ`, target `ℚ_ℓ ⊗_ℤ ℤ_ℓ` of infinite dimension: not onto; implies the `ℤ_ℓ` form, so statement still true | weak, not false | N01 |
| `H²(Y, μ_(ℓⁿ))` finite | Hochschild–Serre terms | `E₂^{0,2}`: invariants of finite group (§F.3); `E₂^{1,1}`: coinvariants, finite; `E₂^{2,0} = H²(Ẑ, finite) = 0` | holds | C02 |
| `M` finitely generated | `0→μ_(ℓⁿ)→μ_(ℓⁿ⁺¹)→μ_ℓ→0` | maps compatible with transitions (`x^(ℓⁿ⁺¹)` both ways); limit exact on finite groups; `M →ℓ M → H²(μ_ℓ)` exact; profinite + `M/ℓM` finite | holds | none |
| Span of `c₁(Pic Y)` is `N = M` | f.g. `ℤ_ℓ`-module | span f.g., so compact and closed; inside N; Pic dense in `lim Pic/ℓⁿ`; so span = N | holds | none |
| `H²(Y,𝔾_m)[ℓ^∞]` finite | control `A = ℚ_ℓ/ℤ_ℓ` | `A[ℓ]` finite ⇒ `(ℚ_ℓ/ℤ_ℓ)^r ⊕` finite, `T_ℓ = ℤ_ℓ^r`; control has `A[ℓ] = ℤ/ℓ`, `T_ℓ = ℤ_ℓ ≠ 0`, infinite | holds; `T_ℓ = 0` needed | none |
| Degenerate inputs | Y = ∅; ℓ = 2 | ∅: all groups 0, conclusion trivial; ℓ = 2 (char ≠ 2): no step uses ℓ odd | holds | none |
| Check 1: `Spec k` | Pic, `H²(Ẑ, μ_(ℓⁿ))` | `0 → 0` onto; section yields `Br(k)[ℓ^∞]` finite (indeed 0); Check says `Br(k) = 0` | true, attributed too much | C01 |
| Check 2: `ℙ¹_k` | Hochschild–Serre | `H¹(ℙ¹_k̄) = 0`; `H²(ℙ¹_k̄, μ_(ℓⁿ))^F = ℤ/ℓⁿ`; `H²(Ẑ,μ) = 0`; limit `ℤ_ℓ·c₁(O(1))`; `Br(ℙ¹_k) = Br(k) = 0` | holds | none |
| Check 3: `E × E` ordinary | `h²`, ρ, eigenvalues on `H²(1)` | `1+4+1 = 6`; `ρ = 2 + rk End = 4`; eigenvalues `1,1,1,1, α²/q, ᾱ²/q`; `α² ≠ q` (ordinary) | holds | none |
| Check 3: `dim ℚ_ℓ ⊗ M = 4` | `H¹(1)` coinvariants; invariants of `H²(1)` | weight −1, no eigenvalue 1, so coinvariants finite; 1-eigenspace of dimension 4 (Frobenius semisimple) | holds | none |
| Consumer: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 | its Y, its conclusion step | Y there regular proper over finite k ⊂ proper; it proves the same rational surjectivity, then cites §7.28 | covered | none |
| Placement and id | README at merge base | after §7.27, before `### Examples`; `###` like §7.27; "7.28" occurs 0 times at the base; 28 lines added, 0 changed | correct | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.28 | SchemeAndStackFoundations §2.11 | yes, on `main` | yes: Kummer sequence exact on the étale site for n invertible, `0 → Pic/n → H²(μ_n) → Br′[n] → 0` | `Br′[n] = H²(𝔾_m)[n]` |
| §7.28 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: Hochschild–Serre for a Galois covering, with the continuous version for profinite coverings | `H²(Ẑ, finite) = 0` is not there (C02) |
| §7.28 | EtaleCohomologyFoundations §F.3 | yes, on `main` | yes: `Hⁱ(X, K)` finite for proper finite-type X over separably closed k, finite Λ of invertible order | applies to `Y_k̄`, `μ_(ℓⁿ)` |

- Source locators checked against the text: §7.28 carries none; its statement is derived from the three cited sections and the pinned theorem, and the derivation is in its route. The seeded sample: none of its 15 targets lies in changed or affected text.
- Library declarations opened at the pin: 2, `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` and `TauCeti.zHat.cohomologicalDimensionAt_eq_one` (`TauCeti/Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean`).
- Cross-roadmap citations resolved: 3 of 3 on `main`.
- Automatic checks: all passed. Dependency check: `depcheck: 158 roadmaps, 826 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (not changed by the diff): `sorry` warnings only, at lines 88, 102, 118 and 141.
- Record: README at `9b8bfb4` against the head: 28 lines added, none removed or changed; no layer or item removed or retitled; no list line added. `metadata.toml` has `core = true`. Nothing changes outside the five folders this pull request owns.
- Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, 3 clauses: Y proper over a finite field → its regular proper surface; rational surjectivity → its own route (three steps); finite `ℓ`-primary `H²(Y, 𝔾_m)` → §7.28.
- Previous review (same head): it had no findings; its two small corrections and two format notes stand unrepaired, the text being unchanged, and are C01, C02, N01, N02 above. Pull request text: it lists this folder among the supplier additions, "new sections at the end of a layer", which the head bears out.
- Filed text: none found.

Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves; nothing shared (none states a Brauer-group finiteness). By object: DivisorClassesOnSurfacesOverFiniteFields §2.2 (open) proves finiteness of all of `H²(Y, 𝔾_m)` for smooth projective Y from the geometric Tate statement and repeats this argument inside its route without stating it; an open revision of SchemeAndStackFoundations states the `ℓ`-adic Kummer sequence and the rank of `T_ℓ Br′`; the sections this pull request itself adds to SchemeAndStackFoundations (§§2.26–2.28, 3.9), GaloisActionOnEtaleCohomology (§2.7) and NeronModelsAndSemistableAbelianVarieties (§6.16) state other things. §7.28 has one owner, this roadmap. The two other open pull requests that change this folder merge cleanly with this one and add no §7.28.

Source independence: changed passages only; 3 passages (§7.28's statement, route and Checks) compared with the two nearest texts in the repository, the route of DivisorClassesOnSurfacesOverFiniteFields §2.2 and of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1: own wording. §7.28 cites no source, so there is no largest share; Tate's exposé was not reopened in this round. Arrangement not compared: no layer added, removed or reordered.

Research link: §7.28 is the `ℓ`-adic half of Tate's equivalence between the Tate conjecture for divisors and finiteness of the Brauer group (Tate 1966, Theorem 5.2, as DivisorClassesOnSurfacesOverFiniteFields §2.2 cites it), stated for proper Y; it feeds DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, toward finiteness of Ш over function fields. Basis: those READMEs.

Scope: mainstream mathematics — §7.28 is the ℓ-adic half of Tate, Séminaire Bourbaki exp. 306 (1966), Theorem 5.2, read on Numdam; Layer 7 rests on refereed sources such as Benoist–Wittenberg I (Invent. Math. 222, 2020) and Deligne–Milne (LNM 900, Springer 1982), venues read from the texts; no cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
