# Review of QuantumGroupsAtRootsOfUnity (pull request #7972 at a9ab7c9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `6555982`. I checked the definitions of `C_ℓ` (0.3) and `C̄_ℓ` (7.3) by all positive roots, the two new bullets on the projection to a simple factor, the `SL₂ × SL₂` Check, the enlarged *Needs:* line and supplier list, and the two changed docstrings, by computation in `A₁ × A₁`, `A₁ × A₂`, `B₂`, `GL₂`, `PGL₂` and a torus, against the Tau Ceti declarations at the pin and against Definition 3.18 and Theorem 3.21 of the Andersen–Stroppel–Tubbenhauer notes. The mathematics is right and the previous review's corrections on the changed text are all repaired. There are no findings; two small corrections (one about untouched text) and no format note, none blocking, and nothing is left for a human to decide.

## C01 — `RootPairing.componentCoweight` projects elements of `X` only, and `λ + ρ` need not lie in `X`

0.3 defines the projection for `x ∈ X_ℚ` and applies it to `λ + ρ`; its *Needs:* line (lines 279–281) gives `RootPairing.componentCoweight` "for the flipped datum" as that projection. At the pin this map is ℤ-linear from the lattice `N` of an integral datum (`N →ₗ[ℤ] corootComponentSpace C`, in `TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Component.lean`), so for the flipped datum its domain is `X`. The Conventions say that `ρ` need not lie in `X`: for `PGL₂`, `X = ℤα` and `λ + ρ = (a + ½)α`. An implementer who applies the cited declaration to `λ + ρ` is stuck there. The projection the README means is the ℚ-linear extension, for instance `(λ + ρ)_c = ½ · componentCoweight(2λ + 2ρ)` since `2ρ ∈ X`. One clause in the first bullet or after the parenthesis would say so ("extended ℚ-linearly to `X_ℚ`").

## C02 — Untouched text: three *Needs:* lines list QuantumEnvelopingAlgebras sections after a bare opener

