# Review of LocalGaloisDeformationRings (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `d2ef351`. I checked the added §1.26 (its statement, the descent that removes Böckle–Iyengar–Paškūnas's standing hypotheses, its three Checks, its needs line and its source line) against BIP23 arXiv v2 at every cited locator and against §§1.1, 1.12, 1.16, 1.19 and 1.24 of this README, and the added consumer sentence against CompletedCohomologyAndLocalGlobalCompatibilityPartII at this head. The previous review's finding, small correction and format note are all repaired. No finding remains: accepted, with one small correction and one format note, neither blocking. Nothing is left for the human reviewers.

## C01 — The hypothesis on `E` in §1.26, read literally, is empty

An implementer who formalises the hypothesis as written gets a condition that every `E` satisfies, and then statement (3) is false. Line 1692 says: "Assume that `E` contains the values of every character `χ:μ→𝒪^×`". A character into `𝒪^×` has its values in `E` by definition. For `p` odd, `K=ℚ_p(ζ_p)`, `d=1` and `E=ℚ_p`, the only such character of `μ=μ_p` is the trivial one, while `R□[1/p]≅(ℚ_p×ℚ_p(ζ_p))[[X₁,…,X_p]]` has two factors; the section's own second Check computes this and calls the hypothesis needed, so the intended meaning is not in doubt. The sentence would say it as: "Assume that `E` contains the `|μ|`-th roots of unity, so that every character of `μ` with values in an algebraic closure of `E` has values in `𝒪^×`".

## N01 — Another open pull request adds a different §SR.5.4 to SmoothRepresentationsOfLocalGroups

This pull request's §SR.5.4 of SmoothRepresentationsOfLocalGroups, cited by the same consumer that cites §1.26, shares its id with the §SR.5.4 "Unitary principal series of GL_k" that #4856 adds there. The second to merge renumbers its addition and its citations. Nothing in LocalGaloisDeformationRings changes.

## Verified sound

**Previous review (at beb795b).**

