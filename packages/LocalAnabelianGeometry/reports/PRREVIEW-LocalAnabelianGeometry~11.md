# Review of LocalAnabelianGeometry (pull request #7228 at feb604a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `992c940`. Accepted: the change rewrites the first example of Layer 6 and three reference entries, adds no section, target or Lean declaration, and no finding was verified against it. The sentence about `G_{ℚ_p}` was compared with Ishii's note and with Hoshi 2013, Rem. 3.3.1, and says what they show; the new claim for quadratic `K/ℚ_p` rests on Hoshi–Nishio 2022, Lem. 2.4, which is behind the publisher's wall and could not be read. There is one small correction and one format note, neither blocking, and one fact for the human reviewers (an unrefereed note is cited for an error in a published book).

## C01 — The reason given in the example covers `α` itself, not its powers

In the first example of Layer 6 (lines 858–861), "no nonzero power of `α` is induced by an automorphism of `K`, since the automorphism it induces on the group-theoretically reconstructed `K⁺` does not preserve `ℚ_p⁺`". As written the reason speaks of `α` only, and it does not pass to powers by itself: on `K = ℚ_p(√d)`, multiplication by `√d` is a `ℚ_p`-linear automorphism of `K⁺` that sends `ℚ_p` to `√d·ℚ_p ≠ ℚ_p`, while its square is multiplication by `d` and preserves `ℚ_p`. The step that is sound for every `n` is the other one: an automorphism of `G_K` induced by an automorphism of `K` acts on `K⁺` (2.4) through that field automorphism, inner automorphisms act trivially on `G_K^ab`, and so `ℚ_p⁺` is preserved.

The article could not be read, so which of the two the lemma proves was not checked. If Lem. 2.4 shows that no nonzero power preserves `ℚ_p⁺`, write "since the automorphism that each nonzero power of `α` induces on … does not preserve `ℚ_p⁺`"; if it shows this for `α` alone, the example should claim only that `α` is not induced by an automorphism of `K` (so `α` is not `(0, ∞)`-filtered), which is all the example needs.

## N01 — The reference entry for Neukirch–Schmidt–Wingberg names a locator the text does not cite

The entry now reads "VII §5 ((7.5.14), the Jannsen–Wingberg presentation)" (line 1044), but (7.5.14) is cited nowhere in the README, while the example cites "VII §5, p. 422", which the entry no longer mentions. Listing both ("VII §5: (7.5.14), and p. 422"), or saying in the example that Lem. 2.4 rests on (7.5.14), would let a reader match the entry to the text.

## Questions for the author

- Is Hoshi–Nishio 2022, Lem. 2.4, stated for every quadratic `K/ℚ_p` with `p` odd (ramified and unramified), and does it give the statement for all nonzero powers of `α` (C01)? The article (Res. Number Theory 8 (2022), Paper 56) is behind the publisher's wall and no open copy on a host the sources service accepts was found, so the lemma number, its hypotheses and its conclusion were not compared.

## Previous findings

- The previous review raised no finding, small correction or format note; nothing to repair.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Example 1, first sentence: every `(0, ∞)`-filtered automorphism of `G_{ℚ_p}` is inner | 6.4 with `K = K' = ℚ_p` | `Isom(ℚ_p, ℚ_p) = {id}`, so `Out_Filt` has one element; mochizuki1997 Thm. 4.2 (line 270): bijection `Isom_{ℚ_p}(K, K') → Out_Filt` | true; unchanged text |
| Example 1: "by 6.4 no such power is `(0, ∞)`-filtered" | `β = α^n` filtered | 6.4 (1) ⇒ (4): `β` is conjugation by `θ` with `θ(K) = K`, so `β` is induced by `θ|_K`; contrapositive gives the claim | follows from 6.4 |
| Example 1: induced by `Aut(K)` ⇒ preserves `ℚ_p⁺` | `K/ℚ_p` quadratic, `K⁺ = U(G_K) ⊗ ℚ_p ≅ K` (2.4) | field automorphisms fix `ℚ_p` pointwise; inner automorphisms act trivially on `G_K^ab`, hence on `K⁺` | sound for every `n` |
| Example 1: "since … does not preserve `ℚ_p⁺`" for all powers | `K = ℚ_p(√d)`, `A` = multiplication by `√d` | `A(ℚ_p) = √d·ℚ_p ≠ ℚ_p`; `A² = d` preserves `ℚ_p` | reason covers `n = ±1` only as written; C01 |
| Example 1, last sentence: the construction of NSW VII §5, p. 422 contains a mistake [Ishii 2026] | the note's Thm. 1.3: central unit `ε ≠ 1`, `p` odd | `ψ(r)r⁻¹ ≡ (x₁^{ε−1})^p·[…]` in `V²/V³ ≅ (V/V² ∧ V/V²) ⊕ V/V²`; vanishing needs `x₁^{ε−1} ∈ V²`, false as `x̄₁` spans a free `𝔽_p[[G]]`-module | the note says this (lines 49–67) and cites p. 422 (line 50); the README attributes it |
| Example 1: "which Hoshi 2013, Rem. 3.3.1, uses" | Rem. 3.3.1 in the RIMS-1765 preprint of the article | the remark takes its non-geometric automorphism of `G_{ℚ_p}`, `p` odd, from the final part of NSW VII §5 (preprint lines 644–646) | true |
| Reference entry Hoshi–Nishio | publisher metadata for DOI 10.1007/s40993-022-00354-5 | authors Yuichiro Hoshi, Yu Nishio; Research in Number Theory, vol. 8, article 56, 2022; title as in the README | entry correct |
| 6.3 (seeded sample; untouched) | hyeon2025 Thm. 1.5 | `m ≥ 0`, `G^{m+3}` filtered, `θ` on `K^{m+1}`, unique for `m ≥ 1`, `θ|_K` unique for `m = 0` (lines 136–142) | agrees |

