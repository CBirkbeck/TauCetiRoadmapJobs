# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence of the supplier contracts now cites AutomorphicGaloisRepresentationsPartII §AG2.0.4 instead of the whole layer AG2.0. That section exists on main and states the `ℓ`-adic character of an algebraic Hecke character, with the geometric Frobenius normalization and the Hodge–Tate numbers that §7.2 uses. The twelve sections this roadmap cites in the five suppliers this pull request also edits keep their ids and subjects, and the dependency check and the elaboration are clean. Accepted with no finding and no small correction. There are two format notes on untouched text, neither blocking, and nothing is left for a human to decide.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract now places in §AG2.0.4

The *Needs:* of §7.2 (line 583) and the Layer 7 Dependencies (line 685) both say "AutomorphicGaloisRepresentationsPartII AG2.0". That makes §7.2 wait on all fifteen sections of the layer, including the good-place attachment and Hecke-eigensystem sections, which it does not use. The supplier contract (line 886) now says that §AG2.0.4 is the only part used. Writing "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would bring them into line with the contract.

## N02 — Untouched text: in the same contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 886 the bare §§7.1–7.2 mean this roadmap's §7.1 (the weight dictionary) and §7.2 (the de Rham normalization). Coming right after "AutomorphicGaloisRepresentations §3.15", though, they read as that supplier's §§7.1–7.2, which are the compatible-system carrier and purity. Adding "above", or writing "this roadmap's §§7.1–7.2", would make the reference unambiguous.

## Previous findings

