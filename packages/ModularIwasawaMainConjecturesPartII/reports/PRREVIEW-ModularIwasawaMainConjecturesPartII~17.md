# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 96 lines changed since `e08abbd`. All of them arrive with the merge of `main` into the branch: at this head the folder differs from `main` in the same one sentence the previous review read (the supplier contract citing AutomorphicGaloisRepresentationsPartII §AG2.0.4). The merged text moves the CM module structure into §7.8, adds §8.7a and repoints the theta unit and the rational bound to KatoEulerSystems §§0.0 and 7.2; every section it cites exists and states what is used, the reworked route of §7.8 was recomputed, and the dependency check and the elaboration are clean. Accepted with no finding; one small correction and two format notes, all on text this pull request does not change, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: §8.7a and KatoEulerSystems §§7.3 and 7.9 each rest on the other

A reader who follows the *Needs:* lines sees one direction only: §8.7a (line 799) needs KatoEulerSystems §§7.2, 7.3a and 7.9. But KatoEulerSystems §7.3 (its last sentence on finite generation "with or without complex multiplication") and §7.9 ("the unconditional CM instance of the signature uses the inputs from ModularIwasawaMainConjecturesPartII §8.7a") complete their theorems for every elliptic curve over `ℚ` only with §8.7a. There is no logical circle: the CM statements of KatoEulerSystems §§4.4, 7.2, 7.3a and 7.9 assume the degree-two vanishing and the elliptic-unit bound, and §8.7a discharges exactly those. The consequence is one of order: the all-curves statements of the supplier cannot be closed before this roadmap, and no dependency line records it, since the *Needs:* lines of KatoEulerSystems §§7.3 and 7.9 do not name this roadmap.

This text is `main`'s in both folders and this pull request changes neither passage. The smallest repair would be a sentence in §8.7a saying that the CM instances of the all-curves statements of KatoEulerSystems §§7.3 and 7.9 are proved here, as §8.7a's own conclusions, so that the supplier's sections read as conditional for CM curves and this section as their owner.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract places in §AG2.0.4

The *Needs:* of §7.2 (line 583) and the Layer 7 Dependencies (line 700) say "AutomorphicGaloisRepresentationsPartII AG2.0", while the supplier contract (line 935) says §AG2.0.4 is the part used. "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would agree with the contract.

## N02 — Untouched text: in the contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 935 the bare §§7.1–7.2 are this roadmap's sections, but directly after "AutomorphicGaloisRepresentations §3.15" they read as that supplier's §§7.1–7.2, which are the compatible-system carrier and purity. "§§7.1–7.2 above" would remove the ambiguity.

## Previous findings

The previous AI review of this folder (at `e08abbd`) had no finding and no small correction, so there is no R-item to account for. Its two format notes on untouched text are N01 and N02 above; the passages are the same at this head (lines 583, 700 and 935), so both still stand and neither blocks.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §7.8 (changed route): `w` is a basis of `H¹_q`, `H²_q = 0`, cyclotomic `H²` vanishes at height zero | `A` a DVR with uniformiser `a`, `H¹_q ≅ A`, `w = u·a^m` | `m = 0`: `length(H¹_q/Aw) = 0`, so §6.1 gives `H²_q = 0`; §7.5(2): `H²(T̃)_𝔭 = H²_q/a = 0`; §7.5(3): `H¹(T̃)_𝔭 ≅ A/a`, spanned by `w̄` | `m = 1`: image of `w` in `H¹_q/a` is 0, length 1, `H²_q` of length ≤ 1 allowed; excluded by the nonzero twisted values | Agree; none |
| §7.8 (new clause): rational cyclotomic `H¹` of rank one, via KatoEulerSystems §4.4 | two-dimensional odd representation; `p = 2`, `Λ_ℚ` with two components | Euler characteristic: `rank H¹ − rank H² = 2 − 1 = 1`; with `H²` torsion, rank 1 on each component | Zero module: torsion `H²` with `H¹ = 0` has rank 0, excluded by the rank formula (Check of §4.4 there) | Agree; none |
| §7.8 against Kato 15.15 | Kato line 5738–5753, printed p. 265 (page 266 begins after line 5774) | Kato: height-zero `𝔭`, `q` of height one, image of `z_{p∞f} ⊗ V(−1)` nonzero, free rank one, then `H²_q = 0` and descent by 15.13/15.14 | README: same steps, with §6.1 in place of Rubin's Theorem 15.2 | Agree; none |
| §7.8 Check, contained case | 32.2.a.a, `p = 2`, `K = ℚ(i)` | `Gal(ℚ(μ_{2^∞})/ℚ(i)) = {c ∈ ℤ₂^× : c ≡ 1 mod 4} = 1 + 4ℤ₂ ≅ ℤ₂` | Full `ℤ₂^× = {±1} × (1+4ℤ₂)` would give a non-domain `O[±1][[T]]` | Agree; none |
| §2.1 *Needs* (changed): theta unit from KatoEulerSystems §0.0 | `c = 5` | Divisor `c²[0] − [c]⁎[0]`: degree `25 − 25 = 0`; order at 0 is `25 − 1 = 24` | §2.1 Check: leading coefficient `+24/z`; supplier Check: order `c² − 1` at zero | Agree; none |
| §8.7a (new): Kato Theorems 14.2, 14.4, 14.5(1)–(2), Corollary 14.3, §14.13 for CM forms | Kato lines 4590, 4609, 4630, 4638, 4850–4853, 5757 | 14.13 proves 14.5(1)(2) and finiteness from 12.5(3), CM case of 12.5(3) deferred to §15 | Part (3) of 14.5 needs 12.5(4), which Kato says does not exist with CM; §8.7a claims (1)–(2) only | Agree; none |
| §8.7a, ordinary clause: Kato Theorem 17.4 and 17.13 | Kato lines 6301–6331 | 17.13 proves 17.4 from the cohomological bound through (17.13.1)–(17.13.4) | The integral clause there needs `p ≠ 2` and (12.5.2); §8.7a claims torsion and the rational bound only | Agree; none |
| §7.9 (changed citation): non-CM bound is KatoEulerSystems §7.2 | §7.2 there, lengths `(2,1,1)` and `(2,1,0)` | `2 ≤ 1 + 1` holds | `2 ≤ 1 + 0` fails | Agree; none |

