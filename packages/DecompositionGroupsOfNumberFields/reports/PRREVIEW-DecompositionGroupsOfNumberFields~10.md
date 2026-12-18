# Review of DecompositionGroupsOfNumberFields (pull request #6684 at 455922e)
**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of a ten-line change, which rewords the sentence of the second Check of §4.2 about NSW VII §5 and breaks one docstring line. The new sentence says what Ishii's note shows and no more, and it was compared with the note. No finding remains. There is one small correction, carried over (the locator into Hoshi–Nishio 2022 still could not be opened), and one format note, neither blocking. The three questions for the human reviewers stand.

## C01 — The existence of outer automorphisms for `κ/ℚ_p` quadratic rests on a locator that was not opened

The second Check of §4.2 (line 597) says outer automorphisms of `G_κ` "exist for `p` odd and `κ/ℚ_p` quadratic [Hoshi–Nishio 2022, Lemma 2.4]"; this head leaves the sentence as it was. The article (Res. Number Theory 8 (2022), Paper 56) is behind the publisher's wall, so the lemma number and its hypotheses were again not checked. The claim carries no target. If the lemma's hypothesis is wider or narrower than "quadratic" (even degree, abelian over `ℚ_p`), give it as the source does; a theorem number from the article's introduction would be easier for a reader to find.

## N01 — The reworded Check of §4.2 uses `ψ`, `W` and `V` without saying what they are

Line 600 ("its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`") takes the three letters from the note: there `V` is the wild inertia subgroup of `G_{ℚ_p}`, `W` the free pro-`p` operator group of rank two over the tame quotient that surjects onto `V`, and `ψ` the automorphism of `W/W³ ⋊ G` that fixes one generator and twists the other by a central unit. A clause naming them, or the plain statement "the automorphism it builds on the free operator group does not descend to `G_{ℚ_p}/V³`", would let the Check be read without the note.

## Questions for the author

- Does Hoshi–Nishio 2022, Lemma 2.4, state the existence of an outer automorphism under exactly "`p` odd, `[κ : ℚ_p] = 2`"? The text could not be read (C01).

## Previous findings

- C01 — repaired: "[Ishii 2026] points out that the construction of an outer automorphism of `G_{ℚ_p}` in NSW VII §5, p. 422, does not work, since its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`."
- C02 — not repaired: "which exist for `p` odd and `κ/ℚ_p` quadratic [Hoshi–Nishio 2022, Lemma 2.4]" is unchanged and the article is still unreadable; written again as C01 above.
- N01 — repaired: the docstring now breaks after "(3.2),"; no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 second Check, sentence on `κ = ℚ_p` | the note's Theorem 1.3: central unit `ε ≠ 1`, `p` odd | `ψ(r)r⁻¹ ≡ (x₁^{ε−1})^p·[…]` in `V²/V³ ≅ (V/V² ∧ V/V²) ⊕ V/V²`; vanishing forces `x₁^{ε−1} ∈ V²`, false since `x̄₁` spans a free `𝔽_p[[G]]`-module | the note shows `ψ(r) ∉ ker(W/W³ → V/V³)`; the README says exactly this and attributes it (Ishii2026 lines 49–67); "p. 422" is the page the note cites (line 50) | none; N01 |
| 4.2 second Check, sentence on `κ/ℚ_p` quadratic | — | locator not opened | not verifiable | C01 |
| Lean module docstring | line lengths | longest line of the file ≤ 100; the list of stated targets (0.1, 1.1, 1.2, 1.3, 3.2, 3.3, 4.1) is word for word the earlier one | text unchanged, only reflowed | none |

The rows for the statements the change does not touch stand as in the previous review, of `951e41b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, main | yes | unchanged *Needs:* line; as in the previous review |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, main | yes | the bold label *The local embedding* defines `GaloisRep.localEmbeddingMap` there, a proposed name of that roadmap |
| 4.2 | LocalGaloisGroups Layer 0 | yes, main (under `Completed/`) | yes | `TauCeti.localCyclotomicCharacter` |
| 4.2 | LocalFieldsRamification | yes, main (under `Completed/`) | yes | `TauCeti.IsArithFrobeniusLift` |

- Source locators checked against the text: 1 (Ishii's note, whole, with its Theorem 1.3 and the page of NSW it cites); 1 not readable (Hoshi–Nishio Lemma 2.4).
- Library declarations opened at the pin: none new; the change touches no Lean statement.
- Cross-roadmap citations resolved: the 4 rows above, on main.
- Dependency check: `depcheck: 45 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems, 1 proved, 1 definition).
- Files outside the folder: none. Pull request text against this head: no sentence contradicted; the change alters nothing the title or description describe (the description already lists Ishii 2026 among the sources read).

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups and LocalAnabelianGeometryPartII on main, and the open roadmaps NeukirchUchida and StableSetsOfPrimes, as in the previous review; the trivial centre of `G_k` for a number field is AnabelianGeometryAndNonabelianChabauty §3.9's, and §1.3 and the scope say so; nothing else shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 1 passage compared with 1 source (Ishii's note), none shared (the sentence states the note's conclusion in a dozen of the roadmap's own words); largest share NSW, 16 of 32 locators, text and contents not readable; no layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), the input of the global theorem (the open roadmap NeukirchUchida) and of its m-step solvable form (Saïdi–Tamagawa 2022, read as arXiv v2); rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4 (the Check of §4.2): behind the publisher's wall; no legal copy was read.
- NSW VII §5, p. 422: no legal copy could be read, so the note's account of the construction was not compared with the book; the README now attributes the claim to the note.
- Saïdi–Tamagawa 2022, journal version; Jarden–Ritter 1979, Uchida 1977 and the repository `adamtopaz/NeukirchUchida`: as in the previous review, not opened.

## Source issues

- none

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators (16 of 32) and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- The References list an unrefereed note on its author's page ([Ishii 2026]), cited in a Check of §4.2 as arguing that a construction in NSW VII §5 fails. LocalAnabelianGeometry on main (its line 858) cites the same passage of NSW for `Out(G_{ℚ_p}) ≠ 1`.
