# Review of MotivicEtaleKTheory (pull request #7211 at 30b2650)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f50dae0`. The change is one rewritten ownership sentence in Scope and ownership; it was checked against KTheoryFiniteLocalFields and NormResidueIsomorphism at this head, together with the untouched passages that cite KTheoryFiniteLocalFields §3.0a and SchemeKTheoryOperations §6.9, which this pull request revises. There is no finding, so the folder is accepted. Three small corrections concern the rewritten sentence and the description's account of it: "the field diagonal" now names two different maps in one section, the sentence omits KTheoryFiniteLocalFields §3.0b, and the description says more than the sentence does. One small correction and one format note concern untouched text, for a separate pull request. The previous review had no finding to repair, and its small corrections stand as below, since the head is unchanged. Nothing is left for a human to decide.

## C01 — In the rewritten sentence "the field diagonal" is a different map from the "field diagonal" two paragraphs above, so the section gives that name two owners

In Scope and ownership (line 672) the new text reads "KTheoryFiniteLocalFields §§3.0–3.0a owns the field diagonal". The same section (line 664) and the KTheoryFiniteLocalFields contract (line 698) say that §6.10 "exports the field diagonal diagonalChernMilnor". A reader cannot tell which section owns the object. The two are different maps: §3.0a's is the identification `Hⁿ(F,ℤ(n)) ≃ Kₙᴹ(F)` (its "Motivic comparison foundations"), while §6.10's is the Chern map `c_(n,n): Kₙ(F) → Kₙᴹ(F)`, whose composite with the symbol map is multiplication by `(−1)ⁿ⁻¹(n−1)!`: for n = 3 that is 2, which is zero on `K₃ᴹ(ℚ) = ℤ/2`, so it is not an identification. The text on `main` said "field-diagonal … comparison" and did not collide. A repair: "KTheoryFiniteLocalFields §§3.0–3.0a owns the field-diagonal identification `Hⁿ(F,ℤ(n))≃Kₙᴹ(F)`".

## C02 — The sentence gives the norm-residue comparison to NormResidueIsomorphism alone, while on the complexes this roadmap uses it is KTheoryFiniteLocalFields §3.0b

The new text (line 672) reads "and NormResidueIsomorphism §§7.3–7.4 the norm-residue comparison". NormResidueIsomorphism §7.4 is stated on the transfer complexes of MotivesAndAlgebraicCycles §4.4 and gives the quasi-isomorphism of complexes only for a perfect ground field. The quasi-isomorphism `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` on the shared Bloch complexes, over every field, is KTheoryFiniteLocalFields §3.0b at this head, which also identifies it with §7.4 over perfect fields; KTheoryFiniteLocalFields' own contract paragraph says so. Over `𝔽_p(t)` with m prime to p only §3.0b states it. A reader who follows this sentence to find the comparison for the complexes of §§1–2 here lands in the wrong roadmap. A repair: "… and NormResidueIsomorphism §§7.3–7.4 the norm-residue theorem and the Beilinson–Lichtenbaum comparison, whose form on the shared complexes is KTheoryFiniteLocalFields §3.0b."

## C03 — The description says this roadmap names both roadmaps as owners of the comparison; the sentence names KTheoryFiniteLocalFields only for the field diagonal

The description reads: "EllipticKTheory, K3BlochGroups, MotivicEtaleKTheory: ownership and contract sentences name KTheoryFiniteLocalFields and NormResidueIsomorphism as the owners of the comparison". At this head the one changed sentence of this roadmap gives KTheoryFiniteLocalFields "the field diagonal" and NormResidueIsomorphism alone "the norm-residue comparison". With the repair of C02 the description becomes true as written; otherwise it would read "MotivicEtaleKTheory: the ownership sentence names NormResidueIsomorphism §§7.3–7.4 as the owner of the norm-residue comparison".

## C04 — Untouched text: README §3.2 (its *Needs:* line), the Layer 3 Dependencies and the DifferentialGeometry contract (lines 726–736) rest on two statements that no roadmap states

