# Review of EllipticCurveModularityImaginaryQuadratic (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `66d1f26`. The folder is the same as at the head the previous review read; the two commits since then change only AdicCoefficientsAndComparisons and EllipticCurveModularityTotallyReal, neither of which this README cites. The two changed citations were resolved again on `main`: §AG2.7.9 of AutomorphicGaloisRepresentationsPartII states the infinitude of decomposed-generic witnesses that `solvable_preparation` uses, and §AG2.0.4 states the Galois character of an algebraic Hecke character, with its Hodge–Tate numbers and local compatibility, that the contract row for §8.6 uses. The build and the dependency check pass. There are no findings; there is one small correction (a citation of the same object in §8.6 that is still by layer) and no format note. The human reviewers have two factual points on the main source's status and licence.

## C01 — §8.6 still cites `AlgHeckeChar.galoisChar` by the layer AG2.0, while the contract row for the same object now cites §AG2.0.4

The description says that citations naming a single section's object now name that section, except where one of its entries says otherwise, and it has no entry for this roadmap. The supplier-contract row for the CM comparison was changed accordingly, but the sentence of §8.6 that the row summarises (line 2224) still reads "AG2.0's `AlgHeckeChar.galoisChar`", so the same object is cited by section in one place and by layer in the other. The layer citation is not wrong: §AG2.0.4 is in AG2.0, and it is the only section of that layer about characters.

Either write "AutomorphicGaloisRepresentationsPartII §AG2.0.4's `AlgHeckeChar.galoisChar`" in §8.6, or add an entry to the description saying that this roadmap's §8.6 keeps its layer citation. The sentence in Layer 8's Dependencies ("the all-prime avatar/local dictionary of AG2.0", line 2277) names no declaration and can stay as it is.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §AG2.7.9 as used by §0.3 `solvable_preparation` (witness q>5 outside a finite set) | F=ℚ(i), k=𝔽₃, r=1⊕1 | witness ⇔ q≡1 mod 4 and q≢1 mod 3: 5, 17, 29, 41; 13 fails (ratio 1 = 13 mod 3); first >5 is 17 | infinitely many, finite avoidance gives q>5; §AG2.7.7 reached through its own Needs | none |
| §AG2.0.4 as used by the contract row for §8.6 | E: y²=x³−x over K=M=ℚ(i) | ψ: a=(0,1), wt 1; ψψᶜ: a=(1,1), wt 2 = wt(‖·‖⁻¹); r(‖·‖)=ε_ℓ, so avatar ε_ℓ⁻¹ = det H¹(E) | Hodge–Tate numbers and determinant agree with §8.6 and `openai` §9.4 | none |
| §8.6 Checks, the two CM branches | K=ℚ(i): y²=x³−x and y²=x³+1 | M=ℚ(i)⊂K → isobaric sum; M=ℚ(√−3)⊄K → induction from KM=ℚ(ζ₁₂), [KM:K]=2 | agrees with `openai` lines 1207–1209 | none |
| `imaginary_quadratic_modularity` (not statable; named in the docstring) | README hypotheses against `openai` Theorem 1.1 | both: K imaginary quadratic, E/K elliptic, nothing else; cuspidal iff non-CM (`openai` lines 20, 31–32) | same hypotheses and conclusion | none |
| `cm_discriminant_descent` | K=ℚ(i), n=2, a=1+i; n=1 | a/ā=i, L=ℚ(ζ₈), degree 2 over K, CM; b=1+ζ₈, b²=(1+i)(1+√2), z=√2−1∈ℚ(√2). n=1: L=K, z=1, b=a | conclusion holds | none |
| `discriminant_coupling` | A=E with E[3] irreducible | C=E: Δ_C/Δ_A=1=1⁶; identity maps on E[2], E[3] are equivariant and preserve the pairing | conclusion holds | none |
| `nonCM_elliptic_large_residual_primes` | CM control y²=x³−x | [i] is not an integer multiple of the identity, so the hypothesis fails; CM image has order ≤ 2(p²−1) < p(p²−1) = \|SL₂(𝔽_p)\| | hypothesis excludes the case where the conclusion fails | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 `solvable_preparation` | AutomorphicGaloisRepresentationsPartII §AG2.7.9 | yes, on main; the branch's copy is main's | yes: for a continuous decomposed generic r over any number field and finite field, infinitely many witnesses, avoiding any finite set | the changed item; was layer AG2.7 |
| §0.3 `solvable_preparation` | GlobalNumberFields Layer 1 | yes (completed roadmap), "weak approximation and multiplicative congruences" | yes: weak approximation at finitely many places | unchanged item |
| §0.3 `solvable_preparation` | InverseGaloisAndArithmeticFundamentalGroups IG.2.4 | yes, "Hilbert subsets and Hilbert irreducibility" | yes | unchanged item |
| §0.3 `solvable_preparation` | InverseGaloisAndArithmeticFundamentalGroups IG.2.7 | yes, "Weak approximation, local conditions and norm pullbacks" | yes | unchanged item |
| §0.3 `solvable_preparation` | ArithmeticGaloisRepresentations §§4.2–4.7 | yes, six headings 4.2–4.7; §4.7 "Restriction and large image" | yes | unchanged item |
| §0.3 `solvable_preparation` | EllipticCurves Layer 4 | yes, heading unchanged at this head | yes: reduction types and the Tate curve over local fields | this pull request sections Layers 3, 4.5a, 4.5b and 8 there, not Layer 4 |
| §0.3 `seed_modular`, all-coefficient modularity | GL2AutomorphicRepresentationsAndTransfer R17.4 and R16.3–R16.6 | yes, on main (this pull request leaves the folder as on main): units R17.4.1–R17.4.17, R16.3.1–R16.6.7 | yes: cyclic and solvable base change, descent with character choices (R17.4.2–R17.4.10); local factors, strong multiplicity one, newvectors (R16.3–R16.6) | unchanged items |
| §0.3 `seed_modular`, fixed-pairing contract, Dependencies | ModularCurvesPartII §5.14 and §§5.13–5.14 | yes, on main: §5.13 "The fixed-pairing compactified curve", §5.14 "Compactified twisted curves `X(ρ)`" | yes: the twisted curve of a mod-p representation; §0.3 states its own extension beyond base changes from ℚ | unchanged items |
| §0.3 all-coefficient modularity | NeronModelsAndSemistableAbelianVarieties §6.10 | yes, on main: "The compatible system of an abelian variety" | yes: the ℓ-adic system of H¹(A) with its local types | unchanged item |
| §0.3 all-coefficient modularity | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes, on main: units R28.4.1–R28.4.8, with R28.4.5 (semisimplicity, Tate conjecture) and R28.4.7 (isogeny criterion) | yes: semisimplicity of the Tate module and Faltings's isogeny theorem | unchanged item |
| §0.3 `switch_five`, `switch_three`, `auxiliary_local_types` | ShimuraVarieties §5.6, `TauCeti.Shimura.cm_potential_good_reduction` | yes, on main: "Potential good reduction for CM varieties", which names that declaration | yes: a CM abelian variety over a number field has potentially good reduction at every finite place | unchanged items |
| Exact supplier contracts, row for §8.6 | AutomorphicGaloisRepresentations §3.13 | yes, "Geometric characters and algebraic Hecke characters" | yes; its own Needs cite §AG2.0.4 | unchanged item |
| Exact supplier contracts, row for §8.6 | AutomorphicGaloisRepresentationsPartII §AG2.0.4, `AlgHeckeChar.galoisChar` | yes, on main | yes: the character, `HT_τ = {a_{ι∘τ}}`, compatibility at v∤ℓ, multiplicativity | the changed item; was layer AG2.0 |

