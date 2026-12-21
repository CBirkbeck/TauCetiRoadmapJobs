# Review of LocalAnabelianGeometry (pull request #6684 at cc8988c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `ef656da`. The change adds one target to §2.2, the criterion that `σ ∈ G_K` is an arithmetic Frobenius lift exactly when `χ^{(ℓ)}(σ) = q` for every prime `ℓ ≠ p`, with its route, a Check, its Lean statement, a scope line, a supplier-contract entry and a fingerprint record; the statement, both directions of its route, the negative Check and the Lean signature were recomputed and hold, and no finding remains. There is one small correction (the phrase "All `ℓ ≠ p` are needed" says more than the argument after it shows) and no format note; one question for the author about a locator, and nothing for a human to decide.

## C01 — "All `ℓ ≠ p` are needed" is true only in the sense the sentence then gives; a cofinite set of primes already suffices

In the Frobenius-lifts paragraph of §2.2 (README line 436) the sentence opens "All `ℓ ≠ p` are needed, in that no finite set `S` of them suffices". The second half is correct and is what the argument proves. The first half, read alone, says that no prime can be left out, and that is not so: if a finite set of primes `ℓ₀, …` is omitted, the remaining characters still detect Frobenius. For each `m` a multiple `km` can be chosen so that `q^{km} − 1` has a primitive prime divisor `ℓ` outside the omitted set and different from `p` (Zsigmondy), and then `q` has order `km` in `𝔽_ℓ^×`, so an `n ∈ Ẑ` with `q^n = 1` in every remaining `ℤ_ℓ^×` is divisible by every `m`, hence `n = 0`. For `K = ℚ_5` with `ℓ = 2` omitted: `5` has order `2, 4, 8` modulo `3, 13, 313`, so the factor `ℤ_2` of `Ẑ` is still seen. An implementer who takes the first half literally may look for a counterexample to the criterion with one prime removed, and there is none.

The smallest repair is to drop the first clause: "No finite set `S` of primes `ℓ ≠ p` suffices: for a prime `r ∉ S ∪ {p}` …". The Check and the docstring of `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` already say only this and need no change.

## Questions for the author

- The new paragraph of §2.2 cites no source, while the reference list already gives Hoshi 2021, Def. 3.10 and Prop. 3.11, among its locators. Do those state the group-theoretic Frobenius element (through its action on tame inertia, which is the same condition as `χ^{(ℓ)} = q` for all `ℓ ≠ p`)? If so, a citation at the paragraph would give the criterion a locator like the other comparisons of Layer 2. I could not read the article: the publisher's page and the author's page were both refused by the sources service.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.2 criterion, forward direction | `ℓ ≠ p` primes; pinned `IsArithFrobeniusLift.coe_localCyclotomicCharacter` needs `ℓ.Coprime (ringChar 𝓀[K])` | `ringChar 𝓀[K] = p` under `FinitePadicExtension K p`; distinct primes are coprime; conclusion `(χ_ℓ σ : ℤ_ℓ) = Nat.card 𝓀[K]`, same form as the Lean target | holds | none |
| §2.2 criterion, converse | root `x` of `X^{q^f} − X`: `x = 0` or `x^{q^f−1} = 1` | `0 ↦ 0 = 0^q`; order of `x` divides `q^f − 1`, prime to `p`; `x = ∏ x_ℓ` with `σ x_ℓ = x_ℓ^{χ_ℓ(σ)} = x_ℓ^q`; pinned `isArithFrobeniusLift_iff` then applies | holds | none |
| "injectivity of `Ẑ → ∏_{ℓ≠p} ℤ_ℓ^×`, `1 ↦ q`" | `n` in the kernel | `Frob^n` fixes every prime-to-`p` root of unity, these generate `K^ur`, so `n = 0` | holds | none |
| "no finite set `S` suffices" | `S` finite, `r ∉ S ∪ {p}` | `ℤ_ℓ^×` has `r`-part inside `μ_{ℓ−1}` (or `μ_2`), finite; the image of the factor `ℤ_r` is finite, kernel open and nonzero; `Frob^{1+n}` passes the test on `S` | holds | none |
| "All `ℓ ≠ p` are needed" | omit `ℓ = 2`, `q = 5` | orders of `5` mod `3, 13, 313` are `2, 4, 8`; the `ℤ_2` factor is detected without `ℓ = 2` | first clause too strong | C01 |
| Check, `K = ℚ_5`, `ℓ = 2` | `σ ↦ Frob^{1+n}`, `0 ≠ n ∈ ℤ_3` | closure of `5^ℤ` is `1 + 4ℤ_2 ≅ ℤ_2`; `ℤ_3 → ℤ_2` is zero; `χ^{(2)}(σ) = 5^{1+n} = 5`; `σ` is not a lift since `n ≠ 0` | true, and it separates one `ℓ` from all | none |
| "every continuous isomorphism carries Frobenius lifts to Frobenius lifts" | `α : G_K ≃ₜ* G_{K'}` | §2.1 gives `p = p'`, `q = q'`; Recovery gives `χ'_ℓ(α σ) = χ_ℓ(σ) = q = q'` for all `ℓ ≠ p'`; criterion over `K'` | holds | none |
| Lean `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` | elaborated type against the README; one-tactic probes `simp`, `rfl`, `exact isArithFrobeniusLift_iff`, `simp [isArithFrobeniusLift_iff]` | binders `p`, `K`, `hK` kept; `ℓ ≠ p` with `p` tied to `K` by `hK`; all four probes fail | same generality as the README; not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ClassFieldTheory Layer 7 (`artinMap_congr`) | yes, on main: "Layer 7: the absolute local Artin map, its normalizations, and conductors" | yes: naturality of the Artin map in the field; `artinMap_congr` is declared in the pinned Tau Ceti | unchanged item of the line |
| 2.2 | FilteredLocalGaloisGroups Layer 0 | yes, on main: "Layer 0: the closed derived series and solvable quotients" | yes: solvable quotients and `G^1 = G^ab`, as the comparison uses | unchanged item of the line |

