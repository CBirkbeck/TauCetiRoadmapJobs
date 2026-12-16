# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `279a23c`. The one change to the roadmap's text is a new passage in §8.7a that names the CM instances of the conclusions of KatoEulerSystems §§7.3 and 7.9 and says they are proved here; it repairs the previous small correction, each of its three statements agrees with the supplier and with Kato's Theorem 14.2, Corollary 14.3 and Theorem 14.4, and the dependency check and the elaboration are clean. Accepted with no finding; two format notes on untouched text and one question about the description, none blocking, and nothing is left for a human to decide.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract places in §AG2.0.4

The *Needs:* of §7.2 (line 583) and the Layer 7 Dependencies (line 700) say "AutomorphicGaloisRepresentationsPartII AG2.0", while the supplier contract (line 943) says §AG2.0.4 is the part used. "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would agree with the contract.

## N02 — Untouched text: in the contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 943 the bare §§7.1–7.2 are this roadmap's sections, but directly after "AutomorphicGaloisRepresentations §3.15" they read as that supplier's §§7.1–7.2. "§§7.1–7.2 above" would remove the ambiguity.

## Questions for the author

- Does the description have an entry for this roadmap that mentions the passage added to §8.7a? Its general rule is that text is "moved, not rewritten, except the *Needs:* paragraphs" unless an entry says otherwise, and the new passage of §8.7a (lines 812–820) is new prose, not a *Needs:* paragraph or a citation. The copy of the description available to this review was cut off before the end of its list of entries, and the part read has no entry for this roadmap, so this could not be settled. If there is none, one line would do: "ModularIwasawaMainConjecturesPartII: no layer is divided; §8.7a gains a passage naming the CM instances of KatoEulerSystems §§7.3 and 7.9 that it proves, and the contract cites AutomorphicGaloisRepresentationsPartII §AG2.0.4."

## Previous findings

The previous AI review of this folder (at `279a23c`) had no finding (no R-item). Its one small correction and two format notes:

- C01 — repaired: §8.7a now says "For a CM elliptic curve `E` over ℚ these are the CM instances of the conclusions that KatoEulerSystems §§7.3 and 7.9 state … They are proved here, and for CM curves those sections rest on this section."
- N01 — not repaired: lines 583 and 700 still read "AutomorphicGaloisRepresentationsPartII AG2.0"; written again above as N01.
- N02 — not repaired: line 943 still reads "the weight and dual dictionary of §§7.1–7.2"; written again above as N02.

## Verified sound

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| §8.7a (new): `E(ℚ_∞)` and `⋃_n E(ℚ(ζ_(m^n)))` finitely generated for CM `E/ℚ` | `m = p`; `p = 2` | `Gal(ℚ(ζ_(p^∞))/ℚ) = ℤ_p^× = Δ × (1 + qℤ_p)`, `q = 4` at `p = 2`; `ℚ_∞` is the fixed field of `Δ`, so `E(ℚ_∞) ⊂ E(ℚ(ζ_(p^∞)))`, a subgroup of a finitely generated abelian group | `ℤ[1/p]`: rank 1, no torsion, not finitely generated; excluded since Theorem 14.4 gives finite generation of the union, not only bounded rank | Agree with KatoEulerSystems §7.3 (last sentence) and §7.9; none |
| §8.7a (new): `Sel_(p^∞)(E/ℚ)` finite at every `p` when `L(E,1) ≠ 0` | `K = ℚ`, `χ = 1`, `k = 2`, `r = 1 = k/2`; 32.2.a.a; `y² = x³ − 25x` | Theorem 14.2(2) at `r = k/2 = 1`; CM forms admissible at every λ by definition in §7.9 there; 32.2.a.a: `L(E,1) ≈ 0.6555 ≠ 0`, `E(ℚ) = (ℤ/2)²`, order 4 | `y² = x³ − 25x`: rank 1, `L(E,1) = 0`, `Sel_(p^∞)` contains `ℚ_p/ℤ_p`, infinite; the hypothesis is needed and is stated | Agree; none |
| §8.7a (new): χ-part of `E(ℚ(ζ_m))` finite when the χ-twist is nonzero at `s = 1` | χ imprimitive modulo `m`, `ℓ = 3 ∣ m`, `ℓ` prime to the conductor | Kato's `L_S`, `S = prime(m)`, is the series of χ read modulo `m` (`χ(ℓ) = 0` at `ℓ ∣ m`), as the README writes it | Primitive reading: omitted factor `(1 − αχ(ℓ)/ℓ)(1 − βχ(ℓ)/ℓ)`, `|α/ℓ| = 3^(−1/2) ≈ 0.577 < 1`, nonzero; both readings vanish together | Agree with Corollary 14.3(2) (Kato lines 4609–4614); none |
| §8.7a (new): "those sections rest on this section" against its own *Needs:* (KatoEulerSystems §§7.2, 7.3a, 7.9) | CM branch of §7.9 there | §7.9 there assumes, for CM forms, the degree-two vanishing of its §4.4 and the elliptic-unit bound of its §7.2 | This roadmap's §§7.8–7.9 and 8.4 supply exactly those two inputs; no statement is derived from itself | Consistent; none |