- Previous review (accepted, no finding, no correction): nothing to repair. The folder's text is identical to the head it read.
- Source locators checked against the text: 2, both for §8.6: `openai` §9.4 on printed pp.27–28 (lines 1192–1225) and Theorem 1.1 on p.1 (lines 20–34). The other seeded targets lie outside the changed and affected text and were not re-read.
- Cross-roadmap citations resolved: the 8 of the table. The two commits since the previously reviewed head change no roadmap this README cites.
- Library declarations opened: none anew; the diff touches no Lean statement. `Suggested.lean` elaborates with three `declaration uses sorry` warnings (lines 45, 73, 88) and nothing else.
- Dependency check: `depcheck: 35 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on `import Mathlib` is not raised.
- Files outside this folder: every changed file is a `README.md` in a roadmap folder named as the pull request's own.
- Open pull request #5417 also changes this README; the two heads merge cleanly.
- Downstream use: not repeated (a review of the change); the headline `imaginary_quadratic_modularity` is unchanged and its row is above.

Overlap check: read EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityTotallyReal, PotentialModularityAndCompatibleSystems; nothing shared with the changed text, which states no object and only narrows two citations.

Source independence: changed passages only; the two changed lines are citation lists with no source prose. §8.6 was also compared with `openai` §9.4: the longest shared run is 8 words ("use the isobaric sum of the two characters"), a short statement the mathematics forces. Largest share `openai`, about 43 of about 91 locators. Contents were not compared: the diff adds, removes and reorders no layer.

Research link: the headline `imaginary_quadratic_modularity` is Theorem 1.1 of the OpenAI preprint (2026), which builds on Allen–Khare–Thorne, Caraiani–Newton and Allen et al. (Annals 2023), all cited by the README; the line rests on the README and on `openai` §9 and its reference list.

## Not verifiable

- The algebraic Hecke-character notes cited in §8.6 (second Lemma 1, pp.9–10) were not opened: they lie outside the change.

## Source issues

- none

## For the human reviewers

- Scope: the source with the largest share of the locators, and the source of the headline `imaginary_quadratic_modularity`, is a 2026 preprint held in a GitHub repository (first entry of the README's References), with no journal reference.
- Licence: that preprint is read from `github.com/openai/math`; the repository's licence was not read in this review.
