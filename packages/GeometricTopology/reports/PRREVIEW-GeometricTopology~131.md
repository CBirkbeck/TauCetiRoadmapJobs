# Review of GeometricTopology (pull request #7219 at 6b34b0b)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 196 changed lines since `7aa8c96`. The new §11.6 (microbundles, `BTOP`, the Kirby–Siebenmann class, the stable normal bundle) was read against the survey of Friedl–Nagel–Orson–Powell and Rudyak's text at every locator it gives, and its statements and Checks are true as written. Two findings remain, both about how the section is wired: its *Needs:* line omits the bundle classification and the obstruction theory that its own first paragraph says the proofs use, and the class `ks` is defined through a theorem the section only states. There are two small corrections and two format notes; one question of ownership is left for a human.

## R01 (P2) — §11.6's *Needs:* line omits the bundle classification and the obstruction theory its statements rest on, which two roadmaps on `main` state

The section's first paragraph (line 10575) says "the proofs of its statements use classifying spaces and obstruction theory from roadmaps that consume this one", while its *Needs:* line (line 10654) and the Layer 11 *Dependencies* list only Tau Ceti, Mathlib and §§1.6, 2.1 and 11.1. Work is scheduled from the *Needs:* line, so §11.6 reads as ready once those three sections exist, and whoever takes it must either prove again what other roadmaps own or stop.

Two statements are concerned. The identification of `[B, BTOP(n)]` with isomorphism classes of `ℝⁿ`-bundles (line 10602) is the case `G = TOP(n)` of GeneralizedCohomology §2.9, whose API says that isomorphism classes of numerable principal `G`-bundles correspond to homotopy classes of maps to the join classifier, for every topological group. The lifting criterion for `α` with its `H³(X; ℤ/2)` torsor is the obstruction theory of AlgebraicTopology §8.9 (lifting and sections for Serre fibrations with `n`-simple fibres). The supplier contracts say "The pin does not have the classification of bundles by maps into the classifier" (line 11321) and name no owner for it.

The smallest change: cite GeneralizedCohomology §2.9 and AlgebraicTopology §8.9 on the *Needs:* line, in the Layer 11 *Dependencies* and in the supplier contracts, and reword the sentence of the first paragraph. With the two citations added to a copy of the README, the dependency check and the section check report no cycle and no upward supplier: §2.9 needs CharacteristicClasses C1.1b, AlgebraicTopology Stages 4.5 and 4.8 and LieGroups Layer 2, §8.9 needs AlgebraicTopology §§4.4–4.5, 5.5, 6.1 and 8.1, and none of these needs §11.6. The sentence "Nothing of AlgebraicTopology is consumed here" under *Downstream consumers* (line 10692) then needs the matching change. If you would rather keep GeometricTopology free of these two suppliers, the alternative is to make both statements targets of §11.6 with their proofs' inputs listed; that restates what `main` already has.

## R02 (P2) — The class `ks` is defined through a theorem the section only states, and through a delooping nobody proves

At lines 10615–10619 the text says that `α : BPL → BTOP` "is, up to homotopy, a principal fibration with fibre `TOP/PL`", then "State Kirby and Siebenmann's theorem that `TOP/PL` is an Eilenberg–MacLane space `K(ℤ/2, 3)`", then defines `ks ∈ H⁴(BTOP; ℤ/2)` as the characteristic class of `α`. That class exists only once both facts hold: without `π₃(TOP/PL) = ℤ/2` and the vanishing of the other groups there is no class with `ℤ/2` coefficients in degree four, and without the principal structure (Rudyak takes it from Boardman–Vogt, in the paragraph after (2.8)) there is no torsor of lifts. Neither is a target to prove here, neither is on the *Needs:* line, and no roadmap on `main` or declaration at the pin proves either. So `ks`, the lifting criterion, `ks(M)` and its vanishing on PL manifolds cannot be built from what the section lists, and FourManifolds §3.8, which defines its Kirby–Siebenmann number from this class, inherits a condition that the text does not show.

The smallest change is to say which of two things is meant. Either the principal structure of `α` and the theorem `TOP/PL ≃ K(ℤ/2, 3)` are targets of this section ("Prove", with what the proofs need on the *Needs:* line); or they stay stated, as named propositions, and the text says that `ks`, the lifting criterion, `ks(M)` and the vanishing on PL manifolds are defined and proved under them as hypotheses, so that a consumer sees the condition.

## C01 — The topology of `TOP(n)` at the pin is that of a homeomorphism and its inverse, not the plain compact-open topology

