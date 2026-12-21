# GATE-SkeinLasagnaModules~2: answers to review comment-7886300103

The comment is an AI review of `3e1bb09` (the pull request head is now `596dc5d`). It has one finding
(F01, H01), one small correction (C01, H02), one format note (N01, H03), one question (H04), one item
for the human reviewers (H05) and one source issue (H06). The repairs are in commit `4410b8217` on the
pull-request branch, which is not pushed. That commit changes only
`TauCetiRoadmap/SkeinLasagnaModules/README.md`.

## H01 (tauceti-roadmap-app[bot]) — already satisfied: README §§1.3, 1.4, 2.4 and 7.1, *Needs:* lines, since `596dc5d`

Commit `596dc5d` restored the plain form on all four lines. At the head they read
"GlNLinkHomologyFunctoriality §§0.2, 6.2–6.3, 7.2–7.3, 8.1, 8.3" (§1.3), "GlNLinkHomologyFunctoriality
§§6.2, 7.4, 8.3, 9.1" (§1.4), "GlNLinkHomologyFunctoriality §8.1" (§2.4) and "GlNLinkHomologyFunctoriality
§§4.3, 7.1–7.2; EquivariantKhovanovHomology §§5.3–5.4; EquivariantKhovanovHomology Layer 7" (§7.1).
No "the X roadmap §" form is left anywhere in the README. The repository's *Needs:* reader
(`read_citations` of `.github/scripts/gen_umbrella.py`) returns every edge the review lists:
- §1.3: 7 GlNLinkHomologyFunctoriality sections, plus EquivariantGlNLinkHomology §1.1, KhovanovHomology §5.4 and GeometricTopology §3.3;
- §1.4: GlNLinkHomologyFunctoriality §§6.2, 7.4, 8.3, 9.1 and EquivariantGlNLinkHomology §6.1;
- §2.4: GlNLinkHomologyFunctoriality §8.1 and GeometricTopology §3.3;
- §7.1: GlNLinkHomologyFunctoriality §§4.3, 7.1, 7.2, EquivariantKhovanovHomology §§5.3, 5.4 and EquivariantKhovanovHomology Layer 7.

The section check now reads the two open suppliers at their heads (#3771 at `06b9950`, #3774 at
`3948207`) and reports 0 findings.

## H02 (tauceti-roadmap-app[bot]) — already satisfied: the live pull-request description, paragraph on the *Needs:* lines of §§1.3, 1.4, 2.4 and 7.1