The contract asks a "Part II: Whitney jets and flat functions" of DifferentialGeometry for the Whitney extension theorem with relative Borel extension, and for `I∞(A∩B) = I∞(A) + I∞(B)` for relatively closed real-analytic sets. Both are on `main` already; this pull request did not write them. No such Part II is on `main`, so §3.2's local-resolution route has two inputs with no owner. In a separate pull request, state both as new sections at the end of the DifferentialGeometry layer whose subject they are and cite those sections; or, if they are special to this roadmap, state them in Layer 3 here. The README already carries the locators (Burgos94 Theorems 3.1, 3.3–3.5, pp. 72–74).

## N01 — Untouched text: 223 locators of the form "<source id> line N" (103 lines of the README, and the References preface)

An example is "Levine94 Theorem 3.1, p.276, Levine94 line 1210" in §2.2. The line number points into a text extraction a reader does not hold; the theorem number and printed page beside it suffice. In a separate pull request the line-number parts and the preface clause that explains them can go.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: KTheoryFiniteLocalFields §§3.0–3.0a owns the field diagonal | F=ℚ, n=1, n=3 | §3.0a: `H¹(ℚ,ℤ(1))=CH¹(ℚ,1)=ℚ×`, an isomorphism; §6.10 composite (−1)ⁿ⁻¹(n−1)! = 2 at n=3, zero on `K₃ᴹ(ℚ)=ℤ/2` | two maps, one name (lines 664, 672, 698) | C01 |
| Changed sentence: NormResidueIsomorphism §7.3 (Galois symbol bijective, m invertible) | ℝ, m=2, n=2; 𝔽₅, m=2, n=1; 𝔽_p(t), m=p | {−1,−1}↦(−1)∪(−1)≠0, both sides ℤ/2; 𝔽₅×/2=ℤ/2=H¹(𝔽₅,μ₂); `K₁ᴹ/p≠0`, `H¹(F,μ_p)=0`, excluded by hypothesis | §7.3 exists with the needed hypothesis | none |
| Changed sentence: NormResidueIsomorphism §7.4 as owner of the comparison | k=𝔽_p(t), m=ℓ≠p | §7.4 bullet 1 (cohomology groups): every field; bullet 2 (quasi-isomorphism): perfect k only; §3.0b: Bloch complexes, every field | shared-complex form is §3.0b's | C02 |
| KTheoryFiniteLocalFields §3.0b truncation (the statement C02 points to) | ℝ, m=2, i=1, p=3; smooth X, i=1, p=2 | `H³(ℝ,ℤ/2(1))=0`, `H³_ét(ℝ,μ₂)=ℤ/2`; `Pic(X)/m↪H²_ét(X,μ_m)`, cokernel `Br(X)[m]` | truncation and injectivity as stated | none |
| §§2.0a–2.2 (affected: SchemeKTheoryOperations §6.9 now on S of finite Krull dimension) | X=Spec ℤ, 𝔸ⁿ_k | dimensions 1 and n; §2.0a uses §6.9 over regular finite-dimensional X only | uses covered | none |
| §§1.1–2.3 (affected: KTheoryFiniteLocalFields §3.0a revised; tower on smooth separated finite-type X over any field) | 𝔾_m/ℚ; k=𝔽₂ with degrees 2 and 3 | smooth quasi-projective: covered; restriction∘transfer = ×2, ×3 and 3−2=1 kills the cone | uses covered; no use needs the moved comparison | none |
| §3.2 inherited inputs | A={0}⊂ℝ, jet aₖ=(k!)²; A={x=0}, B={y=0}⊂ℝ² | Taylor series diverges, Borel gives a smooth f; \|x\|+\|y\| ≥ √(x²+y²)=d(z,A∩B) | both true, owned by nobody | C04 |
| Locator form | Levine94 Theorem 3.1 | Levine94 line 1210, printed p.276: smooth quasi-projective X, finite set of closed subsets | theorem and page suffice | N01 |
| Suggested.lean (unchanged) | elaboration | exit 0, no output; 57 lines, 0 declarations, docstring lists the unstatable headlines | nothing to probe | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed sentence) | KTheoryFiniteLocalFields §§3.0–3.0a | yes, at this head | yes: §3.0a identifies `Hⁿ(F,ℤ(n))` with `Kₙᴹ(F)` for every field | name collides with §6.10's map (C01) |
| Scope and ownership (changed sentence) | NormResidueIsomorphism §7.3 | yes, added by this pull request | yes: Galois symbol bijective, every field, m invertible, every n | an exclusion, not a supplier |
| Scope and ownership (changed sentence) | NormResidueIsomorphism §7.4 | yes, added by this pull request | on transfer complexes; quasi-isomorphism only over perfect k | shared-complex form is KTheoryFiniteLocalFields §3.0b (C02) |
| §§1.1–1.4, 2.0a–2.3 (affected) | KTheoryFiniteLocalFields §3.0a | yes, revised | yes: cycle complexes, moving, localization, products, transfers, finite-field descent, tower | none |
| §2.0a (affected) | SchemeKTheoryOperations §6.9 | yes, revised | yes: K-representability and several-variable operations on ℤ×Gr over regular finite-dimensional S | none |

