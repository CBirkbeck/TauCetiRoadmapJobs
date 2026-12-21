# Review of K2SymbolsBrauerPartII (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 1 changed line since `1580e81`, the line `core = true` of `TauCetiRoadmap/K2SymbolsBrauerPartII/metadata.toml`, which the merge of `main` brought in and which is right for a `math.NT` roadmap on K₂ symbols and Brauer classes. No finding remains in this folder; the mutual supply with SeveriBrauerVarietiesAndMerkurjevSuslin is the deferred finding D01, which stands and is settled only in that roadmap's folder. The fingerprint record new at this head classifies the 33 units of this roadmap as editorial, and the comparison with the merge base confirms it. One small correction, on untouched text, and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: README §§1.4 and 2.1–2.3 and `Suggested.lean` — the pinned Tau Ceti realises the Brauer symbol on symbols, the symbol algebra, its splitting and its matrix corner

At the pin Tau Ceti has the following, none named on an `*In Tau Ceti:*` line of these sections:

- `TauCeti.SymbolAlgebra` with `TauCeti.SymbolAlgebra.isSimpleRing`, `TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix` (`Algebra/SymbolAlgebra/Split.lean`) and `TauCeti.symbolAlgebra_matrix_corner` (`Algebra/SymbolAlgebra/Radical.lean`), for §§2.1–2.3;
- in `NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.lean`, `TauCeti.ClassFieldTheory.brauerSymbol` with `brauerSymbol_symbol`, its quotient `brauerSymbolMod` and the uniqueness statement `eq_brauerSymbolMod`, which are the symbol value, the m-torsion and the uniqueness of §1.4's API.

`Suggested.lean` restates three of the Layer 2 results with `sorry` on its own presentation of the same algebra (`symbolAlgebra_isCentralSimple`, `symbolAlgebra_split`, `symbolAlgebra_matrix_corner`), and its module docstring says the algebra/Brauer dictionary is not statable for lack of a K₂ carrier, while the library states and proves it on its symbol group.

