# Review of MotivicEtaleKTheory (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** An incremental re-review of 3 changed lines since `30b2650`: the ownership sentence of Scope and ownership was rewritten as the previous review's C01 and C02 proposed, and `metadata.toml` gained `core = true`, as on `main`. The rewritten sentence was checked against KTheoryFiniteLocalFields §§3.0a and 3.0b and NormResidueIsomorphism §§7.3 and 7.4 at this head and is correct; the description's sentence about this roadmap is now true. There is no finding, so the folder is accepted. One small correction and one format note remain, both on untouched text and for a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: README §3.2 (its *Needs:* line), the Layer 3 Dependencies and the DifferentialGeometry contract (lines 726–736) rest on two statements that no roadmap states

The contract asks a "Part II: Whitney jets and flat functions" of DifferentialGeometry for the Whitney extension theorem with relative Borel extension, and for `I∞(A∩B) = I∞(A) + I∞(B)` for relatively closed real-analytic sets. Both are on `main` already; this pull request did not write them. No such Part II is on `main`, so §3.2's local-resolution route has two inputs with no owner. In a separate pull request, state both as new sections at the end of the DifferentialGeometry layer whose subject they are and cite those sections; or, if they are special to this roadmap, state them in Layer 3 here. The README already carries the locators (Burgos94 Theorems 3.1, 3.3–3.5, pp. 72–74).

## N01 — Untouched text: 223 locators of the form "<source id> line N" (103 lines of the README, and the References preface)

An example is "Levine94 Theorem 3.1, p.276, Levine94 line 1210" in §2.2. The line number points into a text extraction a reader does not hold; the theorem number and printed page beside it suffice. In a separate pull request the line-number parts and the preface clause that explains them can go.

## Previous findings

The previous review, of `30b2650`, had no finding (no R-numbered remark). Its small corrections at this head:

- C01 (two maps called "the field diagonal") — repaired: line 672 now reads "KTheoryFiniteLocalFields §§3.0–3.0a owns the field-diagonal identification Hⁿ(F,ℤ(n))≃Kₙᴹ(F)"; lines 664 and 698 keep "field diagonal" for §6.10's Chern map alone.
- C02 (shared-complex form of the comparison omitted) — repaired: "NormResidueIsomorphism §§7.3–7.4 the norm-residue theorem and the Beilinson–Lichtenbaum comparison, whose form on the shared complexes is KTheoryFiniteLocalFields §3.0b".
- C03 (description says both roadmaps are named as owners of the comparison) — repaired by the repair of C02: the sentence now names both.
- C04 (inherited DifferentialGeometry inputs) — not repaired, untouched text: C01 above.
- N01 (line-number locators) — not repaired, untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: KTheoryFiniteLocalFields §§3.0–3.0a owns the identification `Hⁿ(F,ℤ(n)) ≃ Kₙᴹ(F)` | F=ℚ, n=0, 1; n=3 against §6.10's map | n=0: ℤ=ℤ; n=1: `CH¹(ℚ,1)=ℚ×=K₁ᴹ(ℚ)`; §6.10 composite (−1)ⁿ⁻¹(n−1)! = 2 at n=3, zero on `K₃ᴹ(ℚ)=ℤ/2`, so a different map | §3.0a ("Motivic comparison foundations") states it for every field and n≥0; names no longer collide | none |
| Changed sentence: NormResidueIsomorphism §7.3 the norm-residue theorem | ℝ, m=2, n=2; 𝔽₅, m=2, n=1; 𝔽_p(t), m=p | {−1,−1}↦(−1)∪(−1)≠0, both sides ℤ/2; 𝔽₅×/2=ℤ/2=`H¹(𝔽₅,μ₂)`; m=p excluded by "m invertible in F" | §7.3 states the Galois symbol bijective, every field, every n≥0 | none |
| Changed sentence: NormResidueIsomorphism §7.4 the Beilinson–Lichtenbaum comparison | ℝ, m=2, q=1, p=3; k=𝔽_p(t), m=ℓ≠p | `H^{3,1}(ℝ,ℤ/2)=0` against `H³_ét(ℝ,μ₂)=ℤ/2`: only p≤q+1 claimed; quasi-isomorphism of transfer complexes for perfect k only | §7.4 states it as described | none |
| Changed sentence: "whose form on the shared complexes is KTheoryFiniteLocalFields §3.0b" | k=𝔽_p(t), m=ℓ≠p; separably closed F; smooth X, i=1, p=2 | §3.0b: Bloch complexes, every field, no perfectness; `H^p(F,ℤ/m(i))=0` for 0<p≤i; `Pic(X)/m ↪ H²_ét(X,μ_m)` | §3.0b states the quasi-isomorphism and its agreement with §7.4 over perfect fields | none |
| `metadata.toml`: `core = true` | topic `math.AG`; the file on `main` | algebraic geometry is a core area; `main` has the same two lines | correct; no difference from `main` | none |
| §3.2 inherited inputs (C01) | A={0}⊂ℝ, jet aₖ=(k!)²; A={x=0}, B={y=0}⊂ℝ² | Taylor series diverges, Borel gives a smooth f; \|x\|+\|y\| ≥ √(x²+y²)=d(z,A∩B) | both true, owned by nobody | C01 |