The supplier contracts (line 11314) call `TauCeti.instTopologicalSpaceHomeomorph` "the compact-open topology … a group topology on `X ≃ₜ X` for locally compact `X`", and §11.6 cites FNOP, Definition 6.3, which uses the compact-open topology of maps. At the pin the instance is the topology induced by `f ↦ (f, f⁻¹)` into `C(X, Y) × C(Y, X)` (`Topology/Homeomorph/CompactOpen.lean`), which is what makes inversion continuous for every locally compact `X`. A reader comparing with the source cannot tell that the two are meant to agree. Add "of the map and its inverse" in both places, and, if the comparison with the source matters, say that on `ℝⁿ` this is the compact-open topology of maps.

## C02 — The fingerprint record no longer classifies the change

`goals/fingerprint-changes/garside-braid-linearity.toml` has one entry for GeometricTopology (`sections = 103`, kind editorial), whose note describes the Layer 4 change only. On the merge of this head with `main` the repository's check finds 246 changed units and reads all of them as unclassified, because the entry's digest was computed before §11.6 and the edits to the opening anchor note and to Layer 11. Reading the units whose own text changed (Layer 4, 4.12, Layer 11, 11.2, 11.3 and the two scope and contract units), none requires more or loses a result: each is editorial. Regenerate the entry with `tauceti-roadmap fingerprints --pr 7219 --kinds FILE` and extend the note to the Layer 11 edits.

## N01 — A Check on manifolds with boundary would separate `ks(M)` from the relative invariant of the source

§11.6 allows boundary and defines `ks(M) = τ_M*ks ∈ H⁴(M; ℤ/2)`. For a compact connected 4-manifold with nonempty boundary that group is `H₀(M, ∂M; ℤ/2) = 0`, so the class vanishes: on the `E₈` manifold minus an open ball it is `0`, while the invariant of FNOP §9.2, which lies in `H⁴(M, ∂M; ℤ/2)`, is `1`. Since the `E₈` Check cites FNOP, Theorem 9.2, whose parts (5) and (6) concern manifolds with boundary, a Check saying this would help.

## N02 — Untouched text: Layer 4 still names two layers of TypeAHeckeAlgebras by their former ids

`TauCetiRoadmap/GeometricTopology/README.md`, 4.5 and 4.6 (lines 4201, 4442, 4622) write "H1, H2", "H1–H4a" and "H2", while the *Dependencies* of Layer 4 now writes "TypeAHeckeAlgebras Layers 1 and 2". TypeAHeckeAlgebras records the correspondence, so nothing is unresolved; one wording would save the lookup. For a separate pull request.

## Previous findings

The previous review, of `d9bb79a`, had no finding. Its small correction C01 (the Kirby–Siebenmann bullet of *Scope and ownership* named a contract token no roadmap met) is repaired: the token is gone from the README and the bullet now reads "Its carriers, the stable tangent microbundle, `BTOP`, `BPL`, the class `ks` and its lifting criterion, and the stable normal bundle are stated in Layer 11.6" (lines 11091–11093). Its format note N01 is untouched text and is written again as N02.

## Verified sound