These are 1.1 (line 354, "QuantumEnvelopingAlgebras 0.1, 3.1–3.3, 5.3, 7.1"), 1.8 (line 528, "QuantumEnvelopingAlgebras 3.2, 3.3, 4.2, 7.1") and 7.1 (line 1051, "QuantumEnvelopingAlgebras 3.2, 5.3"). This roadmap has its own sections 3.1–3.3, 4.2, 5.3 and 7.1, so the repository's tools can read those ids as this roadmap's and lose the supplier edges silently. The change does not touch these lines, so the repair belongs in a separate pull request: `QuantumEnvelopingAlgebras §§0.1, 3.1–3.3, 5.3, 7.1`, `QuantumEnvelopingAlgebras §§3.2, 3.3, 4.2, 7.1`, `QuantumEnvelopingAlgebras §§3.2, 5.3`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 definition of `C_ℓ` | `SL₂`, `ℓ = 5`; `B₂` (`α₁` long), `ℓ = 4, 5`; torus | `{0,…,3}`; `ℓ = 4`: `ℓ_long = 2`, binding bound `⟨x, θ^∨⟩ < 2 = ℓ/m`; `ℓ = 5`: binding `⟨x, θ_s^∨⟩ < 5`; no roots: `C_ℓ = X` | agrees with the explicit bullet | none |
| 0.3 bullet 1: projection `x_c` exists, is unique | `GL₂`, `x = (a, b)`; `A₁ × A₂` | `x_c = ((a−b)/2)·α`, `⟨x_c, α^∨⟩ = a − b`; Cartan matrix of a factor invertible, other factors pair to 0 | holds | none |
| 0.3 bullet 1: coroot span of the factor of `P_ℓ` is `ℚΦ_c` | coroots `ℓ_β β`, `ℓ_β ≥ 1` | span of `ℓ_β β`, `β ∈ Φ_c`, is `ℚΦ_c` | holds | none |
| 0.3 bullet 1: definition ⇔ `(λ+ρ)_c ∈ fundamentalAlcove` for all `c` | `B₂`, `ℓ = 4`; `λ ∈ X⁺` | simple roots: `⟨λ+ρ, hᵢ⟩/ℓᵢ ≥ 1/ℓᵢ > 0`; `mem_fundamentalAlcove_iff_forall_isPos`: all positive roots in `(0, 1)` ⇔ `⟨λ+ρ, β^∨⟩ < ℓ_β` | holds | none |
| 0.3 bullet 1 with `ρ ∉ X` | `PGL₂`, `λ = aα` | `λ + ρ = (a + ½)α ∉ X`; `componentCoweight` has domain `X` | true as mathematics; declaration needs ℚ-extension | C01 |
| 0.3 bullet 2: factor's pairing on `X_ℚ` irreducible only if `ℚΦ_c = X_ℚ` | `GL₂`; `SL₂ × SL₂` | `ℚΦ_c` is coreflection-stable, nonzero, proper when `≠ X_ℚ`; `GL₂`: coreflection fixes `ℚ(1,1)` | holds (Mathlib `IsIrreducible` asks both sides) | none |
| 0.3 bullet 2: `fundamentalAlcove P_ℓ` for several factors | `SL₂ × SL₂`, `ℓ ≥ 2`; `ℓ = 1`; `SL₂ × SL₃` | both roots of height 1, set `{0 ≤ a ≤ ℓ−2, b ≥ 0}`; `ℓ = 1`: empty, so `ℓ ≥ 2` needed; `SL₃` root chosen, `SL₂` coordinate free | holds | none |
| 0.3 Check `SL₂ × SL₂` | `ℓ = 1, 2, 3, 4` | sizes `0, 1, 4, 9 = (ℓ−1)²` | true | none |
| 0.3 untouched bullets under the new definition | `SL₂ × SL₂`: `0 ∈ C_ℓ`, finiteness, regular orbits | `0 ∈ C_ℓ` iff `ℓ ≥ 2`; `(ℓ−1)²` finite; each coordinate's orbit meets `{0,…,ℓ−2}` once | true | none |
| 7.3 definition of `C̄_ℓ` and its factor clause | `B₂`, `ℓ = 4`; `SL₂`, `λ = ℓ−1, ℓ`; `SL₂ × SL₂`, `(0, ℓ)` | simple roots `≥ 0` and `θ ≤ 1` give every positive root `≤ 1` (`θ − β ≥ 0`); `ℓ−1 ∈ C̄_ℓ`, `Δ` simple; `ℓ ∉ C̄_ℓ`, `L(ℓ−2) ⊂ Δ(ℓ)`; `(0, ℓ)` excluded | holds | none |
| 7.3 against its source (sample) | AST notes Definition 3.18 (30)–(31), Theorem 3.21 | source bounds every `α ∈ Φ⁺` by `l`; simplicity on the closed alcove, citing Andersen 2003, Cor. 4.4 and 4.6 | supports the statement for odd order | none |
| `alcove` docstring and module docstring (Lean) | `m ∣ ℓ`, `m ∤ ℓ` | `m⟨x+ρ, θ^∨⟩ < ℓ` ⇔ `⟨x+ρ, θ^∨⟩ < ℓ/m`; pointer now "the explicit description in README 0.3" (third bullet) | matches README | none |
| 0.4 (affected: reads `0 ∈ C_ℓ`) | `SL₂ × SL₂`, `ℓ = 2` | Sawin's bound on both factors ⇔ `0 ∈ C_ℓ` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | Tau Ceti `RootPairing.componentPairing` | yes, `RootSystem/Component/Pairing.lean` | yes, for a root system over a field | `P_ℓ` is first restricted to its root and coroot spans |
| 0.3 | Tau Ceti `RootPairing.isIrreducible_componentPairing` | yes, same file | yes | |
| 0.3 | Tau Ceti `RootPairing.componentCoweight`, `RootPairing.root'_componentCoweight` | yes, `RootSystem/Weyl/Affine/Component.lean` | yes on the lattice; not on `X_ℚ` | C01 |
| 0.3 | Tau Ceti `RootPairing.fundamentalAlcove`, `RootPairing.mem_fundamentalAlcove_iff_forall_isPos` | yes, `RootSystem/Alcove.lean` | yes | |
| 0.3 | Tau Ceti `RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq` | yes, `RootSystem/Weyl/Affine/Alcove.lean` | yes, Archimedean coefficients | |
| 7.3 | Tau Ceti `RootPairing.closedFundamentalAlcove` | yes, `RootSystem/Alcove.lean` | yes | |

