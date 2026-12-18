# Review of MotivicEtaleKTheory (pull request #7211 at 30b2650)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f50dae0`. That is the one rewritten ownership sentence in Scope and ownership. It was checked against KTheoryFiniteLocalFields and NormResidueIsomorphism at this head. The passages citing KTheoryFiniteLocalFields §3.0a and SchemeKTheoryOperations §6.9, both of which this pull request revises, were checked too, and all of them still hold. There is no finding, so the folder is accepted. Two small corrections concern the rewritten sentence: "the field diagonal" now names a different map from the one the same section gives that name to, and the sentence leaves out KTheoryFiniteLocalFields §3.0b, which owns the comparison on the complexes this roadmap uses. Two further small corrections concern untouched text, for a separate pull request: the two supplier gaps inherited from main, and the extraction line numbers used as locators. There are no format notes and nothing is left for a human to decide. The previous review raised no open finding.

## C01 — In the rewritten sentence, "the field diagonal" names a different map from the "field diagonal" two paragraphs above, so the section names two owners for it

In Scope and ownership (line 672) the new text reads "KTheoryFiniteLocalFields §§3.0–3.0a owns the field diagonal". But line 664 of the same section, and the KTheoryFiniteLocalFields contract at line 698, give "the field diagonal" to the map diagonalChernMilnor that KTheoryFiniteLocalFields §6.10 exports. A reader is now told that two different sections own "the field diagonal". They are different maps:

- §3.0a's object is the identification `Hⁿ(F,ℤ(n)) ≃ Kₙᴹ(F)` (its "Motivic comparison foundations").
- §6.10's object is the Chern map `c_(n,n): Kₙ(F) → Kₙᴹ(F)`. Composed with the symbol map it is multiplication by `(−1)ⁿ⁻¹(n−1)!`, which is 2 for n = 3 and therefore zero on `K₃ᴹ(ℚ) = ℤ/2`.

The text on `main` avoided the clash by saying "field-diagonal … comparison". One possible repair: "KTheoryFiniteLocalFields §§3.0–3.0a owns the field-diagonal identification `Hⁿ(F,ℤ(n))≃Kₙᴹ(F)`".

## C02 — The sentence gives the norm-residue comparison to NormResidueIsomorphism alone, but on the complexes this roadmap uses that comparison is KTheoryFiniteLocalFields §3.0b

At line 672 the new text gives NormResidueIsomorphism §§7.3–7.4 "the norm-residue comparison", which is not the whole story. NormResidueIsomorphism §7.4 works on the transfer complexes of MotivesAndAlgebraicCycles §4.4, and gives the quasi-isomorphism of complexes only over perfect fields. The statement `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` on the shared Bloch complexes over every field is KTheoryFiniteLocalFields §3.0b at this head. That section also identifies it with §7.4 over perfect fields, and both KTheoryFiniteLocalFields' own ownership paragraph and the revised EllipticKTheory sentence name §3.0b. Over `𝔽_p(t)` with m prime to p, only §3.0b states the quasi-isomorphism. A repair would be: "… and NormResidueIsomorphism §§7.3–7.4 the norm-residue theorem and the Beilinson–Lichtenbaum comparison, whose form on the shared complexes is KTheoryFiniteLocalFields §3.0b."

With that repair, this sentence of the description becomes true for this roadmap as well: "EllipticKTheory, K3BlochGroups, MotivicEtaleKTheory: ownership and contract sentences name KTheoryFiniteLocalFields and NormResidueIsomorphism as the owners of the comparison". At this head, MotivicEtaleKTheory names KTheoryFiniteLocalFields only for the field diagonal. If the README stays as it is, the description should say so instead.

## C03 — Untouched text: README §3.2 (its *Needs:* line, line 315), the Layer 3 Dependencies (line 368) and the DifferentialGeometry contract (lines 726–736) keep the two supplier gaps inherited from `main`

The contracts ask a "Part II: Whitney jets and flat functions" of DifferentialGeometry for two statements:

- the Whitney extension theorem, including relative Borel extension;
- `I∞(A∩B) = I∞(A) + I∞(B)` for relatively closed real-analytic sets.

No such Part II is on `main` or in an open pull request, and DifferentialGeometry on `main` states neither (its Whitney items are approximation and embedding). So §3.2's smooth local-resolution route rests on two statements that no roadmap states. In a separate pull request, state both as new sections at the end of the DifferentialGeometry layer whose subject they are, and cite them; or, if they are special to this roadmap, state them in Layer 3 here. The README already gives the locators: Burgos94 Theorems 3.1 and 3.3 (pp. 72–73) and Theorems 3.4–3.5 (pp. 73–74).

