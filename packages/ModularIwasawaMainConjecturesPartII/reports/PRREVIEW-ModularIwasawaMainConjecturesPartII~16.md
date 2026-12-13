# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, in the supplier contracts, cites AutomorphicGaloisRepresentationsPartII §AG2.0.4 in place of the whole layer AG2.0; that section is on main and states the `l`-adic character of an algebraic Hecke character with the geometric Frobenius normalization and the Hodge–Tate numbers that §7.2 uses. The supplier sections this roadmap cites in the five folders this pull request also edits keep their ids and titles, and the dependency check and the elaboration are clean. Accepted with no finding and no small correction; two format notes on untouched text, neither blocking, and nothing is left for a human to decide.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract now places in §AG2.0.4

The *Needs:* of §7.2 (line 583) and the Layer 7 Dependencies (line 685) say "AutomorphicGaloisRepresentationsPartII AG2.0", so §7.2 reads as waiting on every section of that layer, while the supplier contract (line 886) now says §AG2.0.4 is the part used. Writing "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would bring them into line with the contract.

## N02 — Untouched text: in the contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 886 the bare §§7.1–7.2 are this roadmap's §7.1 (the weight dictionary) and §7.2 (the de Rham normalization), but directly after "AutomorphicGaloisRepresentations §3.15" they read as that supplier's §§7.1–7.2, which are the compatible-system carrier and purity. "§§7.1–7.2 above" would remove the ambiguity.

## Previous findings

The previous AI review of this folder (at 233ef48) had no finding and no small correction. Its two format notes on untouched text are N01 and N02 above; the folder's text is the same at this head, so both still stand and neither blocks.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| Contract, line 886 (changed): §AG2.0.4 supplies the `λ`-adic characters of algebraic Hecke characters | `K = ℚ(i)`, `ψ = ψ_E`, `E: y² = x³ − x`, `𝔭 = (2+i)`, generator `−1+2i ≡ 1 mod (2+2i)` since `−2+2i = i(2+2i)` | AG2.0.4 (uniformiser ↦ geometric Frobenius): `r(ψ)(Frob_𝔭^geom) = ψ(𝔭) = −1+2i` | Arithmetic normalization gives `(−1−2i)/5`; AG2.0.4's `r(‖·‖) = ε_l` (not `ε_l⁻¹`) excludes it | Agree; none |
| Same: trace and weight | 32.2.a.a at `p = 5` | Points of `E(𝔽₅)`: `x = 0,1,4` one each, `x = 2,3` two each, plus ∞: 8; `a₅ = 6 − 8 = −2` | `(−1+2i) + (−1−2i) = −2`; `|−1+2i| = √5`, so `wt = 1 = a_τ + a_τ̄ = 1 + 0` | Agree; none |
| §7.2 Check 3 (labelled degrees 0 and `r`) read through AG2.0.4's `HT_τ = {a_{ι∘τ}}` | `k = 2`; `k = 3` with `ψ_E²` | `a = (1,0)`: degrees 1, 0 (`r = 1`) | `(−1+2i)² = −3−4i`, absolute value 5, `wt = 2`, `a = (2,0)`: degrees 2, 0; equal degrees would need `a_τ = a_τ̄ = 1` | Agree; none |
| §7.1 Check at `k = 3` (cited by the changed sentence's "dictionary") | `ψ = −3−4i` at `(2+i)` | `α_unit = ψ/5` (abs 1), `α_AGR = ψ/√5` (abs √5), `α′_AGR = ψ` (abs 5) | Using `α_unit` in the supplier: abs `√5 ≠ 5` | Agree; none |
| §7.2, the consumer of the contract: Kato (15.11.1)–(15.11.2), Lemma 15.11(1), pp. 260–261 | Kato line 5572 (§15.10, printed p. 260), lines 5586–5601 (Lemma 15.11, printed pp. 260–261) | `ψ_E(𝔭) = −1+2i ≠ ψ_E(𝔭̄) = −1−2i`: `ψ ≠ ψ^c`, induction irreducible | Automorphism is a scalar `c` acting by `c` on the de Rham line; fixing the line gives `c = 1`, else `L_λ×` ambiguity | Agree; none |
| Supplier ids cited here, in the five folders this pull request also edits | AGR §§1.5, 3.15, 7.1–7.3; APLF2 §§3.3, 3.4, 8.5; CMER §4.2; PS.5.2, PS.6.5; EllipticCurves Layer 1 | 12 headings at the head | The same 12 headings, same titles, at the merge base | Resolve; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, line 886 (changed) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main; this pull request does not change that folder | yes | `r_{l,ι}(χ)` for algebraic `χ` over any number field, geometric Artin normalization, Hodge–Tate numbers, weight |
| Supplier contracts, line 886 | AutomorphicGaloisRepresentations §3.15 | yes | yes | the CM predicate and its induction |
| Supplier contracts, line 886 | AutomorphicGaloisRepresentations §1.5 | yes | yes | rank-two newform realisation |
| Supplier contracts, line 886 | AutomorphicGaloisRepresentations §7.3 | yes | yes | the fixed-eigenform compatible family |
| §7.2 *Needs* (affected) | AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | a layer citation, which covers §AG2.0.4 (N01) |

- Source locators checked against the text: 2 (Kato §15.10, p. 260; Lemma 15.11(1) with (15.11.1)–(15.11.2), pp. 260–261, page numbers read from the running heads). The seeded sample lies in text the change does not affect; of it, §7.2 was read as the consumer of the changed contract.
- Record: 9 layers and all 101 headings of the README at the merge base are present at the head; the change rewrites one citation and removes nothing.
- Cross-roadmap citations resolved: the 5 rows above, plus the 12 supplier ids in the folders this pull request also edits.
- Dependency check: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. The file is unchanged since the merge base and has no declarations, so no signature comparison or one-tactic probe applies. The pinned Tau Ceti has no Galois character of an algebraic Hecke character (the name `AlgHeckeChar` occurs only in a docstring of `TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/ConjugateNorm.lean`), so the module docstring's list of missing carriers stands.
- Automatic checks: all passed (the one note, the bare `import Mathlib`, is never a finding).
- Changes outside the folder: 87 READMEs, all in roadmap folders this pull request owns; no family index and no other file.
- Pull request text: "Citations elsewhere that name a single section's title or object now name that section … the rest stay layer citations" describes this folder's change (line 886 names the object; lines 583 and 685 name none). The other open pull request that changes this folder (#5417) merges cleanly with this one.

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues. The object the change touches, the `λ`-adic character of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 on main; none of the three owns it (NonordinaryCMSpecialValues §2.4 owns Kato's realisation `V_{L_λ}(ψ)` with its de Rham line, which this roadmap cites separately).

Source independence: changed passages only; 1 passage compared (the changed contract sentence, which cites no source) with 1 source (Kato §§15.10–15.11), none shared; largest share Kato; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is the CM case of Kato's main conjecture as used by Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2008) and Rubin (1991); Layer 5 serves Castella–Grossi–Lee–Skinner (2020). Rests on the README's summary and references, with Kato §15 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
