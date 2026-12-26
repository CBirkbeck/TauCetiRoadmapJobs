# Review of HochschildHomologyAndHKR (pull request #6841 at 66e2416)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed in §§10.1 and 10.3 and in the Tau Ceti supplier contract: the three small corrections and two of the three format notes of the previous review are repaired, the repairs are mathematically correct and agree with the pinned library, and they introduce no new problem. No finding; no small correction; two format notes, neither blocking. One point of scope stays with the human reviewers: Layer 10 serves a single unrefereed preprint.

## N01 — Two lines of the changed text run far past the wrap of the rest of the README

In §10.1 the line beginning "`HomologicalComplex.homologyToTor_naturality` is a chain-complex result" (line 1988) and in §10.3 the line beginning "are k with its bimodule action" (line 2061) are not wrapped as the paragraphs around them are.

## N02 — Untouched text: three lines of `TauCetiRoadmap/HochschildHomologyAndHKR/Suggested.lean` exceed 100 characters

The pull request does not touch the file; this is for a separate change.

## Previous findings

- C01 — repaired: "The named `HomologicalComplex.homologyToTor_naturality` is a chain-complex result. Transfer it to the cochain sequence by constructing the regrading natural isomorphisms"; the `*Needs:*` line and the supplier contract say the same.
- C02 — repaired: the description now reads "HochschildHomologyAndHKR, already on main, gains Layer 10 (§§10.1–10.3) … no existing section is renumbered and its Suggested.lean is untouched", and "This PR changes two roadmap folders".
- C03 — repaired: "(by the proof of Xiong, Proposition 3.2; the proposition is stated for Nichols algebras, and its proof applies to this graded presentation)".
- N01 — repaired: §10.1 writes "field extension ℓ/κ" throughout (sequence, linearity, `Tor₁ᴰ(H,ℓ) ≅ H[ϖ] ⊗_κ ℓ`); `k` is now only the Dedekind base of §10.2 and the field of §10.3.
- N02 — repaired: §10.1 names `CategoryTheory.torOneIsoTor'OneOfHasProjectiveDimensionLEOne` in the route and in `*Needs:*`, with the variable order of the library's term stated.
- N03 — not repaired: untouched file; carried as N02 above.

## Verified sound

| Statement | Instances | Values computed (left / right) | Result |
|---|---|---|---|
| §10.1: the library's third term is `Tor₁ᴰ(ℓ,H)`, derived in the second variable | Künneth sequence with `K = ℓ[0]`, `L = C` | Library term `Tor₁(Hᵖ(K), H^q(L))` = `Tor₁(ℓ, Hⁿ⁺¹(C))`; Mathlib `Tor` left-derives `X ⊗ −` in `Y` | as the README says |
| §10.1: passage to `Tor₁ᴰ(H,ℓ)` by balance and symmetry | `H = κ`, `H = D`, `H = D/ϖ²` | Resolve `H`: `ℓ →0 ℓ` gives `ℓ`; `0`; `ℓ`. Resolve `ℓ = ⊕κ`: `ker(ϖ on H ⊗ ⊕D)` = `ℓ`; `0`; `ℓ`. `H[ϖ] ⊗_κ ℓ` = `ℓ`; `0`; `ℓ` | agree; balance hypotheses (projective dimension ≤ 1, flat projective covers) hold over a principal ideal domain |
| §10.1: `ℓ`-linearity, connecting map included | `λ ∈ ℓ`, `m_λ : ℓ → ℓ` | `m_λ` is `D`-linear, so naturality in `K = ℓ[0]` commutes it with all three terms once the balance isomorphism is natural in `K`, which the text now lists as a target | sound |
| §10.1 Check with `ℓ` | `C = (D →ϖ D)` in degrees n, n+1 | `Hⁿ(C) ⊗ ℓ = 0`; `Hⁿ(C ⊗ ℓ) = ℓ`; `Tor₁(κ,ℓ) = ℓ` | `0 → 0 → ℓ → ℓ → 0` exact |
| §10.3 with the reworded locator | `B = k[x]/(x²)`; `J = 0` | `k` in degree 2 on both sides; `0` / `0` | statement unchanged, true |

