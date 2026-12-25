# Review of TwoStepNilpotentGaloisGroups (pull request #7666 at b41e6ac)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 77 lines changed since `01adbd3`: the small correction and the three format notes of the previous review are repaired, and the question about page numbers is settled by citing Koymans–Pagano by section and statement numbers only. The new locators (KP §1.3, §1.5, the passage of §6 between the proof of Prop. 6.4 and Cor. 6.5; Shimizu Thm. 7.11 and Remark 7.15 (iii), with the v1/v2 numbering) were read in the texts and are right, and the new sentence deducing `K ≅ L` from Shimizu's relative theorem was checked. Left to a human, as before: sections 1.5, 2.7 and 2.8 prove statements no published source contains, and the printed Math. Z. text was not read.

## Previous findings

- C01 — repaired: the description now reads "the supplier sections cited (ClassFieldTheory, GlobalNumberFields Layer 2 for the ray-class exact sequence, ArithmeticGaloisDuality, …)".
- N01 — repaired: the Conventions have "(`classTwoProP G ℓ`)", the order of the declaration.
- N02 — repaired: 0.1 has "every continuous homomorphism from `G` to a Hausdorff topological group of class at most `2` factors uniquely".
- N03 — repaired: "Shimizu proves the relative form (Thm. 7.11): if `ℓ = 2` or `K` or `L` has a complex place, …"; the knowledge base is no longer cited.
- Question on the pages of 1.5 — settled: "Locators are section and statement numbers …; their page numbers differ, and pages are not cited"; no page locator remains in the README.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 universal property, Hausdorff targets | closed kernel `N` with `G/N` of class ≤ 2; non-Hausdorff `G/[[G,G],G]` | `c ↦ [c, g]` sends `[G,G]` into closed `N`, so `closure[G,G]` too: `λ₂ ≤ N`; second target now excluded | true | none |
| Conventions, `classTwoProP G ℓ` | elaborated signature | `classTwoProP (G) … (p : ℕ)`: group first, prime second | README = Lean | none |
| 1.5 locator of `K(S₀, m)` | KP arXiv v1 | compositum and `π(S₀, m)` defined after the proof of Prop. 6.4, before Cor. 6.5 (KP23 lines 1331–1403) | locator right | none |
| Shimizu Thm. 7.11 as restated | v2 text; `𝒞` = finite `ℓ`-groups | (a) `2 ∈ Σ` or one field has a complex prime; (b) triangle over `G_ℚ^{ab,Σ}`; `τ ∈ Iso(K₂^𝒞/K₂, K₁^𝒞/K₁)` unique (Shi23 v2 lines 1700–1713) | README = source, direction `L(ℓ)/L ≅ K(ℓ)/K` right | none |
| "Applied at one `ℓ` … forces `K ≅ L`" | `ℓ = 2`, any number fields; five fields, any `ℓ` | pronilpotent iso induces `G_K(ℓ) ≅ G_L(ℓ)`; compatibility passes to the pro-`ℓ` quotient of `Gal(ℚ^ab/ℚ)`; (a) holds; `τ` restricts to `L ≅ K` | true | none |
| "contradicts Conjecture 1.7 (Remark 7.15 (iii)), hence 1.6" | five fields | 7.15 (iii): KP's conjectured pro-`p` isomorphisms would be counterexamples to Conj. 7.12 with `Σ = {p}`; Conj. 1.6 gives `G_K(ℓ) ≅ G_L(ℓ)` by 0.2 | true | none |
| Beyond this roadmap, KP §1.3, §1.5 | KP arXiv v1 | §1.3: the 2-solvable case is open (KP23 line 106); §1.5: hypergraphs under Question 2 and after Conj. 1.7 (lines 226–236, 259–264) | locators right | none |
| References, Shimizu versions | v1, v2 stamps and texts | v1 (6 Mar 2023): Corollary 7.11, Remark 7.15 has (i), (ii) only; v2 (22 Nov 2026): Theorem 7.11, 7.15 (iii) present; Conj. 7.12, 7.15 (i) agree | true | none |

The rows for the untouched statements stand as in the previous review, of `01adbd3`.

