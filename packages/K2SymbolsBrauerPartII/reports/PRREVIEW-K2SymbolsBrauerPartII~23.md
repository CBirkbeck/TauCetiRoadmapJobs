# Review of K2SymbolsBrauerPartII (pull request #7211 at 9b45194)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 121 lines changed since `ef89d56`, which name the Tau Ceti declarations realising §§1.4 and 2.1–2.3 and take the three Layer 2 restatements out of `Suggested.lean`; every named declaration exists at the pin with the README's conventions, and no finding remains in this folder (the mutual supply with SeveriBrauerVarietiesAndMerkurjevSuslin is the deferred finding D01, which stands). Three small corrections and no format note: the pinned Tau Ceti also proves the two conic theorems the file still states with `sorry`, although the new docstring says it does not; it has the local norm-residue map of §§3.1–3.2 on the symbol group; and the fingerprint record's entry for this roadmap no longer matches the head. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti proves both theorems that `Suggested.lean` still states, and the new docstring says it does not

The module docstring now says the file states the headlines "that are statable against the pinned APIs and not proved by the pinned libraries: the field-generic conic/Hilbert comparison and the real criterion", and the README's "How to read the build" says the same of Layer 3 by contrast with Layer 2. At the pin, `TauCeti/NumberTheory/HilbertSymbol/Conic.lean` defines `TauCeti.conicSymbol` (1 when `r x² + s y² = 1` has a solution, −1 otherwise, zero coefficients allowed) and proves `TauCeti.conicSymbol_eq_hilbertSymbol` (for `(2 : F) ≠ 0` and `r s : Fˣ`) and `TauCeti.conicSymbol_real_eq_neg_one_iff` (`r ≤ 0 ∧ s ≤ 0`), with the statements of this file word for word. In a copy of the file that also imports that module, each of the two `sorry`s closes by `exact` with the library theorem. The same module has the other API items of §3.3: `conicSymbol_eq_one_iff`, `conicSymbol_eq_neg_one_iff`, `conicSymbol_comm`, the norm criterion `conicSymbol_eq_one_iff_exists_eq_sq_sub_mul_sq` and the rational failure of multiplicativity `conicSymbol_rat_mul_ne_mul`.

So an implementer is asked for nothing by the file as it stands, and a reader is told the opposite. The smallest repair treats Layer 3 as this change treats Layer 2: an `*In Tau Ceti:*` line under §3.3 (and the field-generic equality under §3.4) naming these declarations; the definition and the two theorems leave `Suggested.lean`, whose docstring then says that no headline is both statable and unproved at the pins; and the sentence of "How to read the build" says so too. The statements of §§3.3–3.4 stay as they are.

## C02 — Untouched text: §§3.1–3.2 — the pinned Tau Ceti has the local norm-residue map on the symbol group

The docstring now explains that the Brauer symbol is realised on `TauCeti.SymbolGroup` and that only Matsumoto's identification is missing, and then lists "the K₂ norm-residue and invariant comparisons" as not statable. At the pin, `TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.lean` has, on the same symbol group of a nonarchimedean local field containing the n-th roots of unity, `TauCeti.SymbolGroup.normResidueHom` with `normResidueHom_symbol` (the value on `{a,b}` is the symbol with the first argument in the Artin map, arithmetic Frobenius), the exponent change `rootsOfUnityPowOfDvd_normResidueHom`, `normResidueHom_surjective` and the section `exists_normResidueHom_comp_eq_id`: the map and symbol formula of §3.1 and the section of §3.2, in the form in which §1.4 is realised. Neither section names them. The invariant comparison of §3.5 I did not find at the pin.

For a later revision: name these under §§3.1–3.2 as §1.4 now does, and let the docstring say that the norm-residue map exists on the symbol group and that what is missing is the invariant comparison and, as for the dictionary, Matsumoto's identification.

## C03 — The fingerprint record's entry for this roadmap matches no change at this head

`goals/fingerprint-changes/ArithmeticKTheory-84f203c4.toml` records the 33 units of this roadmap as editorial under one digest, computed before §§1.4 and 2.1–2.3 and "How to read the build" changed. At this head the content repository's check reads all 33 units as unclassified and reports that the entry classifies nothing. The kind is right: the new text of §§1.4 and 2.1–2.3 adds `*In Tau Ceti:*` lines and replaces three names of removed Lean declarations by prose with the same hypotheses (m≥2 invertible, ζ primitive of order m, a, b units), and no statement, hypothesis or Check changes; the other 29 units move only through the opening material. The repair is the entry's digest, redone with `tauceti-roadmap fingerprints --pr 7211 --kinds FILE` once the files are settled (C01 moves them again).

