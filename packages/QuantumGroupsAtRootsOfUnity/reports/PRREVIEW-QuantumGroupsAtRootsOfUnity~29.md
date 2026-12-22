# Review of QuantumGroupsAtRootsOfUnity (pull request #7972 at d270d66)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 21 changed lines since `6555982`. I checked the new definitions of `C_ℓ` (0.3) and `C̄_ℓ` (7.3), the new bullet, the `SL₂ × SL₂` Check, the new *Needs:* entry and the changed docstring of `alcove` by computation in types `A₁ × A₁`, `B₂` (with the lacing number dividing `ℓ` and not dividing it), `GL₂` and a torus. I also checked them against Tau Ceti's `fundamentalAlcove` and `highestRoot` at the pin and against Definition 3.18 and Theorem 3.21 of the Andersen–Stroppel–Tubbenhauer notes. The correction is right: at the pin, `highestRoot` is just some root of maximal height, so the old definition left one coordinate unbounded for `SL₂ × SL₂`, and the new one agrees with the explicit description and with the source's closed bottom alcove. There are no findings. There are four small corrections (one about untouched text) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still calls the explicit form of `C_ℓ` "the first bullet of README 0.3"

The change puts a new bullet first in 0.3, so the explicit description by `θ_c` and `θ_(s,c)` is now the second bullet. A reader who follows the pointer in the docstring (line 46) lands on the bullet about `fundamentalAlcove`. Change it to "the second bullet of README 0.3", or to "the explicit description in README 0.3", which will not go stale.

## C02 — The Tau Ceti supplier contracts do not list `RootPairing.mem_fundamentalAlcove_iff_forall_isPos`, which 0.3 now needs

The change adds this theorem to 0.3's *Needs:* line (line 275). The "Root systems" entry under `### From Tau Ceti` (line 1803) still lists only `fundamentalAlcove`, `closedFundamentalAlcove`, the simple-transitivity theorem and `highestRoot`. So the list of what the roadmap takes from Tau Ceti is incomplete. Add the theorem to that entry. It is in `TauCeti/LinearAlgebra/RootSystem/Alcove.lean` at the pin.

## C03 — "Applied to one simple factor at a time" needs a projection onto the factor, and the text does not name it

The cited Tau Ceti theorems need Mathlib's `RootPairing.IsIrreducible`. That class asks that no proper nonzero subspace of `N` be stable under the coreflections. A factor's level-`ℓ` pairing on all of `X_ℚ` fails this whenever the roots do not span `X_ℚ`. For `GL₂`, the line `ℚ(1, 1) = X^W_ℚ` is fixed by the coreflection, and the same failure occurs for every factor of a datum with two or more factors. So the theorems apply only to the factor's pairing on the spans of its roots and coroots, evaluated at the projection of `λ + ρ`.

7.3 (lines 1100–1101) also says that `λ + ρ` itself lies in `closedFundamentalAlcove` of the factor's pairing. Tau Ceti has the pieces at the pin:

- `RootPairing.componentPairing`, an irreducible pairing for each component (`isIrreducible_componentPairing`, in `TauCeti/LinearAlgebra/RootSystem/Component/Pairing.lean`);
- `RootPairing.componentCoweight`, the projection on which the component's roots take the same values (`root'_componentCoweight`, in `TauCeti/LinearAlgebra/RootSystem/Weyl/Affine/Component.lean`). Here it would be applied to the flipped datum, since the alcove lives in `X_ℚ`.

The smallest repair is to say "the projection of `λ + ρ` to the factor" in 0.3's first bullet and in 7.3, and to name these declarations on 0.3's *Needs:* line.

## C04 — Untouched text: three *Needs:* lines list QuantumEnvelopingAlgebras sections after a bare opener

These are 1.1 (line 348, "QuantumEnvelopingAlgebras 0.1, 3.1–3.3, 5.3, 7.1"), 1.8 (line 522, "QuantumEnvelopingAlgebras 3.2, 3.3, 4.2, 7.1") and 7.1 (line 1045, "QuantumEnvelopingAlgebras 3.2, 5.3"). This roadmap has its own sections 3.1–3.3, 4.2, 5.3 and 7.1, so the repository's tools can read those ids as this roadmap's and drop the supplier edges without a warning. This text is untouched, so the fix belongs in a separate pull request: write `QuantumEnvelopingAlgebras §§0.1, 3.1–3.3, 5.3, 7.1`, `QuantumEnvelopingAlgebras §§3.2, 3.3, 4.2, 7.1` and `QuantumEnvelopingAlgebras §§3.2, 5.3`. The review of an earlier revision of this folder raised the first two of these.

## N01 — 0.3's *Needs:* paragraph ends with a remark ("each for irreducible pairings and so applied to one simple factor at a time")

A *Needs:* paragraph is read as a list of prerequisites. The clause also covers `fundamentalAlcove`, which needs no irreducibility. Moving it into the first bullet of 0.3 would keep the line a plain list.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.3 new definition of `C_ℓ` | `SL₂` at `ℓ = 5`; `B₂` (`α₁` long) at `ℓ = 4` and `ℓ = 5`; torus | `{0,…,3}`; `ℓ_long = 2`, bounds reduce to `x₁+x₂ < 2 = ℓ/m`; all `ℓ_β = 5`, binding `2x₁ = ⟨x, θ_s^∨⟩ < 5`; no roots, `C_ℓ = X` | agrees with explicit bullet | none |
| 0.3 same, `q² = 1` | `ℓ_β = p` for all `β` | `max_β ⟨λ+ρ, β^∨⟩` is at `θ_s^∨`: Conventions' `⟨λ+ρ, θ_(s,c)^∨⟩ < p` | consistent | none |
| 0.3 bullet: irreducible `Φ` ⇔ `fundamentalAlcove P_ℓ` | `B₂`, `ℓ = 4`: base `(x₁−x₂)/2`, `x₂/2`; `ℓ = 5` | highest root `a₁+2a₂ = (x₁+x₂)/2` (height 3, unique); `ℓ = 5`: `2a₁+a₂ = 2x₁/5` | holds | none |
| 0.3 bullet: `SL₂ × SL₂`, `ℓ ≥ 2` | Tau Ceti `Base.highestRoot` = some root of maximal height | `α₁`, `α₂` both height 1; set `{a ≤ ℓ−2, b ≥ 0}`; empty at `ℓ = 1` | holds; `ℓ ≥ 2` needed | none |
| 0.3 Check `SL₂ × SL₂` | `ℓ = 1, 2, 3, 4` | sizes `0, 1, 4, 9 = (ℓ−1)²` | true | none |
| 0.3 other bullets under new definition | `SL₂ × SL₂`: `0 ∈ C_ℓ`; regular orbit; finiteness | `0 ∈` iff `ℓ ≥ 2` on both factors; each coordinate's orbit `{a+2ℓm} ∪ {−a−2+2ℓm}` meets `{0,…,ℓ−2}` once; `(ℓ−1)²` | true (false under old definition) | none |
| 0.3 *Needs:* Tau Ceti theorems | `GL₂`, `P_ℓ` on `ℚ²` | coreflection fixes `ℚ(1,1)` pointwise, so `IsIrreducible` fails; component pairing is irreducible | true with projection | C03, N01 |
| 7.3 new `C̄_ℓ` and `Δ = L = ∇` | `SL₂`: `λ = ℓ−1`, `λ = ℓ`; `SL₂ × SL₂`: `(0, ℓ)` | `[ℓ−j] ≠ 0` for `1 ≤ j ≤ ℓ−1`, so simple; `ℓ+1 > ℓ` excluded, `L(ℓ−2) ⊂ Δ(ℓ)`; old formal set held `(0,ℓ)`, `Δ(0)⊠Δ(ℓ)` not simple | holds; old reading false | none |
| 7.3 factor clause (`closedFundamentalAlcove`) | `B₂`, `ℓ = 4` | `a₁, a₂ ≥ 0`, `(x₁+x₂)/2 ≤ 1` give `x₁/2 ≤ 1` | holds for projection | C03 |
| `alcove` docstring (Lean) | `m ∣ ℓ` and `m ∤ ℓ` branches | `m⟨x+ρ, θ^∨⟩ < ℓ` iff `⟨x+ρ, θ^∨⟩ < ℓ/m`; `⟨x+ρ, θ_s^∨⟩ < ℓ` | matches README | C01 (module docstring) |
| 0.4 (sample; reads `0 ∈ C_ℓ`) | `SL₂ × SL₂`, `ℓ = 2` | Sawin's bound on every factor iff `0 ∈ C_ℓ` (new); old: one factor only | now consistent with Conventions | none |
| 9.4 `SimpleClasses ≃ C_ℓ` (affected) | `SL₂ × SL₂`, `ℓ = 4` | 9 classes `T(a,b)`, `a, b ≤ 2` | finite, as claimed | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | Tau Ceti `RootPairing.fundamentalAlcove` | yes, `RootSystem/Alcove.lean` | yes: simple roots `> 0`, `highestRoot < 1` | definition needs no irreducibility |
| 0.3 | Tau Ceti `RootPairing.mem_fundamentalAlcove_iff_forall_isPos` | yes, same file | yes, for crystallographic reduced irreducible `P` | missing from contracts (C02) |
| 0.3 | Tau Ceti `RootPairing.existsUnique_mem_affineWeylGroup_preimage_fundamentalAlcove_eq` | yes, `Weyl/Affine/Alcove.lean` | yes, reduced irreducible, Archimedean | |
| 7.3 | Tau Ceti `RootPairing.closedFundamentalAlcove` | yes, `RootSystem/Alcove.lean` | yes | |
| (consumer) QuantumGroupModularData §2.1 | this roadmap §§0.2–0.3 | yes | yes: explicit `θ`/`θ_s` dictionary kept as 0.3's second bullet | unaffected |

- Source locators: AST notes Definition 3.18, (30)–(31) and Theorem 3.21 (printed pp. 22–24, AST2018 lines 2320–2399) define the alcove by all positive roots, support 7.3 and cite Andersen 2003, Corollaries 4.4 and 4.6; Andersen 2003 and Jantzen 1987 not readable.
- Library declarations opened at the pin: the four above, plus:
  - `RootPairing.Base.highestRoot` (`RootSystem/HighestRoot/Basic.lean`: "a root of maximal height");
  - `componentPairing` and `isIrreducible_componentPairing` (`Component/Pairing.lean`);
  - `componentCoweight` (`Weyl/Affine/Component.lean`);
  - Mathlib `RootPairing.IsIrreducible` (`RootSystem/Irreducible.lean`).
- Cross-roadmap citations: the changed sections cite no other roadmap. One consumer on main, QuantumGroupModularData §2.1, was resolved. The other open revisions of this folder (#6828, #7803, #7892 and #8001) leave the old 0.3 and 7.3 untouched and merge cleanly.
- Automatic checks: all passed. Dependency check: `depcheck: 81 roadmaps, 302 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 655598261dc1 (CYCLE, UNRESOLVED and HELD block)`. No change outside the folder.
- Elaboration: `Suggested.lean` exits 0 with 19 warnings, all `declaration uses sorry`. The elaborated types of the 0.3 theorems keep `[P.IsIrreducible]`, `[P.IsReduced]` and `[P.IsCrystallographic]`.
- Fingerprints: 0.3 is recorded `strengthened`, which is right because the set shrinks for several factors. 7.3 is recorded `editorial`, which is right because it adopts the bound the section already gave, and no proof of the old wording would cover less. The check reads both as recorded.
- Previous review: it was of #7892 on this folder. Its R01, C01–C03 and N01–N02 concern sections that pull request adds and this head lacks. Its C04 (untouched *Needs:* lines) still holds and is C04 here.
- Filed text: none found.

Downstream use: 9.3–9.4, the simple objects of `C(G, q, s)` are the `T(λ)`, `λ ∈ C_ℓ`, a finite set exactly when `G` is semisimple. 5 clauses:
- `C_ℓ` → 0.3 (new definition);
- finiteness → 0.3;
- `T(λ) = Δ(λ) = L(λ)` on `C_ℓ` → 7.3 (`C_ℓ ⊆ C̄_ℓ`), 8.3;
- nonzero `d_λ(q)` → 0.4;
- Sawin's bound as `0 ∈ C_ℓ` → Conventions, 0.3.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras on main (none mentions an alcove) and LieHighestWeight at #6892 (Tau Ceti's alcove of an irreducible pairing, consumed, not owned). The level-`ℓ` alcove of a root datum is owned here only; nothing shared.

Source independence: changed passages only; 5 passages compared with 1 source (AST notes Definition 3.18, Examples 3.19–3.20, Theorem 3.21): the 0.3 definition, its first bullet, the `SL₂ × SL₂` Check, the 7.3 definition and the `alcove` docstring. Nothing is shared beyond the forced formula. The change adds no locator, and adds, removes or reorders no layer, so contents were not compared.

Research link: `C_ℓ` indexes the simple objects of the semisimplified tilting categories of Andersen (Comm. Math. Phys. 149, 1992) and Sawin (J. Knot Theory Ramifications 15, 2006), and `C̄_ℓ` is the closed bottom alcove of Andersen's linkage principle (J. Algebra 260, 2003), restated in Andersen–Stroppel–Tubbenhauer (Pacific J. Math. 292, 2018). This rests on the README's sources and the AST text I read.

Scope: mainstream mathematics — headlines carried by Sawin, J. Knot Theory Ramifications 15 (2006), and Andersen, Comm. Math. Phys. 149 (1992). The alcove is in Andersen–Stroppel–Tubbenhauer, Pacific J. Math. 292 (2018), whose arXiv text I read; the change is a correction and adds no target. Venues as verified on the publisher and repository records in the earlier round.

## Filed text

Filed text: none found.

## Not verifiable

- Andersen 2003, Corollaries 4.4 and 4.6 (7.3): paywalled at Elsevier; the sources service found no open copy and records it as uncertified.
- Jantzen 1987, Part II, 5.5–5.6 (7.3): the sources service found no legal copy.

## Source issues

- none

## For the human reviewers

- none