- Previous review (of this pull request at d270d66, no findings): its C01 (module docstring pointer) repaired, "the explicit description in README 0.3"; C02 (supplier list) repaired, the entry now names the five declarations; C03 (projection to the factor) repaired in 0.3's first two bullets, 7.3 and the *Needs:* line; N01 (remark on the *Needs:* line) repaired; C04 (untouched *Needs:* lines) stands as C02 here.
- Source locators checked against the text: 2 (AST notes Definition 3.18 and Theorem 3.21, printed pp. 22–24, AST2018 lines 2320–2399).
- Library declarations opened at the pin: 9 (the eight above and Mathlib `RootPairing.IsIrreducible`, `LinearAlgebra/RootSystem/Irreducible.lean`).
- Cross-roadmap citations: the changed sections cite no other roadmap; the six other open pull requests on this folder merge cleanly with this head and none drops an id cited here.
- Automatic checks: all passed. Dependency check: `depcheck: 154 roadmaps, 798 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 655598261dc1 (CYCLE, UNRESOLVED and HELD block)`. No change outside the folder besides the pull request's own fingerprint record.
- Elaboration: `Suggested.lean` exits 0; 19 warnings, all `declaration uses sorry`. No declaration changed; only two docstrings.
- Fingerprints: 0.3 `strengthened` is right (the set shrinks for several factors); 7.3 `editorial` is right (the bounds were already in the section and are now the definition; nothing more is required). The check reads both as recorded.
- Filed text: none found.

Downstream use: not repeated (a review of a change); the statement of 9.3–9.4 reads `C_ℓ` through 0.3, whose explicit description is unchanged.

Overlap check: read TemperleyLieb, SpidersAndWebs and KacMoodyPartII on main; none states an alcove of a root datum at level `ℓ`; nothing shared.

Source independence: changed passages only; 5 passages compared with 1 source (AST notes Definition 3.18, Theorem 3.21): the 0.3 definition, its two new bullets, the 7.3 definition and the `alcove` docstring; nothing shared beyond the forced formula. No layer added, removed or reordered, so contents were not compared.

Research link: `C_ℓ` indexes the simple objects of the semisimplified tilting categories of Andersen (1992) and Sawin (2006); `C̄_ℓ` is the closed bottom alcove of Andersen's linkage principle (2003), as restated by Andersen–Stroppel–Tubbenhauer (2018). Rests on the README's sources and the AST text I read.

Scope: mainstream mathematics — headlines carried by Sawin, J. Knot Theory Ramifications 15 (2006), and Andersen, Comm. Math. Phys. 149 (1992). The alcove is in Andersen–Stroppel–Tubbenhauer, Pacific J. Math. 292 (2018), whose arXiv text I read; the change is a correction and adds no target. Venues as verified on the publisher and repository records in the earlier round.

## Filed text

Filed text: none found.

## Not verifiable

- Andersen 2003, Corollaries 4.4 and 4.6 (7.3): paywalled; read only as restated in the AST notes, Theorem 3.21.
- Jantzen 1987, Part II, 5.5–5.6 (7.3): no legal copy found.

## Source issues

- none

## For the human reviewers

- none
