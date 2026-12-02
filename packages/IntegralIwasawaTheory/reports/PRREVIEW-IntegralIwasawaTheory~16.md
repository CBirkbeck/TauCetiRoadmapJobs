# Review of IntegralIwasawaTheory (pull request #3444 at 8b1e2ed)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `4080ed3`. The change adds `[IsGalois K L]` to the definition `zpExtensionLayer` of `Suggested.lean` and says in the README's summary and Conventions that a `ℤ_p`-extension is Galois with group topologically isomorphic to `ℤ_p`. I checked the defect the change repairs (the description's example is correct: without the hypothesis the zeroth layer can be a cubic field), the repaired definition at `n=0` and for general n, its agreement with §0.2, §3.3 and `classNumberGrowth`, the one consumer on `main`, and the source locators of the definition and of the growth theorem. No findings, no small corrections and no format notes; nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous AI review of this folder had no finding and no small correction. Its two format notes (a Mathlib carrier for the `Ш¹` of §10.5a; the gloss in a `*Needs:*` line of §3.5) and its question on Kolster 2009 concern text of another pull request's head that this change does not touch; they are not raised here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| `zpExtensionLayer` without `[IsGalois K L]` (the text on `main`) | `K=ℚ`, `L=ℚ_∞(∛2)`, `ℚ_∞` the cyclotomic `ℤ_p`-extension, any p | L is real, so every automorphism fixes `∛2`: `Aut(L/ℚ)=Gal(L/ℚ(∛2))≃ℤ_p`, same Krull topology. Layer n has degree `3pⁿ`, not `pⁿ`; layer 0 is `ℚ(∛2)` | defect real; the description's example holds |
| `zpExtensionLayer` with `[IsGalois K L]` (this head), `n=0` | any Galois `L/K` with `e` | range of `x↦x^(p⁰)` is ⊤, its preimage is ⊤, fixed field is ⊥ by `InfiniteGalois.fixedField_bot`, which needs `IsGalois` | layer 0 is K |
| same, general n | p=2, n=1; p=5, n=1, `K=ℚ` | `pⁿℤ_p` is open of index `pⁿ`: degrees 2 and 5; for p=5 the layer is the quintic field in `ℚ(ζ₂₅)`, agreeing with the Check of §0.2 | degree `pⁿ` |
| `classNumberGrowth` (uses the changed definition; statement unchanged) | cyclotomic `ℤ_p`-extension of ℚ, p=2 and p=3 | one totally ramified prime and `h(ℚ)=1`: every layer has class number prime to p, so the exponent sequence is 0 and `(μ,λ,ν)=(0,0,0)` | holds; `[IsGalois K L]` already in its signature (line 114) |
| Conventions: a `ℤ_p`-extension is Galois with group topologically isomorphic to `ℤ_p` | §0.2 `ZpExtension K L`; Sharifi, Definition 3.1.1; the non-example above | §0.2: Galois extension with a topological isomorphism; Sharifi: Galois with `Gal≅ℤ_p`; `ℚ_∞(∛2)/ℚ` excluded by "Galois" | one object in all three places |
| Summary: `K_n` of degree `pⁿ`, union Galois with group `ℤ_p` | n=0, 1 | `[K_0:K]=1`, `[K_1:K]=p`; the union of the fixed fields of `pⁿℤ_p` is `K_∞` since the subgroups intersect in 0 | consistent with Conventions |
| §3.3 growth theorem (seeded sample; its Lean form uses the changed definition) | Sharifi, Theorem 3.2.14 | source: `#A_n=p^(pⁿμ+nλ+ν)` for large n, with ν an integer and μ, λ the invariants of `X_∞`; README: the same, `μ,λ∈ℕ`, `ν∈ℤ` | supports the statement |

- Seeded sample: of the fifteen targets only §3.3 lies in text the change affects; its locator Sharifi, Theorem 3.2.14 (statement printed on p. 82, Lemma 3.2.13 before it on p. 81) was read at Sharifi lines 2419–2457. The README flags no locator as unverified.
- Source locators checked against the text: 2 (Sharifi, Definition 3.1.1, p. 75, at Sharifi line 2246; Theorem 3.2.14 as above).
- Library declarations opened at the pin: `InfiniteGalois.fixedField_bot` (Mathlib `FieldTheory/Galois/Infinite.lean:103`, hypothesis `[IsGalois k K]`); `krullTopology` (Mathlib `FieldTheory/KrullTopology.lean`), defined for every field extension, which is why the isomorphism alone does not force Galois. Neither pinned library has a `ZpExtension`.
- Cross-roadmap citations resolved: CyclotomicClassGroupsAndStickelberger on `main` (README line 1126) cites IntegralIwasawaTheory §3.3 with `classNumberGrowth` and `zpExtensionLayer`; both names and the section are kept, and its towers are Galois.
- Record: against the merge base, 3 insertions and 3 deletions; 13 layers kept, no heading or Lean declaration removed, added or renamed.
- Pull request text: title and description agree with this head (the hypothesis added to the definition, `classNumberGrowth` already Galois, the summary clause and the Conventions sentence, the agreement with §0.2). Nothing outside the folder is changed.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: exit 0, `declaration uses sorry` (six) the only warning. `#check @zpExtensionLayer` shows the new binder `[IsGalois K L]` and no lost binder; `classNumberGrowth` is not closed by `simp` after unfolding `HasIwasawaGrowth`.
- The other open pull request that changes this roadmap (the one publishing theory to the general roadmaps) leaves README lines 3 and 27 and the definition as on `main`; the conflicts reported between the two heads are in files this pull request does not change.

Overlap check: read EulerSystemsCyclotomicMainConjecture, NoncommutativeAndEquivariantIwasawa, CyclotomicClassGroupsAndStickelberger (main); searched the open heads, EulerSystemsAndKolyvaginSystems, PadicFamilies, DirichletPadicLFunctions and KatoEulerSystems included, for a second definition of a `ℤ_p`-extension or its layers; nothing shared: the object is owned here (§0.2) and CyclotomicClassGroupsAndStickelberger cites it.

Source independence: changed passages only; 2 passages (the summary clause and the Conventions sentence) compared with 1 source (Sharifi, Definition 3.1.1), none shared beyond the two-word standard term; the change adds no locator, so no largest share; arrangement not compared (no layer added, removed or reordered).

Research link: the growth theorem is Iwasawa's (Sharifi, Theorem 3.2.14); μ=0 is Ferrero–Washington (Ferrero 1978; Oesterlé 1980); the main theorem is the integral main conjecture as a determinant identity after Burns–Flach (1996) with the Deligne–Ribet (1980) pseudomeasure, giving Wiles's (1988) characterwise form and Brumer–Stark annihilation (Dasgupta–Kakde 2023). Rests on the README and Sharifi.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