Adversarial table (statements the diff adds or changes, and those the findings touch):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Microbundle; tangent microbundle `M → M × M → M` | `M = ℝⁿ`; a boundary point of a half-space | `(x, y) ↦ (x, y − x)` sends `(x, x)` to `(x, 0)`, commutes with `pr₁`; at a boundary point `{x} × M` is a half-space near `x`, not `ℝⁿ` | definition fails on the boundary; the text passes to `M ∪ ∂M × [0, 1)` | none |
| `TOP(n)` a topological group | `n = 0, 1`; the pin | `TOP(0)` trivial; `TOP(1)`: two components, straight-line homotopy `(1 − s)h ± s·id` stays monotone and onto; pin topology induced by `f ↦ (f, f⁻¹)` | true for the pinned instance | C01 |
| `[B, BTOP(n)]` ↔ `ℝⁿ`-bundles, `B` paracompact Hausdorff | `B = S¹`, `n = 1`; orientation-preserving variant | `[S¹, ℝP^∞] = ℤ/2`: cylinder, Möbius band; with `STOP(1)` contractible classifier: one class | agrees; FNOP Proposition 6.2's proof covers numerable bundles | R01 |
| Kister's theorem (FNOP 6.17) | tangent microbundle of `ℝⁿ` | `F = ℝⁿ × ℝⁿ`, zero section the diagonal | agrees with the source: manifold base, existence and uniqueness | none |
| `α` principal with fibre `TOP/PL`; `ks`; lifts a torsor under `H³` | `X = S³`; `X` a point | `H⁴(S³) = 0`: every map lifts; lifts of the constant map `= [S³, TOP/PL] = ℤ/2 = H³(S³; ℤ/2)`; point: one lift | agrees with Rudyak §20 given both inputs; inputs unowned | R02 |
| `ks(M) = τ_M*ks`, zero on PL manifolds | `ℝⁿ`, `Sⁿ`, `E₈`, `E₈ # E₈`, `E₈` minus a ball | `0`; `0` (`H⁴ = 0` for `n ≠ 4`, `S⁴` PL); `8/8 = 1`; `16/8 = 0 mod 2` with no PL structure, so only one implication, as stated; `H⁴(M) = 0` | true; the one-way statement is the right one | N01 |
| Normal microbundle for `m ≥ 2n + 5`, unique up to isotopy (FNOP 6.20) | `j = 0`, `q = m − n`; `n = 0`, `m = 4` | `q ≥ n + 5 ≥ 5`, `n ≤ q + 1`, `n ≤ q`: existence and uniqueness; `n = 0, m = 4`: `q = 4 < 5`, outside the theorem | bound sufficient | none |
| Embedding `x ↦ (λᵢφᵢ, λᵢ)ᵢ` locally flat | the set `λⱼ > 0` | `(y, t) ↦ (y/t, t)` on `t > 0` turns the image into a graph over `φⱼ`; a graph is flattened by a shear | locally flat | none |
| `ν ⊕ εᵐ' ≅ ν' ⊕ εᵐ` | ranks; `Sⁿ ⊆ ℝⁿ⁺¹` | `ν ⊕ εᵐ' ≅ ν ⊕ τ ⊕ ν' ≅ εᵐ ⊕ ν'`; ranks `(m − n) + m' = (m' − n) + m`; `Sⁿ`: `ν = ε¹`, `τ ⊕ ε¹ = εⁿ⁺¹`, `e(τ_S²) = 2 ≠ 0` | follows from `τ ⊕ ν` trivial | none |
| Contract §6.3: centre of `B_n` is `⟨Δ_n²⟩` for `n ≥ 3` | `n = 2, 3` | `n = 2`: centre `⟨σ₁⟩ ⊋ ⟨σ₁²⟩`; `n = 3`: `Δ² = (σ₁σ₂)³` | bound needed and stated | none |
| Dependencies: "TypeAHeckeAlgebras Layers 1 and 2" | TypeAHeckeAlgebras on `main` | Layer 1 the finite Hecke tower, Layer 2 the Ocneanu trace and braid closure | correct | N02 |

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.12, Layer 4 Dependencies, supplier contract | GarsideTheory §3.2 | yes, at this head | yes: unique left normal form, `inf`, `sup` | monoid with more than one element |
| 4.12, Layer 4 Dependencies, supplier contract | GarsideTheory §3.3 | yes | yes: super summit sets, cycling and decycling | — |
| 4.12, Layer 4 Dependencies, supplier contract | GarsideTheory §6.1 | yes | yes: Garside monoid for spherical type | — |
| 4.12, Layer 4 Dependencies, supplier contract | GarsideTheory §6.2 | yes | yes: centre `⟨Δ^e⟩`, connected graph | — |
| 4.12, Layer 4 Dependencies, supplier contract | GarsideTheory §6.3 | yes | yes: positive braid monoid, positive permutation braids | — |
| Layer 4 Dependencies | TypeAHeckeAlgebras Layers 1 and 2 | yes, on `main` | yes | former H1, H2 |
| 11.6 (prose, where it belongs) | TopologicalManifolds Layers 1, 2 and 5 | yes, at its open head | not a need: that roadmap states the same objects in its §§1.2, 1.3, 1.5, 2.2, 5.2 | see the Overlap check |
| 11.6 and Downstream consumers (consumer) | FourManifolds §§3.5, 3.6, 3.8, 4.2 | yes, on `main` | its contract asks for the tangent microbundle with Kister's bundle, `BTOP(n)`, `BTOP`, `BPL → BTOP` with `ks`, and a proper locally flat embedding with stable normal microbundle: all in 11.6 | FourManifolds still words it as a contract addressed here |
| 11.6 (uncited; R01) | GeneralizedCohomology §2.9, AlgebraicTopology §8.9 | yes, on `main` | they state the classification and the obstruction theory 11.6 uses | not cited |

