# Review of EllipticKTheory (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 12 changed lines since `f50dae0`. I checked the rewritten ownership bullet and the two rewritten supplier contracts against KTheoryFiniteLocalFields §§3.0a–3.0b and NormResidueIsomorphism §§7.3–7.4 at this head, and every section of this README that cites the material the change moves. There is one finding. The change moves the norm-residue comparison from KTheoryFiniteLocalFields §3.0a to the new §3.0b, but §§5.7 and 5.9 and the Layer 5 Dependencies still cite only §3.0a for the étale comparison of the motivic spectral sequence. There are two small corrections (one about the provenance wording of the new §3.0b contract, the other about the three inherited supplier gaps) and one format note on untouched text. Nothing is left for a human to decide.

## R01 (P2) — §§5.7 and 5.9 still cite KTheoryFiniteLocalFields §3.0a for the étale comparison of the motivic spectral sequence, and after this change §3.0a no longer states it

An implementer of geometricK_galoisModule or positiveK_descent who follows the `*Needs:*` lines finds in §3.0a only the construction of the cycle class map. The section-level edge to §3.0b, and through it to NormResidueIsomorphism §7.3, is missing from the dependency record.

In this pull request, the cycle-class paragraph of KTheoryFiniteLocalFields §3.0a now says that it constructs the map and "proves no bijectivity", and it hands the quasi-isomorphism `ℤ/m(i) ≃ τ_{≤i} Rε_* μ_m^{⊗i}` to the new §3.0b. This README's own revised contracts say the same: lines 2643–2644 ("the norm-residue comparison is its §3.0b") and 2694–2696. Section 5.7 reduces `K_*(X̄; ℚ_ℓ/ℤ_ℓ)` to `Hⁱ(X̄, ℚ_ℓ/ℤ_ℓ(j))` by "the motivic spectral sequence with its étale comparison (KTheoryFiniteLocalFields §3.0a; …)" (line 1266). The argument it follows, the proof of K-book Theorem VI.6.4 (p. 504), gets those E₂ terms from the Norm Residue Theorem VI.4.1 (p. 480). Section 5.9 uses the same spectral sequence with étale E₂ terms: K-book Theorem VI.6.7 (p. 505) has it degenerate by Lemma VI.6.6. These lines are untouched, but the change moved what they cite. In the same pull request, the K3BlochGroups revision added §3.0b to its `*Needs:*` line for this reason.

The smallest repair is to add "KTheoryFiniteLocalFields §3.0b" in four places:
- the parenthesis at line 1266;
- the `*Needs:*` of geometricK_galoisModule (line 1275);
- the `*Needs:*` of §5.9 (line 1335);
- the Layer 5 Dependencies (line 1433).

## C01 — The new contract line says NormResidueIsomorphism states the comparison "on these complexes", but it states it on the transfer complexes

In the KTheoryFiniteLocalFields paragraph of the supplier contracts (lines 2694–2696), §3.0b is described as "proved in NormResidueIsomorphism §§7.3–7.4 and stated there on these complexes". The comparison is not stated there on these complexes:
- NormResidueIsomorphism §7.4 states the comparison on the complexes of MotivesAndAlgebraicCycles §4.4. Its own scope section says that KTheoryFiniteLocalFields §3.0b proves the form on Bloch's complexes.
- §3.0b derives that form over every field from NormResidueIsomorphism §7.3 through Geisser–Levine's theorem. It identifies the result with §7.4 only over perfect fields.

A reader who looks in NormResidueIsomorphism for the Bloch-complex statement will not find it. Would "derived there from NormResidueIsomorphism §7.3 and identified with NormResidueIsomorphism §7.4 over perfect fields" serve? The bullet at line 2473 ("which NormResidueIsomorphism §§7.3–7.4 proves") reads correctly as a statement about the comparison in general and can stay.

## C02 — The three supplier gaps inherited from main remain, two of them on lines this change rewrites

`gap:field-motivic-comparisons` (MotivesAndAlgebraicCycles §§4.4, 4.7–4.8), `gap:motivic-k-comparisons` (SchemeKTheoryOperations §§4.5, 6.9) and `gap:general-scheme-adams-pullback` (SchemeKTheoryOperations §6.8) stand in the ownership bullet (line 2473) and in the "What SchemeKTheoryOperations must provide" paragraphs (lines 2632–2644). The change re-touches two of these lines but introduces none of the gaps, so this does not block. The repair, when the roadmap is next revised, is to state each requirement in its supplier as a new section at the end of the layer whose subject it is (or here, if it is special to this roadmap), and cite that section.

## N01 — Untouched text: names that appear in code font in the KTheoryFiniteLocalFields contract and in §5.6 are declared nowhere

Five names appear in code font in README, Exact supplier contracts, the KTheoryFiniteLocalFields paragraph (lines 2686–2697), and in §5.6:
- `blochGabberKato`
- `motivicCycles`
- `motivicToK`
- `geisserLevine_motivicConcentration`
- `geisserLevine_fieldComparison`

