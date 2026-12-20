# Review of LocalAnabelianGeometry (pull request #7228 at 6558f8d)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `feb604a`. Accepted: the change adds one clause to the first example of Layer 6 and one reference entry, both citing the errata list that the authors of Neukirch–Schmidt–Wingberg maintain, and the entry was read there and says what the README reports. No finding. Two small corrections (one carried from the previous review, one on the description) and one format note, none blocking; nothing new for a human to decide beyond the point already recorded.

## C01 — The reason given in the example covers `α` itself, not its powers

Carried from the previous review; the sentence is unchanged. In the first example of Layer 6 (lines 858–861), "no nonzero power of `α` is induced by an automorphism of `K`, since the automorphism it induces on the group-theoretically reconstructed `K⁺` does not preserve `ℚ_p⁺`". The reason speaks of `α` only and does not pass to powers by itself: on `K = ℚ_p(√d)`, multiplication by `√d` is a `ℚ_p`-linear automorphism of `K⁺` sending `ℚ_p` to `√d·ℚ_p ≠ ℚ_p`, while its square is multiplication by `d` and preserves `ℚ_p`.

If Hoshi–Nishio, Lem. 2.4, shows that no nonzero power preserves `ℚ_p⁺`, write "since the automorphism that each nonzero power of `α` induces on … does not preserve `ℚ_p⁺`"; if it shows this for `α` alone, claim only that `α` is not induced by an automorphism of `K`, which is all the example needs.

## C02 — The description does not mention the errata citation

The description's list of changes ends with "Hoshi–Nishio 2022 and Ishii 2026 are added" and says the example "points to Ishii 2026". The head also cites the official errata of Neukirch–Schmidt–Wingberg in the example (line 864) and adds a reference entry for it (lines 1038–1041), and the page locator in the example is now "pp. 422–423". One more sentence would make the description true of the head: "The example and the references also cite the authors' errata list (entry p. 422–423), which records the mistake."

## N01 — Three reference entries and the example give the place in Neukirch–Schmidt–Wingberg in three ways

The example cites "VII §5, pp. 422–423" (line 863) and the errata entry says "p. 422–423", but the entry for Ishii's note still says "p. 422" (line 1043) and the entry for the book lists only "(7.5.14)" for VII §5 (line 1048), a locator the text cites nowhere. Writing "pp. 422–423" in Ishii's entry and "VII §5: (7.5.14), and pp. 422–423" in the book's entry would let a reader match the entries to the text.

## Questions for the author

- Is Hoshi–Nishio 2022, Lem. 2.4, stated for every quadratic `K/ℚ_p` with `p` odd, and does it give the statement for all nonzero powers of `α` (C01)? The article is behind the publisher's wall and no copy on a host the sources service accepts was found, so the lemma was not compared.

## Previous findings

- The previous review raised no finding (no R-numbered remark).
- C01 — not repaired: "no nonzero power of `α` is induced by an automorphism of `K`, since the automorphism it induces on … `K⁺` does not preserve `ℚ_p⁺`" (lines 859–861, unchanged). Written again as C01.
- N01 — not repaired: the book's entry still reads "VII §5 ((7.5.14), the Jannsen–Wingberg presentation)" (line 1048) while the example now cites "pp. 422–423". Written again as N01, with the new mismatch in Ishii's entry.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Example 1, last sentence: the construction in NSW VII §5, pp. 422–423, "contains a mistake [Ishii 2026], as the official NSW errata record" | the errata file at the URL of the new reference entry, on A. Schmidt's page (an author), entry "p. 422–423 (noticed by S. Ishii)" | entry present in both lists of the file (online edition 2.3 and the printed second edition); it says the construction of a nontrivial outer automorphism of `G_{ℚ_p}` contains a mistake | true as written |
| New reference entry: "`ψ` of p. 422 does not induce the claimed automorphisms, and Ishii showed that it cannot" | same entry | the entry names `ψ: F → F` of p. 422, line −10, says it does not induce the automorphisms `ψ_K` claimed below it, that the argument is incomplete, and that Ishii showed it cannot hold | agrees; title, authors and maintainer as on the file's first lines |
| Example 1: "by 6.4 no such power is `(0, ∞)`-filtered" (cited by the changed sentence; untouched) | `β = αⁿ` filtered, 6.4 (1) ⇒ (4) | `β` would be conjugation by `θ` with `θ(K) = K`, so induced by `θ|_K ∈ Aut(K)`; for `K = ℚ_p`, `Aut = {id}`, one outer class | follows from 6.4 |
| Example 1: reason for "no nonzero power" | `K = ℚ_p(√d)`, `A` = multiplication by `√d` on `K⁺` | `A(ℚ_p) = √d·ℚ_p ≠ ℚ_p`; `A² = d·` preserves `ℚ_p` | covers `n = ±1` only as worded: C01 |