- Source locators read at the text: 19. FNOP (arXiv 1910.07372v3): Proposition 6.2, Definitions 6.3, 6.9, 6.11, 6.15, 6.18, 6.19, 6.22, Proposition 6.13, Theorems 6.17, 6.20, 9.2(4) (`fnop2019` lines 2509–2822, 3528–3541). Rudyak (arXiv math/0105047v2): (2.6), (2.7) and the paragraph after (2.8), §4 (title), Corollary 8.8, the paragraph before (20.1), (20.1), (20.2), Theorem 20.1 (`rudyak2016` lines 759–806, 1479, 2825–2861). All support the statements as written.
- Library declarations opened at the pin: 8. `TauCeti.instTopologicalSpaceHomeomorph` and `TauCeti.instIsTopologicalGroupHomeomorph` (`Topology/Homeomorph/CompactOpen.lean`, 53 and 119); `TauCeti.MilnorClassifyingSpace`, `TauCeti.MilnorBundleFiber`, `ContinuousMonoidHom.milnorClassifyingSpaceMap` (`Topology/FiberBundle/Principal/MilnorJoin/Bundle.lean`, 68, 400, 637); the contractible total space (`MilnorJoin/Contractible.lean`, 179); `TopCat.singularCohomology` (`AlgebraicTopology/Cohomology/Basic.lean`, 150); `TauCeti.IsLocallyFlat` (`Geometry/Manifold/LocallyFlat/Basic.lean`, 544).
- Cross-roadmap citations resolved: 9 rows above (GarsideTheory at this head; TypeAHeckeAlgebras, FourManifolds, GeneralizedCohomology, AlgebraicTopology on `main`; TopologicalManifolds at its open head).
- Record: merge base against head, 166 insertions and 30 deletions in the README only; two headings added (`### 11.6 …`, `### From TauCetiRoadmap.GarsideTheory`); no layer, item or Lean declaration removed, renumbered or retitled. Nothing else changes outside the pull request's three roadmap folders and its fingerprint record.
- Dependency check: `depcheck: 57 roadmaps, 205 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The check of citation forms on supplier lines: 0 problems.
- Elaboration: `Suggested.lean`, untouched, elaborates with 40 `sorry` warnings, no error and no other warning. The change adds no headline theorem and no Lean declaration.
- Seeded sample: none of the 15 sampled targets lies in a passage the change adds, changes or affects; they were not read again.
- Pull request text: the title and description were read against this head. "`GeometricTopology` also gains §11.6, at the end of Layer 11", the four bullets, the list of adjusted places and "The classification of PL structures in dimension at least five stays outside GeometricTopology" agree with lines 129–131, 10035, 10218–10221, 10572–10657, 10680–10683, 10736, 11088–11100, 11314–11321 and the two new reference entries. Nothing to correct.

Overlap check: read TopologicalManifolds (open), GeometricTopologyPartII (open), FourManifolds, GeneralizedCohomology and AlgebraicTopology (on `main`). Microbundles, `TOP(n)`, Kister's theorem, `BTOP`, the tangent classifier, the stable normal bundle and `ks` are stated both in GeometricTopology §11.6 and in TopologicalManifolds §§1.2, 1.3, 1.5, 2.2 and 5.2 at its open head; GeometricTopology is on `main`, so on merging the open roadmap cites §11.6 or narrows its own sections. The bundle classification is GeneralizedCohomology §2.9's and the lifting obstruction AlgebraicTopology §8.9's (R01). The other open pull requests that change this folder merge cleanly with this one inside it; none adds an id 11.6.

Source independence: changed passages only; 11 passages compared with 2 sources (8 with FNOP, 3 with Rudyak), none shared beyond what a definition forces (the normal microbundle, about a dozen words); largest share FNOP, 12 of the 19 locators of the change; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §11.6 states the carriers of Kirby and Siebenmann's obstruction theory (Foundational Essays, 1977; Rudyak, 2016), which Freedman–Quinn's classification of topological 4-manifolds uses through the Kirby–Siebenmann invariant, as surveyed by Friedl–Nagel–Orson–Powell (2019, §9.2). Rests on the README's §11.6 and on FNOP §§6 and 9.2.

Scope: mainstream mathematics — §11.6's statements are in Kister, Ann. of Math. (2) 80 (1964); Kirby–Siebenmann, Princeton University Press (1977); Stern, Topology 14 (1975); Rudyak, World Scientific (2016). Venues read from FNOP's bibliography; none is the pull request author's.

## Not verifiable

- Kister (1964), Stern (1975), Kirby–Siebenmann's essays and Boardman–Vogt are not in the sources cache; §11.6 cites the first two through FNOP and the last two through Rudyak, and those were read.
- That the pinned topology on `ℝⁿ ≃ₜ ℝⁿ` equals the compact-open topology of maps (C01) is Arens's theorem, recalled and not opened in a source.

## Source issues

- **Misprint** in rudyak2016 at Corollary 8.8, arXiv v2: the source says the space is `K(ℤ/2.3)`, with a full stop; it should be `K(ℤ/2, 3)`; affects nothing.
- **Gap** in rudyak2016 at the proof of Corollary 8.8, arXiv v2: the source says the vanishing follows from a theorem whose number prints as "??" twice; it should be a resolved reference to the theorem on the homotopy groups; affects the proof.
- **Misprint** in fnop2019 at Definition 6.15, printed page 48: the source says the neighbourhood `U` is one of the base space `B`; it should be one of the point `b`; affects nothing.

## For the human reviewers

- Ownership: §11.6 says it "belongs with" TopologicalManifolds, an open roadmap that states the same objects and consumes FourManifolds; FourManifolds on `main` addresses its contract to GeometricTopology. Where the section finally lives is a maintainers' decision.