None of them is declared in KTheoryFiniteLocalFields' README or `Suggested.lean`, either at this head or on main; only `milnor_no_p_torsion` is. Cite the sections by number, or write the names in prose.

## Verified sound

Previous findings: the previous report (of pull request #1489 at `4a5466c`) raised no finding, so there is nothing to account for.

**Supplier citations of the changed and affected sections**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope bullet, l. 2473 | KTheoryFiniteLocalFields §§3.0, 3.0a, 3.0b, 5.17 | yes, at head (3.0b new here) | yes: complexes, diagonal, towers in §3.0a; comparison in §3.0b; Geisser–Levine in §5.17 | §5.17 unchanged by the PR |
| Scope bullet, l. 2473 | NormResidueIsomorphism §§7.3–7.4 | yes, new in this PR | yes for fields (§7.3) and transfer complexes (§7.4) | Bloch form is KTFLF §3.0b; see C01 |
| Scope bullet, l. 2473 | MotivesAndAlgebraicCycles §§4.4, 4.7–4.8, 4.17 | yes, main (4.4, 4.7, 4.8, 4.17 headings) | unchanged clauses | gap inherited (C02) |
| Scope bullet, l. 2473 | SchemeKTheoryOperations §§4.5, 6.8, 6.9 | yes, head | via inherited gaps | C02 |
| Scope bullet, l. 2473 | MotivicEtaleKTheory §§2.2, 2.3 | yes, head | unchanged clauses | — |
| SKO contract, l. 2643–2644 | KTheoryFiniteLocalFields §§3.0a, 3.0b | yes | yes: towers §3.0a, comparison §3.0b | — |
| KTFLF contract, l. 2694–2696 | KTheoryFiniteLocalFields §3.0b; NormResidueIsomorphism §§7.3–7.4 | yes | §3.0b yes; NRI states it on transfer complexes | C01 |
| §5.7, l. 1266, 1275 | KTheoryFiniteLocalFields §3.0a | yes | no: §3.0a now proves no bijectivity | R01 |
| §5.9, l. 1335; Layer 5 Deps, l. 1433 | KTheoryFiniteLocalFields §3.0a | yes | no (same) | R01 |
| §4.6, l. 911, 920 | KTheoryFiniteLocalFields §3.0a | yes | yes: `Hⁿ(F,ℤ(n)) ≅ Kₙᴹ(F)` stays in §3.0a | — |
| §4.5, l. 855, 882 | KTheoryFiniteLocalFields §3.0a; SchemeKTheoryOperations §6.9 | yes | yes: tower in §3.0a; §6.9's weight paragraphs unchanged | §6.9 change only adds finite Krull dimension to K-representability |

**Adversarial table**

| Statement | Instance | Values computed | Result | Change |
|---|---|---|---|---|
| §3.0b contract: `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i`, m invertible | i = 0; i = 1 | i=0: ℤ/m both sides; i=1: H⁰ = μ_m, H¹ = 𝔾_m/m both sides (local Pic = 0) | holds | none |
| same | F = ℝ, m = 2, i = 2, X = Spec ℝ | p=0,1,2: ℤ/2 both; p=3: motivic 0, étale ℤ/2 | iso p ≤ i, injective p = i+1 | none |
| same, negative control | F = 𝔽_p(t), m = p | étale μ_p trivial over separable closure; `F×/p ≠ 0` | excluded by invertibility | none |
| §3.0a contract: `Hⁿ(F,ℤ(n)) ≅ Kₙᴹ(F)` | n = 0, 1; F = 𝔽_q, n = 3 | CH⁰(F,0)=ℤ; CH¹(F,1)=F×; both 0 for 𝔽_q, n=3 | holds | none |
| §5.7 geometricK_galoisModule (R01) | X = ℙ¹ over 𝔽_q | J = 0: K₂(X̄)=K₂(F̄_q)²=0; K₁(X̄)=(F̄_q×)²=D(1)² | holds | Needs gains §3.0b |
| §5.7 étale step (R01) | Ē, ℓ = 3, j = 2; j = 1, p = 2 | p ≤ 2 = j iso needed; j=1: Pic(Ē)/3 = ℤ/3 = H²(Ē,μ₃), Br = 0 | comparison is used | Needs gains §3.0b |
| §5.9 / §5.11 orders (R01) | y²+y=x³+x+1 over 𝔽₂ | #E=1, a=2; deg(1−2π)=1−4+8=5=#K₂; (2−1)²=1, K₁=0 | matches README | none |
| §4.6 diagonal (sample) | L = ℝ; L = 𝔽_q, n = 3 | {−1,−1,−1}≠0 maps to ℤ/2=H³(ℝ,ℤ/2); both 0 for 𝔽_q | holds; Weibel VI.4.3 p.481, VI.4.3.2 p.482 | none |
| §5.6 Harder (sample) | ℙ¹_{𝔽₄} over 𝔽₂ | K₁=(𝔽₄×)²=(ℤ/3)², order 9, odd | holds; Weibel VI.6.1 p.502 | none |
| §5.8 descent (sample) | y²=x³−x over 𝔽₃, j = 2 | #E=4, a=0; det on H¹(j=2) = 81/3 = 27 | holds; Weibel VI.6.5–6.6 p.504 | none |

- Source locators checked against the text: 8 in weibel (VI.4.1 p. 480; VI.4.2 p. 480; VI.4.3 p. 481; VI.4.3.2 p. 482; VI.6.1 p. 502; VI.6.4 p. 503 with proof p. 504; VI.6.5–6.6 p. 504; VI.6.7 p. 505).
- Cross-roadmap citations resolved at this head or on main: 11 rows above. Every heading cited by the changed lines exists.
- Record: no layer, heading or Lean declaration removed or retitled since `f50dae0`. The diff touches only Scope and ownership (l. 2473) and Exact supplier contracts (l. 2643–2644, 2691–2696).
- Dependency check: `depcheck: 43 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. NormResidueIsomorphism is added by this same pull request.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllipticKTheory/Suggested.lean` gives six warnings, all `declaration uses sorry` (lines 80, 147, 155, 165, 210, 222). The file is unchanged since the merge base.
- Gate rerun: every check passes except the one on files changed outside the roadmap's folder (set aside below). The diff outside the folders this pull request names as its own is empty.
- Overlaps: #5417 changes this roadmap but its README is identical to the merge base's, and it merges cleanly. No id is dropped, no id is added twice, and there is no second copy. Neither #2772 nor #5417 adds a §3.0b to KTheoryFiniteLocalFields.

Overlap check: read KTheoryFiniteLocalFields (head, #2772, #5417), K2SymbolsBrauer (main), ArithmeticKTheory (main), SchemeKTheoryOperations (head, #2772) and NormResidueIsomorphism (head) at the sections this README cites. Shared objects, one owner each: the norm-residue comparison on Bloch's complexes, KTheoryFiniteLocalFields §3.0b; the Beilinson–Lichtenbaum theorem on transfer complexes, NormResidueIsomorphism §7.4 (its scope defers the Bloch form to §3.0b); the field diagonal and towers, KTheoryFiniteLocalFields §3.0a; weight decompositions, SchemeKTheoryOperations §6.9.

Source independence: changed passages only. The 3 changed passages (ownership bullet, SchemeKTheoryOperations contract, KTheoryFiniteLocalFields contract) were compared with 1 source (weibel VI.4.1, p. 480, which states the same comparison), and only the formula is shared. Largest share: weibel, 64 of the README's source mentions. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 5 is Harder's theorem (Invent. Math. 1977) and the finite-field K-groups of Weibel's K-book VI.6.4–6.7. Layers 6–7 build the integral K₂ classes of Bloch (ICM 1978) used in Dokchitser–de Jeu–Zagier's tests of Beilinson's conjecture (2006) and in Dummigan–Golyshev–de Jeu–Kerr on the 2-part of Bloch–Kato (2026). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Weibel's K-book (AMS GSM 145, 2013, as recorded), Harder, Invent. Math. 42 (1977), and Bass–Milnor–Serre, Publ. IHÉS 33 (1967); the last two were verified from their GDZ and Numdam records. No cited author is the pull request's author.

## Not verifiable

- The sampled targets 3.5, 3.7, 4.3, 6.5–6.7, 7.1, 7.3, 7.5, 7.8, 8.2 and 8.3 lie in untouched text that the change does not affect, so they were not re-checked in this review of the change.
- **bloch** and **young** are settled as waived, and **geisser-levine** and **grayson** as uncertified; they are cited as recorded.

Automatic checks set aside as false positives: the check that a pull request changes no file outside the reviewed roadmap's folder, except a supplier addition in its prescribed form, failed when rerun on this head. It protects other roadmaps from edits nobody reviews with them. It counted 26 files in the folders that this pull request adds or revises as its own (the new roadmaps and the revised consumers named in its description) as non-conforming supplier edits, but each of those folders has its own review. With those folders excluded, the diff outside this folder is empty.

## Source issues

- **Error** in weibel at the paragraph before Example VI.6.5, p. 504: the source says `H*(X, ℚ_ℓ(i)) = H*(X̄, ℚ_ℓ(i))^G` for every i, because higher continuous G-cohomology is torsion; it should exclude i = 0, where `H¹(G, ℚ_ℓ) = ℚ_ℓ`; affects nothing.
- **Misprint** in weibel at the proof of Theorem VI.6.4, p. 504: the source says the edge maps are e-invariants on K-theory of the curve over `F_q`; it should say the curve over the algebraic closure `X̄`; affects nothing.

## For the human reviewers

- none
