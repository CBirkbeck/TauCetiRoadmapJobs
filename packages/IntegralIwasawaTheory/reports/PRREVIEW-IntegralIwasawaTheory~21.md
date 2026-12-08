# Review of IntegralIwasawaTheory (pull request #4800 at 651443e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 204 changed lines since `77d86a9`. Every statement the change adds (§§0.2a, 0.2b, 2.7a, the new paragraphs of §§0.3 and 0.4, and the 17 new Lean declarations) was recomputed on degenerate instances and found true, and `Suggested.lean` elaborates with `sorry` as its only warning. One finding blocks: the proof route of §0.2a plans its own Pontryagin duality for compact abelian pro-p groups, which LocallyCompactAbelianGroups on `main` already states. There are four small corrections and three format notes, none blocking, and one licence question for the human reviewers.

## R01 (P2) — §0.2a constructs a character-group duality that LocallyCompactAbelianGroups already owns

The route of §0.2a (the paragraph beginning "For the arbitrary-rank classification", line 80) asks an implementer to "construct the discrete character group `D(G) = Hom_cont(G, ℚ_p/ℤ_p)`", prove biduality, prove that restriction of characters to a closed subgroup is surjective, deduce "exact duality for closed subgroups and quotients", and pass from torsion-freeness of G to divisibility of the dual. Its `*Needs:*` line lists "finite abelian-group duality, divisibility" with no owner. An implementer following it builds a second duality theory beside the one the project already plans, and the two then have to be compared.

LocallyCompactAbelianGroups, on `main`, states each of these for every locally compact abelian group, on Mathlib's `PontryaginDual`: §1.4 (restriction to a closed subgroup is a surjective open map with kernel the annihilator, so characters extend), §1.6 (duality of exact sequences), §1.7 (the dual of a product of compact groups is the discrete direct sum of the duals; every character of a product depends on finitely many coordinates), §3.2 (a discrete group is divisible exactly when its compact dual is torsion-free). It does not cite this roadmap, nor do its suppliers, so citing it creates no cycle. For a pro-p group the circle-valued and the `ℚ_p/ℤ_p`-valued characters are the same, so nothing in §0.2a needs the second carrier.

The smallest change: replace the sentences from "construct the discrete character group" through "implies p-divisibility of D(G)" by a citation of LocallyCompactAbelianGroups §§1.4, 1.6, 1.7 and 3.2 applied to `G = ι → ℤ_p` and its closed subgroup, and name those sections in the `*Needs:*` line and in the Layer 0 dependencies. What stays as this section's own work is what that roadmap does not state: the classification of divisible p-primary torsion groups as direct sums of copies of `ℚ_p/ℤ_p`, the cardinality count, and the finite-rank elementary-divisor statements.

## C01 — §0.4 says the multivariate quotient theorem "is supplied" without naming who supplies it

In the new paragraph of §0.4 (line 139), "the algebraic quotient theorem is supplied by the multivariate completed-algebra interface, not reproved here" names no roadmap and no section. The statement exists: SelmerIwasawaCohomology §3.0 ("Augmentation regular sequence") proves that for a closed `Γ′ ≅ ℤ_p^{r′}` the elements `γ_i^{p^{a_i}} − 1` form a regular sequence with quotient `R⟦Γ/Γ′⟧`, and the consumers section of this README points there. But SelmerIwasawaCohomology consumes this roadmap (§§2.0–2.7 and 10.0–10.3) and stands later in the merge order, so it cannot be a supplier here. No target of this roadmap uses the kernel theorem, so the repair is one of wording: say that the identification of the kernel is outside this roadmap and is stated in SelmerIwasawaCohomology §3.0, and keep here only what §0.4 proves, that the projection to a uniform layer kills those elements.

## C02 — the new sections carry no source locator, and the rank theorem of §2.7a has one in a source the README already uses

Sections 0.2a, 0.2b and 2.7a cite no theorem of the literature. For §2.7a the statement is Sharifi, Proposition 3.1.13, p. 78 (the compositum of all `ℤ_p`-extensions has Galois group `ℤ_p^{r₂+1+δ}`), which rests on Theorem 1.5.7, pp. 31–32 (the rank of the Galois group of the maximal abelian extension unramified outside p, with the same count of ranks as the first bullet of §2.7a); both were read at those places. Adding them at the first two bullets would do. For the closed-subgroup classification of §0.2a the references list Ribes–Zalesskii, whose text was not available to this review; a locator there, or in another text, would let a reader check the arbitrary-rank statement.

## C03 — the description says the downstream references are left for later, and the head adds them

The description's sentence "The corresponding references in downstream roadmaps can be added separately" describes an earlier head. This head changes `TauCetiRoadmap/EulerSystemsAndKolyvaginSystems/README.md` (§8.1) and `TauCetiRoadmap/ModularIwasawaMainConjecturesPartII/README.md` (§0.1) so that both cite §§0.2a–0.2b and 2.7a. Text that would be right: "The pull request also changes §8.1 of EulerSystemsAndKolyvaginSystems and §0.1 of ModularIwasawaMainConjecturesPartII so that they cite the new sections."