- Previous review (same head): no finding; nothing to repair. Its remarks were recomputed and are carried here.
- Merge base against head: 7 layers, none removed, retitled or added; one line of Scope and ownership changed; no heading and no Lean declaration changed.
- Seeded sample: none of the 15 sampled targets lies in the changed sentence; their citations of the two revised supplier sections were checked (table). One source locator read in the text: Levine94 Theorem 3.1.
- Cross-roadmap sections opened at this head: KTheoryFiniteLocalFields §§3.0a, 3.0b, 6.10 and its contract paragraphs; NormResidueIsomorphism §§7.3, 7.4; SchemeKTheoryOperations §6.9 (its diff).
- Library: Suggested.lean has no declaration, so no signature comparison or one-tactic probe applies; `lake env lean` on it exits 0 with no output.
- Dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. NormResidueIsomorphism and KTheoryFiniteLocalFields do not cite this roadmap.
- Automatic checks: all passed at this head. Changes outside the fifteen folders the pull request owns: none.
- Overlap check: read Polylogarithms, SchemeKTheoryOperations and MotivesAndAlgebraicCycles, plus KTheoryFiniteLocalFields and NormResidueIsomorphism at this head; the field-diagonal identification is KTheoryFiniteLocalFields §3.0a's, the norm-residue comparison NormResidueIsomorphism §§7.3–7.4's with its shared-complex form in KTheoryFiniteLocalFields §3.0b; this roadmap claims neither; nothing shared. The open pull request that marks core roadmaps also touches this folder and merges cleanly.
- Downstream use: not repeated; this is a review of a change that states no target.

Source independence: changed passages only; 1 passage compared (the rewritten ownership sentence), which cites and paraphrases no source, so 0 sources, none shared; largest share BF, 74 of 223 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 6–7 build the comparison of higher Chow groups with rational K-theory (Levine 1994, Theorem 3.1) and Beilinson's regulator on higher Chow groups (Burgos Gil–Feliu 2009; Burgos Gil–Feliu–Takeda 2009), consumed by Polylogarithms and BorelRegulators. Rests on the README summary and those sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Levine94 (Astérisque 226, 1994), Burgos94 (Compositio Math. 92, 1994) and DeligneHodgeII (Publ. Math. IHÉS 40, 1971), venues read on their Numdam cover pages; BF and BFT are arXiv preprints read alongside.

## Not verifiable

- Bloch86 §7 and Beilinson85 §§1–2: paywalled, cited by locator only; untouched by the change.
- Levine98: citation waived; it certifies nothing here.

## Source issues

- none

## For the human reviewers

- none