The rows for the untouched statements stand as in the previous review, of `d1d4e21`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ArithmeticNicholsRigidity (as consumer) | yes, added by this pull request | yes | its `*Needs:*` lines at this head cite §§1.2, 2.2, 10.1–10.3, as the sentence says; no `*Needs:*` line of §§10.1–10.3 cites another roadmap |

- Source locators checked against the text: none new; the changed passages keep Xiong, Propositions 3.2–3.3 and equation (3.5), checked in the previous review. Of the seeded sample, §§10.1 and 10.3 fall in the changed text; the other 13 lie in untouched text.
- Library declarations opened at the pin: `CategoryTheory.torOneIsoTor'OneOfHasProjectiveDimensionLEOne` (`TauCeti/CategoryTheory/Monoidal/Tor/Balance.lean`; needs projective dimension ≤ 1 of both arguments and mono-preserving tensoring with the chosen projective covers), `HomologicalComplex.homologyToTor_naturality` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`; chain complexes), `CochainComplex.homologyToTor` and `CochainComplex.homologyKunnethShortComplex_shortExact` (`…/Sequence/Cochain.lean`; no cochain naturality stated), the two principal-ideal-ring instances (`TauCeti/Algebra/Homology/PrincipalIdealRing.lean`), `CategoryTheory.Tor` and `Tor'` (`Mathlib/CategoryTheory/Monoidal/Tor.lean`).
- Record: the 9 layers of the README at the merge base keep ids and titles; Layer 10 is new; no Lean declaration changed. Fingerprints: 61 units recorded `editorial`, all through the opening material; no statement of an existing unit changed.
- Files changed outside the pull request's own folders: none.
- Dependency check: `depcheck: 159 roadmaps, 830 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bca30b5814e4`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/HochschildHomologyAndHKR/Suggested.lean`: 10 `sorry` warnings, nothing else; the file is unchanged since `d1d4e21`.
- Pull request text: title and description read against this head; each sentence on this folder agrees with it.
- Filed text: none found.

Overlap check: read DGAInfinity, DerivedModuleAlgebra, NoncommutativeGeometry; nothing of Layer 10 shared; the universal coefficient sequence and the `Tor₁` balance are the pinned Tau Ceti's, cited. One other open pull request changes this roadmap and merges cleanly with this one.

Source independence: changed passages only: 3 passages of §§10.1 and 10.3 compared with 1 source (Xiong, §3), none shared; largest share Ginz05, 47 of 136 locators; arrangement not compared again (no layer added, removed or reordered since `d1d4e21`).

Research link: Layer 10 states the Hochschild-cohomological inputs (Propositions 3.2–3.3) of Xiong (2026, arXiv preprint) on pre-Nichols algebras and generation of pointed Hopf algebras in characteristic p; Layers 1–9 rest on Hochschild–Kostant–Rosenberg (1962) and Antieau–Vezzosi (2020). Rests on the README's sources and the preprint, read.

Scope: mainstream mathematics — Layers 1–9: Hochschild–Kostant–Rosenberg, Trans. AMS 102 (1962). Layer 10: Xiong, arXiv:2610.25242v1, unpublished, counted with refereed literature it cites for the same notions: Weibel, Cambridge University Press 1994 (Theorem 3.6.1); Mastnak–Witherspoon, J. Pure Appl. Algebra 213 (2009). Venues read in the preprint's bibliography; no author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Mastnak–Witherspoon (2009), §4.1, which the preprint cites beside its Proposition 3.2: not opened; the statement of §10.3 was recomputed instead.

## Source issues

- none

## For the human reviewers

- Scope: Layer 10 has one source, a single-author arXiv preprint (arXiv:2610.25242v1, 2026), not yet refereed; its Propositions 3.2–3.3 are standard homological algebra, rederived here, but the layer exists for that preprint's programme.
