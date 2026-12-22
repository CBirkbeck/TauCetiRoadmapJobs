# Review of DecompositionGroupsOfNumberFields (pull request #6684 at 7cc1d11)
**Verdict:** accepted

**Summary.** Accepted: the 24 changed lines are correct. The Lean statement of Neukirch's theorem now asserts uniqueness among all primes whose decomposition group contains `H`, which is what §3.2 states and what §1.2 proves; the Check of §4.2 now explains Ishii's notation, and the explanation agrees with his note. There are no findings, no small corrections and no format notes. Two new page locators could not be read, and the earlier source-access and provenance points remain for a human.

## Previous findings

- N01 — repaired: the Check of §4.2 (README lines 612–615) now says that `W` is the free pro-`p` operator group of NSW (7.5.14) mapping onto the wild inertia subgroup `V`, and that `W^i`, `V^i` are the lower `p`-central series.

The previous report had no P1 or P2 finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.2 / `existsUnique_le_stabilizer`, uniqueness clause | `Ω = ℚ̄`, `H = G_P(ℚ̄/ℚ) ≅ G_{ℚ_5}`; `Q ≠ P` over 5, and `Q` over 7 | `H ∩ G_Q = 1` by §1.2 while `H ≠ 1`, so `H ≰ G_Q` in both cases; only `Q = P` passes | new Lean clause true, equals README "unique `P` with `H ≤ G_P`" | none |
| same, old form against new | `∃!` over the triple (containment, over `p`, finite index) versus `∃ P, triple ∧ ∀ Q, H ≤ G_Q → Q = P` | old form allowed a second `Q ⊇ H` failing "over `p`" or finite index; new form excludes every `Q`; new implies old | new form strictly stronger and is §3.2's statement | none |
| same, existence clauses | `H` of index 2 in `G_P(ℚ̄/ℚ)`, `p` odd, `K = ℚ̄ ∩ ℚ_p(√p)` | `P` over `p`; index `2` finite; `[κ:ℚ_p] = 2 = n_P(K)` | unchanged clauses still agree with the §3.2 Check | none |
| §4.2 Check, NSW construction | Ishii's `ψ` with `ψ(x₁) = x₁^ε`, central unit `ε ≠ 1` | `ψ(r)r⁻¹ ≡ (x₁^{ε−1})^p·[…]` in `V²/V³`; vanishing forces `x₁^{ε−1} ∈ V²`, but `x̄₁` spans a free `𝔽_p[[G]]`-module | kernel of `W/W³ → V/V³` not preserved; README sentence agrees (Ishii2026 lines 27–33, 40–55) | none |
| §4.2 Check, quadratic case | `p` odd, `[κ:ℚ_p] = 2` | README: outer automorphisms exist; LocalAnabelianGeometry (README line 882) records the same hypotheses for Hoshi–Nishio Lemma 2.4 | the two roadmaps agree; source text not read | none |
| §0.6 locator | Saïdi–Tamagawa Lemma 1.8 | arXiv v2: Lemma 1.8 on its page 11 (SaidiTamagawa2022 line 503), injectivity of isomorphisms into bijections of primes; journal pages 153–186 (Crossref), so 153 + 10 = 163 if paginations match | lemma number and statement confirmed; printed page consistent, not read | none |