The rows of the previous review for untouched statements stand as in that review, of `30b2650`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed sentence) | KTheoryFiniteLocalFields §§3.0–3.0a | yes, at this head | yes: §3.0a identifies `Hⁿ(F,ℤ(n))` with `Kₙᴹ(F)` for every field F and n≥0, with §3.0's Milnor package | an ownership statement, not a supplier edge |
| Scope and ownership (changed sentence) | NormResidueIsomorphism §7.3 | yes, added by this pull request | yes: Galois symbol an isomorphism, every field, m invertible, every n≥0 | an exclusion from this roadmap's scope |
| Scope and ownership (changed sentence) | NormResidueIsomorphism §7.4 | yes, added by this pull request | yes: isomorphism for p≤q, injective for p=q+1; quasi-isomorphism over perfect k | none |
| Scope and ownership (changed sentence) | KTheoryFiniteLocalFields §3.0b | yes, added by this pull request | yes: `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` on the Bloch complexes over every field, identified with §7.4 over perfect fields | none |

- Changed passages: one sentence of Scope and ownership (line 672) and one line of `metadata.toml`; no heading, section, target, source or Lean declaration changed. The seeded sample does not fall in the changed sentence.
- Cross-roadmap sections opened at this head: KTheoryFiniteLocalFields §§3.0, 3.0a, 3.0b; NormResidueIsomorphism §§7.3, 7.4. Since `30b2650` the pull request also changed those two READMEs; the four sections still carry these ids and statements.
- Description against the head: "ownership and contract sentences name KTheoryFiniteLocalFields and NormResidueIsomorphism as the owners of the comparison" is true of line 672 as it now stands. Against `main` the folder differs by that one line only.
- Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MotivicEtaleKTheory/Suggested.lean` exits 0 with no output; the file is unchanged and has no declaration, so no signature comparison or one-tactic probe applies.
- Automatic checks: all passed at this head. Changes outside the folders and the record file the pull request owns: none. No unit of this folder changes fingerprint.
- Overlap check: read Polylogarithms, SchemeKTheoryOperations and MotivesAndAlgebraicCycles (as in the previous review), plus KTheoryFiniteLocalFields and NormResidueIsomorphism at this head; the field-diagonal identification is KTheoryFiniteLocalFields §3.0a's, the norm-residue theorem and comparison NormResidueIsomorphism §§7.3–7.4's with the shared-complex form in KTheoryFiniteLocalFields §3.0b; this roadmap claims none of them; nothing shared. No other open pull request changes this folder.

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