The sentence C01 objects to ("The section check resolves a roadmap's name only among the roadmaps in
the branch …") is no longer in the description. The paragraph now reads: "The *Needs:* lines of
§§1.3, 1.4, 2.4 and 7.1 cite these two open roadmaps by section (`GlNLinkHomologyFunctoriality §n`,
`EquivariantKhovanovHomology §n`); every cited id exists at their heads, which merge first." This is
the content of C01's proposed text, and it is true at `596dc5d` (see H01).

## H03 (tauceti-roadmap-app[bot]) — applied

§5.3 now states Theorem 3.10 with its classes and attaching data. Old text: "`S₀^𝓗(W₄; L)` is the quotient of the cabled module of `W₁` by
the three-handle coequalizers". New text:
- the handle data: two-handles along a framed link `K ⊂ ∂W₁`, three-handles along spheres `S₁, …, S_p ⊂ ∂W₂`, and `L ⊂ ∂W₄` drawn in `∂W₁` disjoint from `K` and the `S_j`;
- for `α' ∈ H₂^L(W₄) ≅ H₂^L(W₂)/([S₁], …, [S_p])`, `S₀^𝓗(W₄; L, α')` is the quotient of `⨁_α S₀^{𝓗,α}(W₁; K, L)`, summed over the classes `α ∈ H₂^L(W₂)` reducing to `α'`;
- the component `η` of §5.2 is determined by `α` because `H₂(W₁) = 0`;
- the relations are the three-handle coequalizer relations of the `S_j`, transported through the isomorphisms of §5.2.

This follows Manolescu–Walker–Wedrich, *Skein lasagna modules and handle decompositions*,
Theorem 3.10 (printed pp. 14–15; mww2 lines 677–696), and the paragraph after their Theorem 3.2,
which drops `η` (mww2 lines 417–437). The source's relations (14)–(15) are the gl(N) form of
these coequalizer relations (their proof, via (11), (13) and (16)). The README keeps the form for
every `𝓗`, which is what Theorem 3.7 and §5.2 give.

## H04 (tauceti-roadmap-app[bot]) — applied

Yes: agreement on a closed 3-ball containing the link is meant, and §1.3 now says so. Old text (README
§1.3, first bullet): "diffeomorphisms of the balls onto `ℝ³` that agree near the links". New text:
"… that agree on closed 3-balls containing the links (the disc theorem of GeometricTopology §3.3)".

The disc theorem of GeometricTopology §3.3 gives such pairs:
- For `ι`: given `φ : D' → ℝ³` and a closed ball `C ⊂ D'` around `L`, extend `φ|_C ∘ (ψ₀|_C)⁻¹` to a diffeomorphism of `ℝ³` and compose it with any `ψ₀ : D → ℝ³`.
- For `μ`: choose `ψ` on `D` first and each `φⱼ` on `Dⱼ` the same way. The disjoint balls `ψ(Cⱼ)` then make `ψ(L₁ ⊔ L₂)` a split link, as GlNLinkHomologyFunctoriality §6.2 needs.

The result does not depend on the choice:
- Two choices made on balls `C₀` and `C₁` are both compared with a third choice made on one closed ball containing `C₀ ∪ C₁`.
- Two choices on the same ball `C` differ by a diffeomorphism of `ℝ³` that fixes `φ₀(C)`. The group `π₀ Diff(ℝ³ rel D³)` is the cokernel of `π₁ Diff⁺(ℝ³) → π₁ Emb⁺(D³, ℝ³) ≅ ℤ/2`, which is onto (the rotation loop), so the group is trivial. The comparing path can therefore fix the link, and its trace is `L × [0, 1]`.

With agreement only on a neighbourhood of `L`, the difference lies in `π₀ Diff(ℝ³ rel ν(L))`. That
group comes from loops of links, for example the loop that passes one summand of `K₁ # K₂` through
the other. No supplier proves that these loops act trivially on `KhR_N`, so the review's concern
was right.

## H05 (tauceti-roadmap-app[bot]) — answered: question

Neither preprint has a published version. The arXiv abstract pages of 2402.10452 (Ren–Willis: v1
February 2024, v3 18 December 2025) and 2401.06600 (Morrison–Walker–Wedrich, *Invariants of
surfaces*: v3 5 March 2026, v4 10 December 2026) show no journal reference and no journal DOI.

README References already cites both by their versioned arXiv ids ("arXiv:2402.10452v3 … cited in the
numbering of v3", "arXiv:2401.06600v3"). Those versions are legal open-repository sources, and the
locators refer to them. A journal reference can be added when one appears.

## H06 (tauceti-roadmap-app[bot]) — already satisfied: README Summary, Conventions 5 and §3.1 put the surface in `W ∖ ⋃ int Bᵢ`

The misprint is confirmed. Morrison–Walker–Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky
link homology*, Definition 5.3 (printed p. 22; mww line 1059) has "`X∖⊔ᵢBᵢ`" for the complement of the
input balls in `W`. The README never copies it:
- the Summary has "`Σ` properly embedded in `W ∖ ⋃ int Bᵢ`";
- Conventions 5 has "`Σ ⊂ W ∖ ⋃ int Bᵢ`";
- §3.1 has "a framed surface `Σ ⊂ W ∖ ⋃ int Bᵢ`".

The README cites Definition 5.3 only for the degree of a filling (Conventions 7), and that part has
no misprint.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.3: `ι` through `φ : D' → ℝ³`, `ψ : D → ℝ³` agreeing on a closed ball `C ⊃ L` | `L = ∅`; `D' = D`; balls `C₀ ≠ C₁` | `L = ∅`: both sides `≅ R` by the unit, and `ι` is the identity there. `D' = D`: the pair `(φ, φ)` gives `ι = id`, as transitivity forces (`ι ∘ ι = ι`, invertible). `C₀, C₁`: a third ball `C₂ ⊇ C₀ ∪ C₁` exists because `C₀ ∪ C₁` is compact in `D' ≅ ℝ³` | holds | "near the links" → "on closed 3-balls containing the links" |
| same, independence for one ball | difference `g` fixing `φ₀(C)` | `π₁ Emb⁺(D³, ℝ³) ≅ π₁ SO(3) = ℤ/2`, hit by the rotation loop of `Diff⁺(ℝ³)`, so `π₀ Diff(ℝ³ rel D³) = 0`; the trace is `L × [0, 1]` | holds | none further |
| same, with agreement only near `L` (the wording before) | `L = K₁ # K₂`, `g` realising the summand-swap loop and fixing `ν(L)` | the class of `g` in `π₀ Diff(ℝ³ rel ν(L))` is nontrivial, and its action on `KhR_N` is proved by no supplier | not shown independent | repaired as above |
| §1.3: `μ` for disjoint `D₁, D₂ ⊂ D` | `ψ` chosen first, then `φⱼ` with `φⱼ|_{Cⱼ} = ψ|_{Cⱼ}` | `ψ(C₁) ∩ ψ(C₂) = ∅`, so `∂ψ(C₁)` separates and `ψ(L₁ ⊔ L₂)` is split (GlNLinkHomologyFunctoriality §6.2) | holds | none |
| §5.3: Theorem 3.10 | `m = 0` | `W₁ = B⁴`, `H₂ = 0`: `η` is determined | holds | restated |
| same | `n = 0` | `K = ∅`, and the cabled module is `S₀^𝓗(W₁; L)` (the first Check of §5.2) | holds | — |
| same | `p = 0` | no relations; `H₂^L(W₄) = H₂^L(W₂)`, so the theorem is §5.2 plus §4.2 | holds | — |
| same | `S² × D²` plus a three-handle along `S² × {p}` (Example 3.8) | `H₂(W₂) = ℤ` and `[S₁] = 1`, so `⟨0⟩ = ℤ`. Quotient of `ℤ[A₁, …, A_{N−1}, A₀^{±1}]` by `A₀ = 1, A_k = 0` is `ℤ = KhR_N(∅) = S₀^N(B⁴; ∅)` (§§4.1, 6.2) | holds | — |
| same, the class isomorphism | exact sequence of `(W₃, W₂, L)` | `H₃(W₃, W₂) ≅ ℤ^p → H₂(W₂, L) → H₂(W₃, L) → H₂(W₃, W₂) = 0`; the generators map to `[S_j]`; four-handles: `H₃(W₄, W₃) = H₂(W₄, W₃) = 0`. `H₁(W₂) ≅ H₁(W₄)`, so `H₂^L(W₂) = ∅` iff `H₂^L(W₄) = ∅` | holds | — |
| same, `η` determined by `α` | `0 = H₂(W₁) → H₂(W₁, L ∪ ν(K)) → H₁(L ∪ ν(K))` | injective; the image is `[L] ⊕ ∂α` | holds | — |
| same, `L` drawn in `∂W₁` | general position in `∂W₄` | belt circles of two-handles: `1 + 1 < 3`; belt spheres of three-handles are points | holds | — |

## Checks run

- Sources: Manolescu–Walker–Wedrich arXiv:2206.04616v2 (as `mww2`) and Morrison–Walker–Wedrich
  arXiv:1907.12194v3 (as `mww`) were read through the sources service from arXiv. The roadmap has
  no `sources.toml` and this job edits none. No text is missing, so there is no
  `needs-references.toml`.
- Suppliers read at their heads or at the merge base: GlNLinkHomologyFunctoriality §§8.1–8.3 at
  `06b9950`, and GeometricTopology §3.3 at the merge base `3a1299edd`. §3.3 has the disc theorem for
  arbitrary centres and the restriction fibration.
- `Suggested.lean` declares nothing, unchanged since the last round. No declaration exists to
  `#check`, and there are no elaborated signatures. No Lean name was added to the README.
- Ownership: the repairs add no construction. The restated Theorem 3.10 stays inside §5.3, which
  this roadmap owns (Scope and ownership, Layer 5).

## Build

`lake build TauCetiRoadmap.SkeinLasagnaModules.Suggested`: `Build completed successfully (18358 jobs).`

## Gate

After the commit:

    gate SkeinLasagnaModules: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The gate also printed two notes, neither a finding: the form note on `import Mathlib`, and the
section check reading the two open suppliers at their heads.

Dependency check (`gate --depcheck … --movable --pr 3777`):

    depcheck: 58 roadmaps, 205 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --pr 3777 --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlNLinkHomologyFunctoriality (#3771 at 06b9950); EquivariantKhovanovHomology (#3774 at 3948207)
    sections: 0 finding(s) against 3a1299edd9bc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