## C04 — Untouched text: throughout the README, 223 locators of the form "<source id> line N" (on 103 lines, and in the References preface) point into a text extraction that a reader of the published paper does not have

An example is "Levine94 Theorem 3.1, p.276, Levine94 line 1210" in §2.2. The theorem number and the printed page are what a reader can find. The line number refers to a private extraction, and the References preface states as much ("source line references identify the legal extracted copies"). In the cases checked, the theorem or page is already given beside the line number, so in a separate pull request the "<source id> line N" parts and that preface clause can be deleted with no loss. Where a line number stands alone, it should be replaced by the theorem, equation or printed page.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed sentence: KTheoryFiniteLocalFields §§3.0–3.0a owns the field diagonal | F=ℚ, n=1 and n=3 | §3.0a iso: n=1 gives `CH¹(ℚ,1)=ℚ×`; §6.10 composite (−1)ⁿ⁻¹(n−1)!: n=3 gives 2, zero on `K₃ᴹ(ℚ)=ℤ/2` | two different maps share the name (lines 664, 672, 698) | C01 |
| Changed sentence: NormResidueIsomorphism §7.3, Galois symbol bijective | F=ℝ, m=2, n=2; F=𝔽₅, m=2, n=1; F=𝔽_p(t), m=p | {−1,−1}↦(−1)∪(−1)≠0, both ℤ/2; 𝔽₅×/2=ℤ/2=H¹(𝔽₅,μ₂); `K₁ᴹ/p≠0`, `H¹(F,μ_p)=0`: excluded by "m invertible" | §7.3 carries the needed hypothesis | none |
| Changed sentence: NormResidueIsomorphism §7.4 as owner of the comparison | k=𝔽_p(t), m=ℓ≠p, quasi-isomorphism of complexes | §7.4 second bullet needs k perfect: not given; KTheoryFiniteLocalFields §3.0b: given on Bloch complexes, every field | shared-complex form is §3.0b's | C02 |
| KTheoryFiniteLocalFields §3.0b truncation (statement the changed text points to) | F=ℝ, m=2, i=1, p=3 | `H³(ℝ,ℤ/2(1))=0` (cohomology in degrees ≤1); `H³_ét(ℝ,μ₂)=ℤ/2` | truncation needed, as stated | none |
| KTheoryFiniteLocalFields §3.0b at p=i+1 | complex Enriques surface X, m=2, i=1 | `Pic(X)/2 ↪ H²_ét(X,μ₂)`, cokernel `Br(X)[2]=ℤ/2` | injective, not bijective, as stated | none |
| §2.2 (affected: KTheoryFiniteLocalFields §3.0a tower now on smooth separated X of finite type) | 𝔾_m over ℚ; regular non-smooth X over 𝔽_p(t) | 𝔾_m smooth quasi-projective: covered; regular non-smooth X falls under §2.3, whose route uses no tower | use covered | none |
| §2.3 (affected: KTheoryFiniteLocalFields §3.0a finite-field descent) | k=𝔽₂, extension degrees 2 and 3 | restriction then transfer is ×2, ×3; 3−2=1 kills the cone integrally; paragraph unchanged at this head | covered | none |
| §2.2 Check (affected: KTheoryFiniteLocalFields §3.0a boundary signs) | {2}·{t} on 𝔾_m/ℚ, residue at t=0 | last-slot residue [2], 2-adic valuation 1; reversed loop −[2]; KTheoryFiniteLocalFields §3.0 Check: {u,π}↦ū | sign convention unchanged | none |
| §2.0a (affected: SchemeKTheoryOperations §6.9 now on S of finite Krull dimension) | X=Spec ℤ; X=𝔸ⁿ_k | dimensions 1 and n; §2.0a already assumes finite-dimensional X | covered | none |
| §3.2 gap: smooth Whitney extension | A={0}⊂ℝ, jet aₖ=(k!)² | series diverges, so not analytic; Borel's lemma still gives smooth f with f⁽ᵏ⁾(0)=(k!)² | true, owned by nobody | C03 |
| §3.2 gap: flat-ideal sum | A={x=0}, B={y=0} in ℝ² | d(z,A)+d(z,B)=\|x\|+\|y\| ≥ √(x²+y²)=d(z,A∩B): regular situation with constant 1 | true, owned by nobody | C03 |
| Locator form (C04) | Levine94 Theorem 3.1 | statement found on printed p.276 (article pp.235–320): smooth quasi-projective X, as §2.1–2.2 use it | page locator suffices | C04 |
| Suggested.lean (unchanged) | elaboration | exit 0, no output, 0 declarations; docstring names 13 unstatable headline groups | nothing to probe | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed sentence) | KTheoryFiniteLocalFields §§3.0–3.0a | yes, at this head | yes: §3.0a identifies `Hⁿ(F,ℤ(n))` with `Kₙᴹ(F)` for every field | name collides with §6.10's map (C01) |
| Scope and ownership (changed sentence) | NormResidueIsomorphism §7.3 | yes, new in this pull request | yes: Galois symbol bijective, every field, m invertible, every n | not a supplier: this roadmap excludes the theorem |
| Scope and ownership (changed sentence) | NormResidueIsomorphism §7.4 | yes, new in this pull request | yes on transfer complexes; quasi-isomorphism only over perfect k | shared-complex form is KTheoryFiniteLocalFields §3.0b (C02) |
| §§1.1–1.4, 2.0a–2.3, 6.1, 6.3 (affected) | KTheoryFiniteLocalFields §3.0a | yes, revised | yes: cycle complexes, moving, localization, products, transfers, finite-field descent, boundary signs, tower on smooth X | no use needs the moved norm-residue comparison |
| §§2.0b, 2.4, 7.1 (unaffected) | KTheoryFiniteLocalFields §6.10 | yes, unchanged | yes: projective bundle and divisor conditions, c_(n,n) | none |
| §§2.0a–2.3 (affected) | SchemeKTheoryOperations §6.9 | yes, revised | yes: K-representability on Sm/S, S regular Noetherian separated of finite Krull dimension | all uses are finite-dimensional |

