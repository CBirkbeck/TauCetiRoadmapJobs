# Review of CategoricalOperatorAlgebras (pull request #6764 at f894fa4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 180 changed lines since `8cfa2e6`. The change divides CA10 into CA10a (the intrinsic centre of an arbitrary unitary fusion category), CA10b (the anchored classification over the fixed factor) and the new CA10c (every braiding of a unitary fusion category is unitary), and states CA10c in `Suggested.lean`; both findings of the previous review are repaired, the route of CA10c was recomputed step by step against Galindo's Theorem 3.2 in arXiv:1209.2022v3, and the Lean statement elaborates and is closed by no single tactic. Accepted; two small corrections and four format notes (one in untouched text), none blocking. One point on the unrefereed corrected proof is left to the human reviewers.

## C01 — The title and description do not say plainly that the pull request revises CategoricalOperatorAlgebras, a roadmap on `main`, or how

The title names only the new roadmap, and the description speaks of CA10a, CA10b and CA10c by what each uses, so a reader does not learn that CA10 of a merged roadmap is divided into three sections, that its opening paragraph and needs line move into them, and that two sentences of the tube-module text change (the action is now required to respect the involution only for unitary half-braidings, and the simple tube modules are given Hilbert-space ∗-representations). A sentence that would be right: "This pull request also revises CategoricalOperatorAlgebras on main: CA10 is divided into CA10a (intrinsic centre, for an arbitrary unitary fusion category), CA10b (the former classification text, unchanged) and the new CA10c; no section is removed or renumbered, and `Suggested.lean` gains `braiding_unitary`."

## C02 — The README's introduction still says Tau Ceti has no dagger or C*-categories, which the new module docstring contradicts

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, line 59: "Neither Mathlib nor the rest of Tau Ceti has dagger, C*- or W*-categories". The docstring this change writes in `Suggested.lean` says, correctly, that Tau Ceti has `DaggerCategory`, `DaggerMonoidalCategory`, `CStarCategory` and `IsUnitary` (`TauCeti/CategoryTheory/Dagger/Basic.lean`, `TauCeti/CategoryTheory/Dagger/Monoidal.lean`, `TauCeti/Analysis/CStarAlgebra/Category/Basic.lean` at the pin), and the new theorem is stated on them. A reader of the two files meets opposite statements. Restrict the README's sentence to W*-categories.

## N01 — The README does not name the one declaration of `Suggested.lean`

CA10c states the theorem but nowhere says that it is `braiding_unitary` in the Lean file, so the prose statement cannot be matched to its formal one by search. A clause in CA10c would do.

## N02 — The Downstream consumers list does not name the roadmap CA10c was written for

TensorEndomorphismLocalizations §4.1 and its supplier contract cite CA10c; an entry for it under `## Downstream consumers` would record the use.

## N03 — "Prove the algebraic module comparison for the displayed multiplication" does not say what is compared

In CA10a (line 2214) the sentence replaces "Prove this respects the displayed tube multiplication and *". What is meant, by the sentences after it, is that the annular action is a module structure for the tube multiplication, for every half-braiding; saying that would be clearer.