For a separate pull request: name the declarations under each item; the three theorems would then leave `Suggested.lean`, and the docstring's sentence would say what the dictionary still lacks. §2.4 already names the library theorem it rests on, so nothing in this change depends on it.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: SeveriBrauerVarietiesAndMerkurjevSuslin now cites only "K2SymbolsBrauerPartII §§1.2, 1.3, 2.1, 2.2" on the Needs line of its §1.5 and in its contract ("Only §§1.2, 1.3, 2.1 and 2.2 are used"), as the description says; the description now says the symbol algebra is taken from §§2.1–2.2 here and the Brauer symbol and class from Tau Ceti, as that README does.
- C02 — not repaired; untouched text (C01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 (cited by the fingerprint record's note): [A_ζ(a,b)] = β_ζ{a,b} by transport of `brauerGroupEquivBr_brauerClass` | ℚ₅, m=2, ζ=−1, (2,5); ℚ₅, m=4, ζ=2, (2,5); m=1 | m=2: (2/5)=−1, quaternion (2,5) ramified, inv 1/2, cup class nonzero of order 2; m=4: α⁴=2, Frob(α)/α=2^((5−1)/4)=2=ζ, σ=Frob, inv=v(5)/4=1/4, order 4 = index of the degree-4 algebra; m=1: both 0 | holds | none |
| Fingerprint record: §§5.0b, 5.0c, 5.1, 5.2 editorial | statements at the merge base against this head | statement sentences identical in 5.0b, 5.0c, 5.1; in 5.2 only the owner of the finite isomorphism (KTheoryFiniteLocalFields §3.0a → SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 for the same map) and the source of injectivity change; ℚ, ℓ=2 and 𝔽₃(t), ℓ=2 both still covered (m invertible) | editorial is right | none |
| Fingerprint record: §2.4 editorial | hypotheses and conclusion at both ends | statement paragraph unchanged word for word; five Checks unchanged; only the route (cochain computation → library theorem with `[NeZero n]`, ζ primitive, a,b∈Kˣ) and Needs (§§1.1–1.4 → §§1.1–1.5) change | editorial is right | none |
| `metadata.toml`: `core = true` | topic and subject | topic `math.NT`; the roadmap builds K₂ symbols, Brauer classes and Tate's theorems for global fields: number theory and algebra, a core area; `main` has the same two lines | holds | none |

The rows for the untouched statements stand as in the previous review, of `1580e81`.

- Changed passages: 1 line, `core = true`; it is the line `main` has (the change arrived by the merge of `main`), so the folder's difference from `main` is still the README's 17 insertions and 21 deletions that the previous review read.
- Fingerprint record: 33 units of this roadmap, all recorded and read as editorial. Of these 26 change only through the opening material or a layer's Dependencies; the seven with changed text of their own (Layer 2, §§2.4, 5.0b, 5.0c, 5.1, 5.2 and their layer units) were read against the merge base, rows above.
- Library declarations opened at the pin: 6. `TauCeti.ClassFieldTheory.brauerGroupEquivBr_brauerClass` (NumberTheory/ClassFieldTheory/Brauer/Kummer/SymbolAlgebra.lean), `brauerSymbol_symbol`, `brauerSymbolMod`, `eq_brauerSymbolMod` (Brauer/Kummer/Symbol.lean), `TauCeti.symbolAlgebra_matrix_corner` (Algebra/SymbolAlgebra/Radical.lean), `TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix` (Algebra/SymbolAlgebra/Split.lean).
- Cross-roadmap citations resolved: the citations of this roadmap in SeveriBrauerVarietiesAndMerkurjevSuslin at this head (Needs lines of its §§0.6 and 1.5, its Layer 1 Dependencies, its contract): §§1.2, 1.3, 2.1, 2.2 only; they keep D01 standing. No section of this README changed, so no new citation table row is due.
- The pull request's text: its paragraph on this roadmap, its paragraph on SeveriBrauerVarietiesAndMerkurjevSuslin and its sentence on the fingerprint record (two strengthened sections, in KTheoryFiniteLocalFields and SchemeKTheoryOperations, the rest editorial) agree with this head.
- Automatic checks: all passed. Dependency check: `depcheck: 55 roadmaps, 196 edges, 0 problem(s)`; it does not see the new roadmap of this pull request, so it does not show D01. Section check: `sections: 0 finding(s) against 18206f1ca23f`. Nothing changed outside the pull request's own folders and its record file.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged.
- Overlaps: no other open pull request changes this roadmap, and none drops an id cited here.

Overlap check: read KTheoryFiniteLocalFields, K2SymbolsBrauer, ArithmeticKTheory (main and this head) and SeveriBrauerVarietiesAndMerkurjevSuslin (this pull request). Shared: the degree-two norm-residue map, owner KTheoryFiniteLocalFields §3.0a; its bijectivity, owner SeveriBrauerVarietiesAndMerkurjevSuslin §3.2; β_ζ{a,b}=[A_ζ(a,b)], proved in Tau Ceti and recorded here as §2.4; the symbol algebra, §§2.1–2.3 here, realised in Tau Ceti.

Source independence: changed passages only: 1 changed line, a metadata key, with no prose to compare with a source; largest share weibel, 21 of 57 source mentions, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: Layer 5 states Tate's theorems on K₂ of global fields (Tate 1976, Inventiones 36), which rest on the Merkurjev–Suslin theorem (1982) that SeveriBrauerVarietiesAndMerkurjevSuslin plans; Layers 2–4 are the cyclic-algebra and norm-residue dictionary of Weibel III.6.9–6.10. This rests on the README's statement of purpose and on tate §§3–5.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Tate, Inventiones Mathematicae 36 (1976), venue read from the scan's running heads, pp.257–274, and its GDZ record; and on Weibel, The K-book, AMS Graduate Studies in Mathematics 145 (2013).

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
