# Review of IntegralIwasawaTheory (pull request #4800 at 7de5ab8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `651443e`: accepted. The one earlier finding is repaired: §0.2a now takes its duality from LocallyCompactAbelianGroups §§1.1, 1.4–1.7 and 3.2, which state what the route uses, and the dependency check shows no cycle. The four earlier small corrections and three format notes are repaired, the new locators (Sharifi, Kiehlmann, Rubin) were read at their places and support the text, and `Suggested.lean` elaborates with `sorry` as its only warning. Two small corrections remain, none blocking; two licence questions and one untested source are left for the human reviewers.

## C01 — the dual of the Prüfer group is a Check of the supplier, not one of its targets

The route of §0.2a (line 80) says "The dual of ℤ_p is the discrete Prüfer p-group ℚ_p/ℤ_p, as in §3.2 of that supplier", and the next paragraph dualizes a direct sum of copies of `ℚ_p/ℤ_p` to get the product of copies of `ℤ_p`. LocallyCompactAbelianGroups has this identification only inside Checks (the second Check of §3.2 and the second Check of §1.7, written with `ℤ[1/p]/ℤ`); none of its targets states it, so an implementer who looks for a supplied declaration finds none. The identification is short (a character of `ℤ[1/p]/ℤ` is a compatible system of `pⁿ`-th roots of unity, and §1.7's projective-limit statement gives the topology). It would be enough to say that §0.2a proves `PontryaginDual (ℚ_p/ℤ_p) ≅ ℤ_p` itself, from §1.7, and to add it to the `*Needs:*` sentence's list of what remains here.

## C02 — the description gives no order against the open revision that also adds a reference to this README

This head adds the Rubin entry to the References between Rousseau and Sharifi. The open pull request #3027 (RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps) adds a Schneider 1979 entry at the same place, so the two heads conflict in `TauCetiRoadmap/IntegralIwasawaTheory/README.md`; a three-way merge of the two READMEs against `main` shows this one hunk and no other. The description does not mention it. A sentence that would do: "This pull request and #3027 both add an entry to the References of IntegralIwasawaTheory at the same place; whichever merges second keeps both entries (Rubin, then Schneider)."

## Previous findings

- R01 — repaired: "use Mathlib's `PontryaginDual` and the duality API of LocallyCompactAbelianGroups §§1.1, 1.4–1.7 and 3.2 … Use the supplied duality rather than construct a second character-group theory"; named in `*Needs:*`, Layer 0 dependencies and the supplier contracts (C01 on one detail).
- C01 — repaired: "the identification of the kernel with that ideal is outside the targets here (see the augmentation regular sequence in the downstream SelmerIwasawaCohomology §3.0)"; no supplier edge is created.
- C02 — repaired: §2.7a cites Sharifi, Theorem 1.5.7 and Corollary 1.5.8, pp. 31–32, and Proposition 3.1.13, p. 78; §0.2a cites Kiehlmann, Corollary 1.2, preprint p. 4. All read at those places.
- C03 — repaired: the description now says "The PR also updates the two downstream roadmaps: `EulerSystemsAndKolyvaginSystems` (§8.1) … and `ModularIwasawaMainConjecturesPartII` (§0.1)".
- C04 — repaired: `layerOpenSubgroup_toSubgroup` is documented and marked as a simplification lemma bridging the open-normal and closed-subgroup interfaces; `layer_zero` likewise; §0.2b says so in both bullets.
- N01 — repaired: "structure is not in the pinned Tau Ceti; its conversions and additional API are README targets."
- N02 — repaired: "(proposed name: maximalMvZpExtension p K L)", "(proposed name: ZpExtension.towerTopOfFinite)", and §0.2 no longer names `layer_rat_exponent`.
- N03 — repaired: every new declaration has a docstring; the normality instance is proved by `dsimp only [layerSubgroup]; infer_instance`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2a: the dual of a compact abelian pro-p group is discrete p-primary torsion | `G = ℤ_p`, `χ(1) = e^(2πi/pⁿ)`; `G` trivial | χ kills `pⁿℤ_p`, factors through `ℤ/pⁿ`, order pⁿ; dual trivial | true; LocallyCompactAbelianGroups §1.5 gives discreteness | none |
| §0.2a: restriction to closed `H` surjective, dual of torsion-free `H` divisible | `H = pℤ_p ⊂ ℤ_p` | restriction on `ℚ_p/ℤ_p` is multiplication by p: surjective, kernel of order p; dual of H is `ℚ_p/ℤ_p`, divisible | true; supplier §1.4 and §3.2 (discrete case, last bullet) | none |
| §0.2a: dualizing a sum of Prüfer groups gives a product of `ℤ_p` | index set empty; one point; ℕ | trivial; `ℤ_p`; `ℤ_p^ℕ` by supplier §1.7 (discrete summands) | true; Prüfer dual only in supplier Checks | C01 |
| §0.2a: Kiehlmann, Corollary 1.2 | read at printed p. 4 | torsion-free image of an abelian pro-p group is a product of copies of `ℤ_p` over any index set, and splits | supports "also applies in arbitrary rank" | none |
| §0.2b: cardinality of ι unique; p unique if ι nonempty (`layer_eq` docstring) | ι empty with p = 2, p′ = 3; ι one point | both groups trivial, so ι′ empty and every layer is K; `ℤ_p/qℤ_p` has order p if q = p, 1 otherwise, so p = p′ | true | none |
| `layerSubgroup_normal` (now proved) | elaborated at the pins | the subgroup is the preimage under `galEquiv` of a subgroup of a commutative group; the normality instance is found after unfolding | elaborates without `sorry` | none |
| §0.2b: comparison with Rubin, Definition II.1.1(ii) | read at printed p. 21 of the draft | `Gal(K_∞/K) ≅ ℤ_p^d`, `d ≥ 1`, and no finite prime splits completely | "positive finite-rank", extra splitting hypothesis: as the README says | none |
| §0.4 (sample): kernel of the layer projection left to SelmerIwasawaCohomology §3.0 | d = 1, n = 0; that §3.0 read on `main` | `γ − 1` generates the augmentation ideal; §3.0 states the regular sequence `γ_i^(p^(a_i)) − 1` with quotient `R⟦Γ/Γ′⟧` | true; pointer resolves | none |
| §2.7a rank `r₂ + 1 + δ` with new locators | ℚ; imaginary quadratic | 0 + 1 + 0 = 1; 1 + 1 + 0 = 2 (unit rank 0) | Sharifi Thm 1.5.7 (iv), Cor 1.5.8, Prop 3.1.13 agree | none |

The rows for untouched statements stand as in the previous review, of `651443e`.

- Source locators checked against the text: 5 (Sharifi Theorem 1.5.7 at pp. 31–32, Corollary 1.5.8 at p. 32, Proposition 3.1.13 at p. 78; Kiehlmann Corollary 1.2 at p. 4; Rubin Definition II.1.1(ii) at p. 21).
- Library declarations opened: Mathlib `IsAbelianGalois` (`Mathlib/FieldTheory/Galois/Abelian.lean`), a `Prop`-valued class.
- Cross-roadmap citations resolved on `main`: LocallyCompactAbelianGroups §§1.1, 1.4, 1.5, 1.6, 1.7, 3.2 (each read; it does not cite this roadmap); SelmerIwasawaCohomology §3.0.
- Record: no layer or heading removed, no Lean declaration removed; no file changed outside the three roadmap folders of the pull request.
- Dependency check output: `depcheck: 37 roadmaps, 174 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates; 20 warnings, all `declaration uses sorry` (one fewer than before, the normality instance); no `set_option`.
- Sample: of the seeded targets only §0.4 lies in a changed passage; it is the row above.

Overlap check: read EulerSystemsCyclotomicMainConjecture, CyclotomicClassGroupsAndStickelberger, SelmerIwasawaCohomology; nothing shared. The character-group duality of §0.2a is owned by LocallyCompactAbelianGroups and is now cited; the multivariate completed-algebra quotient is owned by SelmerIwasawaCohomology §3.0 and is pointed to, not consumed.

Source independence: changed passages only; 4 passages compared with 3 sources (Sharifi, Kiehlmann, Rubin), none shared; the change adds 4 locators (Sharifi 2, Kiehlmann 1, Rubin 1) and adds, removes or reorders no layer, so no arrangement was compared; Ribes–Zalesskii could not be read.

Research link: §§0.2b and 2.7a give the `ℤ_p^d`-towers used in Rubin's Euler-system theorems (EulerSystemsAndKolyvaginSystems §8.1) and the two-variable CM main conjecture (ModularIwasawaMainConjecturesPartII §0.1); the rank formula is Sharifi, Proposition 3.1.13. Rests on the README's consumers section and Sharifi's text.

## Not verifiable

- Ribes–Zalesskii, *Profinite Groups*: no text available; §0.2a's closed-subgroup statement is now supported by Kiehlmann's Corollary 1.2 and by computation.
- That the Arizona Winter School archive lists Rubin's draft under the title "General Euler systems": the index page could not be fetched; the draft itself was read.
- The other targets of the seeded sample (§§0.3, 0.5, 1.1, 4.1, 4.1c, 6.0, 6.3, 8.1, 8.2, 8.3, 10.1, 10.3, 11.1, 11.6) lie in text the change neither alters nor affects and were not re-read.

Automatic checks set aside as false positives: the four reported uses of `sorry` inside a definition or instance are all proofs of propositions (closedness and openness of the layer subgroup, the layers being abelian Galois and finite-dimensional, both `Prop`-valued classes); no data is admitted.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` `MvZpExtension.finrank_layer` and the structure's fields agree in statement with `finrank_Kn` and `MvZpExtension` of the linked repository `acmepjz/lean-iwasawa` (`Iwasawalib/FieldTheory/ZpExtension/Basic.lean`, Apache 2.0, by the pull request's author) and with Tau Ceti's `ZpExtension`.
- **Licence.** The new Rubin reference links the 1999 draft of *Euler Systems* on the Arizona Winter School notes archive (`swc-math.github.io`), a host that is neither the author's page nor the publisher's; the book is published by Princeton University Press.
- **Not tested.** Ribes–Zalesskii, a listed reference for §0.2a's subject, could not be read; wording and arrangement were not compared with it.