The rows of the previous review for untouched statements stand as in that review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.7a (new passage) | KatoEulerSystems §7.3 | yes, on main (this pull request does not change that folder) | yes | finite generation of `E(ℚ_∞)`; its last sentence of the route covers CM curves as the case `m = p` of §7.9 "using ModularIwasawaMainConjecturesPartII §8.7a"; finite `E(ℚ)` and `Ш[p^∞]` when `L(E,1) ≠ 0` |
| §8.7a (new passage) | KatoEulerSystems §7.9 | yes, on main | yes | the corollary on Selmer groups of modular abelian varieties (χ-parts of `A(K)` and of `Sel_(p^∞)(A/K)`, every `p` for an elliptic curve, CM inputs assumed) and finite generation of `⋃_n A(ℚ(ζ_(m^n)))` for every `m ≥ 1` |
| §8.7a | ModularIwasawaMainConjectures §0.3 | yes, on main (this pull request does not change that folder) | yes | the structure of the ordinary Selmer dual `X` of an ordinary datum with trivial character; its clause (2) gives `X` Λ-torsion for admissible good ordinary pairs and, for CM forms, assumes the rational bound of KatoEulerSystems §§4.4 and 7.2, which §8.7a supplies; its §3.9 assumes "the good-ordinary CM inputs of §0.3(2)" for CM curves, as §8.7a says |

- Source locators checked against the text: 3 in Kato, behind the new passage (Theorem 14.2, Corollary 14.3, Theorem 14.4, printed pp. 235–236; Kato lines 4590–4634). The passage adds no locator. No target of the seeded sample lies in a changed passage.
- Cross-roadmap citations resolved: the 3 rows above.
- The change since `279a23c`: one passage of `README.md` (§8.7a); `PROGRESS.md` and `STATUS.md` differ only by what the merge of `main` brought, and against `main` the folder differs in `README.md` alone (the §8.7a passage and the contract sentence citing §AG2.0.4). No heading, layer or Lean declaration is added, removed or renamed.
- Dependency check: `depcheck: 38 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. The file is unchanged and has no declarations, so no signature comparison or one-tactic probe applies.
- Automatic checks: all passed (the one note, the bare `import Mathlib`, is never a finding).
- Overlaps: the other open pull request that changes this folder (#5417) merges cleanly with this one; no id cited here is dropped by an open pull request, and this pull request drops none.

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, NonordinaryCMSpecialValues. With KatoEulerSystems the CM cases of its §§7.3 and 7.9 are shared by design: it states them conditionally on the CM inputs and this roadmap owns the unconditional CM statements (§§7.8, 7.9, 8.7a), which §8.7a now says. Nothing shared with the other two.

Source independence: changed passages only; 1 passage compared (the new passage of §8.7a) with 1 source (Kato, Theorem 14.2, Corollary 14.3, Theorem 14.4), none shared; largest share Kato; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is the CM case of Kato's main conjecture as used by Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2008) and Rubin (1991); Layer 5 serves Castella–Grossi–Lee–Skinner (2020). Rests on the README's summary and references, with Kato §§14–15 read.

## Not verifiable

- Whether the pull request's description mentions the passage added to §8.7a: the copy of the description read was cut off before the end of its list of entries (see the question above).

## Source issues

- none

## For the human reviewers

- none