- R01 (P2), §1.26 dropped BIP's standing hypotheses without the descent: repaired. Line 1694 now reads "Böckle–Iyengar–Paškūnas assume throughout that `K` has `[K:ℚ_p]` distinct `ℚ_p`-embeddings into `E` and that every irreducible subquotient of `ρ̄` is absolutely irreducible (their §1.4)", and line 1696 gives the descent from a finite `E′/E`; §1.16 is in the needs line.
- C01, description silent on §1.26: repaired. The table of new units has the row `LocalGaloisDeformationRings | §1.26 | CompletedCohomologyAndLocalGlobalCompatibilityPartII`, the count is "31 new units in 15 supplier roadmaps" (the table's rows sum to 31 in 15), and the description says that the consumer "keeps no declaration".
- N01, no page numbers: repaired. Line 1706 gives arXiv v2 pp. 8, 28, 44–45 and 52–53.

**Adversarial table.**

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.26(1): `R□` complete intersection, `𝒪`-flat, relative dimension `d²+d²[K:ℚ_p]` | `d=1`, `K=ℚ_p`, `p` odd; `d=1`, `K=ℚ_2`; general `d` via 1.16 | `𝒪[[X,Y]]`: 2 = 1+1; `ℤ_2[[T,X,Y]]/(T²−1)`: one relation, relative dimension 2; `r−s=d²(1+f)` | holds |
| Descent of (1) | `E′/E` ramified of degree `e` | `(R□⊗𝒪′)/ϖ′=(R□/ϖ)⊗_k k′`, finite free over `R□/ϖ`: equal dimension `r−s`; `s+1` elements cut `r+1` down to `r−s` | regular sequence; holds |
| §1.26(2): `R^{□,χ}` nonzero `𝒪`-flat normal domain, geometrically integral | `d=1`; `K=ℚ_3(√2)`, `E=ℚ_3` (BIP §1.4 fails, `μ` trivial) | `𝒪[[X₁,…,X_{f+1}]]`; over `E′=ℚ_9` BIP applies, `R⊂R⊗ℤ_9` free of rank 2, normal by faithfully flat descent | holds |
| Geometric integrality by descent | `E″` not containing `E′` | `R^χ⊗𝒪″⊂R^χ⊗𝒪‴` (free over `𝒪″`), `E‴⊇E′E″`; domain by Cor. 4.19 over `𝒪‴` | holds |
| §1.26(3): `R□[1/p]=∏_χR^{□,χ}[1/p]`, minimal primes the χ-kernels | `p=2`, `K=ℚ_2`, `d=1` | `ℚ_2[T]/(T²−1)=ℚ_2×ℚ_2`; primes `(T−1)≠(T+1)`; flatness puts no minimal prime over `ϖ` | holds |
| §1.26(4): reduced, `R□[1/p]` normal | same; wrong model `𝒪[[x]]/(x²,ϖx)` | `ℤ_2[T]/(T²−1)⊂ℤ_2²`; the wrong model has generic fibre `E` and nilpotent `x`: flatness is used | holds |
| Hypothesis on `E` as worded | `E=ℚ_p`, `K=ℚ_p(ζ_p)` | characters `μ_p→ℤ_p^×`: 1; factors of `ℚ_p[μ_p]`: 2 | C01 |
| Check 1 (`d=1`) | general `K` | `1+f=d²+d²f` at `d=1`; `|μ|` characters, `|μ|` minimal primes | true |
| Check 2 | `p=3` | `ℚ_3[μ_3]=ℚ_3×ℚ_3(ζ_3)`: 2 primes, not 3; `[K:ℚ_3]+1=3` variables; `ℤ_3[ζ_3]⊗ℤ_3[ζ_3]`: `p−1=2` minimal primes | true |
| Check 3 (`p=2`) | direct | `T²−1≡(T+1)²` mod 2: one closed point, two minimal primes, so not a product | true |
| Added consumer sentence (line 4061) | consumer README at this head | §1.26 cited in §2.1 (ll. 99, 108), §4.1 (ll. 277, 286), §4.2 (l. 300), §5.2 (ll. 333, 343) | true |
| Headlines of `Suggested.lean` (unchanged): `oddRealRing_geometry` | `M=(a,b;c,−a)` | `M²=(a²+bc)I`, `det M=−(a²+bc)` | consistent; file untouched |

**Citations of the changed text.** §1.26 cites no other roadmap; its internal citations and the added list line:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.26 | §1.1 | yes | yes: the framed ring `R□` | |
| §1.26 | §1.12 | yes | yes: `R□_{𝒪′,ρ̄′}≅R□⊗̂_𝒪𝒪′`, universal lift by scalar extension | the `χ`-quotient follows by base change of `𝒪[μ]→𝒪` |
| §1.26 | §1.16 | yes | yes: `R□=Λ[[X₁,…,X_r]]/(f₁,…,f_s)`, `r−s=d²(1+f)` | `𝒪` is one of the `Λ` of §1.15 |
| §1.26 | §1.19 | yes | yes: `R□≅𝒪[μ][[X₁,…,X_{[K:ℚ_p]+1}]]` for `d=1` | Checks only |
| §1.26 | §1.24 | yes | yes: `R^{□,χ}` fixes `det` on `μ` | |
| line 4061 | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§2.1, 4.1–4.2, 5.2 | yes, at this head | yes: each cites §1.26 for equidimensionality, the product and the normal domains | consumer later in the merge order |

- Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §§4.1 and 5.2, 5 clauses: `R` equidimensional → §1.26(1); `R[1/p]=∏R^{□,χ}[1/p]` → (3); each `R^{□,χ}` an `𝒪`-flat normal domain → (2); `R□` `𝒪`-torsion-free and reduced → (1), (4); `L` contains the `χ`-values → that roadmap's Conventions.
- Source locators checked against the text, 7: BIP23 §1.4 (printed p. 8, line 364); Cor. 3.38 and proof (p. 28, lines 1445–1465); Cor. 4.19 (p. 44, line 2251); Cor. 4.21 and proof (pp. 44–45, lines 2266–2279: torsion-freeness, nonzero special fibres, (29)); Cor. 4.22 (p. 45, line 2280); proof of Lemma 6.3 (pp. 52–53, lines 2668–2673); Stacks tag 033G (Lemma 10.164.3, normality descends along faithfully flat maps). §1.4 and the Stacks tag are new locators; both were read.
- Seeded sample: none of its fifteen targets lies in or is affected by the changed passages.
- Duplication: no roadmap on main or at an open head states the components of the framed ring at `p` (searched for BIP's Corollary 3.38 and for `d²+d²[`); only the consumer mentions it, as a citation. The pinned Tau Ceti `RingTheory/Deformation` has no local Galois complete-intersection statement; Mathlib has no Galois deformation rings.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, GlobalGaloisDeformations, CompletedCohomologyAndLocalGlobalCompatibility, GL2ModularityLifting, PotentialModularityAndCompatibleSystems, PadicLocalLanglandsForGL2Qp; nothing shared. #5289 adds 55 lines to this README (Layers 6 and 8, consumers, references), no §1.26, and a trial merge of the two heads is clean in this file.
- Record: the diff removes no line but the grown consumer line; no layer, heading or item of the README at `d2ef351` is removed or retitled; §1.26 follows §1.25 and precedes the layer's Examples; no record line, no gap, no hidden text in the added lines.
- Dependency check: `depcheck: 28 roadmaps, 135 edges, 0 problem(s)`.
- Automatic checks: all passed. `lake env lean` on the unchanged `Suggested.lean`: exit 0, three `sorry` warnings only. Description read against the head: the row for §1.26 and the unit counts agree with it.

Source independence: changed passages only; 6 passages (statement, source paragraph, descent paragraph, three Checks) compared with 2 sources (BIP23, Stacks). Shared wording is only the forced "local complete intersection, flat over 𝒪 of relative dimension d²+d²[K:ℚ_p]" and "reduced … normal" of BIP Theorem 1.1 and Corollary 1.3; the descent paragraph is the roadmap's own. Largest share BIP23, 6 of 7 locators in the change; contents not compared, since no layer is added, removed or reordered.

Research link: §1.26 is Böckle–Iyengar–Paškūnas's theorem (Forum Math. Pi, 2023) that framed local deformation rings at `p` are complete intersections whose components are indexed by characters of `μ_{p∞}(K)`; CompletedCohomologyAndLocalGlobalCompatibilityPartII uses it for density of crystalline points and faithfulness of patched modules. Rests on §1.26, BIP23 §1 and that roadmap's §§4.1–5.2.

## Not verifiable

- BIP23 corrigendum (Forum Math. Pi 12 (2024), e5): only arXiv v2 is readable through the sources service, so whether it touches Corollaries 3.38, 4.19 or 4.21–4.22 was not checked.

## Source issues

- none

## For the human reviewers

- none