The description's last paragraph says of the record "Its other entries are editorial" and names two entries that need redoing; it leaves out that this roadmap's entry needs a new digest as well.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: §§1.4, 2.1, 2.2 and 2.3 each carry an `*In Tau Ceti:*` line, the three Layer 2 theorems and their presentation left `Suggested.lean`, and the docstring says the dictionary lacks Matsumoto's identification. The repair's new docstring sentence is wrong for Layer 3 (C01 above).
- R01 of the review before it — not repaired: deferred (D01)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1 line: `TauCeti.SymbolAlgebra` is A_ζ(a,b) | relations at the pin against the README's | pin: `x^n=a`, `y^n=b`, `y*x=ζ•(x*y)`; README and Weibel III.6.9: X^m=a, Y^m=b, YX=ζXY; `finrank_eq`: n·n | same algebra, same order | none |
| §2.2 line: `baseChangeAlgEquivMatrix` with its generator images | m=2, ζ=−1 | X=diag(α,−α), Y rows (0,b),(1,0): X²=a, Y²=b; YX rows (0,−bα),(α,0); ζXY the same; backward shift would give +bα | holds; forward shift, wrap b | none |
| §2.3 line: `TauCeti.symbolAlgebra_matrix_corner` | m=4, d=2, s=2, ζ²=−1 | X↦diag(X′,ζ⁻¹X′): fourth powers c², c²=a; entry (0,1): YX=ζ⁻¹Y′X′=ζX′Y′ and ζXY=ζX′Y′; d=1: inner algebra degree one | holds; pin allows any extension E, wider than the separable closure | none |
| §1.4 line: `brauerSymbol`, `brauerSymbolMod`, `eq_brauerSymbolMod` on `SymbolGroup` | n=1; n=2 | n=1: `n • x = 0` forces the zero map, as §1.4 says for m=1; n=2 on ℚ₅: {2,5}↦class of (2,5), (2/5)=−1, nonzero of order 2 | realises value, torsion, uniqueness on the symbol group | none |
| Docstring: Matsumoto not proved at the pin | search for injectivity of `toAlgebraicK2` | defined in `Steinberg/Matsumoto.lean` with `toAlgebraicK2_symbol`, `range_toAlgebraicK2`; no injectivity or equivalence statement found | docstring true | none |
| Docstring: conic theorems "not proved by the pinned libraries" | (0,0), (1,−1) over ℝ; (1,t) over 𝔽₂(t) | ℝ: −1 and r≤0∧s≤0 true; +1 with (1,0); 𝔽₂(t): conic +1, norm sign −1, so `2≠0` needed; pin proves both theorems, probe closes both by `exact` | docstring false | C01 |
| Fingerprint record: §§1.4, 2.1–2.3 editorial | merge base against head | statements, hypotheses and Checks identical; added record lines; three declaration names replaced by prose | editorial right; digest stale | C03 |

The rows for the untouched statements stand as in the previous review, of `ef89d56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.4 | SchemeAndStackFoundations §2.11 | yes | yes | Hilbert 90 and the Kummer sequence; Needs line unchanged |
| §1.4 | QuadraticFormInvariants §7B | yes | yes | comparison with H²; unchanged |
| §1.4 | K2SymbolsBrauer §§5.1–5.2, 7.1–7.3 | yes | yes | symbol presentation and Milnor-to-classical comparison, for uniqueness; unchanged |
| §2.1 | K2SymbolsBrauer §10.32a | yes | yes | local function-field symbols, common domain; unchanged |
| §§2.2, 2.3 | QuadraticFormInvariants §7B | yes | yes | Brauer export and Morita comparison; unchanged |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): all 36 names on the four new `*In Tau Ceti:*` lines exist under the namespaces written, in `Algebra/SymbolAlgebra/` (Basic, BaseChange, CentralSimple, Split, MatrixCorner, Radical) and `NumberTheory/ClassFieldTheory/Brauer/Kummer/Symbol.lean`; also `Matrix.weightedShift`, `TauCeti.SymbolGroup.toAlgebraicK2`, the conic module and the norm-residue module of C01 and C02.
- Source locator checked: Weibel III.6.9 (weibel line 13858): relations and basis as §2.1 has them; III.6.2.2 (weibel line 13394) for the conic sign. The diff changes no locator.
- The pull request's text: the paragraph on this roadmap agrees with this head (the citations of SeveriBrauerVarietiesAndMerkurjevSuslin §§1.2, 1.6, 3.2, that roadmap's citations of §§1.2, 1.3, 2.1, 2.2 here, the three Layer 2 headlines removed with their presentation, the record lines, the docstring's Matsumoto sentence); the one omission is in C03.
- Automatic checks: all passed. Dependency check: `depcheck: 67 roadmaps, 249 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18206f1ca23f`. Outside the pull request's own folders only its record file changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. The three elaborated signatures agree with §§3.3–3.4; none lost a binder.
- One-tactic probe: both theorems close by `exact` with one Tau Ceti theorem (C01).
- Overlaps: no other open pull request changes this roadmap, and none drops an id cited here.
- Filed text: none found.

Overlap check: read KTheoryFiniteLocalFields, K2SymbolsBrauer, ArithmeticKTheory (main and this head) and SeveriBrauerVarietiesAndMerkurjevSuslin (this pull request). Shared: the degree-two norm-residue map, owner KTheoryFiniteLocalFields §3.0a; its bijectivity, owner SeveriBrauerVarietiesAndMerkurjevSuslin §3.2; β_ζ{a,b}=[A_ζ(a,b)], proved in Tau Ceti and recorded here as §2.4; the symbol algebra, §§2.1–2.3 here, realised in Tau Ceti.

Source independence: changed passages only: 6 changed passages (four record lines, two reworded sentences, the docstring) compared with 1 source, weibel III.6.9, none shared; largest share weibel, 21 of 57 source mentions, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: Layer 5 states Tate's theorems on K₂ of global fields (Tate 1976, Inventiones 36), which rest on the Merkurjev–Suslin theorem (1982) that SeveriBrauerVarietiesAndMerkurjevSuslin plans; Layers 2–4 are the cyclic-algebra and norm-residue dictionary of Weibel III.6.9–6.10. This rests on the README's statement of purpose and on tate §§3–5.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Tate, Inventiones Mathematicae 36 (1976), venue read from the scan's running heads, pp.257–274, and its GDZ record; and on Weibel, The K-book, AMS Graduate Studies in Mathematics 145 (2013).

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