## C04 — two of the new Lean statements ask an implementer for nothing

`MvZpExtension.layerOpenSubgroup_toSubgroup` (line 104) is proved in the file by `rfl`: it restates the definition two lines above it. `MvZpExtension.layer_zero` (line 124) is the boundary case n = 0 of the definition. Neither tests the multivariate interface. If they are kept as sanity checks, mark them as such in their docstrings; otherwise they would sit better in the README as Checks of §0.2b. The other new statements did not close under a one-tactic attempt (`simp` with the definitions unfolded, `infer_instance`, an anonymous constructor).

## N01 — a docstring narrates the state of the library

The module docstring of `Suggested.lean` (lines 13–15) says the rank-one structure "has landed upstream but is not available at this roadmap's pins". A timeless form: "The rank-one `TauCeti.ZpExtension` structure is not in the pinned Tau Ceti; its conversions are README targets."

## N02 — proposed names in code font that are declared nowhere

`maximalMvZpExtension` (§2.7a) and `ZpExtension.towerTopOfFinite` (§0.2b) are in code font and are not declared in `Suggested.lean`, so a reader cannot tell a proposal from a declaration; write them in prose ("a field we call the maximal multivariate extension"). Untouched text: `layer_rat_exponent` in §0.2 of the README is the same case.

## N03 — several new declarations have no docstring, and one `sorry` is not needed

`layerSubgroup_normal`, `layerOpenSubgroup_toSubgroup`, `isAbelianGalois`, `layer_zero`, `layer_mono`, `iSup_layer`, `finrank_layer` and the two anonymous instances have no docstring stating the mathematics. The normality instance closes with `dsimp only [layerSubgroup]; infer_instance` (tried on a copy of the file), so it need not be admitted.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 `ZpExtension p K L` (changed signature) | upstream file at commit 361a4da | structure there takes `(p) [Fact p.Prime] (K L)`; has `layer_zero`, `layer_mono`, `finrank_layer`, `iSup_layer`, `layerGaloisEquiv` | agrees | none |
| §0.2 locators (sample) | Sharifi Def 3.1.1; Def 3.2.3; Rem 2.4.3; RJW Def A.1, Ex A.2 | found at printed pp. 75, 78, 52; RJW items found in the preprint appendix | supported | none |
| §0.2a `p^n` map: closed image, quotient | ι empty; ι one point; ι = ℕ, n = 1 | quotient trivial; `ℤ/pⁿ`; `(ℤ/p)^ℕ`, image closed not open | true | none |
| §0.2a closed subgroups are products of rank ≤ #ι | `pℤ_p × ℤ_p ⊂ ℤ_p²`; `{x = −py}`; ι infinite | rank 2; rank 1; dual a quotient of `⊕_ι ℚ_p/ℤ_p`, p-torsion dimension ≤ #ι | true | R01 on the route |
| §0.2a index cardinality is an invariant | `Hom_cont(ℤ_p^ι, 𝔽_p)` | `⊕_ι 𝔽_p`, dimension #ι; shift on `ℤ_p^ℕ` surjective with kernel `ℤ_p` | true | none |
| `layer_eq` (two realizations, primes p, p′) | ι empty; ι nonempty | group trivial so ι′ empty, layers both ⊥; pro-p and pro-p′ force p = p′, subgroup is the set of `pⁿ`-th powers | true | none |
| `layer_zero`, `layer_mono`, `iSup_layer` | n = 0; n ≤ m; ι infinite | power map by 1 has range ⊤; `p^m G ⊆ p^n G`; `⋂ pⁿG = 0`, closed subgroups | true | C04 |
| `finrank_layer` `p^(n·card ι)` | ι empty; d = 1; d = 2, n = 1 | 1 = p⁰; pⁿ; index of `pℤ_p²` is p² | true | none |
| `exists_le_layer` | ι = ℕ, quotient by reduction mod p at one coordinate | degree p field, group of exponent p, contains `pG`, so inside K₁ though K₁ infinite | true | none |
| `nonempty_towerTop`, `_of_finite`, `lift_cardinalMk_towerTop_le` | M = K; M = L; M = K_n; ι empty | ι′ = ι; ι′ empty; open subgroup `pⁿG ≅ G`; all fields equal | true | none |
| §0.2b saturation criterion and Check on `x`, `x + py` | kernels `0 × ℤ_p`, `{x = −py}` | sum is `pℤ_p × ℤ_p`, quotient `ℤ/p`: intersection field has degree p, not a tower | true | none |
| §0.2b compositum rank formula | two rank-one towers sharing a degree-p layer | fibre product over `ℤ/p`: rank 1 + 1 − 0 = 2 | true | none |
| §0.3 new paragraph (sample) | full-rank inertia; rank-1 inertia in rank 2 | open, contains `pⁿG`, so L/K_n totally ramified; not open, no conclusion | true; Sharifi 3.1.9–3.1.12 at pp. 76–77 | none |
| §0.4 new paragraph | m = n; d = 2, m = n + 1 | norm∘extension = 1 = p⁰; = p², extension∘norm = sum over `(ℤ/p)²` | true | C01 |
| §2.7a rank `r₂ + 1 + δ` | ℚ; imaginary quadratic; totally real under Leopoldt | 1; 2 − 0 = 2 (unit rank 0, δ = 0); 1 | true; Sharifi Prop 3.1.13 | C02 |
| §2.7a two distinct towers of an imaginary quadratic field | M₁ ≠ M₂ | intersection a proper, hence finite, subfield; rank 2 = maximal rank, so equality | true | none |