Rows for untouched statements stand as in the previous review, of `653ac2e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | Chebotarev Layer 10 | yes, main (a completed roadmap), README line 410; `NumberField.Chebotarev.infinite_frobeniusPrimeSet` at the pin, `TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean` | yes | the class of the identity gives infinitely many primes of `N₀` split completely in `N₁`; the proof needs one |
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, this pull request's head, README lines 386, 408, 461 | yes | numerical invariants, cyclotomic character with the Frobenius criterion (lines 427–442), inertia |
| 4.2 | ArithmeticGaloisRepresentations §2.1 | yes, main, README lines 1225, 1463 | yes | the local embedding |
| 4.2 | LocalGaloisGroups Layer 0 | yes, main (a completed roadmap), README lines 233, 250 | yes | local cyclotomic character |
| 4.2 | Completed/LocalFieldsRamification | yes, main, README lines 263, 577 | yes | arithmetic Frobenius lifts |

- Source locators checked against the text: 2 (Ishii2026 Theorem 1.3 with its notation and its Theorem 1.2 = NSW (7.5.14); SaidiTamagawa2022 Lemma 1.8); 2 new page numbers not readable (below).
- Lean: `Suggested.lean` elaborated from the repository root; the only output is the eight `sorry` warnings. The elaborated type of `existsUnique_le_stabilizer` keeps every binder (`NumberField k`, `CharZero Ω`, `IsGalois k Ω`, the solvably closed hypothesis, the local-field instances on `κ`, closedness of `H`) and reads `∃ P, (H ≤ stab P ∧ P over p ∧ finite index) ∧ ∀ Q, H ≤ stab Q → Q = P`. No `set_option`, no sorried data. The declaration's name is cited by no other roadmap.
- Dependency output: `depcheck: 80 roadmaps, 294 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The check of citation signs reports 0 problems.
- The worker's automatic checks at this head all passed, including the targeted build and the supplier-gap check. No file outside the two declared folders and the fingerprint record differs from the merge base. `core = true` with `math.NT` is right.
- Pull request text: the title and description still describe this head (a new roadmap, the LocalAnabelianGeometry §2.2 addition, no other roadmap changed); the change since the previous review alters nothing they state.
- Fingerprints: no unit of this folder changes fingerprint against the base, so no record is read.
- Filed text: none found.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups and LocalAnabelianGeometryPartII on main and NeukirchUchida at its open head, as in the previous review; the change adds no object, so ownership is unchanged: LocalAnabelianGeometry owns the Frobenius criterion and the local invariants, ClassFieldTheory the local cohomology inputs, and NeukirchUchida consumes this roadmap. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 2 sources (the §4.2 Check with Ishii2026, §0.6 with SaidiTamagawa2022), none shared beyond notation and formulas; largest share NSW, 16 of 32 locators as recorded before, text and contents not readable; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), the input of the global theorem (the open roadmap NeukirchUchida) and of its m-step solvable form (Saïdi–Tamagawa 2022, read as arXiv v2); rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- Saïdi–Tamagawa 2022, Lemma 1.8, printed page 163 (new at this head): the journal version is behind a paywall; the lemma was read in arXiv v2, and the page is consistent with the journal's range 153–186 but was not read.
- Hoshi–Nishio 2022, Lemma 2.4, page 8 (the page is new at this head): settled as uncertified; no legal text was read.
- NSW 12.1.9, (7.5.14) and VII §5, pp. 422–423: no legally readable text of the book; the reading of (7.5.14) rests on Ishii's restatement of it.
- Jarden–Ritter 1979, Uchida 1977 and `adamtopaz/NeukirchUchida`: as in the previous review; none bears on a changed passage.

## Source issues

- **Error** in NSW at VII §5, pp. 422–423: the source says a free-operator-group automorphism descends and yields a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that the proposed automorphism fails to preserve the relation kernel, so this construction does not descend; affects the proof; corrected in print at the authors' errata, entry "p. 422–423". Retained from the previous review; Ishii2026 Theorem 1.3, p. 2, shows the obstruction, and the book itself was not read.

## For the human reviewers

- Provenance in `TauCetiRoadmap/DecompositionGroupsOfNumberFields/README.md` states an agreement to use `adamtopaz/NeukirchUchida` and an Apache-2.0 licence. The repository was not read and its Lean statements were not compared.
- NSW supplies the largest share of external locators, 16 of 32. Its text and contents were unavailable, so wording and arrangement were not compared with it.
- Ishii2026 is an unrefereed note on its author's page, cited in the Check of §4.2; the authors' errata to NSW confirm its point, and LocalAnabelianGeometry on main records the correction too.