## N04 — Untouched text: two citations of OperatorKTheory use a label its headings do not carry

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` cites "OperatorKTheory K2.3" (in CA7); that roadmap has the layer `K2` and the section `2.3`, so `OperatorKTheory §2.3` is the form its headings carry. For a separate pull request.

## Verified sound

Previous findings at this head. R01 (the centre equivalence named only by a phrase): repaired; CA10c's needs line reads "CA1a, CA2a, CA6, CA10a; Mathlib `HalfBraiding`, `Center` and continuous functional calculus", CA10a opens "Here C is an arbitrary unitary fusion category", and the unitary polar part is named as `u = f(f†f)^(−1/2)`. R02 (statable theorem absent from Lean): repaired; `braiding_unitary` is declared with the signature that review gave, and the docstring's sentence on carriers is corrected. C01 and C02 of that review: the description now names #8038 and gives the order with #6785 (this one first, #6785 then cites CA10c); the heads of #6764 and #8038 now merge cleanly. C03: not repaired, raised here as C02 since the change now contradicts it. N01, N02, N03: repaired (Dependencies paragraph, the `Hilb(ℤ)` Check, the journal reference). N04: untouched, repeated.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA10c: every component of any braiding of a unitary fusion category is unitary | `Hilb_fd` with flip; sVec; `Hilb(ℤ/3)`, `c=ω^(ab)`; `Hilb(ℤ)`, `c=2^(ab)` | 1·1=1; (−1)(−1)=1; ω^(ab)·conj=1; 2^(ab)·2^(ab)=4^(ab)≠1, infinitely many simples, excluded | true; finiteness needed | none |
| CA10c route: inverse of `c_(−,X)` is a Mathlib `HalfBraiding` on X | `HalfBraiding.β U : X⊗U ≅ U⊗X`, law `β(U⊗U′)=(β U▷U′)(U◁β U′)` | inverse of hexagon `c_(S⊗S′,X)=(c_(S,X)⊗1)(1⊗c_(S′,X))` is `(1⊗c⁻¹_(S′,X))(c⁻¹_(S,X)⊗1)`: same shape | holds | none |
| CA10c route: `(f⊗id_S)c_(S,X)=τ_(S,Y)(id_S⊗f)` | centre morphism law `σ(f⊗1)=(1⊗f)c⁻¹`, σ=τ⁻¹ | multiply by τ on the left, c on the right: `(f⊗1)c=τ(1⊗f)`; naturality gives same with `c_(S,Y)`; cancel: τ=c at Y | holds | none |
| CA10c route: polar part and conjugation | `u=f(f†f)^(−1/2)` | `u†u=(f†f)^(−1/2)f†f(f†f)^(−1/2)=1`; `uu†=f(f†f)⁻¹f†=1`; naturality: `c_(S,X)=(u⊗1)†c_(S,Y)(1⊗u)`, three unitaries | holds | none |
| CA10c Check, `Hilb(ℤ)` with `c=2^(ab)·flip` | bicharacter laws; a=b=1 | `2^(0b)=1`; `2^((a+a′)b)=2^(ab)2^(a′b)`; norm on `δ_1⊗δ_1` is 2≠1 | true; separates fusion from infinite | none |
| CA10c Check, sVec | f⊗f≅1 | scalar −1, modulus 1; unit components are unitors | true | none |
| CA10a: inclusion `Z†(C)→Center C` an equivalence, not replete | `Hilb(ℤ/2)`, Y=δ₀⊕δ₀ with characters 1, sign; f=[[1,1],[0,1]] | conjugated half-braiding at g: `f⁻¹·diag(1,−1)·f=[[1,2],[0,−1]]`, not unitary, isomorphic to a unitary one | true | none |
| CA10a: reflection acts by the adjoint only for unitary half-braidings | unit of `Hilb(ℤ/2)` conjugated as above | action of tube k on H_z is the half-braiding component; adjoint of non-unitary matrix ≠ its inverse | restriction to unitary needed; main's "respects *" for all z was too strong | N03 (wording) |
| `braiding_unitary` in Lean against CA10c and the Conventions | elaborated type; `CStarCategory`, `DaggerMonoidalCategory`, `IsUnitary` opened | 18 instance binders kept; `IsUnitary f` is `f≫f†=1 ∧ f†≫f=1`, the README's `c†=c⁻¹`; fusion = `Simple (𝟙_ C)` + `Finite (SimpleClasses C)`; `simp`, `rfl`, `simp [isUnitary_iff]`, `aesop_cat` all fail | same generality; not padding | N01 |
| CA6 Check sentence, "CA10a proves that it is for unitary fusion C" | CA10a target | "prove every object of `Center C` isomorphic to one with unitary half-braiding" | citation resolves; statement unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA10 | PivotalSpherical Layer 11 | on main, "Layer 11: the centre of a fusion category is a fusion category" | yes | carried from main |
| CA10a | PivotalSpherical Layer 11 | same | yes: finite semisimplicity, finitely many simple classes, `dim (Center C) = (dim C)²` | carried from main |
| CA10b | no other roadmap | — | — | own CA2a, CA6, CA9, CA10a |
| CA10c | no other roadmap | — | — | own CA1a, CA2a, CA6, CA10a; Mathlib `HalfBraiding`, `Center` in `Mathlib/CategoryTheory/Monoidal/Center.lean` |

- Source locators checked against the text: 3 (Galindo, Theorem 3.2 with proof, printed p. 4, `Galindo` text lines 134–150; Remark 3.1, printed pp. 3–4, lines 113–130; version date 6 Dec 2024, line 5); journal data (Canadian Mathematical Bulletin 57 (2014), 506–510) read from the DOI registry record. The seeded sample found no target by heading.
- Library declarations opened at the pin: `TauCeti.CStarCategory`, `TauCeti.DaggerMonoidalCategory`, `TauCeti.IsUnitary`, Mathlib `HalfBraiding`; the nine Tau Ceti names on CA10a's needs line located under `TauCeti/CategoryTheory/Monoidal/Center/`, `Semisimple/FrobeniusPerron.lean` and `Pivotal/PseudoUnitary/`; no declaration at either pin states unitarity of a braiding.
- Cross-roadmap citations resolved: 1 in changed text (PivotalSpherical Layer 11); the consumer's citations `CategoricalOperatorAlgebras §CA10c` and `§§CA1a, CA2a, CA10c` resolve at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 164 roadmaps, 923 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8cfa2e6e30aa (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: `sorry` the only warning; `#check` of the one declaration compared with CA10c, nothing changed.
- Record of the roadmap: no layer, section or item of the README at the merge base is removed or renumbered; CA10 keeps its id and subject, its text is divided under three new sub-ids. Fingerprints: CA6 `editorial` is right (one citation in a Check, CA10 → CA10a, statement unchanged); CA10 `strengthened` is right (generality of the centre widened, new target). No file changed outside the two folders of the pull request and its fingerprint record.
- Downstream use: "the braiding is unitary" in TensorEndomorphismLocalizations §4.1, 3 clauses: unitary fusion category → CA2a and the Conventions; a given braiding → Mathlib `BraidedCategory`; unitarity of each component → CA10c, whose inputs are CA1a, CA6, CA10a.
- Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups (searched, with the open heads, by object for unitarity of a braiding); nothing shared. The same theorem and Lean name stand in #6785's revision of this roadmap; the description gives the order (this pull request first, #6785 then cites CA10c).

