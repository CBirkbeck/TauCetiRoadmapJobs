# Review of GenericQuantumGroupTensorCategories (pull request #5373 at a78e95f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `21a025e`. Accepted: no finding. The change adds Jantzen locators and scope qualifications to the source paragraphs of 0.2, 1.1 and 2.1 and rewrites the Jantzen entry of the References; no statement, layer, supplier or Lean declaration changes, and the one mathematical claim the new text makes about conventions (Jantzen's intertwiner against the braiding `c=τDΘ`) was recomputed in rank one and holds. There is one format note and one question for the author, neither blocking. For the humans: Jantzen's book could not be read, so none of the 16 new locators was checked against its text.

## N01 — Three added sentences report what was verified, not mathematics

In 1.1 "is not an additional verified proof input of this adapter", in 0.2 "Direct book locators are", and in the References "no new direct verification of those chapters is claimed" describe the author's checking, which a reader a year from now cannot place. Would read timelessly as, for instance, "the extension to every `q` of infinite order (his §§6.26 and 8.30) is consumed through QuantumGroupsAtRootsOfUnity §2.1" and "Chapters 8/8A (PBW): as consumed by the quantum-group suppliers".

## Questions for the author

- In 1.1 (line 147) the text says of Jantzen "His diagonal function is f=b⁻¹". Is his `f` in Theorem 7.3 that specific bicharacter, or any function on pairs of weights with the two translation rules `f(λ+ν,μ)=q^{-(ν,μ)}f(λ,μ)`, `f(λ,μ+ν)=q^{-(λ,ν)}f(λ,μ)` for `ν` in the root lattice, of which `b⁻¹` is the choice made once fractional powers exist (§7.9)? If the latter, "one admissible choice of his `f` is `b⁻¹`" would be the accurate wording. No legal copy of the book could be read to settle it; the comparison the README draws is right in either case (table below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 (changed): Jantzen's intertwiner `Θ∘f∘flip` with `f=b⁻¹` is compared with `c=τDΘ` through the inverse/flip dictionary, not term by term | `A₁`, `X=P`, `V(ω)⊗V(ω)`, `q=t²`, `t=3, 2/5, −7/3`, README coproduct | `c=τDΘ`, `Θ=1+(q−q⁻¹)F⊗E`: commutes with `Δ(E),Δ(F),Δ(K)`. `Θ'∘b⁻¹∘τ`, `Θ'=1−(q−q⁻¹)F⊗E`: commutes too, and equals `c⁻¹`; `Θ'Θ=1` | true: the two are mutually inverse | none |
| 1.1, the wrong model the sentence excludes: `τDΘ'` (term-by-term identification) | same | commutes with `Δ(K)` only; fails for `Δ(E)` and `Δ(F)` | the warning in the text is needed and correct | none |
| 1.1 with the worked examples: R on highest vectors, braiding eigenvalues | same | `c(v₀⊗v₀)=t·v₀⊗v₀`; `(c−t)(c+t⁻³)=0`; trace `3t−t⁻³` | agrees with "`q^{1/2}`" and "`t` and `−t⁻³`" | none |
| 1.1 by hand, `RΔ(E)=Δ^op(E)R` on `v₀⊗v₁` | `A₁` | left `q·q^{1/2}=q^{3/2}`; right `q^{-1/2}(1+(q−q⁻¹)q)=q^{3/2}` | equal | none |
| 0.2 (changed): generic classification and semisimplicity over any field stay with the suppliers, Jantzen 5.15/5.17 being char 0, transcendental `q` only | supplier text on main | QuantumGroupsAtRootsOfUnity Layer 3 is stated for every `q` not a root of unity; KacMoodyPartII 1.3 proves complete reducibility "over every `(k,q)`" by the Casimir `q^{f_C(λ)}`; `A₁`: `f_C(2ω)−f_C(0)=4`, `q⁴≠1` | the suppliers cover `q=2` and characteristic `p`; the new text narrows nothing | none |
| 2.1 (changed text cites these formulas): product, coproduct, counit, antipode of coefficients | evaluation on `x`, `x⊗y`; `X=0` | `(c_{f,v}c_{g,w})(x)=(f⊗g)(Δ(x)(v⊗w))`; `Σf(xe_i)e_i*(yv)=f(xyv)`; `Σf(S(x₁)x₂v)=ε(x)f(v)`; `c_{f,v}∘S` is a coefficient of `V*`; `X=0`: `O_q=k` | consistent with the formulas the new sentence attributes to Lemma 7.10 and §7.11 | none |
| 2.1 (changed): the full-lattice decomposition is not Jantzen's (his index set is the simply connected weight lattice) | `GL₂`, `X=ℤ²`; a torus | `X⁺={(a,b):a≥b}` is not a weight lattice of a semisimple datum; a torus has `X⁺=X`, no roots | the reservation in the new text is right; the README's own target covers these | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | QuantumGroupsAtRootsOfUnity §§1.2, 1.7, 3.1–3.3 | yes, on main | yes | characters; change of root datum; `Δ=L=∇`, complete reducibility, multiplicities at `q` not a root of unity, any field |
| 0.2 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes | category O, Casimir, character formula for every `(k,q)` of its Conventions |
| 0.2 | KacMoodyPartII §§1.2–1.3 | yes, on main | yes | `V(λ)`, one-dimensional highest line, uniqueness, complete reducibility |
| 1.1 | QuantumGroupsAtRootsOfUnity §§2.1–2.2 | yes, on main | yes | `Θ₀=1⊗1`, `Θ_{α_i}=(q_i−q_i⁻¹)F_i⊗E_i`, hexagons in the integral form, any field |
| 1.1 | QuantumEnvelopingAlgebras §§1.4–1.5 | yes, on main | yes | nilpotent and Borel pairings |
| 1.1 | HopfBraidingAndDoubles §§1.1–1.3 | yes, on main | yes | conventions only, as 1.1 says; 1.2 there warns against finite modules of an infinite algebra, as here |
| 2.1 | KacMoodyPartII §§1.2–1.3 | yes, on main | yes | as above |
| 2.1 | SemisimpleAlgebras Layer 3 | yes, on main (`TauCetiRoadmap/RepresentationTheory/SemisimpleAlgebras`) | yes | 3.1 density; Mathlib `jacobson_density` and `Module.Finite.toModuleEnd_moduleEnd_surjective` at the pin in `Mathlib/RingTheory/SimpleModule/Basic.lean` |
| 2.1, References | NonsymmetricTannakaReconstruction §§1.1, 3.2 | yes, at its open head | yes | coend coalgebra and `Coend(forget)≅B`; braided reconstruction. The citation is main's; the change adds no supplier |

- Source locators checked against the text: 0 of the 16 Jantzen locators the change adds (unreadable); no other locator changes.
- Library declarations opened at the pin: 2 (`jacobson_density`, `Module.Finite.toModuleEnd_moduleEnd_surjective`), plus the `TauCeti.FiniteHopfModuleCat` and `TauCeti.FGComoduleCat` modules.
- Cross-roadmap citations resolved: 9 rows above, none unresolved.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed (the bare `import Mathlib` is a note about form only). Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning; it declares nothing, so there is no signature to compare and no one-tactic probe; unchanged from main.
- The record: 3 layers and their units at the merge base, all present at the head with the same ids and titles; 0 headings removed or added; nothing changed outside the folder.
- The pull request's text against the head: README-only (true: one file, 37 insertions, 7 deletions; `Suggested.lean` and `metadata.toml` identical to main); the sections it lists (5.5/5.10/5.15/5.17, 7.2/7.3/7.8/7.9, 7.10/7.11) are the ones the head cites; the folder at the commit `8309b4b` it names is identical to this head; the linked build ran on `a78e95f` and succeeded. No sentence contradicts the head.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories (main) and NonsymmetricTannakaReconstruction (open), and searched every open head and main for the quantum function algebra by object; shared: coend reconstruction and the R-form are NonsymmetricTannakaReconstruction's (cited), generic braidings QuantumGroupsAtRootsOfUnity's (cited); QuasiHopfAlgebrasAndTwists hands the model and coefficient comparisons to this roadmap; `O_q` of a general datum is owned here only. QuantumGroupModularData, TensorGroupActionsAndEquivariantization and TannakianCategories (open) were searched by object, not read in full: no hit.

Source independence: changed passages only; 4 changed passages, none could be put beside its source (Jantzen unreadable); the passages are locator lists and scope reservations with no quoted or paraphrased sentence visible as such; largest share Jantzen, 16 of 32 locators; arrangement not compared (no layer added, removed or reordered; Jantzen's contents unreadable).

Research link: Layer 2 is the quantum function algebra `k_q[G]` of Jantzen 1996 (Chapter 7) and Etingof–Gelaki–Nikshych–Ostrik 2015 (Definitions 5.8.5, 8.3.19) with its coquasitriangular form, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993; rests on the README's sources as it cites them.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*: §5.1 p. 70, §5.5 (6) p. 73, Theorem 5.10 p. 76, Theorems 5.15 and 5.17 pp. 81–83, the remarks on pp. 82 and 85, §7.2 pp. 130–131, Theorems 7.3 and 7.8 pp. 131 and 135, §7.9 p. 136, Lemma 7.10 (1)–(2) and §7.11 pp. 136–138, the opening of Chapter 7 p. 129, §§6.26 and 8.30. No legal open copy: the publisher's page refuses automated reading and no open repository holds the book. These are the sampled targets 0.2, 1.1 and 2.1 as far as the change touches them; 0.1, 1.2 and 2.2 are untouched.
- The description's "Codex source review" and "OD execution": the author's own process; no record to check.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen's book now carries the largest share of the README's locators (16 of 32) and could not be read: theorem numbers, pages, the stated hypotheses (characteristic zero, transcendental `q`, `char ≠ 2`) and the wording were not checked against it.
- **Licence.** The description says the Jantzen pages were "directly read"; the README copies no passage that can be recognised as one, but this could not be confirmed against the book.