- Source locators checked against the text: 0 (the change adds none; the seeded sample falls in no changed or affected passage).
- Library declarations opened at the pin: 4, `TauCeti.IsArithFrobeniusLift` and `TauCeti.isArithFrobeniusLift_iff` (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`), `TauCeti.IsArithFrobeniusLift.coe_localCyclotomicCharacter` (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Cyclotomic.lean`), `TauCeti.FinitePadicExtension` (`TauCeti/NumberTheory/LocalField/AbsoluteRamificationIndex.lean`); the criterion itself is not in the pinned Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: 2 (table above); own-section need `2.1` added, and 2.1 does not need 2.2.
- Record against the merge base: 7 layers, none removed, retitled or added; no heading and no declaration removed; the one fingerprint change, of §2.2, is recorded as `strengthened`, which is right for a new target.
- Dependency check: `depcheck: 66 roadmaps, 236 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/LocalAnabelianGeometry/Suggested.lean`: 11 warnings, all `declaration uses sorry`; no error. All automatic checks passed. No change outside the folders the pull request owns.
- Pull request text: the description states the §2.2 addition, its Lean name, the Check and the fingerprint record, and all agree with the head.
- Filed text: none found.
- Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms, DecompositionGroupsOfNumberFields; nothing shared. The Frobenius criterion is stated only here; DecompositionGroupsOfNumberFields §4.2 cites it as LocalAnabelianGeometry §2.2, and `IsArithFrobeniusLift` is the pinned library's. The two other open pull requests that change this roadmap merge cleanly with this head.

Source independence: 3 passages compared with 2 sources (changed passages only: the Frobenius paragraph, its Check and the new docstring against `hyeon2025` and `mochizuki1997`), none shared, neither source mentions Frobenius; largest share of the README's locators is `hyeon2025`; contents not compared, since the change adds, removes and reorders no layer. Hoshi 2021 could not be read.

Research link: Mochizuki's theorem on `p`-adic local fields (Mochizuki, 1997) and its `m`-step solvable form (Hyeon, 2025), which the README states as its headline theorems; the added criterion is the local input of the Neukirch–Uchida correspondence of primes in DecompositionGroupsOfNumberFields §4.2. Rests on the README and both cached sources.

Scope: mainstream mathematics — the change adds one target, the characterisation of Frobenius lifts by the cyclotomic characters away from `p`, the converse of a theorem of the pinned library, derived in the text from two pinned declarations; headline sources Mochizuki, Internat. J. Math. 8 (1997), and Hyeon, J. London Math. Soc. 112 (2025), venues as the README gives them, texts read from the author's page and arXiv v4.

## Filed text

Filed text: none found.

## Not verifiable

- Hoshi 2021, Def. 3.10 and Prop. 3.11 (the reference list's locators nearest the new criterion): the DOI's landing page and the author's page were both refused by the sources service; no claim of the change rests on them.

## Source issues

- none

## For the human reviewers

- none