The rows of the previous review for untouched statements stand as in that review, of `e08abbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 *Needs*, Layer 2 Dependencies, scope bullet, contract | KatoEulerSystems §0.0 | yes, on main | yes | normalized theta unit for `c` prime to 6: divisor, distribution, isogeny norm, Tate expansion (Kato Proposition 1.3) |
| §2.1 *Needs*, Layer 2 Dependencies, contract | AutomorphicPadicLFunctionsPartII §§3.3–3.4 | yes, at this head (untouched by this pull request; earlier in the merge order) | yes | §3.3 defines `K^ν(H, z, w, s, Λ)`; §3.4 gives continuation, regular at 0 and at `d` for `ν ≠ 0`. With `d = 1`, `w = 0`, `ν = k`: `u^{−k}|u|^{−s} = conj(u)^k·|u|^{−2(k + s/2)}`, so `E(k, τ, z, s)` is `K^k` at `k + s/2`; `k = 1` lands on `s' = 1 = d` with `ν ≠ 0` (regular); `k = 0`, `z ∉ Λ` gives `K⁰(0) = 0`, so the limit `s⁻¹E(0, τ, z, s)` exists |
| §7.8 | KatoEulerSystems §4.4 | yes | yes | CM branch assumes generic vanishing of `H²(T)[1/p]` on each component, then gives torsion-freeness and rational rank one |
| §7.8 | KatoEulerSystems §4.2 | yes | yes | infinitely many nonzero twisted critical values on each component |
| §7.8 | NonordinaryCMSpecialValues §2.6 | yes | yes | Kato's reciprocity law for elliptic units |
| §7.9 | KatoEulerSystems §7.2 | yes | yes | rational bound at height-one primes not containing `p`; CM branch conditional |
| §8.4 | KatoEulerSystems §§4.2, 5.1, 5.3 | yes | yes | §5.1 builds the zeta morphism on §4.4 "with its degree-two hypothesis for CM forms" |
| §8.6 | KatoEulerSystems §5.1; ModularIwasawaMainConjectures §§0.1, 0.6, 0.7; PadicMeasuresIwasawaAlgebras §4.6 | yes | yes | unchanged apart from dropping §4.4, now §7.8 |
| §8.7a | KatoEulerSystems §§7.2, 7.3a, 7.9 | yes | yes | each has a CM clause assuming the degree-two vanishing and the elliptic-unit bound with its span comparison (C01) |
| §8.7a | ModularIwasawaMainConjectures §0.3 (and §3.9 in prose) | yes | yes | §0.3(2) assumes the CM bound and module structure; §3.9 assumes the inputs of §0.3(2) for CM curves |
| Downstream consumers | EllipticCurveModularityPartII §6.0e | yes | yes | its *Needs:* names §8.7a for the CM case |

- Source locators checked against the text: 7 in Kato (15.15 and Proposition 15.17, p. 265; Theorems 14.2, 14.4, 14.5, Corollary 14.3; 14.13; 17.13 for Theorem 17.4; Proposition 1.3). Of the seeded sample only §2.1 lies in a changed passage (its *Needs:* line); its statement and locator are unchanged.
- Cross-roadmap citations resolved: the 10 rows above, at this head, which for these suppliers is `main`'s text (the pull request changes one line of EllipticCurveModularityPartII and none of KatoEulerSystems, ModularIwasawaMainConjectures or NonordinaryCMSpecialValues).
- Record: no heading of the README at the merge base is removed; the merged text adds §8.7a and removes the contract subsection "From PadicFamilies", whose two citations are now KatoEulerSystems §§0.0 and 7.2. No layer is added, removed or reordered.
- Dependency check: `depcheck: 24 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. The file has no declarations; its only change is two docstring lines, which agree with §7.8 as it now reads. No signature comparison or one-tactic probe applies.
- Automatic checks: all passed (the one note, the bare `import Mathlib`, is never a finding).
- Pull request text: the folder's change against `main` is still the one contract sentence, which the description's sentence on citations that "now name that section" covers; nothing in the title or description is contradicted by this head. The other open pull request that changes this folder (#5417) merges cleanly with this one.
- The pull request's live head when this report was written was `ae29819`, later than the head reviewed here.

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues. With KatoEulerSystems the rational CM module structure and the CM cohomological bound are shared by design: it states them conditionally (§§4.4, 7.2, 7.3a, 7.9) and this roadmap owns the unconditional CM statements (§§7.8, 7.9, 8.7a); see C01 for the order. Nothing shared with the other two.

Source independence: changed passages only; 4 passages compared (the routes of §7.8 and §8.7a, the scope bullet and the contract paragraph for KatoEulerSystems) with 1 source (Kato §§14.13, 15.15–15.17, 17.13), none shared; largest share Kato; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is the CM case of Kato's main conjecture as used by Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2008) and Rubin (1991); Layer 5 serves Castella–Grossi–Lee–Skinner (2020). Rests on the README's summary and references, with Kato §§14–15 read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
