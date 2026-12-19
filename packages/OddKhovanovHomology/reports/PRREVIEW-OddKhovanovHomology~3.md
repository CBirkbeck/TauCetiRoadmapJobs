# Review of OddKhovanovHomology (pull request #7187 at 202f119)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 11 lines changed since `ce43b34`: the last bullet of §6.3 now says "pairwise non-isomorphic as graded algebras", which is what its argument by centres in quantum degree `−2` proves, and `metadata.toml` marks the roadmap as core, which is right for a roadmap in low-dimensional topology. There are no small corrections and no format notes. One fact is left for the human reviewers: the functoriality layer rests on a preprint without a journal reference.

## Previous findings

- The previous review, of `ce43b34`, had no finding (no R01, R02, …).
- C01 (small correction, §6.3 separates the algebras as graded algebras only) — repaired: "for `n ≥ 2`, `Hⁿ ⊗ ℤ[i]`, `OH^n_τ` and `OH^n_C ⊗ ℤ[i]` are pairwise non-isomorphic as graded algebras". The repair introduces no new problem: no other sentence of the README, the Lean file or the description states the non-isomorphism.

## Verified sound

| target | instances tried | values computed (roadmap / check) | result |
| --- | --- | --- | --- |
| 6.3, last bullet (non-isomorphism as graded algebras) | `n = 2`: centre of `H² ⊗ ℤ[i]` and of `OH²_τ` in quantum degree `−2`; `z_a = αa₁ + βa₂` against `a₁`, `a₂` | even: rank `3` (centre has ranks `1, 3, 2` in degrees `0, −2, −4`); odd: `z_a ∧ a₁ = −β a₁∧a₂ = 0`, `z_a ∧ a₂ = α a₁∧a₂ = 0`, so rank `0`; a graded isomorphism preserves the centre degree by degree | true as now stated |
| 6.3, third algebra | associativity | `OH^n_C ⊗ ℤ[i]` not associative for `n ≥ 2` (§6.2 Check: `(xy)z = α x(yz)`, `α = ±1`), the other two associative: separated with or without grading | true |
| `metadata.toml` | topic and what the roadmap builds | `math.GT`, link homology: topology, so `core = true` | right |

The rows for the untouched statements stand as in the previous review, of `ce43b34`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.3 | none (own §§6.2, 6.4; Mathlib `GaussianInt`, `ZMod`) | — | — | the changed bullet cites no other roadmap; §6.4 is this roadmap's own |

- Changed passages: one bullet of §6.3 (README lines 747–751) and one line of `metadata.toml`; nothing changed outside the folder.
- Other mentions of the changed statement: none (searched the README, `Suggested.lean` and the description for "isomorphic"); the Summary speaks only of quasi-associativity and the twisted algebra.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (8 theorems); the file did not change since `ce43b34`.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed.
- Pull request text: read against this head; no sentence is contradicted, and the change since the previous head removes or renumbers nothing.
- Overlap check: read KhovanovHomology (main), KhovanovArcAlgebras, AnnularKhovanovHomology, EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, KnottedSurfaceMovies; the only shared object is Khovanov's arc algebra `Hⁿ`, owner KhovanovArcAlgebras (still a pull request, so §6.4 states the two facts used and names it). Unchanged by this head.

Source independence: changed passages only — one passage (the reworded bullet of §6.3) compared with Naisse–Vaz, Proposition 5.21, as read in the previous review; four words added, the roadmap's own; no layer added, removed or reordered, so the arrangement was not compared again. Independent.

Research link: Layers 2–5 build the odd Khovanov homology of Ozsváth–Rasmussen–Szabó (2013), introduced to lift over `ℤ` the branched double cover spectral sequence of Ozsváth–Szabó (2005) (ORS Conjecture 1.9; Layer 8). Layer 7 is Migdail–Wehrli's (2024) proof of Putyra's functoriality conjecture (2014, Conjecture 12.1). This rests on the sources read.

Scope: mainstream mathematics — the headline targets are in Ozsváth–Rasmussen–Szabó (Algebr. Geom. Topol. 13, 2013), Putyra (Banach Center Publ. 103, 2014), Putyra–Shumakovitch (J. Knot Theory Ramifications 25, 2016), Naisse–Vaz (Fund. Math. 241, 2018) and Ozsváth–Szabó (Adv. Math. 194, 2005), venues as on the arXiv records. Functoriality rests on the Migdail–Wehrli preprint; its notions are refereed (Putyra).

## Not verifiable

- The Migdail–Wehrli venue: arXiv:2410.23455v2 carries no journal reference (as in the previous review; not looked up again).
- The ungraded non-isomorphism for `n ≥ 3`: no longer claimed, so not needed.

## Source issues

- **Misprint** in Naisse–Vaz at Theorem 5.13, p. 29: the source says the twist is defined on `N₂(G² × ℤ)`; it should be `N₂(Gⁿ × ℤ)`, as the proof and Lemma 5.12 use; affects nothing.

## For the human reviewers

- The functoriality headline (Layer 7) and the type `X`/`Y` comparison (§3.5) rest on Migdail–Wehrli, arXiv:2410.23455v2, which has no journal reference. The notions it uses are in Putyra (Banach Center Publ. 103, 2014) and Ozsváth–Rasmussen–Szabó (Algebr. Geom. Topol. 13, 2013).