- Source locators checked against the text: 4 in KP (arXiv:2301.10342v1: §1.3, §1.5, Conjs. 1.6–1.7, the passage of §6 between Prop. 6.4 and Cor. 6.5), 4 in Shimizu (v2: Thm. 7.11, Conj. 7.12, Rem. 7.15 (i), (iii); v1: Cor. 7.11, Rem. 7.15).
- Seeded sample: 1.5 is the one sampled target the change touches; its locator and its repaired statement stand (the statement is unchanged).
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `01adbd3`.
- Cross-roadmap citations resolved: 5 in the two changed sections that cite other roadmaps (table below), on main.
- Automatic checks and elaboration: every automatic check passed; `depcheck: 134 roadmaps, 645 edges, 0 problem(s)`; `sections: 0 finding(s)`; `Suggested.lean` elaborates with 14 `sorry` warnings and nothing else.
- Changes outside the folder: only `TauCetiRoadmap/DecoratedRadoGroups/README.md` (its *Downstream consumers* paragraph), the pull request's own; its new sentence on `ℚ(√−7)` (class number 1, `−7 ≡ 1 mod 8` so `2` splits, KP Cor. 1.5) agrees with 3.6 here.
- Pull request's text: title and description read against this head; no sentence contradicted, no change left unstated. `metadata.toml` has `core = true`.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | ProfiniteCohomology §9.6; ClassFieldTheory §13.1 | yes | yes | Kummer isomorphism; class fields |
| 2.7 | ProfiniteCohomology §9.6, §9.8; ClassFieldTheory §13.1 | yes | yes | only one word of commentary changed in 2.7 |

Overlap check: read DecoratedRadoGroups (its Downstream consumers and Suggested.lean at this head); nothing shared. The change adds no object and no new neighbouring roadmap has appeared; the scopes of ProfiniteArithmetic, DecompositionGroupsOfNumberFields and StableSetsOfPrimes were not read again: ownership stands as the previous review, of `01adbd3`, found it.

Source independence: changed passages only: 5 passages compared with 2 sources (KP §1.3, §1.5, §6 before Cor. 6.5; Shimizu Thm. 7.11, Rem. 7.15 (iii)), none shared; largest share KP, about 36 of 42 locators; no layer added, removed or reordered, so the arrangement was not compared again. The printed Math. Z. text was not read.

Research link: The headline targets are Theorems 1.1, 1.2, 1.4 and Corollaries 1.3, 1.5 of Koymans–Pagano (2024), a negative anabelian result beside Neukirch–Uchida and Saïdi–Tamagawa; Shimizu (arXiv:2303.02931, Conj. 7.12, Rem. 7.15) discusses its conjectural pro-`p` extension. Rests on KP §1 and Shimizu, both read.

Scope: mainstream mathematics — Koymans–Pagano, Math. Z. 306 (2024), Paper No. 31, carries every headline target; venue verified from the reference list of Shimizu, arXiv:2303.02931v2, the text read as arXiv:2301.10342v1. Field: number theory. No cited author matches the pull request's author; the lowest rung stands on Tau Ceti's Chebotarev theorem and class field theory.

## Filed text

Filed text: none found.

## Not verifiable

- That the section and statement numbers of the printed Math. Z. version of KP agree with arXiv:2301.10342v1, as the Conventions and the References now say: the printed text is behind a paywall; every locator was checked in v1 only.
- Miyake–Opolka, Nagoya Math. J. 125 (1992), Thm. 2 (i), and NSW Thm. 7.5.11, Cor. 9.1.10: not read; untouched by this change.

## Source issues

- **Error** in KP at §6, the passage between the proof of Proposition 6.4 and Corollary 6.5: the source says `π(S₀, m)` is an isomorphism onto the full semidirect product; it should be onto the subgroup with `c mod ℓ` in the image of `Gal(K(ζ_ℓ)/K)`, proper when `K ⊂ ℚ(ζ_ℓ)`; affects the proof.
- **Error** in KP at §6, the paragraph after the proof of Proposition 6.4: the source says a generator of `𝔭^h` has two choices because `±1` are the only roots of unity of `K`; it should allow four or six, as `ℚ(i)` and `ℚ(√−3)` satisfy the section's hypotheses for `ℓ ≥ 5`; affects nothing.

## For the human reviewers

- Sections 1.5, 2.7 and 2.8 state and prove results that KP asserts differently or leaves without proof (the group `H(S₀, m)`, the proof of Cor. 7.9). No published source contains them; two reviews checked them by hand. A number theorist's read of 2.7–2.8 is advisable.
- The printed Math. Z. text of KP and Miyake–Opolka (Nagoya Math. J. 1992) were not read; locators, wording and arrangement were compared with arXiv:2301.10342v1.
- The section on conjectures names one unrefereed repository (google-deepmind/formal-conjectures) as the formal home of KP's two open conjectures; no target rests on it (README line 670).
