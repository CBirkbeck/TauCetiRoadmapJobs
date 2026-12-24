# Review of ModularIwasawaMainConjecturesPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `70f8b4d`: `metadata.toml` gains `core = true`, which a merge of `main` brought in and which is right for a number-theory roadmap. No statement, section, citation or Lean declaration changed; the dependency check, the section check and the elaboration are clean, and the description now has an entry for this roadmap's one change of substance (§8.7a). Accepted with no finding; three format notes, none blocking, and nothing is left for a human to decide.

## N01 — Untouched text: §7.2 and the Layer 7 Dependencies still cite the whole layer AG2.0 for what the contract places in §AG2.0.4

The *Needs:* of §7.2 (`README.md` line 583) and the Layer 7 Dependencies (line 700) say "AutomorphicGaloisRepresentationsPartII AG2.0", while the supplier contract (line 943) says §AG2.0.4 is the part used. "AutomorphicGaloisRepresentationsPartII §AG2.0.4" in both places would agree with the contract. This text is not the pull request's; it is for a separate change.

## N02 — In the contract paragraph, "the weight and dual dictionary of §§7.1–7.2" reads as AutomorphicGaloisRepresentations §§7.1–7.2

On line 943, which this pull request rewrites, the bare §§7.1–7.2 are this roadmap's sections, but directly after "AutomorphicGaloisRepresentations §3.15" they read as that supplier's. "§§7.1–7.2 above" would remove the ambiguity.

## N03 — Untouched text: the reference JLK gives the preprint's title with the journal's volume

The References entry JLK (line 984) gives "On the equivariant and the non-equivariant main conjecture for imaginary quadratic fields" as the title in J. reine angew. Math. 653 (2011). That is the title of arXiv:0804.2828v2; the journal's record (DOI 10.1515/crelle.2011.020) has "On the equivariant main conjecture for imaginary quadratic fields". Giving the published title with the journal, and the preprint's with the arXiv link, would let a reader find both. For a separate change.

## Previous findings

The previous AI review of this folder (at `70f8b4d`) had no finding (no R-item) and no small correction. Its two format notes and its question:

- N01 — not repaired: lines 583 and 700 still read "AutomorphicGaloisRepresentationsPartII AG2.0"; written again above as N01.
- N02 — not repaired: line 943 still reads "the weight and dual dictionary of §§7.1–7.2"; written again above as N02.
- Question (the description and §8.7a) — settled: the description's list of changes has "ModularIwasawaMainConjecturesPartII: §8.7a says that it proves the CM instances of KatoEulerSystems §§7.3 and 7.9 (**strengthened**)".

## Verified sound

The change since `70f8b4d` alters no statement; the row below is for the supplier section that the pull request's contract sentence cites, with the convention of the Conventions that reads it.

| Statement | Instances tried | Computed on one side | Computed on the other / wrong model | Result; change |
|---|---|---|---|---|
| Contract: AutomorphicGaloisRepresentationsPartII §AG2.0.4 supplies the λ-adic character of an algebraic Hecke character; Conventions: a weight-`k` CM newform has type `(1 − k, 0)` | `K = ℚ(i)`, `E: y² = x³ − x`, `k = 2`, `ℓ = 5`; the norm character over ℚ | `ψ((α)) = α` for `α ≡ 1 mod (2+2i)`; `5 = (−1+2i)(−1−2i)`, both `≡ 1`; `a_5 = −2`; `#E(𝔽_5) = 8 = 5 + 1 − (−2)`; `ψψ̄ = N¹`, `r = 1` | Unitary model `α/|α|`: `a_5 = −2/√5`, not an integer; §AG2.0.4: `‖x_∞‖ = x^{−a}`, `a = −1`, `HT(ε_l) = {−1}` as it says | Agree; none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier contract (the pull request's sentence; no section changed since `70f8b4d`) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main (heading "AG2.0.4 The `l`-adic character `r_{l,ι}(χ)` of an algebraic Hecke character, its Hodge–Tate numbers and its weight") | yes | existence and uniqueness of `r_{l,ι}(χ)` for an algebraic `χ` over any number field, de Rham with stated Hodge–Tate numbers; covers `K` imaginary quadratic |

- The change since `70f8b4d`: one line, `core = true` in `metadata.toml`; the file agrees with `main`, so the line is not the pull request's. `topic = "math.NT"` with `core = true` is right: the roadmap is number theory. Against the merge base the folder differs in `README.md` alone (the §8.7a passage and the contract sentence), as at the previous review.
- Source locators checked against the text: none new; no changed passage carries a locator, and no target of the seeded sample lies in a changed passage. Venues read for the scope line: Kato line 9 (Astérisque 295, 2004, pp. 117–290, Société mathématique de France), Rubin91 lines 9–11 (Inventiones Mathematicae, Springer, 1991), and the journals' records for BT and JLK.
- Library declarations opened: none; `Suggested.lean` is unchanged and has no declaration.
- Cross-roadmap citations resolved: 1 (the row above). KatoEulerSystems on main still cites this roadmap's §8.7a for the CM cases, as §8.7a says.
- Dependency check: `depcheck: 118 roadmaps, 542 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. No declaration, so no signature comparison and no one-tactic probe applies. The other automatic checks all passed (the bare `import Mathlib` is a note about form, never a remark).
- The pull request's text: the title and the general rule of the description hold for this folder (no layer divided; the §AG2.0.4 citation falls under its sentence on citations of a single section; §8.7a has its entry). Overlaps: no other open pull request changes this folder, none drops an id cited here, and this one drops none. Filed text: none found.

Overlap check: read KatoEulerSystems, InertAnticyclotomicCMMainConjecture, ModularIwasawaMainConjectures. With KatoEulerSystems the CM cases of its §§7.3 and 7.9 are shared by design: it states them conditionally on the CM inputs, and this roadmap owns the unconditional CM statements (§§7.8, 7.9, 8.7a). ModularIwasawaMainConjectures owns the formulation (its §§0.6–0.7) and stops before CM forms. Nothing shared with InertAnticyclotomicCMMainConjecture.

Source independence: changed passages only; the changed passage is one line of `metadata.toml`, with no prose to compare (0 passages, 0 sources); largest share Kato; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 8 is the CM case of Kato's main conjecture as used by Burungale–Tian (2025), resting on Kato (2004) §15, Johnson-Leung–Kings (2008) and Rubin (1991); Layer 5 serves Castella–Grossi–Lee–Skinner (2020). Rests on the README's summary and references, with Kato §§14–15 read.

Scope: mainstream mathematics — number theory; headline targets in Burungale–Tian, Annals of Mathematics 203 (2026); Kato, Astérisque 295 (SMF, 2004); Rubin, Inventiones Mathematicae 103 (1991); Johnson-Leung–Kings, J. reine angew. Math. (2011). Venues verified from the Numdam and GDZ front pages and the journals' DOI records. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The kind (`strengthened`) that the pull request's fingerprint-change record gives §8.7a, against a computed fingerprint report: the report could not be made for this head (the check failed or ran out of time; no fault of the pull request), so the kinds are not judged here.

## Source issues

- none

## For the human reviewers

- none