The previous AI review of this folder covered the other open pull request that changes it (#5337, at 1edf8c5). Its only remark was a format note on a sentence of §8.7a. §8.7a is that pull request's addition and is not in this head, so the note does not apply here. The two other open pull requests that change this folder (#5337, #5417) merge cleanly with this one.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| Contract, line 886 (changed): §AG2.0.4 supplies the `λ`-adic characters of algebraic Hecke characters | `K = ℚ(i)`, `ψ = ψ_E`, `E: y² = x³ − x`, `𝔭 = (2+i)`, primary generator `−1+2i` | AG2.0.4 (uniformiser ↦ geometric Frobenius): `r(ψ)(Frob_𝔭^geom) = ψ(𝔭) = −1+2i` | NonordinaryCMSpecialValues §2.4: Artin symbol acts by `ψ(𝔭)⁻¹ = (−1−2i)/5`, so geometric Frobenius gives `−1+2i`. The arithmetic normalization gives the inverse; `r(‖·‖) = ε_l` excludes it | Agree; none |
| Same: trace and weight | 32.2.a.a at `p = 5` | `#E(𝔽₅) = 8`, `a₅ = −2 = (−1+2i) + (−1−2i)`; AGR §3.15 Check gives `−1±2i` too | `|ψ(𝔭)| = √5 = ‖ϖ‖^{−wt/2}` with `‖ϖ‖ = 1/5`, so `wt = 1 = a_τ + a_τ̄ = 1 + 0` | Agree; none |
| §7.2 Check 3 (labelled degrees 0 and `r`) read through AG2.0.4's `HT_τ = {a_{ι∘τ}}` | `k = 2`, `ψ_∞(z) = z^{−1}`; `k = 3`, `ψ_E²` | `a = (1, 0)`: degrees 1 and 0, i.e. `r` and 0 with `r = 1` | `a = (2, 0)`: degrees 2 and 0, `wt = 2` (`|ψ_E²(𝔭)| = 5`). Equal degrees need `a_τ = a_τ̄`, impossible for type `(1−k, 0)` with `k ≥ 2` | Agree; none |
| `L_λ`-values of the AG2.0.4 character | `L = K(ψ(K̂×)) ⊇ K`; `ψ_E`: `L = ℚ(i)`, `ℓ = 5` split | AG2.0.4's explicit formula: values in `ι⁻¹(L)` times `ι⁻¹τ(K ⊗ ℚ₅)`, inside `L_λ = ℚ₅` | If `K ⊄ L`, the `x_l` factor could leave `L_λ`; Kato §15.10 takes `L ⊇ K` | Agree; none |
| §7.2, the consumer of the contract: Kato (15.11.1)–(15.11.2), Lemma 15.11(1), pp. 260–261 | Kato line 5572 (§15.10, type `(1−k, 0)`, p. 260); lines 5586–5601 (Lemma 15.11 straddles pp. 260–261) | `ψ_E(𝔭) = −1+2i ≠ ψ_E(𝔭̄) = −1−2i`, so `ψ ≠ ψ^c` and the induction is irreducible | An automorphism is a scalar `c`; fixing the de Rham line forces `c = 1`, and without it `c` is ambiguous up to `L_λ×` | Agree; none |
| Supplier ids cited here, in the five folders this pull request also edits | AGR §§1.5, 3.15, 7.1–7.3; APLF2 §§3.3, 3.4, 8.5; CMER §4.2; PS.5.2, PS.6.5; EllipticCurves Layer 1 | 12 ids, each heading at the head with main's title | Those diffs only rewrite citations (AG2.P → §AG2.P.2/§AG2.P.4, AG2.0 → §AG2.0.4, EllipticCurves "Layer 3" → "§3.4") | Resolve; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contracts, line 886 (changed) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main; this pull request leaves that folder unchanged | yes | `r_{l,ι}(χ)` for algebraic `χ` over any number field, geometric Artin normalization, HT numbers, weight; the `L_λ`-values follow from its formula, and `V_{L_λ}(ψ)` itself comes from NonordinaryCMSpecialValues §2.4 |
| Supplier contracts, line 886 | AutomorphicGaloisRepresentations §3.15 | yes | yes | CM predicate, `α′ = α|·|^{−1/2}`, its `λ`-adic induction |
| Supplier contracts, line 886 | AutomorphicGaloisRepresentations §1.5 | yes | yes | rank-two newform realisation with its good polynomial |
| Supplier contracts, line 886 | AutomorphicGaloisRepresentations §7.3 | yes | yes | fixed-eigenform compatible family with good polynomials `P_v` |
| §7.2 *Needs* (affected) | AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | a layer citation, so it covers §AG2.0.4 (N01) |

- Source locators checked against the text: 3 (Kato §15.10, p. 260; Lemma 15.11(1) with (15.11.1)–(15.11.2), pp. 260–261; (15.12.1), p. 263, of §7.3, adjacent). The seeded sample lies in text the change does not affect: §7.1 and §7.3 were read alongside §7.2 and their Kato locators agree.
- Record: 9 layers and every heading at the merge base are present at the head; the change rewrites one citation and removes nothing.
- Cross-roadmap citations resolved: the 5 rows above, plus the 12 supplier ids in the folders this pull request also edits.
- Dependency check: `depcheck: 35 roadmaps, 162 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output and exit 0. The file is unchanged since the merge base and has no declarations, so no signature comparison or one-tactic probe applies. The pinned Tau Ceti has no `AlgHeckeChar` Galois character, so the module docstring's list of missing carriers still holds.
- Automatic checks: all passed (the only note was the bare `import Mathlib`, which is never a finding).
- Changes outside the folder: 87 READMEs in total, all in roadmap folders this pull request owns; no family index or other file changes.
- Pull request text: "Citations elsewhere that name a single section's title or object now name that section; the rest stay layer citations" describes this folder's change exactly (line 886 names the object; lines 583 and 685 do not).

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues. The object the change touches, the `λ`-adic character of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 on main. None of the three owns it: NonordinaryCMSpecialValues §2.4 owns the geometric realization `V_{L_λ}(ψ)`, a different object that this roadmap cites separately.

Source independence: changed passages only; 1 passage compared (the changed contract sentence, which cites no source) with 1 source (Kato §§15.10–15.11), none shared; largest share Kato, about 64 of about 137 locator mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is Theorem 2.6 of Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2011) and Rubin (1991); Layer 5 supplies Castella–Grossi–Lee–Skinner (2022). This rests on the README's summary and references, with Kato §15 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