The rows for untouched statements stand as in the previous review, of `feb604a`.

- Source locators checked against the text: 1 (the errata entry for pp. 422–423, read in the file itself); 1 not readable (Hoshi–Nishio, Lem. 2.4). The targets of the seeded sample (0.3, 0.6, 1.4, 1.5, 2.1, 2.3, 2.4, 4.2, 4.6, 5.1, 5.2, 5.4, 5.7, 6.1, 6.4) lie in text the change neither alters nor affects.
- Cross-roadmap citations in the changed passages: none (the example cites 6.4 of this roadmap only), so there is no supplier-citation table.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/LocalAnabelianGeometry/Suggested.lean`: ten `declaration uses sorry` warnings and nothing else; the file is identical to main's.
- Record against the merge base: no layer, section, item or Lean declaration removed, renumbered or retitled.
- Outside the folder: one file, `goals/fingerprint-changes/LocalAnabelianGeometry-7ab51466.toml`, classifying the change as `editorial` ("nothing to prove changes"), which is what the diff shows.
- Pull request text: the title agrees with the head; the description omits the errata citation (C02).
- Step 0: the diff adds one reference entry supporting a correction, and no section or target.

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms (the change adds no object; none of the three states the outer-automorphism example); nothing shared.

Source independence: changed passages only: 2 passages (the clause in the example, the reference entry) compared with 1 source (the NSW errata list), none shared, at most 3 consecutive words in common; largest share hyeon2025, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 is Mochizuki 1997, Thm. 4.2, and Hyeon 2025, Thms. 1.4–1.5 (the `m`-step solvable local Grothendieck conjecture); Layer 5 states the geometricity criteria of Mochizuki 2012 and Hoshi 2013; the corrected example points to Hoshi–Nishio 2022 on `Out(G_K)`. Rests on the README and hyeon2025 §1.

Scope: mainstream mathematics — headline targets are Mochizuki 1997, Thm. 4.2 (International Journal of Mathematics 8, 1997) and Hyeon 2025, Thms. 1.4–1.5 (Journal of the London Mathematical Society 112, 2025), both venues verified from publisher metadata; the change is a correction and adds no target.

## Not verifiable

- Hoshi–Nishio 2022, Lem. 2.4 (the example of Layer 6): behind the publisher's wall; no legal copy was read.
- Neukirch–Schmidt–Wingberg, VII §5, pp. 422–423 and (7.5.14): the book was not read; the pages are as the authors' errata list and Ishii's note give them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flagged the one-file record under `goals/fingerprint-changes/`, which the repository's own rules on main ask of a pull request that changes the text of an existing section; it is that record and nothing else.

## Source issues

- **Error** in Neukirch–Schmidt–Wingberg, *Cohomology of number fields*, 2nd ed., at VII §5, the discussion after Theorem (7.5.15), pp. 422–423: the source says a homomorphism `ψ` of the free group induces automorphisms giving a nontrivial outer automorphism of `G_{ℚ_p}`, `p` odd; it should be that `ψ` induces no such automorphisms (Ishii's note, Thm. 1.3); affects the proof; corrected in print at the authors' errata list, entry "p. 422–423".

## For the human reviewers

- The example of Layer 6 (line 864) says a construction in NSW VII §5 "contains a mistake", citing an unrefereed note on its author's web page (Ishii 2026); the book's authors now record the mistake in their errata list, read at this head. No target rests on it.
