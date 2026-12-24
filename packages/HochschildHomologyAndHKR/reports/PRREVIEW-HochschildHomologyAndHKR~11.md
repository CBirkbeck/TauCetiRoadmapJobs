# Review of HochschildHomologyAndHKR (pull request #6841 at d1d4e21)

**Verdict:** accepted

**Summary.** An incremental re-review of the 105 lines changed in Layer 10 and its bookkeeping: the one finding of the previous review is repaired, since §10.1 now takes the universal coefficient sequence from Tau Ceti's Künneth sequence and keeps only the adapters the library lacks, and the mathematics of §§10.1–10.3 and of the two new Checks is correct. No finding remains; there are three small corrections and three format notes, none blocking. One point of scope is left to the human reviewers: Layer 10 serves a single unrefereed preprint.

## C01 — The library's naturality statement is for chain complexes, so the naturality of the cochain sequence of §10.1 is one more adapter, not a citation

The supplier contracts say that `CochainComplex.homologyKunnethShortComplex_shortExact` and `HomologicalComplex.homologyToTor_naturality` "give exactness and naturality" (under "From Tau Ceti"), and §10.1 lists the same two names. The second is stated for `ChainComplex (ModuleCat R) I` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`); `CochainComplex.homologyToTor` is defined from it through the regrading isomorphisms (`…/Kunneth/Sequence/Cochain.lean`), and that file states no naturality of the cochain map in `K` or `L`. An implementer who looks for the cochain statement finds none, and §10.1 uses it twice (naturality in `C`, and `k`-linearity by naturality in the coefficient module). Say that naturality of the cochain sequence is obtained from the chain statement by naturality of the regrading isomorphisms, beside the `ℕ`-reindexing the section already lists as its own work.

## C02 — The description does not say that this roadmap is on `main` and gains a new layer

The description's sentence on this folder ("HochschildHomologyAndHKR Layer 10 uses the native cochain Künneth sequence …") agrees with the head, but nothing says that the pull request revises a roadmap `main` has by adding Layer 10 (§§10.1–10.3), with no existing section renumbered and `Suggested.lean` untouched. Also "The repair touches three roadmap folders": against `main` the pull request changes two (ArithmeticNicholsRigidity and this one); `RepresentationTheory/CharacterTheory` is as on `main`. One sentence would do: "HochschildHomologyAndHKR, on main, gains Layer 10 (§§10.1–10.3); no existing section is renumbered and CharacterTheory is unchanged."

## C03 — Proposition 3.2 of the cited preprint is stated for Nichols algebras; §10.3 states it for every `T(V)/J`

§10.3 gives "(Xiong, Proposition 3.2)" for `HH²(B,k)_n ≅ (J/(T₊J+JT₊))_n*` with `B = T(V)/J` any connected graded quotient with `J` in degrees at least two. The proposition is stated for `B = B(V)`; its proof uses only that `J` starts in degree two, so the general statement is true (recomputed below), but a reader who opens the locator finds a narrower statement. "by the proof of Xiong, Proposition 3.2" would be exact.

## N01 — `k` is a Dedekind domain in §10.2 and a field over the residue field in §10.1, which §10.2 then applies

§10.2 follows the Conventions (`A` the algebra, `k` the base), and then says "Carry §10.1 to these localisations", where §10.1 writes `k` for a field extension of `κ`. Another letter for that field in §10.1 (the Check there already uses `κ`) would remove the clash.

## N02 — §10.1 could name the library's balance of `Tor₁`

The library's third term is `Tor₁(k, Hⁿ⁺¹(C))`, derived in the second variable (`Mathlib/CategoryTheory/Monoidal/Tor.lean`), while §10.1 writes `Tor₁ᴰ(Hⁿ⁺¹(C),k)` and computes it from the free resolution of `κ`. The passage between the two is `CategoryTheory.torOneIsoTor'OneOfHasProjectiveDimensionLEOne` (`TauCeti/CategoryTheory/Monoidal/Tor/Balance.lean`); naming it in the `*Needs:*` line would save a search.

## N03 — Untouched text: three lines of `Suggested.lean` exceed 100 characters

The pull request does not touch the file.

## Previous findings

- R01 — repaired: §10.1 now reads "take the natural tensor universal coefficient sequence from Tau Ceti's cochain Künneth sequence, using a coefficient module concentrated in degree zero", for a principal ideal domain; the four declarations are in `*Needs:*` and under "From Tau Ceti". See C01 for the naturality.
- C01 — repaired: the `*Needs:*` line of §10.3 names "`CategoryTheory.Abelian.Ext` in `ModuleCat B`", and the route is written with `Ext²_B(k,k)` and `Hom_B(Z,k)`.
- C02 — repaired: the reference reads "§3, Propositions 3.2–3.3 and equation (3.5)", and §§10.1–10.3 carry these locators at the claims; all three checked against the text.
- C03 — repaired: "Layer 10 applies the tensor universal coefficient sequence to finite augmented models …" in the reading guide; Layer 10 is in the ownership list and under "From Mathlib".
- C04 — repaired: "ArithmeticNicholsRigidity consumes §§1.2, 2.2 and 10.1–10.3", which is what that roadmap's `*Needs:*` lines cite.
- C05 — repaired: the description now says "The duplicate CharacterTheory §4.8 is removed", and the head leaves that folder as on `main`.
- N01 — repaired in part: "normalised" throughout, wrapped lines, §10.2 in the Conventions' letters; the letter `k` now clashes between §10.1 and §10.2 (N01 above).
- N02 — repaired: both Checks added, and both recomputed (table below).
- N03 — not repaired: untouched file; carried as N03.