- Source locators checked against the text: 9 (Sharifi 7, Rodrigues Jacinto–Williams 2 by item number), plus Sharifi Theorem 1.5.7 and Proposition 3.1.13 for C02.
- Library declarations opened: the pinned Tau Ceti has no `ZpExtension` module (searched `TauCeti/FieldTheory/Galois`); the upstream file at the commit the README links was read.
- Cross-roadmap citations resolved: ProfiniteProPGroups Layer 4 (completed; structure theorem `A ≅ ℤ_p^r × T`), SelmerIwasawaCohomology §3.0, ModularIwasawaMainConjecturesPartII §0.1, EulerSystemsAndKolyvaginSystems §8.1, LocallyCompactAbelianGroups §§1.4, 1.6, 1.7, 3.2.
- Record: the 13 layers of the README at the merge base are all present with their titles; no heading removed; no Lean declaration removed.
- Dependency check output: `depcheck: 49 roadmaps, 193 edges, 0 problem(s)`. No file is changed outside the three roadmap folders of the pull request.
- Elaboration: `Suggested.lean` elaborates; 21 warnings, all `declaration uses sorry`; no `set_option`. Elaborated types of the 17 new declarations compared with §0.2b: each carries the structure argument and `[Finite ι]` where the README has it.
- Downstream use: the `ℤ_p^d`-extension of EulerSystemsAndKolyvaginSystems §8.1, 4 clauses: structure → `MvZpExtension` with `[Finite ι]`; uniform layers and their degrees → `layer`, `finrank_layer`; cofinality → `exists_le_layer`; completed algebra and quotient ideals → not this roadmap (C01).
- Downstream use: the rank-two extension of an imaginary quadratic field (ModularIwasawaMainConjecturesPartII §0.1), 3 clauses: maximal extension → §2.7a; rank two → §2.7a with §2.2; realization → `MvZpExtension` (§0.2b). Not statable in Lean at the pins: the Leopoldt defect and the reciprocity sequence are README targets.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, IntegralIwasawaTheoryPartII; nothing shared. Outside those lists, the character-group duality of §0.2a is owned by LocallyCompactAbelianGroups (R01), and the multivariate completed-algebra quotient by SelmerIwasawaCohomology §3.0 (C01).

Source independence: changed passages only; 5 passages compared with 2 sources (Sharifi, Rodrigues Jacinto–Williams), none shared; the change adds no source locator, so no source has a share and no arrangement was compared (no layer added, removed or reordered); Ribes–Zalesskii could not be read.

Research link: §§0.2b and 2.7a give the `ℤ_p^d`-towers used in Rubin's Euler-system theorems (EulerSystemsAndKolyvaginSystems §8.1) and the two-variable CM main conjecture (ModularIwasawaMainConjecturesPartII §0.1); the rank formula is Sharifi, Proposition 3.1.13. Rests on the README's consumers section and Sharifi's text.

## Not verifiable

- Ribes–Zalesskii, *Profinite Groups*: no text available; the arbitrary-rank closed-subgroup statement of §0.2a was checked by computation only, not against a source.
- Journal page numbers 199–200 of Rodrigues Jacinto–Williams (§§0.2, 0.3, untouched text): only the preprint was read, where the items are on its pp. 73–74; the item numbers agree.
- The other targets of the seeded sample (§§2.1, 2.6, 4.1e, 5.3, 5.5, 6.3, 6.4, 8.5, 9.2, 9.6, 10.3, 11.4) lie in text the change neither alters nor affects and were not re-read.

Automatic checks set aside as false positives: the five reported uses of `sorry` inside a definition or instance are all proofs of propositions (closedness, openness, normality, commutativity of the Galois group, finite dimension), and no data is admitted; the list of declarations counts the word "has" of the module docstring ("structure has landed") as a structure.

## Source issues

- **Misprint** in Rodrigues Jacinto–Williams (arXiv:2309.15692v2) at the paragraph after Example A.2, preprint p. 73: the source says r₂ is the number of complex embeddings; it should be the number of pairs of conjugate complex embeddings; affects nothing.

## For the human reviewers

- **Licence.** `Suggested.lean` `MvZpExtension.finrank_layer` and the structure's fields agree in statement with `finrank_Kn` and `MvZpExtension` of the linked repository `acmepjz/lean-iwasawa` (`Iwasawalib/FieldTheory/ZpExtension/Basic.lean`, Apache 2.0, by the pull request's author) and with Tau Ceti's `ZpExtension`.
- **Not tested.** Ribes–Zalesskii, the only listed reference for §0.2a's subject, could not be read; wording and arrangement were not compared with it.