- Previous review (of the pull request that added the folder): no open finding; nothing to repair.
- Merge base against head, layer by layer: 7 layers, 0 removed, 0 retitled, 0 added; one line of Scope and ownership changed; no heading or declaration changed.
- Seeded sample: none of the 15 sampled targets lies in the changed sentence. Their KTheoryFiniteLocalFields §3.0a and SchemeKTheoryOperations §6.9 citations were checked against this head (table above). Two locators were spot-checked: Levine94 Theorem 3.1 (Levine94 line 1210, printed p.276) and BF Theorem 3.5 (BF line 905).
- Library: no declaration in Suggested.lean, so no `#check @name` comparison and no one-tactic probe applies. `lake env lean` on Suggested.lean: exit 0, no output.
- Dependency check: `depcheck: 42 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. NormResidueIsomorphism does not cite this roadmap. Merge order: this roadmap at 153, KTheoryFiniteLocalFields at 101.
- Gate rerun: every check 0 except the check for changes outside the folder (set aside below). Diff outside the fifteen folders this pull request owns: empty.
- Overlap check: read Polylogarithms, SchemeKTheoryOperations (on main and at this head) and MotivesAndAlgebraicCycles, the three lists, plus KTheoryFiniteLocalFields and NormResidueIsomorphism at this head. Owners: the field-diagonal identification is KTheoryFiniteLocalFields §3.0a; the norm-residue comparison is NormResidueIsomorphism §§7.3–7.4, with its shared-complex form in KTheoryFiniteLocalFields §3.0b. This roadmap claims neither, and MotivesAndAlgebraicCycles defers both to KTheoryFiniteLocalFields. The open pull request that marks core roadmaps also touches this folder and merges cleanly with this one. Nothing shared.
- Downstream use: not repeated, since this is a review of the change and the changed sentence states no target.

Source independence: changed passages only. One passage was compared (the rewritten ownership sentence); it cites and paraphrases no source, so 0 sources. Largest share of the README's locators: BF, 74 of 223. Arrangement not compared, since no layer was added, removed or reordered.

Research link: Layers 2 and 6–7 build the comparison of higher Chow groups with rational K-theory (Levine 1994, Theorem 3.1) and Beilinson's regulator on higher Chow groups, which agrees with the K-theoretic one (Burgos Gil–Feliu 2009, Theorem 3.5; Burgos Gil–Feliu–Takeda 2009). Polylogarithms and BorelRegulators consume it. Rests on the README summary and on those sources at those locators.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Levine94 (Astérisque 226, 1994), Burgos94 (Compositio Math. 92, 1994) and DeligneHodgeII (Publ. Math. IHÉS 40, 1971), venues read on their Numdam cover pages; BF and BFT are arXiv preprints read alongside.

## Not verifiable

- Bloch86 §7 and Beilinson85 §§1–2: uncertified, cited by locator only; untouched by the change.
- Levine98: waived; certifies nothing here.

Automatic checks set aside as false positives: run without the pull request's other folders excluded, the check for changes outside the folder flags 26 files in the fourteen other roadmap folders that this pull request adds or revises. Each of those folders is the pull request's own and has its own review.

## Source issues

- none

## For the human reviewers

- none