## Verified sound

| Statement | Instances | Values computed (left / right) | Result |
|---|---|---|---|
| §10.1 sequence from the Künneth sequence with `K = M[0]`, `L = C` | any module `M`; `C = (D →ϖ D)` in degrees n, n+1; `n = 0`, `n = −1` for ℕ-indexed `C` | Künneth terms: `M ⊗ Hⁿ(C)`, `Hⁿ(M ⊗ C)`, `Tor₁(M, Hⁿ⁺¹(C))`. Two-term: `0 → 0 → κ → κ → 0`. `n = −1`: `0 → 0 → 0 → Tor₁(k, H⁰) = 0` | true; `H⁰ ⊆ C⁰` torsion-free |
| §10.1 `Tor₁ᴰ(H,k) ≅ H[ϖ] ⊗_κ k` | `H = κ`, `H = D`, `H = D/ϖ²` | `κ ⊗ k = k` / `k`; `0` / `0`; `ϖD/ϖ²D ⊗ k = k` / `k` | true |
| §10.1 Check | two-term complex | `Hⁿ = 0`, `Hⁿ⁺¹ = κ`; reduced `Hⁿ = κ`; first term `0`, Tor term `κ` | true |
| §10.2 torsion-freeness of `HH²_D(A_D,D)` | `A_D = D[x]/(x²)`; non-example of the Check | `D[x]/(x²)`: `C²₂ = D(x⊗x)*`, `C¹₂ = 0`, `HH²₂ = D`, free. Non-example: `d¹(y*) = −ϖ(x⊗x)*`, `C³₂ = 0`, `HH²₂ = D/ϖ` | true; Check true |
| §10.2 finite support | `k = ℤ`, cohomology finitely generated | torsion of a finitely generated `ℤ`-module: finite, supported at finitely many primes | true |
| §10.3 `HH²(B,k)_n ≅ (J/(T₊J+JT₊))_n*` and its route | `B = k[x]/(x²)`; `J = 0`; Check `J = (x)` | `J = (x²)`: `k` in degree 2 on both sides. `J = 0`: `0`/`0`. Route: `Ext²(k,k) ≅ Ext¹(B₊,k) = coker(Hom_B(B⊗V,k) → Hom_B(Z,k))`, restriction 0 as `Z ⊆ B₊⊗V` | true |
| §10.3 Check | `V = k·x`, `J = (x)` | `J/(T₊J+JT₊) = k·x` in degree 1; `B = k`, `B₊ = 0`, normalised 2-cochains `0` | true; the assembled isomorphism fails in internal degree 1 |
| Consumer sentence | ArithmeticNicholsRigidity at this head | its `*Needs:*`: §§1.2, 2.2, 10.1–10.3, 10.1–10.2, 10.2; sentence: §§1.2, 2.2, 10.1–10.3 | agree |

The rows for the untouched statements stand as in the previous review, of `e8d403a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ArithmeticNicholsRigidity (as consumer) | yes, added by this pull request | yes | no `*Needs:*` line of §§10.1–10.3 cites another roadmap |

- Source locators checked against the text: 3 (Xiong, Proposition 3.2, Proposition 3.3, equation (3.5); arXiv v1, printed pages 11–12), which cover the two sampled targets in the changed text (§§10.1, 10.2); the other 13 sampled targets lie in untouched text.
- Library declarations opened at the pin: `CochainComplex.homologyKunnethShortComplex_shortExact` and `CochainComplex.homologyToTor` (`TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Cochain.lean`), `HomologicalComplex.homologyToTor_naturality` (`…/Sequence/Basic.lean`), `HomologicalComplex.free_cycles_of_isPrincipalIdealRing` and `HomologicalComplex.free_cokernel_iCycles_of_isPrincipalIdealRing` (`TauCeti/Algebra/Homology/PrincipalIdealRing.lean`), `CategoryTheory.torOneIsoTor'OneOfHasProjectiveDimensionLEOne` (`TauCeti/CategoryTheory/Monoidal/Tor/Balance.lean`), `CategoryTheory.Tor` (`Mathlib/CategoryTheory/Monoidal/Tor.lean`).
- Cross-roadmap citations resolved: ArithmeticNicholsRigidity (this pull request), its four `*Needs:*` lines and its supplier paragraph.
- Record: the 9 layers of the README at the merge base keep their ids and titles; Layer 10 is new; no Lean declaration changed. Fingerprints: 61 units recorded `editorial`, all through the opening material (the reading guide gained a sentence); no statement of an existing unit changed.
- Files changed outside the pull request's own folders: none.
- Dependency check: `depcheck: 118 roadmaps, 530 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against bca30b5814e4`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/HochschildHomologyAndHKR/Suggested.lean`: 10 `sorry` warnings, nothing else; the file is unchanged, so its signatures and the one-tactic probe stand.
- Filed text: none found.

Overlap check: read DGAInfinity, DerivedModuleAlgebra, NoncommutativeGeometry; nothing of Layer 10 shared (DGAInfinity Layer 11 owns quadratic and derived Koszul duality, not the degree-two duality with minimal relations); the universal coefficient sequence is the pinned Tau Ceti's, now cited. No other open pull request changes this roadmap.

Source independence: changed passages only: 3 passages of Layer 10 compared with 1 source (Xiong, §3), longest shared run 5 words, none copied; largest share Ginz05, 47 of 136 locators; arrangement not compared again (no layer added, removed or reordered since `e8d403a`).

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