Source independence: 5 passages compared with 1 source (changed passages only: the statement, the route, the non-replete sentence of CA10a, the reference entry, the Lean docstring), none shared; arrangement not compared, no layer added, removed or reordered.

Research link: CA10c is Galindo's theorem (2014) that braidings of unitary fusion categories are automatically unitary, used for unitary braid-group representations and unitary localization (Galindo–Rowell–Ruan); CA10a/b serve the Henriques–Penneys–Tener classification. Rests on the README and on arXiv:1209.2022v3 as read.

Scope: mainstream mathematics — the added target is Theorem 3.2 of C. Galindo, Canadian Mathematical Bulletin 57 (2014), 506–510 (Canadian Mathematical Society; venue verified from the DOI registry record), read in arXiv:1209.2022v3; its author is not the pull request's author; the rest of the change is a repair a review asked for.

## Filed text

Filed text: none found.

## Not verifiable

- The printed version of Galindo's article (behind the publisher's wall): its numbering was not compared with the preprint; the roadmap cites the preprint's pages for the corrected proof.
- Galindo–Hong–Rowell, Proposition 5.24, and Müger, Theorem 6.4, which the source's proof cites for the centre equivalence, were not opened; the roadmap proves that equivalence itself in CA10a and no remark rests on their content.

## Source issues

- **Error** in Galindo, *On braided and ribbon unitary fusion categories*, at Proposition 3.1 of the published version (as Remark 3.1, pp. 3–4, of arXiv:1209.2022v3 reports; the printed text was not opened): the source says the unitary centre equals the centre; it should be that the inclusion is an equivalence and the unitary centre is not replete; affects the proof; corrected in print at arXiv:1209.2022v3, Remark 3.1 and the proof of Theorem 3.2.

## For the human reviewers

- Galindo's Theorem 3.2 is published in a refereed journal (2014), but the proof the roadmap prescribes is the corrected one of the third arXiv version (December 2024), which is not refereed. The corrected argument was recomputed here step by step.