- Source locators checked against the text: 4 (Ishii's note, whole; Hoshi 2013 Rem. 3.3.1 in its preprint; mochizuki1997 Thm. 4.2; hyeon2025 Thm. 1.5); 1 not readable (Hoshi–Nishio Lem. 2.4). The other targets of the seeded sample lie in text the change neither alters nor affects.
- Cross-roadmap citations in the changed passages: none (the example cites 6.4 of this roadmap only), so there is no supplier-citation table.
- Dependency check: `depcheck: 47 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: ten `declaration uses sorry` warnings and nothing else; the file is identical to `main`'s.
- Record against the merge base: no layer, section, item or Lean declaration removed, renumbered or retitled; the diff is the example and three reference entries. No file outside the folder changes.
- Pull request text: title and description agree with the head (the example now rests on Hoshi–Nishio, Lem. 2.4; no claim for `G_{ℚ_p}`; the NSW entry cites (7.5.14); two references added). The description's statement that Lem. 2.4 rests on NSW (7.5.14) could not be checked.
- Step 0: the change is a correction and adds no section, target or source carrying a target; venues verified from publisher metadata (Mochizuki 1997: International Journal of Mathematics 8, 499–506; Hyeon 2025: Journal of the London Mathematical Society 112, e70402; Hoshi–Nishio 2022: Research in Number Theory 8, article 56).

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms (the change adds no object; none of the three states the outer-automorphism example); nothing shared.

Source independence: changed passages only: 2 passages compared with 2 sources (Ishii's note; Hoshi 2013, Rem. 3.3.1, in its preprint), none shared; the sentence resting on Hoshi–Nishio 2022 could not be compared, its text being unreadable; largest share hyeon2025, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is Mochizuki 1997, Thm. 4.2, and Hyeon 2025, Thms. 1.4–1.5 (the `m`-step solvable local Grothendieck conjecture); Layer 5 states the geometricity criteria of Mochizuki 2012 and Hoshi 2013; the corrected example points to Hoshi–Nishio 2022 on `Out(G_K)`. Rests on the README and hyeon2025 §1.

Scope: mainstream mathematics — headline targets are Mochizuki 1997, Thm. 4.2 (International Journal of Mathematics 8, 1997) and Hyeon 2025, Thms. 1.4–1.5 (Journal of the London Mathematical Society 112, 2025), both venues verified from publisher metadata; the change is a correction and adds no target.

## Not verifiable

- Hoshi–Nishio 2022, Lem. 2.4 (the example of Layer 6): behind the publisher's wall; the institute's preprint host is not one the sources service accepts; no legal copy was read.
- Neukirch–Schmidt–Wingberg, VII §5, p. 422 and (7.5.14): the book could not be read; the page and the theorem number are as Ishii's note cites them.

## Source issues

- **Error** in Neukirch–Schmidt–Wingberg, *Cohomology of number fields*, 2nd ed., at VII §5, the discussion after Theorem (7.5.15), p. 422: the source says a suitable central unit gives an automorphism of the presented group that descends to an outer automorphism of `G_{ℚ_p}`, `p` odd; it should be, by Ishii's note (Thm. 1.3), that this map does not preserve the kernel of the presentation modulo the third step, so the construction gives nothing; affects the proof.

## For the human reviewers

- The example of Layer 6 (line 864) says a construction in NSW VII §5, p. 422 "contains a mistake", on the authority of a two-page unrefereed note on its author's web page (Ishii 2026). The note's computation was read; no target rests on it.
